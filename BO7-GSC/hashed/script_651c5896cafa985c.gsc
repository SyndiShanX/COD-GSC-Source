/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_651c5896cafa985c.gsc
**********************************************/

#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\mp\loot\common_item;
#using scripts\mp\weapons;

#namespace maneki_neko;

function private autoexec __init__system__() {
  system::register(#"maneki_neko", undefined, &pre_main, &post_main);
}

function private pre_main() {}

function private post_main() {
  level endon(#"game_ended");
  weapons::registerusedcallback("maneki_neko", &function_ff1816b9cd7bfd73);
  weapons::registeragentusedcallback("maneki_neko", &function_ff1816b9cd7bfd73);
}

function private function_ff1816b9cd7bfd73(grenade) {
  function_9e9751b04fb88fb5(grenade);
}

function private function_9e9751b04fb88fb5(grenade) {
  grenade endon(#"death");
  grenade waittill(#"missile_stuck", hitent);
  var_48a2f0cf8e57c54 = grenade function_d279b3fce7bd86f();

  if(!isDefined(var_48a2f0cf8e57c54)) {
    grenade delete();
    return;
  }

  params = spawnStruct();
  params.grenade = grenade;
  callback::callback(#"hash_c946c50c706ce5fc", params);
}

function private function_69ee950950db488c() {
  self endon(#"death");
  self endon(#"missile_stuck");
  wait 8;

  if(isDefined(self)) {
    self delete();
  }
}

function private function_d279b3fce7bd86f() {
  if(isDefined(self)) {
    var_25346c448bb89a37 = getclosestpointonnavmesh(self.origin);
  }

  if(getdvarint(@ "scr_debug_vortex", 0)) {
    half_height = (0, 0, 80);
    cylinder(self.origin - half_height, self.origin + half_height, sqrt(16384), (0, 1, 1), 1, int(self.var_71926f64e81b08dd * 20));
  }

  if(isDefined(var_25346c448bb89a37)) {
    if(distance2dsquared(var_25346c448bb89a37, self.origin) <= 16384 && abs(var_25346c448bb89a37[2] - self.origin[2]) <= 80) {
      return var_25346c448bb89a37;
    }
  }
}

function private makepickup() {
  spawnoptions = common_item::function_bc5ff2958b71a708(self.origin, self.angles);
  spawnoptions.var_8d4f327170228364 = 1;
  spawnoptions.baseorigin = self.origin;
  spawnoptions.overrideorigin = self.origin;
  spawnoptions.var_5c41ec8e64770998 = self.origin;
  spawnoptions.dropradiusscale = 0;
  spawnoptions.var_9b09286183ced731 = 1;
  spawnoptions.var_23d3495c57d61bdf = 1;
  spawnoptions.var_b8402e625c429a31 = 1;
  spawnoptions.var_18608bd8660b3a19 = 0;
  itembundle = getscriptbundle(%"hash_11162fc3cc37c9c2");
  item = common_item::function_61c2c0251e742ffd(itembundle, 1, spawnoptions);
  self delete();
}