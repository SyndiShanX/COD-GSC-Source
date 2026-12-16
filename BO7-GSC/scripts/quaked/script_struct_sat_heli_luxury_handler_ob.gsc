/***********************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\quaked\script_struct_sat_heli_luxury_handler_ob.gsc
***********************************************************************/

#using script_64ee381d3dd2061a;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\common\vehicle_omnvar_utility;

#namespace namespace_e788799a43a4940c;

function private autoexec main() {
  vehicle::register_vehicle_init(%"hash_4b9be3851036fd03", &function_f1b9ff7dbff7531);
}

function private function_f1b9ff7dbff7531() {
  if(!vehicle::should_init(%"hash_4b9be3851036fd03")) {
    return;
  }

  function_a910cb8b6fe327a9(%"hash_4b9be3851036fd03");
  utility::registersharedfunc(%"hash_4b9be3851036fd03", #"spawn", &function_ae497706c8a49842);
}

function private function_a910cb8b6fe327a9(var_f2247e4ad4a341e5) {
  callbacks[#"enterend"] = &function_c10917d0538d897b;
  vehicle::generic_init(var_f2247e4ad4a341e5, callbacks);
  leveldataforvehicle = vehicle_omnvar::get_data(var_f2247e4ad4a341e5, 1);
  leveldataforvehicle.ammoids["flares"] = 1;
}

function private function_ae497706c8a49842(spawndata, faildata) {
  if(self.classname == "script_vehicle") {
    vehicle = vehicle::function_66838ba16389a6cd(%"hash_4b9be3851036fd03", spawndata, self);
  } else {
    vehicle = vehicle::default_spawn(%"hash_4b9be3851036fd03", spawndata, faildata);
  }

  if(!isDefined(vehicle)) {
    return;
  }

  vehicle.var_eb113c64ffd5b42b = % "hash_4b9be3851036fd03";
  vehicle namespace_48b810d689b085af::function_f69e0ef626ddf321();
  bundle = getscriptbundle(getxhashasset(%"hash_4b9be3851036fd03"));
  vehicle.borntime = gettime();
  vehicle.var_bceeb379e0985296 = 1;
  vehicle thread namespace_48b810d689b085af::function_83af8c95e95c5466();
  vehicle thread namespace_48b810d689b085af::collision_damage_watcher(bundle);
  vehicle thread namespace_48b810d689b085af::function_b051560c705fc65e(bundle);
  return vehicle;
}

function private function_c10917d0538d897b(vehicle, seatid, oldseatid, player, data) {
  if(data.success) {
    if(seatid == "driver") {
      vehicle thread namespace_48b810d689b085af::function_36f12eef283e0260(player);
    }

    vehicle_omnvar::function_e0aa0be8e3297e0d(vehicle, oldseatid, seatid, player);
  }
}