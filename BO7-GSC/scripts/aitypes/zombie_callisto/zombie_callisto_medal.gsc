/*********************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\aitypes\zombie_callisto\zombie_callisto_medal.gsc
*********************************************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\utility;

#namespace namespace_a6c7c7aed3163b5c;

function function_8d0fb4f96269b349() {
  if(utility::issharedfuncdefined(#"medal", #"register_on_kill_medal_callback", 0)) {
    utility::callsharedfunc(#"medal", #"register_on_kill_medal_callback", self.animsetname, &on_killed_medal);
  }
}

function private on_killed_medal(victim, einflictor, smeansofdeath, sweapon) {
  if(smeansofdeath == "MOD_MELEE") {
    namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(#"medal_bearessentials");
    return;
  }

  if(victim.last_dmg_struct.metabonename == "hive_stomach" && victim.last_dmg_struct.biscritical) {
    namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(#"medal_forcedhibernation");
    return;
  }

  namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(#"medal_toothandclaw");
}