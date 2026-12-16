/*****************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\supers\super_stoppingpower.gsc
*****************************************************/

#using scripts\mp\utility\callback_group.gsc;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\weapon;
#using scripts\mp\analyticslog;
#using scripts\mp\hud_message;
#using scripts\mp\loot\common_item_ammo;
#using scripts\mp\supers;
#using scripts\mp\utility\perk;
#using scripts\mp\utility\weapon;
#using scripts\mp\weapons;

#namespace super_stoppingpower;

function stoppingpower_init() {
  level.onweapondropcreated callback_group::callback_subscribe(&stoppingpower_onweaponcreated, level);
  level.onweapondroppickedup callback_group::callback_subscribe(&stoppingpower_onweaponpickedup, level);
  utility::registersharedfunc(#"hash_ecae92cdce20a106", #"onkill", &stoppingpower_onkill);
}

function stoppingpower_beginuse() {
  playerweaponobj = self.lastnormalweaponobj;
  var_aeef81b700291007 = nullweapon();

  if(weapon::ismeleeonly(playerweaponobj) || weapon::issuperweapon(playerweaponobj) || weapon::iskillstreakweapon(playerweaponobj) || weapon::isgamemodeweapon(playerweaponobj) || weapon::issinglehitweapon(playerweaponobj.basename) || !stoppingpower_isvalidprimaryoralt(playerweaponobj) || weapon::isfistweapon(playerweaponobj)) {
    if(utility::issharedfuncdefined(#"hud", #"showerrormessage")) {
      self[[utility::getsharedfunc(#"hud", #"showerrormessage")]](%"mp/support_box_incompat");
    }

    return false;
  }

  result = stoppingpower_cancelreload();

  if(!result) {
    return false;
  }

  if(self isalternatemode(playerweaponobj)) {
    var_aeef81b700291007 = playerweaponobj;
    playerweaponobj = playerweaponobj getnoaltweapon();
  } else {
    var_aeef81b700291007 = playerweaponobj getaltweapon();
  }

  var_f3f1ae1911b3c3c6 = [];
  stockammo = 0;
  excessammo = 0;

  if(!isnullweapon(var_aeef81b700291007)) {
    var_f3f1ae1911b3c3c6[var_f3f1ae1911b3c3c6.size] = var_aeef81b700291007;
  }

  var_f3f1ae1911b3c3c6[var_f3f1ae1911b3c3c6.size] = playerweaponobj;

  foreach(weaponobj in var_f3f1ae1911b3c3c6) {
    isakimbo = 0;

    if(weaponobj.isdualwield) {
      isakimbo = 1;
    }

    if(issameweapon(weaponobj, playerweaponobj, 0)) {
      clipammo = weapons::getammooverride(weaponobj);
      var_92085bb6f20e2f11 = clipammo * 1;

      if(isakimbo) {
        var_92085bb6f20e2f11 *= 2;
      }

      thread stoppingpower_givehcr(self, weaponobj, var_92085bb6f20e2f11);

      if(true) {
        if(isakimbo) {
          clipammo = self getweaponammoclip(weaponobj, "left") + self getweaponammoclip(weaponobj, "right");
          stockammo = self getweaponammostock(weaponobj);
          oldammo = clipammo + stockammo;
          newammo = int(min(weaponmaxammo(weaponobj), oldammo + var_92085bb6f20e2f11));
          self setweaponammostock(weaponobj, newammo);
          self setweaponammoclip(weaponobj, 0, "left");
          self setweaponammoclip(weaponobj, 0, "right");
          continue;
        }

        clipammo = self getweaponammoclip(weaponobj);
        stockammo = self getweaponammostock(weaponobj);
        oldammo = clipammo + stockammo;
        maxammo = weaponmaxammo(weaponobj);
        totalammo = oldammo + var_92085bb6f20e2f11;
        excessammo = int(totalammo - maxammo);
        newstockammo = int(min(maxammo, totalammo));
        self setweaponammoclip(weaponobj, 0);

        if(utility::callsharedfunc(#"game", #"iscommonitemenabled")) {
          stockdifference = newstockammo - stockammo;
          item_ammo::function_46e5ccf39665fcf4(weaponobj, 0, 0, 0, stockdifference);
          continue;
        }

        self setweaponammostock(weaponobj, newstockammo);
      }
    }
  }

  thread stoppingpower_waitforreload(playerweaponobj, stockammo, excessammo);
  return true;
}

function stoppingpower_isvalidprimaryoralt(objweapon) {
  if(!self isalternatemode(objweapon)) {
    return 1;
  }

  underbarrel = objweapon.underbarrel;
  return weapons::isattachmentselectfire(objweapon, underbarrel);
}

function stoppingpower_waitforreload(weaponobj, stockammo, excessammo) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");

  while(true) {
    if(self getcurrentprimaryweapon() != weaponobj) {
      break;
    }

    currentammo = self getweaponammoclip(weaponobj);

    if(currentammo > 0) {
      thread hud_message::showsplash("stopping_power_loaded");

      if(excessammo > 0) {
        self setweaponammostock(weaponobj, stockammo + excessammo);
      }

      break;
    }

    waitframe();
  }

  if(utility::issharedfuncdefined(#"supers", #"superusefinished")) {
    [[utility::getsharedfunc(#"supers", #"superusefinished")]]();
  }
}

function stoppingpower_givehcr(player, objweapon, numrounds) {
  hcrdata = spawnStruct();
  hcrdata.player = player;
  hcrdata.objweapon = objweapon;
  hcrdata.rounds = numrounds;
  hcrdata.gavehcr = 0;
  hcrdata.kills = 0;
  stoppingpower_givehcrdata(player, hcrdata);
}

function stoppingpower_givehcrdata(player, hcrdata) {
  if(!isDefined(player.hcrdata)) {
    player.hcrdata = [];
  }

  id = weapon::getcompleteweaponnamenoalt(hcrdata.objweapon);
  var_46cd1686bf7f9f1c = player.hcrdata[id];

  if(isDefined(var_46cd1686bf7f9f1c)) {
    var_46cd1686bf7f9f1c thread stoppingpower_removehcr();
  }

  player.hcrdata[id] = hcrdata;
  hcrdata thread stoppingpower_clearhcrondeath();
  hcrdata thread stoppingpower_clearhcrongameended();
  hcrdata thread stoppingpower_clearhcronperkscleared();
  hcrdata thread stoppingpower_givefastreload();
  player thread stoppingpower_breaksprint();
  hcrdata thread stoppingpower_watchhcrweaponchange();
  hcrdata thread stoppingpower_watchhcrweaponfire();
}

function stoppingpower_onweaponcreated(weaponentity, droppingplayer, weaponobj) {
  if(!(isDefined(weaponentity) && isDefined(droppingplayer))) {
    return;
  }

  hcrdata = droppingplayer stoppingpower_getweaponhcrdata(weaponobj);
  weaponentity.hcrdata = hcrdata;
}

function stoppingpower_onweaponpickedup(weaponentity, var_5b2075a06ef16da1, weaponobj) {
  if(!isDefined(weaponentity.hcrdata)) {
    return;
  }

  hcrdata = weaponentity.hcrdata;
  hcrdata.player = var_5b2075a06ef16da1;
  hcrdata.gavehcr = 0;
  hcrdata.kills = 0;
  stoppingpower_givehcrdata(var_5b2075a06ef16da1, hcrdata);
}

function stoppingpower_getweaponhcrdata(objweapon) {
  if(!isDefined(objweapon)) {
    return;
  }

  if(!isDefined(self.hcrdata)) {
    return;
  }

  id = weapon::getcompleteweaponnamenoalt(objweapon);
  return self.hcrdata[id];
}

function stoppingpower_cancelreload() {
  self endon(#"death_or_disconnect");
  self cancelreload();
  wait 0.05;
  return true;
}

function stoppingpower_watchhcrweaponchange() {
  self endon(#"stoppingPower_removeHCR");
  self.player endon(#"disconnect");

  while(self.player hasweapon(self.objweapon)) {
    if(stoppingpower_ishcrweapon(self.player getcurrentweapon())) {
      if(!self.gavehcr) {
        self.player perk::giveperk("specialty_bulletdamage");
        self.gavehcr = 1;
      }
    } else if(self.gavehcr) {
      self.player perk::removeperk("specialty_bulletdamage");
      self.gavehcr = 0;
    }

    self.player waittill(#"weapon_change");
  }

  thread stoppingpower_removehcr();
}

function stoppingpower_watchhcrweaponfire() {
  self endon(#"stoppingPower_removeHCR");
  self.player endon(#"disconnect");

  while(self.player hasweapon(self.objweapon)) {
    self.player waittill(#"weapon_fired", objweapon);

    if(stoppingpower_ishcrweapon(objweapon)) {
      self.rounds--;

      if(self.rounds <= 0) {
        break;
      }
    }
  }

  self.player thread stoppingpower_tracklastcrossbowshot(self.objweapon);
  thread stoppingpower_removehcr();
}

function stoppingpower_tracklastcrossbowshot(objweapon) {
  self endon(#"disconnect");

  if(!isDefined(self)) {
    return;
  }

  rootname = weapon::getweaponrootname(objweapon);

  if(rootname != "iw9_dm_crossbow") {
    return;
  }

  self.lastcrossbowhadstoppingpower = 1;
  utility::waittill_any_timeout_no_endon_death(2, "weapon_fired", "weapon_change");
  self.lastcrossbowhadstoppingpower = undefined;
}

function stoppingpower_removehcr() {
  self notify(#"stoppingPower_removeHCR");

  if(isDefined(self.player)) {
    if(self.gavehcr) {
      self.player perk::removeperk("specialty_bulletdamage");
    }

    stoppingpower_clearhcrdata();
  }
}

function stoppingpower_loadoutchangeremovehcr() {
  self notify(#"stoppingPower_removeHCR");

  if(isDefined(self.player)) {
    stoppingpower_clearhcrdata();
  }
}

function stoppingpower_clearhcrdata() {
  if(isDefined(self.player.hcrdata)) {
    id = weapon::getcompleteweaponnamenoalt(self.objweapon);
    hcrdata = self.player.hcrdata[id];

    if(hcrdata == self) {
      self.player.hcrdata[id] = undefined;
    }

    analyticslog::logevent_fieldupgradeexpired(self.player, level.superglobals.staticsuperdata["super_support_box"].id, self.kills, 0);
  }
}

function stoppingpower_onkill(weaponobj) {
  if(isDefined(weaponobj)) {
    id = weapon::getcompleteweaponnamenoalt(weaponobj);
    hcrdata = self.hcrdata[id];

    if(isDefined(hcrdata)) {
      if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(self))) {
        if(isDefined(self.leaderboarddata["stoppingPowerKills"])) {
          self.leaderboarddata["stoppingPowerKills"] = self.leaderboarddata["stoppingPowerKills"] + 1;
        }

        if(isDefined(level.leaderboardfunc["stoppingPowerKills"])) {
          [[level.leaderboardfunc["stoppingPowerKills"]]](self, 1);
        }

        assert(isint(1) || isfloat(1), "<dev string:x24>");

        if(isDefined(self.pers["stoppingPowerKills"])) {
          self.pers["stoppingPowerKills"] = self.pers["stoppingPowerKills"] + 1;
        }
      }

      supers_mp::combatrecordsuperkill("super_support_box");
      hcrdata.kills++;
    }
  }
}

function stoppingpower_ishcrweapon(objweapon) {
  var_a3ccb179538bed79 = self.player getammotype(self.objweapon);
  currentammotype = self.player getammotype(objweapon);
  var_e1503b1c0e5d6a3c = var_a3ccb179538bed79 == currentammotype;
  return issameweapon(objweapon, self.objweapon, 1) && var_e1503b1c0e5d6a3c;
}

function stoppingpower_clearhcrondeath() {
  self.player endon(#"disconnect");
  self endon(#"stoppingPower_removeHCR");
  self.player waittill(#"death");
  thread stoppingpower_removehcr();
}

function stoppingpower_clearhcrongameended() {
  self.player endon(#"disconnect");
  self endon(#"stoppingPower_removeHCR");
  level waittill(#"game_ended");
  thread stoppingpower_removehcr();
}

function stoppingpower_clearhcronperkscleared() {
  self.player endon(#"disconnect");
  self endon(#"stoppingPower_removeHCR");
  self.player waittill(#"hash_acbc7ab957079995");
  thread stoppingpower_loadoutchangeremovehcr();
}

function stoppingpower_givefastreload() {
  self.player endon(#"death_or_disconnect");
  self.player perk::giveperk("specialty_fastreload");
  self.player utility::waittill_any("weapon_fired", "weapon_change", "stoppingPower_removeHCR");
  self.player perk::removeperk("specialty_fastreload");
}

function stoppingpower_breaksprint() {
  self endon(#"death_or_disconnect");
  val::set("stoppingPower", "sprint", 0);
  wait 0.4;
  val::reset_all("stoppingPower");
}