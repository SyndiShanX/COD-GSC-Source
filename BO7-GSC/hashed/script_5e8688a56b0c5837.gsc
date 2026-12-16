/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5e8688a56b0c5837.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using script_6995a3eb7d571a9f;
#using script_86dd12fbdc320b2;
#using scripts\common\killstreaks\killstreak_shared;
#using scripts\common\utility;

#namespace namespace_a373c5270363aad4;

function autoexec main() {
  killstreak_shared::registerkillstreakinitfunction(#"mega_death_machine_gun", &init);
}

function init() {
  bundle = killstreak::function_85b2d8e857ab4898("mega_death_machine_gun");
  weaponname = utility::function_d0cb6b33aff40a94(#"mega_death_machine_gun");

  if(!isDefined(weaponname) || !isDefined(bundle)) {
    return;
  }

  killstreaks::registerkillstreak("mega_death_machine_gun", &function_94babf25f62b1eaa, &function_da30defaa0ef3896, undefined, &onend);
  killstreaks::registerkillstreakstowableweapon("mega_death_machine_gun", weaponname, undefined, "bulletWeapon", undefined, "used_mega_death_machine_gun", 1);
  killstreaks::registerkillstreakdamagedealingweapon("mega_death_machine_gun", weaponname, #"low");
  level thread register_on_kill_medal();
}

function function_94babf25f62b1eaa(streakinfo) {
  self.streakname = "mega_death_machine_gun";
  streakinfo.streakname = "mega_death_machine_gun";
  weaponname = utility::function_d0cb6b33aff40a94(#"mega_death_machine_gun");
  self.var_ec0bb630fbaa253a[weaponname] = streakinfo;
  var_b8f7799197bd32cb = level.streakglobals.streakbundles["mega_death_machine_gun"];
  streakinfo.var_b7f22211336c491a = var_b8f7799197bd32cb.var_b7f22211336c491a ?? 0;
  childthread watchplayerdeath(streakinfo);
}

function function_da30defaa0ef3896(streakitem) {}

function watchplayerdeath(streakinfo) {
  self notify(#"hash_c0d9d6474f31ef41");
  self endon(#"hash_c0d9d6474f31ef41");
  self endon(#"hash_208c14e7557ffa45");
  self waittill(#"death", attacker);
  thread cleanup(streakinfo);
}

function onend(streakitem, streakinfo) {
  cleanup(streakinfo);
}

function cleanup(streakinfo) {
  self notify(#"streak_end");
  self notify(#"hash_208c14e7557ffa45");
  weaponname = utility::function_d0cb6b33aff40a94(#"mega_death_machine_gun");

  if(streakinfo && killstreaks::function_86ffe5755d194a83(streakinfo, weaponname)) {
    namespace_9d8e359c3b1041e5::recordkillstreakendstatssharedfunc(streakinfo);
  }

  self.streakname = undefined;
}

function private register_on_kill_medal() {
  level utility::flag_wait("StartGameTypeCallbackFinished");

  if(utility::issharedfuncdefined(#"medal", #"register_on_kill_medal_callback", 0)) {
    weaponname = utility::function_d0cb6b33aff40a94(#"mega_death_machine_gun");

    if(isDefined(weaponname)) {
      utility::callsharedfunc(#"medal", #"register_on_kill_medal_callback", weaponname, &on_killed_medal);
    }
  }
}

function private on_killed_medal(victim, einflictor, smeansofdeath, sweapon) {
  if(utility::issharedfuncdefined(#"medal", #"track_rapid_kill", 0)) {
    utility::callsharedfunc(#"medal", #"track_rapid_kill", "death_machine", sweapon);
  }

  if(isDefined(self.rapidkill_data)) {
    if(isDefined(self.rapidkill_data["death_machine"]) && self.rapidkill_data["death_machine"].rapidkill_count === 15) {
      namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(#"medal_shredded");
    }
  }

  if(utility::issharedfuncdefined(#"medal", #"track_scorestreak_kill", 0)) {
    utility::callsharedfunc(#"medal", #"track_scorestreak_kill", "death_machine", victim);
  }
}