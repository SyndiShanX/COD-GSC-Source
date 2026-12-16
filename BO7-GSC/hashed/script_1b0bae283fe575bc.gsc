/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1b0bae283fe575bc.gsc
**********************************************/

#using scripts\mp\zm\maps\zm_sat_firefly\zm_sat_firefly_script_garage.gsc;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_fb2fddc9bda96b08;

function private autoexec __init__system__() {
  system::register(#"hash_f24a2976376505e7", undefined, &function_52c0de2564222827, undefined);
}

function function_52c0de2564222827() {
  level thread function_58a61b36ef9c5ad5();
}

function private function_58a61b36ef9c5ad5() {
  level utility::flag_wait("firefly_zone_unlocks_init");
  function_7a5efc4b27183745();
  utility::registersharedfunc(#"relics", #"hash_fffe3af0c01c0420", &function_1d65fd6cc3f6a2f);
  utility::registersharedfunc(#"relics", #"hash_c9559b5984f63640", &function_9473bbab030e1ba3);
  utility::registersharedfunc(#"relics", #"hash_740ebfbd9ecd064f", &function_5c25ba0c39ddfc5a);
  utility::registersharedfunc(#"relics", #"hash_92c4c6c317514acf", &function_ce1aeccb6618b14a);
  utility::registersharedfunc(#"relics", #"hash_e2ca0a7af3d23b7b", &function_2d8889b26dd1237e);
  utility::registersharedfunc(#"relics", #"hash_ef2fe1dfec487c71", &function_1e297b606b2aaa8);
}

function function_2d8889b26dd1237e() {
  level.wonder_veh thread namespace_dfdafd23f30f0cfc::function_d696b1e2e8b90e1d();
}

function function_7a5efc4b27183745() {
  level.var_ce413e678635fd41 = [];
  var_4f65b38bbcd2bd86 = getEntArray("zombie_door", #targetname);

  foreach(trig in var_4f65b38bbcd2bd86) {
    var_362e253be969fb35 = getEntArray(trig.target, "targetname");

    foreach(door in var_362e253be969fb35) {
      if(door.model) {
        switch (door.model) {
          case #"hash_37c2ce1582a5e6d9":
          case #"hash_da4d820d38d0bcac":
          case #"hash_e8cc393a5c0be4cf":
          case #"hash_e8cc3a3a5c0be662":
            door_struct = {
              #targetname: door.targetname, #model: door.model, #angles: door.angles, #origin: door.origin
            };
            level.var_ce413e678635fd41[level.var_ce413e678635fd41.size] = door_struct;
            break;
          default:
            break;
        }
      }
    }
  }
}

function function_1d65fd6cc3f6a2f(tier) {
  level.var_90f55260132d151c = [];
  substr = "farm";

  switch (tier) {
    case 1:
      substr = "farm";
      break;
    case 2:
      substr = "launchpad";
      break;
    case 3:
      substr = "lakefront";
      break;
    default:
      break;
  }

  if(level.var_ce413e678635fd41.size > 0) {
    foreach(door in level.var_ce413e678635fd41) {
      if(issubstr(door.targetname, substr)) {
        Barrier = function_c5623e9db95cc4f9(door);
      }
    }
  }
}

function function_9473bbab030e1ba3() {
  if(level.var_90f55260132d151c.size > 0) {
    foreach(Barrier in level.var_90f55260132d151c) {
      Barrier delete();
    }
  }

  level.var_90f55260132d151c = function_5713d46873b29625(level.var_90f55260132d151c);
}

function function_c5623e9db95cc4f9(mdl) {
  var_281f7aedc7921edd = utility::spawn_model(%"sat_zm_gate_frame_metal_02_relic", mdl.origin, mdl.angles);
  var_62ec925dbe4c59c5 = utility::spawn_model(%"sat_zm_gate_frame_metal_02_relic", mdl.origin + (0, 0, 150), mdl.angles);
  var_62ec925dbe4c59c5 hide();
  level.var_90f55260132d151c[level.var_90f55260132d151c.size] = var_281f7aedc7921edd;
  level.var_90f55260132d151c[level.var_90f55260132d151c.size] = var_62ec925dbe4c59c5;
}

function function_1e297b606b2aaa8() {
  if(level.var_4167c56f077e1806.var_81f89aa28c631a5c) {
    level utility::flag_set("generator_failed_first_time");

    foreach(Generator in level.var_4167c56f077e1806.var_81f89aa28c631a5c) {
      if(!Generator utility::ent_flag("infestation_cleared") && !Generator utility::ent_flag("activated") && !Generator utility::ent_flag("cooling_down")) {
        Generator thread utility::callsharedfunc(#"firefly_pap_quest", #"hash_dd921d8e3237e83a");
      }
    }
  }
}

function function_5c25ba0c39ddfc5a(tier) {
  level.var_65cedb384457695e.active_zones = [];

  switch (tier) {
    case 1:
      level.var_65cedb384457695e.active_zones = ["zone_farm_house", "zone_farm_barn", "zone_farm_garage", "zone_farm_cellar", "zone_farm_outer", "zone_farm_shed", "zone_farm_road", "zone_farm_rear", "zone_farm_gate"];
      zm_quest::function_fe2a9a31ab8fbcab(level.var_65cedb384457695e.active_zones);
      utility::callsharedfunc(#"hash_10ca0141e2d6609b", #"hash_a036ff8b4156ec99", level.var_65cedb384457695e.active_zones);
      break;
    case 2:
      level.var_65cedb384457695e.active_zones = ["zone_launchpad_underground", "zone_launchpad_underground_02", "zone_launchpad_maintenance", "zone_launchpad_control_room", "zone_launchpad_rocket", "zone_launchpad_control_side"];
      zm_quest::function_fe2a9a31ab8fbcab(level.var_65cedb384457695e.active_zones);
      utility::callsharedfunc(#"hash_10ca0141e2d6609b", #"hash_a036ff8b4156ec99", level.var_65cedb384457695e.active_zones);
      break;
    case 3:
      level.var_65cedb384457695e.active_zones = ["zone_lakefront_cabin", "zone_lakefront_cabin_floor2", "zone_lakefront_path_north", "zone_lakefront_cliffs_south", "zone_lakefront_cliffs_north", "zone_lakefront_toolshed"];
      zm_quest::function_fe2a9a31ab8fbcab(level.var_65cedb384457695e.active_zones);
      utility::callsharedfunc(#"hash_10ca0141e2d6609b", #"hash_a036ff8b4156ec99", level.var_65cedb384457695e.active_zones);
      break;
    default:
      break;
  }
}

function function_ce1aeccb6618b14a(tier) {
  level zm_quest::function_765655c7699f9fb7();
  utility::callsharedfunc(#"hash_10ca0141e2d6609b", #"hash_c75006e0ddcb3da4");
}