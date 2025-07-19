* [Viewer](https://github.com/bullet-physics-playground/bpp/blob/master/src/viewer.cpp#L87-L140) - instance ```v``` in the LUA script editor

#### Objects

Base class [Object](https://github.com/bullet-physics-playground/bpp/blob/master/src/objects/object.cpp#L89-L171), derived classes:
* [Sphere](https://github.com/bullet-physics-playground/bpp/blob/master/src/objects/sphere.cpp#L57-L65)
* [Cube](https://github.com/bullet-physics-playground/bpp/blob/master/src/objects/cube.cpp#L57-L65)
* [Cylinder](https://github.com/bullet-physics-playground/bpp/blob/master/src/objects/cylinder.cpp#L54-L69)
* [Plane](https://github.com/bullet-physics-playground/bpp/blob/master/src/objects/plane.cpp#L56-L67)

Base class [Mesh](https://github.com/bullet-physics-playground/bpp/blob/master/src/objects/mesh.cpp#L123-L128) derived classes:
* [OpenSCAD](https://github.com/bullet-physics-playground/bpp/blob/master/src/objects/openscad.cpp#L88-L93)

#### Bullet Physics bindings

* [src/lua_bullet.cpp](https://github.com/bullet-physics-playground/bpp/blob/master/src/lua_bullet.cpp)
* [https://pybullet.org/Bullet/BulletFull](https://pybullet.org/Bullet/BulletFull/)

#### To get a listing of all registered classes, run

```bash
for c in $(bpp -f demo/basic/02-luabind.lua -l "classes()"); do echo $c; bpp -f demo/basic/02-luabind.lua -l "info($c())"; done
```

#### To get a listing of all functions and properties of the class ```Cam```, run

```bash
bpp -f demo/basic/02-luabind.lua -l "info(Cam())"
```