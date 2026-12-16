/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1468b83a85ce67ca.gsc
**********************************************/

#using scripts\mp\agents\agent_init.gsc;
#using scripts\aitypes\aitype;
#using scripts\aitypes\bt_util;
#using scripts\asm\asm;
#using scripts\asm\asm_mp;
#using scripts\common\ai;

#namespace aitype_mp;

function main(aitype, selectedcharacter, weaponstruct) {
  self.noragdoll = 0;
  aitypescriptbundle = getaitypescriptbundle(aitype);
  assert(isDefined(aitypescriptbundle));
  aitype::main(aitype, aitypescriptbundle, selectedcharacter, weaponstruct);
  self.health = aitypescriptbundle.health;
  self.maxhealth = aitypescriptbundle.health;

  if(isDefined(self.weapon) && self.weapon.basenamehash != % "none") {
    self giveweapon(self.weapon);
    self setspawnweapon(self.weapon);
    self.bulletsinclip = weaponclipsize(self.weapon);
    self.primaryweapon = self.weapon;
  }

  assert(isscriptedagent(self));
  assert(isDefined(self.behaviortreeasset));
  assert(isDefined(self.asmasset));
  self.defaultasm = self.asmasset;
  self.a = spawnStruct();
  asm::asm_init_blackboard();
  bt_util::bt_init();
  self function_9dd2ab67d1a87a77(0);
  asm_mp::asm_init(self.asmasset, self.animationarchetype);
  ai::ai_init();
  self function_9dd2ab67d1a87a77(1);
}

function precache(aitype, weaponstruct) {
  aitypescriptbundle = getaitypescriptbundle(aitype);
  assert(isDefined(aitypescriptbundle));
  aitype::precache(aitype, aitypescriptbundle, weaponstruct);
  agent_init::agent_init();
  bt_util::init();
}