/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_45dbfb1869cdd1bd.gsc
**********************************************/

#using script_194f8050b4a6d3a1;
#using script_353e34c229ca1589;
#using script_3c8ea7f78632414c;
#using script_4f9ce8d249a99f4a;
#using scripts\common\callbacks;
#using scripts\common\objective_marker_bundle_helper;
#using scripts\common\scriptable;
#using scripts\common\utility;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\outofbounds;

#namespace collectibles;

function initialize() {
  if(function_adb5f5e20d3238a7()) {
    return;
  }

  level.collectiblesettings = game_utility_mp::function_4b7180ed8c2e9742(#"hash_28398ed5b5a5af54");

  if(!level.collectiblesettings) {
    logstring("<dev string:x24>");

    return;
  }

  foreach(player in level.players) {
    player thread function_490f3f817e8891e7();
  }

  if(isDefined(level.collectiblesettings.var_2fd5c58d0c9eb6e)) {
    level.collectiblesettings.var_a2252c4dc1aa3d27 = loadfxasset(level.collectiblesettings.var_2fd5c58d0c9eb6e);
  }

  level.var_1634177e45fe2892 = level.collectiblesettings.var_1634177e45fe2892;
  level.var_30bdacd8f962e346 = [];

  foreach(entry in level.var_1634177e45fe2892) {
    entry.var_a1746cf973e38f8d = getscriptbundle(entry.var_eadfa4440c95c491);
    assert(isDefined(entry.var_a1746cf973e38f8d), "<dev string:x63>");
    level.var_30bdacd8f962e346[level.var_30bdacd8f962e346.size] = entry;
  }

  level.var_2df58d5d9e559c3a = 1;
  level.var_fe50ea87c330865e = level.collectiblesettings.var_89590c3749323ab6;
  level.var_1153ec45b21a7bf5 = level.collectiblesettings.var_606422063791a49;
  initializematchrules();
  callback::add(#"player_death", &function_87d365e5122dd322);
  callback::add(#"player_disconnect", &on_player_disconnect);
  callback::add(#"player_spawned", &on_player_spawned);
  callback::add(#"hash_1384af1e0796f01c", &function_87d365e5122dd322);
  scriptable::scriptable_addautousecallback(&function_134fa03e177911ad);

  thread function_e380a8b0f7c840f7();
}

function private function_e380a8b0f7c840f7() {
  setdevdvar(@ "hash_a36d68ee99ba8cf1", 0);

  while(true) {
    dropamount = getdvarint(@ "hash_a36d68ee99ba8cf1", 0);

    if(dropamount > 0) {
      setdevdvar(@ "hash_a36d68ee99ba8cf1", dropamount);
      level.var_a357393ed9ac1d2e = 1;
      level.var_275123773408c917 = dropamount;
    }

    waitframe();
  }
}

function private initializematchrules() {
  level.var_e7cd2941049099ff = getmatchrulesdata("collectibleData", "maximumCollectibleAmount");
  level.var_a357393ed9ac1d2e = getmatchrulesdata("collectibleData", "collectiblePercentageDrop");
  level.var_2b573b265cd0ff16 = getmatchrulesdata("collectibleData", "maximumCollectibleDropAmount");
}

function function_f446332abac7cf0b(collectible) {
  thread function_dc097ad30f367853(collectible);
}

function function_adb5f5e20d3238a7() {
  return isDefined(level.collectiblesettings);
}

function private function_bd26c5cd75fa169e(death_data) {
  if(death_data.victim.switching_teams) {
    return false;
  }

  if(level.collectiblesettings.var_7734a6c56af4b2ae) {
    if(death_data.victim == death_data.attacker && death_data.victim.var_4960a4c369635c01 != 0) {
      return true;
    }
  }

  if(death_data.victim == death_data.attacker) {
    return false;
  }

  if(level.teambased && death_data.victim.team == death_data.attacker.team) {
    return false;
  }

  if(isDefined(death_data.attacker) && !isDefined(death_data.attacker.team) && (death_data.attacker.classname == "trigger_hurt" || death_data.attacker.classname == "worldspawn")) {
    return false;
  }

  if(teams::getteamdata(death_data.victim.team, "noRespawns")) {
    return false;
  }

  return true;
}

function private on_player_spawned(params) {
  if(isPlayer(params.player)) {
    if(!isDefined(params.player.var_4960a4c369635c01)) {
      params.player.var_4960a4c369635c01 = 0;
    }
  }
}

function function_87d365e5122dd322(death_data, var_e0c0b81b0bd2ad21) {
  if(!function_bd26c5cd75fa169e(death_data)) {
    return;
  }

  var_46063ece3767f60b = (death_data.victim.origin[0], death_data.victim.origin[1], death_data.victim.origin[2] + 32);
  var_2690a6165a27785 = death_data.victim getplayerangles(1);
  victim = death_data.victim;
  attacker = death_data.attacker;
  var_413d3e7a01d5cb63 = level.collectiblesettings.var_349c1451a75d5f41;
  var_8a412b88e6547fd6 = 1;
  var_4960a4c369635c01 = 1;

  if(var_e0c0b81b0bd2ad21 > 0 || victim.var_4960a4c369635c01 > 0) {
    if(!isDefined(var_e0c0b81b0bd2ad21) && victim.var_4960a4c369635c01 > 0) {
      var_e0c0b81b0bd2ad21 = victim.var_4960a4c369635c01;
    }

    var_40e41020c42e267a = level.var_a357393ed9ac1d2e;

    if(isDefined(level.var_d6796e1f607dbae4)) {
      var_40e41020c42e267a = level.var_d6796e1f607dbae4;
    }

    if(death_data.meansofdeath == "MOD_DISCONNECTED") {
      var_40e41020c42e267a = 1;
    }

    if(level.var_275123773408c917 > 0) {
      var_9afaa0c09341a192 = level.var_275123773408c917;
    }

    var_9afaa0c09341a192 = int(ceil(var_e0c0b81b0bd2ad21 * var_40e41020c42e267a));

    if(var_9afaa0c09341a192 > level.var_a508e8e6aba000e4) {
      var_9afaa0c09341a192 = level.var_a508e8e6aba000e4;
    } else if(var_9afaa0c09341a192 > level.var_2b573b265cd0ff16 && level.var_2b573b265cd0ff16 > 0) {
      var_9afaa0c09341a192 = level.var_2b573b265cd0ff16;
    }

    var_e0c0b81b0bd2ad21 -= var_9afaa0c09341a192;

    if(victim.var_4960a4c369635c01 > 0) {
      victim.var_4960a4c369635c01 = var_e0c0b81b0bd2ad21;
    }

    death_data.victim.var_8db82d8d6ff5722d = var_9afaa0c09341a192;
    var_9afaa0c09341a192 += level.var_2df58d5d9e559c3a;

    if(var_9afaa0c09341a192 > var_413d3e7a01d5cb63) {
      if(var_9afaa0c09341a192 % level.collectiblesettings.var_349c1451a75d5f41 != 0) {
        var_dd41251da92f86c8 = int(var_9afaa0c09341a192 % level.collectiblesettings.var_349c1451a75d5f41);
        var_9afaa0c09341a192 -= var_dd41251da92f86c8;
        var_9afaa0c09341a192 = int(var_9afaa0c09341a192);
        function_124a177b5e127263(var_46063ece3767f60b, var_2690a6165a27785, victim, attacker, var_dd41251da92f86c8);
      }

      var_4960a4c369635c01 = int(var_9afaa0c09341a192 / level.collectiblesettings.var_349c1451a75d5f41);
      var_8a412b88e6547fd6 = level.collectiblesettings.var_349c1451a75d5f41;
    } else {
      var_8a412b88e6547fd6 = var_9afaa0c09341a192;
      var_4960a4c369635c01 = level.var_2df58d5d9e559c3a;
    }
  }

  for(var_a3cdcf146d1a16f = var_8a412b88e6547fd6; var_a3cdcf146d1a16f > 0; var_a3cdcf146d1a16f--) {
    function_124a177b5e127263(var_46063ece3767f60b, var_2690a6165a27785, victim, attacker, var_4960a4c369635c01);
  }

  return var_e0c0b81b0bd2ad21;
}

function private function_124a177b5e127263(var_46063ece3767f60b, var_2690a6165a27785, victim, attacker, var_f55202e58c76bbda, var_420b8740fe343c79) {
  collectible = {
    #var_4960a4c369635c01: var_f55202e58c76bbda
  };
  start_position = var_46063ece3767f60b;
  angles = var_2690a6165a27785;

  if((isDefined(level.callbacks[#"hash_fa13fb8d394a27"]) || isDefined(level.callbacks[#"hash_fa13fb8d394a27"])) && isDefined(victim)) {
    var_f39570e9110f62e7 = level callback::response(7, #"hash_fa13fb8d394a27", {
      #angles: angles, #start_position: start_position, #player: victim
    });
    start_position = var_f39570e9110f62e7.start_position;
    end_position = var_f39570e9110f62e7.end_position;
    angles = var_f39570e9110f62e7.angles;
  } else {
    randomangle = (0, randomfloat(360), 0);
    randomdir = anglesToForward(randomangle);
    randomdst = randomfloatrange(30, 50);
    goal_position = start_position + randomdst * randomdir;
    start_position = playerphysicstrace(start_position, goal_position);
    end_position = utility::drop_to_ground(start_position, 0);
  }

  var_77dcf432047cb49c = [#"teamselect", victim.team == "axis" ? 1 : 2];
  var_cd31d813334dddfe = calcscriptablepayloadgravityarc(start_position, end_position);
  collectible.scriptable = spawnscriptable(level.collectiblesettings.scriptable, start_position, angles, undefined, var_77dcf432047cb49c, var_cd31d813334dddfe);
  collectible.scriptable.collectible = collectible;
  collectible.owner = victim;
  collectible.attacker = attacker;
  collectible.index = gettime();
  collectible.origin = start_position;
  collectible.curorigin = collectible.origin;
  collectible.interactteam = "any";

  if(victim.team == "allies") {
    bundle_name = level.collectiblesettings.var_8c1abf98beaf2aad;

    if(isDefined(bundle_name)) {
      collectible.objective_id = objective_marker_bundle_helper::function_d98e9d627f2d8c28(bundle_name, 1);
    }
  } else {
    bundle_name = level.collectiblesettings.var_2f30eb95350df910;

    if(isDefined(bundle_name)) {
      collectible.objective_id = objective_marker_bundle_helper::function_d98e9d627f2d8c28(bundle_name, 1);
    }
  }

  if(level.var_30bdacd8f962e346.size > 0) {
    function_eb08a2d789b51831(collectible);
  }

  wait 0.05;

  if(isDefined(collectible.objective_id)) {
    objidpoolmanager::update_objective_position(collectible.objective_id, end_position);
  }

  if(!isDefined(level.collectibles)) {
    level.collectibles = [];
  }

  level.collectibles[collectible.index] = collectible;

  if(isDefined(victim)) {
    if(!isDefined(victim.collectibles)) {
      victim.collectibles = [];
    }

    victim.collectibles[collectible.index] = collectible;
  }

  var_71851549056f5081 = !outofbounds::ispointinoutofbounds(end_position) ? level.collectiblesettings.var_29f3bcde796d4f92 : 5;

  if(level.collectiblesettings.var_29f3bcde796d4f92 != -1) {
    thread function_a02e3a786a2f0666(collectible, var_71851549056f5081);
  }

  level notify(#"hash_89391d390b578c05", collectible);
  var_b19ce51dfc12b7f8 = {
    #collectible: collectible, #var_4960a4c369635c01: collectible.var_4960a4c369635c01, #player: collectible.owner, #spawn_origin: end_position
  };
  callback::callback(#"hash_88faf14222e9c0e2", var_b19ce51dfc12b7f8);
}

function private function_eb08a2d789b51831(collectible) {
  if(collectible.var_4960a4c369635c01 <= 0) {
    return;
  }

  var_3cf5ae96c942d25a = undefined;

  foreach(var_553d0337b1359de5 in level.var_30bdacd8f962e346) {
    if(collectible.var_4960a4c369635c01 >= var_553d0337b1359de5.var_2f4aea2c0063bca0 && collectible.var_4960a4c369635c01 <= var_553d0337b1359de5.var_afbabc574c1ce4b2) {
      var_3cf5ae96c942d25a = var_553d0337b1359de5;
      break;
    }
  }

  assert(isDefined(var_3cf5ae96c942d25a), "<dev string:xa7>");

  if(!isDefined(collectible.objective_id) && isDefined(var_3cf5ae96c942d25a.var_a1746cf973e38f8d)) {
    collectible.objective_id = function_be829afc14d1a51(var_3cf5ae96c942d25a.var_a1746cf973e38f8d);
  }

  collectible.scriptable setscriptablepartstate(var_3cf5ae96c942d25a.var_2e697d8e699e2612, var_3cf5ae96c942d25a.var_6d73660aae6be610);
  collectible.scriptable setscriptablepartstate("visibility", "show");
}

function private function_dc097ad30f367853(collectible) {
  collectible notify(#"hash_1e3d335b3a867ec2");
  waitframe();

  if(isDefined(collectible.objective_id)) {
    function_2b6385605cfdb34(collectible.objective_id);
    collectible.objective_id = undefined;
  }

  if(isDefined(collectible.scriptable)) {
    collectible.scriptable freescriptable();
  }

  if(isDefined(collectible.owner) && isDefined(collectible.owner.collectibles[collectible.index])) {
    collectible.owner.collectibles[collectible.index] = undefined;
  }

  if(isDefined(collectible) && isDefined(level.collectibles[collectible.index])) {
    level.collectibles[collectible.index] = undefined;
  }
}

function private function_a02e3a786a2f0666(collectible, var_ee7a19c217b70b5f) {
  collectible notify(#"hash_e8d18d80d30fb3af");
  level endon(#"game_ended");
  collectible endon(#"hash_1e3d335b3a867ec2");
  collectible endon(#"hash_e8d18d80d30fb3af");
  var_ee7a19c217b70b5f = int(var_ee7a19c217b70b5f);

  if(var_ee7a19c217b70b5f > 10) {
    wait var_ee7a19c217b70b5f - 10;
    var_ee7a19c217b70b5f = 10;
  }

  if(var_ee7a19c217b70b5f > 5) {
    collectible.scriptable setscriptablepartstate(#"hash_917031356f7c969", #"enable", 1);
    wait var_ee7a19c217b70b5f - 5;
    collectible.scriptable setscriptablepartstate(#"hash_917031356f7c969", #"disable", 1);
    var_ee7a19c217b70b5f = 5;
  }

  if(var_ee7a19c217b70b5f > 0) {
    collectible.scriptable setscriptablepartstate(#"hash_20fcf2f0b82e3d6e", #"enable", 1);
    wait var_ee7a19c217b70b5f;
    collectible.scriptable setscriptablepartstate(#"hash_20fcf2f0b82e3d6e", #"disable", 1);
  }

  thread function_dc097ad30f367853(collectible);
}

function private function_134fa03e177911ad(instance, part, state, player, is_auto_use, var_fda8287cd15b107f) {
  if(level.gameended) {
    return;
  }

  if(getdvarint(@ "hash_3cb8bd34a0cf7cea", 0) == 1) {
    return;
  }

  if(!(part == #"usability" && state == #"auto_use") || instance.collectible.is_collected) {
    return;
  }

  if(!isPlayer(player) || !player::isreallyalive(player)) {
    return;
  }

  if(isDefined(level.var_215faa63a48b582f) && ![[level.var_215faa63a48b582f]](player)) {
    return;
  }

  if(level.var_e7cd2941049099ff > 0) {
    if(player.var_4960a4c369635c01 + instance.collectible.var_4960a4c369635c01 > level.var_e7cd2941049099ff) {
      if(utility::issharedfuncdefined(#"hud", #"showerrormessage")) {
        player[[utility::getsharedfunc(#"hud", #"showerrormessage")]](level.collectiblesettings.var_410be59e320679b2);
        return;
      }
    }
  }

  collectible = instance.collectible;
  collectible.is_collected = 1;

  if(collectible.owner.team == player.team) {
    function_716023d1906c266d(collectible, player);
  } else {
    function_b0e63d4f194c1726(collectible, player);
  }

  if(isDefined(level.collectiblesettings.var_a2252c4dc1aa3d27)) {
    playFX(level.collectiblesettings.var_a2252c4dc1aa3d27, collectible.curorigin);
  }

  function_dc097ad30f367853(collectible);
}

function private function_716023d1906c266d(collectible, player) {
  if(collectible.owner == player) {
    if(isDefined(level.collectiblesettings.var_cc5368caf768e19b)) {
      player thread points::doscoreevent(level.collectiblesettings.var_cc5368caf768e19b);
    }
  } else if(isDefined(level.collectiblesettings.var_24dfed9aefaba297)) {
    player thread points::doscoreevent(level.collectiblesettings.var_24dfed9aefaba297);
  }

  if(isDefined(collectible.attacker)) {
    if(isDefined(level.collectiblesettings.var_d0e316c79509cf59)) {
      collectible.attacker thread points::doscoreevent(level.collectiblesettings.var_d0e316c79509cf59);
    }
  }

  var_b19ce51dfc12b7f8 = {
    #collectible: collectible, #player: player
  };
  callback::callback(#"hash_64d5ef3aec7665f8", var_b19ce51dfc12b7f8);
}

function private function_b0e63d4f194c1726(collectible, player) {
  if(isDefined(level.collectiblesettings.var_63d0fdfe54a77f98)) {
    player thread points::doscoreevent(level.collectiblesettings.var_63d0fdfe54a77f98);
  }

  if(isDefined(collectible.attacker) && collectible.attacker != player) {
    if(isDefined(level.collectiblesettings.var_c556e54b8b506aa2)) {
      collectible.attacker thread points::doscoreevent(level.collectiblesettings.var_c556e54b8b506aa2);
    }
  }

  thread function_6190a1d34a1b5601(player);
  var_b19ce51dfc12b7f8 = {
    #collectible: collectible, #player: player
  };
  callback::callback(#"hash_163ce3e6ccfcab8d", var_b19ce51dfc12b7f8);
}

function private function_6190a1d34a1b5601(player) {
  player notify(#"hash_32d772a884552a12");
  level endon(#"game_ended");
  player endon(#"disconnect");
  player endon(#"hash_32d772a884552a12");

  if(!isDefined(level.collectiblesettings.var_397ba4d13a49ee6)) {
    return;
  }

  if(!isDefined(player.var_f0f1387808bd0522)) {
    player.var_f0f1387808bd0522 = 0;
  }

  player.var_f0f1387808bd0522++;

  if(level.scoreeventglobals.var_f6e3d8ceb292ae49) {
    wait level.collectiblesettings.var_77a5d11447623041;

    if(player.var_f0f1387808bd0522 >= level.collectiblesettings.var_ff1e8dfee7f4ed57) {
      player thread points::doscoreevent(level.collectiblesettings.var_397ba4d13a49ee6);
    }
  } else {
    if(player.var_f0f1387808bd0522 == level.collectiblesettings.var_ff1e8dfee7f4ed57) {
      player thread points::doscoreevent(level.collectiblesettings.var_397ba4d13a49ee6);
    }

    wait level.collectiblesettings.var_77a5d11447623041;
  }

  player.var_f0f1387808bd0522 = undefined;
}

function function_be829afc14d1a51(var_a1746cf973e38f8d) {
  objective_id = objidpoolmanager::requestobjectiveid();
  objective_marker_bundle_helper::function_aded78d14325f551();
  generalsettings = var_a1746cf973e38f8d.generalsettings;
  minimapsettings = var_a1746cf973e38f8d.minimapsettings;
  tacmapsettings = var_a1746cf973e38f8d.tacmapsettings;
  compasssettings = var_a1746cf973e38f8d.compasssettings;
  hudsettings = var_a1746cf973e38f8d.hudsettings;
  minimapsettings = var_a1746cf973e38f8d.minimapsettings;
  tacmapsettings = var_a1746cf973e38f8d.tacmapsettings;
  compasssettings = var_a1746cf973e38f8d.compasssettings;
  hudsettings = var_a1746cf973e38f8d.hudsettings;
  objective_setpulsate(objective_id, hudsettings.var_53a5b997ab02eb81);
  objective_setshowprogress(objective_id, hudsettings.showprogressbar);
  objective_setplayintro(objective_id, hudsettings.var_f779b90197fe825b);
  objective_setplayoutro(objective_id, hudsettings.var_b211cd4ac71330ce);
  objective_setshowdistance(objective_id, hudsettings.showdistance);
  objective_setzoffset(objective_id, hudsettings.zoffset);

  if(isDefined(hudsettings.var_ee7bc8b53cebd37e) && hudsettings.var_1e1ecace3b3c2a63 > 0 && hudsettings.var_ee7bc8b53cebd37e > 0) {
    function_ac9886e0e2860e18(objective_id, hudsettings.var_1e1ecace3b3c2a63, hudsettings.var_ee7bc8b53cebd37e);
  }

  if(isDefined(hudsettings.hudtext.label) && hudsettings.hudtext.label != &"") {
    objective_setlabel(objective_id, hudsettings.hudtext.label);
  }

  if(isDefined(hudsettings.hudtext.friendlylabel) && hudsettings.hudtext.friendlylabel != &"") {
    objective_setfriendlylabel(objective_id, hudsettings.hudtext.friendlylabel);
  }

  if(isDefined(hudsettings.hudtext.enemylabel) && hudsettings.hudtext.enemylabel != &"") {
    objective_setenemylabel(objective_id, hudsettings.hudtext.enemylabel);
  }

  if(isDefined(hudsettings.hudtext.neutrallabel) && hudsettings.hudtext.neutrallabel != &"") {
    objective_setneutrallabel(objective_id, hudsettings.hudtext.neutrallabel);
  }

  if(isDefined(hudsettings.hudtext.description) && hudsettings.hudtext.description != &"") {
    objective_setdescription(objective_id, hudsettings.hudtext.description);
  }

  objective_icon(objective_id, generalsettings.var_7aed872ac463b234);
  objective_state(objective_id, generalsettings.state);
  objective_setisoptional(objective_id, generalsettings.isoptional);
  objective_setownerteam(objective_id, generalsettings.ownerteam);
  backgroundoption = level.var_fdb512e0da2d2fc7.backgroundoptions[generalsettings.background];
  objective_setbackground(objective_id, backgroundoption);

  if(isDefined(generalsettings.var_dc10495f590deded)) {
    var_dc10495f590deded = (0, 0, 0);
    var_dc01b6bac8d24e0 = generalsettings.var_dc10495f590deded;
    var_21f669501225774f = strtok(var_dc01b6bac8d24e0, " ");

    if(var_21f669501225774f.size == 4) {
      var_dc10495f590deded = (float(var_21f669501225774f[0]) * 255, float(var_21f669501225774f[1]) * 255, float(var_21f669501225774f[2]) * 255);
    }

    objective_settint(objective_id, int(var_dc10495f590deded[0]), int(var_dc10495f590deded[1]), int(var_dc10495f590deded[2]));
  }

  objective_setminimapiconsize(objective_id, minimapsettings.minimapsize);
  function_2b8e3d3ae2a6414a(objective_id, minimapsettings.hideonminimap);
  function_44a344c68a68f28d(objective_id, minimapsettings.hideonminimapwhenclipped);
  function_8af0b8f18059cd2(objective_id, minimapsettings.playrevealaniminminimap);
  objective_setrotateonminimap(objective_id, minimapsettings.var_173d6b2a5b0c211f);
  function_59c2c5d8363fbea0(objective_id, tacmapsettings.var_9c62f4aa15e546c5);
  function_d8515d9148d4388(objective_id, tacmapsettings.var_9b9011be55d95bfd);
  function_382097d8732a0c41(objective_id, tacmapsettings.playrevealanimintacmap);
  objective_sethideelevation(objective_id, tacmapsettings.hideelevation);
  objective_setshowoncompass(objective_id, compasssettings.showoncompass);
  return objective_id;
}

function function_2b6385605cfdb34(objective_id) {
  objidpoolmanager::returnobjectiveid(objective_id);
}

function private on_player_disconnect(params) {
  if(level.collectiblesettings.var_19e2880ebc77874a) {
    deathdata = spawnStruct();
    deathdata.victim = self;
    deathdata.attacker = undefined;
    deathdata.meansofdeath = "MOD_DISCONNECTED";
    deathdata.weaponfullstring = "none";
    deathdata.victim function_87d365e5122dd322(deathdata, deathdata.victim.var_4960a4c369635c01);
    return;
  }

  foreach(collectible in self.collectibles) {
    thread function_dc097ad30f367853(collectible);
  }
}

function private function_490f3f817e8891e7() {
  level endon(#"game_ended");

  while(true) {
    var_b066a616e995b32e = getdvarint(@ "hash_6e36787c47559f1b", 0);

    if(var_b066a616e995b32e > 0) {
      function_124a177b5e127263(self.origin, self.angles, self, self, var_b066a616e995b32e);
    }

    waitframe();
    setDvar(@ "hash_6e36787c47559f1b", 0);
  }
}

# /