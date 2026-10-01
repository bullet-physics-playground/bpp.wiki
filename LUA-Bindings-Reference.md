* [Viewer](https://github.com/bullet-physics-playground/bpp/blob/master/src/viewer.cpp#L299-L522) - instance `v` in the LUA script editor

#### Objects

Base class [Object](https://github.com/bullet-physics-playground/bpp/blob/master/src/objects/object.cpp#L156-L253), derived classes:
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
* [QColor](https://github.com/bullet-physics-playground/bpp/blob/master/src/viewer.cpp#L476-L485)
* [JoystickInfo](https://github.com/bullet-physics-playground/bpp/blob/master/src/viewer.cpp#L492-L510)
* [SpaceNavigatorAxes](https://github.com/bullet-physics-playground/bpp/blob/master/src/viewer.cpp#L512-L521)
* [RigidSoftContact](https://github.com/bullet-physics-playground/bpp/blob/master/src/objects/rigidsoftcontact.cpp#L36-L49) - one row of `SoftBody:getContact(i)`, describing a soft-body node's contact against a rigid body

Sound effects (ticks, tocks, bells, ...) are loaded and played through the Viewer instance `v` itself (`v:loadSound()`/`v:playSound()`) rather than a dedicated Sound class - see Viewer's methods below. Likewise, per-step rigid-body contacts are read through `v:eachContact(function)`, not a bound contact-manifold class.

#### Bullet Physics bindings

* [src/lua_bullet.cpp](https://github.com/bullet-physics-playground/bpp/blob/master/src/lua_bullet.cpp) - the entry point; the registrations themselves are split across [lua_bullet_1.cpp](https://github.com/bullet-physics-playground/bpp/blob/master/src/lua_bullet_1.cpp)-[lua_bullet_4.cpp](https://github.com/bullet-physics-playground/bpp/blob/master/src/lua_bullet_4.cpp) / [https://pybullet.org/Bullet/BulletFull](https://pybullet.org/Bullet/BulletFull/)

## registered classes

### BPP classes
* [Viewer](https://github.com/bullet-physics-playground/bpp/blob/master/src/viewer.cpp#L299-L522)
* [Object](https://github.com/bullet-physics-playground/bpp/blob/master/src/objects/object.cpp#L156-L253)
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
* [QColor](https://github.com/bullet-physics-playground/bpp/blob/master/src/viewer.cpp#L476-L485)
* [JoystickInfo](https://github.com/bullet-physics-playground/bpp/blob/master/src/viewer.cpp#L492-L510)
* [SpaceNavigatorAxes](https://github.com/bullet-physics-playground/bpp/blob/master/src/viewer.cpp#L512-L521)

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
* [btTriangleMesh](https://pybullet.org/Bullet/Bullet/BulletFull/classbtTriangleMesh.html)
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
* [Camera](https://github.com/bullet-physics-playground/bpp/blob/master/src/objects/cam.cpp#L58-L61) (qglviewer::Camera, the base class [Cam](https://github.com/bullet-physics-playground/bpp/blob/master/src/objects/cam.cpp#L84-L128) extends)

## class details

### BPP classes

* **Viewer**
  * constructors:
      * Viewer()
  * methods:
    * setCam(Cam*)
    * getCam() -> Cam*
    * add(Object*)
    * add(table) - adds every Object in a Lua array table in one call, e.g. `v:add({sphere1, sphere2, cube1})`
    * remove(Object*) -> Object*
    * setTau(btScalar) - overall constraint solver Tau (see [Stepping the World](http://bulletphysics.org/mediawiki-1.5.8/index.php/Stepping_the_World))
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
      * showConstraints bool - toggles the [constraint debug-draw overlay](https://github.com/bullet-physics-playground/bpp/blob/master/src/viewer.cpp#L2099-L2265) (orange axes/points/frames on every added btTypedConstraint)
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
  * constructors:
      * Sphere()
      * Sphere(btScalar radius)
      * Sphere(btScalar radius, btScalar mass)
  * properties:
      * radius btScalar
  * operators: tostring

* **Cube** (inherits Object)
  * constructors:
      * Cube()
      * Cube(btScalar w, btScalar h, btScalar d, btScalar mass)
      * Cube(btVector3 dimensions)
      * Cube(btVector3 dimensions, btScalar mass)
  * operators: tostring

* **Cylinder** (inherits Object)
  * constructors:
      * Cylinder()
      * Cylinder(btVector3 dimensions)
      * Cylinder(btVector3 dimensions, btScalar mass)
      * Cylinder(btScalar radius, btScalar depth)
      * Cylinder(btScalar radius, btScalar depth, btScalar mass)
  * a `tex` image wraps axially around the barrel (its own `povPigment()` override maps the image around the cylinder's length, rather than the generic per-object mapping other shapes get)
  * operators: tostring

* **Plane** (inherits Object)
  * constructors:
      * Plane()
      * Plane(btScalar nx)
      * Plane(btScalar nx, btScalar ny)
      * Plane(btScalar nx, btScalar ny, btScalar nz)
      * Plane(btScalar nx, btScalar ny, btScalar nz, btScalar nConst)
      * Plane(btScalar nx, btScalar ny, btScalar nz, btScalar nConst, btScalar size)
      * Plane(btVector3 normal, btScalar nConst, btScalar size)
  * operators: tostring

* **Triangle** (inherits Object)
  * constructors:
      * Triangle()
      * Triangle(btVector3 p0, btVector3 p1, btVector3 p2)
      * Triangle(btVector3 p0, btVector3 p1, btVector3 p2, btScalar mass)
  * operators: tostring

* **Cone** (inherits Object)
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
  * constructors:
      * Mesh()
      * Mesh(string filename)
      * Mesh(string filename, bool centerOfMass)
      * Mesh(string filename, btScalar mass)
      * Mesh(string filename, btScalar mass, bool centerOfMass)
  * properties:
      * shape btGImpactMeshShape*
      * mesh btTriangleMesh*
  * operators: tostring

* **OpenSCAD** (inherits Mesh)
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
  * a static `btBvhTriangleMeshShape`, built up triangle by triangle then baked with `build()`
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
  * constructors:
      * Camera()

* **Cam** (inherits Camera)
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
  * constructors:
      * Palette(string filename)
  * methods:
    * getRandomColor() -> QColor
    * setSeed(int)
  * operators: tostring

* **QColor**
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

### Bullet Physics classes

* **btVector3**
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
  * methods:
    * localGetSupportVertexWithoutMarginNonVirtual
    * localGetSupportVertexNonVirtual
    * getMarginNonVirtual
    * getAabbNonVirtual
    * getAabb

* **btConvexInternalShape** (inherits btConvexShape)
  * methods:
    * getImplicitShapeDimensions
    * setImplicitShapeDimensions
    * setSafeMargin(btScalar, btScalar)
    * getAabb
    * getLocalScalingNV
    * getMarginNV

* **btConvexInternalAabbCachingShape** (inherits btConvexInternalShape)
  * methods:
    * recalcLocalAabb

* **btPolyhedralConvexShape** (inherits btConvexInternalShape)
  * (no additional methods registered)

* **btPolyhedralConvexAabbCachingShape** (inherits btPolyhedralConvexShape)
  * methods:
    * getNonvirtualAabb
    * recalcLocalAabb

* **btBoxShape** (inherits btPolyhedralConvexShape)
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
  * properties:
      * margin btScalar
  * methods:
    * getMargin
    * setMargin
    * processAllTriangles

* **btEmptyShape** (inherits btConcaveShape)
  * properties:
      * margin btScalar
  * methods:
    * getMargin
    * setMargin
    * processAllTriangles

* **btStaticPlaneShape** (inherits btConcaveShape)
  * constructors:
      * btStaticPlaneShape(btVector3 planeNormal, btScalar planeConstant)
  * methods:
    * getPlaneNormal
    * getPlaneConstant
  * properties:
      * planeNormal btVector3 (read-only)
      * planeConstant btScalar (read-only)

* **btTriangleMeshShape** (inherits btConcaveShape)
  * methods:
    * getMeshInterface
    * getLocalAabbMin
    * getLocalAabbMax
    * recalcLocalAabb
  * properties:
      * meshInterface btStridingMeshInterface*

* **btBvhTriangleMeshShape** (inherits btTriangleMeshShape)
  * constructors:
      * btBvhTriangleMeshShape(btStridingMeshInterface*, bool useQuantizedAabbCompression, bool buildBvh)
  * methods:
    * getOwnsBvh
    * usesQuantizedAabbCompression
    * buildOptimizedBvh
    * refitTree
    * partialRefitTree

* **btGImpactShapeInterface** (inherits btConcaveShape)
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
  * constructors:
      * btSphereShape(btScalar radius)
  * properties:
      * radius btScalar (read-only)
      * unscaledRadius (write-only)
  * methods:
    * getRadius
    * setUnscaledRadius

* **btCapsuleShape** (inherits btConvexInternalShape)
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
  * constructors:
      * btCapsuleShapeX(btScalar radius, btScalar height)

* **btCapsuleShapeZ** (inherits btCapsuleShape)
  * constructors:
      * btCapsuleShapeZ(btScalar radius, btScalar height)

* **btConeShape** (inherits btConvexInternalShape)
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
  * constructors:
      * btConeShapeX(btScalar radius, btScalar height)

* **btConeShapeZ** (inherits btConeShape)
  * constructors:
      * btConeShapeZ(btScalar radius, btScalar height)

* **btCylinderShape** (inherits btConvexInternalShape)
  * methods:
    * getHalfExtentsWithMargin
    * getHalfExtentsWithoutMargin
    * getAabb

* **btCylinderShapeX** (inherits btCylinderShape)
  * constructors:
      * btCylinderShapeX(btVector3 halfExtents)

* **btCylinderShapeZ** (inherits btCylinderShape)
  * constructors:
      * btCylinderShapeZ(btVector3 halfExtents)

* **btMultiSphereShape** (inherits btConvexInternalAabbCachingShape)
  * constructors:
      * btMultiSphereShape(btVector3* positions, btScalar* radii, int numSpheres)
  * methods:
    * getSphereCount
    * getSpherePosition
    * getSphereRadius

* **btCompoundShape** (inherits btCollisionShape)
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
  * constructors:
      * btTetrahedronShapeEx()
  * methods:
    * setVertices

* **btTriangleShape** (inherits btPolyhedralConvexShape)
  * constructors:
      * btTriangleShape(btVector3, btVector3, btVector3)
  * methods:
    * getVertexPtr
    * calcNormal

* **btTriangleShapeEx** (inherits btTriangleShape)
  * constructors:
      * btTriangleShapeEx()
      * btTriangleShapeEx(btVector3, btVector3, btVector3)
      * btTriangleShapeEx(btTriangleShapeEx)
  * methods:
    * applyTransform
    * buildTriPlane
    * overlap_test_conservative

* **btUniformScalingShape** (inherits btConvexShape)
  * constructors:
      * btUniformScalingShape(btConvexShape*, btScalar)
  * methods:
    * getUniformScalingFactor
    * getChildShape
    * getAabb

* **btStridingMeshInterface**
  * properties:
      * scaling btVector3
  * methods:
    * calculateAabbBruteForce
    * getScaling
    * setScaling

* **btTriangleIndexVertexArray** (inherits btStridingMeshInterface)
  * methods:
    * getIndexedMeshArray
    * addIndexedMesh

* **btTriangleMesh** (inherits btTriangleIndexVertexArray)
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
  * constructors:
      * btConvexTriangleMeshShape(btStridingMeshInterface*, bool)
  * methods:
    * getMeshInterface
    * calculatePrincipalAxisTransform

* **btCollisionObject**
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
  * constructors:
      * btDefaultMotionState(btTransform startTrans, btTransform centerOfMassOffset)
      * btDefaultMotionState(btTransform startTrans)

* **btMotionState**
  * methods:
    * getWorldTransform(btTransform&amp;)
    * setWorldTransform(btTransform&amp;)

* **btRigidBody** (inherits btCollisionObject)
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
  * constructors:
      * btRigidBodyConstructionInfo(btScalar mass, btMotionState*, btCollisionShape*, btVector3 inertia)

* **btTypedConstraint**
  * (no methods or properties registered)

* **btPoint2PointConstraint** (inherits btTypedConstraint)
  * constructors:
      * btPoint2PointConstraint(btRigidBody&amp;, btRigidBody&amp;, btVector3, btVector3)
  * methods:
    * setParam

* **btHingeConstraint** (inherits btTypedConstraint)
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
  * constructors:
      * btGeneric6DofConstraint(btRigidBody&amp;, btRigidBody&amp;, btTransform, btTransform, bool)
  * methods:
    * setLinearUpperLimit
    * setLinearLowerLimit
    * setLimit
    * setAxis
    * setParam

* **btGeneric6DofSpringConstraint** (inherits btTypedConstraint)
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
  * constructors:
      * btUniversalConstraint(btRigidBody&amp;, btRigidBody&amp;, btVector3, btVector3, btVector3)
  * methods:
    * setAxis
    * setUpperLimit
    * setLowerLimit

* **btGearConstraint** (inherits btTypedConstraint)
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
  * (no methods or properties registered)

* **btDefaultVehicleRaycaster** (inherits btVehicleRaycaster)
  * (no methods or properties registered)

* **btVehicleTuning**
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
  * (no methods or properties registered)

* **btRaycastVehicle**
  * constructors:
      * btRaycastVehicle(btVehicleTuning, btRigidBody*, btVehicleRaycaster*)
  * methods:
    * setCoordinateSystem
    * addWheel
    * applyEngineForce
    * updateWheelTransform
    * updateVehicle
