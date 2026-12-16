/********************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\common\equipment\smart_seeker.gsc
********************************************************/

#using script_13865ca76df87ea;
#using script_16ea1b94f0f381b3;
#using script_2d7afcaab397c334;
#using script_3528d80049ffbcc0;
#using scripts\mp\common\equipment\trophy_system.gsc;
#using script_3c8ea7f78632414c;
#using script_596b87215f1ff115;
#using script_629fd7d4479d556d;
#using script_7b1e082b2533e255;
#using scripts\common\active_env\utility;
#using scripts\common\callbacks;
#using scripts\common\math;
#using scripts\common\targetmarkergroups;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\weapon;
#using scripts\mp\damage;
#using scripts\mp\damagefeedback;
#using scripts\mp\entityheadicons;
#using scripts\mp\equipment;
#using scripts\mp\gamelogic;
#using scripts\mp\rank;
#using scripts\mp\sentientpoolmanager;
#using scripts\mp\weapons;

#namespace smart_seeker;

function private autoexec preinit() {
  level callback::add("init_grenade", &init);
}

function private init(params) {
  if(!equipment_mp::function_ae4237ff60a6e452("equip_smart_seeker")) {
    return;
  }

  weapons::function_cda458ca9f121037("smart_seeker");
  weapons::function_2cd25260a11d5e40("smart_seeker", &function_20e9b840cf1fd6e);
  weapons::function_735029c75b75fc4a("smart_seeker");
  weapons::registerusedcallback("smart_seeker", &used);
  utility::registersharedfunc(#"smart_seeker", #"hack", &function_753eb77124bd45ad);
  utility::registersharedfunc(#"smart_seeker", #"hash_e9cee9ea1d2c1ad9", &function_639c118d7e0a7160);
  utility::add_fx("smart_seeker_dud_explosion", "vfx_sat_core_equip_smart_seeker_dud");
  tableinfo = equipment_mp::getequipmenttableinfo("equip_smart_seeker");
  bundle = tableinfo.bundle;

  if(isDefined(bundle)) {
    equipment_mp::function_e08050aec5516278("equip_smart_seeker", bundle.smart_seeker_projectile);
    equipment_mp::function_e08050aec5516278("equip_smart_seeker", bundle.var_ce8088a39738aaf2);
  }
}

function private function_20e9b840cf1fd6e(params) {
  ref = equipment_mp::function_fdc4a655fbde0dec(params.weaponobject.basename);
  tableinfo = weapon::getequipmenttableinfo(ref);
  bundle = tableinfo.bundle;

  if(!(bundle.var_e36b84555e7df1d3 && params.weaponobject hasattachmenthash(bundle.var_e36b84555e7df1d3))) {
    return;
  }

  self endon(#"death", #"disconnect", #"hash_bf462c934deaf848", #"hash_602e9d468d45f50b");
  var_2f2dd4bb7c3aec90 = bundle.var_77fb140004f5c3d3 ?? 1;
  wait var_2f2dd4bb7c3aec90;
  self.var_adecaeda0d274153 = targetmarkergroups::targetmarkergroup_on(%"overlaytargetmarkerenemy", self, [], self);
  self.var_e99de523bf045777 = undefined;
  thread function_73d738c79200b589();
  thread function_2f3fecf73a24a431();
  thread function_d01f63bf5bf4461();
}

function private function_d01f63bf5bf4461() {
  utility::waittill_any("grenade_fire", "offhand_end", "death", "disconnect");

  if(isDefined(self.var_adecaeda0d274153)) {
    targetmarkergroups::targetmarkergroup_off(self.var_adecaeda0d274153);
    self.var_adecaeda0d274153 = undefined;
  }
}

function private function_73d738c79200b589() {
  self endon(#"death_or_disconnect");
  self endon(#"grenade_fire");

  while(true) {
    self waittill(#"hash_b9782329021b0c93", var_9adc9a4de72ceac5, new_target);

    if(isDefined(var_9adc9a4de72ceac5) && isDefined(self.var_adecaeda0d274153)) {
      targetmarkergroups::targetmarkergroup_unmarkentity(var_9adc9a4de72ceac5, self.var_adecaeda0d274153);
    }

    if(isDefined(new_target) && isDefined(self.var_adecaeda0d274153)) {
      targetmarkergroups::targetmarkergroup_markentity(new_target, self.var_adecaeda0d274153);
    }

    waitframe();
  }
}

function private used(grenade) {
  level endon(#"game_ended");
  self endon(#"disconnect");

  if(!isDefined(grenade)) {
    return;
  }

  self notify(#"hash_bf462c934deaf848");
  ref = equipment_mp::function_fdc4a655fbde0dec(grenade.weapon_name);
  grenade.tableinfo = weapon::getequipmenttableinfo(ref);
  bundle = grenade.tableinfo.bundle;
  grenade.owner = self;
  grenade.var_30656af96b2ac2a4 = [];
  grenade.add_buff = &add_buff;
  grenade.remove_buff = &remove_buff;

  if(bundle.var_c7709714d768097c && grenade.weapon_object && grenade.weapon_object hasattachmenthash(bundle.var_c7709714d768097c)) {
    grenade.var_7ee550b53f0a7079 = 2;
  }

  if(!isDefined(self.var_47e5ba69c7e77800)) {
    self.var_47e5ba69c7e77800 = [];
  }

  if(self.var_47e5ba69c7e77800.size >= 2) {
    self.var_47e5ba69c7e77800[0] function_16e1c3f278107106(undefined);
  }

  if(!grenade || !self) {
    return;
  }

  utility::callsharedfunc(#"jamming_system", #"hash_b99e77a93a09b9d5", grenade, &function_f2fdd019aa1d97a6, &function_655bd8caffa5d850);

  if(self.var_e99de523bf045777 && self.var_e99de523bf045777.superref != #"super_jammer") {
    bundle = equipment_mp::function_c90a9aa89b223dd7("equip_smart_seeker");
    targetoffset = function_60b52d62b5b116cc();
    grenade thread function_ed1d4d3882c30d0f(self.var_e99de523bf045777, bundle, targetoffset);
  } else if(grenade.isjammed) {
    grenade thread function_970446f188f3c5ac();
  } else {
    grenade thread function_6d09f85d6563b3a0(bundle);
  }

  if(isDefined(self.var_e99de523bf045777) && isDefined(self.var_adecaeda0d274153)) {
    targetmarkergroups::targetmarkergroup_unmarkentity(self.var_e99de523bf045777, self.var_adecaeda0d274153);
  }

  self.var_e99de523bf045777 = undefined;
}

function private function_6db172297f174188() {
  self notify(#"hash_a6dd9cd646f62ec9");
  self endon(#"hash_a6dd9cd646f62ec9");
  self endon(#"death", #"hash_9c0d5bc6e44df933");
  utility::waittill_any_ents(level, "game_ended", level, "round_end", self.owner, "disconnect", self, "touching_platform");
  thread function_16e1c3f278107106(undefined);
}

function private function_ccbf32628731535d(var_8fcf0786fdba733c, var_bbc998987ea115da) {
  if(!isDefined(var_bbc998987ea115da.candidate) || var_bbc998987ea115da.candidate.destroyed) {
    return false;
  }

  return true;
}

function private function_eb91e92259126d37(target) {
  if(!target || !player_utility::playersareenemies(target, self)) {
    return false;
  }

  var_46a5374db99a5a91 = self.var_43b23ff1f20921af ? self.var_2013887cc06524c9 : 0;
  data = function_40bcb285bd829caf();
  var_62173a0431eae70d = abs(target.origin[2] - self.origin[2]) > data.var_8b75eec1ab0bcba0;

  if(var_62173a0431eae70d) {
    if(abs(self.origin[2] - target.origin[2]) > var_46a5374db99a5a91 + data.var_420537fce3d874c3) {
      return false;
    }
  } else if(distancesquared(self.origin, target.origin) > (var_46a5374db99a5a91 + data.var_e36f80fa0739a49d) * (var_46a5374db99a5a91 + data.var_e36f80fa0739a49d)) {
    return false;
  }

  if(isPlayer(self)) {
    origin = self getEye();
    fov = self playergetzoomfov();

    if(!self worldpointinreticle_circle(target.origin, fov, 150)) {
      return false;
    }
  } else {
    origin = self.origin;
  }

  if(isscriptedai(target)) {
    target_pos = target getcentroid();
  } else {
    target_pos = target.origin + function_60b52d62b5b116cc(target);
  }

  ignorearray = [self, target];

  if(target.decoy) {
    ignorearray[ignorearray.size] = target.decoy;
  }

  trace = trace::ray_trace_passed(origin, target_pos, ignorearray, data.tracecontents);

  if(!trace) {
    waitframe();
    return false;
  }

  return true;
}

function private function_74a5b8fe744da49e() {
  foreach(killstreak in level.playerkillstreaks) {
    if(killstreak.vehiclename == "drone_formation_swarm") {
      if(function_eb91e92259126d37(killstreak)) {
        var_8b8da69164d7e6b9 = killstreak;
        break;
      }

      continue;
    }

    if(killstreak.streakname == "vtol_warship") {
      if(function_eb91e92259126d37(killstreak)) {
        vtolwarship = killstreak;
        break;
      }

      continue;
    }

    if(killstreak.streakname == "skybreak") {
      if(function_eb91e92259126d37(killstreak)) {
        skybreak = killstreak;
        break;
      }

      continue;
    }

    if(killstreak.streakname == "ground_drone_unit") {
      if(function_eb91e92259126d37(killstreak)) {
        var_d3abd0f8786e27c7 = killstreak;
        break;
      }

      continue;
    }

    if(killstreak.streakname == "radiation_blast") {
      if(function_eb91e92259126d37(killstreak)) {
        var_bd25d259d500fc15 = killstreak;
        break;
      }
    }
  }

  if(var_bd25d259d500fc15) {
    return var_bd25d259d500fc15;
  } else if(var_8b8da69164d7e6b9) {
    return var_8b8da69164d7e6b9;
  } else if(vtolwarship) {
    return vtolwarship;
  } else if(skybreak) {
    return skybreak;
  }

  foreach(heli in level.helis) {
    if(heli.streakname == "airdrop_escort") {
      if(function_eb91e92259126d37(heli)) {
        var_f2ef1a1e28e352e8 = heli;
      }
    }
  }

  if(var_f2ef1a1e28e352e8) {
    return var_f2ef1a1e28e352e8;
  }

  foreach(killstreak in level.remotekillstreaks) {
    if(killstreak.usingremote == "remote_robot") {
      if(function_eb91e92259126d37(killstreak)) {
        var_e61da7ff045c2808 = killstreak;
      }

      continue;
    }

    if(killstreak.streakname == "rcxd") {
      if(function_eb91e92259126d37(killstreak)) {
        rcxd = killstreak;
      }

      continue;
    }

    if(killstreak.streakname == "sniper_drone") {
      if(function_eb91e92259126d37(killstreak)) {
        var_db23c74ff6e510e1 = killstreak;
      }
    }
  }

  if(var_e61da7ff045c2808) {
    return var_e61da7ff045c2808;
  }

  foreach(dawg in level.var_5e6217ef7ffd4108) {
    if(function_eb91e92259126d37(dawg)) {
      return dawg;
    }
  }

  if(var_d3abd0f8786e27c7) {
    return var_d3abd0f8786e27c7;
  }

  foreach(turret in level.turrets) {
    if(function_eb91e92259126d37(turret)) {
      return turret;
    }
  }

  foreach(enemy_team in team_utility::getenemyteams(self.team)) {
    foreach(uav in level.uavmodels[enemy_team]) {
      if(function_eb91e92259126d37(uav)) {
        return uav;
      }
    }
  }

  if(rcxd) {
    return rcxd;
  }

  if(var_db23c74ff6e510e1) {
    return var_db23c74ff6e510e1;
  }
}

function private function_528262eb73036be0() {
  mines = {};

  foreach(mine in weapon::function_3aafcaf7ff6dea9e()) {
    if(mine == self || !mine.bundle.var_37ba1c2c079afabd) {
      continue;
    }

    if(mine.issuper) {
      if(function_eb91e92259126d37(mine)) {
        mines.super = mine;
        break;
      }

      continue;
    }

    if(mine.isequipment) {
      if(function_eb91e92259126d37(mine)) {
        mines.equipment = mine;
      }
    }
  }

  return mines;
}

function private function_632a31e89fec4813() {
  var_65f4b9373161df91 = entity::function_cd55d7a649cb9c44(self.origin, 8, undefined, self.owner);

  foreach(enemy in var_65f4b9373161df91) {
    if(!isai(enemy) || enemy.aicategory != "normal") {
      continue;
    }

    if(enemy.var_dea940150826c88d || enemy.team == self.team) {
      continue;
    }

    if(enemy istouching(self)) {
      return enemy;
    }
  }
}

function private function_cb21b4523be25bec() {
  var_1e0318867897ec40 = [];
  var_c7000bc50f762320 = ["hvt", "elite", "special"];

  foreach(ai in getaiarray()) {
    if(ai.var_dea940150826c88d) {
      continue;
    }

    if(!ai.aicategory || !arraycontains(var_c7000bc50f762320, ai.aicategory)) {
      continue;
    }

    if(!var_1e0318867897ec40[ai.aicategory] && function_eb91e92259126d37(ai)) {
      var_1e0318867897ec40[ai.aicategory] = ai;
    }
  }

  foreach(category in var_c7000bc50f762320) {
    if(var_1e0318867897ec40[category]) {
      return var_1e0318867897ec40[category];
    }
  }
}

function private function_c6892a066b37bc6f() {
  var_c1387abc0ca06721 = killstreak::function_5158f3269030d0fc(self.team);
  var_2f5774b42780738a = weapon::function_84ab82bdba5dfb9d(self.team);
  enemyai = getaiarray();
  alltargets = [];
  alltargets = arraycombine(alltargets, var_c1387abc0ca06721);
  alltargets = arraycombine(alltargets, var_2f5774b42780738a);
  alltargets = arraycombine(alltargets, enemyai);
  var_46a5374db99a5a91 = self.var_43b23ff1f20921af ? self.var_2013887cc06524c9 : 0;
  bestdot = -1;
  besttarget = undefined;
  fov = self playergetzoomfov();
  data = function_40bcb285bd829caf();

  foreach(target in alltargets) {
    if(target.bundle.var_37ba1c2c079afabd || target.streakinfo.bundle.var_37ba1c2c079afabd || isai(target)) {
      var_62173a0431eae70d = abs(target.origin[2] - self.origin[2]) > data.var_8b75eec1ab0bcba0;

      if(var_62173a0431eae70d) {
        var_4f3293d6bbea6450 = (var_46a5374db99a5a91 + data.var_420537fce3d874c3) * (var_46a5374db99a5a91 + data.var_420537fce3d874c3);
      } else {
        var_4f3293d6bbea6450 = (var_46a5374db99a5a91 + data.var_e36f80fa0739a49d) * (var_46a5374db99a5a91 + data.var_e36f80fa0739a49d);
      }

      distsquared = distancesquared(self.origin, target.origin);

      if(distsquared > var_4f3293d6bbea6450) {
        continue;
      }

      if(!trace::ray_trace_passed(self getEye(), target.origin, [self, target], data.tracecontents)) {
        continue;
      }

      if(!self worldpointinreticle_circle(target.origin, fov, 150)) {
        continue;
      }

      playerangles = self getgunangles();
      playerforward = vectorNormalize(anglesToForward(playerangles));
      playertotarget = vectorNormalize(target.origin - self getEye());
      newdot = vectordot(playerforward, playertotarget);

      if(newdot > bestdot) {
        bestdot = newdot;
        besttarget = target;
      }
    }

    waitframe();
  }

  return besttarget;
}

function private function_a566f4729cfd0e0a(var_3ae0a72f04cfb502) {
  killstreak = function_74a5b8fe744da49e();

  if(killstreak) {
    return killstreak;
  }

  mines = function_528262eb73036be0();

  if(mines.super) {
    return mines.super;
  }

  if(mines.equipment) {
    return mines.equipment;
  }

  if(var_3ae0a72f04cfb502) {
    var_7654d704b9415bab = function_cb21b4523be25bec();

    if(var_7654d704b9415bab) {
      return var_7654d704b9415bab;
    }
  }
}

function private function_40bcb285bd829caf() {
  if(!level.var_6f76745668c9054) {
    bundle = equipment_mp::function_c90a9aa89b223dd7("equip_smart_seeker");
    var_e36f80fa0739a49d = bundle.var_893f52e4ed1a3963 ?? 5000;
    var_8b75eec1ab0bcba0 = bundle.var_8c05b6ce5dd9df46 ?? 1000;
    var_420537fce3d874c3 = bundle.var_21dc9b193e22d5 ?? 8000;
    character = 0;
    _world = 1;
    glass = 0;
    shotclip = 1;
    tracecontents = trace::create_contents(character, _world, glass, shotclip);
    level.var_6f76745668c9054 = {
      #tracecontents: tracecontents, #var_420537fce3d874c3: var_420537fce3d874c3, #var_8b75eec1ab0bcba0: var_8b75eec1ab0bcba0, #var_e36f80fa0739a49d: var_e36f80fa0739a49d
    };
  }

  return level.var_6f76745668c9054;
}

function private function_19e7fbf9b8dd989c() {
  self endon(#"death");
  bundle = equipment_mp::function_c90a9aa89b223dd7("equip_smart_seeker");

  while(true) {
    var_2e80387b88b46e2e = function_632a31e89fec4813();

    if(var_2e80387b88b46e2e) {
      var_91c9b1cde1166322 = bundle.smart_seeker_projectile;
      var_8957323bb7d276d3 = bundle.var_f026cb3365f95993 ?? 100;
      target_offset = (0, 0, self.origin[2] - var_2e80387b88b46e2e.origin[2]);
      function_dddff59a21be57ef(var_2e80387b88b46e2e, var_91c9b1cde1166322, var_8957323bb7d276d3, target_offset);
      return;
    }

    if(!isDefined(self.var_e99de523bf045777)) {
      self.var_e99de523bf045777 = function_a566f4729cfd0e0a(bundle.var_c9ed0245d2570566);
    }

    waitframe();
  }
}

function private function_2f3fecf73a24a431() {
  self endon(#"death_or_disconnect");
  self endon(#"grenade_fire");

  while(true) {
    newtarget = function_c6892a066b37bc6f();

    if(!(newtarget === self.var_e99de523bf045777)) {
      self notify(#"hash_b9782329021b0c93", self.var_e99de523bf045777, newtarget);
    }

    self.var_e99de523bf045777 = newtarget;
    waitframe();
  }
}

function private function_57f7b92e0f211fa3() {
  if(!self) {
    return false;
  }

  if(!self.owner) {
    utility::callsharedfunc(#"jamming_system", #"hash_216d35a250cd860", self);
    self delete();
    return false;
  }

  return true;
}

function private function_ed1d4d3882c30d0f(var_fedb756c7bd56e3b, bundle, targetoffset) {
  var_91c9b1cde1166322 = bundle.smart_seeker_projectile;
  var_dba99861ab7a867 = bundle.var_ce8088a39738aaf2;
  var_1597e9e61ab05409 = function_40bcb285bd829caf().var_420537fce3d874c3;
  var_8466f11c251ee111 = bundle.var_f026cb3365f95993 ?? 100;
  var_3dd46440a38dc970 = var_91c9b1cde1166322;

  if(isDefined(var_dba99861ab7a867) && self.origin[2] * var_fedb756c7bd56e3b.origin[2] > var_1597e9e61ab05409 * var_1597e9e61ab05409) {
    var_3dd46440a38dc970 = var_dba99861ab7a867;
  }

  function_dddff59a21be57ef(var_fedb756c7bd56e3b, var_3dd46440a38dc970, var_8466f11c251ee111, targetoffset);
}

function private function_151c7421d39b435b(var_ccfe5f064404216c, forward, var_b7fb4f2153c73ee9, var_87b3c3f0ae593613) {
  var_3aaadbaf1ec7803 = forward;
  initial_right = vectorcross(forward, (0, 0, 1));
  var_5993f238ab705a35 = var_ccfe5f064404216c + (0, 0, var_87b3c3f0ae593613 * 2);
  var_34382a1b9d766e56 = var_ccfe5f064404216c - (0, 0, var_87b3c3f0ae593613);
  var_24535b0a582d3e57 = var_ccfe5f064404216c + initial_right * var_87b3c3f0ae593613;
  var_7a73dbd9bf08e3fe = var_ccfe5f064404216c - initial_right * var_87b3c3f0ae593613;
  var_47532188380e77d2 = var_ccfe5f064404216c + forward * var_87b3c3f0ae593613;
  var_4afb5c66788e6fba = var_ccfe5f064404216c - forward * var_87b3c3f0ae593613;
  var_eec350c2e1159df8 = trace::sphere_trace(var_ccfe5f064404216c, var_5993f238ab705a35, 10, var_b7fb4f2153c73ee9);
  var_ab68969fb0b89815 = trace::sphere_trace(var_ccfe5f064404216c, var_34382a1b9d766e56, 10, var_b7fb4f2153c73ee9);
  var_13baa33ee6fd8c5e = trace::sphere_trace(var_ccfe5f064404216c, var_24535b0a582d3e57, 10, var_b7fb4f2153c73ee9);
  var_e0b7a4f611d1657d = trace::sphere_trace(var_ccfe5f064404216c, var_7a73dbd9bf08e3fe, 10, var_b7fb4f2153c73ee9);

  if(var_eec350c2e1159df8["hittype"] == "hittype_world") {
    var_5993f238ab705a35 = var_eec350c2e1159df8["position"];
  }

  if(var_ab68969fb0b89815["hittype"] == "hittype_world") {
    var_34382a1b9d766e56 = var_ab68969fb0b89815["position"];
  }

  if(var_13baa33ee6fd8c5e["hittype"] == "hittype_world") {
    var_24535b0a582d3e57 = var_13baa33ee6fd8c5e["position"];
  }

  if(var_e0b7a4f611d1657d["hittype"] == "hittype_world") {
    var_7a73dbd9bf08e3fe = var_e0b7a4f611d1657d["position"];
  }

  var_3d5633c0e865061 = (var_5993f238ab705a35 + var_34382a1b9d766e56) * 0.5;
  var_e41c0dc0ed39b66b = (var_24535b0a582d3e57 + var_7a73dbd9bf08e3fe) * 0.5;
  forward_trace = trace::sphere_trace((var_e41c0dc0ed39b66b[0], var_e41c0dc0ed39b66b[1], var_3d5633c0e865061[2]), var_47532188380e77d2, 10, var_b7fb4f2153c73ee9);
  var_bd70968183869e31 = trace::sphere_trace((var_e41c0dc0ed39b66b[0], var_e41c0dc0ed39b66b[1], var_3d5633c0e865061[2]), var_4afb5c66788e6fba, 10, var_b7fb4f2153c73ee9);

  if(forward_trace["hittype"] == "hittype_world") {
    var_47532188380e77d2 = forward_trace["position"];
    var_aca8b29b03ce9116 = vectordot(forward_trace["normal"], forward);

    if(var_aca8b29b03ce9116 < 0) {
      var_3aaadbaf1ec7803 = vectorNormalize(vectorlerp(forward, forward_trace["normal"], var_aca8b29b03ce9116 * -0.5));
    }
  }

  if(var_bd70968183869e31["hittype"] == "hittype_world") {
    var_4afb5c66788e6fba = var_bd70968183869e31["position"];
  }

  var_2c9e9f0a9a5fe8ce = (var_47532188380e77d2 + var_4afb5c66788e6fba) * 0.5;
  var_e41c0dc0ed39b66b += var_2c9e9f0a9a5fe8ce - var_ccfe5f064404216c;
  return [(var_e41c0dc0ed39b66b[0], var_e41c0dc0ed39b66b[1], var_3d5633c0e865061[2]), var_3aaadbaf1ec7803];
}

function private function_6d09f85d6563b3a0(bundle) {
  var_a54b4b58f70d5d90 = self.origin + anglesToForward(self.owner getgunangles()) * 40;
  loitering_model = spawn("script_model", var_a54b4b58f70d5d90);
  loitering_model endon(#"hash_2d35331c53b7e84a");
  loitering_model endon(#"death");
  loitering_model.var_82cef52e6b226cef = self.origin;
  loitering_model.var_7ee550b53f0a7079 = self.var_7ee550b53f0a7079;
  loitering_model setotherent(self.owner);
  loitering_model.var_30656af96b2ac2a4 = [];
  loitering_model.add_buff = &add_buff;
  loitering_model.remove_buff = &remove_buff;
  loitering_model.owner = self.owner;
  loitering_model.team = self.team;
  loitering_model.angles = self.angles;
  loitering_model.weapon_name = self.weapon_name;
  loitering_model setnonstick(1);
  imageoverride = loitering_model.var_30656af96b2ac2a4.size > 0 ? self.tableinfo.bundle.buffedheadicon : undefined;
  loitering_model.headiconid = entityheadicons::setheadicon_equipment(loitering_model, imageoverride);
  loitering_model.weaponobj = self.weapon_object;
  loitering_model makeentitynomeleetarget();
  scriptmodelsetweapon(loitering_model, loitering_model.weaponobj);
  utility::callsharedfunc(#"jamming_system", #"hash_216d35a250cd860", self);
  self delete();
  loitering_model.var_91c9b1cde1166322 = bundle.smart_seeker_projectile;
  loitering_model.var_8466f11c251ee111 = bundle.var_f026cb3365f95993 ?? 100;
  loitering_model.var_1597e9e61ab05409 = function_40bcb285bd829caf().var_420537fce3d874c3;
  loitering_model.var_dba99861ab7a867 = bundle.var_ce8088a39738aaf2;
  blueprintindex = self.weapon_object.variantid;

  if(blueprintindex > 0) {
    modelname = namespace_de7b719e85d98dcc::function_4854a08f7de8f427(namespace_de7b719e85d98dcc::function_9800c005d17e1d42(bundle, blueprintindex), #"xmodel", "loiter_model");
    loitering_model setModel(modelname);
  } else {
    loitering_model setModel(bundle.smart_seeker_loiter_model);
  }

  loitering_model setCanDamage(1);
  loitering_model thread damage::monitordamage(bundle.var_d0af11749ab2308e ?? 30, "hitequip", &function_16e1c3f278107106, &function_d33d2b3956e4607f);
  loitering_model.var_86aa957ae630982b = 1;
  utility::callsharedfunc(#"jamming_system", #"hash_ca0042e3cac99672", loitering_model, &function_f2fdd019aa1d97a6, &function_655bd8caffa5d850);
  loitering_model sentientpoolmanager::registersentient("Tactical_Static", loitering_model.owner);
  loitering_model thread function_65dcc22f6a64f410();
  loitering_model thread function_6db172297f174188();
  loitering_model setscriptablepartstate(#"loiter_effects", #"visible");
  loitering_model function_7eacf48993cfffe9(bundle);
  var_74b8918d075c659e = bundle.var_8b1182c0e7e6b0c7 ?? 0.2;
  wait var_74b8918d075c659e;
  loitering_model setscriptablepartstate(#"animations", #"hover");
  loitering_model thread function_2b2cddb04f18e269(bundle.var_ecf8f727380702fb ?? 10);
  loitering_model thread function_19e7fbf9b8dd989c();
  loitering_model function_fa7ace8feff35ad2();
  loitering_model.owner.var_47e5ba69c7e77800[loitering_model.owner.var_47e5ba69c7e77800.size] = loitering_model;
  loitering_model.owner callback::add("onPlayerSpawn_destroyEquipment", &function_e648fe7748d3ff9a, loitering_model);
  loitering_model namespace_9d8e359c3b1041e5::function_9b4fb0a03905926d(loitering_model, &function_50059131d1b9b5f7);
  loitering_model.owner weapons::onequipmentplanted(loitering_model, "equip_smart_seeker", &function_16e1c3f278107106);
  utility::function_969f9f5596dba07a(loitering_model, &function_16e1c3f278107106);
}

function private function_970446f188f3c5ac(traceinfo) {
  self notify(#"hash_2d35331c53b7e84a");
  self setscriptablepartstate(#"Destruction", #"Dud");

  if(!traceinfo) {
    playFX(level._effect["smart_seeker_dud_explosion"], self.origin);
  } else {
    upvec = traceinfo["normal"];

    if(abs(upvec[2]) < 0.9) {
      var_c181c49a76d5ff57 = (0, 0, 1);
    } else {
      var_c181c49a76d5ff57 = (1, 0, 0);
    }

    forwardvec = vectorcross(var_c181c49a76d5ff57, upvec);
    playFX(level._effect["smart_seeker_dud_explosion"], traceinfo["position"], forwardvec, upvec);
  }

  self radiusdamagestepped(self.origin, 5, 15, 15, 10, 25, 5, self, "MOD_PROJECTILE", undefined, 0, 1, 0, 0);
  waitframe();

  if(isDefined(self)) {
    self delete();
  }
}

function private function_274eccd5f20234a3() {
  if(level.var_a3139b1cc47b12c6 == gettime()) {
    return level.var_49a4aab5b2f09352;
  }

  return function_77d3f37c5e8631d();
}

function private function_77d3f37c5e8631d() {
  var_c4c5220f222277d2 = function_be0dd53539a68b65(level.grenades);
  level.var_49a4aab5b2f09352 = utility::create_partition(var_c4c5220f222277d2, 500, 1);
  level.var_a3139b1cc47b12c6 = gettime();
  return level.var_49a4aab5b2f09352;
}

function private function_dddff59a21be57ef(target, var_91c9b1cde1166322, var_8466f11c251ee111, targetoffset) {
  target_pos = target.origin + targetoffset;
  var_4afaff7eba049a9b = vectorNormalize(target_pos - self.origin);
  missile = magicbullet(var_91c9b1cde1166322, self.origin, self.origin + vectorNormalize(var_4afaff7eba049a9b), self.owner);
  missile.var_7ee550b53f0a7079 = self.var_7ee550b53f0a7079;
  missile missile_settargetEnt(target, targetoffset);
  missile missile_setflightmodedirect();
  thread function_fc11928444f4b05d(target, self.owner, self.weaponobj);
  missile thread function_1a06a59b7da40cce(target, var_8466f11c251ee111);
  self delete();
}

function private function_fc11928444f4b05d(target, owner, weaponobj) {
  if(!(isDefined(target) && isDefined(owner) && isDefined(weaponobj))) {
    return;
  }

  result = target utility::waittill_any_timeout(2, "death");

  if(result == "timeout") {
    return;
  }

  if(owner) {
    owner thread gamelogic_mp::threadedsetweaponstatbyname(weaponobj, 1, "equipment_destructions");
  }

  if(target.owner) {
    target.owner thread gamelogic_mp::threadedsetweaponstatbyname(weaponobj, 1, "equipment_destroyed_by");
  }
}

function private function_1a06a59b7da40cce(target, var_8466f11c251ee111) {
  self setscriptablepartstate(#"locked_on", #"locked_on");
  self waittill(#"explode", position);
  playsoundatpos(position, "eqp_sat_smart_seeker_drone_exp");

  if(!isDefined(target)) {
    return;
  }

  if(isscriptedai(target)) {
    var_8a6c617436cf9c7 = target getboundshalfsize();
    var_6d6860e3c372ac93 = var_8a6c617436cf9c7[0] + 10;
    var_ceaaf3a3fa856a07 = distance2dsquared(position, target.origin);

    if(var_ceaaf3a3fa856a07 <= var_6d6860e3c372ac93 * var_6d6860e3c372ac93) {
      var_68459296bb01f3f4 = target getcentroid();
      vertical_offset = abs(var_68459296bb01f3f4[2] - position[2]);

      if(vertical_offset < var_8a6c617436cf9c7[2] + 10) {
        target dodamage(var_8466f11c251ee111, position, self.owner, self, "MOD_EXPLOSIVE");
      }
    }

    return;
  }

  character = 1;
  _world = 1;
  glass = 0;
  shotclip = 1;
  item = 1;
  vehicle = 1;
  contents = trace::create_contents(character, _world, glass, shotclip, item, vehicle);
  hit = function_2c3f3b7f8787c0(position, position, 10, contents, [target], "physicsquery_any", undefined, 1);

  if(hit) {
    target dodamage(var_8466f11c251ee111, position, self.owner, self, "MOD_EXPLOSIVE");
  }
}

function private function_698ddc0cfb316355(origin, target) {
  forward = vectorNormalize(target - origin);
  right = vectorNormalize(vectorcross(forward, (0, 0, 1)));
  up = vectorNormalize(vectorcross(right, forward));
  return axistoangles(forward, right, up);
}

function private function_7eacf48993cfffe9(bundle) {
  self notify(#"hash_113fa48fe83dc722");
  self endon(#"hash_113fa48fe83dc722");
  self endon(#"death");
  self.owner endon(#"death_or_disconnect");
  self endon(#"hash_9c0d5bc6e44df933");
  self endon(#"hash_88deafbf231222e5");
  var_a6aa8bbdd657907b = bundle.var_418a90bbdad3b9d5 ?? 180;
  time_to_move = bundle.var_31cab209237ef4e5 ?? 0.351;
  var_db9e33a8831c62c4 = time_to_move * 0.7;
  destination = self.origin + anglesToForward(self.owner getgunangles()) * var_a6aa8bbdd657907b + self.owner getvelocity() * var_db9e33a8831c62c4;
  accel_time = bundle.var_91c9251b3309ab6c ?? 0.0781;
  decel_time = bundle.var_e9f7487cf36e445f ?? 0.21;
  contents = physics_createcontents(["physicscontents_characterproxy", "physicscontents_clipshot", "physicscontents_water", "physicscontents_vehicle", "physicscontents_item", "physicscontents_glass", "physicscontents_trigger"]);
  thread utility::function_a2927c1bbf44f0c8(destination, time_to_move, accel_time, decel_time);
  var_6f028c8b82108f32 = time_to_move * 0.5;
  var_ce52e54947cca3bb = time_to_move - var_6f028c8b82108f32;
  childthread function_55910758d6b4d394(var_6f028c8b82108f32, var_ce52e54947cca3bb);
  endtimems = gettime() + time_to_move * 1000;
  var_351656d23e7fe4c = {};

  if(function_6c6c14686cccb3d0(contents, var_351656d23e7fe4c, self.var_82cef52e6b226cef, self.origin)) {
    thread function_970446f188f3c5ac(var_351656d23e7fe4c.traceinfo);
  }

  while(gettime() < endtimems) {
    waitframe();

    if(self.var_a3dd6a7de0efa18f) {
      self.var_a3dd6a7de0efa18f = 0;
      self notify(#"hash_3292de529f270916");
      waitframe();
      var_a252d0ab31bb2d3f = destination - self.origin;
      var_a252d0ab31bb2d3f = utility::function_6b6c127afa12d17((0, 0, 0), var_a252d0ab31bb2d3f, self.var_27a3cee5a1f6137);
      destination = self.var_8b64287f361f306c + var_a252d0ab31bb2d3f;
      self.origin = self.var_8b64287f361f306c;
      time_to_move = (endtimems - gettime()) * 0.001;
      thread utility::function_a2927c1bbf44f0c8(destination, time_to_move, 0, decel_time);
    }

    if(function_6c6c14686cccb3d0(contents, var_351656d23e7fe4c, self.origin, self.origin)) {
      thread function_970446f188f3c5ac(var_351656d23e7fe4c.traceinfo);
    }
  }
}

function private function_6c6c14686cccb3d0(contents, var_351656d23e7fe4c, starttrace, endtrace) {
  var_ab3e1c6b6c053625 = trace::sphere_trace_get_all_results(starttrace, endtrace, 10, [self, self.owner], contents);
  has_debug = isDefined(var_ab3e1c6b6c053625[#"debugdata"]) + isDefined(var_ab3e1c6b6c053625[var_ab3e1c6b6c053625.size - 1]["type"]);

  for(i = 0; i < var_ab3e1c6b6c053625.size - has_debug; i++) {
    traceinfo = var_ab3e1c6b6c053625[i];

    switch (traceinfo["hittype"]) {
      case #"hash_d84d255da86c9bed":
        var_351656d23e7fe4c.traceinfo = traceinfo;
        return true;
      case #"hash_c9ca635313f9bc38":
        var_22439a906d5c677d = traceinfo["entity"];

        if(!issubstr(var_22439a906d5c677d.code_classname, "trigger")) {
          var_351656d23e7fe4c.traceinfo = traceinfo;
          return true;
        }

        if(var_22439a906d5c677d.script_noteworthy === "portal_grenade_catcher") {
          var_22439a906d5c677d notify(#"portal", self);
          return false;
        }

        break;
      default:
        break;
    }
  }

  return false;
}

function private function_55910758d6b4d394(resettime, delay) {
  self notify(#"hash_fa3b806827bb4772");
  self endon(#"hash_fa3b806827bb4772");
  wait delay;
  var_2ae05ee64f07451c = self.angles[0];
  var_78f611a070817dab = var_2ae05ee64f07451c > 180 ? 360 : 0;
  timepassed = 0;

  while(true) {
    timepassed += level.framedurationseconds;
    lerpfraction = timepassed / resettime;

    if(lerpfraction < 1) {
      var_745a86df164b2f25 = math::lerp(var_2ae05ee64f07451c, var_78f611a070817dab, lerpfraction);
      self.angles = (var_745a86df164b2f25, self.angles[1], self.angles[2]);
    } else {
      self.angles = (0, self.angles[1], self.angles[2]);
      return;
    }

    waitframe();
  }
}

function function_639c118d7e0a7160(var_8b64287f361f306c, var_27a3cee5a1f6137) {
  self.var_a3dd6a7de0efa18f = 1;
  self.var_8b64287f361f306c = var_8b64287f361f306c;
  self.var_27a3cee5a1f6137 = var_27a3cee5a1f6137;
}

function private function_2b2cddb04f18e269(var_f14b50f7e9ed84f0) {
  self notify(#"hash_73105b7fd2b46de3");
  self endon(#"hash_73105b7fd2b46de3");
  self endon(#"death");
  self.owner endon(#"death_or_disconnect");
  self endon(#"hash_88deafbf231222e5");

  while(true) {
    self rotateYaw(360, var_f14b50f7e9ed84f0);
    wait var_f14b50f7e9ed84f0;
  }
}

function private function_60b52d62b5b116cc(targetoverride) {
  bundle = equipment_mp::function_c90a9aa89b223dd7("equip_smart_seeker");
  target = targetoverride ?? self.var_e99de523bf045777;
  targetoffset = (0, 0, 0);

  foreach(offsetdata in bundle.var_a4ba273564ead162) {
    if(offsetdata.grenadeweapon == target.weapon_object.basenamehash) {
      targetoffset += (0, 0, 1) * anglestoup(target.angles) * (offsetdata.upoffset ?? 0);
      break;
    }
  }

  foreach(offsetdata in bundle.var_601de361992001be) {
    if(offsetdata.weaponname == target.streakinfo.weaponname) {
      targetoffset += (0, 0, 1) * anglestoup(target.angles) * (offsetdata.upoffset ?? 0);
      break;
    }
  }

  if(targetoffset == (0, 0, 0) && isscriptedai(target)) {
    foreach(offsetdata in bundle.var_4c4800609974e552) {
      if(isstartstr(target.subclass, offsetdata.subclass)) {
        targetoffset += (0, 0, 1) * anglestoup(target.angles) * (offsetdata.upoffset ?? 0);
        break;
      }
    }

    if(targetoffset == (0, 0, 0)) {
      targetoffset = (0, 0, target getboundshalfsize()[2]);
    }
  }

  return targetoffset;
}

function private function_65dcc22f6a64f410() {
  self notify(#"hash_1abc755ce758ab44");
  self endon(#"hash_1abc755ce758ab44");
  self endon(#"death");
  self.owner endon(#"death_or_disconnect");
  self endon(#"hash_9c0d5bc6e44df933");

  while(true) {
    if(!self.isjammed && self.var_e99de523bf045777 && !self.var_e99de523bf045777.isdestroyed) {
      self notify(#"hash_88deafbf231222e5");
      bundle = equipment_mp::function_c90a9aa89b223dd7("equip_smart_seeker");
      targetoffset = function_60b52d62b5b116cc();
      var_c00222e77932e298 = function_698ddc0cfb316355(self.origin, self.var_e99de523bf045777.origin + targetoffset);
      var_26bbef08a6cd6ea1 = bundle.var_b8c5916339260730 ?? 0.332;
      self rotateTo(var_c00222e77932e298, var_26bbef08a6cd6ea1, bundle.var_b9c194263bb16279 ?? 0, bundle.var_89ee30bd4f75edb2 ?? 0);
      entityheadicons::setheadicon_deleteicon(self.headiconid);
      self.headiconid = undefined;
      self.owner.var_47e5ba69c7e77800 = utility::function_d751969553a4bddd(self.owner.var_47e5ba69c7e77800, self);
      self setscriptablepartstate(#"animations", #"wings_close");
      self setscriptablepartstate(#"loiter_effects", #"hidden");
      wait var_26bbef08a6cd6ea1;

      if(!self.isjammed && self.var_e99de523bf045777) {
        thread function_ed1d4d3882c30d0f(self.var_e99de523bf045777, bundle, targetoffset);
        return;
      } else {
        self.var_e99de523bf045777 = undefined;
        self setscriptablepartstate(#"animations", #"hover");
        self setscriptablepartstate(#"loiter_effects", #"visible");
        thread function_2b2cddb04f18e269(bundle.var_ecf8f727380702fb ?? 10);
      }
    }

    waitframe();
  }
}

function private function_d33d2b3956e4607f(damage_data) {
  return damage_data.damage;
}

function private function_e648fe7748d3ff9a(var_2989ee6003bd55ec, var_c71b92231d4c6595) {
  callback::remove("onPlayerSpawn_destroyEquipment", &function_e648fe7748d3ff9a, var_c71b92231d4c6595);
  var_c71b92231d4c6595 function_16e1c3f278107106(undefined);
}

function function_16e1c3f278107106(damage_data) {
  if(self.isdying) {
    return;
  }

  utility::callsharedfunc(#"jamming_system", #"hash_216d35a250cd860", self);

  if(isDefined(damage_data) && isDefined(damage_data.attacker)) {
    attackingplayer = function_e74fc496c6756ae7(damage_data.attacker, self);

    if(isDefined(attackingplayer) && player_utility::playersareenemies(self.owner, attackingplayer)) {
      attackingplayer thread points::doscoreevent(#"hash_e789a973b4965424", damage_data.objweapon);
    }
  }

  if(self.owner.var_47e5ba69c7e77800.size && isDefined(self.owner)) {
    self.owner.var_47e5ba69c7e77800 = utility::function_d751969553a4bddd(self.owner.var_47e5ba69c7e77800, self);
  }

  if(!isDefined(self)) {
    return;
  }

  self setscriptablepartstate(#"loiter_effects", #"hidden", 1);
  self setscriptablepartstate(#"Destruction", #"exploding", 1);
  entityheadicons::setheadicon_deleteicon(self.headiconid);
  self.headiconid = undefined;
  self notify(#"death");
  self.isdying = 1;
  waitframe();

  if(self) {
    self delete();
  }
}

function private function_e74fc496c6756ae7(attacker, instance) {
  attackingplayer = undefined;

  if(isPlayer(attacker)) {
    attackingplayer = attacker;
  } else if(isPlayer(attacker.owner)) {
    attackingplayer = attacker.owner;
  }

  if(!(isDefined(attackingplayer) && isDefined(instance.owner))) {
    return;
  }

  if(weapons::friendlyfirecheck(instance.owner, attackingplayer)) {
    return attackingplayer;
  }
}

function private function_753eb77124bd45ad(hackeffect, attacker) {
  loitering_model = self;

  if(hackeffect.var_30e7de3d76d5a085) {
    loitering_model.owner thread equipment_utility::function_364a1a0e0c018518(loitering_model.equipmentref, #"stolen_hacked");
    loitering_model notify(#"hash_9c0d5bc6e44df933");
    loitering_model.owner.var_47e5ba69c7e77800 = utility::function_d751969553a4bddd(loitering_model.owner.var_47e5ba69c7e77800, loitering_model);
    loitering_model.owner callback::remove("onPlayerSpawn_destroyEquipment", &function_e648fe7748d3ff9a, loitering_model);
    loitering_model setscriptablepartstate(#"hacked", #"stolen", 0);
    loitering_model equipment_mp::hackequipment(attacker, hackeffect.var_fe6111ff085b2063);
    loitering_model setscriptablepartstate(#"loiter_lights", #"update_for_new_owner", 0);

    if(!isDefined(attacker.var_47e5ba69c7e77800)) {
      attacker.var_47e5ba69c7e77800 = [];
    }

    attacker.var_47e5ba69c7e77800[attacker.var_47e5ba69c7e77800.size] = loitering_model;
    attacker callback::add("onPlayerSpawn_destroyEquipment", &function_e648fe7748d3ff9a, loitering_model);
    loitering_model thread function_65dcc22f6a64f410();
    loitering_model thread function_6db172297f174188();
  }
}

function private function_50059131d1b9b5f7(empstruct) {
  self dodamage(self.maxhealth, self.origin, empstruct.attacker);
}

function private add_buff(params) {
  if(isarray(self.var_30656af96b2ac2a4)) {
    self.var_30656af96b2ac2a4[self.var_30656af96b2ac2a4.size] = params.combatlink;

    if(!self.var_2695e71ddf32816c[params.combatlink.owner getentitynumber()]) {
      basepoints = rank::getscoreinfovalue(#"hash_1e0024b349f80d1c") ?? 0;
      params.combatlink.owner thread points::doscoreevent(#"hash_1e0024b349f80d1c", params.combatlink.weapon_object, basepoints * params.combatlink.var_352099d9d2836866);

      if(!isDefined(self.var_2695e71ddf32816c)) {
        self.var_2695e71ddf32816c = [];
      }

      self.var_2695e71ddf32816c[params.combatlink.owner getentitynumber()] = 1;
    }

    if(params.combatlink.owner != self.owner && !self.var_2b2f786d6b12c032) {
      self.owner thread points::doscoreevent(#"hash_25e1629f3588e56f", params.combatlink.weapon_object);
      self.var_2b2f786d6b12c032 = 1;
    }

    if(self.var_30656af96b2ac2a4.size == 1) {
      bundle = equipment_mp::function_c90a9aa89b223dd7("equip_smart_seeker");

      if(isDefined(self.headiconid) && isDefined(bundle.buffedheadicon)) {
        setheadiconimage(self.headiconid, bundle.buffedheadicon, 1);
      }

      self.var_43b23ff1f20921af = 1;
      self.var_2013887cc06524c9 = params.bundle.var_92bbde266b6943a9 ?? 300;
    }
  }
}

function private remove_buff(params) {
  if(isarray(self.var_30656af96b2ac2a4)) {
    if(arraycontains(self.var_30656af96b2ac2a4, params.combatlink)) {
      self.var_30656af96b2ac2a4 = arrayremove(self.var_30656af96b2ac2a4, params.combatlink);

      if(self.var_30656af96b2ac2a4.size <= 0) {
        if(isDefined(self.headiconid) && isDefined(level.gamemodebundle.var_b96d2dfbabc4742d)) {
          setheadiconimage(self.headiconid, level.gamemodebundle.var_b96d2dfbabc4742d, 1);
        }

        self.var_43b23ff1f20921af = undefined;
        self.var_2013887cc06524c9 = undefined;
      }
    }
  }
}

function private function_f2fdd019aa1d97a6(var_ec45da65f08b7543) {
  var_ec45da65f08b7543 setscriptablepartstate(#"jammed", #"on", 0);
  var_ec45da65f08b7543.isjammed = 1;
}

function private function_655bd8caffa5d850(var_ec45da65f08b7543) {
  var_ec45da65f08b7543 setscriptablepartstate(#"jammed", #"off", 0);
  var_ec45da65f08b7543.isjammed = undefined;
}

function function_d9c6bb8e07645f91(trophytarget) {
  if(trophytarget.equipmentref == "equip_smart_seeker") {
    return 1;
  }

  if(trophytarget.bundle.var_f69a3e88b8ed87f) {
    return 1;
  }
}

function private function_fa7ace8feff35ad2() {
  self.trophycharges = 1;
  self.var_a09a369201eaecdc = spawn("script_model", self.origin);
  self.var_a09a369201eaecdc.killcament = self;
  self.var_a09a369201eaecdc.owner = self.owner;
  self.var_a09a369201eaecdc.team = self.team;
  self.var_a09a369201eaecdc setotherent(self.owner);
  self.var_a09a369201eaecdc setentityowner(self.owner);
  bundle = equipment_mp::function_c90a9aa89b223dd7("equip_smart_seeker");
  self.var_a09a369201eaecdc setModel(bundle.smart_seeker_trophy_explosion);
  thread utility::delete_on_death(self.var_a09a369201eaecdc, 1);
  var_e5d7add6dd9a6077 = [ &function_d9c6bb8e07645f91, &trophy_system::trophy_checkignorelist];
  thread trophy_system::trophy_watchprotection(bundle.var_f92b73d9dfcd0b86 ?? 0, bundle.var_81972a3b6f30ae3d ?? 120, &function_62d7dc968a149042, &function_9f1320feb6efb058, var_e5d7add6dd9a6077);
}

function private function_62d7dc968a149042() {
  return self.trophycharges > 0;
}

function private function_9f1320feb6efb058(trophytarget) {
  function_d6d321111ebbbfdf(trophytarget);
  self.trophycharges--;

  if(self.trophycharges <= 0) {
    thread function_16e1c3f278107106(undefined);
  }
}

function private function_b8be01cfffd2b0dc(trophytarget) {
  if(!isPlayer(trophytarget.owner)) {
    return;
  }

  if(damagefeedback::isusingstackablehitmarker()) {
    trophytarget.owner damagefeedback::updatedamagefeedback("hitsmartseekertrophysystem", undefined, undefined, undefined, undefined, undefined, undefined, undefined, undefined, undefined, undefined, 2);
    return;
  }

  trophytarget.owner damagefeedback::updatedamagefeedback("hitsmartseekertrophysystem");
}

function private function_d6d321111ebbbfdf(trophytarget) {
  trophytarget setCanDamage(0);
  trophytarget stopsounds(0);
  function_9d896fcffb545eac(trophytarget);

  if(self.owner) {
    self.owner thread gamelogic_mp::threadedsetweaponstatbyname(self.weaponobj, 1, "equipment_destructions");
    self.owner thread points::doscoreevent(#"smart_seeker_trophy_defense", self.weaponobj);
  }

  function_b8be01cfffd2b0dc(trophytarget);

  if(trophytarget.owner) {
    trophytarget.owner thread gamelogic_mp::threadedsetweaponstatbyname(self.weaponobj, 1, "equipment_destroyed_by");
  }

  if(!trophytarget equipment_mp::ondestroyedbytrophy()) {
    trophytarget delete();
  }
}

function private function_9d896fcffb545eac(trophytarget) {
  self.var_a09a369201eaecdc dontinterpolate();
  self.var_a09a369201eaecdc.origin = vectorlerp(trophytarget.origin, self.origin, 0.2);
  self.var_a09a369201eaecdc.angles = combineangles(vectortoangles(self.origin - self.var_a09a369201eaecdc.origin), (-90, 0, 0));
  self.var_a09a369201eaecdc setscriptablepartstate(#"explosion", #"explode", 0);
}