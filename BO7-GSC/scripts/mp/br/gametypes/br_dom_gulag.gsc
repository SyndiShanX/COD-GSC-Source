/****************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\br\gametypes\br_dom_gulag.gsc
****************************************************/

#using scripts\mp\br\gametypes\br_gulag.gsc;
#using scripts\mp\br\gametypes\br_contract_manager.gsc;
#using scripts\mp\br\gametypes\br_public.gsc;
#using script_3c73e783818a9a01;
#using script_3ceee332bf1eaf4b;
#using scripts\mp\br\gametypes\br_ai_gulag_variations.gsc;
#using scripts\mp\br\gametypes\br_pickups.gsc;
#using scripts\mp\loot\common_cache.gsc;
#using scripts\mp\br\gametypes\br_dom_quest.gsc;
#using script_68bfedf2ed730bd;
#using script_6962ddc481c4af49;
#using script_7b1e082b2533e255;
#using scripts\mp\br\gametypes\br_plunder.gsc;
#using scripts\common\scriptable;
#using scripts\common\utility;
#using scripts\mp\ai_behavior;
#using scripts\mp\ai_mp_controller;
#using scripts\mp\entityheadicons;
#using scripts\mp\gamelogic;
#using scripts\mp\gameobjects;
#using scripts\mp\gametypes\obj_dom;
#using scripts\mp\hud_message;
#using scripts\mp\objidpoolmanager;

#namespace br_dom_gulag;

function function_12e137968a1c90f4() {
  level.var_91c4ce66b578974b = spawnStruct();
  level.var_91c4ce66b578974b.var_919a5bfe69f3ce8b = 1;
  level.var_91c4ce66b578974b.var_99c78231b5f29880 = getdvarint(@ "hash_cb50d86a5a28600f", 1);
  level.var_91c4ce66b578974b.domflagcapturetime = getdvarint(@ "hash_90416440e434dbf2", 20);
  level.var_91c4ce66b578974b.var_2537292a1426ca2b = getdvarint(@ "hash_2bd3933013dd58e3", 0);
  level.var_91c4ce66b578974b.var_1a5666b4ca409ad7 = getdvarint(@ "hash_4ccf8b7c96d2ffb8", 0);
  level.var_91c4ce66b578974b.var_c1782f6f1d1cd6d7 = getdvarint(@ "hash_6de1d9ca39cf2712", 6);
  level.var_91c4ce66b578974b.var_bc37aa883473f618 = getdvarint(@ "hash_d7e49331fb4e8054", 1);
  level.var_91c4ce66b578974b.var_42cd866074ef4c89 = getdvarint(@ "hash_645bd13059493f28", 1);
  level.var_91c4ce66b578974b.var_a4aafaa77a091944 = getdvarint(@ "hash_d6b5a1019326f578", 0);
  level.var_91c4ce66b578974b.var_8387c79c828cd43e = getdvarint(@ "hash_bb2e63007cc6f524", 0);
  level.var_91c4ce66b578974b.var_3eb27bb60d4389cf = getdvarint(@ "hash_97da3c665fa2e83", 1);
  level.var_91c4ce66b578974b.var_2a2c8a93b11dff4e = getdvarint(@ "hash_4657318b9060b437", 0);
  level.var_91c4ce66b578974b.var_65dd5a55b2bf69d4 = getdvarint(@ "hash_79e30fa9726a9ea1", 1);
  level.var_91c4ce66b578974b.var_f27027581a238434 = getDvar(@ "hash_966a30fda4998d93", "40, 10, 20, 6, 10, 4, 1, 2");
  level.var_91c4ce66b578974b.var_a7c035ccd4361cf2 = getdvarint(@ "hash_d9d6e11ccdbf1f1c", -1);
  level.var_91c4ce66b578974b.var_1b27f47c2ef0dd6f = getdvarint(@ "hash_d6134717439619f9", 0);
  level.var_91c4ce66b578974b.var_e91aed8528cf159e = getdvarint(@ "hash_f155a7e8658f9b9c", 1);
  namespace_a8afdcd7738e364e::registergulagvariationfunc("gulagGetMatchDuration", &function_d62aa5405a60c85a);
  namespace_a8afdcd7738e364e::registergulagvariationfunc("gulagTrackPlayerBulletHitAI", &function_c265edd30b01e774);
  namespace_a8afdcd7738e364e::registergulagvariationfunc("gulagTrackPlayerBulletHitPlayer", &function_c265edd30b01e774);
  namespace_a8afdcd7738e364e::registergulagvariationfunc("gulagGetMaxPlayers", &function_a6825f2bfdad0195);
  namespace_a8afdcd7738e364e::registergulagvariationfunc("gulagIsMatchPending", &function_b0c9243abd5b94e3);
  namespace_a8afdcd7738e364e::registergulagvariationfunc("gulagGetClosedCircleIndex", &function_64c621da3be74ddf);
  namespace_a8afdcd7738e364e::registergulagvariationfunc("gulagIsOneTeamLeft", &function_b64dc76ebe9c2df5);
  namespace_a8afdcd7738e364e::registergulagvariationfunc("gulagGetVictoryWait", &function_24fcf85fc268eff0);
  namespace_a8afdcd7738e364e::registergulagvariationfunc("gulagGetPostVictoryWait", &function_a753d6faafbb5962);
  namespace_a8afdcd7738e364e::registergulagvariationfunc("gulagHandleLossInfiniteEarly", &function_43dd7c14c32eb4bb);
  namespace_a8afdcd7738e364e::registergulagvariationfunc("gulagCanPlayerDropKey", &function_8ee187d78ceeaa38);
  namespace_a8afdcd7738e364e::registergulagvariationfunc("gulagGiveAIKillRewards", &function_c431b0b7b9a7cc5c);
  namespace_a8afdcd7738e364e::registergulagvariationfunc("gulagLoseSequence", &function_118a0a2aa05cbb7);
  level ai_mp_controller::function_2b1cc53b284373(&function_1c4de798b447b227);
  level thread function_c106a6396aa4fb1f();

  if(!isDefined(level.supportsai)) {
    thread ai_mp_controller::init();
  }

  if(namespace_a974e4dd85555bc2::function_5320bbf12a78971d()) {
    level thread function_468c0cabe9667c3b();
  }

  if(level.var_91c4ce66b578974b.var_3eb27bb60d4389cf) {
    br_dom_quest::setupdom();
  }

  level thread br_ai_gulag_variations::function_aad3de341555b28e();
}

function function_c106a6396aa4fb1f() {
  level waittill(#"prematch_done");
  scriptable::scriptable_addusedcallbackbypart("second_chance_drive", &function_ca1e43a8649e1a64);
  gamelogic_mp::setwaypointiconinfo("waypoint_captureneutral", 2, "neutral", "MP/BR_DOM_GULAG_EXIT", "ui_mp_br_icon_gulag_escape_objective", 0);

  foreach(arena in level.gulag.arenas) {
    arena.goaldoors = [];
    arena.keys = [];
    arena.var_82a6466a7fdadc06 = [];
    arena.domflag = [];
    arena.domflaglocs = [];
    arena.ai_structs = [];
    arena.pathstructs = [];
    arena.cameralocations = [];

    if(level.var_56c3cc3dc37f1728.var_5c0352aead2072bb) {
      arena.lootpickedup = [];
    }

    arenastructs = utility::getStructArray(arena.target, "targetname");

    foreach(arenastruct in arenastructs) {
      if(arenastruct.script_noteworthy == "gulag_dom_escape") {
        triggerwin = spawn("trigger_radius", arenastruct.origin, 0, 60, 10);
        triggerwin thread function_82b0b454f06ad8c6(arena);
        arena.goaldoors[arena.goaldoors.size] = triggerwin;
      }

      if(arenastruct.script_noteworthy == "gulag_dom_key" && level.var_56c3cc3dc37f1728.var_20e82c0ff9edced4 > 0) {
        if(arena.keys.size < level.var_56c3cc3dc37f1728.var_20e82c0ff9edced4) {
          arena.keys[arena.keys.size] = spawnscriptable("second_chance_drive", arenastruct.origin);
        }
      }

      if(arenastruct.script_noteworthy == "gulag_dom_point") {
        arena.domflaglocs[arena.domflaglocs.size] = arenastruct.origin;
      }

      if(arenastruct.script_noteworthy == "gulag_dom_ai_spawn") {
        arena.ai_structs[arena.ai_structs.size] = arenastruct;
      }

      if(arenastruct.script_noteworthy == "patrolstart" || issubstr(arenastruct.script_noteworthy, "patrolpath")) {
        pathstruct = ai_mp_controller::function_ad7994ce0f8a6d54(arenastruct);
        arena.pathstructs[arena.pathstructs.size] = pathstruct;
      }

      if(arenastruct.script_noteworthy == "gulag_dom_cameras") {
        arena.cameralocations[arena.cameralocations.size] = arenastruct;
      }
    }

    function_2ae421eed71803d9(arena);
    level function_acf4259963c3005(arena);
    level thread function_5f3ed57c47c6bde3(arena);

    if(level.var_91c4ce66b578974b.var_3eb27bb60d4389cf && arena.domflaglocs.size >= 1) {
      arenadomflag = function_15a060a149bdfe7f(arena, arena.domflaglocs[0]);
      arenadomflag gulagdom_arenaflagsetvisible(arena, 0);
      arena.domflag[arena.domflag.size] = arenadomflag;

      if(isDefined(arena.domflaglocs) && arena.domflaglocs.size > 1) {
        arena.domflaglocs = arrayrandomize(arena.domflaglocs);
      }
    }
  }
}

function function_4c2f480385011ff4(arena) {
  player = self;
  level endon(#"game_ended");
  var_19d9484bf3323ae4 = "gulagai" + arena.gulagindex;
  var_9407792f6bc33691 = "gulagplayers" + arena.gulagindex;

  if(!threatbiasgroupexists(var_9407792f6bc33691)) {
    createthreatbiasgroup(var_9407792f6bc33691);
  }

  if(!threatbiasgroupexists(var_19d9484bf3323ae4)) {
    createthreatbiasgroup(var_19d9484bf3323ae4);
    setthreatbiasagainstall(var_19d9484bf3323ae4, -100000);
    setthreatbias(var_19d9484bf3323ae4, var_9407792f6bc33691, 2000);
  }

  if(isDefined(arena.ai_agents)) {
    foreach(ai in arena.ai_agents) {
      if(isagent(ai)) {
        ai setthreatbiasgroup(var_19d9484bf3323ae4);
      }
    }
  }

  foreach(domflag in arena.domflag) {
    domflag function_77817e4cf56c6485(1);
    domflag gulagdom_arenaflagsetvisible(arena, 1);
  }

  player.var_7c3c15d7e28575d = undefined;
  player.var_fb8b9ad7aaf07aa6 = player.plundercount;
  player.var_c63fdcedf44a6e26 = level.br_circle.circleindex + 1;
  player.var_8174792fa5d2c5c6 = arena.arenaplayers.size;
  player namespace_a974e4dd85555bc2::function_86f9f7643fc8bc16();
  player namespace_a974e4dd85555bc2::function_7fea090e43708ff1();

  if(level.var_91c4ce66b578974b.var_1a5666b4ca409ad7) {
    player function_5ab92b94c827a310(0);
  }

  if(level.var_91c4ce66b578974b.var_2537292a1426ca2b) {
    foreach(p in arena.arenaplayers) {
      if(p == player) {
        continue;
      }

      p thread namespace_a974e4dd85555bc2::function_59a96018edc0b5f3(player);
    }
  }

  player setthreatbiasgroup(var_9407792f6bc33691);
  player thread gulagdom_trackplayerbullets();

  if(level.var_56c3cc3dc37f1728.var_5c0352aead2072bb && isDefined(arena.lootpickedup) && arena.lootpickedup.size > 0) {
    foreach(loot in arena.lootpickedup) {
      if(!isDefined(loot)) {
        continue;
      }

      loot setscriptablepartstate(loot.type, "visible");
    }

    arena.lootpickedup = [];
  }

  if(level.var_56c3cc3dc37f1728.var_99691e85e5e2144b) {
    arenacenter = arena.center;
    lootcaches = getlootscriptablearray("br_loot_cache_gulag");

    foreach(cache in lootcaches) {
      if(distance(cache.origin, arenacenter) < 8000) {
        items = getscriptablelootcachecontents(cache);
        common_cache::function_a09e7cf5bad99b64(cache, items, undefined, player);
        cache setscriptablepartstate("body", "closed_usable");
      }
    }
  }

  if(isDefined(arena.ai_agents)) {
    arena.var_4bf13b3afd1652bc = arena.ai_agents.size;
  }

  if(isDefined(arena.arenaplayers)) {
    arena.var_856ffb24070a6fa8 = arena.arenaplayers.size;
  }

  if(isDefined(arena.var_82a6466a7fdadc06) && arena.var_82a6466a7fdadc06.size > 0) {
    foreach(keylocation in arena.var_82a6466a7fdadc06) {
      spawnscriptable("second_chance_drive", keylocation);
    }

    arena.var_82a6466a7fdadc06 = [];
  }

  player setclientomnvar("ui_match_start_countdown", 0);

  if(level.var_91c4ce66b578974b.var_a7c035ccd4361cf2 >= 0) {
    player br_plunder::playersetplundercount(2);
  }

  arena notify(#"hash_691033fc1a60c497");
}

function function_d62aa5405a60c85a() {
  return getdvarfloat(@ "hash_8be34599dfa102b8", 150);
}

function function_a6825f2bfdad0195() {
  return 99;
}

function function_b0c9243abd5b94e3(nextmatch, arena) {
  return true;
}

function function_64c621da3be74ddf(offset) {
  return level.br_level.br_circledelaytimes.size - 1 - getdvarint(@ "scr_br_fc_circle_disable", 4) - offset;
}

function function_b64dc76ebe9c2df5() {
  return false;
}

function function_24fcf85fc268eff0() {
  return 2;
}

function function_a753d6faafbb5962() {
  return 2;
}

function gulagdom_matchstartcamerasequence(arena) {
  player = self;
  level endon(#"game_ended");
  player endon(#"disconnect");
  player.plotarmor = 1;

  if(level.var_91c4ce66b578974b.var_bc37aa883473f618) {
    player player_utility::function_dbe5a52a6654a982();
    player player_utility::function_9d378d725bb4831e("br_dom_gulag::gulagDom_matchStartCameraSequence()");
  }

  foreach(p in arena.arenaplayers) {
    if(p == player) {
      continue;
    }

    if(p.team == player.team) {
      color = "outline_nodepth_green";
    } else {
      color = "outline_nodepth_yellow";
    }

    player namespace_a974e4dd85555bc2::function_59a96018edc0b5f3(p, color, 5.2);
  }

  foreach(agent in arena.ai_agents) {
    player namespace_a974e4dd85555bc2::function_59a96018edc0b5f3(agent, "outline_nodepth_red", -1);
  }

  if(level.var_56c3cc3dc37f1728.var_8da80922e9e155b6 == 1) {
    player namespace_a974e4dd85555bc2::function_450dd20dff271c0f(arena);
  }

  if(level.var_91c4ce66b578974b.var_bc37aa883473f618) {
    player player_utility::function_b54a1e23734ef07();
    player player_utility::function_4688d689820ff1ed("br_dom_gulag::gulagDom_matchStartCameraSequence()");
  }

  player thread hud_message::showsplash("br_dom_gulag_start");

  if(level.var_91c4ce66b578974b.var_1b27f47c2ef0dd6f) {
    foreach(goaldoor in arena.goaldoors) {
      if(goaldoor.dooropen) {
        player namespace_a974e4dd85555bc2::function_5b016a1dc9286846(goaldoor);
      }
    }
  }

  if(level.var_91c4ce66b578974b.var_e91aed8528cf159e) {
    foreach(p in arena.arenaplayers) {
      if(p.var_30d27a6f168d83e1) {
        player thread namespace_a974e4dd85555bc2::function_59a96018edc0b5f3(p, "outline_nodepth_green");
      }
    }
  }

  player skydive_interrupt();
  player notify(#"hash_c44e00b78d1add33");
  wait 2;

  if(!isDefined(player)) {
    return;
  }

  player.plotarmor = 0;
}

function gulagdom_trackplayerbullets() {
  player = self;
  level endon(#"game_ended");
  player endon(#"disconnect");
  player notify(#"gulagdom_trackplayerbullets");
  player endon(#"gulagdom_trackplayerbullets");
  player endon(#"can_show_splashes");

  while(true) {
    player waittill(#"weapon_fired", objweapon);

    if(!isDefined(player.var_645eef13705c0695)) {
      player.var_645eef13705c0695 = 0;
    }

    player.var_645eef13705c0695 += 1;
  }
}

function function_82b0b454f06ad8c6(arena) {
  goaldoor = self;
  level endon(#"game_ended");

  while(true) {
    goaldoor waittill(#"trigger", player);

    if(isPlayer(player) && player br_public::isplayerinorgoingtogulag() && !player.var_7c3c15d7e28575d) {
      if(!isDefined(player.var_17696b0a67eed446) || player.var_17696b0a67eed446 == goaldoor) {
        if(player.var_30d27a6f168d83e1) {
          level thread br_contract_manager::utilflare_shootflare(player.origin, "revive", 1);
          goaldoor.dooropen = 1;
          goaldoor thread gulagdom_dooropened(arena);
          player function_3f4f83f737502f04(arena);
          player.var_30d27a6f168d83e1 = undefined;
          continue;
        }

        if(goaldoor.dooropen && !player.var_30d27a6f168d83e1) {
          player function_3f4f83f737502f04(arena);
        }
      }
    }
  }
}

function gulagdom_dooropened(arena) {
  goaldoor = self;
  goaldoor notify(#"hash_c494a2c012510bd3");
  goaldoor endon(#"hash_c494a2c012510bd3");

  foreach(p in arena.arenaplayers) {
    if(p.var_17696b0a67eed446 == goaldoor) {
      continue;
    }

    p namespace_a974e4dd85555bc2::function_5b016a1dc9286846(goaldoor);
  }

  wait level.var_56c3cc3dc37f1728.dooropentime;
  goaldoor function_f508b101c5ec51ba(arena);
  goaldoor.dooropen = 0;
}

function function_3f4f83f737502f04(arena) {
  player = self;
  player.var_7c3c15d7e28575d = 1;
  player function_fb92eb1584ddbaca(arena);
}

function function_fb92eb1584ddbaca(arena) {
  player = self;

  if(level.var_91c4ce66b578974b.var_a7c035ccd4361cf2 >= 0) {
    var_b4031a17d01c2a38 = player.plundercount + player.var_fb8b9ad7aaf07aa6;
    player br_plunder::playersetplundercount(var_b4031a17d01c2a38);
  }

  if(level.var_91c4ce66b578974b.var_a4aafaa77a091944) {
    player thread namespace_a974e4dd85555bc2::function_bf71a0a0d9ead210(arena);
  }

  player namespace_a974e4dd85555bc2::function_1a2c173510516f99("gulag_key");
  player namespace_a974e4dd85555bc2::function_c197be32faf2846d();
  player function_5ab92b94c827a310(-1);
  player thread br_gulag::gulagvictory(arena, player, 1, 0, "gulag_ai", undefined, undefined, undefined, 1);

  foreach(goaldoor in arena.goaldoors) {
    objidpoolmanager::objective_playermask_hidefrom(goaldoor.objid, player);
  }

  if(level.var_91c4ce66b578974b.var_8387c79c828cd43e) {
    if(isDefined(player.var_6230ac756c31175a)) {
      player.var_6230ac756c31175a destroy();
      player.var_6230ac756c31175a = undefined;
    }
  } else {
    player setclientomnvar("ui_br_special_item_acquired", 0);
  }

  foreach(domflag in arena.domflag) {
    domflag function_f53a42828903df0f(0, player);
  }

  if(namespace_a974e4dd85555bc2::function_5320bbf12a78971d()) {
    player thread function_55f0f52e475533dd();
  }
}

function function_118a0a2aa05cbb7(arena) {
  player = self;

  if(isDefined(self.var_6230ac756c31175a)) {
    self.var_6230ac756c31175a destroy();
    self.var_6230ac756c31175a = undefined;
  }

  foreach(domflag in arena.domflag) {
    domflag function_f53a42828903df0f(0, self);
  }

  if(self.health <= 0) {
    var_b54d2b5056f188e8 = "death_ai";
  } else {
    var_b54d2b5056f188e8 = "time_ran_out";
  }

  namespace_a974e4dd85555bc2::function_1a2c173510516f99(var_b54d2b5056f188e8);
  namespace_a974e4dd85555bc2::function_c197be32faf2846d();

  if(level.var_91c4ce66b578974b.var_a7c035ccd4361cf2 >= 0) {
    var_b4031a17d01c2a38 = player.plundercount + player.var_fb8b9ad7aaf07aa6;
    player br_plunder::playersetplundercount(var_b4031a17d01c2a38);
  }
}

function function_ca1e43a8649e1a64(instance, part, state, player, bautouse, usestring) {
  if(!player br_public::isplayerinorgoingtogulag()) {
    return;
  }

  if(isDefined(player.var_30d27a6f168d83e1)) {
    return;
  }

  player function_f927b65f1c4a9789();
  arena = namespace_a974e4dd85555bc2::function_bc8c8f723d5d7be8(player);
  arena.var_82a6466a7fdadc06[arena.var_82a6466a7fdadc06.size] = instance.origin;
  instance freescriptable();
}

function function_f927b65f1c4a9789() {
  player = self;
  var_f973a055a629002d = 8;
  drawthroughgeo = 1;
  naturaldist = 500;
  maxdistance = 25000;
  iconname = "hud_icon_loot_key_skeleton";
  arena = namespace_a974e4dd85555bc2::function_bc8c8f723d5d7be8(player);

  if(isDefined(arena)) {
    foreach(p in arena.arenaplayers) {
      if(p == player) {
        continue;
      }

      p thread hud_message::showsplash("br_large_gulag_got_key_enemy");

      if(level.var_91c4ce66b578974b.var_2a2c8a93b11dff4e) {
        headicon = player entityheadicons::setheadicon_singleimage(p, iconname, var_f973a055a629002d, drawthroughgeo, maxdistance, naturaldist, undefined, 1, 1, undefined);
        p thread gulagdom_watchheadicondelete(headicon, player);
        player thread function_be5097e0342a9ef1(headicon, p);
      }
    }
  }

  player.var_30d27a6f168d83e1 = 1;

  if(level.var_91c4ce66b578974b.var_65dd5a55b2bf69d4 == 0) {
    player function_b5ba58f216573b53();
  } else if(level.var_91c4ce66b578974b.var_65dd5a55b2bf69d4 == 1) {
    player function_599627ec9c650d0c();
  } else if(level.var_91c4ce66b578974b.var_65dd5a55b2bf69d4 == 2) {
    goaldoor = player function_8ce38e33ba96766();
    player namespace_a974e4dd85555bc2::function_5b016a1dc9286846(goaldoor);
    player.var_17696b0a67eed446 = goaldoor;
  }

  player thread hud_message::showsplash("br_large_gulag_got_key_self");

  if(level.var_91c4ce66b578974b.var_8387c79c828cd43e) {
    player.var_6230ac756c31175a = player namespace_a974e4dd85555bc2::function_665623608268e376(&"mp/br_dom_gulag_key_earned", undefined, "RIGHT", "CENTER", 90, 200);
  } else {
    player setclientomnvar("ui_br_special_item_acquired", 1);
  }

  if(level.var_91c4ce66b578974b.var_e91aed8528cf159e) {
    foreach(p in arena.arenaplayers) {
      if(p == player) {
        continue;
      }

      p thread namespace_a974e4dd85555bc2::function_59a96018edc0b5f3(player, "outline_nodepth_green");
    }
  }
}

function function_8ce38e33ba96766() {
  player = self;
  arena = namespace_a974e4dd85555bc2::function_bc8c8f723d5d7be8(player);

  if(!isDefined(arena)) {
    return;
  }

  doorsbydistance = sortbydistance(arena.goaldoors, player.origin);
  timeleft = abs((gettime() - player.arenastarttime + level.gulag.timelimit * 1000) / 1000);
  var_f27027581a238434 = strtok(level.var_91c4ce66b578974b.var_f27027581a238434, " ");
  doorindex = 0;
  i = 0;

  while(i < var_f27027581a238434.size) {
    if(int(var_f27027581a238434[i]) < timeleft) {
      if(isDefined(var_f27027581a238434[i + 1])) {
        doorindex = var_f27027581a238434[i + 1];
      } else {
        doorindex = var_f27027581a238434[i - 1];
      }

      break;
    }

    i += 2;
  }

  return doorsbydistance[int(doorindex)];
}

function function_be5097e0342a9ef1(headicon, var_b9da3c3df190ceae) {
  playershowto = self;
  level endon(#"game_ended");
  var_b9da3c3df190ceae endon(#"hash_b4597781dc984a24");
  utility::waittill_any_ents(playershowto, "death", playershowto, "disconnect", playershowto, "gulag_end");

  if(!isDefined(playershowto)) {
    return;
  }

  removeclientfromheadiconmask(headicon, playershowto);
}

function gulagdom_watchheadicondelete(headicon, playershowto) {
  var_b9da3c3df190ceae = self;
  level endon(#"game_ended");
  utility::waittill_any_ents(var_b9da3c3df190ceae, "death", var_b9da3c3df190ceae, "disconnect", var_b9da3c3df190ceae, "gulag_end");
  var_b9da3c3df190ceae notify(#"hash_b4597781dc984a24");
  entityheadicons::setheadicon_deleteicon(headicon);
}

function function_acf4259963c3005(arena) {
  foreach(goaldoor in arena.goaldoors) {
    objid = objidpoolmanager::requestobjectiveid(99);

    if(objid != -1) {
      objidpoolmanager::objective_add_objective(objid, "current", goaldoor.origin + (0, 0, 60), "ui_mp_br_icon_gulag_exit_objective");
      objidpoolmanager::update_objective_setbackground(objid, 1);
      objidpoolmanager::objective_playermask_hidefromall(objid);
    } else {
      println("<dev string:x24>");
    }

    goaldoor.objid = objid;
  }
}

function function_599627ec9c650d0c() {
  player = self;
  arena = namespace_a974e4dd85555bc2::function_bc8c8f723d5d7be8(player);

  if(!isDefined(arena)) {
    return;
  }

  closestdoor = arena.goaldoors[0];
  var_2995b139611c7c6e = distance(closestdoor.origin, player.origin);

  foreach(goaldoor in arena.goaldoors) {
    tempdistance = distance(goaldoor.origin, player.origin);

    if(var_2995b139611c7c6e > distance(goaldoor.origin, player.origin)) {
      closestdoor = goaldoor;
      var_2995b139611c7c6e = tempdistance;
    }
  }

  objective_addclienttomask(closestdoor.objid, player);
  objective_showtoplayersinmask(closestdoor.objid);
}

function function_f508b101c5ec51ba(arena) {
  goaldoor = self;

  foreach(p in arena.arenaplayers) {
    if(p.var_17696b0a67eed446 == goaldoor) {
      continue;
    }

    objidpoolmanager::objective_playermask_hidefrom(goaldoor.objid, p);
  }
}

function function_b5ba58f216573b53() {
  player = self;
  arena = namespace_a974e4dd85555bc2::function_bc8c8f723d5d7be8(player);

  foreach(goaldoor in arena.goaldoors) {
    objective_addclienttomask(goaldoor.objid, player);
    objective_showtoplayersinmask(goaldoor.objid);
  }
}

function gulagdom_getarenaloadout() {
  loadout = [];
  loadout["loadoutArchetype"] = "archetype_assault";

  if(level.var_56c3cc3dc37f1728.matchstartweapons == 0) {
    loadout["loadoutPrimary"] = level.defaultfist.var_1616e6fbba9a722d;
  } else if(level.var_56c3cc3dc37f1728.matchstartweapons == 1) {
    loadout["loadoutPrimary"] = "iw9_pi_decho";
  } else if(level.var_56c3cc3dc37f1728.matchstartweapons == 2) {
    loadout["loadoutPrimary"] = "iw9_ar_mike4_mp";
  } else if(level.var_56c3cc3dc37f1728.matchstartweapons == 3) {
    loadout["loadoutPrimary"] = "iw9_sh_mbravo_mp";
  }

  loadout["loadoutPrimaryAttachment"] = "none";
  loadout["loadoutPrimaryAttachment2"] = "none";
  loadout["loadoutPrimaryCamo"] = "none";
  loadout["loadoutPrimaryReticle"] = "none";
  loadout["loadoutSecondary"] = "none";
  loadout["loadoutSecondaryAttachment"] = "none";
  loadout["loadoutSecondaryAttachment2"] = "none";
  loadout["loadoutSecondaryCamo"] = "none";
  loadout["loadoutSecondaryReticle"] = "none";
  loadout["loadoutMeleeSlot"] = "none";
  loadout["loadoutEquipmentPrimary"] = "none";
  loadout["loadoutEquipmentSecondary"] = "none";
  loadout["loadoutStreakType"] = "assault";
  loadout["loadoutKillstreak1"] = "none";
  loadout["loadoutKillstreak2"] = "none";
  loadout["loadoutKillstreak3"] = "none";
  loadout["loadoutSuper"] = "super_br_extract";
  loadout["loadoutPerks"] = ["specialty_null"];
  loadout["loadoutGesture"] = "playerData";
  loadout["loadoutExecution"] = "none";
  return loadout;
}

function function_c431b0b7b9a7cc5c(arena) {
  player = self;
  player endon(#"death_or_disconnect");
  level endon(#"game_ended");

  if(!level.var_91c4ce66b578974b.var_1a5666b4ca409ad7) {
    return;
  }

  if(!isDefined(player.gulagkills)) {
    player.gulagkills = 0;
  }

  if(!isDefined(player.gulagaikills)) {
    player.gulagaikills = 0;
  }

  points = player.gulagkills + player.gulagaikills;
  wait 5;

  while(!player isonground()) {
    wait 0.5;
  }

  if(points >= 2) {
    player br_plunder::playerplunderpickup(5);
  }

  if(points >= 6) {
    br_pickups::br_forcegivecustompickupitem(player, "brloot_armor_plate", 1, 2);
  }

  if(points >= 8) {
    player br_plunder::playerplunderpickup(10);
  }

  if(points >= 10) {
    br_pickups::br_forcegivecustompickupitem(player, "brloot_super_munitionsbox", 1);
  }
}

function function_1c4de798b447b227(params) {
  agent = self;
  killer = params.eattacker;

  if(!isPlayer(killer)) {
    return;
  }

  arena = namespace_a974e4dd85555bc2::function_bc8c8f723d5d7be8(killer);

  if(!isDefined(arena)) {
    return;
  }

  if(!isDefined(killer.gulagaikills)) {
    killer.gulagaikills = 0;
  }

  if(!isDefined(killer.gulagkills)) {
    killer.gulagkills = 0;
  }

  killer.gulagaikills += 1;

  if(level.var_91c4ce66b578974b.var_1a5666b4ca409ad7) {
    killer playsoundtoplayer("mp_killconfirm_tags_pickup", killer);
    killer function_5ab92b94c827a310(killer.gulagaikills + killer.gulagkills);
  }

  if(level.var_56c3cc3dc37f1728.var_a5e3e8fdbe3ad4e5) {
    dropstruct = pickups::function_f71dd588dc4f6288();
    agent thread br_pickups::function_fb0af7ec2ac831f8(dropstruct);
  }

  if(getdvarint(@ "hash_39d4d700e41d2edc", 1)) {
    spawnnode = arena.ai_structs[randomint(arena.ai_structs.size)];

    if(isDefined(agent.spawnnode)) {
      spawnnode = agent.spawnnode;
    }

    basetype = undefined;

    if(agent.subcategory == "jugg") {
      basetype = "jugg";
    }

    agent thread br_ai_gulag_variations::function_b9dd411bdf61a609(arena, spawnnode, basetype);
  }
}

function gulagdom_onplayerkilled(attacker, victim) {
  if(!(isDefined(attacker) && isDefined(victim))) {
    return;
  }

  arena = namespace_a974e4dd85555bc2::function_bc8c8f723d5d7be8(attacker);

  if(!isDefined(arena)) {
    return;
  }

  if(!isDefined(attacker.gulagkills)) {
    attacker.gulagkills = 0;
  }

  if(!isDefined(attacker.gulagaikills)) {
    attacker.gulagaikills = 0;
  }

  attacker.gulagkills += 1;

  if(level.var_91c4ce66b578974b.var_1a5666b4ca409ad7) {
    attacker playsoundtoplayer("mp_killconfirm_tags_pickup", attacker);
    attacker function_5ab92b94c827a310(attacker.gulagaikills + attacker.gulagkills);
  }

  if(isDefined(attacker.var_30d27a6f168d83e1)) {
    return;
  }
}

function function_5ab92b94c827a310(value) {
  player = self;
  player setclientomnvar("ui_br_ai_gulag_score", value);
}

function function_2cf72dd7c09782c9() {
  player = self;
  arena = namespace_a974e4dd85555bc2::function_bc8c8f723d5d7be8(player);

  if(!isDefined(arena)) {
    return;
  }

  firstplayerstatus = 0;
  var_48d949b1ae1ff465 = 0;

  if(isDefined(arena.arenaplayers[0]) && isDefined(arena.arenaplayers[0].var_d85365de594e8714)) {
    firstplayerstatus = arena.arenaplayers[0].var_d85365de594e8714;
  }

  if(isDefined(arena.arenaplayers[1]) && isDefined(arena.arenaplayers[1].var_d85365de594e8714)) {
    var_48d949b1ae1ff465 = arena.arenaplayers[1].var_d85365de594e8714;
  }

  assert(firstplayerstatus < 16, "<dev string:x4e>");
  assert(var_48d949b1ae1ff465 < 16, "<dev string:x90>");

  var_24e56c10120ade9 = (var_48d949b1ae1ff465 << 4) + firstplayerstatus;
  var_262e3413701519df = arraycombine(arena.jailedplayers, arena.arenaplayers);

  foreach(p in var_262e3413701519df) {
    p setclientomnvar("ui_br_ai_gulag_player_state", var_24e56c10120ade9);
  }
}

function function_76f5228bc43028ea(player) {
  for(i = 0; i < level.gulag.arenas.size; i++) {
    currentarena = level.gulag.arenas[i];

    foreach(jailedplayers in currentarena.jailedplayers) {
      if(jailedplayers == player) {
        arena = level.gulag.arenas[i];
        return arena;
      }
    }
  }
}

function function_bf5c033346d6e717() {
  if(isDefined(level.var_91c4ce66b578974b) && level.var_91c4ce66b578974b.var_919a5bfe69f3ce8b) {
    return true;
  }

  return false;
}

function function_d6dd699e0c93e705(attacker, victim) {
  if(!function_bf5c033346d6e717() || !(isDefined(victim) && isDefined(attacker))) {
    return false;
  }

  if(level.var_91c4ce66b578974b.var_99c78231b5f29880) {
    return false;
  }

  if(isPlayer(victim) && isPlayer(attacker)) {
    if(victim.gulag && attacker.gulag) {
      return true;
    }
  }

  return false;
}

function function_8ee187d78ceeaa38() {
  player = self;

  if(isDefined(level.var_91c4ce66b578974b) && level.var_91c4ce66b578974b.var_919a5bfe69f3ce8b && player br_public::isplayerinorgoingtogulag() && player.var_30d27a6f168d83e1 && level.var_56c3cc3dc37f1728.var_1f8d0e398bd45a60) {
    return true;
  }

  return false;
}

function function_c265edd30b01e774(eattacker, var_faf94f76637b18d4) {
  if(function_bf5c033346d6e717() && eattacker.gulag && isPlayer(eattacker)) {
    arena = namespace_a974e4dd85555bc2::function_bc8c8f723d5d7be8(eattacker);

    if(isDefined(arena)) {
      if(!isDefined(eattacker.var_82aa9e2a587b9dd7)) {
        eattacker.var_82aa9e2a587b9dd7 = 0;
      }

      eattacker.var_82aa9e2a587b9dd7 = min(eattacker.var_82aa9e2a587b9dd7 + 1, eattacker.var_645eef13705c0695);

      if(isDefined(var_faf94f76637b18d4)) {
        if(!isDefined(eattacker.var_78480a5a6128b940)) {
          eattacker.var_78480a5a6128b940 = 0;
        }

        eattacker.var_78480a5a6128b940 += var_faf94f76637b18d4;
      }
    }
  }
}

function function_5f3ed57c47c6bde3(arena) {
  if(!isDefined(arena.ai_agents)) {
    arena.aiset = 1;

    if(isDefined(arena.ai_structs)) {
      thread gulagdom_spawnagents(arena);
    }

    arena waittill(#"hash_e17e3924863f1752");
    thread function_ad9156399caeec17(arena);
  }
}

function function_2ae421eed71803d9(arena) {
  category = "gulag";
  ai_mp_controller::function_66158f2c23037bef(category);
}

function gulagdom_spawnagents(arena) {
  if(namespace_a974e4dd85555bc2::function_64591ecc14010927(arena)) {
    thread br_ai_gulag_variations::function_baddb8c4549731db(arena);
    return;
  }

  foreach(aispawn in arena.ai_structs) {
    thread function_b087a3659210d6d7(arena, aispawn);
  }
}

function function_b087a3659210d6d7(arena, aispawn) {
  aitype = "enemy_mp_smg_tier1_aq";
  spawnlocation = aispawn.origin;

  if(!getdvarint(@ "hash_b3d7a9483362813e", 0)) {
    spawnlocation = getclosestpointonnavmesh(aispawn.origin);
  }

  agent = ai_mp_controller::ai_mp_requestspawnagent(aitype, spawnlocation, aispawn.angles, "absolute", "gulag", undefined, undefined, undefined, undefined, undefined, 1);

  if(isagent(agent)) {
    agent thread function_134ba4ed7ba11e1(arena);

    if(getdvarint(@ "hash_b3d7a9483362813e", 0)) {
      agent forceteleport(spawnlocation, aispawn.angles);
      agent setgoalpos(agent.origin, 32);
      agent clearpath();
      agent.fixednode = 1;
      agent thread ai_behavior::behavior_GuardStationary(agent, 1, agent.origin);
      return;
    }

    agent thread ai_behavior::behavior_GuardStationary(agent);
  }
}

function function_c6671345c08109fa(arena) {
  if(!arena.aiset) {
    function_5f3ed57c47c6bde3(arena);
  }

  var_d0fc05116223dcaf = 0;

  if(var_d0fc05116223dcaf) {
    foreach(agent in arena.ai_agents) {
      if(isagent(agent)) {}
    }
  }
}

function function_134ba4ed7ba11e1(arena) {
  if(!isDefined(arena.ai_agents)) {
    arena.ai_agents = [];
  }

  arena.ai_agents[arena.ai_agents.size] = self;

  foreach(player in arena.arenaplayers) {
    player namespace_a974e4dd85555bc2::function_59a96018edc0b5f3(self, "outline_nodepth_red", -1);
  }
}

function function_ad48aeb2363c368b(arena) {
  if(isDefined(arena.ai_agents)) {
    arena.ai_agents = arrayremove(arena.ai_agents, self);

    if(isagent(self)) {
      self notify(#"hash_98def7bf2a1dd902");

      if(isalive(self)) {
        ai_mp_controller::function_4e92866e05e4c204();
      } else {
        body = self getcorpseentity();

        if(isDefined(body)) {
          body delete();
        }
      }
    }

    if(arena.ai_agents.size <= 0) {
      arena.ai_agents = undefined;
    }
  }
}

function function_ad9156399caeec17(arena) {
  if(isDefined(arena.ai_agents)) {
    foreach(agent in arena.ai_agents) {
      if(isagent(agent)) {
        agent function_ad48aeb2363c368b(arena);
        agent setthreatbiasgroup();
      }
    }

    arena.ai_agents = undefined;
    arena.aiset = undefined;
  }

  waitframe();
  var_5a1796bfaa7e2815 = 2950;
  nearbyloot = getlootscriptablearrayinradius(undefined, undefined, arena.center, var_5a1796bfaa7e2815);

  foreach(lootitem in nearbyloot) {
    if(lootitem getscriptableisreserved() && lootitem getscriptableisloot()) {
      lootitem pickups::deletescriptableinstance();
    }
  }
}

function function_15a060a149bdfe7f(arena, flaglocation) {
  domradius = getdvarint(@ "scr_br_fc_flag_radius", 130);
  domtrigger = spawn("trigger_radius", flaglocation, 0, domradius, 120);
  domtrigger.script_label = "_a";
  arenaflag = obj_dom::setupobjective(domtrigger, "neutral", undefined, 1);
  arenaflag.onuse = &function_6ba29f5908d116a4;
  arenaflag.onbeginuse = &function_ea919d6125c30f19;
  arenaflag.onenduse = &function_a527ad63c068d79;
  arenaflag.isarena = 1;
  arenaflag gameobjects::pinobjiconontriggertouch();
  arenaflag.id = "domFlag";
  arenaflag gameobjects::setcapturebehavior("all_teams_dom_together");
  arenaflag.scriptable delete();
  arenaflag.ignorestomp = 1;
  arenaflag gameobjects::requestid(0, 1, undefined, 0, 0);
  arenaflag.visibilitymanuallycontrolled = 1;
  arenaflag function_77817e4cf56c6485(1);
  arenaflag gulagdom_arenaflagsetvisible(arena, 1);
  arenaflag.arena = arena;
  return arenaflag;
}

function function_6ba29f5908d116a4(var_9cdc0d3d2c76b255) {
  level thread br_contract_manager::utilflare_shootflare(self.flagmodel.origin, "revive", 1);
  arena = namespace_a974e4dd85555bc2::function_bc8c8f723d5d7be8(var_9cdc0d3d2c76b255);
  var_13967d9c3c6eadfb = self.touchlist;
  function_77817e4cf56c6485(0);
  thread gulagdom_arenaflagrestartdom(arena);

  if(!isDefined(arena)) {
    return;
  }

  foreach(teamtouching in var_13967d9c3c6eadfb) {
    foreach(touchlist in teamtouching) {
      p = touchlist.player;

      if(!isDefined(p)) {
        continue;
      }

      if(!p.gulag) {
        continue;
      }

      p function_a527ad63c068d79(p.team, p, 1);
      p function_f53a42828903df0f(0, p);
      p function_fb92eb1584ddbaca(arena);
    }
  }
}

function gulagdom_arenaflagrestartdom(arena) {
  arenaflag = self;
  level endon(#"game_ended");
  arenaflag notify(#"gulagdom_arenaflagrestartdom");
  arenaflag endon(#"gulagdom_arenaflagrestartdom");
  arenaflag gulagdom_arenaflagsetvisible(arena, 0);
  wait 3;
  arenaflag function_77817e4cf56c6485(1);
  arenaflag gulagdom_arenaflagsetvisible(arena, 1);
  arenaflag.flagmodel playsoundonmovingent("flag_spawned");

  if(isDefined(arena.domflaglocs) && arena.domflaglocs.size > 1) {
    arena.domflaglocs = arrayrandomize(arena.domflaglocs);
  }

  index = randomint(arena.domflaglocs.size);
  location = arena.domflaglocs[index];
  arenaflag.flagmodel.origin = location;
  arenaflag.visuals[0].origin = location;
  arenaflag.trigger.origin = location;
  objective_position(arenaflag.objidnum, location + (0, 0, 100));
}

function function_ea919d6125c30f19(var_9cdc0d3d2c76b255) {
  player = var_9cdc0d3d2c76b255;
  player.iscapturing = 1;
  ownerteam = gameobjects::getownerteam();

  if(ownerteam == "neutral" && isPlayer(player)) {
    player setclientomnvar("ui_objective_pinned_text_param", 1);
  }

  self.didstatusnotify = 1;
  gameobjects::setusetime(level.var_91c4ce66b578974b.domflagcapturetime);
  gameobjects::setobjectivestatusicons("waypoint_taking", "waypoint_taking");
}

function function_a527ad63c068d79(team, player, success) {
  self.didstatusnotify = 0;

  if(success) {
    objidpoolmanager::objective_show_progress(self.objidnum, 0);
  }

  if(isPlayer(player)) {
    player.iscapturing = 0;
    player setclientomnvar("ui_objective_pinned_text_param", 0);
    player.ui_dom_securing = undefined;
  }

  gameobjects::setobjectivestatusicons("waypoint_captureneutral");
  thread obj_dom::updateflagstate("idle", 0);
  self.neutralized = 0;
}

function function_77817e4cf56c6485(enable) {
  if(enable) {
    gameobjects::allowuse("any");
    self.trigger utility::trigger_on();
    return;
  }

  gameobjects::allowuse("none");
  self.trigger utility::trigger_off();
  gameobjects::resetcaptureprogress();
}

function gulagdom_arenaflagsetvisible(arena, enable, preview, var_2c54ebdb55aab061) {
  self notify(#"hash_ca1beb0512c7d0d5");

  if(enable) {
    icon = "waypoint_captureneutral";

    if(preview) {
      icon = level.iconovertime;
    }

    thread function_baaf4fa35d325e52(arena);
    thread gameobjects::setobjectivestatusicons(icon);
    thread gameobjects::setownerteam("neutral");
    thread obj_dom::updateflagstate("idle", 0, "none");
    self.flagmodel show();
    thread function_f88ca1db9835d133(arena, 1);

    if(!preview) {
      br_gulag::setovertimeomnvarenabled(arena, 1);
    }

    return;
  }

  thread function_710f5fcecb0eeb43(arena, preview, var_2c54ebdb55aab061);
}

function function_710f5fcecb0eeb43(arena, preview, var_2c54ebdb55aab061) {
  self endon(#"hash_ea5ae498af7e1ff1");

  if(!var_2c54ebdb55aab061) {
    objective_setpinned(self.objidnum, 0);
    wait 1;
  }

  thread function_f88ca1db9835d133(arena, 0);
  thread function_10e7a7a1fcdb8e0f(var_2c54ebdb55aab061);
  thread obj_dom::updateflagstate("off", 0, "none");
  self.flagmodel hide(1);

  if(!preview) {
    br_gulag::setovertimeomnvarenabled(arena, 0);
    br_gulag::setovertimeomnvarprogress(arena, 0);
  }
}

function function_baaf4fa35d325e52(arena) {
  objective_removeallfrommask(self.objidnum);

  foreach(player in arena.arenaplayers) {
    objective_addclienttomask(self.objidnum, player);
  }

  objective_showtoplayersinmask(self.objidnum);
}

function function_10e7a7a1fcdb8e0f(var_2c54ebdb55aab061) {
  objective_setshowprogress(self.objidnum, 0);
  objective_removeallfrommask(self.objidnum);
  objective_showtoplayersinmask(self.objidnum);
}

function function_f88ca1db9835d133(arena, enable) {
  if(!(isDefined(arena) && isDefined(arena.arenaplayers))) {
    return;
  }

  if(enable) {
    if(arena.arenaplayers.size > 0) {
      self.flagmodel hudoutlineenableforclients(arena.arenaplayers, "outline_nodepth_orange");
    }

    return;
  }

  if(arena.arenaplayers.size > 0) {
    self.flagmodel hudoutlinedisableforclients(arena.arenaplayers);
  }
}

function function_f53a42828903df0f(enable, player) {
  player endon(#"death_or_disconnect");

  if(enable) {
    player setclientomnvar("ui_overtime_timer_show", 1);
    objective_addclienttomask(self.objidnum, player);
  } else {
    objective_unpinforclient(self.objidnum, player);
    wait 1;
    player setclientomnvar("ui_overtime_timer_show", 0);
    objective_removeclientfrommask(self.objidnum, player);
  }

  thread br_gulag::arenaflag_showflagoutlineplayer(enable, player);
}

function function_468c0cabe9667c3b() {
  level endon(#"game_ended");
  level waittill(#"prematch_done");
  wait level.var_91c4ce66b578974b.var_c1782f6f1d1cd6d7;

  foreach(player in level.players) {
    if(!isalive(player)) {
      continue;
    }

    if(player br_public::isplayerinorgoingtogulag()) {
      continue;
    }

    player kill();
    wait 1;
  }
}

function function_55f0f52e475533dd() {
  player = self;
  player endon(#"disconnect");
  level endon(#"game_ended");
  wait 13;
  player kill();
}

function function_43dd7c14c32eb4bb(arena) {
  player = self;
  level endon(#"game_ended");
  player endon(#"disconnect");
  player namespace_a974e4dd85555bc2::function_c197be32faf2846d();

  if(isDefined(arena.goaldoors)) {
    foreach(goaldoor in arena.goaldoors) {
      if(isDefined(goaldoor) && isDefined(goaldoor.objid) && isDefined(player)) {
        objidpoolmanager::objective_playermask_hidefrom(goaldoor.objid, player);
      }
    }
  }

  if(level.var_91c4ce66b578974b.var_8387c79c828cd43e) {
    if(isDefined(player.var_6230ac756c31175a)) {
      player.var_6230ac756c31175a destroy();
      player.var_6230ac756c31175a = undefined;
    }
  } else {
    player setclientomnvar("ui_br_special_item_acquired", 0);
  }

  foreach(domflag in arena.domflag) {
    domflag function_f53a42828903df0f(0, player);
  }

  if(player.health <= 0) {
    wait 6;

    if(!isDefined(player)) {
      return;
    }

    player br_gulag::setplayervargulag(0);
    teammate = player;
    teammates = level.teamdata[player.team]["players"];

    foreach(p in teammates) {
      if(p == player) {
        continue;
      }

      teammate = p;
    }

    if(isDefined(teammate)) {
      teammate = teammates[0];
      teammate br_pickups::addrespawntoken(1);
      player br_gulag::playergulagautowin("domGulag", teammate);
      wait 6;

      if(!isDefined(player)) {
        return;
      }

      player kill();
    }

    return;
  }

  player thread br_gulag::gulagvictory(arena, player, 1, 0, "shutdown");
  wait 9;

  if(!isDefined(player)) {
    return;
  }

  player kill();
}