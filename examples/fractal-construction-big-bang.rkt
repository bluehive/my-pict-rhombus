#lang racket
;; ============================================================
;; big-bang 向け: フラクタル「構築過程」の動的アニメーション
;;
;;   対応する pict 版（同じ幾何ロジック）:
;;     examples/fractal-construction-drracket.rhm
;;
;; 【目的の違い】
;;   · pict 版 … 関数型の絵データ。snapshot ストリップ / explain_anim で
;;               構築過程を「静的な検査図」として見る（DrRacket Interactions）。
;;   · 本ファイル … WorldState + tick でウィンドウが動き、深さ 0→max を
;;                 リアルタイム再生する（教育用インタラクティブ）。
;;
;; 【ライブラリの違い】
;;   · pict 版 … #lang rhombus / rhombus-pict-lib（import: pict open）
;;   · 本ファイル … #lang racket / 2htdp/image + 2htdp/universe（big-bang）
;;   · pict の animate / switch と big-bang の animate は同名別物
;;     （→ wiki Graphics-Libraries-Overview）
;;
;; 【DrRacket】
;;   1. この .rkt ファイル全体を開く（Wiki 抜粋のコピペ不可）
;;   2. Language → Determine language from source
;;   3. 保存して Run
;;
;; 使い方:
;;   racket examples/fractal-construction-big-bang.rkt
;;   racket examples/fractal-construction-big-bang.rkt --self-check
;;
;; 操作:
;;   スペース … 一時停止 / 再開
;;   ← / →   … 深さを 1 段戻す / 進める
;;   0–5     … 深さを直接指定
;;   k / s   … コッホ / シェルピンスキー
;;   r       … 深さ 0 にリセット
;;   q       … 終了
;; ============================================================

(require 2htdp/image)
(require 2htdp/universe)
(require lang/posn)

;; ------------------------------------------------------------
;; 定数（必ずモジュール先頭で定義）
;; ------------------------------------------------------------

(define MAX-DEPTH 5)
(define SIZE 280)
(define CANVAS-W 420)
(define CANVAS-H 400)
(define TICK-RATE 0.7)
(define LINE-COLOR "darkblue")
(define FILL-COLOR "steelblue")
(define BG-COLOR "white")
(define LABEL-COLOR "black")
(define PAD 24)
(define LABEL-BAND 28)

;; World: mode ∈ {'koch, 'sierpinski}, depth ∈ 0..MAX-DEPTH, paused?
(struct world (mode depth paused) #:transparent)

(define INITIAL-WORLD (world 'koch 0 #false))

;; ------------------------------------------------------------
;; コッホ — pict 版と同型
;; ------------------------------------------------------------

(define (koch-segment p1 p2 depth)
  (cond
    [(<= depth 0)
     (list p2)]
    [else
     (let* ([x1 (first p1)]
            [y1 (second p1)]
            [x2 (first p2)]
            [y2 (second p2)]
            [dx (- x2 x1)]
            [dy (- y2 y1)]
            [a (list (+ x1 (/ dx 3)) (+ y1 (/ dy 3)))]
            [b (list (+ x1 (* 2 (/ dx 3))) (+ y1 (* 2 (/ dy 3))))]
            [px (/ dx 3)]
            [py (/ dy 3)]
            [peak (list (+ (first a) (* px 0.5) (- (* py (sqrt 3) 1/2)))
                        (+ (second a) (* px (sqrt 3) 1/2) (* py 0.5)))])
       (append (koch-segment p1 a (sub1 depth))
               (koch-segment a peak (sub1 depth))
               (koch-segment peak b (sub1 depth))
               (koch-segment b p2 (sub1 depth))))]))

(define (koch-points depth size)
  (let* ([h (* size (sqrt 3) 1/2)]
         [p0 (list 0.0 h)]
         [p1 (list size h)]
         [p2 (list (/ size 2) 0.0)])
    (append (list p0)
            (koch-segment p0 p1 depth)
            (koch-segment p1 p2 depth)
            (koch-segment p2 p0 depth))))

(define (polyline-image pts color cw ch pad label-band)
  (let* ([xs (map first pts)]
         [ys (map second pts)]
         [min-x (apply min xs)]
         [min-y (apply min ys)]
         [max-x (apply max xs)]
         [max-y (apply max ys)]
         [bw (max 1.0 (- max-x min-x))]
         [bh (max 1.0 (- max-y min-y))]
         [sc (min (/ (- cw (* 2 pad)) bw)
                  (/ (- ch (* 2 pad) label-band) bh))]
         [to-posn
          (lambda (p)
            (make-posn (+ pad (* (- (first p) min-x) sc))
                       (+ pad label-band (* (- (second p) min-y) sc))))]
         [posns (map to-posn pts)])
    (add-polygon (empty-scene cw ch BG-COLOR) posns "outline" color)))

(define (koch-frame depth)
  (polyline-image (koch-points depth SIZE)
                  LINE-COLOR CANVAS-W CANVAS-H PAD LABEL-BAND))

;; ------------------------------------------------------------
;; シェルピンスキー — pict 版と同型
;; ------------------------------------------------------------

(define (sierpinski n size fill)
  (cond
    [(<= n 0)
     (triangle size "solid" fill)]
    [else
     (let* ([half (/ size 2)]
            [s (sierpinski (sub1 n) half fill)])
       (above s (beside s s)))]))

(define (sierpinski-frame depth)
  (overlay (sierpinski depth SIZE FILL-COLOR)
           (empty-scene CANVAS-W CANVAS-H BG-COLOR)))

;; ------------------------------------------------------------
;; 描画・更新
;; ------------------------------------------------------------

(define (mode-label mode)
  (cond
    [(eq? mode 'koch) "Koch snowflake"]
    [(eq? mode 'sierpinski) "Sierpinski triangle"]
    [else (format "~a" mode)]))

(define (frame-for w)
  (cond
    [(eq? (world-mode w) 'koch)
     (koch-frame (world-depth w))]
    [(eq? (world-mode w) 'sierpinski)
     (sierpinski-frame (world-depth w))]
    [else
     (empty-scene CANVAS-W CANVAS-H BG-COLOR)]))

(define (status-line w)
  (string-append
   (mode-label (world-mode w))
   "  ·  depth = " (number->string (world-depth w))
   "/" (number->string MAX-DEPTH)
   (if (world-paused w) "  [PAUSED]" "  [play]")
   "\n"
   "space pause  ←→ step  k/s mode  0-5 depth  r reset  q quit"))

(define (render w)
  (above/align
   "left"
   (text (status-line w) 14 LABEL-COLOR)
   (frame-for w)))

(define (tock w)
  (if (world-paused w)
      w
      (let* ([d (world-depth w)]
             [next (if (>= d MAX-DEPTH) 0 (add1 d))])
        (world (world-mode w) next #false))))

(define (clamp-depth d)
  (max 0 (min MAX-DEPTH d)))

(define (on-key-handler w key)
  (cond
    [(key=? key " ")
     (world (world-mode w) (world-depth w) (not (world-paused w)))]
    [(or (key=? key "left") (key=? key "a"))
     (world (world-mode w)
            (clamp-depth (sub1 (world-depth w)))
            #true)]
    [(or (key=? key "right") (key=? key "d"))
     (world (world-mode w)
            (clamp-depth (add1 (world-depth w)))
            #true)]
    [(key=? key "k")
     (world 'koch (world-depth w) (world-paused w))]
    [(key=? key "s")
     (world 'sierpinski (world-depth w) (world-paused w))]
    [(key=? key "r")
     (world (world-mode w) 0 #true)]
    [(key=? key "q")
     (stop-with w)]
    [(member key '("0" "1" "2" "3" "4" "5"))
     (world (world-mode w)
            (clamp-depth (string->number key))
            #true)]
    [else w]))

;; ------------------------------------------------------------
;; self-check / 起動
;; ------------------------------------------------------------

(define (self-check)
  (let* ([k0 (koch-points 0 SIZE)]
         [k3 (koch-points 3 SIZE)]
         [s0 (sierpinski 0 40 FILL-COLOR)]
         [s2 (sierpinski 2 80 FILL-COLOR)]
         [w1 (tock INITIAL-WORLD)]
         [img (render (world 'koch 2 #false))])
    (printf "self-check ok\n")
    (printf "  koch points depth0=~a depth3=~a\n" (length k0) (length k3))
    (printf "  sierpinski images: ~ax~a / ~ax~a\n"
            (image-width s0) (image-height s0)
            (image-width s2) (image-height s2))
    (printf "  tick 0→~a\n" (world-depth w1))
    (printf "  render ~ax~a\n" (image-width img) (image-height img))
    (for ([d (in-range 0 (add1 MAX-DEPTH))])
      (void (koch-frame d))
      (void (sierpinski-frame d)))
    (printf "  frames depth 0..~a drawable\n" MAX-DEPTH)
    #true))

(define (run-animation)
  (printf "Fractal construction (big-bang) — same geometry as pict version.\n")
  (printf "  pict:     examples/fractal-construction-drracket.rhm\n")
  (printf "  big-bang: this file (2htdp/image + 2htdp/universe)\n")
  (printf "Keys: space pause | ←→ step | k/s mode | 0-5 depth | r reset | q quit\n")
  (big-bang INITIAL-WORLD
            [on-tick tock TICK-RATE]
            [to-draw render]
            [on-key on-key-handler]
            [name "Fractal construction (big-bang) — Koch / Sierpinski"]))

(define (want-self-check?)
  (member "--self-check"
          (vector->list (current-command-line-arguments))))

(if (want-self-check?)
    (void (self-check))
    (run-animation))
