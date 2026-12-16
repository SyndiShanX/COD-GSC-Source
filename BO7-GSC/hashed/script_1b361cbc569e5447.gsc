/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1b361cbc569e5447.gsc
**********************************************/

#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace namespace_513850ea36463bbf;

function autoexec function_742ae6d3977da39a() {
  level callback::add(#"grenade_fire", &function_8d01b181124fac40);
}

function function_8d01b181124fac40(grenadedata) {
  grenade = grenadedata.grenade;

  if(grenade.weapon_name != "sat_sh_husky_mp") {
    return;
  }

  if(!grenade.weapon_object hasattachment("sat_firemod_firetype_gl_sh_husky")) {
    return;
  }

  grenade thread function_744d070e5fa6aac8();
}

function private function_744d070e5fa6aac8() {
  self endon(#"death");
  self waittill(#"missile_impact", hitent, pos);
  utility::waittill_any_timeout(0.15, "missile_impact");
  self detonate();
}