/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_39c4c45d80f6ddd5.gsc
**********************************************/

#using script_3c8ea7f78632414c;
#using scripts\mp\common\equipment\gas_grenade.gsc;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\supers;

#namespace namespace_490dc703e990c7e6;

function private autoexec main() {
  level callback::add(#"register_super", &register);
}

function private register(params) {
  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_cradle_gas_grenade");
  assert(bundle, "<dev string:x24>");
  level callback::add(#"grenade_fire", &function_53c7d7c6d68a5fc7);
  level callback::add("on_turned", &on_turned);
  supers_mp::function_48aaa60b2ce7b8a1("super_cradle_gas_grenade", undefined, undefined, &begin_use);
  utility::registersharedfunc("equip_gas_grenade", #"hash_8c6386b772caad1d", &function_9d0384098897fe99);
  utility::registersharedfunc("equip_gas_grenade", #"hash_fd15fd23829c9df7", &function_591ddbb78df6d17b);
  utility::registersharedfunc("equip_gas_grenade", #"hash_15540c4bc4150e68", &function_96cfccadd0f7fdb);
}

function private begin_use() {
  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_cradle_gas_grenade");
  assert(isDefined(bundle), "<dev string:x53>");
  assert(bundle.offhandweapon);
  self.var_b1c88d3658740b45 = bundle.offhandweapon;
  self.var_806c7b422b990920 = bundle.var_9624638649057a3b;
  self.var_8d30829b1b7f8805 = bundle.var_97892f45c0264a90;
  self.var_f7225e1074f627ff = bundle.var_9d00733d4479fb5e;
  self.var_c84896e407259cb7 = bundle.var_50b6d9d41caef9e7;
  self.var_310e9c36300a34b6 = bundle.var_3adc4403dd30b3f7;
  self.var_c102323125f3aa38 = bundle.var_aebee3aeb7ad83e6;

  if(bundle.var_8b9eade13fbfb044 && !callback::exists(#"hash_c01295ba6fceedef", &cancel)) {
    callback::add(#"hash_c01295ba6fceedef", &cancel);
  }

  return true;
}

function private cancel(params) {
  if(self.var_be2da23d3c2a5174) {
    self.var_be2da23d3c2a5174 thread gas_grenade::gas_destroytrigger();
    self.var_be2da23d3c2a5174 = undefined;
  }

  if(self.var_490dc703e990c7e6) {
    self.var_490dc703e990c7e6 delete();
    self.var_490dc703e990c7e6 = undefined;
  }
}

function private function_53c7d7c6d68a5fc7(params) {
  if(!params.grenade.weapon_name || params.grenade.weapon_name != self.var_b1c88d3658740b45 || params.grenade.owner != self) {
    return;
  }

  self.var_490dc703e990c7e6 = params.grenade;
  params.grenade thread function_81e73d7a650fd80f();
  thread function_3be212d31b1c5ea1(params.grenade);
}

function private function_81e73d7a650fd80f() {
  self endon(#"death");
  self endon(#"explode");
  self waittill(#"missile_water_impact");
  self detonate();
}

function private function_3be212d31b1c5ea1(grenade) {
  level endon(#"game_ended");
  self endon(#"disconnect");
  var_16cc78819ad00385 = grenade.weapon_name;
  self.var_490dc703e990c7e6 = grenade;
  grenade waittill(#"death");
  self.var_490dc703e990c7e6 = undefined;
  waitframe();

  if(self.var_76859c7605be8ce0) {
    foreach(var_39bc414888da0b04 in self.var_76859c7605be8ce0) {
      if(var_39bc414888da0b04.var_16cc78819ad00385 && var_16cc78819ad00385 == var_39bc414888da0b04.var_16cc78819ad00385) {
        self.var_be2da23d3c2a5174 = var_39bc414888da0b04;
        break;
      }
    }
  }

  if(self.var_be2da23d3c2a5174) {
    self.var_be2da23d3c2a5174 waittill(#"death");
  }

  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_cradle_gas_grenade");

  if(bundle.var_8b9eade13fbfb044 && callback::exists(#"hash_c01295ba6fceedef", &cancel)) {
    callback::remove(#"hash_c01295ba6fceedef", &cancel);
  }

  self.var_be2da23d3c2a5174 = undefined;
  self.var_b1c88d3658740b45 = undefined;
}

function private on_turned(params) {
  player = params.attacker;

  if(!self.var_fb2e0070ae6f04e4 || !player || player != self.var_fb2e0070ae6f04e4) {
    return;
  }

  self.superref = "super_cradle_gas_grenade";
  player thread points::doscoreevent(player.var_806c7b422b990920);

  if(!self.owner) {
    self.owner = player;
  }
}

function private function_9d0384098897fe99() {
  var_3eb6f2fb6604215f = utility::callsharedfunc("super_cradle_gas_grenade", #"hash_8921a2c5511486bf");
  return var_3eb6f2fb6604215f ?? self.var_8d30829b1b7f8805;
}

function private function_591ddbb78df6d17b() {
  var_7707397afe3cd879 = utility::callsharedfunc("super_cradle_gas_grenade", #"hash_bbbc4a1e00d68ab5");
  return var_7707397afe3cd879 ?? self.var_f7225e1074f627ff;
}

function private function_96cfccadd0f7fdb() {
  return self.var_c84896e407259cb7;
}