/**********************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\supers\super_suppression_rounds.gsc
**********************************************************/

#using scripts\mp\talking_gun.gsc;
#using scripts\mp\utility\callback_group.gsc;
#using scripts\common\ae_utility;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\weapon;
#using scripts\mp\analyticslog;
#using scripts\mp\challenges;
#using scripts\mp\hud_message;
#using scripts\mp\loot\common_item_ammo;
#using scripts\mp\supers;
#using scripts\mp\supers\super_stoppingpower;
#using scripts\mp\utility\perk;
#using scripts\mp\utility\weapon;
#using scripts\mp\weapons;

#namespace super_suppression_rounds;

function suppressionrounds_init() {
  level.onweapondropcreated callback_group::callback_subscribe(&function_5321a98e5274c990, level);
  level.onweapondroppickedup callback_group::callback_subscribe(&function_c20e3acc5aca3c4d, level);
}

function suppressionrounds_beginuse() {
  playerweaponobj = self.lastnormalweaponobj;
  var_aeef81b700291007 = nullweapon();

  if(weapon::ismeleeonly(playerweaponobj) || weapon::issuperweapon(playerweaponobj) || weapon::iskillstreakweapon(playerweaponobj) || weapon::isgamemodeweapon(playerweaponobj) || weapon::issinglehitweapon(playerweaponobj.basename) || weapon::isminigunweapon(playerweaponobj) || !function_8b64f0e52dd5ddb3(playerweaponobj) || playerweaponobj.basename == level.defaultfist) {
    if(utility::issharedfuncdefined(#"hud", #"showerrormessage")) {
      self[[utility::getsharedfunc(#"hud", #"showerrormessage")]](%"mp/support_box_incompat");
    }

    return false;
  }

  result = super_stoppingpower::stoppingpower_cancelreload();

  if(!result) {
    return false;
  }

  function_4c1196061cf443e8(playerweaponobj);

  setdevdvarifuninitialized(@ "hash_cf7e828b80157a7e", 0);
  setdevdvarifuninitialized(@ "hash_e99f272dcc64b03c", "<dev string:x24>");
  setdevdvarifuninitialized(@ "hash_c3573be192cb700f", 0.7);

  challenges::function_a0936b0e5b4550f3("super_suppression_rounds", ae_utility::function_2d1565a236387b2(#"loadout_item_method", #"use"));
  talking_gun::talkinggun_event(self, #"equipment_deployed");
  return true;
}

function suppressionrounds_stopuse() {}

function function_8b64f0e52dd5ddb3(objweapon) {
  if(!self isalternatemode(objweapon)) {
    return 1;
  }

  underbarrel = objweapon.underbarrel;
  return weapons::isattachmentselectfire(objweapon, underbarrel);
}

function function_4c1196061cf443e8(playerweaponobj) {
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");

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
      var_ff11fc9689b87361 = clipammo * 2;

      if(isakimbo) {
        var_ff11fc9689b87361 *= 2;
      }

      function_13d429851325e7a1(self, weaponobj, var_ff11fc9689b87361);

      if(true) {
        if(isakimbo) {
          clipammo = self getweaponammoclip(weaponobj, "left") + self getweaponammoclip(weaponobj, "right");
          stockammo = self getweaponammostock(weaponobj);
          oldammo = clipammo + stockammo;
          newammo = int(min(weaponmaxammo(weaponobj), oldammo + var_ff11fc9689b87361));
          self setweaponammostock(weaponobj, newammo);
          self setweaponammoclip(weaponobj, 0, "left");
          self setweaponammoclip(weaponobj, 0, "right");
          continue;
        }

        clipammo = self getweaponammoclip(weaponobj);
        stockammo = self getweaponammostock(weaponobj);
        oldammo = clipammo + stockammo;
        maxammo = weaponmaxammo(weaponobj);
        totalammo = oldammo + var_ff11fc9689b87361;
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

  thread function_4eeccabbfa08ff2a(playerweaponobj, stockammo, excessammo);
  return true;
}

function function_4eeccabbfa08ff2a(weaponobj, stockammo, excessammo) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");

  while(true) {
    if(self getcurrentprimaryweapon() != weaponobj) {
      break;
    }

    currentammo = self getweaponammoclip(weaponobj);

    if(currentammo > 0) {
      thread hud_message::showsplash("suppression_rounds_activated", undefined, self);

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

function function_13d429851325e7a1(player, objweapon, numrounds) {
  var_62a1970b3ee932ab = spawnStruct();
  var_62a1970b3ee932ab.player = player;
  var_62a1970b3ee932ab.objweapon = objweapon;
  var_62a1970b3ee932ab.rounds = numrounds;
  var_62a1970b3ee932ab.var_6422b804364eb10c = 0;
  var_62a1970b3ee932ab.kills = 0;
  function_9282051e1af4ba51(player, var_62a1970b3ee932ab);
}

function function_3c87e178070337a5() {
  perkarray = self.var_c63f8fe481c40028;

  foreach(perk in perkarray) {
    perk::giveperk(perk);
  }
}

function function_78893ed909402ff6() {
  perkarray = self.var_c63f8fe481c40028;

  foreach(perk in perkarray) {
    if(isDefined(self.perks[perk])) {
      perk::removeperk(perk);
    }
  }
}

function function_51e19ee3f7505bdc() {
  perkarray = self.var_c63f8fe481c40028;

  if(!isDefined(perkarray)) {
    return 0;
  }

  var_fd92b8fb4acb19f4 = 1;

  foreach(perk in perkarray) {
    if(!isDefined(self.perks[perk])) {
      var_fd92b8fb4acb19f4 = 0;
      break;
    }
  }

  return var_fd92b8fb4acb19f4;
}

function function_9282051e1af4ba51(player, var_62a1970b3ee932ab) {
  if(!isDefined(player.var_62a1970b3ee932ab)) {
    player.var_62a1970b3ee932ab = [];
  }

  if(!isDefined(player.var_c63f8fe481c40028)) {
    player.var_c63f8fe481c40028 = ["specialty_bulletsuppress", "specialty_bulletpenetration", "specialty_armorpiercingks", "specialty_fastreload"];
  }

  id = weapon::getcompleteweaponnamenoalt(var_62a1970b3ee932ab.objweapon);
  var_b2d4b3d4e4e28bf0 = player.var_62a1970b3ee932ab[id];

  if(isDefined(var_b2d4b3d4e4e28bf0)) {
    var_b2d4b3d4e4e28bf0 thread suppressionrounds_removeapr();
  }

  player.var_62a1970b3ee932ab[id] = var_62a1970b3ee932ab;
  var_62a1970b3ee932ab thread function_53c2cb694f79ffa0();
  var_62a1970b3ee932ab thread function_30885495eddbf28c();
  var_62a1970b3ee932ab thread function_a6b60901b6cbba79();
  var_62a1970b3ee932ab thread function_762f9818430e7ea1();
  var_62a1970b3ee932ab thread function_475a039b14078745();
  player thread function_b0f15c2dd6069a58();
}

function function_e6b3ada0b717e4ce(player) {
  return !isDefined(player.var_62a1970b3ee932ab);
}

function suppressionrounds_hasaprrounds() {
  var_62a1970b3ee932ab = function_cddd9da84018c98(self getcurrentweapon());
  return isDefined(var_62a1970b3ee932ab) && var_62a1970b3ee932ab.var_6422b804364eb10c;
}

function function_5321a98e5274c990(weaponentity, droppingplayer, weaponobj) {
  if(!(isDefined(weaponentity) && isDefined(droppingplayer))) {
    return;
  }

  var_62a1970b3ee932ab = droppingplayer function_cddd9da84018c98(weaponobj);
  weaponentity.var_62a1970b3ee932ab = var_62a1970b3ee932ab;
}

function function_c20e3acc5aca3c4d(weaponentity, var_5b2075a06ef16da1, weaponobj) {
  if(!isDefined(weaponentity.var_62a1970b3ee932ab)) {
    return;
  }

  var_62a1970b3ee932ab = weaponentity.var_62a1970b3ee932ab;
  var_62a1970b3ee932ab.player = var_5b2075a06ef16da1;
  var_62a1970b3ee932ab.var_6422b804364eb10c = 0;
  var_62a1970b3ee932ab.kills = 0;
  function_9282051e1af4ba51(var_5b2075a06ef16da1, var_62a1970b3ee932ab);
}

function function_cddd9da84018c98(objweapon) {
  if(!isDefined(objweapon)) {
    return;
  }

  if(!isDefined(self.var_62a1970b3ee932ab)) {
    return;
  }

  id = weapon::getcompleteweaponnamenoalt(objweapon);
  return self.var_62a1970b3ee932ab[id];
}

function function_762f9818430e7ea1() {
  self endon(#"suppressionRounds_removeAPR");
  self.player endon(#"disconnect");

  while(self.player hasweapon(self.objweapon)) {
    if(function_ec80aa5463676a6(self.player getcurrentweapon())) {
      if(!self.var_6422b804364eb10c) {
        self.player function_3c87e178070337a5();
        self.var_6422b804364eb10c = 1;
      }
    } else if(self.var_6422b804364eb10c) {
      self.player function_78893ed909402ff6();
      self.var_6422b804364eb10c = 0;
    }

    self.player waittill(#"weapon_change");
  }

  thread suppressionrounds_removeapr();
}

function function_475a039b14078745() {
  self endon(#"suppressionRounds_removeAPR");
  self.player endon(#"disconnect");

  while(self.player hasweapon(self.objweapon)) {
    self.player waittill(#"weapon_fired", objweapon);

    if(function_ec80aa5463676a6(objweapon)) {
      self.rounds--;

      if(self.rounds <= 0) {
        break;
      }
    }
  }

  self.player thread function_58223c23e35e8e54(self.objweapon);
  thread suppressionrounds_removeapr();
}

function function_58223c23e35e8e54(objweapon) {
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

function suppressionrounds_removeapr() {
  self notify(#"suppressionRounds_removeAPR");

  if(isDefined(self.player)) {
    if(self.var_6422b804364eb10c) {
      self.player function_78893ed909402ff6();
    }

    function_e494759095d2363f();
  }
}

function function_af25a218515b806e() {
  self notify(#"suppressionRounds_removeAPR");

  if(isDefined(self.player)) {
    function_e494759095d2363f();
  }
}

function function_e494759095d2363f() {
  if(isDefined(self.player.var_62a1970b3ee932ab)) {
    id = weapon::getcompleteweaponnamenoalt(self.objweapon);
    var_62a1970b3ee932ab = self.player.var_62a1970b3ee932ab[id];

    if(var_62a1970b3ee932ab == self) {
      self.player.var_62a1970b3ee932ab[id] = undefined;
    }

    if(isDefined(self.player.super) && isDefined(self.player.super.vehiclehitcount)) {
      self.player challenges::function_a0936b0e5b4550f3("super_suppression_rounds", ae_utility::function_2d1565a236387b2(#"loadout_item_method", #"end"), self.player.super.vehiclehitcount);
      self.player.super.vehiclehitcount = undefined;
    }

    analyticslog::logevent_fieldupgradeexpired(self.player, level.superglobals.staticsuperdata["super_suppression_rounds"].id, self.kills, 0);
  }
}

function suppressionrounds_onkill(weaponobj) {
  if(isDefined(weaponobj)) {
    id = weapon::getcompleteweaponnamenoalt(weaponobj);
    var_62a1970b3ee932ab = self.var_62a1970b3ee932ab[id];

    if(isDefined(var_62a1970b3ee932ab)) {
      if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(self))) {
        if(isDefined(self.leaderboarddata["suppressionRoundsKills"])) {
          self.leaderboarddata["suppressionRoundsKills"] = self.leaderboarddata["suppressionRoundsKills"] + 1;
        }

        if(isDefined(level.leaderboardfunc["suppressionRoundsKills"])) {
          [[level.leaderboardfunc["suppressionRoundsKills"]]](self, 1);
        }

        assert(isint(1) || isfloat(1), "<dev string:x3a>");

        if(isDefined(self.pers["suppressionRoundsKills"])) {
          self.pers["suppressionRoundsKills"] = self.pers["suppressionRoundsKills"] + 1;
        }
      }

      supers_mp::combatrecordsuperkill("super_suppression_rounds");
      var_62a1970b3ee932ab.kills++;
    }
  }
}

function function_ec80aa5463676a6(objweapon) {
  var_d92e665a60076e29 = self.player getammotype(self.objweapon);
  currentammotype = self.player getammotype(objweapon);
  var_e1503b1c0e5d6a3c = var_d92e665a60076e29 == currentammotype;
  return issameweapon(objweapon, self.objweapon, 1) && var_e1503b1c0e5d6a3c;
}

function function_53c2cb694f79ffa0() {
  self.player endon(#"disconnect");
  self endon(#"suppressionRounds_removeAPR");
  self.player waittill(#"death");
  thread suppressionrounds_removeapr();
}

function function_30885495eddbf28c() {
  self.player endon(#"disconnect");
  self endon(#"suppressionRounds_removeAPR");
  level waittill(#"game_ended");
  thread suppressionrounds_removeapr();
}

function function_a6b60901b6cbba79() {
  self.player endon(#"disconnect");
  self endon(#"suppressionRounds_removeAPR");
  self.player waittill(#"hash_acbc7ab957079995");
  thread function_af25a218515b806e();
}

function function_32e5b75a9464b6b3() {
  self.player endon(#"death_or_disconnect");
  self.player perk::giveperk("specialty_fastreload");
  self.player utility::waittill_any("weapon_fired", "weapon_change", "suppressionRounds_removeAPR");
  self.player perk::removeperk("specialty_fastreload");
}

function function_b0f15c2dd6069a58() {
  self endon(#"death_or_disconnect");
  val::set("suppressionRounds", "sprint", 0);
  wait 0.4;
  val::reset_all("suppressionRounds");
}