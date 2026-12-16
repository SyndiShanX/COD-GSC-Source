/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5461099e475fe75c.gsc
**********************************************/

#using scripts\common\shellshock_utility;
#using scripts\common\utility;
#using scripts\mp\emp_debuff;
#using scripts\mp\utility\perk;
#using scripts\mp\utility\player;

#namespace namespace_2ea00bc8db8e2b91;

function function_91c904a55dd47b6a(var_35a846a6bc3711bd) {
  self notify(#"hash_2065b6f88f3eecb4");
  self notify(#"hash_2e081362109547c0");
  self notify(#"hash_c4700f9ace6b3e19");
  thread shellshock_utility::_stopshellshock();
  player::hidehudclear();
  emp_debuff::clear_emp();
  emp_debuff::clear_emp_scramble();

  if(self.ksempd) {
    utility::callsharedfunc(#"emp", #"hash_6781b1898af33d91");
  }

  thread function_780612a55bca1527(var_35a846a6bc3711bd);
  thread function_737a6ab503796ece(var_35a846a6bc3711bd);
}

function function_737a6ab503796ece(duration) {
  self.var_193dad851d6389a4 = 1;
  self notify(#"hash_11da2352faf55e1c");
  utility::waittill_any_timeout(duration, "death_or_disconnect");

  if(self && self.var_193dad851d6389a4) {
    self.var_193dad851d6389a4 = undefined;
  }
}

function function_780612a55bca1527(duration) {
  perk::giveperk("specialty_emp_immunity");
  perk::giveperk("specialty_empimmune");
  perk::giveperk("specialty_stun_resistance");
  utility::waittill_any_timeout(duration, "death_or_disconnect");

  if(self) {
    perk::removeperk("specialty_emp_immunity");
    perk::removeperk("specialty_empimmune");
    perk::removeperk("specialty_stun_resistance");
  }
}