/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3bfb44b9a43a83f8.gsc
**********************************************/

#using script_4f9ce8d249a99f4a;
#using script_762e73cd6088bff;
#using scripts\common\shellshock_utility;
#using scripts\common\utility;
#using scripts\mp\emp_debuff;

#namespace namespace_2ea00bc8db8e2b91;

function function_91c904a55dd47b6a(var_35a846a6bc3711bd, var_b837f83cb74d3833, var_de21f97c06719266, var_add2dd471396e6f9) {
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

  thread function_780612a55bca1527(var_35a846a6bc3711bd, var_b837f83cb74d3833, var_de21f97c06719266, var_add2dd471396e6f9);
  thread function_737a6ab503796ece(var_35a846a6bc3711bd, var_b837f83cb74d3833, var_de21f97c06719266);
}

function function_737a6ab503796ece(duration, var_b837f83cb74d3833, var_de21f97c06719266) {
  self.var_193dad851d6389a4 = 1;
  self notify(#"hash_11da2352faf55e1c");
  params = function_e7807da574c5012b(var_b837f83cb74d3833, var_de21f97c06719266);
  utility::waittill_any_in_array_or_timeout_no_endon_death(params, duration);

  if(self && self.var_193dad851d6389a4) {
    self.var_193dad851d6389a4 = undefined;
  }
}

function function_780612a55bca1527(duration, var_b837f83cb74d3833, var_de21f97c06719266, var_add2dd471396e6f9) {
  var_e474e30fb981fe77 = ["specialty_emp_immunity", "specialty_empimmune", "specialty_stun_resistance"];

  foreach(perk in var_add2dd471396e6f9) {
    var_e474e30fb981fe77[var_e474e30fb981fe77.size] = perk;
  }

  foreach(perk in var_e474e30fb981fe77) {
    perk::giveperk(perk);
  }

  params = function_e7807da574c5012b(var_b837f83cb74d3833, var_de21f97c06719266);
  utility::waittill_any_in_array_or_timeout_no_endon_death(params, duration);

  if(self) {
    foreach(perk in var_e474e30fb981fe77) {
      perk::removeperk(perk);
    }
  }
}

function private function_e7807da574c5012b(var_b837f83cb74d3833, var_de21f97c06719266) {
  params = ["disconnect"];

  if(!var_b837f83cb74d3833) {
    params[params.size] = "death";
  }

  foreach(param in var_de21f97c06719266) {
    params[params.size] = param;
  }

  return params;
}