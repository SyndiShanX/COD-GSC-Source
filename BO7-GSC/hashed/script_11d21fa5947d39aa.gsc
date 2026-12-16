/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_11d21fa5947d39aa.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_9041bd74b4ce6aee;

function private autoexec __init__system__() {
  system::register(#"hash_e05480c52c7f6e8b", undefined, undefined, &post_main);
}

function autoexec main() {
  level callback::add(#"missile_fire", &function_85a13dae44241367);
}

function private post_main() {
  if(utility::issharedfuncdefined(#"zombie_utils", #"registerdamagecallback")) {
    utility::callsharedfunc(#"zombie_utils", #"registerdamagecallback", &function_17fdfda41f9aa95a);
  }
}

function private function_85a13dae44241367(var_1257ca33be4bdda3) {
  missile = var_1257ca33be4bdda3.missile;

  if(!missile.weapon_object hasattachmenthash(%"sat_bar_spear_ar_falcon")) {
    return;
  }

  owner = missile.owner;

  if(!isDefined(owner.var_29944b4dfaa4a29)) {
    owner.var_29944b4dfaa4a29 = [];
  }

  owner.var_29944b4dfaa4a29 = function_5713d46873b29625(owner.var_29944b4dfaa4a29);
  owner.var_29944b4dfaa4a29[owner.var_29944b4dfaa4a29.size] = missile;

  if(owner.var_29944b4dfaa4a29.size > 4) {
    owner.var_29944b4dfaa4a29[0] function_59fce2d6f9e30f09();
    owner.var_29944b4dfaa4a29[0] = undefined;
    function_cdc669dbc8ea2101(owner.var_29944b4dfaa4a29);
  }

  missile thread function_87c35f06a1d64169();
  owner thread function_7969e7cd68600ef8();
}

function private function_7969e7cd68600ef8() {
  self notify(#"hash_4fb66f3415174fe0");
  self endon(#"hash_4fb66f3415174fe0");
  level utility::waittill_any_ents(self, "disconnect", level, "game_ended");

  if(self.var_29944b4dfaa4a29) {
    foreach(Spear in self.var_29944b4dfaa4a29) {
      Spear function_59fce2d6f9e30f09();
    }
  }

  if(self) {
    self.var_29944b4dfaa4a29 = undefined;
  }
}

function private function_87c35f06a1d64169() {
  self endon(#"death");
  wait 10;
  function_59fce2d6f9e30f09();
}

function private function_59fce2d6f9e30f09() {
  if(self) {
    self delete();
  }
}

function private function_17fdfda41f9aa95a(dmg_struct) {
  if(dmg_struct.sweapon.basename != "sat_ar_falcon_mp") {
    return dmg_struct.idamage;
  }

  if(dmg_struct.smeansofdeath != "MOD_MELEE") {
    return dmg_struct.idamage;
  }

  if(!dmg_struct.objweapon hasattachmenthash(%"sat_bar_spear_ar_falcon")) {
    return dmg_struct.idamage;
  }

  idamage = dmg_struct.idamage;

  if(isDefined(dmg_struct.einflictor)) {
    clipsize = dmg_struct.einflictor getweaponammoclip(dmg_struct.sweapon);
  }

  var_951c89546ec50477 = 0;

  if(utility::issharedfuncdefined(#"zombie", #"get_pap_level") && isPlayer(dmg_struct.eattacker)) {
    var_951c89546ec50477 = dmg_struct.eattacker utility::callsharedfunc(#"zombie", #"get_pap_level", dmg_struct.objweapon);
  }

  if(clipsize == 1 && var_951c89546ec50477 > 0) {
    current_round = namespace_9d8e359c3b1041e5::function_57de0ca2e80536a1(self.origin);

    if(utility::issharedfuncdefined(#"zombie_utils", #"hash_a9adb1492cbb211b")) {
      var_badf3969c180f704 = isalive(self) ? utility::callsharedfunc(#"zombie_utils", #"hash_a9adb1492cbb211b") : undefined;
    }

    if(isDefined(var_badf3969c180f704)) {
      var_4feed796664d10af = int(max(current_round, var_badf3969c180f704));
    } else {
      var_4feed796664d10af = current_round;
    }

    var_bf311a89c929edce = namespace_9d8e359c3b1041e5::function_870440d8340968c0("zombie_base", var_4feed796664d10af);

    if(isDefined(var_bf311a89c929edce)) {
      idamage = int(max(var_bf311a89c929edce * 1.55, idamage));
    }
  } else {
    idamage = 200;
  }

  return idamage;
}