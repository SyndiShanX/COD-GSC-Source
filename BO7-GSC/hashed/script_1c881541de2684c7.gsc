/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1c881541de2684c7.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using script_3c8ea7f78632414c;
#using script_6995a3eb7d571a9f;
#using scripts\common\killstreaks\killstreak_shared;
#using scripts\common\utility;

#namespace hand_cannon;

function autoexec main() {
  killstreak_shared::registerkillstreakinitfunction(#"hand_cannon", &init);
}

function init() {
  weaponname = utility::function_d0cb6b33aff40a94(#"hand_cannon");

  if(!isDefined(weaponname)) {
    return;
  }

  killstreaks::registerkillstreak("hand_cannon", &function_d4a26e5e7325c827, &function_96f70995f8b50a0d, undefined, &function_44d968a6ecde2793);
  killstreaks::registerkillstreakstowableweapon("hand_cannon", weaponname, undefined, "bulletWeapon", undefined, "used_hand_cannon", 1);
  namespace_9d8e359c3b1041e5::registerkillstreakdamagedealingweaponsharedfunc("hand_cannon", weaponname, #"low");
  utility::flag_set("hand_cannon_initialized");
}

function function_d4a26e5e7325c827(streakinfo) {
  weaponname = utility::function_d0cb6b33aff40a94(#"hand_cannon");
  self.streakname = "hand_cannon";
  streakinfo.streakname = "hand_cannon";

  if(!isDefined(self.var_ec0bb630fbaa253a)) {
    self.var_ec0bb630fbaa253a = [];
  }

  self.var_ec0bb630fbaa253a[weaponname] = streakinfo;
  var_649a0835c8b931a6 = level.streakglobals.streakbundles["hand_cannon"];
  streakinfo.var_b7f22211336c491a = var_649a0835c8b931a6.var_b7f22211336c491a ?? 0;
  childthread function_15a44ce2fd4ba347(streakinfo);

  if(utility::issharedfuncdefined(#"killstreak", #"hash_79d777018c6dba8b")) {
    self thread[[utility::getsharedfunc(#"killstreak", #"hash_79d777018c6dba8b")]](streakinfo);
  }

  var_32dbca3143d9c4a5 = level.sharedfuncs[#"sound"][#"playkillstreakdeploydialog"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    self[[var_32dbca3143d9c4a5]](streakinfo.streakname);
  }

  var_32dbca3143d9c4a5 = level.sharedfuncs[#"killstreak"][#"addtoactivekillstreaklist"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    self[[var_32dbca3143d9c4a5]](streakinfo.streakname, "Killstreak_Ground", self);
  }
}

function function_96f70995f8b50a0d(streakitem) {}

function function_15a44ce2fd4ba347(streakinfo) {
  self notify(#"hash_20b28d0a3b943799");
  self endon(#"hash_20b28d0a3b943799");
  level endon(#"game_ended");
  self endon(#"hash_e8063b5910291f9e");
  self waittill(#"death", attacker);

  if(attacker && attacker != self) {
    attacker thread points::doscoreevent(#"hash_dd99fb2b5b2ea3c7");
  }

  if(self) {
    thread function_f5ccc7941f1ef43d(streakinfo);
  }
}

function function_44d968a6ecde2793(streakitem, streakinfo) {
  function_f5ccc7941f1ef43d(streakinfo);
}

function function_f5ccc7941f1ef43d(streakinfo) {
  self notify(#"streak_end");
  self notify(#"hash_e8063b5910291f9e");
  var_649a0835c8b931a6 = level.streakglobals.streakbundles["hand_cannon"];
  weaponname = var_649a0835c8b931a6.deployweaponname ?? "t10_ks_handcannon";

  if(streakinfo && killstreaks::function_86ffe5755d194a83(streakinfo, weaponname)) {
    namespace_9d8e359c3b1041e5::recordkillstreakendstatssharedfunc(streakinfo);
  }

  self.streakname = undefined;
}