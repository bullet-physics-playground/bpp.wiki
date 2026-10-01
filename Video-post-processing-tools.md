## Motion blur

### Still images

To create a motion blur effect from several images, you can use [ImageMagick](http://www.imagemagick.org). The following command will create the file ```bricks-motion.png``` from the files ```bricks-240.png```, ```bricks-241.png``` and ```bricks-242.png```:

```bash
$ convert -average bricks-24{0,1,2}.png bricks-motion.png
```

### Movies

See the [slowmoVideo](https://github.com/slowmoVideo) project.
---
*[Bullet Physics Playground](https://github.com/bullet-physics-playground/bpp) | [Documentation Wiki](https://github.com/bullet-physics-playground/bpp/wiki)*
