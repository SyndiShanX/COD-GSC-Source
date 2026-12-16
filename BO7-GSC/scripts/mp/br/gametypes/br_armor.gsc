/************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\br\gametypes\br_armor.gsc
************************************************/

#using script_16ea1b94f0f381b3;
#using scripts\mp\br\gametypes\br_public.gsc;
#using scripts\mp\common\equipment\armor_plate.gsc;
#using scripts\mp\br\gametypes\br_pickups.gsc;
#using script_762e73cd6088bff;
#using scripts\mp\armor;
#using scripts\mp\codcasterclientmatchdata;

#namespace br_armor;

function main() {
  setdvarifuninitialized(@ "hash_6f491f10c40cf0a9", -1);

  level.onhelmetsniped = &onhelmetsniped;
}

function initarmor() {
  self.br_armorhealth = 0;
  self.br_maxarmorhealth = function_ecbf1fc6f0dee1bd();
  self setclientomnvar("ui_armor_percent", 0);
  armor_plate::br_armor_plate_amount_equipped_set(0);
}

function function_ecbf1fc6f0dee1bd() {
  if(level.pe_heavyarmor_active) {
    return 200;
  }

  return 150;
}

function getoldarmorent(var_8e26bbe098ebd388) {
  pickup = spawnStruct();
  pickup.count = 1;
  pickup.maxcount = 1;
  pickup.stackable = 1;

  if(br_public::ishelmet(var_8e26bbe098ebd388.scriptablename)) {} else if(br_pickups::isgasmask(var_8e26bbe098ebd388.scriptablename)) {
    pickup.gasmaskhealth = self.gasmaskhealth;
  } else {
    pickup.armorhealth = self.br_armorhealth;
  }

  return pickup;
}

function helmetitemtypeforlevel(helmetlevel) {
  switch (helmetlevel) {
    case 1:
      return "brloot_armor_helmet_1";
    case 2:
      return "brloot_armor_helmet_2";
    case 3:
      return "brloot_armor_helmet_3";
  }
}

function givestartingarmor(var_334e86a2e3db2cbe) {
  if(isDefined(var_334e86a2e3db2cbe)) {
    var_3d6ea419e6000666 = var_334e86a2e3db2cbe;
  } else {
    var_3d6ea419e6000666 = 100;
  }

  if(getdvarint(@ "scr_br_alt_mode_gg", 0)) {
    var_3d6ea419e6000666 = function_ecbf1fc6f0dee1bd();
  }

  var_2cd7a5606ce9e46 = getdvarint(@ "hash_6f491f10c40cf0a9", -1);

  if(var_2cd7a5606ce9e46 >= 0) {
    var_3d6ea419e6000666 = var_2cd7a5606ce9e46;
  }

  givearmorvalue(var_3d6ea419e6000666);
}

function givearmorvalue(value) {
  if(!isDefined(value) || value < 0) {
    return;
  }

  self.br_armorhealth = value;
  self.br_maxarmorhealth = function_ecbf1fc6f0dee1bd();
  armorpercent = self.br_armorhealth / self.br_maxarmorhealth;
  self setclientomnvar("ui_armor_percent", armorpercent);
  armor_plate::br_armor_plate_amount_equipped_set(self.br_armorhealth);
}

function takehelmet(helmetitem, helmetlevel) {
  self.br_helmetlevel = helmetlevel;

  if(self.br_helmetlevel == 3) {
    perk::giveperk("specialty_stun_resistance");
  }
}

function breakarmor() {
  armor::damagearmor(self.br_armorhealth, 1);
}

function isarmorbetterthanequipped(armorname) {
  helmetlevel = 0;

  if(armorname == "equip_helmet_1") {
    helmetlevel = 1;
  } else if(armorname == "equip_helmet_2") {
    helmetlevel = 2;
  } else if(armorname == "equip_helmet_3") {
    helmetlevel = 3;
  }

  if(helmetlevel > 0) {
    if(!isDefined(self.br_helmetlevel) || self.br_helmetlevel < helmetlevel) {
      return true;
    }
  }

  return false;
}

function popoffhelmet(impactdir, playerangles, playerorigin) {
  level endon(#"game_ended");
  helmettag = self gettagorigin("j_helmet");

  if(!isDefined(helmettag)) {
    helmettag = playerorigin + (0, 0, 80);
  }

  helmet = spawn("script_model", self gettagorigin("j_helmet"));
  helmet setModel("loot_helmet");
  helmet.angles = playerangles;
  up = anglestoup(playerangles);
  forward = impactdir;
  vel = vectorNormalize(forward + up) * 2500;
  helmet physicslaunchserver(helmet.origin, vel);
  helmetitem = "brloot_armor_helmet_" + self.br_helmetlevel;
  var_60f1c68fe71a0a7e = 15;
  var_1aac024883ef8293 = 0.1;
  var_60f1c68fe71a0a7e *= 1 / var_1aac024883ef8293;
  previousorigin = helmet.origin;

  for(i = 0; i < var_60f1c68fe71a0a7e; i++) {
    wait var_1aac024883ef8293;
    compareorigin = previousorigin - helmet.origin;

    if(compareorigin[0] < 2 && compareorigin[1] < 2 && compareorigin[2] < 2 && compareorigin[0] > -2 && compareorigin[1] > -2 && compareorigin[2] > -2) {
      helmet delete();
      spawnoptions = namespace_9d8e359c3b1041e5::function_39104c6ed6c82786(helmet.origin, helmet.angles);
      pickupent = namespace_9d8e359c3b1041e5::spawnitemfromscriptablesharedfunc(helmetitem, undefined, spawnoptions);
      pickupent.count = 1;
      return;
    }

    previousorigin = helmet.origin;
  }

  helmet delete();
}

function onhelmetsniped(victim, impactdir) {
  if(isDefined(victim)) {
    victim thread popoffhelmet(impactdir, victim.angles, victim.origin);
  }
}

function function_edeaf1f44432aa61() {
  if(isDefined(self.armorhealth)) {
    armorpercent = self.armorhealth / function_ecbf1fc6f0dee1bd();
    codcasterclientmatchdata::function_ee35d29284860183(18, armorpercent);
  }
}