/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7cb6596962b1366b.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using script_35ea2ad71d73089b;
#using script_3c8ea7f78632414c;
#using script_629fd7d4479d556d;
#using scripts\common\callbacks;
#using scripts\common\killstreaks\killstreak_shared;
#using scripts\common\utility;
#using scripts\mp\hud_message;
#using scripts\mp\telemetry_mp;

#namespace radar_ping;

function autoexec main() {
  killstreak_shared::registerkillstreakinitfunction(getxhash("radar_ping"), &radar_ping_init);
}

function radar_ping_init() {
  bundle = level.streakglobals.streakbundles["radar_ping"];
  assert(bundle.var_c11039e6760bccbc > 0, "<dev string:x24>");
  assert(isDefined(bundle.deployweaponname), "<dev string:x49>");
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"killstreak"][#"registerkillstreak"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    level[[var_32dbca3143d9c4a5]]("radar_ping", &function_e659ff9cf0b1cab7);
  }
}

function private function_e659ff9cf0b1cab7(streakinfo) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");

  if(isDefined(level.killstreaktriggeredfunc)) {
    if(!level[[level.killstreaktriggeredfunc]](streakinfo)) {
      return 0;
    }
  }

  bundle = streakinfo.bundle;
  gestureweaponobj = makeweapon(bundle.deployweaponname);
  animationresult = killstreakdeploy::streakdeploy_dogesturedeploy(streakinfo, gestureweaponobj);

  if(!animationresult) {
    return 0;
  }

  return function_81610e2d476b0e99(streakinfo);
}

function private function_8f758d9743f1cdc1(options) {
  streakinfo = options.streakinfo;

  if(isDefined(level.killstreakbeginusefunc)) {
    if(!level[[level.killstreakbeginusefunc]](streakinfo)) {
      streakinfo notify(#"killstreak_finished_with_deploy_weapon");
      return false;
    }
  }

  if(level.gameended) {
    streakinfo notify(#"killstreak_finished_with_deploy_weapon");
    return false;
  }

  var_32dbca3143d9c4a5 = level.sharedfuncs[#"sound"][#"playkillstreakdeploydialog"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    self[[var_32dbca3143d9c4a5]](streakinfo.streakname);
  }

  thread hud_message::showsplash("used_radar_ping", undefined, self);
  return true;
}

function private onplayerdeath(params, additionalparams) {
  var_d82536d629927485 = 0;
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"jamming_system"][#"hash_f3a152be2dbc14b9"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    var_d82536d629927485 = params.victim[[var_32dbca3143d9c4a5]]();
  } else {
    var_d82536d629927485 = 0;
  }

  if(!var_d82536d629927485) {
    params.victim killstreak::function_7acb73c1355e75ce(params.attacker, additionalparams.streakinfo.owner, additionalparams.streakinfo);
    telemetry_mp::function_cbf4eaf678a574e3(params.victim, additionalparams.streakinfo.streakname ?? "radar_ping", "");
  }
}

function private function_90d61fec6c7dff58(options) {
  self notify(#"hash_6cd9f854f0bd6da9");
  self endon(#"hash_6cd9f854f0bd6da9");
  streakinfo = options.streakinfo;
  namespace_9d8e359c3b1041e5::recordkillstreakendstatssharedfunc(streakinfo);
  callback::callback(#"killstreak_finish_use", {
    #streakinfo: streakinfo
  });
}

function private function_81610e2d476b0e99(streakinfo) {
  bundle = streakinfo.bundle;
  streakinfo.streakduration = bundle.var_c11039e6760bccbc;
  return Use({
    #streakinfo: streakinfo, #on_end: &function_90d61fec6c7dff58, #on_death: &onplayerdeath, #var_332e00dc6d118b7d: &function_8f758d9743f1cdc1, #var_ffed676a62ded951: function_43b5ed5a14a56573(#"scriptbundle_killstreak", bundle.var_d80db24c90d421fb), #var_2962c1bc94835e40: bundle.var_2962c1bc94835e40, #radarpingsweeptime: bundle.radarpingsweeptime, #radarpingsweepradius: bundle.radarpingsweepradius, #var_3fe43c81282a39e2: bundle.var_3fe43c81282a39e2, #var_c11039e6760bccbc: bundle.var_c11039e6760bccbc
  });
}

function Use(options) {
  self.var_9fafb03e2c80be82 = {
    #options: options, #streakowner: self
  };
  thread function_5c46a7a03a1aae04(options);
  thread function_e9755f8cdc34808f(options);
  thread function_15629c8a4bbe5200(options);
  level callback::add(#"hash_244314ef9125e636", &on_death, self.var_9fafb03e2c80be82);
  level callback::add(#"player_disconnect", &onplayerdisconnect, self.var_9fafb03e2c80be82);
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"player"][#"showminimap"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    self[[var_32dbca3143d9c4a5]]();
  }

  function_9015cffecbca20b0(options);

  if(isDefined(options.var_332e00dc6d118b7d) && ![[options.var_332e00dc6d118b7d]](options)) {
    return false;
  }

  return true;
}

function private on_death(params, additionalparams) {
  if(additionalparams.streakowner.var_913aa50f84b8b2f != 1) {
    return;
  }

  self[[additionalparams.options.on_death]](params, additionalparams.options);
  var_3cd63aea0193e3ce = params.attacker == additionalparams.streakowner;
  var_b6165d30daae2320 = additionalparams.streakowner.var_913aa50f84b8b2f == 1;

  if(var_3cd63aea0193e3ce && var_b6165d30daae2320) {
    params.attacker thread points::doscoreevent(#"radar_ping_kill");
    params.attacker.var_e006de984e056e08 = 1;
  }
}

function private onplayerdisconnect(params, additionalparams) {
  self notify(#"hash_16dd8bc13c3bc31d");
  self endon(#"hash_16dd8bc13c3bc31d");
  end(additionalparams.options);
}

function private function_15629c8a4bbe5200(options) {
  level endon(#"game_ended");
  self endon(#"disconnect");
  self endon(#"hash_8ff01b184a04af26");
  var_ef52274dc1fa3e5 = utility::getsharedfunc(#"jamming_system", #"hash_23b4b2c8dfb75cde");

  if(!isDefined(var_ef52274dc1fa3e5)) {
    return;
  }

  while(true) {
    utility::waittill_any("radar_ping_jamming_started", "radar_ping_jamming_stopped");

    if(self.var_913aa50f84b8b2f) {
      if(self[[var_ef52274dc1fa3e5]]()) {
        function_d56527ebe3847141(options);
        continue;
      }

      function_9015cffecbca20b0(options);
    }
  }
}

function private function_5c46a7a03a1aae04(options) {
  self notify(#"hash_5195e53caefb1921");
  self endon(#"hash_5195e53caefb1921");
  level endon(#"game_ended");
  self endon(#"disconnect");
  utility::waittill_any_timeout(options.var_c11039e6760bccbc, "death");
  thread end(options);
}

function private function_e9755f8cdc34808f(options) {
  self notify(#"hash_b095f27127c0ebf6");
  self endon(#"hash_b095f27127c0ebf6");
  self endon(#"disconnect");
  options.streakinfo endon(#"hash_8ff01b184a04af26");
  level waittill(#"game_ended");

  if(self) {
    if(options.streakinfo) {
      var_32dbca3143d9c4a5 = level.sharedfuncs[#"killstreak"][#"hash_bf17c172d25e8b3d"];

      if(isDefined(var_32dbca3143d9c4a5)) {
        self[[var_32dbca3143d9c4a5]](options.streakinfo);
      }
    }

    thread end(options);
  }
}

function private function_9015cffecbca20b0(options) {
  self notify(#"hash_c8d296bdb43886b4");
  self endon(#"hash_c8d296bdb43886b4");
  self.var_913aa50f84b8b2f = 1;
  self setclientomnvar("radar_ping", options.var_ffed676a62ded951);
  self.var_667ea7413e3ee64e = options.radarpingsweepradius;
  self function_744ec8023439271f(int(options.radarpingsweepradius), int(options.radarpingsweeptime * 1000), int(options.var_2962c1bc94835e40 * 1000));

  if(options.var_3fe43c81282a39e2) {
    thread function_34b2aa49504d0470();
  }
}

function private function_d56527ebe3847141(options) {
  self notify(#"hash_d420a77ea0ed832f");
  self endon(#"hash_d420a77ea0ed832f");
  self.var_913aa50f84b8b2f = 2;
  self function_c67c92094ae6ccf7(1);
  self notify(#"hash_bb18c39bcfa29fbf");

  if(options.var_3fe43c81282a39e2) {
    self.radarshowenemydirection = 0;
  }
}

function private end(options) {
  profilestart();

  if(!self.var_913aa50f84b8b2f) {
    profilestop();
    return;
  }

  level callback::remove(#"hash_244314ef9125e636", &on_death, self.var_9fafb03e2c80be82);
  level callback::remove(#"player_disconnect", &onplayerdisconnect, self.var_9fafb03e2c80be82);
  self function_c67c92094ae6ccf7();

  if(options.var_3fe43c81282a39e2) {
    self.radarshowenemydirection = 0;
  }

  var_32dbca3143d9c4a5 = level.sharedfuncs[#"player"][#"hideminimap"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    self[[var_32dbca3143d9c4a5]]();
  }

  self.var_913aa50f84b8b2f = undefined;
  self.var_dca79eccbe7842eb = gettime();
  self.var_9fafb03e2c80be82 = undefined;
  self.var_e006de984e056e08 = undefined;
  self notify(#"hash_8ff01b184a04af26");

  if(options.streakinfo) {
    options.streakinfo notify(#"hash_8ff01b184a04af26");
  }

  if(options.on_end) {
    self[[options.on_end]](options);
  }

  profilestop();
}

function private function_34b2aa49504d0470() {
  self notify(#"hash_e69f6263a90ddba8");
  self endon(#"hash_e69f6263a90ddba8");
  self endon(#"death_or_disconnect");
  self endon(#"hash_bb18c39bcfa29fbf");
  self endon(#"hash_8ff01b184a04af26");

  while(true) {
    if(!self.radarshowenemydirection) {
      self.radarshowenemydirection = 1;
    }

    wait 1;
  }
}