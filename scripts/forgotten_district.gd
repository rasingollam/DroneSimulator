extends Node3D
## Metre-scale deterministic architecture; open interiors use separate colliders.
var field: Node3D
var region: Node3D
var concrete: Material
var steel: Material
var glass: Material
var road: Material
var buildings:=0
var interiors: Array[Vector3]=[]
var batches: Dictionary={}
func box(size: Vector3,p: Vector3,material: Material,solid: bool=true) -> void:
 var key:=material.get_instance_id()
 if not batches.has(key): batches[key]={"material":material,"transforms":[]}
 batches[key].transforms.append(Transform3D(Basis.from_scale(size),p))
 if solid:
  var collider:=CollisionShape3D.new()
  var shape:=BoxShape3D.new()
  shape.size=size
  collider.shape=shape
  collider.position=p
  $Collision.add_child(collider)
func build(world: Node3D,mountains: Node3D) -> void:
 field=world
 region=mountains
 position=Vector3(2300,90,2200)
 var body:=StaticBody3D.new()
 body.name="Collision"
 add_child(body)
 var art: Node3D=region.landmark_root.art
 concrete=art.pbr("concrete",4,Color("85857b"))
 steel=art.pbr("corrugated",3,Color("41474a"),0.4)
 glass=field.mat("53696d",0.35)
 road=field.textured("asphalt",0.2,Color("777b75"))
 for offset in [-600,-300,0,300,600]:
  box(Vector3(1450,0.16,30),Vector3(0,0.08,offset),road)
  box(Vector3(30,0.16,1450),Vector3(offset,0.08,0),road)
  for i in range(-35,36):
   box(Vector3(7,0.01,0.15),Vector3(i*20,0.17,offset),concrete,false)
 # Twelve tall towers: first three contain open ground and mechanical floors.
 for i in range(12):
  var p:=Vector3(-620+(i%4)*150,0,-620+(i/4)*150)
  tower(p,180 if i==0 else 80+(i%4)*20,Vector2(45,45) if i==0 else Vector2(35,40),i<3)
 for i in range(20): tower(Vector3(100+(i%5)*115,0,-630+(i/5)*135),25+(i%6)*5,Vector2(25,35),false)
 for i in range(15): tower(Vector3(-650+(i%5)*130,0,30+(i/5)*115),12+(i%4)*4,Vector2(25,30),false)
 for i in range(3): skeleton(Vector3(150+i*150,0,-130),60+i*20)
 mall(Vector3(-430,0,-120))
 for i in range(8): tower(Vector3(120+(i%4)*150,0,340+(i/4)*180),8+i%3*3,Vector2(60,40),i==0)
 for i in range(15): tower(Vector3(-650+(i%5)*125,0,380+(i/5)*110),5+i%4*2,Vector2(15,20),false)
 # Walk-through skybridge, with real floor, roof and narrow side rails.
 var bridge:=Vector3(-545,48,-620)
 box(Vector3(110,0.4,8),bridge,concrete)
 box(Vector3(110,0.3,8),bridge+Vector3.UP*5,steel)
 for side in [-1,1]: box(Vector3(110,1,0.25),bridge+Vector3(0,0.7,side*3.9),steel)
 interiors.append(position+bridge+Vector3.UP*2)
 for i in range(12):
  var x: float=-680+i*55
  if i==6: continue
  box(Vector3(54,0.8,22),Vector3(x,12,650),road)
  for side in [-1,1]: box(Vector3(54,0.8,0.4),Vector3(x,13,650+side*10.8),concrete)
  box(Vector3(3,12,10),Vector3(x,6,650),concrete)
 for i in range(25):
  var p:=Vector3(-650+i*48,0.8,300 if i%2 else 0)
  box(Vector3(4,1.4,1.9),p,steel)
  box(Vector3(2,0.7,1.7),p+Vector3.UP,glass)
 for i in range(30):
  var p:=Vector3(80+(i%6)*65,1.5,390+(i/6)*35)
  box(Vector3(12,3,2.5),p,steel)
 var forests: Array[Vector3]=[Vector3(1670,0,2830),Vector3(2850,0,2760),Vector3(2700,0,1650)]
 field.get_node("Vegetation").add_mountain_forest(field,forests)
 for data in batches.values():
  var mesh:=BoxMesh.new()
  mesh.size=Vector3.ONE
  var batch:=MultiMesh.new()
  batch.transform_format=MultiMesh.TRANSFORM_3D
  batch.mesh=mesh
  batch.instance_count=data.transforms.size()
  for i in range(batch.instance_count): batch.set_instance_transform(i,data.transforms[i])
  var instance:=MultiMeshInstance3D.new()
  instance.multimesh=batch
  instance.material_override=data.material
  add_child(instance)
func tower(p: Vector3,height: float,size: Vector2,open: bool) -> void:
 buildings+=1
 if not open:
  box(Vector3(size.x,height,size.y),p+Vector3.UP*height*0.5,concrete)
 else:
  for x in [-1,1]:
   for z in [-1,1]: box(Vector3(1.2,height,1.2),p+Vector3(x*(size.x*0.5-0.6),height*0.5,z*(size.y*0.5-0.6)),concrete)
  for level in range(0,int(height),4):
   # A 5 m shaft remains open through every slab.
   box(Vector3(size.x-5,0.3,size.y),p+Vector3(-2.5,level,0),concrete)
   box(Vector3(5,0.3,size.y-5),p+Vector3(size.x*0.5-2.5,level,-2.5),concrete)
   if level in [0,4,48,52]: continue
   for side in [-1,1]:
    box(Vector3(size.x,2.7,0.3),p+Vector3(0,level+1.6,side*size.y*0.5),glass)
    box(Vector3(0.3,2.7,size.y),p+Vector3(side*size.x*0.5,level+1.6,0),glass)
  interiors.append(position+p+Vector3.UP*2)
 for level in range(4,int(height),4):
  for side in [-1,1]:
   box(Vector3(size.x+0.2,0.3,0.4),p+Vector3(0,level,side*size.y*0.5),steel,false)
 box(Vector3(size.x+1,0.4,size.y+1),p+Vector3.UP*height,concrete)
 box(Vector3(8,0.02,8),p+Vector3.UP*(height+0.22),road,false)
func skeleton(p: Vector3,height: float) -> void:
 buildings+=1
 for x in [-18,18]:
  for z in [-18,18]: box(Vector3(1,height,1),p+Vector3(x,height*0.5,z),concrete)
 for level in range(0,int(height),4):
  box(Vector3(31,0.35,40),p+Vector3(-4.5,level,0),concrete)
  box(Vector3(9,0.35,31),p+Vector3(15.5,level,-4.5),concrete)
 box(Vector3(1.2,height+20,1.2),p+Vector3(24,(height+20)*0.5,0),steel)
 box(Vector3(65,1.2,1.2),p+Vector3(20,height+18,0),steel)
func mall(p: Vector3) -> void:
 buildings+=1
 for level in range(0,26,5):
  for side in [-1,1]:
   box(Vector3(30,0.4,80),p+Vector3(side*35,level,0),concrete)
   box(Vector3(40,0.4,20),p+Vector3(0,level,side*30),concrete)
 for side in [-1,1]: box(Vector3(0.5,25,80),p+Vector3(side*50,12.5,0),concrete)
 interiors.append(position+p+Vector3.UP*3)
