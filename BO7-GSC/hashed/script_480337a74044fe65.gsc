/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_480337a74044fe65.gsc
**********************************************/

#using script_49e4a4c208f44b76;
#using scripts\mp\magicbox.gsc;
#using scripts\mp\zm\maps\zm_sat_locust\zm_sat_locust.gsc;
#using scripts\mp\zm\maps\zm_sat_locust\zm_sat_locust_survival_lighthouse_fishing_cs.gsc;
#using scripts\mp\doorbuy.gsc;
#using scripts\mp\zm\gametypes\zm_rb_survival.gsc;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\calloutmarkerping;

#namespace namespace_3bd88868edeeb68f;

function private autoexec __init__system__() {
  system::register(#"hash_1b771955aac823e3", undefined, &function_408dbe4a2e047034, &function_ca005139d3dfffeb);
}

function private function_408dbe4a2e047034() {
  if(!function_75e5b2a3b72a0552()) {
    return;
  }

  level.var_37c4ad7c326edf2b = 1;
}

function private function_ca005139d3dfffeb() {
  if(!function_75e5b2a3b72a0552()) {
    return;
  }

  level thread function_330b06dbd3494414();
  level thread function_49f64d5f02569edc();
  level thread function_2b41eff46793496d();
  level thread function_2a6eb5f38b1e4bdd();
  level callback::add("doorbuy_opened", &function_a6906a3e23b75b0e);
  level thread namespace_98cf6ec5f2c4b811::main();
}

function function_a6906a3e23b75b0e(params) {
  zone = zone_manager::function_90e5c3e2272b0130(params.door.origin);

  if(zone.zone_name == "zone_lighthouse_back" || zone.zone_name == "zone_lighthouse_int" || zone.zone_name == "zone_lighthouse_back" || zone.zone_name == "zone_lighthouse") {
    zone_manager::function_b59ce32b3b1a7b17("zone_lighthouse_boat_house", 1);
    zone_manager::function_b59ce32b3b1a7b17("zone_lighthouse_int", 1);
    zone_manager::function_b59ce32b3b1a7b17("zone_lighthouse_back", 1);
    level.var_d61e70df48186a97 = 1;
  }
}

function private function_330b06dbd3494414() {
  level endon(#"game_ended");
  utility::flag_wait("zone_setup_finished");
  level thread function_f41311c00a815c3f();
  utility::flag_wait("survival_map_zone_setup_finished");
  wait 1;
  zone_manager::function_b59ce32b3b1a7b17("zone_downtown", 0);
  zone_manager::function_b59ce32b3b1a7b17("zone_downtown_shore", 0);
  zone_manager::function_b59ce32b3b1a7b17("zone_downtown_south_street", 0);
  zone_manager::function_b59ce32b3b1a7b17("zone_downtown_shop", 0);
  zone_manager::function_b59ce32b3b1a7b17("zone_downtown_building", 0);
  zone_manager::function_b59ce32b3b1a7b17("zone_downtown_dock", 0);
  zone_manager::function_b59ce32b3b1a7b17("zone_downtown_meadhall", 0);
  zone_manager::function_b59ce32b3b1a7b17("zone_downtown_middle_street", 0);
  zone_manager::function_b59ce32b3b1a7b17("zone_downtown_north_street", 0);

  if(level.var_d61e70df48186a97 == 1) {
    return;
  }

  zone_manager::function_b59ce32b3b1a7b17("zone_lighthouse_boat_house", 0);
  zone_manager::function_b59ce32b3b1a7b17("zone_lighthouse_int", 0);
  zone_manager::function_b59ce32b3b1a7b17("zone_lighthouse_back", 0);
}

function private function_f41311c00a815c3f() {
  level endon(#"game_ended");
  utility::flag_wait("scriptables_ready");
  utility::flag_set("zone_lighthouse_barrier_broken");
  blocker = getEnt("wwq_lh_door_clip", #targetname);

  if(isDefined(blocker)) {
    door = getEnt("wwq_door_2", #targetname);

    if(isDefined(door)) {
      door rotateYaw(-95, level.framedurationseconds);
    }

    blocker connectpaths();
    blocker delete();
  }
}

function private function_49f64d5f02569edc() {
  level endon(#"game_ended");
  utility::flag_wait("doorbuy_init_complete");

  foreach(db in level.a_s_doorbuys) {
    if(db doorbuy::function_f9df5874c38b508a() && isDefined(db.interact)) {
      db.interact.var_df00f5fbf4a6d195 = 1;

      foreach(door in db.interact.doors) {
        if(isDefined(door.var_954ab25ca7274839)) {
          door.var_954ab25ca7274839 calloutmarkerping::function_608710c894185549();
          door.var_954ab25ca7274839 freescriptable();
          door.var_954ab25ca7274839 = undefined;
        }
      }

      ascenders = getentitylessscriptablearray("scriptable_t10_ascender_zipline_01", #classname, db.origin, 128);

      foreach(ascender in ascenders) {
        ascender.forcedisabled = 1;
      }
    } else {
      db.script_cost = 3000;
    }

    if(db.target2 == "db_downtown_mead") {
      foreach(door in db.doors) {
        door thread doorbuy::function_f3160e450543b4f1();
      }
    }
  }
}

function private function_2b41eff46793496d() {
  level endon(#"game_ended");
  utility::flag_wait("zone_setup_finished");
  level thread zm_sat_locust::function_3efce57265da8ada();
  level thread zm_sat_locust::function_459d352ce27eca06();
}

function private function_2a6eb5f38b1e4bdd() {
  level endon(#"game_ended");
  utility::flag_wait("magicbox_ready");
  magicbox::function_6c4ffb8218367c4b(%"hash_4e5e12b8328b46fd", 3);
  magicbox::function_2e49cd8681e36211(0);
}

function private function_75e5b2a3b72a0552() {
  if(!game_utility::function_21211f3255f8ea58()) {
    return false;
  }

  poiname = zm_rb_survival::function_64c3a9143299dacb();

  if(poiname != "zone_lighthouse") {
    return false;
  }

  return true;
}