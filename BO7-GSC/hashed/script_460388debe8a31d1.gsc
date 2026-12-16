/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_460388debe8a31d1.gsc
**********************************************/

#using scripts\mp\loot\common_inventory.gsc;
#using scripts\mp\mtx_weapon.gsc;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\equipment;
#using scripts\mp\loot\common_item;
#using scripts\mp\utility\player;
#using scripts\mp\utility\player_utility;

#namespace throwing_knife;

function autoexec throwing_knife_init() {
  utility::flag_wait("equipment_initialized");
  level.throwingknifemaxpickups = getdvarfloat(@ "hash_9cf2c444ba60d047", 12);
  level.throwingknifepickuptimeout = getdvarfloat(@ "hash_63a7b50937e43d7b", 20);

  utility::issharedfuncdefined(#"throwing_knife", #"init");

  [[utility::getsharedfunc(#"throwing_knife", #"init")]]();
  equipment_mp::registercallback("equip_throwing_knife", "onGive", &throwing_knife_ongive);
  equipment_mp::registercallback("equip_throwing_knife", "onTake", &throwing_knife_ontake);
  equipment_mp::registercallback("equip_throwing_knife", "onIncrement", &function_720dc05597666561);
}

function throwing_knife_ongive(equipmentref, equipmentslot, variantid, attachments) {
  if(utility::issharedfuncdefined(#"throwing_knife", #"ongive")) {
    self[[utility::getsharedfunc(#"throwing_knife", #"ongive")]](equipmentref, equipmentslot, variantid, attachments);
  }
}

function throwing_knife_ontake(equipmentref, equipmentslot) {
  if(utility::issharedfuncdefined(#"throwing_knife", #"onTake")) {
    self[[utility::getsharedfunc(#"throwing_knife", #"onTake")]](equipmentref, equipmentslot);
  }
}

function function_720dc05597666561(equipmentref, currammo) {
  if(currammo == 0) {
    throwing_knife_ongive(equipmentref);
  }
}

function function_665adad844a8aca1(grenade) {
  if(!isDefined(grenade) || !isDefined(grenade.owner)) {
    return;
  }

  grenade endon(#"death");
  grenade endon(#"explode");
  grenade endon(#"missile_stuck");
  grenade endon(#"missile_change_to_dud");
  grenade endon(#"missile_water_impact");
  grenade.owner endon(#"disconnect");

  while(true) {
    grenade waittill(#"missile_bounced");

    if(!isDefined(grenade.var_b282a86ccac3f9d1)) {
      grenade.var_b282a86ccac3f9d1 = 0;
    }

    grenade.var_b282a86ccac3f9d1++;
    grenade.var_e158d5edf5cf620e = 1;
    callbackparams = {
      #player: grenade.owner, #equipmentref: grenade.equipmentref, #var_b282a86ccac3f9d1: grenade.var_b282a86ccac3f9d1, #var_e158d5edf5cf620e: grenade.var_e158d5edf5cf620e
    };
    callback::callback(#"hash_4daefe35a5154450", callbackparams);
  }
}

function throwing_knife_used(grenade) {
  grenade endon(#"death");
  grenade function_53204409aec2e2b2();
  grenade.bwasunderwater = player_utility::isswimmingunderwater();
  grenade thread function_386df2f34f64d5a2();
  grenade thread function_665adad844a8aca1(grenade);
  grenade makeunusable();

  if(!isDefined(grenade.equipmentref)) {
    if(grenade.weapon_name == "shuriken_mp" || grenade.weapon_name == "shuriken_mp_inert") {
      grenade.equipmentref = "equip_shuriken";
    } else {
      grenade.equipmentref = "equip_throwing_knife";
    }
  }

  stuckto = undefined;
  stuckpart = undefined;
  grenade_owner_name = self.name;
  grenade endon(#"hash_b2b4305b96237bdf");
  grenade waittill(#"missile_stuck", stuckto, stuckpart);
  level notify(#"hash_f8acd64098a6f03f", grenade, "throwingknife_mp", grenade_owner_name);
  hitshield = stuckpart == "tag_flicker";
  hitplayer = isDefined(stuckto) && (isPlayer(stuckto) || isagent(stuckto));

  if(hitplayer && hitshield) {
    stuckto notify(#"shield_hit", grenade);
  }

  if(isDefined(stuckto) && stuckto.var_3ca43042bdfe8877) {
    grenade delete();
    return;
  }

  grenade thread function_6acf92cb30668b35();

  grenade throwing_knife_makepickup();
}

function function_6acf92cb30668b35() {
  self endon(#"death");

  while(true) {
    if(getdvarint(@ "scr_debug_throwingknife") > 0) {
      cylinder(self.origin, self.origin + (0, 0, 64), 64);
    }

    waitframe();
  }
}

function private function_386df2f34f64d5a2() {
  self endon(#"explode");
  self endon(#"death");
  self endon(#"missile_stuck");
  self.owner endon(#"disconnect");

  if(self.inertknife) {
    return 0;
  }

  self waittill(#"missile_water_impact", impactdata);
  self.bwasunderwater = 1;
  thread function_7b675bb5537a7f5d();
}

function private function_7b675bb5537a7f5d() {
  level endon(#"game_end");
  self endon(#"missile_stuck");
  self.owner endon(#"disconnect");
  owner = self.owner;
  newspawnpos = self.origin;
  var_b009bd74c12e1804 = self.weapon_object;
  var_56e9e40657c596e7 = self.angles;
  inertweapon = self.bundle.var_fb47908ea071f955 ?? "throwingknife_mp_inert";

  if(self.weapon_name == "shuriken_mp") {
    inertweapon = "shuriken_mp_inert";
  }

  self waittill(#"missile_change_to_dud", dudpos);
  owner notify(#"hash_b2b4305b96237bdf");

  if(isDefined(dudpos)) {
    newspawnpos = dudpos;
  }

  replacementknife = owner launchgrenade(inertweapon, newspawnpos, (0, 0, 0), undefined, undefined);

  if(isDefined(replacementknife)) {
    replacementknife.inertknife = 1;
    replacementknife.var_b009bd74c12e1804 = var_b009bd74c12e1804;
    replacementknife.angles = var_56e9e40657c596e7;
  }
}

function function_588ffc7587b7cb54(victim) {
  outdmg = 45;
  var_a0be4a2063c309d5 = victim.health - 45 <= 0;

  if(var_a0be4a2063c309d5) {
    outdmg = int(max(victim.health - 1, 1));
  }

  return outdmg;
}

function getcorpstablestate(stuckpart) {
  switch (stuckpart) {
    case #"hash_21fb295da569a24b":
      return "head";
    case #"hash_de9ffaed3aaf2f50":
      return "head";
    case #"hash_402665c8637b5f05":
      return "head";
    case #"hash_b68fa57896eba8d3":
      return "to_";
    case #"hash_75d098324e281f06":
      return "to_";
    case #"hash_270342211f93c022":
      return "ar_";
    case #"hash_274912211fcb218c":
      return "al_";
    case #"hash_d6c67a869aa3949f":
      return "ar_";
    case #"hash_d70b82869ad9bb31":
      return "al_";
    case #"hash_d332e6054003402b":
      return "ar_";
    case #"hash_d3921605404ec06d":
      return "al_";
    case #"hash_74dd72dc5d3dc459":
      return "lr";
    case #"hash_74e38adc5d42674f":
      return "ll_";
    case #"hash_87e17a385203b93f":
      return "lr";
    case #"hash_882682385239dfd1":
      return "ll_";
    case #"hash_34953cef3230c1eb":
      return "lr";
    case #"hash_34f36cef327aaf2d":
      return "ll_";
    default:
      println("<dev string:x24>" + stuckpart + "<dev string:x4c>");
      return;
  }
}

function function_53204409aec2e2b2() {
  var_38239cc1d907f3b = mtx_weapon::function_4903b4967df7673f(self.weapon_object);

  if(var_38239cc1d907f3b) {
    state = self.owner mtx_weapon::function_1e26d71a360eed47();
    self setscriptablepartstate("soulEater", state);
  }
}

function throwing_knife_makepickup() {
  if(!isDefined(self)) {
    return;
  }

  if(level.gametypebundle.var_a66b864dc4e9421e && common_item::items_isenabled() && common_inventory::inventory_isenabled()) {
    spawnoptions = common_item::function_bc5ff2958b71a708(self.origin, self.angles + (90, 0, 0));
    var_6465a4b460ca93e0 = common_item::function_325e28c0fb65c36a(self.equipmentref, 1, spawnoptions);

    foreach(player in level.players) {
      if(player != self.owner) {
        var_6465a4b460ca93e0 disablescriptableplayeruse(player);
      }
    }

    self delete();
    return;
  }

  self makeunusable();
  trigger = spawn("trigger_radius", self.origin, 0, 64, 64);
  trigger.targetname = "dropped_knife";
  trigger enablelinkTo();
  trigger linkTo(self);
  self.knife_trigger = trigger;

  if(!isDefined(level.throwingknives)) {
    level.throwingknives = [];
  }

  temparr = [self];

  foreach(throwingknife in level.throwingknives) {
    if(temparr.size >= level.throwingknifemaxpickups) {
      if(isDefined(throwingknife)) {
        throwingknife throwing_knife_deletepickup();
      }

      continue;
    }

    if(isDefined(throwingknife)) {
      temparr[temparr.size] = throwingknife;
    }
  }

  level.throwingknives = temparr;

  if(self.bundle.var_aa37d375407e8141) {
    self hudoutlineenableforclient(self.owner, self.bundle.var_403b719e5eedcbb5 ?? "defaulthudoutline");
  }

  thread throwing_knife_watchpickup();
  thread throwing_knife_watchpickuptimeout();
  thread function_bfb8f1eaf58e0f48();
}

function throwing_knife_watchpickup() {
  self endon(#"death");
  isbackpackinventoryenabled = 0;

  if(utility::issharedfuncdefined(#"inventory", #"isbackpackinventoryenabled")) {
    isbackpackinventoryenabled = [[utility::getsharedfunc(#"inventory", #"isbackpackinventoryenabled")]]();
  }

  while(true) {
    self.knife_trigger waittill(#"trigger", player);

    if(!isPlayer(player)) {
      continue;
    }

    if(!player player::isreallyalive()) {
      continue;
    }

    if(isDefined(self.owner) && self.owner != player) {
      continue;
    }

    if(isDefined(self.var_b009bd74c12e1804)) {
      if(!player hasweapon(self.var_b009bd74c12e1804) && !isbackpackinventoryenabled) {
        continue;
      }
    }

    if(!isbackpackinventoryenabled && player.alternateweapons.size > 0 && (self.equipmentref == "equip_findia_throwing_knife" && player.alternateweapons[0].receiver == "rex_rec_findia_knives" || player.alternateweapons[1].receiver == "rex_rec_findia_knives") || self.equipmentref == "equip_moscar_spring_bayonet_rex_mp" && player.alternateweapons[0].receiver == "rex_rec_moscar_bayonet" || player.alternateweapons[1].receiver == "rex_rec_moscar_bayonet") {} else if(!player hasweapon(self.weapon_object) && !isbackpackinventoryenabled) {
      continue;
    }

    variantid = 0;
    weaponobj = self.weapon_object;

    if(isDefined(weaponobj)) {
      variantid = weaponobj.variantid;
    }

    if(player throwing_knife_trytopickup(self.equipmentref, variantid)) {
      thread throwing_knife_deletepickup();
    }
  }
}

function throwing_knife_watchpickuptimeout() {
  self endon(#"death");
  wait level.throwingknifepickuptimeout;
  thread throwing_knife_deletepickup();
}

function function_bfb8f1eaf58e0f48() {
  self endon(#"death");

  if(self.var_fbb45c724e16fc60) {
    return;
  }

  while(isDefined(self.owner)) {
    currentequipment = self.owner equipment_mp::getcurrentequipment("primary");

    if(isDefined(currentequipment) && self.owner equipment_mp::getequipmentammo(currentequipment) > 0 && currentequipment != "equip_throwing_knife") {
      thread throwing_knife_deletepickup();
    }

    self.owner waittill(#"hash_f3afbbb8bd22e17d");
  }
}

function throwing_knife_deletepickup() {
  if(isDefined(self.knife_trigger)) {
    self.knife_trigger delete();
  }

  self delete();
}

function throwing_knife_trytopickup(equipmentref, variantid) {
  if(equipmentref == "equip_findia_throwing_knife" && self.alternateweapons.size > 0 && self.alternateweapons[0].receiver == "rex_rec_findia_knives" || self.alternateweapons[1].receiver == "rex_rec_findia_knives") {
    pickupsuccessful = self[[utility::getsharedfunc(#"hash_b1064a50a7fa534b", #"trytopickup")]](equipmentref);
    assert(isDefined(pickupsuccessful), "<dev string:x4f>");

    if(pickupsuccessful) {
      callbackparams = {
        #equipmentref: equipmentref, #player: self
      };
      callback::callback(#"hash_95aacbfbb07f11b2", callbackparams);
    }

    return pickupsuccessful;
  } else if(equipmentref == "equip_moscar_spring_bayonet_rex_mp" && self.alternateweapons.size > 0 && (self.alternateweapons[0].receiver == "rex_rec_moscar_bayonet" || self.alternateweapons[1].receiver == "rex_rec_moscar_bayonet")) {
    pickupsuccessful = self[[utility::getsharedfunc(#"hash_43bd3b7ca4651593", #"trytopickup")]](equipmentref);
    assert(isDefined(pickupsuccessful), "<dev string:x91>");

    if(pickupsuccessful) {
      callbackparams = {
        #equipmentref: equipmentref, #player: self
      };
      callback::callback(#"hash_95aacbfbb07f11b2", callbackparams);
    }

    return pickupsuccessful;
  } else if(utility::issharedfuncdefined(#"throwing_knife", #"trytopickup")) {
    pickupsuccessful = self[[utility::getsharedfunc(#"throwing_knife", #"trytopickup")]](equipmentref);
    assert(isDefined(pickupsuccessful), "<dev string:xd3>");

    if(pickupsuccessful) {
      callbackparams = {
        #equipmentref: equipmentref, #player: self
      };
      callback::callback(#"hash_95aacbfbb07f11b2", callbackparams);
    }

    return pickupsuccessful;
  }

  return 1;
}