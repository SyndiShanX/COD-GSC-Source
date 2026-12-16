/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_293ee32112d20771.gsc
**********************************************/

#using script_26449e17ccb5e71b;
#using script_27f04264fa1bb0cd;
#using script_31ee2a173f3499b7;
#using script_404639602411b94b;
#using script_407972ed40797fe5;
#using script_5151aa1c43d055dc;
#using script_678806a161fee2b3;
#using script_764cab28b23ab290;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle;
#using scripts\common\vehicle_occupancy;
#using scripts\common\vehicle_tracking;

#namespace namespace_a0f5e29744a1f79c;

function private autoexec __init__system__() {
  system::register(#"hash_421e6e0140cdc8bd", #"hash_9d3ff2c6636edcdc", undefined, &init);
}

function init() {
  namespace_bf36a39c10a995db::function_5844a9c240f7dc8d(#"tank", #"use", &function_cd78246714748369);
  namespace_bf36a39c10a995db::function_5844a9c240f7dc8d(#"tank", #"hash_7e229a719d57bfe1", &function_c2243f35e77648b2);
  namespace_bf36a39c10a995db::function_5844a9c240f7dc8d(#"tank", #"hash_1f119304435ec399", &function_f0017c9827c6c80e);
  namespace_bf36a39c10a995db::function_5844a9c240f7dc8d(#"tank", #"canspawn", &function_2e2835fa3b5c2a9e);
  namespace_c6844df2197438db::function_4ac735395b173fe("tank_item_pickup_activated_OS", "evt_ztron_pickup_hind_consumed");
  utility::registersharedfunc(%"hash_17e7c0ed24911a3f", #"exitstart", &function_41c6121a2865563a);
}

function function_f0017c9827c6c80e(item, params) {
  if(!params.var_2f70725e88f5ad77) {
    level.ztron.var_6f73e640811b9d47 = gettime();
    level.ztron.var_562e7a4129b9daae = "tank";
  }
}

function function_2e2835fa3b5c2a9e(params) {
  if(isDefined(level.ztron.var_6f73e640811b9d47)) {
    if(params.var_2f70725e88f5ad77) {
      return true;
    }

    time = gettime();
    return (time - level.ztron.var_6f73e640811b9d47 > 300000);
  }

  return true;
}

function private function_c2243f35e77648b2(params) {
  return !isDefined(self.ztron.vehicle) && !isDefined(self.ztron.var_3a0e59b5edb3607a) && !self.inlaststand && !self getcamerathirdperson() && !level utility::flag("ztron_cutscene");
}

function private function_41c6121a2865563a(vehicle, seatid, newseatid, player, data, specialexit) {
  navpoint = player namespace_52aba2f352ef9408::function_4693a81423b56106(vehicle.origin);

  if(isDefined(navpoint)) {
    data.exitposition = navpoint;
  }
}

function private function_cd78246714748369(params) {
  level endon(#"ztron_game_is_over");
  owner = params.player;
  owner endon(#"disconnect");

  if(!isDefined(owner) || isDefined(owner.ztron.vehicle) || owner.ztron.var_3a0e59b5edb3607a) {
    return;
  }

  if(!isDefined(owner.ztron)) {
    owner.ztron = spawnStruct();
  }

  tank = owner function_cf1fb46c44255526();

  if(!isDefined(tank)) {
    return;
  }

  namespace_c6844df2197438db::function_877f67a87f79e14d("tank_item_pickup_activated_OS", tank.origin);
  owner.ztron.vehicle = tank;
  tank thread namespace_52aba2f352ef9408::function_1544885c712921f8(owner);
  owner.ztron.var_3a0e59b5edb3607a = 1;
  owner namespace_5dacfe5e65973b06::function_cfec1a67cabe8e3e(1);
  itemdata = namespace_bf36a39c10a995db::function_998f2b10462afbf4(params.bundle);
  duration = itemdata.duration ?? 30;

  if(owner.ztron.var_2588c7465d7536b2 & 2097152) {
    duration *= 1.25;
  }

  duration = owner namespace_5dacfe5e65973b06::function_10777122eee28fa8(duration);
  owner thread function_10619887557aac4(duration);
  owner thread function_d992576e66dfa6b2();
  owner thread function_cb3e44adb9d27ad();
  owner thread function_7053b5646f27bd1();
  owner namespace_a9612201fa22447e::function_787d89891b886acf("VEH_EXIT_HINT");
}

function private function_7053b5646f27bd1() {
  self endon(#"disconnect");
  self endon(#"tank_destroyed");
  level endon(#"ztron_game_is_over");
  tank = self.ztron.vehicle;

  while(true) {
    var_76f2993cdc2d1b61 = tank getturretworldangles();
    turretforward = anglesToForward((0, var_76f2993cdc2d1b61[1], 0));
    besttarget = undefined;
    var_2b61811e5dee492 = namespace_50e888b3bf11cfc3::function_4963ef31446ec8d9(self.ztron.var_a46fa357ac82e4a);

    if(var_2b61811e5dee492) {
      var_7fdb3d6b269c1829 = getentitiesinradiusfrompartitiongrid(self.origin, 1000, level.var_64b7737168df26be, [self]);
      currentdistance = 0;

      foreach(ent in var_7fdb3d6b269c1829) {
        var_ae44a84aa084971e = ent.origin - tank.origin;
        var_c527272f7a17e566 = vectordot(turretforward, vectorNormalize((var_ae44a84aa084971e[0], var_ae44a84aa084971e[1], 0)));

        if(var_c527272f7a17e566 > cos(10)) {
          var_e1cf3347562db68 = distancesquared(ent.origin, tank.origin);

          if(!isDefined(besttarget) || var_e1cf3347562db68 < currentdistance) {
            besttarget = ent;
            currentdistance = var_e1cf3347562db68;
          }
        }
      }
    }

    if(besttarget) {
      var_c453e4e801d0deb2 = function_decb653c5689e4ca(besttarget.model);
      tank setturrettargetEnt(besttarget, (0, 0, var_c453e4e801d0deb2[2]), 1);
    } else {
      tank clearturrettarget(1);
    }

    wait 0.5;
  }
}

function private function_cf1fb46c44255526() {
  vehiclespawndata = spawnStruct();
  vehiclespawndata.origin = self.origin + (0, 0, 50);
  vehiclespawndata.angles = self.angles;
  vehiclespawndata.script_modelname = "xcomp_veh_sat_mini_tank_fmbt_" + self.ztron.color;
  faildata = spawnStruct();
  tank = vehicle::spawn("veh_ztron_mil_ru_tank_t72", vehiclespawndata, faildata);

  if(!isDefined(tank)) {
    namespace_9b1aa3bb57fcf203::debugmsg(" ztron spawnZtronTank failed for player:" + self.name + " reason:" + faildata.fail, 1);
    return;
  }

  tank.team = self.team;
  tank.owner = self;
  tank.var_9ba75406da00630d = 1;
  tank.var_849fcb3eb42036fa = 1;
  tank.var_f4cb64a84a917d5b = 1;
  tank.var_835720ad72ea8a37 = 0;
  tank.var_826c7bc2c0346845 = 1;
  tank.godmode = 1;
  tank.dontspawnhusk = 1;
  level thread vehicle_occupancy::enter(tank, "driver", self, undefined, 1);
  namespace_c67400d02dd6cfd9::function_37facbabb748eff2();
  tank makeunusable();
  tank.maxhealth = 9999999;
  tank.health = 9999999;
  tank thread function_d300b0e42af3d9a();
  tank thread function_e4ef9640aaf94593();
  return tank;
}

function private function_d300b0e42af3d9a() {
  self.owner endon(#"disconnect");
  self.owner endon(#"tank_destroyed");
  level endon(#"ztron_game_is_over");
  utility::waittill_any("explode");
  self.owner function_dc4fd08c5fff7f5a(1, 0);
}

function private function_e4ef9640aaf94593() {
  self.owner endon(#"disconnect");
  self.owner endon(#"tank_destroyed");
  level endon(#"ztron_game_is_over");

  while(true) {
    self waittill(#"missile_fire", missile);

    if(isDefined(missile)) {
      missile.owner = self.owner;
    }
  }
}

function private function_10619887557aac4(time) {
  self endon(#"disconnect");
  self endon(#"tank_destroyed");
  level endon(#"ztron_game_is_over");

  while(!namespace_bf36a39c10a995db::function_4b0636e7b2fc461f()) {
    waitframe();
  }

  wait time;
  function_dc4fd08c5fff7f5a();
}

function private function_d992576e66dfa6b2() {
  self endon(#"disconnect");
  self endon(#"tank_destroyed");
  level endon(#"ztron_game_is_over");
  utility::waittill_any("ztron_player_dump_vehicle", "ztron_exit_taken", "ztron_teleporter_taken");
  function_dc4fd08c5fff7f5a();
}

function private function_cb3e44adb9d27ad() {
  self endon(#"disconnect");
  self endon(#"tank_destroyed");
  level endon(#"ztron_game_is_over");
  tank = self.ztron.vehicle;
  tank setturretscriptcontrolled(1, 1);

  while(true) {
    if(!tank function_7cc4e445cca9566f(0)) {
      tank requestfireweapon(1);
    }

    wait 0.05;
  }
}

function private function_dc4fd08c5fff7f5a(var_dabccb62ac932d6d = 1, var_ee9cff70f0561bbb = 1) {
  self endon(#"disconnect");
  namespace_5dacfe5e65973b06::function_cfec1a67cabe8e3e(0, 1);
  val::set("ztron_vehicle_block", "fire", 0);
  tank = self.ztron.vehicle;

  if(isDefined(tank)) {
    if(var_dabccb62ac932d6d) {
      vehicle_occupancy::exit(tank, "driver", self, undefined, 1);
    }

    if(var_ee9cff70f0561bbb) {
      vehicle_tracking::delete_vehicle(tank);
    }
  }

  self.ignoreme = 0;
  self.ztron.vehicle = undefined;
  self.ztron.var_fe6f1fc8ee223cf0 = undefined;
  self.ztron.var_538334d0040b7d5f = gettime();
  self.ztron.var_b228cef2930a663a = self.ztron.var_538334d0040b7d5f + 1000;
  namespace_c67400d02dd6cfd9::function_ca94aec68892d78f();
  thread namespace_5dacfe5e65973b06::function_985a085be4ea0ba4(1);
  thread namespace_c67400d02dd6cfd9::function_9886753b3100ebd0();
  self notify(#"tank_destroyed");
}