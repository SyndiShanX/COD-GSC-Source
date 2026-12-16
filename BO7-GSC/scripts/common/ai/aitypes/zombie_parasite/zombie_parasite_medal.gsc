/*******************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\zombie_parasite\zombie_parasite_medal.gsc
*******************************************************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\utility;

#namespace namespace_9e48e7e35b1b5b14;

function function_774fb122cb5c4051() {
  if(utility::issharedfuncdefined(#"medal", #"register_on_kill_medal_callback", 0)) {
    utility::callsharedfunc(#"medal", #"register_on_kill_medal_callback", self.animsetname, &on_killed_medal);
  }
}

function private on_killed_medal(victim, einflictor, smeansofdeath, sweapon) {
  if(sweapon.type == "bullet") {
    if(!isDefined(self.var_150ee05c0fbb5037)) {
      self.var_150ee05c0fbb5037 = {
        #killcount: 1, #triggerid: self.var_30f392ef3b86faf0
      };
      return;
    }

    if(self.var_150ee05c0fbb5037.triggerid != self.var_30f392ef3b86faf0) {
      self.var_150ee05c0fbb5037.triggerid = self.var_30f392ef3b86faf0;
      self.var_150ee05c0fbb5037.killcount = 1;
      return;
    }

    self.var_150ee05c0fbb5037.killcount++;

    if(self.var_150ee05c0fbb5037.killcount % 3 == 0) {
      namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(#"medal_antiparasitic");
    }

    if(utility::issharedfuncdefined(#"challenges", #"hash_4dbee06d8fb19056")) {
      utility::callsharedfunc(#"challenges", #"hash_4dbee06d8fb19056", #"medal_antiparasitic");
    }
  }
}