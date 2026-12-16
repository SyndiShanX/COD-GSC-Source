/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6f99b75abb00509d.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using script_6995a3eb7d571a9f;
#using scripts\common\killstreaks\killstreak_shared;
#using scripts\common\utility;
#using scripts\common\values;

#namespace namespace_f77a3ddd0c31ab19;

function autoexec main() {
  killstreak_shared::registerkillstreakinitfunction(#"ray_gun_mk2", &init);
}

function init() {
  weaponname = utility::function_d0cb6b33aff40a94(#"hash_8e693a7df3ed3c04");

  if(!isDefined(weaponname)) {
    return;
  }

  killstreaks::registerkillstreak("ray_gun_mk2", &function_206a9486e227868f, &function_da30defaa0ef3896, undefined, &onend);
  killstreaks::registerkillstreakstowableweapon("ray_gun_mk2", weaponname, undefined, "bulletWeapon", undefined, undefined, 1);
  namespace_9d8e359c3b1041e5::registerkillstreakdamagedealingweaponsharedfunc("ray_gun_mk2", weaponname, #"low");
  utility::flag_set("ray_gun_initialized");
}

function function_206a9486e227868f(streakinfo) {
  val::set("ray_gun_mk2_weapon_pickup", "weapon_pickup", 0);
  thread function_a9e8e45f85e015bc(streakinfo);
  weaponname = utility::function_d0cb6b33aff40a94(#"hash_8e693a7df3ed3c04");
  self.streakname = "ray_gun_mk2";
  streakinfo.streakname = "ray_gun_mk2";

  if(!isDefined(self.var_ec0bb630fbaa253a)) {
    self.var_ec0bb630fbaa253a = [];
  }

  self.var_ec0bb630fbaa253a[weaponname] = streakinfo;
  bundle = level.streakglobals.streakbundles["ray_gun_mk2"];
  streakinfo.var_b7f22211336c491a = bundle.var_b7f22211336c491a ?? 0;
  childthread watchplayerdeath(streakinfo);
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"sound"][#"playkillstreakdeploydialog"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    self[[var_32dbca3143d9c4a5]](streakinfo.streakname);
  }

  var_32dbca3143d9c4a5 = level.sharedfuncs[#"killstreak"][#"addtoactivekillstreaklist"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    self[[var_32dbca3143d9c4a5]](streakinfo.streakname, "Killstreak_Ground", self);
  }
}

function private function_a9e8e45f85e015bc(streakinfo) {
  self endon(#"death_or_disconnect");
  self endon(#"hash_8e80bd6cf04ca687");
  streakinfo waittill(#"hash_457b7f61ce9d0ea2");

  if(self) {
    val::reset("ray_gun_mk2_weapon_pickup", "weapon_pickup");
  }
}

function function_da30defaa0ef3896(streakitem) {}

function watchplayerdeath(streakinfo) {
  self notify(#"hash_d145653dec691d93");
  self endon(#"hash_d145653dec691d93");
  level endon(#"game_ended");
  self endon(#"hash_8e80bd6cf04ca687");
  self waittill(#"death", attacker);

  if(self) {
    thread cleanup(streakinfo);
  }
}

function onend(streakitem, streakinfo) {
  cleanup(streakinfo);
}

function cleanup(streakinfo) {
  self notify(#"streak_end");
  self notify(#"hash_8e80bd6cf04ca687");
  val::reset("ray_gun_mk2_weapon_pickup", "weapon_pickup");
  bundle = level.streakglobals.streakbundles["ray_gun_mk2"];
  weaponname = bundle.deployweaponname ?? "sat_ks_handcannon";

  if(streakinfo && killstreaks::function_86ffe5755d194a83(streakinfo, weaponname)) {
    namespace_9d8e359c3b1041e5::recordkillstreakendstatssharedfunc(streakinfo);
  }

  self.streakname = undefined;
}