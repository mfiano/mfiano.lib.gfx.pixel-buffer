(in-package #:mfiano.lib.base.pkg)

(define-package #:mfiano.lib.gfx.pixel-buffer
  (:local-nicknames
   (#:s #:mfiano.lib.math.scalar.f64))
  (:use #:mfiano.lib.base.util)
  ;; types
  (:export
   #:buffer
   #:index)
  ;; constructor
  (:export
   #:make-buffer)
  ;; accessors
  (:export
   #:channel0
   #:channel1
   #:channel2
   #:channel3
   #:copy-alpha
   #:copy-channels
   #:copy-primaries
   #:get-alpha
   #:get-channels
   #:get-primaries
   #:set-alpha
   #:set-channels
   #:set-primaries))

(in-package #:mfiano.lib.gfx.pixel-buffer)

(deftype buffer () '(f64-array (*)))
(deftype index () 'array-index)

(define-ftype make-buffer (index) buffer)
(defun make-buffer (count)
  (let ((length (* count 4)))
    (check-type length index)
    (let ((buffer (make-f64-array length)))
      (loop :for i :below length :by 4
            :do (setf (aref buffer (+ i 3)) 1d0))
      buffer)))

(define-ftype channel0 (buffer index) f64)
(declaim (inline channel0))
(defun channel0 (buffer index)
  (aref buffer index))

(define-ftype (setf channel0) (f64 buffer index) f64)
(declaim (inline (setf channel0)))
(defun (setf channel0) (value buffer index)
  (declare (optimize (speed 3)))
  (setf (aref buffer index) value))

(define-ftype channel1 (buffer index) f64)
(declaim (inline channel1))
(defun channel1 (buffer index)
  (aref buffer (+ index 1)))

(define-ftype (setf channel1) (f64 buffer index) f64)
(declaim (inline (setf channel1)))
(defun (setf channel1) (value buffer index)
  (declare (optimize (speed 3)))
  (setf (aref buffer (+ index 1)) value))

(define-ftype channel2 (buffer index) f64)
(declaim (inline channel2))
(defun channel2 (buffer index)
  (aref buffer (+ index 2)))

(define-ftype (setf channel2) (f64 buffer index) f64)
(declaim (inline (setf channel2)))
(defun (setf channel2) (value buffer index)
  (declare (optimize (speed 3)))
  (setf (aref buffer (+ index 2)) value))

(define-ftype channel3 (buffer index) f64)
(declaim (inline channel3))
(defun channel3 (buffer index)
  (aref buffer (+ index 3)))

(define-ftype (setf channel3) (f64 buffer index) f64)
(declaim (inline (setf channel3)))
(defun (setf channel3) (value buffer index)
  (declare (optimize (speed 3)))
  (setf (aref buffer (+ index 3)) (s:clamp value 0d0 1d0)))

(define-ftype get-channels (buffer index) (values f64 f64 f64 f64))
(declaim (inline get-channels))
(defun get-channels (buffer index)
  (values (channel0 buffer index)
          (channel1 buffer index)
          (channel2 buffer index)
          (channel3 buffer index)))

(define-ftype get-primaries (buffer index) (values f64 f64 f64))
(declaim (inline get-primaries))
(defun get-primaries (buffer index)
  (values (channel0 buffer index)
          (channel1 buffer index)
          (channel2 buffer index)))

(define-ftype get-alpha (buffer index) f64)
(declaim (inline get-alpha))
(defun get-alpha (buffer index)
  (channel3 buffer index))

(define-ftype set-channels (buffer index f64 f64 f64 f64) (values))
(declaim (inline set-channels))
(defun set-channels (buffer index c0 c1 c2 c3)
  (declare (optimize (speed 3)))
  (setf (channel0 buffer index) c0
        (channel1 buffer index) c1
        (channel2 buffer index) c2
        (channel3 buffer index) c3)
  (values))

(define-ftype set-primaries (buffer index f64 f64 f64) (values))
(declaim (inline set-primaries))
(defun set-primaries (buffer index c0 c1 c2)
  (declare (optimize (speed 3)))
  (setf (channel0 buffer index) c0
        (channel1 buffer index) c1
        (channel2 buffer index) c2)
  (values))

(define-ftype set-alpha (buffer index f64) (values))
(declaim (inline set-alpha))
(defun set-alpha (buffer index alpha)
  (declare (optimize (speed 3)))
  (setf (channel3 buffer index) alpha)
  (values))

(define-ftype copy-channels (buffer index buffer index) (values))
(declaim (inline copy-channels))
(defun copy-channels (in-buffer in-index out-buffer out-index)
  (declare (optimize (speed 3)))
  (multiple-value-bind (c0 c1 c2 c3) (get-channels in-buffer in-index)
    (set-channels out-buffer out-index c0 c1 c2 c3)
    (values)))

(define-ftype copy-primaries (buffer index buffer index) (values))
(declaim (inline copy-primaries))
(defun copy-primaries (in-buffer in-index out-buffer out-index)
  (declare (optimize (speed 3)))
  (multiple-value-bind (c0 c1 c2) (get-primaries in-buffer in-index)
    (set-primaries out-buffer out-index c0 c1 c2)
    (values)))

(define-ftype copy-alpha (buffer index buffer index) (values))
(declaim (inline copy-alpha))
(defun copy-alpha (in-buffer in-index out-buffer out-index)
  (declare (optimize (speed 3)))
  (set-alpha out-buffer out-index (get-alpha in-buffer in-index))
  (values))
