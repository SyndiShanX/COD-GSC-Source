/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_30c34e2b277cc4d0.gsc
**********************************************/

#using scripts\mp\player_banter.gsc;
#using scripts\mp\crafting_table.gsc;
#using scripts\mp\zm\systems\zm_vo.gsc;
#using scripts\mp\zm\systems\zm_round_reward_bundle.gsc;
#using scripts\mp\zm\systems\zm_round_logic.gsc;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\scene;
#using scripts\common\scriptable;
#using scripts\common\system;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\mp\battlechatter_mp;
#using scripts\mp\equipment;
#using scripts\mp\loot\common_item;

#namespace namespace_44936574cfc2c3b5;

function private autoexec __init__system__() {
  system::register(#"hash_d73b4dc6cd32794c", undefined, &pre_init, &init);
}

function private pre_init() {}

function private init() {
  if(!getdvarint(@ "hash_dfe5227c40e9c4e0", 0)) {
    return;
  }

  if(level.disable_firefly_bullseye_ee) {
    return;
  }

  level._effect["trophy_glow"] = loadfxasset("vfx_sat_firefly_trophy_glow");
  level utility::flag_wait("zm_quest_initialized");
  level utility::flag_wait("zm_sat_firefly_script_bullseye_ee_cs_completed");
  zm_quest::register_quest_step(#"bullseye_ee", #"touch_trophy", &function_c4d82282b1a86921, &function_1579ffabc4788386);
  zm_quest::register_quest_step(#"bullseye_ee", #"pickup_axe", &function_c4d81f82b1a86288, &function_1579feabc4788153);
  zm_quest::register_quest_step(#"bullseye_ee", #"hit_target", &function_c4d82082b1a864bb, &function_1579fdabc4787f20);
  zm_quest::register_quest_step(#"bullseye_ee", #"give_prize", &function_c4d82582b1a86fba, &function_157a04abc4788e85);
  level.var_bace8ffbbd5a64e5 = zm_quest::get_quest(#"bullseye_ee");
  level.var_9e7be97e047798 = [#"touch_trophy", #"pickup_axe", #"hit_target", #"give_prize"];
  level.var_bace8ffbbd5a64e5.var_f725df16a798daf2 = getdvarint(@ "hash_31a08ead636892cb", 1);
  level thread function_10b2ccff31e8afbe();

  function_9bdb6c42ec2d2ba9();
}

function private function_10b2ccff31e8afbe() {
  level endon(#"game_ended");
  level utility::flag_wait("begin_round_logic");
  trophy = getEnt("bullseye_ee_trophy", "script_noteworthy");
  level.var_bace8ffbbd5a64e5.trophy = trophy;

  if(zm_quest::function_73720cdf21c3cfd7(#"bullseye_ee", #"hash_d61f53977a395bb6") == 1) {
    level.var_bace8ffbbd5a64e5.var_12580c80418cec43 = zm_quest::function_73720cdf21c3cfd7(#"bullseye_ee", #"hash_83906a7889af845b") ?? 0;
    function_7253d0d4dcd273b3(level.var_bace8ffbbd5a64e5.var_12580c80418cec43);
    return;
  }

  level thread zm_quest::start_quest(#"bullseye_ee");
  s_loc = utility::getStruct("bullseye_target_start", "script_noteworthy");
  targets = utility::getStructArray(s_loc.target);
  level.var_bace8ffbbd5a64e5.targets = targets;
  level.var_bace8ffbbd5a64e5.var_e670ef601c8cc327 = 0;
  level.var_bace8ffbbd5a64e5.var_12580c80418cec43 = 0;
  level callback::add(#"player_connect", &function_7fb4211963eb4a6f);
}

function function_7fb4211963eb4a6f(params) {
  xuid = self getxuid();
  var_6df1da6d3f0e3 = level.var_bace8ffbbd5a64e5.var_dd217d98bc8a2321;

  if(isDefined(var_6df1da6d3f0e3)) {
    if(arraycontains(var_6df1da6d3f0e3, xuid)) {
      self.bullseye_win = 1;
    }
  }
}

function private function_c4d82282b1a86921(b_skipped, var_97787b06ac7d7c0f) {
  if(var_97787b06ac7d7c0f) {
    function_d2e0e7316a7831cf();
    return;
  }

  level.var_bace8ffbbd5a64e5 thread function_a5c627cb9029e074();
  function_660bc7a37c334fbd(#"touch_trophy", &function_49a37a1e417f736);
  s_loc = utility::getStruct("firefly_trophy_interact", "script_noteworthy");
  level.var_bace8ffbbd5a64e5.var_86cf62a2d0a65b6f = zm_quest::function_91f9590e98d57ff6(s_loc.origin, &function_be1eea03ecf5edc6, &function_48ee015e72644338, "extrasmallnohint");
  utility::flag_wait("trophy_touched");
}

function private function_1579ffabc4788386(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped && !var_97787b06ac7d7c0f) {
    if(!level.var_bace8ffbbd5a64e5.var_b0d923ccf0945b18) {
      level.var_bace8ffbbd5a64e5.var_b0d923ccf0945b18 = level.players[0];
    }

    utility::flag_set("<dev string:x24>");
  }

  if(level.var_bace8ffbbd5a64e5.var_86cf62a2d0a65b6f) {
    level.var_bace8ffbbd5a64e5.var_86cf62a2d0a65b6f zm_quest::function_9170db4686f796e2();
  }
}

function private function_49a37a1e417f736() {
  profilestart();
  level utility::flag_clear("trophy_touched");
  level.var_bace8ffbbd5a64e5.var_b0d923ccf0945b18 = undefined;
  profilestop();
}

function private function_be1eea03ecf5edc6(player) {
  if(!level.var_bace8ffbbd5a64e5.var_b0d923ccf0945b18 && !player.var_923a5db5f73853da && !player.bullseye_win) {
    if(level.var_bace8ffbbd5a64e5.trophy) {
      ignoregroup = level.players;
      result = trace::ray_trace(player getEye(), level.var_bace8ffbbd5a64e5.trophy.origin, ignoregroup);
      var_90ec0886f9ccf215 = result["entity"];

      if(!var_90ec0886f9ccf215) {
        return;
      }

      playfxontagforclients(utility::getfx("trophy_glow"), level.var_bace8ffbbd5a64e5.trophy, "tag_origin", player);
      player playsoundtoplayer("evt_zm_firefly_ee_bullseye_event_start", player);
    }

    level.var_bace8ffbbd5a64e5.var_b0d923ccf0945b18 = player;
    level.var_bace8ffbbd5a64e5.var_b0d923ccf0945b18 thread function_d5fd1b368b3dc85();

    if(player zm_vo::function_c8eac744bb525580()) {
      level thread player_banter::function_3b5ae9db63bad39(#"hash_ed09448ca0c1b819", [player], undefined, 1);
    } else {
      level thread battlechatter_mp::trysaylocalsound(player, #"hash_5212ed7ec42f115a", undefined, undefined, undefined, undefined, undefined, undefined, 1);
    }

    utility::flag_set("trophy_touched");
  }
}

function private function_48ee015e72644338(interact, player) {
  ignoregroup = level.players;
  result = trace::ray_trace(player getEye(), level.var_bace8ffbbd5a64e5.trophy.origin, ignoregroup);
  var_90ec0886f9ccf215 = result["<dev string:x33>"];

  if(var_90ec0886f9ccf215) {
    sphere(interact.origin, 10, (1, 0, 0));
  }

  return {
    #string: &"", #type: "HINT_NOBUTTON"};
}

function private function_c4d81f82b1a86288(b_skipped, var_97787b06ac7d7c0f) {
  if(var_97787b06ac7d7c0f) {
    return;
  }

  player = level.var_bace8ffbbd5a64e5.var_b0d923ccf0945b18;

  if(!player) {
    return;
  }

  var_f1fda4194b5323db = self;
  var_f1fda4194b5323db function_660bc7a37c334fbd(#"pickup_axe", &function_b73b694288cd2303);
  level.var_bace8ffbbd5a64e5.var_d84ae0bab600001d = function_23fe3f1426b0e895(player);
  var_f1fda4194b5323db childthread function_1c99319f0bbab816(player);

  if(!level callback::exists(#"player_item_pickup", &function_10d5490574837f85)) {
    level callback::add(#"player_item_pickup", &function_10d5490574837f85);
  }

  level utility::flag_wait("got_bullseye_axe");
}

function private function_1579feabc4788153(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped && !var_97787b06ac7d7c0f) {
    assert(level.var_bace8ffbbd5a64e5.var_b0d923ccf0945b18, "<dev string:x3a>");
    var_3eebad4f7884c91a = level.var_bace8ffbbd5a64e5.var_d84ae0bab600001d;
    assert(var_3eebad4f7884c91a, "<dev string:x52>");
    var_3eebad4f7884c91a function_130d52874e280b5c(level.var_bace8ffbbd5a64e5.var_b0d923ccf0945b18);
  }

  function_e2d28fc377bebc2();

  if(level callback::exists(#"player_item_pickup", &function_10d5490574837f85)) {
    level callback::remove(#"player_item_pickup", &function_10d5490574837f85);
  }
}

function private function_b73b694288cd2303() {
  profilestart();
  level utility::flag_clear("got_bullseye_axe");

  if(level callback::exists(#"player_item_pickup", &function_10d5490574837f85)) {
    level callback::remove(#"player_item_pickup", &function_10d5490574837f85);
  }

  function_e2d28fc377bebc2();
  function_a4a90eb542c8e089();
  profilestop();
}

function private function_e2d28fc377bebc2() {
  if(level.var_bace8ffbbd5a64e5.var_d84ae0bab600001d.var_8b13c8f0c49ef99d) {
    level.var_bace8ffbbd5a64e5.var_d84ae0bab600001d.var_8b13c8f0c49ef99d zm_quest::function_9170db4686f796e2();
    level.var_bace8ffbbd5a64e5.var_d84ae0bab600001d.var_8b13c8f0c49ef99d = undefined;
  }
}

function private function_a4a90eb542c8e089() {
  if(level.var_bace8ffbbd5a64e5.var_d84ae0bab600001d) {
    level.var_bace8ffbbd5a64e5.var_d84ae0bab600001d freescriptable();
    level.var_bace8ffbbd5a64e5.var_d84ae0bab600001d = undefined;
  }
}

function private function_23fe3f1426b0e895(player) {
  profilestart();

  if(!isPlayer(player) || !player) {
    assertmsg("<dev string:x6d>");
    profilestop();
    return;
  }

  var_10a9a107f987c479 = utility::getStruct("combataxe_bullseye_ee_start", "targetname");
  var_8f41d3a47964778d = utility::getStruct("bullseye_pickup_axe", "script_noteworthy");
  var_70d9d20e5183172d = [#"teamselect", player getentitynumber()];
  item = spawnscriptable(%"zm_sat_firefly_bullseye_ee_axe", var_8f41d3a47964778d.origin, var_8f41d3a47964778d.angles, undefined, var_70d9d20e5183172d);
  item.var_7a65426f252841e7 = 1;
  item.owningplayer = player;
  item.var_8b13c8f0c49ef99d = zm_quest::function_91f9590e98d57ff6(var_10a9a107f987c479, &function_130d52874e280b5c, &function_d72d9f5deea0d892, "extrasmallnohint");
  item.var_8b13c8f0c49ef99d.var_3eebad4f7884c91a = item;
  profilestop();
  return item;
}

function private function_1c99319f0bbab816(var_b0d923ccf0945b18) {
  self notify(#"hash_80e08af23efcb097");
  self endon(#"hash_80e08af23efcb097");
  level endon(#"game_ended");
  level endon(#"got_bullseye_axe");

  if(!var_b0d923ccf0945b18) {
    assertmsg("<dev string:x92>");
    return;
  }

  var_b0d923ccf0945b18 endon(#"death_or_disconnect");
  var_8f41d3a47964778d = utility::getStruct("bullseye_pickup_axe", "script_noteworthy");
  wait getdvarint(@ "hash_32eddb327fd843ea", 30);

  while(true) {
    waitframe();

    if(!utility::within_fov(var_b0d923ccf0945b18.origin, var_b0d923ccf0945b18.angles, var_8f41d3a47964778d.origin, cos(50))) {
      function_e2d28fc377bebc2();
      function_a4a90eb542c8e089();
      level.var_bace8ffbbd5a64e5 notify(#"hash_fa546b85cd8d360a");
      break;
    }
  }
}

function private function_130d52874e280b5c(player) {
  if(self.var_3eebad4f7884c91a && self.var_3eebad4f7884c91a.owningplayer != player) {
    return;
  }

  currentequipment = player equipment_mp::getcurrentequipment("primary");
  currentammo = 0;
  player playsoundtoplayer("uin_zm_common_pickup_item", player);

  if(currentequipment) {
    currentammo = player equipment_mp::getequipmentammo(currentequipment);
  }

  if(currentequipment && currentequipment != "equip_combataxe") {
    player crafting_table::drop_item(currentequipment, currentammo);
  }

  player equipment_mp::giveequipment("equip_combataxe", "primary");
  player function_a167d0599bc22fdc(2);
  utility::flag_set("got_bullseye_axe");

  if(self.var_3eebad4f7884c91a) {
    self.var_3eebad4f7884c91a freescriptable();
  }
}

function private function_d72d9f5deea0d892(interact, player) {
  return {
    #string: &"", #type: "HINT_NOBUTTON"};
}

function private function_10d5490574837f85(params) {
  profilestart();

  if(!params.itembundle.ref) {
    profilestop();
    return;
  }

  itembundle = params.itembundle;
  item = params.item;

  switch (itembundle.ref) {
    case #"hash_c018a696dcbb53a8":
      if(item.var_9f20dc1eea7a447c) {
        level utility::flag_set("got_bullseye_axe");
      }

      break;
  }

  profilestop();
}

function private function_c4d82082b1a864bb(b_skipped, var_97787b06ac7d7c0f) {
  var_f1fda4194b5323db = self;

  if(var_97787b06ac7d7c0f) {
    return;
  }

  player = level.var_bace8ffbbd5a64e5.var_b0d923ccf0945b18;

  if(!player) {
    return;
  }

  var_f1fda4194b5323db function_660bc7a37c334fbd(#"hit_target", &function_ad42be94155a15d8);

  if(!level callback::exists(#"equipment_use", &function_93e73bd1cec7b7d8)) {
    level callback::add(#"equipment_use", &function_93e73bd1cec7b7d8);
  }

  scriptable::scriptable_adddamagedcallback(&function_15e75234fa8e34c3);
  level.var_bace8ffbbd5a64e5.current_target = function_4df692c49ba703ee(player);
  var_f1fda4194b5323db childthread function_164e09f877344f9c();
  level utility::flag_wait("bullseye_start");
  level childthread function_6a03b8a75e66d0dc();
  level childthread function_5fb53d780f3a6cad();
  level childthread function_fae8973d22625e20();
  level utility::flag_wait_any("bullseye_time_up", "bullseye_win", "bullseye_failed");

  if(level.var_bace8ffbbd5a64e5.var_e670ef601c8cc327 < 7) {
    level.var_bace8ffbbd5a64e5.var_12580c80418cec43 = 0;
  }

  if(level.var_bace8ffbbd5a64e5.var_e670ef601c8cc327 >= 7) {
    level.var_bace8ffbbd5a64e5.var_12580c80418cec43 = 1;
  }

  if(level.var_bace8ffbbd5a64e5.var_e670ef601c8cc327 >= 10) {
    level.var_bace8ffbbd5a64e5.var_12580c80418cec43 = 2;
  }

  zm_quest::function_4eefe6de31f5ddab(#"bullseye_ee", #"hash_83906a7889af845b", level.var_bace8ffbbd5a64e5.var_12580c80418cec43);
}

function private function_1579fdabc4787f20(b_skipped, var_97787b06ac7d7c0f) {
  scriptable::function_dc174fecebb79952(&function_15e75234fa8e34c3);

  if(level callback::exists(#"equipment_use", &function_93e73bd1cec7b7d8)) {
    level callback::remove(#"equipment_use", &function_93e73bd1cec7b7d8);
  }

  s_loc = utility::getStruct("bullseye_target_start", "script_noteworthy");
  targets = utility::getStructArray(s_loc.target);
  level.var_bace8ffbbd5a64e5.targets = targets;

  if(level.var_bace8ffbbd5a64e5.current_target) {
    level.var_bace8ffbbd5a64e5.current_target utility::function_7c10ea82c1e305b8("model", "off");
    level.var_bace8ffbbd5a64e5.current_target utility::function_7c10ea82c1e305b8("vfx", "hit");
    wait 0.5;
    level.var_bace8ffbbd5a64e5.current_target freescriptable();
  }
}

function private function_ad42be94155a15d8() {
  profilestart();
  level utility::flag_clear("bullseye_start");
  level utility::flag_clear("bullseye_win");
  level utility::flag_clear("bullseye_time_up");
  level utility::flag_clear("bullseye_failed");
  level.var_bace8ffbbd5a64e5.var_e670ef601c8cc327 = 0;
  level.var_bace8ffbbd5a64e5.var_12580c80418cec43 = 0;
  s_loc = utility::getStruct("bullseye_target_start", "script_noteworthy");
  targets = utility::getStructArray(s_loc.target);
  level.var_bace8ffbbd5a64e5.targets = targets;
  scriptable::function_dc174fecebb79952(&function_15e75234fa8e34c3);

  if(level callback::exists(#"equipment_use", &function_93e73bd1cec7b7d8)) {
    level callback::remove(#"equipment_use", &function_93e73bd1cec7b7d8);
  }

  if(level.var_bace8ffbbd5a64e5.current_target) {
    level.var_bace8ffbbd5a64e5.current_target freescriptable();
    level.var_bace8ffbbd5a64e5.current_target = undefined;
  }

  profilestop();
}

function private function_15e75234fa8e34c3(einflictor, eattacker, instance, idamage, idflags, smeansofdeath, objweapon, vdir, vpoint, modelindex, partname) {
  if(instance.type != % "sat_zm_firefly_bullseye_target") {
    return;
  }

  if(!level.var_bace8ffbbd5a64e5.var_b0d923ccf0945b18) {
    return;
  }

  if(!isPlayer(eattacker) || eattacker != level.var_bace8ffbbd5a64e5.var_b0d923ccf0945b18) {
    return;
  }

  equipmentref = equipment_mp::function_fdc4a655fbde0dec(objweapon.basename);

  if(!equipment_mp::isequipmentlethal(equipmentref) || equipmentref != "equip_combataxe") {
    return;
  }

  if(instance.flag) {
    level utility::flag_set(instance.flag);
    instance utility::function_7c10ea82c1e305b8("model", "off");
    instance utility::function_7c10ea82c1e305b8("vfx", "hit");
    instance notify(#"target_hit");
    eattacker.var_e2cbe81f0de9b877 = eattacker equipment_mp::getequipmentammo("equip_combataxe");
    eattacker thread function_a167d0599bc22fdc(2);
    return;
  }

  level.var_bace8ffbbd5a64e5.var_e670ef601c8cc327++;

  if(instance.var_2b0c20cebe23ba0b) {
    instance.var_2b0c20cebe23ba0b delete();
  }

  if(level.var_bace8ffbbd5a64e5.var_f725df16a798daf2 && utility::flag("bullseye_start")) {
    var_9684a7a4b41045d3 = eattacker equipment_mp::getequipmentammo("equip_combataxe");

    if(var_9684a7a4b41045d3 <= 0) {
      eattacker equipment_mp::setequipmentammo("equip_combataxe", 1);
    }
  }

  instance utility::function_7c10ea82c1e305b8("model", "off");
  instance utility::function_7c10ea82c1e305b8("vfx", "hit");
  instance notify(#"target_hit");
}

function private function_93e73bd1cec7b7d8(params) {
  if(!level.var_bace8ffbbd5a64e5.var_b0d923ccf0945b18) {
    return;
  }

  if(params.player == level.var_bace8ffbbd5a64e5.var_b0d923ccf0945b18) {
    if(params.ref == "equip_combataxe") {
      params.player thread function_5c2197ecceb73d94(params.ref);
    }
  }
}

function private function_5c2197ecceb73d94(equipmentref) {
  self notify(#"hash_a32159f659434f0e");
  self endon(#"hash_a32159f659434f0e");
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"bullseye_win");
  self endon(#"bullseye_time_up");
  self endon(#"bullseye_failed");

  if(!level.var_bace8ffbbd5a64e5) {
    assertmsg("<dev string:xc7>");
    return;
  }

  level.var_bace8ffbbd5a64e5 endon(#"hash_7466bf971b3e8c15", #"hash_c6f4512e4361dc58", #"zm_quest_completed");
  var_83f3cba0a7d7f738 = zm_quest::function_878e500f7d327f32(#"bullseye_ee", #"hit_target");

  if(!var_83f3cba0a7d7f738) {
    assertmsg("<dev string:xe5>");
    return;
  }

  var_83f3cba0a7d7f738 endon(#"hash_2c4eefaf7e2b24b6");

  if(level.var_bace8ffbbd5a64e5.var_f725df16a798daf2 && utility::flag("bullseye_start")) {
    wait 3;
    var_9684a7a4b41045d3 = equipment_mp::getequipmentammo(equipmentref);

    if(var_9684a7a4b41045d3 <= 0) {
      equipment_mp::setequipmentammo(equipmentref, 1);
    }
  }
}

function private function_4df692c49ba703ee(player) {
  profilestart();

  if(!player) {
    assertmsg("<dev string:x10c>");
    profilestop();
    return;
  }

  s_loc = utility::getStruct("bullseye_target_start", "script_noteworthy");
  var_70d9d20e5183172d = [#"teamselect", player getentitynumber()];
  var_5ddea964f429e3cf = spawnscriptable(%"sat_zm_firefly_bullseye_target", s_loc.origin, s_loc.angles, undefined, var_70d9d20e5183172d);
  var_5ddea964f429e3cf.health = 100000;
  var_5ddea964f429e3cf.aicategory = "normal";
  var_5ddea964f429e3cf.var_a03f571fe06a52b8 = 1;
  var_5ddea964f429e3cf.flag = "bullseye_start";
  var_5ddea964f429e3cf.owningplayer = player;
  profilestop();
  return var_5ddea964f429e3cf;
}

function private function_164e09f877344f9c() {
  self notify(#"hash_2074754d4be4f762");
  self endon(#"hash_2074754d4be4f762");
  level endon(#"game_ended");
  level endon(#"bullseye_start");
  wait getdvarint(@ "hash_c8e39a4d14c3f87b", 30);
  level.var_bace8ffbbd5a64e5.current_target utility::function_7c10ea82c1e305b8("model", "off");
  level.var_bace8ffbbd5a64e5.current_target utility::function_7c10ea82c1e305b8("vfx", "hit");
  level.var_bace8ffbbd5a64e5.current_target freescriptable();
  level.var_bace8ffbbd5a64e5 notify(#"hash_fa546b85cd8d360a");
}

function private function_6a03b8a75e66d0dc() {
  level endon(#"game_ended");
  level endon(#"bullseye_win");
  level endon(#"bullseye_time_up");
  level endon(#"bullseye_failed");
  player = level.var_bace8ffbbd5a64e5.var_b0d923ccf0945b18;

  if(!player) {
    assertmsg("<dev string:x10c>");
    return;
  }

  player endon(#"death_or_disconnect");

  while(true) {
    spawn_target(player);
    waitframe();
  }
}

function private spawn_target(player) {
  if(!player) {
    return;
  }

  var_41fa64a632171757 = 0;

  if(level.var_bace8ffbbd5a64e5.var_e670ef601c8cc327 >= 3) {
    var_41fa64a632171757 = 1;
  }

  if(level.var_bace8ffbbd5a64e5.var_e670ef601c8cc327 >= 10) {
    level utility::flag_set("bullseye_win");
    return;
  }

  if(level.var_bace8ffbbd5a64e5.targets.size == 0 || !level.var_bace8ffbbd5a64e5.targets) {
    s_loc = utility::getStruct("bullseye_target_start", "script_noteworthy");
    targets = utility::getStructArray(s_loc.target);
    level.var_bace8ffbbd5a64e5.targets = targets;
  }

  s_loc = utility::array_random(level.var_bace8ffbbd5a64e5.targets);
  level.var_bace8ffbbd5a64e5.targets = arrayremove(level.var_bace8ffbbd5a64e5.targets, s_loc);
  var_70d9d20e5183172d = [#"teamselect", player getentitynumber()];
  var_5ddea964f429e3cf = spawnscriptable(%"sat_zm_firefly_bullseye_target", s_loc.origin, s_loc.angles, undefined, var_70d9d20e5183172d);
  var_5ddea964f429e3cf.health = 100000;
  var_5ddea964f429e3cf.aicategory = "normal";
  var_5ddea964f429e3cf.var_a03f571fe06a52b8 = 1;
  var_5ddea964f429e3cf.owningplayer = player;

  sphere(var_5ddea964f429e3cf.origin, 20, (1, 0, 0), 0, 5);

  if(var_41fa64a632171757 && var_5ddea964f429e3cf) {
    var_5ddea964f429e3cf.var_731dd861372cfe5d = s_loc.origin;
    var_5ddea964f429e3cf childthread function_f56561102b3c84c();
  }

  if(var_5ddea964f429e3cf) {
    level.var_bace8ffbbd5a64e5.current_target = var_5ddea964f429e3cf;
  }

  var_5ddea964f429e3cf waittill(#"target_hit");
  var_5ddea964f429e3cf freescriptable();
}

function private function_f56561102b3c84c() {
  self endon(#"death");
  self endon(#"bullseye_win");
  self endon(#"bullseye_time_up");
  self endon(#"bullseye_failed");
  self endon(#"target_hit");
  leftpos = anglestoleft(self.angles) * 48 + (0, 0, 40);
  var_3646a57f92ee2494 = utility::spawn_model("tag_origin", self.origin + leftpos, self.angles);
  utility::scriptable_setparententity(var_3646a57f92ee2494);
  self.var_2b0c20cebe23ba0b = var_3646a57f92ee2494;

  sphere(var_3646a57f92ee2494.origin, 20, (1, 0, 0), 0, 10);

  var_7e8d3f7bd45c253c = ["vertical", "horizontal", "circle"];
  var_9274efd24b6761a7 = utility::array_random(var_7e8d3f7bd45c253c);

  switch (var_9274efd24b6761a7) {
    case #"hash_91e23845b57069b":
      startpos = self.var_731dd861372cfe5d;
      endpos = (self.origin[0], self.origin[1], self.origin[2] + 200);

      while(true) {
        if(var_3646a57f92ee2494) {
          var_3646a57f92ee2494 moveTo(endpos, 5);
        }

        wait 5;
        wait 1;

        if(var_3646a57f92ee2494) {
          var_3646a57f92ee2494 moveTo(startpos, 5);
        }

        wait 5;
        wait 1;
      }

      break;
    case #"hash_5ed103ce4e13e1c9":
      startpos = self.var_731dd861372cfe5d;
      endpos = startpos + anglestoleft(self.angles) * 200;

      while(true) {
        if(var_3646a57f92ee2494) {
          var_3646a57f92ee2494 moveTo(endpos, 5);
        }

        wait 5;
        wait 1;

        if(var_3646a57f92ee2494) {
          var_3646a57f92ee2494 moveTo(startpos, 5);
        }

        wait 5;
        wait 1;
      }

      break;
    case #"hash_e4c599d868b9bce9":
      var_71e3a74a1efa95ee = randomintrange(0, 1);
      var_ba7a500dd57426ba = 180;

      if(var_71e3a74a1efa95ee) {
        var_ba7a500dd57426ba = -180;
      }

      while(true) {
        if(var_3646a57f92ee2494) {
          var_3646a57f92ee2494 rotateTo((var_3646a57f92ee2494.angles[0], var_3646a57f92ee2494.angles[1], var_3646a57f92ee2494.angles[2] + var_ba7a500dd57426ba), 5);
        }

        wait 5;
        wait 0.2;

        if(var_3646a57f92ee2494) {
          var_3646a57f92ee2494 rotateTo((var_3646a57f92ee2494.angles[0], var_3646a57f92ee2494.angles[1], var_3646a57f92ee2494.angles[2] + var_ba7a500dd57426ba), 5);
        }

        wait 5;
        wait 0.2;
      }

      break;
    default:
      break;
  }
}

function private function_5fb53d780f3a6cad() {
  self notify(#"hash_9c445a32a7ef3b5b");
  self endon(#"hash_9c445a32a7ef3b5b");
  level endon(#"bullseye_win");
  wait getdvarint(@ "hash_96fb8a46628e5331", 20);
  level utility::flag_set("bullseye_time_up");
}

function private function_fae8973d22625e20() {
  self notify(#"hash_d4bc7ccc87be8147");
  self endon(#"hash_d4bc7ccc87be8147");
  level endon(#"bullseye_win");
  level endon(#"bullseye_time_up");

  if(!level.var_bace8ffbbd5a64e5.var_b0d923ccf0945b18) {
    return;
  }

  player = level.var_bace8ffbbd5a64e5.var_b0d923ccf0945b18;
  player endon(#"death_or_disconnect");

  while(true) {
    zone = zone_manager::function_90e5c3e2272b0130(player.origin);

    if(!issubstr(zone.script_zone_name, "lakefront") || issubstr(zone.script_zone_name, "zone_ts_w")) {
      level utility::flag_set("bullseye_failed");
      break;
    }

    waitframe();
  }
}

function private function_c4d82582b1a86fba(b_skipped, var_97787b06ac7d7c0f) {
  var_f1fda4194b5323db = self;

  if(var_97787b06ac7d7c0f) {
    return;
  }

  var_f1fda4194b5323db function_660bc7a37c334fbd(#"give_prize", &function_9ebc667d0155e90d);
  player = level.var_bace8ffbbd5a64e5.var_b0d923ccf0945b18;

  if(!player || utility::flag("bullseye_failed")) {
    return;
  }

  s_loc = utility::getStruct("bullseye_mr_peek_dance_scene");
  player.var_923a5db5f73853da = 1;

  if(level.var_bace8ffbbd5a64e5.var_12580c80418cec43 == 0) {
    playsoundatpos(s_loc.origin, "evt_zm_firefly_ee_mrpeeks_stinger");
    player thread function_9053e62ef0a8177d();
    return;
  }

  player.bullseye_win = 1;
  xuid = player getxuid();

  if(!isDefined(level.var_bace8ffbbd5a64e5.var_dd217d98bc8a2321)) {
    level.var_bace8ffbbd5a64e5.var_dd217d98bc8a2321 = [];
  }

  level.var_bace8ffbbd5a64e5.var_dd217d98bc8a2321[level.var_bace8ffbbd5a64e5.var_dd217d98bc8a2321.size] = xuid;
  level childthread function_81ddc664fe31b11d(s_loc);
  shot_length = level.var_bace8ffbbd5a64e5.var_6d147da804fde6ea scene::function_b3c7b792a7a154fa("shot_ending") - 0.5;
  wait shot_length;
  playsoundatpos(s_loc.origin, "evt_ee_complete_success_stinger");
  zm_quest::function_4eefe6de31f5ddab(#"bullseye_ee", #"hash_d61f53977a395bb6", 1);
  spawn_rewards(level.var_bace8ffbbd5a64e5.var_12580c80418cec43);
}

function private function_157a04abc4788e85(b_skipped, var_97787b06ac7d7c0f) {
  level.var_bace8ffbbd5a64e5.var_e670ef601c8cc327 = 0;
  level.var_bace8ffbbd5a64e5.var_12580c80418cec43 = 0;

  if(level.var_bace8ffbbd5a64e5.var_b0d923ccf0945b18 && level.var_bace8ffbbd5a64e5.var_b0d923ccf0945b18.var_e2cbe81f0de9b877) {
    level.var_bace8ffbbd5a64e5.var_b0d923ccf0945b18 thread function_a167d0599bc22fdc(level.var_bace8ffbbd5a64e5.var_b0d923ccf0945b18.var_e2cbe81f0de9b877);
  }

  level.var_bace8ffbbd5a64e5.var_b0d923ccf0945b18 = undefined;
  function_8f22183e2612db4();
}

function private function_9ebc667d0155e90d() {}

function private function_81ddc664fe31b11d(var_5990ce3727e634d1) {
  var_14b6c53c0e75e7e6 = utility::spawn_model(%"t10_zm_mystery_box_plinth_bunny_fxanim", (0, 0, 0));
  sceneroot = spawnStruct();
  sceneroot.origin = var_5990ce3727e634d1.origin;
  sceneroot.angles = var_5990ce3727e634d1.angles;
  playsoundatpos(var_5990ce3727e634d1.origin, "evt_zm_firefly_ee_bullseye_mrpeeks_dance_mix");
  level.var_bace8ffbbd5a64e5.var_6d147da804fde6ea = sceneroot;
  sceneroot scene::init(var_14b6c53c0e75e7e6, "shot_ending", "t10_zm_cosmic_bowling_openning_1p");
  sceneroot scene::play(var_14b6c53c0e75e7e6, "shot_ending", "t10_zm_cosmic_bowling_openning_1p");
}

function private spawn_rewards(var_12580c80418cec43 = 0) {
  level endon(#"game_ended");
  s_loc = utility::getStruct("bullseye_reward_pos");
  var_dd2e2c2ff10ba73c = s_loc.origin;
  s_loc = utility::getStruct("bullseye_mr_peek_dance_scene");
  itemorigin = s_loc.origin;

  if(!isDefined(var_dd2e2c2ff10ba73c)) {
    return;
  }

  player = level.var_bace8ffbbd5a64e5.var_b0d923ccf0945b18;

  if(!player) {
    return;
  }

  player endon(#"death_or_disconnect");
  var_43b972fc76cfe001 = 0;
  var_aa2106dd117931c2 = 0;
  var_8b5270de14dff72e = undefined;

  switch (var_12580c80418cec43) {
    case 1:
      var_8b5270de14dff72e = namespace_cd6e66e0a099c35f::function_8cbad2bff5b7cc1("zm_round_reward_bundle_bullseye_ee_rewards", "Tier1");
      break;
    case 2:
      var_8b5270de14dff72e = namespace_cd6e66e0a099c35f::function_8cbad2bff5b7cc1("zm_round_reward_bundle_bullseye_ee_rewards", "Tier2");
      params = spawnStruct();
      params.timestamp = gettime();
      params.questname = #"bullseye_ee";
      params.var_be82617e5e8087bd = [player];
      params.event = #"zm_sq_quest_complete";
      level callback::callback(#"hash_6c71d319dc089c27", params);
      level callback::callback("zm_sq_quest_complete", params);
      break;
  }

  function_7253d0d4dcd273b3(var_12580c80418cec43);

  for(i = 0; i < var_8b5270de14dff72e.size; i++) {
    if(var_8b5270de14dff72e[i]) {
      random_point = getrandomnavpoint(var_dd2e2c2ff10ba73c, 200) + (0, 0, 4);
      common_item::function_47324f290423b2d1(var_8b5270de14dff72e[i], itemorigin, random_point, undefined, 1);
      wait 0.25;
    }
  }

  if(player zm_vo::function_c8eac744bb525580()) {
    level thread player_banter::function_3b5ae9db63bad39(#"bullseye_win", [player], undefined, 1);
    return;
  }

  level thread battlechatter_mp::trysaylocalsound(player, #"bc_flavor_player_positive", undefined, undefined, undefined, undefined, undefined, undefined, 1);
}

function private function_7253d0d4dcd273b3(var_12580c80418cec43) {
  switch (var_12580c80418cec43) {
    case 2:
      if(level.var_bace8ffbbd5a64e5.trophy) {
        level.var_bace8ffbbd5a64e5.trophy setModel("sat_zm_axe_throwing_trophy_silver");
      }

      break;
  }
}

function private function_9053e62ef0a8177d() {
  self notify(#"hash_37a8fbd39c94c23");
  self endon(#"hash_37a8fbd39c94c23");
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  var_49f7091014d2c59 = zm_round_logic::function_c00961f92fc28240();
  var_d573ae91a5032f2e = var_49f7091014d2c59 + randomintrange(1, 3);

  while(true) {
    level waittill(#"on_round_start");

    if(var_d573ae91a5032f2e <= zm_round_logic::function_c00961f92fc28240()) {
      self.var_923a5db5f73853da = 0;
      break;
    }
  }
}

function private function_a167d0599bc22fdc(amount = 1) {
  if(amount < 1) {
    amount = 1;
  }

  if(isPlayer(self)) {
    equipment_mp::setequipmentammo("equip_combataxe", amount);
  }
}

function private function_d2e0e7316a7831cf() {
  if(zm_quest::function_73720cdf21c3cfd7(#"bullseye_ee", #"hash_d61f53977a395bb6") == 1) {
    return;
  }

  level thread zm_quest::restart_quest(#"bullseye_ee", 1);
}

function private function_d5fd1b368b3dc85() {
  self notify(#"hash_cd8e90319d40c35b");
  self endon(#"hash_cd8e90319d40c35b");
  level endon(#"game_ended");
  quest = level.var_bace8ffbbd5a64e5;

  if(!quest) {
    return;
  }

  quest endon(#"hash_7466bf971b3e8c15", #"hash_c6f4512e4361dc58", #"zm_quest_completed");
  self waittill(#"death_or_disconnect");
  function_8f22183e2612db4();
}

function private function_a5c627cb9029e074() {
  self notify(#"hash_532547b3b9bf0194");
  self endon(#"hash_532547b3b9bf0194");
  var_bace8ffbbd5a64e5 = self;
  var_bace8ffbbd5a64e5 endon(#"hash_7466bf971b3e8c15", #"zm_quest_completed");
  var_bace8ffbbd5a64e5 childthread function_7cc6d96cc87629c5();

  while(true) {
    var_bace8ffbbd5a64e5 waittill(#"hash_c6f4512e4361dc58");

    if(!level.var_279850c6c4d0db74) {
      continue;
    }

    var_ce185e9d0be879d5 = level.var_9e7be97e047798.size;

    for(i = var_ce185e9d0be879d5 - 1; i >= 0; i--) {
      var_fe0e62bba060478e = level.var_9e7be97e047798[i];
      var_f28ff9e85da38bc0 = level.var_279850c6c4d0db74[var_fe0e62bba060478e];

      if(!var_f28ff9e85da38bc0) {
        continue;
      }

      var_f1fda4194b5323db = zm_quest::function_878e500f7d327f32(#"bullseye_ee", var_fe0e62bba060478e);

      if(!var_f1fda4194b5323db) {
        assertmsg("<dev string:x131>" + #"bullseye_ee" + "<dev string:x149>" + var_fe0e62bba060478e);
        continue;
      }

      var_f1fda4194b5323db[[var_f28ff9e85da38bc0]]();
    }

    level.var_279850c6c4d0db74 = undefined;
  }
}

function private function_660bc7a37c334fbd(var_fe0e62bba060478e, callback) {
  if(!isDefined(level.var_279850c6c4d0db74)) {
    level.var_279850c6c4d0db74 = [];
  }

  level.var_279850c6c4d0db74[var_fe0e62bba060478e] = callback;
  self[[callback]]();
}

function private function_7cc6d96cc87629c5() {
  var_bace8ffbbd5a64e5 = self;
  var_bace8ffbbd5a64e5 endon(#"hash_7466bf971b3e8c15", #"zm_quest_completed");

  while(true) {
    var_bace8ffbbd5a64e5 waittill(#"hash_fa546b85cd8d360a");
    level thread zm_quest::restart_quest(#"bullseye_ee");
  }
}

function private function_8f22183e2612db4() {
  if(!level.var_bace8ffbbd5a64e5) {
    assertmsg("<dev string:x14b>");
    return;
  }

  foreach(player in level.players) {
    if(!player.var_923a5db5f73853da || !player.bullseye_win) {
      level.var_bace8ffbbd5a64e5 notify(#"hash_fa546b85cd8d360a");
      waitframe();
      break;
    }
  }
}

function private function_9bdb6c42ec2d2ba9() {
  zm_quest::function_bc99f123a684344f(#"bullseye_ee");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x166>", "<dev string:x179>", &function_6b5a00cdf35d7327);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x18c>", "<dev string:x19c>", &function_508e67e31a6db3ac);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1ac>", "<dev string:x1c1>", &function_6d3c7c318262e10e);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1d6>", "<dev string:x1e5>", &function_f758e229405929d3);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1f4>", "<dev string:x201>", &function_b7adeedd7e895380);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x20e>", "<dev string:x219>", &function_22872e1dc777e7e2);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x224>", "<dev string:x233>", &function_67516e530e4e0c0);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x240>", "<dev string:x257>", &function_8c6550e580367dcd);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x26e>", "<dev string:x283>", &function_d7952feacc13f465);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x2a9>", "<dev string:x2bd>", &function_819274934c7aaead);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x2e1>", "<dev string:x2f3>", &function_aca602113513f601);
  zm_quest::function_c1400a2f4670c23f();
}

function private function_67516e530e4e0c0() {
  spawn_target(level.players[0]);
}

function private function_8c6550e580367dcd() {
  s_loc = utility::getStruct("<dev string:x315>", "<dev string:x32b>");
  var_70d9d20e5183172d = [#"teamselect", 1];
  target = spawnscriptable(%"sat_zm_firefly_bullseye_target", s_loc.origin, s_loc.angles, undefined, var_70d9d20e5183172d);
  target.health = 100000;
  target.aicategory = "<dev string:x33d>";
  target.var_a03f571fe06a52b8 = 1;
  target.owningplayer = undefined;
  level.var_bace8ffbbd5a64e5.current_target = target;
}

function private function_b7adeedd7e895380() {
  target = level.var_bace8ffbbd5a64e5.current_target;

  if(target) {
    target utility::function_7c10ea82c1e305b8("<dev string:x344>", "<dev string:x34a>");
    waitframe();
    target utility::function_7c10ea82c1e305b8("<dev string:x34d>", "<dev string:x351>");
  }
}

function private function_22872e1dc777e7e2() {
  target = level.var_bace8ffbbd5a64e5.current_target;

  if(target) {
    target utility::function_7c10ea82c1e305b8("<dev string:x344>", "<dev string:x357>");
    waitframe();
    target utility::function_7c10ea82c1e305b8("<dev string:x34d>", "<dev string:x35b>");
  }
}

function private function_6b5a00cdf35d7327() {
  s_loc = utility::getStruct("<dev string:x35f>");
  playsoundatpos(s_loc.origin, "<dev string:x37c>");
}

function private function_508e67e31a6db3ac() {
  s_loc = utility::getStruct("<dev string:x35f>");
  playsoundatpos(s_loc.origin, "<dev string:x39c>");
}

function private function_6d3c7c318262e10e() {
  player = level.players[0];

  if(player zm_vo::function_c8eac744bb525580()) {
    level thread player_banter::function_3b5ae9db63bad39(#"hash_ed09448ca0c1b819", [player], undefined, 1);
    return;
  }

  level thread battlechatter_mp::trysaylocalsound(player, #"hash_5212ed7ec42f115a", undefined, undefined, undefined, undefined, undefined, undefined, 1);
}

function private function_f758e229405929d3() {
  player = level.players[0];

  if(player zm_vo::function_c8eac744bb525580()) {
    level thread player_banter::function_3b5ae9db63bad39(#"bullseye_win", [player], undefined, 1);
    return;
  }

  level thread battlechatter_mp::trysaylocalsound(player, #"bc_flavor_player_positive", undefined, undefined, undefined, undefined, undefined, undefined, 1);
}

function private function_d7952feacc13f465() {
  if(!level.var_bace8ffbbd5a64e5) {
    return;
  }

  if(level.var_395f10bc3202cfc6) {
    level notify(#"hash_46463259080ca314");
    level.var_395f10bc3202cfc6 = undefined;
    return;
  }

  level.var_395f10bc3202cfc6 = 1;
  player = level.players[0];
  player setOrigin((12540, 3042, 1094));
  player setplayerangles((0, 200, 0));
  player thread function_4641de835d2d7cb(level.var_bace8ffbbd5a64e5.trophy, "<dev string:x3be>");
  var_8f41d3a47964778d = utility::getStruct("<dev string:x3cb>", "<dev string:x3e7>");
  player thread function_4641de835d2d7cb(var_8f41d3a47964778d, "<dev string:x3f2>");
  var_53d6ca3df8d1cbe3 = utility::getStruct("<dev string:x315>", "<dev string:x32b>");
  player thread function_4641de835d2d7cb(var_53d6ca3df8d1cbe3, "<dev string:x3fc>");

  if(level.var_bace8ffbbd5a64e5.targets) {
    foreach(target in level.var_bace8ffbbd5a64e5.targets) {
      player thread function_4641de835d2d7cb(target, "<dev string:x411>");
    }
  }
}

function private function_4641de835d2d7cb(target, var_487c7510603edfd9, color, sphere_radius) {
  if(!isDefined(var_487c7510603edfd9)) {
    var_487c7510603edfd9 = "<dev string:x428>";
  }

  if(!isDefined(color)) {
    color = (1, 0, 0);
  }

  if(!isDefined(sphere_radius)) {
    sphere_radius = 10;
  }

  level endon(#"hash_46463259080ca314");

  while(true) {
    if(!target || !target.origin || !self) {
      return;
    }

    line(self.origin, target.origin, color);
    sphere(target.origin, sphere_radius, color);
    print3d(target.origin, var_487c7510603edfd9 + "<dev string:x429>" + length(target.origin - self.origin) + "<dev string:x42c>", color);
    waitframe();
  }
}

function private function_819274934c7aaead() {
  me = level.players[0];
  me setOrigin((-12223, 3132, 546));
  me setplayerangles((17, 212, 0));
}

function private function_aca602113513f601() {
  item_bundle = getscriptbundle("<dev string:x42e>" + "<dev string:x43e>");
  me = level.players[0];
  spawn_pos = me.origin + anglesToForward(me.angles) * 50;
  spawn_pos += anglestoup(me.angles) * 50;
  angles = (269.3, 295.85, 114.29);
  var_3eebad4f7884c91a = zm_quest::function_ad467a9e3a104c8e(spawn_pos, angles, item_bundle);
  var_3eebad4f7884c91a thread function_25e2496b7aa533aa(spawn_pos, angles);
}

function private function_25e2496b7aa533aa(var_7a8db91a13babd47, var_118b3e7f8d46c209) {
  level endon(#"game_ended");
  self endon(#"death");

  while(true) {
    if(!self) {
      return;
    }

    sphere(var_7a8db91a13babd47, 15, (0, 1, 0));
    function_5d02a71f0853225b(var_7a8db91a13babd47, var_118b3e7f8d46c209, 20, (0, 1, 0));
    function_5d02a71f0853225b(self.origin, self.angles, 10, (1, 0, 0));
    waitframe();
  }
}

function private function_5d02a71f0853225b(origin, angles, scale, color) {
  f = origin + anglesToForward(angles) * scale;
  line(origin, f, color);
  print3d(f, "<dev string:x454>", color, 1, 0.5);
  u = origin + anglestoup(angles) * scale;
  line(origin, u, color);
  print3d(u, "<dev string:x456>", color, 1, 0.5);
  r = origin + anglestoright(angles) * scale;
  line(origin, r, color);
  print3d(r, "<dev string:x458>", color, 1, 0.5);
}

# /