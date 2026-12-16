/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7ab4ac6c3525b2d3.gsc
**********************************************/

#using script_2bf5529af94c9a0;
#using script_49e4a4c208f44b76;
#using script_4f9ce8d249a99f4a;
#using script_5560f3066718e34c;
#using script_7b1e082b2533e255;
#using scripts\common\killstreaks\killstreak_shared;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\weapon;
#using scripts\mp\objidpoolmanager;

#namespace namespace_b744e2831c48dd91;

function function_d62d4ed3d2025edd(equip, gestureweaponobj, var_191465455735fe60, var_e4d45ab849b00ea5) {
  level endon(#"game_ended");
  self endon(#"disconnect");

  if(!var_191465455735fe60) {
    if(!self isonground()) {
      return 0;
    }
  }

  if(!var_e4d45ab849b00ea5) {
    if(!self isswimming()) {
      return 0;
    }
  }

  if(self isonladder()) {
    return 0;
  }

  if(equip.isdeploying) {
    return 0;
  }

  assert(isDefined(gestureweaponobj) && gestureweaponobj.basename != "<dev string:x24>", "<dev string:x29>" + equip.ref + "<dev string:x35>");
  function_1f56055df4a4e1a4(equip);
  thread function_4fd9e5d3093695e(equip, gestureweaponobj);
  result = weapon_utility::giveandfireoffhandreliable(gestureweaponobj);
  equip notify(#"gesture_deploy_ended");
  function_4d100056292ef4a6(equip);

  if(self.inlaststand) {
    thread function_78f2f5e216e93440(gestureweaponobj);
  }

  return result;
}

function function_78f2f5e216e93440(gestureweaponobj) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self waittill(#"last_stand_finished");
  self takeweapon(gestureweaponobj);
}

function function_4fd9e5d3093695e(equip, gestureweaponobj) {
  level endon(#"game_ended");
  self endon(#"disconnect");
  self endon(#"death");
  equip endon(#"gesture_deploy_ended");
  self waittill(#"cancel_all_equip_deployments");
  self takeweapon(gestureweaponobj);
}

#using_animtree("script_model");

function function_1ffe9de0e0c0e564(equip, weapongivencallback, weaponswitchendedcallback, weaponcleanupcallback, weapontakencallback, var_199122e4d3f907ba, var_572ea452a1bc65ed, waittime, skipfirstraise, isimmediate) {
  level endon(#"game_ended");
  self endon(#"disconnect");

  if(self isonladder()) {
    return false;
  }

  if(self ismantling()) {
    return false;
  }

  if(utility::isusingremote()) {
    return false;
  }

  weaponbasename = "super_remote_device_mp";

  if(isDefined(var_199122e4d3f907ba)) {
    weaponbasename = var_199122e4d3f907ba;
  }

  weaponobj = makeweapon(weaponbasename);
  deployanim = % vm_ks_tablet_super_remote_raise;
  tabletanimlength = getanimlength(deployanim) - getdvarfloat(@ "hash_f3ecd996c84fad86", 0.433);

  if(isDefined(waittime)) {
    tabletanimlength = waittime;
  }

  function_1f56055df4a4e1a4(equip);
  val::set("equipDeploy", "allow_movement", 0);
  val::set("equipDeploy", "allow_jump", 0);
  val::set("equipDeploy", "usability", 0);
  val::set("equipDeploy", "melee", 0);
  val::set("equipDeploy", "offhand_weapons", 0);
  val::set("equipDeploy", "supers", 0);
  val::set("equipDeploy", "killstreaks", 0);
  switchresult = function_758e54afecdb4bc0(weaponobj, equip, &function_aeb72bc8cd561c78, weapongivencallback, weaponswitchendedcallback, weaponcleanupcallback, weapontakencallback, skipfirstraise, isimmediate);

  if(isDefined(self) && player::isreallyalive()) {
    val::reset_all("equipDeploy");
  }

  if(!switchresult) {
    function_4d100056292ef4a6(equip);

    if(isDefined(self)) {
      killstreak_shared::stoptabletscreen(equip.ref);
    }

    return false;
  }

  animresult = function_9f32e9a0ab186ddc(equip, tabletanimlength, var_572ea452a1bc65ed);
  function_4d100056292ef4a6(equip);
  return istrue(animresult);
}

function function_465d5501b11f1b36(equip, weaponobj, firednotify, weapongivencallback, weaponswitchendedcallback, weaponfiredcallback, weaponcleanupcallback, weapontakencallback) {
  level endon(#"game_ended");
  self endon(#"disconnect");
  self endon(#"death");

  if(!self isonground() && !self isswimming()) {
    return false;
  }

  if(self isonladder()) {
    return false;
  }

  if(equip.isdeploying) {
    return false;
  }

  function_1f56055df4a4e1a4(equip);
  assert(isDefined(weaponobj) && weaponobj.basename != "<dev string:x24>", "<dev string:x29>" + equip.ref + "<dev string:x73>");
  switchresult = function_758e54afecdb4bc0(weaponobj, equip, &function_aeb72bc8cd561c78, weapongivencallback, weaponswitchendedcallback, weaponcleanupcallback, weapontakencallback);

  if(!switchresult) {
    function_4d100056292ef4a6(equip);
    return false;
  }

  if(isDefined(equip) && isDefined(equip.var_21f1b0b4d8d3ea8f)) {
    val::group_set(equip.var_21f1b0b4d8d3ea8f, 0);
    firedresult = function_3f2073978241821e(equip, firednotify, weaponobj, weaponfiredcallback);
    val::group_reset(equip.var_21f1b0b4d8d3ea8f);
  } else {
    val::set("firedDeploy", "offhand_weapons", 0);
    firedresult = function_3f2073978241821e(equip, firednotify, weaponobj, weaponfiredcallback);
    val::reset_all("firedDeploy");
  }

  function_4d100056292ef4a6(equip);
  return istrue(firedresult);
}

function function_992ef917e31e3fa4(equip, weaponobj, keepweapon, weapongivencallback, weaponswitchendedcallback, weaponcleanupcallback, weapontakencallback) {
  assert(isDefined(weaponobj) && weaponobj.basename != "<dev string:x24>", "<dev string:x29>" + equip.ref + "<dev string:x73>");
  function_1f56055df4a4e1a4(equip);
  cleanupwaitfunc = keepweapon ? &function_aeb72bc8cd561c78 : undefined;
  switchresult = function_758e54afecdb4bc0(weaponobj, equip, cleanupwaitfunc, weapongivencallback, weaponswitchendedcallback, weaponcleanupcallback, weapontakencallback);

  if(!switchresult) {
    function_4d100056292ef4a6(equip);
    return 0;
  }

  function_4d100056292ef4a6(equip);
  return 1;
}

function private function_9f32e9a0ab186ddc(equip, animlength, var_572ea452a1bc65ed) {
  level endon(#"game_ended");
  self endon(#"disconnect");

  if(!isDefined(var_572ea452a1bc65ed)) {
    var_572ea452a1bc65ed = 1;
  }

  alias = "iw9_killstreak_tablet_gear";
  self playlocalsound(alias);
  player::setusingremote(equip.ref);
  objidpoolmanager::objective_unpin_player(self.pinnedobjid, self);
  self.remoteunpinned = 1;
  player::_freezecontrols(1, undefined, "equipDeploy");
  thread function_f8d16d603e3ff23c();

  if(var_572ea452a1bc65ed) {
    thread function_4d5f07cf677200b3(animlength - 0.3);
  }

  thread function_71baaa0924ac4dc9(equip);
  thread function_38bd19a2bd0bbc7c();

  if(animlength > 0) {
    killstreak_shared::starttabletscreen(equip.ref, 0.05);
  }

  result = utility::waittill_any_timeout(animlength, "death", "weapon_change", "cancel_all_equip_deployments");
  self notify(#"hash_45aa1c6db81cd245");
  player::_freezecontrols(0, undefined, "equipDeploy");
  var_48377324b5044a5d = !self isonground() && !player_utility::function_2e61ffcf29281b15() || self isonladder() || self isinfreefall() || self isparachuting();

  if(result != "timeout" || var_48377324b5044a5d) {
    self notify(#"equip_finished_with_deploy_weapon");
    self stoplocalsound("mp_killstreak_tablet_gear");
    killstreak_shared::stoptabletscreen(equip.ref);
    self notify(#"cancel_remote_sequence");
    return false;
  }

  self notify(#"hash_f5c8864fef988d68");
  return true;
}

function private function_71baaa0924ac4dc9(equip) {
  level endon(#"game_ended");
  self endon(#"disconnect");
  self waittill(#"equip_finished_with_deploy_weapon");

  if(utility::isusingremote()) {
    player::clearusingremote(1);
  }
}

function private function_38bd19a2bd0bbc7c() {
  level endon(#"game_ended");
  self endon(#"disconnect");
  self endon(#"hash_f5c8864fef988d68");
  self endon(#"cancel_remote_sequence");

  while(true) {
    if(!self isonground() && !player_utility::function_2e61ffcf29281b15()) {
      self notify(#"cancel_all_equip_deployments");
      break;
    }

    waitframe();
  }
}

function private function_4d5f07cf677200b3(timedelay) {
  self endon(#"disconnect");
  result = utility::waittill_any_timeout(timedelay, "cancel_remote_sequence");

  if(!isDefined(result) || result == "cancel_remote_sequence") {
    return;
  }

  if(player::isreallyalive()) {
    self playlocalsound("mp_killstreak_transition_whoosh");
    level thread game_utility::fadetoblackforplayer(self, 1, 0.3);
    result = utility::waittill_any_timeout(0.7, "death");

    if(!isDefined(result) || result == "death") {
      self stoplocalsound("mp_killstreak_transition_whoosh");
    }

    level thread game_utility::fadetoblackforplayer(self, 0, 0.3);
  }
}

function private function_4d100056292ef4a6(equip) {
  equip.isdeploying = 0;
  val::reset_all("deployStart");
}

function private function_f8d16d603e3ff23c() {
  self endon(#"disconnect");
  self endon(#"hash_45aa1c6db81cd245");
  level waittill(#"round_switch");
  player::_freezecontrols(0, undefined, "equipDeploy");
}

function function_758e54afecdb4bc0(deployweaponobj, equip, cleanupwaitfunc, weapongivencallback, weaponswitchendedcallback, weaponcleanupcallback, weapontakencallback, skipfirstraise, isimmediate) {
  level endon(#"game_ended");
  self endon(#"disconnect");
  self endon(#"death");

  if(self hasweapon(deployweaponobj)) {
    return 0;
  }

  if(!isDefined(skipfirstraise)) {
    skipfirstraise = 1;
  }

  inventory_utility::_giveweapon(deployweaponobj, 0, 0, skipfirstraise);
  givencallbackresult = function_8f71d8cdb129632c(equip, weapongivencallback);

  if(!givencallbackresult) {
    inventory_utility::_takeweapon(deployweaponobj);
    return 0;
  }

  thread function_945b178df7020cdf(equip, deployweaponobj);
  thread function_535a4db1d305a85(equip, deployweaponobj);
  switchresult = inventory_utility::domonitoredweaponswitch(deployweaponobj, istrue(isimmediate));
  equip notify(#"hash_98ad369312642743");

  if(isDefined(weaponswitchendedcallback)) {
    self thread[[weaponswitchendedcallback]](equip, switchresult);
  }

  waitframe();

  if(!switchresult) {
    cleanupwaitfunc = undefined;
  }

  if(!player::isreallyalive()) {
    return 0;
  }

  thread function_ec6d0d6b81a130d(switchresult, equip, deployweaponobj, cleanupwaitfunc, weaponcleanupcallback, weapontakencallback);
  return switchresult;
}

function private function_ec6d0d6b81a130d(switchresult, equip, deployweaponobj, cleanupwaitfunc, weaponcleanupcallback, weapontakencallback) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");

  if(isDefined(cleanupwaitfunc)) {
    self[[cleanupwaitfunc]](equip);
  }

  if(self hasweapon(deployweaponobj)) {
    remotetabletweapon = function_bf7edeca320462bc(deployweaponobj.basename);
    val::set("cleanupDeployWeapon", "melee", 0);
    val::set("cleanupDeployWeapon", "offhand_weapons", 0);

    if(remotetabletweapon) {
      val::set("cleanupDeployWeapon", "mantle", 0);
      val::set("cleanupDeployWeapon", "allow_movement", 0);
      dofdelay = 0.5;

      if(!player::isreallyalive(self)) {
        dofdelay = 0;
      }

      killstreak_shared::stoptabletscreen(equip.ref, dofdelay, 1);
      player::_freezelookcontrols(1);
    }

    if(isDefined(weaponcleanupcallback)) {
      self[[weaponcleanupcallback]](equip, switchresult, deployweaponobj);
    } else {
      function_3beed3d6d573c137(deployweaponobj);
    }

    val::reset_all("cleanupDeployWeapon");

    if(remotetabletweapon) {
      player::_freezelookcontrols(0);
    }
  }

  if(isDefined(weapontakencallback)) {
    self[[weapontakencallback]](equip);
  }
}

function private function_3beed3d6d573c137(deployweaponobj) {
  inventory_utility::getridofweapon(deployweaponobj, istrue(self.var_45ab03788f1a0a4d));
  self.var_45ab03788f1a0a4d = undefined;
  currentweapon = self getcurrentweapon();

  if(currentweapon.basename == "none") {
    inventory_utility::forcevalidweapon();
  }
}

function private function_945b178df7020cdf(equip, deployweaponobj) {
  level endon(#"game_ended");
  self endon(#"disconnect");
  self endon(#"death");
  equip endon(#"hash_98ad369312642743");
  self waittill(#"cancel_all_equip_deployments");

  if(inventory_utility::isswitchingtoweaponwithmonitoring(deployweaponobj)) {
    inventory_utility::abortmonitoredweaponswitch(deployweaponobj);
  }
}

function function_bf7edeca320462bc(weapon) {
  weapobj = utility::function_64003742d8f5c781(weapon);

  if(!isDefined(weapobj)) {
    return 0;
  }

  remotetabletweapon = 0;

  switch (weapobj.basenamehash) {
    case % "super_remote_device_mp":
      remotetabletweapon = 1;
      break;
  }

  return remotetabletweapon;
}

function private function_535a4db1d305a85(equip, deployweaponobj) {
  level endon(#"game_ended");
  self endon(#"disconnect");
  self endon(#"death");
  equip endon(#"hash_98ad369312642743");
  self waittill(#"melee_swipe_start");

  if(inventory_utility::isswitchingtoweaponwithmonitoring(deployweaponobj)) {
    inventory_utility::abortmonitoredweaponswitch(deployweaponobj);
    return;
  }

  inventory_utility::_takeweapon(deployweaponobj);
  thread inventory_utility::domonitoredweaponswitch(self.lastdroppableweaponobj);
}

function private function_1f56055df4a4e1a4(equip) {
  assert(!equip.isdeploying, "<dev string:xb4>" + equip.ref + "<dev string:xc5>");
  equip.isdeploying = 1;
  val::set("deployStart", "crate_use", 0);
  val::set("deployStart", "ascender_use", 0);
}

function private function_8f71d8cdb129632c(equip, weapongivencallback) {
  level endon(#"game_ended");
  self endon(#"disconnect");
  self endon(#"death");
  self endon(#"cancel_all_equip_deployments");

  if(isDefined(weapongivencallback)) {
    return self[[weapongivencallback]](equip);
  }

  return 1;
}

function private function_aeb72bc8cd561c78(equip) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  childthread function_c07ce6821f622220(self, "equip_finished_with_deploy_weapon");
  childthread function_c07ce6821f622220(self, "cancel_all_equip_deployments");
  childthread function_c07ce6821f622220(self, "weapon_change");

  while(true) {
    self waittill(#"equip_finished_with_deploy_weapon", result);

    if(result == "weapon_change") {
      if(utility::isusingremote()) {
        continue;
      }
    }

    break;
  }
}

function private function_c07ce6821f622220(ent, finishednotify) {
  self endon(#"equip_finished_with_deploy_weapon");
  ent waittill(finishednotify);
  self notify(#"equip_finished_with_deploy_weapon", finishednotify);
}

function function_82b5d051ce3f3271(weapon) {
  if(!isDefined(weapon)) {
    assertmsg("<dev string:xf4>");
    return 0;
  }

  weaponname = undefined;

  if(isweapon(weapon)) {
    weaponname = weapon.basename;
  } else {
    weaponname = weapon::getweaponassetname(weapon);

    if(!isDefined(weaponname)) {
      weaponname = weapon;
    }
  }

  mapweapon = utility::function_d0cb6b33aff40a94(#"super_remote_map");
  var_d2b7fd07c07bae3a = utility::function_d0cb6b33aff40a94(#"hash_ad32c496b9288302");
  var_e3d49e7eab9776e9 = weapon == mapweapon || weapon == var_d2b7fd07c07bae3a;
  return var_e3d49e7eab9776e9;
}

function function_3f2073978241821e(equip, firednotify, var_bee4d0e47f9fa8d1, weaponfiredcallback) {
  level endon(#"game_ended");
  self endon(#"disconnect");
  self endon(#"death");
  self endon(#"weapon_change");
  self endon(#"cancel_all_equip_deployments");

  while(true) {
    firedweaponobj = undefined;
    firedprojectile = undefined;

    switch (firednotify) {
      case #"hash_21a23ad4b32e4f8e":
        self waittill(firednotify, firedweaponobj);
        break;
      case #"hash_77f5cb8818a754f0":
        self waittill(firednotify, firedweaponobj);
        break;
      case #"hash_3989359e2b52d1ba":
        self waittill(firednotify, firedprojectile, firedweaponobj);
        break;
      default:
        self waittill(firednotify);
        break;
    }

    if(firedweaponobj == var_bee4d0e47f9fa8d1) {
      if(isDefined(weaponfiredcallback)) {
        firedresult = [[weaponfiredcallback]](equip, firedweaponobj, firedprojectile);

        if(!isDefined(firedresult)) {
          assert(isDefined(firedresult), "<dev string:x128>");
          return false;
        } else if(firedresult == "failure") {
          return false;
        } else if(firedresult == "continue") {
          continue;
        } else if(firedresult == "success") {
          return true;
        } else {
          assertmsg("<dev string:x18b>");
          return false;
        }
      }

      return true;
    }
  }

  return false;
}