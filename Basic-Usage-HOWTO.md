![00-hello-cmdline.gif](00-hello-cmdline.gif)

Bullet Physics Playground (bpp) simulates physics scenes that are defined as [Lua](https://www.lua.org/) scripts. A minimal scene script only needs to create the objects of the physics world and hand them over to the built-in viewer. The following example — [demo/basic/01-hello-cmdline.lua](https://github.com/bullet-physics-playground/bpp/blob/master/demo/basic/01-hello-cmdline.lua) — drops a red sphere onto a white plane, a classic "hello world" for physics simulations.

#### A white plane in the x-z dimension

Every scene needs a static ground for the dynamic objects to rest on. This plane is the surface the sphere will bounce off:

```lua
p = Plane(0,1,0,0,100)   -- <x,y,z> up vector, mass, dim (for OpenGL preview)
p.col = "#fff"           -- white color
v:add(p)                 -- add it to the bpp view
```

* The first three numbers `(0,1,0)` are the plane's normal vector, pointing up along the y axis. The fourth number, `0`, is the plane's offset along that normal (here the plane passes through the origin), and `100` is the size of the preview quad drawn in the OpenGL window.
* `col` sets the color, either as a CSS-style hex string such as `"#fff"` or as a named color such as `"red"`.
* `v:add(...)` adds the object to the viewer, which owns the physics world and the rendering.

#### A red sphere

Next comes a dynamic body that will fall down and bounce off the plane:

```lua
s = Sphere(1,10)           -- 2 diameter, 10 mass
s.col = "red"
s.pos = btVector3(0,10,0)  -- position the sphere 10 units above the plane
v:add(s)
```

* `Sphere(radius, mass)` creates a sphere with a radius of `1` (a diameter of `2`) and a mass of `10`. Any mass greater than `0` makes it a dynamic body, subject to gravity and collisions.
* `btVector3(x, y, z)` is the Bullet type used for positions, velocities and other three-dimensional values.
* `pos` places the sphere 10 units above the plane, so it starts the simulation in the air.

#### A camera

The camera lets you watch the scene in the OpenGL window. It is configured through the `cam` object of the viewer:

```lua
v.cam.pos  = btVector3(100,100,100)   -- cam position
v.cam.look = btVector3(0,5,0)         -- cam location
```

* `v.cam.pos` is where the camera sits, and `v.cam.look` is the point it looks at.

Run the script inside bpp to watch the sphere drop, hit the plane and bounce back up. You can also tune how the objects behave with physical properties such as `restitution` (bounciness, 0-1) and `friction`; the full demo uses both:

```lua
s.restitution = 0.9  -- bounce strongly
s.friction    = 0.5
```

### Command-line usage

You do not need a display to run bpp. It can simulate a scene headless and print one line per simulation step, which makes it easy to script and to plot.

* Run a 200-step simulation of the demo scene, printing `N X Y Z` (frame number and sphere position) to stdout:

```bash
bpp -n 200 -f demo/basic/01-hello-cmdline.lua
```

* Pipe that output to [gnuplot](https://en.wikipedia.org/wiki/Gnuplot) for an ASCII plot of the sphere's height over time:

```bash
bpp -n 200 -f demo/basic/01-hello-cmdline.lua | gnuplot -e "set terminal dumb; plot for[col=3:3] '/dev/stdin' using 1:col title columnheader(col) with lines"
```

```
  10 **-----+------+------+------+------+------+------+------+------+-----++
     + **   +      +      +      +      +      +      +      +    Y ****** +
   9 ++  *                                                                ++
      |    *                                                                |
   8 ++   **                                                              ++
      |     *                                                               |
   7 ++     *                                                             ++
      |      *                                                              |
   6 ++      *                                                            ++
   5 ++      *         ******                                             ++
      |        *       **     **                                            |
   4 ++       *      *        **                                          ++
      |        **    **         *                                           |
   3 ++        *    *           *      *****                              ++
      |          *  *            **    **    **                             |
   2 ++         * **             *   **      **    *****                  ++
      |          * *              ** **        *  **    **                  |
   1 ++          **               **           ***       ** **            ++
      +      +    * +      +      +**    +      **     +   ** ***************
   0 ++-----+------+------+------+------+------+------+------+------+-----++
     0      20     40     60     80    100    120    140    160    180    200
```

The `Y` line is the height of the sphere: it starts at 10, falls, bounces several times with decreasing amplitude and finally comes to rest on the plane.

* To export each of the 200 frames as a POV-Ray scene description and render them into a 720p animation, run:

```bash
bpp -f demo/basic/01-hello-cmdline.lua -n 200 -e
cd export/01-hello-cmdline
povray +d 01-hello-cmdline.ini[720p] # see 00-hello-cmdline.ini for other presets
```

The `-e` flag writes the exported frames into `export/01-hello-cmdline/`, and `povray` renders them from the generated scene files.

* Combine the rendered PNG frames into a video and play it with [FFmpeg](https://ffmpeg.org/) and [MPlayer](http://www.mplayerhq.hu/design7/news.html). The result looks like [01-hello-cmdline.mkv](https://www.youtube.com/watch?v=gGBJ_ExqB3w):

```bash
ffmpeg -y -framerate 25 -pattern_type glob -i '*.png' -c:v libx264 -preset veryslow -qp 0 -r 25 -pix_fmt yuv420p 'anim.mkv'
mplayer -fs -loop 0 anim.mkv
```

* Or turn the frames into an animated GIF with [ImageMagick®](http://www.imagemagick.org/):

```bash
convert -delay 1 -limit memory 1GiB -loop 0 -layers optimize *.png 01-hello-cmdline.gif
```

### What's next?

* For more demos, see [demo/](https://github.com/bullet-physics-playground/bpp/tree/master/demo).
* Read the [LUA-Bindings-Reference](LUA-Bindings-Reference) for all Lua classes, properties and functions available inside bpp.
* If you are new to the scripting language, [Learn Lua in 15 minutes](http://tylerneylon.com/a/learn-lua/).

---
*[Bullet Physics Playground](https://github.com/bullet-physics-playground/bpp) | [Documentation Wiki](https://github.com/bullet-physics-playground/bpp/wiki)*
