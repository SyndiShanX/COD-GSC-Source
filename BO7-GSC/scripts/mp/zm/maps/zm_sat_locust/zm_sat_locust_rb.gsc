/*****************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\maps\zm_sat_locust\zm_sat_locust_rb.gsc
*****************************************************************/

#using scripts\mp\zm\traps\fire_trap.gsc;
#using scripts\mp\zm\systems\zm_round_spawning.gsc;
#using scripts\mp\zm\systems\zm_round_accelerant.gsc;
#using scripts\mp\doorbuy.gsc;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using script_c9364426f358755;
#using scripts\common\utility;

#namespace namespace_215fa3828a7dd880;

function init() {
  level thread namespace_9f30f5390242b251::function_84fea488c9cd2064();
  level thread namespace_3f111107c49ee3c::pre_init();
  level thread zm_round_spawning::function_c134fd55f45903e6(%"hash_60eeed8dde689bd0");
  level thread function_1c26fd953f31a67f();
  level thread function_f5b5ff154f2cb92();
  level thread function_c4d990e7cb6cc9a3();
  level thread function_51253a83bfd9b5a2();
  level thread function_651503fd0befff22();
  level._effect["zombie_wipe"] = loadfxasset("vfx_t10_levels_zm_quartz_machine_amp_impact");
  level._effect["zombie_wipe_blood"] = loadfxasset("vfx_t10_levels_zm_quartz_machine_amp_impact_blood");
}

function private function_1c26fd953f31a67f() {
  level endon(#"game_ended");
  utility::flag_wait("power_on");
  zone_manager::function_b59ce32b3b1a7b17("zone_lighthouse", 1);
  zone_manager::function_b59ce32b3b1a7b17("zone_bridge", 1);
}

function private function_f5b5ff154f2cb92() {
  level endon(#"game_ended");
  utility::flag_wait_any("zone_shipyard_to_fishery_bought", "zone_downtown_to_fishery_bought", "zone_foundry_bought", "zone_village_bought");
  zone_manager::function_b59ce32b3b1a7b17("zone_fishery", 1);
}

function private function_c4d990e7cb6cc9a3() {
  utility::flag_wait("doorbuy_init_complete");
  var_a0f165ae11bb31da = getentitylessscriptablearray("scriptable_sat_ascender_zipline_icon_dynamic_zm", #classname);

  foreach(doorbuy in level.a_s_doorbuys) {
    ascenders = getentitylessscriptablearray("scriptable_t10_ascender_zipline_01", #classname, doorbuy.origin, 128);

    if(ascenders.size > 0) {
      ascender = ascenders[0];
      icon = function_b21056d585c710d(var_a0f165ae11bb31da, ascender.origin);
      var_a0f165ae11bb31da = arrayremove(var_a0f165ae11bb31da, icon);
      flag = doorbuy doorbuy::function_f9df5874c38b508a() ? doorbuy.script_power : doorbuy.script_flag_set;

      if(level.var_37c4ad7c326edf2b && doorbuy doorbuy::function_f9df5874c38b508a()) {
        icon = undefined;
      }

      level thread function_7a7b2235f481ade2(flag, ascender, icon);
    }
  }

  foreach(icon in var_a0f165ae11bb31da) {
    flag = icon.script_noteworthy;

    if(!flag) {
      continue;
    }

    level thread function_7a7b2235f481ade2(flag, undefined, icon);
  }
}

function private function_51253a83bfd9b5a2() {
  namespace_ed38d631807ab6b0::function_8b6ed56c2aa29c10(["zone_lighthouse_int_puzzle", "zone_lighthouse_int_puzzle_3", "zone_lighthouse_int_puzzle_5"]);
  namespace_ed38d631807ab6b0::function_8b6ed56c2aa29c10(["zone_random_room_1", "zone_random_room_2", "zone_random_room_3"]);
  namespace_ed38d631807ab6b0::function_8b6ed56c2aa29c10(["zone_foundry_tower"]);
}

function private function_7a7b2235f481ade2(flag, ascender, icon) {
  if(ascender) {
    ascender utility::function_32b24db3127bff40(#"top", #"off");
  }

  if(icon) {
    icon utility::function_32b24db3127bff40(#"icon", #"idle");
  }

  utility::flag_wait(flag);

  if(ascender) {
    ascender utility::function_32b24db3127bff40(#"top", #"use");
  }

  if(icon) {
    icon utility::function_32b24db3127bff40(#"icon", #"active");
  }
}

function private function_651503fd0befff22() {
  utility::flag_wait("wallbuy_ready");

  if(level.gametypebundle.var_5ddefcac9a628ddf) {
    return;
  }

  var_71b6ec738aa4ddd9 = ["zone_random_room_1", "zone_random_room_2", "zone_random_room_3"];

  foreach(Wallbuy in level.var_caf65b937e9cbfaf) {
    zone = zone_manager::function_90e5c3e2272b0130(Wallbuy.var_f9b6c5834058f21c.origin);

    if(arraycontains(var_71b6ec738aa4ddd9, zone.zone_name)) {
      Wallbuy.var_f9b6c5834058f21c utility::ent_flag_wait("minimap_floor_setup_complete");
      Wallbuy.var_f9b6c5834058f21c setscriptablepartstate(#"icon", #"idle");
    }
  }
}