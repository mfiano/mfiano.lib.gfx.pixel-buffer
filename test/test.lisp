(in-package #:mfiano.lib.base.pkg)

(define-package #:mfiano.lib.gfx.pixel-buffer/test
  (:local-nicknames
   (#:pb #:mfiano.lib.gfx.pixel-buffer))
  (:use #:mfiano.lib.base.util #:1am))

(in-package #:mfiano.lib.gfx.pixel-buffer/test)

(test pixel-buffer.api.make-buffer.zero
  (let ((buffer (pb:make-buffer 0)))
    (is (= (length buffer) 0))))

(test pixel-buffer.api.make-buffer.alpha-init
  (let ((buffer (pb:make-buffer 3)))
    (is (= (length buffer) 12))
    (is (= (aref buffer 0) 0d0))
    (is (= (aref buffer 1) 0d0))
    (is (= (aref buffer 2) 0d0))
    (is (= (aref buffer 3) 1d0))
    (is (= (aref buffer 4) 0d0))
    (is (= (aref buffer 5) 0d0))
    (is (= (aref buffer 6) 0d0))
    (is (= (aref buffer 7) 1d0))
    (is (= (aref buffer 8) 0d0))
    (is (= (aref buffer 9) 0d0))
    (is (= (aref buffer 10) 0d0))
    (is (= (aref buffer 11) 1d0))))

(test pixel-buffer.api.channel-accessors
  (let ((buffer (pb:make-buffer 1))
        (index 0))
    (setf (pb:channel0 buffer index) 0.25d0
          (pb:channel1 buffer index) 0.5d0
          (pb:channel2 buffer index) 0.75d0
          (pb:channel3 buffer index) 0.125d0)
    (is (= (pb:channel0 buffer index) 0.25d0))
    (is (= (pb:channel1 buffer index) 0.5d0))
    (is (= (pb:channel2 buffer index) 0.75d0))
    (is (= (pb:channel3 buffer index) 0.125d0))))

(test pixel-buffer.api.alpha-clamps
  (let ((buffer (pb:make-buffer 1))
        (index 0))
    (setf (pb:channel3 buffer index) -10d0)
    (is (= (pb:channel3 buffer index) 0d0))
    (setf (pb:channel3 buffer index) 10d0)
    (is (= (pb:channel3 buffer index) 1d0))
    (setf (pb:channel3 buffer index) 0.6d0)
    (is (= (pb:channel3 buffer index) 0.6d0))))

(test pixel-buffer.api.getters
  (let ((buffer (pb:make-buffer 1))
        (index 0))
    (pb:set-channels buffer index 1d0 2d0 3d0 0.4d0)
    (multiple-value-bind (c0 c1 c2 c3) (pb:get-channels buffer index)
      (is (= c0 1d0))
      (is (= c1 2d0))
      (is (= c2 3d0))
      (is (= c3 0.4d0)))
    (multiple-value-bind (c0 c1 c2) (pb:get-primaries buffer index)
      (is (= c0 1d0))
      (is (= c1 2d0))
      (is (= c2 3d0)))
    (is (= (pb:get-alpha buffer index) 0.4d0))))

(test pixel-buffer.api.setters
  (let ((buffer (pb:make-buffer 2)))
    (pb:set-channels buffer 0 10d0 20d0 30d0 2d0)
    (multiple-value-bind (c0 c1 c2 c3) (pb:get-channels buffer 0)
      (is (= c0 10d0))
      (is (= c1 20d0))
      (is (= c2 30d0))
      (is (= c3 1d0)))
    (pb:set-alpha buffer 0 -1d0)
    (is (= (pb:get-alpha buffer 0) 0d0))
    (pb:set-primaries buffer 4 7d0 8d0 9d0)
    (multiple-value-bind (c0 c1 c2 c3) (pb:get-channels buffer 4)
      (is (= c0 7d0))
      (is (= c1 8d0))
      (is (= c2 9d0))
      (is (= c3 1d0)))))

(test pixel-buffer.api.copy-channels
  (let ((src (pb:make-buffer 2))
        (dst (pb:make-buffer 2)))
    (pb:set-channels src 0 1d0 2d0 3d0 0.25d0)
    (pb:set-channels dst 4 9d0 9d0 9d0 0.9d0)
    (pb:copy-channels src 0 dst 4)
    (multiple-value-bind (c0 c1 c2 c3) (pb:get-channels dst 4)
      (is (= c0 1d0))
      (is (= c1 2d0))
      (is (= c2 3d0))
      (is (= c3 0.25d0)))))

(test pixel-buffer.api.copy-primaries-and-alpha
  (let ((src (pb:make-buffer 1))
        (dst (pb:make-buffer 1))
        (index 0))
    (pb:set-channels src index 4d0 5d0 6d0 0.1d0)
    (pb:set-channels dst index 1d0 2d0 3d0 0.9d0)
    (pb:copy-primaries src index dst index)
    (multiple-value-bind (c0 c1 c2 c3) (pb:get-channels dst index)
      (is (= c0 4d0))
      (is (= c1 5d0))
      (is (= c2 6d0))
      (is (= c3 0.9d0)))
    (pb:copy-alpha src index dst index)
    (is (= (pb:get-alpha dst index) 0.1d0))))
