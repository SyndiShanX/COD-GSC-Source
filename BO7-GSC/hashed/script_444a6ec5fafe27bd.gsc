/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_444a6ec5fafe27bd.gsc
**********************************************/

#using scripts\mp\equipment;
#using scripts\mp\operator;

#namespace headgear;

function init() {
  level._effect["helmet_pop"] = loadfxasset("vfx_iw7_core_human_helmet_sdf_army_split");
}

function removeheadgear(equipmentref, slot) {
  self notify(#"hash_e40b44c7705d41e3");
  self.hasheadgear = undefined;
}

function runheadgear(equipmentref, slot, variantid) {
  self endon(#"death_or_disconnect");
  self endon(#"hash_e40b44c7705d41e3");
  self.hasheadgear = 1;
  self waittill(#"hash_8b6e318d5430f274");
  self.hasheadgear = 0;

  if(equipmentref != "") {
    equipment_mp::setequipmentammo(equipmentref, 0);
  }

  runheadgeareffects();
}

function runheadgeareffects() {
  playFXOnTag(level._effect["helmet_pop"], self, "j_head");
  self detach(self.headmodel, "");
  operator::function_44f7d464da13e4f6(self.operatorcustomization.operatorref, self.operatorcustomization.skinref);
  self.headmodel = self.backuphead;
  self attach(self.backuphead, "", 1);
}

function getdamagemod() {
  return 0.1;
}

function getmaxdamage() {
  return 20;
}