/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1d85ddde02666e81.gsc
**********************************************/

#using script_2231df0146ba39c;
#using script_49e4a4c208f44b76;
#using scripts\mp\gametypes\skirmish_util.gsc;
#using script_596b87215f1ff115;
#using script_df8c162c8d4de02;
#using scripts\common\utility;
#using scripts\mp\gameobjects;
#using scripts\mp\gametypes\obj_bombzone;
#using scripts\mp\hud_message;
#using scripts\mp\objidpoolmanager;

#namespace namespace_82400fd1434a9037;

function init() {
  level.planttime = getmatchrulesdata("skirmishData", "plantTime");
  level.defusetime = getmatchrulesdata("skirmishData", "defuseTime");
  level.bombtimer = getmatchrulesdata("skirmishData", "bombTimer");
  level.var_ef632005dba4b854 = getmatchrulesdata("skirmishData", "rewindTime");
  level.var_b573dacc17605a48 = level.gametypebundle.var_81005b68781caba1;
  level.var_dabe631266b3c92f = level.gametypebundle.var_eb9bc957e87eb830;
  level._effect["bomb_explosion"] = loadfxasset("vfx_sat_skirmish_hijack_explo");
  level.multibomb = 1;
  level.bombsplanted = 0;
  level.bombexploded = 0;
  triggers = getEntArray("skirmish_bombzone", #targetname);

  foreach(trigger in triggers) {
    trigger.script_label = "_" + trigger.script_noteworthy;
  }

  thread function_9c86bfe89aa6579a();
}

function private function_9c86bfe89aa6579a() {
  level endon(#"game_ended");
  self endon(#"disconnect");
  waittillframeend();
  audio_utility::snd_transient_load("mp_gametype_skirmish_sat");
}

function function_8eda243066326f13(bombzone, params) {
  level endon(#"game_ended");
  bombzone skirmish_util::function_27e85aa699653fa1("waypoint_skirmish_bomb_arm");
  bombzone.exclusiveuse = 1;
  bombzone.tickingobject = bombzone.visuals[0];
  bombzone.onenduse = &function_ee2de4be66afd5cc;
  bombzone.onbeginuse = &function_ab6d1d6dbb834e5c;
  bombzone.onuse = &function_201d2e6973f35957;
  bombzone.usecondition = &function_e3f9815cc38e5a49;
  bombzone.onbombplanted = &function_9953fd4b28170314;
  function_ca1cc2938b2b4271(bombzone.objidnum, bombzone.trigger);
  var_784fbf8ba45ae9ef = skirmish_util::function_afc407a06438534e(bombzone) ? "SKR_Destroy_Objective_Heat" : "SKR_Destroy_Objective";
  bombzone game_utility::questcircle_create(var_784fbf8ba45ae9ef, bombzone.trigger.origin, level.var_fd5a14340d3320e9);
  bombzone game_utility::questcircle_showtoall();
  bombzone.radialtimeobjid = -1;
  bombzone.hidesplash = 1;
  level.objectives[bombzone.objectivekey] = bombzone;
  bombzone.trigger enableplayeruseforallplayers();
  bombzone.trigger setuseprioritymax();
  bombzone gameobjects::setusehinttext(&"mp/skr_hold_to_arm_explosives");
  self.visuals[0] setscriptablepartstate("main", "on");
}

function function_543bbb68b440e8(params) {
  assert(isstruct(params));
  bombzone = level.var_85b177faa9935b2a.running[params.type][params.name].var_949d47838d9eda4;
  var_bafad52e47b5486c = bombzone.var_bafad52e47b5486c;
  skirmish_util::function_3059ce0968f29709("destroy_", var_bafad52e47b5486c, params.winningteam);
  skirmish_util::function_f0219df3de59b8fc(#"hash_ef9ef2bc307cfcab", bombzone.trigger.origin, level.var_fd5a14340d3320e9, params.winningteam);
  bombzone notify(#"hash_f80d73bc6b884907");
  bombzone.visuals[0] setscriptablepartstate("main", "off");
  function_82fcda4e64fdb608(bombzone);
}

function function_490dab97a41fe7cd(params) {
  assert(isstruct(params));

  if(!isDefined(params.target)) {
    assert(0);
    return;
  }

  triggers = getEntArray("skirmish_bombzone", #targetname);

  if(!isDefined(level.objectives)) {
    level.objectives = [];
  }

  foreach(trigger in triggers) {
    if(trigger.script_noteworthy == params.target) {
      bombzone = obj_bombzone::setupobjective(trigger, 0);
      bombzone gameobjects::setvisibleteam("any");
      objidpoolmanager::objective_playermask_showtoall(bombzone.objidnum);
      bombzone.iconname = "";
      bombzone.activitytype = params.type;
      bombzone.activityname = params.name;
      bombzone.visuals[0] setscriptablepartstate("main", "off");
      function_8eab38514b79538d(bombzone.objidnum, getdvarint(@ "hash_1e0197370cf88095", 7874));
      function_c97f0baa8ba1ccc6(bombzone.objidnum, "sat_ui_hud_skirmish_waypoint_high_value_sector_star_tacmap");
      return bombzone;
    }
  }
}

function function_fc926704edf1c433(var_f23f26dd354e7add) {
  triggers = getEntArray("skirmish_bombzone", #targetname);

  foreach(trigger in triggers) {
    if(trigger.script_noteworthy == var_f23f26dd354e7add) {
      return trigger.origin;
    }
  }
}

function private function_e3f9815cc38e5a49(player) {
  if(!obj_bombzone::bombzone_usecondition(player)) {
    return false;
  }

  if(self.bombplanted) {
    if(self.plantteam == player.team) {
      return false;
    }
  }

  return true;
}

function private function_201d2e6973f35957(player) {
  self.var_6ed30aec353fd4dc = #"hash_e22748b9356125fe";
  obj_bombzone::bombzone_onuseplantobject(player);
}

function private function_ee2de4be66afd5cc(team, player, success) {
  obj_bombzone::bombzone_onenduse(team, player, success);
  objective_setprogressteam(self.objidnum, "neutral");
  objidpoolmanager::objective_set_progress(self.objidnum, 0);
  objective_setzoffset(self.objidnum, 0);
  self.isinuse = 0;

  if(!success && self.bombplanted && isDefined(self.bombmodel)) {
    self.bombmodel function_aa8ac009edde3f04();
  }

  if(!success) {
    if(self.bombplanted) {
      skirmish_util::function_27e85aa699653fa1("waypoint_skirmish_bomb_defend", "waypoint_skirmish_bomb_hijack");
      return;
    }

    skirmish_util::function_27e85aa699653fa1("waypoint_skirmish_bomb_arm");
    objidpoolmanager::objective_show_progress(self.objidnum, 0);
  }
}

function private function_ab6d1d6dbb834e5c(player) {
  obj_bombzone::bombzone_onbeginuse(player);
  self.isinuse = 1;
  objective_setprogressteam(self.objidnum, player.team);
  objidpoolmanager::objective_show_progress(self.objidnum, 1);

  if(self.bombplanted && isDefined(self.bombmodel)) {
    self.bombmodel hideallparts();
  }

  if(self.bombplanted) {
    skirmish_util::function_27e85aa699653fa1("waypoint_skirmish_bomb_losing", "waypoint_skirmish_bomb_hijacking");
    return;
  }

  skirmish_util::function_27e85aa699653fa1("waypoint_skirmish_bomb_arming", "waypoint_skirmish_bomb_losing");
  skirmish_util::function_f0219df3de59b8fc(#"hash_64cfff46322a1993", self.trigger.origin, level.var_fd5a14340d3320e9, player.team);
  skirmish_util::function_f0219df3de59b8fc(#"hash_71bbc5b4c65efa3b", self.trigger.origin, level.var_fd5a14340d3320e9, team_utility::getotherteam(player.team));
}

function private function_9953fd4b28170314(bombzone, player) {
  playsoundatpos(player.origin, bombzone.bombplanted ? "uin_t10_skirmish_destroy_hijack" : "uin_t10_skirmish_destroy_first_activation");
  bombzone.var_40e2528e709d6d41 = bombzone.plantteam;
  bombzone.plantteam = player.team;
  bombzone gameobjects::setownerteam(player.team);

  if(isDefined(bombzone.var_40e2528e709d6d41) && bombzone.var_40e2528e709d6d41 != bombzone.plantteam) {
    player hud_message::function_78fedf6f526825f4("skirmish_objective_destroy_successful", level.gametypebundle.var_e662dd7f27d462eb);
  }

  bombzone.var_bafad52e47b5486c = player;
  bombzone skirmish_util::function_27e85aa699653fa1("waypoint_skirmish_bomb_defend", "waypoint_skirmish_bomb_hijack");
  bombzone.trigger enableplayeruseforallplayers();

  foreach(teammember in level.players) {
    if(teammember.team == bombzone.plantteam) {
      bombzone.trigger disableplayeruse(teammember);
    }
  }

  if(level.var_dabe631266b3c92f || !bombzone.bombplanted) {
    thread function_12792f7794dbf395(bombzone, bombzone obj_bombzone::function_db5303b5242dbfec());
    bombzone.tickingobject notify(#"stop_ticking");
    bombzone.tickingobject thread function_7722d841a115a28d(bombzone, bombzone obj_bombzone::function_db5303b5242dbfec());
  }

  if(!bombzone.bombplanted) {
    bombzone.bombplanted = 1;
    bombzone gameobjects::setusehinttext(&"mp/hold_to_hijack_explosives");
    bombzone gameobjects::setusetime(level.defusetime);
    bombzone.bombmodel = spawn("script_model", player.origin);
    bombzone.bombmodel.angles = player.angles;
    bombzone.bombmodel setModel("eqp_sat_wm_snd_bomb");
    bombzone.bombmodel setasgametypeobjective();
    bombzone.bombmodel setnonstick(1);
    skirmish_util::function_f0219df3de59b8fc(#"hash_43bf44d1ab6b56b4", bombzone.trigger.origin, level.var_fd5a14340d3320e9, bombzone.plantteam);
    skirmish_util::function_f0219df3de59b8fc(#"hash_a55deb11da06a323", bombzone.trigger.origin, level.var_fd5a14340d3320e9, team_utility::getotherteam(bombzone.plantteam));
    return;
  }

  bombzone.bombtimer = max(0, bombzone.bombtimer - level.var_ef632005dba4b854);
  bombzone.bombmodel function_aa8ac009edde3f04();
  bombzone.bombmodel.origin = player.origin;
  bombzone.bombmodel.angles = player.angles;
}

function private function_12792f7794dbf395(bombzone, bombtime) {
  level endon(#"game_ended");
  bombzone notify(#"starttimer");
  bombzone endon(#"starttimer");
  bombzone.bombtimer = 0;

  while(bombzone.bombtimer < bombtime) {
    while(bombzone.isinuse && level.var_b573dacc17605a48) {
      wait 0.1;
    }

    bombzone.bombtimer += 0.1;
    var_d14d85a070bc68c1 = clamp(bombzone.bombtimer / bombtime, 0, 1);
    objidpoolmanager::objective_set_progress(bombzone.objidnum, var_d14d85a070bc68c1);
    wait 0.1;
  }

  function_56b0c7ac41e0a8ba(bombzone);
}

function private function_56b0c7ac41e0a8ba(bombzone) {
  bombzone notify(#"disabled");
  bombzone notify(#"bomb_exploded");
  bombzone.tickingobject notify(#"stop_ticking");
  function_d0dbe781acf1f88d(bombzone);
  var_86dff0e4653c8432 = skirmish_util::function_afc407a06438534e(bombzone);
  destroyscore = level.var_4c4831d3a6e1bae0 * (var_86dff0e4653c8432 ? 2 : 1);
  var_bafad52e47b5486c = bombzone.var_bafad52e47b5486c;
  scoreeventmsg = var_86dff0e4653c8432 ? #"hash_d3279dfc575e155e" : #"hash_75e2cfeb73af93a";
  skirmish_util::function_9bc92b9d0f473f97(destroyscore, scoreeventmsg, var_bafad52e47b5486c);
  skirmish_util::function_55c12155a11106a0(var_bafad52e47b5486c);
  var_e0cb7f3f61159eab = getplayersinradius(bombzone.trigger.origin, level.var_fd5a14340d3320e9, 50, undefined, undefined, bombzone.plantteam);
  skirmish_util::function_7691fe63b803b07e(var_e0cb7f3f61159eab, bombzone.plantteam, scoreeventmsg, var_bafad52e47b5486c, 1);
  var_e5928b964c0c0c4c = [var_bafad52e47b5486c];

  foreach(player in var_e0cb7f3f61159eab) {
    if(player != var_bafad52e47b5486c) {
      skirmish_util::function_55c12155a11106a0(player);

      if(!isDefined(var_e5928b964c0c0c4c)) {
        var_e5928b964c0c0c4c = [];
      }

      var_e5928b964c0c0c4c[var_e5928b964c0c0c4c.size] = player;
    }

    player playlocalsound("uin_t10_skirmish_destroy_objective_complete");
  }

  namespace_b657d0f19fdfbb9e::function_e2e9bae1569d6b44(bombzone.activitytype, bombzone.activityname, bombzone.plantteam, var_e5928b964c0c0c4c);
}

function private function_82fcda4e64fdb608(bombzone) {
  if(isDefined(bombzone.bombmodel)) {
    bombzone.bombmodel delete();
  }

  if(bombzone game_utility::function_985c90b550503e0d()) {
    bombzone game_utility::questcircle_delete();
  }

  bombzone.trigger.gameobject = undefined;
  bombzone gameobjects::releaseid();
  bombzone gameobjects::allowuse("none");
  bombzone notify(#"deleted");
}

function private function_d0dbe781acf1f88d(bombzone) {
  effect = "bomb_explosion";
  explosionorigin = bombzone.bombmodel.origin;
  explosioneffect = spawnfx(utility::getfx(effect), explosionorigin);
  triggerfx(explosioneffect);
  physicsexplosionsphere(explosionorigin, 200, 100, 3);
  playrumbleonposition("grenade_rumble", explosionorigin);
  earthquake(0.5, 2, explosionorigin, 2000);
  playsoundatpos(explosionorigin, "exp_bombsite_lr");
}

function private function_7722d841a115a28d(bombzone, bombtimer) {
  self endon(#"death");
  self endon(#"stop_ticking");
  level endon(#"game_ended");

  if(!isDefined(bombtimer)) {
    bombtimer = level.bombtimer;
  }

  var_2ea459ffd911b71c = isDefined(level.defusetime) ? level.defusetime + 1 : 6;

  while(true) {
    if(bombzone.isinuse && level.var_b573dacc17605a48) {
      wait 0.1;
      continue;
    }

    if(bombtimer > 15) {
      self playSound("amb_emt_t10_skirmish_destroy_timer");
      bombtimer -= 1;
      wait 1;
      continue;
    }

    if(bombtimer > var_2ea459ffd911b71c) {
      self playSound("amb_emt_t10_skirmish_destroy_timer");
      bombtimer -= 1;
      wait 1;
      continue;
    }

    self playSound("amb_emt_t10_skirmish_destroy_timer");
    bombtimer -= 0.5;
    wait 0.5;
  }
}

function function_4d18e56e1d06000c(bombzone, player) {}

function function_791bf29d7b2a4b69(bombzone, player) {}

function function_822ba1d4f38047b2(bombzone, player) {}