/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_9b5f893c39bde3a.gsc
*********************************************/

#using script_4f9ce8d249a99f4a;
#using script_5560f3066718e34c;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\supers;

#namespace perkpackage;

function perkpackage_initperkpackages() {
  perkpackage_initpersdata();
  thread perkpackage_updateifchanged();
  thread perkpackage_checkifready();
  thread function_aab3497cbf8602bd();
}

function function_aab3497cbf8602bd() {
  self notify(#"hash_a6e71c87e73a96ff");
  self endon(#"hash_a6e71c87e73a96ff");
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  waittillframeend();

  if(self) {
    state = self getclientomnvar("ui_super_state");
  }

  while(self) {
    if(state == 1 && self.perkpackagedata.istwomode) {
      perkpackage_setstate(0);
    }

    self waittill(#"ui_super_state", state);
  }
}

function perkpackage_checkifready() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"giveLoadout_start");
  wasearned = 0;

  while(true) {
    if(!self.perkpackagedata.isusing && supers_mp::issuperready()) {
      if(self.perkpackagedata.istwomode) {
        perkpackage_setstate(1);

        if(true) {
          function_6c56fa45e81c0b9d();

          if(isDefined(level.perkpackage_checkifready_callback)) {
            [[level.perkpackage_checkifready_callback]]();
          }
        }
      }

      if(level.superglobals.var_7528e3d743bcb734) {
        return;
      }

      if(wasearned) {
        thread supers_mp::showsuperremindersplash();
      }
    }

    self waittill(#"super_ready", wasearned);
  }
}

function function_6cd31c590c97e0fd(Old = [], new = []) {
  return arraycompare(Old, new);
}

function perkpackage_updateifchanged() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"giveLoadout_start");
  firstupgrade = perkpackage_getfirstfieldupgrade();
  secondupgrade = perkpackage_getsecondfieldupgrade();
  var_83fd42851647fda5 = function_7eb91cbefdd85734();
  var_d3d31a23a1b0df0b = function_da8da44d2b6eaa58();
  var_f53c01849a742526 = function_b011cffc9179b6f9(firstupgrade);
  var_fb3dd6572ad66784 = function_8aa68b3f780acd05(secondupgrade);
  hassuper = isDefined(self.super);
  newfirst = self.perkpackagedata.firstupgrade != firstupgrade;
  newsecond = self.perkpackagedata.secondupgrade != secondupgrade;
  var_e656bda8164c7a72 = function_6cd31c590c97e0fd(self.perkpackagedata.var_f53c01849a742526, var_f53c01849a742526) || function_6cd31c590c97e0fd(self.perkpackagedata.var_fb3dd6572ad66784, var_fb3dd6572ad66784);

  if(!hassuper || newfirst || newsecond || self.perkpackagedata.forcereset || var_e656bda8164c7a72) {
    var_a144448ac35d89de = supers_mp::getsuperid(firstupgrade);
    self setclientomnvar("ui_perk_package_super1", var_a144448ac35d89de);
    var_20374b325e7d6d6c = supers_mp::getsuperid(secondupgrade);
    self setclientomnvar("ui_perk_package_super2", var_20374b325e7d6d6c);
    isimmediate = istrue(self.perkpackagedata.var_95c5f5d416cfe27a);

    if(isDefined(supers_mp::getcurrentsuper())) {
      if(self.perkpackagedata.forcereset) {
        supers_mp::setsuperbasepoints(0);
      } else {
        currentpoints = supers_mp::getcurrentsuperpoints();
        newpoints = currentpoints - 0;
        newpoints = max(newpoints, 0);

        if(!supers_mp::issuperinuse() && supers_mp::getcurrentsuperpoints() < supers_mp::getsuperpointsneeded()) {
          supers_mp::setsuperbasepoints(newpoints, 1);
        }
      }
    }

    if(firstupgrade == "none" && secondupgrade == "none") {
      self.perkpackagedata.istwomode = 0;
      supers_mp::function_7c7012c332084e14();
      perkpackage_setstate(0);
      self.perkpackagedata.super = undefined;
      self.perkpackagedata.var_e9a4b6536100281 = [];
      supers_mp::clearsuper();
    } else if(secondupgrade == "none") {
      self.perkpackagedata.istwomode = 0;
      supers_mp::function_7c7012c332084e14();
      perkpackage_setstate(3);
      self.perkpackagedata.super = firstupgrade;
      self.perkpackagedata.var_e9a4b6536100281 = var_f53c01849a742526;

      if(isDefined(self.var_760a3e04da86556f) && supers_mp::function_31f00fe6e0334d03()) {
        supers_mp::givesuper(self.perkpackagedata.super, 0, isimmediate, var_83fd42851647fda5, var_f53c01849a742526);
      } else {
        supers_mp::givesuper(self.perkpackagedata.super, 1, isimmediate, var_83fd42851647fda5, var_f53c01849a742526);
      }
    } else if(firstupgrade == "none") {
      self.perkpackagedata.istwomode = 0;
      supers_mp::function_7c7012c332084e14();
      perkpackage_setstate(4);
      self.perkpackagedata.super = secondupgrade;
      self.perkpackagedata.var_e9a4b6536100281 = var_fb3dd6572ad66784;

      if(isDefined(self.var_760a3e04da86556f) && supers_mp::function_31f00fe6e0334d03()) {
        supers_mp::givesuper(self.perkpackagedata.super, 0, isimmediate, var_d3d31a23a1b0df0b, var_fb3dd6572ad66784);
      } else {
        supers_mp::givesuper(self.perkpackagedata.super, 1, isimmediate, var_d3d31a23a1b0df0b, var_fb3dd6572ad66784);
      }
    } else {
      self.perkpackagedata.istwomode = 1;
      supers_mp::function_f520ad17bbf59ded();
      perkpackage_setstate(0);
      function_6c56fa45e81c0b9d();
    }

    var_6d6795272a56d9a5 = supers_mp::function_3f90266754288234();

    if(newfirst || newsecond) {
      if(var_6d6795272a56d9a5) {
        if(var_6d6795272a56d9a5 != firstupgrade && var_6d6795272a56d9a5 != secondupgrade) {
          supers_mp::function_6bb6a62fab30a411();
        }
      }
    }

    if(!self.perkpackagedata.istwomode) {
      if(var_6d6795272a56d9a5 && var_6d6795272a56d9a5 != firstupgrade) {
        supers_mp::function_6bb6a62fab30a411();
      }
    }

    if(supers_mp::issuperready()) {
      thread supers_mp::showsuperremindersplash();
    }

    self.perkpackagedata.forcereset = 0;
    self.perkpackagedata.firstupgrade = firstupgrade;
    self.perkpackagedata.var_f53c01849a742526 = var_f53c01849a742526;
    self.perkpackagedata.secondupgrade = secondupgrade;
    self.perkpackagedata.var_fb3dd6572ad66784 = var_fb3dd6572ad66784;
  }
}

function function_6c56fa45e81c0b9d() {
  if(isDefined(self.perkpackagedata.super) && self.perkpackagedata.super != "super_select") {
    self.perkpackagedata.lastsuper = self.perkpackagedata.super;
    self.perkpackagedata.var_64f1fef77c371835 = self.perkpackagedata.var_e9a4b6536100281;

    if(supers_mp::function_6cb748aa8fcb575b(self.perkpackagedata.lastsuper)) {
      supers_mp::function_e588c6513c782be0(self.perkpackagedata.lastsuper);
    }
  }

  self.perkpackagedata.super = "super_select";
  self.perkpackagedata.var_e9a4b6536100281 = [];

  if(isDefined(self.var_760a3e04da86556f) && supers_mp::function_31f00fe6e0334d03()) {
    supers_mp::givesuper(self.perkpackagedata.super, 0, 0, undefined, self.perkpackagedata.var_e9a4b6536100281);
    return;
  }

  supers_mp::givesuper(self.perkpackagedata.super, 1, 0, undefined, self.perkpackagedata.var_e9a4b6536100281);
}

function perkpackage_isreadytoupgrade() {
  if(!isDefined(self.perkpackagedata)) {
    return false;
  }

  if(self.perkpackagedata.state != 1) {
    return false;
  }

  return true;
}

function function_b05fb8c500b28d6c(state) {
  if(!isDefined(self.var_6e6f241f7964127e)) {
    self.var_6e6f241f7964127e = [];
  }

  self.var_6e6f241f7964127e[self.var_6e6f241f7964127e.size] = state;

  if(!self.var_715f429307367d79) {
    function_7c227010c3877db0();
  }
}

function private function_7c227010c3877db0() {
  self notify(#"hash_fcb6e15b942ea06f");
  self endon(#"hash_fcb6e15b942ea06f");
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self.var_715f429307367d79 = 1;

  while(self.var_6e6f241f7964127e.size > 0) {
    self setclientomnvar("ui_perk_package_state", self.var_6e6f241f7964127e[0]);
    self.var_6e6f241f7964127e[0] = undefined;
    function_cdc669dbc8ea2101(self.var_6e6f241f7964127e);
    wait 0.25;
  }

  self.var_715f429307367d79 = 0;
}

function perkpackage_setstate(newstate) {
  thread function_b05fb8c500b28d6c(newstate);
  self.perkpackagedata.state = newstate;
}

function perkpackage_getfirstfieldupgrade() {
  fieldupgrade = self.loadoutfieldupgrade1;

  if(isDefined(self.overridefieldupgrade1)) {
    fieldupgrade = self.overridefieldupgrade1;
  }

  if(isDefined(self.var_f20215e1fa71682a)) {
    fieldupgrade = self.var_f20215e1fa71682a;
  }

  return fieldupgrade;
}

function function_b011cffc9179b6f9(firstupgrade) {
  if(self.loadoutfieldupgrade1 == firstupgrade) {
    attachments = self.var_6dd76aa72f0c26e1;
  } else if(self.loadoutfieldupgrade2 == firstupgrade) {
    attachments = self.var_3834964fc455658e;
  }

  if(self.overridefieldupgrade1) {
    attachments = self.var_9af0e57bcf353e4d ?? [];
  }

  if(self.var_f20215e1fa71682a) {
    attachments = [];
  }

  return attachments ?? [];
}

function function_7eb91cbefdd85734() {
  return self.var_6b08217cbc33ea5c;
}

function perkpackage_getsecondfieldupgrade() {
  fieldupgrade = self.loadoutfieldupgrade2;

  if(isDefined(self.overridefieldupgrade2)) {
    fieldupgrade = self.overridefieldupgrade2;
  }

  return fieldupgrade;
}

function function_8aa68b3f780acd05(secondupgrade) {
  if(self.loadoutfieldupgrade1 == secondupgrade) {
    attachments = self.var_6dd76aa72f0c26e1;
  } else if(self.loadoutfieldupgrade2 == secondupgrade) {
    attachments = self.var_3834964fc455658e;
  }

  if(self.overridefieldupgrade2) {
    attachments = self.var_210b69c5565617da ?? [];
  }

  return attachments ?? [];
}

function function_da8da44d2b6eaa58() {
  return self.var_5e73e76f67b0afed;
}

function perkpackage_initpersdata() {
  self.perkpackagedata = self.pers["perkPackageData"];

  if(!isDefined(self.perkpackagedata)) {
    self.perkpackagedata = spawnStruct();
    self.perkpackagedata.state = 0;
    self.perkpackagedata.forcereset = 0;
    self.perkpackagedata.isusing = 0;
    self.perkpackagedata.firstupgrade = undefined;
    self.perkpackagedata.var_f53c01849a742526 = [];
    self.perkpackagedata.secondupgrade = undefined;
    self.perkpackagedata.var_fb3dd6572ad66784 = [];
    self.perkpackagedata.super = "super_select";
    self.perkpackagedata.var_e9a4b6536100281 = [];
    self.perkpackagedata.istwomode = 0;
    self.perkpackagedata.lastsuper = undefined;
    self.perkpackagedata.var_64f1fef77c371835 = undefined;
    self.perkpackagedata.giveonspawn = getdvarint(@ "hash_71b04bfc490e137a", 0);
    self.perkpackagedata.var_95c5f5d416cfe27a = istrue(level.superglobals.var_385fefa79e4f1bde);
    self.pers["perkPackageData"] = self.perkpackagedata;

    if(!isagent(self)) {
      self setclientomnvar("ui_perk_package_state", self.perkpackagedata.state);
    }

    if(isDefined(self.perkpackagedata.overridepointsneeded)) {
      supers_mp::function_7c7012c332084e14();
    }
  }
}

function perkpackage_getperkicon() {
  return "hud_icon_perk_blast_shield";
}

function perkpackage_openselect() {
  canopenmenu = perkpackagemenu_canactivatesuper();
  isready = perkpackage_isreadytoupgrade();

  if(!canopenmenu) {
    return 0;
  }

  if(!isready) {
    return 0;
  }

  thread perkpackagemenu_openmenu();
  self notify(#"hash_8426ddb67417b717");
  thread function_686002b6684d2d59();
  return 1;
}

function function_686002b6684d2d59() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  waitframe();
  self notify(#"hash_d4a610d7fafe1606");
}

function perkpackagemenu_openmenu() {
  val::set("ppmenu", "killstreaks", 0);
  val::set("ppmenu", "offhand_weapons", 0);
  self notifyonplayercommand("perkPackageMenu_option1", "+smoke");
  self notifyonplayercommand("perkPackageMenu_option2", "+frag");
  thread perkpackagemenu_closeinputthink();
  success = perkpackagemenu_menuthink();
  success = istrue(success);

  if(isDefined(self)) {
    self notify(#"hash_be1c531304e41fa2");
    var_57e1a16739ee674b = !success;

    if(player::isreallyalive(self)) {
      self notifyonplayercommandremove("perkPackageMenu_option1", "+smoke");
      self notifyonplayercommandremove("perkPackageMenu_option2", "+frag");
      supers_mp::superusefinished(var_57e1a16739ee674b, 1);
      val::reset_all("ppmenu");
    } else if(!player::isreallyalive(self) && var_57e1a16739ee674b) {
      thread function_a5f4559b262c0f4f();
    }

    if(success) {
      perkpackage_awardperkpackageupgrade();
      return;
    }

    self.perkpackagedata.super = "super_select";
    self.perkpackagedata.var_e9a4b6536100281 = [];
  }
}

function perkpackagemenu_menuthink() {
  level endon(#"game_ended");
  self endon(#"disconnect");
  self endon(#"giveLoadout_start");
  perkpackage_setstate(2);
  function_1e8e9a75ecac4fae(1);
  var_7c497237906c6a12 = getdvarfloat(@ "hash_6baabdf45e17acc1", 0);
  wait var_7c497237906c6a12;
  result = utility::waittill_any_return("perkPackageMenu_option1", "perkPackageMenu_option2", "perkPackageMenu_close", "death", "super_disable_start");
  shouldactivate = 0;
  function_1e8e9a75ecac4fae(0);

  if(result == "perkPackageMenu_option1") {
    perkpackage_setstate(3);
    shouldactivate = 1;
  } else if(result == "perkPackageMenu_option2") {
    perkpackage_setstate(4);
    shouldactivate = 1;
  } else {
    perkpackage_setstate(1);
    shouldactivate = 0;
    wait 0.3;
  }

  if(!perkpackagemenu_canactivatesuper()) {
    shouldactivate = 0;
  }

  return shouldactivate;
}

function function_1e8e9a75ecac4fae(isdisabled) {
  if(isdisabled) {
    val::set("perkpackage_menu", "usability", 0);
    val::set("perkpackage_menu", "ascender_use", 0);
    val::set("perkpackage_menu", "vehicle_use", 0);
    return;
  }

  val::reset_all("perkpackage_menu");
}

function function_a5f4559b262c0f4f() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"hash_be1c531304e41fa2");
  utility::waittill_any("spawned_player", "laststand_revived");

  if(!isDefined(self)) {
    return 0;
  }

  superinfo = supers_mp::getcurrentsuper();

  if(isDefined(superinfo)) {
    supers_mp::setsuperexpended(0);
    superinfo.wasrefunded = 1;
    supers_mp::setsuperbasepoints(supers_mp::getsuperpointsneeded());
  }
}

function perkpackagemenu_closeinputthink() {
  level endon(#"game_ended");
  self endon(#"disconnect");
  self endon(#"giveLoadout_start");
  self endon(#"hash_be1c531304e41fa2");

  while(true) {
    if(!perkpackagemenu_canactivatesuper()) {
      self notify(#"perkPackageMenu_close");
    }

    wait 0.05;
  }
}

function perkpackagemenu_canactivatesuper() {
  if(self useButtonPressed() || self attackButtonPressed() || self adsButtonPressed() || self meleeButtonPressed()) {
    return false;
  }

  if(!val::get("supers")) {
    return false;
  }

  if(self isonladder()) {
    return false;
  }

  return true;
}

function perkpackage_awardperkpackageupgrade() {
  level endon(#"game_ended");
  self endon(#"disconnect");
  self endon(#"giveLoadout_start");
  superref = undefined;

  if(self.perkpackagedata.state == 3) {
    superref = perkpackage_getfirstfieldupgrade();
    attachments = function_b011cffc9179b6f9(superref);
  } else if(self.perkpackagedata.state == 4) {
    superref = perkpackage_getsecondfieldupgrade();
    attachments = function_8aa68b3f780acd05(superref);
  }

  if(isDefined(superref)) {
    superinfo = supers_mp::getcurrentsuper();
    self.perkpackagedata.super = superref;
    self.perkpackagedata.var_e9a4b6536100281 = attachments;

    if(!function_587a64dc2ca54554(superref)) {
      supers_mp::givesuper(self.perkpackagedata.super, 0, 1, undefined, attachments);
    }

    self.perkpackagedata.lastsuper = superref;
    self.perkpackagedata.var_64f1fef77c371835 = attachments;

    if(supers_mp::function_6cb748aa8fcb575b(self.perkpackagedata.lastsuper)) {
      supers_mp::function_e588c6513c782be0(self.perkpackagedata.lastsuper);
    }

    if(true) {
      if(!function_587a64dc2ca54554(superref)) {
        var_4c5729c32c933ff2 = supers_mp::getcurrentsuper();
        result = perkpackage_forceusesuper(var_4c5729c32c933ff2, superinfo, attachments);

        if(!result) {
          self notify(#"perkpackage_failed_super");
        } else if(isDefined(level.gamemodebundle) && level.gamemodebundle.var_ed83f0f1668a6ed2) {
          thread function_487b84477d9313cf();
        }
      } else {
        function_f8c6a1906195cb4e(superref);
      }

      return;
    }

    thread perkpackagemenu_disableoffhanduse(0.3);
  }
}

function function_587a64dc2ca54554(superref) {
  if(!isDefined(level.gamemodebundle) || !level.gamemodebundle.var_ed83f0f1668a6ed2) {
    return false;
  }

  if(function_1f400f00ba12ac81(superref) || function_66276baeca101c8b(superref)) {
    if(!isDefined(self.perkpackagedata.var_2852e6bfa94d6db1)) {
      self.perkpackagedata.var_2852e6bfa94d6db1 = [];
    }

    if(self.perkpackagedata.var_2852e6bfa94d6db1[superref]) {
      return true;
    } else {
      return false;
    }
  }

  return false;
}

function function_f8c6a1906195cb4e(superref) {
  msg = function_d8d70216d2625d20(superref);

  switch (superref) {
    case #"hash_caf53e8cfa3f875d":
      self.var_7c99c656f84a5f2a = 1;
      break;
    case #"hash_2a2d382fc09b9c1b":
      self.var_b590d8a08fa6c901 = 1;
      break;
  }

  self notify(msg, "success");

  if(function_1f400f00ba12ac81(superref)) {
    self.var_7498cbde80958ac7 = 1;
    thread function_487b84477d9313cf(superref, 1);

    if(function_1f400f00ba12ac81(superref)) {
      self.perkpackagedata.var_2852e6bfa94d6db1[superref] = undefined;
    }

    return;
  }

  function_6c56fa45e81c0b9d();
  perkpackage_setstate(1);
  supers_mp::setsuperbasepoints(500);
  return 1;
}

function function_487b84477d9313cf(var_46b9aee332ab2cef, skipwait) {
  self notify(#"hash_b6e068e7236c4561");
  self endon(#"death_or_disconnect");
  self endon(#"hash_b6e068e7236c4561");
  level endon(#"game_ended");
  firstupgrade = perkpackage_getfirstfieldupgrade();
  secondupgrade = perkpackage_getsecondfieldupgrade();
  superref = undefined;
  shouldclear = istrue(level.var_88ed2e42c358210c);

  if(self.super.staticdata.isweapon) {
    result = utility::waittill_any_return("super_use_finish", "weapon_change");

    if(result == "weapon_change") {
      result = utility::waittill_any_return("super_use_finish", "weapon_change");

      if(result == "weapon_change") {
        superref = self.super.staticdata.ref;
        clipammo = self.super.var_af5bd93c7223b946;
        stockammo = self.super.var_c25aa4af3452dc6;

        if(isDefined(clipammo) && isDefined(stockammo) && (clipammo >= 0 || stockammo >= 0)) {
          var_a144448ac35d89de = supers_mp::getsuperid(firstupgrade);
          self setclientomnvar("ui_perk_package_super1", var_a144448ac35d89de);
          var_20374b325e7d6d6c = supers_mp::getsuperid(secondupgrade);
          self setclientomnvar("ui_perk_package_super2", var_20374b325e7d6d6c);

          if(!isDefined(self.perkpackagedata.weaponclipammo)) {
            self.perkpackagedata.weaponclipammo = [];
          }

          if(!isDefined(self.perkpackagedata.weaponstockammo)) {
            self.perkpackagedata.weaponstockammo = [];
          }

          self.perkpackagedata.weaponclipammo[superref] = clipammo;
          self.perkpackagedata.weaponstockammo[superref] = stockammo;
          thread function_d02ec706b783e4ab();
          function_6c56fa45e81c0b9d();
          perkpackage_setstate(1);
          supers_mp::setsuperbasepoints(500);
          return;
        } else if(superref == firstupgrade) {
          superref = secondupgrade;
        } else {
          superref = firstupgrade;
        }
      }
    }
  } else if(!skipwait) {
    self waittill(#"super_use_finished");
  }

  if(!isDefined(var_46b9aee332ab2cef)) {
    var_46b9aee332ab2cef = self.super.staticdata.ref;
  }

  if(function_1f400f00ba12ac81(var_46b9aee332ab2cef) || function_66276baeca101c8b(var_46b9aee332ab2cef)) {
    if(!self.perkpackagedata.var_2852e6bfa94d6db1[var_46b9aee332ab2cef]) {
      self.perkpackagedata.var_2852e6bfa94d6db1[var_46b9aee332ab2cef] = 1;
      thread function_5b78fb0b469a1db8();
      thread function_9a26be473a1995b0(var_46b9aee332ab2cef);
      wait 1;
      function_6c56fa45e81c0b9d();
      perkpackage_setstate(1);
      supers_mp::setsuperbasepoints(500);
      return;
    }
  }

  if(!isDefined(superref) && self.perkpackagedata.state == 3) {
    superref = secondupgrade;
  } else if(!isDefined(superref) && self.perkpackagedata.state == 4) {
    superref = firstupgrade;
  }

  if(isDefined(self.perkpackagedata)) {
    self.perkpackagedata.istwomode = 0;

    if(isDefined(self.perkpackagedata.weaponclipammo[superref]) && isDefined(self.perkpackagedata.weaponstockammo[superref])) {
      self.perkpackagedata.var_97b887f1826cf9b8 = 1;
      thread function_5b78fb0b469a1db8();
    }
  }

  if(function_1f400f00ba12ac81(superref) || function_66276baeca101c8b(superref)) {
    if(isDefined(self.perkpackagedata.var_2852e6bfa94d6db1) && self.perkpackagedata.var_2852e6bfa94d6db1[superref]) {
      shouldclear = 1;
    }
  }

  if(isDefined(superref)) {
    if(shouldclear) {
      function_6c56fa45e81c0b9d();
      perkpackage_setstate(1);
      return;
    }

    perkpackage_giveimmediate(superref);
    self.var_7498cbde80958ac7 = 0;
  }
}

function function_d02ec706b783e4ab() {
  self notify(#"hash_9c5d2683709801e5");
  level endon(#"game_ended");
  self endon(#"hash_9c5d2683709801e5");
  result = utility::waittill_any_return("super_use_finish", "death");

  if(result == "death") {
    self.perkpackagedata.weaponclipammo = undefined;
    self.perkpackagedata.weaponstockammo = undefined;
    return;
  }

  superref = self.super.staticdata.ref;
  self.perkpackagedata.weaponclipammo[superref] = undefined;
  self.perkpackagedata.weaponstockammo[superref] = undefined;

  if(self.perkpackagedata.weaponclipammo.size > 0 || self.perkpackagedata.weaponstockammo.size > 0) {
    thread function_d02ec706b783e4ab();
  }
}

function function_5b78fb0b469a1db8() {
  self notify(#"hash_e528046a1dd40dc8");
  level endon(#"game_ended");
  self endon(#"hash_e528046a1dd40dc8");
  self waittill(#"death");
  self.perkpackagedata.var_2852e6bfa94d6db1 = undefined;
  self.perkpackagedata.var_97b887f1826cf9b8 = undefined;
}

function function_9a26be473a1995b0(superref) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"super_use_finished");

  if(superref == "super_deployed_decoy") {
    ent = undefined;

    foreach(decoy in self.var_70e47e4d766ba906) {
      ent = decoy;
    }

    ent waittill(#"hash_e3701ace4b44fe80");
  } else if(superref == "super_tac_camera") {
    self waittill(#"hash_70ad802d77d7083a");
  } else {
    return;
  }

  firstupgrade = perkpackage_getfirstfieldupgrade();
  secondupgrade = perkpackage_getsecondfieldupgrade();

  if(superref == firstupgrade) {
    self.perkpackagedata.state = 3;
  } else {
    self.perkpackagedata.state = 4;
  }

  function_487b84477d9313cf(superref, 1);
}

function function_3cec82ba2ae6e1c3() {
  if(self.perkpackagedata.istwomode || self.perkpackagedata.var_97b887f1826cf9b8) {
    superinfo = supers_mp::getcurrentsuper();

    if(isDefined(level.gamemodebundle) && isDefined(superinfo) && isDefined(superinfo.staticdata) && isDefined(superinfo.staticdata.ref) && isDefined(self.perkpackagedata.weaponclipammo[superinfo.staticdata.ref]) && isDefined(self.perkpackagedata.weaponstockammo[superinfo.staticdata.ref]) && level.gamemodebundle.var_ed83f0f1668a6ed2) {
      if(self.perkpackagedata.var_97b887f1826cf9b8) {
        self.perkpackagedata.var_97b887f1826cf9b8 = undefined;
      }

      return true;
    }
  }

  return false;
}

function function_1f400f00ba12ac81(superref) {
  switch (superref) {
    case #"hash_d2e07f72a95c89d0":
      return true;
    default:
      return false;
  }

  return false;
}

function function_66276baeca101c8b(superref) {
  switch (superref) {
    case #"hash_2a2d382fc09b9c1b":
      return true;
    default:
      return false;
  }

  return false;
}

function function_d8d70216d2625d20(superref) {
  msg = undefined;

  switch (superref) {
    case #"hash_d2e07f72a95c89d0":
      msg = "activateDecoy";
      break;
    case #"hash_2a2d382fc09b9c1b":
      msg = "activateCamera";
      break;
  }

  return msg;
}

function perkpackage_forceusesuper(superinfo, var_54c7c27937f5af55, var_e9a4b6536100281) {
  self.perkpackagedata.var_d3a6043ef81c7c4a = 0;
  thread perkpackage_waitforsuperfinish();
  superref = supers_mp::getcurrentsuperref();

  if(!isDefined(superref)) {
    return 0;
  }

  superweapon = level.superglobals.staticsuperdata[superref].weapon;

  if(!isDefined(superweapon)) {
    return 0;
  }

  var_4588ed7d75a32bf6 = level.superglobals.staticsuperdata[superref].objweapon ?? weapon_utility::function_d2c8356dc369d9ce(superweapon);

  if(isarray(var_e9a4b6536100281)) {
    if((superinfo.staticdata.weapon == % "super_default_mp" || superinfo.staticdata.weapon == % "super_minor_default_mp") && superinfo.staticdata.weapontype == "BULLETWEAPON" && superinfo.staticdata.useweapon) {
      superinfo.var_7ef7600ff6978d76 = superinfo.staticdata.useweapon;
      superinfo.var_7ef7600ff6978d76 = superinfo.var_7ef7600ff6978d76 withattachments(var_e9a4b6536100281);
    } else {
      var_4588ed7d75a32bf6 = var_4588ed7d75a32bf6 withattachments(var_e9a4b6536100281);
    }
  }

  thread perkpackagemenu_disableoffhanduse(0.3);
  iscanceled = 0;

  if(%"super_default_mp" != superweapon) {
    iscanceled = !supers_mp::function_d629c90761cd2a1c(var_4588ed7d75a32bf6);

    if(isDefined(self.perks["wildcard_field_captain"]) && isDefined(self.perks["specialty_overcharge_field_upgrade"])) {
      pointsneeded = supers_mp::getsuperpointsneeded(var_54c7c27937f5af55);

      if(var_54c7c27937f5af55.basepoints >= pointsneeded) {
        self.perkpackagedata.var_d3a6043ef81c7c4a = 1;
      } else {
        self.overclockcharge = var_54c7c27937f5af55.basepoints;
      }
    }
  }

  if(iscanceled) {
    result = 0;
  } else {
    result = supers_mp::trysuperusebegin(var_4588ed7d75a32bf6);
  }

  if(!result) {
    perkpackage_setstate(1);
    self.perkpackagedata.super = "super_select";
    self.perkpackagedata.var_e9a4b6536100281 = [];
    supers_mp::givesuper(self.perkpackagedata.super, 0, 1);

    if(self.perkpackagedata.var_d3a6043ef81c7c4a) {
      supers_mp::givesuperpoints(pointsneeded);
    }
  }

  return result;
}

function perkpackage_waitforsuperfinish() {
  self endon(#"disconnect");
  self.perkpackagedata.isusing = 1;
  msg = perkpackage_waitforsuperfinishinternal();

  if(self.perkpackagedata.var_d3a6043ef81c7c4a) {
    perkpackage_setstate(1);
    self.perkpackagedata.super = "super_select";
    self.perkpackagedata.var_e9a4b6536100281 = [];
    supers_mp::givesuper(self.perkpackagedata.super, 0, 1);
  }

  self.perkpackagedata.isusing = 0;
}

function perkpackage_waitforsuperfinishinternal() {
  level endon(#"game_ended");
  self endon(#"giveLoadout_start");
  self endon(#"perkpackage_failed_super");
  return utility::waittill_any_return("super_use_finished");
}

function perkpackage_waitforsupercanceled(superweapon) {
  self endon(#"offhand_fired");
  superoffhand = undefined;
  starttime = gettime();

  while(true) {
    offhand = self getheldoffhand();

    if(offhand == superweapon) {
      superoffhand = offhand;
      break;
    }

    endtime = gettime();

    if(endtime - starttime > 400) {
      return 1;
    }

    wait 0.05;
  }

  while(true) {
    offhand = self getheldoffhand();

    if(offhand != superoffhand) {
      return 1;
    }

    wait 0.05;
  }
}

function perkpackagemenu_disableoffhanduse(duration) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"giveLoadout_start");
  val::set("field_upgrade_pro", "offhand_primary_weapons", 0);
  val::set("field_upgrade_pro", "offhand_secondary_weapons", 0);
  wait duration;
  val::reset_all("field_upgrade_pro");
}

function perkpackage_givedebug(superref, blueprintindex, attachments) {
  perkpackage_giveimmediate(superref, undefined, undefined, blueprintindex, 1, attachments);
}

function perkpackage_giveimmediate(superref, var_9ca4694cf2da3bcd, var_380c922ad517de09, blueprintindex, immediate = 1, var_f53c01849a742526, var_fb3dd6572ad66784) {
  if(!isPlayer(self)) {
    return;
  }

  perkpackage_initpersdata();
  self.perkpackagedata.istwomode = 0;
  supers_mp::function_7c7012c332084e14();

  if(superref == "super_select") {
    if(!isDefined(var_9ca4694cf2da3bcd)) {
      var_9ca4694cf2da3bcd = "super_deployed_decoy";
    }

    if(!isDefined(var_380c922ad517de09)) {
      var_380c922ad517de09 = "super_tac_camera";
    }

    self.perkpackagedata.istwomode = 1;
    supers_mp::function_f520ad17bbf59ded();
    perkpackage_giveoverridefieldupgrades(var_9ca4694cf2da3bcd, var_380c922ad517de09, var_f53c01849a742526, var_fb3dd6572ad66784);
  } else {
    if(!level.superglobals.staticsuperdata[superref]) {
      var_51785cceabf74c0e = level.superglobals.var_4612a7553fea5cf8[superref];

      if(var_51785cceabf74c0e) {
        superref = var_51785cceabf74c0e.var_df88bd10b692cc9f;
      }
    }

    perkpackage_giveoverridefieldupgrades(superref, undefined, var_f53c01849a742526, var_fb3dd6572ad66784);
    supers_mp::givesuper(superref, 0, immediate, blueprintindex, var_f53c01849a742526);
  }

  self.perkpackagedata.super = superref;
  self.perkpackagedata.var_e9a4b6536100281 = var_f53c01849a742526 ?? [];

  if(immediate && (isbrgamemode() || isdmzgamemode())) {
    thread supers_mp::function_cb3e288a8ed4df3e(1);
    thread supers_mp::handlesuperuistatechange(2);
  }
}

function function_74d21cbb27f74e78(id) {
  if(!isDefined(level.superglobals.staticsuperdata)) {
    return "none";
  }

  foreach(staticsuperdata in level.superglobals.staticsuperdata) {
    if(staticsuperdata.id === id) {
      return staticsuperdata.ref;
    }
  }

  return "none";
}

function perkpackage_giveoverridefieldupgrades(fieldupgrade1, fieldupgrade2, var_444c784249efbba1, var_947d89a293ed194e) {
  self.overridefieldupgrade1 = fieldupgrade1 ?? "none";
  self.overridefieldupgrade2 = fieldupgrade2 ?? "none";
  self.var_9af0e57bcf353e4d = var_444c784249efbba1 ?? [];
  self.var_210b69c5565617da = var_947d89a293ed194e ?? [];
  perkpackage_updateifchanged();
}

function perkpackage_resetoverridefieldupgrades() {
  self.overridefieldupgrade1 = undefined;
  self.overridefieldupgrade2 = undefined;
  self.var_9af0e57bcf353e4d = [];
  self.var_210b69c5565617da = [];
}

function perkpackage_reset() {
  self.perkpackagedata.forcereset = 1;
  self.var_715f429307367d79 = 0;
  self.var_6e6f241f7964127e = [];
  perkpackage_updateifchanged();
}

function function_a921047acdb4eb1f() {
  if(isDefined(self.pers["perkPackageData"])) {
    self.pers["perkPackageData"].forcereset = 1;
  }
}