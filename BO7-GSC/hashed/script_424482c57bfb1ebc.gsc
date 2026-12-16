/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_424482c57bfb1ebc.gsc
**********************************************/

#using script_38b3a2dd00d469d7;
#using script_4f9ce8d249a99f4a;
#using scripts\common\callbacks;
#using scripts\common\weapon;
#using scripts\mp\equipment;

#namespace namespace_e385f05e4980c92f;

function register() {
  namespace_65703d98c062a7d0::function_773a5696d51dd0f1(#"eliminations", {
    #description: undefined, #title: undefined, #var_d510f1926ab220cf: 1, #defaulttimelimit: level.var_4e147a96a4a5740d.var_924db0d59654bc47 ?? 120, #var_a689daceff70fb12: 25, #callbacks: {
      #onkilled: &onkilled, #ondamaged: &ondamaged, #onspawn: &onspawn, #end: &end, #begin: &begin
    }
  });
}

function begin(task) {
  foreach(player in level.players) {
    player.var_791a6a36ec5ee182 = 0;
    player.var_d642a91f0a8fe884 = undefined;
    player.var_e6c9d65c05c92eda = 0;
  }

  if(task.var_2da83546fe01d8b == #"hash_1b1ff9cd64615556") {
    callback::add(#"reload", &function_e20895536464fde0);
  }
}

function end(task) {
  if(task.var_2da83546fe01d8b == #"hash_1b1ff9cd64615556") {
    callback::remove(#"reload", &function_e20895536464fde0);
  }
}

function onspawn(spawndata) {
  self.var_791a6a36ec5ee182 = 0;
  self.var_d642a91f0a8fe884 = undefined;
  self.var_12bec2d67f827bf8 = undefined;
  self.var_e6c9d65c05c92eda = 0;
  thread function_7906c40780ddf728();
}

function private function_7906c40780ddf728() {
  self endon(#"death_or_disconnect");

  while(true) {
    if(self issprinting()) {
      self.var_12bec2d67f827bf8 = gettime();
    }

    waitframe();
  }
}

function ondamaged(damagedata) {
  self.var_791a6a36ec5ee182 = 1;
}

function onkilled(deathdata) {
  attacker = deathdata.attacker;

  if(!isPlayer(attacker) || attacker == self) {
    return;
  }

  if(attacker.team == self.team) {
    return;
  }

  task = level.var_1304fc1c8fb51e7b.active;

  if(!task) {
    return;
  }

  if(!function_14a91dc443447bec(task, deathdata, attacker)) {
    return;
  }

  attacker namespace_65703d98c062a7d0::function_3e454447aae37e67(attacker.team, 1);
}

function function_14a91dc443447bec(task, deathdata, attacker) {
  var_ffe926b8d7a7a389 = task.var_2da83546fe01d8b ?? #"any";

  switch (var_ffe926b8d7a7a389) {
    case #"headshot":
      return function_b202ad9afdeac1f8(deathdata);
    case #"ads":
      return function_51b71929eb284cc8(deathdata);
    case #"hipfire":
      return function_3ed6f5e1654968af(deathdata);
    case #"weapon":
      return function_9d20356905f1e50a(deathdata, task.var_f793fa4df05a759d);
    case #"weapon_type":
      return function_175b6379b408d4d2(deathdata, task.var_f793fa4df05a759d);
    case #"scorestreak":
      return function_5680f76895d633f2(deathdata);
    case #"no_damage":
      return function_10723f03e2e304f4(attacker);
    case #"double_kill":
      return function_f4b1e43517991a65(attacker);
    case #"hash_b52a4b7bededbad9":
      return function_163833a1440dd033(attacker, task.var_f793fa4df05a759d);
    case #"sprinting":
      return function_a7034472ef62ea16(attacker);
    case #"hash_1b1ff9cd64615556":
      return function_43bc14de8026ca44(attacker, task.var_f793fa4df05a759d);
    default:
      return 1;
  }
}

function function_b202ad9afdeac1f8(deathdata) {
  return deathdata.hitloc == "head" || deathdata.meansofdeath == "MOD_HEAD_SHOT";
}

function function_80679c413f8bb267(deathdata) {
  return deathdata.meansofdeath != "MOD_MELEE" && (deathdata.objweapon.inventorytype == "primary" || deathdata.objweapon.inventorytype == "secondary" || deathdata.objweapon.inventorytype == "altmode") && (deathdata.objweapon.type == "projectile" || deathdata.objweapon.type == "bullet");
}

function function_51b71929eb284cc8(deathdata) {
  return deathdata.attacker player::isplayerads() && function_80679c413f8bb267(deathdata);
}

function function_3ed6f5e1654968af(deathdata) {
  return !deathdata.attacker player::isplayerads() && function_80679c413f8bb267(deathdata);
}

function function_9d20356905f1e50a(deathdata, filter) {
  assert(filter && filter != "<dev string:x24>", "<dev string:x25>");

  if(!deathdata.objweapon) {
    return false;
  }

  return weapon::getweaponrootname(deathdata.objweapon) == filter;
}

function function_175b6379b408d4d2(deathdata, filter) {
  assert(filter && filter != "<dev string:x24>", "<dev string:x25>");

  if(!deathdata.objweapon || !deathdata.weapongroup) {
    return false;
  }

  if(filter == "ww" && deathdata.weapongroup == "weapon_wonder") {
    return true;
  }

  if(!function_80679c413f8bb267(deathdata) || weapon::iskillstreakweapon(deathdata.objweapon) || function_6e7e6dff0a9a5dda(deathdata)) {
    return false;
  }

  return weapon::getweaponclasstoken(deathdata.objweapon) == filter;
}

function function_5680f76895d633f2(deathdata) {
  return deathdata.objweapon && weapon::iskillstreakweapon(deathdata.objweapon);
}

function function_6e7e6dff0a9a5dda(deathdata) {
  equipmentref = function_3ab56a99632b63e4(deathdata);
  return equipment_mp::isequipmentlethal(equipmentref) || equipment_mp::isequipmenttactical(equipmentref);
}

function function_3ab56a99632b63e4(deathdata) {
  if(deathdata.objweapon) {
    equipmentref = deathdata.objweapon.equipmentref ?? equipment_mp::getequipmentreffromweapon(deathdata.objweapon);

    if(equipmentref) {
      return equipmentref;
    }
  }

  return deathdata.inflictor.equipmentref;
}

function function_10723f03e2e304f4(attacker) {
  return !(attacker.var_791a6a36ec5ee182 === 1);
}

function function_f4b1e43517991a65(attacker) {
  now = gettime();
  var_f4b90dca76c03c6 = attacker.var_d642a91f0a8fe884;

  if(var_f4b90dca76c03c6 && now - var_f4b90dca76c03c6 <= 1500) {
    attacker.var_d642a91f0a8fe884 = undefined;
    return true;
  }

  attacker.var_d642a91f0a8fe884 = now;
  return false;
}

function function_163833a1440dd033(attacker, filter) {
  return (attacker.var_9b5953146269e8f8 ?? 0) % int(filter) == 0;
}

function function_a7034472ef62ea16(attacker) {
  if(attacker issprinting()) {
    return true;
  }

  if(isDefined(attacker.var_12bec2d67f827bf8)) {
    var_ef0401a10107d39b = gettime() - attacker.var_12bec2d67f827bf8;

    if(var_ef0401a10107d39b <= 500) {
      return true;
    }
  }

  return false;
}

function function_43bc14de8026ca44(attacker, filter) {
  if(!isDefined(attacker.var_e6c9d65c05c92eda)) {
    attacker.var_e6c9d65c05c92eda = 0;
  }

  attacker.var_e6c9d65c05c92eda++;
  var_fee1e811e3723edd = int(filter);

  if(var_fee1e811e3723edd <= 0) {
    var_fee1e811e3723edd = 1;
  }

  return attacker.var_e6c9d65c05c92eda >= var_fee1e811e3723edd;
}

function function_e20895536464fde0(params) {
  self.var_e6c9d65c05c92eda = undefined;
}