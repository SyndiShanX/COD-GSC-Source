/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_181ba8799645c574.gsc
**********************************************/

#using scripts\common\ai\ai_spawn_director;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\gametypes\ob;

#namespace namespace_83cda125ae2647eb;

function private autoexec __init__system__() {
  system::register(#"hash_635c0e94097aca5e", undefined, &function_7cf8dacb278a2665, &function_b6be002ded91274c);
}

function private function_7cf8dacb278a2665() {
  if(!function_9768dd1eafa64e71()) {
    return;
  }

  setDvar(@ "hash_7d1696adf147e214", 1);
}

function private function_b6be002ded91274c() {
  if(!function_9768dd1eafa64e71()) {
    return;
  }

  utility::flag_wait("ai_spawn_director_create_script_processed");
  var_f045c089c398b5ab = [{
    #aitype: "sat_spawner_zombie_base_ob", #weight: 3
  }, {
    #aitype: "sat_spawner_zombie_base_armored_heavy_ob", #weight: 2
  }, {
    #aitype: "sat_spawner_zombie_base_toxic_ob", #weight: 1
  }];
  level.var_eca319d5d9b0a595 = [];
  total_weight = 0;

  foreach(config in var_f045c089c398b5ab) {
    total_weight += config.weight;
    level.var_eca319d5d9b0a595[total_weight - 1] = config.aitype;
  }

  level.var_f870b04704edf90 = total_weight;
  level callback::add(#"on_ai_killed", &function_8c5e06ee1e60aeb7);
  var_ba91a5068bf4af4b = function_3d653c10296f0b1b(1, 0);

  foreach(requestid in var_ba91a5068bf4af4b) {
    if(!isDefined(level.var_a20b02d86621e9ed[requestid])) {
      level.var_a20b02d86621e9ed[requestid] = [];
    }

    ai_spawn_director::function_a49c35b72d6b6fea(requestid, &function_57f3e9c1e99f430f);
  }
}

function private function_9768dd1eafa64e71() {
  var_7dbce83bf4246104 = ob::function_8e85a31e9afefe86();

  if(level.var_a67a07be9f1df1cc || var_7dbce83bf4246104.var_aab22481530ff9ff) {
    return 0;
  }

  return getdvarint(@ "hash_af9c490242b10d51", 1);
}

function private function_74159603fda2c3da(zoneindex, location) {
  var_a489514894de55fa = "zombie_rebirth_update_zone_tags_" + zoneindex;
  level notify(var_a489514894de55fa);
  level endon(var_a489514894de55fa);
  wait 5;

  if(!getdvarint(@ "hash_466d098eed7d3d9f", 0)) {
    zone = function_b413557ed93d136f(location);

    if(zone.var_20d6d0656474ee79) {
      function_2a814d41ec6b9609(zoneindex, "ob_zombie_ambient", 0);
      function_2a814d41ec6b9609(zoneindex, "ob_zombie_encounter_dense", 0);
      function_2a814d41ec6b9609(zoneindex, "ob_merc_ambient", 1);
    } else {
      function_2a814d41ec6b9609(zoneindex, "ob_zombie_ambient", 1);
      function_2a814d41ec6b9609(zoneindex, "ob_zombie_encounter_dense", 1);
      function_2a814d41ec6b9609(zoneindex, "ob_merc_ambient", 0);
    }

    return;
  }

  subzones = function_6978793539ff1cb4(zoneindex);

  foreach(subzone in subzones) {
    if(subzone.var_20d6d0656474ee79) {
      function_5866063fb64cf1a9(zoneindex, subzone.subzoneindex, "ob_zombie_ambient", 0);
      function_5866063fb64cf1a9(zoneindex, subzone.subzoneindex, "ob_zombie_encounter_dense", 0);
      function_5866063fb64cf1a9(zoneindex, subzone.subzoneindex, "ob_merc_ambient", 1);
      continue;
    }

    function_5866063fb64cf1a9(zoneindex, subzone.subzoneindex, "ob_zombie_ambient", 1);
    function_5866063fb64cf1a9(zoneindex, subzone.subzoneindex, "ob_zombie_encounter_dense", 1);
    function_5866063fb64cf1a9(zoneindex, subzone.subzoneindex, "ob_merc_ambient", 0);
  }
}

function private function_57f3e9c1e99f430f(requestid, userdata, data) {
  if(data.var_31f1157b8eb69ad0) {
    function_ef57f478f96b050c(requestid, 0);
    var_5f62d2f1c3725618 = function_9b649316adcccbaa(requestid);

    if(var_5f62d2f1c3725618) {
      var_3200a41b4c82a035 = function_92feb781f39c229(var_5f62d2f1c3725618.origin, var_5f62d2f1c3725618.radius);

      foreach(zone in var_3200a41b4c82a035) {
        zone_index = zone.zoneindex;
        function_2a814d41ec6b9609(zone_index, #"Dirty", 1);
        level thread function_74159603fda2c3da(zone_index, zone.midpoint);
      }
    }
  }
}

function private function_d73581a154790360(groupid, data, agent, ai_data) {
  spawn_anim_alias = ["spawn_fast", "spawn_hop"];

  if(isDefined(level.var_16f375d1b0d1c224)) {
    var_b1fe441e7c4022bc = {
      #angles: agent.angles, #origin: agent.origin
    };
    thread[[level.var_16f375d1b0d1c224]](agent, var_b1fe441e7c4022bc, spawn_anim_alias);
  }
}

function private function_a12005f19857de2c(groupid, zoneindex) {
  assert(level.var_184e40f27076d3ef[zoneindex] == groupid);
  level.var_184e40f27076d3ef[zoneindex] = undefined;
}

function private function_9e1c5c6eb0765dd1(origin) {
  zone_index = function_93c626f0d446b575(origin);

  if(!isDefined(zone_index)) {
    return;
  }

  if(!isDefined(level.var_184e40f27076d3ef)) {
    level.var_184e40f27076d3ef = [];
  }

  group_id = level.var_184e40f27076d3ef[zone_index];

  if(!isDefined(group_id)) {
    group_id = ai_spawn_director::function_e19f6a00c4bb7490("rebirth_zombie" + zone_index, 0, 1, 1, 0, 1, 1);

    if(isDefined(group_id)) {
      zone_info = function_b413557ed93d136f(origin);
      var_8570c1dcb641f966 = min(zone_info.halfsize[0], zone_info.halfsize[1]);
      function_1ac3703e7bc56a8(group_id, zone_info.midpoint, var_8570c1dcb641f966);
      level.var_184e40f27076d3ef[zone_index] = group_id;
      ai_spawn_director::function_35aa3b1d92cd8207("OnSpawned", group_id, &function_d73581a154790360);
      ai_spawn_director::function_35aa3b1d92cd8207("Shutdown", group_id, &function_a12005f19857de2c, zone_index);
    }
  }

  return group_id;
}

function private function_343ffbeda0e05ccb() {
  var_53bb5308f78d6246 = randomint(level.var_f870b04704edf90);

  foreach(weight, aitype in level.var_eca319d5d9b0a595) {
    if(var_53bb5308f78d6246 <= weight) {
      return aitype;
    }
  }
}

function private function_122249710c4ea897(origin, angles, delay = 1) {
  wait delay;
  origin = getclosestpointonnavmesh(origin);

  if(!origin) {
    return;
  }

  group_id = function_9e1c5c6eb0765dd1(origin);

  if(!isDefined(group_id)) {
    return;
  }

  aitype = function_343ffbeda0e05ccb();
  ai_spawn_director::function_9893a28f1d682a28(group_id, aitype, origin, angles, undefined, undefined, undefined, "team_hundred_ninety");
}

function private function_8c5e06ee1e60aeb7(params) {
  agent = self;

  if(agent.var_b6fba264632f0984 == "despawn") {
    return;
  }

  if(agent.unittype == "soldier") {
    delay = params.smeansofdeath == "MOD_EXECUTION" ? 3 : 1;
    level thread function_122249710c4ea897(agent.origin, agent.angles, delay);
  }
}