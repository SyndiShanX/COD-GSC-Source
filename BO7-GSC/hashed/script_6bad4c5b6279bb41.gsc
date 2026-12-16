/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6bad4c5b6279bb41.gsc
**********************************************/

#using script_194f8050b4a6d3a1;
#using script_2b51dca51198db31;
#using scripts\mp\loot\common_item_database.gsc;
#using script_762e73cd6088bff;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\armor;
#using scripts\mp\damage;
#using scripts\mp\loot\common_item;

#namespace namespace_1e992f78e620b744;

function private autoexec __init__system__() {
  system::register(#"hash_5a7b64bf6dadac5d", #"common_item", &init, undefined);
}

function private init() {
  if(!common_item::items_isenabled()) {
    return;
  }

  common_item::function_4b30c091d3b04a25("armor_upgrade");
  common_item::function_84174b793b5fe9a7("armor_upgrade", #"hash_9e49dfaa7c147654", &function_a81a02d94be755da);
  common_item::function_84174b793b5fe9a7("armor_upgrade", #"use", &function_303d0568cc79734e);
  common_item::function_84174b793b5fe9a7("armor_upgrade", #"hash_3b20384273982dc8", &function_2db46c4fb8d3ce0e);
  common_item::function_84174b793b5fe9a7("armor_upgrade", #"hash_3a8f206ff8490fd2", &function_5e71150683da2d94);
  common_item::function_84174b793b5fe9a7("armor_upgrade", #"hash_bbbee9a6b48de857", &function_68e401d37124f79d);
  common_item::function_84174b793b5fe9a7("armor_upgrade", #"database_additem", &function_85292bc96b415719);
  callback::add(#"hash_440e335c78393d75", &function_3bd16ccf9c18f57);
  utility::registersharedfunc(#"hash_a171ae94b0eed741", #"repair", &function_d8643825ce5be53d);
  utility::registersharedfunc(#"hash_a171ae94b0eed741", #"hash_10300f9a006a73f6", &function_4358f4d5f3960e32);
}

function private function_985e2ae9b059865e() {
  if(level.var_1e992f78e620b744.var_c2eeee4b53b1eec6) {
    return;
  }

  if(!isDefined(level.var_1e992f78e620b744)) {
    level.var_1e992f78e620b744 = {};
  }

  level.var_1e992f78e620b744.var_c2eeee4b53b1eec6 = 1;
  damage::function_3232791951a34daf(&function_a8d19fc4d106741c);
  damage::function_e91c31c1d200656d(&function_4f290d95ecc48fe5);
  damage::function_6d459163ecf4555d(&function_6beab38d6efffd17);
}

function private function_a81a02d94be755da(itembundle, item, autouse, allowswap) {
  var_b7446be426d7a5b9 = function_6ff88a6c06e0d683(itembundle.ref);
  var_6c8d6fa014a94cee = function_4358f4d5f3960e32();

  if(var_6c8d6fa014a94cee.var_a0d2f50366f91ac1 && var_6c8d6fa014a94cee.tier >= var_b7446be426d7a5b9.tier) {
    return false;
  }

  return true;
}

function private function_303d0568cc79734e(item_bundle, item, autouse, var_981c264073bf1154) {
  level function_985e2ae9b059865e();

  if(isDefined(self.armor_upgrade)) {
    assertmsg("<dev string:x24>");
    return item.count;
  }

  self.armor_upgrade = {
    #durability: item.count, #name: item_bundle.ref
  };
  function_28f58bbf059eb2e1();

  if(item_bundle.ref == "wz_consumable_armor_upgrade_level_3" && getdvarint(@ "hash_1775711c7d476516", 0)) {
    perk::giveperk("specialty_tempered_effect");
  }

  return 0;
}

function private function_2db46c4fb8d3ce0e(params) {
  if(isDefined(self.armor_upgrade)) {
    return {
      #durability: self.armor_upgrade.durability, #count: self.armor_upgrade.durability, #name: common_item_database::function_a4f0a21951180013(self.armor_upgrade.name)
    };
  }
}

function private function_5e71150683da2d94(params) {
  var_8e55470971ff753a = function_2db46c4fb8d3ce0e(params);
  var_2b8270f9680da17a = function_4358f4d5f3960e32();
  self.armor_upgrade = undefined;
  function_28f58bbf059eb2e1();

  if(params.spawnoptions.isdeathevent && isDefined(var_8e55470971ff753a) && !var_2b8270f9680da17a.var_60e53495c3091af9) {
    return;
  }

  if(params.beingreplaced && !var_2b8270f9680da17a.var_160bb77f70ce8c44) {
    return;
  }

  return {
    #count: var_8e55470971ff753a.durability, #name: var_8e55470971ff753a.name
  };
}

function private function_68e401d37124f79d(params, var_8fb8e1fb220cca48) {
  return true;
}

function private function_85292bc96b415719(itembundlename) {
  if(!isDefined(level.var_1e992f78e620b744)) {
    level.var_1e992f78e620b744 = {};
  }

  if(!isDefined(level.var_1e992f78e620b744.types)) {
    level.var_1e992f78e620b744.types = [];
  }

  bundle = getscriptbundlefieldvalues(itembundlename, [#"ref", #"armorupgrade", #"maxcount"]);
  level.var_1e992f78e620b744.types[bundle.ref] = bundle.armorupgrade;
  level.var_1e992f78e620b744.types[bundle.ref].var_edfdc51a5014896b = bundle.maxcount;
}

function private function_6ff88a6c06e0d683(name) {
  return level.var_1e992f78e620b744.types[name];
}

function private function_4358f4d5f3960e32() {
  return function_6ff88a6c06e0d683(self.armor_upgrade.name);
}

function private function_7c744128279f1029(damage) {
  if(function_4358f4d5f3960e32().var_f732806edba0e368) {
    return;
  }

  self.armor_upgrade.durability -= damage;

  if(self.armor_upgrade.durability <= 0) {
    function_5e71150683da2d94();
  }

  function_28f58bbf059eb2e1();
}

function function_d8643825ce5be53d(amount) {
  var_6c8d6fa014a94cee = function_4358f4d5f3960e32();

  if(!var_6c8d6fa014a94cee) {
    return;
  }

  if(!isDefined(amount)) {
    amount = var_6c8d6fa014a94cee.var_edfdc51a5014896b;
  }

  self.armor_upgrade.durability = min(self.armor_upgrade.durability + amount, var_6c8d6fa014a94cee.var_edfdc51a5014896b);
  function_28f58bbf059eb2e1();
}

function private function_a8d19fc4d106741c(attacker, inflictor, victim, damage, weaponobj, meansofdeath, hitloc, dflags, var_cdd29ad5d1362c2, partname, unmodifieddamage) {
  if(!isDefined(victim.armor_upgrade)) {
    return damage;
  }

  if(armor::function_72d28a46c7d67ff6(attacker, victim, weaponobj, meansofdeath, hitloc)) {
    return damage;
  }

  var_6c8d6fa014a94cee = victim function_4358f4d5f3960e32();

  if(damage_utility::isheadshot(hitloc, meansofdeath, attacker) && var_6c8d6fa014a94cee.var_c7e4dd1c64e6c191) {
    return damage;
  }

  damagetakenscale = var_6c8d6fa014a94cee.damagetakenscale ?? 1;
  var_d35dfaa71f890f36 = 0;
  var_af2f09ad2b14f4bc = 0;

  if(!var_6c8d6fa014a94cee.var_2110816f22f3360c) {
    damagetaken = int(damage * damagetakenscale);
  } else {
    armorhealth = victim.armorhealth ?? 0;

    if(damagetakenscale == 0) {
      var_d35dfaa71f890f36 = armorhealth == 0 ? 0 : 9223372036854775807;
    } else {
      var_d35dfaa71f890f36 = int(ceil(armorhealth / damagetakenscale));
    }

    var_44109a4563bcd15d = min(damage, var_d35dfaa71f890f36);
    var_af2f09ad2b14f4bc = damage - var_44109a4563bcd15d;
    var_5670ba54ea7d0cca = int(floor(var_44109a4563bcd15d * damagetakenscale));
    var_348fffbfe45893bd = var_af2f09ad2b14f4bc;
    damagetaken = var_5670ba54ea7d0cca + var_348fffbfe45893bd;
  }

  damageabsorbed = damage - damagetaken;

  if(damageabsorbed > 0) {
    victim function_930fb5f832f5a757(damageabsorbed, var_af2f09ad2b14f4bc > 0 || damage == var_d35dfaa71f890f36);
    victim function_7c744128279f1029(damageabsorbed);
  }

  return damagetaken;
}

function private function_705d5fed0a031036(id) {
  squadindex = self.sessionuimemberindex;

  if(squadindex == -1) {
    squadindex = self.var_64f4581741c21af7;
  }

  teammates = teams::getteamdata(self.team, "players");

  foreach(teammate in teammates) {
    teammate setclientomnvar("ui_armor_upgrade_id_squad_index_" + squadindex, id);
  }
}

function private function_28f58bbf059eb2e1() {
  callback::callback(#"hash_12899373e61ab1f9", undefined);
  var_6c8d6fa014a94cee = function_4358f4d5f3960e32();
  var_f7b70ab15eeea9e0 = self.armor_upgrade ? common_item::items_getlootidfromref(self.armor_upgrade.name) : 0;
  self setclientomnvar("ui_armor_upgrade_id", var_f7b70ab15eeea9e0);
  function_705d5fed0a031036(var_f7b70ab15eeea9e0);
  self setclientomnvar("ui_armor_upgrade_durability", var_6c8d6fa014a94cee ? self.armor_upgrade.durability / var_6c8d6fa014a94cee.var_edfdc51a5014896b : 0);
}

function private function_3bd16ccf9c18f57(params) {
  if(params.itemdata.entryref != "br_armor_upgrade_repair") {
    return true;
  }

  player = params.player;
  var_6c8d6fa014a94cee = player function_4358f4d5f3960e32();

  if(!var_6c8d6fa014a94cee) {
    return false;
  }

  if(player.armor_upgrade.durability >= var_6c8d6fa014a94cee.var_edfdc51a5014896b) {
    return false;
  }

  return true;
}

function function_f27b907473c3182() {
  if(self.var_19ef95a55eea21cd.time != gettime()) {
    return;
  }

  return self.var_19ef95a55eea21cd;
}

function private function_6b4f8cb4f86d2473() {
  self.var_19ef95a55eea21cd = undefined;
}

function private function_930fb5f832f5a757(damageabsorbed, var_26f3b5a20f1e75c0) {
  self.var_19ef95a55eea21cd = structcopy(self.armor_upgrade);
  self.var_19ef95a55eea21cd.time = gettime();
  self.var_19ef95a55eea21cd.var_fc1da214fbf4bea8 = damageabsorbed;
  self.var_19ef95a55eea21cd.var_49c93de237ddc18d = var_26f3b5a20f1e75c0;
}

function private function_4f290d95ecc48fe5(hittype, params) {
  var_f3df702d52b4be = params.victim function_f27b907473c3182();

  if(!var_f3df702d52b4be) {
    return;
  }

  var_22051b64f433a136 = 0;
  var_6c8d6fa014a94cee = function_6ff88a6c06e0d683(var_f3df702d52b4be.name);

  if(!var_6c8d6fa014a94cee.var_f732806edba0e368) {
    var_22051b64f433a136 |= var_f3df702d52b4be.var_fc1da214fbf4bea8 >= var_f3df702d52b4be.durability;
  }

  if(var_6c8d6fa014a94cee.var_2110816f22f3360c) {
    var_22051b64f433a136 |= var_f3df702d52b4be.var_49c93de237ddc18d;
  }

  return var_22051b64f433a136 ? var_6c8d6fa014a94cee.var_b0321037937be14 : var_6c8d6fa014a94cee.var_bfb2584393966856;
}

function private function_6beab38d6efffd17(params) {
  var_f3df702d52b4be = params.victim function_f27b907473c3182();

  if(!var_f3df702d52b4be) {
    return params.idflags;
  }

  var_6c8d6fa014a94cee = function_6ff88a6c06e0d683(var_f3df702d52b4be.name);
  tier = var_6c8d6fa014a94cee.tier;

  if(tier > 0 && tier < 4) {
    return (params.idflags | tier << 35);
  }

  return params.idflags;
}