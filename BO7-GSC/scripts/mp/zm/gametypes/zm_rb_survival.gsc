/******************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\gametypes\zm_rb_survival.gsc
******************************************************/

#using scripts\mp\zm\systems\zm_save.gsc;
#using scripts\mp\zm\zm.gsc;
#using scripts\mp\zm\spawners\zone_spawner.gsc;
#using scripts\mp\zm\zm_player.gsc;
#using scripts\mp\zm\globallogic.gsc;
#using scripts\mp\zm\zm_player_damage.gsc;
#using script_353e34c229ca1589;
#using scripts\mp\agents\agent_utils.gsc;
#using script_44cd18225e55c2ac;
#using script_49e4a4c208f44b76;
#using scripts\mp\perk_machines.gsc;
#using scripts\mp\magicbox.gsc;
#using scripts\mp\pack_a_punch.gsc;
#using scripts\mp\zm\systems\zm_music.gsc;
#using scripts\mp\zm\systems\zm_round_logic.gsc;
#using scripts\mp\zm\spawners\agent_spawner.gsc;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using scripts\mp\wallbuy.gsc;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle;
#using scripts\mp\calloutmarkerping;
#using scripts\mp\gametypes\common;
#using scripts\mp\outofbounds;
#using scripts\mp\spawnlogic;

#namespace zm_rb_survival;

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
  level callback::add(#"player_connect", &function_89f0f12105109e23);
  level.poiname = function_64c3a9143299dacb();
  utility::registersharedfunc(#"hash_efe8522d8b2513b7", #"hash_b06a933c350e9601", &function_64c3a9143299dacb);
  utility::registersharedfunc(#"rampage_inducer", #"hash_491936336da9a017", &function_efe252a369afd612);

  if(!isDefined(level.var_6efaf96150acaafa)) {
    level.var_6efaf96150acaafa = 1;
  }

  if(!isDefined(level.var_5ab0498cf1ac995e)) {
    level.var_5ab0498cf1ac995e = 1;
  }

  level thread function_bd1a465e18e6ca15();
}

function initializematchrules() {
  game_utility_mp::setcommonrulesfrommatchrulesdata();
}

function function_27459deefbb3631d() {
  setnojipscore(0);
  setnojiptime(0);
}

function void() {}

function function_89f0f12105109e23(params) {
  level endon(#"game_ended");
  self endon(#"disconnect");
  outofbounds::enableoobimmunity(self);
  val::set("survival_spawn", "ignore_playable_area_check", 1);
  self waittill(#"spawned");

  if(zm_save::function_1dda3554974a999e()) {
    return;
  }

  level utility::flag_wait("scriptables_ready");
  zone_name = level.poiname;
  var_f121848267539693 = function_b9655117246af792(self);
  assert(isDefined(var_f121848267539693), "<dev string:x24>" + zone_name);

  if(!isDefined(var_f121848267539693)) {
    var_f121848267539693 = zone_manager::function_aeaa8dd788ed9b16(undefined, undefined, undefined, [zone_name]);
  }

  if(isDefined(var_f121848267539693)) {
    self setadditionalstreamposuntilcleared(var_f121848267539693.origin, 3);
    level utility::flag_wait("survival_map_zone_setup_finished");
    self dontinterpolate();

    while(self.sessionstate == "spectator") {
      waitframe();
    }

    self setOrigin(var_f121848267539693.origin);
    self setplayerangles(var_f121848267539693.angles);
  }

  level utility::flag_wait("begin_round_logic");

  if(isDefined(var_f121848267539693.origin)) {
    self clearadditionalstreampos();
  }

  outofbounds::disableoobimmunity(self);
  val::reset("survival_spawn", "ignore_playable_area_check");
}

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
  [[level.var_309f8f867be84cac]](dmg_struct.einflictor, dmg_struct.eattacker, dmg_struct.idamage, dmg_struct.idflags, dmg_struct.smeansofdeath, dmg_struct.fdistance, dmg_struct.objweapon, dmg_struct.vpoint, dmg_struct.vdir, dmg_struct.shitloc, dmg_struct.timeoffset, dmg_struct.modelindex, dmg_struct.partname, dmg_struct.var_2300d396e46c0fe7, dmg_struct.var_cdd29ad5d1362c2);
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
      level utility::flag_wait("survival_map_zone_setup_finished");
      zone_name = zm_save::function_48cbcfc0db28840d();

      if(isDefined(zone_name)) {
        spawn_point = namespace_af5a2e4a7277c1d::function_c107082b3aabba7d(zone_name);

        if(isDefined(spawn_point)) {
          return spawn_point;
        }
      }
    }

    if(!utility::flag("begin_round_logic")) {
      spawnpoints = function_1742a508480a0134();

      if(!isDefined(spawnpoints) || spawnpoints.size < 4) {
        spawnpoints = utility::getStructArray("initial_spawn_points", "targetname");
      }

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

function function_bd1a465e18e6ca15() {
  if(!isDefined(level.var_3df01ce9403c6868)) {
    level.var_3df01ce9403c6868 = spawnStruct();
  }

  var_8356fac0d335ea17 = getscriptbundlenames("zmsurvivalsettings");

  if(var_8356fac0d335ea17.size == 0) {
    assertmsg("<dev string:x4c>" + level.mapname);
    return;
  }

  var_5f49b6035f1a566b = getscriptbundle(var_8356fac0d335ea17[0]);
  level.var_3df01ce9403c6868 function_6c941889993a9c8(var_5f49b6035f1a566b);
  level utility::registersharedfunc(#"hash_c322c0fabceb2f63", #"hash_8b339850716b466f", &function_bdab09e1f3f1448d);
  level.var_89fd4e9ed5a695af = &function_bd2b56a286aa4b63;
  out_of_bounds_time = 5;

  setDvar(@ "scr_outofboundstime", out_of_bounds_time);

  level.outofboundstime = out_of_bounds_time;

  if(level.poiname == "null") {
    if(isofflinetoolrun()) {
      return;
    }

    assertmsg("<dev string:x90>" + level.mapname + "<dev string:xdd>");
    return;
  }

  level.var_3df01ce9403c6868.var_e4e84f6eeb50ec46 = level.poiname;
  level.var_fb0a5dab5ac2975f = 8;
  level thread function_f4643c06ba611029();
  function_341231d7e81175c6();
  function_1d180341eadd660();
  level utility::flag_wait("scriptables_ready");

  foreach(flag in level.var_3df01ce9403c6868.var_17b8a8c092b3c9fa) {
    if(!utility::flag(flag)) {
      level utility::flag_set(flag);
    }
  }

  if(isDefined(level.var_3df01ce9403c6868.var_8017a55ec0f64d22[level.poiname]) && isDefined(level.var_3df01ce9403c6868.var_8017a55ec0f64d22[level.poiname].var_756e8dcc2cfa67b4)) {
    foreach(info in level.var_3df01ce9403c6868.var_8017a55ec0f64d22[level.poiname].var_756e8dcc2cfa67b4) {
      if(!utility::flag(info.var_1395ff2ff4783844)) {
        level utility::flag_set(info.var_1395ff2ff4783844);
      }
    }
  }

  if(utility::issharedfuncdefined(#"zm_rb_survival", #"hash_f3e9e6a0409b1c3e")) {
    level utility::callsharedfunc(#"zm_rb_survival", #"hash_f3e9e6a0409b1c3e");
  }

  if(isDefined(level.var_3df01ce9403c6868.var_8017a55ec0f64d22[level.poiname]) && isDefined(level.var_3df01ce9403c6868.var_8017a55ec0f64d22[level.poiname].var_1cec74c00ff1430d)) {
    activateworldevent(level.var_3df01ce9403c6868.var_8017a55ec0f64d22[level.poiname].var_1cec74c00ff1430d);
  }

  function_5a62bcbbab318ca4();
  level thread function_fafbd0e8de041a08();
  level thread function_e3072fc2ae641bda();
  level thread function_3a6c72a559f7f270();
  level thread function_1a25031c5c7de053();
  level thread function_6519b57dde82adae();
  function_382d73e05b2194a4();
}

function private function_382d73e05b2194a4() {
  if(isDefined(level.var_3df01ce9403c6868.var_8017a55ec0f64d22[level.poiname].var_51edbb5a3e8bb89)) {
    var_3fad51515248400f = level.var_3df01ce9403c6868.var_8017a55ec0f64d22[level.poiname].var_51edbb5a3e8bb89;
  } else {
    var_3fad51515248400f = "intermission_camera_" + level.poiname;
  }

  level.var_e35ab30242703f86 = utility::getStructArray(var_3fad51515248400f, "targetname");
}

function function_6c941889993a9c8(var_5f49b6035f1a566b) {
  self.var_17b8a8c092b3c9fa = [];

  foreach(info in var_5f49b6035f1a566b.var_17b8a8c092b3c9fa) {
    self.var_17b8a8c092b3c9fa[self.var_17b8a8c092b3c9fa.size] = info.var_1395ff2ff4783844;
  }

  self.var_13f0e2a6fe9e1680 = var_5f49b6035f1a566b.var_f89ab59f4dbc2c42;

  if(isDefined(var_5f49b6035f1a566b.var_64fe6f9606f42fd4)) {
    self.var_64fe6f9606f42fd4 = var_5f49b6035f1a566b.var_64fe6f9606f42fd4;
  }

  if(isDefined(var_5f49b6035f1a566b.var_6dd76a5d852d130)) {
    self.var_8006c6de165b167a = [];

    foreach(info in var_5f49b6035f1a566b.var_6dd76a5d852d130) {
      self.var_8006c6de165b167a[info.var_7dcba599822b0037] = info.var_8735789486b96c91;
    }
  }

  foreach(info in var_5f49b6035f1a566b.var_47377ab0cfa0e815) {
    self.var_8017a55ec0f64d22[info.poiname] = info;
  }
}

function function_3a6c72a559f7f270() {
  level utility::flag_wait("begin_round_logic");
  mapinfo = getactivemapinfobundle();
  var_89bbabeea696160 = undefined;

  if(isDefined(mapinfo.var_ca80f058eecbf8f0) && mapinfo.var_ca80f058eecbf8f0 != % "") {
    var_89bbabeea696160 = getscriptbundle(mapinfo.var_ca80f058eecbf8f0);
  }

  if(isDefined(var_89bbabeea696160.questitems)) {
    foreach(questitem in var_89bbabeea696160.questitems) {
      if(!isDefined(questitem.questitem)) {
        continue;
      }

      quest = getscriptbundle(questitem.questitem);

      foreach(player in level.players) {
        zm_quest::function_98432f89334662d5(quest.ref, 0, player);
      }

      zm_quest::function_44fe3dcaa8005357();
    }
  }
}

function function_64c3a9143299dacb() {
  dvar_hash = hashcat(@ "scr_", level.mapname, "_survival_poi");
  return getDvar(dvar_hash, "null");
}

function function_5a5fb9bdfa292b02(name) {
  if(!game_utility::function_21211f3255f8ea58()) {
    return false;
  }

  map_name = level.mapname ?? level.mapinfobundle.mapname;
  return getDvar(hashcat(@ "scr_", map_name, "_survival_poi")) == name;
}

function function_f4643c06ba611029() {
  level endon(#"game_ended");
  level utility::flag_wait("scriptables_ready");
  level utility::flag_wait("zone_setup_finished");

  if(zm_save::function_1dda3554974a999e()) {
    level utility::flag_wait("zm_save_level_restore_complete");
  }

  all_zones = zone_manager::function_3a8bdac72d732eda();

  foreach(zone in all_zones) {
    zone_struct = zone_manager::function_14488b22d0abde53(zone.script_zone_name);

    if(zone_struct.is_enabled) {
      continue;
    }

    zone_manager::function_b59ce32b3b1a7b17(zone.script_zone_name, 0);
  }

  if(level.var_3df01ce9403c6868.var_13f0e2a6fe9e1680 != "") {
    if(isDefined(level.zone_manager.var_5ce564f2ea13b447[level.var_3df01ce9403c6868.var_13f0e2a6fe9e1680])) {
      foreach(zone_name, dis in level.zone_manager.var_5ce564f2ea13b447[level.var_3df01ce9403c6868.var_13f0e2a6fe9e1680]) {
        if(dis != 99999) {
          zone_manager::function_b59ce32b3b1a7b17(zone_name, 0);
        }
      }
    }
  }

  if(isDefined(level.var_3df01ce9403c6868.var_8017a55ec0f64d22[level.poiname]) && isDefined(level.var_3df01ce9403c6868.var_8017a55ec0f64d22[level.poiname].var_ddac443620d59614)) {
    if(level.var_3df01ce9403c6868.var_8017a55ec0f64d22[level.poiname].var_ddac443620d59614.size == 0) {
      assertmsg("<dev string:x108>");
      return;
    }

    foreach(zone_info in level.var_3df01ce9403c6868.var_8017a55ec0f64d22[level.poiname].var_ddac443620d59614) {
      if(isDefined(all_zones[zone_info.var_a7f03c100acaf3ac])) {
        zone_manager::function_b59ce32b3b1a7b17(zone_info.var_a7f03c100acaf3ac, 1);
      }
    }
  }

  if(isDefined(level.var_3df01ce9403c6868.var_8017a55ec0f64d22[level.poiname]) && isDefined(level.var_3df01ce9403c6868.var_8017a55ec0f64d22[level.poiname].var_54f08a00e162bbf8)) {
    foreach(zone_info in level.var_3df01ce9403c6868.var_8017a55ec0f64d22[level.poiname].var_54f08a00e162bbf8) {
      if(isDefined(all_zones[zone_info.var_a7f03c100acaf3ac])) {
        zone_manager::function_b59ce32b3b1a7b17(zone_info.var_a7f03c100acaf3ac, 0);
      }
    }
  }

  if(isDefined(level.var_3df01ce9403c6868.var_8017a55ec0f64d22[level.poiname]) && isDefined(level.var_3df01ce9403c6868.var_8017a55ec0f64d22[level.poiname].var_a5d67952733ff54d)) {
    if(!isDefined(level.var_239f27811d6175db)) {
      level.var_239f27811d6175db = [];
    }

    foreach(zone_info in level.var_3df01ce9403c6868.var_8017a55ec0f64d22[level.poiname].var_a5d67952733ff54d) {
      level.var_239f27811d6175db[level.var_239f27811d6175db.size] = zone_info.var_a7f03c100acaf3ac;
    }
  }

  if(isDefined(level.var_3df01ce9403c6868.var_8017a55ec0f64d22[level.poiname].var_33e5d1229cccfc7d)) {
    var_6e08e0ccf60d6cd6 = getEntArray("OutOfBounds", #targetname);
    var_19a180ffde6ecc57 = [];

    foreach(trig in var_6e08e0ccf60d6cd6) {
      if(trig.script_noteworthy == level.var_3df01ce9403c6868.var_8017a55ec0f64d22[level.poiname].var_33e5d1229cccfc7d) {
        var_19a180ffde6ecc57[var_19a180ffde6ecc57.size] = trig;
      }
    }

    if(var_19a180ffde6ecc57.size != 0) {
      level.outofboundstriggers = var_19a180ffde6ecc57;
    }
  }

  level utility::flag_set("survival_map_zone_setup_finished");
}

function function_bdab09e1f3f1448d() {
  if(utility::issharedfuncdefined(#"hash_c322c0fabceb2f63", #"hash_f09f680a0b4acd00")) {
    level utility::callsharedfunc(#"hash_c322c0fabceb2f63", #"hash_f09f680a0b4acd00");
    return;
  }

  foreach(loc in level.var_31998b7ccf36d152) {
    if(!issubstr(loc.script_location, level.poiname)) {
      if(isDefined(level.var_d78277198d5eb19c)) {
        if(!arraycontains(level.var_d78277198d5eb19c, loc.script_location)) {
          level.var_31998b7ccf36d152 = arrayremove(level.var_31998b7ccf36d152, loc);
        }

        continue;
      }

      level.var_31998b7ccf36d152 = arrayremove(level.var_31998b7ccf36d152, loc);
    }
  }
}

function function_efe252a369afd612() {
  var_55914eb3735a0730 = level.var_3df01ce9403c6868.var_8017a55ec0f64d22[level.poiname].var_8eea21bd6e32ebf9;
  assert(isDefined(var_55914eb3735a0730), "<dev string:x13c>");
  return utility::getStruct(var_55914eb3735a0730, "targetname");
}

function private function_69be4248a50763fd() {
  level utility::registersharedfunc(#"perk_machine", #"hash_dce0d2ce4dd5c816", &function_1c4f8af963bf5bdb);
  var_b675b6e84d394436 = level.var_3df01ce9403c6868.var_8017a55ec0f64d22[level.poiname].var_d789793d84b318a;
  var_ba381686a4deee63 = utility::getStructArray(var_b675b6e84d394436, "target");
  assert(var_ba381686a4deee63.size != 0, "<dev string:x171>");
  instance = spawnStruct();
  instance.survival_spawn = 1;
  instance.script_currency = #"essence";

  foreach(struct in var_ba381686a4deee63) {
    struct namespace_34fc1661493f2405::function_e3d3bfcc06c89350(instance);
  }
}

function private function_1c4f8af963bf5bdb(instance) {
  return true;
}

function function_5a62bcbbab318ca4() {
  var_c4192bd6da027b59 = level.var_3df01ce9403c6868.var_8017a55ec0f64d22[level.poiname].var_db4885da79b211a8;

  if(!isDefined(var_c4192bd6da027b59)) {
    return;
  }

  var_ef5c80f53fe457fc = utility::getStruct(var_c4192bd6da027b59, "targetname");

  if(!isDefined(var_ef5c80f53fe457fc)) {
    return;
  }

  if(var_ef5c80f53fe457fc) {
    if(!isDefined(level.var_db52bcfd04d45a7a)) {
      level.var_db52bcfd04d45a7a = [];
    }

    level.var_db52bcfd04d45a7a[level.var_db52bcfd04d45a7a.size] = var_ef5c80f53fe457fc;
    var_ef5c80f53fe457fc thread pack_a_punch::function_168917014e423ee8();
  }
}

function private function_3007fc53b527bfff(zone_name) {
  var_d599255953c29193 = level.var_3df01ce9403c6868.var_8017a55ec0f64d22[zone_name].var_242ab5ac67fff01e;
  var_9da9b77c0c78ffbf = utility::getStruct(var_d599255953c29193, "targetname");
  var_759a4a0f92d9f29f = utility::getStructArray(var_9da9b77c0c78ffbf.target, "targetname");

  foreach(struct in var_759a4a0f92d9f29f) {
    level thread Wallbuy::function_c2a9b9b2e4b90c0a(struct);
  }
}

function function_1d180341eadd660() {
  if(!isDefined(level.var_3df01ce9403c6868.var_8017a55ec0f64d22[level.poiname].var_223714241f2c4c73)) {
    return;
  }

  level.var_edd2cdda7ab7ec0 = "zmroundspawning:" + level.var_3df01ce9403c6868.var_8017a55ec0f64d22[level.poiname].var_223714241f2c4c73;
  utility::flag_set("round_spawning_bundle_set");
}

function private function_fafbd0e8de041a08() {
  level endon(#"game_ended");
  poiinfo = level.var_3df01ce9403c6868.var_8017a55ec0f64d22[level.poiname];

  if(!isDefined(poiinfo)) {
    return;
  }

  level utility::flag_wait("magicbox_ready");
  var_af04ee2075dd5fac = [];

  foreach(var_93e4a0a8514ca47e, var_1bbb5557537e2c0c in level.var_e0e84452fe117b5f) {
    foreach(var_d850da0d5febbe7c in var_1bbb5557537e2c0c) {
      if(var_d850da0d5febbe7c.mdl_magicbox && !var_d850da0d5febbe7c.mdl_magicbox utility::ent_flag("minimap_floor_setup_complete")) {
        var_d850da0d5febbe7c.mdl_magicbox utility::ent_flag_wait("minimap_floor_setup_complete");
        waitframe();
      }

      if(var_d850da0d5febbe7c && var_d850da0d5febbe7c.script_noteworthy == poiinfo.var_326c1d770b75aa66) {
        var_af04ee2075dd5fac[var_af04ee2075dd5fac.size] = var_d850da0d5febbe7c;
      } else {
        level.var_e0e84452fe117b5f[var_93e4a0a8514ca47e] = arrayremove(level.var_e0e84452fe117b5f[var_93e4a0a8514ca47e], var_d850da0d5febbe7c);
        level.var_1bbb5557537e2c0c = arrayremove(level.var_1bbb5557537e2c0c, var_d850da0d5febbe7c);
      }

      if(var_d850da0d5febbe7c) {
        var_d850da0d5febbe7c magicbox::hide_magicbox(1, 0);
        var_d850da0d5febbe7c.var_f14b2b4820b635e7 = undefined;
      }
    }
  }

  var_96f48887fd16d201 = 0;

  if(isDefined(poiinfo.var_cf051c40806a3d88)) {
    foreach(magicbox in var_af04ee2075dd5fac) {
      zone = zone_manager::function_90e5c3e2272b0130(magicbox.mdl_magicbox.origin);

      if(zone.zone_name == poiinfo.var_cf051c40806a3d88) {
        magicbox magicbox::show_magicbox(1, 0);
        magicbox.var_f14b2b4820b635e7 = 1;
        var_96f48887fd16d201 = 1;
        break;
      }
    }
  } else {
    var_114dec047ab51c23 = utility::array_random(var_af04ee2075dd5fac);
    var_114dec047ab51c23 magicbox::show_magicbox(1, 0);
    var_114dec047ab51c23.var_f14b2b4820b635e7 = 1;
    var_96f48887fd16d201 = 1;
  }

  assert(var_96f48887fd16d201, "<dev string:x1a3>");

  if(var_af04ee2075dd5fac.size == 1) {
    level.var_5542fc8f8eafa0c0 = 1;
  }
}

function function_7152b12548dab9fe() {
  var_88f0826b5783d9f = utility::getStruct("anywhere_but_here_spawn_set_" + level.poiname, "script_noteworthy");
  var_64ac6290776ff0ee = function_628bac9faa9d1e86(utility::getStructArray(var_88f0826b5783d9f.target, "targetname"), self.origin, 1);
  var_374f96df2dbe481f = utility::array_slice(var_64ac6290776ff0ee, 0, 4);
  var_1856941596743851 = arrayrandomize(var_374f96df2dbe481f);
  return var_1856941596743851[0];
}

function function_bd2b56a286aa4b63(player) {
  var_205c3814cb6c7f62 = level.var_3df01ce9403c6868.var_8017a55ec0f64d22[level.poiname].var_2de8c99103d83ad0;
  assert(isDefined(var_205c3814cb6c7f62), "<dev string:x225>" + level.poiname);
  var_17034abb87e89459 = utility::getStruct(var_205c3814cb6c7f62, "targetname");
  var_a04d4ac93cd4cea0 = utility::getStructArray(var_17034abb87e89459.target, "targetname");
  return var_a04d4ac93cd4cea0[player getentitynumber()];
}

function function_b9655117246af792(player) {
  var_205c3814cb6c7f62 = level.var_3df01ce9403c6868.var_8017a55ec0f64d22[level.poiname].var_dd74fdd3de3644d3;
  assert(isDefined(var_205c3814cb6c7f62), "<dev string:x278>" + level.poiname);
  var_17034abb87e89459 = utility::getStruct(var_205c3814cb6c7f62, "targetname");
  var_a04d4ac93cd4cea0 = utility::getStructArray(var_17034abb87e89459.target, "targetname");
  return var_a04d4ac93cd4cea0[player getentitynumber()];
}

function function_1742a508480a0134() {
  if(isDefined(level.var_3df01ce9403c6868.var_8017a55ec0f64d22[level.poiname].var_dd74fdd3de3644d3)) {
    var_205c3814cb6c7f62 = level.var_3df01ce9403c6868.var_8017a55ec0f64d22[level.poiname].var_dd74fdd3de3644d3;
  } else {
    var_205c3814cb6c7f62 = "survival_spawn_set_" + level.poiname;
  }

  assert(isDefined(var_205c3814cb6c7f62), "<dev string:x278>" + level.poiname);
  var_17034abb87e89459 = utility::getStruct(var_205c3814cb6c7f62, "targetname");
  var_a04d4ac93cd4cea0 = utility::getStructArray(var_17034abb87e89459.target, "targetname");

  foreach(i, spawn_point in var_a04d4ac93cd4cea0) {
    spawn_point.index = i;
    spawn_point.bucket = 0;
  }

  return var_a04d4ac93cd4cea0;
}

function function_e3072fc2ae641bda() {
  level utility::flag_wait("begin_round_logic");

  if(!isDefined(level.a_s_doorbuys)) {
    return;
  }

  if(isDefined(level.var_3df01ce9403c6868.var_64fe6f9606f42fd4)) {
    foreach(doorbuy in level.a_s_doorbuys) {
      doorbuy.script_cost = 2000;
    }
  }

  if(isDefined(level.var_3df01ce9403c6868.var_8006c6de165b167a)) {
    foreach(doorbuy in level.a_s_doorbuys) {
      if(isDefined(level.var_3df01ce9403c6868.var_8006c6de165b167a[doorbuy.script_flag_set])) {
        doorbuy.script_cost = level.var_3df01ce9403c6868.var_8006c6de165b167a[doorbuy.script_flag_set];
      }
    }
  }
}

function function_6519b57dde82adae() {
  level endon(#"game_ended");
  level utility::flag_wait("doorbuy_init_complete");

  if(!isDefined(level.var_3df01ce9403c6868.var_8017a55ec0f64d22[level.poiname].var_b764b2c394f88a64)) {
    return;
  }

  foreach(data in level.var_3df01ce9403c6868.var_8017a55ec0f64d22[level.poiname].var_b764b2c394f88a64) {
    foreach(doorbuy in level.a_s_doorbuys) {
      if(doorbuy.script_flag_set == data.var_1395ff2ff4783844) {
        if(isDefined(doorbuy.interact)) {
          doorbuy.interact.var_a0d364b16ee53ab6 = &"";
          doorbuy.interact.var_df00f5fbf4a6d195 = 1;

          if(isDefined(doorbuy.interact.doors)) {
            foreach(var_de4fa76953b002e5 in doorbuy.interact.doors) {
              if(isDefined(var_de4fa76953b002e5.var_954ab25ca7274839)) {
                var_de4fa76953b002e5.var_954ab25ca7274839 calloutmarkerping::function_608710c894185549();
                var_de4fa76953b002e5.var_954ab25ca7274839 freescriptable();
              }
            }
          }
        }
      }
    }
  }
}

function function_341231d7e81175c6() {
  info = level.var_3df01ce9403c6868.var_8017a55ec0f64d22[level.poiname].var_a44c2313670196a;

  if(!isDefined(info) || info.size == 0) {
    return;
  }

  var_cd58c1e27e4e2fcf = [];

  foreach(dest in info) {
    var_cd58c1e27e4e2fcf[var_cd58c1e27e4e2fcf.size] = dest.var_a7f03c100acaf3ac;
  }

  zm_quest::function_fe2a9a31ab8fbcab(var_cd58c1e27e4e2fcf);
}

function private function_1a25031c5c7de053() {
  level utility::flag_wait("begin_round_logic");
  var_1baa6e7b53a2d797 = getdvarfloat(@ "hash_139e934315e6cf5e", 0);

  if(var_1baa6e7b53a2d797 <= 0) {
    return;
  }

  var_17034abb87e89459 = utility::getStruct("survival_spawn_set_" + level.poiname, "script_noteworthy");
  var_d9b339d4129570ad = utility::getStructArray(var_17034abb87e89459.target, "targetname")[0].origin;

  while(true) {
    foreach(player in level.players) {
      if(isalive(player)) {
        player_dist = distance(player.origin, var_d9b339d4129570ad);

        if(player_dist > var_1baa6e7b53a2d797) {
          player playlocalsound(#"hash_b665c93b730ef1fd");
          thread namespace_2c0a06b7d96890b6::endgame("none", game["end_reason"]["mp_faction_eliminated"]);
          return;
        }
      }

      waitframe();
    }

    waitframe();
  }
}