extends SceneTree
func _initialize(): call_deferred("run")
func run():
 var sim=load("res://scenes/main.tscn").instantiate()
 sim.set_meta("controller_port",0)
 root.add_child(sim)
 var city=sim.field.mountains.city
 for i in range(3): await physics_frame
 var failed:=false
 print("BUILDINGS ",city.buildings)
 failed=city.buildings!=74
 for p in city.interiors:
  var q=PhysicsRayQueryParameters3D.create(p+Vector3(0,0,3),p-Vector3(0,0,3))
  q.exclude=[sim.drone.get_rid()]
  var hit=sim.get_world_3d().direct_space_state.intersect_ray(q)
  print("OPEN INTERIOR ",p," ",hit.is_empty())
  failed=failed or not hit.is_empty()
 sim.enter_free_roam(18)
 for i in range(180): await physics_frame
 print("CITY SPAWN ",sim.drone.position," crashed=",sim.drone.crashed)
 failed=failed or sim.drone.crashed
 sim.set_process(false)
 sim.drone.freeze=true
 sim.hud_mode=2
 sim.camera.position=Vector3(2300,350,2920)
 sim.camera.look_at(Vector3(2150,160,1980))
 for i in range(30): await process_frame
 if DisplayServer.get_name()!="headless":
  await RenderingServer.frame_post_draw
  root.get_texture().get_image().save_png("res://tests/forgotten-district.png")
 sim.queue_free()
 await process_frame
 print("CITY CHECK ","FAIL" if failed else "PASS")
 quit(1 if failed else 0)
