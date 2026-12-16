/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_c9364426f358755.gsc
*********************************************/

#using scripts\mp\zm\systems\time_travel.gsc;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_ed38d631807ab6b0;

function private autoexec __init__system__() {
  system::register(#"hash_5c1e988014eb631", "anywhere_but_here", &pre_main, &post_main);
}

function private pre_main() {
  utility::registersharedfunc("anywhere_but_here", #"hash_590b47e0428d4ab3", &function_bf6363e79a1a43f6);
}

function private post_main() {
  if(isofflinetoolrun(31)) {
    return;
  }

  function_c32b3362fe939a0e();
  level.var_a5b16f887c432c02 = &function_fd0bac65e140209a;
}

function private function_bf6363e79a1a43f6() {
  if(isofflinetoolrun(31)) {
    return;
  }

  var_28dfa6f197d4d46a = zone_manager::function_90e5c3e2272b0130(self.origin + (0, 0, 32));

  if(isDefined(var_28dfa6f197d4d46a)) {
    var_51c533560222849c = [var_28dfa6f197d4d46a.zone_name];
  }

  if(isDefined(level.var_55bc6f15db372852)) {
    if(!isDefined(var_51c533560222849c)) {
      var_51c533560222849c = [];
    }

    var_51c533560222849c = arraycombine(var_51c533560222849c, level.var_55bc6f15db372852);
  }

  if(level.timetravel) {
    if(!isDefined(var_51c533560222849c)) {
      var_51c533560222849c = [];
    }

    var_f5a228ba6b1cbdbb = namespace_45988aed0166403c::function_c81048da0a68bc6e();
    var_767dd086555264ff = [];

    foreach(timeline in level.timetravel.var_320fca7b67b6b7d2) {
      if(timeline.name != var_f5a228ba6b1cbdbb.name) {
        if(timeline.zones) {
          var_767dd086555264ff = arraycombine(var_767dd086555264ff, timeline.zones);
        }
      }
    }

    var_51c533560222849c = arraycombine(var_51c533560222849c, var_767dd086555264ff);
  }

  return zone_manager::function_aeaa8dd788ed9b16(level.var_257b383ff3e70ec6, 0, var_51c533560222849c, undefined, 256);
}

function private function_c32b3362fe939a0e() {
  var_d741aeceea421b0e = utility::getStructArray("player_respawn_point", "targetname");
  level.var_2646736de1ec6a34 = [];

  foreach(var_1e4139ca72a33905 in var_d741aeceea421b0e) {
    var_8c4fe62d01999d1e = zone_manager::function_90e5c3e2272b0130(var_1e4139ca72a33905.origin);
    var_1e4139ca72a33905.zone_name = var_8c4fe62d01999d1e.zone_name ?? var_1e4139ca72a33905.script_noteworthy;
    level.var_2646736de1ec6a34[level.var_2646736de1ec6a34.size] = var_1e4139ca72a33905;
  }
}

function function_fd0bac65e140209a() {
  zone_manager::function_fc479cad41a1ae1d();
}

function function_8b6ed56c2aa29c10(var_63730403c6dbc870) {
  if(!isarray(var_63730403c6dbc870)) {
    var_63730403c6dbc870 = [var_63730403c6dbc870];
  }

  if(!isDefined(level.var_55bc6f15db372852)) {
    level.var_55bc6f15db372852 = [];
  }

  level.var_55bc6f15db372852 = arraycombine(level.var_55bc6f15db372852, var_63730403c6dbc870);
}

function function_b6e1bfb4a3c023ef(var_63730403c6dbc870) {
  if(!isarray(var_63730403c6dbc870)) {
    var_63730403c6dbc870 = [var_63730403c6dbc870];
  }

  foreach(zone_name in var_63730403c6dbc870) {
    if(arraycontains(level.var_55bc6f15db372852, zone_name)) {
      arrayremove(level.var_55bc6f15db372852, zone_name);
    }
  }
}