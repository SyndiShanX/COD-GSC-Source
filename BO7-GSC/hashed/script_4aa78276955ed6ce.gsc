/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4aa78276955ed6ce.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using script_6995a3eb7d571a9f;
#using scripts\common\killstreaks\killstreak_shared;
#using scripts\common\utility;
#using scripts\common\values;

#namespace namespace_a332198b0f3831ca;

function autoexec main() {
  killstreak_shared::registerkillstreakinitfunction(#"ray_gun", &init);
}

function init() {
  weaponname = utility::function_d0cb6b33aff40a94(#"raygun");

  if(!isDefined(weaponname)) {
    return;
  }

  killstreaks::registerkillstreak("ray_gun", &function_206a9486e227868f, &function_da30defaa0ef3896, undefined, &onend);
  killstreaks::registerkillstreakstowableweapon("ray_gun", weaponname, undefined, "bulletWeapon", undefined, undefined, 1);
  namespace_9d8e359c3b1041e5::registerkillstreakdamagedealingweaponsharedfunc("ray_gun", weaponname, #"low");
  utility::flag_set("ray_gun_initialized");
}

function function_206a9486e227868f(streakinfo) {
  val::set("ray_gun_weapon_pickup", "weapon_pickup", 0);
  thread function_a9e8e45f85e015bc(streakinfo);
  weaponname = utility::function_d0cb6b33aff40a94(#"raygun");
  self.streakname = "ray_gun";
  streakinfo.streakname = "ray_gun";

  if(!isDefined(self.var_ec0bb630fbaa253a)) {
    self.var_ec0bb630fbaa253a = [];
  }

  self.var_ec0bb630fbaa253a[weaponname] = streakinfo;
  bundle = level.streakglobals.streakbundles["ray_gun"];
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
  self endon(#"hash_f95fc39c9d2a72ec");
  streakinfo waittill(#"hash_457b7f61ce9d0ea2");

  if(self) {
    val::reset("ray_gun_weapon_pickup", "weapon_pickup");
  }
}

function function_da30defaa0ef3896(streakitem) {}

function watchplayerdeath(streakinfo) {
  self notify(#"hash_2fad5390192e4130");
  self endon(#"hash_2fad5390192e4130");
  level endon(#"game_ended");
  self endon(#"hash_f95fc39c9d2a72ec");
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
  self notify(#"hash_f95fc39c9d2a72ec");
  val::reset("ray_gun_weapon_pickup", "weapon_pickup");
  bundle = level.streakglobals.streakbundles["ray_gun"];
  weaponname = bundle.deployweaponname ?? "sat_ww_raygun_mp";

  if(streakinfo && killstreaks::function_86ffe5755d194a83(streakinfo, weaponname)) {
    namespace_9d8e359c3b1041e5::recordkillstreakendstatssharedfunc(streakinfo);
  }

  self.streakname = undefined;
}