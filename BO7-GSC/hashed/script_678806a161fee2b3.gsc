/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_678806a161fee2b3.gsc
**********************************************/

#using script_26449e17ccb5e71b;
#using script_7c5632db7555b4f5;
#using scripts\common\callbacks;
#using scripts\common\devgui;

#namespace namespace_c6844df2197438db;

function init() {
  if(!isDefined(level.ztron.var_a2496a797e5a90af)) {
    level.ztron.var_a2496a797e5a90af = [];
  }

  if(!isDefined(level.ztron.var_a24565797e568fd9)) {
    level.ztron.var_a24565797e568fd9 = [];
  }

  if(!isDefined(level.ztron.var_fb141ce54efb248c)) {
    level.ztron.var_fb141ce54efb248c = 0;
  }

  if(!isDefined(level.ztron.var_a53c62e04b912fe1)) {
    level.ztron.var_a53c62e04b912fe1 = 0;
  }

  level thread function_f77bc901945a7209();

  level.ztron.var_dadb997a0222d603 = [];
  function_49f2fa71bc4b774a();
  function_268bc4ee2962a3d5();
  function_5f787aae02b1766a();
  function_ec5835a87fcbfd29();
  musicbank_utility::function_237aede9267c8f53();
  level callback::add(#"player_connect", &on_player_connect);
  level thread function_8060426d9568c305();
}

function on_player_connect(sparams) {
  self endon(#"death_or_disconnect");
  var_1ee4c3bce9c6db21 = level.gamemodebundle.var_1ee4c3bce9c6db21;

  if(level.gametypebundle.var_319a3b8afacdacd5) {
    var_1ee4c3bce9c6db21 = level.gametypebundle.var_1ee4c3bce9c6db21;
  }

  if(!var_1ee4c3bce9c6db21) {
    self setplayermusicstate("");
  }

  musicbank_utility::function_c5abc550e9f75f30();
}

function function_4ac735395b173fe(ref, var_fd180097733ee30, looping = 0) {
  if(!isDefined(level.ztron.var_a2496a797e5a90af)) {
    level.ztron.var_a2496a797e5a90af = [];
  }

  if(!isDefined(level.ztron.var_a24565797e568fd9)) {
    level.ztron.var_a24565797e568fd9 = [];
  }

  assert(isDefined(ref) && !isDefined(level.ztron.var_a2496a797e5a90af[ref]), "<dev string:x24>");
  assert(isDefined(ref) && !isDefined(level.ztron.var_a24565797e568fd9[ref]), "<dev string:x24>");

  if(looping) {
    level.ztron.var_a24565797e568fd9[ref] = var_fd180097733ee30;
  } else {
    level.ztron.var_a2496a797e5a90af[ref] = var_fd180097733ee30;
  }

  if(!soundexists(var_fd180097733ee30)) {
    namespace_9b1aa3bb57fcf203::debugmsg("WARNING - AUDIO ALIAS IS INVALID: " + var_fd180097733ee30);
  }
}

function function_7f6675ec960961b3(ent) {
  if(isDefined(ent)) {
    ent stopsounds();
    ent stoploopsound();
  }
}

function function_877f67a87f79e14d(ref, origin, ent) {
  assert(isDefined(ref) && (isDefined(level.ztron.var_a2496a797e5a90af[ref]) || isDefined(level.ztron.var_a24565797e568fd9[ref])), "<dev string:x4a>");

  if(isDefined(level.ztron.var_a24565797e568fd9[ref])) {
    assert(isDefined(ent), "<dev string:x5f>");
    ent playLoopSound(level.ztron.var_a24565797e568fd9[ref]);
    return;
  }

  if(isDefined(origin)) {
    playsoundatpos(origin, level.ztron.var_a2496a797e5a90af[ref]);
    return;
  }

  if(isDefined(ent) && ent != level) {
    ent playsoundonmovingent(level.ztron.var_a2496a797e5a90af[ref]);
    return;
  }

  foreach(player in level.players) {
    player playSound(level.ztron.var_a2496a797e5a90af[ref]);
  }
}

function function_2a988d7c8125b7f9(ref, ent) {
  if(isDefined(ent)) {
    if(isDefined(level.ztron.var_a24565797e568fd9[ref])) {
      assert(isDefined(ent), "<dev string:x8a>");
      ent stoploopsound(level.ztron.var_a24565797e568fd9[ref]);
    }
  }
}

function function_45ef7960d35e541d(ref, force = 0) {
  if(level.ztron.var_a53c62e04b912fe1) {
    return;
  }

  time = gettime();

  if(!force && level.ztron.var_fb141ce54efb248c > time) {
    return;
  }

  assert(isDefined(ref) && isDefined(level.ztron.var_a2496a797e5a90af[ref]), "<dev string:x4a>");
  level.ztron.var_fb141ce54efb248c = time + 15000;
  function_877f67a87f79e14d(ref, undefined, level);
}

function function_ac1e49175da7897d(eventtype, eventid, param) {
  assert(isDefined(eventtype), "<dev string:x9b>");
  assert(isDefined(eventid), "<dev string:xad>");
  level notify(#"hash_b1df8e6958c6f394", eventtype, eventid, param);
}

function function_dc9e7adb7077bfd6(eventtype, eventid, targetname = "undefined") {
  if(isDefined(level.ztron.var_dadb997a0222d603[eventtype][targetname])) {
    foreach(data in level.ztron.var_dadb997a0222d603[eventtype][targetname]) {
      if(data.eventid == eventid) {
        return data.var_2fb3ebf8b6411458;
      }
    }
  }
}

function function_92598fccecb552c7(eventtype, eventid, targetname = "undefined", var_2fb3ebf8b6411458, var_9775fa09afe16510) {
  if(!isDefined(level.ztron.var_dadb997a0222d603[eventtype])) {
    level.ztron.var_dadb997a0222d603[eventtype] = [];
  }

  if(!isDefined(level.ztron.var_dadb997a0222d603[eventtype][targetname])) {
    level.ztron.var_dadb997a0222d603[eventtype][targetname] = [];
  }

  data = spawnStruct();
  data.eventtype = eventtype;
  data.eventid = eventid;
  data.targetname = targetname;
  data.var_2fb3ebf8b6411458 = var_2fb3ebf8b6411458;
  data.var_9775fa09afe16510 = 0;
  level.ztron.var_dadb997a0222d603[eventtype][targetname][level.ztron.var_dadb997a0222d603[eventtype][targetname].size] = data;
}

function function_49f2fa71bc4b774a() {
  function_92598fccecb552c7("arenaEvent", "arenaActivated", "island", #"arena_island");
  function_92598fccecb552c7("arenaEvent", "arenaActivated", "babylon", #"arena_babylon");
  function_92598fccecb552c7("arenaEvent", "arenaActivated", "firebase", #"arena_firebase");
  function_92598fccecb552c7("arenaEvent", "arenaActivated", "graveyard", #"arena_graveyard");
  function_92598fccecb552c7("arenaEvent", "arenaActivated", "ritual", #"arena_ritual");
  function_92598fccecb552c7("arenaEvent", "arenaActivated", "lava_cave", #"hash_48cfddc4b8f93ef6");
  function_92598fccecb552c7("arenaEvent", "arenaActivated", "fort_courtyard", #"arena_fort");
  function_92598fccecb552c7("arenaEvent", "arenaActivated", "church", #"arena_church");
  function_92598fccecb552c7("arenaEvent", "arenaActivated", "sculpture", #"arena_sculpture");
  function_92598fccecb552c7("arenaEvent", "arenaActivated", "dry_garden", #"arena_garden");
  function_92598fccecb552c7("arenaEvent", "arenaActivated", "town_square", #"hash_ad560dc43a75a56");
  function_92598fccecb552c7("arenaEvent", "arenaActivated", "estate_courtyard", #"arena_estate");
  function_92598fccecb552c7("arenaEvent", "arenaActivated", "motel", #"arena_motel");
  function_92598fccecb552c7("arenaEvent", "arenaActivated", "museum", #"arena_museum");
  function_92598fccecb552c7("arenaEvent", "arenaActivated", "nuketown", #"arena_nuketown");
  function_92598fccecb552c7("arenaEvent", "arenaActivated", "homestead", #"hash_57b1b8a64208b59e");
  function_92598fccecb552c7("arenaEvent", "arenaActivated", "melting", #"hash_57b1bba64208bab7");
  function_92598fccecb552c7("arenaEvent", "arenaActivated", "aethereal_swamp", #"hash_57b1b9a64208b751");
  function_92598fccecb552c7("arenaEvent", "arenaActivated", "aethereal_jungle", #"hash_57b1baa64208b904");
  function_92598fccecb552c7("arenaEvent", "arenaActivated", "silverback_arena", #"boss_battle");
}

function function_268bc4ee2962a3d5() {
  function_92598fccecb552c7("slayerEvent", "slayerActivated", "prototype", #"slayer");
  function_92598fccecb552c7("slayerEvent", "slayerActivated", "beta", #"slayer");
  function_92598fccecb552c7("slayerEvent", "slayerActivated", "gamma", #"slayer");
}

function function_5f787aae02b1766a() {
  function_92598fccecb552c7("bonusRoomEvent", "bonusRoomActivated", "duck_farm", #"peeks_multi");
  function_92598fccecb552c7("bonusRoomEvent", "bonusRoomActivated", "armory", #"peeks_multi");
  function_92598fccecb552c7("bonusRoomEvent", "bonusRoomActivated", "fate", #"fate_climb");
  function_92598fccecb552c7("bonusRoomEvent", "bonusRoomActivated", "shadow_vault", #"hash_4dd297156456a91e");
  function_92598fccecb552c7("bonusRoomEvent", "bonusRoomActivated", "racing2", #"race_time");
  function_92598fccecb552c7("bonusRoomEvent", "bonusRoomActivated", "plunder", #"peeks_multi");
  function_92598fccecb552c7("bonusRoomEvent", "bonusRoomActivated", "hangar", #"peeks_multi");
  function_92598fccecb552c7("bonusRoomEvent", "bonusRoomActivated", "side_scroller1", #"hash_98f082632802b918");
  function_92598fccecb552c7("bonusRoomEvent", "bonusRoomActivated", "boom_room", #"peeks_multi");
  function_92598fccecb552c7("bonusRoomEvent", "bonusRoomActivated", "fall_100", #"hash_98f085632802be31");
  function_92598fccecb552c7("bonusRoomEvent", "bonusRoomActivated", "rail_shooter", #"hash_98f087632802c197");
  function_92598fccecb552c7("bonusRoomEvent", "bonusRoomActivated", "power_room", #"peeks_multi");
  function_92598fccecb552c7("bonusRoomEvent", "bonusRoomActivated", "side_scroller3", #"hash_98f085632802be31");
  function_92598fccecb552c7("bonusRoomEvent", "bonusRoomActivated", "side_scroller2", #"hash_98f084632802bc7e");
  function_92598fccecb552c7("bonusRoomEvent", "bonusRoomActivated", "racing", #"race_time");
  function_92598fccecb552c7("bonusRoomEvent", "bonusRoomActivated", "treasure", #"peeks_multi");
  function_92598fccecb552c7("bonusRoomEvent", "bonusRoomActivated", "nuke_vault", #"peeks_multi");
  function_92598fccecb552c7("bonusRoomEvent", "bonusRoomActivated", "eggxit", #"hash_4dd297156456a91e");
}

function function_ec5835a87fcbfd29() {
  function_92598fccecb552c7("gameEvent", "roomOfFate", undefined, #"bonus_room");
  function_92598fccecb552c7("gameEvent", "papabackInGameScene", undefined, #"hash_4ce4fc303541397a");
  function_92598fccecb552c7("gameEvent", "podiumScene", undefined, #"podium");
  function_92598fccecb552c7("gameEvent", "gameOver", undefined, #"gameover");
  function_92598fccecb552c7("gameEvent", "cabinet_attract", undefined, #"cabinet_attract");
}

function function_8060426d9568c305() {
  while(true) {
    level waittill(#"hash_b1df8e6958c6f394", eventtype, eventid, param);
    var_2fb3ebf8b6411458 = function_dc9e7adb7077bfd6(eventtype, eventid, param);
    namespace_9b1aa3bb57fcf203::debugmsg("Received music_bank_event of type: " + eventtype + " and eventID: " + eventid + ".Param is set to: " + (param ?? "undefined") + "Track returned is: " + (var_2fb3ebf8b6411458 ?? "undefined"));

    if(isDefined(var_2fb3ebf8b6411458)) {
      level thread musicbank_utility::function_5aca66c390aa347d(level.players, var_2fb3ebf8b6411458);
    }
  }
}

function function_f77bc901945a7209() {
  level waittill(#"ztron_game_initialized");
  devgui::function_9082edeb5db93280("<dev string:xbd>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:xca>", "<dev string:xda>", &function_8148b87549bbf785);
  effectname = "<dev string:xf0>";
  devgui::function_cd4e263c1f3018ae("<dev string:xfa>" + effectname, "<dev string:x106>" + effectname, &function_58fbf5f90c595bd0);
  keys = getarraykeys(level.ztron.var_a2496a797e5a90af);

  foreach(key in keys) {
    devgui::function_cd4e263c1f3018ae("<dev string:xfa>" + key, "<dev string:x106>" + key, &function_58fbf5f90c595bd0);
  }

  keys = getarraykeys(level.ztron.var_a24565797e568fd9);

  foreach(key in keys) {
    devgui::function_cd4e263c1f3018ae("<dev string:x116>" + key, "<dev string:x106>" + key, &function_58fbf5f90c595bd0);
  }

  devgui::function_77df7fe7dd273e10();
}

function function_58fbf5f90c595bd0(params) {
  player = level.players[0];
  effectname = params[0];

  if(effectname != "<dev string:xf0>") {
    level function_877f67a87f79e14d(effectname, undefined, player);
  }
}

function function_8148b87549bbf785() {
  var_2fb3ebf8b6411458 = function_dc9e7adb7077bfd6("<dev string:x127>", "<dev string:x132>", level.ztron.var_9b6f9b0f3846ad94.name);

  if(isDefined(var_2fb3ebf8b6411458)) {
    level thread musicbank_utility::function_4f253fd35ec68cbc(level.players, var_2fb3ebf8b6411458);
  }
}

# /