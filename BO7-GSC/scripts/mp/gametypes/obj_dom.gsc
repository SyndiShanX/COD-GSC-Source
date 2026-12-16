/********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\gametypes\obj_dom.gsc
********************************************/

#using script_11083f13727030d8;
#using script_26f5997b01261edd;
#using script_353e34c229ca1589;
#using script_37a945f9ae16cee7;
#using script_3c8ea7f78632414c;
#using script_49ad4836e54c2e6b;
#using script_49e4a4c208f44b76;
#using scripts\mp\common\equipment\smoke_grenade.gsc;
#using script_596b87215f1ff115;
#using script_6995a3eb7d571a9f;
#using script_7b1e082b2533e255;
#using scripts\common\callbacks;
#using scripts\common\telemetry_utils;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\mp\analyticslog;
#using scripts\mp\codcaster_utils;
#using scripts\mp\codcasterclientmatchdata;
#using scripts\mp\events;
#using scripts\mp\flags;
#using scripts\mp\gameobjects;
#using scripts\mp\gametypes\common;
#using scripts\mp\gametypes\siege;
#using scripts\mp\hud_message;
#using scripts\mp\hud_util;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\persistence;
#using scripts\mp\rank;
#using scripts\mp\spawnlogic;

#namespace obj_dom;

function setupobjective(trigger, team, var_ee9ac91f30ff8e1, skipobjid, showoncompass, icons, var_441b8d5f798c04a7 = (0, 0, 100)) {
  visuals = [];

  if(level.usestrongholdhills || getdvarint(@ "t10", 0) > 0) {
    visuals[0] = trigger;
    assert(isDefined(trigger));
  } else if(isDefined(trigger.target)) {
    if(!isDefined(trigger.visuals) || trigger.visuals.size == 0) {
      visuals[0] = getEnt(trigger.target, #targetname) ?? trigger;
    } else {
      visuals = trigger.visuals;
    }

    assert(visuals.size > 0, "<dev string:x24>" + (trigger.target ?? "<dev string:x5d>"));
  }

  if(!isarray(visuals) || visuals.size == 0) {
    visuals[0] = spawn("script_model", trigger.origin);
    visuals[0].angles = trigger.angles;
  }

  if(!isDefined(level.flagcapturetime)) {
    level.flagcapturetime = dvars::dvarfloatvalue("flagCaptureTime", 10, 0, 30);
  }

  if(!isDefined(level.var_62e165d809004bbb)) {
    level.var_62e165d809004bbb = dvars::dvarfloatvalue("flagCaptureTimeMin", 0, 0, 30);
  }

  if(!isDefined(level.var_e56cac0580f1c92c)) {
    level.var_e56cac0580f1c92c = level.flagcapturetime * 0.5;
  }

  if(isDefined(trigger.objectivekey)) {
    objectivekey = trigger.objectivekey;
  } else if(isDefined(trigger.script_label)) {
    objectivekey = trigger.script_label;
  } else {
    assertmsg("<dev string:x74>");
    objectivekey = "";
  }

  if(isDefined(trigger.iconname)) {
    iconname = trigger.iconname;
  } else {
    iconname = trigger.script_label;
  }

  if(var_ee9ac91f30ff8e1) {
    reservedobjid = getreservedobjid(objectivekey);
  } else {
    reservedobjid = undefined;
  }

  if(!isDefined(team)) {
    team = "neutral";
  }

  if(isDefined(trigger.target)) {
    var_b6a962ec973ce64d = utility::getStruct(trigger.target, "targetname");

    if(isDefined(var_b6a962ec973ce64d)) {
      var_441b8d5f798c04a7 = var_b6a962ec973ce64d.origin - trigger.origin;
    }
  }

  domflag = gameobjects::createuseobject(team, trigger, visuals, var_441b8d5f798c04a7, reservedobjid, skipobjid, showoncompass);
  bundle = game_utility_mp::function_4b7180ed8c2e9742("gametypebundle_dom");

  if(bundle && bundle.var_d73055eaaaabc06a && !flags::gameflag("prematch_done")) {
    domflag thread function_ef4a7e25fb9986bf();
  } else {
    domflag gameobjects::allowuse("enemy");
  }

  domflag gameobjects::cancontestclaim(1);
  domflag gameobjects::setusetime(level.flagcapturetime);
  domflag.icons = icons;

  if(isDefined(level.capturetype)) {
    domflag gameobjects::setcapturebehavior(getcapturetype());
  }

  domflag.objectivekey = objectivekey;
  domflag.iconname = iconname;

  if(isDefined(level.gametypebundle.var_aa0311acd75b0f66)) {
    foreach(var_1ae3629d8261fe61 in level.gametypebundle.var_aa0311acd75b0f66) {
      if(domflag.objectivekey == var_1ae3629d8261fe61.var_1f7504fb4ac23cc0) {
        domflag.var_98076e259d94a508 = var_1ae3629d8261fe61.var_24caf1be79593923;
        break;
      }
    }
  }

  if(!skipobjid) {
    domflag gameobjects::setvisibleteam("any", undefined, 1);
    domflag.onuse = &dompoint_onuse;
    domflag.onbeginuse = &dompoint_onusebegin;
    domflag.onuseupdate = &dompoint_onuseupdate;
    domflag.onenduse = &dompoint_onuseend;
    domflag.oncontested = &dompoint_oncontested;
    domflag.onuncontested = &dompoint_onuncontested;
    domflag.onunoccupied = &dompoint_onunoccupied;
    domflag.onpinnedstate = &dompoint_onpinnedstate;
    domflag.onunpinnedstate = &dompoint_onunpinnedstate;
    domflag.stompprogressreward = &dompoint_stompprogressreward;
  }

  domflag.nousebar = 1;
  domflag.id = "domFlag";
  domflag.claimgracetime = level.flagcapturetime * 1000;
  domflag.firstcapture = 1;
  domflag gameobjects::pinobjiconontriggertouch();
  domflag.var_2809cba8dafcf8cf = level.flagreinforcement;
  domflag.var_c95f5d841e441c5b = level.flagmodelhidden;

  if(domflag.var_2809cba8dafcf8cf) {
    domflag.reinforcementmax = domflag.usetime - 1;
    domflag.reinforcementstompscalar = level.reinforcementstompscalar;

    if(level.flagdecaytime > 0) {
      domflag.decayrate = domflag.usetime * level.framedurationseconds / level.flagdecaytime;
    }
  }

  tracestart = visuals[0].origin + (0, 0, 32);
  traceend = visuals[0].origin + (0, 0, -32);
  contentoverride = trace::create_contents(1, 1, 1, 1, 0, 1, 1);
  ignoreents = [];
  trace = trace::ray_trace(tracestart, traceend, ignoreents, contentoverride);
  offset = checkmapoffsets(domflag);
  domflag.baseeffectpos = trace["position"] + offset;
  upangles = vectortoangles(trace["normal"]);
  modifiedupangles = checkmapfxangles(domflag, upangles);
  domflag.baseeffectforward = anglesToForward(modifiedupangles);
  scriptable = spawn("script_model", domflag.baseeffectpos);
  scriptable setModel("dom_flag_scriptable");
  scriptable.angles = generateaxisanglesfromforwardvector(domflag.baseeffectforward, scriptable.angles);
  domflag.scriptable = scriptable;

  if(getdvarint(@ "hash_33af98c375b98d29") == 1) {
    var_1213eb89af5eb = trigger.origin + (0, 0, 20);
    vfxscriptable = spawnscriptable("mgl_dom_flag", var_1213eb89af5eb);
    vfxscriptable.angles = (90, 0, 0);
    vfxscriptable setscriptablepartstate("flag", "idle");
    domflag.vfxnamemod = vfxscriptable;
  } else {
    domflag.vfxnamemod = "";
  }

  domflag.noscriptable = 1;

  if(level.multiteambased) {
    domflag.noscriptable = 1;
  }

  domflag.flagmodel = spawn("script_model", domflag.baseeffectpos);
  domflag.flagmodel.angles = checkmapflagangles(domflag);

  if(!domflag.var_c95f5d841e441c5b) {
    domflag.flagmodel setModel(level.gametypebundle.var_834f51977cd32b4c ?? "military_dom_flag_neutral");

    if(domflag.flagmodel isscriptable()) {
      domflag.flagmodel setscriptablepartstate("flag", "idle");
    }
  }

  domflag.outlineent = domflag.flagmodel;
  domflag initializematchrecording();

  if(!skipobjid) {
    domflag domflag_setneutral();
  }

  return domflag;
}

function private function_ef4a7e25fb9986bf() {
  level waittill(#"prematch_done");
  gameobjects::allowuse("enemy");
}

function function_c18eb83275e643e7(zone) {
  if(isDefined(level.var_c18eb83275e643e7)) {
    zone[[level.var_c18eb83275e643e7]]();
  }
}

function removeobjective(domflag) {
  if(isDefined(domflag.flagmodel)) {
    domflag.flagmodel delete();
  }

  if(isDefined(domflag.scriptable)) {
    domflag.scriptable delete();
  }

  domflag gameobjects::deleteuseobject();
}

function getreservedobjid(objectivekey) {
  if(objectivekey == "_a") {
    reservedid = 0;
  } else if(objectivekey == "_b") {
    reservedid = 1;
  } else if(objectivekey == "_d") {
    reservedid = 3;
  } else if(objectivekey == "_e") {
    reservedid = 4;
  } else {
    reservedid = 2;
  }

  return reservedid;
}

function getcapturetype() {
  capturetype = "normal";

  if(level.capturetype == 2) {
    capturetype = "neutralize";
  } else if(level.capturetype == 3) {
    capturetype = "persistent";
  }

  return capturetype;
}

function checkmapflagangles(domflag) {
  angles = (0, 0, 0);
  return angles;
}

function checkmapoffsets(domflag) {
  offset = (0, 0, 0);
  return offset;
}

function checkmapfxangles(domflag, upangles) {
  angles = upangles;
  return angles;
}

function initializematchrecording() {
  if(isDefined(level.matchrecording_logevent)) {
    assert(isDefined(level.matchrecording_generateid), "<dev string:xb0>");
    self.logid = [[level.matchrecording_generateid]]();
    flagletter = "A";

    switch (self.objectivekey) {
      case #"hash_fac2c5f6bddd49bd":
        flagletter = "A";
        break;
      case #"hash_fac2c2f6bddd4504":
        flagletter = "B";
        break;
      case #"hash_fac2c3f6bddd4697":
        flagletter = "C";
        break;
      case #"hash_fac2c0f6bddd41de":
        flagletter = "D";
        break;
      case #"hash_fac2c1f6bddd4371":
        flagletter = "E";
        break;
      case #"hash_311010bc01bd3a0f":
        flagletter = "0";
        break;
      case #"hash_31100fbc01bd387c":
        flagletter = "1";
        break;
      case #"hash_311012bc01bd3d35":
        flagletter = "2";
        break;
      case #"hash_311011bc01bd3ba2":
        flagletter = "3";
        break;
      case #"hash_31100cbc01bd33c3":
        flagletter = "4";
        break;
      default:
        assertmsg("<dev string:xe2>" + self.script_label);
        break;
    }

    self.logeventflag = "FLAG_" + flagletter;
  }

  if(level.var_dc61a9eb0da4d624 ?? analyticslog::function_f432eaae9387e0e4()) {
    self.analyticslogid = analyticslog::getuniqueobjectid();
    self.analyticslogtype = "dom_flag" + self.objectivekey;
  }
}

function domflag_setneutral(keeppulse) {
  self notify(#"flag_neutral");

  if(utility::issharedfuncdefined(#"hash_40d67563347fab4d", #"hash_d824fa7d72609c65")) {
    [[utility::getsharedfunc(#"hash_40d67563347fab4d", #"hash_d824fa7d72609c65")]]();
  } else {
    gameobjects::setobjectivestatusicons(self.icons.iconneutral ?? level.iconneutral, undefined, undefined, undefined, 1);
  }

  gameobjects::setownerteam("neutral");
  function_98c658171dfa958e();
  thread updateflagstate("idle", istrue(keeppulse));

  if(isDefined(level.matchrecording_logevent) && isDefined(self.logid) && isDefined(self.logeventflag)) {
    [[level.matchrecording_logevent]](self.logid, undefined, self.logeventflag, self.visuals[0].origin[0], self.visuals[0].origin[1], gettime(), 0);
  }

  analyticslog::logevent_gameobject(self.analyticslogtype, self.analyticslogid, self.visuals[0].origin, -1, "neutral");
}

function dompoint_setcaptured(team, credit_player) {
  gameobjects::setownerteam(team);
  function_53dac00aa4dc7c59(team);

  if(isDefined(credit_player)) {
    credit_player notify(#"hash_9163c8759dc57628");
    self notify(#"capture", credit_player);
    self notify(#"assault", credit_player);
    credit_player notify(#"hash_e5641a09b9886df2", self.objectivekey);
  }

  friendlyicon = self.var_2809cba8dafcf8cf ? self.icons.var_16f8e815334af83b ?? level.var_16f8e815334af83b : self.icons.icondefending ?? level.icondefending;
  gameobjects::setobjectivestatusicons(friendlyicon, self.icons.iconcapture ?? level.iconcapture);

  if(game_utility::getgametype() == "btm") {
    level thread hud_message::updatematchstatushintforallplayers(self.ownerteam, #"flag_defend", #"flag_capture");
  }

  self.neutralized = 0;
  thread updateflagstate(team, 0, team);

  if(self.touchlist[team].size == 0 && isDefined(self.oldtouchlist)) {
    self.touchlist = self.oldtouchlist;
  }

  foreach(name in level.teamnamelist) {
    if(isDefined(self.assisttouchlist[name]) && name != team) {
      self.assisttouchlist[name] = [];
    }
  }

  if(level.usestrongholdscoring) {
    ownedflags = getteamflagcount(team);

    if(ownedflags == level.flagsrequiredtoscore) {
      dialog::statusdialog("friendly_scoring", team);
      dialog::statusdialog("enemy_scoring", team_utility::getotherteam(team));
    }
  }

  if(isDefined(credit_player) && (!isagent(credit_player) || gameobjects::function_e17a356e69f57699(credit_player))) {
    thread function_800ad8847b209fee(self.touchlist[team], credit_player, team);
  }

  if(isDefined(level.matchrecording_logevent)) {
    [[level.matchrecording_logevent]](self.logid, undefined, self.logeventflag, self.visuals[0].origin[0], self.visuals[0].origin[1], gettime(), team == "allies" ? 1 : 2);
  }

  analyticslog::logevent_gameobject(self.analyticslogtype, self.analyticslogid, self.visuals[0].origin, -1, "captured_" + team);
}

function dompoint_onuse(credit_player, team = credit_player.team) {
  if(self.var_2809cba8dafcf8cf) {
    if(self.ownerteam == team) {
      if(!self.reinforced) {
        self.reinforced = 1;

        if(self.decayrate > 0) {
          thread gameobjects::useobjectdecay(team);
        }
      }

      self.curprogress = self.reinforcementmax;
      self.teamprogress[self.ownerteam] = self.curprogress;
      return;
    } else {
      gameobjects::allowuse("any");
    }
  }

  oldteam = gameobjects::getownerteam();
  self.oldteam = oldteam;
  objidpoolmanager::objective_set_progress(self.objidnum, 0);
  objidpoolmanager::objective_show_progress(self.objidnum, 0);
  self.capturetime = gettime();
  self.neutralized = 0;

  if(level.flagneutralization) {
    ownerteam = gameobjects::getownerteam();

    if(ownerteam == "neutral") {
      dompoint_setcaptured(team, credit_player);

      if(isDefined(self.var_13edf71915945035)) {
        [[self.var_13edf71915945035]](credit_player);
      }
    } else {
      thread domflag_setneutral(1);
      self.visuals[0] namespace_26d230c726563961::function_6dac8db778849e61(#"hash_4f047ea7e601fbf", ownerteam);
      level.lastcaptime = gettime();
      thread giveflagassistedcapturepoints(self.touchlist[team]);
      self.neutralized = 1;
    }
  } else {
    dompoint_setcaptured(team, credit_player);

    if(isDefined(self.var_13edf71915945035)) {
      [[self.var_13edf71915945035]](credit_player);
    }
  }

  if(!self.neutralized && !isDefined(self.var_afd27c854d46782e)) {
    announcementextradata = 3;

    if(self.objectivekey == "_a") {
      announcementextradata = 1;
    } else if(self.objectivekey == "_b") {
      announcementextradata = 2;
    } else if(self.objectivekey == "_d") {
      announcementextradata = 4;
    } else if(self.objectivekey == "_e") {
      announcementextradata = 5;
    }

    if(isDefined(credit_player) && !isagent(credit_player)) {
      codcaster_utils::function_3038b6eafc46c037(21, team, credit_player getentitynumber(), announcementextradata);
    }

    if(isDefined(level.onobjectivecomplete)) {
      [[level.onobjectivecomplete]]("dompoint", self.objectivekey, credit_player, team, oldteam, self);
    }
  }

  self.var_afd27c854d46782e = undefined;
  self.firstcapture = 0;
  function_c18eb83275e643e7(self);
}

function dompoint_onusebegin(player) {
  ownerteam = gameobjects::getownerteam();
  player.isonobjective = 1;
  self.neutralizing = level.flagneutralization && ownerteam != "neutral";
  objidpoolmanager::objective_show_progress(self.objidnum, 1);

  if(self.neutralizing) {
    if(ownerteam != player.team) {
      objectivestate = getdomneutralizeomnvarvalue();
    } else {
      objectivestate = 0;
    }
  } else if(ownerteam != player.team) {
    objectivestate = 1;
  } else {
    objectivestate = 0;
  }

  if(isPlayer(player)) {
    player setclientomnvar("ui_objective_pinned_text_param", objectivestate);
  }

  if(!isDefined(self.statusnotifytime)) {
    self.statusnotifytime = gettime();
  }

  if(!self.neutralized && self.statusnotifytime > self.statusnotifytime + 5000) {
    self.didstatusnotify = 0;
    self.statusnotifytime = gettime();
  }

  usetime = level.flagcapturetime;

  if(level.flagneutralization && !self.firstcapture) {
    usetime = level.var_e56cac0580f1c92c;
    gameobjects::setusetime(usetime, 1);
  } else if(isDefined(self.prevusetime)) {
    usetime = self.prevusetime;
    gameobjects::setusetime(self.prevusetime);
  }

  if(getdvarint(@ "hash_4753586a2ac8718f", 0) == 1) {
    self.useratemultiplier = player getclientomnvar("ui_voxel_head_size");
  }

  if(usetime > 0) {
    self.prevownerteam = team_utility::getotherteam(player.team);
    updateflagcapturestate(player.team);

    if(utility::issharedfuncdefined(#"hash_a6619fd2a3c21adc", #"hash_5ee1271a3e3fc202")) {
      [[utility::getsharedfunc(#"hash_a6619fd2a3c21adc", #"hash_5ee1271a3e3fc202")]](player);
    } else {
      gameobjects::setobjectivestatusicons(self.icons.iconlosing ?? level.iconlosing, self.icons.icontaking ?? level.icontaking);
    }
  }

  if(level.hideenemyfobs) {
    if(player.team != ownerteam) {
      gameobjects::setvisibleteam("any");
    }
  }

  function_c18eb83275e643e7(self);
}

function dompoint_onuseupdate(team, progress, change, capplayer) {
  objidpoolmanager::function_84651f3f2873ee19(self.objidnum, team);
  ownerteam = gameobjects::getownerteam();

  if(!self.stalemate && !self.capblocked && progress < 1 && !level.gameended && !game_utility_mp::isanymlgmatch()) {
    if(utility::issharedfuncdefined(#"hash_a6619fd2a3c21adc", #"hash_6dd488d05199686c")) {
      utility::callsharedfunc(#"hash_a6619fd2a3c21adc", #"hash_6dd488d05199686c", team, progress, capplayer);
    } else {
      function_de622032224cefd1(progress, team);
    }
  }

  if(level.capturesegments) {
    var_a38be239d50f19de = 0;

    for(i = 0; i < level.capturesegments; i++) {
      if(!isDefined(self.segmentupdate)) {
        self.segmentupdate = 0;
      }

      segmentprogress = (i + 1) / level.capturesegments;

      if(progress >= segmentprogress && self.segmentupdate <= i) {
        self.segmentupdate = i + 1;
        var_a38be239d50f19de = 1;
      }
    }

    if(var_a38be239d50f19de) {
      foreach(struct in self.touchlist[team]) {
        player = struct.player;

        if(self.segmentupdate != level.capturesegments) {
          player thread rank::scoreeventpopup(#"segment_captured");
          player notify(#"segment_captured");

          if(gameobjects::function_e17a356e69f57699(player)) {
            player.owner setclientomnvar("ui_segment_captured", self.segmentupdate);
          } else {
            player setclientomnvar("ui_segment_captured", self.segmentupdate);
          }
        }

        player codcasterclientmatchdata::function_8ecc753b54a5740f(8, 1);
      }

      if(isDefined(self.var_c054f1da22a3a72a)) {
        self[[self.var_c054f1da22a3a72a]](team, capplayer, self.segmentupdate);
      }

      if(self.segmentupdate != level.capturesegments) {
        segmentid = 2;

        if(self.objectivekey == "_a") {
          segmentid = 1;
        }

        codcaster_utils::function_3038b6eafc46c037(23, team, capplayer getentitynumber(), segmentid);
      }

      telemetry_data = spawnStruct();
      telemetry_data.objective_entity = self;
      telemetry_data.credit_player = capplayer;
      telemetry_utils::function_af2d366f9522f76f("callback_objective_state_changed", telemetry_data);
    }
  }

  if(progress > 0 && change && !self.didstatusnotify) {
    if(isDefined(self.objectivekey) || !level.var_4a5de2a2eae8e2b0) {
      if(ownerteam == "neutral") {
        if(level.flagcapturetime > 0.05) {
          dialog::statusdialog("securing" + (self.var_98076e259d94a508 ?? self.objectivekey), team);
          var_4ee838025213e3dc = isDefined(level.objectives) && level.objectives.size == 3 && !level.ingraceperiod;
          var_b617e7b2d7aeb3d5 = isDefined(level.objectives) && level.objectives.size == 5 && (self.objectivekey == "_b" || self.objectivekey == "_c" || self.objectivekey == "_d");

          if(var_4ee838025213e3dc || var_b617e7b2d7aeb3d5) {
            otherteam = team_utility::getotherteam(team);
            dialog::statusdialog("losing" + (self.var_98076e259d94a508 ?? self.objectivekey), otherteam);
          }
        }
      } else if(level.flagcapturetime > 0.05 && (!self.var_2809cba8dafcf8cf || team != ownerteam)) {
        if(function_3e4359c70d90ca13(team)) {
          dialog::statusdialog(#"hash_2c21297e7650d68c", ownerteam);
          dialog::statusdialog(#"hash_7141bb476a58b2be", team);

          foreach(flag in level.objectives) {
            flag.didstatusnotify = 1;
          }
        } else {
          dialog::statusdialog("losing" + (self.var_98076e259d94a508 ?? self.objectivekey), ownerteam);
          dialog::statusdialog("securing" + (self.var_98076e259d94a508 ?? self.objectivekey), team);
        }
      }
    }

    self.didstatusnotify = 1;
  }

  function_c18eb83275e643e7(self);
}

function function_3e4359c70d90ca13(attackingteam) {
  foreach(flag in level.objectives) {
    if(flag.isunoccupied || flag.stalemate || !(flag.lastprogressteam == attackingteam) || level.var_3be9a1b658ae8cda > 0) {
      return false;
    }
  }

  return true;
}

function dompoint_onuseend(team, player, success) {
  if(isPlayer(player)) {
    player setclientomnvar("ui_objective_pinned_text_param", 0);
  }

  if(level.gametypebundle.var_92077063b6317032) {
    thread function_ac0067bf9a2ec6c1();
  }

  if(isDefined(player)) {
    player.isonobjective = 0;
  }

  ownerteam = gameobjects::getownerteam();

  if(ownerteam == "neutral") {
    if(utility::issharedfuncdefined(#"hash_40d67563347fab4d", #"hash_d824fa7d72609c65")) {
      [[utility::getsharedfunc(#"hash_40d67563347fab4d", #"hash_d824fa7d72609c65")]]();
    } else {
      gameobjects::setobjectivestatusicons(self.icons.iconneutral ?? level.iconneutral);
    }

    thread updateflagstate("idle", 0);
  } else {
    if(utility::issharedfuncdefined(#"hash_1cf9f03cfa3cf394", #"hash_eb206fa0ea79a96")) {
      [[utility::getsharedfunc(#"hash_1cf9f03cfa3cf394", #"hash_eb206fa0ea79a96")]]();
    } else {
      gameobjects::setobjectivestatusicons(self.icons.icondefend ?? level.icondefend, self.icons.iconcapture ?? level.iconcapture);
    }

    thread updateflagstate(ownerteam, 0);
  }

  if(!success) {
    self.neutralized = 0;
  }

  function_c18eb83275e643e7(self);
}

function function_35288bf4ad0690c() {
  foreach(flag in level.objectives) {
    if(!flag.stalemate) {
      return false;
    }
  }

  return true;
}

function dompoint_oncontested() {
  self.contestedtime = gettime();
  gameobjects::setobjectivestatusicons(self.icons.iconcontested ?? level.iconcontested);
  objidpoolmanager::objective_set_progress_team(self.objidnum, undefined);
  thread updateflagstate("contested", 0);
  thread oncontested_playsoundatpos(self.trigger.origin, #"hash_d56f1d46a102937a", 2.8);

  if(level.gametypebundle.var_92077063b6317032) {
    thread function_ac0067bf9a2ec6c1();
  }

  if(level.gametypebundle.var_5fec0bea1f3da71) {
    self notify(#"hash_8202753dc71a29c3");
  }

  ownerteam = gameobjects::getownerteam();

  if(ownerteam == "neutral") {
    notifyteam = self.claimteam;
  } else {
    notifyteam = ownerteam;
  }

  if(isDefined(self.iconname)) {
    if(function_35288bf4ad0690c()) {
      dialog::statusdialog(#"defending_contested_all", notifyteam);
      dialog::statusdialog(#"attacking_contested_all", team_utility::getotherteam(notifyteam));
    } else {
      dialog::statusdialog("defending_contested" + self.iconname, notifyteam);
      dialog::statusdialog("attacking_contested" + self.iconname, team_utility::getotherteam(notifyteam));
    }
  }

  objidpoolmanager::function_84651f3f2873ee19(self.objidnum, "neutral");
  function_c18eb83275e643e7(self);
}

function dompoint_onuncontested(lastclaimteam) {
  if(level.flagneutralization && !self.firstcapture) {
    gameobjects::setusetime(level.flagcapturetime * 0.5);
  }

  ownerteam = gameobjects::getownerteam();

  if(ownerteam == "neutral") {
    if(lastclaimteam != "none") {
      objidpoolmanager::objective_set_progress_team(self.objidnum, lastclaimteam);
    } else if(isDefined(self.lastprogressteam)) {
      objidpoolmanager::objective_set_progress_team(self.objidnum, self.lastprogressteam);
    }
  } else {
    objidpoolmanager::objective_set_progress_team(self.objidnum, team_utility::getotherteam(ownerteam));
  }

  if(lastclaimteam == "none" && ownerteam == "neutral") {
    if(utility::issharedfuncdefined(#"hash_40d67563347fab4d", #"hash_d824fa7d72609c65")) {
      [[utility::getsharedfunc(#"hash_40d67563347fab4d", #"hash_d824fa7d72609c65")]]();
    } else {
      gameobjects::setobjectivestatusicons(self.icons.iconneutral ?? level.iconneutral);
    }

    self.didstatusnotify = 0;
  } else if(isDefined(level.var_6acc53d8aaa7d1e3)) {
    self thread[[level.var_6acc53d8aaa7d1e3]](ownerteam, lastclaimteam);
  } else if(utility::issharedfuncdefined(#"hash_1cf9f03cfa3cf394", #"hash_eb206fa0ea79a96")) {
    [[utility::getsharedfunc(#"hash_1cf9f03cfa3cf394", #"hash_eb206fa0ea79a96")]]();
  } else {
    gameobjects::setobjectivestatusicons(self.icons.icondefend ?? level.icondefend, self.icons.iconcapture ?? level.iconcapture);
  }

  self.contestedtime = undefined;
  flagstate = ownerteam == "neutral" ? "idle" : ownerteam;
  thread updateflagstate(flagstate, 0);
  objidpoolmanager::function_84651f3f2873ee19(self.objidnum, "neutral");
  thread onuncontested_playsoundatpos(self.trigger.origin, #"hash_b3d5c9bad6c5ceb", 2.8);

  if(level.gametypebundle.var_92077063b6317032) {
    thread function_ac0067bf9a2ec6c1();
  }

  function_c18eb83275e643e7(self);
}

function function_de622032224cefd1(progress, team) {
  if(!isDefined(self.lastsfxplayedtime)) {
    self.lastsfxplayedtime = gettime();
  }

  otherteam = team_utility::getotherteam(team);

  if(self.lastsfxplayedtime + 995 < gettime()) {
    self.lastsfxplayedtime = gettime();
    progress = int(floor(progress * 10));
    var_8eb35fb703d61a67 = "shared_obj_capturing_tick_0" + progress;

    if(level.gametypebundle.var_92077063b6317032) {
      thread function_171000b4e9b66c33(progress);
    }

    if(level.gametypebundle.var_855b8e35bccbcf29) {
      if(self.owner != team) {
        var_d6e4ee0539bd45d7 = var_8eb35fb703d61a67 + "_neg";
        self.visuals[0] namespace_26d230c726563961::function_6dac8db778849e61(var_8eb35fb703d61a67, team);
        self.visuals[0] namespace_26d230c726563961::function_6dac8db778849e61(var_d6e4ee0539bd45d7, otherteam);
      }

      return;
    }

    self.visuals[0] namespace_26d230c726563961::function_6dac8db778849e61(var_8eb35fb703d61a67, team);
  }
}

function function_171000b4e9b66c33(progress) {
  if(!self.var_5488028bd3140f73) {
    self.var_5488028bd3140f73 = 0;
  }

  if(level.gametypebundle.var_679e331ce06ae75e) {
    self.visuals[0] function_70576dbab4f88e19(level.gametypebundle.var_679e331ce06ae75e, progress);
  }

  if(self.var_5488028bd3140f73 == 0) {
    self.visuals[0] namespace_26d230c726563961::function_8219c402fc8c37a3("shared_obj_capturing_lp");
    self.var_5488028bd3140f73 = 1;
  }
}

function function_ac0067bf9a2ec6c1() {
  if(!self.var_5488028bd3140f73) {
    return;
  }

  if(self.var_5488028bd3140f73 == 1) {
    self.visuals[0] namespace_26d230c726563961::function_9d2677406f9212a5("shared_obj_capturing_lp");
    self.var_5488028bd3140f73 = 0;
  }
}

function function_61f5c7ff08767888(team) {
  self notify(#"hash_20772615e2071833");
  self endon(#"hash_20772615e2071833");
  self endon(#"hash_8202753dc71a29c3");
  level endon(#"game_ended");
  otherteam = team_utility::getotherteam(team);

  while(true) {
    if(self.curprogress == 0) {
      break;
    }

    self.visuals[0] namespace_26d230c726563961::function_6dac8db778849e61("shared_obj_clearing_tick", team);
    self.visuals[0] namespace_26d230c726563961::function_6dac8db778849e61("shared_obj_clearing_tick", otherteam);
    wait 0.995;
  }
}

function dompoint_onunoccupied() {
  ownerteam = gameobjects::getownerteam();

  if(ownerteam == "neutral") {
    if(utility::issharedfuncdefined(#"hash_40d67563347fab4d", #"hash_d824fa7d72609c65")) {
      [[utility::getsharedfunc(#"hash_40d67563347fab4d", #"hash_d824fa7d72609c65")]]();
    } else {
      gameobjects::setobjectivestatusicons(self.icons.iconneutral ?? level.iconneutral);
    }
  } else if(utility::issharedfuncdefined(#"hash_1cf9f03cfa3cf394", #"hash_eb206fa0ea79a96")) {
    [[utility::getsharedfunc(#"hash_1cf9f03cfa3cf394", #"hash_eb206fa0ea79a96")]]();
  } else {
    gameobjects::setobjectivestatusicons(self.icons.icondefend ?? level.icondefend, self.icons.iconcapture ?? level.iconcapture);
  }

  self.didstatusnotify = 0;
  objidpoolmanager::function_84651f3f2873ee19(self.objidnum, "neutral");
}

function dompoint_onpinnedstate(player) {
  if(self.ownerteam != "neutral" && self.numtouching[self.ownerteam] && !self.stalemate) {
    var_cb110530e0fe11f = 0;

    if(isDefined(self.segmentupdate)) {
      lockedprogress = self.usetime * self.segmentupdate / level.capturesegments;
      var_cb110530e0fe11f = self.teamprogress[self.lastprogressteam] <= lockedprogress;
    }

    if(isDefined(self.lastprogressteam) && self.lastprogressteam != self.claimteam && self.teamprogress[self.lastprogressteam] > 0 && self.teamprogress[self.claimteam] == 0 && !var_cb110530e0fe11f) {
      gameobjects::setobjectivestatusicons(self.icons.iconclearing ?? level.iconclearing, self.icons.iconcapture ?? level.iconcapture);

      if(player.team == self.ownerteam) {
        objidpoolmanager::function_9d3f184285ca25e4(&"mp_ingame_only/obj_clearing_caps", player);

        if(level.gametypebundle.var_5fec0bea1f3da71) {
          thread function_61f5c7ff08767888(player.team);
        }
      }
    } else {
      friendlyicon = self.var_2809cba8dafcf8cf ? self.icons.var_16f8e815334af83b ?? level.var_16f8e815334af83b : self.icons.icondefending ?? level.icondefending;
      gameobjects::setobjectivestatusicons(friendlyicon, self.icons.iconcapture ?? level.iconcapture);

      if(player.team == self.ownerteam) {
        objidpoolmanager::function_9d3f184285ca25e4(&"mp_ingame_only/obj_defending_caps", player);
      }
    }
  }

  function_c18eb83275e643e7(self);
}

function dompoint_onunpinnedstate(player) {
  if(!self.stalemate) {
    if(self.isunoccupied && (self.ownerteam != "neutral" || self.lastclaimteam != "neutral")) {
      if(utility::issharedfuncdefined(#"hash_1cf9f03cfa3cf394", #"hash_eb206fa0ea79a96")) {
        [[utility::getsharedfunc(#"hash_1cf9f03cfa3cf394", #"hash_eb206fa0ea79a96")]]();
      } else {
        gameobjects::setobjectivestatusicons(self.icons.icondefend ?? level.icondefend, self.icons.iconcapture ?? level.iconcapture);
      }
    }
  }

  if(level.gametypebundle.var_5fec0bea1f3da71) {
    self notify(#"hash_8202753dc71a29c3");
  }

  function_c18eb83275e643e7(self);
}

function function_759196e1bdad8cfc(team) {
  if(self.var_2809cba8dafcf8cf) {
    if(isDefined(self.ownerteam) && self.ownerteam != "neutral" && team != self.ownerteam) {
      self.reinforced = 0;
      self notify(#"hash_f7b4b7d01e743143");
    }
  }
}

function dompoint_stompprogressreward(player) {
  if(gameobjects::function_e17a356e69f57699(player)) {
    player.owner thread points::doscoreevent(#"obj_prog_defend_capture_bot");
  } else if(isDefined(player)) {
    player events::function_a7d373228760063b();

    if(isDefined(self.entnum) && player.defenderskilled[self.entnum] >= 2) {
      player thread points::doscoreevent(#"hash_d0f5c98414382d61");
      player.defenderskilled[self.entnum] = 0;
    }
  }

  gameobjects::setobjectivestatusicons(self.icons.icondefending ?? level.icondefending, self.icons.iconcapture ?? level.iconcapture);

  if(isDefined(player)) {
    objidpoolmanager::function_9d3f184285ca25e4(&"mp_ingame_only/obj_defending_caps", player);
    player namespace_26d230c726563961::playlocalsoundfx(#"hash_5125eb00c212d734");
  }
}

function function_13edf71915945035() {
  tstartoffset = 20;
  var_2b71db98eef20ee8 = 600;
  origin = self.flagmodel.origin;
  tstart = origin + (0, 0, tstartoffset);
  tend = origin + (0, 0, var_2b71db98eef20ee8);
  contentoverride = trace::create_contents(0, 1, 1, 1, 0, 1, 1);
  ignoreents = [];
  ignoreents = level.players;
  ignoreents[ignoreents.size] = self.flagmodel;
  trace = trace::ray_trace(tstart, tend, ignoreents, contentoverride, 0);

  if(isPlayer(trace["entity"])) {
    trace["entity"] = undefined;
  }

  if(isDefined(trace["entity"]) && trace["entity"].code_classname == "script_vehicle") {
    ignoreents[ignoreents.size] = trace["entity"];
    trace = trace::ray_trace(tstart, tend, ignoreents, contentoverride, 0);
  }

  if(trace["fraction"] != 1) {
    tstartoffset = 4000;
    var_2b71db98eef20ee8 = 20;
    origin = self.flagmodel.origin;
    tstart = origin + (0, 0, tstartoffset);
    tend = origin + (0, 0, var_2b71db98eef20ee8);
    contentoverride = trace::create_contents(0, 1, 1, 1, 0, 1, 1);
    ignoreents = [];
    ignoreents = level.players;
    ignoreents[ignoreents.size] = self.flagmodel;
    trace = trace::ray_trace(tstart, tend, ignoreents, contentoverride, 0);

    if(isPlayer(trace["entity"])) {
      trace["entity"] = undefined;
    }

    if(isDefined(trace["entity"]) && trace["entity"].code_classname == "script_vehicle") {
      ignoreents[ignoreents.size] = trace["entity"];
      trace = trace::ray_trace(tstart, tend, ignoreents, contentoverride, 0);
    }

    if(trace["fraction"] != 1) {
      playFX(level.gos_fx["gos_fireworks"], trace["position"]);
      playFX(level.gos_fx["gos_fireworks"], trace["position"], anglesToForward(self.flagmodel.angles) + (-10, -10, 0));
      playFX(level.gos_fx["gos_fireworks"], trace["position"], anglesToForward(self.flagmodel.angles) + (10, 10, 0));
      level thread common::function_fe04807712ae0304(trace["position"]);
    }

    return;
  }

  playFX(level.gos_fx["gos_fireworks"], origin);
  playFX(level.gos_fx["gos_fireworks"], origin, anglesToForward(self.flagmodel.angles) + (-10, -10, 0));
  playFX(level.gos_fx["gos_fireworks"], origin, anglesToForward(self.flagmodel.angles) + (10, 10, 0));
  level thread common::function_fe04807712ae0304(origin);
}

function dompoint_setupflagmodels() {
  game["flagmodels"] = [];
  game["flagmodels"]["neutral"] = "prop_flag_neutral";
}

function updateflagstate(state, keeppulse, ownerteam) {
  self notify(#"hash_89d071c9fa9b8613");
  self endon(#"hash_89d071c9fa9b8613");

  if(isDefined(ownerteam) && !self.var_c95f5d841e441c5b) {
    if(getdvarint(@ "hash_33af98c375b98d29") == 1) {
      if(ownerteam == "allies") {
        self.flagmodel setModel("military_dom_flag_west");
        self.vfxnamemod setscriptablepartstate("flag", "allies");
      } else if(ownerteam == "axis") {
        self.flagmodel setModel("military_dom_flag_east");
        self.vfxnamemod setscriptablepartstate("flag", "axis");
      } else {
        self.flagmodel setModel("military_dom_flag_neutral");
        self.vfxnamemod setscriptablepartstate("flag", "idle");
      }
    } else if(!isDefined(level.gametypebundle.var_f5aa48dc14c98203)) {
      if(ownerteam == "allies") {
        self.flagmodel setModel(level.gametypebundle.var_2c36988efe2e833 ?? "military_dom_flag_west");
      } else if(ownerteam == "axis") {
        self.flagmodel setModel(level.gametypebundle.var_a5e47e320e7e02f6 ?? "military_dom_flag_east");
      } else {
        self.flagmodel setModel(level.gametypebundle.var_834f51977cd32b4c ?? "military_dom_flag_neutral");
      }
    }
  }

  if(isDefined(self.noscriptable)) {
    return;
  }

  while(!isDefined(self.scriptable)) {
    waitframe();
  }

  if(game_utility::getgametype() == "defcon") {
    return;
  }

  if(game_utility::getgametype() == "arm" || game_utility::getgametype() == "conflict") {
    return;
  }

  if(isDefined(self.scriptable)) {
    if(state == "off") {
      setdomscriptablepartstate("flag", state);
    } else {
      setdomscriptablepartstate("flag", state, self.vfxnamemod);
    }

    if(!keeppulse) {
      setdomscriptablepartstate("pulse", "off");
    }
  }

  function_c18eb83275e643e7(self);
}

function setdomscriptablepartstate(part, state, statemod) {
  if(!isDefined(self.scriptable)) {
    return;
  }

  if(isDefined(level.setdomscriptablepartstatefunc)) {
    if([[level.setdomscriptablepartstatefunc]](part, state, statemod)) {
      return;
    }
  }

  if(isDefined(statemod)) {
    state += statemod;
  }

  self.scriptable setscriptablepartstate(part, state);
}

function updateflagcapturestate(state) {
  if(isDefined(self.noscriptable)) {
    return;
  }

  if(game_utility::getgametype() != "arm" && game_utility::getgametype() != "conflict" && game_utility::getgametype() != "defcon") {
    if(isDefined(self.scriptable)) {
      setdomscriptablepartstate("pulse", state, self.vfxnamemod);
    }
  }
}

function ondisconnect() {
  self waittill(#"disconnect");

  foreach(effect in self._domflageffect) {
    if(isDefined(effect)) {
      effect delete();
    }
  }

  foreach(pulseeffect in self._domflagpulseeffect) {
    if(isDefined(pulseeffect)) {
      pulseeffect delete();
    }
  }
}

function giveflagassistedcapturepoints(touchlist) {
  level endon(#"game_ended");
  players_touching = getarraykeys(touchlist);

  for(index = 0; index < players_touching.size; index++) {
    player = touchlist[players_touching[index]].player;
    var_c92a6378b3d76d77 = touchlist[players_touching[index]].player;

    if(!isDefined(player)) {
      continue;
    }

    if(isDefined(player.owner)) {
      player = player.owner;
    }

    if(!isPlayer(player)) {
      continue;
    }

    if(level.flagneutralization) {
      if(gameobjects::function_e17a356e69f57699(var_c92a6378b3d76d77)) {
        player thread rank::scoreeventpopup(#"neutralized_capture_bot");
      } else {
        player thread rank::function_d2aa8986c506e985(#"neutralized");
      }
    } else if(gameobjects::function_e17a356e69f57699(var_c92a6378b3d76d77)) {
      player thread rank::scoreeventpopup(#"capture_capture_bot");
    } else {
      player thread rank::function_d2aa8986c506e985(#"capture");
    }

    if(gameobjects::function_e17a356e69f57699(var_c92a6378b3d76d77)) {
      player thread points::doscoreevent(#"mode_dom_neutralized_capture_bot");
    } else {
      player thread points::doscoreevent(#"mode_dom_neutralized");
    }

    if(isDefined(level.var_f0e13be5ddad6cd1)) {
      player[[level.var_f0e13be5ddad6cd1]](player);
    }

    wait 0.05;
  }
}

function function_800ad8847b209fee(touchlist, credit_player, team) {
  level endon(#"game_ended");
  first_player = credit_player;

  if(isDefined(first_player.owner)) {
    first_player = first_player.owner;
  }

  level.lastcaptime = gettime();
  level.playholdtwovo = 1;

  if(isPlayer(first_player)) {
    if(level.gametypebundle.var_4604a4307c97de29) {
      level thread hud_util::teamplayercardsplash("callout_securedposition", first_player);
    } else {
      level thread hud_util::teamplayercardsplash("callout_securedposition" + self.objectivekey, first_player);
    }

    telemetry_data = spawnStruct();
    telemetry_data.player = first_player;
    telemetry_data.eventname = "capture";
    telemetry_data.position = first_player.origin;
    telemetry_utils::function_af2d366f9522f76f("callback_on_game_event", telemetry_data);
  }

  if(self.firstcapture == 1) {
    isneutral = 1;
  } else {
    isneutral = 0;
  }

  if(isDefined(touchlist)) {
    players_touching = getarraykeys(touchlist);

    for(index = 0; index < players_touching.size; index++) {
      player = touchlist[players_touching[index]].player;
      var_732a274f9955b037 = 0;

      if(isDefined(player.owner)) {
        if(gameobjects::function_e17a356e69f57699(player) && !arraycontains(players_touching, player.owner)) {
          var_732a274f9955b037 = 1;
          player callback::callback(#"hash_a4b2d4dcbb4cda95", {
            #capturebot: player
          });
        }

        player = player.owner;
      }

      if(!isPlayer(player)) {
        continue;
      }

      player setcapturestats();
      givecaptureawards(player, isneutral, 0, var_732a274f9955b037);

      if(isDefined(level.var_f0e13be5ddad6cd1)) {
        player[[level.var_f0e13be5ddad6cd1]](player);
      }

      objidpoolmanager::function_9d3f184285ca25e4(&"mp_ingame_only/obj_defending_caps", player);
      wait 0.05;
    }

    if(isDefined(self.assisttouchlist)) {
      if(self.assisttouchlist[team].size > 0) {
        var_e1fea56171575e06 = getarraykeys(self.assisttouchlist[team]);

        foreach(id in players_touching) {
          foreach(assistid in var_e1fea56171575e06) {
            if(assistid == id) {
              self.assisttouchlist[team][assistid] = undefined;
            }
          }
        }
      }

      if(self.assisttouchlist[team].size > 0) {
        thread giveflagcaptureassistxp(team, isneutral);
      }
    }
  }
}

function giveflagcaptureassistxp(team, isneutral) {
  level endon(#"game_ended");
  var_e1fea56171575e06 = getarraykeys(self.assisttouchlist[team]);

  if(var_e1fea56171575e06.size > 0) {
    for(index = 0; index < var_e1fea56171575e06.size; index++) {
      var_579594a526a2bc81 = self.assisttouchlist[team][var_e1fea56171575e06[index]];
      var_732a274f9955b037 = istrue(var_579594a526a2bc81.var_6bb8fd38a10ae39b);

      if(var_732a274f9955b037) {
        if(isDefined(var_579594a526a2bc81.owner)) {
          player = var_579594a526a2bc81.owner;

          if(gameobjects::function_e17a356e69f57699(player)) {
            var_732a274f9955b037 = 1;
          }
        } else {
          player = undefined;
        }
      } else {
        player = var_579594a526a2bc81.player;
      }

      if(isDefined(player)) {
        player setcapturestats();
        givecaptureawards(player, isneutral, 1, var_732a274f9955b037);

        if(isDefined(level.var_f0e13be5ddad6cd1)) {
          player[[level.var_f0e13be5ddad6cd1]](player);
        }
      }

      self.assisttouchlist[team][var_e1fea56171575e06[index]] = undefined;
      wait 0.05;
    }
  }
}

function givecaptureawards(player, isneutral, isassist, var_386f7bc4a0d1f241) {
  givestreakpoint = 0;
  awardtype = #"";

  if(isassist && !level.gamemodebundle.var_9a091b8fbf3b4e70) {
    if(var_386f7bc4a0d1f241) {
      awardtype = #"capture_assist_capture_bot";
    } else {
      player thread rank::function_d2aa8986c506e985(#"capture_assist");
      awardtype = #"mode_dom_secure_assist";
    }
  } else if(isneutral) {
    isarm = game_utility::getgametype() == "arm" || game_utility::getgametype() == "conflict" || game_utility::getgametype() == "gwai";
    ismidpoint = !isarm && self.objectivekey == "_b" || isarm && self.objectivekey == "_c";
    var_b59d802ee604b141 = isarm && (self.objectivekey == "_b" || self.objectivekey == "_d");

    if(ismidpoint) {
      if(isarm) {
        if(var_386f7bc4a0d1f241) {
          awardtype = #"neutral_capture_capture_bot";
        } else {
          player thread rank::function_d2aa8986c506e985(#"neutral_capture");
          awardtype = #"mode_arm_secure_mid";
        }
      } else if(var_386f7bc4a0d1f241) {
        awardtype = #"neutral_b_capture_capture_bot";
      } else {
        player thread rank::function_d2aa8986c506e985(#"neutral_b_capture", self.objectivekey);
        awardtype = #"mode_dom_secure_b";
        player thread smoke_grenade::function_99543ad5d551cdb5();
      }
    } else if(var_b59d802ee604b141) {
      if(var_386f7bc4a0d1f241) {
        awardtype = #"neutral_capture_capture_bot";
      } else {
        player thread rank::function_d2aa8986c506e985(#"neutral_capture");
        awardtype = #"mode_arm_secure_outer_mid";
      }
    } else if(isarm) {
      if(var_386f7bc4a0d1f241) {
        awardtype = #"neutral_capture_capture_bot";
      } else {
        player thread rank::function_d2aa8986c506e985(#"neutral_capture");
        awardtype = #"mode_arm_secure_outer";
      }
    } else if(var_386f7bc4a0d1f241) {
      awardtype = #"neutral_capture_capture_bot";
    } else {
      player thread rank::function_d2aa8986c506e985(#"neutral_capture", self.objectivekey);
      awardtype = #"mode_dom_secure_neutral";
      player thread smoke_grenade::function_99543ad5d551cdb5();
    }
  } else if(level.flagneutralization) {
    if(var_386f7bc4a0d1f241) {
      awardtype = #"capture_capture_bot";
    } else {
      player thread rank::function_d2aa8986c506e985(#"capture");
      awardtype = #"mode_dom_neutralized_cap";
    }
  } else if(var_386f7bc4a0d1f241) {
    awardtype = #"capture_capture_bot";
  } else {
    player thread rank::function_d2aa8986c506e985(#"capture", self.objectivekey);
    awardtype = #"mode_dom_secure";
    player thread smoke_grenade::function_99543ad5d551cdb5();
  }

  player thread points::doscoreevent(awardtype);

  if(givestreakpoint) {
    player killstreaks::givestreakpoints(#"capture", 1, 0);
  }
}

function setcapturestats() {
  if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(self))) {
    if(isDefined(self.leaderboarddata["captures"])) {
      self.leaderboarddata["captures"] = self.leaderboarddata["captures"] + 1;
    }

    if(isDefined(level.leaderboardfunc["captures"])) {
      [[level.leaderboardfunc["captures"]]](self, 1);
    }

    assert(isint(1) || isfloat(1), "<dev string:xfc>");

    if(isDefined(self.pers["captures"])) {
      self.pers["captures"] = self.pers["captures"] + 1;
    }
  }

  if(isDefined(self.pers["captures"])) {
    persistence::statsetchild("round", "captures", self.pers["captures"]);

    if(game_utility::getgametype() != "arena") {
      stats::setextrascore0(self.pers["captures"], "captures");
    }
  }
}

function precap(var_dbd5a51302ba33e0) {
  storecenterflag(var_dbd5a51302ba33e0);
  excludedflags = [];
  excludedflags[excludedflags.size] = level.centerflag;

  if(game["switchedsides"]) {
    level.closestalliesflag = getunownedflagneareststart("axis", level.centerflag);
    excludedflags[excludedflags.size] = level.closestalliesflag;
    level.closestaxisflag = getunownedflagneareststart("allies", excludedflags);
  } else {
    level.closestalliesflag = getunownedflagneareststart("allies", level.centerflag);
    excludedflags[excludedflags.size] = level.closestalliesflag;
    level.closestaxisflag = getunownedflagneareststart("axis", excludedflags);
  }

  level.closestalliesflag setflagcaptured("allies", "neutral", undefined, 1);
  level.closestalliesflag function_53dac00aa4dc7c59("allies");
  level.closestaxisflag setflagcaptured("axis", "neutral", undefined, 1);
  level.closestaxisflag function_53dac00aa4dc7c59("axis");
}

function storecenterflag(var_dbd5a51302ba33e0) {
  foreach(flag in level.objectives) {
    if(var_dbd5a51302ba33e0) {
      if(flag.objectivekey == "_c") {
        level.centerflag = flag;
      }
    }

    if(flag.objectivekey == "_b") {
      level.centerflag = flag;
    }
  }
}

function setflagcaptured(team, oldteam, credit_player, var_8d37b46d4cfd0995) {
  gameobjects::setownerteam(team);
  gameobjects::setobjectivestatusicons(self.icons.icondefending ?? level.icondefending, self.icons.iconcapture ?? level.iconcapture);
  thread updateflagstate(team, 0, team);
  self.capturetime = gettime();
  gametype = game_utility::getgametype();

  if(gametype == "siege") {
    siege::watchflagenduse(team);
  }

  if(!isDefined(var_8d37b46d4cfd0995)) {
    if(oldteam != "neutral") {
      ownedflags = getteamflagcount(team);

      if(ownedflags == 2) {
        dialog::statusdialog("friendly_captured_2", team);
        dialog::statusdialog("enemy_captured_2", oldteam);
      } else {
        dialog::statusdialog("secured" + (self.var_98076e259d94a508 ?? self.objectivekey), team);
        dialog::statusdialog("lost" + (self.var_98076e259d94a508 ?? self.objectivekey), oldteam);
      }

      level.lastcaptime = gettime();
    }

    if(gametype == "siege") {
      siege::teamrespawn(team, credit_player);
    }

    self.firstcapture = 0;
  }

  if(self.var_2809cba8dafcf8cf) {
    gameobjects::allowuse("any");
  }
}

function getteamflagcount(team, var_ef1ea9dfe0ab305a) {
  score = 0;

  foreach(objective in level.objectives) {
    if(var_ef1ea9dfe0ab305a) {
      if(objective.stalemate || objective.captureblocked || objective.claimteam != "none" && objective.claimteam != team) {
        continue;
      }
    }

    if(objective.ownerteam == team) {
      score++;
    }
  }

  return score;
}

function isflagexcluded(var_e2063b0b33353f7, excludeflag) {
  excluded = 0;

  if(isarray(excludeflag)) {
    foreach(flag in excludeflag) {
      if(var_e2063b0b33353f7 == flag) {
        excluded = 1;
        break;
      }
    }
  } else if(var_e2063b0b33353f7 == excludeflag) {
    excluded = 1;
  }

  return excluded;
}

function getunownedflagneareststart(team, excludeflag) {
  best = undefined;
  bestdistsq = undefined;

  foreach(flag in level.objectives) {
    if(flag gameobjects::getownerteam() != "neutral") {
      continue;
    }

    distsq = distancesquared(flag.trigger.origin, level.startpos[team]);

    if(isDefined(excludeflag)) {
      if(!isflagexcluded(flag, excludeflag) && (!isDefined(best) || distsq < bestdistsq)) {
        bestdistsq = distsq;
        best = flag;
      }

      continue;
    }

    if(!isDefined(best) || distsq < bestdistsq) {
      bestdistsq = distsq;
      best = flag;
    }
  }

  return best;
}

function awardgenericmedals(einflictor, attacker, idamage, smeansofdeath, objweapon, vdir, shitloc, psoffsettime, deathanimduration, killid) {
  if(isagent(attacker)) {
    return;
  }

  if(!(isDefined(attacker) && isDefined(self))) {
    return;
  }

  if(!(isDefined(attacker.team) && isDefined(self.team))) {
    return;
  }

  if(!attacker player_utility::isenemy(self)) {
    return;
  }

  awardedassault = 0;
  awardeddefend = 0;
  victim = self;
  victimpos = victim.origin;
  attackerpos = einflictor.origin ?? attacker.origin;

  foreach(flag in level.objectives) {
    if(!isDefined(flag.trigger) || flag.trigger.trigger_off) {
      continue;
    }

    ownerteam = flag gameobjects::getownerteam();
    attackertouching = attacker istouching(flag.trigger);
    victimtouching = victim istouching(flag.trigger);
    sitekey = flag.objectivekey;

    if(!level.scoreeventglobals.var_d25fb6c0265395c5 && attackertouching && attacker.team != ownerteam) {
      attacker thread points::function_aa3f27bc29d005fc(#"capture_kill");
      flag notify(#"assault", attacker);
      awardedassault = 1;
    }

    if(attackertouching && ownerteam === attacker.team && isDefined(attacker.var_c36e159445e2a48b)) {
      attacker.var_c36e159445e2a48b += 1;

      if(attacker.var_c36e159445e2a48b == 5) {
        attacker thread events::function_d4fd7d540188e407();
      }
    }

    if(ownerteam == "neutral") {
      if(attackertouching || victimtouching) {
        if(flag.claimteam == victim.team) {
          if(!awardedassault) {
            awardedassault = 1;
            attacker thread rank::function_d2aa8986c506e985(#"assault");
            attacker events::function_58da673c1c3fc9f2();
            flag notify(#"assault", attacker);
            thread utility::trycall(level.matchdata_logattackerkillevent, killid, "assaulting");
            continue;
          }
        } else if(flag.claimteam == attacker.team) {
          if(!awardeddefend) {
            awardeddefend = 1;
            attacker thread rank::function_d2aa8986c506e985(#"defend", sitekey);
            attacker events::function_20a5f572df6afd43({
              #extraparam: sitekey
            });
            flag notify(#"defend", attacker);

            if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(attacker))) {
              if(isDefined(attacker.leaderboarddata["defends"])) {
                attacker.leaderboarddata["defends"] = attacker.leaderboarddata["defends"] + 1;
              }

              if(isDefined(level.leaderboardfunc["defends"])) {
                [[level.leaderboardfunc["defends"]]](attacker, 1);
              }

              assert(isint(1) || isfloat(1), "<dev string:xfc>");

              if(isDefined(attacker.pers["defends"])) {
                attacker.pers["defends"] = attacker.pers["defends"] + 1;
              }
            }

            attacker persistence::statsetchild("round", "defends", attacker.pers["defends"]);
            attacker stats::setextrascore1(attacker.pers["defends"], "defends");
            thread utility::trycall(level.matchdata_logattackerkillevent, killid, "defending");
            continue;
          }
        }
      }

      continue;
    }

    if(ownerteam != attacker.team) {
      if(!awardedassault) {
        giveassault = attackertouching || victimtouching || !level.scoreeventglobals.var_4c03945aaec4f6b7 && distsquaredcheck(flag.trigger, attackerpos, victimpos);

        if(giveassault) {
          awardedassault = 1;
          attacker thread rank::function_d2aa8986c506e985(#"assault");
          attacker events::function_58da673c1c3fc9f2();
          flag notify(#"assault", attacker);

          if(victimtouching) {
            attacker thread events::function_f3b6ddfecdb144fa(sitekey);
          }

          thread utility::trycall(level.matchdata_logattackerkillevent, killid, "assaulting");
          continue;
        }
      }

      continue;
    }

    if(!awardeddefend) {
      givedefend = victimtouching || !level.scoreeventglobals.var_4c03945aaec4f6b7 && distsquaredcheck(flag.trigger, attackerpos, victimpos);

      if(givedefend) {
        awardeddefend = 1;
        attacker thread rank::function_d2aa8986c506e985(#"defend", sitekey);
        attacker events::function_20a5f572df6afd43({
          #extraparam: sitekey
        });
        flag notify(#"defend", attacker);

        if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(attacker))) {
          if(isDefined(attacker.leaderboarddata["defends"])) {
            attacker.leaderboarddata["defends"] = attacker.leaderboarddata["defends"] + 1;
          }

          if(isDefined(level.leaderboardfunc["defends"])) {
            [[level.leaderboardfunc["defends"]]](attacker, 1);
          }

          assert(isint(1) || isfloat(1), "<dev string:xfc>");

          if(isDefined(attacker.pers["defends"])) {
            attacker.pers["defends"] = attacker.pers["defends"] + 1;
          }
        }

        attacker persistence::statsetchild("round", "defends", attacker.pers["defends"]);
        attacker stats::setextrascore1(attacker.pers["defends"], "defends");
        thread utility::trycall(level.matchdata_logattackerkillevent, killid, "defending");
      }
    }
  }
}

function distsquaredcheck(trigger, attackerpos, victimpos) {
  var_239d2a4c215037cd = distancesquared(trigger.origin, attackerpos);
  var_675b1291697b281a = distancesquared(trigger.origin, victimpos);
  var_55a2287e66607fa2 = game_utility::getgametype() == "arm" || game_utility::getgametype() == "conflict";
  var_b521e3a631793c30 = var_55a2287e66607fa2 ? 422500 : 105625;

  if(var_239d2a4c215037cd < var_b521e3a631793c30 || var_675b1291697b281a < var_b521e3a631793c30) {
    if(!isDefined(trigger.modifieddefendcheck)) {
      return 1;
    } else if(attackerpos[2] - trigger.origin[2] < 100 || victimpos[2] - trigger.origin[2] < 100) {
      return 1;
    } else {
      return 0;
    }

    return;
  }

  return 0;
}

function getdomneutralizeomnvarvalue() {
  switch (self.objectivekey) {
    case #"hash_fac2c5f6bddd49bd":
      return 6;
    case #"hash_fac2c2f6bddd4504":
      return 7;
    case #"hash_fac2c3f6bddd4697":
      return 8;
    default:
      return 6;
  }
}

function getobjectiveflag() {
  switch (self.objectivekey) {
    case #"hash_fac2c5f6bddd49bd":
      return "A";
    case #"hash_fac2c2f6bddd4504":
      return "B";
    case #"hash_fac2c3f6bddd4697":
      return "C";
    case #"hash_fac2c0f6bddd41de":
      return "D";
    case #"hash_fac2c1f6bddd4371":
      return "E";
    default:
      return "";
  }
}

function oncontested_playsoundatpos(posorigin, soundref, timer) {
  if(!isDefined(self.var_628fa8ccd2ac5317)) {
    namespace_26d230c726563961::function_28103d3430792dce(posorigin, soundref);
    self.var_628fa8ccd2ac5317 = 1;
    wait timer;
    self.var_628fa8ccd2ac5317 = undefined;
    return;
  }

  return;
}

function onuncontested_playsoundatpos(posorigin, soundref, timer) {
  if(!isDefined(self.var_50958acd532884b6)) {
    namespace_26d230c726563961::function_28103d3430792dce(posorigin, soundref);
    self.var_50958acd532884b6 = 1;
    wait timer;
    self.var_50958acd532884b6 = undefined;
    return;
  }

  return;
}

function function_45132b4fe3e00ecc() {
  if(!isDefined(self.influencers)) {
    self.influencers = [];
  }

  foreach(influencer in self.influencers) {
    spawnlogic::removespawninfluencer(influencer);
  }

  self.influencers = [];
}

function function_b0f6c7bb3c2c7e74() {
  foreach(influencer in self.influencers) {
    spawnlogic::influencersetspawnpointlist(influencer, self.spawnset);
  }
}

function function_490ad82155077d38(keys, team) {
  function_45132b4fe3e00ecc();

  if(!isDefined(self.spawnset)) {
    return;
  }

  foreach(key in keys) {
    if(isDefined(self.influencerkeys[key])) {
      self.influencers[self.influencers.size] = spawnlogic::addspawninfluencer(self.influencerkeys[key], self.trigger.origin, team);
    }
  }

  function_b0f6c7bb3c2c7e74();
}

function function_98c658171dfa958e() {
  function_490ad82155077d38(["neutral"]);
}

function function_53dac00aa4dc7c59(team) {
  function_490ad82155077d38(["other", "owner"], team);
}