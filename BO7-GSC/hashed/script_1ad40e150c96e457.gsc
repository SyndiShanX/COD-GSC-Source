/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1ad40e150c96e457.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using script_6995a3eb7d571a9f;
#using script_86dd12fbdc320b2;
#using scripts\common\killstreaks\killstreak_shared;
#using scripts\common\utility;

#namespace war_machine_launcher;

function autoexec main() {
  killstreak_shared::registerkillstreakinitfunction(#"war_machine_launcher", &init);
}

function init() {
  bundle = killstreak::function_85b2d8e857ab4898("war_machine_launcher");
  weaponname = utility::function_d0cb6b33aff40a94(#"war_machine_launcher");

  if(!isDefined(weaponname) || !isDefined(bundle)) {
    return;
  }

  killstreaks::registerkillstreak("war_machine_launcher", &function_2624d24b23333ae0, &function_6aa04a7a744a5786, undefined, &function_96a44ea729b8a384);
  killstreaks::registerkillstreakstowableweapon("war_machine_launcher", weaponname, undefined, "launcherWeapon", undefined, "used_war_machine_launcher", 1);
  killstreaks::registerkillstreakdamagedealingweapon("war_machine_launcher", weaponname, #"large");
  utility::flag_set("war_machine_launcher_initialized");
}

function function_2624d24b23333ae0(streakinfo) {
  self.streakname = "war_machine_launcher";
  streakinfo.streakname = "war_machine_launcher";
  weaponname = utility::function_d0cb6b33aff40a94(#"war_machine_launcher");
  self.var_ec0bb630fbaa253a[weaponname] = streakinfo;
  var_2cf0a2f9ee3030b5 = level.streakglobals.streakbundles["war_machine_launcher"];
  streakinfo.var_b7f22211336c491a = var_2cf0a2f9ee3030b5.var_b7f22211336c491a ?? 0;
  childthread function_455674f5fa05a20c(streakinfo);
  childthread function_2ec06ca2c9c99b5a(streakinfo);
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"killstreak"][#"hash_e344347324fb895c"];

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

function function_6aa04a7a744a5786(streakitem) {}

function function_2ec06ca2c9c99b5a(streakinfo) {
  self notify(#"hash_f7f742150e90583d");
  self endon(#"hash_f7f742150e90583d");
  self endon(#"hash_e784b813b3579ea2");
  self waittill(#"death", attacker);
  thread function_43cec08586ecdde(streakinfo);
}

function function_96a44ea729b8a384(streakitem, streakinfo) {
  function_43cec08586ecdde(streakinfo);
}

function function_43cec08586ecdde(streakinfo) {
  self notify(#"streak_end");
  self notify(#"hash_e784b813b3579ea2");
  weaponname = utility::function_d0cb6b33aff40a94(#"war_machine_launcher");

  if(streakinfo && killstreaks::function_86ffe5755d194a83(streakinfo, weaponname)) {
    namespace_9d8e359c3b1041e5::recordkillstreakendstatssharedfunc(streakinfo);
  }

  self.streakname = undefined;
}

function private function_455674f5fa05a20c(streakinfo) {
  self notify(#"hash_2245059caba43f75");
  self endon(#"hash_2245059caba43f75");
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  streakinfo endon(#"killstreak_finished_with_deploy_weapon");

  while(true) {
    self waittill(#"grenade_fire", projectileentity, weaponobj);

    if(streakinfo.weaponstruct == weaponobj) {
      projectileentity.streakinfo = streakinfo;
    }
  }
}