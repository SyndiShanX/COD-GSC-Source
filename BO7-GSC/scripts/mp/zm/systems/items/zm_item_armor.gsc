/*********************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\systems\items\zm_item_armor.gsc
*********************************************************/

#using scripts\mp\zm\systems\zm_armor.gsc;
#using script_72d1ece3cbd0884a;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\armor;
#using scripts\mp\challenges;
#using scripts\mp\loot\common_item;

#namespace namespace_ce0d1389bbef234f;

function function_cbcd7e6da76a5262() {
  common_item::function_4b30c091d3b04a25("armor");
  common_item::function_84174b793b5fe9a7("armor", #"use", &function_4c060dceff8dd725);
  common_item::function_84174b793b5fe9a7("armor", #"canautouse", &function_3aec8160a52506ca);
  common_item::function_84174b793b5fe9a7("armor", #"hash_9e49dfaa7c147654", &function_3aec8160a52506ca);
  common_item::function_4b30c091d3b04a25("health");
  common_item::function_84174b793b5fe9a7("health", #"use", &function_4c060dceff8dd725);
  common_item::function_84174b793b5fe9a7("health", #"canautouse", &function_3aec8160a52506ca);
  common_item::function_84174b793b5fe9a7("health", #"hash_9e49dfaa7c147654", &function_3aec8160a52506ca);
  common_item::function_4b30c091d3b04a25("plate_carrier");
  common_item::function_84174b793b5fe9a7("plate_carrier", #"use", &function_a15811aa53445ba1);
  common_item::function_84174b793b5fe9a7("plate_carrier", #"canautouse", &function_b9fa0b82b60375c4);

  if(getdvarint(@ "hash_1a0aac3eab65ce39", 1)) {
    namespace_4bd17a2ee56036fa::function_5cfef02beb796343("armor");
  }
}

function function_4c060dceff8dd725(itembundle, item, autouse, var_981c264073bf1154) {
  if(!isPlayer(self)) {
    return false;
  }

  armor::function_164c824617d7e8d7(1);
  return false;
}

function private function_2648891b4afce50() {
  var_29f0796005cbd34b = armor::function_3988e68b87d5acc0() ?? 1;
  var_219886ad4a381968 = level.var_1e9e024bcfca2274.var_3839236eb9dabdc4 ?? 125;
  var_554023bac16105cf = level.var_1e9e024bcfca2274.var_ba2fc513d06dd9d5 ?? 300;
  var_3dc0c4e27d22d986 = level.var_1e9e024bcfca2274.var_c02aad60bddb8f16 ?? 669;
  var_76c67b4b8a9ef4da = 0;

  switch (var_29f0796005cbd34b) {
    case 1:
      var_76c67b4b8a9ef4da = self.armorhealth == 0;
      break;
    case 2:
      var_e2560e7a98540207 = var_554023bac16105cf / 2;
      var_76c67b4b8a9ef4da = self.armorhealth <= var_e2560e7a98540207;
      break;
    case 3:
      var_e2560e7a98540207 = var_3dc0c4e27d22d986 / 3;
      var_76c67b4b8a9ef4da = self.armorhealth <= var_e2560e7a98540207;
      break;
  }

  return var_76c67b4b8a9ef4da;
}

function function_3aec8160a52506ca(itembundle, item, auto_pickup, var_a0f59cb55797bb59) {
  if(!isPlayer(self)) {
    return 0;
  }

  platecount = armor::function_22290101992e4874();

  if(namespace_74c85f0ddf2d285f::function_426ebbae6d35dba6(1) && platecount < armor::function_db9ebf086f67fe92()) {
    return 1;
  }

  if(!auto_pickup) {
    if(!namespace_74c85f0ddf2d285f::function_426ebbae6d35dba6(1)) {
      iprintlnbold("<dev string:x24>");
    } else if(!(platecount < armor::function_db9ebf086f67fe92())) {
      iprintlnbold("<dev string:x3a>");

      if(utility::callsharedfunc(#"zombie", #"hash_3930894d8d2f0ee6", "specialty_vulture_aid", #"vulture_aid_replate")) {
        var_93c50448f46cbfd1 = function_2648891b4afce50();

        if(!self.var_ae30f86752261e5f && itembundle.ref == "equip_armorplate" && var_93c50448f46cbfd1) {
          function_2561324757c8344c(itembundle);
          return 1;
        }
      }
    }
  } else if(utility::callsharedfunc(#"zombie", #"hash_3930894d8d2f0ee6", "specialty_vulture_aid", #"vulture_aid_replate")) {
    var_93c50448f46cbfd1 = function_2648891b4afce50();

    if(!self.var_ae30f86752261e5f && itembundle.ref == "equip_armorplate" && var_93c50448f46cbfd1) {
      function_2561324757c8344c(itembundle);
      return 1;
    }
  }

  return 0;
}

function function_2561324757c8344c(itembundle) {
  var_2dd7c88bb63c3ced = 0;

  if(isDefined(level.var_6b5a5711823ede8c)) {
    var_2dd7c88bb63c3ced = self[[level.var_6b5a5711823ede8c]]();
  } else {
    var_3b4517e2840c4873 = max(1, armor::function_cb22658f54166b6b());
    var_2dd7c88bb63c3ced = int(self.armorhealth + var_3b4517e2840c4873);
  }

  if(isDefined(self.pers["telemetry"]) && isDefined(self.pers["telemetry"].armor_equipped)) {
    self.pers["telemetry"].armor_equipped++;
  }

  armor::setarmorhealth(var_2dd7c88bb63c3ced);
  currentcount = armor::function_22290101992e4874();
  newcount = maxint(0, currentcount - 1);
  armor::function_b359444c252374fc(newcount);
  challenges::function_4cfe18f48cc7a55c(self, undefined, level.armorref ?? "equip_armorplate");

  if(isDefined(self.armorapplied)) {
    self.armorapplied += 1;
  }

  if(utility::issharedfuncdefined(#"game", #"hash_fb0cbf750a27a0bc")) {
    utility::callsharedfunc(#"game", #"hash_fb0cbf750a27a0bc");
  }

  callback::callback(#"hash_42a07c459e05796d");

  if(armor::function_7cab715322b410f3() == self.maxarmorhealth) {
    level notify("equiped_full_armor_" + self.team, self);
  }
}

function function_a15811aa53445ba1(itembundle, item, autouse, var_981c264073bf1154) {
  var_a378cd30ced63383 = 1;

  switch (itembundle.scriptable) {
    case #"hash_ec36834d7a645e41":
      var_a378cd30ced63383 = 1;
      break;
    case #"hash_ec36804d7a645988":
      var_a378cd30ced63383 = 2;
      break;
    case #"hash_ec36814d7a645b1b":
      var_a378cd30ced63383 = 3;
      break;
  }

  if(isDefined(self.platecarrierlevel)) {
    if(var_a378cd30ced63383 > self.platecarrierlevel) {
      namespace_74c85f0ddf2d285f::function_fdbe2cad6d8bb7e7(var_a378cd30ced63383);
    } else {
      namespace_74c85f0ddf2d285f::repair_armor(self.maxarmorhealth);
    }
  }

  return false;
}

function function_b9fa0b82b60375c4(itembundle, item, auto_pickup, var_a0f59cb55797bb59) {
  var_a378cd30ced63383 = 1;

  switch (itembundle.scriptable) {
    case #"hash_ec36834d7a645e41":
      var_a378cd30ced63383 = 1;
      break;
    case #"hash_ec36804d7a645988":
      var_a378cd30ced63383 = 2;
      break;
    case #"hash_ec36814d7a645b1b":
      var_a378cd30ced63383 = 3;
      break;
  }

  if(isDefined(self.platecarrierlevel)) {
    if(var_a378cd30ced63383 > self.platecarrierlevel) {
      return 1;
    }

    namespace_74c85f0ddf2d285f::repair_armor(self.maxarmorhealth);

    if(!namespace_74c85f0ddf2d285f::function_58727dc0f7f004f2()) {
      return 1;
    }

    iprintlnbold("<dev string:x55>");

    return 0;
  }
}