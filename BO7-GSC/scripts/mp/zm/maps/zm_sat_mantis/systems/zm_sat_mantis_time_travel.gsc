/**********************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\maps\zm_sat_mantis\systems\zm_sat_mantis_time_travel.gsc
**********************************************************************************/

#using scripts\mp\zm\systems\zm_save.gsc;
#using script_1c64a2d2dbfae714;
#using scripts\mp\zm\systems\time_travel.gsc;
#using script_292c039f763f4b94;
#using scripts\mp\currency.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using scripts\mp\magicbox.gsc;
#using scripts\mp\common\equipment\c4.gsc;
#using script_71028291285363d;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using script_7ebf3468c1644f46;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;

#namespace namespace_9a20dba1af9f3f14;

function private autoexec __init__system__() {
  system::register(#"hash_c454c4f88da24f26", #"hash_35a8a38414b22d5", &pre_init, &init);
}

function pre_init() {
  if(level.mapname != "zm_sat_mantis") {
    return;
  }

  thread function_cd6497939e39bcc0();
  callback::add("doorbuy_opened", &function_4350005d1d5c2a0f);
}

function init() {
  if(level.mapname != "zm_sat_mantis") {
    return;
  }

  utility::flag_wait("timetravel_system_ready");
  function_3645ee90a358905();
  function_fb702e17913d431f();
  function_75a087cbb86c286a();
  level callback::add("special_round_end", &function_425a0e8319f2fce8);
}

function private function_3645ee90a358905() {
  thread function_c52d78f1e65f149f();
  thread function_783338755f031cc5();
  level callback::add("timetravel_done", &function_29e42a2080c85d91);
  level callback::add("timetravel_done", &function_545d9605ae30a30c);
  level callback::add("timetravel_done", &function_75a087cbb86c286a);
  level callback::add("pre_timetravel_done", &function_b329ab6793c08c48);
  level callback::add("timetravel_done", &function_e1ff8a83c9fd6f59);
  level callback::add("timetravel_done", &function_b01252eec22c7867);
  level callback::add("timetravel_done", &function_37fa2bed38f2f96e);
  level callback::add(#"vehicle_spawn", &function_b1a09e1ac71b8096);
  utility::registersharedfunc(#"dawg", #"hash_70fa1fdad51f3de7", &function_ecb41c6b4d1319a9);
}

function private function_c52d78f1e65f149f() {
  if(!isDefined(level.var_db52bcfd04d45a7a) || level.var_db52bcfd04d45a7a.size == 0) {
    level waittill(#"hash_3c00bc13d8b0818d");
  }

  var_9f9432741e058419 = level.var_db52bcfd04d45a7a[0];

  if(!isDefined(var_9f9432741e058419) || !isDefined(var_9f9432741e058419.var_370acb837a3a86c3)) {
    return;
  }

  namespace_45988aed0166403c::function_e335d0399f1f72c1(var_9f9432741e058419);
  namespace_45988aed0166403c::function_e335d0399f1f72c1(var_9f9432741e058419.var_370acb837a3a86c3);
  level callback::add("timetravel_done", &function_a2b0b5b0211fcbed, {
    #ent: var_9f9432741e058419.var_370acb837a3a86c3
  });
}

function function_78b6017858b1a275() {
  level callback::remove("timetravel_done", &function_a2b0b5b0211fcbed);
}

function private function_a2b0b5b0211fcbed(params, additional_params) {
  if(!additional_params.ent || additional_params.ent getscriptablepartstate("minimap_icon") == "disabled") {
    return;
  }

  additional_params.ent setscriptablepartstate("minimap_icon", "moving");
  waitframe();

  if(!additional_params.ent) {
    return;
  }

  if(utility::issharedfuncdefined(#"scriptable", #"hash_10d5e3bb8a551724")) {
    utility::callsharedfunc(#"scriptable", #"hash_10d5e3bb8a551724", additional_params.ent, "minimap_icon");
    return;
  }

  additional_params.ent setscriptablepartstate("minimap_icon", "active");
}

function private function_783338755f031cc5() {
  if(!isDefined(level.var_e0910c7bd4aab6fc) || level.var_e0910c7bd4aab6fc.size == 0) {
    level waittill(#"bgb_machines_spawned");
  }

  foreach(var_adb04aeb7ba103ef in level.var_e0910c7bd4aab6fc) {
    namespace_45988aed0166403c::function_e335d0399f1f72c1(var_adb04aeb7ba103ef);
    namespace_45988aed0166403c::function_e335d0399f1f72c1(var_adb04aeb7ba103ef.var_31b963920e4331f3);
  }
}

function private function_29e42a2080c85d91(params) {
  if(level.var_d387a7914df3c24a.var_7d3d84e96a1a43b5) {
    return;
  }

  var_f1cf00aeb3bc3ac3 = namespace_45988aed0166403c::function_c81048da0a68bc6e();

  foreach(magicbox in level.var_1bbb5557537e2c0c) {
    if(!magicbox.var_f14b2b4820b635e7) {
      continue;
    }

    if(magicbox.var_c73496e2485e061c) {
      magicbox notify(#"stop_moving");
      magicbox magicbox::function_d142455c86acfc14();
      magicbox.var_c73496e2485e061c = undefined;
      utility::flag_clear("magicbox_moving");
    }

    magicbox.var_f14b2b4820b635e7 = undefined;

    if(magicbox.interact.var_6365ea93403efebd) {
      magicbox magicbox::function_d142455c86acfc14();
    }

    magicbox magicbox::hide_magicbox(1, 1);
    var_2b3976d37381280b = undefined;

    if(isDefined(level.var_e0e84452fe117b5f[magicbox.var_93e4a0a8514ca47e])) {
      var_e5d70b127b1f80df = 0;
      level.var_e0e84452fe117b5f[magicbox.var_93e4a0a8514ca47e] = arrayrandomize(level.var_e0e84452fe117b5f[magicbox.var_93e4a0a8514ca47e]);

      foreach(var_349a0723ed9ac19c in level.var_e0e84452fe117b5f[magicbox.var_93e4a0a8514ca47e]) {
        if(var_349a0723ed9ac19c.mdl_magicbox != magicbox.mdl_magicbox && (!isDefined(var_349a0723ed9ac19c.script_flag) || level utility::flag(var_349a0723ed9ac19c.script_flag))) {
          if(var_349a0723ed9ac19c.script_parameters != var_f1cf00aeb3bc3ac3.name) {
            if(utility::flag("powerup_fire_sale_active")) {
              if(var_349a0723ed9ac19c.interact.var_6365ea93403efebd) {
                var_349a0723ed9ac19c magicbox::function_d142455c86acfc14();
              }

              var_349a0723ed9ac19c thread magicbox::hide_magicbox(1, 1);
            }

            continue;
          }

          if(var_349a0723ed9ac19c.interact.var_6365ea93403efebd) {
            var_349a0723ed9ac19c magicbox::function_d142455c86acfc14();
          }

          var_349a0723ed9ac19c magicbox::show_magicbox();

          if(!var_e5d70b127b1f80df) {
            var_349a0723ed9ac19c.var_f14b2b4820b635e7 = 1;
            var_e5d70b127b1f80df = 1;
            var_2b3976d37381280b = var_349a0723ed9ac19c;
          }

          if(utility::flag("powerup_fire_sale_active")) {
            if(!isDefined(var_349a0723ed9ac19c.var_efb81cce3516fda)) {
              var_349a0723ed9ac19c.var_efb81cce3516fda = var_349a0723ed9ac19c.script_cost;
              var_349a0723ed9ac19c.script_cost = currency::function_9d7a071b627c20d9() ?? 10;
            }

            continue;
          }

          break;
        }
      }
    }

    if(!isDefined(var_2b3976d37381280b)) {
      magicbox magicbox::show_magicbox(1, 1);
      magicbox.var_f14b2b4820b635e7 = 1;
      assert(0, "<dev string:x24>" + var_f1cf00aeb3bc3ac3.name);
    }

    break;
  }
}

function private function_545d9605ae30a30c(params) {
  var_f5a228ba6b1cbdbb = level.timetravel.timeline.name;

  if(var_f5a228ba6b1cbdbb != level.var_bf936ccc57156561) {
    level callback::callback("chest_hide_icons");

    if(isDefined(level.var_a3eb428773fa9129)) {
      level.var_a3eb428773fa9129 teddtasks::function_ec8395db14b3e26f();

      if(level.var_fd94a3cfab1edb0 || level.var_38e41e5bcaec2a1d) {
        level thread function_1707860703c646b8();
      }
    }
  }

  if(var_f5a228ba6b1cbdbb == level.var_bf936ccc57156561) {
    level callback::callback("chest_show_icons");

    if(isDefined(level.var_a3eb428773fa9129)) {
      level.var_a3eb428773fa9129 teddtasks::function_c687838183131248();
    }
  }
}

function private function_1707860703c646b8() {
  level val::set("task_timetravel", "task_logic_activate", 0);
  wait 5;
  level val::reset("task_timetravel", "task_logic_activate");
}

function private function_ecb41c6b4d1319a9(params) {
  namespace_45988aed0166403c::function_e335d0399f1f72c1(self);
}

function private function_75a087cbb86c286a(params) {
  utility::flag_wait("scriptables_ready");
  namespace_24edb5d87524aa7f::function_a2c1c84be2b355cb(namespace_45988aed0166403c::function_c81048da0a68bc6e().name);
}

function private function_e1ff8a83c9fd6f59(params) {
  foreach(player in level.players) {
    foreach(c4 in player.c4s) {
      c4 c4::sweepc4();
    }
  }
}

function private function_b329ab6793c08c48(params) {
  if(isarray(level.rcxds)) {
    foreach(rcxd in level.rcxds) {
      rcxd thread rcxd_shared::rcxd_explode();
    }
  }
}

function private function_b01252eec22c7867(params) {
  foreach(player in level.players) {
    wisp = player.var_4fd5ac47a9bd8c18;

    if(wisp && wisp.var_d1e820894084abac) {
      wisp.var_d1e820894084abac kill();
    }
  }
}

function private function_37fa2bed38f2f96e(params) {
  zombies = getaiarray(zm_utility::function_bd2c15d9f0354e97());

  foreach(zombie in zombies) {
    if(zombie.aicategory != "special") {
      continue;
    }

    zombie zm_cleanup_manager::function_e7f55a272f7de788(1);
  }
}

function private function_b1a09e1ac71b8096(params) {
  namespace_45988aed0166403c::function_e335d0399f1f72c1(params.vehicle);
}

function private function_fb702e17913d431f() {
  var_800c859752e950e5 = [];
  var_800c859752e950e5["future"] = [];
  var_800c859752e950e5["past"] = [];
  var_cfdcb332178e0755 = zone_manager::function_3a8bdac72d732eda();

  foreach(zone in var_cfdcb332178e0755) {
    if(zone.zone_name) {
      if(zone.zone_name.size >= 2 && zone.zone_name[zone.zone_name.size - 2] == "_") {
        if(zone.zone_name[zone.zone_name.size - 1] == "f") {
          var_800c859752e950e5["future"][var_800c859752e950e5["future"].size] = zone.zone_name;
          continue;
        }

        if(zone.zone_name[zone.zone_name.size - 1] == "p") {
          var_800c859752e950e5["past"][var_800c859752e950e5["past"].size] = zone.zone_name;
        }
      }
    }
  }

  var_800c859752e950e5["future"][var_800c859752e950e5["future"].size] = "zone_street_5_f_garage";
  var_800c859752e950e5["future"] = arrayremoveduplicates(var_800c859752e950e5["future"]);
  var_800c859752e950e5["past"] = arrayremoveduplicates(var_800c859752e950e5["past"]);

  if(level.timetravel) {
    foreach(timeline in level.timetravel.var_320fca7b67b6b7d2) {
      if(var_800c859752e950e5[timeline.name]) {
        timeline.zones = var_800c859752e950e5[timeline.name];
      }
    }
  }
}

function private function_cd6497939e39bcc0() {
  utility::flag_wait("timetravel_system_ready");
  namespace_45988aed0166403c::function_ff2da1e34e2b4e1a("future_truck", (55732, -31067, -103), (55871, -30824, -103), (55847, -31131, -103), (55732, -31067, 9));
  namespace_45988aed0166403c::function_ff2da1e34e2b4e1a("past_truck", (78260, -31067, -103), (78399, -30824, -103), (78375, -31131, -103), (78260, -31067, 9));
  namespace_45988aed0166403c::function_ff2da1e34e2b4e1a("future_yellow_house_kitchen", (56444, -31854, -122), (56472, -31874, -122), (56484, -31782, -122), (56444, -31854, 2));
  namespace_45988aed0166403c::function_ff2da1e34e2b4e1a("future_yellow_house_garage", (56306, -31442, -121), (56583, -31598, -121), (56452, -31194, -121), (56306, -31442, -5));
  utility::flag_set("exclusion_bounds_setup");
}

function private function_4350005d1d5c2a0f(params) {
  door = params.door.targetname;
  utility::flag_wait("exclusion_bounds_setup");

  if(!door) {
    return;
  }

  switch (door) {
    case #"hash_b36c730db27645d2":
      namespace_45988aed0166403c::function_4350005d1d5c2a0f("future_truck");
      break;
    case #"hash_b36c7d0db2765590":
      namespace_45988aed0166403c::function_4350005d1d5c2a0f("past_truck");
      break;
    case #"hash_e92ef04c0ac2b0dc":
      namespace_45988aed0166403c::function_4350005d1d5c2a0f("future_yellow_house_kitchen");
      namespace_45988aed0166403c::function_4350005d1d5c2a0f("future_yellow_house_garage");
      break;
  }
}

function private function_425a0e8319f2fce8(params) {
  level endon(#"game_ended");
  level utility::waittill_notify_or_timeout("powerup_grabbed", 7);
  level notify(#"timetravel_abort_delay");
  wait level.timetravel.data.var_2ca1cd018ecc2b85 ?? 7;

  if(zm_save::function_7f95062d1bfe23b5()) {
    zm_save::function_e6b32a2e8af96e38(0);

    if(zm_save::function_18a588678157c46b()) {
      zm_save::function_93735ceb4a181e08(1);
    }
  }
}