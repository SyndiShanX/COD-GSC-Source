/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6f175ab567ad9495.gsc
**********************************************/

#using scripts\mp\zm\systems\zm_save.gsc;
#using scripts\mp\player_banter.gsc;
#using scripts\mp\zm\systems\time_travel.gsc;
#using scripts\mp\zm\systems\agent_manager.gsc;
#using script_35efc59124dbb5db;
#using scripts\mp\zm\zm_utility.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_cannonball.gsc;
#using scripts\mp\zm\systems\zm_vo.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\ai\aitypes\zombie_base\zombie_base_dismemberment.gsc;
#using scripts\mp\zm\systems\zm_round_logic.gsc;
#using scripts\mp\zm\maps\zm_sat_mantis\zm_sat_mantis.gsc;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\asm\asm;
#using scripts\common\ai\subclass_to_aitype_map;
#using scripts\common\callbacks;
#using scripts\common\math;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;

#namespace namespace_e5bec19a2173f137;

function init() {
  data = {
    #var_83ab51f3ae0fba7c: [], #var_9c3fb3c5d6844db1: undefined, #var_47e23b8a0deca289: undefined, #var_e9691f7040561fd8: 0, #var_163c148c7b931673: [], #var_e96a69ca900d4223: undefined, #ai_encounters: [subclass_to_aitype_map::function_427ae77ce1056e01("zombie_base", ["stam_zm_sat_mantis_husk"]), subclass_to_aitype_map::function_427ae77ce1056e01("zombie_base", ["stam_zm_sat_mantis_husk"]), "zombie_mimic_emp"], #var_bb379bd5b98bbe35: undefined, #var_b4aaed2635ae669d: 0, #var_657b62fce898b209: function_4b49a575c2642f13(), #var_5b9a86092022ff31: function_6909dcf5320ad146(), #var_44fe5dbe9c95f756: utility::getent_or_struct("ww_quest_crafting_table_past", "script_noteworthy"), #var_26418a6c99f974fb: utility::getent_or_struct("ww_quest_crafting_table_future", "script_noteworthy")
  };
  level.var_ebfb26f91bd45893.var_1e5d943acb8a2ef8 = data;
  level._effect["vfx_sat_levels_zm_mantis_wwq_flame_tornado_engulfing_spawn"] = loadfxasset("vfx_sat_levels_zm_mantis_wwq_flame_tornado_engulfing_spawn");
  level._effect["vfx_sat_gameplay_zm_ai_aeon_flame_tornado"] = loadfxasset("vfx_sat_gameplay_zm_ai_aeon_flame_tornado");
  level._effect["vfx_sat_gameplay_zm_ai_aeon_flame_tornado_disperse"] = loadfxasset("vfx_sat_gameplay_zm_ai_aeon_flame_tornado_disperse");
  level._effect["vfx_sat_levels_zm_mantis_wwq_zombie_tether_torso_cyan"] = loadfxasset("vfx_sat_levels_zm_mantis_wwq_zombie_tether_torso_cyan");
  level._effect["vfx_sat_levels_zm_mantis_wwq_crafting_table_energy_trail_cyan"] = loadfxasset("vfx_sat_levels_zm_mantis_wwq_crafting_table_energy_trail_cyan");
  level._effect["vfx_sat_levels_zm_mantis_wwq_zombie_tether_beam_cyan"] = loadfxasset("vfx_sat_levels_zm_mantis_wwq_zombie_tether_beam_cyan");
  level._effect["vfx_sat_levels_zm_mantis_wwq_fire_burst_mimic_spawn"] = loadfxasset("vfx_sat_levels_zm_mantis_wwq_fire_burst_mimic_spawn");
  level._effect["vfx_sat_levels_zm_mantis_wwq_tortured_zombie_drop_smk"] = loadfxasset("vfx_sat_levels_zm_mantis_wwq_tortured_zombie_drop_smk");
  level._effect["vfx_sat_levels_zm_mantis_temporal_storm_knot_pulse"] = loadfxasset("vfx_sat_levels_zm_mantis_temporal_storm_knot_pulse");
  level._effect["vfx_sat_levels_zm_mantis_wwq_crafting_table_energy_impact_cyan"] = loadfxasset("vfx_sat_levels_zm_mantis_wwq_crafting_table_energy_impact_cyan");
  level._effect["vfx_sat_levels_zm_mantis_wwq_crafting_table_energy_impact_point_cyan"] = loadfxasset("vfx_sat_levels_zm_mantis_wwq_crafting_table_energy_impact_point_cyan");
  level._effect["vfx_sat_levels_zm_mantis_wwq_crafting_table_ready_state_cyan"] = loadfxasset("vfx_sat_levels_zm_mantis_wwq_crafting_table_ready_state_cyan");
  level._effect["vfx_sat_levels_zm_mantis_wwq_crafting_table_tortured_zombie_charge01"] = loadfxasset("vfx_sat_levels_zm_mantis_wwq_crafting_table_tortured_zombie_charge01");
  level._effect["vfx_sat_levels_zm_mantis_wwq_crafting_table_tortured_zombie_charge02"] = loadfxasset("vfx_sat_levels_zm_mantis_wwq_crafting_table_tortured_zombie_charge02");
  level._effect["vfx_sat_levels_zm_mantis_wwq_truck_door_ray_cyan"] = loadfxasset("vfx_sat_levels_zm_mantis_wwq_truck_door_ray_cyan");
  utility::flag_set(#"hash_f594ce0f52ea41db");
}

function execute(skipped, var_e4988207ae5366a6) {
  level endon(#"game_ended");

  if(skipped || var_e4988207ae5366a6) {
    function_4fa23c4ac90648f5();
    thread function_b06216bc00a58631();
    return;
  }

  thread function_b06216bc00a58631();
  utility::flag_wait(#"hash_f594ce0f52ea41db");
  utility::flag_wait("mantis_ww_quest_completed");
  namespace_a7211835085600d5::function_1997be7d3c81b025(2);
  function_4fa23c4ac90648f5();
  utility::flag_wait("wwu_case_charged");
}

function cleanup(skipped, var_e4988207ae5366a6) {
  if((skipped || var_e4988207ae5366a6) && !zm_quest::function_81d3aa805b848ed8(#"hash_fceafdb93947e902", #"hash_66d91a1c9c39b198")) {
    function_a0742e3405d8919e();
  }
}

function private function_4fa23c4ac90648f5() {
  level callback::add("on_round_ai_spawn_started", &function_c2bbf456e65f6d7);
  level callback::add("on_zombie_ai_killed", &function_796d7ca398d665d);
  level callback::add("timetravel_done", &function_b67b5abbd7bc6569);
  level callback::add("zm_exfil_started", &function_b67b5abbd7bc6569);
  level callback::add("returned_chalk", &function_b67b5abbd7bc6569);
}

function private function_b06216bc00a58631() {
  level endon(#"game_ended");

  if(zm_save::function_fcccc3d2a616b1c7()) {
    zm_save::function_1f44a48caae2acbf();
    level.var_ebfb26f91bd45893.var_1e5d943acb8a2ef8.var_b4aaed2635ae669d = zm_quest::function_73720cdf21c3cfd7(#"hash_fceafdb93947e902", #"crafting_table_charges") ?? 0;
    function_f456a8cc7447551e(level.var_ebfb26f91bd45893.var_1e5d943acb8a2ef8.var_b4aaed2635ae669d);
  }
}

function private function_10b2bd54db06ce72() {
  foreach(player in level.players) {
    primary_weapons = player getweaponslistprimaries();

    foreach(weapon in primary_weapons) {
      if(weapon.basename == "sat_ww_mantis_zm" && !weapon hasattachment("sat_bar_ww_mantis")) {
        return player;
      }
    }
  }
}

function function_c2bbf456e65f6d7(params) {
  level endon(#"game_ended");
  level endon(#"hash_91ebc74276a462dd");

  if(utility::flag("special_round_is_ongoing") || isDefined(level.var_ebfb26f91bd45893.var_1e5d943acb8a2ef8.var_e96a69ca900d4223)) {
    return;
  }

  if(!params.var_9cd3dfcfb725da45) {
    wait randomintrange(5, 10);
  }

  var_aeae5e71d872262b = function_10b2bd54db06ce72();

  if(!params.var_9cd3dfcfb725da45) {
    if(!isDefined(var_aeae5e71d872262b) || utility::flag("wwu_case_charged") || namespace_45988aed0166403c::function_c81048da0a68bc6e().name != "future") {
      return;
    }
  }

  data = level.var_ebfb26f91bd45893.var_1e5d943acb8a2ef8;
  ai_encounter = params.var_97be5bd2da2f08be ?? data.ai_encounters[data.var_b4aaed2635ae669d];
  var_e96a69ca900d4223 = function_a787d0e8907301df(var_aeae5e71d872262b, ai_encounter, params.var_84ea737025f04638);

  if(!var_e96a69ca900d4223) {
    return;
  }

  data.var_bb379bd5b98bbe35 = function_9eaebb26916c9702(var_e96a69ca900d4223);
  var_e96a69ca900d4223 = var_e96a69ca900d4223 function_3a22798776fee0fc();

  if(!var_e96a69ca900d4223) {
    return;
  }

  function_7095ed115679f1b3(var_e96a69ca900d4223);
  function_ed6b5d8e1c930208(var_e96a69ca900d4223);

  if(!level zm_sat_mantis::function_80daf2f20b4e6e6d() && !zm_quest::function_b0a5181ebe7bb905()) {
    zm_quest::function_cd1f2fee4749fb0a(1, #"hash_fceafdb93947e902", #"hash_6c2da3f3db4721a8");
    var_e96a69ca900d4223 function_d225735e6bfdee62();
  }

  var_e96a69ca900d4223 childthread function_6d9b000c4c0cc3ae();
  var_e96a69ca900d4223 childthread function_cefcf0e06c9dafaf();
  var_e96a69ca900d4223 childthread function_5fa8aac59d39d606();
  var_e96a69ca900d4223 waittill(#"hash_a7d077745cef6ae9", params);
  data.var_e9691f7040561fd8++;

  if(data.var_e9691f7040561fd8 == 1) {
    params.player thread zm_vo::function_8c1a12974bd11f01(#"hash_e20a3f11266175dc");
  }

  if(params.success) {
    data.var_b4aaed2635ae669d++;
    zm_quest::function_4eefe6de31f5ddab(#"hash_fceafdb93947e902", #"crafting_table_charges", data.var_b4aaed2635ae669d);

    if(data.var_b4aaed2635ae669d == 1) {
      params.player thread function_fd18590f2b763d78(data.var_e9691f7040561fd8 == 1);
    }

    var_e96a69ca900d4223 function_f8cac3bfddb23b7b(data.var_bb379bd5b98bbe35);
    function_f456a8cc7447551e(data.var_b4aaed2635ae669d);

    if(function_bc467c6094cc58d5()) {
      function_a0742e3405d8919e();
      thread function_fd5a8feee8d6685b();
      utility::flag_set("wwu_case_charged");
    }
  } else {
    var_e96a69ca900d4223 function_fb87adaf544bd30d(var_e96a69ca900d4223.origin + (0, 0, 3000));
  }

  data.var_e96a69ca900d4223 = undefined;
}

function private function_a787d0e8907301df(var_aeae5e71d872262b, ai_encounter, closest_zone) {
  var_5b9a86092022ff31 = level.var_ebfb26f91bd45893.var_1e5d943acb8a2ef8.var_5b9a86092022ff31;
  spawn_position = undefined;

  if(closest_zone) {
    spawn_position = function_47c86977a18df38b(var_5b9a86092022ff31, level.players[0].origin).origin;
  } else {
    spawn_position = var_5b9a86092022ff31[randomint(var_5b9a86092022ff31.size)].origin;
  }

  if(!spawn_position) {
    return;
  }

  playFX(utility::getfx("vfx_sat_levels_zm_mantis_wwq_flame_tornado_engulfing_spawn"), spawn_position);
  playsoundatpos(spawn_position, "evt_wwq_fireball_fall");
  wait 1.5;
  radiusdamage(spawn_position, 400, 80, 0);
  thread zm_utility::function_1d82e63812f9640a(spawn_position, 400, 0.5);
  waitframe();
  var_e96a69ca900d4223 = function_1a24bf5744137adf(subclass_to_aitype_map::function_427ae77ce1056e01("zombie_base", ["stam_zm_sat_mantis_husk"]), spawn_position);

  if(!var_e96a69ca900d4223) {
    return;
  }

  var_e96a69ca900d4223.var_dcf8cc4067ac1c74 = ai_encounter == "zombie_mimic_emp" ?? 0;
  return var_e96a69ca900d4223;
}

function private function_9eaebb26916c9702(var_e96a69ca900d4223) {
  var_26418a6c99f974fb = level.var_ebfb26f91bd45893.var_1e5d943acb8a2ef8.var_26418a6c99f974fb;
  var_44fe5dbe9c95f756 = level.var_ebfb26f91bd45893.var_1e5d943acb8a2ef8.var_44fe5dbe9c95f756;
  return function_b21056d585c710d([var_26418a6c99f974fb, var_44fe5dbe9c95f756], var_e96a69ca900d4223.origin);
}

function private function_6909dcf5320ad146() {
  var_5b9a86092022ff31 = [];

  foreach(zone in ["zone_backyard1_a_f", "zone_backyard2_b_f", "zone_street_3_f", "zone_street_7_f "]) {
    var_5b9a86092022ff31[var_5b9a86092022ff31.size] = utility::getStruct(zone, "targetname");
  }

  return var_5b9a86092022ff31;
}

function private function_1a24bf5744137adf(ai_encounter, position) {
  var_e96a69ca900d4223 = agent_manager::spawn_agent(ai_encounter, position, (0, 0, 0), "team_two_hundred");

  if(!var_e96a69ca900d4223) {
    return;
  }

  var_e96a69ca900d4223 utility::function_7c10ea82c1e305b8("simple_dissolve", "fade_in_long");
  var_e96a69ca900d4223 utility::function_7c10ea82c1e305b8("base", "base_purple_eyes");
  var_e96a69ca900d4223 utility::callsharedfunc(#"w_mod", #"hash_7e27e1ea99105179", #"hash_fceafdb93947e902");
  var_e96a69ca900d4223 val::set(#"hash_fceafdb93947e902", "ignoreme", 1);
  var_e96a69ca900d4223 val::set(#"hash_fceafdb93947e902", "ignoreall", 1);
  var_e96a69ca900d4223 val::set(#"hash_fceafdb93947e902", "allow_brot", 0);
  var_e96a69ca900d4223 val::set(#"hash_fceafdb93947e902", "ammomod_immune", 1);
  var_e96a69ca900d4223 val::set(#"hash_fceafdb93947e902", "allow_combat_attractors", 0);
  var_e96a69ca900d4223.var_825b17c932865df = 1;
  var_e96a69ca900d4223.var_15598d8e493afe88 = 1;
  var_e96a69ca900d4223.b_ignore_cleanup = 1;
  var_e96a69ca900d4223.var_772c1d46c61305f8 = 1;
  var_e96a69ca900d4223.ignore_enemy_count = 1;
  var_e96a69ca900d4223.var_9759b16e41ec27bf = 1;
  var_e96a69ca900d4223.var_eb92c31552620100 = 1;
  var_e96a69ca900d4223.var_7ee152b43c7188e1 = 1;
  var_e96a69ca900d4223.no_powerups = 1;
  var_e96a69ca900d4223.var_a13bed1ac47e1b2c = 1;
  var_e96a69ca900d4223 zombie_utils::function_a8ce00e0448cb6f0("sprint", "zm_quest", 6);
  var_e96a69ca900d4223 zombie_utils::function_b9f07a39b299f9d6(zm_round_logic::function_c00961f92fc28240());
  level.var_ebfb26f91bd45893.var_1e5d943acb8a2ef8.var_e96a69ca900d4223 = var_e96a69ca900d4223;
  return var_e96a69ca900d4223;
}

function private function_3a22798776fee0fc() {
  var_e96a69ca900d4223 = self;
  self endon(#"hash_a7d077745cef6ae9");
  self setCanDamage(0);
  function_3ca9cf0a9c84279c();
  thread function_8d79e0a2550fc82();
  utility::flag_set("infused_ai_held_in_tornado");
  wait 1.5;

  while(true) {
    foreach(player in level.players) {
      if(distancesquared(self.origin, player.origin) <= squared(300)) {
        var_e96a69ca900d4223 thread function_3e0031cb1eea0960();

        if(self.var_dcf8cc4067ac1c74) {
          thread zm_utility::function_1d82e63812f9640a(self.origin, 400, 0.5);
          var_e96a69ca900d4223 = function_1a24bf5744137adf("zombie_mimic_emp", self.origin);
          var_e96a69ca900d4223.angles = vectortoangles(player.origin - self.origin);
          playFX(utility::getfx("vfx_sat_levels_zm_mantis_wwq_fire_burst_mimic_spawn"), level.var_ebfb26f91bd45893.var_1e5d943acb8a2ef8.var_47e23b8a0deca289.origin);
          namespace_b76ff2659823e89d::function_61b75f09c6601780();
          self kill();

          if(!level.var_ebfb26f91bd45893.var_1e5d943acb8a2ef8.var_7c04b6d6f4d2f3f5) {
            player thread zm_vo::function_8c1a12974bd11f01(#"hash_e3f3d18510d5ba1c", #"bc_flavor_player_surprise");
            level.var_ebfb26f91bd45893.var_1e5d943acb8a2ef8.var_7c04b6d6f4d2f3f5 = 1;
          }
        } else {
          function_24cdf85728043f90();
        }

        var_e96a69ca900d4223 setCanDamage(1);
        var_e96a69ca900d4223 val::reset(#"hash_fceafdb93947e902", "ignoreall");
        var_e96a69ca900d4223 callback::add(#"on_ai_killed", &function_7b2f548fabfc2298);
        var_e96a69ca900d4223 callback::add(#"on_ai_damaged", &function_104789de4e1a8979);
        utility::flag_clear("infused_ai_held_in_tornado");
        return var_e96a69ca900d4223;
      }
    }

    wait 0.2;
  }
}

function private function_7b2f548fabfc2298(params) {
  var_d9dc85da8753dbe1 = level.var_ebfb26f91bd45893.var_1e5d943acb8a2ef8;
  var_e96a69ca900d4223 = var_d9dc85da8753dbe1.var_e96a69ca900d4223 ?? params.victim;
  var_bb379bd5b98bbe35 = var_d9dc85da8753dbe1.var_bb379bd5b98bbe35;

  foreach(zombie in var_d9dc85da8753dbe1.var_163c148c7b931673) {
    if(isalive(zombie)) {
      zombie kill();
    }
  }

  var_d9dc85da8753dbe1.var_163c148c7b931673 = [];
  thread function_3e0031cb1eea0960();
  function_c482b5e47af1c104();
  zm_quest::function_fba942a1cfd85f5d(0, 1, #"hash_fceafdb93947e902", #"hash_6c2da3f3db4721a8");
  var_e4ba46cad2ad82b = distance2d(var_e96a69ca900d4223.origin, var_bb379bd5b98bbe35.origin) < 400 ?? 0;
  var_12ca3d2c1fb19728 = params.sweapon.basename == "sat_ww_mantis_zm" && !params.sweapon hasattachment("sat_bar_ww_mantis") ?? 0;
  var_e96a69ca900d4223 notify(#"hash_a7d077745cef6ae9", {
    #player: params.eattacker, #success: var_e4ba46cad2ad82b && var_12ca3d2c1fb19728
  });
}

function private function_104789de4e1a8979(params) {
  function_d225735e6bfdee62();
  return params.idamage;
}

function private function_d225735e6bfdee62() {
  if(!level zm_sat_mantis::function_80daf2f20b4e6e6d()) {
    if(zm_quest::function_b0a5181ebe7bb905()) {
      zm_quest::function_9f49b2a045ece8ae(self.health * 100 / self.maxhealth, 1, #"hash_4670d9548e1da722", function_84bca9f9410ee7dd());
      return;
    }

    zm_quest::function_9f49b2a045ece8ae(self.health * 100 / self.maxhealth, 1, #"hash_fceafdb93947e902", #"hash_6c2da3f3db4721a8");
  }
}

function private function_796d7ca398d665d(params) {
  if(!self.var_4eef18738ea8cecf) {
    return;
  }

  level.var_ebfb26f91bd45893.var_1e5d943acb8a2ef8.var_163c148c7b931673 = arrayremove(level.var_ebfb26f91bd45893.var_1e5d943acb8a2ef8.var_163c148c7b931673, self);
}

function private function_b67b5abbd7bc6569(params) {
  var_d9dc85da8753dbe1 = level.var_ebfb26f91bd45893.var_1e5d943acb8a2ef8;

  if(isDefined(var_d9dc85da8753dbe1.var_e96a69ca900d4223)) {
    var_d9dc85da8753dbe1.var_e96a69ca900d4223 kill();
    var_d9dc85da8753dbe1.var_e96a69ca900d4223 = undefined;
  }

  if(isDefined(var_d9dc85da8753dbe1.var_9c3fb3c5d6844db1)) {
    var_d9dc85da8753dbe1.var_9c3fb3c5d6844db1 delete();
  }

  function_c482b5e47af1c104();
  thread function_3e0031cb1eea0960();
  utility::flag_clear("infused_ai_held_in_tornado");

  foreach(zombie in var_d9dc85da8753dbe1.var_163c148c7b931673) {
    if(isalive(zombie)) {
      zombie kill();
    }
  }

  var_d9dc85da8753dbe1.var_163c148c7b931673 = [];
  level notify(#"hash_91ebc74276a462dd");
}

function private function_3ca9cf0a9c84279c() {
  var_47e23b8a0deca289 = utility::spawn_model("tag_origin", self.origin);
  level.var_ebfb26f91bd45893.var_1e5d943acb8a2ef8.var_47e23b8a0deca289 = var_47e23b8a0deca289;
  playFXOnTag(utility::getfx("vfx_sat_gameplay_zm_ai_aeon_flame_tornado"), var_47e23b8a0deca289, "tag_origin");
  playsoundatpos(self.origin, "evt_wwq_fire_tornato_start");
  return var_47e23b8a0deca289;
}

function private function_3e0031cb1eea0960() {
  var_47e23b8a0deca289 = level.var_ebfb26f91bd45893.var_1e5d943acb8a2ef8.var_47e23b8a0deca289;

  if(!isDefined(var_47e23b8a0deca289)) {
    return;
  }

  stopFXOnTag(utility::getfx("vfx_sat_gameplay_zm_ai_aeon_flame_tornado"), var_47e23b8a0deca289, "tag_origin");
  playFXOnTag(utility::getfx("vfx_sat_gameplay_zm_ai_aeon_flame_tornado_disperse"), var_47e23b8a0deca289, "tag_origin");
  playsoundatpos(var_47e23b8a0deca289.origin, "evt_wwq_fire_tornato_stop");
  wait 3;

  if(isDefined(var_47e23b8a0deca289)) {
    var_47e23b8a0deca289 delete();
  }
}

function private function_8d79e0a2550fc82() {
  self endon(#"hash_e0a6ccc389394ed9", #"death");
  self.var_56e0641fd075f6cc = utility::spawn_model("tag_origin", self.origin);
  self linkTo(self.var_56e0641fd075f6cc);
  self.var_56e0641fd075f6cc moveTo(self.origin + (0, 0, 50), 1.5, 1.5);
  self.var_56e0641fd075f6cc rotateTo((-30, 0, 0), 1.5, 1.5);

  if(self asmhasstate(self.asmname, "float_in_place_in")) {
    self function_695b8e1b655c2796("floatinplacetype", "floatinplace_base_1");

    while(true) {
      current_state = self asmgetcurrentstate(self.asmname);

      if(current_state != "float_in_place_intro" && current_state != "float_in_place_loop") {
        asm::function_7256f5ba459c840b("float_in_place_in");
      }

      wait 0.2;
    }
  }
}

function private function_24cdf85728043f90() {
  if(!isDefined(self) || !isDefined(self.var_56e0641fd075f6cc)) {
    return;
  }

  self notify(#"hash_e0a6ccc389394ed9");
  self playsoundonmovingent("evt_ww_upg_tortured_zombie_flydown");
  self.var_56e0641fd075f6cc moveTo(self.origin - (0, 0, 50), 1.5, 1.5);
  self.var_56e0641fd075f6cc rotateTo((0, 0, 0), 1.5, 1.5);
  wait 1.5;
  playFX(utility::getfx("vfx_sat_levels_zm_mantis_wwq_tortured_zombie_drop_smk"), self.origin);
  asm::asm_fireevent(self.asmname, "float_in_place_end");
  self unlink();
  self.var_56e0641fd075f6cc delete();
  wait 3;
}

function private function_7095ed115679f1b3(var_e96a69ca900d4223) {
  var_d981cebbe5db0ec0 = var_e96a69ca900d4223 function_ffe4a5f7efea05ae();

  if(!isalive(var_e96a69ca900d4223) || !isDefined(var_d981cebbe5db0ec0)) {
    return;
  }

  var_9c3fb3c5d6844db1 = utility::spawn_model("tag_origin", var_e96a69ca900d4223 gettagorigin(var_d981cebbe5db0ec0, 1) ?? var_e96a69ca900d4223.origin);
  waitframe();

  if(!isalive(var_e96a69ca900d4223)) {
    return;
  }

  var_9c3fb3c5d6844db1.origin = var_e96a69ca900d4223 gettagorigin(var_d981cebbe5db0ec0, 1) ?? var_e96a69ca900d4223.origin;
  var_9c3fb3c5d6844db1 linkTo(var_e96a69ca900d4223, var_d981cebbe5db0ec0);
  playFXOnTag(utility::getfx("vfx_sat_levels_zm_mantis_wwq_zombie_tether_torso_cyan"), var_9c3fb3c5d6844db1, "tag_origin");
  var_e96a69ca900d4223 playLoopSound("evt_wwq_fire_zombie_tether");
  level.var_ebfb26f91bd45893.var_1e5d943acb8a2ef8.var_9c3fb3c5d6844db1 = var_9c3fb3c5d6844db1;
}

function private function_fb87adaf544bd30d(destination) {
  if(isDefined(self)) {
    utility::callsharedfunc(#"w_mod", #"hash_99ea4242fa8d9ae3", #"hash_fceafdb93947e902");
    self kill();
  }

  var_9c3fb3c5d6844db1 = level.var_ebfb26f91bd45893.var_1e5d943acb8a2ef8.var_9c3fb3c5d6844db1;

  if(!isDefined(var_9c3fb3c5d6844db1)) {
    return;
  }

  var_9c3fb3c5d6844db1 unlink();
  stopFXOnTag(utility::getfx("vfx_sat_levels_zm_mantis_wwq_zombie_tether_torso_cyan"), var_9c3fb3c5d6844db1, "tag_origin");
  self stoploopsound("evt_wwq_fire_zombie_tether");
  waitframe();
  var_9c3fb3c5d6844db1 thread zm_quest::function_b8743f5a9219cf9b(var_9c3fb3c5d6844db1.origin, destination, "vfx_sat_levels_zm_mantis_wwq_crafting_table_energy_trail_cyan", 0, undefined, 0, 10, undefined, undefined, 1);
  playsoundatpos(var_9c3fb3c5d6844db1.origin, "evt_wwq_fire_wisp_whoosh");
  var_9c3fb3c5d6844db1 waittill(#"curve_done");
}

function private function_f8cac3bfddb23b7b(var_bb379bd5b98bbe35) {
  if(isDefined(self)) {
    utility::callsharedfunc(#"w_mod", #"hash_99ea4242fa8d9ae3", #"hash_fceafdb93947e902");
    self kill();
  }

  var_9c3fb3c5d6844db1 = level.var_ebfb26f91bd45893.var_1e5d943acb8a2ef8.var_9c3fb3c5d6844db1;

  if(!isDefined(var_9c3fb3c5d6844db1)) {
    return;
  }

  var_9c3fb3c5d6844db1 unlink();
  stopFXOnTag(utility::getfx("vfx_sat_levels_zm_mantis_wwq_zombie_tether_torso_cyan"), var_9c3fb3c5d6844db1, "tag_origin");
  self stoploopsound("evt_wwq_fire_zombie_tether");
  hintfx(utility::getfx("vfx_sat_levels_zm_mantis_wwq_crafting_table_energy_trail_cyan"), var_9c3fb3c5d6844db1.origin, 500);
  waitframe();
  var_9dfcd359fb7f223c = var_bb379bd5b98bbe35 gettagorigin("j_light_desk_02", 1) ?? var_bb379bd5b98bbe35.origin;
  var_f37952c5ef6a0b34 = var_9dfcd359fb7f223c + anglesToForward(var_bb379bd5b98bbe35.angles) * 100;
  var_ace20fbce91396a = math::closest_point_on_line(var_9c3fb3c5d6844db1.origin, var_f37952c5ef6a0b34 + anglestoright(var_bb379bd5b98bbe35.angles) * 100, anglestoleft(var_bb379bd5b98bbe35.angles));
  var_fcb447eacee55e24 = [];
  var_fcb447eacee55e24[var_fcb447eacee55e24.size] = var_ace20fbce91396a;
  var_fcb447eacee55e24[var_fcb447eacee55e24.size] = var_f37952c5ef6a0b34;
  var_fcb447eacee55e24[var_fcb447eacee55e24.size] = var_9dfcd359fb7f223c;

  foreach(var_7c07db2957376d3f in var_fcb447eacee55e24) {
    var_9c3fb3c5d6844db1 thread zm_quest::function_b8743f5a9219cf9b(var_9c3fb3c5d6844db1.origin, var_7c07db2957376d3f, "vfx_sat_levels_zm_mantis_wwq_crafting_table_energy_trail_cyan", 0, 2, 0, 10, undefined, undefined, 0);
    playsoundatpos(var_9c3fb3c5d6844db1.origin, "evt_wwq_fire_wisp_whoosh");
    var_9c3fb3c5d6844db1 waittill(#"curve_done");
  }

  var_9c3fb3c5d6844db1 delete();
  playFX(utility::getfx("vfx_sat_levels_zm_mantis_wwq_crafting_table_energy_impact_point_cyan"), var_9dfcd359fb7f223c);
  playFX(utility::getfx("vfx_sat_levels_zm_mantis_wwq_crafting_table_energy_impact_cyan"), var_bb379bd5b98bbe35.origin, anglesToForward(var_bb379bd5b98bbe35.angles));
  playsoundatpos(var_bb379bd5b98bbe35.origin, "evt_zm_crafting_table_energy_impact");
}

function private function_ed6b5d8e1c930208(var_e96a69ca900d4223) {
  var_83ab51f3ae0fba7c = [];

  for(i = 0; i < 5; i++) {
    var_d981cebbe5db0ec0 = var_e96a69ca900d4223 function_ffe4a5f7efea05ae();

    if(!isDefined(var_d981cebbe5db0ec0)) {
      i--;
      continue;
    }

    var_faf7cb22fd94b7e7 = utility::spawn_model("tag_origin", var_e96a69ca900d4223 gettagorigin(var_d981cebbe5db0ec0, 1) ?? var_e96a69ca900d4223.origin);
    var_faf7cb22fd94b7e7.vfx = playfxontagsbetweenclients(utility::getfx("vfx_sat_levels_zm_mantis_wwq_zombie_tether_beam_cyan"), var_e96a69ca900d4223, var_d981cebbe5db0ec0, var_faf7cb22fd94b7e7, "tag_origin");
    function_ac48f7cebedbf7bb(var_faf7cb22fd94b7e7);
    var_83ab51f3ae0fba7c[var_83ab51f3ae0fba7c.size] = var_faf7cb22fd94b7e7;
  }

  level.var_ebfb26f91bd45893.var_1e5d943acb8a2ef8.var_83ab51f3ae0fba7c = var_83ab51f3ae0fba7c;
}

function private function_ffe4a5f7efea05ae() {
  if(isDefined(self.model)) {
    return (modelhastag(self.model, "j_spine4") ? "j_spine4" : "tag_origin");
  }
}

function private function_ac48f7cebedbf7bb(var_faf7cb22fd94b7e7) {
  var_e96a69ca900d4223 = level.var_ebfb26f91bd45893.var_1e5d943acb8a2ef8.var_e96a69ca900d4223;

  if(!isDefined(var_e96a69ca900d4223) || !isDefined(var_faf7cb22fd94b7e7)) {
    return;
  }

  if(isDefined(var_faf7cb22fd94b7e7.target_entity)) {
    var_faf7cb22fd94b7e7.target_entity.var_faf7cb22fd94b7e7 = undefined;

    if(var_faf7cb22fd94b7e7.target_entity callback::exists(#"on_ai_killed", &function_5ebb1a09609ef372)) {
      var_faf7cb22fd94b7e7.target_entity callback::remove(#"on_ai_killed", &function_5ebb1a09609ef372);
    }
  }

  var_e96a69ca900d4223 function_53a419bf844950e6(var_faf7cb22fd94b7e7, var_e96a69ca900d4223);
}

function private function_5ebb1a09609ef372(params) {
  var_faf7cb22fd94b7e7 = self.var_faf7cb22fd94b7e7;
  function_ac48f7cebedbf7bb(var_faf7cb22fd94b7e7);
}

function private function_53a419bf844950e6(var_faf7cb22fd94b7e7, target_entity) {
  if(!function_6da28cfdfbf2ecd3(target_entity) || !isDefined(var_faf7cb22fd94b7e7)) {
    return;
  }

  target_entity.var_faf7cb22fd94b7e7 = var_faf7cb22fd94b7e7;
  var_faf7cb22fd94b7e7.target_entity = target_entity;
  var_d981cebbe5db0ec0 = target_entity function_ffe4a5f7efea05ae();
  var_faf7cb22fd94b7e7.origin = target_entity gettagorigin(var_d981cebbe5db0ec0, 1) ?? target_entity.origin;
  var_faf7cb22fd94b7e7 linkTo(target_entity, var_d981cebbe5db0ec0);

  if(target_entity != self) {
    if(!target_entity callback::exists(#"on_ai_killed", &function_5ebb1a09609ef372)) {
      target_entity callback::add(#"on_ai_killed", &function_5ebb1a09609ef372);
    }
  }
}

function private function_6da28cfdfbf2ecd3(target_entity) {
  if(!isDefined(self) || !isDefined(target_entity.model) || !isalive(target_entity) || target_entity.var_75df36ef28a0d2cc || distancesquared(target_entity.origin, self.origin) > squared(450)) {
    return 0;
  }

  return cantracetoai(target_entity, self.origin, [self], trace::create_default_contents(1));
}

function private function_6d9b000c4c0cc3ae(var_faf7cb22fd94b7e7) {
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"hash_a7d077745cef6ae9");

  while(isalive(self)) {
    foreach(var_faf7cb22fd94b7e7 in level.var_ebfb26f91bd45893.var_1e5d943acb8a2ef8.var_83ab51f3ae0fba7c) {
      if(self != var_faf7cb22fd94b7e7.target_entity) {
        self dodamage(function_b25817cae82671d3(self.maxhealth * getdvarfloat(@ "hash_876eeec0635806b8", 0.006)), self.origin);
      }
    }

    wait getdvarfloat(@ "hash_931d69cae570f208", 0.2);
  }
}

function private function_c482b5e47af1c104() {
  var_d9dc85da8753dbe1 = level.var_ebfb26f91bd45893.var_1e5d943acb8a2ef8;

  foreach(var_faf7cb22fd94b7e7 in var_d9dc85da8753dbe1.var_83ab51f3ae0fba7c) {
    var_faf7cb22fd94b7e7.vfx delete();
    var_faf7cb22fd94b7e7 delete();
    var_d9dc85da8753dbe1.var_83ab51f3ae0fba7c = [];
  }
}

function private function_cefcf0e06c9dafaf() {
  level endon(#"game_ended");
  self endon(#"hash_a7d077745cef6ae9");
  var_d9dc85da8753dbe1 = level.var_ebfb26f91bd45893.var_1e5d943acb8a2ef8;

  while(isDefined(self)) {
    if(var_d9dc85da8753dbe1.var_163c148c7b931673.size < 5) {
      var_5b9a86092022ff31 = var_d9dc85da8753dbe1.var_5b9a86092022ff31;
      impact_position = utility::function_7afe366c29a77c34(var_5b9a86092022ff31[randomint(var_5b9a86092022ff31.size)].origin, 100);
      spawn_pos = impact_position + (0, 0, 500);
      launch_direction = impact_position - spawn_pos;
      playFX(utility::getfx("vfx_sat_levels_zm_mantis_temporal_storm_knot_pulse"), spawn_pos);
      zombie = zm_quest::function_75b5ce2a6ca0c943("zombie_base", spawn_pos, 1, 0, undefined, 1, undefined, 1)[0];
      zombie utility::function_7c10ea82c1e305b8("base", "base_purple_eyes");
      zombie.var_4eef18738ea8cecf = 1;
      zombie.var_9759b16e41ec27bf = 1;
      zombie.var_7ee152b43c7188e1 = 1;
      var_d9dc85da8753dbe1.var_163c148c7b931673[var_d9dc85da8753dbe1.var_163c148c7b931673.size] = zombie;
      zombie thread namespace_5ab1d264026f6371::function_24f16fda82b04529(launch_direction, 400, namespace_5ab1d264026f6371::function_7675d8c512712a21(0.5, 20, 0), "roll_forward");
    }

    wait 3;
  }
}

function private function_5fa8aac59d39d606() {
  level endon(#"game_ended");
  self endon(#"hash_a7d077745cef6ae9");
  var_92c084d589447cb8 = [];

  while(isalive(self)) {
    var_83ab51f3ae0fba7c = level.var_ebfb26f91bd45893.var_1e5d943acb8a2ef8.var_83ab51f3ae0fba7c;

    if(!isDefined(level.var_ebfb26f91bd45893.var_1e5d943acb8a2ef8.var_83ab51f3ae0fba7c)) {
      return;
    }

    var_92c084d589447cb8 = getaiarrayinradius(self.origin, 300, "team_two_hundred");

    for(i = 0; i < var_83ab51f3ae0fba7c.size; i++) {
      var_faf7cb22fd94b7e7 = level.var_ebfb26f91bd45893.var_1e5d943acb8a2ef8.var_83ab51f3ae0fba7c[i];

      if(!isDefined(var_faf7cb22fd94b7e7.target_entity) || var_faf7cb22fd94b7e7.target_entity == self) {
        foreach(zombie in var_92c084d589447cb8) {
          if(zombie == self || isDefined(zombie.var_faf7cb22fd94b7e7)) {
            continue;
          }

          function_53a419bf844950e6(var_faf7cb22fd94b7e7, zombie);
        }

        continue;
      }

      if(!function_6da28cfdfbf2ecd3(var_faf7cb22fd94b7e7.target_entity)) {
        function_ac48f7cebedbf7bb(var_faf7cb22fd94b7e7);
      }
    }

    wait 0.2;
  }

  function_c482b5e47af1c104();
}

function function_bc467c6094cc58d5() {
  return level.var_ebfb26f91bd45893.var_1e5d943acb8a2ef8.var_b4aaed2635ae669d >= 3;
}

function private function_a0742e3405d8919e() {
  level.var_ebfb26f91bd45893.var_1e5d943acb8a2ef8.var_b4aaed2635ae669d = 3;
  zm_quest::function_4eefe6de31f5ddab(#"hash_fceafdb93947e902", #"crafting_table_charges", level.var_ebfb26f91bd45893.var_1e5d943acb8a2ef8.var_b4aaed2635ae669d);
  function_f456a8cc7447551e(3);
}

function function_15e7d9e496a15d52() {
  level.var_ebfb26f91bd45893.var_1e5d943acb8a2ef8.var_b4aaed2635ae669d = 0;
  utility::flag_clear("wwu_case_charged");
  function_f456a8cc7447551e(0);
  function_2f2adf66fa78b75b();
}

function function_f456a8cc7447551e(var_da45bb6af515ca77) {
  var_26418a6c99f974fb = level.var_ebfb26f91bd45893.var_1e5d943acb8a2ef8.var_26418a6c99f974fb;
  var_44fe5dbe9c95f756 = level.var_ebfb26f91bd45893.var_1e5d943acb8a2ef8.var_44fe5dbe9c95f756;

  if(!var_26418a6c99f974fb || !var_44fe5dbe9c95f756) {
    return;
  }

  var_1e11bab8ac435ae4 = "charged_0";

  switch (var_da45bb6af515ca77) {
    case 1:
      var_1e11bab8ac435ae4 = "charged_1";
      break;
    case 2:
      var_1e11bab8ac435ae4 = "charged_2";
      break;
    case 3:
      var_1e11bab8ac435ae4 = "charged_3";
      break;
  }

  var_26418a6c99f974fb setscriptablepartstate("vfx", var_1e11bab8ac435ae4);
  var_44fe5dbe9c95f756 setscriptablepartstate("vfx", var_1e11bab8ac435ae4);
  function_5d145c914f9dd60b();
}

function private function_4b49a575c2642f13() {
  nodes = utility::getent_or_struct_array("doorbuy_truck_1_f", "targetname");

  foreach(node in nodes) {
    if(node.classname == "scriptable_doorbuy_zm_sat_truck_semi_trailer_aband") {
      return node;
    }
  }
}

function private function_5d145c914f9dd60b() {
  var_657b62fce898b209 = level.var_ebfb26f91bd45893.var_1e5d943acb8a2ef8.var_657b62fce898b209;

  if(!isDefined(var_657b62fce898b209)) {
    return;
  }

  playFX(utility::getfx("vfx_sat_levels_zm_mantis_wwq_truck_door_ray_cyan"), var_657b62fce898b209.origin, anglesToForward(var_657b62fce898b209.angles));
}

function private function_2f2adf66fa78b75b() {
  var_657b62fce898b209 = level.var_ebfb26f91bd45893.var_1e5d943acb8a2ef8.var_657b62fce898b209;

  if(!isDefined(var_657b62fce898b209) || !isDefined(level.var_ebfb26f91bd45893.var_1e5d943acb8a2ef8.var_2902261a8637a662)) {
    return;
  }

  level.var_ebfb26f91bd45893.var_1e5d943acb8a2ef8.var_2902261a8637a662 delete();
}

function private function_fd18590f2b763d78(delay) {
  if(delay) {
    wait 5;
  }

  thread zm_vo::function_8c1a12974bd11f01(#"hash_6902f945153bda2c", #"bc_flavor_player_positive");
}

function private function_fd5a8feee8d6685b() {
  location = level.var_ebfb26f91bd45893.var_1e5d943acb8a2ef8.var_26418a6c99f974fb.origin;
  var_e08e43086d97578a = randomint(2);
  utility::flag_waitopen_all_array(["mantis_vo_twins_banter_active", "end_of_round_vo_playing"]);
  utility::flag_set("mantis_vo_twins_banter_active");
  player_banter::function_850de641659a4090();

  if(var_e08e43086d97578a == 0) {
    playsoundatpos(location, "dx_zm_mawn_mntw_lvtw_mwucrtben3a1ln1");
    wait 2.5;
    playsoundatpos(location, "dx_zm_mawn_mntw_detw_mwucrtben3a1ln2");
    wait 4;
  } else {
    playsoundatpos(location, "dx_zm_mawn_mntw_detw_mwucrtben3a2ln1");
    wait 6;
    playsoundatpos(location, "dx_zm_mawn_mntw_lvtw_mwucrtben3a2ln2");
    wait 3;
  }

  utility::flag_clear("mantis_vo_twins_banter_active");
}

function function_bcdd8958faa3f63b() {
  if(zm_quest::function_81d3aa805b848ed8(#"hash_fceafdb93947e902", #"hash_6c2da3f3db4721a8")) {
    return false;
  }

  self endon(#"hash_2c4eefaf7e2b24b6");
  var_d9dc85da8753dbe1 = level.var_ebfb26f91bd45893.var_1e5d943acb8a2ef8;

  while(var_d9dc85da8753dbe1.var_b4aaed2635ae669d < 3) {
    thread zm_quest::update_guidance(undefined, #"hash_4670d9548e1da722", function_84bca9f9410ee7dd(1), 1);
    namespace_a7211835085600d5::function_db4d51a2aeb2492a(#"hash_4670d9548e1da722");
    level utility::flag_wait("infused_ai_held_in_tornado");
    thread zm_quest::update_guidance(undefined, #"hash_4670d9548e1da722", function_84bca9f9410ee7dd(), 1);
    namespace_a7211835085600d5::function_a68f63eef3fbdba7(#"hash_4670d9548e1da722", var_d9dc85da8753dbe1.var_47e23b8a0deca289, "wwq_mark_infused_ai", 100, 0);
    var_d9dc85da8753dbe1.var_e96a69ca900d4223 function_d225735e6bfdee62();
    level utility::flag_waitopen("infused_ai_held_in_tornado");
    namespace_a7211835085600d5::function_db4d51a2aeb2492a(#"hash_4670d9548e1da722");

    if(!isDefined(var_d9dc85da8753dbe1.var_e96a69ca900d4223)) {
      continue;
    }

    namespace_a7211835085600d5::function_a68f63eef3fbdba7(#"hash_4670d9548e1da722", var_d9dc85da8753dbe1.var_e96a69ca900d4223, "wwq_mark_infused_ai", 100, 0);
    QUEST_CIRCLE = spawnquestcircle("testCircle_Orange", var_d9dc85da8753dbe1.var_26418a6c99f974fb.origin[0], var_d9dc85da8753dbe1.var_26418a6c99f974fb.origin[1], 400);
    var_d9dc85da8753dbe1.var_e96a69ca900d4223 waittill(#"hash_a7d077745cef6ae9");
    QUEST_CIRCLE delete();
    zm_quest::function_317ab028e5aff982();
  }

  namespace_a7211835085600d5::function_db4d51a2aeb2492a(#"hash_4670d9548e1da722");
  return true;
}

function private function_84bca9f9410ee7dd(var_731bd2fdaa08540a = 0) {
  var_b4aaed2635ae669d = level.var_ebfb26f91bd45893.var_1e5d943acb8a2ef8.var_b4aaed2635ae669d;

  switch (var_b4aaed2635ae669d) {
    case 0:
      return (var_731bd2fdaa08540a ? #"hash_95a78e0500679bc8" : #"hash_95a78f0500679d7b");
    case 1:
      return (var_731bd2fdaa08540a ? #"hash_c19167f826bce9ac" : #"hash_95a7900500679f2e");
    case 2:
      return (var_731bd2fdaa08540a ? #"hash_c1916af826bceec5" : #"hash_95a791050067a0e1");
    default:
      return;
  }
}