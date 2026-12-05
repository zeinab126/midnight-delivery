Poly Molly — Courier (recipe courier-f · Poly Molly core 0.2.1)
hash sha256:022c40ad2b2a96a98032f110cfc977c7c1cb2dc7d8cbbe37ae985cf128d4abb4
size 1.3822 x 1.6896 x 0.5419 m (W x H x D) · 3390 triangles
units: 1 unit = 1 metre · +Y up · front +Z · pivot on the ground (y = 0)
receipt: receipt.json records the recipe, settings, seed and a hash of them
license: Poly Molly Free License — free for commercial use, no credit required; do not resell the files or use them to train AI. https://polymolly.dev/license

Godot 4 (the exporter is tested with Godot 4.7.2)
  1. Unzip into your project, anywhere under res:// (the folder courier-f_w1mzc2/ stays together).
  2. Open or instance courier-f_w1mzc2.tscn: Node3D root, the model, a StaticBody3D with 1 collision shape(s)
     and 0 Marker3D socket(s) under "Sockets".
  3. courier-f_w1mzc2.glb alone also works: palette texture with nearest filtering, no vertex colours, so it is never white.
  Rig: Godot imports the skin as a Skeleton3D with 25 bones, T-pose bind, and the test clips (idle, tpose, relaxed, wave, walk, run, sit, carry, chop, drink, eat, sit_drink, sit_eat, sit_desk, drive_low, sit_low, crouch, jog, sprint, crouch_walk, jump_start, jump_air, jump_land, roll, swim, sit_down, stand_up, talk, dance, interact, pick_up, push, punch_jab, hit_chest, death, sword_attack) in an AnimationPlayer; courier-f_w1mzc2.tscn's polymolly_clips.gd sets the loops (the .glb alone: set loop_mode yourself).
     Godot writes the bone names without ":" (mixamorig:Hips → mixamorig_Hips). For retargeted clips: Import › Skeleton3D ›
     Retarget › Bone Map → new BoneMap, profile SkeletonProfileHumanoid (receipt.json rig.map has the Godot name of every bone).
