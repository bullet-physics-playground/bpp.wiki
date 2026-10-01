POV-Ray renders each of bpp's exported frames as a single sharp instant, with
no motion blur of its own -- these are two ways to add motion effects
afterward, as a post-processing pass over the rendered PNG frames.

## Motion blur

### Still images

To create a motion blur effect from several images, you can use [ImageMagick](http://www.imagemagick.org). Averaging a handful of consecutive frames together approximates the blur a real camera's shutter would have captured. The following command will create the file ```bricks-motion.png``` from the files ```bricks-240.png```, ```bricks-241.png``` and ```bricks-242.png```:

```bash
$ convert -average bricks-24{0,1,2}.png bricks-motion.png
```

### Movies

For a smoother slow-motion effect across a whole animation (rather than one blurred still), see the [slowmoVideo](https://github.com/slowmoVideo) project, which interpolates new in-between frames using optical flow instead of simply slowing playback down.
---
*[Bullet Physics Playground](https://github.com/bullet-physics-playground/bpp) | [Documentation Wiki](https://github.com/bullet-physics-playground/bpp/wiki)*
