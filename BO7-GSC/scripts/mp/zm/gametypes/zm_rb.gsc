/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\gametypes\zm_rb.gsc
*********************************************/

#using scripts\mp\zm\systems\zm_save.gsc;
#using scripts\mp\zm\zm.gsc;
#using scripts\mp\zm\spawners\zone_spawner.gsc;
#using scripts\mp\zm\zm_player.gsc;
#using scripts\mp\zm\globallogic.gsc;
#using scripts\mp\zm\zm_player_damage.gsc;
#using script_353e34c229ca1589;
#using scripts\mp\agents\agent_utils.gsc;
#using scripts\mp\zm\systems\zm_music.gsc;
#using scripts\mp\zm\systems\zm_round_logic.gsc;
#using scripts\mp\zm\spawners\agent_spawner.gsc;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\mp\gametypes\common;
#using scripts\mp\spawnlogic;

#namespace zm_rb;

function main() {
  level.callbackstartgametype = &void;
  level.callbackplayeractive = &void;
  level.callbackplayerconnect = &void;
  level.callbackplayerdisconnect = &void;
  level.callbackplayerkilled = &void;
  level.callbackplayerlaststand = &void;
  level.callbackplayermigrated = &void;
  level.var_16eab40d8f2ae445 = &void;
  globallogic::init();
  globallogic::setupcallbacks();
  level.var_309f8f867be84cac = level.callbackplayerdamage;
  level.callbackplayerdamage = &callback_playerdamage;
  level.var_a77da733a6ccbb76 = "zm_base_magicbox_scaling";
  level.var_1de073b03eb3e525 = "zm_base_equipment_scaling";
  level.getspawnpoint = &function_ad695af0ad886d23;
  level.forceteamassignmentoverride = &zm::function_824ea4febe3f5318;
  zm::init();
  level thread zone_spawner::function_71659ad3b6a5684();
  level.var_b7013d9ccd1b171a = 1;
  level.initializematchrules = &initializematchrules;
  [[level.initializematchrules]]();
  level thread game_utility_mp::reinitializematchrulesonmigration();
  common::updatecommongametypedvars();
  function_27459deefbb3631d();
  var_3e6257afaa75758 = "zone";

  var_3e6257afaa75758 = getDvar(@ "hash_a5647468cd17c478", var_3e6257afaa75758);

  agent_spawner::function_da6c989ec2c8c5fa(var_3e6257afaa75758);
  level zm_round_logic::function_e6ec2200fb8a6c42();
  level namespace_3a4065374e79757b::function_cb50a31a14996e24();
  level callback::add("on_zombie_ai_spawned", &function_f6b1fbc13136a799);
  level callback::add(#"player_connect", &callback_playerconnect);

  if(!isDefined(level.var_6efaf96150acaafa)) {
    level.var_6efaf96150acaafa = 1;
  }

  if(!isDefined(level.var_5ab0498cf1ac995e)) {
    level.var_5ab0498cf1ac995e = 1;
  }
}

function initializematchrules() {
  game_utility_mp::setcommonrulesfrommatchrulesdata();
}

function function_27459deefbb3631d() {
  setnojipscore(0);
  setnojiptime(0);
}

function void() {}

function callback_playerconnect(params) {
  self waittill(#"begin");

  if(!isDefined(level.player)) {
    spawnpoints = getEntArray("mp_global_intermission", #classname);
    self spawn(spawnpoints[0].origin, spawnpoints[0].angles);
    self.maxhealth = 10000000;
    self.health = 10000000;
  }
}

function callback_playerdamage(einflictor, eattacker, idamage, idflags, smeansofdeath, fdistance, objweapon, vpoint, vdir, shitloc, timeoffset, modelindex, partname, var_2300d396e46c0fe7, var_cdd29ad5d1362c2, var_6e998899533df3cf, willknockdown, additionalparams) {
  if(function_155aa95b980a1663(einflictor, eattacker, smeansofdeath)) {
    return;
  }

  dmg_struct = spawnStruct();
  dmg_struct.einflictor = einflictor;
  dmg_struct.eattacker = eattacker;
  dmg_struct.idflags = idflags;
  dmg_struct.smeansofdeath = smeansofdeath;
  dmg_struct.fdistance = fdistance;
  dmg_struct.objweapon = objweapon;
  dmg_struct.vpoint = vpoint;
  dmg_struct.vdir = vdir;
  dmg_struct.shitloc = shitloc;
  dmg_struct.timeoffset = timeoffset;
  dmg_struct.modelindex = modelindex;
  dmg_struct.partname = partname;
  dmg_struct.var_2300d396e46c0fe7 = var_2300d396e46c0fe7;
  dmg_struct.var_cdd29ad5d1362c2 = var_cdd29ad5d1362c2;
  dmg_struct.idamage = idamage;
  dmg_struct.additionalparams = additionalparams;
  dmg_struct = namespace_1b9d7114ac9b32e3::function_8509d988e53f1c55(dmg_struct);
  [[level.var_309f8f867be84cac]](dmg_struct.einflictor, dmg_struct.eattacker, dmg_struct.idamage, dmg_struct.idflags, dmg_struct.smeansofdeath, dmg_struct.fdistance, dmg_struct.objweapon, dmg_struct.vpoint, dmg_struct.vdir, dmg_struct.shitloc, dmg_struct.timeoffset, dmg_struct.modelindex, dmg_struct.partname, dmg_struct.var_2300d396e46c0fe7, dmg_struct.var_cdd29ad5d1362c2, dmg_struct.var_6e998899533df3cf, dmg_struct.willknockdown, dmg_struct.additionalparams);
}

function private function_f6b1fbc13136a799(params) {
  agent_utils::function_e6724888010b2003();
}

function private function_155aa95b980a1663(einflictor, eattacker, smeansofdeath) {
  attackent = eattacker ?? einflictor;

  if(isDefined(attackent) && attackent vehicle::is_vehicle()) {
    if(attackent.occupants.size == 0 && !isDefined(attackent.driver) && !attackent.var_19a36b17776e8e85) {
      return true;
    } else if(attackent vehicle_isphysveh() && !attackent vehphys_isgroundvehicle()) {
      if(smeansofdeath == "MOD_CRUSH" || smeansofdeath == "MOD_IMPACT") {
        return true;
      }
    }
  }

  return false;
}

function private function_ad695af0ad886d23() {
  if(!self.hasspawned) {
    if(zm_save::function_fcccc3d2a616b1c7()) {
      zone_name = zm_save::function_48cbcfc0db28840d();

      if(isDefined(zone_name)) {
        spawn_point = namespace_af5a2e4a7277c1d::function_c107082b3aabba7d(zone_name);

        if(isDefined(spawn_point)) {
          return spawn_point;
        }
      }
    }

    if(!utility::flag("begin_round_logic")) {
      spawnpoints = utility::getStructArray("initial_spawn_points", "targetname");

      if(spawnpoints.size < 4) {
        if(level.var_8fb8bca729cc4b96) {
          spawn_point = namespace_af5a2e4a7277c1d::function_c107082b3aabba7d(level.var_8fb8bca729cc4b96);

          if(spawn_point) {
            return spawn_point;
          }
        }

        return spawnlogic::function_3f9d5fcfb93d4190(self);
      }

      foreach(spawn_point in spawnpoints) {
        if(isDefined(spawn_point.script_int)) {
          var_6787895101874fb4 = self getentitynumber();

          if(var_6787895101874fb4 == spawn_point.script_int) {
            spawn_point.index = var_6787895101874fb4;
            return spawn_point;
          }
        }
      }

      return spawnpoints[self getentitynumber()];
    }

    return spawnlogic::function_3f9d5fcfb93d4190(self);
  }

  spawn_point = namespace_af5a2e4a7277c1d::function_4edc86bda6052f6e();

  if(!isDefined(spawn_point)) {
    var_8c4fe62d01999d1e = zone_manager::function_90e5c3e2272b0130(self.origin);
    spawn_point = namespace_af5a2e4a7277c1d::function_c107082b3aabba7d(var_8c4fe62d01999d1e.zone_name);
  }

  if(!isDefined(spawn_point)) {
    spawn_point = namespace_af5a2e4a7277c1d::function_c107082b3aabba7d(self.var_e596d52df0e4ad4.zone_struct.zone_name);
  }

  if(!isDefined(spawn_point)) {
    spawn_point = spawnlogic::function_3f9d5fcfb93d4190(self);
  }

  return spawn_point;
}