/*****************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\vehicle_ai.gsc
*****************************************/

#using script_16ea1b94f0f381b3;
#using scripts\asm\asm_bb;
#using scripts\common\ai;
#using scripts\common\callbacks;
#using scripts\common\math;
#using scripts\common\notetrack;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\common\vehicle_aianim;
#using scripts\common\vehicle_code;
#using scripts\common\vehicle_damage;
#using scripts\common\vehicle_interact;
#using scripts\common\vehicle_occupancy;
#using scripts\common\vehicle_spawn;
#using scripts\vehicle\vehicle_common;

#namespace vehicle_ai;

function init() {
  if(!isDefined(level.var_8df7c17ba952d077)) {
    level.var_8df7c17ba952d077 = [];
  }

  setdevdvarifuninitialized(@ "hash_2a67f2406b1d6460", 0);
}

function function_76f7ea069893edd2(data) {
  if(utility::ent_flag("ai_initted")) {
    return;
  }

  utility::ent_flag_init("unloaded");
  utility::ent_flag_init("loaded");
  utility::ent_flag_init("landed");
  self.riders = [];
  self.lwriders = [];
  self.unloadque = [];
  self.unload_group = "default";
  self.fastroperig = [];

  if(isDefined(data)) {
    isheli = vehicle::ishelicopter();
    ref = self.vehiclename;
    self.vehicleanimalias = data.ai.vehicleanimalias;
    self.classname_mp = ref;
    self.deathfunc = &vehicle::death;
    self.script_badplace = !isheli;
    self.unload_land_offset = data.ai.unload_land_offset;
    self.unload_hover_offset = data.ai.unload_hover_offset;
    self.vehiclesetuprope = data.ai.vehiclesetuprope;
    vehicle_spawn::prevent_respawn();

    if(isheli) {
      self vehicle_setspeed(60, 20, 10);
      vehicle_occupancy::function_474d87fe62493d22();
    }
  }

  thread vehicle_aianim::handle_attached_guys();
  utility::ent_flag_set("ai_initted");
}

function function_c439ae025b2bf434() {
  self addcomponent("p2p");
}

function function_fb0af73dcefe123() {
  self removecomponent("p2p");
}

function try_horn(final_dest) {
  if(!isDefined(self.var_1311060992aff23) || self.var_1311060992aff23 < 5) {
    if(distancesquared(self.origin, final_dest) < squared(750)) {
      if(!isDefined(self.var_f969432374ae8c0b)) {
        self.var_f969432374ae8c0b = 0;
        self.var_1311060992aff23 = 0;
      }

      if(gettime() > self.var_f969432374ae8c0b) {
        if(soundexists("veh_horn_mid_random")) {
          self playsoundonmovingent("veh_horn_mid_random");
        }

        self.var_1311060992aff23++;
        self.var_f969432374ae8c0b = gettime() + randomintrange(200, 1000);
      }
    }
  }
}

function has_anim_intro() {
  ref = vehicle::get_ref();

  if(vehicle::has_data(ref)) {
    data = vehicle::get_data(ref);
    return (isDefined(data.ai) && data.ai.animintro);
  }

  return false;
}

function function_1f72bceb8e93b361() {
  if(!has_anim_intro()) {
    return;
  }

  foreach(seat in vehicle::get_data(vehicle::get_ref()).aiseats) {
    var_7237854e3be197ca = seat.vehicle_getoutanim;

    if(isDefined(var_7237854e3be197ca)) {
      return var_7237854e3be197ca;
    }
  }
}

function function_e88eb42ddd02765b() {
  if(!has_anim_intro()) {
    return;
  }

  var_7237854e3be197ca = vehicle::get_data(vehicle::get_ref()).ai.animintrolength;

  if(isDefined(var_7237854e3be197ca)) {
    return var_7237854e3be197ca;
  }

  return getanimlength(function_1f72bceb8e93b361());
}

function function_3f791d10e984b5fc() {
  return vehicle::get_data(vehicle::get_ref()).ai.var_a5f09aae7b460b24 ?? 400;
}

function function_a17e8d27cb11154c() {
  return function_69a7fc27a2f10141() * 17.6;
}

function function_69a7fc27a2f10141() {
  return vehicle::get_data(vehicle::get_ref()).ai.var_f7d3550554dbd6a9 ?? 10;
}

function function_b653bae885b293df() {
  return vehicle::get_data(vehicle::get_ref()).ai.var_f56254142506eaa8;
}

function function_1db0768558d44471(pathdata, speed, var_4520e0d9c889c80a, navmeshlayer) {
  self endon(#"death");
  self endon(#"unloaded");
  self notify(#"hash_ff603c86bbe07fdb");
  self endon(#"hash_ff603c86bbe07fdb");

  while(!isDefined(level.vehiclenavmeshlayer)) {
    waitframe();
  }

  while(true) {
    function_d260dc8c71afa7a0(pathdata);
    try_horn(pathdata.path[pathdata.index].origin);
    adjustedspeed = function_961ae66d309dfdf4(pathdata.path[pathdata.index], speed);

    if(adjustedspeed != speed) {
      self setconfigvalue("p2p", "goalThreshold", adjustedspeed * 4);
    }

    result = function_1a6c0d0264fdd63c(self.origin, pathdata.path[pathdata.index].origin, adjustedspeed, undefined, undefined, navmeshlayer);

    if(isDefined(var_4520e0d9c889c80a) && result == "path_blocked") {
      [[var_4520e0d9c889c80a]]();
    }

    waitframe();
  }
}

function function_961ae66d309dfdf4(node, speed) {
  if(!isDefined(node.relativespeed)) {
    return speed;
  }

  if(node.relativespeed == "slow") {
    return 20;
  }

  if(node.relativespeed == "fast") {
    return 80;
  }

  if(node.relativespeed == "furious") {
    return 128;
  }

  return speed;
}

function function_d260dc8c71afa7a0(pathdata) {
  pathdata.index = (pathdata.index + pathdata.direction) % pathdata.path.size;

  if(pathdata.index < 0) {
    pathdata.index += pathdata.path.size;
  }
}

function damage_feedback(hittype) {
  if(hittype == "hitveharmorbreak") {
    level notify(#"hash_91b791e0be977338", self);
  }

  if(isPlayer(self)) {
    if(utility::issharedfuncdefined(#"damage", #"updatedamagefeedback")) {
      self[[utility::getsharedfunc(#"damage", #"updatedamagefeedback")]](hittype);
    }
  }
}

function armored_vehicle_death() {
  if(isDefined(self.aidriver)) {
    self.aidriver.fn_shoulddodamage = undefined;
  }

  origin = self.origin + (0, 0, 40);

  foreach(rider in self.riders) {
    if(!isalive(rider)) {
      continue;
    }

    rider.do_immediate_ragdoll = 1;
    rider.ragdoll_immediate = 1;

    if(!rider._blackboard.vehiclerequested) {
      anim_pos = vehicle_aianim::anim_pos(self, rider.vehicle_position);
      rider vehicle_common::requestentervehicle(self, 0, rider.vehicle_position, anim_pos);
    }

    if(isDefined(rider._blackboard.chosenvehicleanimpos)) {
      if(rider._blackboard.chosenvehicleanimpos_deathimpulse) {
        rider._blackboard.chosenvehicleanimpos_deathragdoll = 1;
      }
    }

    rider dodamage(rider.health + 100, self.origin + (0, 0, -100), undefined, undefined, "MOD_EXPLOSIVE");
  }
}

function function_1a6c0d0264fdd63c(start_point, end_point, speed, setmaxspeed, var_a806fa27d4c8f0a8, navmeshlayer = level.vehiclenavmeshlayer) {
  assert(isDefined(level.vehiclenavmeshlayer), "<dev string:x24>");
  var_88319952e6c79b9d = undefined;

  if(!isDefined(setmaxspeed)) {
    setmaxspeed = 1;
  }

  if(!isDefined(var_a806fa27d4c8f0a8)) {
    var_a806fa27d4c8f0a8 = 0;
  }

  if(distancesquared(start_point, end_point) < 62500) {
    var_88319952e6c79b9d = [getclosestpointonnavmesh(end_point, navmeshlayer)];
  } else {
    var_88319952e6c79b9d = findpathcustom(start_point, getclosestpointonnavmesh(end_point, navmeshlayer), 1, 1, navmeshlayer);
    var_88319952e6c79b9d[0] = undefined;

    if(getDvar(@ "hash_5932a654e8efe1fa", "<dev string:xab>") != "<dev string:xab>") {
      foreach(index, node in var_88319952e6c79b9d) {
        sphere(node, 16, (1, 1, 1), 200000);

        if(isDefined(var_88319952e6c79b9d[index + 1])) {
          line(node, var_88319952e6c79b9d[index + 1], (0, 1, 0), 200000);
        }
      }
    }

    if(getDvar(@ "scr_debugvehpos", "<dev string:xab>") != "<dev string:xab>") {
      sphere(end_point, 16, (1, 1, 1), 0, 2);
    }
  }

  if(var_88319952e6c79b9d.size >= 1) {
    return go_to_path(var_88319952e6c79b9d, speed, setmaxspeed, var_a806fa27d4c8f0a8);
  }
}

function go_to_path(var_88319952e6c79b9d, speed, setmaxspeed, var_a806fa27d4c8f0a8) {
  self notify(#"hash_89cb3aad9261cf8a");
  self endon(#"hash_89cb3aad9261cf8a");
  self endon(#"hash_c8ed063a05f880b1");
  self endon(#"death");
  self endon(#"unloaded");

  if(!isDefined(speed) && !isDefined(self.var_2c37025c6a0e1fe9)) {
    assertmsg("<dev string:xac>");
    return "path_blocked";
  }

  if(setmaxspeed && isDefined(speed)) {
    vehicle::function_698648338e3e7b6d(speed);
  }

  last_point = undefined;

  if(var_a806fa27d4c8f0a8) {
    last_point = utility::function_f1933af772476229(var_88319952e6c79b9d);
  }

  foreach(point in var_88319952e6c79b9d) {
    var_c65210324564022c = 62500;

    if(isDefined(self.var_c65210324564022c)) {
      var_c65210324564022c = self.var_c65210324564022c;
    }

    if(distancesquared(self.origin, point) < var_c65210324564022c) {
      continue;
    }

    self setconfigvalue("p2p", "goalPoint", point);

    if(var_a806fa27d4c8f0a8 && point == last_point) {
      self setconfigvalue("p2p", "brakeAtGoal", 1);
    }

    self.goalpoint = point;

    if(!setmaxspeed && isDefined(speed)) {
      dist = distance(self.origin, point);
      time = undefined;

      if(dist > 0) {
        time = get_duration_between_points(self.origin, point, speed);
      }

      key = function_abd1a501c0438a5b("p2p", "targetTime");

      if(isDefined(time)) {
        self setconfigvalue(key, time);
      } else {
        self setconfigvalue(key, 0.2);
      }
    }

    result = utility::waittill_any_return("near_goal", "path_blocked");

    if(result == "path_blocked") {
      return "path_blocked";
    }
  }

  return "near_goal";
}

function get_duration_between_points(startpos, endpos, speed, convert) {
  dist = distance(startpos, endpos);

  if(convert) {
    dist *= 0.0568182;
  }

  moverate = dist / speed;
  return max(moverate, 0.05);
}

function function_4d0a509d2911b6c6(var_99bcf2eb77efe27c) {
  ref = isent(var_99bcf2eb77efe27c) ? var_99bcf2eb77efe27c vehicle::get_ref() : var_99bcf2eb77efe27c;

  if(!vehicle::has_data(ref)) {
    return 0;
  }

  data = vehicle::get_data(ref);

  if(!isDefined(data.ai) || !data.ai.supportsai) {
    return 0;
  }

  totalseats = data.aiseats.size;

  foreach(seat in data.aiseats) {
    if(seat.var_14f441f730dc229d || seat.var_60b6d3b20648a38f == 0) {
      totalseats -= 1;
    }
  }

  return totalseats;
}

function supports_ai(var_99bcf2eb77efe27c) {
  ref = isent(var_99bcf2eb77efe27c) ? var_99bcf2eb77efe27c vehicle::get_ref() : var_99bcf2eb77efe27c;

  if(!vehicle::has_data(ref)) {
    return false;
  }

  data = vehicle::get_data(ref);
  return isDefined(data.ai.supportsai);
}

function function_9133d94dfb2c34f(var_99bcf2eb77efe27c) {
  ref = isent(var_99bcf2eb77efe27c) ? var_99bcf2eb77efe27c vehicle::get_ref() : var_99bcf2eb77efe27c;

  if(!vehicle::has_data(ref)) {
    return 0;
  }

  data = vehicle::get_data(ref);

  if(self isincombat() || !self.stealth_enabled) {
    return (isDefined(data.ai.supportsai) && isDefined(data.aiseats[0].vehicle_getinanim_combat));
  }

  return isDefined(data.ai.supportsai) && isDefined(data.aiseats[0].vehicle_getinanim);
}

function can_load(riders) {
  return self && !vehicle::is_destroyed() && self.isempty;
}

function private function_839272ea67669e14() {
  msg = utility::waittill_any_return("entervehicle", "failedentervehicle", "unloaded", "death", "long_death");

  if(msg != "death" && msg != "long_death") {
    self.var_4f8a92ebabf37ee = 1;
  }
}

function load(riders, spawninvehicle = 0, var_a2ce7ad489be5c4f, group, goddriver) {
  vehicleref = vehicle::get_ref();
  assert(utility::level_supports_ai() && vehicle::get_data(vehicleref).ai.supportsai, "<dev string:xfa>");

  if(is_loading()) {
    return;
  }

  self.loading = 1;
  callback::callback(#"hash_e79071e57d7fa44c", {
    #goddriver: goddriver, #group: group, #var_a2ce7ad489be5c4f: var_a2ce7ad489be5c4f, #spawninvehicle: spawninvehicle, #riders: riders
  });

  if(isagent(riders[getarraykey(riders, 0)])) {
    riders = vehicle_code::sort_by_startingpos(riders);

    foreach(rider in riders) {
      if(rider.bhasriotshieldattached) {
        savedmodel = rider.riotshieldmodel;
        rider._blackboard.var_86e1adabb762ade4 = 1;

        if(utility::issp()) {
          rider detach(rider.riotshieldmodel, rider.riotshieldmodeltag);
        } else {
          rider aisetriotshieldweapon(nullweapon());
        }

        rider.bhasriotshieldattached = undefined;
        rider.riotshieldmodel = savedmodel;
      }

      if(spawninvehicle) {
        rider.dontkilloff = undefined;
      }

      if(getdvarint(@ "hash_4deba55716c47c46", 0) && !spawninvehicle && rider.var_4f8a92ebabf37ee) {
        rider.var_4f8a92ebabf37ee = 0;
        rider thread function_839272ea67669e14();
      }
    }
  }

  if(!utility::ent_flag("ai_initted")) {
    function_76f7ea069893edd2(vehicle::get_data(vehicleref));
  }

  if(getdvarint(@ "hash_4deba55716c47c46", 0) && utility::issharedfuncdefined(#"ai_mp_controller", #"hash_cbe331215c7d5cdf") && riders.size > 0 && isstruct(riders[getarraykey(riders, 0)])) {
    println("<dev string:x145>" + self getentitynumber() + "<dev string:x15b>" + self.groupid + "<dev string:x160>");
    utility::ent_flag_clear("unloaded");
    utility::ent_flag_clear("loaded");
    function_1fa2949c43e3887e(riders);
    function_c505198907e0d306(self.groupid, self);
    waitframe();
    println("<dev string:x145>" + self getentitynumber() + "<dev string:x15b>" + self.groupid + "<dev string:x17d>");
    self.loading = undefined;
    utility::ent_flag_set("loaded");
  } else if(utility::issharedfuncdefined(vehicleref, #"loadai")) {
    [[utility::getsharedfunc(vehicleref, #"loadai")]](riders, spawninvehicle, var_a2ce7ad489be5c4f);
  } else {
    default_load(riders, spawninvehicle, var_a2ce7ad489be5c4f, group, goddriver);
  }

  vehicle_occupancy::update_occupancy(self);
}

function default_load(riders, spawninvehicle = 0, var_a2ce7ad489be5c4f, group, goddriver) {
  thread function_c40dc2214ed65c47();
  vehicle_spawn::stop_watching_abandoned();
  vehicledata = vehicle::get_data(vehicle::get_ref());
  turrets = [];

  foreach(turret in vehicle::get_turrets(self)) {
    turrets[turrets.size] = turret;
  }

  var_6b123f50138e1aa7 = 0;
  turretindexes = vehicle::function_ffff4932a6fa99fb(self, 0);
  utility::ent_flag_clear("unloaded");
  utility::ent_flag_clear("loaded");

  if(!spawninvehicle) {
    thread function_f9ce24d8c6696807(riders);
  }

  foreach(rider in riders) {
    if(!(isDefined(rider) && isDefined(rider._blackboard))) {
      function_8ab2ea58d1b45623(rider);

      continue;
    }

    if(getdvarint(@ "hash_b8d9dce6bbc23e00", 0)) {
      thread vehicle_aianim::guy_runtovehicle(rider, self, goddriver, group, spawninvehicle);
    } else {
      availablepositionsstruct = vehicle_aianim::get_availablepositions(group);

      if(isDefined(rider.spawner.script_startingposition) && !isDefined(rider.script_startingposition)) {
        rider.script_startingposition = int(rider.spawner.script_startingposition);
      }

      vehicle_aianim::function_c6605f39022b3372(rider);
      pos = vehicle_aianim::choose_vehicle_position(rider, availablepositionsstruct, goddriver);

      if(!isDefined(pos.vehicle_position) || !pos.origin || !pos.angles) {
        continue;
      }

      rider.vehicle_position = pos.vehicle_position;
      self.usedpositions[pos.vehicle_position] = 1;
      anim_pos = vehicle_aianim::anim_pos(self, pos.vehicle_position);
      seat_id = function_e8b43c6c2dbe7832(self, pos.vehicle_position);
      vehicle_occupancy::function_4793dd4d02d6e68c(self, seat_id, 1);

      if(!spawninvehicle) {
        if(!isDefined(self.runningtovehicle)) {
          self.runningtovehicle = [];
        }

        self.runningtovehicle[self.runningtovehicle.size] = rider;
      }

      thread function_86f2fd37d36948b6(rider, spawninvehicle, pos, anim_pos);
      thread handle_rider_death(rider, pos.vehicle_position, seat_id);

      if(isDefined(anim_pos.bhasgunwhileriding) && !anim_pos.bhasgunwhileriding) {
        rider ai::gun_remove();
      }
    }

    if(isDefined(rider.team) && pos.vehicle_position == 0) {
      self.aidriver = rider;
      self.aidriver.fn_shoulddodamage = &function_2f06fac2aaf75236;

      if(!var_a2ce7ad489be5c4f) {
        rider thread function_e848c7917f1d317f(self);
      }

      if(!spawninvehicle) {
        thread watch_cancel_load(rider);
      }

      continue;
    }

    if(isDefined(vehicledata.aiseats[pos.vehicle_position]) && vehicledata.aiseats[pos.vehicle_position].mgturret) {
      if(!vehicle_aianim::guy_should_man_turret(anim_pos)) {
        continue;
      }

      if(!isDefined(self.mgturret)) {
        self.mgturret = [];
      }

      if(isDefined(turretindexes[var_6b123f50138e1aa7])) {
        turret = turrets[self.mgturret.size];

        if(!isDefined(turret)) {
          assert("<dev string:x19f>" + rider getentitynumber() + "<dev string:x1a3>");
          continue;
        }

        self.mgturret[self.mgturret.size] = turret;
        rider asm_bb::function_d97733fe1476f19e(self, turretindexes[var_6b123f50138e1aa7]);
        var_6b123f50138e1aa7 += 1;
        turret = self;
      } else if(turrets.size > 0) {
        if(!isDefined(self.mgturret)) {
          self.mgturret = [];
        }

        turret = turrets[self.mgturret.size];

        if(!isDefined(turret)) {
          assert("<dev string:x19f>" + rider getentitynumber() + "<dev string:x1a3>");
          continue;
        }

        self.mgturret[self.mgturret.size] = turret;

        if(turret != self) {
          turret setturretteam(rider.team);
        }

        rider asm_bb::bb_requestturret(turret);
      } else {
        assert("<dev string:x19f>" + rider getentitynumber() + "<dev string:x1a3>");
        continue;
      }

      rider thread function_bab770ab3241c7c9(self, turret);
    }
  }

  if(spawninvehicle) {
    utility::ent_flag_set("loaded");
    self.loading = undefined;
    return;
  }

  self endon(#"death");
  self endon(#"cancel_load");
  utility::ent_flag_wait("loaded");
  self.loading = undefined;
}

function function_c454ed4f0ef1a162(groupid) {
  assert(function_1792af6a0c1cbb3e());
  self.groupid = groupid;
  self.aidriver = undefined;
  self.snapshotriders = [];
  function_c505198907e0d306(self.groupid, self);

  if(getdvarint(@ "hash_836e1ee4b3242cd2", 0)) {
    println("<dev string:x145>" + self getentitynumber() + "<dev string:x240>");

    foreach(index, lw in self.lwriders) {
      println("<dev string:x145>" + self getentitynumber() + "<dev string:x251>" + lw.dormancyid + "<dev string:x269>" + lw.groupid + "<dev string:x274>" + lw.seatnumber);

      foreach(var_165d175f47e45ebb, var_989866748e951c4 in self.lwriders) {
        if(var_165d175f47e45ebb == index) {
          continue;
        }

        assert(var_989866748e951c4.dormancyid != lw.dormancyid && var_989866748e951c4.seatnumber != lw.seatnumber, "<dev string:x280>" + self getentitynumber());
      }
    }
  }
}

function function_1d6ebf1dfab6be72() {
  assert(!function_1792af6a0c1cbb3e());
  assert(self.groupid);
  function_28fe15d9e2bfab0d(self.groupid);
  self.groupid = undefined;
  self.lwriders = [];
  self.snapshotriders = function_46f9072493651dc9(self.riders);

  if(getdvarint(@ "hash_836e1ee4b3242cd2", 0)) {
    println("<dev string:x145>" + self getentitynumber() + "<dev string:x2b9>");

    foreach(rider in self.riders) {
      println("<dev string:x145>" + self getentitynumber() + "<dev string:x2da>" + rider getentitynumber() + "<dev string:x2f1>" + rider._blackboard.var_25799974c1f2939b);
    }
  }

  waitframe();

  if(isDefined(self)) {
    self notify(#"hash_aab734ba99c0b239");
  }
}

function function_69ae68e26a68c8c7(dormancyid) {
  var_33e53a48b0a11443 = 0;

  foreach(lwrider in self.lwriders) {
    if(lwrider.dormancyid == dormancyid) {
      var_33e53a48b0a11443 = 1;
      self.lwriders = arrayremove(self.lwriders, lwrider);
      break;
    }
  }

  assert(var_33e53a48b0a11443, "<dev string:x300>" + dormancyid + "<dev string:x321>" + self getentitynumber() + "<dev string:x336>");
}

function private function_1fa2949c43e3887e(riders) {
  assert(riders.size > 0);
  groupid = riders[0].groupid;
  assert(isDefined(groupid));

  if(getdvarint(@ "hash_836e1ee4b3242cd2", 0)) {
    println("<dev string:x145>" + self getentitynumber() + "<dev string:x351>");
  }

  function_1d512e821c4b2994(groupid, self, riders, 1);

  foreach(rider in riders) {
    infopackage = utility::callsharedfunc(#"ai_mp_controller", #"hash_cbe331215c7d5cdf", rider.dormancyid);
    infopackage.vehicle = self;
    infopackage.seatnumber = rider.seatnumber;
    infopackage.var_f60cb46dafea871e = rider.var_f60cb46dafea871e;
    infopackage.var_cef5d8d02e0c6afd = rider.var_cef5d8d02e0c6afd;

    if(vehicle_interact::can_use(self)) {
      self notify(#"hash_f37020f6a8d78426");
      vehicle_occupancy::set_team(self, infopackage.team);
      vehicle_occupancy::function_b901181db6fc2774();
      vehicle_interact::allow_use(self, 0);
    }

    utility::callsharedfunc(#"ai_mp_controller", #"hash_8bc70bcda391eb5b", rider.dormancyid, infopackage);
  }
}

function private is_dead_or_dying() {
  return !isalive(self) || vehicle::is_destroyed() || vehicle_damage::function_b06b0d26ac291477();
}

function private is_loading_error(finishedloading) {
  if(function_1792af6a0c1cbb3e()) {
    return false;
  }

  return finishedloading && !utility::ent_flag("loaded");
}

function function_f110c60f8b3c5383() {
  if(function_1792af6a0c1cbb3e()) {
    return true;
  }

  aliveriders = function_46f9072493651dc9(self.snapshotriders ?? []);
  return aliveriders.size > 0;
}

function function_61e85563ec8a5b73() {
  if(function_1792af6a0c1cbb3e()) {
    foreach(lwrider in self.lwriders) {
      if(lwrider.seatnumber == 0) {
        return true;
      }
    }
  }

  if(isalive(self.aidriver)) {
    return true;
  }

  foreach(rider in self.riders) {
    if(rider._blackboard.var_25799974c1f2939b == 0) {
      return true;
    }
  }

  return false;
}

function function_d87f5ae34394bf32() {
  if(function_1792af6a0c1cbb3e()) {
    return false;
  }

  aliveriders = function_46f9072493651dc9(self.riders);
  return function_e97eee217c57136e() && (self.snapshotriders ?? [].size - aliveriders.size >= 1 || !self.aidriver || !isalive(self.aidriver));
}

function function_eacf07ee193bd3a(wasloading) {
  return !is_dead_or_dying() && !self.loading && wasloading;
}

function function_e97eee217c57136e() {
  if(function_1792af6a0c1cbb3e()) {
    return (self.lwriders.size > 0);
  }

  return !is_dead_or_dying() && utility::ent_flag("loaded") && !self.unloading;
}

function function_7fb2807eb0dcc527(wasloading, ispatrol, showdebug) {
  var_63e2bb735f9d500e = is_dead_or_dying();
  finishedloading = function_eacf07ee193bd3a(wasloading);
  loadingerror = is_loading_error(finishedloading);
  var_e640e3dc30da2248 = !var_63e2bb735f9d500e && vehicle_occupancy::get_driver(self);
  var_6fc2c9a4c70e267 = ispatrol && !function_f110c60f8b3c5383() && !vehicle::is_tank();

  if(var_63e2bb735f9d500e || loadingerror || var_e640e3dc30da2248 || ispatrol && (self.pathcomplete || var_6fc2c9a4c70e267 || self.forcecancel)) {
    if(showdebug) {
      print3d(self.origin + (0, 0, 100), "<dev string:x373>" + (var_63e2bb735f9d500e ? "<dev string:x387>" : loadingerror ? "<dev string:x3a4>" : "<dev string:x3be>"), (1, 1, 1), 1, 2, 100);
    }

    return true;
  }

  return false;
}

function function_cab68329f61e0ed7(groupid, dormancyid, seatnumber) {
  return {
    #seatnumber: seatnumber, #groupid: groupid, #dormancyid: dormancyid
  };
}

function function_68ffea92fc8dafc5(groupid, dormancyid, vehicle, seatnumber) {
  if(isDefined(vehicle)) {
    lwrider = function_cab68329f61e0ed7(groupid, dormancyid, seatnumber);
    vehicle.lwriders[vehicle.lwriders.size] = lwrider;
    vehicle function_c454ed4f0ef1a162(groupid);
    return lwrider;
  }
}

function function_1d512e821c4b2994(groupid, vehicle, dormantriders, isloading) {
  if(isDefined(vehicle)) {
    vehicle.lwriders = dormantriders;
    vehicle function_c454ed4f0ef1a162(groupid);
  }
}

function function_f25ee752204f9f8b(vehicle, seatnumber, agent, dormancyid) {
  if(isDefined(vehicle)) {
    vehicle function_69ae68e26a68c8c7(dormancyid);
    agent.script_startingposition = seatnumber;

    if(getdvarint(@ "hash_836e1ee4b3242cd2", 0)) {
      vehicle vehicle_aianim::function_c6605f39022b3372(agent);
      assert(agent.script_startingposition == seatnumber);

      foreach(rider in vehicle.riders) {
        assert(rider._blackboard.var_25799974c1f2939b != seatnumber);
      }

      assert(!vehicle.loading);
    }

    riders = [agent];
    vehicle load(riders, 1);

    if(getdvarint(@ "hash_836e1ee4b3242cd2", 0)) {
      var_ec14e078f810122f = 0;

      foreach(var_be45558a534b7f7b in vehicle.riders) {
        if(var_be45558a534b7f7b == agent) {
          var_ec14e078f810122f = 1;
          break;
        }
      }

      assert(var_ec14e078f810122f);
      assert(agent._blackboard.var_25799974c1f2939b == seatnumber);
    }

    if(!vehicle function_1792af6a0c1cbb3e()) {
      vehicle thread function_1d6ebf1dfab6be72();
    }
  }
}

function private watch_cancel_load(driver) {
  self notify(#"hash_807b969a9cf7877b");
  self endon(#"hash_807b969a9cf7877b");
  self endon(#"death");
  self endon(#"hash_f37020f6a8d78426");
  self endon(#"loaded");
  utility::waittill_any_ents(self, "player_enter", driver, "death", self, "force_cancel_load");

  foreach(rider in self.runningtovehicle) {
    if(rider._blackboard) {
      rider vehicle_common::cancelentervehicle();
    }
  }

  self.loading = undefined;
  self notify(#"cancel_load");
}

function private function_f9ce24d8c6696807(array) {
  self notify(#"hash_2b313e5b0df69cbb");
  self endon(#"hash_2b313e5b0df69cbb");
  self endon(#"cancel_load");
  self endon(#"death");

  if(array.size) {
    utility::array_wait(array, "loaded");
  }

  if(has_riders()) {
    utility::ent_flag_set("loaded");
    return;
  }

  self.loading = undefined;
  function_8ff9c3181d3164de();
}

function private function_86f2fd37d36948b6(rider, spawninvehicle, pos, anim_pos) {
  self endon(#"cancel_load");
  self endon(#"death");
  vehicle = self;

  if(spawninvehicle) {
    rider thread vehicle_common::entervehicle(vehicle, spawninvehicle, pos, anim_pos);

    if(vehicle_interact::can_use(self)) {
      self notify(#"hash_f37020f6a8d78426");
      vehicle_occupancy::set_team(self, rider.team);
      vehicle_occupancy::function_b901181db6fc2774();
      vehicle_interact::allow_use(self, 0);
    }

    self.riders[self.riders.size] = rider;
    rider.ridingvehicle = self;
    rider.vehicle = self;
  } else {
    rider vehicle_common::requestentervehicle(vehicle, 0, pos, anim_pos);
    rider vehicle_common::waitforarrivedatvehicle();

    if(!isalive(rider)) {
      return;
    }

    if(vehicle_interact::can_use(self)) {
      self notify(#"hash_f37020f6a8d78426");
      vehicle_occupancy::set_team(self, rider.team);
      vehicle_occupancy::function_b901181db6fc2774();
      vehicle_interact::allow_use(self, 0);
    }

    self.riders[self.riders.size] = rider;
    rider.ridingvehicle = self;
    rider.vehicle = self;

    if(isDefined(pos)) {
      if(isDefined(anim_pos.vehicle_getinanim_combat) && (rider isincombat() || !rider.stealth_enabled)) {
        var_d9b19809c3f0f869 = isDefined(rider.no_vehicle_getoutanim);

        if(!var_d9b19809c3f0f869 && !isagent(rider)) {
          if(isDefined(anim_pos.vehicle_getoutanim)) {
            vehicle clearanim(anim_pos.vehicle_getoutanim, 0);
          }

          if(isDefined(anim_pos.vehicle_getoutanim_combat)) {
            vehicle clearanim(anim_pos.vehicle_getoutanim_combat, 0);
          }

          if(isDefined(anim_pos.vehicle_getoutanim_combat_run)) {
            vehicle clearanim(anim_pos.vehicle_getoutanim_combat_run, 0);
          }
        }

        vehicle = vehicle vehicle_aianim::getanimatemodel();
        vehicle thread vehicle_aianim::setanimrestart_once(anim_pos.vehicle_getinanim_combat, anim_pos.vehicle_getinanim_clear);
        vehicle thread notetrack::start_notetrack_wait(vehicle, "vehicle_anim_flag", undefined, undefined, anim_pos.vehicle_getinanim_combat);
      } else if(isDefined(anim_pos.vehicle_getinanim)) {
        var_d9b19809c3f0f869 = isDefined(rider.no_vehicle_getoutanim);

        if(!var_d9b19809c3f0f869 && !isagent(rider)) {
          if(isDefined(anim_pos.vehicle_getoutanim)) {
            vehicle clearanim(anim_pos.vehicle_getoutanim, 0);
          }

          if(isDefined(anim_pos.vehicle_getoutanim_combat)) {
            vehicle clearanim(anim_pos.vehicle_getoutanim_combat, 0);
          }

          if(isDefined(anim_pos.vehicle_getoutanim_combat_run)) {
            vehicle clearanim(anim_pos.vehicle_getoutanim_combat_run, 0);
          }
        }

        vehicle = vehicle vehicle_aianim::getanimatemodel();
        vehicle thread vehicle_aianim::setanimrestart_once(anim_pos.vehicle_getinanim, anim_pos.vehicle_getinanim_clear);
        vehicle thread notetrack::start_notetrack_wait(vehicle, "vehicle_anim_flag", undefined, undefined, anim_pos.vehicle_getinanim);
      }

      if(isDefined(anim_pos.vehicle_getinsoundtag)) {
        origin = vehicle gettagorigin(anim_pos.vehicle_getinsoundtag);
      } else {
        origin = vehicle.origin;
      }

      if(isDefined(anim_pos.vehicle_getinsound)) {
        playsoundatpos(origin, anim_pos.vehicle_getinsound);
      }

      getintags = undefined;
      getinthreads = undefined;

      if(isDefined(anim_pos.getin_enteredvehicletrack)) {
        getintags = [];
        getintags[0] = anim_pos.getin_enteredvehicletrack;
        getinthreads = [];
        getinthreads[0] = &vehicle_aianim::entered_vehicle_notify;
        vehicle vehicle_aianim::link_to_sittag(rider, anim_pos.sittag, anim_pos.sittag_origin_offset, anim_pos.sittag_angles_offset, anim_pos.linktoblend);
      }
    }

    rider vehicle_common::waitforentervehicle();
  }

  if(isalive(rider)) {
    self.runningtovehicle = arrayremove(self.runningtovehicle, rider);
    rider notify(#"enteredvehicle");
    rider notify(#"loaded");
    self notify(#"guy_entered", rider, pos);

    if(isDefined(anim_pos.rider_func)) {
      rider[[anim_pos.rider_func]]();
    }
  }
}

function function_8ff9c3181d3164de(var_44394fd28e66ed9b) {
  if(!vehicle_interact::can_use(self)) {
    vehicle_interact::allow_use(self, 1);
  }

  if(!vehicle_occupancy::get_driver(self)) {
    vehicle_occupancy::set_team(self, "neutral");

    if(var_44394fd28e66ed9b) {
      thread vehicle_spawn::function_dbc69ecc19a5dca3();
    } else {
      vehicle_occupancy::function_d96c2b596c63c80e();
    }
  }

  vehicle_occupancy::update_occupancy(self);
  thread vehicle_spawn::watch_abandoned();
}

function function_22c7e9c2186e23fe(ref) {
  if(!vehicle::has_data(ref)) {
    return;
  }

  aiseats = vehicle::get_data(ref).aiseats;

  if(!isDefined(aiseats)) {
    return;
  }

  positions = [];

  foreach(index, seat in aiseats) {
    if(seat.setuprope) {
      positions[positions.size] = index;
    }
  }

  if(positions.size > 0) {
    return positions;
  }
}

function function_e8b43c6c2dbe7832(vehicle, seatindex) {
  ref = vehicle vehicle::get_ref();

  if(!vehicle::has_data(ref)) {
    return;
  }

  aiseats = vehicle::get_data(ref).aiseats;

  if(!isDefined(aiseats)) {
    return;
  }

  if(!isDefined(seatindex)) {
    return;
  }

  return aiseats[seatindex].playerseatref;
}

function function_b74a31eb8af242a0(vehicle, seatid) {
  if(!isDefined(vehicle.riders) && !vehicle function_1792af6a0c1cbb3e()) {
    return;
  }

  ref = vehicle vehicle::get_ref();

  if(!vehicle::has_data(ref)) {
    return;
  }

  aiseats = vehicle::get_data(ref).aiseats;

  if(!isDefined(aiseats)) {
    return;
  }

  foreach(ai_rider in vehicle.riders) {
    if(aiseats[ai_rider.vehicle_position].playerseatref == seatid) {
      return ai_rider;
    }
  }

  if(vehicle function_1792af6a0c1cbb3e()) {
    foreach(lwrider in vehicle.lwriders) {
      if(aiseats[lwrider.seatnumber].playerseatref == seatid) {
        return lwrider;
      }
    }
  }
}

function has_riders() {
  return self.riders.size > 0 || function_1792af6a0c1cbb3e();
}

function function_1792af6a0c1cbb3e() {
  return self.lwriders.size > 0;
}

function is_unloading() {
  return istrue(self.unloading);
}

function is_loading() {
  return istrue(self.loading);
}

function private function_d83622d750c42d31(var_fd73840b5474c1dd) {
  self endon(#"death");
  stop_moving(var_fd73840b5474c1dd);

  if(self.aidriver && isalive(self.aidriver)) {
    self.unload_group = "driver";
    self.aidriver.vehicle_position = 0;
    vehicle_code::_vehicle_unload("driver");
  }

  self waittill(#"unloaded");
  self.aidriver = undefined;
}

function stop_moving(var_fd73840b5474c1dd) {
  if(self hascomponent("c2p") && self hascomponent("path")) {
    self setconfigvalue("path", "targetSpeed", 0);
    self setconfigvalue("path", "softConstSpeed", 0);
  } else if(self hascomponent("path")) {
    self stoppath();

    if(var_fd73840b5474c1dd) {
      self removecomponent("path");
    }
  }

  if(self hascomponent("p2p")) {
    self setconfigvalue("p2p", "manualSpeed", 0);
    self setconfigvalue("p2p", "brakeAtGoal", 1);
    self setconfigvalue("p2p", "goalPoint", self.origin);
  }

  if(!vehicle_occupancy::get_driver(self)) {
    self vehicle_setspeedimmediate(0, 1, 1);
  }

  self vehicle_cleardrivingstate();

  if(var_fd73840b5474c1dd) {
    thread function_457d6fa30f2ac4d6();
  }
}

function get_unload_group(unloadgroup) {
  if(vehicle::ishelicopter()) {
    return (unloadgroup ?? "default");
  }

  return unloadgroup ?? level.gamemodebundle.defaultunloadgroup ?? "default";
}

function function_5cd66bd9351559b8(exittype) {
  return exittype ?? level.gamemodebundle.var_c10a2e4c98f6857b ?? "default";
}

function private function_a97e6600093ebc9c() {
  self endon(#"death");
  self endon(#"hash_aab734ba99c0b239");

  while(true) {
    if(isDefined(self.var_92e4adcc3845b4d6)) {
      if(gettime() - self.var_92e4adcc3845b4d6 > 20000) {
        self.unloading = undefined;
        break;
      }
    }

    waitframe();
  }
}

function unload(var_fd73840b5474c1dd, exittype, unloadgroup) {
  self endon(#"death");

  if(is_unloading()) {
    return;
  }

  if(!has_riders()) {
    stop_moving(var_fd73840b5474c1dd);
    function_8ff9c3181d3164de();
    utility::ent_flag_clear("unloaded");
    utility::ent_flag_clear("loaded");
    return;
  }

  self.unloading = 1;

  if(!isDefined(var_fd73840b5474c1dd)) {
    var_fd73840b5474c1dd = level.gamemodebundle.var_a6234436bb66db37 ?? 1;
  }

  exittype = function_5cd66bd9351559b8(exittype);
  unloadgroup = get_unload_group(unloadgroup);
  callback::callback(#"hash_44137f387ce46c75", {
    #unloadgroup: unloadgroup, #exittype: exittype, #var_fd73840b5474c1dd: var_fd73840b5474c1dd
  });

  if(getdvarint(@ "hash_4deba55716c47c46", 0)) {
    if(function_1792af6a0c1cbb3e()) {
      assert(self.groupid);
      function_13ae1bd118194c0e(self.groupid, 20000);
      self.var_92e4adcc3845b4d6 = gettime();
      thread function_a97e6600093ebc9c();

      if(getdvarint(@ "hash_836e1ee4b3242cd2", 0)) {
        println("<dev string:x145>" + self getentitynumber() + "<dev string:x15b>" + self.groupid + "<dev string:x3ce>" + (self.var_92e4adcc3845b4d6 ?? 0) + "<dev string:x420>" + gettime());

        foreach(lw in self.lwriders) {
          println("<dev string:x145>" + self getentitynumber() + "<dev string:x42b>" + lw.dormancyid + "<dev string:x15b>" + self.groupid + "<dev string:x274>" + lw.seatnumber);
        }
      }

      self waittill(#"hash_aab734ba99c0b239");
      self.var_92e4adcc3845b4d6 = undefined;
    }

    foreach(rider in self.riders) {
      if(rider.var_4f8a92ebabf37ee) {
        rider.var_4f8a92ebabf37ee = 0;
        rider thread function_839272ea67669e14();
      }

      if(getdvarint(@ "hash_836e1ee4b3242cd2", 0)) {
        println("<dev string:x145>" + self getentitynumber() + "<dev string:x269>" + self.groupid + "<dev string:x43d>" + "<dev string:x449>" + rider getentitynumber() + "<dev string:x274>" + rider._blackboard.var_25799974c1f2939b);
      }
    }
  }

  function_bb1331c371ffbd55(self.riders);

  if(unloadgroup != "moving") {
    stop_moving(var_fd73840b5474c1dd);
  }

  riders = self.riders;
  utility::ent_flag_clear("unloaded");
  utility::ent_flag_clear("loaded");
  waitframe();
  childthread function_52baa3db61f989e8();

  if(!vehicle_damage::function_b06b0d26ac291477()) {
    foreach(rider in self.riders) {
      var_8480bf8db86cd1a5 = unloadgroup == "moving" && self.aidriver == rider;

      if(!var_8480bf8db86cd1a5 && !vehicle_aianim::check_unloadgroup(rider.vehicle_position, unloadgroup)) {
        continue;
      }

      if(rider.stealth_enabled && exittype == "combat" || exittype == "combat_run") {
        rider.stealth_idledemeanor = "combat";
        rider.var_b52fca22f7f1e144 = "combat";
      }

      if(exittype == "combat_run") {
        rider.qsetgoalpos = 1;
      }

      if(!(isDefined(rider) && isDefined(rider.asmname) && isDefined(rider._blackboard) && isDefined(rider._blackboard.chosenvehicleanimpos_sittag) && isDefined(rider._blackboard.var_25799974c1f2939b) && isDefined(rider._blackboard.currentvehicleanimalias))) {
        continue;
      }

      animindex = archetypegetrandomalias(rider._blackboard.currentvehicleanimalias, "get_out_vehicle_combat", rider._blackboard.chosenvehicleanimpos_seatalias);

      if(!isDefined(animindex)) {
        continue;
      }

      xanim = animsetgetanimfromindex(rider._blackboard.currentvehicleanimalias, "get_out_vehicle_combat", animindex);

      if(!isDefined(xanim)) {
        continue;
      }

      targetorigin = rider getvehicleanimtargetorigin(self, xanim, rider._blackboard.chosenvehicleanimpos_sittag, self.origin, self.angles, 1);

      if(distance2dsquared(targetorigin, getclosestpointonnavmesh(targetorigin)) > 6400) {
        rider.skipdeathcount = 1;
        rider kill();
      }
    }
  }

  driver_unloading = vehicle_aianim::check_unloadgroup(0, unloadgroup);
  var_44394fd28e66ed9b = 0;

  if(unloadgroup == "moving") {
    driver_unloading = 1;
    utility::delaythreadendon(2, "death", &function_d83622d750c42d31, var_fd73840b5474c1dd);
  }

  vehicle_code::_vehicle_unload(unloadgroup);

  if(vehicle_aianim::riders_unloadable(unloadgroup)) {
    self waittill(#"unloaded");
  }

  if(driver_unloading) {
    var_44394fd28e66ed9b = isagent(self.aidriver) ? self.aidriver isincombat() : 0;
  }

  utility::self_func("vehicleClearAnims");

  foreach(rider in riders) {
    if(!rider || !isalive(rider)) {
      continue;
    }

    rider.vehicle_position = undefined;
    rider.script_startingposition = undefined;

    if(rider.spawner) {
      rider.spawner.script_startingposition = undefined;
    }
  }

  if(driver_unloading) {
    function_8ff9c3181d3164de(var_44394fd28e66ed9b);
  }

  self.var_af753e654dc7fe6c = gettime();
  self.unloading = undefined;
}

function private function_8ab2ea58d1b45623(rider) {
  if(!isDefined(rider)) {
    println("<dev string:x459>");
  } else if(!isDefined(rider._blackboard)) {
    println("<dev string:x4ac>");
  }

  if(isDefined(rider) && isDefined(rider.origin)) {
    println("<dev string:x512>" + rider.origin);
  }

  if(isDefined(rider)) {
    category = rider.category;
    subcategory = rider.subcategory;
    println("<dev string:x540>" + (category ?? "<dev string:x56f>") + "<dev string:x579>" + (subcategory ?? "<dev string:x56f>"));
  }
}

function handle_rider_death(rider, pos, seat_id) {
  self endon(#"death");
  self endon(#"cancel_load");
  entnum = rider getentitynumber();
  rider utility::waittill_any("death", "unloaded");

  if(!isDefined(self)) {
    return;
  }

  if(isalive(rider)) {
    return;
  }

  self.riders = arrayremove(self.riders, rider);
  self.usedpositions[pos] = 0;

  if(self.riders.size == 0) {
    self.var_6df564a41f1630bd = gettime();
  }

  vehicle_occupancy::update_occupancy(self);

  if(!isactor(rider) || !seat_id) {
    return;
  }

  vehicle_occupancy::function_7730eb57fd31aeea(rider, self, seat_id, 1);

  while(rider && !isactorcorpse(rider)) {
    waitframe();
  }

  corpse = getentbynum(entnum);

  if(isactorcorpse(corpse)) {
    vehicle_occupancy::function_7730eb57fd31aeea(corpse, self, seat_id, 1);
  }
}

function function_c40dc2214ed65c47() {
  self notify(#"hash_be6acb9caa79b2b5");
  self endon(#"hash_be6acb9caa79b2b5");
  self endon(#"unloaded");
  self waittill(#"death");
  thread kill_riders();
}

function function_e848c7917f1d317f(vehicle) {
  self notify(#"hash_73578836a000d492");
  self endon(#"hash_73578836a000d492");
  vehicle endon(#"unloaded");
  vehicle endon(#"death");
  vehicle endon(#"cancel_load");
  self waittill(#"death");

  if(isalive(vehicle) && isDefined(vehicle.var_ad452e0ccaa3b809)) {
    vehicle thread[[vehicle.var_ad452e0ccaa3b809]]();
    return;
  }

  if(vehicle.isheli) {
    if(vehicle.var_5b7f931693e7743f) {
      vehicle thread vehicle::function_767d9021690bb2f3();
    } else {
      wait 1.5;
      vehicle thread vehicle::explode(undefined, 1);
    }

    return;
  }

  if(vehicle.unloadondriverdeath) {
    vehicle thread unload(undefined, "combat", "moving");
  }
}

function function_bab770ab3241c7c9(vehicle, turret) {
  vehicle endon(#"death");
  utility::waittill_any("death", "unload");

  if(turret == vehicle) {
    vehicle.gunner = undefined;
    return;
  }

  turret vehicle_occupancy::reset_turret();
}

function function_bb1331c371ffbd55(riders) {
  foreach(rider in riders) {
    rider.qsetgoalpos = undefined;

    if(isDefined(rider.og_nocorpse)) {
      rider.nocorpse = rider.og_nocorpse;
    } else {
      rider.nocorpse = undefined;
    }

    if(isDefined(rider.og_dropweapon)) {
      rider.dropweapon = rider.og_dropweapon;
    }

    if(isDefined(rider.var_6613071a5bd473f1)) {
      rider.dontdroploot = rider.var_6613071a5bd473f1;
    }

    if(isDefined(rider.var_e0810b143e10d30)) {
      rider.drop_on_death_funcs = rider.var_e0810b143e10d30;
    }

    rider allowvehiclepredictiveragdoll(1);
  }
}

function is_driver_dead() {
  return isDefined(self) && isDefined(self.aidriver) && self.aidriver.health < 1;
}

function function_2f06fac2aaf75236(idamage, smeansofdeath, sweapon, partname, damageloc) {
  if(isDefined(self._blackboard.currentvehicle)) {
    if(isDefined(self._blackboard.currentvehicle.healthbuffer)) {
      if(self._blackboard.currentvehicle.health - idamage < self._blackboard.currentvehicle.healthbuffer) {
        return true;
      }
    }
  }

  if(isexplosivedamagemod(smeansofdeath)) {
    return false;
  }

  return true;
}

function private getvehicleanimtargetorigin(vehicle, vehicleanim, vehicletag, vehiclelocation, vehicleangles, animendfrac) {
  tagorigin = vehicle gettagorigin(vehicletag);
  tagangles = vehicle gettagangles(vehicletag);
  startorigin = getstartorigin(tagorigin, tagangles, vehicleanim);
  startangles = getstartangles(tagorigin, tagangles, vehicleanim);
  movedelta = getmovedelta(vehicleanim, 0, animendfrac);
  return rotatevector(movedelta, startangles) + startorigin;
}

function private function_52baa3db61f989e8() {
  while(self vehicle_getspeed() > 0) {
    waitframe();
  }

  self vehphys_parkingbrake(1);
}

function function_76fa954d53fa1435(bool = 1) {
  assert(vehicle::is_vehicle());
  assert(self vehicle_isphysveh());

  if(bool) {
    if(!isDefined(self.parkingbrake)) {
      self.parkingbrake = 0;
    }

    self.parkingbrake += 1;

    if(self.parkingbrake == 1) {
      self vehphys_parkingbrake(1);
    }

    return;
  }

  if(!isDefined(self.parkingbrake)) {
    assert(isDefined(self.parkingbrake), "<dev string:x58c>");
    return;
  }

  self.parkingbrake -= 1;

  if(self.parkingbrake <= 0) {
    self.parkingbrake = undefined;
    self vehphys_parkingbrake(0);
  }
}

function private function_457d6fa30f2ac4d6() {
  self notify(#"hash_73f4f664b96db8f");
  self endon(#"hash_73f4f664b96db8f");
  self endon(#"death");
  function_21e8e13eca0023cd();

  if(self hascomponent("p2p")) {
    self removecomponent("p2p");
  }

  if(self hascomponent("c2p")) {
    self removecomponent("c2p");
  }

  if(self hascomponent("path")) {
    self removecomponent("path");
  }

  self notify(#"hash_fa37078e87448808");
}

function private function_21e8e13eca0023cd() {
  self endon(#"hash_1689a77cf9744979");

  if(self hascomponent("c2p")) {
    utility::ent_flag_wait_or_timeout("unloaded", 3);
    return;
  }

  starttime = gettime();

  while(self vehicle_getspeed() > 0 && !utility::time_has_passed(starttime, 3)) {
    waitframe();
  }
}

function function_8ca4f672db257850(riders) {
  foreach(rider in riders) {
    if(isDefined(rider.dropweapon)) {
      rider.og_dropweapon = rider.dropweapon;
    }

    rider.dropweapon = 0;

    if(isDefined(rider.dontdroploot)) {
      rider.var_6613071a5bd473f1 = rider.dontdroploot;
    }

    rider.dontdroploot = 1;

    if(isDefined(rider.drop_on_death_funcs)) {
      rider.var_bcc9f8d847f02a59 = rider.drop_on_death_funcs;
    }

    rider.drop_on_death_funcs = undefined;
    rider allowvehiclepredictiveragdoll(0);
  }
}

function kill_riders() {
  if(self.pilot_killed && !is_unloading()) {
    self waittill(#"flavor_done");
  }

  foreach(rider in self.riders) {
    if(!isalive(rider)) {
      continue;
    }

    if(!isDefined(rider.ridingvehicle)) {
      continue;
    }

    if(isDefined(rider.magic_bullet_shield)) {
      rider ai::stop_magic_bullet_shield();
    }

    if(isDefined(rider._blackboard) && isDefined(rider._blackboard.chosenvehicleanimpos) && rider._blackboard.chosenvehicleanimpos_deathimpulse) {
      var_b6c01c45c70ed011 = 100;
      velocity = self vehicle_getvelocity();
      rider.do_immediate_ragdoll = 1;
      rider.ragdollhitloc = "torso_lower";
      rider.ragdollimpactvector = (rider.origin - self.origin) * var_b6c01c45c70ed011 + velocity;
    }

    rider kill();
  }

  if(function_1792af6a0c1cbb3e()) {
    foreach(lwrider in self.lwriders) {
      utility::callsharedfunc(#"ai_mp_controller", #"hash_6ecc3979ca9e3ce5", lwrider.dormancyid);
    }
  }
}

function function_9b3723ecd75f11e5(spawnhusk, damagedata) {
  var_2f7d098653e1480d = spawnhusk && level.var_c533d12f2be6403 && !self.var_d683648f8c548dc;

  if(isDefined(self.riders)) {
    foreach(rider in self.riders) {
      if(isDefined(damagedata) && isPlayer(damagedata.attacker)) {
        rider.vehiclekiller = damagedata.attacker;
        damagedata.attacker thread namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(#"kill", damagedata.objweapon, undefined, undefined, rider, undefined, undefined, 1, undefined, 1);
      }

      if(isDefined(rider) && var_2f7d098653e1480d) {
        rider.shouldburnfromdamage = 1;
        rider dodamage(rider.health, rider.origin, damagedata.attacker ?? self.burndownattacker, damagedata.inflictor, "MOD_FIRE", damagedata.objweapon, "torso_upper");
      }
    }
  }

  if(!var_2f7d098653e1480d) {
    delete_riders();
  }
}

function delete_riders() {
  if(self.riders.size) {
    foreach(rider in self.riders) {
      if(!rider) {
        continue;
      }

      if(isDefined(rider.magic_bullet_shield)) {
        rider ai::stop_magic_bullet_shield();
      }

      if(!utility::issp() && isai(rider)) {
        if(!isalive(rider)) {
          if(utility::issharedfuncdefined(#"ai", #"getcorpseentity")) {
            body = rider utility::callsharedfunc(#"ai", #"getcorpseentity");

            if(isDefined(body) && !isint(body)) {
              body delete();
            }
          }
        } else {
          rider.var_70fbc1727d54c322 = 1;
          rider.diequietly = 1;
          rider.nocorpse = 1;
          rider.skipdeathcount = 1;
          rider kill();
        }

        continue;
      }

      rider thread function_f5062356354a31c3();
    }
  }

  if(function_1792af6a0c1cbb3e()) {
    foreach(lwrider in self.lwriders) {
      utility::callsharedfunc(#"ai_mp_controller", #"hash_6ecc3979ca9e3ce5", lwrider.dormancyid);
    }
  }
}

function private function_f5062356354a31c3() {
  self notify(#"hash_d029cf57bbfd499f");
  self endon(#"hash_d029cf57bbfd499f");
  waitframe();

  if(isent(self)) {
    self delete();
  }
}

function function_b8676d1cc4fc666e() {
  if(self.follow_slots) {
    return;
  }

  if(!isDefined(self.followers)) {
    self.followers = [];
  }

  if(!isDefined(self.follow_slots)) {
    self.follow_slots = [];
  }

  foreach(index, item in self.follow_slots_info) {
    org = isDefined(item.tag) ? self gettagorigin(item.tag) : self.origin;
    ang = isDefined(item.tag) ? self gettagangles(item.tag) : self.angles;
    spawn_loc = org + anglesToForward(ang) * item.forward_offset + anglestoright(ang) * item.right_offset;

    if(isDefined(item.up_offset)) {
      spawn_loc += (0, 0, item.up_offset);
    }

    follow_ent = utility::spawn_script_origin(spawn_loc, ang);
    follow_ent linkTo(self);
    self.follow_slots[index] = follow_ent;
  }

  thread function_f75c19ede6756cd();

  thread function_57ef74b2cdde50ff();
}

function function_2d3594432e29a48e(slot_name, tag, forward_offset, right_offset, up_offset) {
  if(!isDefined(self.follow_slots_info)) {
    self.follow_slots_info = [];
  }

  self.follow_slots_info[slot_name] = spawnStruct();
  self.follow_slots_info[slot_name].tag = tag;
  self.follow_slots_info[slot_name].forward_offset = forward_offset ?? 0;
  self.follow_slots_info[slot_name].right_offset = right_offset ?? 0;
  self.follow_slots_info[slot_name].up_offset = up_offset;
}

function function_f75c19ede6756cd() {
  self notify(#"hash_85fa17915df82196");
  self endon(#"hash_85fa17915df82196");
  utility::waittill_any("death", "stop_all_following");

  if(self.followers.size) {
    guys = function_5713d46873b29625(self.followers);

    foreach(guy in guys) {
      guy stop_following_vehicle();
    }
  }

  if(self.follow_slots) {
    self.follow_slots = function_5713d46873b29625(self.follow_slots);

    foreach(ent in self.follow_slots) {
      ent delete();
    }
  }
}

function ai_follow_vehicle(vehicle, position, var_8df680064a563eab = 130, var_668d9282d70b2701 = 200) {
  if(!vehicle.follow_slots) {
    return;
  }

  if(position) {
    assert(isDefined(vehicle.follow_slots[position]), "<dev string:x5d8>" + position);
    assert(!isalive(vehicle.follow_slots[position].ai), "<dev string:x5f8>" + position);
  }

  foreach(slotindex, slot in vehicle.follow_slots) {
    if(position && slotindex != position) {
      continue;
    }

    if(!slot.ai || !isalive(slot.ai)) {
      slot.ai = self;
      self.following_ent = slot;
      break;
    }
  }

  if(!self.following_ent) {
    iprintln("<dev string:x61a>");

    return;
  }

  childthread function_51a2d8636e3a937d(var_8df680064a563eab, var_668d9282d70b2701);
}

function function_51a2d8636e3a937d(var_8df680064a563eab, var_668d9282d70b2701) {
  self notify(#"hash_925f222a43b972f8");
  self endon(#"hash_925f222a43b972f8");
  self endon(#"death", #"stop_following_vehicle");
  vehicle = self.following_ent getlinkedparent();

  if(isDefined(self getgoalvolume())) {
    self cleargoalvolume();
  }

  self.goalradius = 10;
  self.disablearrivals = 1;
  self.disableexits = 1;
  self setgoalentity(self.following_ent, 1);
  maxspeedextra = 15;

  for(;;) {
    speed = utility::mph_to_ips(abs(vehicle vehicle_getspeed()));

    if(speed > var_668d9282d70b2701) {} else {
      aispeed = clamp(speed, 23, 250);

      if(aispeed < 250) {
        dist = int(distance2d(self.origin, self.following_ent.origin));

        if(dist > var_8df680064a563eab && speed < 5) {
          speed = 250;
        }

        maxspeedextra = 250 - aispeed;
        dist_normalized = math::normalize_value(150, 300, dist);
        speedextra = math::factor_value(6, maxspeedextra, dist_normalized);
      }

      utility::set_movement_speed(aispeed + int(speedextra));
    }

    wait 0.15;
  }
}

function stop_following_vehicle() {
  if(!isalive(self)) {
    return;
  }

  self notify(#"stop_following_vehicle");
  self.following_ent.ai = undefined;
  self.following_ent = undefined;
  self.disablearrivals = 0;
  self.disableexits = 0;
  self cleargoalentity();
  utility::clear_movement_speed();
}

function stop_all_following_vehicle() {
  guys = utility::array_removedead_or_dying(function_261bcf1cf86edc50());

  foreach(guy in guys) {
    guy stop_following_vehicle();
  }

  self notify(#"stop_all_following");
}

function kill_followers() {
  remove_followers(1);
}

function remove_followers(bkill = 0) {
  guys = utility::array_removedead_or_dying(function_261bcf1cf86edc50());

  foreach(guy in guys) {
    if(guy.magic_bullet_shield) {
      guy ai::stop_magic_bullet_shield();
    }

    if(bkill) {
      guy kill((0, 0, 0));
      continue;
    }

    guy delete();
  }
}

function function_261bcf1cf86edc50() {
  if(!self.follow_slots) {
    return;
  }

  guys = [];

  foreach(slot in self.follow_slots) {
    if(slot.ai && isalive(slot.ai)) {
      guys[guys.size] = slot.ai;
    }
  }

  return guys;
}

function function_57ef74b2cdde50ff() {
  self endon(#"death");
  self endon(#"stop_all_following");

  while(true) {
    if(getdvarint(@ "hash_2a67f2406b1d6460") == 1) {
      foreach(slot in self.follow_slots) {
        item_color = isDefined(slot.ai) ? (0, 1, 0) : (1, 0, 0);
        line(self.origin, slot.origin, (1, 1, 0));
        orientedbox(slot.origin, (8, 8, 8), slot.angles, item_color);

        if(isDefined(slot.ai)) {
          line(slot.ai.origin, slot.origin, item_color);
        }
      }
    }

    waitframe();
  }
}

# /