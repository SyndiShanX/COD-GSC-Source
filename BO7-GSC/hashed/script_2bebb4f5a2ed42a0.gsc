/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2bebb4f5a2ed42a0.gsc
**********************************************/

#using script_3a9d7a7cfee99885;
#using script_7df061afe12b8318;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\armor;

#namespace namespace_fc7b26443aa7fd02;

function private autoexec __init__system__() {
  system::register(#"hash_e52d046a378626eb", undefined, &__init__, undefined);
}

function __init__() {
  if(level.gametypebundle.var_c1e5bbace58c9528) {
    return;
  }

  level thread function_c3daf070dd67a8ad();
}

function function_c3daf070dd67a8ad() {
  if(!isDefined(level.wallbuybundle)) {
    var_1cd4c25867e233df = level.gametypebundle.wallbuybundle ?? level.gamemodebundle.wallbuybundle;
    level.wallbuybundle = getscriptbundle("wallbuy:" + var_1cd4c25867e233df);
  }

  level thread Wallbuy::function_2cf9e927b4199326("armor", &function_d9ce172cabad49e5, &function_1438ad39ca2bfa4f);
  callback::add("on_variant_wallbuy_spawn", &on_variant_wallbuy_spawn);
}

function function_d9ce172cabad49e5(player) {
  if(!isPlayer(player) || !(isDefined(self.cost) && isDefined(self.var_8a968ea891a86d04))) {
    assert("<dev string:x24>");
    return;
  }

  if(player.var_e830497a1d286f74) {
    return;
  }

  if(player.var_cdbf0145adf184dc) {
    return;
  }

  if(player.interactions_disabled) {
    return;
  }

  if(!isDefined(player.platecarrierlevel)) {
    return;
  }

  if(Wallbuy::function_3401a0a7b55ffbdb()) {
    if(level.var_7b4a8d359bf67f40 >= 1) {
      var_8700ddf7cce34e8 = minint(4, player.platecarrierlevel + 1);
    } else {
      var_8700ddf7cce34e8 = minint(3, player.platecarrierlevel + 1);
    }

    cost = function_1120cf142efa395d(player.platecarrierlevel);
  } else {
    cost = self.cost;
    cost = function_58457386981c809b(player, cost);
    cost = function_5582d066c46c93be(player, cost);
    var_8700ddf7cce34e8 = self.armorlevel ?? 2;
  }

  if(player.platecarrierlevel > var_8700ddf7cce34e8) {
    var_8700ddf7cce34e8 = player.platecarrierlevel;
  }

  if(isDefined(player.armorhealth) && isDefined(var_8700ddf7cce34e8) && !player function_ca7c032b14c70c53(var_8700ddf7cce34e8) && !player.var_a1faa64d8c07872e) {
    if(player currency::attempt_purchase(level.var_62f99ee1b2f61a35, cost, 1, undefined, #"wallbuy")) {
      if(level.var_d387a7914df3c24a.var_2dc492758425fa76) {
        var_8700ddf7cce34e8 = 3;
        params = spawnStruct();
        params.player = player;
        params.activate = 1;
        player callback::callback("toggle_squad_armor", params);
      }

      if(!isDefined(self.var_d83402b3befb78d6)) {
        target_angle = self.angles + (0, 0, 90);
        var_d83402b3befb78d6 = utility::spawn_model(self.var_597f3c7b0540fd8, self.origin, target_angle);
        var_d83402b3befb78d6.angles = var_d83402b3befb78d6.angles;
        self.var_d83402b3befb78d6 = var_d83402b3befb78d6;
        var_5534ee0990246282 = (0, 0, -5);
        var_cd42b2a7832a77a8 = var_d83402b3befb78d6 localtoworldcoords(var_5534ee0990246282);
        var_d83402b3befb78d6 notsolid();
        var_177018b3984d2e6a = (0, 0, 0.5);
        var_c6ec37af26231409 = 0.75;
        targetposworld = var_d83402b3befb78d6 localtoworldcoords(var_177018b3984d2e6a);
        var_d83402b3befb78d6.origin = var_cd42b2a7832a77a8;
        var_d83402b3befb78d6 moveTo(targetposworld, var_c6ec37af26231409);
      }

      player playsoundtoplayer(#"hash_6cd86061dc419bd0", player);
      player function_fdbe2cad6d8bb7e7(var_8700ddf7cce34e8);

      if(level.var_d387a7914df3c24a.var_2dc492758425fa76) {
        var_8700ddf7cce34e8 = 4;
      }

      if(var_8700ddf7cce34e8 == 4) {
        if(utility::issharedfuncdefined(#"zombie", #"set_golden_armor")) {
          player utility::callsharedfunc(#"zombie", #"set_golden_armor");
        }
      }

      params = spawnStruct();
      params.cost = cost;
      params.var_8700ddf7cce34e8 = var_8700ddf7cce34e8;
      params.currency = level.var_62f99ee1b2f61a35;
      player callback::callback("wallbuy_armor_purchased", params);
    }

    return;
  }

  player playsoundtoplayer(#"ui_zm_core_purchase_deny", player);
}

function private function_1120cf142efa395d(var_e3e674f76a2d3c7) {
  cost = 0;

  if(var_e3e674f76a2d3c7 == 3 || level.var_d387a7914df3c24a.var_2dc492758425fa76) {
    if(level.var_7b4a8d359bf67f40 >= 1 || level.var_d387a7914df3c24a.var_2dc492758425fa76) {
      var_4937b99bf84f9a8c = function_a7766364c0b92be3();
      cost = var_4937b99bf84f9a8c.costbase;
    } else {
      var_4937b99bf84f9a8c = Wallbuy::function_7cd289ee83ffd8d2(var_e3e674f76a2d3c7);
      cost = var_4937b99bf84f9a8c.costrefill;
    }

    return cost;
  }

  var_92f04b3737b46357 = var_e3e674f76a2d3c7 + 1;
  var_3f34bfd6f1c4e54a = Wallbuy::function_7cd289ee83ffd8d2(var_92f04b3737b46357);
  cost = var_3f34bfd6f1c4e54a.costbase;
  return cost;
}

function function_1438ad39ca2bfa4f(usable, player) {
  var_78a9bbaea0e11692 = abs(usable.origin[2] - 80 - player.origin[2]);

  if(var_78a9bbaea0e11692 > 80) {
    return {
      #string: &"", #type: "HINT_NOBUTTON"};
  }

  if(player.var_e830497a1d286f74) {
    return {
      #string: &"", #type: "HINT_NOBUTTON"};
  }

  if(player.var_cdbf0145adf184dc) {
    return {
      #string: &"", #type: "HINT_NOBUTTON"};
  }

  if(player.interactions_disabled) {
    return {
      #string: &"", #type: "HINT_NOBUTTON"};
  }

  if(!isDefined(player.platecarrierlevel)) {
    return {
      #string: &"", #type: "HINT_NOBUTTON"};
  }

  if(Wallbuy::function_3401a0a7b55ffbdb()) {
    if(level.var_7b4a8d359bf67f40 >= 1 && hasomnvar("ui_zm_relic_tier")) {
      var_90269f24164ee19a = minint(4, player.platecarrierlevel + 1);
    } else {
      var_90269f24164ee19a = minint(3, player.platecarrierlevel + 1);
    }

    var_f212cad60adb9d48 = usable function_1120cf142efa395d(player.platecarrierlevel);
  } else {
    if(!isDefined(usable.armorlevel)) {
      usable.armorlevel = 1;
    }

    switch (usable.scriptablename) {
      case #"hash_2e1a3e386a30e918":
        usable.armorlevel = 2;
        break;
      case #"hash_185a9dad52084255":
        usable.armorlevel = 3;
        break;
      default:
        usable.armorlevel = 1;
        break;
    }

    if(usable.var_7ffbc1821f2b0602 == #"wallbuy_zm_t10_armor_legendary") {
      usable.armorlevel = 4;
    }

    var_f212cad60adb9d48 = usable.cost;
    var_3f34bfd6f1c4e54a = Wallbuy::function_b1ac1ed5869786d9(usable.scriptablename);
    var_90269f24164ee19a = usable.armorlevel;

    if(!isDefined(var_3f34bfd6f1c4e54a)) {
      return {
        #string: &"", #type: "HINT_NOBUTTON"};
    }

    var_f212cad60adb9d48 = usable function_58457386981c809b(player, var_f212cad60adb9d48);
    var_f212cad60adb9d48 = usable function_5582d066c46c93be(player, var_f212cad60adb9d48);
  }

  if(level.var_d387a7914df3c24a.var_2dc492758425fa76) {
    var_90269f24164ee19a = 4;
  }

  var_bacc0c211bfcfcac = player currency::get_currency_amount(#"essence");
  description = &"cp_zmb/armor1_desc";
  var_9d4975d3eea5a54a = &"";

  switch (var_90269f24164ee19a) {
    case 1:
      description = &"cp_zmb/armor1_desc";
      var_9d4975d3eea5a54a = &"shared_hintstrings/wallbuy_armor_hint_level_ii";
      break;
    case 2:
      description = &"cp_zmb/armor2_desc";
      var_9d4975d3eea5a54a = &"shared_hintstrings/wallbuy_armor_hint_level_ii";
      break;
    case 3:
      description = &"cp_zmb/armor3_desc";
      var_9d4975d3eea5a54a = &"shared_hintstrings/wallbuy_armor_hint_level_iii";
      break;
    case 4:
      if(isDefined(level.var_c3cbabc25cac9c8e)) {
        description = level.var_c3cbabc25cac9c8e.var_ecaed48dad41d0ff;
        var_9d4975d3eea5a54a = level.var_c3cbabc25cac9c8e.var_b08116dcb1125b8;
      }

      break;
  }

  hint_data = {
    #icon: "ui_icon_zm_ping_armor", #var_d3e5c3e8160e26e1: var_f212cad60adb9d48, #var_776a268784e089af: &"shared_hintstrings/cost_essence", #description: description, #title: var_9d4975d3eea5a54a, #buttoncallout: &"shared_hintstrings/hint_buy", #params: [var_f212cad60adb9d48, &""], #type: "HINT_BUTTON"};

  if(player.var_a1faa64d8c07872e && isDefined(level.var_c3cbabc25cac9c8e)) {
    hint_data.title = &"cp_zmb/armor_repair";
    hint_data.description = &"cp_zmb/armor_repair_desc";
    hint_data.aux_text = level.var_c3cbabc25cac9c8e.var_6e3d7e8c2200dae7;
    hint_data.var_d3e5c3e8160e26e1 = &"";
    hint_data.interactable = 0;
    return hint_data;
  }

  if(var_bacc0c211bfcfcac < var_f212cad60adb9d48) {
    hint_data.aux_text = &"shared_hintstrings/not_enough_essence";
    hint_data.interactable = 0;
  } else if(player.platecarrierlevel < var_90269f24164ee19a) {} else {
    if(player.platecarrierlevel == 3) {
      var_3f34bfd6f1c4e54a = Wallbuy::function_7cd289ee83ffd8d2(player.platecarrierlevel);
    }

    hint_data.title = &"cp_zmb/armor_repair";
    hint_data.description = &"cp_zmb/armor_repair_desc";

    if(player function_ca7c032b14c70c53(player.platecarrierlevel)) {
      hint_data.aux_text = &"cp_zmb/armor_full";
      hint_data.interactable = 0;
    }
  }

  return hint_data;
}

function function_fdbe2cad6d8bb7e7(platecarrierlevel) {
  var_219886ad4a381968 = level.var_1e9e024bcfca2274.var_3839236eb9dabdc4 ?? 50;
  var_554023bac16105cf = level.var_1e9e024bcfca2274.var_ba2fc513d06dd9d5 ?? 100;
  var_3dc0c4e27d22d986 = level.var_1e9e024bcfca2274.var_c02aad60bddb8f16 ?? 150;
  platecarrierlevel = minint(3, platecarrierlevel);
  self.platecarrierlevel = platecarrierlevel;

  if(platecarrierlevel == 1) {
    self.maxarmorhealth = var_219886ad4a381968;
    armor::setarmorhealth(var_219886ad4a381968);
  } else if(platecarrierlevel == 2) {
    self.maxarmorhealth = var_554023bac16105cf;
    armor::setarmorhealth(var_554023bac16105cf);
  } else if(platecarrierlevel == 3) {
    self.maxarmorhealth = var_3dc0c4e27d22d986;
    armor::setarmorhealth(var_3dc0c4e27d22d986);
  }

  self setclientomnvar("ui_armor_current_level", platecarrierlevel);
}

function function_58457386981c809b(player, cost) {
  var_e10c14bd6b986eb1 = cost;
  var_58df3156e114369d = self.armorlevel ?? 1;

  if(var_58df3156e114369d >= 3 && player.platecarrierlevel > 1 && var_58df3156e114369d != 4) {
    var_e10c14bd6b986eb1 = self.costalternate;
  }

  return var_e10c14bd6b986eb1;
}

function function_5582d066c46c93be(player, cost) {
  var_e10c14bd6b986eb1 = cost;
  var_e5143069058ab164 = self.armorlevel ?? 1;

  if(var_e5143069058ab164 == 4) {
    return var_e10c14bd6b986eb1;
  }

  if(player.platecarrierlevel == var_e5143069058ab164) {
    var_e10c14bd6b986eb1 = self.costrefill;
  } else if(player.platecarrierlevel == 3) {
    var_4937b99bf84f9a8c = Wallbuy::function_7cd289ee83ffd8d2(player.platecarrierlevel);
    var_e10c14bd6b986eb1 = var_4937b99bf84f9a8c.costrefill;
  }

  return var_e10c14bd6b986eb1;
}

function function_ca7c032b14c70c53(var_58df3156e114369d) {
  var_219886ad4a381968 = level.var_1e9e024bcfca2274.var_3839236eb9dabdc4 ?? 50;
  var_554023bac16105cf = level.var_1e9e024bcfca2274.var_ba2fc513d06dd9d5 ?? 100;
  var_3dc0c4e27d22d986 = level.var_1e9e024bcfca2274.var_c02aad60bddb8f16 ?? 150;

  if(var_58df3156e114369d == 1) {
    if(self.armorhealth >= var_219886ad4a381968) {
      return true;
    }
  } else if(var_58df3156e114369d == 2) {
    if(self.armorhealth >= var_554023bac16105cf) {
      return true;
    }
  } else if(var_58df3156e114369d == 3) {
    if(self.armorhealth >= var_3dc0c4e27d22d986) {
      return true;
    }
  }

  return false;
}

function private on_variant_wallbuy_spawn(params) {
  if(!isDefined(self.scriptablename)) {
    return;
  }

  if(getxhash(self.scriptablename) == #"wallbuy_zm_t10_armor_legendary" && !isDefined(level.var_c3cbabc25cac9c8e)) {
    level.var_c3cbabc25cac9c8e = getscriptbundle(level.wallbuybundle.var_b4e9f711cc353b61);
  }

  if(Wallbuy::function_3401a0a7b55ffbdb()) {
    utility::function_7c10ea82c1e305b8("wallbuy", "universal");
  }
}

function function_a7766364c0b92be3() {
  if(!isDefined(level.var_c3cbabc25cac9c8e)) {
    level.var_c3cbabc25cac9c8e = getscriptbundle(level.wallbuybundle.var_b4e9f711cc353b61);
  }

  return level.var_c3cbabc25cac9c8e;
}