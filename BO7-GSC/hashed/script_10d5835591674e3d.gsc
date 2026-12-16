/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_10d5835591674e3d.gsc
**********************************************/

#using script_169d47bdecd29782;
#using scripts\common\ai\aitypes\combat.gsc;
#using scripts\common\ai\aitypes\stealth.gsc;
#using scripts\anim\combat_utility;
#using scripts\anim\shared;
#using scripts\asm\asm_bb;
#using scripts\asm\shared\utility;
#using scripts\asm\soldier\patrol;

#namespace setup;

function setupagent(taskid) {
  if(self.bagentinitialized) {
    return anim.success;
  }

  combat::soldier_init_common();
  self.goalradius = 480;
  self.goalheight = 1024;
  self.moveplaybackrate = 1;
  self.animplaybackrate = 1;
  self.movetransitionrate = 1;
  self.lookfordoorsalongpath = 1;
  self.dont_cleanup = 1;
  self.bsoldier = 1;
  self.space = 0;
  self.export = "agent";
  self.var_f38802177d63ee0f = "melee_ai_mp";

  if(!isDefined(level.var_61435a225a04e6fc)) {
    level.var_61435a225a04e6fc = makeweapon("flash_grenade_mp");
  }

  self.var_61435a225a04e6fc = level.var_61435a225a04e6fc;
  self.fnplaceweaponon = &shared::placeweaponon;
  self.fndropweapon = &shared::dropaiweapon;
  self.fnstealthgotonode = &namespace_56c17948148b183f::go_to_node;
  stealth::initstealthfunctions();
  patrol::function_dc67338f3644087e();
  utility::setupsoldierdefaults();
  self.dropweapon = 0;
  thread shared::default_weaponsetup();
  thread handledeathcleanup();
  thread combat_utility::monitorflash();
  self enablemissedbulletclientonly(1);

  if(isDefined(level.fnoffhandfire)) {
    self thread[[level.fnoffhandfire]]();
  }

  self.bagentinitialized = 1;
  return anim.success;
}

function function_adc93b81b3ae7ff1(taskid) {
  self.disablepistol = 1;
  self.disablelmgmount = 1;
  self.allowlongdeath = 0;
}

function handledeathcleanup() {
  level endon(#"game_ended");
  self waittill(#"death");
  asm_bb::bb_clearmeleetarget();
}