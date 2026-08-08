* [Viewer](https://github.com/bullet-physics-playground/bpp/blob/master/src/viewer.cpp#L184-L380) - instance `v` in the LUA script editor

#### Objects

Base class [Object](https://github.com/bullet-physics-playground/bpp/blob/master/src/objects/object.cpp#L146-L232), derived classes:
* [Sphere](https://github.com/bullet-physics-playground/bpp/blob/master/src/objects/sphere.cpp#L56-L66)
* [Cube](https://github.com/bullet-physics-playground/bpp/blob/master/src/objects/cube.cpp#L61-L72)
* [Cylinder](https://github.com/bullet-physics-playground/bpp/blob/master/src/objects/cylinder.cpp#L58-L69)
* [Plane](https://github.com/bullet-physics-playground/bpp/blob/master/src/objects/plane.cpp#L54-L71)
* [Triangle](https://github.com/bullet-physics-playground/bpp/blob/master/src/objects/triangle.cpp#L61-L74)
* [Cone](https://github.com/bullet-physics-playground/bpp/blob/master/src/objects/cone.cpp#L67-L79)
* [SoftBody](https://github.com/bullet-physics-playground/bpp/blob/master/src/objects/softbody.cpp#L88-L144) - a Bullet `btSoftBody` cloth patch (see [RigidSoftContact](https://github.com/bullet-physics-playground/bpp/blob/master/src/objects/rigidsoftcontact.cpp#L31-L44) below for its rigid-body contact reports)
* [Terrain](https://github.com/bullet-physics-playground/bpp/blob/master/src/objects/terrain.cpp#L119-L129) - a static `btBvhTriangleMeshShape` built up triangle by triangle

Base class [Mesh](https://github.com/bullet-physics-playground/bpp/blob/master/src/objects/mesh.cpp#L293-L310) derived classes:
* [OpenSCAD](https://github.com/bullet-physics-playground/bpp/blob/master/src/objects/openscad.cpp#L178-L185)

#### Helper classes

* [Cam](https://github.com/bullet-physics-playground/bpp/blob/master/src/objects/cam.cpp#L55-L99)
* [Palette](https://github.com/bullet-physics-playground/bpp/blob/master/src/objects/palette.cpp#L104-L113)
* [QColor](https://github.com/bullet-physics-playground/bpp/blob/master/src/viewer.cpp#L334-L343)
* [JoystickInfo](https://github.com/bullet-physics-playground/bpp/blob/master/src/viewer.cpp#L350-L368)
* [SpaceNavigatorAxes](https://github.com/bullet-physics-playground/bpp/blob/master/src/viewer.cpp#L370-L379)
* [RigidSoftContact](https://github.com/bullet-physics-playground/bpp/blob/master/src/objects/rigidsoftcontact.cpp#L31-L44) - one row of `SoftBody:getContact(i)`, describing a soft-body node's contact against a rigid body

#### Bullet Physics bindings

* [src/lua_bullet.cpp](https://github.com/bullet-physics-playground/bpp/blob/master/src/lua_bullet.cpp) / [https://pybullet.org/Bullet/BulletFull](https://pybullet.org/Bullet/BulletFull/)

## registered classes

### BPP classes
* [Viewer](https://github.com/bullet-physics-playground/bpp/blob/master/src/viewer.cpp#L184-L380)
* [Object](https://github.com/bullet-physics-playground/bpp/blob/master/src/objects/object.cpp#L146-L232)
* [Objects](https://github.com/bullet-physics-playground/bpp/blob/master/src/objects/objects.cpp#L16-L23)
* [Sphere](https://github.com/bullet-physics-playground/bpp/blob/master/src/objects/sphere.cpp#L56-L66)
* [Cube](https://github.com/bullet-physics-playground/bpp/blob/master/src/objects/cube.cpp#L61-L72)
* [Cylinder](https://github.com/bullet-physics-playground/bpp/blob/master/src/objects/cylinder.cpp#L58-L69)
* [Plane](https://github.com/bullet-physics-playground/bpp/blob/master/src/objects/plane.cpp#L54-L71)
* [Triangle](https://github.com/bullet-physics-playground/bpp/blob/master/src/objects/triangle.cpp#L61-L74)
* [Cone](https://github.com/bullet-physics-playground/bpp/blob/master/src/objects/cone.cpp#L67-L79)
* [Mesh](https://github.com/bullet-physics-playground/bpp/blob/master/src/objects/mesh.cpp#L293-L310)
* [OpenSCAD](https://github.com/bullet-physics-playground/bpp/blob/master/src/objects/openscad.cpp#L178-L185)
* [SoftBody](https://github.com/bullet-physics-playground/bpp/blob/master/src/objects/softbody.cpp#L88-L144)
* [RigidSoftContact](https://github.com/bullet-physics-playground/bpp/blob/master/src/objects/rigidsoftcontact.cpp#L31-L44)
* [Terrain](https://github.com/bullet-physics-playground/bpp/blob/master/src/objects/terrain.cpp#L119-L129)
* [Cam](https://github.com/bullet-physics-playground/bpp/blob/master/src/objects/cam.cpp#L55-L99)
* [Palette](https://github.com/bullet-physics-playground/bpp/blob/master/src/objects/palette.cpp#L104-L113)
* [QColor](https://github.com/bullet-physics-playground/bpp/blob/master/src/viewer.cpp#L334-L343)
* [JoystickInfo](https://github.com/bullet-physics-playground/bpp/blob/master/src/viewer.cpp#L350-L368)
* [SpaceNavigatorAxes](https://github.com/bullet-physics-playground/bpp/blob/master/src/viewer.cpp#L370-L379)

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
* [btGImpactShapeInterface](https://pybullet.org/Bullet/BulletFull/classbtGImpactShapeInterface.html)
* [btGeneric6DofConstraint](https://pybullet.org/Bullet/BulletFull/classbtGeneric6DofConstraint.html)
* [btPoint2PointConstraint](https://pybullet.org/Bullet/BulletFull/classbtPoint2PointConstraint.html)
* [btPolyhedralConvexShape](https://pybullet.org/Bullet/BulletFull/classbtPolyhedralConvexShape.html)
* [btStridingMeshInterface](https://pybullet.org/Bullet/BulletFull/classbtStridingMeshInterface.html)
* [btConvexTriangleMeshShape](https://pybullet.org/Bullet/BulletFull/classbtConvexTriangleMeshShape.html)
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
* [Camera](https://github.com/bullet-physics-playground/bpp/blob/master/src/objects/cam.cpp#L58-L61) (qglviewer::Camera, the base class [Cam](https://github.com/bullet-physics-playground/bpp/blob/master/src/objects/cam.cpp#L55-L99) extends)

## class details

### BPP classes

* **Viewer**
  * constructors:
      * Viewer()
  * methods:
    * setCam(Cam*)
    * getCam() -> Cam*
    * add(Object*)
    * remove(Object*) -> Object*
    * setTau(btScalar) - overall constraint solver Tau (see [Stepping the World](http://bulletphysics.org/mediawiki-1.5.8/index.php/Stepping_the_World))
    * setErp(btScalar)
    * setErp2(btScalar)
    * setCfm(btScalar)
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
    * onSpaceNavigator(function)
    * cycleObject(function)
    * onParamChanged(function)
    * addParam(string name, QVariant value) - registers a live-tunable script param
    * addParam(string name, btScalar value, btScalar min, btScalar max) - same, as a bounded slider
    * getParam(string name) -> QVariant
    * getParams() -> table&lt;string, QVariant&gt;
    * savePrefs()
    * loadPrefs()
    * clearDebugText()
    * quickRender(string)
    * toPOV() -> string
  * properties:
      * cam Cam*
      * gravity btVector3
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
      * pov string (read-only)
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

* **Objects** (inherits Object)
  * constructors:
      * Objects()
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