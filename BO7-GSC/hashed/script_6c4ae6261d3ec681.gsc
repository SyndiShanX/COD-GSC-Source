/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6c4ae6261d3ec681.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using script_6995a3eb7d571a9f;
#using script_86dd12fbdc320b2;
#using scripts\common\killstreaks\killstreak_shared;
#using scripts\common\utility;

#namespace death_machine_gun;

function autoexec main() {
  killstreak_shared::registerkillstreakinitfunction(#"death_machine_gun", &init);
}

function init() {
  bundle = killstreak::function_85b2d8e857ab4898("death_machine_gun");
  weaponname = utility::function_d0cb6b33aff40a94(#"death_machine_gun");

  if(!isDefined(weaponname) || !isDefined(bundle)) {
    return;
  }

  killstreaks::registerkillstreak("death_machine_gun", &function_f46826571d0976ac, &function_da30defaa0ef3896, undefined, &onend);
  killstreaks::registerkillstreakstowableweapon("death_machine_gun", weaponname, undefined, "bulletWeapon", undefined, "used_death_machine_gun", 1);
  killstreaks::registerkillstreakdamagedealingweapon("death_machine_gun", weaponname, #"low");
  utility::flag_set("death_machine_gun_initialized");
}

function function_f46826571d0976ac(streakinfo) {
  self.streakname = "death_machine_gun";
  streakinfo.streakname = "death_machine_gun";
  weaponname = utility::function_d0cb6b33aff40a94(#"death_machine_gun");
  self.var_ec0bb630fbaa253a[weaponname] = streakinfo;
  var_278357a23cbfcd59 = level.streakglobals.streakbundles["death_machine_gun"];
  streakinfo.var_b7f22211336c491a = var_278357a23cbfcd59.var_b7f22211336c491a ?? 0;
  childthread watchplayerdeath(streakinfo);
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"killstreak"][#"hash_3f214449424db11a"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    self[[var_32dbca3143d9c4a5]](streakinfo);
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

function function_da30defaa0ef3896(streakitem) {}

function watchplayerdeath(streakinfo) {
  self notify(#"hash_caf74b3fd0367c2f");
  self endon(#"hash_caf74b3fd0367c2f");
  self endon(#"hash_ae7bc46b10efd3bc");
  self waittill(#"death", attacker);
  thread cleanup(streakinfo);
}

function onend(streakitem, streakinfo) {
  cleanup(streakinfo);
}

function cleanup(streakinfo) {
  self notify(#"streak_end");
  self notify(#"hash_ae7bc46b10efd3bc");
  weaponname = utility::function_d0cb6b33aff40a94(#"death_machine_gun");

  if(streakinfo && killstreaks::function_86ffe5755d194a83(streakinfo, weaponname)) {
    namespace_9d8e359c3b1041e5::recordkillstreakendstatssharedfunc(streakinfo);
  }

  self.streakname = undefined;
}