/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_369c16ff99ec645f.gsc
**********************************************/

#using script_76a5a0fecaa92dae;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_29aaf76a702949d2;

function private autoexec __init__system__() {
  system::register("flavor_hex", #"bgb", &__init__, undefined);
}

function __init__() {
  bgb::register("flavor_hex", "activated", 1, undefined, undefined, &validation, &function_817d950dda3d14a);
  utility::registersharedfunc(#"bgb", #"hash_45ed0fa0c5ff853d", &function_fc00ecaa26c7c25c);
}

function function_817d950dda3d14a() {
  thread function_7e891573d0642e7a();
}

function validation() {
  return true;
}

function function_7e891573d0642e7a() {
  self endon(#"disconnect");
  var_ad0adb31b9b40489 = [];
  var_e97a4f4962bc3f25 = bgb::function_ad853cdb036bfd57("flavor_hex");

  foreach(key, bgb in level.gobblegums) {
    if(level.players.size < 2 && key == #"near_death_experience") {
      continue;
    }

    if(bgb.rarity === "Ultra" && key) {
      var_ad0adb31b9b40489[var_ad0adb31b9b40489.size] = key;
    }
  }

  foreach(bgb in self.var_b02f6e7abbbc8a84) {
    if(arraycontains(var_ad0adb31b9b40489, bgb)) {
      var_ad0adb31b9b40489 = arrayremove(var_ad0adb31b9b40489, bgb);
    }
  }

  foreach(bgb in level.var_7dcdb497cf0b70a7) {
    if(arraycontains(var_ad0adb31b9b40489, bgb)) {
      var_ad0adb31b9b40489 = arrayremove(var_ad0adb31b9b40489, bgb);
    }
  }

  var_ec8f22d0f9fe1f80 = utility::array_random(var_ad0adb31b9b40489);

  if(isxhash(var_ec8f22d0f9fe1f80)) {
    keys = getarraykeys(level.bgb);

    foreach(key in keys) {
      if(getxhash(key) === var_ec8f22d0f9fe1f80) {
        var_ec8f22d0f9fe1f80 = key;
      }
    }
  }

  self waittill("bgb_update_take_" + "flavor_hex");
  self.var_4317de3baf10e68d[0] = var_ec8f22d0f9fe1f80;
  bgb::function_d9c0fbf34ae14706(var_e97a4f4962bc3f25, var_ec8f22d0f9fe1f80, 1, 0);
}

function function_fc00ecaa26c7c25c(var_b4fc895a9ffa7b8f) {
  assert(isarray(var_b4fc895a9ffa7b8f), "<dev string:x24>");
  level.var_7dcdb497cf0b70a7 = var_b4fc895a9ffa7b8f;
}