/*****************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\vehicles\vehicle_damage_mp.gsc
*****************************************************/

#using script_3c8ea7f78632414c;
#using scripts\common\utility;
#using scripts\common\vehicle_damage;
#using scripts\mp\events;
#using scripts\mp\rank;
#using scripts\mp\vehicles\damage;

#namespace vehicle_damage_mp;

function vehicle_damage_mp_init() {
  utility::registersharedfunc(#"vehicle_damage", #"setpremoddamagecallback", &damage::set_pre_mod_damage_callback);
  utility::registersharedfunc(#"vehicle_damage", #"setpostmoddamagecallback", &damage::set_post_mod_damage_callback);
  utility::registersharedfunc(#"vehicle_damage", #"setdeathcallback", &damage::set_death_callback);
  utility::registersharedfunc(#"vehicle_damage", #"givescore", &vehicle_damage_givescore);
  utility::registersharedfunc(#"vehicle_damage", #"giveaward", &vehicle_damage_giveaward);
  utility::registersharedfunc(#"vehicle_damage", #"vehicle_setuphitdamageoverrideforweapon", &vehicle_setuphitdamageoverrideforweapon);
}

function vehicle_damage_givescore(ref, objweapon, var_f6852c1452a96a07) {
  if(var_f6852c1452a96a07) {
    rank::scoreeventpopup(ref);
    return;
  }

  points::doscoreevent(ref, objweapon);
}

function vehicle_damage_giveaward(ref, objweapon, var_f6852c1452a96a07) {
  thread events::killeventtextpopup(ref);

  if(!var_f6852c1452a96a07) {
    points::doscoreevent(ref, objweapon);
  }
}

function vehicle_setuphitdamageoverrideforweapon(weaponname, weaponhitsperattack, var_ffcfe5819a7a67f1, vehiclename) {
  if(isDefined(weaponhitsperattack)) {
    vehicle_damage::set_weapon_hit_damage_data_for_vehicle(weaponname, weaponhitsperattack, vehiclename);
  }

  if(isDefined(var_ffcfe5819a7a67f1)) {
    vehicle_damage::set_vehicle_hit_damage_data_for_weapon(vehiclename, var_ffcfe5819a7a67f1, weaponname);
  }
}