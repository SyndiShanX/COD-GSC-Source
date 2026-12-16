/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_52a473ac9352028b.gsc
**********************************************/

#using script_194f8050b4a6d3a1;
#using script_37c8c518abd07c24;
#using script_49e4a4c208f44b76;
#using script_5560f3066718e34c;
#using script_5cc5299a9510992c;
#using script_7b1e082b2533e255;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\scene;
#using scripts\common\utility;
#using scripts\common\weapon;
#using scripts\mp\final_killcam;
#using scripts\mp\flags;
#using scripts\mp\gamelogic;
#using scripts\mp\operator;
#using scripts\mp\playerlogic;
#using scripts\mp\weapons;

#namespace winners_circle;

function function_21338ddee5d9ff45() {
  defaults = spawnStruct();
  project = getprojectname();

  if(project == "<dev string:x24>") {
    defaults.var_e75dd824538a5b1a = "<dev string:x28>";
    defaults.var_4d366ec7b98f8bfe = "<dev string:x3f>";
    defaults.var_c53bcce5f2b1644 = "<dev string:x56>";
    defaults.var_c98488794950b723 = "<dev string:x6c>";
    defaults.var_dac25cb7956cdef7 = "<dev string:x82>";
    defaults.var_1586c6f7611b1514 = "<dev string:x9b>";
  } else if(project == "<dev string:xb4>") {
    defaults.var_e75dd824538a5b1a = "<dev string:xb8>";
    defaults.var_4d366ec7b98f8bfe = "<dev string:xc8>";
    defaults.var_c53bcce5f2b1644 = "<dev string:xd8>";
    defaults.var_c98488794950b723 = "<dev string:xe8>";
    defaults.var_dac25cb7956cdef7 = "<dev string:xf8>";
    defaults.var_1586c6f7611b1514 = "<dev string:x112>";
  }

  return defaults;
}

function autoexec main() {
  if(level.gametypebundle.winnerscircletype != #"hash_1dc2d22a8a4f0439") {
    return;
  }

  if(!isDefined(level.winners_circle)) {
    level.winners_circle = spawnStruct();
  }

  level.winners_circle.init = &function_4df2b7e1e0695dfc;
  level.winners_circle.hint = &function_ab03adf6704a6f36;
  level.winners_circle.start = &function_675434b15bc8ac1e;
  level.winners_circle.end = &end;
  utility::flag_set("winners_circle_initialized");
  callback::add(#"player_death", &on_player_death);

  if(level.gamemodebundle.var_2fc669d4ccb1f63e) {
    callback::add(#"elimination_assist", &function_5d5e02ddb6ec042f);
  }

  while(!game["flags"]) {
    waitframe();
  }

  flags::gameflaginit("winners_circle_finalized", 0);
  utility::registersharedfunc(#"winners_circle", #"hash_4f3082ac2c8b6511", &function_1f47b22a06c332a4);

  setdevdvarifuninitialized(@ "hash_22600991c9c4fc67", "<dev string:x12c>");
  setdevdvarifuninitialized(@ "hash_2c75b9010a7c03ff", 0);
  level thread function_959d9c3596c5dc5f();
}

function private function_1f47b22a06c332a4() {
  level flags::gameflagset("winners_circle_finalized");
}

function function_ab03adf6704a6f36(durationms) {
  if(!isDefined(level.gametypebundle.winnerscircle) || level.gametypebundle.winnerscircle == % "") {
    return;
  }

  var_88baeaacdffced82 = getscriptbundle(level.gametypebundle.winnerscircle);

  if(!isDefined(var_88baeaacdffced82)) {
    return;
  }

  function_1d2cf869357d3083(var_88baeaacdffced82, durationms);
}

function private function_1d2cf869357d3083(var_88baeaacdffced82, durationms = 30000) {
  foreach(sceneref in [var_88baeaacdffced82.scene, var_88baeaacdffced82.sceneduo, var_88baeaacdffced82.scenequad]) {
    if(!sceneref) {
      continue;
    }

    var_5e95270ddb0e037 = {
      #script_scenescriptbundle: sceneref
    };
    var_5e95270ddb0e037 scene::function_c411ae921fa2bd3c(0, durationms);
  }
}

function function_9f055e496c344f9b(winner) {
  if(isDefined(level.topplayers) && level.topplayers.size > 0) {
    return true;
  }

  bundle = getscriptbundle(level.gametypebundle.winnerscircle);

  if(bundle.var_e59b95412f4b8179 == #"hash_6e0370101af249d4") {
    assert(level.teambased, "<dev string:x12d>" + "<dev string:x13d>");

    if(isDefined(winner) && winner != "tie") {
      if(!teams::function_b00ab7e503f33379(winner, "players")) {
        return false;
      }

      winningteamplayers = teams::getteamdata(winner, "players");

      if(isDefined(winningteamplayers)) {
        level.topplayers = arraysort(winningteamplayers, undefined, &compare_player_score);
      }
    } else {
      alliesscore = getteamscore("allies");
      axisscore = getteamscore("axis");

      if(alliesscore == axisscore) {
        level.topplayers = arraysort(level.players, undefined, &compare_player_score);
      } else {
        winningteam = alliesscore >= axisscore ? "allies" : "axis";
        winningteamplayers = teams::getteamdata(winningteam, "players");

        if(isDefined(winningteamplayers)) {
          level.topplayers = arraysort(winningteamplayers, undefined, &compare_player_score);
        }
      }
    }
  } else if(bundle.var_e59b95412f4b8179 == #"top_scores" || bundle.var_e59b95412f4b8179 == #"hash_b31d55c4471230b4") {
    level.topplayers = level.placement["all"];
  }

  return true;
}

function function_ede1c1983085636c() {
  if(self.connectedpostgame) {
    return true;
  }

  if(!isDefined(self.timeplayed) || self.timeplayed["total"] < 1 || self.pers["participation"] < 1) {
    return true;
  }

  if(!self.pers["hasDoneAnyCombat"]) {
    return true;
  }

  return !isDefined(level.placement);
}

function private function_4df2b7e1e0695dfc(winner) {
  var_f0c6d219504400b2 = getdvarint(@ "hash_a86ae0a461e6f355") || level.var_93ad4d46e1702943;

  if(!!var_f0c6d219504400b2) {
    println("<dev string:x12d>" + "<dev string:x17d>" + "<dev string:x199>");
    return false;
  }

  mapinfo = getactivemapinfobundle();

  if(!!mapinfo.var_f0c6d219504400b2) {
    println("<dev string:x12d>" + "<dev string:x17d>" + "<dev string:x1e3>" + mapinfo.mapname);
    return false;
  }

  if(!(isDefined(level.gametypebundle.winnerscircle) && level.gametypebundle.winnerscircle != % "")) {
    println("<dev string:x12d>" + "<dev string:x17d>" + "<dev string:x212>");
    return false;
  }

  var_88baeaacdffced82 = getscriptbundle(level.gametypebundle.winnerscircle);

  if(!isDefined(var_88baeaacdffced82)) {
    println("<dev string:x12d>" + "<dev string:x17d>" + "<dev string:x23a>" + getxhashsourcename(level.gametypebundle.winnerscircle) + "<dev string:x260>");
    return false;
  }

  if(!(var_88baeaacdffced82.var_4311c295be6fc160 > 0)) {
    println("<dev string:x12d>" + "<dev string:x17d>" + "<dev string:x26c>");
    return false;
  }

  if(!function_9f055e496c344f9b(winner)) {
    return false;
  }

  if(!(isDefined(level.topplayers) && level.topplayers.size > 0)) {
    println("<dev string:x12d>" + "<dev string:x17d>" + "<dev string:x2a5>");
    return false;
  }

  if(!!level.nukeinfo.detonated) {
    println("<dev string:x12d>" + "<dev string:x17d>" + "<dev string:x2b7>");
    return false;
  }

  if(isDefined(var_88baeaacdffced82.postfxbundle)) {
    pbgpostfxbundlestart(#"all", var_88baeaacdffced82.postfxbundle);
  }

  function_1d2cf869357d3083(var_88baeaacdffced82);
  level.mvparray = [];
  return true;
}

function function_675434b15bc8ac1e(winner) {
  var_88baeaacdffced82 = getscriptbundle(level.gametypebundle.winnerscircle);
  level notify(#"hash_f0290833d43669e3");

  if(!isDefined(winner)) {
    winner = self;
  }

  level.winners_circle.running = 1;
  level callback::callback(#"hash_b233ef33659b25b5");
  cleanupequipment();
  cleanupgamemodes();

  foreach(player in level.players) {
    if(!isDefined(player)) {
      continue;
    }

    player playerlogic::respawn_asspectator((0, 0, 0), (0, 0, 0));
    player gamelogic_mp::freezeplayerforroundend();
    player player_utility::function_dbe5a52a6654a982();
    player player_utility::function_9d378d725bb4831e("broshot::startBroshot()");
    player playlocalsound("uin_winnerscircle_enter");

    if(isDefined(var_88baeaacdffced82.var_49bdf28ee8e84e1d)) {
      player setsoundsubmix(var_88baeaacdffced82.var_49bdf28ee8e84e1d, 0.5);
    }

    player function_46adb77d568554c4(1);
  }

  removeallcorpses();
  var_67acf27ef25fbd91 = int(min(var_88baeaacdffced82.var_4311c295be6fc160, level.topplayers.size));

  for(i = 0; i < var_88baeaacdffced82.var_4311c295be6fc160; i++) {
    podiumplayer = undefined;

    if(i < var_67acf27ef25fbd91) {
      podiumplayer = level.topplayers[i];
    }

    if(!isDefined(podiumplayer)) {
      break;
    }

    if(!isDefined(podiumplayer.loadoutarchetype)) {
      continue;
    }

    level.mvparray[i] = podiumplayer function_a22ba6123487778d();
    podiumplayer.var_ac59c6f71b1d8c9b = 1;
    waitframe();
  }

  function_1a43185581591f90();
  var_d3dda4e17fb2c0d9 = {
    #script_scenescriptbundle: function_998d5168ffe921e(var_88baeaacdffced82)
  };
  level.winners_circle.var_880618a360818ee4 = var_d3dda4e17fb2c0d9 scene::function_c411ae921fa2bd3c(0, 30000);

  forceplayercount = getdvarint(@ "hash_5b6dd91b900da0fb", 0);

  if(forceplayercount > 0) {
    for(i = 1; i < max(var_88baeaacdffced82.var_4311c295be6fc160, forceplayercount); i++) {
      if(forceplayercount < i + 1) {
        level.mvparray[i] = undefined;
        continue;
      }

      if(!isDefined(level.mvparray[i])) {
        level.mvparray[i] = structcopy(level.mvparray[i - 1]);
      }
    }
  }

  foreach(player in level.players) {
    player setsolid(0);
    player dontinterpolate();

    if(isbot(player) || isai(player)) {
      continue;
    }

    player visionsetnakedforplayer("", 0);
  }

  var_f92de685c168bad2 = utility::callsharedfunc(#"seasonalevents", #"hash_b798047a7a76866f");

  if(isDefined(var_f92de685c168bad2)) {
    setsuncolorandintensity(0);
    player_utility::_visionsetnaked("mp_t10_winners_circle", 0);
  }

  assert(!final_killcam::anyplayersinkillcam());
  assert(!level.showingfinalkillcam);
  level thread onplayerconnect();

  if(level.winners_circle.var_880618a360818ee4 >= 0) {
    for(var_c2efac89ff202ed6 = 0; var_c2efac89ff202ed6 < 20; var_c2efac89ff202ed6++) {
      if(function_d56db8b35cc9ce12(level.winners_circle.var_880618a360818ee4)) {
        break;
      }

      wait 0.1;
    }
  }

  var_e928656a8951fae4 = getdvarfloat(@ "hash_1ffdc4808a287434", 5);
  var_c2e33419f64fbf0a = var_88baeaacdffced82.var_57749f252e323540;

  if(var_e928656a8951fae4 >= 8) {
    setomnvar("ui_winners_circle_play_emote", 0);
    thread playscene(["intro_walk_in", "idle", "outro"], 1, 1);
    wait var_c2e33419f64fbf0a;
    setomnvar("ui_winners_circle_play_emote", 1);
  } else {
    setomnvar("ui_winners_circle_play_emote", 0);
    thread playscene(["intro_walk_in", "idle"], 1, 0);
    var_b3ee9280dc1bdedc = function_8e2674f1644a7a0e(0);
    var_1bbd2f6f60347dd9 = var_b3ee9280dc1bdedc + var_e928656a8951fae4;
    wait var_c2e33419f64fbf0a;
    setomnvar("ui_winners_circle_play_emote", 1);
    wait var_1bbd2f6f60347dd9 - var_c2e33419f64fbf0a;
    function_88d8680887e23b1f();
    thread playscene(["outro"], 0, 1);
  }

  level.var_71564d60f33197a2 = 0;
}

function function_a22ba6123487778d() {
  podiumplayer = self;

  if(!isDefined(podiumplayer.operatorcustomization)) {
    podiumplayer operator::createoperatorcustomization();
  }

  arrayentry = spawnStruct();
  arrayentry.operatorref = podiumplayer.operatorcustomization.operatorref;
  arrayentry.skinref = podiumplayer.operatorcustomization.skinref;
  arrayentry.weaponname = getdisplayweapon(podiumplayer);
  arrayentry.xuid = podiumplayer getxuid();
  arrayentry.clientnum = podiumplayer getplayerclientnum();
  return arrayentry;
}

function function_33328428535ade85() {
  wait 0.5;

  foreach(player in level.players) {
    game_utility::fadetoblackforplayer(player, 0, 0, 1);
  }
}

function private function_1a43185581591f90() {
  level.winners_circle.props = [];
  level callback::callback(#"hash_decee88ed210f52c", {});
  function_8f3febc2684a6f0d();
}

function private function_c00845a01fbb1714() {
  foreach(entry in level.winners_circle.props) {
    entry.propent delete();
  }

  level.winners_circle.props = [];
}

function function_cc56989917277586(dvar, model, position, angles, scale) {
  anchorent = utility::getStruct("camera_winners_circle_sat");

  if(getdvarint(dvar, 0) == 1) {
    if(anchorent) {
      entry = {
        #scale: scale, #angles: anchorent.angles + angles, #position: anchorent.origin + position, #model: model
      };

      if(!isDefined(level.winners_circle.props)) {
        level.winners_circle.props = [];
      }

      level.winners_circle.props[level.winners_circle.props.size] = entry;
      return;
    }

    entry = {
      #scale: scale, #angles: angles, #position: position, #model: model
    };

    if(!isDefined(level.winners_circle.props)) {
      level.winners_circle.props = [];
    }

    level.winners_circle.props[level.winners_circle.props.size] = entry;
  }
}

function private function_8f3febc2684a6f0d() {
  foreach(entry in level.winners_circle.props) {
    propent = spawn("script_model", entry.position);

    if(entry.scale != 1) {
      propent setscale(entry.scale);
    }

    propent setModel(entry.model);
    propent.angles = entry.angles;
    entry.propent = propent;
  }
}

function private function_998d5168ffe921e(bundle) {
  if(level.mvparray.size == 2) {
    return bundle.sceneduo;
  }

  if(level.mvparray.size == 4) {
    return bundle.scenequad;
  }

  return bundle.scene;
}

function playscene(shotnames, var_db6ea464dffd7667, var_9ca876016eb9ac82) {
  var_f92de685c168bad2 = utility::callsharedfunc(#"seasonalevents", #"hash_b798047a7a76866f");
  var_b2ca89ebb838e17f = var_f92de685c168bad2.var_ff51f55329817601 ?? {};
  sceneroot = structcopy(var_b2ca89ebb838e17f, 1);
  level.winners_circle.sceneroot = sceneroot;

  if(isDefined(sceneroot)) {
    var_81a3796e444a157a = var_f92de685c168bad2.bundledata.var_81a3796e444a157a;

    if(isDefined(var_81a3796e444a157a)) {
      sceneroot.script_scenescriptbundle = function_998d5168ffe921e(getscriptbundle(var_81a3796e444a157a.winnerscircle));
    } else {
      sceneroot.script_scenescriptbundle = function_998d5168ffe921e(getscriptbundle(level.gametypebundle.winnerscircle));
    }

    function_dcb7869500d17fd9();

    if(var_db6ea464dffd7667) {
      scenecharacters = sceneroot scene::function_48ea223b2dfda0();

      foreach(index, entry in level.mvparray) {
        entry.characterindex = scenecharacters[index].characterindex;
      }

      scene::function_e96a757b2bdad619(-1, level.mvparray);
      function_d3ec1a849e5412aa();
      thread function_33328428535ade85();
    }

    sceneroot scene::play(undefined, shotnames, sceneroot.script_scenescriptbundle);
  }

  if(var_9ca876016eb9ac82) {
    level callback::callback(#"hash_1beecfc58b54378c");
    level flags::gameflagset("winners_circle_finalized");
    level notify(#"hash_78752ba37f3bd8f6");
  }
}

function function_8e2674f1644a7a0e(shotindex) {
  return level.winners_circle.sceneroot scene::function_b3c7b792a7a154fa(shotindex);
}

function function_88d8680887e23b1f() {
  level.winners_circle.sceneroot scene::stop();
}

function cleanupequipment() {
  self notify(#"bro_shot_start");
  weapons::deleteallgrenades();
  dropped_weapons = getweaponarray();

  if(isDefined(dropped_weapons)) {
    foreach(droppeditem in dropped_weapons) {
      droppeditem delete();
    }
  }
}

function cleanupgamemodes() {
  if(isDefined(level.teamflags)) {
    if(isDefined(level.teamflags[game["attackers"]]) && isDefined(level.teamflags[game["attackers"]].visuals)) {
      for(index = 0; index < level.teamflags[game["attackers"]].visuals.size; index++) {
        level.teamflags[game["attackers"]].visuals[index] hide();
      }
    }

    if(isDefined(level.teamflags[game["defenders"]]) && isDefined(level.teamflags[game["defenders"]].visuals)) {
      for(index = 0; index < level.teamflags[game["defenders"]].visuals.size; index++) {
        level.teamflags[game["defenders"]].visuals[index] hide();
      }
    }
  }

  if((game_utility::getgametype() == "dom" || game_utility::getgametype() == "siege") && isDefined(level.objectives)) {
    foreach(flag in level.objectives) {
      if(isDefined(flag)) {
        flag.scriptable setscriptablepartstate("flag", "off");
        flag.scriptable setscriptablepartstate("pulse", "off");
      }
    }
  }

  if(game_utility::getgametype() == "grind" && isDefined(level.objectives)) {
    foreach(zone in level.objectives) {
      if(isDefined(zone) && isDefined(zone.scriptable)) {
        zone.scriptable setscriptablepartstate("flag", "off");
        zone.scriptable setscriptablepartstate("pulse", "off");
      }
    }
  }

  if((game_utility::getgametype() == "sr" || game_utility::getgametype() == "dd" | game_utility::getgametype() == "sd") && isDefined(level.objectives)) {
    foreach(bombzone in level.objectives) {
      if(isDefined(bombzone) && isDefined(bombzone.visuals)) {
        for(i = 0; i < bombzone.visuals.size; i++) {
          if(isDefined(bombzone.visuals[i])) {
            bombzone.visuals[i] hide();
          }
        }
      }
    }
  }

  if(game_utility::getgametype() == "front" && isDefined(level.zones)) {
    foreach(zone in level.zones) {
      if(isDefined(zone) && isDefined(zone.visuals)) {
        for(i = 0; i < zone.visuals.size; i++) {
          zone.visuals[i] hide();
        }
      }
    }
  }

  if(level.dogtagsenabled) {
    if(isDefined(level.dogtags)) {
      foreach(tag in level.dogtags) {
        if(isDefined(tag) && isDefined(tag.visuals)) {
          for(i = 0; i < tag.visuals.size; i++) {
            tag.visuals[i] hide();
          }
        }
      }
    }
  }

  if(isDefined(level.balls)) {
    foreach(ball in level.balls) {
      ball.visuals[0] setscriptablepartstate("uplink_drone_hide", "hide", 0);
    }
  }

  if((game_utility::getgametype() == "koth" || game_utility::getgametype() == "grnd") && isDefined(level.zones)) {
    foreach(zone in level.zones) {
      if(isDefined(zone) && isDefined(zone.useobj) && isDefined(zone.useobj.chevrons)) {
        foreach(chevron in zone.useobj.chevrons) {
          for(i = 0; i < chevron.numchevrons; i++) {
            chevron setscriptablepartstate("chevron_" + i + (level.gametypebundle.var_45b9f58d54501ba6 ?? ""), "off");
          }
        }
      }
    }
  }
}

function function_43fef757978b336b(weaponobj) {
  if(!isDefined(weaponobj)) {
    return false;
  }

  iskillstreakweaponfunc = level.sharedfuncs[#"killstreak"][#"iskillstreakweapon"];

  if(isDefined(iskillstreakweaponfunc) && self[[iskillstreakweaponfunc]](weaponobj.basename)) {
    return false;
  }

  weaponroot = weapon::function_170e300815e9c1a2(weaponobj);
  weaponclassdata = weapon::function_c37ac3c4f987e506(weaponroot, #"classdata");

  if(isDefined(weaponclassdata)) {
    var_4d50050f7db5d2 = getscriptbundlefieldvalue(hashcat(%"hash_231e89190f5116c0", weaponclassdata), #"hash_6e2a2b96411583cf");

    if(!var_4d50050f7db5d2) {
      return false;
    }
  }

  isbulletweaponfunc = level.sharedfuncs[#"weapons"][#"isbulletweapon"];

  if(isDefined(isbulletweaponfunc)) {
    isbulletweapon = self[[isbulletweaponfunc]](weaponobj);

    if(!isbulletweapon) {
      return false;
    }
  }

  return true;
}

function on_player_death(params) {
  function_54746be585bd6d4e(params.attacker, params.objweapon);
}

function function_5d5e02ddb6ec042f(params) {
  function_54746be585bd6d4e(self, params.attackerweaponobj);
}

function private function_54746be585bd6d4e(attacker, uniqueweapon) {
  if(!isDefined(uniqueweapon)) {
    return;
  }

  if(level.var_7da35fa2727d3296[uniqueweapon.basenamehash]) {
    return;
  }

  var_d1251b9f4f46a29f = function_cd1055ce34a1d236(uniqueweapon, #"hash_2b002ac215fde3bb");

  if(attacker.var_c39cf144494d7cb[var_d1251b9f4f46a29f] || function_43fef757978b336b(uniqueweapon)) {
    if(!isDefined(attacker.var_c39cf144494d7cb[var_d1251b9f4f46a29f])) {
      attacker.var_c39cf144494d7cb[var_d1251b9f4f46a29f] = {
        #elims: 0, #weaponobj: uniqueweapon
      };
    }

    attacker.var_c39cf144494d7cb[var_d1251b9f4f46a29f].elims++;
    return;
  }

  level.var_7da35fa2727d3296[uniqueweapon.basenamehash] = 1;
}

function private function_51f2f64aadfa31cc() {
  gamemodebundle = getgamemodescriptbundle();

  if(isDefined(gamemodebundle) && isDefined(gamemodebundle.weaponlist)) {
    weaponlistbundle = getscriptbundle(gamemodebundle.weaponlist);
    return weapon::weaponassetnamemap(weaponlistbundle.defaultprimaryweapon);
  }

  return "none";
}

function getdisplayweapon(player) {
  displayweapon = weapon_utility::function_d2c8356dc369d9ce(function_51f2f64aadfa31cc());
  var_da7a918c80481cb0 = 0;

  if(!isDefined(player.var_c39cf144494d7cb)) {
    player.var_c39cf144494d7cb = [];
  }

  foreach(weapondata in player.var_c39cf144494d7cb) {
    if(!isDefined(weapondata.elims)) {
      continue;
    }

    if(!isDefined(displayweapon) || weapondata.elims > var_da7a918c80481cb0) {
      displayweapon = weapondata.weaponobj;
      var_da7a918c80481cb0 = weapondata.elims;
    }
  }

  return displayweapon;
}

function end() {
  var_88baeaacdffced82 = getscriptbundle(level.gametypebundle.winnerscircle);
  level.winners_circle.running = undefined;
  level.winners_circle.sceneroot scene::cleanup(1);

  if(isDefined(var_88baeaacdffced82.postfxbundle)) {
    pbgpostfxbundleend(#"all", var_88baeaacdffced82.postfxbundle);
  }

  foreach(player in level.players) {
    player function_46adb77d568554c4(0);
  }

  function_c00845a01fbb1714();

  if(getdvarint(@ "hash_d2b1ee37dc8b03d1", 0) == 0 && level.var_6ee986c6c0f5d22c) {
    cament = spawn("script_model", function_7faf58aa7593224b().origin);
    cament setModel("tag_origin");
    cament.angles = function_7faf58aa7593224b().angles;

    foreach(player in level.players) {
      player cameralinkTo(cament, "tag_origin");
    }
  }

  self notify(#"hash_ccfb2d6fe050a7d");
}

function compare_player_score(left, right) {
  return left.score >= right.score;
}

function onplayerconnect() {
  self endon(#"hash_ccfb2d6fe050a7d");

  for(;;) {
    level waittill(#"connected", player);

    if(!isai(player)) {
      thread startlatejoinpodium(player);
    }
  }
}

function startlatejoinpodium(player) {
  player endon(#"disconnect");
  wait 0.25;
  assert(!final_killcam::anyplayersinkillcam());
  assert(!level.showingfinalkillcam);
  clientindex = player getentitynumber();
  scene::function_e96a757b2bdad619(clientindex, level.mvparray);
}

function function_d3ec1a849e5412aa() {
  topplayers = level.topplayers;
  var_c1a29f3b4d79f4f3 = getscriptbundle(level.gametypebundle.winnerscircle).var_4311c295be6fc160;

  for(i = 0; i < var_c1a29f3b4d79f4f3; i++) {
    if(!isDefined(topplayers[i]) || isbot(topplayers[i]) || !arraycontains(level.players, topplayers[i])) {
      continue;
    }

    topplayers[i] thread function_fbd68bef9d885c24(i);
  }

  function_b41935d434bf0228();
}

function function_fbd68bef9d885c24(podiumplayerindex) {
  self endon(#"hash_ccfb2d6fe050a7d");

  while(true) {
    self waittill(#"luinotifyserver", message, slotindex);

    if(message == "try_emote3p") {
      emoteref = emote::function_d97161a916a220af(slotindex);
      emoteindex = emote::function_205b1d52b38d3b0e(emoteref);
      thread emote::function_e517ecb74bbd6b77(level.players, podiumplayerindex, emoteindex);
      waitframe();
    }
  }
}

function function_46adb77d568554c4(toggle) {
  if(getdvarint(@ "hash_a61ef81e13915aa9", 0) != 0) {
    return;
  }

  player = self;
  var_88baeaacdffced82 = getscriptbundle(level.gametypebundle.winnerscircle);
  hwconfig = player isconsoleplayer() ? var_88baeaacdffced82.var_52667d502c288f98 : var_88baeaacdffced82.var_2b23c19a8882cad4;

  if(!isDefined(hwconfig)) {
    return;
  }

  if(toggle) {
    player function_a565dafac620d68e(hwconfig);
    return;
  }

  player function_72cf2eee8e035013(hwconfig);
}

function function_7faf58aa7593224b() {
  if(isDefined(level.var_ad7eaa4c72f38192["axis"])) {
    return level.var_ad7eaa4c72f38192["axis"];
  }

  var_f6f9df033c9e3ea5 = spawnStruct();
  var_f6f9df033c9e3ea5.origin = (0, 0, 1000);
  var_f6f9df033c9e3ea5.angles = (0, 0, 0);
  return var_f6f9df033c9e3ea5;
}

function private force_init() {
  level.var_71564d60f33197a2 = 1;
  setomnvar("<dev string:x2c7>", 1);
  setdevdvar(@ "scr_devchangetimelimit", 0);
  function_acf5911e39c5e22b();
  return function_4df2b7e1e0695dfc();
}

function function_dcb7869500d17fd9() {
  foreach(index, entry in level.mvparray) {
    skinref = getDvar(hashcat(@ "hash_c4abf422b398a1b8", index));
    weaponname = getDvar(hashcat(@ "hash_200fa138f42e6ffb", index));
    weapon = undefined;

    if(isstring(weaponname) && weaponname != "<dev string:x12c>") {
      weapon = weapon_utility::function_d2c8356dc369d9ce(weaponname);
    }

    if(isstring(skinref) && skinref.size > 0) {
      entry.skinref = getxhashasset(skinref);
      entry.operatorref = operator::function_30f20ce375c4ee40(skinref);

      foreach(player in level.players) {
        player setoperatorcustomization(entry.operatorref, entry.skinref);
      }
    }

    if(isDefined(weapon)) {
      entry.weaponname = weapon;
    }
  }
}

function function_ff279ad09f39cc3c(params) {
  if(isDefined(level.players[0])) {
    debugteamindex = level.players[0].team == "<dev string:x2df>" ? 2 : 1;
    var_3d1317b9c7bf8107 = params[0];

    if(var_3d1317b9c7bf8107 == "<dev string:x2e6>") {
      debugteamindex = debugteamindex == 2 ? 1 : 2;
    }

    setDvar(@ "hash_2c75b9010a7c03ff", debugteamindex);
  }
}

function function_cc3bb7c5db8381be(params) {
  weaponstr = params[0];
  playerstr = params[1];
  playerindex = playerstr[playerstr.size - 1];
  var_c677925944865afb = function_21338ddee5d9ff45();
  debugweaponname = undefined;

  switch (weaponstr) {
    case #"hash_719417cb1de832b6":
      debugweaponname = var_c677925944865afb.var_c98488794950b723;
      break;
    case #"hash_ba39cac9c099d4f1":
      debugweaponname = var_c677925944865afb.var_c53bcce5f2b1644;
      break;
    case #"hash_23209741b93850b5":
      debugweaponname = var_c677925944865afb.var_4d366ec7b98f8bfe;
      break;
    case #"hash_8cdaf2e4ecfe5b51":
      debugweaponname = var_c677925944865afb.var_e75dd824538a5b1a;
      break;
    default:
      debugweaponname = function_51f2f64aadfa31cc();
      break;
  }

  if(isDefined(debugweaponname)) {
    dvarhash = hashcat(@ "hash_200fa138f42e6ffb", playerindex);
    setDvar(dvarhash, debugweaponname);
  }
}

function function_1fccafd19593b50a(params) {
  genderstr = params[0];
  playerstr = params[1];
  playerindex = playerstr[playerstr.size - 1];
  var_c677925944865afb = function_21338ddee5d9ff45();
  var_aeb6ace577295169 = genderstr == "<dev string:x30c>" ? var_c677925944865afb.var_dac25cb7956cdef7 : var_c677925944865afb.var_1586c6f7611b1514;

  if(isDefined(var_aeb6ace577295169)) {
    dvarhash = hashcat(@ "hash_c4abf422b398a1b8", playerindex);
    setDvar(dvarhash, var_aeb6ace577295169);
  }
}

function function_675e9b1ade30f0fc(params) {
  self notify(#"hash_6c90ae7404876bb1");
  self endon(#"hash_6c90ae7404876bb1");
  playerstr = params[0];
  playerindex = int(playerstr[playerstr.size - 1]);

  while(true) {
    characterent = level.client_characters[playerindex];

    if(isDefined(characterent)) {
      setDvar(@ "hash_305a7db16a11dd02", characterent getentitynumber());
      break;
    }

    waitframe();
  }
}

function function_7f9220b51357e847() {
  for(i = 0; i < 4; i++) {
    setDvar(hashcat(@ "hash_200fa138f42e6ffb", i), "<dev string:x12c>");
    setDvar(hashcat(@ "hash_c4abf422b398a1b8", i), "<dev string:x12c>");
  }

  setDvar(@ "hash_5b6dd91b900da0fb", 0);
  setDvar(@ "hash_dcb59bce5f45ed92", 0);
  setDvar(@ "hash_305a7db16a11dd02", -1);
}

function function_a1bbbef823c2e5df() {
  var_88baeaacdffced82 = getscriptbundle(level.gametypebundle.winnerscircle);

  if(isDefined(var_88baeaacdffced82) && isDefined(var_88baeaacdffced82.var_4311c295be6fc160)) {
    setDvar(@ "hash_5b6dd91b900da0fb", var_88baeaacdffced82.var_4311c295be6fc160);
  }
}

function function_b41935d434bf0228() {
  if(!isDefined(level.gamemodebundle.emote_list)) {
    return;
  }

  var_897a73128ee1f2ee = getscriptbundle(level.gamemodebundle.emote_list);
  var_f5ccc84c495d0e43 = getdvarint(@ "hash_dcb59bce5f45ed92", 0);

  if(isDefined(var_897a73128ee1f2ee.var_414c5ef2f3fb4926)) {
    foreach(playerindex, entry in level.mvparray) {
      var_d36a328cb2ba61c8 = getDvar(hashcat(@ "hash_8d0e2fc834e9f41", playerindex));

      if(isDefined(var_d36a328cb2ba61c8) && var_d36a328cb2ba61c8.size > 0) {
        var_59d24730c2e1b92d = emote::function_205b1d52b38d3b0e(var_d36a328cb2ba61c8);
        thread emote::function_e517ecb74bbd6b77(level.players, playerindex, var_59d24730c2e1b92d);
        continue;
      }

      if(var_f5ccc84c495d0e43) {
        validemote = 0;
        var_ac2f0100c6b74a69 = -1;

        while(!validemote) {
          var_ac2f0100c6b74a69 = randomintrange(0, var_897a73128ee1f2ee.var_414c5ef2f3fb4926.size);
          validemote = emote::function_8aae11cc20c2103f(var_ac2f0100c6b74a69);
        }

        thread emote::function_e517ecb74bbd6b77(level.players, playerindex, var_ac2f0100c6b74a69);
      }
    }
  }
}

function function_3de1190270cab1b6() {
  devgui::function_9082edeb5db93280("<dev string:x311>");
  devgui::function_cd4e263c1f3018ae("<dev string:x32b>", "<dev string:x332>", &function_ff279ad09f39cc3c);
  devgui::function_cd4e263c1f3018ae("<dev string:x34e>", "<dev string:x356>", &function_ff279ad09f39cc3c);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x373>", "<dev string:x385>", &function_a1bbbef823c2e5df);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x3a6>", "<dev string:x3b2>", &function_7f9220b51357e847);
  devgui::function_eaac4ba4b3caf621("<dev string:x3cd>", @ "hash_dcb59bce5f45ed92");
  devgui::function_77df7fe7dd273e10();

  for(i = 0; i < 4; i++) {
    devgui::function_9082edeb5db93280("<dev string:x3db>" + i + 1 + "<dev string:x405>");
    devgui::function_cd4e263c1f3018ae("<dev string:x407>", "<dev string:x413>" + i, &function_cc3bb7c5db8381be);
    devgui::function_cd4e263c1f3018ae("<dev string:x43c>", "<dev string:x449>" + i, &function_cc3bb7c5db8381be);
    devgui::function_cd4e263c1f3018ae("<dev string:x473>", "<dev string:x482>" + i, &function_cc3bb7c5db8381be);
    devgui::function_cd4e263c1f3018ae("<dev string:x4ae>", "<dev string:x4bc>" + i, &function_cc3bb7c5db8381be);
    devgui::function_cd4e263c1f3018ae("<dev string:x4e7>", "<dev string:x4f2>" + i, &function_1fccafd19593b50a);
    devgui::function_cd4e263c1f3018ae("<dev string:x51a>", "<dev string:x527>" + i, &function_1fccafd19593b50a);
    devgui::function_cd4e263c1f3018ae("<dev string:x551>", "<dev string:x55d>" + i, &function_675e9b1ade30f0fc);
    devgui::function_77df7fe7dd273e10();
  }
}

function function_acf5911e39c5e22b() {
  if(level.teambased) {
    winningteam = level.winners_circle.debug_winner;

    if(teams::getteamdata(winningteam, "<dev string:x57f>") > 0) {
      level.topplayers = arraysort(teams::getteamdata(winningteam, "<dev string:x589>"), undefined, &compare_player_score);
    } else {
      level.topplayers = [];
      level.topplayers[0] = level.players[0];
    }

    return;
  }

  level.topplayers = arraysort(level.players, undefined, &compare_player_score);
}

function function_959d9c3596c5dc5f() {
  function_3de1190270cab1b6();

  while(true) {
    if(getDvar(@ "hash_22600991c9c4fc67", "<dev string:x12c>") != "<dev string:x12c>") {
      iprintlnbold("<dev string:x591>");
      setdevdvar(@ "hash_22600991c9c4fc67", "<dev string:x12c>");
      level.doing_winners_circle = scene::init();

      if(level.doing_winners_circle) {
        setomnvarforallclients("<dev string:x5a3>", 6);
        wait 0.1;
        function_675434b15bc8ac1e();
      }
    }

    var_532eb6cad0468859 = getdvarint(@ "hash_2c75b9010a7c03ff");

    if(var_532eb6cad0468859) {
      iprintlnbold("<dev string:x5b3>");
      setdevdvar(@ "hash_2c75b9010a7c03ff", 0);
      setomnvar("<dev string:x5c0>", var_532eb6cad0468859);
      level.winners_circle.debug_winner = var_532eb6cad0468859 == 2 ? "<dev string:x2df>" : "<dev string:x5e0>";
      setomnvar("<dev string:x5e5>", teams::getteamindex(level.winners_circle.debug_winner));
      setomnvarforallclients("<dev string:x5f5>", 1);

      foreach(player in level.players) {
        if(player.team == level.winners_circle.debug_winner) {
          player setclientomnvar("<dev string:x5ff>", game["<dev string:x612>"]["<dev string:x61c>"]);
          continue;
        }

        player setclientomnvar("<dev string:x5ff>", game["<dev string:x612>"]["<dev string:x624>"]);
      }

      level.doing_winners_circle = force_init();

      if(level.doing_winners_circle) {
        setomnvarforallclients("<dev string:x5a3>", 0);
        waitframe();
        setomnvarforallclients("<dev string:x5a3>", 6);
        wait 0.1;
        function_675434b15bc8ac1e();
      }
    }

    wait 0.05;
  }
}

# /