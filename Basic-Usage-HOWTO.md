#### a Plane

```lua
p = Plane(0,1,0,0,100)   -- <x,y,z> up vector, mass, dim (for OpenGL preview)
p.col = "#ff0000"        -- red color
v:add(p)                 -- add it to the view
```

#### a Sphere

```lua
s = Sphere(1,10)           -- 1 diameter, 10 mass
s.pos = btVector3(0,10,0)  -- position the sphere 10 units above the plane
v:add(s)
```

#### a Camera

```lua
v.cam.pos  = btVector3(100,100,100)   -- cam position
v.cam.look = btVector3(0,5,0)         -- cam location
```

### Basic demos

See https://github.com/bullet-physics-playground/bpp/tree/master/demo#contents

### Lua Newbies

* [Learn Lua in 15 minutes](http://tylerneylon.com/a/learn-lua/)