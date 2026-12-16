/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_637baa6cf662c42.gsc
*********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_attractor_manager.gsc;
#using scripts\mp\overlord.gsc;
#using scripts\mp\zm\systems\zm_save.gsc;
#using scripts\mp\zm\systems\agent_manager.gsc;
#using scripts\mp\interaction.gsc;
#using scripts\mp\zm\systems\zm_rabbithole.gsc;
#using scripts\mp\common\field_upgrades\field_upgrades_wiley_fox.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\system;
#using scripts\common\throttle;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\loot\common_item;
#using scripts\mp\loot\common_item_weapon;

#namespace namespace_215fad828a7dee7e;

function private autoexec __init__system__() {
  system::register(#"hash_4eb20d575ccd583a", undefined, undefined, &init);
}

function private init() {
  if(!getdvarint(@ "hash_4564bbcd614eb648", 0)) {
    return;
  }

  if(level zm_quest::function_b0a5181ebe7bb905()) {
    return;
  }

  level callback::add(#"player_connect", &on_player_connect);

  if(!getdvarint(@ "hash_7ae1c9d5cf785e78", 0)) {
    level utility::flag_wait_or_timeout("rh_validation_set", 120);
  }

  if(!level.var_addeeb62309a41c6 && !getdvarint(@ "hash_7ae1c9d5cf785e78", 0)) {
    return;
  }

  level thread namespace_128f3789a284c822::function_5b9514e060bb4725();
  level utility::flag_wait("zm_quest_initialized");
  level callback::add(#"hash_73183322369e0f9c", &function_ea4c15c3845ad0d2);
  level thread function_871eb15e0f3709b3();

  level thread function_ec1e97dc4ffbb2e7();
}

function private on_player_connect(params) {
  if(zm_save::function_1dda3554974a999e()) {
    if(self.var_e8b776e9698cb857) {
      level.var_e8b776e9698cb857 = 1;
    }
  }

  level utility::flag_set("super_ee_save_check");
}

function function_871eb15e0f3709b3() {
  level utility::flag_wait("scriptables_ready");
  level utility::flag_wait("super_ee_save_check");

  if(level.var_e8b776e9698cb857) {
    level utility::flag_set("rh_to_pic");
    return;
  }

  level._effect[#"hash_f035928178dab68c"] = loadfxasset("vfx_sat_gameplay_zm_cr_sc_trail_red");
  level._effect[#"ice_explosion"] = loadfxasset("vfx_sat_levels_zm_locust_melting");
  level._effect[#"hash_94454633f0ef74e2"] = loadfxasset("vfx_sat_mantis_loot_cyst_trail");
  level._effect[#"hash_c51c444c17326b74"] = loadfxasset("vfx_sat_gameplay_zm_ww_mantis2_soul_out_base");
  level._effect[#"rod_charged"] = loadfxasset("vfx_sat_levels_zm_locust_mq_fish_float_amb_orange");
  function_d902352298809623();
  level callback::add("fergus_rod_placed", &function_3eb60f708812bbad);
  level.var_9169b6da4b7be718 = getEnt("wf_dc", "targetname");

  if(level.var_9169b6da4b7be718) {
    level.var_9169b6da4b7be718 setCanDamage(1);
    level.var_9169b6da4b7be718 namespace_b32960bc5245468d::function_3b554181b86df63c(level.var_9169b6da4b7be718);
  }

  var_327389ae91e32d2e = utility::getStruct("kk_sp");
  var_afdb8b8004a4da94 = getscriptbundle(%"hash_66f1f88e4a37a48");
  spawnoptions = common_item::function_bc5ff2958b71a708(var_327389ae91e32d2e.origin, var_327389ae91e32d2e.angles);
  spawnoptions.var_fd47e835523b473f = 1;
  spawnoptions.var_5fa61841e327b2c8 = 1;
  spawnoptions.dropradiusscale = 0;
  spawnoptions.critical = 1;
  var_abb06fae858e1c4b = utility::function_d0cb6b33aff40a94(#"crossbow");
  var_594417e343816767 = item_weapon::function_477bf1207c6672a5(var_afdb8b8004a4da94, spawnoptions);

  if(isweapon(var_594417e343816767) && var_594417e343816767.basename == var_abb06fae858e1c4b && !var_594417e343816767 hasattachment("sat_named_sl_crossbow") && var_594417e343816767 canuseattachment("sat_named_sl_crossbow")) {
    var_594417e343816767 = var_594417e343816767 withattachment("sat_named_sl_crossbow");
  }

  spawnoptions.weapon = var_594417e343816767;
  item_weapon = item_weapon::function_b960bc85ea91de14(var_afdb8b8004a4da94, spawnoptions);

  if(isDefined(item_weapon.var_6828becb300b1c44)) {
    item_weapon.var_6828becb300b1c44.weaponobj = var_594417e343816767;
  }

  namespace_128f3789a284c822::function_1c6c02f0af873754();
  item_weapon setscriptablepartstate("obloot_custom_weapon", "visible_no_outline_no_stem");
  level utility::flag_wait("rh_col_set");
  namespace_128f3789a284c822::function_b422525417f4cda2();
}

function function_ea4c15c3845ad0d2(params) {
  level endon(#"game_ended");
  weapon = params.newweaponobj;

  if(weapon.other == "sat_named_sl_crossbow") {
    level callback::remove(#"hash_73183322369e0f9c", &function_ea4c15c3845ad0d2);
    wait 2;
    level thread overlord::playconversation(hashcat(#"hash_5d65dc1c6847945", randomintrange(1, 4)));
  }
}

function function_d902352298809623() {
  level endon(#"game_ended");
  level.var_f9f2b98011c43bab = namespace_128f3789a284c822::function_d902352298809623("tb_wat");
  level.var_99ff3535249f6808 = spawnscriptable("sat_zm_ice_rh", utility::getStruct("tb_wat").origin, utility::getStruct("tb_wat").angles);
  level.var_99ff3535249f6808 scriptablesetparententity(level.var_f9f2b98011c43bab);
  wait 2;
  level.var_f9f2b98011c43bab thread function_8bacd3ca9120538d(1, 5);
}

function function_8bacd3ca9120538d(bobspeed, height) {
  self endon(#"death");
  level endon(#"game_ended");
  self endon(#"hash_60b7b50de68e5b14");
  self movez(height, 0.1);
  self waittill(#"movedone");
  move_dir = 1;
  var_fa4972d870c3e4ba = bobspeed * 0.25;

  while(isDefined(self)) {
    self movez(height * move_dir, bobspeed, var_fa4972d870c3e4ba, var_fa4972d870c3e4ba);
    self waittill(#"movedone");
    move_dir *= -1;
  }
}

function function_3eb60f708812bbad(params) {
  if(params.fishing_hole.groupid != "fishing_spot_10") {
    return;
  }

  if(params.fishing_hole.groupid == "fishing_spot_10") {
    rod = params.var_b71fe93f69521a61;
    level.var_9169b6da4b7be718 thread function_6631d8560544431c(params.fishing_hole, rod);
  }
}

function function_6631d8560544431c(scriptable, rod) {
  scriptable endon(#"hash_4b069fb0a7cf1081");
  scriptable endon(#"hash_956c8b0df2ce8f71");
  scriptable endon(#"hash_d24862d4ec72c99c");
  level endon(#"hash_9b04c48191f2fee5");
  self endon(#"death");

  while(isDefined(self)) {
    self waittill(#"damage", damage, eattacker, direction_vec, point, smeansofdeath, modelname, tagname, partname, idflags, objweapon, origin, angles, normal, inflictor);

    if(isPlayer(eattacker)) {
      if(smeansofdeath == "MOD_ELEMENTAL_FIRE" && objweapon.basename == "wiley_fox_zm" && !level utility::flag("rod_charged")) {
        level utility::flag_set("rod_charged");

        if(rod) {
          playFXOnTag(level._effect[#"rod_charged"], rod, "j_butt_01");
        }

        level callback::add("fergus_general_catch_success", &function_6f9276211c674be0);
        level callback::remove("fergus_rod_placed", &function_3eb60f708812bbad);
        level thread function_8aad81c9a99917e1();
        wait 3;
        level thread overlord::playconversation(hashcat(#"hash_75c75d977185847f", randomintrange(1, 4)));
        return;
      }
    }
  }
}

function function_6f9276211c674be0(params) {
  if(level utility::flag("rod_charged")) {
    level notify(#"hash_db7e9b0d349f1651");
    var_c23a8cb334b43f16 = utility::getStruct("tb_wat_final");
    mid_point = utility::getStruct("tb_wat_mid").origin;
    level callback::remove("fergus_general_catch_success", &function_6f9276211c674be0);
    playFXOnTag(level._effect[#"hash_f035928178dab68c"], level.var_f9f2b98011c43bab, "tag_origin");
    level.var_f9f2b98011c43bab utility::function_8001268940441423(level.var_f9f2b98011c43bab.origin, var_c23a8cb334b43f16.origin + (0, 0, -10), mid_point, 0.5, undefined, 1);
    level.var_f9f2b98011c43bab rotateTo(var_c23a8cb334b43f16.angles, 0.1);
    stopFXOnTag(level._effect[#"hash_f035928178dab68c"], level.var_f9f2b98011c43bab, "tag_origin");
    level thread overlord::playconversation(hashcat(#"hash_4480b2d59e32cd95", randomintrange(1, 9)));
    level.var_f9f2b98011c43bab namespace_b32960bc5245468d::function_3b554181b86df63c(level.var_f9f2b98011c43bab);
    level.var_f9f2b98011c43bab thread function_a487ec29342ffecf();
    level.var_f9f2b98011c43bab notify(#"hash_60b7b50de68e5b14");

    if(level.var_99ff3535249f6808) {
      level.var_99ff3535249f6808 setscriptablepartstate("audio", "onland");
    }
  }
}

function function_8aad81c9a99917e1() {
  level endon(#"game_end");
  level endon(#"hash_db7e9b0d349f1651");
  level waittill(#"hash_9b04c48191f2fee5");
  level utility::flag_clear("rod_charged");
  level thread overlord::playconversation(hashcat(#"hash_9e1256a3eb9e8b3d", randomintrange(1, 9)));
  level callback::remove("fergus_general_catch_success", &function_6f9276211c674be0);

  if(!level callback::exists("fergus_rod_placed", &function_3eb60f708812bbad)) {
    level callback::add("fergus_rod_placed", &function_3eb60f708812bbad);
  }
}

function function_a487ec29342ffecf() {
  self endon(#"death");
  val::set("toybox", "damage", 1);
  self.health = 99999;

  while(true) {
    self waittill(#"damage", damage, eattacker, direction_vec, point, smeansofdeath, modelname, tagname, partname, idflags, objweapon, origin, angles, normal, inflictor);

    if(isPlayer(eattacker)) {
      if(smeansofdeath == "MOD_ELEMENTAL_FIRE" || objweapon.basename == "sat_molotov_zm" || inflictor.ammo_mod[0].ammomodname == "napalmburst" || objweapon.basename == "sat_ww_locust_zm") {
        if(level.var_99ff3535249f6808) {
          level.var_99ff3535249f6808 setscriptablepartstate("base", "melt");
          level.var_99ff3535249f6808 setscriptablepartstate("audio", "off");
          wait 2;
          level.var_99ff3535249f6808 freescriptable();
        }

        level thread function_651dff18835ceb84();
        return;
      }

      self.health += damage;
    }
  }
}

function function_651dff18835ceb84() {
  level endon(#"game_ended");
  wait 1;

  if(level.var_f9f2b98011c43bab) {
    level.var_f9f2b98011c43bab thread namespace_128f3789a284c822::function_7ac6524b2a12bd6c();
    level callback::add("zone_changed", &function_e9a948b80a87621b);
    function_60e043e6488804b1();
  }
}

function function_60e043e6488804b1() {
  level.var_8d5f814da056a597 = utility::getStructArray("fk_sp");
  var_2b4631bad505714 = utility::array_random(level.var_8d5f814da056a597);
  level.var_adcfc3d0096457ce = agent_manager::spawn_agent("zombie_base_luna_hvt", var_2b4631bad505714.origin);
  level.var_adcfc3d0096457ce zombie_utils::function_b9f07a39b299f9d6(30);
  level.var_adcfc3d0096457ce.b_ignore_cleanup = 1;
  level.var_adcfc3d0096457ce.var_772c1d46c61305f8 = 1;
  level.var_adcfc3d0096457ce.var_a13bed1ac47e1b2c = 1;
  level.var_adcfc3d0096457ce.no_powerups = 1;
  level.var_adcfc3d0096457ce.var_15598d8e493afe88 = 1;
  level.var_adcfc3d0096457ce.ignore_enemy_count = 1;
  level.var_adcfc3d0096457ce.var_7ee152b43c7188e1 = 1;
  level.var_adcfc3d0096457ce.var_33d9fb83f023e633 = 1;
  level.var_adcfc3d0096457ce.var_be5ccf6d16f6b59e = 1;
  level.var_adcfc3d0096457ce.forceannihilate = 1;
  level.var_adcfc3d0096457ce.var_3807d4363cfee498 = 1;
  level.var_adcfc3d0096457ce val::set("rh_ee", "ignoreall", 1);
  level.var_adcfc3d0096457ce zombie_utils::function_a8ce00e0448cb6f0("wander", undefined, 20);
  level.var_adcfc3d0096457ce thread function_41c3cbfc31ff8cdd(level.var_8d5f814da056a597);

  if(!level callback::exists(#"on_ai_killed", &function_6f87a3cdd98c2f55)) {
    level callback::add(#"on_ai_killed", &function_6f87a3cdd98c2f55);
  }

  level.var_adcfc3d0096457ce.var_fc7856afbd49501a = 1;
  level.var_adcfc3d0096457ce.var_597d3d7b2f685c74 = 1;
  level.var_adcfc3d0096457ce.var_508e987d3198ea88 = "rh_king_hat";
  level.var_adcfc3d0096457ce.var_ed06a437a3433802 = undefined;
  level.var_adcfc3d0096457ce.var_7df6a590dfd9d111 = 0.05;
  level.var_74eb77c5325a0f62 = 1;
  level.var_adcfc3d0096457ce.var_786c9fa7547cf486 = 1;
  level.var_adcfc3d0096457ce thread function_4d2215720cd62dbb();
}

function function_41c3cbfc31ff8cdd(struct_array) {
  self endon(#"death");
  self endon(#"hash_52d43d32739fc81a");

  if(!isDefined(var_a9c19a4a835004f)) {
    var_a9c19a4a835004f = utility::array_random(struct_array);
  }

  next_target = undefined;
  zm_quest::force_zombie_goal(var_a9c19a4a835004f, 50);

  while(true) {
    next_target = utility::array_random(struct_array);

    if(next_target != var_a9c19a4a835004f) {
      var_a9c19a4a835004f = next_target;
      zm_quest::force_zombie_goal(var_a9c19a4a835004f, 50);
    }

    wait 0.1;
  }
}

function function_e9a948b80a87621b(params) {
  level endon(#"game_ended");

  if(params.zone_struct.zone_name == "zone_village_church_grounds" && !utility::ent_flag("player_in_graveyard")) {
    utility::ent_flag_set("player_in_graveyard");

    if(level.var_adcfc3d0096457ce) {
      level.var_adcfc3d0096457ce notify(#"hash_52d43d32739fc81a");

      if(isDefined(level.var_adcfc3d0096457ce.active_attractors)) {
        foreach(attractor in level.var_adcfc3d0096457ce.active_attractors) {
          level.var_adcfc3d0096457ce zombie_attractor_manager::function_dcfb4c31f1d97cd2(attractor);
        }
      }

      level.var_adcfc3d0096457ce val::set("rh_ee", "ignoreall", 0);
      level.var_adcfc3d0096457ce utility::ent_flag_wait("ai_init_complete");
      level.var_adcfc3d0096457ce zombie_utils::function_a8ce00e0448cb6f0("sprint", "zm_quest", 999);
    }

    return;
  }

  if(params.zone_struct.zone_name != "zone_village_church_grounds" && utility::ent_flag("player_in_graveyard")) {
    utility::ent_flag_clear("player_in_graveyard");
  }
}

function function_c068fb2a2d3531b0(purpose) {
  if(!isDefined(level.var_f970e1782c73d8ef)) {
    return;
  }

  foreach(entry in level.var_f970e1782c73d8ef) {
    if(entry.var_1bd3847073be837a == purpose) {
      level.var_f970e1782c73d8ef = arrayremove(level.var_f970e1782c73d8ef, entry);
      return entry.var_38b4d07f17bc00a1;
    }
  }
}

function function_6f87a3cdd98c2f55(params) {
  level endon(#"game_ended");

  if(params.victim.classname == "actor_sat_spawner_zombie_base_luna_hvt") {
    var_8a374991bde98448 = zone_manager::get_current_zone();
    level.var_f69a237db205b470 = function_c068fb2a2d3531b0(self.var_508e987d3198ea88);

    if(params.sweapon.other == "sat_named_sl_crossbow" && var_8a374991bde98448) {
      e_fx = utility::spawn_model("tag_origin", self getcentroid());
      playFXOnTag(level._effect[#"hash_c51c444c17326b74"], e_fx, "tag_origin");
      self.forceannihilate = 1;
      self.var_508e987d3198ea88 = undefined;
      level.var_f69a237db205b470 hudoutlineenable("outline_depth_orange");
      playworldsound(level.var_f69a237db205b470.origin, #"hash_f3dc5e89d9d29de6");
      level utility::flag_set("fz_crown_spawned");
      level callback::remove("on_zombie_ai_killed", &function_6f87a3cdd98c2f55);
      level callback::remove("zone_changed", &function_e9a948b80a87621b);
      wait 1;
      e_fx delete();
      var_9e2a990b80912c1c = zm_quest::function_91f9590e98d57ff6(level.var_f69a237db205b470.origin, &function_35c83a7b33df26d7, &function_851c146b4db9eaca, "medium_anyanglefov");
      var_9e2a990b80912c1c thread function_c82d238996297776();
      return;
    }

    level.var_f69a237db205b470 delete();
    self.var_508e987d3198ea88 = undefined;
    end_point = utility::array_random(level.var_8d5f814da056a597);
    var_5aeac251bf8e959d = {
      #endalias: #"hash_f690b967d7c16a2b", #var_8bee59e397c66fa0: #"evt_generic_soul_lp", #var_deac89db5aa6990a: #"hash_ba98b31b21b9adf6"};
    utility::function_24215250530eaebc(self getcentroid(), end_point.origin, level._effect[#"hash_94454633f0ef74e2"], undefined, var_5aeac251bf8e959d);
    self.forceannihilate = 0;

    if(!level utility::flag("failed_crown_vo")) {
      level utility::flag_set("failed_crown_vo");
      wait 3;
      level thread overlord::playconversation(hashcat(#"hash_c4de5399a14d8803", randomintrange(1, 5)));
    }

    level callback::add("on_round_start", &function_bab91804f384c4c1);
  }
}

function function_c82d238996297776() {
  level endon(#"game_ended");
  level endon(#"fz_crown_picked_up");
  wait 20;

  if(level.var_f69a237db205b470) {
    self freescriptable();
    level.var_f69a237db205b470 delete();
    wait 3;
    level thread overlord::playconversation(hashcat(#"hash_9e1256a3eb9e8b3d", randomintrange(1, 9)));
    level callback::add("on_round_start", &function_bab91804f384c4c1);
    level callback::add("zone_changed", &function_e9a948b80a87621b);
  }
}

function function_bab91804f384c4c1(params) {
  if(utility::percent_chance(50)) {
    level callback::remove("on_round_start", &function_bab91804f384c4c1);
    function_eeb03acd59705614();
  }
}

function function_eeb03acd59705614() {
  level endon(#"game_ended");

  while(true) {
    var_c1907c050ca26d59 = zm_quest::function_33e20bfbb976c774("zone_village_church_grounds");

    if(!var_c1907c050ca26d59) {
      break;
    }

    wait 60;
  }

  function_60e043e6488804b1();
}

function function_4d2215720cd62dbb(params) {
  level endon(#"game_ended");
  self endon(#"death");

  while(level.var_74eb77c5325a0f62) {
    if(!isDefined(level.zmModeEnemyRegen_throttle)) {
      level.zmModeEnemyRegen_throttle = throttle::throttle_initialize("zmModeEnemyRegen_throttle", 1);
    }

    level throttle::throttle_wait_in_queue(level.zmModeEnemyRegen_throttle, self);

    if(isalive(self) && self.health < self.maxhealth) {
      var_bac86c13ba59e21 = int(self.var_d200801f77f0de0 ?? self.maxhealth);
      var_7e91f0fa5ca88b64 = 5000;

      if(isDefined(var_7e91f0fa5ca88b64) && self.health < var_bac86c13ba59e21 && self.damagetime && gettime() > self.damagetime + var_7e91f0fa5ca88b64) {
        var_f3f1dfc8d0f80c6b = self.var_7df6a590dfd9d111;
        var_fb2f98f9e8f799fa = self.health;
        new_health = minint(var_bac86c13ba59e21, self.health + int(self.maxhealth * var_f3f1dfc8d0f80c6b));
        self.health = new_health ?? self.health;
        callback::callback("health_regenerated", {
          #new_health: new_health, #var_fb2f98f9e8f799fa: var_fb2f98f9e8f799fa
        });
      }
    }

    wait self.var_786c9fa7547cf486;
  }
}

function function_851c146b4db9eaca(interact, player) {
  return {
    #string: &"", #type: "HINT_NOBUTTON"};
}

function function_35c83a7b33df26d7(player) {
  level endon(#"game_ended");
  playworldsound(level.var_f69a237db205b470.origin + (0, 0, 25), #"hash_d8047720d352b10f");
  self freescriptable();
  level.var_f69a237db205b470 delete();
  level utility::flag_set("fz_crown_picked_up");
  level notify(#"fz_crown_picked_up");
  function_ac5ddfc157a0c3fa();
  wait 2;
  level thread overlord::playconversation(hashcat(#"hash_4deee1c16ef6e939", randomintrange(1, 4)));
}

function function_ac5ddfc157a0c3fa() {
  pos = utility::getStruct("tb_wat_final");
  var_331033bba66c316e = interaction::register_interact(pos.origin + (0, 0, 25), 120, &function_f684f7339938aee9, &function_14c6ecc66e319a72);
  var_331033bba66c316e.pos = pos;
}

function function_f684f7339938aee9(player) {
  self delete();
  level.var_f9f2b98011c43bab thread namespace_128f3789a284c822::function_54d74ec10af36679("zm_sat_bloodstone_crown", (-90, 0, 0));
  level callback::add("zm_exfil_success", &function_cf25da101db108b3);
  level thread function_af7c0169a8e958dd(player);
}

function function_af7c0169a8e958dd(player) {
  level endon(#"game_ended");
  level waittill(#"rh_to_pic");
  wait 2;
  level thread overlord::playconversation(hashcat(#"hash_24834de441ffd034", randomintrange(1, 3)));
  wait 20;
  namespace_128f3789a284c822::function_1c6c02f0af873754();
}

function function_14c6ecc66e319a72(interact, player) {
  return {
    #string: &"", #type: "HINT_NOBUTTON"};
}

function function_cf25da101db108b3(params) {
  if(utility::flag("rh_to_pic")) {
    event_str = namespace_128f3789a284c822::function_85eaee7552aadd2e();

    foreach(player in params.var_957e9d25e3f9e03) {
      if(player.var_e8b776e9698cb857) {
        level utility::callsharedfunc(#"zombie_challenges", #"hash_65886d21168e150a", event_str, [player]);

        if(player.var_11f0a190160021dd && player.var_1bf107e8638f5574 && player.var_5388587ed7a9f314 && player.var_4ad88eeba60b1ac && player.var_27501a6cf23a6c06) {
          level utility::callsharedfunc(#"zombie_challenges", #"hash_65886d21168e150a", #"hash_8f4de46115e0d713", [player]);
        }
      }
    }
  }
}

function function_ec1e97dc4ffbb2e7() {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x35>", "<dev string:x4d>", &function_a2cbf5df7d0233ff);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x60>", "<dev string:x6b>", &function_e310c3053cd195fd);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x76>", "<dev string:x82>", &function_27d7ad789530128b);
  devgui::function_77df7fe7dd273e10();
}

function function_a2cbf5df7d0233ff() {
  level utility::flag_set("<dev string:x8e>");
  level callback::add("<dev string:x9f>", &function_cf25da101db108b3);
}

function function_e310c3053cd195fd() {
  level callback::add("<dev string:xad>", &function_e9a948b80a87621b);
  function_60e043e6488804b1();
}

function function_27d7ad789530128b() {
  level.var_f9f2b98011c43bab = namespace_128f3789a284c822::function_d902352298809623("<dev string:xba>");
  level.var_f9f2b98011c43bab thread namespace_128f3789a284c822::function_7ac6524b2a12bd6c();
  function_ac5ddfc157a0c3fa();
}

# /