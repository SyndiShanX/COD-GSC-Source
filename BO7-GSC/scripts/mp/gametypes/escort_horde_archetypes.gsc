/************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\gametypes\escort_horde_archetypes.gsc
************************************************************/

#using script_2bf5529af94c9a0;
#using script_4f9ce8d249a99f4a;
#using scripts\mp\gametypes\escort_horde_abilities;

#namespace escort_horde_archetypes;

function function_d79b4cf0da3939c0() {
  self detachall();
  self setModel("c_jup_zmb_zod_hellhound");
  self setcamerathirdperson(1);
  player::_setsuit("jup_gamemode_mutation_hellhound");
  self.nocorpse = 1;
  self.headmodel = undefined;
  self disableweaponpickup();
  self disableexecutionattack();
  self disableexecutionvictim();
}

function function_c3cb5f95a94d6358() {
  thread function_6b38b9205a971947("fullbody_zombie_a_br", "vm_arms_zombie_a");
}

function function_a247c9d824afb417() {
  thread function_6b38b9205a971947("fullbody_zombie_a_mp_shroud", "vm_arms_zombie_a_mp_shroud");
}

function function_f645919eebc9e6e0() {
  thread function_6b38b9205a971947("fullbody_zombie_a_mp_sludger", "vm_arms_zombie_a_sludge");
}

function function_6b38b9205a971947(var_c7d320228d37c400, viewhandsmodel) {
  self detachall();
  self setModel(var_c7d320228d37c400);
  self setviewmodel(viewhandsmodel);
  self setcamerathirdperson(0);
  player::_setsuit(self.defaultsuit);
  self.nocorpse = undefined;
  self.headmodel = undefined;
  self disableweaponpickup();
  fistsweapon = makeweapon("iw9_me_fists_mp");
  inventory_utility::_takeweapon(fistsweapon);
  var_35d0c5c69e6e0416 = makeweapon("iw9_me_fists_mp_zmb");
  inventory_utility::_giveweapon(var_35d0c5c69e6e0416, undefined, undefined, 1);

  while(self getcurrentweapon() != var_35d0c5c69e6e0416) {
    inventory_utility::_switchtoweapon(var_35d0c5c69e6e0416);
    waitframe();
  }

  if(!isDefined(self.powershud)) {
    thread escort_horde_abilities::playerzombiepowers();
  }
}

function function_effd740c63a7c43d() {
  if(isDefined(self.defaultmodel) && self.defaultmodel != self.model) {
    self setModel(self.defaultmodel);
  }
}

function function_f3dce9b4036e6a79() {
  if(isDefined(self.defaultsuit)) {
    player::_setsuit(self.defaultsuit);
  }
}

function unmakezombie() {
  function_effd740c63a7c43d();
  function_f3dce9b4036e6a79();
  self setcamerathirdperson(0);
  self.nocorpse = undefined;
  self enableweaponpickup();
}