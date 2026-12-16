/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7d7eba89751f6149.gsc
**********************************************/

#using scripts\mp\overlord.gsc;
#using scripts\mp\zm\systems\zm_save.gsc;
#using scripts\mp\zm\maps\zm_sat_hornet\zm_sat_hornet_ee_pew_cs.gsc;
#using scripts\mp\zm\maps\zm_sat_hornet\zm_sat_hornet_murder_holes.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using scripts\mp\zm\systems\zm_vo.gsc;
#using scripts\mp\common\field_upgrades\field_upgrades_aether_shroud.gsc;
#using script_9b5f893c39bde3a;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\callbacks;
#using scripts\common\scriptable;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\damagefeedback;
#using scripts\mp\supers;

#namespace namespace_ff223e72daad7ce7;

function private autoexec __init__system__() {
  system::register(#"hash_5310a8fc4c095678", #"zm_quest", &function_7cf8dacb278a2665, &function_b6be002ded91274c);
}

function private function_7cf8dacb278a2665() {}

function private function_b6be002ded91274c() {
  if(!getdvarint(@ "hash_a7e7c6427056574b", 0) || !getdvarint(@ "hash_d32cc63eab23f4a6", 1)) {
    return;
  }

  namespace_5268a0359f016666::main();
  level utility::flag_wait("zm_quest_initialized");
  level.var_9d2f6e4ba0c68d29 = zm_quest::get_quest(#"hash_bb5b79bb8c7694fb");
  zm_quest::register_quest_step(#"hash_bb5b79bb8c7694fb", #"hash_2e9af64a81a3d87e", &function_2e967af4afa5d5af, &function_f7785578156df6ee);
  level zm_save::function_1f44a48caae2acbf();
  level thread zm_quest::start_quest(#"hash_bb5b79bb8c7694fb");
}

function private function_2e967af4afa5d5af(b_skipped, var_97787b06ac7d7c0f) {
  function_9d2db471728053ab();
  level.var_9d2f6e4ba0c68d29.var_cf81944069002076 = 0;
  level.var_9d2f6e4ba0c68d29.current_level = level zm_quest::function_73720cdf21c3cfd7(#"hash_bb5b79bb8c7694fb", #"hash_994943521dbbbbe2") ?? 1;
  level.var_9d2f6e4ba0c68d29.var_30bf16d33559fc7c = level zm_quest::function_73720cdf21c3cfd7(#"hash_bb5b79bb8c7694fb", #"hash_b08ecaa2d6e6c85c") ?? -3;

  if(level zm_quest::function_73720cdf21c3cfd7(#"hash_bb5b79bb8c7694fb", #"hash_cac5d11d67d8370c")) {
    level utility::flag_set("red_ug_mh");
  }

  if(level zm_quest::function_73720cdf21c3cfd7(#"hash_bb5b79bb8c7694fb", #"hash_4fa4704ef1a8591")) {
    level utility::flag_set("green_ug_mh");
  }

  if(level zm_quest::function_73720cdf21c3cfd7(#"hash_bb5b79bb8c7694fb", #"hash_c03be6365fd7b27c")) {
    level utility::flag_set("yellow_ug_mh");
  }

  if(level zm_quest::function_73720cdf21c3cfd7(#"hash_bb5b79bb8c7694fb", #"hash_837ae6d0662de90a")) {
    level utility::flag_set("white_ug_mh");
  }

  if(var_97787b06ac7d7c0f || b_skipped) {
    return;
  }

  level thread function_80af129f26e82cb();
  level waittill(#"hash_241208e03fc0e66f");
}

function private function_f7785578156df6ee(b_skipped, var_97787b06ac7d7c0f) {
  level utility::flag_set("red_ug_mh");
  level utility::flag_set("green_ug_mh");
  level utility::flag_set("yellow_ug_mh");
  level utility::flag_set("white_ug_mh");
}

function private function_80af129f26e82cb() {
  level.var_9d2f6e4ba0c68d29 endon(#"hash_7466bf971b3e8c15");
  level endon(#"hash_241208e03fc0e66f");
  level utility::flag_wait("scriptables_ready");
  var_2fe9ace9588585d1 = utility::getStruct("mh_root_4", "script_noteworthy");
  var_3fe78358d7a1b87a = getnoentvolumearray("pew_tgtvis", #targetname)[0];
  level.var_9d2f6e4ba0c68d29.var_fd1c4fa8e9a59da2 = var_2fe9ace9588585d1;
  level.var_9d2f6e4ba0c68d29.var_4a5ba87b5bd542ec = utility::getStruct("pew_fir", "targetname");

  while(true) {
    var_2fe9ace9588585d1 waittill(#"trap_activated");
    var_49f7091014d2c59 = level zm_utility::get_round_number();

    if(var_49f7091014d2c59 - level.var_9d2f6e4ba0c68d29.var_30bf16d33559fc7c < 3) {
      var_2fe9ace9588585d1 waittill(#"hash_c8d203172f7b8d10");
      continue;
    }

    if(level utility::flag("upg_rou_ac")) {
      continue;
    }

    level.var_9d2f6e4ba0c68d29.var_743d04722484c84e = spawnscriptable(%"hash_1beadcc526aee79d", level.var_9d2f6e4ba0c68d29.var_4a5ba87b5bd542ec.origin, level.var_9d2f6e4ba0c68d29.var_4a5ba87b5bd542ec.angles);
    level.var_9d2f6e4ba0c68d29.var_743d04722484c84e utility::function_32b24db3127bff40("model", "variable");
    var_3fe78358d7a1b87a thread function_d6609a6ac676d241();
    level.var_9d2f6e4ba0c68d29.var_fd226ba7e2619e49 = 1;
    level scriptable::scriptable_adddamagedcallback(&function_4dfc305f30c62e80);
    var_2fe9ace9588585d1 waittill(#"hash_c8d203172f7b8d10");
    level.var_9d2f6e4ba0c68d29.var_fd226ba7e2619e49 = undefined;
    level scriptable::function_dc174fecebb79952(&function_4dfc305f30c62e80);

    foreach(player in level.players) {
      player setclientomnvar("tgt_vis", 0);
      player.var_47105b9b0385c5b = 0;
    }

    if(level.var_9d2f6e4ba0c68d29.var_743d04722484c84e) {
      level.var_9d2f6e4ba0c68d29.var_743d04722484c84e freescriptable();
      level.var_9d2f6e4ba0c68d29.var_743d04722484c84e = undefined;
    }
  }
}

function private function_d6609a6ac676d241() {
  level.var_9d2f6e4ba0c68d29.var_fd1c4fa8e9a59da2 endon(#"hash_c8d203172f7b8d10");

  while(true) {
    self waittill(#"trigger", ent);

    if(isPlayer(ent)) {
      ent setclientomnvar("tgt_vis", 1);

      if(!ent.var_47105b9b0385c5b) {
        ent.var_47105b9b0385c5b = 1;
        thread function_b9b4aa27a0bf2c8(ent);
      }
    }

    wait 0.1;
  }
}

function private function_b9b4aa27a0bf2c8(player) {
  player endon(#"death_or_disconnect");

  while(level.var_9d2f6e4ba0c68d29.var_fd226ba7e2619e49 && player istouching(self)) {
    wait 0.1;
  }

  player.var_47105b9b0385c5b = 0;
  player setclientomnvar("tgt_vis", 0);
}

function private function_9d2db471728053ab() {
  a_targets = utility::getStructArray("pew_tg");
  var_d32626cdeb758b9f = [];

  foreach(struct in a_targets) {
    struct.neighbors = function_e033c4eacad0606f(struct, a_targets);

    if(struct.script_noteworthy == "tg_star") {
      var_d32626cdeb758b9f[var_d32626cdeb758b9f.size] = struct;
    }
  }

  level.var_9d2f6e4ba0c68d29.var_d32626cdeb758b9f = var_d32626cdeb758b9f;
}

function private function_e033c4eacad0606f(var_ed92d3edd3eded9, var_b71e8eb5d05273e4) {
  valid_neighbors = [];

  foreach(struct in var_b71e8eb5d05273e4) {
    if(struct == var_ed92d3edd3eded9) {
      continue;
    }

    dist_sq = distancesquared(var_ed92d3edd3eded9.origin, struct.origin);
    angle_diff = abs(angleclamp180(var_ed92d3edd3eded9.angles - struct.angles)[1]);

    if(dist_sq < 360000 && angle_diff < 60) {
      valid_neighbors[valid_neighbors.size] = struct;
    }
  }

  return valid_neighbors;
}

function private function_a6194ae41511a3be(var_6694135a711872c9) {
  level.var_9d2f6e4ba0c68d29.var_cf81944069002076 = 1;
  level thread function_485f044c8cc67ae4();
  var_8f5edce8d3aedd2b = function_8d9a5115b3bbdd10(var_6694135a711872c9);
  var_ee7909caacc5059 = function_d4f9615448d035d0(var_6694135a711872c9);
  level scriptable::scriptable_adddamagedcallback(&function_3c8d1a5b739710f9);
  var_5990ce3727e634d1 = utility::array_random(level.var_9d2f6e4ba0c68d29.var_d32626cdeb758b9f);
  var_3cb1e3384c338fbf = undefined;

  for(var_946118863cdf6e44 = 0; var_946118863cdf6e44 < var_ee7909caacc5059; var_946118863cdf6e44++) {
    target = spawnscriptable(%"hash_1beadcc526aee79d", var_5990ce3727e634d1.origin, var_5990ce3727e634d1.angles);
    target setscriptablepartstate("model", "withFX");
    target.var_5990ce3727e634d1 = var_5990ce3727e634d1;
    target.health = 1;
    level.var_9d2f6e4ba0c68d29.current_target = target;
    playsoundatpos(var_5990ce3727e634d1.origin, "evt_orb_spawn");
    var_5b4eff275b24247d = target utility::waittill_any_timeout(var_8f5edce8d3aedd2b, "hit");

    if(var_5b4eff275b24247d == "timeout") {
      if(level.var_9d2f6e4ba0c68d29.var_516c8838b9e0e038) {
        level.var_9d2f6e4ba0c68d29.var_516c8838b9e0e038 playsoundtoplayer("evt_ee_fail_stinger", level.var_9d2f6e4ba0c68d29.var_516c8838b9e0e038);
      }

      level thread overlord::playevent(#"hash_6d152129188fc299", level.players);
      level.var_9d2f6e4ba0c68d29.var_30bf16d33559fc7c = zm_utility::get_round_number() - 2;
      level zm_quest::function_4eefe6de31f5ddab(#"hash_bb5b79bb8c7694fb", #"hash_b08ecaa2d6e6c85c", level.var_9d2f6e4ba0c68d29.var_30bf16d33559fc7c);
      level notify(#"hash_81d516924e71fdd3");
      return;
    }

    var_3cb1e3384c338fbf = var_5990ce3727e634d1;
    var_5990ce3727e634d1 = function_9954b1c7fb57a25b(var_5990ce3727e634d1.neighbors, var_3cb1e3384c338fbf);
  }

  player = level.var_9d2f6e4ba0c68d29.var_516c8838b9e0e038;

  if(player) {
    player playsoundtoplayer("evt_ee_complete_success_stinger", level.var_9d2f6e4ba0c68d29.var_516c8838b9e0e038);
    player function_4de9979ac9498447();
  }

  level thread overlord::playevent(#"hash_691d063111d0f434", level.players);
  level notify(#"hash_81d516924e71fdd3");
  namespace_2a44b5ee81b1439d::function_58f46e59c7861579(level.var_9d2f6e4ba0c68d29.var_fd1c4fa8e9a59da2);
  level thread function_f8853bc20c4a913();

  if(player) {
    player endon(#"disconnect");
    level waittill(#"hash_a95f820df4cd73d1");
    wait 2;
    player thread zm_vo::function_8c1a12974bd11f01("hornet_archery_upgrade", #"bc_flavor_player_positive");
  }
}

function private function_f8853bc20c4a913() {
  level waittill(#"hash_a95f820df4cd73d1");
  level zm_quest::function_4eefe6de31f5ddab(#"hash_bb5b79bb8c7694fb", #"hash_994943521dbbbbe2", level.var_9d2f6e4ba0c68d29.current_level);

  if(level utility::flag("red_ug_mh")) {
    level zm_quest::function_4eefe6de31f5ddab(#"hash_bb5b79bb8c7694fb", #"hash_cac5d11d67d8370c", 1);
  }

  if(level utility::flag("green_ug_mh")) {
    level zm_quest::function_4eefe6de31f5ddab(#"hash_bb5b79bb8c7694fb", #"hash_4fa4704ef1a8591", 1);
  }

  if(level utility::flag("yellow_ug_mh")) {
    level zm_quest::function_4eefe6de31f5ddab(#"hash_bb5b79bb8c7694fb", #"hash_c03be6365fd7b27c", 1);
  }

  if(level utility::flag("white_ug_mh")) {
    level zm_quest::function_4eefe6de31f5ddab(#"hash_bb5b79bb8c7694fb", #"hash_837ae6d0662de90a", 1);
  }

  level.var_9d2f6e4ba0c68d29.current_level++;

  if(level.var_9d2f6e4ba0c68d29.current_level >= 5) {
    level notify(#"hash_241208e03fc0e66f");
  }
}

function private function_485f044c8cc67ae4() {
  level.var_9d2f6e4ba0c68d29 endon(#"hash_7466bf971b3e8c15");
  level waittill(#"hash_81d516924e71fdd3");
  level scriptable::function_dc174fecebb79952(&function_3c8d1a5b739710f9);

  if(level.var_9d2f6e4ba0c68d29.current_target) {
    level.var_9d2f6e4ba0c68d29.current_target freescriptable();
  }

  level.var_9d2f6e4ba0c68d29.var_cf81944069002076 = 0;
}

function private function_3c8d1a5b739710f9(einflictor, eattacker, instance, idamage, idflags, smeansofdeath, objweapon, vdir, vpoint, modelindex, partname) {
  if(!isDefined(instance.type) || getxhashasset(instance.type) != % "hash_1beadcc526aee79d" || instance.b_destroyed) {
    return;
  }

  if(objweapon.basename != "sat_ks_compound_mp") {
    return;
  }

  instance notify(#"hit");

  if(!instance.health) {
    return;
  }

  instance.health -= idamage;
  eattacker damagefeedback::updatehitmarker("standard", instance.health <= 0, 0, 0, undefined);
  instance.b_destroyed = 1;
  playsoundatpos(vpoint, "evt_orb_disappear");
  instance setscriptablepartstate("model", "dest");
  wait 1;

  if(instance) {
    instance freescriptable();
  }
}

function private function_4dfc305f30c62e80(einflictor, eattacker, instance, idamage, idflags, smeansofdeath, objweapon, vdir, vpoint, modelindex, partname) {
  if(instance != level.var_9d2f6e4ba0c68d29.var_743d04722484c84e) {
    return;
  }

  if(eattacker getclientomnvar("tgt_vis") != 1) {
    return;
  }

  if(objweapon.basename != "sat_ks_compound_mp") {
    return;
  }

  if(level.var_9d2f6e4ba0c68d29.var_cf81944069002076) {
    return;
  }

  var_49f7091014d2c59 = zm_utility::get_round_number();

  if(var_49f7091014d2c59 - level.var_9d2f6e4ba0c68d29.var_30bf16d33559fc7c < 3) {
    return;
  }

  level.var_9d2f6e4ba0c68d29.var_30bf16d33559fc7c = var_49f7091014d2c59;
  level zm_quest::function_4eefe6de31f5ddab(#"hash_bb5b79bb8c7694fb", #"hash_b08ecaa2d6e6c85c", var_49f7091014d2c59);
  level.var_9d2f6e4ba0c68d29 thread function_f51acc5638888156(eattacker);
  level.var_9d2f6e4ba0c68d29.var_516c8838b9e0e038 = eattacker;
  function_a6194ae41511a3be(level.var_9d2f6e4ba0c68d29.current_level);
}

function private function_8d9a5115b3bbdd10(var_6694135a711872c9) {
  switch (var_6694135a711872c9) {
    case 4:
      return 5.5;
    case 3:
      return 6.75;
    case 2:
      return 8;
    case 1:
    default:
      return 10;
  }
}

function private function_d4f9615448d035d0(var_6694135a711872c9) {
  switch (var_6694135a711872c9) {
    case 4:
      return 11;
    case 3:
      return 9;
    case 2:
      return 7;
    case 1:
    default:
      return 5;
  }
}

function private function_f51acc5638888156(player) {
  self endon(#"hash_7466bf971b3e8c15");
  player endon(#"disconnect");
  var_5a43faeaf9d6e9c7 = player supers_mp::getcurrentsuper();
  var_c7e81f6060db02a7 = var_5a43faeaf9d6e9c7.staticdata.ref ?? "";
  var_13b0afb11a34451 = player supers_mp::getcurrentsuperpoints();
  player.var_f20215e1fa71682a = undefined;
  player perkpackage::perkpackage_giveimmediate("super_aether_shroud", undefined, undefined, undefined, 1);
  player perkpackage::perkpackage_reset();
  player callback::callback("field_upgrade_edit_notify");
  player supers_mp::givesuperpoints(player supers_mp::getsuperpointsneeded(), undefined, 0);
  player namespace_990f4bbf2f40eb8a::function_c7e691ce4cbee987();
  thread function_36ef3a3d80614dc2();
  self waittill(#"hash_720c35cde726e7db");

  if(player.var_1136ead1ffb2b240) {
    player namespace_990f4bbf2f40eb8a::function_63c791098b816b7();
    waitframe();
  }

  player.var_f20215e1fa71682a = undefined;
  player perkpackage::perkpackage_giveimmediate(var_c7e81f6060db02a7, undefined, undefined, undefined, 1);
  player perkpackage::perkpackage_reset();
  player callback::callback("field_upgrade_edit_notify");

  if(var_13b0afb11a34451 > 0) {
    player supers_mp::givesuperpoints(var_13b0afb11a34451, undefined, 0);
  }

  level.var_9d2f6e4ba0c68d29.var_516c8838b9e0e038 = undefined;
}

function private function_36ef3a3d80614dc2() {
  self endon(#"hash_720c35cde726e7db");
  level waittill(#"hash_81d516924e71fdd3");
  self notify(#"hash_720c35cde726e7db");
}

function private function_8d702130eed2466a() {
  self endon(#"hash_720c35cde726e7db");
  level.var_9d2f6e4ba0c68d29.var_fd1c4fa8e9a59da2 waittill(#"hash_c8d203172f7b8d10");
  self notify(#"hash_720c35cde726e7db");
}

function private function_4de9979ac9498447() {
  weapon = self getcurrentweapon();

  if(weapon.basename == "sat_ks_compound_mp") {
    self givemaxammo(weapon);
  }
}

function private function_9954b1c7fb57a25b(var_62dcf627c64229a9, var_3cb1e3384c338fbf) {
  if(!isDefined(var_3cb1e3384c338fbf) || var_62dcf627c64229a9.size <= 1) {
    return utility::array_random(var_62dcf627c64229a9);
  }

  var_a51745d4a4e571c5 = [];

  foreach(neighbor in var_62dcf627c64229a9) {
    if(neighbor != var_3cb1e3384c338fbf) {
      var_a51745d4a4e571c5[var_a51745d4a4e571c5.size] = neighbor;
    }
  }

  if(var_a51745d4a4e571c5.size > 0) {
    return utility::array_random(var_a51745d4a4e571c5);
  }

  return utility::array_random(var_62dcf627c64229a9);
}