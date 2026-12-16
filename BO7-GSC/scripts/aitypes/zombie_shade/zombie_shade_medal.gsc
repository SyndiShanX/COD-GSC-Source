/***************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\aitypes\zombie_shade\zombie_shade_medal.gsc
***************************************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\utility;

#namespace namespace_c3fb2863ae32230a;

function function_9b70bb641b6d50cb() {
  if(utility::issharedfuncdefined(#"medal", #"register_on_kill_medal_callback", 0)) {
    utility::callsharedfunc(#"medal", #"register_on_kill_medal_callback", self.animsetname, &on_killed_medal);
  }
}

function private on_killed_medal(victim, einflictor, smeansofdeath, sweapon) {
  if(utility::issharedfuncdefined(#"medal", #"track_rapid_kill", 0)) {
    utility::callsharedfunc(#"medal", #"track_rapid_kill", victim.subclass);
  }

  if(isDefined(self.rapidkill_data)) {
    if(isDefined(self.rapidkill_data[victim.subclass]) && self.rapidkill_data[victim.subclass].rapidkill_count === 5) {
      namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(#"medal_staydown");
    }
  }
}