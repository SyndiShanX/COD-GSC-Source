/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_166e29fad5c440bd.gsc
**********************************************/

#using scripts\mp\zm\systems\zm_save.gsc;
#using script_16ea1b94f0f381b3;
#using scripts\mp\zm\systems\zm_ncfdpedestal.gsc;
#using scripts\mp\zm\systems\agent_manager.gsc;
#using scripts\common\intel.gsc;
#using scripts\mp\interaction.gsc;
#using script_4c1c79908638037;
#using scripts\mp\zm\systems\zm_round_spawning.gsc;
#using scripts\mp\zm\systems\zm_vo.gsc;
#using scripts\mp\anim_scene.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\mp\zm\systems\zm_round_logic.gsc;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\scene;
#using scripts\common\scriptable;
#using scripts\common\system;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\damagefeedback;
#using scripts\mp\equipment;
#using scripts\mp\loot\common_item;

#namespace namespace_ee8697d56e01d061;

function private autoexec __init__system__() {
  system::register(#"hash_566ab33b3b3236dd", undefined, undefined, &function_81afec97dc186aee);
}

function private function_81afec97dc186aee() {
  if(getdvarint(@ "hash_1339f37dad46cdfd", 0)) {
    level.var_18d1829c141638f = 0;
  } else {
    level.var_18d1829c141638f = 1;
  }

  level.var_dab84f36260cdff2 = getscriptbundle("diggingmound:zm_sat_scarab_digging_mound_bundle");
  level.var_9e9c7ceb31a667b5 = getscriptbundle("diggingmound:zm_sat_scarab_digging_mound_bundle_bonus");
  zm_quest::register_quest_step(#"hash_566ab33b3b3236dd", #"hash_7fb996657258ff6d", &function_b078bcb12b7df80e, &function_13eb341f7b141e3b);
  zm_quest::register_quest_step(#"hash_566ab33b3b3236dd", #"hash_eb160491892a41f8", &function_611959df67e098ce, &function_b766236f3e11d8d9);
  zm_quest::register_quest_step(#"hash_566ab33b3b3236dd", #"hash_22b0925082038245", &function_f2cf8cc020826682, &function_1b227b8e22d10c51);
  level utility::flag_wait("scriptables_ready");
  scriptable::scriptable_addnotifycallback("digging_mound_dug", &digging_mound_dug);
  scriptable::scriptable_addnotifycallback("cocoon_opened", &cocoon_opened);
  level scriptable::scriptable_adddamagedcallback(&function_baa87485292b417);
  level utility::flag_wait("begin_round_logic");
  zm_save::function_1f44a48caae2acbf();
  setup_animations();
  function_d410b3ffb4b1d52();
  level thread function_7120011bd3b5690b();
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_8cbea16343f67960", &function_44a180cfe04405f4);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_e4c0f7d02623bf6", &function_f2b6930234a28322);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_d89aa769d4f55906", &function_616e6752054d8daa);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_998cfd109fc32672", &function_231fd15d824ed046);
  equipment_mp::function_2e4e9b7492b36578("equip_grappling_hook_dreadspinner_ee");

  level thread function_2ccb0b6655b4d693();
  level thread function_d202ca4eeb1ebc2e();
  function_cb8c61b7cff9a17();

  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_49cab710674bd762", &function_4b1262aed9a9bc26);
  level thread zm_quest::start_quest(#"hash_566ab33b3b3236dd");
}

function private function_baa87485292b417(einflictor, eattacker, instance, idamage, idflags, smeansofdeath, objweapon, vdir, vpoint, modelindex, partname) {
  var_910215362da0dbbf = instance.type == "zm_sat_scarab_loot_digging_mound";
  var_3e314b689923a1b3 = instance.type == "zm_sat_scarab_loot_cocoon_1" || instance.type == "zm_sat_scarab_loot_cocoon_2" || instance.type == "zm_sat_scarab_loot_cocoon_3";

  if(!var_910215362da0dbbf && !var_3e314b689923a1b3) {
    return;
  }

  var_8ed4ebed600f79f = eattacker;

  if(!isPlayer(var_8ed4ebed600f79f) && isDefined(einflictor) && isPlayer(einflictor.owner)) {
    var_8ed4ebed600f79f = einflictor.owner;
  }

  var_12029d7af64a97 = isPlayer(var_8ed4ebed600f79f) && isDefined(einflictor) && einflictor.equipmentref && (einflictor.equipmentref == "equip_grappling_hook" || einflictor.equipmentref == "equip_grappling_hook_upgraded" || einflictor.equipmentref == "equip_grappling_hook_dreadspinner_ee");
  var_b45625f092fcf844 = isPlayer(var_8ed4ebed600f79f) && (smeansofdeath == "MOD_FIRE" || smeansofdeath == "MOD_FIRE_BULLET" || smeansofdeath == "MOD_ELEMENTAL_FIRE" || smeansofdeath == "MOD_FIRE" || smeansofdeath == "MOD_FIRE_BULLET" || smeansofdeath == "MOD_ELEMENTAL_FIRE" || smeansofdeath == "MOD_BURNED" || smeansofdeath == "MOD_FIRE_DAMAGE");
  var_487b77ce52a3f01b = isPlayer(var_8ed4ebed600f79f) && isDefined(objweapon) && isDefined(objweapon.weaponblueprint) && isDefined(objweapon.weaponblueprint.var_9a7975cd0d0f0d6) && objweapon.weaponblueprint.var_9a7975cd0d0f0d6 == "fire";
  var_f8dbceef2edc0872 = isPlayer(var_8ed4ebed600f79f) && isDefined(smeansofdeath) && issubstr(smeansofdeath, "BULLET") && isDefined(objweapon) && var_8ed4ebed600f79f namespace_9d8e359c3b1041e5::function_f3b72bf1c0b8c737(objweapon) && var_8ed4ebed600f79f namespace_9d8e359c3b1041e5::function_30cd19b8533d27d2(objweapon) == "napalmburst";
  var_b45625f092fcf844 = var_b45625f092fcf844 || var_487b77ce52a3f01b || var_f8dbceef2edc0872;
  var_f3dd8945ed1a9cbc = var_3e314b689923a1b3 && var_b45625f092fcf844;

  if(var_12029d7af64a97 || var_f3dd8945ed1a9cbc) {
    var_8ed4ebed600f79f damagefeedback::updatehitmarker("standard", undefined, undefined, 0, undefined);
    instance thread attempt_dig_used(var_8ed4ebed600f79f);
  }
}

function digging_mound_dug(instance, note, param, var_64ffacba090c91be) {
  thread function_daabafb9cf1ce2c8(instance);
  instance notify(#"Dig");
  utility::flag_set("player_dig_piles");
  player = instance.var_f5b3ab91263b062e;
  var_a68fce865b339639 = getdvarfloat(@ "hash_da4b7c92d8a43d64", 70);
  var_b7f1654b8e98a869 = getdvarfloat(@ "hash_b4835deecba41914", 25);
  var_621bcf5e28d36ca3 = getdvarfloat(@ "hash_9a97c82f6d189680", 5);

  if(level.var_18d1829c141638f) {
    var_621bcf5e28d36ca3 = 0;
  }

  total_weight = max(var_a68fce865b339639 + var_b7f1654b8e98a869 + var_621bcf5e28d36ca3, 1);
  var_7a9d9a80011f3067 = var_a68fce865b339639 / total_weight;
  var_3f3acc7556800e97 = var_b7f1654b8e98a869 / total_weight;

  if(isDefined(player)) {
    rate = randomfloat(1);

    if(!level.var_18d1829c141638f && isDefined(player.var_5cefaea20fb3a96f) && player.var_5cefaea20fb3a96f) {
      level thread function_6885e3d5e5d48514(instance.origin, instance.var_f5b3ab91263b062e, instance.var_6449143af5dcf026, instance);
      rate = 2;
    }

    if(rate < var_7a9d9a80011f3067) {
      if(!instance.var_9b1d149d27bb0245) {
        iprintlnbold("drop loot");
        instance thread function_fd1f1276a6f668ef();

        if(player intel::function_fdcc9f225c17a22f("zmintel_sat_scarab_document_4") == 0 && !isDefined(level.var_559edbde0bdae0c7.doc4) && randomint(6) == 1) {
          level.var_559edbde0bdae0c7.doc4 = intel::function_b5b0f2028390608c(undefined, undefined, getclosestpointonnavmesh(instance.origin) + (0, 0, 2), instance.angles, "zmintel_sat_scarab_document_4");
          level notify(#"hash_99f6b99b9864a443");
        }
      }
    } else if(rate < var_7a9d9a80011f3067 + var_3f3acc7556800e97) {
      iprintlnbold("spawn zombies");
      level thread function_2e85478fff6bcc90(instance.origin, instance.var_f5b3ab91263b062e, instance.var_6449143af5dcf026);
    } else if(rate <= 1 && !level.var_18d1829c141638f) {
      level thread function_6885e3d5e5d48514(instance.origin, instance.var_f5b3ab91263b062e, instance.var_6449143af5dcf026, instance);
    }

    if(isDefined(instance.var_6449143af5dcf026.script_count)) {
      index = instance.var_6449143af5dcf026.script_count;
      location = instance.var_6449143af5dcf026.script_noteworthy;
      save_key = hashcat(#"hash_a2bd1c26c97e0c54", location);
      storage_int = zm_quest::function_73720cdf21c3cfd7(#"hash_566ab33b3b3236dd", save_key) ?? 0;
      storage_int = utility::function_5362640c80ccf9c5(storage_int, index);
      zm_quest::function_4eefe6de31f5ddab(#"hash_566ab33b3b3236dd", save_key, storage_int);
    }
  }
}

function cocoon_opened(instance, note, param, var_64ffacba090c91be) {
  thread function_c9acfa5fbe1c1c60(instance);
  instance notify(#"Dig");
  utility::flag_set("player_dig_piles");
  player = instance.var_f5b3ab91263b062e;
  var_7a9d9a80011f3067 = getdvarfloat(@ "hash_8bed45cb513fa486", 70);
  var_3f3acc7556800e97 = getdvarfloat(@ "hash_702dbf6e5b441b6", 25);
  total_weight = max(var_7a9d9a80011f3067 + var_3f3acc7556800e97, 1);
  var_7a9d9a80011f3067 /= total_weight;
  var_3f3acc7556800e97 /= total_weight;

  if(isDefined(player)) {
    rate = randomfloat(1);

    if(rate < var_7a9d9a80011f3067) {
      if(!instance.var_9b1d149d27bb0245) {
        var_452a32d13853953e = isDefined(instance.var_96573c59a954fc62.var_e825e3f61dc781b8) ? instance.var_96573c59a954fc62.var_e825e3f61dc781b8.origin : undefined;
        iprintlnbold("drop loot");
        instance thread function_fd1f1276a6f668ef(var_452a32d13853953e);
      }
    } else if(rate < var_7a9d9a80011f3067 + var_3f3acc7556800e97) {
      iprintlnbold("spawn zombies");
      level thread function_2e85478fff6bcc90(instance.origin, instance.var_f5b3ab91263b062e, instance.var_96573c59a954fc62);
    }

    if(isDefined(instance.var_96573c59a954fc62.script_count)) {
      index = instance.var_96573c59a954fc62.script_count;
      location = instance.var_96573c59a954fc62.script_noteworthy;
      save_key = hashcat(#"hash_eb570444d2985427", location);
      storage_int = zm_quest::function_73720cdf21c3cfd7(#"hash_566ab33b3b3236dd", save_key) ?? 0;
      storage_int = utility::function_5362640c80ccf9c5(storage_int, index);
      zm_quest::function_4eefe6de31f5ddab(#"hash_566ab33b3b3236dd", save_key, storage_int);
    }
  }

  instance utility::ent_flag_set("can_spawn");
}

function function_daabafb9cf1ce2c8(instance) {
  instance utility::function_7c10ea82c1e305b8("digging_mound_fx", "piles_fx");
  wait 5;
  instance utility::function_7c10ea82c1e305b8("digging_mound_fx", "off");
}

function function_c9acfa5fbe1c1c60(instance) {
  instance utility::function_7c10ea82c1e305b8("cocoon_fx", "cocoon_fx");
  wait 5;
  instance utility::function_7c10ea82c1e305b8("cocoon_fx", "off");
}

function function_2e85478fff6bcc90(origin_position, player, var_6449143af5dcf026) {
  level endon(#"game_ended");
  scene_node = spawnStruct();
  scene_node.origin = player.origin;
  scene_node.angles = player.angles;
  face_angles = vectortoangles((player.origin[0], player.origin[1], 0) - (origin_position[0], origin_position[1], 0));
  var_ed92d3edd3eded9 = var_6449143af5dcf026.var_5402020e1992a137 ?? utility::getStruct(var_6449143af5dcf026.target, "targetname");
  zombie = agent_manager::spawn_agent("zombie_loom_minion", var_ed92d3edd3eded9.origin, face_angles, "team_two_hundred");
  launch_velocity = (0, 0, 0);
  zombie thread function_756fa264b833c01a(launch_velocity);
  prop_actor = anim_scene::anim_scene_create_actor(zombie, "scare_jump_loom_minion");
  scene_node.origin = var_ed92d3edd3eded9.origin;
  scene_node.angles = face_angles;
  scene_node anim_scene::anim_scene([prop_actor], "scare_jump_01", undefined, undefined, undefined, 0, 0);
  zombie val::reset_all("ww_scare_jump");

  if(isalive(zombie)) {
    movespeed = zm_round_spawning::function_6211dbc10409aa10();
    zombie zombie_utils::function_a8ce00e0448cb6f0(movespeed, "default", 1);
  }
}

function function_e0a84b035a26bd78(player) {
  collisioncontents = trace::create_default_contents(1);
  raytrace = trace::ray_trace(player.origin + (0, 0, 5), player.origin + (0, 0, -40), player.mdl, collisioncontents);

  if(isDefined(raytrace) && raytrace != player.origin + (0, 0, -40)) {
    return true;
  }

  return false;
}

function function_6885e3d5e5d48514(origin_position, player, var_6449143af5dcf026, var_760e710e83047240) {
  level endon(#"game_ended");

  if(player.var_e2208f8e26802949 && !level.var_158d47c0fe257d75) {
    if(randomfloat(1) < 0.5) {
      if(!var_760e710e83047240.var_9b1d149d27bb0245) {
        var_760e710e83047240 thread function_fd1f1276a6f668ef();
        iprintlnbold("jumpscare skipped \xe2\x80\x94 player already triggered jumpscare this game, dropping loot instead");
      }

      return;
    }

    iprintlnbold("jumpscare skipped \xe2\x80\x94 player already triggered jumpscare this game, spawning zombie instead");
    level thread function_2e85478fff6bcc90(origin_position, player, var_6449143af5dcf026);
    return;
  }

  var_92b21ca8efb6aef2 = distance2dsquared(origin_position, player.origin);
  var_b6081b1b6ba5e8b5 = sqrt(var_92b21ca8efb6aef2);
  var_e356b6c51eb4ed14 = sqrt(16384);
  var_3abe906edec337a8 = var_92b21ca8efb6aef2 < 16384;
  var_da6011a3466d2b46 = player isonground();

  if(var_3abe906edec337a8 && var_da6011a3466d2b46) {
    scene_node = spawnStruct();
    scene_node.origin = player.origin;
    scene_node.angles = player.angles;
    zombie = function_d609b995a364404d(scene_node, origin_position, player);

    if(isalive(zombie)) {
      movespeed = zm_round_spawning::function_6211dbc10409aa10();
      zombie zombie_utils::function_a8ce00e0448cb6f0(movespeed, "default", 1);
    }

    player.var_5cefaea20fb3a96f = 0;

    if(!level.var_158d47c0fe257d75) {
      player.var_e2208f8e26802949 = 1;
    }

    player play_vo();
    utility::flag_set("player_jumpscare_triggered");
    iprintlnbold(" Jumpscare played!");
    return;
  }

  if(randomfloat(1) < 0.5) {
    if(!var_760e710e83047240.var_9b1d149d27bb0245) {
      var_760e710e83047240 thread function_fd1f1276a6f668ef();
    }

    var_103ad355b6c611e8 = "dropping loot";
  } else {
    level thread function_2e85478fff6bcc90(origin_position, player, var_6449143af5dcf026);
    var_103ad355b6c611e8 = "spawn zombie";
  }

  if(!var_da6011a3466d2b46) {
    iprintlnbold("jumpscare skipped \xe2\x80\x94 player is not on ground, " + var_103ad355b6c611e8 + " instead");
  } else {
    iprintlnbold("jumpscare skipped \xe2\x80\x94 player is too far, " + "dist=" + int(var_b6081b1b6ba5e8b5) + " thresh=" + int(var_e356b6c51eb4ed14) + var_103ad355b6c611e8 + " instead");
  }

  player.var_5cefaea20fb3a96f = 1;
}

function play_vo() {
  if(self.var_171688915e51ec16) {
    return;
  }

  var_db75d3de862ce072 = zm_vo::function_8c1a12974bd11f01(#"hash_58b99410ead708c5", #"bc_flavor_player_negative");

  if(var_db75d3de862ce072) {
    self.var_171688915e51ec16 = 1;
  }
}

function function_756fa264b833c01a(launch_velocity) {
  level endon(#"game_ended");
  zombie = self;
  gravity = getgravity() / 1.5;
  vel = launch_velocity;
  var_2fbfe8a2ace73afe = zombie.origin;

  while(true) {
    dt = getframeduration() / 1000;
    vel += (0, 0, gravity * -1 * dt);
    var_f370b69d0d8846ba = var_2fbfe8a2ace73afe + vel * dt;
    trace = physicstrace(var_2fbfe8a2ace73afe, var_f370b69d0d8846ba);

    if(trace != var_f370b69d0d8846ba) {
      var_c1d267c4624f01e6 = getclosestpointonnavmesh(trace);

      if(isDefined(var_c1d267c4624f01e6)) {
        zombie.origin = var_c1d267c4624f01e6;
      } else {
        zombie.origin = trace;
      }

      break;
    }

    zombie.origin = var_f370b69d0d8846ba;
    var_2fbfe8a2ace73afe = var_f370b69d0d8846ba;
    waitframe();
  }
}

function function_f096ca05e5b9c0c1() {
  collisioncontents = trace::create_default_contents(1);
  raytrace = trace::ray_trace(self.origin + (0, 0, 40), self.origin + (0, 0, -40), self.mdl, collisioncontents);

  if(isDefined(raytrace)) {
    return raytrace["position"];
  }
}

#using_animtree("script_model");

function setup_animations() {
  level.scr_animtree["scare_jump"] = #animtree;
  level.scr_anim["scare_jump"]["scare_jump_02"] = % ai_cer_zm_vermin_scare_jump_02;
  level.scr_eventanim["scare_jump"]["scare_jump_02"] = % "ai_cer_zm_vermin_scare_jump_02";
  level.scr_anim["player_rig"]["scare_jump_02"] = % ai_cer_zm_player_scare_jump_02;
  level.scr_eventanim["player_rig"]["scare_jump_02"] = % "ai_cer_zm_player_scare_jump_02";
}

#using_animtree("zombie_vermin");

function function_d410b3ffb4b1d52() {
  level.scr_animtree["scare_jump_loom_minion"] = #animtree;
  level.scr_anim["scare_jump_loom_minion"]["scare_jump_01"] = % ai_t10_zm_vermin_scare_jump_01;
  level.scr_eventanim["scare_jump_loom_minion"]["scare_jump_01"] = % "ai_t10_zm_vermin_scare_jump_01";
}

function function_d609b995a364404d(scene_node, origin_position, player) {
  if(getdvarint(@ "hash_26b57ca52217a74a", 0)) {
    if(!isalive(level.var_434a989217ebcb19)) {
      level.var_434a989217ebcb19 = agent_manager::spawn_agent("zombie_loom_minion", origin_position + (0, 0, -50), player.angles, "team_two_hundred");
    }

    zombie = level.var_434a989217ebcb19;
    zombie.animname = "vermin";
    scene_node scene::play([player, zombie], "shot_020", "cin_vermin_scare_jump");
    return;
  }

  player val::set("ww_scare_jump_player", "ignoreme", 1);
  player_actor = anim_scene::anim_scene_create_actor(player, "player_rig", 1, 1, 1);
  face_angles = vectortoangles((player.origin[0], player.origin[1], 0) - (origin_position[0], origin_position[1], 0));
  zombie = agent_manager::spawn_agent("zombie_loom_minion", origin_position, face_angles, "team_two_hundred");
  zombie val::set("ww_scare_jump", "damage", 0);
  player playsoundtoplayer("evt_vermin_jump_scare_stinger", player);
  prop_actor = anim_scene::anim_scene_create_actor(zombie, "scare_jump");
  scene_node anim_scene::anim_scene([player_actor, prop_actor], "scare_jump_02", undefined, undefined, undefined, 0, 0);
  zombie val::set("ww_scare_jump", "damage", 1);
  player val::reset_all("ww_scare_jump_player");
  level thread function_b95f9cf96036636b(zombie, player);
  return zombie;
}

function private function_b95f9cf96036636b(zombie, player) {
  level endon(#"game_ended");
  zombie waittill(#"death");
  wait 1;

  if(!isalive(player)) {
    return;
  }

  player playsoundtoplayer("evt_success_stinger", player);
  n_round = zm_round_logic::function_c00961f92fc28240();

  if(n_round <= 10) {
    var_d9906d678f78a3fa = % "hash_177df22075e8c456";
  } else if(n_round <= 20) {
    var_d9906d678f78a3fa = % "hash_177df12075e8c2a3";
  } else if(n_round <= 30) {
    var_d9906d678f78a3fa = % "hash_177df02075e8c0f0";
  } else {
    var_d9906d678f78a3fa = % "hash_177df72075e8ccd5";
  }

  if(!isDefined(var_d9906d678f78a3fa)) {
    return;
  }

  spawnoptions = common_item::function_65c7b093a7001815(zombie.origin);
  level common_item::function_38cde6a6acb68ea6(var_d9906d678f78a3fa, 9, spawnoptions);
}

function function_c3643a3d5ed6e802() {
  switch (level.players.size) {
    case 1:
    case 2:
      return 3;
    case 3:
    case 4:
      return 6;
  }
}

function function_fd1f1276a6f668ef(var_6f7fbace8d36ac37) {
  self endon(#"death");
  waitframe();
  n_round = zm_round_logic::function_c00961f92fc28240();

  if(self.var_6d3fb2276d93187f) {
    if(n_round > 0 && n_round < 15) {
      var_beb5a0c1daaf348 = level.var_9e9c7ceb31a667b5.var_73b01f25eb647a35;
    } else if(n_round >= 15) {
      var_beb5a0c1daaf348 = level.var_9e9c7ceb31a667b5.var_e909debff4b84462;
    } else if(n_round >= 35 && n_round < 55) {
      var_beb5a0c1daaf348 = level.var_9e9c7ceb31a667b5.var_30c4cd07b94fe37c;
    } else if(n_round >= 55) {
      var_beb5a0c1daaf348 = level.var_9e9c7ceb31a667b5.var_286037f4793c2de1;
    }
  } else if(n_round > 0 && n_round < 15) {
    var_beb5a0c1daaf348 = level.var_dab84f36260cdff2.var_73b01f25eb647a35;
  } else if(n_round >= 15 && n_round < 35) {
    var_beb5a0c1daaf348 = level.var_dab84f36260cdff2.var_e909debff4b84462;
  } else if(n_round >= 35 && n_round < 55) {
    var_beb5a0c1daaf348 = level.var_dab84f36260cdff2.var_30c4cd07b94fe37c;
  } else if(n_round >= 55) {
    var_beb5a0c1daaf348 = level.var_dab84f36260cdff2.var_286037f4793c2de1;
  }

  if(isDefined(var_6f7fbace8d36ac37)) {
    var_776cbec1e29e3c62 = var_6f7fbace8d36ac37;
    spawnoptions = common_item::function_f5dfaa3bbdf99a33(var_776cbec1e29e3c62, self.origin);
  } else {
    upvec = anglestoup(self.angles) * 4;
    var_776cbec1e29e3c62 = self.origin + upvec;
    spawnoptions = common_item::function_65c7b093a7001815(var_776cbec1e29e3c62);
  }

  itemcount = randomintrange(2, 3);
  spawnoptions.var_c580c0e8b49f1fcc = 1;
  spawnoptions.var_4a4b419f66681601 = [];
  nearbyplayers = getplayersinradius(self.origin, 512);

  foreach(player in nearbyplayers) {
    level thread utility::callsharedfunc(#"zombie", #"hash_26befc250486510c", var_776cbec1e29e3c62, self.angles, player);
    spawnoptions.var_4a4b419f66681601[spawnoptions.var_4a4b419f66681601.size] = player;
  }

  if(self.type == "zm_sat_scarab_loot_digging_mound" && utility::issharedfuncdefined(#"hash_47aa831c7af4dd70", #"hash_c2b80a5f77ac7b24")) {
    level utility::callsharedfunc(#"hash_47aa831c7af4dd70", #"hash_c2b80a5f77ac7b24", var_776cbec1e29e3c62);
  }

  itemsspawned = level common_item::function_38cde6a6acb68ea6(var_beb5a0c1daaf348, itemcount, spawnoptions);
}

function function_902420a11426f807(sparams, instance) {
  round_number = zm_round_logic::function_c00961f92fc28240();

  if(isDefined(instance) && instance.respawn_round === round_number) {
    instance utility::ent_flag_set("can_spawn");
    level callback::remove("on_round_end", &function_902420a11426f807, instance);

    if(isDefined(instance.var_6449143af5dcf026.script_count)) {
      index = instance.var_6449143af5dcf026.script_count;
      location = instance.var_6449143af5dcf026.script_noteworthy;
      save_key = hashcat(#"hash_a2bd1c26c97e0c54", location);
      storage_int = zm_quest::function_73720cdf21c3cfd7(#"hash_566ab33b3b3236dd", save_key) ?? 0;
      storage_int = utility::function_911d2d3c6d773726(storage_int, index);
      zm_quest::function_4eefe6de31f5ddab(#"hash_566ab33b3b3236dd", save_key, storage_int);
    }
  }
}

function function_4f46c6003a683292() {
  var_4c4db1fc01e4deaa = utility::getStructArray("digging_mound", "targetname");
  var_45394b2b5d20107f = [];

  foreach(var_da76ca1e72f2daae in ["cocoon_1", "cocoon_2", "cocoon_3"]) {
    foreach(var_96573c59a954fc62 in utility::getStructArray(var_da76ca1e72f2daae, "targetname")) {
      var_45394b2b5d20107f[var_45394b2b5d20107f.size] = var_96573c59a954fc62;
    }
  }

  var_a2e071ac9ce73ca6 = isarray(var_4c4db1fc01e4deaa) && var_4c4db1fc01e4deaa.size > 0;
  var_1efc6a70758d6536 = isarray(var_45394b2b5d20107f) && var_45394b2b5d20107f.size > 0;

  if(!var_a2e071ac9ce73ca6 && !var_1efc6a70758d6536) {
    return;
  }

  if(var_a2e071ac9ce73ca6) {
    level.var_4c4db1fc01e4deaa = [];

    foreach(loc in var_4c4db1fc01e4deaa) {
      if(!isDefined(level.var_4c4db1fc01e4deaa[loc.script_noteworthy])) {
        level.var_4c4db1fc01e4deaa[loc.script_noteworthy] = [];
      }

      level.var_4c4db1fc01e4deaa[loc.script_noteworthy][level.var_4c4db1fc01e4deaa[loc.script_noteworthy].size] = loc;
    }
  }

  if(var_1efc6a70758d6536) {
    level.var_45394b2b5d20107f = [];

    foreach(loc in var_45394b2b5d20107f) {
      if(!isDefined(level.var_45394b2b5d20107f[loc.script_noteworthy])) {
        level.var_45394b2b5d20107f[loc.script_noteworthy] = [];
      }

      level.var_45394b2b5d20107f[loc.script_noteworthy][level.var_45394b2b5d20107f[loc.script_noteworthy].size] = loc;
    }
  }

  level thread function_41b967a45fa905bd();
  wait 1;
  level utility::flag_set("digging_initialized");
  level utility::flag_wait("never");
}

function on_item_pickup(params) {
  player = params.player;

  if(!isalive(player)) {
    return;
  }

  var_ad430148a3718ad6 = randomfloat(1);

  if(var_ad430148a3718ad6 < 0.2) {
    scene_node = spawnStruct();
    scene_node.origin = player.origin;
    scene_node.angles = player.angles;
    setup_animations();
    function_d410b3ffb4b1d52();
    zombie = function_d609b995a364404d(scene_node, params.item.origin, player);
  }
}

function function_41b967a45fa905bd() {
  if(isDefined(level.var_4c4db1fc01e4deaa)) {
    foreach(var_514ad48ced161cf8 in level.var_4c4db1fc01e4deaa) {
      foreach(index, var_6449143af5dcf026 in var_514ad48ced161cf8) {
        var_6449143af5dcf026.mound = spawnscriptable("zm_sat_scarab_loot_digging_mound", var_6449143af5dcf026.origin, var_6449143af5dcf026.angles);
        var_6449143af5dcf026.mound.interact = interaction::function_2558ae94964fd952(var_6449143af5dcf026.mound, undefined, undefined, undefined, &function_ad87a39d9ad82e1);
        var_6449143af5dcf026.mound.var_6449143af5dcf026 = var_6449143af5dcf026;
        var_6449143af5dcf026.mound.var_6449143af5dcf026.script_count = index;
        var_6449143af5dcf026.mound.var_9b1d149d27bb0245 = 1;
        var_6449143af5dcf026.mound setscriptablepartstate("digging_mound", "dug");
        var_6449143af5dcf026.mound.var_9b1d149d27bb0245 = undefined;
        var_6449143af5dcf026.mound utility::ent_flag_set("can_spawn");
      }
    }
  }

  if(isDefined(level.var_45394b2b5d20107f)) {
    foreach(var_50c93f307caa0d62 in level.var_45394b2b5d20107f) {
      foreach(index, var_96573c59a954fc62 in var_50c93f307caa0d62) {
        scriptable_name = "zm_sat_scarab_loot_" + var_96573c59a954fc62.targetname;
        var_96573c59a954fc62.mound = spawnscriptable(scriptable_name, var_96573c59a954fc62.origin, var_96573c59a954fc62.angles);
        var_96573c59a954fc62.mound.interact = interaction::function_2558ae94964fd952(var_96573c59a954fc62.mound, undefined, undefined, undefined, &function_8fb57ed441c7e965);
        var_96573c59a954fc62.mound.var_96573c59a954fc62 = var_96573c59a954fc62;
        var_96573c59a954fc62.mound.var_96573c59a954fc62.script_count = index;

        if(isDefined(var_96573c59a954fc62.target)) {
          var_a42b398c8c7ededc = utility::getStructArray(var_96573c59a954fc62.target, "targetname");

          foreach(var_5990ce3727e634d1 in var_a42b398c8c7ededc) {
            if(var_5990ce3727e634d1.script_noteworthy == "zombie_pos") {
              var_96573c59a954fc62.var_5402020e1992a137 = var_5990ce3727e634d1;
              continue;
            }

            if(var_5990ce3727e634d1.script_noteworthy == "mote_pos") {
              var_96573c59a954fc62.var_2e394ebab6688a00 = var_5990ce3727e634d1;
              continue;
            }

            if(var_5990ce3727e634d1.script_noteworthy == "item_pos") {
              var_96573c59a954fc62.var_e825e3f61dc781b8 = var_5990ce3727e634d1;
            }
          }
        }

        var_96573c59a954fc62.mound.var_9b1d149d27bb0245 = 1;
        var_96573c59a954fc62.mound setscriptablepartstate("cocoon", "broken");
        var_96573c59a954fc62.mound.var_9b1d149d27bb0245 = undefined;
        var_96573c59a954fc62.mound utility::ent_flag_set("can_spawn");
      }
    }
  }

  level thread function_e9b79d7b619efbe0(undefined);
  level callback::add("on_round_end", &function_e9b79d7b619efbe0);
}

function attempt_dig_used(player) {
  function_ed1f39a6fcb2e77f("attempt_dig_used", self, "attempt_dig_used", undefined, player);
  self.var_f5b3ab91263b062e = player;

  if(self.type == "zm_sat_scarab_loot_cocoon_1" || self.type == "zm_sat_scarab_loot_cocoon_2" || self.type == "zm_sat_scarab_loot_cocoon_3") {
    utility::function_7c10ea82c1e305b8("cocoon", "broken");
    utility::function_7c10ea82c1e305b8("model", "empty");
    function_ed1f39a6fcb2e77f("cocoon_opened", self, "cocoon_opened", undefined, player);
    return;
  }

  self setscriptablepartstate("absorb_mote_fx", "off");
  utility::function_7c10ea82c1e305b8("digging_mound", "dug");
  function_ed1f39a6fcb2e77f("digging_mound_dug", self, "digging_mound_dug", undefined, player);
}

function function_e9b79d7b619efbe0(params) {
  if(!isDefined(level.var_4c4db1fc01e4deaa) && !isDefined(level.var_45394b2b5d20107f)) {
    return;
  }

  if(!isDefined(level.var_ddbbde4034c6ebd7)) {
    level.var_ddbbde4034c6ebd7 = [];
  }

  round_number = zm_round_logic::function_c00961f92fc28240();
  var_125dbee5c231a9ee = !level.var_902e9004b8a0a245;
  var_4ee6cb5b8307d0 = getdvarint(@ "hash_125c9ffe9505a9b2", 2);
  var_d04a26c345f0f239 = 0;

  if(round_number >= 15 && round_number < 35) {
    var_d04a26c345f0f239 = 1;
  } else if(round_number >= 35 && round_number < 55) {
    var_d04a26c345f0f239 = 2;
  } else if(round_number >= 55) {
    var_d04a26c345f0f239 = 3;
  }

  var_c55ece3ed079b4ba = var_4ee6cb5b8307d0 + var_d04a26c345f0f239;
  var_c9c6b6e3d2ac2d23 = getdvarint(@ "hash_40bbfdd5b8e81be5", 0);

  if(isDefined(level.var_4c4db1fc01e4deaa)) {
    foreach(var_514ad48ced161cf8 in level.var_4c4db1fc01e4deaa) {
      if(!isDefined(var_514ad48ced161cf8) || var_514ad48ced161cf8.size <= 0) {
        continue;
      }

      var_570a26cf7e5061b8 = var_514ad48ced161cf8[0].script_noteworthy;
      var_93f0ba585ff21689 = function_5c99f07b9f5eba69(var_514ad48ced161cf8);
      var_e001f312269c1d57 = var_514ad48ced161cf8.size - var_93f0ba585ff21689.size;
      var_bef4b52a69d0e147 = 0;

      if(isDefined(level.var_45394b2b5d20107f) && isDefined(level.var_45394b2b5d20107f[var_570a26cf7e5061b8])) {
        var_da00bd1d75ed71ce = function_676affebd39047b8(level.var_45394b2b5d20107f[var_570a26cf7e5061b8]);
        var_bef4b52a69d0e147 = level.var_45394b2b5d20107f[var_570a26cf7e5061b8].size - var_da00bd1d75ed71ce.size;
      }

      var_8f8e3a0de6bdb96f = var_c55ece3ed079b4ba - var_e001f312269c1d57 + var_bef4b52a69d0e147;

      if(var_8f8e3a0de6bdb96f <= 0 && !var_c9c6b6e3d2ac2d23) {
        if(!var_125dbee5c231a9ee && !isDefined(level.var_ddbbde4034c6ebd7[var_570a26cf7e5061b8])) {
          level.var_ddbbde4034c6ebd7[var_570a26cf7e5061b8] = round_number + function_46e360e8daf50cb4();
        }

        continue;
      }

      if(var_c9c6b6e3d2ac2d23) {
        var_27f4f558f3267a19 = var_93f0ba585ff21689.size;
      } else if(var_125dbee5c231a9ee) {
        var_27f4f558f3267a19 = 2;
      } else {
        var_fcd9320fc32c126f = level.var_ddbbde4034c6ebd7[var_570a26cf7e5061b8];

        if(!isDefined(var_fcd9320fc32c126f)) {
          var_fcd9320fc32c126f = round_number + function_46e360e8daf50cb4();
          level.var_ddbbde4034c6ebd7[var_570a26cf7e5061b8] = var_fcd9320fc32c126f;
        }

        if(round_number < var_fcd9320fc32c126f) {
          continue;
        }

        var_27f4f558f3267a19 = randomint(3);
        level.var_ddbbde4034c6ebd7[var_570a26cf7e5061b8] = round_number + function_46e360e8daf50cb4();
      }

      if(!var_c9c6b6e3d2ac2d23) {
        var_27f4f558f3267a19 = min(var_27f4f558f3267a19, var_8f8e3a0de6bdb96f);
      }

      var_27f4f558f3267a19 = min(var_27f4f558f3267a19, var_93f0ba585ff21689.size);

      if(var_27f4f558f3267a19 < 1) {
        continue;
      }

      for(i = 0; i < var_27f4f558f3267a19; i++) {
        var_8b68e59456104e75 = utility::array_random(var_93f0ba585ff21689);

        if(!isDefined(var_8b68e59456104e75)) {
          continue;
        }

        location = var_8b68e59456104e75.script_noteworthy;
        save_key = hashcat(#"hash_a2bd1c26c97e0c54", location);
        storage_int = zm_quest::function_73720cdf21c3cfd7(#"hash_566ab33b3b3236dd", save_key) ?? 0;

        if(isDefined(storage_int) && isDefined(var_8b68e59456104e75.script_count)) {
          index = var_8b68e59456104e75.script_count;
          var_31e65af7fd5ffb45 = utility::function_e98a690ce7443031(storage_int, index);

          if(level.var_9286dfceac05819c && var_125dbee5c231a9ee && var_31e65af7fd5ffb45) {
            var_93f0ba585ff21689 = arrayremove(var_93f0ba585ff21689, var_8b68e59456104e75);

            if(var_93f0ba585ff21689.size <= 0) {
              break;
            }

            i--;
            continue;
          }
        }

        if(isDefined(var_8b68e59456104e75.script_count)) {
          index = var_8b68e59456104e75.script_count;
          storage_int = utility::function_911d2d3c6d773726(storage_int, index);
          zm_quest::function_4eefe6de31f5ddab(#"hash_566ab33b3b3236dd", save_key, storage_int);
        }

        var_8b68e59456104e75.mound utility::function_7c10ea82c1e305b8("digging_mound", "diggable");
        var_8b68e59456104e75.mound setscriptablepartstate("absorb_mote_fx", "off");
        var_df5d1887aebaf42b = var_8b68e59456104e75.script_fxgroup ?? "normal";
        var_8b68e59456104e75.mound utility::function_7c10ea82c1e305b8("fly_fx", var_df5d1887aebaf42b);
        model_state = var_8b68e59456104e75.script_parameters ?? "dirt";
        var_8b68e59456104e75.mound utility::function_7c10ea82c1e305b8("digging_mound_model", model_state);
        var_93f0ba585ff21689 = arrayremove(var_93f0ba585ff21689, var_8b68e59456104e75);
        var_8b68e59456104e75.mound utility::ent_flag_clear("can_spawn");
        var_8b68e59456104e75.mound thread function_ff8bd1755114482a();
        var_8b68e59456104e75.mound thread function_b069c5e7073e2089();
      }
    }
  }

  if(isDefined(level.var_45394b2b5d20107f)) {
    if(!isDefined(level.var_8bb02c00f1abc7ab)) {
      level.var_8bb02c00f1abc7ab = [];
    }

    var_1cb654a92ad6f4b5 = !level.var_79ee10f043d51b21;

    foreach(var_50c93f307caa0d62 in level.var_45394b2b5d20107f) {
      if(!isDefined(var_50c93f307caa0d62) || var_50c93f307caa0d62.size <= 0) {
        continue;
      }

      var_570a26cf7e5061b8 = var_50c93f307caa0d62[0].script_noteworthy;
      var_da00bd1d75ed71ce = function_676affebd39047b8(var_50c93f307caa0d62);
      var_33844fc9fd2e2696 = var_50c93f307caa0d62.size - var_da00bd1d75ed71ce.size;
      var_e001f312269c1d57 = 0;

      if(isDefined(level.var_4c4db1fc01e4deaa) && isDefined(level.var_4c4db1fc01e4deaa[var_570a26cf7e5061b8])) {
        var_93f0ba585ff21689 = function_5c99f07b9f5eba69(level.var_4c4db1fc01e4deaa[var_570a26cf7e5061b8]);
        var_e001f312269c1d57 = level.var_4c4db1fc01e4deaa[var_570a26cf7e5061b8].size - var_93f0ba585ff21689.size;
      }

      var_b9266667595513af = var_c55ece3ed079b4ba - var_33844fc9fd2e2696 + var_e001f312269c1d57;

      if(var_b9266667595513af <= 0 && !var_c9c6b6e3d2ac2d23) {
        if(!var_1cb654a92ad6f4b5 && !isDefined(level.var_8bb02c00f1abc7ab[var_570a26cf7e5061b8])) {
          level.var_8bb02c00f1abc7ab[var_570a26cf7e5061b8] = round_number + function_46e360e8daf50cb4();
        }

        continue;
      }

      if(var_c9c6b6e3d2ac2d23) {
        var_9520c6ac8bfeec27 = var_da00bd1d75ed71ce.size;
      } else if(var_1cb654a92ad6f4b5) {
        var_9520c6ac8bfeec27 = 1;
      } else {
        var_fcd9320fc32c126f = level.var_8bb02c00f1abc7ab[var_570a26cf7e5061b8];

        if(!isDefined(var_fcd9320fc32c126f)) {
          var_fcd9320fc32c126f = round_number + function_46e360e8daf50cb4();
          level.var_8bb02c00f1abc7ab[var_570a26cf7e5061b8] = var_fcd9320fc32c126f;
        }

        if(round_number < var_fcd9320fc32c126f) {
          continue;
        }

        var_9520c6ac8bfeec27 = randomint(3);
        level.var_8bb02c00f1abc7ab[var_570a26cf7e5061b8] = round_number + function_46e360e8daf50cb4();
      }

      if(!var_c9c6b6e3d2ac2d23) {
        var_9520c6ac8bfeec27 = min(var_9520c6ac8bfeec27, var_b9266667595513af);
      }

      var_9520c6ac8bfeec27 = min(var_9520c6ac8bfeec27, var_da00bd1d75ed71ce.size);

      if(var_9520c6ac8bfeec27 < 1) {
        continue;
      }

      for(i = 0; i < var_9520c6ac8bfeec27; i++) {
        var_e6a79e2e9b37c995 = utility::array_random(var_da00bd1d75ed71ce);

        if(!isDefined(var_e6a79e2e9b37c995)) {
          continue;
        }

        location = var_e6a79e2e9b37c995.script_noteworthy;
        save_key = hashcat(#"hash_eb570444d2985427", location);
        storage_int = zm_quest::function_73720cdf21c3cfd7(#"hash_566ab33b3b3236dd", save_key) ?? 0;

        if(isDefined(storage_int) && isDefined(var_e6a79e2e9b37c995.script_count)) {
          index = var_e6a79e2e9b37c995.script_count;
          var_1809d2c353d4f5b2 = utility::function_e98a690ce7443031(storage_int, index);

          if(level.var_9286dfceac05819c && var_1cb654a92ad6f4b5 && var_1809d2c353d4f5b2) {
            var_da00bd1d75ed71ce = arrayremove(var_da00bd1d75ed71ce, var_e6a79e2e9b37c995);

            if(var_da00bd1d75ed71ce.size <= 0) {
              break;
            }

            i--;
            continue;
          }
        }

        if(isDefined(var_e6a79e2e9b37c995.script_count)) {
          index = var_e6a79e2e9b37c995.script_count;
          storage_int = utility::function_911d2d3c6d773726(storage_int, index);
          zm_quest::function_4eefe6de31f5ddab(#"hash_566ab33b3b3236dd", save_key, storage_int);
        }

        var_e6a79e2e9b37c995.mound utility::function_7c10ea82c1e305b8("cocoon", "active");
        var_e6a79e2e9b37c995.mound utility::function_7c10ea82c1e305b8("model", "normal");
        var_e6a79e2e9b37c995.mound.var_6d3fb2276d93187f = 0;
        var_e6a79e2e9b37c995.mound thread function_ff8bd1755114482a();
        var_e6a79e2e9b37c995.mound thread function_b069c5e7073e2089();
        var_da00bd1d75ed71ce = arrayremove(var_da00bd1d75ed71ce, var_e6a79e2e9b37c995);
        var_e6a79e2e9b37c995.mound utility::ent_flag_clear("can_spawn");
      }
    }

    level.var_79ee10f043d51b21 = 1;
  }

  level.var_902e9004b8a0a245 = 1;
  level.var_9286dfceac05819c = 0;
}

function function_ff8bd1755114482a() {
  level endon(#"game_ended");
  self endon(#"Dig");
  self.var_6d3fb2276d93187f = 0;

  while(!self.var_6d3fb2276d93187f) {
    foreach(var_1057042939a83249 in level.var_15313fda32ee3aa3.var_c9b8f22d382189d6) {
      if(var_1057042939a83249.var_648eef0ab0822c74 || !var_1057042939a83249.e_mover) {
        continue;
      }

      if(var_1057042939a83249 utility::ent_flag("mote_in_use")) {
        continue;
      }

      if(distance2dsquared(self.origin, var_1057042939a83249.origin) < 4096) {
        var_1057042939a83249 utility::ent_flag_set("mote_moving");
        var_7f7a59c9f2197bd4 = (self.type == "zm_sat_scarab_loot_cocoon_1" || self.type == "zm_sat_scarab_loot_cocoon_2" || self.type == "zm_sat_scarab_loot_cocoon_3") && isDefined(self.var_96573c59a954fc62.var_2e394ebab6688a00) ? self.var_96573c59a954fc62.var_2e394ebab6688a00.origin : self.origin;
        distance = distance(var_1057042939a83249.e_mover.origin, var_7f7a59c9f2197bd4);
        move_time = distance / 400;
        var_1057042939a83249 thread function_a8c7ca90ecfc06c5(move_time);
        var_1057042939a83249.e_mover moveTo(var_7f7a59c9f2197bd4, move_time);
        var_1057042939a83249.e_mover waittill(#"movedone");
        var_1057042939a83249 utility::ent_flag_set("mote_in_dig_pile");
        var_1057042939a83249 utility::ent_flag_clear("mote_moving");
        var_1057042939a83249.e_mover notify(#"death");
        self.var_6d3fb2276d93187f = 1;
        self setscriptablepartstate("absorb_mote_fx", "absorbed");
        level.var_15313fda32ee3aa3.var_c9b8f22d382189d6 = arrayremove(level.var_15313fda32ee3aa3.var_c9b8f22d382189d6, var_1057042939a83249);
        utility::delaythread(1, &function_2781c54af3103968, var_1057042939a83249);
        break;
      }
    }

    waitframe();
  }
}

function private function_9995435da50af4f3(mound) {
  foreach(player in level.players) {
    if(!isalive(player)) {
      continue;
    }

    if(distance2dsquared(player.origin, mound.origin) > 3136) {
      continue;
    }

    z_delta = player.origin[2] - mound.origin[2];

    if(z_delta >= -10 && z_delta <= 80) {
      return true;
    }
  }

  return false;
}

function private function_2781c54af3103968(var_1057042939a83249) {
  if(isDefined(var_1057042939a83249)) {
    if(isDefined(var_1057042939a83249.var_a956dd9dc52c323c)) {
      var_1057042939a83249 utility::scriptable_clearparententity();
      var_1057042939a83249.var_a956dd9dc52c323c delete();
      var_1057042939a83249.var_a956dd9dc52c323c = undefined;
    }

    var_1057042939a83249 setscriptablepartstate("body", "despawn");
    var_1057042939a83249.e_mover delete();
    var_1057042939a83249 freescriptable();
  }
}

function private function_a8c7ca90ecfc06c5(move_time) {
  self.e_mover endon(#"death");
  utility::scriptable_clearparententity();
  self.var_a956dd9dc52c323c = utility::spawn_model("tag_origin", self.e_mover.origin, self.e_mover.angles);
  utility::scriptable_setparententity(self.var_a956dd9dc52c323c);
  self.var_a956dd9dc52c323c linkTo(self.e_mover);
  start_time = gettime();

  while(true) {
    if(gettime() - start_time >= utility::function_4b74c15943231980(move_time)) {
      utility::scriptable_clearparententity();

      if(isDefined(self.var_a956dd9dc52c323c)) {
        self.var_a956dd9dc52c323c delete();
        self.var_a956dd9dc52c323c = undefined;
      }

      utility::scriptable_setparententity(self.e_mover);
      return;
    }

    if(!isDefined(self.var_a956dd9dc52c323c)) {
      return;
    }

    var_b9b6e89def58064e = randomintrange(-5, 5);
    var_b9b6e99def580881 = randomintrange(-5, 5);
    var_b9b6e69def5801e8 = randomintrange(-5, 5);
    new_origin = (self.e_mover.origin[0] + var_b9b6e89def58064e, self.e_mover.origin[1] + var_b9b6e99def580881, self.e_mover.origin[2] + var_b9b6e69def5801e8);
    self.var_a956dd9dc52c323c movetolinked(new_origin - self.e_mover.origin, 0.05);
    wait 0.05;
  }
}

function private function_ad87a39d9ad82e1(usable, player) {
  if(isDefined(player) && isDefined(usable)) {
    mound = usable;
    z_dist = abs(mound.origin[2] - player.origin[2]);

    if(z_dist > 50) {
      return {
        #string: &"", #type: "HINT_NOICON"};
    }

    return {
      #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOICON"};
  }

  return {
    #string: &"", #type: "HINT_NOICON"};
}

function function_ed1f39a6fcb2e77f(event, instance, note, param, var_64ffacba090c91be) {
  sparams = spawnStruct();
  sparams.instance = instance;
  sparams.note = note;
  sparams.param = param;
  sparams.var_64ffacba090c91be = var_64ffacba090c91be;
  callback::callback(event, sparams);
}

function function_5c99f07b9f5eba69(var_514ad48ced161cf8) {
  var_93f0ba585ff21689 = [];

  foreach(var_6449143af5dcf026 in var_514ad48ced161cf8) {
    if(isDefined(var_6449143af5dcf026.mound) && var_6449143af5dcf026.mound utility::ent_flag("can_spawn") && var_6449143af5dcf026.mound getscriptablepartstate("digging_mound") == "dug") {
      var_93f0ba585ff21689[var_93f0ba585ff21689.size] = var_6449143af5dcf026;
    }
  }

  return var_93f0ba585ff21689;
}

function function_676affebd39047b8(var_50c93f307caa0d62) {
  var_da00bd1d75ed71ce = [];

  foreach(var_96573c59a954fc62 in var_50c93f307caa0d62) {
    if(isDefined(var_96573c59a954fc62.mound) && var_96573c59a954fc62.mound utility::ent_flag("can_spawn") && var_96573c59a954fc62.mound getscriptablepartstate("cocoon") == "broken") {
      var_da00bd1d75ed71ce[var_da00bd1d75ed71ce.size] = var_96573c59a954fc62;
    }
  }

  return var_da00bd1d75ed71ce;
}

function function_46e360e8daf50cb4() {
  return 2 + randomint(3);
}

function function_b069c5e7073e2089() {
  level endon(#"game_ended");
  self endon(#"Dig");

  while(true) {
    if(istrue(level.var_b4dda33ddfa10498)) {
      utility::draw_circle(self.origin, sqrt(16384), (1, 0, 0), 1, 0, 1);
    }

    waitframe();
  }
}

function private function_8fb57ed441c7e965(usable, player) {
  if(isDefined(player) && isDefined(usable)) {
    cocoon = usable;
    z_dist = abs(cocoon.origin[2] - player.origin[2]);

    if(z_dist > 200) {
      return {
        #string: &"", #type: "HINT_NOICON"};
    }

    return {
      #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOICON"};
  }

  return {
    #string: &"", #type: "HINT_NOICON"};
}

function function_b078bcb12b7df80e(b_skipped, var_97787b06ac7d7c0f) {
  level endon(#"game_ended");

  if(b_skipped && !var_97787b06ac7d7c0f) {
    return;
  }

  level.var_9286dfceac05819c = var_97787b06ac7d7c0f;
  level thread function_4f46c6003a683292();

  if(var_97787b06ac7d7c0f) {
    return;
  }

  utility::flag_wait("player_dig_piles");
}

function function_13eb341f7b141e3b(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {}
}

function function_611959df67e098ce(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    return;
  }

  utility::flag_wait("player_jumpscare_triggered");
}

function function_b766236f3e11d8d9(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {}
}

function function_f2cf8cc020826682(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    return;
  }
}

function function_1b227b8e22d10c51(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {}
}

function function_2ccb0b6655b4d693() {
  level endon(#"game_ended");

  while(true) {
    wait 0.1;

    if(getdvarint(@ "hash_8bb186c2dd4bc06f", 0)) {
      player = level.players[0];
      function_44e7339b22d63970(player);
    }
  }
}

function private function_d202ca4eeb1ebc2e() {
  level endon(#"game_ended");

  while(true) {
    wait 0.1;

    if(getdvarint(@ "hash_18e45d9295580b36", 0)) {
      setDvar(@ "hash_18e45d9295580b36", 0);

      foreach(p in level.players) {
        if(!isalive(p)) {
          continue;
        }

        scene_node = spawnStruct();
        scene_node.origin = p.origin;
        scene_node.angles = p.angles;
        spawn_origin = p.origin + anglesToForward(p.angles) * 64;
        thread function_d609b995a364404d(scene_node, spawn_origin, p);
      }
    }

    if(getdvarint(@ "hash_ac880d293f9eb691", 0)) {
      setDvar(@ "hash_ac880d293f9eb691", 0);

      foreach(p in level.players) {
        if(!isalive(p)) {
          continue;
        }

        spawn_origin = p.origin + anglesToForward(p.angles) * 128;
        zombie = agent_manager::spawn_agent("<dev string:x24>", spawn_origin, p.angles, "<dev string:x37>");
        movespeed = zm_round_spawning::function_6211dbc10409aa10();
        zombie zombie_utils::function_a8ce00e0448cb6f0(movespeed, "<dev string:x48>", 1);
      }
    }

    if(getdvarint(@ "hash_f97c702d29b67331", 0)) {
      setDvar(@ "hash_f97c702d29b67331", 0);
      n_round = zm_round_logic::function_c00961f92fc28240();

      if(isDefined(level.var_dab84f36260cdff2)) {
        if(n_round < 15) {
          var_beb5a0c1daaf348 = level.var_dab84f36260cdff2.var_73b01f25eb647a35;
        } else if(n_round < 35) {
          var_beb5a0c1daaf348 = level.var_dab84f36260cdff2.var_e909debff4b84462;
        } else if(n_round < 55) {
          var_beb5a0c1daaf348 = level.var_dab84f36260cdff2.var_30c4cd07b94fe37c;
        } else {
          var_beb5a0c1daaf348 = level.var_dab84f36260cdff2.var_286037f4793c2de1;
        }

        foreach(p in level.players) {
          if(!isalive(p)) {
            continue;
          }

          var_776cbec1e29e3c62 = p.origin + (0, 0, 32);
          spawnoptions = common_item::function_65c7b093a7001815(var_776cbec1e29e3c62);
          level common_item::function_38cde6a6acb68ea6(var_beb5a0c1daaf348, 2, spawnoptions);
        }

        iprintlnbold("<dev string:x50>");
      }
    }

    if(getdvarint(@ "hash_761153dac6b6d385", 0) && !level.var_158d47c0fe257d75) {
      level.var_158d47c0fe257d75 = 1;
      setDvar(@ "hash_9a97c82f6d189680", 100);
      setDvar(@ "hash_b4835deecba41914", 0);
      setDvar(@ "hash_da4b7c92d8a43d64", 0);

      foreach(p in level.players) {
        p namespace_baeab8c4ae88f2f::function_1558d73b5f3de20a();
      }

      iprintlnbold("<dev string:x5a>");
    } else if(!getdvarint(@ "hash_761153dac6b6d385", 0) && level.var_158d47c0fe257d75) {
      level.var_158d47c0fe257d75 = 0;
      setDvar(@ "hash_9a97c82f6d189680", 5);
      setDvar(@ "hash_b4835deecba41914", 25);
      setDvar(@ "hash_da4b7c92d8a43d64", 70);
    }

    if(getdvarint(@ "hash_854a8ee83b41499", 0) && !level.var_641e4759cd3d0ee3) {
      level.var_641e4759cd3d0ee3 = 1;
      setDvar(@ "hash_9a97c82f6d189680", 0);
      setDvar(@ "hash_b4835deecba41914", 100);
      setDvar(@ "hash_da4b7c92d8a43d64", 0);

      foreach(p in level.players) {
        p namespace_baeab8c4ae88f2f::function_1558d73b5f3de20a();
      }

      iprintlnbold("<dev string:x77>");
    } else if(!getdvarint(@ "hash_854a8ee83b41499", 0) && level.var_641e4759cd3d0ee3) {
      level.var_641e4759cd3d0ee3 = 0;
      setDvar(@ "hash_9a97c82f6d189680", 5);
      setDvar(@ "hash_b4835deecba41914", 25);
      setDvar(@ "hash_da4b7c92d8a43d64", 70);
    }

    if(getdvarint(@ "hash_c7c30b0f5a3c5cd5", 0) && !level.var_a6086acdfd8d6d9f) {
      level.var_a6086acdfd8d6d9f = 1;
      setDvar(@ "hash_9a97c82f6d189680", 0);
      setDvar(@ "hash_b4835deecba41914", 0);
      setDvar(@ "hash_da4b7c92d8a43d64", 100);

      foreach(p in level.players) {
        p namespace_baeab8c4ae88f2f::function_1558d73b5f3de20a();
      }

      iprintlnbold("<dev string:x97>");
      continue;
    }

    if(!getdvarint(@ "hash_c7c30b0f5a3c5cd5", 0) && level.var_a6086acdfd8d6d9f) {
      level.var_a6086acdfd8d6d9f = 0;
      setDvar(@ "hash_9a97c82f6d189680", 5);
      setDvar(@ "hash_b4835deecba41914", 25);
      setDvar(@ "hash_da4b7c92d8a43d64", 70);
    }
  }
}

function private function_cb8c61b7cff9a17() {
  devgui::function_9082edeb5db93280("<dev string:xb4>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:xd1>", "<dev string:xe2>", &function_7b78d2fee4138f9e);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xfc>", "<dev string:x10a>", &function_67ac0e9883651c);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x121>", "<dev string:x12d>", &function_41c9e5efbf25dd20);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x142>", "<dev string:x154>", &function_a9283fd829b8c230);
  devgui::function_77df7fe7dd273e10();
}

function private function_7b78d2fee4138f9e() {
  setDvar(@ "hash_761153dac6b6d385", !getdvarint(@ "hash_761153dac6b6d385", 0));
}

function private function_67ac0e9883651c() {
  setDvar(@ "hash_854a8ee83b41499", !getdvarint(@ "hash_854a8ee83b41499", 0));
}

function private function_41c9e5efbf25dd20() {
  setDvar(@ "hash_c7c30b0f5a3c5cd5", !getdvarint(@ "hash_c7c30b0f5a3c5cd5", 0));
}

function private function_a9283fd829b8c230() {
  level.var_b4dda33ddfa10498 = !istrue(level.var_b4dda33ddfa10498);
  iprintlnbold("<dev string:x170>" + (level.var_b4dda33ddfa10498 ? "<dev string:x17f>" : "<dev string:x182>"));
}

function private function_bec21efdcf12a64e(var_41e97e4d24e12aca, var_a3f6bf353b4b8628, var_eb30bef0382af7b8) {
  setDvar(@ "hash_9a97c82f6d189680", var_41e97e4d24e12aca);
  setDvar(@ "hash_b4835deecba41914", var_a3f6bf353b4b8628);
  setDvar(@ "hash_da4b7c92d8a43d64", var_eb30bef0382af7b8);
}

function private function_8cecd35787e749a1() {
  level.var_158d47c0fe257d75 = 0;
  level.var_641e4759cd3d0ee3 = 0;
  level.var_a6086acdfd8d6d9f = 0;
  function_bec21efdcf12a64e(5, 25, 70);
}

function private function_231fd15d824ed046(params) {
  if(isDefined(params[0])) {
    level.var_b4dda33ddfa10498 = int(params[0]) != 0;
  } else {
    level.var_b4dda33ddfa10498 = !istrue(level.var_b4dda33ddfa10498);
  }

  iprintlnbold("Mound radius: " + (level.var_b4dda33ddfa10498 ? "ON" : "OFF"));
}

function private function_dfc4927231b47259(params, defaultvalue) {
  var_f1fbc291f2430b1e = defaultvalue;

  if(isDefined(params[0])) {
    var_f1fbc291f2430b1e = int(params[0]) != 0;
  }

  return var_f1fbc291f2430b1e;
}

function private function_44a180cfe04405f4(params) {
  var_f1fbc291f2430b1e = function_dfc4927231b47259(params, 1);

  if(!var_f1fbc291f2430b1e) {
    function_8cecd35787e749a1();
    return;
  }

  level.var_158d47c0fe257d75 = 1;
  level.var_641e4759cd3d0ee3 = 0;
  level.var_a6086acdfd8d6d9f = 0;
  function_bec21efdcf12a64e(100, 0, 0);

  foreach(p in level.players) {
    p.var_e2208f8e26802949 = 0;
    p.var_5cefaea20fb3a96f = 0;
    p namespace_baeab8c4ae88f2f::function_1558d73b5f3de20a();
  }
}

function private function_f2b6930234a28322(params) {
  var_f1fbc291f2430b1e = function_dfc4927231b47259(params, 1);

  if(!var_f1fbc291f2430b1e) {
    function_8cecd35787e749a1();
    return;
  }

  level.var_158d47c0fe257d75 = 0;
  level.var_641e4759cd3d0ee3 = 1;
  level.var_a6086acdfd8d6d9f = 0;
  function_bec21efdcf12a64e(0, 100, 0);

  foreach(p in level.players) {
    p.var_e2208f8e26802949 = 0;
    p.var_5cefaea20fb3a96f = 0;
    p namespace_baeab8c4ae88f2f::function_1558d73b5f3de20a();
  }
}

function private function_616e6752054d8daa(params) {
  var_f1fbc291f2430b1e = function_dfc4927231b47259(params, 1);

  if(!var_f1fbc291f2430b1e) {
    function_8cecd35787e749a1();
    return;
  }

  level.var_158d47c0fe257d75 = 0;
  level.var_641e4759cd3d0ee3 = 0;
  level.var_a6086acdfd8d6d9f = 1;
  function_bec21efdcf12a64e(0, 0, 100);

  foreach(p in level.players) {
    p.var_e2208f8e26802949 = 0;
    p.var_5cefaea20fb3a96f = 0;
    p namespace_baeab8c4ae88f2f::function_1558d73b5f3de20a();
  }
}

function private function_4b1262aed9a9bc26(params) {
  if(!isDefined(level.players) || level.players.size <= 0) {
    return;
  }

  player = level.players[0];

  if(isalive(player)) {
    function_44e7339b22d63970(player);
  }
}

function function_44e7339b22d63970(player) {
  if(player.var_819dfee5ff9a56d6) {
    return;
  }

  if(player.var_3e0f7f960c2c8974 >= level.var_b6a4b93f9f863428) {
    return;
  }

  if(utility::issharedfuncdefined(#"hash_d6a81aba98b43cdc", #"hash_81eb587ae514df01") && ![[utility::getsharedfunc(#"hash_d6a81aba98b43cdc", #"hash_81eb587ae514df01")]]()) {
    return;
  }

  player thread namespace_baeab8c4ae88f2f::function_8e1671683c63ebb6();
  player namespace_baeab8c4ae88f2f::function_1558d73b5f3de20a();
  player.var_3e0f7f960c2c8974++;
}

function function_51f847aef825ec26(player) {
  player enableoffhandweapons();
  player equipment_mp::giveequipment("equip_grappling_hook_dreadspinner_ee", "secondary");
}

function function_a6c65ee7c44b6c6a() {
  level endon(#"game_ended");
  var_711f0743c5d60606 = getnoentvolumearray("give_near_grapple_zone", "script_noteworthy");

  foreach(player in level.players) {
    player.var_d8c18af2d45dcd94 = 0;
  }

  while(true) {
    wait 1;

    foreach(player in level.players) {
      if(isalive(player)) {
        var_e9d8e458f5b08859 = player getscriptablepartstate("ncfd_pedestal_charge") == "on";

        if(!var_e9d8e458f5b08859) {
          continue;
        }

        foreach(volume in var_711f0743c5d60606) {
          if(player istouching(volume) && !player.var_d8c18af2d45dcd94) {
            function_51f847aef825ec26(player);
            player.var_d8c18af2d45dcd94 = 1;
            break;
          }
        }
      }
    }
  }
}

function private function_7120011bd3b5690b() {
  level endon(#"game_ended");
  level utility::flag_wait("digging_initialized");

  while(true) {
    if(isDefined(level.var_45394b2b5d20107f)) {
      foreach(var_50c93f307caa0d62 in level.var_45394b2b5d20107f) {
        foreach(var_96573c59a954fc62 in var_50c93f307caa0d62) {
          cocoon = var_96573c59a954fc62.mound;

          if(!isDefined(cocoon)) {
            continue;
          }

          if(cocoon getscriptablepartstate("cocoon") != "active") {
            continue;
          }

          var_51d97ffc4467e4de = getentitylessscriptablearray(undefined, undefined, cocoon.origin, 72);

          foreach(var_31ca1d13e9585141 in var_51d97ffc4467e4de) {
            if(!isDefined(var_31ca1d13e9585141) || var_31ca1d13e9585141 == cocoon) {
              continue;
            }

            var_1646ecec8f0b5f9d = var_31ca1d13e9585141.type == "equip_combat_bow_fire_pool_mp" || var_31ca1d13e9585141.type == "equip_molotov_pool_sat_mp_p" || var_31ca1d13e9585141.type == "equip_thermobaric_pool_mp_p" || var_31ca1d13e9585141.type == "equip_oil_slick_pool_mp_p" || var_31ca1d13e9585141.type == "equip_propane_tank_pool_br" || var_31ca1d13e9585141.type == "napalmburst_augment_pool" || var_31ca1d13e9585141.type == "equip_thermite_shot_pool_mp_p" || var_31ca1d13e9585141.type == "rex_white_phos_pool_mp";

            if(!var_1646ecec8f0b5f9d) {
              continue;
            }

            var_172b9b7d177fec6f = function_308103dff44b654e(var_31ca1d13e9585141);

            if(!isPlayer(var_172b9b7d177fec6f)) {
              continue;
            }

            cocoon thread attempt_dig_used(var_172b9b7d177fec6f);
            break;
          }
        }
      }
    }

    wait 0.1;
  }
}

function private function_308103dff44b654e(var_5def96cebe403301) {
  if(isDefined(var_5def96cebe403301.var_7f406cb56e4d92a4) && isPlayer(var_5def96cebe403301.var_7f406cb56e4d92a4.owner)) {
    return var_5def96cebe403301.var_7f406cb56e4d92a4.owner;
  }

  if(isPlayer(var_5def96cebe403301.owner)) {
    return var_5def96cebe403301.owner;
  }

  if(isDefined(var_5def96cebe403301.inflictor) && isPlayer(var_5def96cebe403301.inflictor.owner)) {
    return var_5def96cebe403301.inflictor.owner;
  }

  if(isPlayer(var_5def96cebe403301.inflictor)) {
    return var_5def96cebe403301.inflictor;
  }
}