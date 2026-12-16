/****************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\quaked\script_struct_sat_mil_boat_pgb_wz.gsc
****************************************************************/

#using scripts\mp\interaction.gsc;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\common\vehicle_occupancy;
#using scripts\common\vehicle_omnvar_utility;

#namespace namespace_115539d4c037cec6;

function private autoexec main() {
  vehicle::register_vehicle_init(%"hash_55e26733232504a1", &function_aedd9ec9dcfd4f62);
}

function function_aedd9ec9dcfd4f62() {
  if(!vehicle::should_init(%"hash_55e26733232504a1")) {
    return;
  }

  callbacks[#"enterend"] = &function_3256423bde000c98;
  vehicle::generic_init(%"hash_55e26733232504a1", callbacks);
  utility::registersharedfunc(%"hash_55e26733232504a1", #"spawn", &function_8241266ddd1256f);
}

function function_8241266ddd1256f(spawndata, faildata) {
  vehicle = vehicle::default_spawn(%"hash_55e26733232504a1", spawndata, faildata);

  if(!isDefined(vehicle)) {
    return;
  }

  function_2fd54018abbc8c34(vehicle);
  vehicle thread function_efd01b753d4f65b7();
  return vehicle;
}

function function_3256423bde000c98(vehicle, seatid, oldseatid, player, data) {
  if(isDefined(oldseatid)) {
    switch (oldseatid) {
      case #"hash_93b2a7bb58e45e50":
        vehicle.var_cfdb90d32a19620a[1] setusableenabled(1);
        break;
      case #"hash_d3214a911a48d323":
        vehicle.var_cfdb90d32a19620a[0] setusableenabled(1);
        break;
      default:
        break;
    }
  }

  vehicle_omnvar::function_e0aa0be8e3297e0d(vehicle, oldseatid, seatid, player);
}

function function_18a0386b090d27d2(vehicle, seatid, newseatid, player, data) {
  switch (seatid) {
    case #"hash_93b2a7bb58e45e50":
      vehicle.var_cfdb90d32a19620a[1] setusableenabled(1);
      break;
    case #"hash_d3214a911a48d323":
      vehicle.var_cfdb90d32a19620a[0] setusableenabled(1);
      break;
    default:
      break;
  }
}

function function_2fd54018abbc8c34(vehicle) {
  var_8b86b59b345b5309 = vehicle gettagorigin("tag_gunner1");
  var_9b9383a71e181360 = vehicle gettagorigin("tag_gunner2");
  vehicle.var_cfdb90d32a19620a = [];
  vehicle.var_cfdb90d32a19620a[0] = interaction::register_interact(var_8b86b59b345b5309 + (0, 0, 75), 65, &function_fc1d3325e8f1e8d0, &"vehicles_hints/enter_pgb");
  vehicle.var_cfdb90d32a19620a[1] = interaction::register_interact(var_9b9383a71e181360 + (0, 0, 75), 65, &function_c04d45c48d80cebd, &"vehicles_hints/enter_pgb");
  vehicle function_c4e1073e22dcaf09();
}

function function_c4e1073e22dcaf09() {
  vehicle = self;

  foreach(var_70a5228080567da6 in vehicle.var_cfdb90d32a19620a) {
    var_70a5228080567da6 sethintonobstruction("show");
    var_70a5228080567da6 linkTo(vehicle);
    var_70a5228080567da6 enableplayeruseforallplayers();
    var_70a5228080567da6 setusableenabled(1);
    var_70a5228080567da6 setusefov(180);
    var_70a5228080567da6 setuserange(65);
  }
}

function function_c04d45c48d80cebd(player) {
  vehicle = self getlinkedparent();
  thread vehicle_occupancy::enter(vehicle, "front_left", player);
}

function function_fc1d3325e8f1e8d0(player) {
  vehicle = self getlinkedparent();
  thread vehicle_occupancy::enter(vehicle, "back_right", player);
}

function function_efd01b753d4f65b7() {
  self endon(#"game_ended");
  self endon(#"death");
  self.var_471e4d1feea0f13e = gettime();
  self.var_e7a2f42084492834 = self.maxhealth / 100 * getdvarint(@ "hash_963f2d65b4b256a1", 2);

  while(true) {
    if(self vehicle_isonground() && getdvarint(@ "hash_368f06081590f201", 2000) > 0) {
      if(self.var_471e4d1feea0f13e + getdvarint(@ "hash_368f06081590f201", 2000) < gettime()) {
        self dodamage(self.var_e7a2f42084492834, self.origin, undefined, undefined, "MOD_CRUSH");
      }
    } else {
      self.var_471e4d1feea0f13e = gettime();
    }

    waitframe();
  }
}