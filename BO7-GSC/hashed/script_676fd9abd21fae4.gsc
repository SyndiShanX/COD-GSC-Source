/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_676fd9abd21fae4.gsc
*********************************************/

#using script_16ea1b94f0f381b3;
#using script_6995a3eb7d571a9f;
#using script_7af4b8f37e520205;
#using script_86dd12fbdc320b2;
#using scripts\common\killstreaks\killstreak_shared;
#using scripts\common\targetmarkergroups;
#using scripts\common\utility;
#using scripts\mp\emp_debuff;

#namespace smart_gun;

function autoexec main() {
  killstreak_shared::registerkillstreakinitfunction(#"smart_gun", &init);
}

function init() {
  weaponname = utility::function_d0cb6b33aff40a94(#"smart_gun");

  if(!isDefined(weaponname)) {
    return;
  }

  level.smartgunid = 9999;
  killstreaks::registerkillstreak("smart_gun", &function_4dff4187d98e9692, undefined, undefined, &function_f84c154bc566a76);
  killstreaks::registerkillstreakstowableweapon("smart_gun", weaponname, undefined, "bulletWeapon", undefined, undefined, 1);
  namespace_9d8e359c3b1041e5::registerkillstreakdamagedealingweaponsharedfunc("smart_gun", weaponname, #"low");
  killstreaks::function_61ba08bb8e2dd7a6("smart_gun", 1, #"low");
  utility::flag_set("smart_gun_initialized");
}

function function_4dff4187d98e9692(streakinfo) {
  self.var_3367ec443928a42f = level.smartgunid;
  level.smartgunid++;
  self.smartguntargets = [];
  weaponname = utility::function_d0cb6b33aff40a94(#"smart_gun");
  bundle = streakinfo.bundle;
  self.streakname = "smart_gun";
  streakinfo.streakname = "smart_gun";

  if(!isDefined(self.var_ec0bb630fbaa253a)) {
    self.var_ec0bb630fbaa253a = [];
  }

  self.var_ec0bb630fbaa253a[weaponname] = streakinfo;
  thread function_8058a7e6aab0b54a(streakinfo);
  self.var_e26dbcf5d36210ee = targetmarkergroups::targetmarkergroup_on(bundle.var_598d79add3230927, self, undefined, self, 0, 0, 1);
  streakinfo.var_b7f22211336c491a = bundle.var_b7f22211336c491a ?? 0;
  killstreak_shared::function_9fc2f7ee10890d99(streakinfo.streakname);
  thread function_4792fb9b7edef433(streakinfo);
  thread function_d9d207f4dcbcb6bc();
  thread function_9fbc447a68dcec96(streakinfo);
  thread function_8ebd2a7cf9e0ab6c(streakinfo);
  thread function_e79c4d86a8cd5361(streakinfo);
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"killstreak"][#"addtoactivekillstreaklist"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    self[[var_32dbca3143d9c4a5]](streakinfo.streakname, "Killstreak_Ground", self);
  }

  var_32dbca3143d9c4a5 = level.sharedfuncs[#"sound"][#"playkillstreakdeploydialog"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    self[[var_32dbca3143d9c4a5]](streakinfo.streakname);
  }

  var_32dbca3143d9c4a5 = level.sharedfuncs[#"hud"][#"teamplayercardsplash"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    self[[var_32dbca3143d9c4a5]](bundle.usedsplashref, self);
  }

  thread function_ac6336261a1a1607();
}

function private function_ac6336261a1a1607() {
  self notify(#"hash_c3b121fd1c6e68b1");
  self endon(#"hash_c3b121fd1c6e68b1");
  level endon(#"game_ended");
  self endon(#"streak_end", #"smart_gun_complete", #"disconnect");

  while(true) {
    function_ddf761e63637d483();
    utility::waittill_any("emp_started", "emp_cleared");
  }
}

function private function_ddf761e63637d483() {
  if(!self) {
    return;
  }

  if(emp_debuff::is_empd()) {
    self function_7e1f756ed35efe8(0);
    return;
  }

  self function_7e1f756ed35efe8(1);
}

function function_4792fb9b7edef433(streakinfo) {
  self notify(#"hash_532936bd3457cb49");
  self endon(#"hash_532936bd3457cb49");
  level endon(#"game_ended");
  self endon(#"smart_gun_complete");
  utility::waittill_any("death", "disconnect");
  thread smartgun_cleanup(streakinfo);
}

function function_f84c154bc566a76(streakitem, streakinfo) {
  thread smartgun_cleanup(streakinfo);
}

function function_8058a7e6aab0b54a(streakinfo) {
  self endon(#"death_or_disconnect");
  self endon(#"smart_gun_complete");
  streakinfo waittill(#"hash_457b7f61ce9d0ea2");
  thread smartgun_cleanup(streakinfo, 1);
}

function smartgun_cleanup(streakinfo, var_e20d95d186aad9b8) {
  self notify(#"streak_end");
  self notify(#"smart_gun_complete");
  bundle = killstreak::function_85b2d8e857ab4898("smart_gun");
  weaponname = bundle.deployweaponname ?? "sat_ks_smartgun_mp";
  killstreak_shared::function_76bbbe12ce816ed2();

  if(!var_e20d95d186aad9b8 && streakinfo && killstreaks::function_86ffe5755d194a83(streakinfo, weaponname)) {
    namespace_9d8e359c3b1041e5::recordkillstreakendstatssharedfunc(streakinfo);
  }

  if(self) {
    self setclientomnvar(o "ui_killstreak_smartgun_state", 0);
  }

  if(isDefined(self.var_e26dbcf5d36210ee)) {
    targetmarkergroups::function_fb26696556bb5e3d(self.var_e26dbcf5d36210ee);
    targetmarkergroups::targetmarkergroup_off(self.var_e26dbcf5d36210ee);
    self.var_e26dbcf5d36210ee = undefined;
  }

  foreach(target in self.smartguntargets) {
    if(isPlayer(target)) {
      target thread function_8c607674ea0b789();
    }
  }

  function_b1682cc3d68963f2();
  self.streakname = undefined;
}

function function_d9d207f4dcbcb6bc() {
  self endon(#"death_or_disconnect");
  self endon(#"smart_gun_complete");

  while(true) {
    if(!self adsButtonPressed()) {
      self notify(#"hash_6e05a37916e8f2de");
      self notify(#"hash_55dd16032bd56b2");
      targetmarkergroups::function_fb26696556bb5e3d(self.var_e26dbcf5d36210ee);
    }

    wait 0.1;
  }
}

function function_2b48f9d9db935069(streakinfo) {
  self.var_f8bebb6b5e2c31c = undefined;
  function_b1682cc3d68963f2();
  function_d1486589c259dd57(streakinfo.bundle.var_57fe957d82b5bd3b, self.smartguntargets);
}

function function_9fbc447a68dcec96(streakinfo) {
  self endon(#"death_or_disconnect");
  self endon(#"smart_gun_complete");

  while(true) {
    self waittill(#"hash_92909f92e5a246", target0, target1, target2, target3);
    targets = [function_862a89df67222cd(target0), function_862a89df67222cd(target1), function_862a89df67222cd(target2), function_862a89df67222cd(target3)];

    for(i = 0; i < 4; i++) {
      target = targets[i];

      if(isPlayer(target) || isagent(target)) {
        function_5b9630382a5905aa(target, 1);
      }
    }

    if(self.var_f8bebb6b5e2c31c) {
      function_2b48f9d9db935069(streakinfo);
    }
  }
}

function function_8ebd2a7cf9e0ab6c(streakinfo) {
  self endon(#"death_or_disconnect");
  self endon(#"smart_gun_complete");
  targets = undefined;

  while(true) {
    prevtargets = targets;
    self waittill(#"hash_6e05a37916e8f2de", target0, target1, target2, target3);
    targets = [function_862a89df67222cd(target0), function_862a89df67222cd(target1), function_862a89df67222cd(target2), function_862a89df67222cd(target3)];
    self setclientomnvar(o "ui_killstreak_smartgun_state", targets.size > 0);

    for(i = 0; i < 4; i++) {
      target = targets[i];

      if((isPlayer(target) || isagent(target)) && !arraycontains(prevtargets, target)) {
        function_5b9630382a5905aa(target, 4);
      }

      prevtarget = prevtargets[i];

      if((isPlayer(prevtarget) || isagent(prevtarget)) && !arraycontains(targets, prevtarget)) {
        function_5b9630382a5905aa(prevtarget, 1);
      }
    }

    if(self.var_f8bebb6b5e2c31c) {
      function_2b48f9d9db935069(streakinfo);
    }
  }
}

function function_e79c4d86a8cd5361(streakinfo) {
  self endon(#"death_or_disconnect");
  self endon(#"smart_gun_complete");
  targets = undefined;

  while(true) {
    prevtargets = targets;
    self waittill(#"hash_55dd16032bd56b2", target0, target1, target2, target3);
    targets = [function_862a89df67222cd(target0), function_862a89df67222cd(target1), function_862a89df67222cd(target2), function_862a89df67222cd(target3)];

    for(i = 0; i < 4; i++) {
      target = targets[i];

      if((isPlayer(target) || isagent(target)) && (!isDefined(prevtargets) || !arraycontains(prevtargets, target))) {
        function_5b9630382a5905aa(target, 3, streakinfo);
      }

      prevtarget = prevtargets[i];

      if((isPlayer(prevtarget) || isagent(prevtarget)) && !arraycontains(targets, prevtarget)) {
        function_5b9630382a5905aa(prevtarget, 2, streakinfo);
      }
    }

    if(self.var_f8bebb6b5e2c31c) {
      function_2b48f9d9db935069(streakinfo);
    }
  }
}

function function_5b9630382a5905aa(target, transition, streakinfo) {
  if(!isDefined(target.smartgunstates)) {
    target.smartgunstates = [];
  }

  switch (target.smartgunstates[self.var_3367ec443928a42f] ?? 1) {
    case 2:
      if(transition == 4) {
        function_ebeeb9519572ce18(target);
      } else if(transition == 2) {
        smartgun_notarget(target);
      }

      break;
    case 3:
      if(transition == 1) {
        smartgun_notarget(target);
      }

      break;
    default:
      if(transition == 3) {
        function_ec3b207ce3c608a0(target, streakinfo);
      }

      break;
  }
}

function function_ec3b207ce3c608a0(target, streakinfo) {
  target.smartgunstates[self.var_3367ec443928a42f] = 2;
  self clearsoundsubmix("sat_mp_kls_smartgun_target_locking_plr_mute");
  self playlocalsound("kls_uin_smartgun_target_locking_start_plr");
  targetmarkergroups::targetmarkergroup_markentity(target, self.var_e26dbcf5d36210ee);
  targetmarkergroupsetentitystate(self.var_e26dbcf5d36210ee, target, 1);
  function_38187ef7c844fb3a(self.var_e26dbcf5d36210ee, target, 3);

  if(isPlayer(target)) {
    target function_7c52117edbe187e(streakinfo.bundle.var_e748a9c9d02df1f2);
    target function_1c22c82193d06f45(self, streakinfo);
  }

  self.smartguntargets[target.entnum ?? utility::get_entity_number(target)] = target;
  self.var_f8bebb6b5e2c31c = 1;
}

function function_ebeeb9519572ce18(target) {
  target.smartgunstates[self.var_3367ec443928a42f] = 3;
  self playlocalsound("kls_uin_smartgun_target_locked_plr");
  function_3fc498b880daf5fd(self.var_e26dbcf5d36210ee, target, 3);
  function_38187ef7c844fb3a(self.var_e26dbcf5d36210ee, target, 2);
}

function smartgun_notarget(target) {
  target.smartgunstates[self.var_3367ec443928a42f] = undefined;

  if(target.smartgunstates.size == 0) {
    target.smartgunstates = undefined;
  }

  self playlocalsound("kls_uin_smartgun_target_lost_plr");
  self setsoundsubmix("sat_mp_kls_smartgun_target_locking_plr_mute");
  targetmarkergroups::targetmarkergroup_unmarkentity(target, self.var_e26dbcf5d36210ee);
  function_3fc498b880daf5fd(self.var_e26dbcf5d36210ee, target, 3);

  if(isPlayer(target)) {
    target thread function_8c607674ea0b789();
  }

  self.smartguntargets[target.entnum ?? utility::get_entity_number(target)] = undefined;
  self.var_f8bebb6b5e2c31c = 1;
}

function function_1c22c82193d06f45(owner, streakinfo) {
  currtime = gettime();

  if((currtime - (self.var_df0d3415642d60a7 ?? 0)) * 0.001 > (streakinfo.bundle.var_921b9f4aa397fdb8 ?? 3)) {
    self.var_df0d3415642d60a7 = currtime;
    owner playsoundtoplayer(streakinfo.bundle.var_f65485791c7ec05, self, owner);
    self clearsoundsubmix("sat_mp_kls_smartgun_target_locking_on_victim_mute");
  }
}

function function_7c52117edbe187e(outline) {
  if(!isDefined(self.var_7ff6442c12795872)) {
    self.var_7ff6442c12795872 = 0;
  }

  self.var_7ff6442c12795872++;

  if(!outline::function_e5be62c454a35e6c(self, self.var_6ad8efa421d90fde)) {
    self.var_6ad8efa421d90fde = outline::function_a60f67cb8f5b4ca5(self, outline, #"killstreak");
  }
}

function function_8c607674ea0b789() {
  self notify(#"hash_c4c3079a538903ea");
  self endon(#"hash_c4c3079a538903ea");
  self endon(#"death_or_disconnect");

  if(isDefined(self.var_7ff6442c12795872)) {
    self.var_7ff6442c12795872 -= 1;

    if(self.var_7ff6442c12795872 <= 0) {
      self.var_7ff6442c12795872 = undefined;
    }
  }

  wait 0.5;

  if(isPlayer(self) && !isDefined(self.var_7ff6442c12795872)) {
    if(isint(self.var_6ad8efa421d90fde) && outline::function_d922cfa94c5afc77(self, self.var_6ad8efa421d90fde)) {
      outline::function_415935581857e2e(self.var_6ad8efa421d90fde, self);
    }

    self.var_6ad8efa421d90fde = undefined;
    self setsoundsubmix("sat_mp_kls_smartgun_target_locking_on_victim_mute");
  }
}

function function_d1486589c259dd57(outline, playersvisibleto) {
  if(!outline::function_546d21e688121132(self, self.var_66afd059685a3271)) {
    if(playersvisibleto.size > 0) {
      self.var_66afd059685a3271 = outline::function_cc0ba57bbdf62b90(self, playersvisibleto, outline, "killstreak");
    }
  }
}

function function_b1682cc3d68963f2() {
  if(outline::isoutlineenabled(self, self.var_66afd059685a3271)) {
    outline::outlinedisable(self.var_66afd059685a3271, self);
    self.var_66afd059685a3271 = undefined;
  }
}

function function_862a89df67222cd(targetnum) {
  if(!isDefined(targetnum)) {
    return;
  }

  return getentbynum(targetnum);
}