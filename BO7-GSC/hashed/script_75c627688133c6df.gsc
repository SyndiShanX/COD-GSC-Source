/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_75c627688133c6df.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace specialty_quieter;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
}

function registerspecialty(params) {
  if(isDefined(params.var_a2358848c4408242)) {
    level[[params.var_a2358848c4408242]]("specialty_quieter", &setquieter, &unsetquieter, []);
  }
}

function setquieter() {
  if(level.gamemodebundle.var_635d7eebde8e014c && !getdvarint(@ "hash_306d748ee13c2531", 0)) {
    thread function_c5adca2f0c0ed37b();
  }

  self function_70576dbab4f88e19("dead_silence_mod", 1);
}

function private function_c5adca2f0c0ed37b() {
  self endon(#"hash_f0051ec1cfa5259a");
  self endon(#"hash_ab1a9478d69ab45a");
  waitcount = 0;

  while(self && !self isscriptable() && waitcount < 100) {
    waitcount++;
    waitframe();
  }

  if(waitcount > 0) {
    wait 0.5;

    if(self) {
      self setscriptablepartstate(#"specialty_quieter", #"specialty_quieter_off");
    }

    wait 0.2;
  } else {
    wait 0.1;
  }

  if(self && isDefined(self.perks["specialty_quieter"])) {
    self setscriptablepartstate(#"specialty_quieter", #"specialty_quieter_on");
  }
}

function unsetquieter() {
  if(level.gamemodebundle.var_635d7eebde8e014c) {
    self notify(#"hash_ab1a9478d69ab45a");
    self setscriptablepartstate(#"specialty_quieter", #"specialty_quieter_off");
  }

  self function_70576dbab4f88e19("dead_silence_mod", 0);
}