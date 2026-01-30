(asdf:defsystem #:mfiano.lib.gfx.pixel-buffer
  :description "A simple pixel buffer abstraction"
  :author "Michael Fiano <michael.fiano@gmail.com>"
  :license "MIT"
  :homepage "https://github.com/mfiano/mfiano.lib.gfx.pixel-buffer"
  :encoding :utf-8
  :depends-on
  (#:mfiano.lib.base
   #:mfiano.lib.math.scalar)
  :in-order-to ((test-op (test-op #:mfiano.lib.gfx.pixel-buffer/test)))
  :pathname "src"
  :serial t
  :components
  ((:file "pixel-buffer")))

(asdf:defsystem #:mfiano.lib.gfx.pixel-buffer/test
  :description "Unit tests for mfiano.lib.gfx.pixel-buffer"
  :author "Michael Fiano <michael.fiano@gmail.com>"
  :license "MIT"
  :homepage "https://github.com/mfiano/mfiano.lib.gfx.pixel-buffer"
  :encoding :utf-8
  :depends-on
  (#:1am
   #:mfiano.lib.gfx.pixel-buffer)
  :perform (test-op (o c) (symbol-call '#:1am '#:run))
  :pathname "test"
  :serial t
  :components
  ((:file "test")))
