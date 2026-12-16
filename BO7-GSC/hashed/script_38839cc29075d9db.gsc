/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_38839cc29075d9db.gsc
**********************************************/

#using scripts\mp\overlord.gsc;
#using scripts\mp\zm\systems\zm_save.gsc;
#using script_169d47bdecd29782;
#using script_16ea1b94f0f381b3;
#using scripts\common\ai\aitypes\shared\zombie\zombie_knockdown.gsc;
#using scripts\mp\zm\systems\agent_manager.gsc;
#using scripts\mp\zm\spawners\zone_spawner.gsc;
#using scripts\mp\zm\maps\zm_sat_scarab\zm_sat_scarab_usurped_power.gsc;
#using scripts\mp\zm\maps\zm_sat_scarab\zm_sat_scarab_mq.gsc;
#using scripts\mp\zm\systems\weapons\zm_damage.gsc;
#using script_2b352aad1f80b92;
#using scripts\mp\zm\maps\zm_sat_scarab\zm_sat_scarab_pap_quest.gsc;
#using script_38234c6dc0321d2a;
#using scripts\mp\zm\zm_utility.gsc;
#using scripts\mp\common\equipment\molotov.gsc;
#using scripts\mp\zm\maps\zm_sat_scarab\zm_sat_scarab_rb.gsc;
#using scripts\mp\zm\systems\zm_music.gsc;
#using script_5cda26b07ee216bf;
#using scripts\mp\common\weapons\weap_scarabww.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\mp\zm\maps\zm_sat_scarab\zm_sat_scarab.gsc;
#using scripts\mp\zm\spawners\agent_spawner.gsc;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using script_7c5632db7555b4f5;
#using script_7ebf3468c1644f46;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\lighting_pbg;
#using scripts\common\math;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\weapon;
#using scripts\mp\common\powerups\nuke;
#using scripts\mp\loot\common_item;

#namespace namespace_7d52c88182a8ee9b;

function function_7a9c287e9751109(var_2aee665bcee5655d) {
  zm_quest::register_quest_step(hashcat(#"hash_5267022c69306b07", var_2aee665bcee5655d), #"hash_4083e7c6ea8cbc8", &function_5a3b6f49ec23ae81);
  zm_quest::register_quest_step(hashcat(#"hash_5267022c69306b07", var_2aee665bcee5655d), #"hash_626573a2dd2bfdb0");
  zm_quest::register_quest_step(hashcat(#"hash_5267022c69306b07", var_2aee665bcee5655d), #"hash_669d42c1bd0d45b7", &function_28e786fb953a8884, &function_b9c079ca17dd6f0d);
  zm_quest::register_quest_step(hashcat(#"hash_5267022c69306b07", var_2aee665bcee5655d), #"hash_921f8e1221c7fad8", &function_18a213fb910069c3, &function_e0940c0b0e3c8a76);
  zm_quest::register_quest_step(hashcat(#"hash_5267022c69306b07", var_2aee665bcee5655d), #"hash_ff7eeef8609af631", &function_9a8316fc31ca68d4);
  zm_quest::register_quest_step(hashcat(#"hash_5267022c69306b07", var_2aee665bcee5655d), #"hash_8abca5f75bceacd6", &function_33a3d1acc30ad33d, &function_220d96c2fa7d99e8);
  zm_quest::register_quest_step(hashcat(#"hash_5267022c69306b07", var_2aee665bcee5655d), #"hash_d2ba55d7c594404b", &function_d0a2ab560167284a, &function_6571294ef90c9515);
  zm_quest::register_quest_step(hashcat(#"hash_5267022c69306b07", var_2aee665bcee5655d), #"hash_2a52fc76d7af7324", &function_cb101eb6893ff7d7, &function_e228bc92830ada3a);
  zm_quest::register_quest_step(hashcat(#"hash_5267022c69306b07", var_2aee665bcee5655d), #"hash_f3d8ef36d9a2b47b", &function_c968fe5298749742, &function_b004912d02f6094d);
  zm_quest::register_quest_step(hashcat(#"hash_5267022c69306b07", var_2aee665bcee5655d), #"hash_43b59f8411b77104", &function_874f3e0db7cfb3c1, &function_780a34106a607456);
  zm_quest::register_quest_step(hashcat(#"hash_5267022c69306b07", var_2aee665bcee5655d), #"hash_672cbde20ef145c0", &function_12b23b42ec2ce079, &function_9f5cb77e21d0a47a);
  level._effect[#"hash_197687547c2a23c2"] = loadfxasset("vfx_sat_levels_zm_scarab_mq_mana_focus_beam");
  level._effect[#"hash_16fd5bb034134aa6"] = loadfxasset("vfx_sat_levels_zm_scarab_mq_mana_focus_aperture_beam");
  level._effect[#"hash_1702d11c344e3e2e"] = loadfxasset("vfx_sat_levels_zm_scarab_mq_mana_focus_beam_end");
  level._effect[#"hash_2f86d29a06446f45"] = loadfxasset("vfx_t10_gameplay_zm_zombie_souls_trail");
  level._effect[#"hash_752801dc59bc8388"] = loadfxasset("vfx_sat_levels_zm_scarab_mq_mana_focus_soul_capture");
  level._effect[#"hash_b5b80c9f0256124a"] = loadfxasset("vfx_sat_levels_zm_scarab_mq_mana_focus_soul_launched");
  level._effect[#"hash_65846df14a1422c0"] = loadfxasset("vfx_sat_levels_zm_scarab_mq_mana_focus_soul_launched_impact");
  level._effect[#"hash_735a18e2b6980a12"] = loadfxasset("vfx_sat_gameplay_zm_ai_weyward_shield_imp");
  level utility::registersharedfunc(#"quest", #"hash_4c11e178cb3a3c7f", &function_349aeefecfdc687f);
}

function private function_5a3b6f49ec23ae81(b_skipped, var_9aa8051c29247bff) {
  level thread function_9e24f072eac737dd(self.quest.var_8af4bb0185feb88);
}

function private function_337311abb8925844() {
  level._effect[#"hash_de6f760b829d4fba"] = loadfxasset("vfx_sat_scarab_temple_ambient_caltheris_cleaned_camera");
  level._effect[#"hash_5827cc4925cb461e"] = loadfxasset("vfx_sat_scarab_temple_ambient_caltheris_sand_camera");
  level._effect[#"hash_e0843e5394fc8135"] = loadfxasset("vfx_sat_scarab_temple_ambient_dravakar_cleaned_camera");
  level._effect[#"hash_bd093f831b40d2f1"] = loadfxasset("vfx_sat_scarab_temple_ambient_dravakar_ice_camera");
  level._effect[#"hash_8c2ff227b8b96076"] = loadfxasset("vfx_sat_scarab_temple_ambient_nyxara_cleaned_camera");
  level._effect[#"hash_f59535ba688de16a"] = loadfxasset("vfx_sat_scarab_temple_ambient_nyxara_lava_camera");
  level._effect[#"hash_c7b9121aea12830e"] = loadfxasset("vfx_sat_scarab_temple_ambient_veytharion_cleaned_camera");
  level._effect[#"hash_359dc62ece307af2"] = loadfxasset("vfx_sat_scarab_temple_ambient_veytharion_blood_camera");
}

function private function_9e24f072eac737dd(var_8af4bb0185feb88) {
  var_f99034f0c8339ef6 = hashcat(#"hash_5267022c69306b07", function_d5bf4e46538abb4e(var_8af4bb0185feb88));

  if(zm_quest::function_73720cdf21c3cfd7(var_f99034f0c8339ef6, #"hash_9e8ab98e1b6a808c")) {
    zm_quest::function_e65609834444650c(zm_quest::function_878e500f7d327f32(var_f99034f0c8339ef6, #"hash_669d42c1bd0d45b7"));
  }

  if(zm_quest::function_73720cdf21c3cfd7(var_f99034f0c8339ef6, #"hash_5434f02943e452c7")) {
    zm_quest::function_e65609834444650c(zm_quest::function_878e500f7d327f32(var_f99034f0c8339ef6, #"hash_921f8e1221c7fad8"));
  }
}

function private function_9a8316fc31ca68d4(b_skipped, var_9aa8051c29247bff) {
  level thread function_e029557484851226(self.quest.var_8af4bb0185feb88);
}

function private function_e029557484851226(var_8af4bb0185feb88) {
  var_f99034f0c8339ef6 = hashcat(#"hash_5267022c69306b07", function_d5bf4e46538abb4e(var_8af4bb0185feb88));

  if(zm_quest::function_73720cdf21c3cfd7(var_f99034f0c8339ef6, #"hash_d520b08207825109")) {
    zm_quest::function_e65609834444650c(zm_quest::function_878e500f7d327f32(var_f99034f0c8339ef6, #"hash_8abca5f75bceacd6"));
  }

  if(zm_quest::function_73720cdf21c3cfd7(var_f99034f0c8339ef6, #"hash_15605240accc5920")) {
    zm_quest::function_e65609834444650c(zm_quest::function_878e500f7d327f32(var_f99034f0c8339ef6, #"hash_d2ba55d7c594404b"));
  }
}

function private function_9daa7d17f73edd0c() {
  level utility::flag_wait("scriptables_ready");

  for(var_8af4bb0185feb88 = 1; var_8af4bb0185feb88 <= 4; var_8af4bb0185feb88++) {
    e_tile = getEnt("tmp_ground_" + var_8af4bb0185feb88, #targetname);
    e_tile.var_8af4bb0185feb88 = var_8af4bb0185feb88;
    interact = zm_quest::function_91f9590e98d57ff6(e_tile.origin + (0, 0, 32), &function_a2617a87b3de8e5d, undefined, "hidden");
    interact.var_8af4bb0185feb88 = var_8af4bb0185feb88;
    var_f99034f0c8339ef6 = hashcat(#"hash_5267022c69306b07", function_d5bf4e46538abb4e(var_8af4bb0185feb88));
    quest = zm_quest::get_quest(var_f99034f0c8339ef6);
    quest.var_3599b5b78bd2cfd3 = interact;
  }
}

function private function_a2617a87b3de8e5d(player) {
  if(self.var_79639b7362e2f045) {
    return;
  }

  self.var_79639b7362e2f045 = 1;
  var_80ce893c79d1d533 = "temple_interact" + self.var_8af4bb0185feb88;
  b_success = namespace_b3e3db2c7e23bdfe::function_7038fcc5de4df138(var_80ce893c79d1d533, "tmp_tl_vo" + self.var_8af4bb0185feb88);

  if(self) {
    if(b_success) {
      self freescriptable();
      return;
    }

    self.var_79639b7362e2f045 = undefined;
  }
}

function function_2fa9a01d86a5d30() {
  level namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_cedab0840050003a", &function_347997091efd0405);
  function_337311abb8925844();
  function_f6ad9ec643182e4b();
  level thread function_ff64d9d09513e689();
  level thread namespace_9972523f9872e5a4::function_835943bd8dc5f7a0();
  level thread namespace_9972523f9872e5a4::function_4837c98d2f12b2bc();

  level thread function_bb64bf73f3a5a4a5();

  level callback::add(#"hash_aaf65c4358cf66a2", &function_295e89e0763ad8fb, {
    #quest: zm_quest::get_quest(#"hash_f6b10d1f1c4575a")
  });
  level callback::add("shadowvortex_zombiedropped", &function_95da2abdd2491f97, {
    #quest: zm_quest::get_quest(#"hash_2d753cdc71ad3528")
  });
  level callback::add(#"hash_fdb7c9b3f46244da", &function_7541b6d6e5191107);
  level callback::add(#"player_connect", &function_9ab79a7823c716e6);
}

function private function_9ab79a7823c716e6(params) {
  thread function_8aa1d841aeda908a();

  if(level utility::flag("totes_check_check" + 1) || level utility::flag("totes_check_check" + 2) || level utility::flag("totes_check_check" + 3) || level utility::flag("totes_check_check" + 4)) {
    level zm_quest::function_98432f89334662d5(#"totems", 1, self);
    level zm_quest::function_a57d1f0655542b50(#"totems", 0, self);
  }
}

function private function_f6ad9ec643182e4b() {
  level utility::flag_clear("nyxara_uncorrupted_fire_enabled");
}

function private function_ff64d9d09513e689() {
  level utility::flag_wait("sst_made_nice" + 1);
  level utility::flag_set("nyxara_uncorrupted_fire_enabled");
}

function function_db234cd93079c3c1() {
  if(zm_save::function_fcccc3d2a616b1c7()) {
    level utility::flag_wait("initial_player_spawned");
    function_203f7db1858bda56(1);
    function_203f7db1858bda56(2);
    function_203f7db1858bda56(3);
    function_203f7db1858bda56(4);
  }

  var_51314edaca5688e7 = zm_quest::function_73720cdf21c3cfd7(#"hash_f6b10d1f1c4575a", #"hash_35441c1a2ed411f5");

  if(isDefined(var_51314edaca5688e7)) {
    var_bde4f20ca772a961 = zm_quest::get_quest(#"hash_f6b10d1f1c4575a");
    var_bde4f20ca772a961.var_5af2cbc69e285173 = var_51314edaca5688e7;
  }

  var_ce318cb2d931ad92 = zm_quest::function_73720cdf21c3cfd7(#"hash_2d753cdc71ad3528", #"hash_4cff1acad5c1b388");

  if(isDefined(var_ce318cb2d931ad92)) {
    var_dddc239c683bc7b9 = zm_quest::get_quest(#"hash_2d753cdc71ad3528");
    var_dddc239c683bc7b9.var_e7f54d9d0f760cbc = var_ce318cb2d931ad92;
  }

  level thread function_9daa7d17f73edd0c();
  level thread function_a1aff6d142ffed54();
  level thread function_63826785a58597e0();
  level thread function_342f15003e07e275();
}

function private function_203f7db1858bda56(var_8af4bb0185feb88) {
  var_2a6606506a261960 = function_d5bf4e46538abb4e(var_8af4bb0185feb88);
  var_f99034f0c8339ef6 = hashcat(#"hash_5267022c69306b07", var_2a6606506a261960);
  var_1764324234cd7401 = level zm_quest::function_73720cdf21c3cfd7(var_f99034f0c8339ef6, #"totem");

  if(var_1764324234cd7401 == 1) {
    function_bc440f92df37953c(var_8af4bb0185feb88);
  } else if(var_1764324234cd7401 == 2) {
    function_781dc15f92dd556a(var_8af4bb0185feb88);
  } else if(var_1764324234cd7401 == 0 && var_8af4bb0185feb88 == 3) {
    function_fe6826988996a124();
  }

  level zm_quest::function_44fe3dcaa8005357();
}

function private function_bc440f92df37953c(var_8af4bb0185feb88) {
  level utility::flag_set("totes_check_check" + var_8af4bb0185feb88);
  level zm_quest::function_98432f89334662d5(#"totems", 1);
  level zm_quest::function_b57dfe9625966b0b(#"totems", 0, hashcat(#"hash_34d854f633dfd81b", var_8af4bb0185feb88), 1, 1);
}

function private function_781dc15f92dd556a(var_8af4bb0185feb88) {
  interact = function_6cf434b4e09fccb7(var_8af4bb0185feb88);
  interact.item = function_51727b165ef51ccd(var_8af4bb0185feb88);
  interact.item.info = {
    #interact: interact, #flag: "totes_check_check" + var_8af4bb0185feb88, #var_8af4bb0185feb88: var_8af4bb0185feb88, #item: interact.item
  };
  var_f99034f0c8339ef6 = hashcat(#"hash_5267022c69306b07", function_d5bf4e46538abb4e(var_8af4bb0185feb88));
  quest = zm_quest::get_quest(var_f99034f0c8339ef6);
  quest.var_afb5cbe7d5f3c552 = interact.item;
  level callback::add(#"player_item_pickup", &function_9a8e22688a7c3c11, interact.item.info);
  level utility::flag_set("totes_plop_hop" + var_8af4bb0185feb88);
}

function private function_6cf434b4e09fccb7(var_8af4bb0185feb88) {
  level utility::flag_wait("power_on");

  foreach(var_64dd719d8f30b958 in level.var_790317d5e6e353b3.var_f0218d7a43516520) {
    if(var_64dd719d8f30b958.var_f0b5da46a7827255.script_noteworthy == string(var_8af4bb0185feb88)) {
      return var_64dd719d8f30b958.interact;
    }
  }
}

function private function_fe6826988996a124() {
  var_7d26e81185cb8603 = level zm_quest::function_73720cdf21c3cfd7(#"hash_a9ed33fe4d2ef275", #"hash_884d9ea53f95e07e");
  var_f8ef14e83514dbb8 = getentitylessscriptablearray("scriptable_zm_sat_scarab_temple_brick", #classname);

  foreach(Brick in var_f8ef14e83514dbb8) {
    if(var_7d26e81185cb8603 == int(Brick.script_noteworthy)) {
      var_c5fb7b9c0ca383b7 = utility::getStruct(Brick.target);
      level thread function_a350eb6d416006fe(Brick, var_c5fb7b9c0ca383b7);
      break;
    }
  }
}

function private function_63826785a58597e0() {
  level utility::flag_wait("power_on");
  var_f8ef14e83514dbb8 = getentitylessscriptablearray("scriptable_zm_sat_scarab_temple_brick", #classname);
  var_7d26e81185cb8603 = level zm_quest::function_73720cdf21c3cfd7(#"hash_a9ed33fe4d2ef275", #"hash_884d9ea53f95e07e");
  var_36d5136075ec03d0 = level zm_quest::function_73720cdf21c3cfd7(#"hash_a9ed33fe4d2ef275", #"drop_shield");

  foreach(Brick in var_f8ef14e83514dbb8) {
    var_72cc29b27afaffae = Brick.script_noteworthy;

    if(var_36d5136075ec03d0 && var_36d5136075ec03d0 == int(var_72cc29b27afaffae)) {
      Brick setscriptablepartstate("base", "off" + var_72cc29b27afaffae);
    } else {
      Brick setscriptablepartstate("base", "on" + var_72cc29b27afaffae);
    }

    if(isDefined(var_7d26e81185cb8603) && int(var_72cc29b27afaffae) == var_7d26e81185cb8603) {
      level.var_26112dbbdc1ccb65.var_6682e1dfff7abc53 = Brick;
    }
  }

  if(!isDefined(level.var_26112dbbdc1ccb65.var_6682e1dfff7abc53)) {
    level.var_26112dbbdc1ccb65.var_6682e1dfff7abc53 = utility::array_random(var_f8ef14e83514dbb8);
  }

  level.var_26112dbbdc1ccb65.var_6682e1dfff7abc53.var_b590d0da09e22a56 = 1;
  level thread zm_quest::start_quest(#"hash_a9ed33fe4d2ef275");

  if(level.var_26112dbbdc1ccb65.var_6682e1dfff7abc53.script_noteworthy) {
    level zm_quest::function_4eefe6de31f5ddab(#"hash_a9ed33fe4d2ef275", #"hash_884d9ea53f95e07e", int(level.var_26112dbbdc1ccb65.var_6682e1dfff7abc53.script_noteworthy));
  }

  level.var_26112dbbdc1ccb65.var_b7ecbe1c2d61dce3 = [%"itemspawnentry:zm_sat_item_revive_self_revive", %"hash_3bfa0943ea32e6f8", %"hash_4842906b8eabe740"];
  level callback::add("shatterblast_explosion", &function_4b9e25867fd1ae5a);
  level.var_26112dbbdc1ccb65.var_1fe8741dcf8d8f33 = getentitylessscriptablearray(level.var_26112dbbdc1ccb65.var_6682e1dfff7abc53.target, #targetname, level.var_26112dbbdc1ccb65.var_6682e1dfff7abc53.origin, 64)[0];
  level.var_26112dbbdc1ccb65.var_1fe8741dcf8d8f33 setscriptablepartstate("base", "on");
  level utility::flag_set("dr_scr_hm_hn_set");
}

function private function_4b9e25867fd1ae5a(params) {
  var_f8ef14e83514dbb8 = getentitylessscriptablearray("scriptable_zm_sat_scarab_temple_brick", #classname, params.origin, params.radius);

  foreach(Brick in var_f8ef14e83514dbb8) {
    str_state = Brick getscriptablepartstate("base");

    if(issubstr(str_state, "off")) {
      continue;
    }

    var_c5fb7b9c0ca383b7 = utility::getStruct(Brick.target);

    if(Brick.var_b590d0da09e22a56) {
      function_a350eb6d416006fe(Brick, var_c5fb7b9c0ca383b7);
    } else {
      v_spawn = Brick.origin + anglesToForward(Brick.angles) * -14 + anglestoup(Brick.angles) * -15;
      var_37d40c3faff67e94 = utility::array_random(level.var_26112dbbdc1ccb65.var_b7ecbe1c2d61dce3);

      if(var_37d40c3faff67e94) {
        if(var_37d40c3faff67e94 == % "itemspawnentry:zm_sat_item_revive_self_revive") {
          n_offset = 4;
        }

        v_spawn += (0, 0, n_offset ?? 0);
        spawnoptions = common_item::function_bc5ff2958b71a708(v_spawn, Brick.angles);
        spawnoptions.dropradiusscale = 0;
        spawnoptions.var_fd47e835523b473f = 1;
        level.var_26112dbbdc1ccb65.var_b7ecbe1c2d61dce3 = arrayremove(level.var_26112dbbdc1ccb65.var_b7ecbe1c2d61dce3, var_37d40c3faff67e94);
        common_item::function_61c2c0251e742ffd(var_37d40c3faff67e94, 1, spawnoptions);
      }
    }

    Brick setscriptablepartstate("base", "off" + Brick.script_noteworthy);
  }
}

function private function_a350eb6d416006fe(Brick, var_c5fb7b9c0ca383b7) {
  Brick.var_b590d0da09e22a56 = undefined;
  spawnoptions = common_item::function_bc5ff2958b71a708(var_c5fb7b9c0ca383b7.origin, var_c5fb7b9c0ca383b7.angles);
  spawnoptions.dropradiusscale = 0;
  spawnoptions.critical = 1;
  spawnoptions.var_fd47e835523b473f = 1;
  item = common_item::function_61c2c0251e742ffd(%"hash_1c79de031eae8055", 1, spawnoptions);
  item.info = {
    #flag: "totes_check_check" + 3, #var_8af4bb0185feb88: 3, #item: item
  };
  quest = zm_quest::get_quest(#"hash_a9ed33fe4d2ef275");
  quest.var_afb5cbe7d5f3c552 = item;
  level utility::flag_set("totes_totes_dropped" + 3);
  level zm_quest::function_4eefe6de31f5ddab(#"hash_a9ed33fe4d2ef275", #"totem", 0);
  level zm_quest::function_4eefe6de31f5ddab(#"hash_a9ed33fe4d2ef275", #"drop_shield", int(Brick.script_noteworthy));

  if(level.var_26112dbbdc1ccb65.var_a1b2e808da2bc982 == 3) {
    level thread function_6c8683f5decc16a5(quest, 3);
  }

  level callback::add(#"player_item_pickup", &function_9a8e22688a7c3c11, item.info);
  level utility::flag_wait("dr_scr_hm_hn_set");
  level.var_26112dbbdc1ccb65.var_1fe8741dcf8d8f33 setscriptablepartstate("base", "off");
}

function private function_295e89e0763ad8fb(params, info) {
  if(level utility::flag("totes_check_check" + 4) || level utility::flag("totes_totes_dropped" + 4)) {
    return;
  }

  if(!info.quest) {
    return;
  }

  if(!isDefined(info.quest.var_5af2cbc69e285173)) {
    info.quest.var_5af2cbc69e285173 = 0;
  }

  info.quest.var_5af2cbc69e285173++;
  var_2d796f3828b3ab7e = zm_quest::function_b0a5181ebe7bb905() ? 8 : 16;

  if(info.quest.var_5af2cbc69e285173 >= var_2d796f3828b3ab7e) {
    info.quest.var_5af2cbc69e285173 = 0;
    level thread function_f02b9b7025089121(params.var_1057042939a83249.origin, info.quest);
  } else if(level.var_26112dbbdc1ccb65.var_a1b2e808da2bc982 == 4) {
    info.quest.var_eeb9ebc1ddc515ce = params.var_1057042939a83249;
    level thread function_6c8683f5decc16a5(info.quest, 4, info.quest.var_5af2cbc69e285173);
  }

  level thread zm_quest::start_quest(#"hash_f6b10d1f1c4575a");
  zm_quest::function_4eefe6de31f5ddab(#"hash_f6b10d1f1c4575a", #"hash_35441c1a2ed411f5", info.quest.var_5af2cbc69e285173);
}

function private function_f02b9b7025089121(v_spawn, quest) {
  spawnoptions = common_item::function_65c7b093a7001815(v_spawn);
  spawnoptions.critical = 1;
  item = common_item::function_61c2c0251e742ffd(%"hash_1c79d7031eae7470", 1, spawnoptions);
  item.info = {
    #flag: "totes_check_check" + 4, #var_8af4bb0185feb88: 4, #item: item
  };
  quest.var_afb5cbe7d5f3c552 = item;
  level utility::flag_set("totes_totes_dropped" + 4);
  level thread zm_quest::start_quest(#"hash_f6b10d1f1c4575a");
  level zm_quest::function_4eefe6de31f5ddab(#"hash_f6b10d1f1c4575a", #"totem", 0);

  if(level.var_26112dbbdc1ccb65.var_a1b2e808da2bc982 == 4) {
    level thread function_6c8683f5decc16a5(quest, 4);
  }

  level callback::add(#"player_item_pickup", &function_9a8e22688a7c3c11, item.info);
  item waittill(#"death");
  waitframe();

  if(!level utility::flag("totes_check_check" + 4)) {
    quest.var_5af2cbc69e285173 = 7;
    level utility::flag_clear("totes_totes_dropped" + 4);
    level thread function_6c8683f5decc16a5(quest, 4, quest.var_5af2cbc69e285173);
  }
}

function private function_95da2abdd2491f97(params, info) {
  if(level utility::flag("totes_check_check" + 1)) {
    return;
  }

  if(level utility::flag("sst_deto_check" + 1)) {
    level callback::remove("shadowvortex_zombiedropped", &function_95da2abdd2491f97, info);
    return;
  }

  if(!info.quest) {
    return;
  }

  if(!isPlayer(params.player)) {
    return;
  }

  if(params.var_cbfa9122d492f18f) {
    if(!isDefined(info.quest.var_e7f54d9d0f760cbc)) {
      info.quest.var_e7f54d9d0f760cbc = 0;
    }

    info.quest.var_e7f54d9d0f760cbc++;

    if(!isDefined(info.quest.var_afb5cbe7d5f3c552) && (info.quest.var_e7f54d9d0f760cbc >= 8 || (level utility::flag("ny_first_t_drop") || zm_quest::function_b0a5181ebe7bb905()) && info.quest.var_e7f54d9d0f760cbc >= 4)) {
      info.quest.var_e7f54d9d0f760cbc = 0;
      level thread function_d2ba58f06bab01f5(params.agent, params.player, info.quest);
    } else if(!level utility::flag("totes_totes_dropped" + 1)) {
      level thread function_6c8683f5decc16a5(info.quest, 1, info.quest.var_e7f54d9d0f760cbc);
    }

    level thread zm_quest::start_quest(#"hash_2d753cdc71ad3528");
    zm_quest::function_4eefe6de31f5ddab(#"hash_2d753cdc71ad3528", #"hash_4cff1acad5c1b388", info.quest.var_e7f54d9d0f760cbc);
  }
}

function private function_d2ba58f06bab01f5(ent, player, quest) {
  spawnoptions = common_item::function_b5f9898fe07a29f9(ent);
  spawnoptions.critical = 1;
  item = common_item::function_61c2c0251e742ffd(%"hash_1c79dc031eae7cef", 1, spawnoptions);
  item.info = {
    #flag: "totes_check_check" + 1, #var_8af4bb0185feb88: 1, #item: item
  };
  quest.var_afb5cbe7d5f3c552 = item;
  level utility::flag_set("ny_first_t_drop");
  level utility::flag_set("totes_totes_dropped" + 1);
  level thread zm_quest::start_quest(#"hash_2d753cdc71ad3528");
  level zm_quest::function_4eefe6de31f5ddab(#"hash_2d753cdc71ad3528", #"totem", 0);
  player playsoundtoplayer("evt_ee_complete_success_stinger", player);

  if(level.var_26112dbbdc1ccb65.var_a1b2e808da2bc982 == 1) {
    level thread function_6c8683f5decc16a5(quest, 1);
  }

  level callback::add(#"player_item_pickup", &function_9a8e22688a7c3c11, item.info);
  item waittill(#"death");
  waitframe();

  if(!level utility::flag("totes_check_check" + 1)) {
    level utility::flag_clear("totes_totes_dropped" + 1);
    level thread function_6c8683f5decc16a5(quest, 1);
  }
}

function private function_7541b6d6e5191107(params) {
  if(level utility::flag("totes_check_check" + 2)) {
    return;
  }

  if(level utility::flag("totes_totes_dropped" + 2)) {
    return;
  }

  a_spawns = utility::getStructArray("zm_sat_scarab_isl_rain_drip_fx");
  var_7eb9853cf8ee3a5c = level zm_quest::function_73720cdf21c3cfd7(#"hash_8f67bf8336da87a4", #"hash_884d9ea53f95e07e");

  if(isDefined(var_7eb9853cf8ee3a5c)) {
    foreach(spawn in a_spawns) {
      if(int(spawn.script_noteworthy) == var_7eb9853cf8ee3a5c) {
        s_spawn = spawn;
        break;
      }
    }
  }

  if(!isDefined(s_spawn)) {
    s_spawn = utility::array_random(a_spawns);
  }

  spawnoptions = common_item::function_bc5ff2958b71a708(s_spawn.origin, s_spawn.angles);
  spawnoptions.var_fd47e835523b473f = 1;
  spawnoptions.dropradiusscale = 0;
  spawnoptions.critical = 1;

  if(zm_quest::function_b0a5181ebe7bb905()) {
    str_bundle = % "hash_1c79dd031eae7ea2";
  } else {
    str_bundle = % "hash_3fc3ad2b4a9d1782";
  }

  item = common_item::function_61c2c0251e742ffd(str_bundle, 1, spawnoptions);
  item.info = {
    #flag: "totes_check_check" + 2, #var_8af4bb0185feb88: 2, #item: item
  };

  if(zm_quest::function_b0a5181ebe7bb905()) {
    item setscriptablepartstate("zmloot_quest_scarab_mq_totem_2", "visible");
  } else {
    item setscriptablepartstate("zmloot_quest_scarab_mq_totem_2_no_loot_card", "visible_no_outline");
  }

  quest = zm_quest::get_quest(#"hash_8f67bf8336da87a4");
  quest.var_afb5cbe7d5f3c552 = item;
  level callback::add(#"player_item_pickup", &function_9a8e22688a7c3c11, item.info);
  level utility::flag_set("totes_totes_dropped" + 2);
  level thread zm_quest::start_quest(#"hash_8f67bf8336da87a4");
  level zm_quest::function_4eefe6de31f5ddab(#"hash_8f67bf8336da87a4", #"totem", 0);
  level zm_quest::function_4eefe6de31f5ddab(#"hash_8f67bf8336da87a4", #"hash_884d9ea53f95e07e", int(s_spawn.script_noteworthy));

  if(level.var_26112dbbdc1ccb65.var_a1b2e808da2bc982 == 2) {
    level thread function_6c8683f5decc16a5(quest, 2);
  }

  do {
    level waittill(#"on_round_end");
  }
  while(level utility::flag("call_the_rain"));

  if(item) {
    level callback::remove(#"player_item_pickup", &function_9a8e22688a7c3c11, item.info);
    item freescriptable();
    level utility::flag_clear("totes_totes_dropped" + 2);
    level zm_quest::function_6265be8d0549e1b1(#"hash_8f67bf8336da87a4", #"hash_884d9ea53f95e07e");

    if(!level utility::flag("totes_check_check" + 2) && !level utility::flag("totes_plop_hop" + 2)) {
      level thread function_6c8683f5decc16a5(quest, 2);
    }
  }
}

function private function_9a8e22688a7c3c11(params, info) {
  if(params.item == info.item || info == params.item.info) {
    level utility::flag_set(info.flag);
    level callback::remove(#"player_item_pickup", &function_9a8e22688a7c3c11, info);

    if(info.interact) {
      info.interact setscriptablepartstate("usable", "usable");
      level utility::flag_clear("totes_plop_hop" + info.var_8af4bb0185feb88);
    }

    var_8af4bb0185feb88 = int(info.var_8af4bb0185feb88);

    if(level.var_26112dbbdc1ccb65.var_a1b2e808da2bc982 == var_8af4bb0185feb88) {
      level thread function_6c8683f5decc16a5(undefined, var_8af4bb0185feb88);
    }

    if(params.itembundle.scriptable == % "zmloot_quest_scarab_mq_totem_2" || params.itembundle.scriptable == % "zmloot_quest_scarab_mq_totem_2_no_loot_card") {
      level utility::flag_clear("totes_totes_dropped" + 2);
    }

    if(!level utility::flag("mq_item_pickup_music" + info.var_8af4bb0185feb88)) {
      level utility::flag_set("mq_item_pickup_music" + info.var_8af4bb0185feb88);

      if(var_8af4bb0185feb88 == 1) {
        level musicbank_utility::function_5aca66c390aa347d(self, hashcat(#"hash_d7926c71308f79e5", function_d5bf4e46538abb4e(var_8af4bb0185feb88)));
      } else if(var_8af4bb0185feb88 == 3) {
        level namespace_3a4065374e79757b::function_446e6e39d7feeb7c(["zone_ne_temple_sideroom"], hashcat(#"hash_d7926c71308f79e5", function_d5bf4e46538abb4e(var_8af4bb0185feb88)));
      } else {
        level namespace_3a4065374e79757b::function_446e6e39d7feeb7c(function_f309ffa5103a9d1e(var_8af4bb0185feb88), hashcat(#"hash_d7926c71308f79e5", function_d5bf4e46538abb4e(var_8af4bb0185feb88)));
      }
    }

    var_f99034f0c8339ef6 = hashcat(#"hash_5267022c69306b07", function_d5bf4e46538abb4e(info.var_8af4bb0185feb88));
    level thread zm_quest::start_quest(var_f99034f0c8339ef6);
    level zm_quest::function_4eefe6de31f5ddab(var_f99034f0c8339ef6, #"totem", 1);
    level zm_quest::function_98432f89334662d5(#"totems", 1);
    level zm_quest::function_55fa563df88a2834(#"totems", hashcat(#"hash_34d854f633dfd81b", info.var_8af4bb0185feb88), 1, self);
    level zm_quest::function_b57dfe9625966b0b(#"totems", 0, hashcat(#"hash_34d854f633dfd81b", info.var_8af4bb0185feb88), 1, 1);
    level zm_quest::function_44fe3dcaa8005357();
    b_success = namespace_b3e3db2c7e23bdfe::function_7038fcc5de4df138(hashcat(#"hash_1d7599f9a33b0057", info.var_8af4bb0185feb88), "pup_tot_vo" + info.var_8af4bb0185feb88, [self], 0.5, 0);

    if(b_success && isalive(self)) {
      var_892e986fee0a054c = self getplayerclientnum();
      level thread namespace_b3e3db2c7e23bdfe::function_f6d966d009619667(#"hash_1d7599f9a33b0057", "pup_tot_bant" + var_892e986fee0a054c, [self], undefined, 0.5);
    }
  }
}

function private function_a1aff6d142ffed54() {
  level utility::flag_wait("power_on");

  foreach(var_64dd719d8f30b958 in level.var_790317d5e6e353b3.var_f0218d7a43516520) {
    level.var_26112dbbdc1ccb65.var_6ed70c4165a62837[int(var_64dd719d8f30b958.var_f0b5da46a7827255.script_noteworthy)] = var_64dd719d8f30b958.origin + (0, 0, 48);
    level thread function_fe73b751389c0e96(var_64dd719d8f30b958);
  }

  level utility::flag_set("totem_braziers_set");
}

function private function_28e786fb953a8884(b_skipped, var_9aa8051c29247bff) {
  level utility::flag_wait("sst_deto_check" + self.quest.var_8af4bb0185feb88);
}

function private function_fe73b751389c0e96(var_64dd719d8f30b958) {
  var_8af4bb0185feb88 = var_64dd719d8f30b958.var_f0b5da46a7827255.script_noteworthy;
  var_64dd719d8f30b958.var_436fc13baa7377d8 = 1;
  var_64dd719d8f30b958.var_18d4007b123c953a = 1;
  var_64dd719d8f30b958 setscriptablepartstate("health", "damage_detect");
  var_64dd719d8f30b958 namespace_d50fa30cd4ed0709::function_616a001ab0405289(&function_fa192bf13016a3a1, 1);
  level utility::flag_wait("totes_check_check" + var_8af4bb0185feb88);
  var_64dd719d8f30b958.interact setscriptablepartstate("usable", "usable");
  var_64dd719d8f30b958.interact utility::ent_flag_set("enabled_for_totem");
  level utility::registersharedfunc(#"quest", #"hash_cd5baec2a82d6549", &function_837967d38327e76c, 1);
}

function private function_837967d38327e76c(player, interact) {
  var_8af4bb0185feb88 = interact.var_8af4bb0185feb88;

  if(!level utility::flag("totes_check_check" + var_8af4bb0185feb88)) {
    return false;
  }

  if(level utility::flag("totes_plop_hop" + var_8af4bb0185feb88)) {
    return false;
  }

  if(interact.item) {
    return false;
  }

  if(interact.var_87f8c6598b0699af utility::ent_flag("is_lit")) {
    return false;
  }

  level utility::flag_clear("totes_check_check" + var_8af4bb0185feb88);
  level zm_quest::function_b57dfe9625966b0b(#"totems", 0, hashcat(#"hash_34d854f633dfd81b", var_8af4bb0185feb88), 0, 1);
  var_f99034f0c8339ef6 = hashcat(#"hash_5267022c69306b07", function_d5bf4e46538abb4e(var_8af4bb0185feb88));
  level thread zm_quest::start_quest(var_f99034f0c8339ef6);
  level zm_quest::function_4eefe6de31f5ddab(var_f99034f0c8339ef6, #"totem", 2);
  interact.item = function_51727b165ef51ccd(var_8af4bb0185feb88);
  interact.item.info = {
    #interact: interact, #flag: "totes_check_check" + var_8af4bb0185feb88, #var_8af4bb0185feb88: var_8af4bb0185feb88, #item: interact.item
  };
  level callback::add(#"player_item_pickup", &function_9a8e22688a7c3c11, interact.item.info);
  level utility::flag_set("totes_plop_hop" + var_8af4bb0185feb88);
  level thread function_6c8683f5decc16a5(undefined, int(var_8af4bb0185feb88));
  return true;
}

function private function_51727b165ef51ccd(var_8af4bb0185feb88) {
  s_spawn = utility::getStruct("brazier_tot_drop" + var_8af4bb0185feb88);
  spawnoptions = common_item::function_bc5ff2958b71a708(s_spawn.origin, s_spawn.angles);
  spawnoptions.critical = 1;
  spawnoptions.dropradiusscale = 0;
  spawnoptions.var_fd47e835523b473f = 1;
  spawnoptions.var_9161cf0784b6951d = 1;
  var_b603a7fc89cd1871 = hashcat(%"hash_22f46ea7bb3721e4", var_8af4bb0185feb88);
  return common_item::function_61c2c0251e742ffd(var_b603a7fc89cd1871, 1, spawnoptions);
}

function private function_fa192bf13016a3a1(params) {
  if(!self.interact.item) {
    return -1;
  }

  if(utility::ent_flag("is_lit")) {
    return -1;
  }

  if(self.interact.item && isPlayer(params.eattacker) && params.einflictor.equipinfo.var_536abf4c39ed58fc) {
    if(!level utility::flag("temple_channeling_" + self.interact.var_8af4bb0185feb88) || !params.einflictor.equipinfo.var_997d4b6005a845d1) {
      level thread namespace_b3e3db2c7e23bdfe::function_7038fcc5de4df138("twins_fail" + randomintrange(1, 4), "tw_to_dest_nop_vo", [params.eattacker], 1);
    }
  }

  if(!level utility::flag("temple_channeling_" + self.interact.var_8af4bb0185feb88)) {
    return -1;
  }

  if(isPlayer(params.eattacker) && params.einflictor.equipinfo.var_536abf4c39ed58fc) {
    params.einflictor.equipinfo.var_8734182cd0379cd7 = 1;

    if(params.einflictor.equipinfo.var_997d4b6005a845d1) {
      utility::ent_flag_set("has_cosmic_power");

      if(self.interact.item) {
        thread function_b8a696d716d162ed();
      }

      thread function_983330d5416ead8c(self.interact.var_8af4bb0185feb88);
    }

    level utility::delaythread(0.05, &function_24b3d440708b288, params.einflictor.equipinfo);
  }

  return -1;
}

function private function_24b3d440708b288(equipinfo) {
  if(equipinfo) {
    equipinfo.var_8734182cd0379cd7 = 0;
  }
}

function private function_983330d5416ead8c(var_8af4bb0185feb88) {
  self notify(#"hash_e59b730fd1c65ffb");
  self endon(#"hash_e59b730fd1c65ffb");
  namespace_1eb5f9e2f2c67288::function_760e6888e3e99e1d(1);
  utility::function_7c10ea82c1e305b8("usable", "usable");
  level utility::flag_waitopen("temple_channeling_" + var_8af4bb0185feb88);
  thread namespace_1eb5f9e2f2c67288::function_760e6888e3e99e1d(0);
  level utility::flag_wait("sst_deto_check" + var_8af4bb0185feb88);
  utility::function_adae3a467e19ce3("is_lit");
  utility::function_7c10ea82c1e305b8("usable", "off");
}

function private function_b8a696d716d162ed() {
  self.interact.item function_7653c765b6c7b815();
  wait 3.5;
  playsoundatpos(self.origin + (0, 0, 30), "evt_scarab_mq_important_item_cleansed");
  level namespace_3a4065374e79757b::function_446e6e39d7feeb7c(function_f309ffa5103a9d1e(int(self.interact.var_8af4bb0185feb88)), hashcat(#"hash_b477f49864b6996b", function_d5bf4e46538abb4e(int(self.interact.var_8af4bb0185feb88))));
  level utility::flag_set("sst_deto_check" + self.interact.var_8af4bb0185feb88);
  level callback::remove(#"player_item_pickup", &function_9a8e22688a7c3c11, self.interact.item.info);
  self.interact.item freescriptable();
  self.interact utility::ent_flag_clear("enabled_for_totem");
  level zm_quest::function_b57dfe9625966b0b(#"totems", 0, hashcat(#"hash_34d854f633dfd81b", self.interact.var_8af4bb0185feb88), 1, 0);
  level thread namespace_b3e3db2c7e23bdfe::function_7038fcc5de4df138(hashcat(#"hash_669d42c1bd0d45b7", self.interact.var_8af4bb0185feb88), "des_tot_vo" + self.interact.var_8af4bb0185feb88, undefined, 0.5, 0);
}

function private function_b62cc1f3fac55f47() {
  level waittill(#"on_round_end");
  level.var_26112dbbdc1ccb65.var_6682e1dfff7abc53.var_b590d0da09e22a56 = 1;
  function_4b9e25867fd1ae5a({
    #radius: 8, #origin: level.var_26112dbbdc1ccb65.var_6682e1dfff7abc53.origin
  });
}

function private function_b9c079ca17dd6f0d(b_skipped, var_9aa8051c29247bff) {
  level utility::flag_set("sst_deto_check" + self.quest.var_8af4bb0185feb88);
  var_f99034f0c8339ef6 = hashcat(#"hash_5267022c69306b07", function_d5bf4e46538abb4e(self.quest.var_8af4bb0185feb88));
  level zm_quest::function_6265be8d0549e1b1(var_f99034f0c8339ef6, #"totem");
  zm_quest::function_4eefe6de31f5ddab(var_f99034f0c8339ef6, #"hash_9e8ab98e1b6a808c", 1);
  level thread function_ba826c5ce59b4896(level.var_26112dbbdc1ccb65.var_6ed70c4165a62837[self.quest.var_8af4bb0185feb88], self.quest.var_8af4bb0185feb88);
}

function private function_18a213fb910069c3(b_skipped, var_9aa8051c29247bff) {
  level utility::flag_wait("sst_brch_check" + self.quest.var_8af4bb0185feb88);
}

function private function_ba826c5ce59b4896(v_origin, var_3d29cdc808b7444f) {
  level utility::flag_wait("totem_braziers_set");

  if(!isDefined(v_origin)) {
    v_origin = level.var_26112dbbdc1ccb65.var_6ed70c4165a62837[var_3d29cdc808b7444f];
  }

  e_fx = function_329e33697847fc8b(v_origin, var_3d29cdc808b7444f);
  e_fx bobbing((1, 0, 0), 3, 2);
  wait 0.5;

  if(level utility::flag("sst_brch_check" + var_3d29cdc808b7444f)) {
    function_94fb3624fa5b9972(e_fx);
    level thread function_6c8683f5decc16a5(undefined, var_3d29cdc808b7444f);
    return;
  }

  var_b0f36d0f42f00561 = 0;
  var_6ee19b04cf94c0bf = 0;
  var_baac5a5051357f64 = 200;

  do {
    a_ai = getaiarrayinradius(v_origin, var_baac5a5051357f64, level.var_ece703e3d116381c);
    a_ai = utility::get_array_of_closest(v_origin, a_ai);

    foreach(ai in a_ai) {
      if(!ai.var_26c0e7ecbfd56e77 && !ai.var_51fd73c7ce409d74 && !ai.var_65de3f7c461c1611 && (ai.var_75df36ef28a0d2cc ? ai.var_9686e1897a9ce028 : 1) && !ai.var_66f3cbed3259b86f && isalive(ai) && issubstr(ai.subclass, "zombie_base") && ai getscriptablehaspart("scarab_curse")) {
        if(sighttracepassed(v_origin, ai getcentroid(), 0, ai)) {
          var_4765e06f51aa609 = ai;
          var_4765e06f51aa609.var_51fd73c7ce409d74 = 1;
          break;
        }
      }
    }

    if(!var_4765e06f51aa609 || !isalive(var_4765e06f51aa609)) {
      wait 1;
      var_b0f36d0f42f00561++;

      if(var_b0f36d0f42f00561 > 10) {
        if(var_6ee19b04cf94c0bf < 4) {
          var_baac5a5051357f64 *= 1.25;
          var_b0f36d0f42f00561 = 0;
          var_6ee19b04cf94c0bf++;
        } else {
          iprintln("<dev string:x24>");

          function_94fb3624fa5b9972(e_fx);
          level thread function_ba826c5ce59b4896(level.var_26112dbbdc1ccb65.var_6ed70c4165a62837[var_3d29cdc808b7444f], var_3d29cdc808b7444f);
          return;
        }
      }

      continue;
    }

    var_b0f36d0f42f00561 = 0;

    do {
      v_move = var_4765e06f51aa609 getcentroid();
      n_time = max(0.11, distance(v_move, e_fx.origin) / 256);
      e_fx moveTo(v_move, n_time, 0.1);
      wait n_time * 0.5;
    }
    while(isalive(var_4765e06f51aa609) && distancesquared(v_move, e_fx.origin) > 1024);
  }
  while(!var_4765e06f51aa609 || !isalive(var_4765e06f51aa609) || !var_4765e06f51aa609 getscriptablehaspart("scarab_curse"));

  assert(isalive(var_4765e06f51aa609));
  var_4765e06f51aa609.var_26c0e7ecbfd56e77 = var_3d29cdc808b7444f;
  var_4765e06f51aa609.var_772c1d46c61305f8 = 1;
  var_4765e06f51aa609.ignore_enemy_count = 1;
  var_4765e06f51aa609.var_15598d8e493afe88 = 1;
  var_4765e06f51aa609.var_825b17c932865df = 1;
  var_4765e06f51aa609 val::set("scarab_curse", "ignore_cleanup", 1);
  var_4765e06f51aa609 utility::callsharedfunc(#"w_mod", #"hash_7e27e1ea99105179", "cursed_ai");
  var_4765e06f51aa609 callback::add("on_zombie_ai_killed", &function_560e63759bce741c);
  var_4765e06f51aa609 setscriptablepartstate("scarab_curse", "curse" + var_3d29cdc808b7444f);
  level.var_26112dbbdc1ccb65.var_5b9b05b7c51f4c0d[var_3d29cdc808b7444f] = var_4765e06f51aa609;
  level thread function_6c8683f5decc16a5(undefined, var_3d29cdc808b7444f);
  function_94fb3624fa5b9972(e_fx);
}

function private function_329e33697847fc8b(v_origin, var_3d29cdc808b7444f) {
  e_fx = utility::spawn_model("tag_origin", v_origin, (-90, 0, 0));
  e_fx.var_4d0c0ea7759bf970 = spawnscriptable(%"hash_3af02d20e7f2b8b0", v_origin, (0, 0, 0));
  e_fx.var_4d0c0ea7759bf970 setscriptablepartstate("vfx", "curse" + var_3d29cdc808b7444f);
  e_fx.var_4d0c0ea7759bf970 scriptablesetparententity(e_fx, (0, 0, 0), (0, 0, 0));
  level.var_26112dbbdc1ccb65.var_5b9b05b7c51f4c0d[var_3d29cdc808b7444f] = e_fx;
  level thread function_6c8683f5decc16a5(undefined, var_3d29cdc808b7444f);
  return e_fx;
}

function private function_94fb3624fa5b9972(e_fx) {
  e_fx.var_4d0c0ea7759bf970 setscriptablepartstate("vfx", "off");
  playworldsound(e_fx.origin, #"hash_6940b3cc0ae0017e");
  wait 1;
  e_fx.var_4d0c0ea7759bf970 freescriptable();
  e_fx delete();
}

function private function_560e63759bce741c(params) {
  self setscriptablepartstate("scarab_curse", "off");
  playworldsound(self.origin + (0, 0, 50), #"hash_6940b3cc0ae0017e");
  var_ae25def2d6d1df69 = self.var_26c0e7ecbfd56e77;

  if(params.einflictor.var_e7c57daaf2fdcd74 && self.var_9387a792d7b6e180) {
    if(function_349aeefecfdc687f(self.var_9387a792d7b6e180, var_ae25def2d6d1df69)) {
      level utility::flag_set("sst_brch_check" + var_ae25def2d6d1df69);
      return;
    }
  }

  level thread function_ba826c5ce59b4896(self getcentroid(), var_ae25def2d6d1df69);
}

function private function_349aeefecfdc687f(var_9387a792d7b6e180, var_ae25def2d6d1df69) {
  if(!var_9387a792d7b6e180) {
    return false;
  }

  if(issubstr(var_9387a792d7b6e180, "right_a") && var_ae25def2d6d1df69 == 1 || issubstr(var_9387a792d7b6e180, "left_a") && var_ae25def2d6d1df69 == 2 || issubstr(var_9387a792d7b6e180, "right_b") && var_ae25def2d6d1df69 == 3 || issubstr(var_9387a792d7b6e180, "left_b") && var_ae25def2d6d1df69 == 4) {
    return true;
  }

  return false;
}

function private function_dff04d37af350ef5(var_8af4bb0185feb88) {
  switch (var_8af4bb0185feb88) {
    case 1:
      return "right_a";
    case 2:
      return "left_a";
    case 3:
      return "right_b";
    case 4:
      return "left_b";
    default:
      break;
  }
}

function private function_213c0ae839d2280b(var_8af4bb0185feb88) {
  if(isDefined(level.var_c9baedcff921facc)) {
    foreach(var_f5d93163bb80f7b in level.var_c9baedcff921facc) {
      if(var_8af4bb0185feb88 == 4 && var_f5d93163bb80f7b.script_label == "_b") {
        var_f5d93163bb80f7b.var_8b17ee2294ae2a72 utility::function_7c10ea82c1e305b8("shackle_dissolve_4", "dissolve");
        var_f5d93163bb80f7b.var_8cb293bbcf96b67[0].interact notify(#"hash_c7730900e2b6214");
        continue;
      }

      if(var_8af4bb0185feb88 == 3 && var_f5d93163bb80f7b.script_label == "_b") {
        var_f5d93163bb80f7b.var_8b17ee2294ae2a72 utility::function_7c10ea82c1e305b8("shackle_dissolve_3", "dissolve");
        var_f5d93163bb80f7b.var_8cb293bbcf96b67[0].interact notify(#"hash_c7730900e2b6214");
        continue;
      }

      if(var_8af4bb0185feb88 == 2 && var_f5d93163bb80f7b.script_label == "_a") {
        var_f5d93163bb80f7b.var_8b17ee2294ae2a72 utility::function_7c10ea82c1e305b8("shackle_dissolve_2", "dissolve");
        var_f5d93163bb80f7b.var_8cb293bbcf96b67[0].interact notify(#"hash_c7730900e2b6214");
        continue;
      }

      if(var_8af4bb0185feb88 == 1 && var_f5d93163bb80f7b.script_label == "_a") {
        var_f5d93163bb80f7b.var_8b17ee2294ae2a72 utility::function_7c10ea82c1e305b8("shackle_dissolve_1", "dissolve");
        var_f5d93163bb80f7b.var_8cb293bbcf96b67[0].interact notify(#"hash_c7730900e2b6214");
      }
    }
  }
}

function function_c6ae78e247cbfeca() {
  b_success = namespace_b3e3db2c7e23bdfe::function_7038fcc5de4df138(hashcat(#"hash_6c097c3922feb9a8", self.quest.var_8af4bb0185feb88), "tit_fre_vo" + self.quest.var_8af4bb0185feb88, undefined, 1.5, 0);
  var_466a89b1300a34c9 = utility::flag("sst_brch_check" + 2) && utility::flag("sst_brch_check" + 3) && utility::flag("sst_brch_check" + 4) && utility::flag("sst_brch_check" + 1);

  if(b_success && var_466a89b1300a34c9) {
    zm_quest::function_d5ef98341fd6a057([#"hash_4fbec6a13133e73c"]);
    level.var_7315ae0dd159a3d6 = 1;
  }
}

function private function_e0940c0b0e3c8a76(b_skipped, var_9aa8051c29247bff) {
  level utility::flag_set("sst_brch_check" + self.quest.var_8af4bb0185feb88);
  level thread function_213c0ae839d2280b(self.quest.var_8af4bb0185feb88);
  level thread function_6c8683f5decc16a5(self.quest, self.quest.var_8af4bb0185feb88);

  if(!var_9aa8051c29247bff) {
    thread function_c6ae78e247cbfeca();
  }

  var_f99034f0c8339ef6 = hashcat(#"hash_5267022c69306b07", function_d5bf4e46538abb4e(self.quest.var_8af4bb0185feb88));
  zm_quest::function_4eefe6de31f5ddab(var_f99034f0c8339ef6, #"hash_5434f02943e452c7", 1);
}

function private function_cb101eb6893ff7d7(b_skipped, var_9aa8051c29247bff) {
  level thread function_6c8683f5decc16a5(self.quest, self.quest.var_8af4bb0185feb88);
  level utility::flag_wait("sst_reco_check" + self.quest.var_8af4bb0185feb88);
}

function private function_c531ca6ff62190df(var_af2c5380593e3cfa) {
  var_cf60f590e212851 = utility::getStruct("tmp_base_" + var_af2c5380593e3cfa.var_8af4bb0185feb88);
  var_4f4b09cec0cfa5b6 = spawnscriptable(%"hash_228558a28cd7abd5", var_cf60f590e212851.origin, var_cf60f590e212851.angles);
  var_4f4b09cec0cfa5b6 setscriptablepartstate("model", "on_" + var_af2c5380593e3cfa.var_8af4bb0185feb88);
  var_4f4b09cec0cfa5b6 setscriptablepartstate("ping", "on_" + var_af2c5380593e3cfa.var_8af4bb0185feb88);
  var_b3cc6827bf1dc84c = 20000 + 5000 * level.players.size;

  if(zm_quest::function_b0a5181ebe7bb905()) {
    var_b3cc6827bf1dc84c *= 0.666;
  }

  var_4f4b09cec0cfa5b6.var_8af4bb0185feb88 = var_af2c5380593e3cfa.var_8af4bb0185feb88;
  var_4f4b09cec0cfa5b6.health = var_b3cc6827bf1dc84c;
  var_4f4b09cec0cfa5b6.maxhealth = var_b3cc6827bf1dc84c;
  var_4f4b09cec0cfa5b6.var_ae7249c5d82bb562 = 1;
  var_4f4b09cec0cfa5b6.var_96eb4eec60875abc = 1;
  var_4f4b09cec0cfa5b6.var_14b016fe8b256eed = [];
  var_4f4b09cec0cfa5b6.var_f1fc8ebda88addbe = 200;
  var_4f4b09cec0cfa5b6.var_52d1141310b97f2 = 2;
  var_4f4b09cec0cfa5b6.var_98a3f148a538f09c = 10000;
  var_4f4b09cec0cfa5b6.var_92d7a886edd44579 = 0.25;
  var_4f4b09cec0cfa5b6.var_b132e4221924c798 = 0.95;
  var_709229aacf05d8ee = getscriptbundlefieldvalue(%"hash_3d414eac19598759", #"hash_b6722c0f2d54c23f");
  utility::add_fx("weyward_shadow_soul_beam", var_709229aacf05d8ee);
  var_4f4b09cec0cfa5b6 namespace_d50fa30cd4ed0709::function_616a001ab0405289(&function_c590c627f45072e5, 1);
  var_af2c5380593e3cfa.var_4f4b09cec0cfa5b6 = var_4f4b09cec0cfa5b6;
  var_cf60f590e212851.var_4f4b09cec0cfa5b6 = var_4f4b09cec0cfa5b6;
  var_4f4b09cec0cfa5b6.var_d506a97e12b6214b = utility::spawn_model("tag_origin", var_4f4b09cec0cfa5b6.origin + (0, 0, 64), var_4f4b09cec0cfa5b6.angles);
}

function private function_97ce31e581da9ba8(var_af2c5380593e3cfa, var_9aa8051c29247bff) {
  function_c531ca6ff62190df(var_af2c5380593e3cfa);
  zm_save::function_1f44a48caae2acbf();

  if(level utility::flag("sst_made_nice" + var_af2c5380593e3cfa.var_8af4bb0185feb88)) {
    return;
  }

  wait 0.2;
  var_a5c26dde2aacc3b = getentitylessscriptablearray("tmp_wall_dest" + var_af2c5380593e3cfa.var_8af4bb0185feb88, #script_noteworthy)[0];
  var_a5c26dde2aacc3b setscriptablepartstate("vfx", "destroy" + var_af2c5380593e3cfa.var_8af4bb0185feb88);
  earthquake(0.4, 2, var_a5c26dde2aacc3b.origin, 3000);
  playrumbleonposition("zm_scarab_ruins_channel", var_a5c26dde2aacc3b.origin);
  var_7070cd607705a84e = getEnt("tmp_wall_" + var_af2c5380593e3cfa.var_8af4bb0185feb88, #targetname);
  var_7070cd607705a84e hide();
  activateworldevent("we_lgt_tmp_rvl_" + var_af2c5380593e3cfa.var_8af4bb0185feb88);

  if(var_9aa8051c29247bff) {
    return;
  }

  wait 0.5;
  b_success = namespace_b3e3db2c7e23bdfe::function_7038fcc5de4df138(hashcat(#"hash_17a77f8476854730", var_af2c5380593e3cfa.var_8af4bb0185feb88), "tmp_vrv_vo" + var_af2c5380593e3cfa.var_8af4bb0185feb88);

  if(b_success) {
    var_560c3317f21f37f5 = function_4d7f96fec6a2218c(var_af2c5380593e3cfa.var_8af4bb0185feb88);

    foreach(player in level.players) {
      if(isalive(player) && player function_1fc3084d1cec7d38(var_560c3317f21f37f5)) {
        var_6e0a0279bf7ff491 = namespace_b3e3db2c7e23bdfe::function_f6d966d009619667(hashcat(#"hash_16d9b2f2a64acf3e", var_af2c5380593e3cfa.var_8af4bb0185feb88), "tmp_vrs_vo" + var_af2c5380593e3cfa.var_8af4bb0185feb88, [player]);

        if(var_6e0a0279bf7ff491) {
          break;
        }
      }
    }
  }
}

function private function_36fa69e313f34341() {
  level utility::flag_wait("mana_focus_out" + self.var_8af4bb0185feb88);
  self.var_ef8cbb72c318b7a thread function_79d6ca301dd89cbc();
}

function private function_e228bc92830ada3a(b_skipped, var_9aa8051c29247bff) {
  level utility::flag_set("sst_reco_check" + self.quest.var_8af4bb0185feb88);
  level thread function_97ce31e581da9ba8(self.quest, var_9aa8051c29247bff);
  self.quest thread function_36fa69e313f34341();
}

function private function_33a3d1acc30ad33d(b_skipped, var_9aa8051c29247bff) {
  level thread function_288af2dc25f695a1(self.quest.var_8af4bb0185feb88);
  level utility::flag_wait("sst_unfo_check" + self.quest.var_8af4bb0185feb88);
}

function private function_288af2dc25f695a1(var_8af4bb0185feb88) {
  level utility::flag_wait("begin_round_logic");

  switch (var_8af4bb0185feb88) {
    case 1:
      var_1e345f52938fe1f4 = 30;
      var_b246ad36d58567a8 = 10;
      var_ec8616effcfb8acd = &function_ef2e3738dc67ca59;
      break;
    case 2:
      var_1e345f52938fe1f4 = 15;
      var_b246ad36d58567a8 = 5;
      var_ec8616effcfb8acd = &function_14fc1cb15d9f8555;
      break;
    case 3:
      level thread function_421df0fe8e9a439c(var_8af4bb0185feb88);
      return;
    case 4:
      var_1e345f52938fe1f4 = 30;
      var_b246ad36d58567a8 = 10;
      var_ec8616effcfb8acd = &function_24a4bf23c1098a7;
      break;
  }

  var_1e345f52938fe1f4 += (level.players.size - 1) * var_b246ad36d58567a8;
  var_1e345f52938fe1f4 *= 10;
  var_560c3317f21f37f5 = function_4d7f96fec6a2218c(var_8af4bb0185feb88);

  while(!level utility::flag("sst_unfo_check" + var_8af4bb0185feb88)) {
    if(!level utility::flag("temple_channeling_" + var_8af4bb0185feb88)) {
      level utility::flag_wait("temple_channeling_" + var_8af4bb0185feb88);
    }

    var_db6699ad7aafe9aa = 0;

    while(level utility::flag("temple_channeling_" + var_8af4bb0185feb88)) {
      var_c07b8739b65f2423 = 0;

      foreach(player in level.players) {
        if(player.var_481a2b9bd748b90a || player function_1fc3084d1cec7d38(var_560c3317f21f37f5)) {
          var_c07b8739b65f2423 = 1;
          break;
        }
      }

      if(!var_c07b8739b65f2423) {
        wait 1;
        continue;
      }

      var_3471316e3ec32d4a = 0;

      foreach(player in level.players) {
        if(isalive(player) && player[[var_ec8616effcfb8acd]]()) {
          var_3471316e3ec32d4a++;
          continue;
        }

        if(player.var_481a2b9bd748b90a) {
          var_3471316e3ec32d4a += player.var_481a2b9bd748b90a * 10;
          player.var_481a2b9bd748b90a = undefined;
        }
      }

      if(!var_3471316e3ec32d4a) {
        wait 0.1;
        continue;
      }

      var_db6699ad7aafe9aa += var_3471316e3ec32d4a;
      var_22940d247257fa31 = int(var_db6699ad7aafe9aa / var_1e345f52938fe1f4 * 100);
      var_2aee665bcee5655d = function_d5bf4e46538abb4e(var_8af4bb0185feb88);
      quest = zm_quest::get_quest(hashcat(#"hash_5267022c69306b07", var_2aee665bcee5655d));
      quest.var_2bb17d5d51b95136 = var_22940d247257fa31;

      iprintln("<dev string:x38>" + var_22940d247257fa31 + "<dev string:x43>");

      function_257a1aeca8660904(var_8af4bb0185feb88, var_22940d247257fa31);
      level thread function_6c8683f5decc16a5(undefined, var_8af4bb0185feb88, var_22940d247257fa31);

      if(var_22940d247257fa31 > 99) {
        level utility::flag_set("sst_unfo_check" + var_8af4bb0185feb88);
        return;
      }

      wait 0.1;
    }
  }
}

function private function_421df0fe8e9a439c(var_8af4bb0185feb88) {
  var_1e345f52938fe1f4 = 3 + level.players.size - 1;
  level.var_26112dbbdc1ccb65.var_2a5a3c9f5980624f = 0;
  level.var_26112dbbdc1ccb65.var_f32ebe20904595f = {
    #var_8af4bb0185feb88: var_8af4bb0185feb88
  };

  while(!level utility::flag("sst_unfo_check" + var_8af4bb0185feb88)) {
    if(!level utility::flag("temple_channeling_" + var_8af4bb0185feb88)) {
      level utility::flag_wait("temple_channeling_" + var_8af4bb0185feb88);
    }

    foreach(player in level.players) {
      if(!player callback::exists(#"hash_42a07c459e05796d", &function_f2d22baa322e97f4, level.var_26112dbbdc1ccb65.var_f32ebe20904595f)) {
        player callback::add(#"hash_42a07c459e05796d", &function_f2d22baa322e97f4, level.var_26112dbbdc1ccb65.var_f32ebe20904595f);
      }
    }

    level waittill(#"hash_c4a3e6e68a82acdf");
    var_22940d247257fa31 = int(level.var_26112dbbdc1ccb65.var_2a5a3c9f5980624f / var_1e345f52938fe1f4 * 100);

    iprintln("<dev string:x38>" + var_22940d247257fa31 + "<dev string:x43>");

    function_257a1aeca8660904(var_8af4bb0185feb88, var_22940d247257fa31);
    level thread function_6c8683f5decc16a5(undefined, var_8af4bb0185feb88, var_22940d247257fa31);

    if(var_22940d247257fa31 > 99) {
      level utility::flag_set("sst_unfo_check" + var_8af4bb0185feb88);
      activateworldevent("we_sat_zm_scarab_temple" + var_8af4bb0185feb88 + "_fog1");
      activateworldevent("we_sat_zm_scarab_temple" + var_8af4bb0185feb88 + "_fog2");
      activateworldevent("we_sat_zm_scarab_temple" + var_8af4bb0185feb88 + "_fog3");
      activateworldevent("we_sat_zm_scarab_temple" + var_8af4bb0185feb88 + "_fog4");

      foreach(player in level.players) {
        player callback::remove(#"hash_42a07c459e05796d", &function_f2d22baa322e97f4, level.var_26112dbbdc1ccb65.var_f32ebe20904595f);
      }

      return;
    }
  }
}

function private function_f2d22baa322e97f4(params, info) {
  if(!level utility::flag("temple_channeling_" + info.var_8af4bb0185feb88)) {
    return;
  }

  if(!function_e0a2e2982cf25117(info.var_8af4bb0185feb88)) {
    return;
  }

  level.var_26112dbbdc1ccb65.var_2a5a3c9f5980624f += 1;
  level notify(#"hash_c4a3e6e68a82acdf");
}

function private function_257a1aeca8660904(var_8af4bb0185feb88, var_22940d247257fa31) {
  if(var_22940d247257fa31 > 85) {
    var_6694135a711872c9 = 1;
  } else if(var_22940d247257fa31 > 66) {
    var_6694135a711872c9 = 2;
  } else if(var_22940d247257fa31 > 33) {
    var_6694135a711872c9 = 3;
  } else if(var_22940d247257fa31 > 10) {
    var_6694135a711872c9 = 4;
  }

  if(var_6694135a711872c9) {
    activateworldevent("we_sat_zm_scarab_temple" + var_8af4bb0185feb88 + "_fog" + var_6694135a711872c9);
  }
}

function private function_14fc1cb15d9f8555() {
  if(!self.var_6ec27154624f478b && function_e0a2e2982cf25117(2)) {
    thread function_fcf8db1cb2c6493b();
    return false;
  }

  return false;
}

function private function_fcf8db1cb2c6493b() {
  self endon(#"death");
  level endon("sst_unfo_check" + 2);
  self.var_6ec27154624f478b = 1;

  while((self isonground() || !self isjumping()) && function_e0a2e2982cf25117(2)) {
    waitframe();
  }

  if(!self isonground() || self isjumping()) {
    var_59d18fdeeb57eac0 = gettime();

    while(!self isonground() || self isjumping()) {
      waitframe();
    }

    if(function_e0a2e2982cf25117(2)) {
      self.var_481a2b9bd748b90a = utility::function_6f5d2e1f1ff70482(gettime() - var_59d18fdeeb57eac0);
      thread function_fcf8db1cb2c6493b();
      return;
    }
  }

  self.var_6ec27154624f478b = undefined;
}

function private function_ef2e3738dc67ca59() {
  if(self getstance() == "prone" && function_e0a2e2982cf25117(1)) {
    return true;
  }

  return false;
}

function private function_24a4bf23c1098a7() {
  if(self playerads() == 1 && function_e0a2e2982cf25117(4)) {
    return true;
  }

  return false;
}

function private function_e0a2e2982cf25117(var_8af4bb0185feb88) {
  e_tile = getEnt("tmp_ground_vol_" + var_8af4bb0185feb88, #targetname);

  if(!e_tile) {
    e_tile = getEnt("tmp_ground_" + var_8af4bb0185feb88, #targetname);
  }

  if(self istouching(e_tile)) {
    return true;
  }

  return false;
}

function private function_f2dc631ab4ede39b(var_8af4bb0185feb88) {
  if(self.var_ef8cbb72c318b7a) {
    return;
  }

  e_cover = getEnt("tmp_ground_" + var_8af4bb0185feb88, #targetname);
  playworldsound(e_cover.origin + (0, 0, 15), "evt_scarab_mq_tile_success_stinger");
  wait 1.5;
  playworldsound(e_cover.origin + (0, 0, 15), "evt_scarab_mq_tile_move");
  var_661e462f7b3cb600 = utility::getStruct("mana_focus_" + var_8af4bb0185feb88);
  var_175f93dfcd493ccf = utility::getStruct("mana_linker_" + var_8af4bb0185feb88);
  e_mover = utility::spawn_model("tag_origin", var_175f93dfcd493ccf.origin, var_175f93dfcd493ccf.angles);
  self.var_ef8cbb72c318b7a = spawnscriptable(%"hash_7510cf6229adc6ca", var_661e462f7b3cb600.origin, var_661e462f7b3cb600.angles);
  self.var_ef8cbb72c318b7a scriptablesetparententity(e_mover, (0, 0, 0), e_mover.angles - self.var_ef8cbb72c318b7a.angles);
  self.var_ef8cbb72c318b7a setscriptablepartstate("ping", "on");
  self.var_ef8cbb72c318b7a.e_mover = e_mover;
  self.var_ef8cbb72c318b7a.var_8af4bb0185feb88 = self.var_8af4bb0185feb88;
  self.var_ef8cbb72c318b7a.var_a47d6e5a55aa75e6 = zm_quest::function_73720cdf21c3cfd7(hashcat(#"hash_5267022c69306b07", function_d5bf4e46538abb4e(var_8af4bb0185feb88)), #"hash_99914704e0db564a") ?? 0;
  self.var_ef8cbb72c318b7a.var_436fc13baa7377d8 = 1;
  self.var_ef8cbb72c318b7a.var_18d4007b123c953a = 1;
  playrumblelooponposition("low_highfreq", e_cover.origin);
  earthquake(0.15, 4.5, e_cover.origin, 2500);
  e_cover moveTo(e_cover.origin + (0, 0, 6), 1);
  e_cover waittill(#"movedone");
  var_b5df4fecfe221d5 = utility::getStruct("tmp_ground_facing_" + var_8af4bb0185feb88);
  e_cover moveTo(var_b5df4fecfe221d5.origin, 3.5);
  e_cover rotateTo(var_b5df4fecfe221d5.angles, 4);
  e_cover waittill(#"movedone");
  stopallrumbles();
  level utility::flag_set("mana_focus_ready" + var_8af4bb0185feb88);
  self.var_ef8cbb72c318b7a namespace_d50fa30cd4ed0709::function_616a001ab0405289(&function_4ca71bd1028b8878, 1);

  while(self.var_ef8cbb72c318b7a) {
    level utility::flag_wait("nexus_platforms_moving");

    if(level utility::flag("sst_rafo_check" + self.var_8af4bb0185feb88)) {
      self.var_ef8cbb72c318b7a thread function_79d6ca301dd89cbc();
    }

    level utility::flag_waitopen("nexus_platforms_moving");
  }
}

function private function_220d96c2fa7d99e8(b_skipped, var_9aa8051c29247bff) {
  level utility::flag_set("sst_unfo_check" + self.quest.var_8af4bb0185feb88);
  var_f99034f0c8339ef6 = hashcat(#"hash_5267022c69306b07", function_d5bf4e46538abb4e(self.quest.var_8af4bb0185feb88));
  zm_quest::function_4eefe6de31f5ddab(var_f99034f0c8339ef6, #"hash_d520b08207825109", 1);
  self.quest thread function_f2dc631ab4ede39b(self.quest.var_8af4bb0185feb88);

  if(self.quest.var_3599b5b78bd2cfd3) {
    self.quest.var_3599b5b78bd2cfd3 freescriptable();
  }

  if(b_skipped || var_9aa8051c29247bff) {
    activateworldevent("we_sat_zm_scarab_temple" + self.quest.var_8af4bb0185feb88 + "_fog" + 1);
    activateworldevent("we_sat_zm_scarab_temple" + self.quest.var_8af4bb0185feb88 + "_fog" + 2);
    activateworldevent("we_sat_zm_scarab_temple" + self.quest.var_8af4bb0185feb88 + "_fog" + 3);
    activateworldevent("we_sat_zm_scarab_temple" + self.quest.var_8af4bb0185feb88 + "_fog" + 4);
  }
}

function private function_d0a2ab560167284a(b_skipped, var_9aa8051c29247bff) {
  level thread function_6c8683f5decc16a5(self.quest, self.quest.var_8af4bb0185feb88);
  level utility::flag_wait("sst_rafo_check" + self.quest.var_8af4bb0185feb88);
}

function private function_4ca71bd1028b8878(params) {
  if(namespace_fb063fc109fff64c::function_3a1514a781375202(params) || getdvarint(@ "hash_3f250537cd05c93e", 0) > 1) {
    level utility::flag_set("sst_rafo_check" + self.var_8af4bb0185feb88);
    thread function_303bb32d2328687a(params.eattacker);
  }

  return -1;
}

function private function_303bb32d2328687a(player) {
  self endon(#"focus_drop");
  namespace_d50fa30cd4ed0709::function_c31f9d79d5ceb7ec(&function_4ca71bd1028b8878, 0);
  self setscriptablepartstate("vfx", "launch");
  var_113f19ef44bae12b = utility::getStruct("mana_focus_up_" + self.var_8af4bb0185feb88);
  self.e_mover moveTo(var_113f19ef44bae12b.origin, 1.5, 0.2, 1);
  self.e_mover rotateTo(var_113f19ef44bae12b.angles, 1.5, 1, 0.2);
  wait 0.5;
  level utility::flag_set("mana_focus_out" + self.var_8af4bb0185feb88);

  if(level utility::flag("temple_channeling_" + self.var_8af4bb0185feb88)) {
    self.e_mover utility::delaycallendon(1, "focus_drop", &bobbing, (0, 0, 1), 5, 9);
    thread function_9a9ff9ffd3e47ef0();
    wait 0.5;
    var_78ea14a58e586480 = namespace_b3e3db2c7e23bdfe::function_f6d966d009619667(hashcat(#"hash_14153b86c95e0ca7", self.var_8af4bb0185feb88), "fc_act_sp" + self.var_8af4bb0185feb88, [player]);

    if(!var_78ea14a58e586480) {
      namespace_b3e3db2c7e23bdfe::function_f6d966d009619667(#"hash_9320f4a5a44b1dc3", "fc_act_nrm", [player], #"bc_flavor_player_positive");
    }

    return;
  }

  wait 0.75;
  thread function_79d6ca301dd89cbc();
}

function private function_79d6ca301dd89cbc() {
  utility::ent_flag_set("focus_drop");
  level utility::flag_clear("sst_rafo_check" + self.var_8af4bb0185feb88);
  wait 0.1;
  namespace_d50fa30cd4ed0709::function_c31f9d79d5ceb7ec(&function_e045511cdc0f535c, 0);
  self setscriptablepartstate("vfx", "off");
  playworldsound(self.origin, #"hash_8ae35cc7187a44f0");

  if(!self.e_mover) {
    utility::ent_flag_clear("focus_drop");
    return;
  }

  var_a9b7feac10578ed = utility::getStruct("mana_linker_" + self.var_8af4bb0185feb88);
  self.e_mover rotateTo(var_a9b7feac10578ed.angles, 0.9, 0.8);
  self.e_mover moveTo(var_a9b7feac10578ed.origin, 0.9, 0.4, 0.1);
  self.e_mover waittill(#"movedone");
  self.e_mover bobbing((0, 0, 0), 0, 1);
  playworldsound(self.origin, #"hash_aec574d2bc1a0476");
  level utility::flag_clear("mana_focus_out" + self.var_8af4bb0185feb88);
  wait 1;

  if(self) {
    namespace_d50fa30cd4ed0709::function_616a001ab0405289(&function_4ca71bd1028b8878, 1);
    utility::ent_flag_clear("focus_drop");
  }
}

function private function_22e045dcf206b790() {
  level utility::flag_wait("tmp_align_id_ready");

  if(level.var_26112dbbdc1ccb65.var_d262521be8963583 != self.var_8af4bb0185feb88) {
    return;
  }

  level utility::flag_wait("temple_channeling_" + self.var_8af4bb0185feb88);
  level utility::flag_wait("mana_focus_ready" + self.var_8af4bb0185feb88);
  self.var_ef8cbb72c318b7a thread function_303bb32d2328687a();
}

function private function_e045511cdc0f535c(params) {
  if(params.smeansofdeath == "MOD_EXPLOSIVE" || params.smeansofdeath == "MOD_GRENADE_SPLASH" || params.smeansofdeath == "MOD_PROJECTILE_SPLASH") {
    return params.idamage;
  }

  if(isPlayer(params.eattacker) && utility::ent_flag("focus_beam_on")) {
    thread function_45e3dd143170f204(params);
  }

  return params.idamage;
}

function private function_45e3dd143170f204(params) {
  self notify(#"hash_6461dd399eac6883");
  self endon(#"hash_6461dd399eac6883");
  self.var_6bb3d057c2363fe2 = 1;
  self notify(#"focus_spinning");
  self setscriptablepartstate("damage_audio", "on");

  foreach(e_fx in self.var_93625505d7b0714e) {
    e_fx delete();
  }

  self.var_93625505d7b0714e = undefined;
  var_dac75f4116c98678 = self.e_mover.origin + anglesToForward(self.e_mover.angles) * 9;
  n_length = length(var_dac75f4116c98678 - params.vpoint);

  if(n_length > 24) {
    var_81eaa866c7df7b2a = 30;
    var_b1e61d5457d2db4e = 20;
    var_d8ff2dc6fc8f9684 = 0.25;
  } else if(n_length < 11) {
    var_81eaa866c7df7b2a = 11;
    var_b1e61d5457d2db4e = 2;
    var_d8ff2dc6fc8f9684 = -0.5;
  } else {
    var_81eaa866c7df7b2a = 24;
    var_b1e61d5457d2db4e = 7;
    var_d8ff2dc6fc8f9684 = 0;
  }

  var_2ccbd941bca9dfb5 = n_length / var_81eaa866c7df7b2a;
  var_e2621754b4d5328c = var_b1e61d5457d2db4e * var_2ccbd941bca9dfb5 * function_ffd57d8e903cfdbb(self.e_mover, params.vpoint, params.eattacker);
  var_6acbefd5a993340b = anglestoaxis(self.e_mover.angles);
  var_fbb298a1e416f18f = self.e_mover.origin - params.vpoint;
  var_e8a13c977351e83 = function_54fa819174727e00(var_6acbefd5a993340b["up"], var_e2621754b4d5328c, var_fbb298a1e416f18f);
  var_5e29ecf6789f8344 = function_54fa819174727e00(var_6acbefd5a993340b["right"], var_e2621754b4d5328c, var_fbb298a1e416f18f);
  var_99efa26eb24d9253 = function_54fa819174727e00(var_6acbefd5a993340b["forward"], var_e2621754b4d5328c, var_fbb298a1e416f18f);

  if(!(isDefined(var_e8a13c977351e83) && isDefined(var_5e29ecf6789f8344) && isDefined(var_99efa26eb24d9253))) {
    self.var_6bb3d057c2363fe2 = undefined;
    return;
  }

  v_dest = axistoangles(var_99efa26eb24d9253, var_5e29ecf6789f8344, var_e8a13c977351e83);
  var_f0dbb570c9aa150a = 1.25 + var_d8ff2dc6fc8f9684;
  self.e_mover rotateTo(v_dest, var_f0dbb570c9aa150a, 0.1, var_f0dbb570c9aa150a - 0.25);
  self.e_mover waittill(#"rotatedone");
  self.var_6bb3d057c2363fe2 = undefined;
}

function private function_54fa819174727e00(vector, pitch, up_vector) {
  if(int(length(vectorcross(vector, up_vector))) == 0) {
    return;
  }

  return math::function_235fe1fdb403e4b2(vector, pitch, up_vector);
}

function private function_ffd57d8e903cfdbb(var_3f46dd29fcd4022, var_6c269b1b35003e9e, player) {
  v_forward = anglesToForward(var_3f46dd29fcd4022.angles);
  var_96dea19afa2bcc9a = vectorNormalize(var_6c269b1b35003e9e - var_3f46dd29fcd4022.origin + v_forward * 9);
  var_503192e8cdf95142 = vectordot(var_96dea19afa2bcc9a, v_forward);

  if(var_503192e8cdf95142 > 0) {
    return -1;
  }

  if(player && withinfov(var_3f46dd29fcd4022.origin, var_3f46dd29fcd4022.angles, player utility::function_cb612570614b3(), cos(90))) {
    return -1;
  }

  return 1;
}

function private function_2c8824d469521f3a() {
  self endon(#"focus_drop", #"death");
  self.e_mover utility::waittill_notify_or_timeout("rotatedone", 1.5);

  if(!self.var_38314501c5f78fb4) {
    self.var_38314501c5f78fb4 = spawn("trigger_radius", self.origin - (0, 0, 35), 0, 30, 70);
  }

  while(self.var_38314501c5f78fb4) {
    self.var_38314501c5f78fb4 waittill(#"trigger", ent);

    if(isPlayer(ent)) {
      self.var_6bb3d057c2363fe2 = 1;
      self notify(#"focus_spinning");

      foreach(e_fx in self.var_93625505d7b0714e) {
        e_fx delete();
      }

      self.var_93625505d7b0714e = undefined;
      v_rotate = ent getvelocity();
      v_rotate += (randomintrange(5, 10), randomintrange(5, 10), randomintrange(5, 10));

      while(length(v_rotate) > 0 && length(v_rotate) < 50) {
        v_rotate *= 1.25;
      }

      ent thread function_67fe6fed4f6372cb(self, v_rotate * -1);
      self.e_mover rotatevelocity(v_rotate, 2.75, 0.1, 0.5);
      self.e_mover waittill(#"rotatedone");
      self.var_6bb3d057c2363fe2 = undefined;
    }
  }
}

function private function_67fe6fed4f6372cb(var_3f12c3b72bee481, var_a160ade2cb0107d4) {
  if(self.var_a25772799d1a1999) {
    return;
  }

  var_3f12c3b72bee481 endon(#"focus_drop");
  self endon(#"death");
  self.var_a25772799d1a1999 = 1;
  var_bc1b5189ed4316b8 = 50;

  do {
    var_3f12c3b72bee481 notify(#"focus_spinning");

    iprintlnbold("<dev string:x48>");

    self knockback(var_a160ade2cb0107d4, var_bc1b5189ed4316b8, 1);
    wait 0.5;
    var_a160ade2cb0107d4 = vectorNormalize(self.origin - var_3f12c3b72bee481.origin);
    var_bc1b5189ed4316b8 *= 1.25;
  }
  while(self istouching(var_3f12c3b72bee481.var_38314501c5f78fb4));

  self.var_a25772799d1a1999 = undefined;
}

function private function_9a9ff9ffd3e47ef0() {
  utility::ent_flag_set("focus_beam_on");

  if(!level utility::flag("mana_focus_on_music" + self.var_8af4bb0185feb88)) {
    level utility::flag_set("mana_focus_on_music" + self.var_8af4bb0185feb88);
    level namespace_3a4065374e79757b::function_446e6e39d7feeb7c(function_f309ffa5103a9d1e(self.var_8af4bb0185feb88), hashcat(#"hash_dcb6828d1193f611", function_d5bf4e46538abb4e(self.var_8af4bb0185feb88)));
  }

  thread function_2c8824d469521f3a();
  thread function_ae20ae17613b2454();
  self waittill(#"hash_5f00d184a9a5604e");
  namespace_d50fa30cd4ed0709::function_616a001ab0405289(&function_e045511cdc0f535c, 1);

  if(!self.var_36a423cad43fe7bd) {
    s_info = {
      #scriptable: self
    };
    level callback::add("on_zombie_ai_killed", &function_e8640775c152f68, s_info);
    self.var_36a423cad43fe7bd = 1;
  }

  var_70443eb0c5220d9e = getEnt("tmp_wall_" + self.var_8af4bb0185feb88, #targetname);
  var_9efa65b12b9a167f = var_70443eb0c5220d9e.origin + anglestoup(var_70443eb0c5220d9e.angles) * 75 + anglestoright(var_70443eb0c5220d9e.angles) * 75;
  var_70443eb0c5220d9e.var_9efa65b12b9a167f = var_9efa65b12b9a167f;
  var_db8b16e537b4d100 = trace::create_default_contents();

  while(self.var_af881aad30e36737) {
    str_notify = utility::waittill_any_return("focus_spinning", "focus_drop", "death");

    if(str_notify != "focus_spinning") {
      break;
    }

    var_d6c6297634753e2a = self.var_a98b32c9a9122957;
    var_4f9e7fcfaff7f3ea = undefined;

    while(!utility::ent_flag("focus_drop")) {
      v_forward = anglesToForward(self.e_mover.angles);
      v_start = self.origin + v_forward * 32;
      v_end = self.origin + v_forward * 3200;
      results = trace::sphere_trace(v_start, v_end, 2, self.e_mover, var_db8b16e537b4d100);
      self.var_af881aad30e36737.origin = results["position"] ?? v_end;
      self.var_af881aad30e36737.angles = self.e_mover.angles;
      var_92b21ca8efb6aef2 = undefined;
      var_ea2a165fe0989035 = results["entity"];

      if(var_ea2a165fe0989035 == var_70443eb0c5220d9e) {
        var_92b21ca8efb6aef2 = distancesquared(var_9efa65b12b9a167f, self.var_af881aad30e36737.origin);

        debugstar(var_9efa65b12b9a167f);
      }

      if(var_92b21ca8efb6aef2 < 2304) {
        self.var_a98b32c9a9122957 = 1;

        if(self.var_9ae19b570b914a4e) {
          self.e_mover bobbing((0, 0, 0), 0, 1);
          self.var_9ae19b570b914a4e = 0;
        }

        iprintlnbold("<dev string:x6b>");
      } else {
        self.var_a98b32c9a9122957 = 0;

        if(!self.var_9ae19b570b914a4e) {
          v_up = anglestoup(self.e_mover.angles);
          self.e_mover bobbing(v_up, 5, 9);
          self.var_9ae19b570b914a4e = 1;
        }

        if(var_4f9e7fcfaff7f3ea && var_ea2a165fe0989035 != var_4f9e7fcfaff7f3ea) {
          var_4f9e7fcfaff7f3ea.var_9a9e40aacec7fbaa = undefined;
        }

        if(isalive(var_ea2a165fe0989035) && var_ea2a165fe0989035.subclass == "zombie_wither_shadow") {
          n_damage = int(var_ea2a165fe0989035.maxhealth * 0.01);
          var_ea2a165fe0989035 dodamage(n_damage, self.var_af881aad30e36737.origin, self.var_af881aad30e36737);
        } else if(!var_ea2a165fe0989035.var_9e25acc0255a03ed && isai(var_ea2a165fe0989035) && (issubstr(var_ea2a165fe0989035.subclass, "zombie_base") || var_ea2a165fe0989035.subclass == "zombie_loom_minion")) {
          if(!var_ea2a165fe0989035.var_9a9e40aacec7fbaa) {
            var_ea2a165fe0989035.var_9a9e40aacec7fbaa = gettime();
            var_4f9e7fcfaff7f3ea = var_ea2a165fe0989035;
          } else if(gettime() > var_ea2a165fe0989035.var_9a9e40aacec7fbaa + 250) {
            var_ea2a165fe0989035.var_9e25acc0255a03ed = 1;
            var_ea2a165fe0989035 thread function_1c1ca848ededb6f6(v_forward, self.var_af881aad30e36737.origin);
          }
        }
      }

      if(!var_d6c6297634753e2a && self.var_a98b32c9a9122957 || var_d6c6297634753e2a && !self.var_a98b32c9a9122957) {
        var_d6c6297634753e2a = !var_d6c6297634753e2a;
        level thread function_6c8683f5decc16a5(undefined, self.var_8af4bb0185feb88);
      }

      waitframe();
    }

    utility::ent_flag_clear("focus_beam_on");
  }

  if(self.e_mover) {
    self.e_mover bobbing((0, 0, 0), 0, 1);
  }

  utility::ent_flag_clear("focus_beam_on");
  self.var_36a423cad43fe7bd = undefined;
  level callback::remove("on_zombie_ai_killed", &function_e8640775c152f68, s_info);
}

function private function_1c1ca848ededb6f6(var_a160ade2cb0107d4, var_7fb813c2ac295924) {
  self endon(#"death");
  self.var_a13bed1ac47e1b2c = 1;
  self.no_powerups = 1;

  if(self.subclass == "zombie_loom_minion") {} else {
    utility::ent_flag_set("dissolve_blue_burn");
  }

  zombie_knockdown::function_6fc167d4a3590991(var_a160ade2cb0107d4, 69);
  zm_cleanup_manager::function_dd62e2042418b7e5();
  self kill(var_7fb813c2ac295924);
}

function private function_ae20ae17613b2454(var_7cec2a2338ef2610) {
  var_de67176b0509478 = utility::getStruct("tmp_door_topper" + self.var_8af4bb0185feb88);

  if(!self.var_af45b7c010ff766c) {
    self.var_af45b7c010ff766c = utility::spawn_model("tag_origin", var_de67176b0509478.origin, var_de67176b0509478.angles);
    waitframe();
  }

  playworldsound(self.e_mover.origin, #"hash_af0040757b04d2b");
  var_17956c10084f53ce = playfxontagsbetweenclients(level._effect[#"hash_16fd5bb034134aa6"], self.var_af45b7c010ff766c, "tag_origin", self.e_mover, "tag_origin");
  wait 1;
  self setscriptablepartstate("vfx", "connect");
  wait 0.5;
  v_forward = anglesToForward(self.e_mover.angles);
  v_start = self.origin + v_forward * 32;
  v_end = self.origin + v_forward * 3200;
  results = trace::sphere_trace(v_start, v_end, 8, self.e_mover, trace::create_default_contents(1));
  var_7cec2a2338ef2610 = results["position"] ?? v_end;

  if(!self.var_af881aad30e36737) {
    self.var_af881aad30e36737 = utility::spawn_model("tag_origin", var_7cec2a2338ef2610, self.e_mover.angles);
    waitframe();
  }

  self.var_af881aad30e36737 show();
  self.var_af881aad30e36737.origin = var_7cec2a2338ef2610;
  var_a186c776b52bc4e = playfxontagsbetweenclients(level._effect[#"hash_197687547c2a23c2"], self.e_mover, "tag_origin", self.var_af881aad30e36737, "tag_origin");
  waitframe();
  playFXOnTag(level._effect[#"hash_1702d11c344e3e2e"], self.var_af881aad30e36737, "tag_origin");
  self notify(#"hash_5f00d184a9a5604e");
  utility::function_adae3a467e19ce3("focus_beam_on");
  var_a186c776b52bc4e delete();
  stopFXOnTag(level._effect[#"hash_1702d11c344e3e2e"], self.var_af881aad30e36737, "tag_origin");
  wait 0.2;
  var_17956c10084f53ce delete();
}

function private function_e8640775c152f68(params, info) {
  if(isPlayer(params.eattacker) && distance2dsquared(self.origin, info.scriptable.origin) < 262144) {
    level thread function_2c357ab1b0dbf22c(self getcentroid(), info.scriptable);
  }
}

function private function_2c357ab1b0dbf22c(v_start, scriptable) {
  e_fx = utility::spawn_model("tag_origin", v_start);
  e_fx endon(#"death");

  if(!isDefined(scriptable.var_93625505d7b0714e)) {
    scriptable.var_93625505d7b0714e = [];
  }

  scriptable.var_93625505d7b0714e[scriptable.var_93625505d7b0714e.size] = e_fx;
  playFXOnTag(level._effect[#"hash_2f86d29a06446f45"], e_fx, "tag_origin");
  e_fx playsoundonmovingent(#"hash_b1ff8e6e56e86c9a");
  e_fx playLoopSound("evt_scarab_mq_soul_lp");
  var_e20c00894d410877 = scriptable.origin;
  n_time = distance(v_start, var_e20c00894d410877) / 222;
  e_fx utility::function_8001268940441423(v_start, var_e20c00894d410877, v_start + (0, 0, 32), n_time, 0, 1);

  if(!scriptable.var_36a423cad43fe7bd) {
    scriptable.var_93625505d7b0714e = arrayremove(scriptable.var_93625505d7b0714e, e_fx);
    e_fx delete();
    return;
  }

  playFX(level._effect[#"hash_752801dc59bc8388"], scriptable.origin);
  playFXOnTag(level._effect[#"hash_b5b80c9f0256124a"], e_fx, "tag_origin");
  var_b6081b1b6ba5e8b5 = distance(scriptable.var_af881aad30e36737.origin, var_e20c00894d410877);
  n_time = var_b6081b1b6ba5e8b5 / 666;
  e_fx moveTo(scriptable.var_af881aad30e36737.origin, n_time);
  e_fx waittill(#"movedone");
  playsoundatpos(scriptable.var_af881aad30e36737.origin, "evt_scarab_mq_soul_imp");
  playFX(level._effect[#"hash_65846df14a1422c0"], scriptable.var_af881aad30e36737.origin);

  if(scriptable.var_a98b32c9a9122957) {
    var_70443eb0c5220d9e = getEnt("tmp_wall_" + scriptable.var_8af4bb0185feb88, #targetname);

    if(!level utility::flag("sst_brch_check" + scriptable.var_8af4bb0185feb88)) {
      var_70443eb0c5220d9e setscriptablepartstate("rune", "on_" + scriptable.var_8af4bb0185feb88);
    } else {
      scriptable.var_a47d6e5a55aa75e6++;
      zm_quest::function_4eefe6de31f5ddab(hashcat(#"hash_5267022c69306b07", function_d5bf4e46538abb4e(scriptable.var_8af4bb0185feb88)), #"hash_99914704e0db564a", scriptable.var_a47d6e5a55aa75e6);

      if(scriptable.var_a47d6e5a55aa75e6 >= 10 && !level utility::flag("sst_reco_check" + scriptable.var_8af4bb0185feb88)) {
        var_70443eb0c5220d9e setscriptablepartstate("damage", "100p");
        wait 1;
        level utility::flag_set("sst_reco_check" + scriptable.var_8af4bb0185feb88);
      } else {
        var_22754e38a04d6172 = scriptable.var_a47d6e5a55aa75e6 * 10;

        if(var_22754e38a04d6172 < 100 && var_70443eb0c5220d9e getscriptablepartstate("damage") != var_22754e38a04d6172 + "p") {
          var_70443eb0c5220d9e setscriptablepartstate("damage", var_22754e38a04d6172 + "p");
        }
      }

      level thread function_6c8683f5decc16a5(undefined, scriptable.var_8af4bb0185feb88, scriptable.var_a47d6e5a55aa75e6);

      iprintlnbold(string(scriptable.var_a47d6e5a55aa75e6 + "<dev string:x7a>" + 10));
    }
  }

  scriptable.var_93625505d7b0714e = arrayremove(scriptable.var_93625505d7b0714e, e_fx);
  e_fx delete();
}

function private function_aa1c7827f99ecb1a() {
  while(self) {
    debugaxis(self.origin, self.angles, 32, 1, 0, 1);
    waitframe();
  }
}

function private function_6571294ef90c9515(b_skipped, var_9aa8051c29247bff) {
  level utility::flag_set("sst_rafo_check" + self.quest.var_8af4bb0185feb88);
  var_f99034f0c8339ef6 = hashcat(#"hash_5267022c69306b07", function_d5bf4e46538abb4e(self.quest.var_8af4bb0185feb88));
  zm_quest::function_4eefe6de31f5ddab(var_f99034f0c8339ef6, #"hash_15605240accc5920", 1);

  if(b_skipped || var_9aa8051c29247bff) {
    self.quest thread function_22e045dcf206b790();
  }
}

function private function_c968fe5298749742(b_skipped, var_9aa8051c29247bff) {
  level thread function_6c8683f5decc16a5(self.quest, self.quest.var_8af4bb0185feb88);

  if(!b_skipped && !var_9aa8051c29247bff) {
    level thread function_52a42c32c084e199(self.quest);
  }

  level utility::flag_wait("sst_devi_check" + self.quest.var_8af4bb0185feb88);
}

function private function_c590c627f45072e5(params) {
  if(!level utility::flag("sst_brch_check" + self.var_8af4bb0185feb88)) {
    return 0;
  }

  level utility::flag_set("sst_devi_lodo" + self.var_8af4bb0185feb88);
  var_58d611c7dfff0836 = namespace_16f48c3a2853bf83::function_5d66577c87bc3423();

  if(self.shadow_soul_immune || var_58d611c7dfff0836 != 1) {
    playFX(level._effect[#"hash_735a18e2b6980a12"], params.vpoint);
    return 0;
  }

  damage = function_cb5150c538d12c12(params) * var_58d611c7dfff0836;
  var_9484241f3ab51927 = int(self.maxhealth * 0.0222);

  if(damage > var_9484241f3ab51927) {
    damage = var_9484241f3ab51927;
  }

  if(self.health - damage < 1) {
    level thread utility::flag_set_delayed("sst_devi_check" + self.var_8af4bb0185feb88, 1.5);
    self setscriptablepartstate("vfx", "100p");
    utility::delaythread(1, &namespace_d50fa30cd4ed0709::function_c31f9d79d5ceb7ec, &function_c590c627f45072e5, 0);
  } else {
    var_4168e1b0a662402e = (self.health - damage) / self.maxhealth * 100;
    var_22754e38a04d6172 = int(100 - round(var_4168e1b0a662402e, 10));

    if(var_22754e38a04d6172 < 100 && self getscriptablepartstate("vfx") != var_22754e38a04d6172 + "p") {
      self setscriptablepartstate("vfx", var_22754e38a04d6172 + "p");
    }
  }

  return max(damage, 1);
}

function private function_10e3a6493641dc2a(var_8af4bb0185feb88) {
  var_4f4b09cec0cfa5b6 = utility::getStruct("tmp_base_" + var_8af4bb0185feb88).var_4f4b09cec0cfa5b6;
  var_4f4b09cec0cfa5b6.team = zm_utility::function_bd2c15d9f0354e97();
  var_4f4b09cec0cfa5b6.var_de4da4507fea9751 = "ssoul_pos_tmp" + var_8af4bb0185feb88;
  var_4f4b09cec0cfa5b6.var_924151b61b0c320a = [];
  var_edbac01b53df1189 = utility::getStructArray("tmp_base_ss" + var_8af4bb0185feb88);

  foreach(struct in var_edbac01b53df1189) {
    var_4f4b09cec0cfa5b6.var_924151b61b0c320a[var_4f4b09cec0cfa5b6.var_924151b61b0c320a.size] = struct.origin;
  }

  var_4f4b09cec0cfa5b6 setscriptablepartstate("model", "on_shielded_" + var_8af4bb0185feb88);
  var_4f4b09cec0cfa5b6 thread namespace_16f48c3a2853bf83::function_beb4b6db05298dd8(4, 1);
  var_4f4b09cec0cfa5b6 utility::waittill_any_timeout(10, "all_souls_arrived");
  var_4f4b09cec0cfa5b6.var_f3c7c2e122328c51 = 1;
  var_4f4b09cec0cfa5b6.var_1516298348ea0b2b = 1;

  foreach(soul in var_4f4b09cec0cfa5b6.var_14b016fe8b256eed) {
    soul val::set("visage_shadow_soul", "ignoreme", 1);
    soul val::set("visage_shadow_soul", "ignoreall", 1);
    soul.no_powerups = 1;
    soul.var_a13bed1ac47e1b2c = 1;
    soul.health = int(soul.maxhealth * (zm_quest::function_b0a5181ebe7bb905() ? 0.666 : 1));
    soul.maxhealth = soul.health;
    soul zombie_utils::function_dfae6a5bd222c586(&function_7fcc4860586ddd1e);

    if(zm_quest::function_b0a5181ebe7bb905()) {
      level thread function_9ebfdff54a9d88cf(soul, var_4f4b09cec0cfa5b6, var_8af4bb0185feb88);
    }
  }

  level notify(#"hash_38510ff5effb106e", var_8af4bb0185feb88);
  var_4f4b09cec0cfa5b6 utility::waittill_any_timeout(10, "shadow_soul_summon_complete");
  level thread function_6c8683f5decc16a5(undefined, var_8af4bb0185feb88);
  utility::array_wait(var_4f4b09cec0cfa5b6.var_14b016fe8b256eed, "death");
  var_4f4b09cec0cfa5b6 utility::ent_flag_set("souls_all_dead");
  playworldsound(var_4f4b09cec0cfa5b6.origin, #"hash_25b99078365c6624");
  var_4f4b09cec0cfa5b6 setscriptablepartstate("model", "on_" + var_8af4bb0185feb88);
  level utility::flag_wait("sst_devi_check" + var_8af4bb0185feb88);
  playrumbleonposition("zm_scarab_ruins_ring", var_4f4b09cec0cfa5b6.origin);

  if(var_4f4b09cec0cfa5b6.var_d506a97e12b6214b) {
    var_4f4b09cec0cfa5b6.var_d506a97e12b6214b delete();
  }

  foreach(soul in var_4f4b09cec0cfa5b6.var_14b016fe8b256eed) {
    if(isalive(soul)) {
      soul kill();
    }
  }
}

function private function_9ebfdff54a9d88cf(soul, var_4f4b09cec0cfa5b6, var_8af4bb0185feb88) {
  soul waittill(#"death");

  if(var_4f4b09cec0cfa5b6.var_14b016fe8b256eed) {
    var_4f4b09cec0cfa5b6.var_14b016fe8b256eed = arrayremove(var_4f4b09cec0cfa5b6.var_14b016fe8b256eed, soul);
  }

  level thread function_6c8683f5decc16a5(undefined, var_8af4bb0185feb88);
}

function private function_7fcc4860586ddd1e(params) {
  if(self.var_70e2cd76631d2140 && (params.smeansofdeath == "MOD_MELEE" || params.sweapon.ismelee)) {
    return params.idamage;
  }

  damage = params.idamage;
  var_9484241f3ab51927 = int(self.maxhealth * 0.015);

  if(params.biscritical) {
    var_9484241f3ab51927 *= 1.25;
  }

  if(params.sweapon.basename == level.var_78bdb114a72d9a2d) {
    var_9484241f3ab51927 *= 3;
  }

  if(damage > var_9484241f3ab51927) {
    damage = var_9484241f3ab51927;
  }

  params.var_d3006097a8584457 = 1;
  return int(damage);
}

function private function_cb5150c538d12c12(params) {
  damage = params.idamage;

  if(utility::issharedfuncdefined(#"zombie", #"get_pap_level") && isDefined(params.sweapon) && isPlayer(params.eattacker)) {
    paplevel = params.eattacker namespace_9d8e359c3b1041e5::function_1d4087075103b248(params.sweapon);
    var_47fad6d93e7815a5 = paplevel * 0.15;
    damage -= damage * var_47fad6d93e7815a5;
    var_463a0a075d25ab80 = weapon::iswonderweapon(params.sweapon);
    rarity = params.eattacker namespace_9d8e359c3b1041e5::getplayerweaponraritysharedfunc(params.sweapon);

    if(var_463a0a075d25ab80) {
      damage *= 1.75;
    } else if(rarity >= 4) {
      damage *= 0.75;
    }
  }

  return damage;
}

function private function_52a42c32c084e199(quest) {
  var_8af4bb0185feb88 = quest.var_8af4bb0185feb88;
  level utility::flag_wait("sst_devi_lodo" + var_8af4bb0185feb88);
  level utility::flag_set("temple_lockdown_active");
  level val::set("temple_lockdown_active", "task_logic_activate", 0);
  level thread function_a37c42c64291f58e();
  level thread namespace_b390d82c7dc91370::function_dba55b5c7bdfb0ed(var_8af4bb0185feb88, &function_3a6b727f068cacf2, "sst_devi_check" + var_8af4bb0185feb88, 1);
  level thread function_c69c8f5d085d9c61(var_8af4bb0185feb88);
  level thread function_10e3a6493641dc2a(var_8af4bb0185feb88);
  var_560c3317f21f37f5 = function_4d7f96fec6a2218c(var_8af4bb0185feb88);
  level namespace_3a4065374e79757b::function_c2dc5fbb02fcae3a("shadow_defend_" + var_8af4bb0185feb88, var_560c3317f21f37f5, #"hash_34aafbe91d2d2d56");
  level thread function_fd4ff69b038a229d(var_8af4bb0185feb88, var_560c3317f21f37f5);
  function_8f029de48694ef73(quest, var_560c3317f21f37f5);
  level namespace_3a4065374e79757b::function_446e6e39d7feeb7c(var_560c3317f21f37f5, hashcat(#"hash_84934ff330ce54c5", var_8af4bb0185feb88));
  level namespace_3a4065374e79757b::function_e9fd14ede793ef0d("shadow_defend_" + var_8af4bb0185feb88);

  foreach(player in level.players) {
    if(player function_1fc3084d1cec7d38(var_560c3317f21f37f5)) {
      player thread zm_utility::function_9cf333522f114129(3, undefined, undefined, undefined, 1);
      player playsoundevent(%"sndevent_powerup_nuke");
      player playRumbleOnEntity("artillery_rumble_heavy");
      player val::set("post_ld_zone_spawns_off" + var_8af4bb0185feb88, "round_spawning_ignore_player", 1);
    }
  }

  level thread zm_quest::function_97dffdc4f7e787fe(1, var_560c3317f21f37f5, undefined, undefined, 0, 1);

  if(level.var_26112dbbdc1ccb65.var_a560c3ead022903c[var_8af4bb0185feb88].size) {
    level thread nuke::function_6c5906115e825d8f(quest.var_4f4b09cec0cfa5b6.origin, level.var_26112dbbdc1ccb65.var_a560c3ead022903c[var_8af4bb0185feb88], "nuke", 1);
  }

  level utility::flag_clear("temple_lockdown_active");
  wait 15;
  level val::reset("temple_lockdown_active", "task_logic_activate");

  foreach(player in level.players) {
    player val::reset("post_ld_zone_spawns_off" + var_8af4bb0185feb88, "round_spawning_ignore_player");
  }
}

function private function_a37c42c64291f58e() {
  wait 1;
  zm_quest::function_8934bb2a9028bdc5();
  overlord::playevent(#"hash_3849d464d347be8c", level.players);
}

function private function_fd4ff69b038a229d(var_8af4bb0185feb88, var_560c3317f21f37f5) {
  var_e791328b0068d4fe = [];

  foreach(player in level.players) {
    if(isalive(player) && player function_1fc3084d1cec7d38(var_560c3317f21f37f5)) {
      player playrumblelooponentity("low_highfreq");
      var_e791328b0068d4fe[var_e791328b0068d4fe.size] = player;
    }
  }

  while(true) {
    level waittill(#"hash_38510ff5effb106e", value);

    if(var_8af4bb0185feb88 == value) {
      break;
    }
  }

  foreach(player in var_e791328b0068d4fe) {
    if(player) {
      player stoprumble("low_highfreq");
    }
  }
}

function private function_8f029de48694ef73(quest, var_560c3317f21f37f5) {
  var_8af4bb0185feb88 = quest.var_8af4bb0185feb88;
  level endon("sst_devi_check" + var_8af4bb0185feb88);
  level.var_26112dbbdc1ccb65.var_a560c3ead022903c[var_8af4bb0185feb88] = [];
  quest.var_947196b5557e04b4 = undefined;
  var_cbf02137e05980c9 = zm_quest::function_b0a5181ebe7bb905() ? 5 : 0;
  var_2438000530f72568 = 25 + var_cbf02137e05980c9;
  var_59c47b196649a776 = 10 + var_cbf02137e05980c9;
  var_157341d7c24eaa86 = undefined;
  wait 5;
  n_start_time = gettime();
  var_a65a556e144e8c0b = zone_spawner::function_20c574a6ba7cc5c6(var_560c3317f21f37f5, "zombie_base");

  while(!utility::time_has_passed(n_start_time, 600)) {
    var_86ef26473dd8934b = 16 + level.players.size * 2;
    zm_utility::function_922d522db5f1ceda(var_86ef26473dd8934b, ["normal"], level.var_26112dbbdc1ccb65.var_a560c3ead022903c[var_8af4bb0185feb88]);
    function_5312bda0f8c4e053(var_a65a556e144e8c0b, "zombie_base", var_86ef26473dd8934b, quest);

    if(!isalive(quest.var_947196b5557e04b4)) {
      quest.var_4f4b09cec0cfa5b6 utility::waittill_notify_or_timeout_return("souls_all_dead", var_59c47b196649a776);
      function_11066435e1670ddd(quest, var_560c3317f21f37f5);
    }

    var_d8e32d9b1c322c15 = gettime() + utility::function_4b74c15943231980(5);
    result = quest.var_4f4b09cec0cfa5b6 utility::waittill_notify_or_timeout_return("souls_all_dead", var_2438000530f72568);

    if(result == "souls_all_dead") {
      if(gettime() < var_d8e32d9b1c322c15) {
        wait utility::function_6f5d2e1f1ff70482(var_d8e32d9b1c322c15 - gettime());
      }
    }

    level.var_26112dbbdc1ccb65.var_a560c3ead022903c[var_8af4bb0185feb88] = function_5713d46873b29625(level.var_26112dbbdc1ccb65.var_a560c3ead022903c[var_8af4bb0185feb88]);
    level.var_26112dbbdc1ccb65.var_a560c3ead022903c[var_8af4bb0185feb88] = function_46f9072493651dc9(level.var_26112dbbdc1ccb65.var_a560c3ead022903c[var_8af4bb0185feb88]);

    if(!var_157341d7c24eaa86 && quest.var_4f4b09cec0cfa5b6 utility::ent_flag("souls_all_dead")) {
      var_2438000530f72568 *= 0.65;
      var_59c47b196649a776 *= 0.65;
      var_157341d7c24eaa86 = 1;
    }
  }

  if(!quest.var_4f4b09cec0cfa5b6 utility::ent_flag("souls_all_dead")) {
    foreach(soul in quest.var_4f4b09cec0cfa5b6.var_14b016fe8b256eed) {
      if(isalive(soul)) {
        soul thread namespace_56c17948148b183f::delete_ai();
      }
    }
  }

  level utility::flag_set("sst_devi_check" + var_8af4bb0185feb88);
}

function private function_5312bda0f8c4e053(var_a65a556e144e8c0b, var_ff75798b22968d50, n_count, quest, var_87886397e909c08b) {
  assert(var_a65a556e144e8c0b.size);
  var_a65a556e144e8c0b = arrayrandomize(var_a65a556e144e8c0b);

  for(i = 0; i < n_count; i++) {
    spawner = var_a65a556e144e8c0b[i];

    if(!spawner) {
      spawner = utility::array_random(var_a65a556e144e8c0b);
    }

    level thread function_29adc18dc46fa1a8(spawner, var_ff75798b22968d50, quest, var_87886397e909c08b);
    wait 0.1;
  }
}

function private function_29adc18dc46fa1a8(spawner, var_ff75798b22968d50, quest, var_87886397e909c08b) {
  if(var_ff75798b22968d50 == "zombie_hellhound") {
    ai = zone_spawner::function_9fee1d04be2978b(var_ff75798b22968d50, undefined, var_87886397e909c08b);
  } else {
    ai = agent_manager::spawn_agent(var_ff75798b22968d50, spawner.origin, spawner.angles);
  }

  if(!ai) {
    return;
  }

  level.var_26112dbbdc1ccb65.var_a560c3ead022903c[quest.var_8af4bb0185feb88][level.var_26112dbbdc1ccb65.var_a560c3ead022903c[quest.var_8af4bb0185feb88].size] = ai;

  if(var_ff75798b22968d50 == "zombie_base") {
    n_roll = randomint(100);

    if(n_roll < 67) {
      if(n_roll < 15) {
        var_7e8f334b4563c8d3 = "super_sprint";
      } else {
        var_7e8f334b4563c8d3 = "sprint";
      }
    }
  } else if(var_ff75798b22968d50 == "zombie_loom" || var_ff75798b22968d50 == "zombie_abom") {
    quest.var_947196b5557e04b4 = ai;
    ai thread function_b1e29d1a1fa77ef(quest);
  }

  ai zm_utility::function_3954de7ad69d2e6d({
    #var_50c96a5c56dab386: &function_1ecf242ac203a63a, #b_ignore_cleanup: 0, #var_7e8f334b4563c8d3: var_7e8f334b4563c8d3
  });
  ai agent_spawner::function_ce10e453e7f7bb8e(spawner);
}

function private function_1ecf242ac203a63a() {
  if(self.aicategory == "normal") {
    droplist = "zm_sat_scarab_lockdown_loot_base";
  } else {
    droplist = "zm_sat_scarab_lockdown_loot_elite";
  }

  return {
    #droppos: self.origin, #dropquantity: 1, #droplist: droplist
  };
}

function private function_11066435e1670ddd(quest, var_560c3317f21f37f5) {
  switch (quest.var_8af4bb0185feb88) {
    case 4:
      var_ff75798b22968d50 = "zombie_loom";
      var_be1832f0697bab04 = 1;
      break;
    case 3:
      var_ff75798b22968d50 = "zombie_base_armored_heavy";
      var_be1832f0697bab04 = 8;
      break;
    case 1:
      var_ff75798b22968d50 = "zombie_hellhound";
      var_be1832f0697bab04 = 8;
      break;
    case 2:
      var_ff75798b22968d50 = "zombie_abom";
      var_be1832f0697bab04 = 1;
      break;
  }

  var_a65a556e144e8c0b = zone_spawner::function_20c574a6ba7cc5c6(var_560c3317f21f37f5, var_ff75798b22968d50);
  function_5312bda0f8c4e053(var_a65a556e144e8c0b, var_ff75798b22968d50, var_be1832f0697bab04, quest, var_560c3317f21f37f5);
}

function private function_b1e29d1a1fa77ef(quest) {
  self waittill(#"death");
  quest.var_947196b5557e04b4 = undefined;

  level.var_2b87424e547068df = undefined;
}

function private function_f309ffa5103a9d1e(var_8af4bb0185feb88) {
  switch (var_8af4bb0185feb88) {
    case 4:
      return ["zone_se_temple_entrance", "zone_se_temple_finalroom", "zone_se_temple_mainhall_north", "zone_se_temple_mainhall_south"];
    case 3:
      return ["zone_ne_temple_exterior_steps", "zone_ne_temple_courtyard", "zone_ne_temple_westwing_exterior", "zone_ne_temple_eastwing_exterior", "zone_ne_temple_westwing", "zone_ne_temple_mainhall", "zone_ne_temple_finalroom", "zone_ne_temple_eastwing"];
    case 1:
      return ["zone_sw_temple_entrance", "zone_sw_temple_mainhall", "zone_sw_temple_sideroom_landing", "zone_sw_temple_finalroom", "zone_sw_temple_sideroom_upper", "zone_sw_temple_sideroom", "zone_sw_temple_secret_space"];
    case 2:
      return ["zone_nw_temple_entrance", "zone_nw_temple_mainhall", "zone_nw_temple_finalroom"];
  }
}

function private function_4d7f96fec6a2218c(var_8af4bb0185feb88) {
  return [undefined, ["zone_sw_temple_entrance", "zone_sw_temple_mainhall", "zone_sw_temple_sideroom_landing"], ["zone_nw_temple_entrance", "zone_nw_temple_interior_steps"], ["zone_ne_temple_exterior_steps", "zone_ne_temple_courtyard", "zone_ne_temple_westwing_exterior", "zone_ne_temple_eastwing_exterior"], ["zone_se_temple_entrance", "zone_se_temple_finalroom", "zone_se_temple_mainhall_north", "zone_se_temple_mainhall_south"]][var_8af4bb0185feb88];
}

function private function_8aa1d841aeda908a() {
  level endon(#"game_ended");
  self notify(#"hash_287bad0e94de99cf");
  self endon(#"disconnect", #"hash_287bad0e94de99cf");

  while(true) {
    if(!isalive(self) || self.sessionstate != "playing") {
      function_161a1c2d13946eac();
      wait 0.25;
      continue;
    }

    var_8af4bb0185feb88 = function_117dd4b404297672();

    if(!var_8af4bb0185feb88) {
      function_161a1c2d13946eac();
      wait 0.25;
      continue;
    }

    fx = function_ca2b55da44992da8(var_8af4bb0185feb88);

    if(self.var_ca1ba12ca2b6ebe6 != fx) {
      function_161a1c2d13946eac();
      playfxontagforclients(fx, self, "j_head", self);
      self.var_ca1ba12ca2b6ebe6 = fx;
    }

    wait 0.25;
  }
}

function private function_161a1c2d13946eac() {
  if(self.var_ca1ba12ca2b6ebe6) {
    stopfxontagforclients(self.var_ca1ba12ca2b6ebe6, self, "j_head", self);
    self.var_ca1ba12ca2b6ebe6 = undefined;
  }
}

function private function_117dd4b404297672() {
  for(var_8af4bb0185feb88 = 1; var_8af4bb0185feb88 <= 4; var_8af4bb0185feb88++) {
    if(function_1fc3084d1cec7d38(function_f309ffa5103a9d1e(var_8af4bb0185feb88))) {
      return var_8af4bb0185feb88;
    }
  }
}

function private function_ca2b55da44992da8(var_8af4bb0185feb88) {
  var_d0e3b00b21d07baf = level utility::flag("sst_made_nice" + var_8af4bb0185feb88);

  switch (var_8af4bb0185feb88) {
    case 4:
      return (var_d0e3b00b21d07baf ? level._effect[#"hash_de6f760b829d4fba"] : level._effect[#"hash_5827cc4925cb461e"]);
    case 3:
      return (var_d0e3b00b21d07baf ? level._effect[#"hash_e0843e5394fc8135"] : level._effect[#"hash_bd093f831b40d2f1"]);
    case 1:
      return (var_d0e3b00b21d07baf ? level._effect[#"hash_8c2ff227b8b96076"] : level._effect[#"hash_f59535ba688de16a"]);
    case 2:
      return (var_d0e3b00b21d07baf ? level._effect[#"hash_c7b9121aea12830e"] : level._effect[#"hash_359dc62ece307af2"]);
  }
}

function private function_3a6b727f068cacf2(var_8af4bb0185feb88) {
  return !level utility::flag("sst_devi_check" + var_8af4bb0185feb88);
}

function private function_c69c8f5d085d9c61(var_8af4bb0185feb88) {
  level utility::flag_wait("sst_devi_check" + var_8af4bb0185feb88);
  deactivateworldevent("we_sat_scarab_temple_blocker" + var_8af4bb0185feb88);
  doors = getEnt("tmp_ld_barrier_" + var_8af4bb0185feb88, #targetname);
  doors delete();
}

function private function_1fc3084d1cec7d38(var_cfdcb332178e0755) {
  foreach(var_4cdafb4532dd9de4 in var_cfdcb332178e0755) {
    if(zone_manager::function_9058d1a09243c6d1(var_4cdafb4532dd9de4)) {
      return true;
    }
  }

  return false;
}

function private function_f136da417c4eb39a(var_8af4bb0185feb88) {
  wait 4.5;
  b_success = level overlord::playevent(hashcat(#"hash_59b63d840fd23967", var_8af4bb0185feb88), level.players);

  if(b_success) {
    var_560c3317f21f37f5 = function_4d7f96fec6a2218c(var_8af4bb0185feb88);

    foreach(player in level.players) {
      if(isalive(player) && player function_1fc3084d1cec7d38(var_560c3317f21f37f5)) {
        var_f3b72d38c4d79667 = player getplayerclientnum();
        var_b09d0bc0891c5b4e = namespace_b3e3db2c7e23bdfe::function_f6d966d009619667(#"hash_d471d850f31a93ae", "pow_res_vo" + var_f3b72d38c4d79667, [player]);

        if(var_b09d0bc0891c5b4e) {
          break;
        }
      }
    }
  }
}

function private function_f1b22571465ab9b9(var_8af4bb0185feb88, f_value) {
  if(!level.var_26112dbbdc1ccb65.var_acbb8ce3bcde67f6) {
    level.var_26112dbbdc1ccb65.var_acbb8ce3bcde67f6 = level.lighting_pbg.var_68c6069fb824868a;
  }

  level.var_26112dbbdc1ccb65.var_acbb8ce3bcde67f6[0] = level.lighting_pbg.var_68c6069fb824868a[0];
  level.var_26112dbbdc1ccb65.var_acbb8ce3bcde67f6[1] = level.lighting_pbg.var_68c6069fb824868a[1];
  level.var_26112dbbdc1ccb65.var_acbb8ce3bcde67f6[2] = level.lighting_pbg.var_68c6069fb824868a[2];

  if(!isDefined(f_value)) {
    f_value = 1;
  }

  level.var_26112dbbdc1ccb65.var_acbb8ce3bcde67f6[var_8af4bb0185feb88 + 2] = f_value;
  lighting_pbg::function_43ed6e658234890d(4, level.var_26112dbbdc1ccb65.var_acbb8ce3bcde67f6);
}

function private function_442b806e90dc24c4(quest) {
  zm_save::function_1f44a48caae2acbf();

  if(quest.var_4f4b09cec0cfa5b6) {
    quest.var_4f4b09cec0cfa5b6 setscriptablepartstate("vfx", "100p");
  }

  activateworldevent("we_lgt_tmp_visage_" + quest.var_8af4bb0185feb88);
}

function private function_b004912d02f6094d(b_skipped, var_9aa8051c29247bff) {
  level utility::flag_set("sst_devi_check" + self.quest.var_8af4bb0185feb88);
  level thread function_442b806e90dc24c4(self.quest);
  level thread function_f1b22571465ab9b9(self.quest.var_8af4bb0185feb88);

  if(self.quest.var_ef8cbb72c318b7a) {}

  if(!var_9aa8051c29247bff) {
    level thread function_f136da417c4eb39a(self.quest.var_8af4bb0185feb88);
  }

  level callback::add(#"hash_3cc6ad69f4fc9bca", &function_aa7edab10fd240ff, self.quest);

  if(level zm_quest::function_b0a5181ebe7bb905()) {
    level callback::add(#"hash_aea7afa2ef607bca", &function_dc87954d200081b8, self.quest);
  }

  level thread function_25f8a0f2428e72ef(self.quest);
}

function private function_874f3e0db7cfb3c1(b_skipped, var_9aa8051c29247bff) {
  level thread function_6c8683f5decc16a5(self.quest, self.quest.var_8af4bb0185feb88);
  level utility::flag_wait("sst_asey_check" + self.quest.var_8af4bb0185feb88);
}

function private function_25f8a0f2428e72ef(var_af2c5380593e3cfa) {
  trigger = getnoentvolumearray("sst_head_t" + var_af2c5380593e3cfa.var_8af4bb0185feb88, #targetname)[0];

  foreach(var_1057042939a83249 in level.var_15313fda32ee3aa3.var_c9b8f22d382189d6) {
    if(function_bae1e93de3475d00(var_1057042939a83249, trigger)) {
      level thread function_3ab0be95fa1add6f(var_1057042939a83249, var_af2c5380593e3cfa);
      return;
    }
  }
}

function private function_aa7edab10fd240ff(params, quest) {
  var_8af4bb0185feb88 = quest.var_8af4bb0185feb88;
  var_1057042939a83249 = params.var_1057042939a83249;
  var_1057042939a83249 endon(#"hash_773759a7b2a12f60");
  level endon("sst_asey_check" + var_8af4bb0185feb88);
  trigger = getnoentvolumearray("sst_head_t" + var_8af4bb0185feb88, #targetname)[0];

  while(var_1057042939a83249) {
    wait 0.25;

    if(function_bae1e93de3475d00(var_1057042939a83249, trigger)) {
      level thread function_3ab0be95fa1add6f(var_1057042939a83249, quest);
      return;
    }
  }
}

function private function_bae1e93de3475d00(var_1057042939a83249, trigger) {
  if(!var_1057042939a83249) {
    return false;
  }

  if(var_1057042939a83249.var_648eef0ab0822c74) {
    return false;
  }

  var_3947b1b525ba2e12 = trigger.height / 2;

  if(abs(trigger.origin[2] + var_3947b1b525ba2e12 - var_1057042939a83249.origin[2]) < var_3947b1b525ba2e12 && distance2d(var_1057042939a83249.origin, trigger.origin) < trigger.radius) {
    return true;
  }

  return false;
}

function private function_dc87954d200081b8(params, quest) {
  s_loc = utility::getStruct("smtg_drop" + quest.var_8af4bb0185feb88);

  if(distancesquared(params.var_1057042939a83249.origin, s_loc.origin) < 16384) {
    level thread function_6c8683f5decc16a5(quest, quest.var_8af4bb0185feb88);
  }
}

function private function_3ab0be95fa1add6f(var_1057042939a83249, quest) {
  var_1057042939a83249 endon(#"death");
  var_1057042939a83249.e_mover endon(#"death");
  var_1057042939a83249.e_mover notify(#"hash_2da5abc0d9cf41ac");
  level.var_15313fda32ee3aa3.var_c9b8f22d382189d6 = arrayremove(level.var_15313fda32ee3aa3.var_c9b8f22d382189d6, var_1057042939a83249);
  var_1057042939a83249 utility::ent_flag_set("no_grapple");
  var_1057042939a83249 utility::ent_flag_set("mote_in_use");
  var_1057042939a83249 utility::ent_flag_clear("mote_moving");
  var_1057042939a83249.var_648eef0ab0822c74 = 1;
  var_1057042939a83249.var_8af4bb0185feb88 = quest.var_8af4bb0185feb88;
  var_4b1e4a998ff02a3d = utility::getStruct("sst_head_center" + quest.var_8af4bb0185feb88);
  var_1057042939a83249.e_mover moveTo(var_1057042939a83249.e_mover.origin, level.framedurationseconds);
  var_1057042939a83249.e_mover waittill(#"movedone");
  midpoint = (var_1057042939a83249.e_mover.origin + var_4b1e4a998ff02a3d.origin) / 2;
  var_4e9814222418cb9c = anglesToForward(var_4b1e4a998ff02a3d.angles);
  midpoint += var_4e9814222418cb9c * 500;

  if(quest.var_8af4bb0185feb88 == 1) {
    var_db197d9a70d506ca = vectorNormalize(var_4b1e4a998ff02a3d.origin - var_1057042939a83249.e_mover.origin);
    var_8c25e2ba22e36252 = anglestoleft(var_4b1e4a998ff02a3d.angles);
    var_503192e8cdf95142 = vectordot(var_db197d9a70d506ca, var_8c25e2ba22e36252);
    var_3579f5e02afa4a6b = var_503192e8cdf95142 < 0;

    if(var_3579f5e02afa4a6b) {
      midpoint += var_8c25e2ba22e36252 * 250;
    } else {
      midpoint += var_8c25e2ba22e36252 * -250;
    }
  }

  playworldsound(var_4b1e4a998ff02a3d.origin, #"hash_d2992f2770b7cbc4");
  var_1057042939a83249.e_mover utility::function_8001268940441423(var_1057042939a83249.e_mover.origin, var_4b1e4a998ff02a3d.origin, midpoint, 2);
  level utility::flag_set("sst_asey_check" + quest.var_8af4bb0185feb88);
  quest.var_24771607642b3241 = var_1057042939a83249;
  playworldsound(var_4b1e4a998ff02a3d.origin, #"hash_54bd976c5788ec5a");
  earthquake(0.3, 1.75, var_4b1e4a998ff02a3d.origin, 3000);
  playrumbleonposition("zm_scarab_ruins_channel", var_4b1e4a998ff02a3d.origin);

  if(isalive(var_1057042939a83249.eattacker) && isPlayer(var_1057042939a83249.eattacker)) {
    var_892e986fee0a054c = var_1057042939a83249.eattacker getplayerclientnum();
    level thread namespace_b3e3db2c7e23bdfe::function_f6d966d009619667(#"hash_43b59f8411b77104", "ast_aye_ban" + var_892e986fee0a054c, [var_1057042939a83249.eattacker], #"bc_flavor_player_positive", 0.5);
    var_1057042939a83249.eattacker playRumbleOnEntity("artillery_rumble");
  }

  var_1057042939a83249 utility::scriptable_clearparententity();

  if(var_1057042939a83249.e_mover) {
    var_1057042939a83249.e_mover delete();
  }
}

function private function_f456ca0067c51668(quest) {
  zm_save::function_1f44a48caae2acbf();

  if(level utility::flag("sst_made_nice" + quest.var_8af4bb0185feb88)) {
    return;
  }

  var_4b1e4a998ff02a3d = utility::getStruct("sst_head_center" + quest.var_8af4bb0185feb88);
  var_55fd2217798353af = namespace_5d17a4414aff63f6::function_9ff53054c89e44ed(var_4b1e4a998ff02a3d);
  var_55fd2217798353af.var_648eef0ab0822c74 = 1;
  var_55fd2217798353af.var_8af4bb0185feb88 = quest.var_8af4bb0185feb88;
  level.var_15313fda32ee3aa3.var_c9b8f22d382189d6 = arrayremove(level.var_15313fda32ee3aa3.var_c9b8f22d382189d6, var_55fd2217798353af);
  var_55fd2217798353af utility::ent_flag_set("no_grapple");
  var_55fd2217798353af utility::ent_flag_set("mote_in_use");
  var_55fd2217798353af.e_mover bobbing((0, 0, 0), 1, 1);
  quest.var_24771607642b3241 = var_55fd2217798353af;
  var_55fd2217798353af endon(#"death");
  level utility::flag_wait("clean_a_i" + quest.var_8af4bb0185feb88);

  if(var_55fd2217798353af) {
    var_55fd2217798353af thread namespace_5d17a4414aff63f6::clean_up_mote();
  }
}

function private function_780a34106a607456(b_skipped, var_9aa8051c29247bff) {
  level utility::flag_set("sst_asey_check" + self.quest.var_8af4bb0185feb88);

  if(b_skipped || var_9aa8051c29247bff) {
    level thread function_f456ca0067c51668(self.quest);
  }

  level callback::remove(#"hash_3cc6ad69f4fc9bca", &function_aa7edab10fd240ff, self.quest);
  level callback::remove(#"hash_aea7afa2ef607bca", &function_dc87954d200081b8, self.quest);
  level callback::add(#"hash_f66882b6a668fd78", &function_6baf1f5d77bf6133, self.quest);
  var_c810c698cea03d98 = getEnt("sat_zm_temple_head_0" + self.quest.var_8af4bb0185feb88, #targetname);
  var_c810c698cea03d98 setscriptablepartstate("vfx", "on");
  var_c810c698cea03d98 setscriptablepartstate("anim", "open");
  var_2aee665bcee5655d = function_d5bf4e46538abb4e(self.quest.var_8af4bb0185feb88);
  setareaswaphint("areaswap_" + var_2aee665bcee5655d, var_2aee665bcee5655d + "_un_corrupted");
}

function private function_12b23b42ec2ce079(b_skipped, var_9aa8051c29247bff) {
  level thread function_6c8683f5decc16a5(self.quest, self.quest.var_8af4bb0185feb88);
  level utility::flag_wait("sst_made_nice" + self.quest.var_8af4bb0185feb88);
}

function private function_6baf1f5d77bf6133(params, quest) {
  if(params.var_1057042939a83249.var_648eef0ab0822c74 && params.var_1057042939a83249.var_8af4bb0185feb88 == quest.var_8af4bb0185feb88 && !level utility::flag("sst_made_nice" + quest.var_8af4bb0185feb88)) {
    level utility::flag_set("sst_made_nice" + quest.var_8af4bb0185feb88);
    player = params.attacker;

    if(isalive(player) && isPlayer(player)) {
      var_892e986fee0a054c = player getplayerclientnum();
      level thread function_8322da3519668c52(var_892e986fee0a054c, player);
    } else {
      level utility::flag_set("sst_made_nice_all_vo_done");
    }

    params.var_1057042939a83249.var_648eef0ab0822c74 = undefined;
    params.var_1057042939a83249 thread namespace_5d17a4414aff63f6::clean_up_mote();
  }
}

function function_8322da3519668c52(var_892e986fee0a054c, player) {
  wait 5;

  if(isalive(player)) {
    namespace_b3e3db2c7e23bdfe::function_f6d966d009619667(#"hash_672cbde20ef145c0", "cln_str_ban" + var_892e986fee0a054c, [player], #"bc_flavor_player_positive", 2.75);
  }

  if(level utility::flag("sst_made_nice_all")) {
    level utility::flag_set("scarab_mq_vo_playing");
    zm_quest::function_d5ef98341fd6a057([#"hash_95d77540e977b77"]);
    level utility::flag_clear("scarab_mq_vo_playing");
    level utility::flag_set("sst_made_nice_all_vo_done");
  }
}

function private function_16f58e3401634be1(quest, var_9aa8051c29247bff) {
  var_8af4bb0185feb88 = quest.var_8af4bb0185feb88;
  activateworldevent("we_sat_scarab_temple_head" + var_8af4bb0185feb88);
  var_c810c698cea03d98 = getEnt("sat_zm_temple_head_0" + var_8af4bb0185feb88, #targetname);
  playworldsound(var_c810c698cea03d98.origin, #"hash_1cdbf8a8d3835adc");

  if(!var_9aa8051c29247bff) {
    wait 0.25;

    foreach(player in level.players) {
      player playrumblelooponentity("damage_heavy");
      player earthquakeforplayer(0.4, 1, player.origin, 1024);
      player playlocalsound(#"hash_c8fa384ebfb97dde");
    }
  }

  var_c810c698cea03d98 setscriptablepartstate("vfx", "off");

  if(!var_9aa8051c29247bff) {
    wait 2;

    foreach(player in level.players) {
      player thread zm_utility::function_9cf333522f114129(3.5, 0.5, undefined, 1, 1);
    }
  }

  var_c810c698cea03d98 thread function_d18c3c787791f97d();

  if(!var_9aa8051c29247bff) {
    level thread zm_quest::function_943d56a5fe5194de(1, undefined, 1);
    wait 0.5;
  }

  if(level utility::flag("temple_channeling_" + var_8af4bb0185feb88)) {
    namespace_b3e3db2c7e23bdfe::function_ae4e63665a224e18(var_8af4bb0185feb88);
    level thread namespace_b3e3db2c7e23bdfe::function_2e13329220d4ddf5();
  }

  var_2aee665bcee5655d = function_d5bf4e46538abb4e(var_8af4bb0185feb88);
  setareaswapstate("areaswap_" + var_2aee665bcee5655d, var_2aee665bcee5655d + "_un_corrupted");
  setglobalsoundcontext("zm_scarab_corruption", var_2aee665bcee5655d + "_un_corrupted");
  level musicbank_utility::function_5aca66c390aa347d(level.players, hashcat(#"hash_4bb41050af6aa99e", var_2aee665bcee5655d));
  function_f1b22571465ab9b9(var_8af4bb0185feb88, 0);
  var_7070cd607705a84e = getEnt("tmp_wall_" + var_8af4bb0185feb88, #targetname);
  var_7070cd607705a84e show();
  var_7070cd607705a84e setscriptablepartstate("damage", "0p");
  var_a5c26dde2aacc3b = getentitylessscriptablearray("tmp_wall_dest" + var_8af4bb0185feb88, #script_noteworthy)[0];
  var_a5c26dde2aacc3b setscriptablepartstate("vfx", "off");

  if(quest.var_4f4b09cec0cfa5b6) {
    quest.var_4f4b09cec0cfa5b6 freescriptable();
  }

  if(var_8af4bb0185feb88 == 3) {
    level function_29ebbd8a53ed898b();
    var_eb4235a7c5015dd7 = (3081.5, 1738.25, 1645.75);
    var_c6933f6c8afc036b = 5;
    var_a3e0f14cb5e96afa = 12;
    level zm_sat_scarab::function_14c2f6686d9e89d6(var_eb4235a7c5015dd7, var_c6933f6c8afc036b, var_a3e0f14cb5e96afa);
  }

  wait 0.5;

  foreach(player in level.players) {
    player stoprumble("damage_heavy");
  }

  if(quest.var_24771607642b3241) {
    quest.var_24771607642b3241.var_648eef0ab0822c74 = undefined;
    quest.var_24771607642b3241 thread namespace_5d17a4414aff63f6::clean_up_mote();
  }

  iprintlnbold("<dev string:x7c>" + var_8af4bb0185feb88 + "<dev string:x84>");

  if(level.var_26112dbbdc1ccb65.var_a1b2e808da2bc982 < 4) {
    if(!var_9aa8051c29247bff) {
      level thread zm_quest::function_317ab028e5aff982();
      level.var_26112dbbdc1ccb65.var_a1b2e808da2bc982++;
      level thread function_6c8683f5decc16a5(undefined, level.var_26112dbbdc1ccb65.var_a1b2e808da2bc982);
    }

    return;
  }

  level.var_26112dbbdc1ccb65.var_a1b2e808da2bc982 = undefined;
}

function private function_d18c3c787791f97d() {
  wait 0.5;
  var_75913acdf8d8a3fb = getentarrayinradius("grenade", "classname", self.origin, 800);

  foreach(fire in var_75913acdf8d8a3fb) {
    level thread molotov::molotov_cleanup_pool(fire, 1);
  }
}

function private function_29ebbd8a53ed898b() {
  profilestart();
  var_e9458ca76d33885 = getEnt("dravakar_temple_wall", #targetname);
  var_e9458ca76d33885 setModel(%"hash_631df7401c9a2081");
  var_d9540233758f3e26 = getEntArray("me_pillar", #targetname);

  foreach(pillar in var_d9540233758f3e26) {
    if(!pillar.script_parameters) {
      continue;
    }

    switch (int(pillar.script_parameters)) {
      case 1:
        pillar setModel(%"hash_684fffff37f4c268");
        break;
      case 2:
        pillar setModel(%"hash_687a01b23eba5775");
        break;
      case 3:
        pillar setModel(%"hash_7b6f29dc023bff8e");
        break;
      case 4:
        pillar setModel(%"hash_6fa4328ec6cd6feb");
        break;
      default:
        pillar setModel(%"hash_706e14db073563df");
        break;
    }

    var_e6acc5a20ae64a88 = getEnt(pillar.target, #targetname);

    if(var_e6acc5a20ae64a88) {
      var_e6acc5a20ae64a88 setModel(%"hash_39bd529c1a911049");
    }
  }

  var_12d590bdbd2ec9f8 = getEnt("sv_pillar_platform", #targetname);
  var_12d590bdbd2ec9f8 setModel(%"hash_57bc69cdd7e68bad");

  if(level.var_b23ac8fd1c2b70e6.var_87f5f6d1b57915b5) {
    level.var_b23ac8fd1c2b70e6.var_87f5f6d1b57915b5 freescriptable();
  }

  profilestop();
}

function private function_9f5cb77e21d0a47a(b_skipped, var_9aa8051c29247bff) {
  level utility::flag_set("sst_made_nice" + self.quest.var_8af4bb0185feb88);
  level thread function_16f58e3401634be1(self.quest, var_9aa8051c29247bff);

  if(b_skipped || var_9aa8051c29247bff) {
    level utility::flag_set("clean_a_i" + self.quest.var_8af4bb0185feb88);
  }
}

function private function_342f15003e07e275() {
  if(!level zm_quest::function_b0a5181ebe7bb905()) {
    return;
  }

  zm_save::function_1f44a48caae2acbf();
  level utility::flag_wait("mq_tmp_guidance_go");
  waitframe();
  level thread function_1e9930ea76bbb507();
  level thread zm_quest::function_317ab028e5aff982();
  level thread zm_quest::start_quest(#"hash_2d753cdc71ad3528");
  level.var_26112dbbdc1ccb65.var_a1b2e808da2bc982 = 1;

  if(zm_save::function_1dda3554974a999e()) {
    level thread function_e4c19033abe09b4();
  } else {
    level thread function_6c8683f5decc16a5(undefined, 1);
  }

  level utility::flag_wait("nexus_platforms_aligned");
  level thread zm_quest::function_ad7936cf139a7fd7(15);
}

function private function_e4c19033abe09b4() {
  wait 6;
  level thread function_6c8683f5decc16a5(undefined, level.var_26112dbbdc1ccb65.var_a1b2e808da2bc982);
}

function private function_6c8683f5decc16a5(quest, var_8af4bb0185feb88, var_3471316e3ec32d4a) {
  if(level utility::flag("directed_ring_sequence_in_progress")) {
    return;
  }

  function_5351a16854ff2f62(quest, var_8af4bb0185feb88, var_3471316e3ec32d4a);
}

function private function_5351a16854ff2f62(quest, var_8af4bb0185feb88, var_3471316e3ec32d4a) {
  self notify(#"hash_6f0f630d645feae3");
  self endon(#"hash_6f0f630d645feae3");
  zm_save::function_1f44a48caae2acbf();

  if(!level zm_quest::function_b0a5181ebe7bb905()) {
    return;
  }

  if(!level.var_b23ac8fd1c2b70e6.completed) {
    return;
  }

  if(level.var_26112dbbdc1ccb65.completed) {
    return;
  }

  if(!level.var_26112dbbdc1ccb65.var_a1b2e808da2bc982) {
    return;
  }

  if(var_8af4bb0185feb88 > 4) {
    return;
  }

  level utility::flag_wait("mq_tmp_guidance_go");

  if(!quest) {
    var_2aee665bcee5655d = function_d5bf4e46538abb4e(var_8af4bb0185feb88);
    quest = zm_quest::get_quest(hashcat(#"hash_5267022c69306b07", var_2aee665bcee5655d));
  }

  if(!isDefined(var_8af4bb0185feb88)) {
    var_8af4bb0185feb88 = quest.var_8af4bb0185feb88;
  }

  if(zm_save::function_fcccc3d2a616b1c7() && quest.completed && var_8af4bb0185feb88 == level.var_26112dbbdc1ccb65.var_a1b2e808da2bc982) {
    level.var_26112dbbdc1ccb65.var_a1b2e808da2bc982++;
    level thread function_6c8683f5decc16a5(undefined, level.var_26112dbbdc1ccb65.var_a1b2e808da2bc982);
    return;
  }

  if(getdvarint(@ "hash_3f250537cd05c93e", 0) == 3) {
    level.var_26112dbbdc1ccb65.var_a1b2e808da2bc982 = var_8af4bb0185feb88;
  }

  if(var_8af4bb0185feb88 != level.var_26112dbbdc1ccb65.var_a1b2e808da2bc982) {
    return;
  }

  level.var_26112dbbdc1ccb65.var_dc7db1610a4d9251 = 0;

  if(zm_save::function_fcccc3d2a616b1c7()) {
    level utility::flag_wait("tmp_align_id_ready");

    if(level.var_26112dbbdc1ccb65.var_d262521be8963583) {
      level utility::flag_wait("temple_channeling_id_flag_set");
    }
  }

  if(quest.var_7be076c9078045aa == -1) {
    level thread zm_quest::start_quest(hashcat(#"hash_5267022c69306b07", var_2aee665bcee5655d ?? function_d5bf4e46538abb4e(var_8af4bb0185feb88)));
    waitframe();
    level thread function_6c8683f5decc16a5(quest, var_8af4bb0185feb88);
    return;
  }

  var_f1fda4194b5323db = quest.steps[quest.var_7be076c9078045aa];

  if(var_f1fda4194b5323db.ref == #"hash_4083e7c6ea8cbc8") {
    if(!level utility::flag("temple_channeling_" + var_8af4bb0185feb88)) {
      if(level utility::flag("nexus_platforms_moving")) {
        level thread zm_quest::update_guidance([[]], #"hash_f7e08be41d80e326", #"hash_48cced3e02723650", 1);
        level utility::flag_waitopen("nexus_platforms_moving");
        level thread function_6c8683f5decc16a5(quest, var_8af4bb0185feb88);
      } else {
        level utility::flag_set("directed_ring_sequence_in_progress");

        if(var_8af4bb0185feb88 == 1) {
          var_81356de851c8f173 = [2, 3, 3];
        } else if(var_8af4bb0185feb88 == 3) {
          var_81356de851c8f173 = [1, 1, 2, 2, 3, 3];
        } else {
          var_81356de851c8f173 = [1, 2, 3];
        }

        foreach(var_8ff12f2d202531c5 in var_81356de851c8f173) {
          level.var_26112dbbdc1ccb65.var_dc7db1610a4d9251 = var_8ff12f2d202531c5;
          var_841dac5640eb3f41 = function_f511714cf373169e(var_8ff12f2d202531c5);
          var_841dac5640eb3f41.interact_hint_callback = &namespace_b3e3db2c7e23bdfe::function_62f7d623ba1c37ad;
          marker = function_6f838df31b957c7d(var_8ff12f2d202531c5);
          var_5b26823cf1b5c5fc = [[marker, 10]];
          level thread zm_quest::update_guidance(var_5b26823cf1b5c5fc, #"hash_f7e08be41d80e326", #"hash_62732f7fa2873332", 1);
          level utility::flag_wait("forge_lever_" + var_8ff12f2d202531c5);
          var_841dac5640eb3f41.interact_hint_callback = undefined;
          level.var_26112dbbdc1ccb65.var_dc7db1610a4d9251 = 0;
          level thread zm_quest::update_guidance([[]], #"hash_f7e08be41d80e326", #"hash_48cced3e02723650", 1);
          level utility::flag_waitopen("forge_lever_" + var_8ff12f2d202531c5);
        }

        level.var_26112dbbdc1ccb65.var_dc7db1610a4d9251 = 0;
        level utility::flag_wait("temple_channeling_" + var_8af4bb0185feb88);
        level utility::flag_clear("directed_ring_sequence_in_progress");
        level thread function_6c8683f5decc16a5(quest, var_8af4bb0185feb88);
      }
    } else if(!level utility::flag("sst_deto_check" + var_8af4bb0185feb88)) {
      if(!level utility::flag("totes_totes_dropped" + var_8af4bb0185feb88) && !level utility::flag("totes_check_check" + var_8af4bb0185feb88) && !level utility::flag("totes_plop_hop" + var_8af4bb0185feb88)) {
        if(var_8af4bb0185feb88 == 1) {
          level childthread function_dd6ac16d2127e7e3(quest, var_3471316e3ec32d4a);
          return;
        }

        var_5b26823cf1b5c5fc = function_47bcdaba1e9f702b(var_8af4bb0185feb88, quest);

        if(var_8af4bb0185feb88 == 4 && !var_5b26823cf1b5c5fc.size) {
          level thread zm_quest::update_guidance(undefined, #"hash_e01621c22e6f07ca", #"hash_4a672453c726a415", 1);
          level utility::flag_set("guidance_waiting_on_motes");
          return;
        }

        var_3fb65a129e9cbad8 = hashcat(#"hash_c2a607000c19d82e", var_8af4bb0185feb88);
        level thread zm_quest::update_guidance(var_5b26823cf1b5c5fc, #"hash_f7e08be41d80e326", var_3fb65a129e9cbad8, 1);

        if(var_8af4bb0185feb88 == 4) {
          var_3471316e3ec32d4a = quest.var_5af2cbc69e285173 ?? 0;
        }

        if(var_3471316e3ec32d4a) {
          level thread zm_quest::function_9f49b2a045ece8ae(var_3471316e3ec32d4a, 1, #"hash_f7e08be41d80e326", var_3fb65a129e9cbad8);
        }
      } else if(!level utility::flag("totes_check_check" + var_8af4bb0185feb88) && !level utility::flag("totes_plop_hop" + var_8af4bb0185feb88)) {
        if(var_8af4bb0185feb88 == 1) {
          level childthread function_dd6ac16d2127e7e3(quest, var_3471316e3ec32d4a);
          return;
        }

        wait 1;

        if(level utility::flag("totes_check_check" + var_8af4bb0185feb88)) {
          level thread function_6c8683f5decc16a5(quest, var_8af4bb0185feb88);
        } else {
          var_5b26823cf1b5c5fc = [[quest.var_afb5cbe7d5f3c552, 16]];
          level thread zm_quest::update_guidance(var_5b26823cf1b5c5fc, #"hash_f7e08be41d80e326", #"hash_e6b8a1d8fd7d182", 1);
        }
      } else if(var_8af4bb0185feb88 == 1 && level utility::flag("WW_A_P_IN_USE")) {
        level childthread function_dd6ac16d2127e7e3(quest, var_3471316e3ec32d4a);
        return;
      } else {
        if(var_8af4bb0185feb88 == 1) {
          foreach(player in level.players) {
            player zm_quest::function_fba942a1cfd85f5d(0, 0, #"hash_f7e08be41d80e326", #"hash_43046bb19a792b16");
            player zm_quest::function_fb3af5600f6a9441(0, 0, #"hash_f7e08be41d80e326", #"hash_43046bb19a792b16");
          }
        }

        function_22b574a3954c779(var_8af4bb0185feb88);
      }
    } else if(!level utility::flag("sst_brch_check" + var_8af4bb0185feb88)) {
      while(!level.var_26112dbbdc1ccb65.var_5b9b05b7c51f4c0d[var_8af4bb0185feb88]) {
        waitframe();
      }

      if(!isai(level.var_26112dbbdc1ccb65.var_5b9b05b7c51f4c0d[var_8af4bb0185feb88])) {
        var_5b26823cf1b5c5fc = [[level.var_26112dbbdc1ccb65.var_5b9b05b7c51f4c0d[var_8af4bb0185feb88], 32]];
        level thread zm_quest::update_guidance(var_5b26823cf1b5c5fc, #"hash_f7e08be41d80e326", #"hash_fd655eb5c4e645ac", 1);
        return;
      }

      var_1777cbfd2b77a9a2 = function_af9bf37e33af7640(var_8af4bb0185feb88);
      var_5b26823cf1b5c5fc = [[level.var_26112dbbdc1ccb65.var_5b9b05b7c51f4c0d[var_8af4bb0185feb88], 75], [var_1777cbfd2b77a9a2, 64]];
      level thread zm_quest::update_guidance(var_5b26823cf1b5c5fc, #"hash_f7e08be41d80e326", #"hash_f242c817274f2c49", 1);
    } else if(!level utility::flag("sst_unfo_check" + var_8af4bb0185feb88)) {
      var_a41d5473eec1971b = hashcat(#"hash_808f59896af3298e", var_8af4bb0185feb88);
      zm_quest::function_9f49b2a045ece8ae(quest.var_2bb17d5d51b95136 ?? var_3471316e3ec32d4a, 1, #"hash_f7e08be41d80e326", var_a41d5473eec1971b);
      var_661e462f7b3cb600 = utility::getStruct("mana_focus_" + var_8af4bb0185feb88);
      var_5b26823cf1b5c5fc = [[var_661e462f7b3cb600, 32]];
      level thread zm_quest::update_guidance(var_5b26823cf1b5c5fc, #"hash_f7e08be41d80e326", var_a41d5473eec1971b, 1);
    } else if(!level utility::flag("sst_rafo_check" + var_8af4bb0185feb88)) {
      var_661e462f7b3cb600 = utility::getStruct("mana_focus_" + var_8af4bb0185feb88);
      var_5b26823cf1b5c5fc = [[var_661e462f7b3cb600]];
      level thread zm_quest::update_guidance(var_5b26823cf1b5c5fc, #"hash_f7e08be41d80e326", #"hash_11dc5fff52517279", 1);
    }

    return;
  }

  if(var_f1fda4194b5323db.ref == #"hash_2a52fc76d7af7324") {
    var_661e462f7b3cb600 = utility::getStruct("mana_focus_" + var_8af4bb0185feb88);

    if(!quest.var_ef8cbb72c318b7a.var_a98b32c9a9122957) {
      var_70443eb0c5220d9e = getEnt("tmp_wall_" + var_8af4bb0185feb88, #targetname);

      if(!var_70443eb0c5220d9e.var_9efa65b12b9a167f) {
        var_70443eb0c5220d9e.var_9efa65b12b9a167f = var_70443eb0c5220d9e.origin + anglestoup(var_70443eb0c5220d9e.angles) * 75 + anglestoright(var_70443eb0c5220d9e.angles) * 75;
      }

      var_5b26823cf1b5c5fc = [[var_70443eb0c5220d9e.var_9efa65b12b9a167f]];
      level thread zm_quest::update_guidance(var_5b26823cf1b5c5fc, #"hash_f7e08be41d80e326", #"hash_e10288ae18df8a60", 1);
    } else {
      level zm_quest::function_9f49b2a045ece8ae(quest.var_ef8cbb72c318b7a.var_a47d6e5a55aa75e6 ?? var_3471316e3ec32d4a, 1, #"hash_f7e08be41d80e326", #"hash_6497daec63732ada");
      var_5b26823cf1b5c5fc = [[var_661e462f7b3cb600, 0, sqrt(262144)]];
      level thread zm_quest::update_guidance(var_5b26823cf1b5c5fc, #"hash_f7e08be41d80e326", #"hash_6497daec63732ada", 1);
    }

    return;
  }

  if(var_f1fda4194b5323db.ref == #"hash_f3d8ef36d9a2b47b") {
    if(level utility::flag("sst_devi_lodo" + var_8af4bb0185feb88) && !quest.var_4f4b09cec0cfa5b6 utility::ent_flag("souls_all_dead")) {
      var_5b26823cf1b5c5fc = function_a62f2cff18ee8a9b(quest.var_4f4b09cec0cfa5b6.var_14b016fe8b256eed, 64);
      level thread zm_quest::update_guidance(var_5b26823cf1b5c5fc, #"hash_f7e08be41d80e326", #"hash_aeb76ee64b814b0d", 1);
    } else {
      var_5b26823cf1b5c5fc = [[quest.var_4f4b09cec0cfa5b6, 100]];
      level thread zm_quest::update_guidance(var_5b26823cf1b5c5fc, #"hash_f7e08be41d80e326", #"hash_32474768eee72e3a", 1);
    }

    return;
  }

  if(var_f1fda4194b5323db.ref == #"hash_43b59f8411b77104") {
    s_loc = utility::getStruct("smtg_drop" + var_8af4bb0185feb88);
    var_5cc9cd0089f13b5f = function_ca5b72435e083184();
    var_69920889d77b6206 = utility::get_array_of_closest(s_loc.origin, var_5cc9cd0089f13b5f, undefined, 1, 128);

    if(!var_69920889d77b6206.size) {
      if(var_5cc9cd0089f13b5f.size < 1) {
        level thread zm_quest::update_guidance(undefined, #"hash_e01621c22e6f07ca", #"hash_4a672453c726a415", 1);
        level utility::flag_set("guidance_waiting_on_motes");
        return;
      }

      var_1057042939a83249 = utility::get_array_of_closest(s_loc.origin, var_5cc9cd0089f13b5f, undefined, 1)[0];
      var_5b26823cf1b5c5fc = [[s_loc, 0, 128], [var_1057042939a83249.e_mover, 32]];
      level thread zm_quest::update_guidance(var_5b26823cf1b5c5fc, #"hash_f7e08be41d80e326", #"hash_e03da320f7987c18", 1);
      var_1057042939a83249 utility::waittill_any("mote_in_forge", "mote_in_dig_pile", "clean_up_mote", "death");
      level thread function_6c8683f5decc16a5(quest, var_8af4bb0185feb88);
    } else {
      foreach(var_1057042939a83249 in var_69920889d77b6206) {
        if(!var_1057042939a83249 utility::ent_flag("no_grapple") && !var_1057042939a83249 utility::ent_flag("mote_in_use") && !var_1057042939a83249.var_648eef0ab0822c74) {
          var_1cfd0abd9cbe44da = var_1057042939a83249;
          break;
        }
      }

      if(!var_1cfd0abd9cbe44da) {
        foreach(var_1057042939a83249 in var_69920889d77b6206) {
          var_1057042939a83249 thread namespace_5d17a4414aff63f6::clean_up_mote();
        }

        level thread function_6c8683f5decc16a5(quest, var_8af4bb0185feb88);
        return;
      }

      var_1cfd0abd9cbe44da utility::ent_flag_set("no_grapple");
      var_1cfd0abd9cbe44da setscriptablepartstate("usable", "off");
      var_1cfd0abd9cbe44da notify(#"clean_up_mote");
      var_5b26823cf1b5c5fc = [[var_1cfd0abd9cbe44da, 32]];
      level thread zm_quest::update_guidance(var_5b26823cf1b5c5fc, #"hash_f7e08be41d80e326", #"hash_d2bc2a3235901a69", 1);
    }

    return;
  }

  if(var_f1fda4194b5323db.ref == #"hash_672cbde20ef145c0") {
    if(!level utility::flag("its_raining")) {
      level utility::flag_set("call_the_rains");
      level thread zm_quest::update_guidance(undefined, #"hash_f7e08be41d80e326", #"hash_e717e9ef4d229ab3", 1);
      level thread function_e3a1b4c2556d15ee(quest, var_8af4bb0185feb88, 0);
      return;
    }

    level thread function_e3a1b4c2556d15ee(quest, var_8af4bb0185feb88, 1);

    if(!level namespace_e9c7b42a427c6c3a::function_fa42c671f89f2b5() && !level namespace_e9c7b42a427c6c3a::function_635a6a03916a35f0()) {
      var_e1441f8f025073e9 = [];
      var_2fbc96d32f8ab341 = 0;

      foreach(Brazier in level.var_790317d5e6e353b3.var_c6b9e23aac03b4d0) {
        if(Brazier utility::ent_flag("is_lit")) {
          var_2fbc96d32f8ab341 = 1;
          var_e1441f8f025073e9[var_e1441f8f025073e9.size] = Brazier;
        }
      }

      if(!var_2fbc96d32f8ab341) {
        var_5b26823cf1b5c5fc = [[level.var_db52bcfd04d45a7a[0].var_370acb837a3a86c3, 64]];
        level thread zm_quest::update_guidance(var_5b26823cf1b5c5fc, #"hash_f7e08be41d80e326", #"hash_9676888e32da55df", 1);

        while(!level.var_790317d5e6e353b3.var_c6b9e23aac03b4d0[0] utility::ent_flag("is_lit") && !level.var_790317d5e6e353b3.var_c6b9e23aac03b4d0[1] utility::ent_flag("is_lit")) {
          utility::array_any_wait(level.var_790317d5e6e353b3.var_c6b9e23aac03b4d0, "is_lit");
        }

        level thread function_6c8683f5decc16a5(quest, var_8af4bb0185feb88);
      } else {
        var_5b26823cf1b5c5fc = function_a62f2cff18ee8a9b(var_e1441f8f025073e9, 48);
        level thread zm_quest::update_guidance(var_5b26823cf1b5c5fc, #"hash_f7e08be41d80e326", #"hash_c34c8d55737239ce", 1);
        level utility::waittill_any("cosmic_usurped_power_deployed", "usurped_power_deployed");
        level thread function_6c8683f5decc16a5(quest, var_8af4bb0185feb88);
      }

      return;
    }

    s_loc = utility::getStruct("sst_head_center" + var_8af4bb0185feb88);
    var_5b26823cf1b5c5fc = [[s_loc, 32]];
    level thread zm_quest::update_guidance(var_5b26823cf1b5c5fc, #"hash_f7e08be41d80e326", #"hash_eaec7a552da9d1ea", 1);
  }
}

function private function_1e9930ea76bbb507() {
  level endon(#"sst_made_nice_all");

  while(!level utility::flag("sst_made_nice_all")) {
    level utility::flag_wait("guidance_waiting_on_motes");
    level waittill(#"hash_6d92532e6d7f196d");
    level utility::flag_clear("guidance_waiting_on_motes");
    level thread function_6c8683f5decc16a5(undefined, level.var_26112dbbdc1ccb65.var_a1b2e808da2bc982);
  }
}

function private function_af9bf37e33af7640(var_8af4bb0185feb88) {
  if(var_8af4bb0185feb88 == 1 || var_8af4bb0185feb88 == 2) {
    str_id = "_a";
  } else {
    str_id = "_b";
  }

  var_2747e0528b1f176 = utility::getStructArray("stone_titan_trap");

  foreach(var_6469c1e4d3ac4060 in var_2747e0528b1f176) {
    if(str_id == var_6469c1e4d3ac4060.script_label) {
      return var_6469c1e4d3ac4060.var_8cb293bbcf96b67[0];
    }
  }
}

function private function_e3a1b4c2556d15ee(quest, var_8af4bb0185feb88, var_b4c4afbc58905e78) {
  self notify(#"hash_e95c4a0e7297121f");
  self endon(#"hash_e95c4a0e7297121f");
  level endon("sst_made_nice" + var_8af4bb0185feb88);

  if(var_b4c4afbc58905e78) {
    level utility::flag_waitopen("its_raining");
  } else {
    level utility::flag_wait("its_raining");
  }

  level thread function_6c8683f5decc16a5(quest, var_8af4bb0185feb88);
}

function private function_ca5b72435e083184() {
  var_5cc9cd0089f13b5f = [];

  foreach(var_1057042939a83249 in level.var_15313fda32ee3aa3.var_c9b8f22d382189d6) {
    if(!var_1057042939a83249 utility::ent_flag("mote_in_use") && !var_1057042939a83249.var_648eef0ab0822c74 && !var_1057042939a83249 utility::ent_flag("mote_in_forge") && !var_1057042939a83249 utility::ent_flag("mote_in_dig_pile")) {
      var_5cc9cd0089f13b5f[var_5cc9cd0089f13b5f.size] = var_1057042939a83249;
    }
  }

  return var_5cc9cd0089f13b5f;
}

function private function_47bcdaba1e9f702b(var_8af4bb0185feb88, quest) {
  if(var_8af4bb0185feb88 == 4) {
    var_8cadf12edbea2e2f = utility::getStruct("main_forge_interact");
    var_69920889d77b6206 = utility::get_array_of_closest(var_8cadf12edbea2e2f.origin, function_ca5b72435e083184(), undefined, 5);
    var_2dd7f51f0fb61b5c = [];

    foreach(var_1057042939a83249 in var_69920889d77b6206) {
      if(var_1057042939a83249 == quest.var_eeb9ebc1ddc515ce) {
        continue;
      }

      var_2dd7f51f0fb61b5c[var_2dd7f51f0fb61b5c.size] = var_1057042939a83249.e_mover;
    }

    return function_a62f2cff18ee8a9b(var_2dd7f51f0fb61b5c, 32);
  } else if(var_8af4bb0185feb88 == 3) {
    info = [level.var_26112dbbdc1ccb65.var_6682e1dfff7abc53];
  } else if(var_8af4bb0185feb88 == 2) {
    level utility::flag_set("call_the_rains");
    info = [];
  }

  return [info];
}

function private function_22b574a3954c779(var_8af4bb0185feb88) {
  foreach(var_64dd719d8f30b958 in level.var_790317d5e6e353b3.var_f0218d7a43516520) {
    if(int(var_64dd719d8f30b958.var_f0b5da46a7827255.script_noteworthy) == var_8af4bb0185feb88) {
      var_5990ce3727e634d1 = var_64dd719d8f30b958.var_f0b5da46a7827255;
      break;
    }
  }

  if(!level utility::flag("totes_plop_hop" + var_8af4bb0185feb88)) {
    var_5b26823cf1b5c5fc = [[var_5990ce3727e634d1, 48]];
    level thread zm_quest::update_guidance(var_5b26823cf1b5c5fc, #"hash_f7e08be41d80e326", #"hash_104d076f72742ba1", 1);
    return;
  }

  if(!level namespace_e9c7b42a427c6c3a::function_fa42c671f89f2b5()) {
    if(!level namespace_e9c7b42a427c6c3a::function_c9d7a7dadf1c7b4e()) {
      if(!level utility::flag("astral_mote_in_forge_area")) {
        var_5cc9cd0089f13b5f = function_ca5b72435e083184();

        if(var_5cc9cd0089f13b5f.size < 1) {
          level thread zm_quest::update_guidance(undefined, #"hash_e01621c22e6f07ca", #"hash_4a672453c726a415", 1);
          level utility::flag_set("guidance_waiting_on_motes");
          return;
        }

        var_1057042939a83249 = utility::get_array_of_closest(level.var_790317d5e6e353b3.var_9d15330b141fe52f.origin, var_5cc9cd0089f13b5f, undefined, 1)[0];
        var_5b26823cf1b5c5fc = [[level.var_790317d5e6e353b3.var_9d15330b141fe52f, 0, 256], [var_1057042939a83249.e_mover, 32]];
        level thread zm_quest::update_guidance(var_5b26823cf1b5c5fc, #"hash_f7e08be41d80e326", #"hash_1671e417066b0f5", 1);
        level utility::flag_wait("astral_mote_in_forge_area");
      }

      var_5b26823cf1b5c5fc = [[level.var_790317d5e6e353b3.var_9d15330b141fe52f, 48]];
      level thread zm_quest::update_guidance(var_5b26823cf1b5c5fc, #"hash_f7e08be41d80e326", #"hash_9676888e32da55df", 1);

      while(!level.var_790317d5e6e353b3.var_c6b9e23aac03b4d0[0] utility::ent_flag("has_cosmic_power") && !level.var_790317d5e6e353b3.var_c6b9e23aac03b4d0[1] utility::ent_flag("has_cosmic_power")) {
        utility::array_any_wait(level.var_790317d5e6e353b3.var_c6b9e23aac03b4d0, "has_cosmic_power");
      }
    }

    var_5b26823cf1b5c5fc = [];

    foreach(Brazier in level.var_790317d5e6e353b3.var_c6b9e23aac03b4d0) {
      if(Brazier utility::ent_flag("is_lit") && Brazier utility::ent_flag("has_cosmic_power")) {
        data = [Brazier, 35, undefined, undefined, undefined, Brazier];
        var_5b26823cf1b5c5fc[var_5b26823cf1b5c5fc.size] = data;
      }
    }

    level thread zm_quest::update_guidance(var_5b26823cf1b5c5fc, #"hash_f7e08be41d80e326", #"hash_edd785fe4106a894", 1);
    level waittill(#"cosmic_usurped_power_deployed");
  }

  level utility::flag_wait_or_timeout("temple_channeling_" + var_8af4bb0185feb88, 5);
  var_5b26823cf1b5c5fc = [[var_5990ce3727e634d1, 32]];
  level thread zm_quest::update_guidance(var_5b26823cf1b5c5fc, #"hash_f7e08be41d80e326", #"hash_fcbc4005ed2f822", 1);
}

function private function_dd6ac16d2127e7e3(quest, var_3471316e3ec32d4a) {
  if(!level utility::flag("WW_A_P_IN_USE")) {
    foreach(player in level.players) {
      player zm_quest::function_fb3af5600f6a9441(0, 0, #"hash_f7e08be41d80e326", #"hash_43046bb19a792b16");
      player zm_quest::function_fba942a1cfd85f5d(0, 0, #"hash_f7e08be41d80e326", #"hash_43046bb19a792b16");
    }

    if(!level.var_b23ac8fd1c2b70e6.var_ed61b9b4608aff05) {
      var_5b26823cf1b5c5fc = [[utility::getStruct("ww_f"), 10]];
      level thread zm_quest::update_guidance(var_5b26823cf1b5c5fc, #"hash_f7e08be41d80e326", #"hash_2b136cdf563b5591", 1);
      level waittill(#"hash_757e941c21c076e5");
    }

    level utility::flag_set("show_hud_for_t1");
    var_5b26823cf1b5c5fc = [[level.var_b23ac8fd1c2b70e6.var_ed61b9b4608aff05, 10]];
    level thread zm_quest::update_guidance(var_5b26823cf1b5c5fc, #"hash_f7e08be41d80e326", #"hash_d9f604148fea3cad", 1);
    level waittill(#"hash_e81b3802874b3c03", player);

    if(player) {
      player utility::ent_flag_wait("WW_PLAYER_IN_A_P_SPACE");
    }

    level thread function_6c8683f5decc16a5(undefined, 1);
    return;
  }

  if(level utility::flag("totes_check_check" + 1)) {
    var_5b26823cf1b5c5fc = [[level.var_b23ac8fd1c2b70e6.var_7ba53ebdc38a4c73, 64]];
    function_99d5717226fa4f01(var_5b26823cf1b5c5fc, #"hash_f931ff63ca0252a0");
    return;
  }

  if(level utility::flag("totes_totes_dropped" + 1)) {
    wait 1;

    if(level utility::flag("totes_check_check" + 1)) {
      level thread function_6c8683f5decc16a5(quest, 1);
    } else {
      var_5b26823cf1b5c5fc = [[quest.var_afb5cbe7d5f3c552, 16]];
      function_99d5717226fa4f01(var_5b26823cf1b5c5fc, #"hash_e6b8a1d8fd7d182");
    }

    return;
  }

  level thread zm_quest::function_9f49b2a045ece8ae(quest.var_e7f54d9d0f760cbc ?? 0, 1, #"hash_f7e08be41d80e326", #"hash_d9f604148fea3cad");
  var_c567c6aa31ee86bf = utility::getStruct("loc_ash_ap_guide");
  var_5b26823cf1b5c5fc = [[var_c567c6aa31ee86bf, 0, 1600]];
  function_99d5717226fa4f01(var_5b26823cf1b5c5fc, #"hash_d9f604148fea3cad");
}

function private function_99d5717226fa4f01(var_5b26823cf1b5c5fc, var_fe0e62bba060478e) {
  level zm_quest::update_guidance(var_5b26823cf1b5c5fc, #"hash_f7e08be41d80e326", var_fe0e62bba060478e, 1);

  foreach(player in level.players) {
    if(!player utility::ent_flag("WW_PLAYER_IN_A_P_SPACE")) {
      level zm_quest::function_38cacc34ddb8431c(player);
      player zm_quest::function_fba942a1cfd85f5d(1, 0, #"hash_f7e08be41d80e326", #"hash_43046bb19a792b16");
      player zm_quest::function_fb3af5600f6a9441(2, 0, #"hash_f7e08be41d80e326", #"hash_43046bb19a792b16");
      continue;
    }

    player setclientomnvar("ui_show_quest_ui_nohud", 1);
    level utility::flag_set("show_hud_for_t1");
    level zm_quest::function_1a1a1e0bd84ac45e(player);
    player thread function_b96e9c997f847e9c();
  }
}

function private function_b96e9c997f847e9c() {
  self notify(#"hash_7973e00968c13d73");
  self endon(#"hash_7973e00968c13d73");
  utility::waittill_any("exit_astral_projection", "finished_exit_astral_projection", "death", "disconnect");
  level utility::flag_waitopen("WW_A_P_IN_USE");
  level thread function_6c8683f5decc16a5(undefined, 1);
}

function private function_6f838df31b957c7d(var_8ff12f2d202531c5) {
  foreach(var_d535990f388a9844 in level.var_26112dbbdc1ccb65.var_bd0720171f444fbe) {
    if(int(var_d535990f388a9844.var_8ff12f2d202531c5) == var_8ff12f2d202531c5) {
      return var_d535990f388a9844;
    }
  }
}

function private function_f511714cf373169e(var_8ff12f2d202531c5) {
  foreach(var_841dac5640eb3f41 in level.var_26112dbbdc1ccb65.var_d38c1e11055bbed4) {
    if(int(var_841dac5640eb3f41.var_8ff12f2d202531c5) == var_8ff12f2d202531c5) {
      return var_841dac5640eb3f41;
    }
  }
}

function private function_a62f2cff18ee8a9b(array, offset) {
  var_5b26823cf1b5c5fc = [];

  if(!isDefined(offset)) {
    offset = 0;
  }

  for(i = 0; i < array.size; i++) {
    marker = [array[i], offset];
    var_5b26823cf1b5c5fc[var_5b26823cf1b5c5fc.size] = marker;
  }

  return var_5b26823cf1b5c5fc;
}

function private function_d5bf4e46538abb4e(var_8af4bb0185feb88) {
  switch (int(var_8af4bb0185feb88)) {
    case 4:
      return "caltheris";
    case 3:
      return "dravakar";
    case 1:
      return "nyxara";
    case 2:
      return "veytharion";
  }
}

function private function_347997091efd0405(params) {
  var_dd1c8aaa9a7db345 = params[0];

  if(var_dd1c8aaa9a7db345 == "c" || var_dd1c8aaa9a7db345 == "caltheris") {
    function_b5cafc715fff157f(%"hash_1c79d7031eae7470", 4);
    return;
  }

  if(var_dd1c8aaa9a7db345 == "d" || var_dd1c8aaa9a7db345 == "dravakar") {
    function_b5cafc715fff157f(%"hash_1c79de031eae8055", 3);
    return;
  }

  if(var_dd1c8aaa9a7db345 == "v" || var_dd1c8aaa9a7db345 == "veytharion") {
    function_b5cafc715fff157f(%"hash_1c79dd031eae7ea2", 2);
    return;
  }

  if(var_dd1c8aaa9a7db345 == "n" || var_dd1c8aaa9a7db345 == "nyxara") {
    function_b5cafc715fff157f(%"hash_1c79dc031eae7cef", 1);
  }
}

function private function_b5cafc715fff157f(str_bundle, var_8af4bb0185feb88) {
  if(level utility::flag("totes_totes_dropped" + var_8af4bb0185feb88)) {
    iprintlnbold("Totem for Temple " + var_8af4bb0185feb88 + " already dropped!");
    return;
  }

  if(level utility::flag("totes_check_check" + var_8af4bb0185feb88)) {
    iprintlnbold("Totem for Temple " + var_8af4bb0185feb88 + " already owned!");
    return;
  }

  spawnoptions = common_item::function_b5f9898fe07a29f9(level.players[0]);
  spawnoptions.critical = 1;
  item = common_item::function_61c2c0251e742ffd(str_bundle, 1, spawnoptions);
  item.info = {
    #flag: "totes_check_check" + var_8af4bb0185feb88, #var_8af4bb0185feb88: var_8af4bb0185feb88, #item: item
  };
  var_f99034f0c8339ef6 = hashcat(#"hash_5267022c69306b07", function_d5bf4e46538abb4e(var_8af4bb0185feb88));
  quest = zm_quest::get_quest(var_f99034f0c8339ef6);
  quest.var_afb5cbe7d5f3c552 = item;
  level utility::flag_set("totes_totes_dropped" + var_8af4bb0185feb88);
  level thread zm_quest::start_quest(var_f99034f0c8339ef6);
  level zm_quest::function_4eefe6de31f5ddab(var_f99034f0c8339ef6, #"totem", 0);

  if(level.var_26112dbbdc1ccb65.var_a1b2e808da2bc982 == var_8af4bb0185feb88) {
    level thread function_6c8683f5decc16a5(quest, var_8af4bb0185feb88);
  }

  level callback::add(#"player_item_pickup", &function_9a8e22688a7c3c11, item.info);
}

function function_bb64bf73f3a5a4a5() {
  devgui::function_9082edeb5db93280("<dev string:x8e>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:xa8>", "<dev string:xc3>", &namespace_9972523f9872e5a4::function_15c042a972d1bd3c);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xcd>", "<dev string:xe9>", &namespace_9972523f9872e5a4::function_596128becdf13eca);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xf4>", "<dev string:xf4>", &function_93341e663217a2d8);
  devgui::function_77df7fe7dd273e10();
  devgui::function_9082edeb5db93280("<dev string:x10a>");
  devgui::function_cd4e263c1f3018ae("<dev string:x127>", "<dev string:x139>", &function_758c34a25f5d7e42);
  devgui::function_cd4e263c1f3018ae("<dev string:x15e>", "<dev string:x16f>", &function_758c34a25f5d7e42);
  devgui::function_cd4e263c1f3018ae("<dev string:x193>", "<dev string:x1a3>", &function_758c34a25f5d7e42);
  devgui::function_cd4e263c1f3018ae("<dev string:x1c6>", "<dev string:x1d4>", &function_758c34a25f5d7e42);
  devgui::function_77df7fe7dd273e10();
}

function private function_758c34a25f5d7e42(params) {
  var_2aee665bcee5655d = params[0];

  if(!isDefined(level.var_9690495c3bccdbc7)) {
    level.var_9690495c3bccdbc7 = [];
  }

  var_e5a762be17622596 = level.var_9690495c3bccdbc7[var_2aee665bcee5655d] ?? 0;
  var_e5a762be17622596 = !var_e5a762be17622596;
  level.var_9690495c3bccdbc7[var_2aee665bcee5655d] = var_e5a762be17622596;
  new_state = var_e5a762be17622596 ? var_2aee665bcee5655d + "<dev string:x1f5>" : var_2aee665bcee5655d + "<dev string:x200>";
  setareaswapstate("<dev string:x20e>" + var_2aee665bcee5655d, new_state);
  setglobalsoundcontext("<dev string:x218>", new_state);

  iprintlnbold("<dev string:x22d>" + var_2aee665bcee5655d + "<dev string:x235>" + new_state);
}

function private function_93341e663217a2d8() {
  a_spawns = utility::getStructArray("<dev string:x23a>");

  foreach(s_spawn in a_spawns) {
    spawnoptions = common_item::function_bc5ff2958b71a708(s_spawn.origin, s_spawn.angles);
    spawnoptions.var_fd47e835523b473f = 1;
    spawnoptions.dropradiusscale = 0;
    spawnoptions.critical = 1;
    item = common_item::function_61c2c0251e742ffd(%"hash_3fc3ad2b4a9d1782", 1, spawnoptions);
    item setscriptablepartstate("<dev string:x259>", "<dev string:x285>");
  }
}

# /