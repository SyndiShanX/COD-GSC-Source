/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5359d8d3d7aecb9.gsc
*********************************************/

#using script_169d47bdecd29782;
#using scripts\mp\agents\agent_utils.gsc;
#using script_44d041e3f6378fc4;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\asm\shared\mp\utility;
#using scripts\common\ai\ai_spawn_director;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\mp\supers;
#using scripts\mp\weapons;

#namespace portal_summon;

function private autoexec main() {
  level callback::add(#"register_super", &register);
}

function private register(params) {
  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_portal_summon");

  if(!bundle) {
    return;
  }

  weapons::registerusedcallback("super_portal_summon", &function_159b933384f8d622);
  disconnect_event_aggregator::function_f460203966e88ab0(&function_afb772a4db682a6c);

  if(bundle.portal_summon_zombie_spawn_fx) {
    level._effect["portal_summon_zombie_spawn_fx"] = loadfxasset(bundle.portal_summon_zombie_spawn_fx);
  }

  function_cf39697d041e4ecc();
}

function private function_afb772a4db682a6c(player) {}

function private function_159b933384f8d622(grenade) {
  self endon(#"disconnect");
  level endon(#"game_ended");

  if(!level.var_698bcc17c5938371) {
    supers_mp::registersuperextraweapon("super_portal_summon", grenade.weapon_name);
    level.var_698bcc17c5938371 = grenade.weapon_object;
  }

  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_portal_summon");
  thread function_c8d7e43b9edf1252(grenade, bundle);
  thread function_479db123902e6b1(grenade, bundle);
}

function private function_479db123902e6b1(grenade, bundle) {
  self endon(#"disconnect");
  level endon(#"game_ended");
  grenade endon(#"explode");
  grenade waittill(#"missile_stuck");
  var_ce3fa8460b0ae09 = grenade.origin;
  var_3b000199ffe11596 = grenade.angles;
  grenade delete();
  function_8ad36b9f50d770db(bundle, var_ce3fa8460b0ae09, var_3b000199ffe11596);
}

function private function_c8d7e43b9edf1252(grenade, bundle) {
  self endon(#"disconnect");
  level endon(#"game_ended");
  grenade endon(#"missile_stuck");
  grenade waittill(#"explode", position);
  function_8ad36b9f50d770db(bundle, position, (0, 0, 0));
}

function private function_8ad36b9f50d770db(bundle, var_ce3fa8460b0ae09, var_3b000199ffe11596) {
  if(bundle.var_8b9eade13fbfb044 && !callback::exists(#"hash_c01295ba6fceedef", &cancel)) {
    callback::add(#"hash_c01295ba6fceedef", &cancel);
  }

  function_84560a1d7ac2ea35(bundle, var_ce3fa8460b0ae09, var_3b000199ffe11596);
}

function private cancel(params) {
  self notify(#"cancel_zombie_spawn");

  if(self.var_b562a726984a1caf.size > 0) {
    foreach(zombie in self.var_b562a726984a1caf) {
      zombie notify(#"cancel_zombie_spawn");
      zombie thread agent_utils::despawnagent();
    }

    self.var_b562a726984a1caf = undefined;
  }

  if(self.var_dbb0c80988138d18.size > 0) {
    foreach(groupid in self.var_dbb0c80988138d18) {
      ai_spawn_director::function_d15a5427eec4ebe3(groupid);
    }
  }

  function_eec75f65b0af0595();
}

function private function_eec75f65b0af0595() {
  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_portal_summon");

  if(bundle.var_8b9eade13fbfb044 && (!isDefined(self.var_b562a726984a1caf) || self.var_b562a726984a1caf.size == 0) && callback::exists(#"hash_c01295ba6fceedef", &cancel)) {
    callback::remove(#"hash_c01295ba6fceedef", &cancel);
  }
}

function private function_5e3e0df18122335a(sparams) {
  if(isPlayer(self.owner)) {
    player = self.owner;

    if(!isDefined(player.var_5a95deaf729b5f6a) || gettime() - player.var_5a95deaf729b5f6a > 1000) {
      player.var_5a95deaf729b5f6a = gettime();
      player utility::callsharedfunc(#"player", #"doscoreevent", #"super_portal_summon_damage");
    }
  }
}

function private function_caa912d55ef6f3ee(dmgstruct) {
  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_portal_summon");

  if(isPlayer(dmgstruct.eattacker) && bundle.var_2e5558958b690224) {
    dmgstruct.idamage *= 1 - bundle.var_2e5558958b690224;
  } else if(isai(dmgstruct.eattacker) && bundle.var_4b5113fc786f8a6d) {
    dmgstruct.idamage *= 1 - bundle.var_4b5113fc786f8a6d;
  }

  return dmgstruct.idamage;
}

function private function_84560a1d7ac2ea35(bundle, var_309634b8ff5bd84d, var_e781f5c2918c6bfd) {
  self endon(#"cancel_zombie_spawn");
  var_d104c74d459b0076 = bundle.var_a393644d390ddb25 ?? "sat_spawner_zombie_base_ob";
  var_48e1d25413f7dcf3 = utility::callsharedfunc("super_portal_summon", #"hash_b670f3895a269ae") ?? 0;
  var_6ccca83457ad863 = (bundle.var_b3c4d8d506a0734d ?? 3) + var_48e1d25413f7dcf3;
  delayspawn = bundle.var_50cccc5f7115fc8a ?? 0.5;

  if(!isDefined(self.var_dbb0c80988138d18)) {
    self.var_dbb0c80988138d18 = [];
  }

  var_28c9a72918297159 = ai_spawn_director::function_e19f6a00c4bb7490("portal_summon", 0, 1, 1, 0, 3);
  self.var_dbb0c80988138d18[self.var_dbb0c80988138d18.size] = var_28c9a72918297159;
  ai_spawn_director::function_35aa3b1d92cd8207("OnSpawned", var_28c9a72918297159, &function_24bb5c2aa0708efb, {
    #bundle: bundle, #owner: self
  });
  ai_spawn_director::function_35aa3b1d92cd8207("Shutdown", var_28c9a72918297159, &function_d70e6f9cbc66828, {
    #owner: self
  });

  if(!isDefined(self.var_b562a726984a1caf)) {
    self.var_b562a726984a1caf = [];
  }

  var_5a69639ec646a5c7 = function_dc62f3350a2eaec0(var_309634b8ff5bd84d, bundle);

  if(!var_5a69639ec646a5c7) {
    utility::callsharedfunc(#"hud", #"showerrormessage", %"hash_1dcdd2de6918fb96");
    return;
  }

  for(i = 0; i < var_6ccca83457ad863; i++) {
    thread function_fcc576ce75ae207c(bundle, var_5a69639ec646a5c7, var_d104c74d459b0076, var_e781f5c2918c6bfd, var_28c9a72918297159);

    if(delayspawn != 0) {
      wait delayspawn;
    }
  }
}

function private function_fcc576ce75ae207c(bundle, var_5a69639ec646a5c7, var_d104c74d459b0076, var_e781f5c2918c6bfd, var_28c9a72918297159) {
  var_421cc30f6a4982bc = function_b05807ce92839dcc(bundle, var_5a69639ec646a5c7);

  if(!isDefined(var_421cc30f6a4982bc)) {
    utility::callsharedfunc(#"hud", #"showerrormessage", %"hash_1dcdd2de6918fb96");
    return;
  }

  ai_spawn_director::function_9893a28f1d682a28(var_28c9a72918297159, var_d104c74d459b0076, var_421cc30f6a4982bc, var_e781f5c2918c6bfd, 1, 0, 1, self.team);
}

function private function_24bb5c2aa0708efb(groupid, userdata, zombie, agentindex) {
  bundle = userdata.bundle;
  awarenessrange = bundle.var_d99b4f3a0b79655e ?? 1000;
  var_e5a73c1793d4b10b = bundle.var_b58a5e05269a4df7 ?? 1;
  var_7652310eb4366003 = userdata.owner utility::callsharedfunc("super_portal_summon", #"hash_d3766d9fcce3bda0") ?? 0;
  var_eeb3130c678a2e86 = (userdata.owner.var_f6ce3f6c3c2ead86.bundle.var_88b5ad64969f625d ?? bundle.portal_summon_duration) + var_7652310eb4366003;
  var_a61d2045b3158ad5 = bundle.var_acee750829181180 ?? "spawn_fast";
  var_8670cc80f42dba7 = userdata.owner.var_f6ce3f6c3c2ead86.bundle.var_2c3f6969e027207e ?? bundle.var_461abc728345e970;
  var_790754450bafbc7a = bundle.var_447c56a3560f3583;
  var_c74b2d3be28f1c68 = bundle.var_afbdf3527c2f0767;
  var_cca60b6d4ad007d3 = bundle.var_6b2af5a9ea869503;

  if(var_8670cc80f42dba7) {
    zombie function_ff61319339239987(var_8670cc80f42dba7);
  }

  zombie zombie_utils::function_c2cee1190760989c(userdata.owner, {
    #state: var_c74b2d3be28f1c68, #part: var_790754450bafbc7a
  });
  zombie function_fa32376aaa88a7a2(zombie.origin, awarenessrange);
  zombie disableaimassist();
  zombie.owner = userdata.owner;
  zombie.superref = "super_portal_summon";
  zombie.var_a13bed1ac47e1b2c = 1;
  zombie.var_914a5379b8e8fd3 = 1;
  zombie.glgrenadeparent = level.var_698bcc17c5938371;
  userdata.owner.var_b562a726984a1caf[userdata.owner.var_b562a726984a1caf.size] = zombie;

  if(bundle.var_67863b607738daa3) {
    zombie callback::add(#"hash_2f7a081cd065e655", &function_5e3e0df18122335a);
  }

  if(var_cca60b6d4ad007d3) {
    zombie thread function_f848eaa54ccdfcf2(var_cca60b6d4ad007d3);
  }

  userdata.owner function_910e694562b42378(bundle);
  portal = undefined;

  if(var_e5a73c1793d4b10b) {
    portal = spawn_portal(bundle, zombie.origin, zombie.angles);
    zombie thread function_1219854a4dd5a984(bundle);
    zombie function_664eafc84079325(zombie.origin, zombie.angles, var_a61d2045b3158ad5);
  }

  if(isalive(zombie)) {
    zombie thread function_571e67e590f56d20(var_eeb3130c678a2e86);

    if(!userdata.owner.var_95443dd25a6d1b11) {
      var_1df01cf4a4ef56c = userdata.owner utility::callsharedfunc("super_portal_summon", #"hash_84ff6629a1de214f");

      if(var_1df01cf4a4ef56c) {
        userdata.owner thread function_e971fff44e858af(var_1df01cf4a4ef56c);
      }
    }
  }

  if(portal) {
    portal freescriptable();
  }
}

function private function_e971fff44e858af(var_1df01cf4a4ef56c) {
  self endon(#"death", #"disconnect");
  self.var_95443dd25a6d1b11 = 1;
  interval = var_1df01cf4a4ef56c.var_92d24e2de2ca0e17;
  radius = var_1df01cf4a4ef56c.var_6174db9417f986c0;
  chance = var_1df01cf4a4ef56c.var_7989887dcf5d9dda;
  maxtier = var_1df01cf4a4ef56c.var_6aec29c1e92657e8;
  duration = var_1df01cf4a4ef56c.var_e72bba8c3cbce14e;

  while(self.var_b562a726984a1caf.size > 0) {
    function_c744114206616112(duration, radius, chance, maxtier);
    wait interval;
  }

  self.var_95443dd25a6d1b11 = undefined;
}

function private function_c744114206616112(duration, radius, chance, maxtier) {
  validenemies = function_f332faff97e9cbed(self.var_b562a726984a1caf, radius, maxtier);

  foreach(enemy in validenemies) {
    if(!utility::percent_chance(chance)) {
      continue;
    }

    enemy zombie_utils::function_c2cee1190760989c(self);
    enemy.var_a13bed1ac47e1b2c = 1;
    enemy.var_914a5379b8e8fd3 = 1;
    enemy thread function_571e67e590f56d20(duration);
  }
}

function private function_f332faff97e9cbed(zombies, radius, maxtier) {
  validenemies = [];

  foreach(zombie in zombies) {
    if(!isalive(zombie)) {
      continue;
    }

    nearbyenemies = getaiarrayinradius(zombie.origin, radius);

    foreach(enemy in nearbyenemies) {
      if(enemy zombie_utils::function_bf1464d09f4e4b40()) {
        continue;
      }

      if(enemy.team == self.team) {
        continue;
      }

      var_71532117d2a8f5cc = enemy namespace_56c17948148b183f::function_93ea8042dfa88681();

      if(!var_71532117d2a8f5cc || var_71532117d2a8f5cc > maxtier) {
        continue;
      }

      if(enemy.subclass == "dawg" || enemy.unittype == "juggernaut") {
        continue;
      }

      validenemies = arraycombineunique(validenemies, [enemy]);
    }
  }

  return validenemies;
}

function private function_910e694562b42378(bundle) {
  self playsoundevent(bundle.var_465f82c8935cd783);
  self playsoundevent(bundle.var_8f2f18b91b3d7882);
}

function private function_d70e6f9cbc66828(groupid, userdata) {
  if(userdata.owner) {
    userdata.owner.var_dbb0c80988138d18 = arrayremove(userdata.owner.var_dbb0c80988138d18, groupid);

    if(userdata.owner.var_dbb0c80988138d18.size == 0) {
      userdata.owner.var_dbb0c80988138d18 = undefined;
      userdata.owner.var_b562a726984a1caf = undefined;
      userdata.owner.var_95443dd25a6d1b11 = undefined;
    }
  }
}

function private function_1219854a4dd5a984(bundle) {
  self endon(#"death");

  if(!bundle.var_11c18b4d46a06eda) {
    return;
  }

  spawnduration = bundle.var_1099e635c036145d;
  zombie_utils::function_dfae6a5bd222c586(&function_caa912d55ef6f3ee);
  wait spawnduration;

  if(isalive(self)) {
    zombie_utils::function_10c0c35c21e3ed9d(&function_caa912d55ef6f3ee);
  }
}

function private function_ff61319339239987(roundnumber) {
  if(utility::issharedfuncdefined(#"region_difficulty_manager", #"hash_92c9697fbfaef62e")) {
    self.difficulty = utility::callsharedfunc(#"region_difficulty_manager", #"hash_92c9697fbfaef62e", roundnumber);
    zombie_utils::function_b9f07a39b299f9d6(roundnumber);
    return;
  }

  zombie_utils::function_b9f07a39b299f9d6(roundnumber, 0);
}

function private function_f848eaa54ccdfcf2(var_cca60b6d4ad007d3) {
  effectid = utility::getfx("portal_summon_zombie_spawn_fx");

  if(!effectid) {
    return;
  }

  area = utility::spawn_tag_origin(self.origin, anglesToForward(self.angles));
  area show();
  playFXOnTag(effectid, area, "tag_origin");
  utility::waittill_any_in_array_or_timeout(["death", "disconnect", "cancel_zombie_spawn"], var_cca60b6d4ad007d3);
  killfxontag(effectid, area, "tag_origin");
  area delete();
}

function private function_571e67e590f56d20(time) {
  self endon(#"death");

  if(time) {
    wait time;
  }

  if(isDefined(self) && isDefined(self.maxhealth)) {
    if(isarray(self.owner.var_b562a726984a1caf)) {
      self.owner.var_b562a726984a1caf = arrayremove(self.owner.var_b562a726984a1caf, self);
      self.owner function_eec75f65b0af0595();
    }

    self dodamage(self.maxhealth, self.origin);
  }
}

function private function_664eafc84079325(position, angles, var_a61d2045b3158ad5) {
  movedelta = utility::function_80505911b6822d3(var_a61d2045b3158ad5);
  angledelta = utility::function_f59c00aad3d87ab9(var_a61d2045b3158ad5);
  movedelta = rotatevector(movedelta, angles);
  startorigin = position - movedelta;
  startangles = (angles[0], angleclamp(angles[1] - angledelta), angles[2]);
  utility::animscriptedagent(var_a61d2045b3158ad5, "spawn_end", startorigin, startangles, "spawn_animating");
}

function private function_5d1edf656ab89b42(bundle, spawncenter) {
  var_4391a07cbe072351 = bundle.var_973184330d00c4e9 ?? 200;
  deltax = 0;
  deltay = 0;

  if(var_4391a07cbe072351 > 0) {
    deltax = randomfloatrange(var_4391a07cbe072351 * -1, var_4391a07cbe072351);
    deltay = randomfloatrange(var_4391a07cbe072351 * -1, var_4391a07cbe072351);
  }

  spawnposition = spawncenter + (deltax, deltay, 0);

  if(function_32cd862d1ed4416b(bundle, spawnposition)) {
    return spawnposition;
  }
}

function private function_b05807ce92839dcc(bundle, spawncenter) {
  if(bundle.var_6f668c0bb427ec42) {
    return function_5d1edf656ab89b42(bundle, spawncenter);
  }

  if(function_32cd862d1ed4416b(bundle, spawncenter)) {
    return spawncenter;
  }
}

function private function_32cd862d1ed4416b(bundle, spawncenter) {
  var_4e6119446c7f14c2 = bundle.var_1686bc86814b6d1e;

  if(var_4e6119446c7f14c2) {
    var_251806f1bc3aa4ae = bundle.var_4fa55cd7c29e4490 ?? 0;
    var_54894f0539919c5b = bundle.var_64136d0c0bba156c ?? 0;
    var_80e672a7bf105694 = function_7e87bf40cee407a7(spawncenter, var_251806f1bc3aa4ae, var_54894f0539919c5b);
    return var_80e672a7bf105694;
  }

  return 1;
}

function private function_b4422fc3210f5ae2(spawncenter, var_13153182194455b9, bundle) {
  var_29706ef49cab1bea = bundle.var_2ac9c4c6e5fb3d53;
  var_ba3561b353d4618 = var_29706ef49cab1bea * var_29706ef49cab1bea;
  var_df4467df4c95edfe = distancesquared(var_13153182194455b9, spawncenter);

  if(getdvarint(@ "hash_bd8814c36847673c", 0) == 1) {
    debugstar(var_13153182194455b9, (1, 0, 0), 100, "<dev string:x24>");
    debugstar(spawncenter, (1, 0, 1), 100, "<dev string:x3b>");
    sphere(var_13153182194455b9, var_29706ef49cab1bea / 2, (0, 1, 1), 0, 100);
    sphere(spawncenter, var_29706ef49cab1bea / 2, (1, 0, 0), 0, 100);
  }

  return var_df4467df4c95edfe < var_ba3561b353d4618;
}

function private function_8bd12eb7447abae4(spawncenter, var_13153182194455b9, bundle) {
  if(!bundle.var_c2f0712c03759a55) {
    return 1;
  }

  maxheight = max(spawncenter[2], var_13153182194455b9[2]);
  point1 = (spawncenter[0], spawncenter[1], maxheight);
  point2 = (var_13153182194455b9[0], var_13153182194455b9[1], maxheight);
  var_46d2f276b846a703 = trace::ray_trace_get_all_results(point1, point2, undefined, undefined, 0, 1, self.team);
  var_979ef19971df0b06 = 1;

  if(var_46d2f276b846a703[0]) {
    var_979ef19971df0b06 = var_46d2f276b846a703[0]["fraction"] == 1;

    if(getdvarint(@ "hash_cbbcaf879864b9ca", 0) == 1) {
      debugstar(point1, (1, 1, 1), 100, "<dev string:x48>");
      debugstar(point2, (1, 1, 1), 100, "<dev string:x51>");
      line(point1, point2, (1, 1, 1), 1, 0, 100);

      if(!var_979ef19971df0b06) {
        debugstar(var_46d2f276b846a703[0]["<dev string:x5c>"], (1, 0, 0), 100, "<dev string:x65>");
      }
    }

  }

  return var_979ef19971df0b06;
}

function private spawn_portal(bundle, position, angles) {
  scriptablename = bundle.var_525d007993550a7c ?? % "aether_elevator_portal";
  portal = spawnscriptable(scriptablename, position, angles);
  return portal;
}

function private function_7e87bf40cee407a7(point, var_674eb5e193707c5e, var_566d3e08e7829f91) {
  start = point + (0, 0, var_674eb5e193707c5e);
  end = point;
  var_68a4c77a75e77160 = trace::ray_trace(start, end, undefined, trace::create_default_contents(1))["position"];
  distance = distancesquared(point, var_68a4c77a75e77160);
  maxdistance = var_566d3e08e7829f91 * var_566d3e08e7829f91;

  if(getdvarint(@ "hash_b5c5488d6dfd4ec1", 0) == 1) {
    debugstar(start, (1, 1, 1), 100, "<dev string:x6f>");
    line(start, end, (0, 1, 0), 1, 0, 100);
    debugstar(end, (1, 1, 1), 100, "<dev string:x79>");
    debugstar(var_68a4c77a75e77160, (1, 1, 1), 100, "<dev string:x81>" + sqrt(distance));
    sphere(point, var_566d3e08e7829f91 / 2, (0, 1, 1), 0, 100);
    sphere(var_68a4c77a75e77160, var_566d3e08e7829f91 / 2, (1, 0, 0), 0, 100);
  }

  return distance < maxdistance;
}

function private function_74d6da1661bbafb9(point, var_674eb5e193707c5e) {
  if(!var_674eb5e193707c5e) {
    return point;
  }

  start = point + (0, 0, var_674eb5e193707c5e);
  end = point - (0, 0, var_674eb5e193707c5e);
  var_9a78988ffd5cd6ef = trace::create_contents(0, 1, 0, 0, 1);
  var_68a4c77a75e77160 = trace::ray_trace(start, end, undefined, var_9a78988ffd5cd6ef)["position"];

  if(getdvarint(@ "hash_1e07662cdb421d62", 0) == 1) {
    debugstar(start, (1, 1, 1), 100, "<dev string:x6f>");
    line(start, end, (0, 1, 0), 1, 0, 100);
    debugstar(end, (1, 1, 1), 100, "<dev string:x79>");
    debugstar(var_68a4c77a75e77160, (1, 1, 1), 100, "<dev string:x9f>");
    debugstar(point, (1, 1, 1), 100, "<dev string:xbb>");
  }

  return var_68a4c77a75e77160;
}

function function_dc62f3350a2eaec0(spawncenter, bundle) {
  if(getdvarint(@ "hash_2751e53270dfe652", 0) == 1) {
    debugstar(spawncenter, (1, 1, 1), 100, "<dev string:xc9>");
  }

  result = function_37a49166d3026362(spawncenter, bundle);

  if(result) {
    return result;
  }

  angle = 0;

  while(angle < 360) {
    var_ffef04f48a455e47 = bundle.var_f05cc516a7779d0e;
    assert(var_ffef04f48a455e47, "<dev string:xd0>");
    deltax = var_ffef04f48a455e47 * cos(angle);
    deltay = var_ffef04f48a455e47 * sin(angle);
    var_d6d18ea69df25053 = spawncenter + (deltax, deltay, 0);

    if(getdvarint(@ "hash_2751e53270dfe652", 0) == 1) {
      debugstar(var_d6d18ea69df25053, (1, 1, 1), 100, "<dev string:x101>" + angle);
    }

    angle += 90;
    result = function_37a49166d3026362(var_d6d18ea69df25053, bundle);

    if(!result) {
      continue;
    }

    return result;
  }
}

function private function_37a49166d3026362(point, bundle) {
  var_13153182194455b9 = getclosestpointonnavmesh(point);
  var_b379a0f4eada74ee = function_b4422fc3210f5ae2(point, var_13153182194455b9, bundle);

  if(!var_b379a0f4eada74ee) {
    return;
  }

  var_f990f8518852b33a = function_8bd12eb7447abae4(point, var_13153182194455b9, bundle);

  if(!var_f990f8518852b33a) {
    return;
  }

  var_634bb9d956974ef0 = bundle.var_a1cdd86873ffe97c;
  var_584891c2fbb1df22 = function_74d6da1661bbafb9(var_13153182194455b9, var_634bb9d956974ef0);
  return var_584891c2fbb1df22;
}

function private function_cf39697d041e4ecc() {
  if(getdvarint(@ "hash_876a6ec6dd2f0e38", 0) == 1) {
    devgui::init_devgui();
    devgui::function_9082edeb5db93280("<dev string:x103>");
    devgui::function_eaac4ba4b3caf621("<dev string:x114>", @ "hash_2751e53270dfe652", 0);
    devgui::function_eaac4ba4b3caf621("<dev string:x130>", @ "hash_bd8814c36847673c", 1);
    devgui::function_eaac4ba4b3caf621("<dev string:x14d>", @ "hash_cbbcaf879864b9ca", 2);
    devgui::function_eaac4ba4b3caf621("<dev string:x177>", @ "hash_1e07662cdb421d62", 3);
    devgui::function_eaac4ba4b3caf621("<dev string:x18e>", @ "hash_b5c5488d6dfd4ec1", 4);
    devgui::function_77df7fe7dd273e10();
  }
}