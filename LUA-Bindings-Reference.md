* [Viewer](https://github.com/bullet-physics-playground/bpp/blob/master/src/viewer.cpp#L298-L521) - instance `v` in the LUA script editor

#### Objects

Base class [Object](https://github.com/bullet-physics-playground/bpp/blob/master/src/objects/object.cpp#L165-L262), derived classes:
* [Sphere](https://github.com/bullet-physics-playground/bpp/blob/master/src/objects/sphere.cpp#L61-L71)
* [Cube](https://github.com/bullet-physics-playground/bpp/blob/master/src/objects/cube.cpp#L66-L77)
* [Cylinder](https://github.com/bullet-physics-playground/bpp/blob/master/src/objects/cylinder.cpp#L63-L74)
* [Plane](https://github.com/bullet-physics-playground/bpp/blob/master/src/objects/plane.cpp#L113-L130)
* [Triangle](https://github.com/bullet-physics-playground/bpp/blob/master/src/objects/triangle.cpp#L66-L79)
* [Cone](https://github.com/bullet-physics-playground/bpp/blob/master/src/objects/cone.cpp#L72-L84)
* [SoftBody](https://github.com/bullet-physics-playground/bpp/blob/master/src/objects/softbody.cpp#L93-L149) - a Bullet `btSoftBody` cloth patch (see [RigidSoftContact](https://github.com/bullet-physics-playground/bpp/blob/master/src/objects/rigidsoftcontact.cpp#L36-L49) below for its rigid-body contact reports)
* [Terrain](https://github.com/bullet-physics-playground/bpp/blob/master/src/objects/terrain.cpp#L206-L224) - a static `btBvhTriangleMeshShape` built up triangle by triangle, with optional per-triangle colour overrides

Base class [Mesh](https://github.com/bullet-physics-playground/bpp/blob/master/src/objects/mesh.cpp#L357-L374) derived classes:
* [OpenSCAD](https://github.com/bullet-physics-playground/bpp/blob/master/src/objects/openscad.cpp#L191-L198)

Every Object (and so every class above) can also be wrapped in an image texture (`obj.tex = "ball8.jpeg"`), made partially transparent (`obj.transparency = 0.5`), or excluded from collision detection entirely (`obj.collides = false`) - see Object's own properties below.

#### Helper classes

* [Cam](https://github.com/bullet-physics-playground/bpp/blob/master/src/objects/cam.cpp#L84-L128)
* [Palette](https://github.com/bullet-physics-playground/bpp/blob/master/src/objects/palette.cpp#L115-L124)
* [QColor](https://github.com/bullet-physics-playground/bpp/blob/master/src/viewer.cpp#L475-L484)
* [JoystickInfo](https://github.com/bullet-physics-playground/bpp/blob/master/src/viewer.cpp#L492-L509)
* [SpaceNavigatorAxes](https://github.com/bullet-physics-playground/bpp/blob/master/src/viewer.cpp#L511-L520)
* [RigidSoftContact](https://github.com/bullet-physics-playground/bpp/blob/master/src/objects/rigidsoftcontact.cpp#L36-L49) - one row of `SoftBody:getContact(i)`, describing a soft-body node's contact against a rigid body

Sound effects (ticks, tocks, bells, ...) are loaded and played through the Viewer instance `v` itself (`v:loadSound()`/`v:playSound()`) rather than a dedicated Sound class - see Viewer's methods below. Likewise, per-step rigid-body contacts are read through `v:eachContact(function)`, not a bound contact-manifold class.

#### Light sources

POV-Ray's light sources, made in a script and added with `v:add` (taken out with `v:remove`); they light the 3D view and are written into every exported frame. When a script adds lights of its own, bpp's two default lights (`v.glLight0`, `glLight1`) are off, in the view and in the render. Base class [Light](https://github.com/bullet-physics-playground/bpp/blob/test-harness/src/objects/light.cpp#L119-L142), derived classes:
* [PointLight](https://github.com/bullet-physics-playground/bpp/blob/test-harness/src/objects/light.cpp#L143-L146) - shines all round from a point
* [SpotLight](https://github.com/bullet-physics-playground/bpp/blob/test-harness/src/objects/light.cpp#L147-L154) - a cone: full strength within `radius` degrees, gone by `falloff`
* [CylinderLight](https://github.com/bullet-physics-playground/bpp/blob/test-harness/src/objects/light.cpp#L155-L162) - a round beam of parallel light, `radius` and `falloff` in units
* [ParallelLight](https://github.com/bullet-physics-playground/bpp/blob/test-harness/src/objects/light.cpp#L163-L167) - light from one direction everywhere, as the sun's
* [AreaLight](https://github.com/bullet-physics-playground/bpp/blob/test-harness/src/objects/light.cpp#L168-L170) - a point light spread over an area, for soft shadows in POV-Ray

Any kind can also be an area light, and any kind a [LightSys](https://github.com/bullet-physics-playground/bpp/blob/test-harness/includes/bpp_lightsys.inc) lamp (`lumens`). Demos: [demo/lights](https://github.com/bullet-physics-playground/bpp/tree/test-harness/demo/lights); how the view shows each kind: [LIGHTS.md](https://github.com/bullet-physics-playground/bpp/blob/test-harness/LIGHTS.md). (These are on the `test-harness` branch for now.)

#### Bullet Physics bindings

* [src/lua_bullet.cpp](https://github.com/bullet-physics-playground/bpp/blob/master/src/lua_bullet.cpp) - the entry point; the registrations themselves are split across [lua_bullet_1.cpp](https://github.com/bullet-physics-playground/bpp/blob/master/src/lua_bullet_1.cpp)-[lua_bullet_4.cpp](https://github.com/bullet-physics-playground/bpp/blob/master/src/lua_bullet_4.cpp) / [https://pybullet.org/Bullet/BulletFull](https://pybullet.org/Bullet/BulletFull/)

## registered classes

### BPP classes
* [Viewer](https://github.com/bullet-physics-playground/bpp/blob/master/src/viewer.cpp#L298-L521)
* [Object](https://github.com/bullet-physics-playground/bpp/blob/master/src/objects/object.cpp#L165-L262)
* [Sphere](https://github.com/bullet-physics-playground/bpp/blob/master/src/objects/sphere.cpp#L61-L71)
* [Cube](https://github.com/bullet-physics-playground/bpp/blob/master/src/objects/cube.cpp#L66-L77)
* [Cylinder](https://github.com/bullet-physics-playground/bpp/blob/master/src/objects/cylinder.cpp#L63-L74)
* [Plane](https://github.com/bullet-physics-playground/bpp/blob/master/src/objects/plane.cpp#L113-L130)
* [Triangle](https://github.com/bullet-physics-playground/bpp/blob/master/src/objects/triangle.cpp#L66-L79)
* [Cone](https://github.com/bullet-physics-playground/bpp/blob/master/src/objects/cone.cpp#L72-L84)
* [Mesh](https://github.com/bullet-physics-playground/bpp/blob/master/src/objects/mesh.cpp#L357-L374)
* [OpenSCAD](https://github.com/bullet-physics-playground/bpp/blob/master/src/objects/openscad.cpp#L191-L198)
* [SoftBody](https://github.com/bullet-physics-playground/bpp/blob/master/src/objects/softbody.cpp#L93-L149)
* [RigidSoftContact](https://github.com/bullet-physics-playground/bpp/blob/master/src/objects/rigidsoftcontact.cpp#L36-L49)
* [Terrain](https://github.com/bullet-physics-playground/bpp/blob/master/src/objects/terrain.cpp#L206-L224)
* [Cam](https://github.com/bullet-physics-playground/bpp/blob/master/src/objects/cam.cpp#L84-L128)
* [Palette](https://github.com/bullet-physics-playground/bpp/blob/master/src/objects/palette.cpp#L115-L124)
* [QColor](https://github.com/bullet-physics-playground/bpp/blob/master/src/viewer.cpp#L475-L484)
* [JoystickInfo](https://github.com/bullet-physics-playground/bpp/blob/master/src/viewer.cpp#L492-L509)
* [SpaceNavigatorAxes](https://github.com/bullet-physics-playground/bpp/blob/master/src/viewer.cpp#L511-L520)
* [Light](https://github.com/bullet-physics-playground/bpp/blob/test-harness/src/objects/light.cpp#L119-L142)
* [PointLight](https://github.com/bullet-physics-playground/bpp/blob/test-harness/src/objects/light.cpp#L143-L146)
* [SpotLight](https://github.com/bullet-physics-playground/bpp/blob/test-harness/src/objects/light.cpp#L147-L154)
* [CylinderLight](https://github.com/bullet-physics-playground/bpp/blob/test-harness/src/objects/light.cpp#L155-L162)
* [ParallelLight](https://github.com/bullet-physics-playground/bpp/blob/test-harness/src/objects/light.cpp#L163-L167)
* [AreaLight](https://github.com/bullet-physics-playground/bpp/blob/test-harness/src/objects/light.cpp#L168-L170)

### Bullet Physics classes
* [btBoxShape](https://pybullet.org/Bullet/BulletFull/classbtBoxShape.html)
* [btConeShape](https://pybullet.org/Bullet/BulletFull/classbtConeShape.html)
* [btRigidBody](https://pybullet.org/Bullet/BulletFull/classbtRigidBody.html)
* [btTransform](https://pybullet.org/Bullet/BulletFull/classbtTransform.html)
* [btWheelInfo](https://pybullet.org/Bullet/BulletFull/classbtWheelInfo.html)
* [btConeShapeX](https://pybullet.org/Bullet/BulletFull/classbtConeShapeX.html)
* [btConeShapeZ](https://pybullet.org/Bullet/BulletFull/classbtConeShapeZ.html)
* [btEmptyShape](https://pybullet.org/Bullet/BulletFull/classbtEmptyShape.html)
* [btQuaternion](https://pybullet.org/Bullet/BulletFull/classbtQuaternion.html)
* [btConvexShape](https://pybullet.org/Bullet/BulletFull/classbtConvexShape.html)
* [btMotionState](https://pybullet.org/Bullet/BulletFull/classbtMotionState.html)
* [btSphereShape](https://pybullet.org/Bullet/BulletFull/classbtSphereShape.html)
* [btCapsuleShape](https://pybullet.org/Bullet/BulletFull/classbtCapsuleShape.html)
* [btConcaveShape](https://pybullet.org/Bullet/BulletFull/classbtConcaveShape.html)
* [btTriangleMesh](https://pybullet.org/Bullet/BulletFull/classbtTriangleMesh.html)
* [btCapsuleShapeX](https://pybullet.org/Bullet/BulletFull/classbtCapsuleShapeX.html)
* [btCapsuleShapeZ](https://pybullet.org/Bullet/BulletFull/classbtCapsuleShapeZ.html)
* [btCompoundShape](https://pybullet.org/Bullet/BulletFull/classbtCompoundShape.html)
* [btCylinderShape](https://pybullet.org/Bullet/BulletFull/classbtCylinderShape.html)
* [btTriangleShape](https://pybullet.org/Bullet/BulletFull/classbtTriangleShape.html)
* [btBU_Simplex1to4](https://pybullet.org/Bullet/BulletFull/classbtBU_Simplex1to4.html)
* [btCollisionShape](https://pybullet.org/Bullet/BulletFull/classbtCollisionShape.html)
* [btCylinderShapeX](https://pybullet.org/Bullet/BulletFull/classbtCylinderShapeX.html)
* [btCylinderShapeZ](https://pybullet.org/Bullet/BulletFull/classbtCylinderShapeZ.html)
* [btRaycastVehicle](https://pybullet.org/Bullet/BulletFull/classbtRaycastVehicle.html)
* [btCollisionObject](https://pybullet.org/Bullet/BulletFull/classbtCollisionObject.html)
* [btConvexHullShape](https://pybullet.org/Bullet/BulletFull/classbtConvexHullShape.html)
* [btHingeConstraint](https://pybullet.org/Bullet/BulletFull/classbtHingeConstraint.html)
* [btTriangleShapeEx](https://pybullet.org/Bullet/BulletFull/classbtTriangleShapeEx.html)
* [btTypedConstraint](https://pybullet.org/Bullet/BulletFull/classbtTypedConstraint.html)
* [btGImpactMeshShape](https://pybullet.org/Bullet/BulletFull/classbtGImpactMeshShape.html)
* [btMultiSphereShape](https://pybullet.org/Bullet/BulletFull/classbtMultiSphereShape.html)
* [btSliderConstraint](https://pybullet.org/Bullet/BulletFull/classbtSliderConstraint.html)
* [btVehicleRaycaster](https://pybullet.org/Bullet/BulletFull/classbtVehicleRaycaster.html)
* [btDefaultMotionState](https://pybullet.org/Bullet/BulletFull/classbtDefaultMotionState.html)
* [btTetrahedronShapeEx](https://pybullet.org/Bullet/BulletFull/classbtTetrahedronShapeEx.html)
* [btConvexInternalShape](https://pybullet.org/Bullet/BulletFull/classbtConvexInternalShape.html)
* [btUniformScalingShape](https://pybullet.org/Bullet/BulletFull/classbtUniformScalingShape.html)
* [btUniversalConstraint](https://pybullet.org/Bullet/BulletFull/classbtUniversalConstraint.html)
* [btGearConstraint](https://pybullet.org/Bullet/BulletFull/classbtGearConstraint.html)
* [btFixedConstraint](https://pybullet.org/Bullet/BulletFull/classbtFixedConstraint.html)
* [btHinge2Constraint](https://pybullet.org/Bullet/BulletFull/classbtHinge2Constraint.html)
* [btGeneric6DofSpring2Constraint](https://pybullet.org/Bullet/BulletFull/classbtGeneric6DofSpring2Constraint.html)
* [btConeTwistConstraint](https://pybullet.org/Bullet/BulletFull/classbtConeTwistConstraint.html)
* [btGImpactShapeInterface](https://pybullet.org/Bullet/BulletFull/classbtGImpactShapeInterface.html)
* [btGeneric6DofConstraint](https://pybullet.org/Bullet/BulletFull/classbtGeneric6DofConstraint.html)
* [btPoint2PointConstraint](https://pybullet.org/Bullet/BulletFull/classbtPoint2PointConstraint.html)
* [btPolyhedralConvexShape](https://pybullet.org/Bullet/BulletFull/classbtPolyhedralConvexShape.html)
* [btStridingMeshInterface](https://pybullet.org/Bullet/BulletFull/classbtStridingMeshInterface.html)
* [btConvexTriangleMeshShape](https://pybullet.org/Bullet/BulletFull/classbtConvexTriangleMeshShape.html)
* [btStaticPlaneShape](https://pybullet.org/Bullet/BulletFull/classbtStaticPlaneShape.html)
* [btTriangleMeshShape](https://pybullet.org/Bullet/BulletFull/classbtTriangleMeshShape.html)
* [btBvhTriangleMeshShape](https://pybullet.org/Bullet/BulletFull/classbtBvhTriangleMeshShape.html)
* [btDefaultVehicleRaycaster](https://pybullet.org/Bullet/BulletFull/classbtDefaultVehicleRaycaster.html)
* [btTriangleIndexVertexArray](https://pybullet.org/Bullet/BulletFull/classbtTriangleIndexVertexArray.html)
* [btGeneric6DofSpringConstraint](https://pybullet.org/Bullet/BulletFull/classbtGeneric6DofSpringConstraint.html)
* [btConvexInternalAabbCachingShape](https://pybullet.org/Bullet/BulletFull/classbtConvexInternalAabbCachingShape.html)
* [btHingeAccumulatedAngleConstraint](https://pybullet.org/Bullet/BulletFull/classbtHingeAccumulatedAngleConstraint.html)
* [btPolyhedralConvexAabbCachingShape](https://pybullet.org/Bullet/BulletFull/classbtPolyhedralConvexAabbCachingShape.html)
* [btAABB](https://pybullet.org/Bullet/BulletFull/classbtAABB.html)
* [btVector3](https://pybullet.org/Bullet/BulletFull/classbtVector3.html)
* [btVector4](https://pybullet.org/Bullet/BulletFull/classbtVector4.html)
* [btMatrix3x3](https://pybullet.org/Bullet/BulletFull/classbtMatrix3x3.html)
* [btRigidBodyConstructionInfo](https://pybullet.org/Bullet/BulletFull/classbtRigidBodyConstructionInfo.html)
* [btVehicleTuning](https://pybullet.org/Bullet/BulletFull/classbtVehicleTuning.html)
* [Camera](https://github.com/bullet-physics-playground/bpp/blob/master/src/objects/cam.cpp#L87-L90) (qglviewer::Camera, the base class [Cam](https://github.com/bullet-physics-playground/bpp/blob/master/src/objects/cam.cpp#L84-L128) extends)

## class details

### BPP classes

* **Viewer**
  * the 3D view: it owns the Bullet world, the Lua state and the scene; scripts reach it as the global `v`
  * constructors:
      * Viewer()
  * methods:
    * setCam(Cam*)
    * getCam() -> Cam*
    * add(Object*)
    * add(table) - adds every Object in a Lua array table in one call, e.g. `v:add({sphere1, sphere2, cube1})`
    * remove(Object*) -> Object*
    * add(Light*) - adds a light (PointLight, SpotLight ...); bpp keeps the script's handle, so the light stays the script's to change as it runs. Adding one twice is harmless
    * remove(Light*) -> Light* - takes a light out; the script can change it and add it again
    * setTau(btScalar) - overall constraint solver Tau (see [Stepping the World](https://web.archive.org/web/20180103005719/http://bulletphysics.org/mediawiki-1.5.8/index.php/Stepping_the_World) -- bulletphysics.org itself now just redirects to a parked page, so this links to the last live archived copy)
    * setErp(btScalar)
    * setErp2(btScalar)
    * setCfm(btScalar)
    * setSolverIterations(int) - how many iterations the constraint solver runs per step
    * eachContact(function) - calls `fn(objA, objB, px, py, pz, nx, ny, nz, distance, impulse)` once per live contact point in every active collision manifold (world-space position/normal, `distance` negative when interpenetrating, `impulse` the solver's previous-step magnitude); `objA`/`objB` are nil for a collision body the viewer does not own
    * addConstraint(btTypedConstraint*)
    * removeConstraint(btTypedConstraint*) -> btTypedConstraint*
    * createVehicleRaycaster() -> btVehicleRaycaster*
    * addVehicle(btRaycastVehicle*)
    * addShortcut(string, function)
    * removeShortcut(string)
    * preStart(function)
    * preDraw(function)
    * postDraw(function)
    * preSim(function)
    * postSim(function)
    * preStop(function)
    * onCommand(function)
    * onJoystick(function)
    * onKey(function)
    * onSpaceNavigator(function)
    * cycleObject(function)
    * onParamChanged(function)
    * addParam(string name, QVariant value) - registers a live-tunable script param
    * addParam(string name, QVariant value, string comment) - same, with a tooltip description
    * addParam(string name, btScalar value, btScalar min, btScalar max) - as a bounded slider
    * addParam(string name, btScalar value, btScalar min, btScalar max, btScalar step) - same, with a slider step size
    * addParam(string name, btScalar value, btScalar min, btScalar max, btScalar step, string comment) - same, with a tooltip description
    * getParam(string name) -> QVariant
    * getParams() -> table&lt;string, QVariant&gt;
    * getTime() -> btScalar - monotonic wall-clock seconds since the viewer was constructed (unlike Lua's `os.clock()`, which reports CPU time and barely advances while idling between frames)
    * stepSimulation(btScalar timeStep, int maxSubSteps, btScalar fixedTimeStep) -> int - manually steps the physics world (same as bpp's own per-frame step), returning the number of substeps taken; for a script stepping part of its scene at its own rate, call from preSim/postSim
    * loadSound(string path) -> int - loads a WAV (or MP3, via mpg123) for later playback, returning an id for playSound(), or -1 if no audio device is available or the file failed to load; loading the same path twice returns the same id
    * playSound(int id) - plays a sound loaded with loadSound(), starting immediately; a no-op for an invalid id or when no audio device is available. While POV-Ray export is on, the sound is also mixed into the exported scene's audio track
    * playSound(int id, double volume) - as playSound(id), at a volume from 0 (silent) to 1 (full)
    * setHelpText(string) - sets the text shown in the "Shortcuts" dock panel, typically listing the script's own addShortcut() bindings
    * savePrefs()
    * loadPrefs()
    * clearDebugText()
    * quickRender(string)
  * properties:
      * cam Cam*
      * gravity btVector3
      * animationPeriod - the GUI's animation timer interval, in ms
      * shadowLight Light* - the light casting the shadow in the view: one the script added (shown whatever its strength; a shadowless one casts none, as in POV-Ray); nil (to begin with): the strongest at the camera that isn't shadowless
      * showLights bool - draws a marker for each light the script adds (View > Show Lights; on to begin with): a star in its colour, and a spot's cone, a cylinder's beam at its width, a parallel light's arrow, an area light's outline
      * showConstraints bool - toggles the [constraint debug-draw overlay](https://github.com/bullet-physics-playground/bpp/blob/master/src/viewer.cpp#L2805-L2994) (orange axes/points/frames on every added btTypedConstraint)
      * snMode int - SpaceNavigator 3D-mouse navigation mode
      * snLockHorizon bool
      * snAutoFlySpeed bool
      * snShowOrbitAxis bool
      * snZoomForward bool
      * snPanZoom bool
      * timeStep btScalar
      * maxSubSteps int
      * fixedTimeStep btScalar
      * glShininess btScalar
      * glSpecularColor btVector4
      * glLight0 btVector4
      * glLight1 btVector4
      * glAmbient btVector3 / btScalar (percent)
      * glDiffuse btVector4 / btScalar (percent)
      * glSpecular btVector4 / btScalar (percent)
      * glModelAmbient btVector4 / btScalar (percent)
      * pre_sdl string
      * post_sdl string
      * pov_settings string
  * operators: tostring

* **Object**
  * the base class for everything placed in a bpp scene: its physics body, its appearance, and how it is exported to POV-Ray. Every shape below (Sphere, Cube, Cylinder, Plane, Triangle, Cone, Mesh/OpenSCAD, SoftBody, Terrain) inherits all of these constructors, methods, properties and operators in addition to its own
  * constructors:
      * Object()
      * Object(QObject*)
      * Object(QObject*, btScalar)
  * methods:
    * setColor(QColor)
    * setColor(string)
    * setColor(int, int, int)
    * getRigidBody() -> btRigidBody*
    * setRigidBody(btRigidBody*)
    * getCollisionShape() -> btCollisionShape*
    * setCollisionShape(btCollisionShape*)
    * setRenderFunction(function)
    * getRenderFunction() -> function
    * toPOV() -> string
  * properties:
      * color QColor
      * col string
      * transparency btScalar - 0.0 fully opaque, 1.0 fully transparent; matches POV-Ray's own rgbt transmit channel directly
      * collides bool - whether the object takes part in collision detection at all; set false before `v:add()` to put it in no collision group, for show-only objects that should cost nothing in collision detection
      * tex string - wraps an image file round the object (e.g. `obj.tex = "ball8.jpeg"`), shown in the interactive view and exported as a POV-Ray `image_map`; replaces the object's colour rather than tinting it, same as `image_map` replaces a pigment. The file is looked for beside the script first, then in bpp's own `includes` directory (also where POV-Ray looks); set to an empty string to go back to the object's colour
      * pos btVector3
      * trans btTransform
      * mass btScalar
      * vel btVector3
      * friction btScalar
      * restitution btScalar
      * damp_lin btScalar
      * damp_ang btScalar
      * pov_export bool
      * pre_sdl string
      * sdl string
      * post_sdl string
      * body btRigidBody*
      * shape btCollisionShape*
      * render function
      * pov string (read-only)
  * operators: tostring

* **Sphere** (inherits Object)
  * a sphere, centred on its own origin; backed by a Bullet btSphereShape and exported as a POV-Ray `sphere`
  * constructors:
      * Sphere()
      * Sphere(btScalar radius)
      * Sphere(btScalar radius, btScalar mass)
  * properties:
      * radius btScalar
  * operators: tostring

* **Cube** (inherits Object)
  * a rectangular box, centred on its own origin; backed by a Bullet btBoxShape, drawn as a solid cube scaled to its dimensions and exported as a POV-Ray `box`
  * constructors:
      * Cube()
      * Cube(btScalar w, btScalar h, btScalar d, btScalar mass)
      * Cube(btVector3 dimensions)
      * Cube(btVector3 dimensions, btScalar mass)
  * operators: tostring

* **Cylinder** (inherits Object)
  * a cylinder, centred on its own origin; backed by a Bullet btCylinderShape and exported as a POV-Ray `cylinder`
  * constructors:
      * Cylinder()
      * Cylinder(btVector3 dimensions)
      * Cylinder(btVector3 dimensions, btScalar mass)
      * Cylinder(btScalar radius, btScalar depth)
      * Cylinder(btScalar radius, btScalar depth, btScalar mass)
  * a `tex` image wraps axially around the barrel (its own `povPigment()` override maps the image around the cylinder's length, rather than the generic per-object mapping other shapes get)
  * operators: tostring

* **Plane** (inherits Object)
  * an infinite plane, usually the ground; backed by a Bullet btStaticPlaneShape, given as a normal vector and a distance from the origin along it
  * constructors:
      * Plane()
      * Plane(btScalar nx)
      * Plane(btScalar nx, btScalar ny)
      * Plane(btScalar nx, btScalar ny, btScalar nz)
      * Plane(btScalar nx, btScalar ny, btScalar nz, btScalar nConst)
      * Plane(btScalar nx, btScalar ny, btScalar nz, btScalar nConst, btScalar size)
      * Plane(btVector3 normal, btScalar nConst, btScalar size)
  * `size` only affects how large a square the interactive view draws (the collision shape is truly infinite either way)
  * operators: tostring

* **Triangle** (inherits Object)
  * one triangle, given by its three corners; exported as a POV-Ray `triangle`. Useful for building a surface out of individual faces, or as a thin static collider
  * constructors:
      * Triangle()
      * Triangle(btVector3 p0, btVector3 p1, btVector3 p2)
      * Triangle(btVector3 p0, btVector3 p1, btVector3 p2, btScalar mass)
  * operators: tostring

* **Cone** (inherits Object)
  * a cone standing on the y axis, apex upwards; backed by a Bullet btConeShape and exported as a POV-Ray `cone`
  * constructors:
      * Cone()
      * Cone(btScalar radius)
      * Cone(btScalar radius, btScalar height)
      * Cone(btScalar radius, btScalar height, btScalar mass)
  * properties:
      * radius btScalar
      * height btScalar
  * operators: tostring

* **Mesh** (inherits Object)
  * a triangle mesh loaded from a model file via assimp, so anything assimp supports can be dropped into a scene; collided against with a Bullet btGImpactMeshShape, which unlike Terrain's BVH shape also works for a mesh that moves. Geometry is shared: several Mesh objects loading the same file reuse one cached, reference-counted copy rather than each parsing and building their own
  * constructors:
      * Mesh()
      * Mesh(string filename)
      * Mesh(string filename, bool centerOfMass)
      * Mesh(string filename, btScalar mass)
      * Mesh(string filename, btScalar mass, bool centerOfMass)
  * `centerOfMass`, when true, recenters the loaded geometry on its own centre of mass rather than the model file's origin, so it spins/balances the way a real object of that shape would
  * properties:
      * shape btGImpactMeshShape*
      * mesh btTriangleMesh*
  * operators: tostring

* **OpenSCAD** (inherits Mesh)
  * a Mesh whose geometry is produced by running [OpenSCAD](http://www.openscad.org/) on an SDL script at script-load time, then loading the resulting STL -- lets a script describe a shape parametrically (loops, booleans, `linear_extrude`, ...) instead of hand-building a mesh file
  * constructors:
      * OpenSCAD(string sdl, btScalar mass, bool centerOfMass)
  * operators: tostring

* **SoftBody** (inherits Object)
  * a Bullet `btSoftBody` cloth patch; shadows Object's rigid-body-oriented `pos`/`mass` since a soft body has no single rigid transform
  * constructors:
      * SoftBody() - a 2x2 patch, 10x10 resolution, mass 1
      * SoftBody(btScalar width, btScalar height)
      * SoftBody(btScalar width, btScalar height, btScalar mass)
      * SoftBody(btScalar width, btScalar height, int resX, int resY, btScalar mass, int fixeds) - `fixeds` is a bitmask (1/2/4/8) pinning the patch's four corners
  * methods:
    * getContact(int i) -> RigidSoftContact
    * translate(btVector3)
    * rotate(btQuaternion)
    * scale(btVector3)
    * addForce(btVector3) - applied to every node
    * addForce(btVector3 force, int node) - applied to one node
    * fixNode(int node) - pins a node in place (zero mass)
    * setNodeMass(int node, btScalar mass)
    * getNodePosition(int node) -> btVector3
    * appendAnchor(int node, btRigidBody*)
    * appendAnchor(int node, btRigidBody*, bool disableCollision)
  * properties:
      * pos btVector3 - centroid (overrides Object's rigid-body `pos`)
      * mass btScalar - total mass, redistributed across every node (overrides Object's rigid-body `mass`)
      * stiffness btScalar - linear/angular stiffness of material 0
      * pressure btScalar
      * damping btScalar
      * iterations int - position-solver iterations
      * self_collision bool
      * nodeCount int (read-only)
      * faceCount int (read-only)
      * contactCount int (read-only) - number of live RigidSoftContact entries this step
  * operators: tostring

* **RigidSoftContact**
  * one row of `SoftBody:getContact(i)`: a soft-body node's contact against a rigid body
  * constructors:
      * RigidSoftContact()
  * properties:
      * node int (read-only) - soft-body node index
      * body btRigidBody* (read-only) - the rigid body in contact
      * pos btVector3 (read-only) - contact point (the soft-body node's position)
      * normal btVector3 (read-only)
      * offset btScalar (read-only)
      * friction btScalar (read-only)
      * hardness btScalar (read-only)
  * operators: tostring (no equality operator registered)

* **Terrain** (inherits Object)
  * a static `btBvhTriangleMeshShape`, built up triangle by triangle then baked with `build()` -- a fast, immovable mesh for a ground/floor (compare Mesh, which supports a mesh that moves but costs more)
  * constructors:
      * Terrain()
  * methods:
    * addTriangle(btVector3 v0, btVector3 v1, btVector3 v2)
    * build() - bakes the accumulated triangles into the BVH shape and a mass-0 rigid body; call once after all addTriangle() calls
    * getNumTriangles() -> int
    * setTriangleColor(int index, int r, int g, int b) - colours one triangle, in addTriangle() call order, overriding the terrain's own colour for that face
    * setTriangleColor(int index, string col) - same, from a name or hex string such as `"red"` or `"#ff8800"`
    * getTriangleColor(int index) -> string - the triangle's own colour override in `"#rrggbb"` form, or the terrain's colour if it has none
    * clearTriangleColors() - drops every per-triangle colour override
  * operators: tostring

* **Camera**
  * the qglviewer base camera class; Cam below extends it with bpp's own scripting and POV-Ray export properties. Scripts interact with the camera through `v.cam` (a Cam), not Camera directly
  * constructors:
      * Camera()

* **Cam** (inherits Camera)
  * the viewer's camera: position, look-at point, up vector, field of view, focal blur, and its own POV-Ray export overrides. `v.cam` is one of these
  * constructors:
      * Cam()
      * Cam(QObject*)
  * methods:
    * setFieldOfView()
    * setHorizontalFieldOfView()
    * setUpVector(btVector3, bool)
    * getUpVector() -> btVector3
  * properties:
      * pos btVector3
      * look btVector3
      * up btVector3
      * focal_blur int
      * focal_point btVector3
      * focal_aperture double
      * pre_sdl string
      * post_sdl string
  * operators: tostring

* **Palette**
  * a list of colours read from a file, handed out at random via getRandomColor() -- lets a script colour a crowd of objects from a chosen scheme rather than at random across the whole colour space. The file is read line by line; any line containing exactly three integers is taken as one RGB colour, which accepts GIMP `.gpl` palette files as well as plain lists. The generator is seeded with a fixed value, so the same palette produces the same sequence on every run unless setSeed() says otherwise
  * constructors:
      * Palette(string filename)
  * methods:
    * getRandomColor() -> QColor
    * setSeed(int)
  * operators: tostring

* **QColor**
  * Qt's own RGB colour type, used for `Object.color`/`Palette:getRandomColor()`. The 4-argument constructor accepts an alpha channel, but only `r`/`g`/`b` are exposed as Lua properties
  * constructors:
      * QColor()
      * QColor(string)
      * QColor(int r, int g, int b)
      * QColor(int r, int g, int b, int a)
  * properties:
      * r int
      * g int
      * b int
  * operators: tostring

* **JoystickInfo**
  * the state of every control on a joystick at one instant, passed to a `v:onJoystick(function)` callback
  * constructors:
      * JoystickInfo()
  * properties:
      * axes QList&lt;int&gt;
      * axis0 int
      * axis1 int
      * axis2 int
      * axis3 int
      * buttons QList&lt;bool&gt;
      * button0 bool
      * button1 bool
      * button2 bool
      * button3 bool
      * triggeredButton0 bool
      * triggeredButton1 bool
      * triggeredButton2 bool
      * triggeredButton3 bool
  * operators: tostring

* **SpaceNavigatorAxes**
  * the 6 raw axis readings passed to a `v:onSpaceNavigator(function)` callback
  * constructors:
      * SpaceNavigatorAxes()
  * properties (read-write):
      * x btScalar
      * y btScalar
      * z btScalar
      * rx btScalar
      * ry btScalar
      * rz btScalar
  * operators: tostring, ==

* **Light**
  * what every light source has; made as one of the five kinds below. Positions are the world's (bpp's); the export negates z for POV-Ray, as for everything. Names follow POV-Ray's `light_source` keywords
  * properties:
      * pos btVector3 - where it is
      * col string - its colour, `"#rrggbb"` or a colour name, as an object's `col`
      * power double - multiplies `col` (default 1)
      * lumens double - above 0: a LightSys lamp this bright, written with LightSys's `Light_Color()` and `Light_Fading()` (falling off with the square of the distance; `fade_*` and `power` are then not used). The view takes its hue from `col`
      * lightsys string - a LightSys lamp's colour, as POV-Ray SDL written into the export as it is (`"Cl_Incandescent_60w"`, `"Blackbody(2700)"`); empty: `col`
      * fade_distance double, fade_power double - fading with distance as POV-Ray's: `2 / (1 + (d/fade_distance)^fade_power)`; off at 0
      * shadowless bool - casts no shadows and makes no highlights. As in POV-Ray, where it replaces `spotlight` or `cylinder` (bpp writes it last): a shadowless SpotLight renders as a point light, a shadowless CylinderLight as a parallel one
      * media_interaction bool (default true), media_attenuation bool (default false)
      * axis1 btVector3, axis2 btVector3, n1 int, n2 int - the area (`area_light axis1, axis2, n1, n2`): any kind is an area light when n1 and n2 are both above 0. The view shows it as a point at its middle; soft shadows are POV-Ray's
      * adaptive int (above 0: on), jitter bool, circular bool, orient bool - the area's other settings
      * looks_like Object* - an object, added with `v:add` where the light is, that shows the lamp: written inside the light in the export (not on its own) and casting no shadow (setting it sets the object's `castShadow` false, as POV-Ray's `no_shadow`); nil: none
      * projected_through Object* - an object the light shines through, written as it is; the view ignores it
  * methods:
      * toPOV() -> string - the `light_source` block it exports
  * operators: tostring

* **PointLight** (inherits Light)
  * shines all round from `pos`
  * constructors:
      * PointLight()
      * PointLight(btVector3 pos)

* **SpotLight** (inherits Light)
  * a cone from `pos` toward `point_at`: full strength within `radius` degrees of its axis, nothing beyond `falloff`, POV-Ray's cubic between; `tightness` makes it fall away inside too. The view works POV-Ray's own formula, and a spot casts its shadow from where it is
  * constructors:
      * SpotLight() - radius 30, falloff 45, tightness 0 (POV-Ray's)
      * SpotLight(btVector3 pos, btVector3 point_at)
  * properties:
      * point_at btVector3
      * radius double, falloff double, tightness double

* **CylinderLight** (inherits Light)
  * a round beam of light parallel to its axis, from `pos` toward `point_at`: full strength within `radius` units of the axis, nothing beyond `falloff`
  * constructors:
      * CylinderLight() - radius 0.75, falloff 1, tightness 0 (POV-Ray's)
      * CylinderLight(btVector3 pos, btVector3 point_at)
  * properties:
      * point_at btVector3
      * radius double, falloff double, tightness double

* **ParallelLight** (inherits Light)
  * light from one direction everywhere, from `pos` toward `point_at`, as the sun's
  * constructors:
      * ParallelLight()
      * ParallelLight(btVector3 pos, btVector3 point_at)
  * properties:
      * point_at btVector3

* **AreaLight** (inherits Light)
  * a point light with its area set from the start: 40 by 40, 4 by 4 lights, adaptive 1, jittered (as `includes/settings.inc`'s)
  * constructors:
      * AreaLight()
      * AreaLight(btVector3 pos)

### Bullet Physics classes

* **btVector3**
  * a 3-component vector: a position, direction, velocity or force, in btScalar (float or double, depending how Bullet was built) components
  * constructors:
      * btVector3()
      * btVector3(btScalar x, btScalar y, btScalar z)
  * properties:
      * x btScalar
      * y btScalar
      * z btScalar
  * methods:
    * getX
    * getY
    * getZ
    * setX
    * setY
    * setZ
    * absolute
    * angle
    * closestAxis
    * cross
    * distance
    * distance2
    * dot
    * furthestAxis
    * fuzzyZero
    * isZero
    * length
    * length2
    * lerp
    * maxAxis
    * minAxis
    * normalize
    * normalized
    * rotate
    * setZero
    * triple
  * operators: +, -, *, /, ==, tostring

* **btVector4** (inherits btVector3)
  * a btVector3 plus a 4th `w` component, used wherever Bullet needs one more value, e.g. plane equations and colours
  * constructors:
      * btVector4()
      * btVector4(btScalar x, btScalar y, btScalar z, btScalar w)
  * methods:
    * absolute4
    * getW
    * maxAxis4
    * minAxis4
    * closestAxis4
    * setValue

* **btAABB**
  * an axis-aligned bounding box
  * constructors:
      * btAABB()
      * btAABB(btVector3, btVector3, btVector3)
      * btAABB(btVector3, btVector3, btVector3, btScalar)
      * btAABB(btAABB&amp;)
      * btAABB(btAABB&amp;, btScalar)
  * methods:
    * invalidate
    * merge

* **btMatrix3x3**
  * a 3x3 rotation/scale matrix; btTransform's getBasis()/setBasis() read and write one of these
  * constructors:
      * btMatrix3x3()
      * btMatrix3x3(btScalar xx, btScalar xy, btScalar xz, btScalar yx, btScalar yy, btScalar yz, btScalar zx, btScalar zy, btScalar zz)
      * btMatrix3x3(btVector3 row0, btVector3 row1, btVector3 row2)
  * methods:
    * getColumn
    * getRow
    * setEulerZYX
    * setEulerYPR
    * getRotation
    * inverse
    * transpose
    * determinant
    * tdotx
    * tdoty
    * tdotz
  * properties:
      * x btVector3 (read-only, alias for getColumn)
  * operators: tostring, ==

* **btQuaternion**
  * a rotation, as used by btTransform and every constructor/property below that takes an orientation
  * constructors:
      * btQuaternion()
      * btQuaternion(btScalar x, btScalar y, btScalar z)
      * btQuaternion(btScalar x, btScalar y, btScalar z, btScalar w)
      * btQuaternion(btVector3 axis, btScalar angle)
  * methods:
    * angle
    * angleShortestPath
    * dot
    * farthest
    * getAngle
    * getAngleShortestPath
    * getAxis
    * getW
    * getX
    * getY
    * getZ
    * inverse
    * length
    * length2
    * nearest
    * normalize
    * normalized
    * safeNormalize
    * setEuler
    * setEulerZYX
    * setMax
    * setMin
    * setRotation(btVector3 axis, btScalar angle)
    * setValue(btScalar x, btScalar y, btScalar z, btScalar w)
    * setValue(btScalar x, btScalar y, btScalar z)
    * setW
    * setX
    * setY
    * setZ
    * slerp
    * w
    * x
    * y
    * z
  * operators: +, -, *, /, unary -, ==, tostring

* **btTransform**
  * a rigid transform: a btQuaternion rotation plus a btVector3 origin. `obj.trans` reads and writes one of these directly
  * constructors:
      * btTransform()
      * btTransform(btQuaternion, btVector3)
  * methods:
    * getBasis() -> btMatrix3x3
    * getIdentity
    * getOpenGLMatrix
    * getRotation
    * inverse
    * inverseTimes
    * invXform
    * mult
    * setBasis
    * setFromOpenGLMatrix
    * setIdentity
    * setOrigin
    * setRotation

* **btCollisionShape**
  * the base class every collision shape below inherits from
  * properties:
      * userPointer nil
  * methods:
    * isPolyhedral
    * isConvex2d
    * isConvex
    * isNonMoving
    * isConcave
    * isCompound
    * isSoftBody
    * isInfinite
    * setLocalScaling
    * getLocalScaling
    * calculateLocalInertia
    * getName
    * getShapeType
    * setMargin
    * getMargin
    * setUserPointer
    * getUserPointer
    * calculateSerializeBufferSize
    * serialize
    * serializeSingleShape

* **btConvexShape** (inherits btCollisionShape)
  * base class for convex shapes -- shapes with no dents, defined by a support-mapping function rather than explicit faces
  * methods:
    * localGetSupportVertexWithoutMarginNonVirtual
    * localGetSupportVertexNonVirtual
    * getMarginNonVirtual
    * getAabbNonVirtual
    * getAabb

* **btConvexInternalShape** (inherits btConvexShape)
  * a btConvexShape with its own local scaling and implicit collision margin; base class for most of the primitive shapes below (box, sphere, capsule, cone, cylinder, ...)
  * methods:
    * getImplicitShapeDimensions
    * setImplicitShapeDimensions
    * setSafeMargin(btScalar, btScalar)
    * getAabb
    * getLocalScalingNV
    * getMarginNV

* **btConvexInternalAabbCachingShape** (inherits btConvexInternalShape)
  * a btConvexInternalShape that caches its own local-space bounding box instead of recomputing it on every query
  * methods:
    * recalcLocalAabb

* **btPolyhedralConvexShape** (inherits btConvexInternalShape)
  * a convex shape defined by flat faces and vertices, as opposed to a smooth support-mapping surface
  * (no additional methods registered)

* **btPolyhedralConvexAabbCachingShape** (inherits btPolyhedralConvexShape)
  * a btPolyhedralConvexShape with a cached local bounding box
  * methods:
    * getNonvirtualAabb
    * recalcLocalAabb

* **btBoxShape** (inherits btPolyhedralConvexShape)
  * an axis-aligned box, defined by its half-extents from the origin. Backs bpp's own Cube
  * constructors:
      * btBoxShape(btVector3 halfExtents)
  * methods:
    * getHalfExtentsWithMargin
    * getHalfExtentsWithoutMargin
    * localGetSupportingVertexWithoutMargin
    * setImplicitShapeDimensions
    * getImplicitShapeDimensions
    * setMargin
    * getMargin
    * calculateLocalInertia
    * setLocalScaling
    * getLocalScaling

* **btConcaveShape** (inherits btCollisionShape)
  * base class for shapes that are not required to be convex: meshes, planes, and anything using processAllTriangles() for collision
  * properties:
      * margin btScalar
  * methods:
    * getMargin
    * setMargin
    * processAllTriangles

* **btEmptyShape** (inherits btConcaveShape)
  * a shape with no geometry at all -- collides with nothing. Rarely needed directly from Lua; `obj.collides = false` is the usual way to make an object collision-free
  * properties:
      * margin btScalar
  * methods:
    * getMargin
    * setMargin
    * processAllTriangles

* **btStaticPlaneShape** (inherits btConcaveShape)
  * an infinite flat plane, defined by a normal and a distance from the origin along it. Backs bpp's own Plane
  * constructors:
      * btStaticPlaneShape(btVector3 planeNormal, btScalar planeConstant)
  * methods:
    * getPlaneNormal
    * getPlaneConstant
  * properties:
      * planeNormal btVector3 (read-only)
      * planeConstant btScalar (read-only)

* **btTriangleMeshShape** (inherits btConcaveShape)
  * base class for shapes backed by a triangle mesh (a btStridingMeshInterface)
  * methods:
    * getMeshInterface
    * getLocalAabbMin
    * getLocalAabbMax
    * recalcLocalAabb
  * properties:
      * meshInterface btStridingMeshInterface*

* **btBvhTriangleMeshShape** (inherits btTriangleMeshShape)
  * a static triangle-mesh shape accelerated with a bounding-volume hierarchy (BVH) for fast collision queries -- fast, but the mesh cannot move or deform once built. Backs bpp's own Terrain. For a mesh that does move, see btGImpactMeshShape below
  * constructors:
      * btBvhTriangleMeshShape(btStridingMeshInterface*, bool useQuantizedAabbCompression, bool buildBvh)
  * methods:
    * getOwnsBvh
    * usesQuantizedAabbCompression
    * buildOptimizedBvh
    * refitTree
    * partialRefitTree

* **btGImpactShapeInterface** (inherits btConcaveShape)
  * base class for GImpact shapes -- concave triangle-mesh shapes that, unlike btBvhTriangleMeshShape, can move and collide against other concave shapes
  * methods:
    * updateBound
    * getAABB
    * getLocalBox
    * getBoxSet
    * hasBoxSet
  * properties:
      * aabb (read-only)
      * localBox (read-only)
      * boxSet (read-only)
      * hasBoxSet (read-only)

* **btGImpactMeshShape** (inherits btGImpactShapeInterface)
  * a concave triangle-mesh collision shape that can move, rotate and collide with other concave meshes -- a tradeoff btBvhTriangleMeshShape doesn't make. Backs bpp's own Mesh/OpenSCAD
  * constructors:
      * btGImpactMeshShape(btStridingMeshInterface*)
  * properties:
      * margin btScalar
      * meshInterface btStridingMeshInterface*
  * methods:
    * getMargin
    * setMargin
    * getMeshInterface
    * updateBound

* **btSphereShape** (inherits btConvexInternalShape)
  * a sphere, defined by its radius. Backs bpp's own Sphere
  * constructors:
      * btSphereShape(btScalar radius)
  * properties:
      * radius btScalar (read-only)
      * unscaledRadius (write-only)
  * methods:
    * getRadius
    * setUnscaledRadius

* **btCapsuleShape** (inherits btConvexInternalShape)
  * a capsule (a cylinder with hemispherical caps) along the Y axis, defined by radius and height
  * constructors:
      * btCapsuleShape(btScalar radius, btScalar height)
  * properties:
      * upAxis int (read-only)
      * radius btScalar (read-only)
      * halfHeight btScalar (read-only)
  * methods:
    * getUpAxis
    * getRadius
    * getHalfHeight

* **btCapsuleShapeX** (inherits btCapsuleShape)
  * as btCapsuleShape, along the X axis instead
  * constructors:
      * btCapsuleShapeX(btScalar radius, btScalar height)

* **btCapsuleShapeZ** (inherits btCapsuleShape)
  * as btCapsuleShape, along the Z axis instead
  * constructors:
      * btCapsuleShapeZ(btScalar radius, btScalar height)

* **btConeShape** (inherits btConvexInternalShape)
  * a cone along the Y axis, apex up, defined by radius and height. Backs bpp's own Cone
  * constructors:
      * btConeShape(btScalar radius, btScalar height)
  * properties:
      * radius btScalar
      * height btScalar
  * methods:
    * getRadius
    * setRadius
    * getHeight
    * setHeight
    * setConeUpIndex
    * getConeUpIndex
    * setLocalScaling
    * getLocalScaling
    * calculateLocalInertia
    * setMargin
    * getMargin
    * setImplicitShapeDimensions
    * getImplicitShapeDimensions
    * getAabb
    * localGetSupportingVertexWithoutMargin
    * localGetSupportingVertex

* **btConeShapeX** (inherits btConeShape)
  * as btConeShape, along the X axis instead
  * constructors:
      * btConeShapeX(btScalar radius, btScalar height)

* **btConeShapeZ** (inherits btConeShape)
  * as btConeShape, along the Z axis instead
  * constructors:
      * btConeShapeZ(btScalar radius, btScalar height)

* **btCylinderShape** (inherits btConvexInternalShape)
  * a cylinder along the Y axis, defined by half-extents
  * methods:
    * getHalfExtentsWithMargin
    * getHalfExtentsWithoutMargin
    * getAabb

* **btCylinderShapeX** (inherits btCylinderShape)
  * as btCylinderShape, along the X axis instead
  * constructors:
      * btCylinderShapeX(btVector3 halfExtents)

* **btCylinderShapeZ** (inherits btCylinderShape)
  * as btCylinderShape, along the Z axis instead -- this is the variant bpp's own Cylinder is actually built from
  * constructors:
      * btCylinderShapeZ(btVector3 halfExtents)

* **btMultiSphereShape** (inherits btConvexInternalAabbCachingShape)
  * a convex hull wrapped around several spheres -- a cheap, rounded approximation (e.g. a capsule-like character or wheel shape) built from simple spheres instead of an exact convex hull
  * constructors:
      * btMultiSphereShape(btVector3* positions, btScalar* radii, int numSpheres)
  * methods:
    * getSphereCount
    * getSpherePosition
    * getSphereRadius

* **btCompoundShape** (inherits btCollisionShape)
  * several child shapes, each at its own local transform, combined into one rigid body -- e.g. a body made of more than one primitive
  * constructors:
      * btCompoundShape(bool enableDynamicAabbTree)
  * methods:
    * addChildShape
    * removeChildShape
    * removeChildShapeByIndex
    * getNumChildShapes
    * getChildShape
    * getChildTransform
    * updateChildTransform
    * getChildList
    * getDynamicAabbTree
    * createAabbTreeFromChildren
    * calculatePrincipalAxisTransform
    * getUpdateRevision

* **btConvexHullShape** (inherits btPolyhedralConvexAabbCachingShape)
  * the convex hull of a cloud of points
  * constructors:
      * btConvexHullShape()
      * btConvexHullShape(btScalar* points, int numPoints, int stride)
  * methods:
    * addPoint
    * getUnscaledPoints
    * getPoints
    * getScaledPoint
    * getNumPoints

* **btBU_Simplex1to4** (inherits btPolyhedralConvexAabbCachingShape)
  * a shape of 1 to 4 points -- a point, line segment, triangle, or tetrahedron, depending how many vertices are added
  * constructors:
      * btBU_Simplex1to4()
      * btBU_Simplex1to4(btVector3)
      * btBU_Simplex1to4(btVector3, btVector3)
      * btBU_Simplex1to4(btVector3, btVector3, btVector3)
      * btBU_Simplex1to4(btVector3, btVector3, btVector3, btVector3)
  * methods:
    * reset
    * addVertex

* **btTetrahedronShapeEx** (inherits btBU_Simplex1to4)
  * a tetrahedron (4 vertices), used internally by concave-mesh collision algorithms
  * constructors:
      * btTetrahedronShapeEx()
  * methods:
    * setVertices

* **btTriangleShape** (inherits btPolyhedralConvexShape)
  * a single collision triangle, given by its three vertices
  * constructors:
      * btTriangleShape(btVector3, btVector3, btVector3)
  * methods:
    * getVertexPtr
    * calcNormal

* **btTriangleShapeEx** (inherits btTriangleShape)
  * a btTriangleShape with extra geometric queries (plane building, conservative overlap tests) used internally by mesh collision algorithms
  * constructors:
      * btTriangleShapeEx()
      * btTriangleShapeEx(btVector3, btVector3, btVector3)
      * btTriangleShapeEx(btTriangleShapeEx)
  * methods:
    * applyTransform
    * buildTriPlane
    * overlap_test_conservative

* **btUniformScalingShape** (inherits btConvexShape)
  * wraps another convex shape with a uniform scale factor, without needing to rebuild the wrapped shape itself
  * constructors:
      * btUniformScalingShape(btConvexShape*, btScalar)
  * methods:
    * getUniformScalingFactor
    * getChildShape
    * getAabb

* **btStridingMeshInterface**
  * abstract access to a mesh's vertex/index data, independent of how it is actually stored -- what the triangle-mesh shapes above read their geometry through
  * properties:
      * scaling btVector3
  * methods:
    * calculateAabbBruteForce
    * getScaling
    * setScaling

* **btTriangleIndexVertexArray** (inherits btStridingMeshInterface)
  * a btStridingMeshInterface over externally-owned vertex/index arrays
  * methods:
    * getIndexedMeshArray
    * addIndexedMesh

* **btTriangleMesh** (inherits btTriangleIndexVertexArray)
  * a concrete, owned triangle mesh (vertices and indices) built up with addTriangle()/addIndex() -- what Terrain and Mesh assemble their geometry into before handing it to a mesh shape
  * constructors:
      * btTriangleMesh(bool use32bitIndices, bool use4componentVertices)
      * btTriangleMesh(bool use32bitIndices)
      * btTriangleMesh()
  * methods:
    * addIndex
    * addTriangle
    * findOrAddVertex
    * getNumTriangles
    * getUse32bitIndices
    * getUse4componentVertices
    * preallocateIndices
    * preallocateVertices
  * properties:
      * numTriangles int (read-only)
      * use32bitIndices bool (read-only)
      * use4componentVertices bool (read-only)

* **btConvexTriangleMeshShape** (inherits btPolyhedralConvexAabbCachingShape)
  * the convex hull of a triangle mesh's vertices
  * constructors:
      * btConvexTriangleMeshShape(btStridingMeshInterface*, bool)
  * methods:
    * getMeshInterface
    * calculatePrincipalAxisTransform

* **btCollisionObject**
  * base class for anything placed in the world purely for collision detection; btRigidBody below is the one bpp actually uses
  * constructors:
      * btCollisionObject()
  * methods:
    * mergesSimulationIslands
    * getAnisotropicFriction
    * setAnisotropicFriction
    * hasAnisotropicFriction
    * setContactProcessingThreshold
    * isStaticObject
    * isKinematicObject
    * hasContactResponse
    * getCollisionShape
    * getActivationState
    * setActivationState
    * setDeactivationTime
    * getDeactivationTime
    * forceActivationState
    * activate
    * isActive
    * setRestitution
    * getRestitution
    * setFriction
    * getFriction
    * getWorldTransform
    * setWorldTransform
    * getBroadphaseHandle
    * getInterpolationWorldTransform
    * setInterpolationWorldTransform
    * setInterpolationLinearVelocity
    * setInterpolationAngularVelocity
    * getInterpolationLinearVelocity
    * getInterpolationAngularVelocity
    * getIslandTag
    * setIslandTag
    * getCompanionId
    * setCompanionId
    * getHitFraction
    * setHitFraction
    * getCollisionFlags
    * setCollisionFlags
    * getCcdSweptSphereRadius
    * setCcdSweptSphereRadius
    * getCcdMotionThreshold
    * getCcdSquareMotionThreshold
    * setCcdMotionThreshold
    * getUserPointer
    * setUserPointer
    * checkCollideWith

* **btDefaultMotionState** (inherits btMotionState)
  * a simple btMotionState that just stores a transform -- what every bpp Object's rigid body actually uses
  * constructors:
      * btDefaultMotionState(btTransform startTrans, btTransform centerOfMassOffset)
      * btDefaultMotionState(btTransform startTrans)

* **btMotionState**
  * the interface Bullet uses to read and write a body's world transform each step; bpp's own Object uses btDefaultMotionState above rather than a custom one
  * methods:
    * getWorldTransform(btTransform&amp;)
    * setWorldTransform(btTransform&amp;)

* **btRigidBody** (inherits btCollisionObject)
  * a simulated body: dynamic if its mass is nonzero, static/immovable if mass is 0. Every Object (Sphere, Cube, ...) owns one of these; `obj.body` reads it directly
  * constructors:
      * btRigidBody(btRigidBodyConstructionInfo)
      * btRigidBody(btScalar mass, btMotionState*, btCollisionShape*, btVector3 inertia)
  * methods:
    * proceedToTransform
    * predictIntegratedTransform
    * saveKinematicState
    * applyGravity
    * setGravity
    * getGravity
    * setDamping
    * getLinearDamping
    * getAngularDamping
    * getLinearSleepingThreshold
    * getAngularSleepingThreshold
    * applyDamping
    * getCollisionShape
    * setMassProps
    * getLinearFactor
    * setLinearFactor
    * getInvMass
    * getInvInertiaTensorWorld
    * integrateVelocities
    * setCenterOfMassTransform
    * applyCentralForce
    * getTotalForce
    * getTotalTorque
    * getInvInertiaDiagLocal
    * setInvInertiaDiagLocal
    * setSleepingThresholds
    * applyTorque
    * applyForce
    * applyCentralImpulse
    * applyTorqueImpulse
    * applyImpulse
    * clearForces
    * updateInertiaTensor
    * getCenterOfMassPosition
    * getOrientation
    * getCenterOfMassTransform
    * getLinearVelocity
    * getAngularVelocity
    * setLinearVelocity
    * setAngularVelocity
    * getVelocityInLocalPoint
    * translate
    * getAabb
    * computeImpulseDenominator
    * computeAngularImpulseDenominator
    * updateDeactivation
    * wantsSleeping
    * getBroadphaseProxy
    * setNewBroadphaseProxy
    * getMotionState
    * setMotionState
    * setAngularFactor(btVector3)
    * setAngularFactor(btScalar)
    * getAngularFactor
    * isInWorld
    * checkCollideWithOverride
    * addConstraintRef
    * removeConstraintRef
    * getConstraintRef
    * getNumConstraintRefs
    * setFlags
    * getFlags

* **btRigidBodyConstructionInfo**
  * the bundle of parameters (mass, motion state, shape, inertia) a btRigidBody is built from
  * constructors:
      * btRigidBodyConstructionInfo(btScalar mass, btMotionState*, btCollisionShape*, btVector3 inertia)

* **btTypedConstraint**
  * base class every two-body joint below inherits from; what `v:addConstraint()`/`v:removeConstraint()` take
  * (no methods or properties registered)

* **btPoint2PointConstraint** (inherits btTypedConstraint)
  * a ball-and-socket joint: pins one point on each body together, leaving every rotation free
  * constructors:
      * btPoint2PointConstraint(btRigidBody&amp;, btRigidBody&amp;, btVector3, btVector3)
  * methods:
    * setParam

* **btHingeConstraint** (inherits btTypedConstraint)
  * a hinge (revolute) joint: one rotational degree of freedom around a shared axis, optionally limited and/or motorized
  * constructors:
      * btHingeConstraint(btRigidBody&amp;, btRigidBody&amp;, btVector3, btVector3, btVector3, btVector3)
      * btHingeConstraint(btRigidBody&amp;, btRigidBody&amp;, btTransform, btTransform)
  * methods:
    * setAxis
    * setLimit
    * setParam
    * enableAngularMotor
    * getHingeAngle()
    * getHingeAngle(btTransform, btTransform)

* **btHingeAccumulatedAngleConstraint** (inherits btHingeConstraint)
  * a btHingeConstraint that also tracks the hinge's total accumulated rotation past +/-180 degrees -- useful for counting full turns
  * constructors:
      * btHingeAccumulatedAngleConstraint(btRigidBody&amp;, btRigidBody&amp;, btVector3, btVector3, btVector3, btVector3, bool)
      * btHingeAccumulatedAngleConstraint(btRigidBody&amp;, btRigidBody&amp;, btTransform, btTransform, bool)
  * methods:
    * setAccumulatedHingeAngle
    * getAccumulatedHingeAngle

* **btConeTwistConstraint** (inherits btTypedConstraint)
  * a cone-and-twist limited ball joint, as used for ragdoll shoulders/hips: swings freely inside a cone around the constraint's X axis up to its swing limits, plus independent twist about that axis
  * constructors:
      * btConeTwistConstraint(btRigidBody&amp;, btRigidBody&amp;, btTransform rbAFrame, btTransform rbBFrame)
      * btConeTwistConstraint(btRigidBody&amp;, btTransform rbAFrame)
  * methods:
    * setLimit(int index, btScalar value)
    * setMotorTarget
    * setMotorTargetInConstraintSpace
    * enableMotor
    * setMaxMotorImpulse
    * getPointForAngle
    * setParam
    * getAFrame
    * getBFrame

* **btSliderConstraint** (inherits btTypedConstraint)
  * a slider (prismatic) joint: one linear degree of freedom along a shared axis, plus optional limited rotation around it -- a piston or drawer slide
  * constructors:
      * btSliderConstraint(btRigidBody&amp;, btRigidBody&amp;, btTransform, btTransform, bool)
  * methods:
    * setLowerLinLimit
    * setUpperLinLimit
    * setLowerAngLimit
    * setUpperAngLimit
    * setSoftnessDirLin
    * setRestitutionDirLin
    * setDampingDirLin
    * setSoftnessDirAng
    * setRestitutionDirAng
    * setDampingDirAng
    * setSoftnessLimLin
    * setRestitutionLimLin
    * setDampingLimLin
    * setSoftnessLimAng
    * setRestitutionLimAng
    * setDampingLimAng
    * setSoftnessOrthoLin
    * setRestitutionOrthoLin
    * setDampingOrthoLin
    * setSoftnessOrthoAng
    * setRestitutionOrthoAng
    * setDampingOrthoAng
    * setParam

* **btGeneric6DofConstraint** (inherits btTypedConstraint)
  * a fully configurable 6-degree-of-freedom joint, with independent linear and angular limits per axis
  * constructors:
      * btGeneric6DofConstraint(btRigidBody&amp;, btRigidBody&amp;, btTransform, btTransform, bool)
  * methods:
    * setLinearUpperLimit
    * setLinearLowerLimit
    * setLimit
    * setAxis
    * setParam

* **btGeneric6DofSpringConstraint** (inherits btTypedConstraint)
  * a btGeneric6DofConstraint with an optional spring on each of its 6 axes
  * constructors:
      * btGeneric6DofSpringConstraint(btRigidBody&amp;, btRigidBody&amp;, btTransform, btTransform, bool)
  * methods:
    * enableSpring
    * setStiffness
    * setDamping
    * setAxis
    * setEquilibriumPoint()
    * setEquilibriumPoint(int)
    * setEquilibriumPoint(int, btScalar)

* **btUniversalConstraint** (inherits btTypedConstraint)
  * a universal (Cardan/Hooke) joint: two perpendicular rotational degrees of freedom, like a drive shaft's U-joint
  * constructors:
      * btUniversalConstraint(btRigidBody&amp;, btRigidBody&amp;, btVector3, btVector3, btVector3)
  * methods:
    * setAxis
    * setUpperLimit
    * setLowerLimit

* **btGearConstraint** (inherits btTypedConstraint)
  * couples two bodies' angular velocities around their own axes at a fixed ratio, like a pair of meshed gears -- it constrains relative spin rate, not position
  * constructors:
      * btGearConstraint(btRigidBody&amp;, btRigidBody&amp;, btVector3 axisA, btVector3 axisB, btScalar ratio)
  * methods:
    * setAxisA
    * setAxisB
    * setRatio
    * getAxisA
    * getAxisB
    * getRatio

* **btGeneric6DofSpring2Constraint** (inherits btTypedConstraint)
  * a rewritten, more accurate/stable 6-DOF spring constraint -- a separate class hierarchy from btGeneric6DofConstraint/btGeneric6DofSpringConstraint above, not derived from either; base class of btFixedConstraint and btHinge2Constraint below
  * constructors:
      * btGeneric6DofSpring2Constraint(btRigidBody&amp;, btRigidBody&amp;, btTransform frameInA, btTransform frameInB)
  * methods:
    * setLinearUpperLimit
    * setLinearLowerLimit
    * setAngularUpperLimit
    * setAngularLowerLimit
    * setLimit(int axis, btScalar lo, btScalar hi)
    * setAxis(btVector3 axis1, btVector3 axis2)
    * setBounce(int axis, btScalar bounce)
    * enableMotor(int axis, bool onOff)
    * setServo(int axis, bool onOff)
    * setTargetVelocity(int axis, btScalar velocity)
    * setServoTarget(int axis, btScalar target)
    * setMaxMotorForce(int axis, btScalar force)
    * enableSpring(int axis, bool onOff)
    * setStiffness(int axis, btScalar stiffness)
    * setDamping(int axis, btScalar damping)
    * setEquilibriumPoint()
    * setEquilibriumPoint(int axis)
    * setEquilibriumPoint(int axis, btScalar val)
    * setParam

* **btFixedConstraint** (inherits btGeneric6DofSpring2Constraint)
  * welds rbA/rbB rigidly together at their relative frameInA/frameInB offset, removing all 6 relative degrees of freedom -- unlike btPoint2PointConstraint (locks position only) or a mass-0 body (immovable, not jointed to another dynamic body)
  * constructors:
      * btFixedConstraint(btRigidBody&amp;, btRigidBody&amp;, btTransform frameInA, btTransform frameInB)

* **btHinge2Constraint** (inherits btGeneric6DofSpring2Constraint)
  * a suspension joint (as in ODE's Hinge2): 2 angular DOFs (steering around axis1, wheel spin around axis2, which must be orthogonal) plus 1 linear DOF along axis1 for suspension travel
  * constructors:
      * btHinge2Constraint(btRigidBody&amp;, btRigidBody&amp;, btVector3 anchor, btVector3 axis1, btVector3 axis2)
  * methods:
    * getAnchor -> btVector3
    * getAnchor2 -> btVector3
    * getAxis1 -> btVector3
    * getAxis2 -> btVector3
    * getAngle1
    * getAngle2
    * setUpperLimit(btScalar)
    * setLowerLimit(btScalar)

* **btVehicleRaycaster**
  * the interface a btRaycastVehicle below uses to probe the ground under each wheel
  * (no methods or properties registered)

* **btDefaultVehicleRaycaster** (inherits btVehicleRaycaster)
  * the standard btVehicleRaycaster, raycasting directly against the dynamics world. `v:createVehicleRaycaster()` returns one of these
  * (no methods or properties registered)

* **btVehicleTuning**
  * suspension stiffness/damping/compression and friction parameters shared by every wheel on a btRaycastVehicle
  * constructors:
      * btVehicleTuning()
  * properties:
      * suspensionStiffness btScalar
      * suspensionCompression btScalar
      * suspensionDamping btScalar
      * maxSuspensionTravelCm btScalar
      * frictionSlip btScalar
      * maxSuspensionForce btScalar

* **btWheelInfo**
  * one wheel's own suspension and ground-contact state, as tracked by a btRaycastVehicle
  * (no methods or properties registered)

* **btRaycastVehicle**
  * a vehicle whose wheels are simulated with raycasts against the ground rather than real rigid bodies, built on one chassis btRigidBody
  * constructors:
      * btRaycastVehicle(btVehicleTuning, btRigidBody*, btVehicleRaycaster*)
  * methods:
    * setCoordinateSystem
    * addWheel
    * applyEngineForce
    * updateWheelTransform
    * updateVehicle

---
*[Bullet Physics Playground](https://github.com/bullet-physics-playground/bpp) | [Documentation Wiki](https://github.com/bullet-physics-playground/bpp/wiki)*
