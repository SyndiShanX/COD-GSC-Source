/*****************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\quaked\script_struct_ob_sat_tactical_raft.gsc
*****************************************************************/

#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\common\vehicle_occupancy;
#using scripts\mp\events;
#using scripts\mp\vehicles\damage;

#namespace namespace_1969bd1c90ec4348;

function private autoexec main() {
  vehicle::register_vehicle_init(level.projectbundle.var_53c4124af039142e ? vehicle::function_ce37932c0f5e0c24(#"scripts/quaked/script_struct_ob_sat_tactical_raft.gsc") : vehicle::function_c9d59ae50eee9bb1(#"scripts/quaked/script_struct_ob_sat_tactical_raft.gsc"), &function_6827e329c26ac203);
}

function private function_6827e329c26ac203() {
  vehicle::generic_init(level.projectbundle.var_53c4124af039142e ? vehicle::function_ce37932c0f5e0c24(#"scripts/quaked/script_struct_ob_sat_tactical_raft.gsc") : vehicle::function_c9d59ae50eee9bb1(#"scripts/quaked/script_struct_ob_sat_tactical_raft.gsc"));
  utility::registersharedfunc(level.projectbundle.var_53c4124af039142e ? vehicle::function_ce37932c0f5e0c24(#"scripts/quaked/script_struct_ob_sat_tactical_raft.gsc") : vehicle::function_c9d59ae50eee9bb1(#"scripts/quaked/script_struct_ob_sat_tactical_raft.gsc"), #"spawn", &function_a791ee299ba3f468);
  damage::set_pre_mod_damage_callback(level.projectbundle.var_53c4124af039142e ? vehicle::function_ce37932c0f5e0c24(#"scripts/quaked/script_struct_ob_sat_tactical_raft.gsc") : vehicle::function_c9d59ae50eee9bb1(#"scripts/quaked/script_struct_ob_sat_tactical_raft.gsc"), &function_c8af33bec346f6e0);
}

function private function_c8af33bec346f6e0(data) {
  return true;
}

function function_a791ee299ba3f468(spawndata, faildata) {
  if(self.classname == "script_vehicle") {
    vehicle = vehicle::function_66838ba16389a6cd(level.projectbundle.var_53c4124af039142e ? vehicle::function_ce37932c0f5e0c24(#"scripts/quaked/script_struct_ob_sat_tactical_raft.gsc") : vehicle::function_c9d59ae50eee9bb1(#"scripts/quaked/script_struct_ob_sat_tactical_raft.gsc"), spawndata, self);
  } else {
    vehicle = vehicle::default_spawn(level.projectbundle.var_53c4124af039142e ? vehicle::function_ce37932c0f5e0c24(#"scripts/quaked/script_struct_ob_sat_tactical_raft.gsc") : vehicle::function_c9d59ae50eee9bb1(#"scripts/quaked/script_struct_ob_sat_tactical_raft.gsc"), spawndata, faildata);
  }

  vehicle utility::function_7c10ea82c1e305b8("visiblity", "hide");
  vehicle utility::function_7c10ea82c1e305b8("stability", "stable");
  vehicle utility::function_7c10ea82c1e305b8("spawn", "spawn");
  vehicle_occupancy::register_instance(vehicle);
  function_46aa9a1a329f725a(vehicle);
  return vehicle;
}

function private function_46aa9a1a329f725a(vehicle) {
  if(!isDefined(level.projectbundle.var_53c4124af039142e ? vehicle::function_ce37932c0f5e0c24(#"scripts/quaked/script_struct_ob_sat_tactical_raft.gsc") : vehicle::function_c9d59ae50eee9bb1(#"scripts/quaked/script_struct_ob_sat_tactical_raft.gsc"))) {
    return;
  }

  vehicle thread function_efd01b753d4f65b7();

  vehicle thread function_27bcfc9cf2512d6();
}

function private function_efd01b753d4f65b7() {
  vehicle = self;
  var_f369d582122db796 = 0;

  while(!vehicle vehicle::is_husk()) {
    vehicle waittill(#"touch", var_ddac7074575c2baa);

    if(isPlayer(var_ddac7074575c2baa)) {
      if(vehicle.occupants.size <= 0) {
        if(var_ddac7074575c2baa events::events_issliding()) {
          function_e3126ed2f446be60(vehicle, var_ddac7074575c2baa, getdvarfloat(@ "hash_28ed8bc7b7d06354", 12.5), getdvarfloat(@ "hash_8eea322c6080754d", 2.5), var_f369d582122db796);
        } else if(var_ddac7074575c2baa ismeleeing() && var_ddac7074575c2baa getstance() != "prone") {
          var_eed5028e35272cf1 = var_ddac7074575c2baa getmovingplatformparent();

          if(!isDefined(var_eed5028e35272cf1)) {
            function_e3126ed2f446be60(vehicle, var_ddac7074575c2baa, getdvarfloat(@ "hash_e1b638da1de05b09", 7.5), getdvarfloat(@ "hash_9cd4710984d2f6e8", 2.5), var_f369d582122db796);
          } else {
            println("<dev string:x24>");
          }
        }
      } else {
        println("<dev string:x4b>");
      }
    }

    waitframe();
  }

  println("<dev string:x69>");
}

function private function_e3126ed2f446be60(var_7622fc98cc781399, var_ddac7074575c2baa, var_ede3236bc61d395b, var_f36f932960ff04df, var_f369d582122db796) {
  time = gettime();

  if(isDefined(var_7622fc98cc781399)) {
    if(time > var_f369d582122db796 && var_7622fc98cc781399 vehicle_getspeed() < 1) {
      force = vectornormalize2(anglesToForward(var_ddac7074575c2baa getplayerangles()));
      force *= var_ede3236bc61d395b;
      force += (0, 0, var_f36f932960ff04df);
      var_7622fc98cc781399 vehphys_impulse(force, var_ede3236bc61d395b, 1);
      var_f369d582122db796 = time + getdvarint(@ "hash_fcdfd07fd84d73a6", 2500);
    }
  }
}

function private function_27bcfc9cf2512d6() {
  vehicle = self;
  vehicle endon(#"death");

  while(true) {
    waitframe();
  }
}

# /