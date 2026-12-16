/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6c127c3e52a25f42.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using script_41ca4cfec8297132;
#using scripts\mp\loot\common_cache.gsc;
#using scripts\ob\systems\region_difficulty_manager.gsc;
#using scripts\common\activity_nexus\activity_participation;
#using scripts\common\ae_utility;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\scene;
#using scripts\common\script;
#using scripts\common\system;
#using scripts\common\throttle;
#using scripts\common\utility;
#using scripts\mp\challenges;
#using scripts\mp\coop;
#using scripts\mp\gametypes\ob;
#using scripts\mp\outofbounds;
#using scripts\mp\utility\squad_utility;
#using scripts\mp\utility\teams;
#using scripts\ob\systems\ob_analytics;

#namespace namespace_299913de46d0a77;

function private autoexec __init__system__() {
  system::register(#"hash_4891e11600f66bca", undefined, &function_408dbe4a2e047034, undefined);
}

function is_active(player, key) {
  if(level.var_b47d8c82aca9768f == #"hash_fb9c944f270b2e6d") {
    return true;
  }

  index = level.var_28c4907db51eb251[key];

  if(!isDefined(index)) {
    assertmsg("<dev string:x24>" + getxhashsourcename(key) + "<dev string:x2f>");
    return false;
  }

  return index == player.var_f8d7f497f4294257;
}

function function_6cbd020a22fe877b(player, key) {
  player endon(#"disconnect");
  player utility::ent_flag_wait("ob_story_progression_initialized");
  mission_index = level.var_28c4907db51eb251[key];

  if(!isDefined(mission_index)) {
    assertmsg("<dev string:x24>" + getxhashsourcename(key) + "<dev string:x2f>");
    return;
  }

  if(mission_index == player.var_f8d7f497f4294257) {
    return;
  }

  while(true) {
    player waittill(#"hash_aaddcb9b5adcf263");

    if(mission_index == player.var_f8d7f497f4294257) {
      level notify(#"hash_5989b28086833c90", player, key);
      return;
    }
  }
}

function function_679891aca49647ad(player, key) {
  player endon(#"disconnect");
  player utility::ent_flag_wait("ob_story_progression_initialized");
  mission_index = level.var_28c4907db51eb251[key];

  if(!isDefined(mission_index)) {
    assertmsg("<dev string:x24>" + getxhashsourcename(key) + "<dev string:x2f>");
    return;
  }

  if(mission_index != player.var_f8d7f497f4294257) {
    return;
  }

  while(true) {
    player waittill(#"hash_aaddcb9b5adcf263");

    if(mission_index != player.var_f8d7f497f4294257) {
      return;
    }
  }
}

function function_800aae15896dfec6(players, key) {
  mission_index = level.var_28c4907db51eb251[key];

  if(!isDefined(mission_index)) {
    assertmsg("<dev string:x24>" + getxhashsourcename(key) + "<dev string:x2f>");
    return;
  }

  foreach(player in players) {
    if(mission_index == player.var_f8d7f497f4294257) {
      return;
    }

    childthread function_6cbd020a22fe877b(player, key);
  }

  while(true) {
    level waittill(#"hash_5989b28086833c90", var_f61b0631ee40cbf5, var_b17361b32792a0ff);

    if(var_b17361b32792a0ff == key && arraycontains(players, var_f61b0631ee40cbf5)) {
      return;
    }
  }
}

function mark_complete(players, key) {
  if(ob::nightmare()) {
    return;
  }

  foreach(player in players) {
    namespace_9f8cf08ab6a1554c::function_e543b14a44184994(player, level.var_28c4907db51eb251[key]);
  }

  foreach(player in players) {
    thread function_7775d2aea6575343(player, key);
  }
}

function function_33ba444e74651c68(player, key) {
  return player.var_4940624b8a6df73f[level.var_28c4907db51eb251[key]];
}

function function_a9b2a1107e88fc7f(players, var_b321eb6cdb8168ba, activities) {
  assert(isarray(players));
  assert(isstring(var_b321eb6cdb8168ba));
  assert(isarray(activities));
  assert(isxhash(activities[0]));

  foreach(player in players) {
    var_e2b6a9bfef37665c = 0;

    foreach(activity in activities) {
      if(!function_33ba444e74651c68(player, activity)) {
        var_e2b6a9bfef37665c = 1;
        break;
      }
    }

    if(!var_e2b6a9bfef37665c) {
      player coop::function_806fae511d5f0af8(var_b321eb6cdb8168ba, 0);
    }
  }
}

function function_fdb4e3d9c458f254(var_51f85234a247fac6, percentcomplete) {
  assert(!isDefined(percentcomplete) || isfloat(percentcomplete) && percentcomplete >= 0 && percentcomplete <= 1, "<dev string:x6a>");

  if(isstruct(self) && isarray(self.players) && level != self) {
    squad = self;
  } else if(isPlayer(self)) {
    squad = teams::function_72b89edf6b47c40a(self);
  }

  assert(isDefined(squad.players));

  if(isDefined(percentcomplete)) {
    squad.percentcomplete = percentcomplete;

    foreach(player in squad.players) {
      player setclientomnvar("ui_ob_mission_complete_percentage", percentcomplete);
    }
  }

  if(!isarray(var_51f85234a247fac6)) {
    var_51f85234a247fac6 = [var_51f85234a247fac6];
  }

  squad.var_b91e72be8e4d31f6 = var_51f85234a247fac6;
}

function function_f0ebf9d0a9552ea(key) {
  index = level.var_28c4907db51eb251[key];
  assert(isDefined(index), "<dev string:x24>" + getxhashsourcename(key) + "<dev string:x2f>");
  return index;
}

function function_b75554ac2ade475d(key) {
  index = level.var_28c4907db51eb251[key];

  if(!isDefined(index)) {
    assertmsg("<dev string:x24>" + getxhashsourcename(key) + "<dev string:x2f>");
    return;
  }

  return level.var_a964e9285c1f8206[index];
}

function function_bee4742f2b373549(player) {
  return level.var_a964e9285c1f8206[player.var_f8d7f497f4294257].var_e8e160f906eac2e8;
}

function function_d4e03884b38da3d8(player) {
  var_950c5eed6692bff6 = function_35a4b91d1599df3e(player);

  if(!var_950c5eed6692bff6.var_e8e160f906eac2e8) {
    return #"default";
  }

  switch (var_950c5eed6692bff6.var_e8e160f906eac2e8) {
    case 1:
      return #"pisces";
    case 3:
      return #"sag";
    case 5:
      return #"aqua";
    case 7:
      return #"cancer";
    case 9:
      return #"taurus";
    default:
      return #"default";
  }
}

function private function_7ed7b1f238c6cef5(player) {
  if(isPlayer(player)) {
    mission = function_35a4b91d1599df3e(player);

    if(mission.var_49b170a15e7c980c) {
      return mission.var_49b170a15e7c980c;
    }
  }

  return level.mapinfobundle.var_3b3d5e9c999d96ec ?? level.mapinfobundle.var_27ceb9081ce7fe53;
}

function function_35a4b91d1599df3e(player) {
  if(!isDefined(player.var_f8d7f497f4294257)) {
    return;
  }

  return level.var_a964e9285c1f8206[player.var_f8d7f497f4294257];
}

function function_79e2c58782bdf5b0(activity_instance) {
  if(activity_instance.origin) {
    return activity_instance.origin;
  }

  index = level.var_28c4907db51eb251[activity_instance.key];

  if(!isDefined(index)) {
    assertmsg("<dev string:x24>" + getxhashsourcename(activity_instance.key) + "<dev string:x2f>");
    return;
  }

  var_af12e67a24efd2c9 = level.var_a964e9285c1f8206[index];

  if(var_af12e67a24efd2c9.origin) {
    return var_af12e67a24efd2c9.origin;
  }

  foreach(instance in level.activities.instances) {
    if(instance.type == activity_instance.type) {
      level.var_a964e9285c1f8206[index].origin = instance.activity_starter_scriptable.origin ?? instance.var_441d26d05f86b224;
      return level.var_a964e9285c1f8206[index].origin;
    }
  }
}

function private function_408dbe4a2e047034() {
  if(isofflinetoolrun(31)) {
    return;
  }

  if(!getdvarint(@ "hash_1bba1e13593c92f4", 1)) {
    return;
  }

  var_bb86f77304f193c4 = ob::function_8e85a31e9afefe86();

  if(!var_bb86f77304f193c4.var_aab22481530ff9ff) {
    return;
  }

  gamemodebundle = getgamemodescriptbundle();

  if(!isDefined(gamemodebundle.var_d45aa868ba2a098f)) {
    throw ("Undefined story mission bundle list in the gamemodebundle.");
    return;
  }

  level.var_bc2eec43725b75d6 = &function_42d1f6223635e166;
  level.var_28c4907db51eb251 = [];
  level.var_a964e9285c1f8206 = [];
  var_4cf1f100dc411c97 = getscriptbundle(gamemodebundle.var_d45aa868ba2a098f);

  for(i = 0; i < var_4cf1f100dc411c97.missions.size; i++) {
    var_88b7196a457055a4 = getscriptbundlefieldvalues(var_4cf1f100dc411c97.missions[i].bundle, [#"storymissionindex", #"hash_2230bcc9c08122fc", #"hash_c1fc108450330ed3", #"hash_f2c824081115d1c9", #"hash_1d20eee01065301b", #"hash_b4c7cf39137753ab", #"hash_d22b08f577d15a0c", #"hash_a258b406147b6a15", #"hash_f63df655f856a851", #"difficulty", #"hash_fda6b2ce72c28dfe", #"hash_98605df981e5d397", #"hash_51c13fd8177a23a9", #"hash_e4d815d2602c20b3", #"hash_341970b53742f783"]);
    level.var_28c4907db51eb251[var_88b7196a457055a4.var_a64305ba9e4c9692] = i;
    level.var_a964e9285c1f8206[i] = {
      #var_49b170a15e7c980c: var_88b7196a457055a4.var_49b170a15e7c980c, #consoleactivity: var_88b7196a457055a4.consoleactivity, #var_74c7ea22e06b62bd: var_88b7196a457055a4.var_74c7ea22e06b62bd, #difficulty: var_88b7196a457055a4.difficulty, #var_e9c5e4620b383360: var_88b7196a457055a4.var_e9c5e4620b383360, #startpoint: var_88b7196a457055a4.var_3b68476bfa6876c, #var_2561d23b3724c56c: var_88b7196a457055a4.var_c467f3a2ab2582d3, #var_1f20bd32dd20d93f: var_88b7196a457055a4.var_9e6bd39b715948b4, #omnvar: var_88b7196a457055a4.var_8deebf6aed789fbc, #var_95187d00e551cc6: var_88b7196a457055a4.var_37b63cc026bcd3a0, #key: var_88b7196a457055a4.var_a64305ba9e4c9692, #var_c93fa1cbcb5b218: var_88b7196a457055a4.var_e7e7a3d46948fbb6, #disabled: var_88b7196a457055a4.var_69b6319bf0fd5abb, #var_e8e160f906eac2e8: var_88b7196a457055a4.var_fdddd7e1a2f8e061 ?? 0
    };

    if((var_88b7196a457055a4.var_74c7ea22e06b62bd ?? "") == level.mapname && isDefined(var_88b7196a457055a4.consoleactivity)) {
      level.var_8ff57499f0d46359 = var_88b7196a457055a4.consoleactivity;
    }

    if(isDefined(var_88b7196a457055a4.var_5dac40fe5deb996c)) {
      level.var_a964e9285c1f8206[i].var_28058d46c3140774 = challenges::function_a23641f33e985edb(0, ae_utility::function_2d1565a236387b2(#"wc_story_mission_bitfield", var_88b7196a457055a4.var_5dac40fe5deb996c));
    }
  }

  level.var_d2aa03d29860d55a = ae_utility::function_8645a430dc4bffb9(#"wc_story_mission_complete");
  level.var_d57f9997c6de5d73 = ae_utility::function_70b8bc68f3d8031e(#"wc_story_mission_complete", #"wc_story_mission_bitfield");
  level.var_24e17a978b1a5055 = [];
  level.var_24e17a978b1a5055 = ae_utility::function_a05c01f371158a1b(level.var_24e17a978b1a5055, #"wc_story_mission_complete", #"version", 1);
  level.var_24e17a978b1a5055 = ae_utility::function_a05c01f371158a1b(level.var_24e17a978b1a5055, #"wc_story_mission_complete", #"gamemode", challenges::getchallengegamemode());
  level.var_d1e3e0e075671fee = &ob::function_cead8d397ba3841b;
  callback::add(#"hash_cc06eb1d45f33a0c", &function_c871dbbe5173d823);
  callback::add(#"player_disconnect", &on_player_disconnect);
  callback::add(#"hash_b8a09fa57f8824cf", &function_18723e2d41251a58);
  utility::registersharedfunc(#"hash_b6a497710e3ba456", #"hash_16a834ed5e7b8a54", &function_bee4742f2b373549);
  utility::registersharedfunc(#"hash_b6a497710e3ba456", #"hash_fd82c3a7d29b9af2", &function_4fc53165dd87d362);
  utility::registersharedfunc(#"coop", #"hash_4aaedbb78cff8174", &function_7ed7b1f238c6cef5);
  thread debug_init();
}

function function_cddb50034003950e(var_64bb57aa2d6e8b35, volumes = []) {
  if(getdvarint(@ "hash_42e5430894e3f3a8", 0)) {
    return;
  }

  level.var_be557320bc1cfee2 = throttle::throttle_initialize("ob_mission_oob", 1, level.framedurationseconds);

  while(var_64bb57aa2d6e8b35.players.size > 0) {
    throttle::throttle_wait_in_queue(level.var_be557320bc1cfee2, var_64bb57aa2d6e8b35);

    foreach(player in var_64bb57aa2d6e8b35.players) {
      player.var_753b31fc1dd0e162 = 1;
      player.var_b9fa4a99c37080bb = volumes;

      if(!isalive(player) || player.sessionstate != "playing" || player.oob) {
        continue;
      }

      var_4b304bf3fada5b9b = player.var_546e4eb5269dbafa != player.var_9a977a42fb54bd86;

      if(!var_4b304bf3fada5b9b && volumes.size > 0) {
        var_4b304bf3fada5b9b = 1;

        foreach(volume in volumes) {
          if(ispointinvolume(player.origin, volume)) {
            var_4b304bf3fada5b9b = 0;
            break;
          }
        }
      }

      if(var_4b304bf3fada5b9b) {
        outofbounds::enableoob(player);
        childthread function_a7a8fa1253d86d0f(player, volumes);
        continue;
      }

      player.var_27fd0d2a449557bf = player.origin;
      player.var_755ed09478df002 = player getvelocity();

      if(player.vehicle) {
        player.var_420a3b8802c6905e = player.vehicle vehicle_getvelocity();
      }
    }
  }
}

function private function_a7a8fa1253d86d0f(player, volumes) {
  player endon(#"death_or_disconnect");

  while(isalive(player)) {
    waitframe();

    if(player.var_546e4eb5269dbafa != player.var_9a977a42fb54bd86) {
      continue;
    }

    if(volumes.size == 0) {
      outofbounds::disableoob(player);
      player.oobtimeleft = undefined;
      player.oobendtime = undefined;
      return;
    }

    foreach(volume in volumes) {
      if(ispointinvolume(player.origin, volume)) {
        outofbounds::disableoob(player);
        player.oobtimeleft = undefined;
        player.oobendtime = undefined;
        return;
      }
    }
  }
}

function private function_4fc53165dd87d362(point, player) {
  if(player.var_b9fa4a99c37080bb.size > 0) {
    oob = 1;

    foreach(volume in player.var_b9fa4a99c37080bb) {
      if(ispointinvolume(point, volume)) {
        oob = 0;
        break;
      }
    }

    return oob;
  }

  return 0;
}

function private function_4e2461db3299b15e(consoleactivity) {
  if(isDefined(level.var_8ff57499f0d46359)) {
    return level.var_8ff57499f0d46359;
  } else if(!isstring(consoleactivity)) {
    return level.var_a964e9285c1f8206[consoleactivity].consoleactivity;
  }

  return consoleactivity;
}

function private function_8055a084ca7c0b5a(event, consoleactivity, result) {
  assert(isPlayer(self));
  player = self;

  if(!isDefined(player.var_2c41dfa30e790bd3)) {
    player.var_2c41dfa30e790bd3 = [];
  }

  eventdata = {
    #result: result, #consoleactivity: consoleactivity, #event: event
  };
  player.var_2c41dfa30e790bd3[player.var_2c41dfa30e790bd3.size] = eventdata;
  player thread function_8af684f4ef5ee8ef();
}

function private function_8af684f4ef5ee8ef() {
  self notify("5aaf566b29b042a");
  self endon("5aaf566b29b042a");

  if(!isPlayer(self)) {
    return;
  }

  if(ob::nightmare()) {
    return;
  }

  player = self;
  player endon(#"disconnect");
  waittillframeend();

  while(isPlayer(player) && player.var_2c41dfa30e790bd3 && player.var_2c41dfa30e790bd3.size > 0) {
    eventdata = player.var_2c41dfa30e790bd3[0];
    assert(isDefined(eventdata.event) && isDefined(eventdata.consoleactivity));

    switch (eventdata.event) {
      case #"hash_c6514c88e37149bf":
        startactivity(eventdata.consoleactivity, player);
        break;
      case #"hash_23d3b48a2fabf145":
        stopactivity(eventdata.consoleactivity, eventdata.result ?? "completed", player);
        break;
      default:
        assertmsg("<dev string:xab>" + eventdata.event);
        break;
    }

    player.var_2c41dfa30e790bd3[0] = undefined;
    function_cdc669dbc8ea2101(player.var_2c41dfa30e790bd3);
    waitframe();
  }

  if(isPlayer(player)) {
    player.var_2c41dfa30e790bd3 = undefined;
  }
}

function function_8b11db0fe2323bee(consoleactivity) {
  assert(isPlayer(self));
  player = self;
  consoleactivity = function_4e2461db3299b15e(consoleactivity);

  if(isDefined(consoleactivity)) {
    if(player.consoleactivity && player.consoleactivity != consoleactivity) {
      player function_55a89609490d06a0(player.consoleactivity);
    }

    player.consoleactivity = consoleactivity;
    player function_8055a084ca7c0b5a("start", consoleactivity);
  }
}

function function_55a89609490d06a0(consoleactivity) {
  assert(isPlayer(self));
  player = self;
  consoleactivity = function_4e2461db3299b15e(consoleactivity);

  if(isDefined(consoleactivity)) {
    player function_8055a084ca7c0b5a("stop", consoleactivity, "completed");
    player.var_337ed0b3f96c123d[consoleactivity] = 1;

    if(player.consoleactivity && player.consoleactivity == consoleactivity) {
      player.consoleactivity = undefined;
    }
  }
}

function function_f253e939765d2e39(consoleactivity) {
  assert(isPlayer(self));
  player = self;
  consoleactivity = function_4e2461db3299b15e(consoleactivity);

  if(isDefined(consoleactivity) && !player.var_337ed0b3f96c123d[consoleactivity] && !player.var_773876ee6a382571) {
    player function_8055a084ca7c0b5a("stop", consoleactivity, "abandoned");
  }
}

function function_18723e2d41251a58(params) {
  if(!isPlayer(self)) {
    return;
  }

  if(isstruct(params)) {
    function_8b11db0fe2323bee(params.var_5b161a120d78723f);
  }

  relevantinfostruct = {
    #playerlist: [self]
  };
  activity_participation::function_14f790ff7844b38f(relevantinfostruct);
}

function private function_6f9ebd88300a7f15(player) {
  wait 5;

  if(player) {
    kick(player getentitynumber(), &"exe/playerkicked");
  }
}

function private function_adff3a8d58e8a337(objectiveindex) {
  for(i = 0; i < level.var_a964e9285c1f8206.size; i++) {
    if(objectiveindex == level.var_a964e9285c1f8206[i].var_e8e160f906eac2e8) {
      return i;
    }
  }

  return 0;
}

function private function_a17b5766135f22c2(activityindex) {
  activity = level.var_a964e9285c1f8206[activityindex];
  return activity.var_c93fa1cbcb5b218 && activity.var_1f20bd32dd20d93f == 255;
}

function private function_c871dbbe5173d823(params) {
  if(self iscodcaster() || isai(self)) {
    return;
  }

  self.var_f8d7f497f4294257 = 0;
  activeAvalonObjectiveIndex = self getplayerdata(level.var_6f9b00680ed002d8, "activeAvalonObjectiveIndex");
  logstring("[OB_STORY_PROGRESSION] Avalon Objective Index is [" + activeAvalonObjectiveIndex + "] for player [" + self.name + "]");
  self.var_f8d7f497f4294257 = function_adff3a8d58e8a337(activeAvalonObjectiveIndex);
  logstring("[OB_STORY_PROGRESSION] Initial active index at [" + self.var_f8d7f497f4294257 + "] for player [" + self.name + "]");
  var_d7bca97013a2d5d4 = squad_utility::getsquadleader(self.team, self.sessionsquadid);
  squad = params.squad;
  var_62171b31659924ac = 0;

  if(isDefined(var_d7bca97013a2d5d4.var_f8d7f497f4294257) && var_d7bca97013a2d5d4 != self && var_d7bca97013a2d5d4.var_f8d7f497f4294257 != self.var_f8d7f497f4294257) {
    self.var_f8d7f497f4294257 = var_d7bca97013a2d5d4.var_f8d7f497f4294257;
    var_62171b31659924ac = 1;
    logstring("[OB_STORY_PROGRESSION] Updated active index to [" + self.var_f8d7f497f4294257 + "] for player [" + self.name + "] since they did not match the squad leader.");
  }

  if(!var_62171b31659924ac) {
    if(!isDefined(squad.percentcomplete)) {
      squad.percentcomplete = 0;
    }

    var_bb86f77304f193c4 = ob::function_8e85a31e9afefe86();

    if(var_bb86f77304f193c4.var_49178f6e5c220274 && activeAvalonObjectiveIndex % 2 == 0) {
      if(getdvarint(@ "hash_2c4c736ad43b6350", 1)) {
        self.var_f8d7f497f4294257 = self getplayerdata(level.var_6f9b00680ed002d8, "storyMissionActiveIndex") ?? 0;
        logstring("[OB_STORY_PROGRESSION] activeAvalonObjectiveIndex was invalid for player [" + self.name + "] when joining avalon; attempting to use storyMissionActiveIndex [" + self.var_f8d7f497f4294257 + "].");
        var_82ebdf917af10c7 = function_a17b5766135f22c2(self.var_f8d7f497f4294257);

        if(!var_82ebdf917af10c7) {
          logstring("[OB_STORY_PROGRESSION] storyMissionActiveIndex was invalid [" + self.var_f8d7f497f4294257 + "] for player [" + self.name + "] when joining avalon.");

          if(getdvarint(@ "hash_ad9ed313290db25", 1)) {
            var_a5e7e9367561527b = isdedicatedserver() ? self function_57a5369ec687db6d() : "";

            if(var_a5e7e9367561527b != "") {
              var_1a6c4c70d6f7d60 = int(var_a5e7e9367561527b);
              logstring("[OB_STORY_PROGRESSION] Avalon Objective Index from MM is [" + var_1a6c4c70d6f7d60 + "] for player [" + self.name + "]");

              if(var_1a6c4c70d6f7d60 != 0) {
                self.var_f8d7f497f4294257 = function_adff3a8d58e8a337(var_1a6c4c70d6f7d60);
                logstring("[OB_STORY_PROGRESSION] activeAvalonObjectiveIndex was invalid for player [" + self.name + "] when joining avalon; attempting to use storyMissionActiveIndex [" + self.var_f8d7f497f4294257 + "] from matchmaker.");
                var_82ebdf917af10c7 = function_a17b5766135f22c2(self.var_f8d7f497f4294257);
              } else {
                script::demoforcesre("activeAvalonObjectiveIndexFromMM was invalid for an avalon mission");
              }
            } else if(isdedicatedserver()) {
              script::demoforcesre("activeAvalonObjectiveIndexFromMM was invalid for an avalon mission");
            }
          } else {
            script::demoforcesre("storyMissionActiveIndex was invalid for an avalon mission");
          }
        }

        if(!var_82ebdf917af10c7 && getdvarint(@ "hash_a697517b4b72aafa", 0)) {
          script::demoforcesre("No data source was able to provide a valid avalon mission");
          thread function_6f9ebd88300a7f15(self);
          return;
        }
      } else {
        script::demoforcesre("activeAvalonObjectiveIndex was invalid for an avalon mission");
      }
    }
  }

  namespace_9f8cf08ab6a1554c::function_83b221bbc39fca8(self, self.var_f8d7f497f4294257);

  foreach(index, info in level.var_a964e9285c1f8206) {
    self.var_4940624b8a6df73f[index] = self getplayerdata(level.var_6f9b00680ed002d8, "storyMissionComplete", info.var_95187d00e551cc6);

    if(is_active(self, info.key)) {
      if(info.var_e9c5e4620b383360) {
        self.var_8c5067d0870248c8 = info.var_e9c5e4620b383360;
      }

      if(isDefined(info.omnvar)) {
        self setclientomnvar(info.omnvar, 1);
      }

      self.var_9a977a42fb54bd86 = region_difficulty_manager::function_dc53171229eb2097(info.difficulty);
    }
  }

  utility::ent_flag_set("ob_story_progression_initialized");
  function_bd43e7421d15ad98("Initial");

  if(level.var_b47d8c82aca9768f == #"hash_fb9c944f270b2e6d") {
    foreach(index, info in level.var_a964e9285c1f8206) {
      if(isDefined(info.omnvar)) {
        self setclientomnvar(info.omnvar, 1);
        self.var_9a977a42fb54bd86 = region_difficulty_manager::function_dc53171229eb2097(info.difficulty);
      }
    }
  } else if(isDefined(level.var_b47d8c82aca9768f)) {
    function_85445fa008951fd8([level.var_b47d8c82aca9768f, [self]]);

    foreach(index, info in level.var_a964e9285c1f8206) {
      self.var_4940624b8a6df73f[index] = self getplayerdata(level.var_6f9b00680ed002d8, "storyMissionComplete", info.var_95187d00e551cc6);

      if(isDefined(info.omnvar) && is_active(self, info.key)) {
        if(info.var_e9c5e4620b383360) {
          self.var_8c5067d0870248c8 = info.var_e9c5e4620b383360;
        }

        self setclientomnvar(info.omnvar, 1);
        self.var_9a977a42fb54bd86 = region_difficulty_manager::function_dc53171229eb2097(info.difficulty);
      }
    }

    function_bd43e7421d15ad98("Override");
  } else {
    callback::callback(#"hash_b8a09fa57f8824cf", {
      #var_5b161a120d78723f: self.var_f8d7f497f4294257, #var_8d1a1b9ce83ba218: undefined
    });
    level notify(#"hash_b8a09fa57f8824cf", self);
    self notify(#"hash_aaddcb9b5adcf263");
  }

  if(self.var_8c5067d0870248c8) {
    ob_story_mission_utils::function_9d7c461c00f2f588(self.var_8c5067d0870248c8, 1);
  }

  if(isDefined(squad.percentcomplete)) {
    self setclientomnvar("ui_ob_mission_complete_percentage", squad.percentcomplete);
  }
}

function private function_bd43e7421d15ad98(stage, var_232fd5e940883e26 = 1) {
  if(getbuildversion() == "SHIP") {
    return;
  }

  if(var_232fd5e940883e26) {
    self.var_a3351dcec5085739 = "";

    for(i = 0; i < level.var_a964e9285c1f8206.size; i++) {
      info = level.var_a964e9285c1f8206[i];

      if(info.var_95187d00e551cc6) {
        if(self getplayerdata(level.var_6f9b00680ed002d8, "storyMissionComplete", info.var_95187d00e551cc6)) {
          self.var_a3351dcec5085739 += "1";
          continue;
        }

        self.var_a3351dcec5085739 += "0";
      }
    }
  }

  logstring("[OB_STORY_PROGRESSION] " + stage + " progression at [" + self.var_a3351dcec5085739 + "] for player [" + self.name + "]");
}

function private on_player_disconnect(params) {
  function_bd43e7421d15ad98("Final", 0);
}

function private function_42d1f6223635e166(player, params) {
  return is_active(player, params[0]);
}

function private function_9e7b41fe021a293a(player, new_index, var_78eed15048ee5e9 = 0) {
  var_d7bca97013a2d5d4 = squad_utility::getsquadleader(player.team, player.sessionsquadid) ?? player;

  if(!var_78eed15048ee5e9 && player != var_d7bca97013a2d5d4) {
    return;
  }

  var_538c0694c880e740 = var_78eed15048ee5e9 ? [player] : player squad_utility::getsquadmembers(player.team, 0);

  foreach(var_8a958389218cbbb3 in var_538c0694c880e740) {
    var_8d1a1b9ce83ba218 = var_8a958389218cbbb3.var_f8d7f497f4294257;
    var_8a958389218cbbb3.var_f8d7f497f4294257 = new_index;
    var_8a958389218cbbb3 setplayerdata(level.var_6f9b00680ed002d8, "storyMissionActiveIndex", new_index);
    logstring("[OB_STORY_PROGRESSION] Active index updated to [" + new_index + "] for player [" + var_8a958389218cbbb3.name + "]");
    namespace_9f8cf08ab6a1554c::function_83b221bbc39fca8(var_8a958389218cbbb3, var_8a958389218cbbb3.var_f8d7f497f4294257);

    if(isDefined(var_8d1a1b9ce83ba218)) {
      omnvar = level.var_a964e9285c1f8206[var_8d1a1b9ce83ba218].omnvar;

      if(isDefined(omnvar)) {
        var_8a958389218cbbb3 setclientomnvar(omnvar, 0);
      }
    }

    if(new_index < level.var_a964e9285c1f8206.size) {
      omnvar = level.var_a964e9285c1f8206[new_index].omnvar;

      if(isDefined(omnvar)) {
        var_8a958389218cbbb3 setclientomnvar(omnvar, 1);
      }
    }

    var_8a958389218cbbb3 callback::callback(#"hash_b8a09fa57f8824cf", {
      #var_5b161a120d78723f: new_index, #var_8d1a1b9ce83ba218: var_8d1a1b9ce83ba218
    });
    level notify(#"hash_b8a09fa57f8824cf", var_8a958389218cbbb3);
    var_8a958389218cbbb3 notify(#"hash_aaddcb9b5adcf263");
  }
}

function private function_7775d2aea6575343(player, key) {
  player endon(#"disconnect");
  index = level.var_28c4907db51eb251[key];

  if(!isDefined(index)) {
    assertmsg("<dev string:x24>" + key + "<dev string:x2f>");
    return 0;
  }

  var_380798684b2af534 = level.var_a964e9285c1f8206[index];

  if(isDefined(var_380798684b2af534.var_28058d46c3140774)) {
    var_a278d330d6ab2117 = arraycopy(level.var_24e17a978b1a5055, 1);
    var_a278d330d6ab2117[level.var_d57f9997c6de5d73] = var_380798684b2af534.var_28058d46c3140774;
    player function_2e45314624fdfdb8(level.var_d2aa03d29860d55a, var_a278d330d6ab2117);
  }

  player.var_4940624b8a6df73f[index] = 1;

  for(i = index + 1; i < level.var_a964e9285c1f8206.size; i++) {
    if(level.var_a964e9285c1f8206[i].disabled) {
      player.var_4940624b8a6df73f[i] = 1;
      continue;
    }

    break;
  }

  function_9e7b41fe021a293a(player, index + 1);

  if(var_380798684b2af534.var_95187d00e551cc6) {
    logstring("[OB_STORY_PROGRESSION] Saving completion progression of [" + var_380798684b2af534.var_95187d00e551cc6 + "] for player [" + player.name + "]");
    player setplayerdata(level.var_6f9b00680ed002d8, "storyMissionComplete", var_380798684b2af534.var_95187d00e551cc6, 1);
    waitframe();

    if(player) {
      player function_432458e83a394206(3);
      player function_bd43e7421d15ad98("Activity");
    }
  }
}

function function_a02051276eee66cf(var_bf05c3168959c2db, var_41efea2100d3418a) {
  var_735604f6286e0e53 = [];

  foreach(scene_struct in var_bf05c3168959c2db) {
    bot = function_8fe3b4d3a23f0b6(scene_struct);

    if(bot) {
      bot thread function_9bcca4534062df10(bot, var_41efea2100d3418a);
    }

    var_735604f6286e0e53[var_735604f6286e0e53.size] = bot;
  }

  return var_735604f6286e0e53;
}

function private function_8fe3b4d3a23f0b6(scene_struct) {
  if(!scene_struct) {
    return;
  }

  scene_struct scene::init();
  bot = scene_struct scene::get_entity(0);

  if(!bot) {
    return;
  }

  scene_struct thread scene::play(undefined, "idle");
  bot.team = "team_hundred_ninety";
  bot.spawn_struct = scene_struct;
  bot.var_24954f14e27b448d = 0;
  bot.ignoreme = 1;
  bot.ignoreall = 1;
  bot disableaimassist();
  return bot;
}

function private function_9bcca4534062df10(bot, var_41efea2100d3418a) {
  bot waittill(var_41efea2100d3418a);
  var_d2dea1eb5c269d79 = randomfloatrange(0.1, 0.9);
  wait var_d2dea1eb5c269d79;
  var_a0a354b856fd69e = bot.spawn_struct.script_noteworthy == "wall_spawn" ? ["exit_01", "exit_02"] : ["exit_01", "exit_02", "exit_03", "exit_04"];
  var_f71c20fc65cf8cbe = var_a0a354b856fd69e[randomint(var_a0a354b856fd69e.size)];
  bot.spawn_struct thread scene::play(undefined, var_f71c20fc65cf8cbe);
  wait 0.5;
  bot.ignoreme = 0;
  bot.ignoreall = 0;
  bot.var_24954f14e27b448d = 1;
  bot enableaimassist();
}

function function_e6799e9a19df2365(targetname, var_e9564cd22ae43276 = % "hash_19aa196c45accb9b", var_f0d51e21121cfb61 = 4) {
  var_1a00a5a2ba836d4d = utility::getStructArray(targetname, "targetname");

  foreach(struct in var_1a00a5a2ba836d4d) {
    var_aa66026453428ae1 = (int(struct.origin[0]), int(struct.origin[1]), int(struct.origin[2]));
    cache = common_cache::spawncache(%"hash_678525efe1c116c5", var_aa66026453428ae1, struct.angles);

    if(struct.origin != var_aa66026453428ae1) {
      logstring("<dev string:xc4>" + struct.origin + "<dev string:x1b6>" + var_aa66026453428ae1);
    }

    if(isDefined(struct.script_noteworthy) && issubstr(struct.script_noteworthy, "ob_sat_item_select_")) {
      var_33e1f9622e337b17 = hashcat(%"itemspawnentry:", struct.script_noteworthy);
      var_6a21abb6c002bb54 = % "itemspawnentry:ob_sat_item_ammo";
      common_cache::function_a09e7cf5bad99b64(cache, [var_33e1f9622e337b17, var_6a21abb6c002bb54, var_6a21abb6c002bb54], 1);
      continue;
    }

    if(isDefined(struct.script_noteworthy) && issubstr(struct.script_noteworthy, "ob_sat_items_")) {
      var_c0c8d61469033c0 = hashcat(%"itemspawnlist:", struct.script_noteworthy) ?? var_e9564cd22ae43276;
      var_48b75d5ffb85428f = struct.script_parameters ?? var_f0d51e21121cfb61;
      common_cache::function_a136b84fc5c0dfab(cache, var_c0c8d61469033c0, var_48b75d5ffb85428f, 1);
      continue;
    }

    var_c0c8d61469033c0 = var_e9564cd22ae43276;
    var_48b75d5ffb85428f = struct.script_parameters ?? var_f0d51e21121cfb61;
    common_cache::function_a136b84fc5c0dfab(cache, var_c0c8d61469033c0, var_48b75d5ffb85428f, 1);
  }
}

function private debug_init() {
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_e2785408073fcf1d", &function_44bae980b7e731e4);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_924b8977baca4526", &function_75999b5f1f828a61);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_75416910cbb29204", &function_816f0a4e9ae934d5);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_fad4e657dd9c9aa5", &function_85445fa008951fd8);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_2dbef4551a70b459", &function_4be2d88978819f75);

  devgui::function_502a7d5e4d9dfa5b("<dev string:x1c9>", "<dev string:x1ec>", &function_7cd5f836d43e3e0c, 1, 0);

  level.var_b47d8c82aca9768f = getDvar(@ "hash_76c1f431f7edc201");
  level.var_b47d8c82aca9768f = level.var_b47d8c82aca9768f == "" ? undefined : getxhash(level.var_b47d8c82aca9768f);

  if(isDefined(level.var_b47d8c82aca9768f) && level.var_b47d8c82aca9768f != #"hash_fb9c944f270b2e6d") {
    var_7af398661f91675f = [];

    foreach(info in level.var_a964e9285c1f8206) {
      if(info.key == level.var_b47d8c82aca9768f) {
        var_80776ea7817f2577 = 1;
        break;
      }

      var_7af398661f91675f[var_7af398661f91675f.size] = getxhashsourcename(info.key);
    }

    if(!var_80776ea7817f2577) {
      var_d0a8d2fc4a8d20e = level.var_b47d8c82aca9768f;
      level.var_b47d8c82aca9768f = undefined;
      println("<dev string:x206>");
      println("<dev string:x24d>");
      println("<dev string:x292>");

      foreach(line in var_7af398661f91675f) {
        println(line);
      }

      println("<dev string:x206>");
      assertmsg("<dev string:x2f8>" + var_d0a8d2fc4a8d20e + "<dev string:x33c>");
    }
  }

}

function function_44bae980b7e731e4(params) {
  level.var_b47d8c82aca9768f = #"hash_fb9c944f270b2e6d";

  foreach(player in level.players) {
    foreach(info in level.var_a964e9285c1f8206) {
      if(isDefined(info.omnvar)) {
        player setclientomnvar(info.omnvar, 1);
        self.var_9a977a42fb54bd86 = region_difficulty_manager::function_dc53171229eb2097(info.difficulty);
      }
    }

    level notify(#"hash_b8a09fa57f8824cf", player);
    player notify(#"hash_aaddcb9b5adcf263");
  }
}

function function_75999b5f1f828a61(params) {
  players = params[0] ?? level.players;

  foreach(player in players) {
    logstring("[OB_STORY_PROGRESSION] Resetting progression for player [" + player.name + "]");

    for(index = 0; index < level.var_a964e9285c1f8206.size; index++) {
      player.var_4940624b8a6df73f[index] = 0;

      if(isDefined(level.var_a964e9285c1f8206[index].var_95187d00e551cc6)) {
        player setplayerdata(level.var_6f9b00680ed002d8, "storyMissionComplete", level.var_a964e9285c1f8206[index].var_95187d00e551cc6, 0);
      }
    }

    function_9e7b41fe021a293a(player, 0, 1);
    waitframe();

    if(player) {
      player function_432458e83a394206(3);
      player function_bd43e7421d15ad98("Debug Reset");
      player notify(#"hash_1b6b9613636daa6a");
    }
  }

  println("<dev string:x357>");
}

function function_816f0a4e9ae934d5(params) {
  key = getxhash(params[0]);
  players = params[1] ?? level.players;
  target_index = level.var_28c4907db51eb251[key];

  foreach(player in players) {
    player.var_4940624b8a6df73f[target_index] = 1;

    if(isDefined(level.var_a964e9285c1f8206[target_index].var_95187d00e551cc6)) {
      logstring("[OB_STORY_PROGRESSION] Debug completing progression of [" + level.var_a964e9285c1f8206[target_index].var_95187d00e551cc6 + "] for player [" + player.name + "]");
      player setplayerdata(level.var_6f9b00680ed002d8, "storyMissionComplete", level.var_a964e9285c1f8206[target_index].var_95187d00e551cc6, 1);
    }

    function_9e7b41fe021a293a(player, target_index + 1, 1);
    waitframe();

    if(player) {
      player function_432458e83a394206(3);
      player function_bd43e7421d15ad98("Debug Complete");
      player notify(#"hash_1b6b9613636daa6a");
    }
  }
}

function function_85445fa008951fd8(params) {
  key = getxhash(params[0]);
  players = params[1] ?? level.players;
  function_75999b5f1f828a61([players]);
  target_index = level.var_28c4907db51eb251[key];

  foreach(player in players) {
    if(isDefined(level.var_a964e9285c1f8206[target_index].var_95187d00e551cc6)) {
      logstring("[OB_STORY_PROGRESSION] Debug skipping progression to [" + level.var_a964e9285c1f8206[target_index].var_95187d00e551cc6 + "] for player [" + player.name + "]");
    }

    function_9e7b41fe021a293a(player, target_index + 1, 1);

    for(index = 0; index < level.var_a964e9285c1f8206.size; index++) {
      if(index <= target_index) {
        player.var_4940624b8a6df73f[index] = 1;

        if(isDefined(level.var_a964e9285c1f8206[index].var_95187d00e551cc6)) {
          player setplayerdata(level.var_6f9b00680ed002d8, "storyMissionComplete", level.var_a964e9285c1f8206[index].var_95187d00e551cc6, 1);
        }

        continue;
      }

      player.var_4940624b8a6df73f[index] = 0;

      if(isDefined(level.var_a964e9285c1f8206[index].var_95187d00e551cc6)) {
        player setplayerdata(level.var_6f9b00680ed002d8, "storyMissionComplete", level.var_a964e9285c1f8206[index].var_95187d00e551cc6, 0);
      }
    }

    waitframe();

    if(player) {
      player function_432458e83a394206(3);
      player function_bd43e7421d15ad98("Debug Skip");
    }
  }
}

function function_4be2d88978819f75(params) {
  key = getxhash(params[0]);
  players = params[1] ?? level.players;
  target_index = level.var_28c4907db51eb251[key];

  foreach(player in players) {
    function_9e7b41fe021a293a(player, target_index, 1);
    player notify(#"hash_1b6b9613636daa6a");
  }
}

function private function_7cd5f836d43e3e0c() {
  level endon(#"game_ended");

  while(!isDefined(level.players) || level.players.size == 0) {
    waitframe();
  }

  player = level.players[0];
  player endon(#"disconnect");
  spacing = 20;
  scale = 1.4;
  duration = int(ceil(5 / level.framedurationseconds));

  while(true) {
    x = 900;
    y = 50;
    printtoscreen2d(x, y, "<dev string:x38e>", (1, 1, 1), scale, duration);
    y += spacing;
    printtoscreen2d(x, y, "<dev string:x3ae>" + player getentitynumber() + "<dev string:x3b7>" + (player.name ?? "<dev string:x3b9>"), (1, 1, 1), scale, duration);
    y += spacing;

    if(isDefined(player.var_f8d7f497f4294257)) {
      printtoscreen2d(x, y, "<dev string:x3ba>" + getxhashsourcename(level.var_a964e9285c1f8206[player.var_f8d7f497f4294257].key), (1, 1, 1), scale, duration);
    } else {
      printtoscreen2d(x, y, "<dev string:x3c3>", (1, 1, 1), scale, duration);
    }

    y += spacing;

    if(level.var_b47d8c82aca9768f == #"hash_fb9c944f270b2e6d") {
      printtoscreen2d(x, y, "<dev string:x3d8>", (1, 1, 1), scale, duration);
    } else if(!isDefined(level.var_b47d8c82aca9768f)) {
      printtoscreen2d(x, y, "<dev string:x3f6>", (1, 1, 1), scale, duration);
    } else {
      printtoscreen2d(x, y, "<dev string:x404>" + getxhashsourcename(level.var_b47d8c82aca9768f), (1, 1, 1), scale, duration);
    }

    y += spacing;

    for(index = 0; index < level.var_a964e9285c1f8206.size; index++) {
      if(player.var_4940624b8a6df73f[index]) {
        var_c3400634288c410c = level.var_a964e9285c1f8206[index].disabled ? "<dev string:x40f>" : "<dev string:x3b9>";
        printtoscreen2d(x, y, "<dev string:x41c>" + getxhashsourcename(level.var_a964e9285c1f8206[index].key) + var_c3400634288c410c, (1, 1, 1), scale, duration);
      } else {
        printtoscreen2d(x, y, "<dev string:x421>" + getxhashsourcename(level.var_a964e9285c1f8206[index].key), (1, 1, 1), scale, duration);
      }

      y += spacing;
    }

    wait 5;
  }
}

# /