* [Viewer](https://github.com/bullet-physics-playground/bpp/blob/master/src/viewer.cpp#L88-L234) - instance `v` in the LUA script editor

#### Objects

Base class [Object](https://github.com/bullet-physics-playground/bpp/blob/master/src/objects/object.cpp#L128-L213), derived classes:
* [Sphere](https://github.com/bullet-physics-playground/bpp/blob/master/src/objects/sphere.cpp#L56-L65)
* [Cube](https://github.com/bullet-physics-playground/bpp/blob/master/src/objects/cube.cpp#L62-L72)
* [Cylinder](https://github.com/bullet-physics-playground/bpp/blob/master/src/objects/cylinder.cpp#L58-L68)
* [Plane](https://github.com/bullet-physics-playground/bpp/blob/master/src/objects/plane.cpp#L57-L73)
* [Triangle](https://github.com/bullet-physics-playground/bpp/blob/master/src/objects/triangle.cpp#L64-L76)

Base class [Mesh](https://github.com/bullet-physics-playground/bpp/blob/master/src/objects/mesh.cpp#L205-L219) derived classes:
* [OpenSCAD](https://github.com/bullet-physics-playground/bpp/blob/master/src/objects/openscad.cpp#L163-L169)

#### Helper classes

* [Cam](https://github.com/bullet-physics-playground/bpp/blob/master/src/objects/cam.cpp#L35-L76)
* [Palette](https://github.com/bullet-physics-playground/bpp/blob/master/src/objects/palette.cpp#L102-L110)
* [QColor](https://github.com/bullet-physics-playground/bpp/blob/master/src/viewer.cpp#L202-L210)
* [JoystickInfo](https://github.com/bullet-physics-playground/bpp/blob/master/src/viewer.cpp#L217-L234)

#### Bullet Physics bindings

* [src/lua_bullet.cpp](https://github.com/bullet-physics-playground/bpp/blob/master/src/lua_bullet.cpp) / [https://pybullet.org/Bullet/BulletFull](https://pybullet.org/Bullet/BulletFull/)

## registered classes

### BPP classes
* [Viewer](https://github.com/bullet-physics-playground/bpp/blob/master/src/viewer.cpp#L88-L198)
* [Object](https://github.com/bullet-physics-playground/bpp/blob/master/src/objects/object.cpp#L128-L213)
* [Objects](https://github.com/bullet-physics-playground/bpp/blob/master/src/objects/objects.cpp#L18-L24)
* [Sphere](https://github.com/bullet-physics-playground/bpp/blob/master/src/objects/sphere.cpp#L56-L65)
* [Cube](https://github.com/bullet-physics-playground/bpp/blob/master/src/objects/cube.cpp#L62-L72)
* [Cylinder](https://github.com/bullet-physics-playground/bpp/blob/master/src/objects/cylinder.cpp#L58-L68)
* [Plane](https://github.com/bullet-physics-playground/bpp/blob/master/src/objects/plane.cpp#L57-L73)
* [Triangle](https://github.com/bullet-physics-playground/bpp/blob/master/src/objects/triangle.cpp#L64-L76)
* [Mesh](https://github.com/bullet-physics-playground/bpp/blob/master/src/objects/mesh.cpp#L205-L219)
* [OpenSCAD](https://github.com/bullet-physics-playground/bpp/blob/master/src/objects/openscad.cpp#L163-L169)
* [Cam](https://github.com/bullet-physics-playground/bpp/blob/master/src/objects/cam.cpp#L35-L76)
* [Palette](https://github.com/bullet-physics-playground/bpp/blob/master/src/objects/palette.cpp#L102-L110)
* [QColor](https://github.com/bullet-physics-playground/bpp/blob/master/src/viewer.cpp#L202-L210)
* [JoystickInfo](https://github.com/bullet-physics-playground/bpp/blob/master/src/joystick/joystickinfo.cpp)

### Bullet Physics classes
* [btBoxShape](https://pybullet.org/Bullet/BulletFull/classbtBoxShape.html)
* [btConeShape](https://pybullet.org/Bullet/BulletFull/classbtConeShape.html)
* [btRigidBody](https://pybullet.org/Bullet/BulletFull/classbtRigidBody.html)
* [btTransform](https://pybullet.org/Bullet/BulletFull/classbtTransform.html)
* [btWheelInfo](https://pybullet.org/Bullet/BulletFull/classbtWheelInfo.html)
* [JoystickInfo](https://github.com/bullet-physics-playground/bpp/blob/master/src/objects/joystickinfo.cpp)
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
* [btRigidBodyConstructionInfo](https://pybullet.org/Bullet/BulletFull/classbtRigidBodyConstructionInfo.html)
* [btVehicleTuning](https://pybullet.org/Bullet/BulletFull/classbtVehicleTuning.html)
* [Camera](https://github.com/bullet-physics-playground/bpp/blob/master/src/objects/cam.cpp)
* [class_info_data](https://github.com/bullet-physics-playground/bpp/blob/master/src/objects/class_info_data.cpp)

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
    * savePrefs()
    * loadPrefs()
    * clearDebugText()
    * quickRender(string)
    * toPOV() -> string
  * properties:
      * cam Cam*
      * gravity btVector3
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

* **Mesh** (inherits Object)
  * constructors:
      * Mesh()
      * Mesh(string filename)
      * Mesh(string filename, btScalar mass)
  * properties:
      * shape btGImpactMeshShape*
      * mesh btTriangleMesh*
  * operators: tostring

* **OpenSCAD** (inherits Mesh)
  * constructors:
      * OpenSCAD(string sdl, btScalar mass)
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

* **btQuaternion**
  * constructors:
      * btQuaternion()
      * btQuaternion(btVector3 axis, btScalar angle)
      * btQuaternion(btScalar x, btScalar y, btScalar z, btScalar w)
  * methods:
    * angle
    * dot
    * farthest
    * getAngle
    * getAxis
    * getIdentity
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
    * setEuler
    * setEulerZYX
    * setMax
    * setMin
    * setRotation
    * setW
    * setX
    * setY
    * setZ
    * slerp
    * w
    * x
    * y
    * z

* **btTransform**
  * constructors:
      * btTransform()
      * btTransform(btQuaternion, btVector3)
  * methods:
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