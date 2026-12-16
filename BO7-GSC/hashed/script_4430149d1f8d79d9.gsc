/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4430149d1f8d79d9.gsc
**********************************************/

#using scripts\mp\common\equipment\emp_grenade.gsc;
#using scripts\common\callbacks;

#namespace specialty_broken_plate_emp;

function private autoexec preinit() {
  level callback::add(#"register_perk", &function_6ec1a00c845a662c);
  level callback::add(#"hash_aa7c0dbef3e86ee4", &function_9c2d071fb39faae5);
  level callback::add(#"hash_40478f3aa0b056d9", &function_1c3bfa51c490a977);
  level._effect["vfx_sat_specialty_broken_plate_smoke_emp"] = loadfxasset("vfx_sat_core_equip_emp_grenade_explo_smoke_default");
  level._effect["vfx_sat_specialty_broken_plate_emp"] = loadfxasset("vfx_sat_core_equip_emp_grenade_explo");
}

function private function_6ec1a00c845a662c(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_broken_plate_emp", &function_6ce37c33262c0eae, &function_eff5d9a49fdbc5cd, []);
  }
}

function private function_6ce37c33262c0eae() {
  player = self;

  if(player.armorhealth && player.armorhealth < player.maxarmorhealth) {
    player.var_c0536da2a4f6f670 = 1;
  }
}

function private function_eff5d9a49fdbc5cd() {
  player = self;
  player.var_c0536da2a4f6f670 = undefined;
}

function private function_9c2d071fb39faae5(params) {
  player = self;

  if(!isDefined(player.perks["specialty_broken_plate_emp"])) {
    return;
  }

  if(1 && isDefined(params.attacker) && params.attacker == player) {
    return;
  }

  if(!player function_6fdcaa7278a49c24()) {
    return;
  }

  grenade = undefined;
  position = player.origin;
  playFXOnTag(level._effect["vfx_sat_specialty_broken_plate_emp"], player, "tag_origin");
  playFXOnTag(level._effect["vfx_sat_specialty_broken_plate_smoke_emp"], player, "tag_origin");
  player emp_grenade::function_a87006e57305d085(grenade, position, 0, 1);
  player playsoundonmovingent(#"hash_6bd3eb05e5e0c2e8");
}

function private function_6fdcaa7278a49c24() {
  player = self;

  if(player.var_c0536da2a4f6f670) {
    return false;
  }

  player.var_c0536da2a4f6f670 = 1;
  return true;
}

function private function_1c3bfa51c490a977(params) {
  player = self;

  if(player.var_c0536da2a4f6f670) {
    player.var_c0536da2a4f6f670 = undefined;
  }
}