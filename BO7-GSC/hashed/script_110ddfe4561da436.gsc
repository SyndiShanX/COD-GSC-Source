/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_110ddfe4561da436.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using script_6995a3eb7d571a9f;
#using scripts\common\killstreaks\killstreak_shared;
#using scripts\common\utility;

#namespace m202_launcher;

function autoexec main() {
  killstreak_shared::registerkillstreakinitfunction(#"m202_launcher", &init);
}

function init() {
  weaponname = utility::function_d0cb6b33aff40a94(#"m202_launcher");

  if(!isDefined(weaponname)) {
    return;
  }

  killstreaks::registerkillstreak("m202_launcher", &function_3fb9857b6c31dd96, &function_da30defaa0ef3896, undefined, &onend);
  killstreaks::registerkillstreakstowableweapon("m202_launcher", weaponname, undefined, "launcherWeapon");
  killstreaks::registerkillstreakdamagedealingweapon("m202_launcher", weaponname, #"low");
  utility::flag_set("m202_launcher_initialized");
}

function function_3fb9857b6c31dd96(streakinfo) {
  self.streakname = "m202_launcher";
  streakinfo.streakname = "m202_launcher";
  self.var_ec0bb630fbaa253a["t10_ks_m202"] = streakinfo;
  var_f435d4269243516f = level.streakglobals.streakbundles["m202_launcher"];
  streakinfo.var_b7f22211336c491a = var_f435d4269243516f.var_b7f22211336c491a ?? 0;
  childthread function_455674f5fa05a20c(streakinfo);
  childthread watchplayerdeath(streakinfo);
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"killstreak"][#"hash_411fe5165e030ede"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    self[[var_32dbca3143d9c4a5]](streakinfo);
  }

  var_32dbca3143d9c4a5 = level.sharedfuncs[#"hud"][#"teamplayercardsplash"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    level[[var_32dbca3143d9c4a5]]("used_m202_launcher", self);
  }

  var_32dbca3143d9c4a5 = level.sharedfuncs[#"killstreak"][#"addtoactivekillstreaklist"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    self[[var_32dbca3143d9c4a5]](streakinfo.streakname, "Killstreak_Ground", self);
  }

  var_32dbca3143d9c4a5 = level.sharedfuncs[#"sound"][#"playkillstreakdeploydialog"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    self[[var_32dbca3143d9c4a5]](streakinfo.streakname);
  }
}

function function_da30defaa0ef3896(streakitem) {}

function watchplayerdeath(streakinfo) {
  self notify(#"hash_f10756acd24447d8");
  self endon(#"hash_f10756acd24447d8");
  self endon(#"hash_2550b15457767b91");
  self waittill(#"death", attacker);
  thread cleanup(streakinfo);
}

function onend(streakitem, streakinfo) {
  cleanup(streakinfo);
}

function cleanup(streakinfo) {
  self notify(#"streak_end");
  self notify(#"hash_2550b15457767b91");

  if(streakinfo && killstreaks::function_86ffe5755d194a83(streakinfo, "t10_ks_m202")) {
    namespace_9d8e359c3b1041e5::recordkillstreakendstatssharedfunc(streakinfo);
  }

  self.streakname = undefined;
}

function private function_455674f5fa05a20c(streakinfo) {
  self notify(#"hash_9aa9595a5acd4b07");
  self endon(#"hash_9aa9595a5acd4b07");
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  streakinfo endon(#"killstreak_finished_with_deploy_weapon");

  while(true) {
    self waittill(#"missile_fire", projectileentity, weaponobj);

    if(streakinfo.weaponstruct == weaponobj) {
      projectileentity.streakinfo = streakinfo;
    }
  }
}