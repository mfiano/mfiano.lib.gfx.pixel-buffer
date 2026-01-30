# mfiano.lib.gfx.pixel-buffer

A tiny, fast "pixel buffer" abstraction: a flat `double-float` array storing pixel tuples as groups of 4 double-floats.

This is intentionally low-level. It exists to be a stable workspace format for graphics/image pipelines, where you want cheap indexed access and predictable layout.

## Data model

A buffer is a 1D `(simple-array double-float (*))` with this layout:

- pixel 0: channels at indices `0..3`
- pixel 1: channels at indices `4..7`
- pixel N: channels at indices `(* N 4) .. (+ (* N 4) 3)`

Channel order is:

- channel0: primary 1
- channel1: primary 2
- channel2: primary 3
- channel3: alpha

Alpha is always clamped to `[0, 1]` when written via `channel3` / `set-alpha` / `set-channels`.

## API

### Types

- `buffer`: A flat `(simple-array double-float (*))`.

- `index`: An array index pointing at the start of a pixel (i.e. 0, 4, 8, ...).

### Constructor

- `(make-buffer count) => buffer`

Allocates a buffer for `count` pixels.

All primaries default to `0d0`, and alpha is initialized to `1d0` for every pixel.

### Accessors

Each accessor reads or writes a single channel:

- `(channel0 buffer index)`
- `(channel1 buffer index)`
- `(channel2 buffer index)`
- `(channel3 buffer index)` (clamped on write)

Setters are `(setf (channelN ...) ...)`.

### Getters

- `(get-channels buffer index) => (values c0 c1 c2 c3)`
- `(get-primaries buffer index) => (values c0 c1 c2)`
- `(get-alpha buffer index) => alpha`

### Setters

- `(set-channels buffer index c0 c1 c2 c3) => (values)`
- `(set-primaries buffer index c0 c1 c2) => (values)`
- `(set-alpha buffer index alpha) => (values)` (clamped)

### Copy helpers

- `(copy-channels in-buffer in-index out-buffer out-index) => (values)`
- `(copy-primaries in-buffer in-index out-buffer out-index) => (values)`
- `(copy-alpha in-buffer in-index out-buffer out-index) => (values)`

These are convenience ops for moving data between buffers without consing.

## Example

```lisp
(let* ((buffer (mfiano.lib.gfx.pixel-buffer:make-buffer 2))
       (index0 0)
       (index1 4))
  (mfiano.lib.gfx.pixel-buffer:set-channels buffer index0 0.1d0 0.2d0 0.3d0 1.0d0)
  (mfiano.lib.gfx.pixel-buffer:set-alpha buffer index1 2.0d0)
  (multiple-value-bind (r g b a) (mfiano.lib.gfx.pixel-buffer:get-channels buffer index0)
    (values r g b a)))
```

## Notes

* Indices are assumed to be valid pixel starts (multiples of 4). This is a performance-oriented library; it does not attempt to defend against every misuse.

## License

Licensed under the MIT License.
