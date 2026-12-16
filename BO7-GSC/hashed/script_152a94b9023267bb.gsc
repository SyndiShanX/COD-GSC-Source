/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_152a94b9023267bb.gsc
**********************************************/

#using scripts\mp\overlord.gsc;
#using scripts\common\vote_system_shared.gsc;
#using script_16ea1b94f0f381b3;
#using script_194f8050b4a6d3a1;
#using script_24f7ed44210ca8cc;
#using scripts\mp\interaction.gsc;
#using script_4f9ce8d249a99f4a;
#using scripts\mp\objective_marker_bundle_helper_mp.gsc;
#using scripts\mp\ob\systems\ob_exfil.gsc;
#using scripts\mp\squads.gsc;
#using script_7eca8aa39a084054;
#using scripts\common\callbacks;
#using scripts\common\scripted_widgets;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\calloutmarkerping;
#using scripts\mp\coop;
#using scripts\mp\gametypes\ob;
#using scripts\mp\hud_message;
#using scripts\mp\ob\systems\countdown_timer;
#using scripts\mp\objidpoolmanager;

#namespace namespace_e52e82535a3b9994;

function private autoexec __init__system__() {
  system::register(#"hash_ac056d51f24b591d", undefined, undefined, &init);
}

function private init() {
  level.var_bb93bd616fa0487 = ["libra": {
    #var_4aa6738b2d38de08: 10, #var_4b3aa7cc6a25d636: 10, #var_4690ad709f03bae5: 9, #var_77c7046aedb80092: "vo_wlin_glitch_brief_libra", #splash: #"hash_e8d34bcd9018a5b9", #scriptable: % "sat_ob_nightmare_portal_libra", #var_de69421a57fdc72a: 50, #index: 4, #Playlist: 474
  }, "gemini": {
    #var_4aa6738b2d38de08: 9, #var_4b3aa7cc6a25d636: 9, #var_4690ad709f03bae5: 9, #var_77c7046aedb80092: "vo_wlin_glitch_brief_gemini", #splash: #"hash_3ff96379bc45a801", #scriptable: % "sat_ob_nightmare_portal_gemini", #var_de69421a57fdc72a: 40, #index: 3, #Playlist: 473
  }, "virgo": {
    #var_4aa6738b2d38de08: 8, #var_4b3aa7cc6a25d636: 8, #var_4690ad709f03bae5: 9, #var_77c7046aedb80092: "vo_wlin_glitch_brief_virgo", #splash: #"hash_8f6929bb80e64b8f", #scriptable: % "sat_ob_nightmare_portal_virgo", #var_de69421a57fdc72a: 30, #index: 2, #Playlist: 472
  }, "aries": {
    #var_4aa6738b2d38de08: 7, #var_4b3aa7cc6a25d636: 1, #var_4690ad709f03bae5: 9, #var_77c7046aedb80092: "vo_wlin_glitch_brief_aries", #splash: #"hash_21183c949fab650e", #scriptable: % "sat_ob_nightmare_portal_aries", #var_de69421a57fdc72a: 20, #index: 1, #Playlist: 471
  }, "leo": {
    #var_4aa6738b2d38de08: 7, #var_4b3aa7cc6a25d636: 1, #var_4690ad709f03bae5: 9, #var_77c7046aedb80092: "vo_wlin_glitch_brief_leo", #splash: #"hash_b09f10161b2072a1", #scriptable: % "sat_ob_nightmare_portal_leo", #var_de69421a57fdc72a: 10, #index: 0, #Playlist: 470
  }];

  if(!isDefined(level.var_efaf944e1cea53d0)) {
    level.var_efaf944e1cea53d0 = getdvarint(@ "hash_fdb034fec0293ad", 1);
  }

  utility::registersharedfunc(#"hash_561b73e89e879cb7", #"hash_3fa3c8cca94e4308", &function_c8ea5ed993c2e4c0);

  if(!ob::function_71d92b0f7ff75922() && !ob::function_8f108c1498edc15c()) {
    return;
  }

  setDvar(@ "hash_dd9310e204f05a1f", 1);
  var_bee88dc45b24de19 = ob::function_8e85a31e9afefe86();

  if(var_bee88dc45b24de19.var_aab22481530ff9ff) {
    return;
  }

  utility::flag_wait("scriptables_ready");
  level.var_c1b03c2c7b333b9b = [];
  var_78d861a355a6de6c = utility::getStructArray("ob_nightmare_entrance", "targetname");

  foreach(var_1573825d99a01178 in var_78d861a355a6de6c) {
    var_1573825d99a01178 function_f52df313d49eae8d();
  }

  assert(level.var_cc03e87f55eaac46.size == level.var_bb93bd616fa0487.size, "<dev string:x24>" + level.var_bb93bd616fa0487.size + "<dev string:x3b>");
  level callback::add(#"hash_cc06eb1d45f33a0c", &function_37904b06ac0bfaf1);
  level callback::add(#"hash_513cfdee5f84f52d", &function_fd4d3ad9cba79915);
  level callback::add(#"hash_18ed4a357bbe06eb", &function_430714da57926e95);
  utility::registersharedfunc(#"hash_bd51c0eb64757b15", #"hash_8e3aa0d7f8e95e22", &function_d21bf49e60775a0b);

  if(function_7c401a266a4ee0ca()) {
    callback::add("ob_nightmare_shard_collected", &function_d4e87539e4ab187e);
  }

  if(!isDefined(level.var_c5d6516d6e3e76f0)) {
    level.var_c5d6516d6e3e76f0 = namespace_e12fcbb77696544e::function_d0b5beb373cec66();
  }

  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_2534a0ffd7cbc606", &function_cd7c73c5a4a61ea);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_1bc5419eac360279", &function_96cafd9d4af6b260);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_103420bf6830d73c", &function_b5c505c0a278ff34);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_faf593dd548f037b", &function_bec51d5bcc71b26);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_7152e5bce4222399", &function_4ccf8d59a5d897ee);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_40aaaeb69946b512", &function_d0de09c74ea8bbc4);
}

function private function_331a14416ed5a01f(squad, missionid, players, var_eeaf9ae694b4bb59) {
  msg = "[NM_PORTAL][Squad:" + (squad.index ?? "?") + "][" + missionid + "]: ";

  foreach(var_e9443a4666efbc43 in players) {
    msg = msg + "<" + (var_e9443a4666efbc43.name ?? "?") + ":" + var_e9443a4666efbc43 getentitynumber() + ":" + var_e9443a4666efbc43.sessionsquadid + "> ";
  }

  msg += var_eeaf9ae694b4bb59;
  logstring(msg);
}

function private function_f52df313d49eae8d() {
  id = self.script_noteworthy;

  if(!isDefined(id)) {
    assertmsg("<dev string:x5c>" + self.origin);
    return;
  }

  self.var_b01a6fe9be0ca391 = id;
  self.activeplayers = [];
  created = 0;
  scriptable = undefined;

  if(function_479a91629c936167() > 0) {
    scriptable = spawnscriptable(level.var_bb93bd616fa0487[id].scriptable ?? % "sat_ob_nightmare_portal", self.origin, self.angles);
    namespace_1d3efb0653be7db7::function_63e771caf6df0970(scriptable, 5);
    scriptable.portal = self;
    self.scriptable = scriptable;
    created++;
  }

  if(function_479a91629c936167() > 0) {
    var_7c8c0433e5037fd3 = spawnscriptable(%"sat_ob_nightmare_portal_prompt", self.origin, self.angles);
    interaction::function_2558ae94964fd952(var_7c8c0433e5037fd3, &function_830cff58f390d2f9, undefined, &function_3c0d500d1249a9b);
    var_7c8c0433e5037fd3.portal = self;
    self.var_7c8c0433e5037fd3 = var_7c8c0433e5037fd3;
    created++;
  }

  if(created < 2) {
    assertmsg("<dev string:x83>");
  }

  level.var_cc03e87f55eaac46[id] = self;

  if(isDefined(scriptable.index)) {
    level.var_c1b03c2c7b333b9b[scriptable.index] = self;
  }

  thread function_abed7e5375d5f8ff();
  thread function_98ae70f18196cd1();
}

function private function_e275b5f3bd44cb3() {
  return getdvarint(@ "hash_60916d23ee7d7530", 0) == 0;
}

function private function_7c401a266a4ee0ca() {
  return ob::function_8f108c1498edc15c() && getdvarint(@ "hash_a67be0b0b8623208", 0);
}

function private function_59963ac3879d7121() {
  if(function_7c401a266a4ee0ca() && utility::issharedfuncdefined(#"hash_561b73e89e879cb7", #"hash_bc299ecad4d99dcc")) {
    return utility::callsharedfunc(#"hash_561b73e89e879cb7", #"hash_bc299ecad4d99dcc");
  }

  return 0;
}

function private function_abe971f792641911(var_b01a6fe9be0ca391) {
  if(level.var_efaf944e1cea53d0 && !function_5d0d7d2b56f5a95(var_b01a6fe9be0ca391)) {
    return false;
  }

  if(function_7c401a266a4ee0ca()) {
    var_af12e67a24efd2c9 = level.var_bb93bd616fa0487[var_b01a6fe9be0ca391];
    var_c92cb4f3d16e45e = function_59963ac3879d7121();

    if(var_af12e67a24efd2c9.var_de69421a57fdc72a > var_c92cb4f3d16e45e) {
      return false;
    }
  }

  return true;
}

function private function_3fe18929a5be62f3() {
  var_b1d799e4244b3226 = function_e275b5f3bd44cb3();

  foreach(var_8136100ae1df249c, portal in level.var_cc03e87f55eaac46) {
    assert(portal.scriptable scriptablemaskallowed());
    assert(portal.var_7c8c0433e5037fd3 scriptablemaskallowed());
    var_9d9e573e23d076c7 = function_abe971f792641911(var_8136100ae1df249c);

    if(var_9d9e573e23d076c7 && var_b1d799e4244b3226) {
      if(!arraycontains(portal.activeplayers, self)) {
        portal.scriptable function_6113853a877d5460(self);
        portal.var_7c8c0433e5037fd3 function_6113853a877d5460(self);
        portal.activeplayers[portal.activeplayers.size] = self;
      }

      continue;
    }

    if(!portal.scriptable function_50b79f4d4032e234(self)) {
      portal.scriptable function_d6a7b7ef13a57f38(self);
    }

    if(!portal.var_7c8c0433e5037fd3 function_50b79f4d4032e234(self)) {
      portal.var_7c8c0433e5037fd3 function_d6a7b7ef13a57f38(self);
    }

    if(arraycontains(portal.activeplayers, self)) {
      portal.activeplayers = arrayremove(portal.activeplayers, self);
    }
  }
}

function private function_d4e87539e4ab187e(param) {
  player = param.player;
  player function_3fe18929a5be62f3();
}

function private function_37904b06ac0bfaf1(params) {
  self notify(#"hash_598d6544400f5374");
  self endon(#"hash_598d6544400f5374");
  self endon(#"disconnect");
  self notify(#"nm_portal_leave_squad");
  waitframe();
  function_3fe18929a5be62f3();
  squad = teams::function_72b89edf6b47c40a(self);

  if(squad) {
    squad function_b26fb0454453aced(squad.var_ec3e8b015e4ce3df ?? 1);
  }
}

function private function_d21bf49e60775a0b(notification, pingindex, arg1) {
  if(notification == "calloutmarkerping_added") {
    var_686709f541a3aad7 = self calloutmarkerping_getEnt(pingindex);

    if(!var_686709f541a3aad7.index) {
      return;
    }

    portal = level.var_c1b03c2c7b333b9b[var_686709f541a3aad7.index];

    if(!portal.scriptable || portal.scriptable != var_686709f541a3aad7) {
      return;
    }

    var_49f872742f66c972 = [];
    var_a41cd50fdc45d952 = [];
    squad = teams::function_72b89edf6b47c40a(self);

    if(squad.players) {
      foreach(player in squad.players) {
        if(!player function_5d0d7d2b56f5a95(portal.var_b01a6fe9be0ca391)) {
          var_49f872742f66c972[player.guid] = player;
          continue;
        }

        var_a41cd50fdc45d952[player.guid] = player;
      }
    }

    if(var_49f872742f66c972.size == 0) {
      return;
    }

    thread function_f6f354965769fc63(portal, pingindex, var_49f872742f66c972, var_a41cd50fdc45d952);
  }
}

function private function_f6f354965769fc63(portal, pingindex, var_49f872742f66c972, var_a41cd50fdc45d952) {
  self endon(#"disconnect");
  var_6675b0888e2dbc2 = function_1bf3a084cfe14025(8);
  newpingindex = calloutmarkerping::function_a3f0d6526c09f579(var_6675b0888e2dbc2, portal.origin + (0, 0, 20));

  foreach(guid, player in var_49f872742f66c972) {
    if(!isPlayer(player)) {
      continue;
    }

    self calloutmarkerping_hide(pingindex, player);
  }

  foreach(guid, player in var_a41cd50fdc45d952) {
    if(!isPlayer(player)) {
      continue;
    }

    self calloutmarkerping_hide(newpingindex, player);
  }

  self waittill("predictiveCalloutClear_" + pingindex);
  calloutmarkerping::function_7c0ee9d4b604e6d6(newpingindex);
}

function function_5d0d7d2b56f5a95(id) {
  var_af12e67a24efd2c9 = level.var_bb93bd616fa0487[id];
  return self getplayerdata(level.var_6f9b00680ed002d8, "nmMissionUnlocked", var_af12e67a24efd2c9.index);
}

function function_f30d484ccde619be(id) {
  var_fa17dfa36d85fe69 = function_5d0d7d2b56f5a95(id);

  if(!var_fa17dfa36d85fe69) {
    var_af12e67a24efd2c9 = level.var_bb93bd616fa0487[id];
    self setplayerdata(level.var_6f9b00680ed002d8, "nmMissionUnlocked", var_af12e67a24efd2c9.index, 1);
    thread function_3bc476da64183020();
    function_3fe18929a5be62f3();
  }
}

function private function_7bab68e56a20a95f(missionid) {
  var_af12e67a24efd2c9 = level.var_bb93bd616fa0487[missionid];

  if(isDefined(var_af12e67a24efd2c9.index)) {
    return self getplayerdata(level.var_6f9b00680ed002d8, "nmMissionCompleted", var_af12e67a24efd2c9.index);
  }

  return 0;
}

function private function_c8ea5ed993c2e4c0(id) {
  if(!ob::nightmare()) {
    return;
  }

  var_5d6445a4c3a36d5e = function_7bab68e56a20a95f(id);

  if(!var_5d6445a4c3a36d5e) {
    var_af12e67a24efd2c9 = level.var_bb93bd616fa0487[id];

    if(isDefined(var_af12e67a24efd2c9.index)) {
      self setplayerdata(level.var_6f9b00680ed002d8, "nmMissionCompleted", var_af12e67a24efd2c9.index, 1);
      thread function_3bc476da64183020(3);
      return;
    }

    assertmsg("<dev string:xa7>" + id + "<dev string:xb1>");
  }
}

function private function_3bc476da64183020(source = 4) {
  self notify(#"hash_77b6ec26d2ee087");
  self endon(#"hash_77b6ec26d2ee087");
  self endon(#"disconnect");
  waitframe();
  self function_432458e83a394206(source);
}

function private function_f30b220ba90ef73c() {
  if(!isDefined(self.var_91b28ce8838e0dec)) {
    scriptable = self.scriptable;
    objidnum = objective_marker_bundle_helper_mp::mp_createobjectivemarkerfrombundlexhash(%"hash_4ea01b6847a7cc1b");
    objidpoolmanager::function_eb808b97701a4793(objidnum);
    objidpoolmanager::function_daf59ee8ea2cb071(objidnum);
    objidpoolmanager::update_objective_position(objidnum, scriptable.origin + (0, 0, 0));
    function_e79ad5f5fb225e7c(objidnum, 0);
    objective_disableping(objidnum, 1);
    self.var_91b28ce8838e0dec = objidnum;
  }

  thread function_836577a67e149116();
  return self.var_91b28ce8838e0dec;
}

function private function_836577a67e149116() {
  self notify(#"hash_c387fd0d1b8050dc");
  self endon(#"hash_c387fd0d1b8050dc");
  level endon(#"game_ended");

  if(!isDefined(self.var_91b28ce8838e0dec)) {
    return;
  }

  wait 10;
  objidpoolmanager::returnobjectiveid(self.var_91b28ce8838e0dec);
  self.var_91b28ce8838e0dec = undefined;
}

function function_a406d05b0a28590a(players, var_e9b9c93d3f15b6d7) {
  if(!isarray(players)) {
    return;
  }

  if(!function_e275b5f3bd44cb3()) {
    return;
  }

  foreach(player in players) {
    var_6500ff70e2233b88 = player function_5d0d7d2b56f5a95(var_e9b9c93d3f15b6d7);

    if(!var_6500ff70e2233b88) {
      player function_f30d484ccde619be(var_e9b9c93d3f15b6d7);
    }

    player thread function_abd1260587659be5(var_e9b9c93d3f15b6d7, 5, !var_6500ff70e2233b88);
  }
}

function private function_abd1260587659be5(var_e9b9c93d3f15b6d7, delay, var_57ac30dc0946875b = 1) {
  self notify(#"hash_1cbc799db85aaa6");
  self endon(#"hash_1cbc799db85aaa6");
  self endon(#"disconnect");

  switch (tolower(var_e9b9c93d3f15b6d7)) {
    case #"hash_2f473c6c225c787f":
      level callback::callback(#"nm_portal_leo", {
        #players: [self]
      });
      break;
    case #"hash_621de11a66b8b95":
      level callback::callback(#"nm_portal_aries", {
        #players: [self]
      });
      break;
    case #"hash_b03b4ce755915804":
      level callback::callback(#"nm_portal_virgo", {
        #players: [self]
      });
      break;
    case #"hash_a2ee5eef3c31d6ee":
      level callback::callback(#"hash_f9de72eb4442e2af", {
        #players: [self]
      });
      break;
    case #"hash_ed831d287b669661":
      level callback::callback(#"hash_67322c21160dab2", {
        #players: [self]
      });
      break;
    default:
      assertmsg("<dev string:xd5>" + var_e9b9c93d3f15b6d7 + "<dev string:x102>");
      break;
  }

  wait delay;
  var_77c7046aedb80092 = level.var_bb93bd616fa0487[var_e9b9c93d3f15b6d7].var_77c7046aedb80092;
  splash = level.var_bb93bd616fa0487[var_e9b9c93d3f15b6d7].splash;

  if(var_57ac30dc0946875b && var_77c7046aedb80092) {
    var_4690ad709f03bae5 = level.var_bb93bd616fa0487[var_e9b9c93d3f15b6d7].var_4690ad709f03bae5;
    level thread overlord::playconversation(var_77c7046aedb80092, [self]);

    if(var_4690ad709f03bae5 && var_4690ad709f03bae5 > 0) {
      wait var_4690ad709f03bae5;
    }
  }

  thread function_16884b533562394(var_e9b9c93d3f15b6d7, [self]);
  waitframe();

  if(splash) {
    squad = teams::function_72b89edf6b47c40a(self);
    function_331a14416ed5a01f(squad, var_e9b9c93d3f15b6d7, [self], "Portal unlock splash - " + var_e9b9c93d3f15b6d7);
    thread hud_message::showsplash(splash);
  }
}

function private function_16884b533562394(id, players) {
  portal = level.var_cc03e87f55eaac46[id];
  scriptable = portal.scriptable;
  objidnum = portal function_f30b220ba90ef73c();
  waitframe();

  foreach(player in players) {
    assert(player function_abe971f792641911(id), "<dev string:x104>" + id);
    scriptable calloutmarkerping::function_608710c894185549(player);
    objective_addclienttomask(objidnum, player);
  }

  var_59b6b3e08cc798ff = level.gametypebundle.var_7b2c0bd7b762b029 ?? 1500;
  var_c5e2d088c596aa47 = level.gametypebundle.var_8d87d33bf6766724 ?? 500;
  var_659f72f4ff3f7064 = (var_59b6b3e08cc798ff + var_c5e2d088c596aa47) * 0.001;
  wait var_659f72f4ff3f7064;
  var_a9f68714997a078a = scriptable getscriptableindex();

  foreach(player in players) {
    objective_removeclientfrommask(objidnum, player);
    var_4ad71f4b8d1454b6 = player calloutmarkerping::function_920a63c06abdefe8(var_a9f68714997a078a);
    player calloutmarkerping_hide(var_4ad71f4b8d1454b6);
    player calloutmarkerping_show(var_4ad71f4b8d1454b6, player);
  }
}

function private function_3c0d500d1249a9b(player) {
  player endon(#"disconnect");
  valgroup = "nm_portal_interact_started";
  player val::set(valgroup, "killstreaks", 0);
  player val::set(valgroup, "remote_killstreaks", 0);
  player utility::waittill_any_timeout(1, "nm_portal_leave_squad");
  player val::reset_all(valgroup);
}

function private function_830cff58f390d2f9(player) {
  scriptable = self;
  portal = scriptable.portal;
  assert(portal.var_7c8c0433e5037fd3 == scriptable);
  function_8d12cbc8967869c(portal.var_b01a6fe9be0ca391, player);
}

function private function_8d12cbc8967869c(missionid, player) {
  player endon(#"death_or_disconnect");
  var_af12e67a24efd2c9 = level.var_bb93bd616fa0487[missionid];
  player setclientomnvar("ui_nm_mission_index", var_af12e67a24efd2c9.index);
  player namespace_2e2cfc2d2aa907c8::hide("mission_select", [#"ingamemissionselect"], 1, 1);
  player scripted_widgets::create("mission_select", "scripted_widget_mission_select_screen");
  squad = teams::function_72b89edf6b47c40a(player);
  function_331a14416ed5a01f(squad, missionid, [player], "Mission Select Open");
  ret = player utility::waittill_any_return("mission_initiate", "mission_select_cancel", "vote_started");

  if(ret == "mission_initiate") {
    thread function_f57bd2985246fecf(missionid, player, var_af12e67a24efd2c9.Playlist);
  }

  function_9438d5947f8d940d(squad, missionid, player);
}

function private function_9438d5947f8d940d(squad, missionid, player) {
  function_331a14416ed5a01f(squad, missionid, [player], "Mission Select Close");
  player scripted_widgets::destroy("mission_select");
  player namespace_2e2cfc2d2aa907c8::reset("mission_select");
}

function private function_f57bd2985246fecf(missionid, var_64ffacba090c91be, playlistid) {
  level endon(#"game_ended");

  if(!level.onlinegame) {
    var_64ffacba090c91be thread function_e548035f9b31d373("<dev string:x11d>");

    return;
  }

  squad = teams::function_72b89edf6b47c40a(var_64ffacba090c91be);

  if(squad.var_5eeb676d839148db || squad.var_ee9234c64a2d2082 == 0) {
    var_64ffacba090c91be thread function_e548035f9b31d373("<dev string:x145>" + squad.index + "<dev string:x14c>");

    function_331a14416ed5a01f(squad, missionid, squad.players, "Prevent double vote start " + var_64ffacba090c91be.name);
    return;
  }

  if(squad.players.size == 1) {
    function_331a14416ed5a01f(squad, missionid, squad.players, "Transition started. Solo player.");
    level thread function_113a64e8399914e2(missionid, squad, squad.players, playlistid, level.var_cc03e87f55eaac46[missionid]);
    return;
  }

  var_3faf858e79cd17bb = spawnStruct();
  var_3faf858e79cd17bb.header = &"hash_330fc482ee5e39d5";
  var_3faf858e79cd17bb.var_13b821efe9485acc = &"hash_487c869056addd0a";
  var_3faf858e79cd17bb.description = &"hash_487c869056addd0a";
  var_3faf858e79cd17bb.var_e905bc72a065b227 = "ob_vote_header";
  var_3faf858e79cd17bb.var_c74c612c9ff02952 = "ob_vote_description";
  var_3faf858e79cd17bb.var_25f88e4b0a6c5ba6 = "ob_vote_description";
  var_3faf858e79cd17bb.var_cdd0c1caae79992c = &"hash_29fde982bfbd0cd5";
  var_3faf858e79cd17bb.var_7727bbdfa397b825 = &"hash_265dd733b5b18437";
  var_3faf858e79cd17bb.var_7727b8dfa397b18c = &"hash_320f23d595acaf53";
  var_3faf858e79cd17bb.var_22d182fc8263c9f2 = "ob_vote_prompt_cancel";
  var_3faf858e79cd17bb.var_89cf47e6af2f880d = "ob_vote_prompt_accept";
  var_3faf858e79cd17bb.var_f13ea9060d6f3112 = "ob_vote_prompt_decline";
  var_3faf858e79cd17bb.var_70f9787dbf35ec98 = &"hash_3897fa31f5f16479";
  var_3faf858e79cd17bb.var_70f97b7dbf35f331 = &"hash_31d0a0176d258892";
  var_3faf858e79cd17bb.var_3b1d39af5974251e = "ob_vote_accepted";
  var_3faf858e79cd17bb.var_5b37d6a26edc0049 = "ob_vote_declined";
  var_3faf858e79cd17bb.var_f06d169142c95992 = &"sat_ob/cancelled";
  var_3faf858e79cd17bb.var_336e1753535aa528 = "ob_vote_cancelled";
  var_3faf858e79cd17bb.var_5c854591406ed04 = &"hash_3897fa31f5f16479";
  var_3faf858e79cd17bb.var_5c857591406f39d = &"hash_31d0a0176d258892";
  var_3faf858e79cd17bb.var_cf443a7c10e8da3a = "ob_vote_accepted";
  var_3faf858e79cd17bb.var_8de07faa894bf315 = "ob_vote_declined";
  var_3faf858e79cd17bb.var_4185eab05d5f797e = 1;
  var_af12e67a24efd2c9 = level.var_bb93bd616fa0487[missionid];
  squad function_b26fb0454453aced(0);

  foreach(player in squad.players) {
    if(!isPlayer(player)) {
      continue;
    }

    player notify(#"vote_started");
  }

  wait 0.1;

  foreach(player in squad.players) {
    if(!isPlayer(player)) {
      continue;
    }

    player setclientomnvar("ui_nm_mission_index", var_af12e67a24efd2c9.index);
    player notify(#"vote_started");
  }

  wait 0.1;
  function_331a14416ed5a01f(squad, missionid, squad.players, "Vote starting.");
  squad.var_5eeb676d839148db = namespace_e12fcbb77696544e::vote_think(var_64ffacba090c91be, var_3faf858e79cd17bb, squad, level.var_c5d6516d6e3e76f0, undefined, undefined, 1);
  function_331a14416ed5a01f(squad, missionid, squad.players, "Vote resolved.");
  function_cb3355f15b039c8f(missionid, squad, squad.var_5eeb676d839148db.var_926b5e4bfc8821e8, playlistid, level.var_cc03e87f55eaac46[missionid]);

  if(squad.var_5eeb676d839148db.var_926b5e4bfc8821e8.size > 0) {
    function_331a14416ed5a01f(squad, missionid, squad.var_5eeb676d839148db.var_926b5e4bfc8821e8, "Transition started. From Vote.");
    squad waittill(#"hash_92e6c15e17297a6c");
  }

  if(squad.var_5eeb676d839148db.var_926b5e4bfc8821e8.size > 0) {
    function_331a14416ed5a01f(squad, missionid, squad.var_5eeb676d839148db.var_926b5e4bfc8821e8, "Finished.");
  } else {
    function_331a14416ed5a01f(squad, missionid, squad.players, "Canceled.");
  }

  squad.var_5eeb676d839148db = undefined;
  squad function_b26fb0454453aced(1);
}

function private function_430714da57926e95(params) {
  if(params.var_4757d34809a7954c.var_be908c4fc7caf076) {
    foreach(player in params.var_4757d34809a7954c.var_be908c4fc7caf076) {
      if(!isPlayer(player)) {
        continue;
      }

      player.var_daa8e6704828e14f = 1;
    }

    wait params.secondsremaining + 1;

    foreach(player in params.var_4757d34809a7954c.var_be908c4fc7caf076) {
      if(!isPlayer(player)) {
        continue;
      }

      player.var_daa8e6704828e14f = undefined;
    }
  }
}

function private function_cb3355f15b039c8f(missionid, squad, players, playlistid, portal) {
  if(isarray(players) && players.size > 0) {
    var_75ed518240f11e29 = undefined;
    squadplayers = arraycopy(squad.players);

    foreach(player in squadplayers) {
      if(!arraycontains(players, player)) {
        player squads::leavesquad(player.team, player.sessionsquadid);

        if(!isDefined(var_75ed518240f11e29)) {
          player squads::requestnewsquad(player.team, undefined, 0);
          var_75ed518240f11e29 = player.sessionsquadid;
        } else {
          player squads::joinsquad(player.team, var_75ed518240f11e29);
        }

        function_331a14416ed5a01f(squad, missionid, [player], "Forming new squad " + var_75ed518240f11e29);
        var_724d2c981adb536 = teams::function_72b89edf6b47c40a(player);
      }
    }

    if(var_724d2c981adb536) {
      var_724d2c981adb536 function_29086df6db70b1df(missionid, squad, portal);
    }

    level thread function_113a64e8399914e2(missionid, squad, players, playlistid, portal);
  }
}

function private function_113a64e8399914e2(missionid, squad, players, playlistid, portal) {
  if(isarray(players) && players.size > 0) {
    var_6027bcabacd3a0a8 = squad coop::function_9bd80c0b7d85aef7();
    players = function_854c523b6ba57529(missionid, squad, players, var_6027bcabacd3a0a8);
    function_331a14416ed5a01f(squad, missionid, players, "Countdown started.");

    foreach(player in players) {
      if(!isPlayer(player)) {
        continue;
      }

      player thread countdown_timer::close("nightmare_portal_timer");
      player thread countdown_timer::create("nightmare_portal_timer", "scripted_widget_countdown_banner", 5, undefined, &"sat_ob/nightmare_portal_transition");
      player thread function_1cc56645f47b796b(portal, 11.25);
    }

    wait 4;

    foreach(player in players) {
      if(!isPlayer(player)) {
        continue;
      }

      player thread namespace_3a2a361a08f89b78::function_362b877b21b7310d(portal);
    }

    wait 1;

    foreach(player in players) {
      if(!isPlayer(player)) {
        continue;
      }

      player thread countdown_timer::close("nightmare_portal_timer");
    }

    players = function_854c523b6ba57529(missionid, squad, players, var_6027bcabacd3a0a8);
    finished = 0;

    while(finished < players.size) {
      finished = 0;

      foreach(player in players) {
        if(!isPlayer(player)) {
          finished++;
          continue;
        }

        if(player utility::ent_flag("ob_exfil_finalized")) {
          finished++;
        }
      }

      players = function_854c523b6ba57529(missionid, squad, players, var_6027bcabacd3a0a8);
      waitframe();
    }

    players = function_854c523b6ba57529(missionid, squad, players, var_6027bcabacd3a0a8);
    function_331a14416ed5a01f(squad, missionid, players, "Exfil finalized.");

    if(!squad utility::ent_flag("mission_failed")) {
      function_331a14416ed5a01f(squad, missionid, players, "nightmare_wormhole");
      level thread nightmare_wormhole(players, "nightmare_wormhole");
      level utility::flag_wait("nightmare_wormhole");
    }

    if(!squad utility::ent_flag("mission_failed")) {
      players = function_854c523b6ba57529(missionid, squad, players, var_6027bcabacd3a0a8);
      function_331a14416ed5a01f(squad, missionid, players, "map_to_map_start().");
      level thread namespace_3a2a361a08f89b78::function_7ba10c84dd40a242(players, playlistid);
    }
  }

  if(squad.var_5eeb676d839148db) {
    squad.var_5eeb676d839148db.var_926b5e4bfc8821e8 = players;
  }

  squad notify(#"hash_92e6c15e17297a6c");
}

function private function_854c523b6ba57529(missionid, squad, players, var_f24bbed7a381981d) {
  var_10e0fe31199494d6 = [];

  foreach(player in players) {
    if(arraycontains(squad.players, player)) {
      if(player.sessionsquadid != var_f24bbed7a381981d) {
        function_331a14416ed5a01f(squad, missionid, [player], "SQUAD_PARTY_ID_MISMATCH. Dropped.");
        continue;
      }

      var_10e0fe31199494d6[var_10e0fe31199494d6.size] = player;
      continue;
    }

    function_331a14416ed5a01f(squad, missionid, [player], "Left squad.");
  }

  return var_10e0fe31199494d6;
}

function private function_b26fb0454453aced(isvisible) {
  squad = self;

  if(!isarray(squad.players)) {
    return;
  }

  squad.var_ec3e8b015e4ce3df = isvisible;

  foreach(portal in level.var_cc03e87f55eaac46) {
    if(!portal.var_7c8c0433e5037fd3) {
      return;
    }

    foreach(player in squad.players) {
      if(!isPlayer(player)) {
        continue;
      }

      if(!arraycontains(portal.activeplayers, player)) {
        continue;
      }

      if(player.sessionstate != "playing" && player.sessionstate != "playing_but_spectating") {
        continue;
      }

      if(isvisible) {
        portal.var_7c8c0433e5037fd3 function_6113853a877d5460(player);
        continue;
      }

      if(!portal.var_7c8c0433e5037fd3 function_50b79f4d4032e234(player)) {
        portal.var_7c8c0433e5037fd3 function_d6a7b7ef13a57f38(player);
      }
    }
  }
}

function private function_fd4d3ad9cba79915(params) {
  if(isarray(params.var_8e5fb11bbcaa20c5)) {
    squad = teams::function_72b89edf6b47c40a(params.var_8e5fb11bbcaa20c5[0]);

    if(squad) {
      squad utility::ent_flag_set("mission_failed");
    }
  }
}

function private function_29086df6db70b1df(missionid, var_fd7cb312163b1601, portal) {
  assert(isarray(self.players));
  assert(level != self);
  assert(isDefined(portal.origin));
  assert(isDefined(level.var_2a486bda36a2b6e1));
  squad = self;
  beingrevived = [];

  foreach(player in squad.players) {
    if(!isPlayer(player)) {
      continue;
    }

    if(!isalive(player) || player::isinlaststand(player)) {
      function_331a14416ed5a01f(var_fd7cb312163b1601, missionid, [player], "Reviving down/dead player.");
      beingrevived[beingrevived.size] = player;
    }
  }

  if(beingrevived.size > 0) {
    spawnpoints = [];

    if(!isDefined(portal.var_73a61dae0461d7c7)) {
      portal.var_73a61dae0461d7c7 = 0;
    }

    portal.var_73a61dae0461d7c7 += 25;

    for(var_43b2ad722bef34d5 = 0; var_43b2ad722bef34d5 < 4; var_43b2ad722bef34d5++) {
      spawnpoints[var_43b2ad722bef34d5] = portal.origin + rotatevector((50, 0, 20), (0, var_43b2ad722bef34d5 * 90 + portal.var_73a61dae0461d7c7, 0));
    }

    foreach(revivedplayer in beingrevived) {
      revivedplayer ob::function_2b9dde49097a039e();
    }

    squad[[level.var_2a486bda36a2b6e1]]({
      #spawnpoints: spawnpoints
    });

    foreach(revivedplayer in beingrevived) {
      revivedplayer utility::delaycall(1, &freezecontrols, 0);
    }
  }
}

function private function_1cc56645f47b796b(portal, timeseconds) {
  self notify(#"hash_5cb89f06c8ad23e2");
  self endon(#"hash_5cb89f06c8ad23e2");
  assert(isPlayer(self));
  self endon(#"disconnect");
  valgroup = "nm_portal_regroup";
  val::set(valgroup, "damage", 0);
  val::set(valgroup, "death", 0);
  val::set(valgroup, "killstreaks", 0);
  val::set(valgroup, "remote_killstreaks", 0);
  coop::function_eb6e09941acb48e9();

  if(self.isjuggernaut) {
    self notify(#"hash_a0fa485c49c43c68");
  }

  result = utility::waittill_any_timeout(timeseconds, "nm_portal_leave_squad");

  if(result == "nm_portal_leave_squad") {
    wait 1;
  }

  val::reset_all(valgroup);
}

function nightmare_wormhole(players, flag) {
  level endon(#"game_ended");
  options = spawnStruct();
  options.players = players;
  options.skip = 0;
  options.flag = flag;
  options.var_17e6d63e925355f9 = "white";
  options.var_6365704237b3e0fc = "black";
  options.timeout = 5.25;
  options.var_1fea8eb2ea91b7ac = 1;
  coop::function_dd1f5272db910886("sat_nm_wormhole", options);
}

function private function_abed7e5375d5f8ff() {
  level endon(#"game_ended");
  var_c0299a00f4d67db0 = [];
  var_f2946546715168ef = [];
  var_ba664eb14d14a542 = level.var_bb93bd616fa0487[self.var_b01a6fe9be0ca391];

  while(true) {
    wait 0.2;

    if(getplayerinfluenceatposition(self.origin) <= 0) {
      assert(getdvarfloat(@ "hash_7cea12faaeb9d47", 0) >= 1500);
      continue;
    }

    nearplayers = getplayersinradius(self.origin, 1500, undefined, undefined, var_c0299a00f4d67db0);

    foreach(player in nearplayers) {
      if(!arraycontains(self.activeplayers, player)) {
        continue;
      }

      if(player function_7bab68e56a20a95f(self.var_b01a6fe9be0ca391)) {
        var_c0299a00f4d67db0[var_c0299a00f4d67db0.size] = player;
        continue;
      }

      if(!arraycontains(var_f2946546715168ef, player)) {
        var_f2946546715168ef[var_f2946546715168ef.size] = player;

        if(var_ba664eb14d14a542.var_4b3aa7cc6a25d636) {
          i = randomintrange(var_ba664eb14d14a542.var_4b3aa7cc6a25d636, var_ba664eb14d14a542.var_4aa6738b2d38de08 + 1);
          level thread overlord::playevent("vo_glitch_approach_" + i, [player]);
        }
      }

      if(distancesquared(player.origin, self.origin) <= 262144) {
        var_c0299a00f4d67db0[var_c0299a00f4d67db0.size] = player;
        level thread overlord::playevent("vo_glitch_approach_end_" + self.var_b01a6fe9be0ca391, [player]);
      }
    }
  }
}

function private function_98ae70f18196cd1() {
  level endon(#"game_ended");
  var_416883b529da1dfe = createentitytypemask(["etype_turret", "etype_vehicle"]);
  var_d226408b94784d5d = self.origin + (0, 0, -50);

  while(true) {
    blockers = getentitiesinradiusfrompartitiongrid(var_d226408b94784d5d, 200, var_416883b529da1dfe);

    foreach(blocker in blockers) {
      blocker dodamage(blocker.maxhealth * 0.1, blocker.origin);
    }

    wait 0.5;
  }
}

function private function_b5c505c0a278ff34(params) {
  players = [];

  if(isPlayer(self)) {
    players = [self];
  } else {
    iprintlnbold("dev_enable_portal must be called on a player.");
    return;
  }

  var_352294209b15174a = params[0];

  if(!isDefined(var_352294209b15174a)) {
    var_352294209b15174a = "leo";
  }

  level thread function_a406d05b0a28590a(players, var_352294209b15174a);
}

function private function_96cafd9d4af6b260(params) {
  var_352294209b15174a = params[0];
  players = level.players;

  if(isPlayer(self)) {
    players = [self];
  }

  foreach(player in players) {
    player utility::callsharedfunc(#"hash_561b73e89e879cb7", #"hash_3fa3c8cca94e4308", var_352294209b15174a);
    player function_3fe18929a5be62f3();
  }
}

function private function_bec51d5bcc71b26(params) {
  players = level.players;

  if(isPlayer(self)) {
    players = [self];
  }

  var_da1f97ee9a1af47f = params[0];

  if(!isDefined(var_da1f97ee9a1af47f)) {
    var_da1f97ee9a1af47f = "leo";
  }

  portal = level.var_cc03e87f55eaac46[var_da1f97ee9a1af47f];

  foreach(player in players) {
    player setOrigin(portal.origin);
  }
}

function private function_4ccf8d59a5d897ee(params) {
  player = isPlayer(self) ? self : level.players[0];
  player thread function_f63e766c70463b96();
}

function private function_cd7c73c5a4a61ea(params) {
  player = isPlayer(self) ? self : level.players[0];
  debugtext = "";

  if(function_7c401a266a4ee0ca()) {
    var_6377b42ea00cba29 = player function_59963ac3879d7121();
    debugtext += "Shard Count: " + var_6377b42ea00cba29 + "\n";
  } else {
    debugtext += "Shard disabled\n";
  }

  foreach(missionname, var_3c9c65b200d3c068 in level.var_bb93bd616fa0487) {
    var_976a07c84ccd858d = player function_5d0d7d2b56f5a95(missionname);
    var_d5bbdd4e970fb0ed = player function_7bab68e56a20a95f(missionname);
    debugtext += missionname + "";
    debugtext += var_976a07c84ccd858d ? "ENABLED " : "DISABLED ";
    debugtext += var_d5bbdd4e970fb0ed ? "COMPLETED" : "UNCOMPLETED";

    if(function_7c401a266a4ee0ca()) {
      debugtext += "require Shards: " + var_3c9c65b200d3c068.var_de69421a57fdc72a;
    }

    debugtext += "\n";
  }

  player thread function_e548035f9b31d373(debugtext);

  logstring("[OB_NIGHTMARE_PORTAL] " + player.name + "\n" + debugtext);
}

function private function_d0de09c74ea8bbc4(params) {
  player = isPlayer(self) ? self : level.players[0];

  foreach(var_3c9c65b200d3c068 in level.var_bb93bd616fa0487) {
    player setplayerdata(level.var_6f9b00680ed002d8, "nmMissionCompleted", var_3c9c65b200d3c068.index, 0);
    player setplayerdata(level.var_6f9b00680ed002d8, "nmMissionUnlocked", var_3c9c65b200d3c068.index, 0);
  }

  player thread function_3bc476da64183020();
  player function_3fe18929a5be62f3();
}

function function_e548035f9b31d373(text) {
  self notify(#"hash_1799c3d317bd499a");
  self endon(#"hash_1799c3d317bd499a");
  level endon(#"game_ended");
  self endon(#"disconnect");

  if(!self.var_240eaa56102c75d7) {
    hud = newclienthudelem(self);
    hud.x = 400;
    hud.y = 100;
    hud.foreground = 1;
    hud.color = (0, 0, 1);
    hud.fontscale = 1.5;
    self.var_240eaa56102c75d7 = hud;
  }

  self.var_240eaa56102c75d7 setdevtext(text);
  wait 5;
  self.var_240eaa56102c75d7 setdevtext("<dev string:x178>");
}

function private function_f63e766c70463b96(params) {
  self notify(#"hash_ee0f3e9fb7bf8c73");
  self endon(#"hash_ee0f3e9fb7bf8c73");
  me = self;

  if(!me) {
    return;
  }

  if(level.var_17a1cdc88bfcccdf) {
    level.var_17a1cdc88bfcccdf = 0;
    return;
  }

  level.var_17a1cdc88bfcccdf = 1;

  while(true) {
    if(!me) {
      break;
    }

    foreach(portal in level.var_cc03e87f55eaac46) {
      missionname = portal.var_b01a6fe9be0ca391;
      var_3c9c65b200d3c068 = level.var_bb93bd616fa0487[missionname];
      var_976a07c84ccd858d = me function_5d0d7d2b56f5a95(missionname);
      var_d5bbdd4e970fb0ed = me function_7bab68e56a20a95f(missionname);
      var_978832f3a778350b = me function_abe971f792641911(missionname);
      str = "<dev string:x179>";
      str += var_976a07c84ccd858d;
      str += "<dev string:x17e>";
      str += var_3c9c65b200d3c068.index;
      str += "<dev string:x182>";
      str += var_d5bbdd4e970fb0ed ? "<dev string:x186>" : "<dev string:x188>";
      me function_bcbe45b27ab30c35(portal, missionname + "<dev string:x18a>" + str + "<dev string:x18c>", var_978832f3a778350b ? (0, 1, 0) : (1, 0, 0));
    }

    waitframe();
  }
}

function private function_bcbe45b27ab30c35(target, var_487c7510603edfd9, color, sphere_radius) {
  if(!isDefined(var_487c7510603edfd9)) {
    var_487c7510603edfd9 = "<dev string:x178>";
  }

  if(!isDefined(color)) {
    color = (1, 0, 0);
  }

  if(!isDefined(sphere_radius)) {
    sphere_radius = 4;
  }

  if(!target || !target.origin || !self) {
    return 0;
  }

  line(self.origin, target.origin, color);
  sphere(target.origin, sphere_radius, color);
  print3d(target.origin, var_487c7510603edfd9 + "<dev string:x18e>" + length(target.origin - self.origin) + "<dev string:x18c>", color, 1, 0.5, 1, 1);
  return 1;
}

# /