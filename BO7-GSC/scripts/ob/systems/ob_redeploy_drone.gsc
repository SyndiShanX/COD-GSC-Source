/****************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\ob\systems\ob_redeploy_drone.gsc
****************************************************/

#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\scriptable;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\mp\calloutmarkerping;
#using scripts\mp\gametypes\br_circle;
#using scripts\mp\parachute;
#using scripts\mp\radiation;
#using scripts\mp\utility\player;
#using scripts\mp\utility\teams;

#namespace ob_redeploy_drone;

function autoexec main() {
  level thread function_ed6b67ba86cf1f74();
}

function private function_ed6b67ba86cf1f74() {
  waitframe();

  if(!getdvarint(@ "redeploy_ascenders_enabled", 0)) {
    return;
  }

  init();
}

function private init() {
  level thread debug_init();

  initvariables();
  scriptable::scriptable_addusedcallbackbypart("redeploy_drone_interact", &function_d3b7bea5de5c72);
  level thread redeploy_drone_spawn_manager();
}

#using_animtree("scriptables");

function initvariables() {
  level.var_cbf6d7a94b0fdd62 = spawnStruct();
  level.var_cbf6d7a94b0fdd62.var_752a2de7a9a8ec9d = getdvarint(@ "hash_fc06cf8b2e6ff7c8", 100);
  level.var_cbf6d7a94b0fdd62.var_725b5a0d669b2688 = getdvarint(@ "hash_4d3f3ddcf9c9ae8f", 2000);
  level.var_cbf6d7a94b0fdd62.var_1d3ef429548083ec = getdvarint(@ "hash_2044315c6a32e0cf", 512);
  level.var_cbf6d7a94b0fdd62.var_e287bb6858da1470 = getdvarint(@ "hash_3d4c3c323e772733", 10);
  level.var_cbf6d7a94b0fdd62.var_e264b16858b3b6ba = getdvarint(@ "hash_3d7052323e9fd24d", 50);
  level.var_cbf6d7a94b0fdd62.var_93c50a30cdabecab = getdvarint(@ "scr_redeploy_drone_despawn_index", 3);
  level.var_cbf6d7a94b0fdd62.var_9e437065f024b3dd = getdvarfloat(@ "hash_590a91e3623c94d", 4);
  level.var_cbf6d7a94b0fdd62.var_282669dff723ff8 = getdvarint(@ "hash_3cd8f7500c4cffcb", 15);
  level.var_cbf6d7a94b0fdd62.var_c91738a31073297d = getdvarint(@ "hash_7a6046af43f645a", 5);
  level.var_cbf6d7a94b0fdd62.var_d0553b05b6a9d317 = getdvarint(@ "hash_67144a280e505eb0", 10);
  level.var_cbf6d7a94b0fdd62.var_2aa2badb3451a78c = getdvarint(@ "hash_e0052f554fb1d69", 50);
  var_e304f85506f34c20 = getdvarint(@ "hash_9bd3724f70106775", 30000);
  level.var_cbf6d7a94b0fdd62.var_2e5a2c13083fe991 = squared(var_e304f85506f34c20);
  var_8318ed3598692919 = getdvarint(@ "hash_59c137234dad4ad6", 8000);
  level.var_cbf6d7a94b0fdd62.var_10fed330f6746fa6 = squared(var_8318ed3598692919);
  level.var_cbf6d7a94b0fdd62.var_12bfa36b3396fee1 = getdvarint(@ "hash_898325e4ee88d57f", 2400);
  level.var_cbf6d7a94b0fdd62.var_bb39751f42ca73bc = getdvarint(@ "hash_19f16b7bfea9d46", 3000);
  level.var_cbf6d7a94b0fdd62.var_7a0ef63e9d1bf5cb = getdvarint(@ "hash_ba0b665c109648fd", 45000);
  level.var_cbf6d7a94b0fdd62.var_70f8f33c72450ba = getanimlength(%veh9_mil_air_drone_redeploy_extend_hook_01);
  level.var_cbf6d7a94b0fdd62.var_f662574871be8bd2 = getanimlength(%veh9_mil_air_drone_redeploy_retract_hook_01);
  level.var_cbf6d7a94b0fdd62.var_91fb78a373d2f59 = [];
  level.var_cbf6d7a94b0fdd62.var_531f28cf3d055c11 = getentitylessscriptablearray("scriptable_ob_redeploy_drone", #classname);
  level.var_cbf6d7a94b0fdd62.var_416151fca5c5b862 = [];
}

function redeploy_drone_spawn_manager() {
  waitframe();
  function_713e11f8f6f563e8();
  function_e6a3b10a4a325792();

  foreach(scriptable in level.var_cbf6d7a94b0fdd62.var_dc2234786c8913dd) {
    scriptable spawn_redeploy_drone();
  }
}

function function_e6a3b10a4a325792() {
  level.var_cbf6d7a94b0fdd62.var_dc2234786c8913dd = [];
  i_spawned = 0;

  foreach(scriptable in level.var_cbf6d7a94b0fdd62.var_531f28cf3d055c11) {
    level.var_cbf6d7a94b0fdd62.var_dc2234786c8913dd[i_spawned] = scriptable;
    i_spawned++;
  }
}

function function_775def086b6a46c8() {
  ingas = 0;

  foreach(circle in level.radiation.instances) {
    ingas = circle radiation::function_d02c57280840d25(self.origin);
  }

  return ingas;
}

function spawn_redeploy_drone() {
  function_a3fd9eb43538a8fc();
  self setscriptablepartstate("redeploy_drone_sfx", "engine_idle_sfx");
  self setscriptablepartstate("redeploy_drone_vfx", "enabled");
  self setscriptablepartstate("redeploy_drone_interact", "available");
  thread function_e64f6d9b378833f8();

  if(getdvarint(@ "hash_94cc2e00dc85444b", 1) && !isDefined(self.temp)) {
    drone = spawn("script_model", self.origin);
    drone setModel("jup_ob_mil_air_drone_redeploy_relocate_lights");
    drone.angles = self.angles;
    drone.speed = 0;
    drone forcenetfieldhighlod(1);
    drone notsolid();
    self.temp = drone;
  }

  callback::callback("on_spawn_redeploy_drone");
}

function redeploy_drone_infil() {
  wait 23;
  var_999d2f0daa335631 = vectordot(anglestoright(level.br_ac130.angles), vectorNormalize(self.origin - level.br_ac130.origin));
  v_spawn = level.br_ac130.origin + anglesToForward(level.br_ac130.angles) * -1 * (distance(level.br_ac130.origin, self.origin) - 45000) + anglestoright(level.br_ac130.angles) * 15000 * var_999d2f0daa335631;
  var_59a9f6269998cd9a = 100;
  var_59cce02699bee4f0 = parachute::getc130height() - 4000;
  var_59a9ec269998b79c = var_59a9f6269998cd9a + var_59cce02699bee4f0 / 2;
  var_5b5fb127b73a395b = (var_59cce02699bee4f0 - var_59a9f6269998cd9a) / 2;
  var_d90c62a13a1d87e6 = vectordot(anglesToForward(level.br_ac130.angles), vectorNormalize(v_spawn - level.br_ac130.origin));
  var_c3244d92e5463645 = var_59a9ec269998b79c + var_5b5fb127b73a395b * var_d90c62a13a1d87e6;
  v_spawn += (0, 0, -1 * var_c3244d92e5463645);
  drone = spawn("script_model", v_spawn);
  drone setModel("jup_ob_mil_air_drone_redeploy_relocate_lights");
  drone.angles = vectortoangles(self.origin - drone.origin);
  drone.speed = level.var_cbf6d7a94b0fdd62.var_2aa2badb3451a78c * 4 * level.var_cbf6d7a94b0fdd62.var_251b2c6b71a01138;
  drone forcenetfieldhighlod(1);

  drone thread debug_sphere(undefined, 25, (1, 0, 0));

  drone thread function_c4d1ea35667e37d4((1, 0, 0));

  drone thread function_f8019c12697fcf50(self);
  drone thread function_76cb6eb6a9700637(self);
  drone thread redeploy_drone_sfx_watcher();

  while(!(isDefined(drone.var_7b8be66435327a52) && isDefined(drone.var_fe7274eb7e5153e7))) {
    wait 0.05;
  }

  drone notify(#"hash_ebecb86222bf3a1f");
  drone delete();
  cable_deploy();

  if(self getscriptablepartstate("redeploy_drone") == "unavailable") {
    return;
  }

  function_a3fd9eb43538a8fc();
  thread function_e64f6d9b378833f8();
}

function function_713e11f8f6f563e8() {
  collisioncontents = physics_createcontents(["physicscontents_aiclip", "physicscontents_water"]);

  foreach(scriptable in level.var_cbf6d7a94b0fdd62.var_531f28cf3d055c11) {
    trace = trace::ray_trace(scriptable.origin, scriptable.origin + (0, 0, -3000), undefined, collisioncontents, 1, 1, 0);
    scriptable.str_surftype = trace["surfacetype"];
    scriptable.var_bd4fec0091dedb5c = trace["position"];
  }
}

function function_a3fd9eb43538a8fc() {
  self setscriptablepartstate("redeploy_drone", "available");
  self.b_occupied = 1;
  self.b_used = 1;

  function_65401ca948591d1e();

  if(!isDefined(self.var_bd4fec0091dedb5c)) {
    self.var_bd4fec0091dedb5c = self.origin - (0, 0, 2727);
  }

  var_340d0afa189f93e0 = spawnscriptable("ob_redeploy_drone_anchor_impact", self.var_bd4fec0091dedb5c);
  waitframe();

  if(!isDefined(self.str_surftype)) {
    self.str_surftype = "<dev string:x24>";
  }

  if(isDefined(self.str_surftype)) {
    switch (self.str_surftype) {
      case #"hash_296fec58e16e327":
      case #"hash_2fa4167540164873":
      case #"hash_588c5c47805606eb":
      case #"hash_5f33d5485b7f33ed":
      case #"hash_6dc36f3e31f59c8b":
        var_340d0afa189f93e0 setscriptablepartstate("redeploy_drone_anchor_impact", "impact_concrete");
        break;
      case #"hash_1f2e430eca34d788":
      case #"hash_5ff12d0a2c109d2c":
      case #"hash_d4e7d6c49368be7f":
        var_340d0afa189f93e0 setscriptablepartstate("redeploy_drone_anchor_impact", "impact_dirt");
        break;
      case #"hash_2dc2bd39328def65":
      case #"hash_3990683480267242":
        var_340d0afa189f93e0 setscriptablepartstate("redeploy_drone_anchor_impact", "impact_water");
        break;
    }
  }

  waitframe();
  var_340d0afa189f93e0 freescriptable();
}

function function_ea16207935a98bf0() {
  self setscriptablepartstate("redeploy_drone", "unavailable");
  self.b_occupied = 0;

  function_21f17ba620ead39e();

  if(getdvarint(@ "hash_94cc2e00dc85444b", 1) && isDefined(self.temp)) {
    if(isDefined(self.temp)) {
      self.temp delete();
    }
  }
}

function cable_deploy() {
  thread deploy_icon();

  if(getdvarint(@ "hash_94cc2e00dc85444b", 1) && !isDefined(self.temp)) {
    drone = spawn("script_model", self.origin);
    drone setModel("jup_ob_mil_air_drone_redeploy_relocate_lights");
    drone.angles = self.angles;
    drone.speed = 0;
    drone forcenetfieldhighlod(1);
    drone notsolid();
    self.temp = drone;
  }

  self setscriptablepartstate("redeploy_drone", "deploy");

  function_205ac32211ef7d20();

  wait level.var_cbf6d7a94b0fdd62.var_70f8f33c72450ba;
}

function deploy_icon() {
  deploy_icon = spawnscriptable("ob_redeploy_drone_deploy", self.origin - (0, 0, 2727));
  wait 0.8;
  deploy_icon freescriptable();
}

function cable_retract() {
  self setscriptablepartstate("redeploy_drone", "retract");

  function_205ac32211ef7d20();

  wait level.var_cbf6d7a94b0fdd62.var_f662574871be8bd2 - 0.7;
  self setscriptablepartstate("redeploy_drone_cable_sfx", "retract_stop");
  wait 0.7;
}

function redeploy_drone_destroyed(eattacker, modelname) {
  if(getdvarint(@ "hash_94cc2e00dc85444b", 1) && isDefined(self.temp)) {
    self.temp delete();
  }

  self setscriptablepartstate("redeploy_drone", "unavailable");
  self setscriptablepartstate("redeploy_drone_sfx", "disabled");
  self setscriptablepartstate("redeploy_drone_cable_sfx", "disabled");
  self setscriptablepartstate("redeploy_drone_anchor_sfx", "disabled");

  function_a8470b55ba93350();

  self.b_occupied = 0;
  drone = spawn("script_model", self.origin);
  drone setModel("jup_ob_mil_air_drone_redeploy_relocate_lights");
  drone.angles = self.angles;
  drone.speed = 0;
  self notify(#"redeploy_drone_destroyed");

  if(modelname == "ks_airstrike_target_br_ch3") {
    eattacker.var_118d28a879158438++;
  }

  drone redeploy_drone_freefall();
}

function redeploy_drone_freefall() {
  level endon(#"game_ended");
  waitframe();
  self setscriptablepartstate("redeploy_drone_relocation_smoke_vfx", "enabled");
  self physics_registerforcollisioncallback();
  thread function_2f9ddf986e50897();
  self waittill(#"collision");
  redeploy_drone_explosion();
  wait 0.2;
  self delete();
}

function function_2f9ddf986e50897() {
  level endon(#"game_ended");
  self endon(#"collision");
  v_movement = (0, 0, 0);

  if(isDefined(self.v_destination)) {
    v_movement = vectorNormalize(self.v_destination - self.origin);
  }

  self physics_takecontrol(1, self.origin, v_movement * self.speed * 1500);
  i = level.var_cbf6d7a94b0fdd62.var_752a2de7a9a8ec9d;
  x = randomfloatrange(i / 2, i);
  x = utility::cointoss() ? x : x * -1;
  y = randomfloatrange(i / 2, i);
  y = utility::cointoss() ? y : y * -1;
  z = randomfloatrange(i / 10, i / 5);
  z = utility::cointoss() ? z : z * -1;
  self physics_applyimpulse(self.origin + (randomintrange(-50, 51), randomintrange(-50, 51), randomintrange(-50, 51)), (x, y, z));

  while(true) {
    var_9e922f60b00adbff = anglesToForward(self.angles) * randomfloatrange(-1 * level.var_cbf6d7a94b0fdd62.var_725b5a0d669b2688, level.var_cbf6d7a94b0fdd62.var_725b5a0d669b2688);
    var_54f5cce3f0e25b20 = anglestoright(self.angles) * randomfloatrange(-1 * level.var_cbf6d7a94b0fdd62.var_725b5a0d669b2688, level.var_cbf6d7a94b0fdd62.var_725b5a0d669b2688);
    var_6fc4450d22b6d93f = anglestoup(self.angles) * randomfloat(level.var_cbf6d7a94b0fdd62.var_725b5a0d669b2688);
    self physics_applyimpulse(self.origin + (randomintrange(-50, 51), randomintrange(-50, 51), randomintrange(-50, 51)), var_9e922f60b00adbff + var_54f5cce3f0e25b20 + var_6fc4450d22b6d93f);
    wait 0.05;
  }
}

function redeploy_drone_explosion() {
  vfx = spawnscriptable("ob_redeploy_drone_explosion", self.origin);
  waitframe();
  radiusdamage(self.origin, level.var_cbf6d7a94b0fdd62.var_1d3ef429548083ec, level.var_cbf6d7a94b0fdd62.var_e264b16858b3b6ba, level.var_cbf6d7a94b0fdd62.var_e287bb6858da1470, undefined, "MOD_EXPLOSIVE");
  vfx freescriptable();
}

function function_d3b7bea5de5c72(instance, part, state, player, bautouse, usestring) {
  player thread function_c402a843dfb643ff(instance);
  player thread function_100353b7081f4f4b(instance);
  level callback::callback(#"hash_91f2a0e70afebfe1", {
    #var_348c69fddae40dc6: #"hash_3a14200176a3c4aa", #player: player
  });
}

function function_c402a843dfb643ff(instance) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  instance endon(#"death");
  threshold_sq = squared(19);

  while(distance2dsquared(self.origin, instance.origin) > threshold_sq) {
    waitframe();
  }

  if(getdvarint(@ "hash_5fb7b2aa9e28003b", 1)) {
    thread function_98dc30d2ea69e8a4();
  }

  while(distance2dsquared(self.origin, instance.origin) < threshold_sq) {
    waitframe();
  }

  self notify(#"hash_1b72c62214db69bc");
  thread function_8245b29bb3cd5c27();
  thread function_11c9995c11585344();
  self waittill(#"hash_74f718f71b88402f");

  if(instance.origin[2] - self.origin[2] < 300) {
    self playsoundevent(%"sndevent_redeploydrone_launch_player");
  }
}

function function_98dc30d2ea69e8a4() {
  self endon(#"disconnect");
  self.var_8b4dd1978732538 = 1;
  waitframe();

  while(!self isonground()) {
    waitframe();
  }

  self.var_8b4dd1978732538 = 0;
}

function function_8245b29bb3cd5c27() {
  level endon(#"game_ended");
}

function function_11c9995c11585344() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");

  while(!self isonground()) {
    nearbyplayers = utility::playersincylinder(self.origin, level.var_cbf6d7a94b0fdd62.var_12bfa36b3396fee1, undefined, level.var_cbf6d7a94b0fdd62.var_bb39751f42ca73bc);
    teamcompare = self.team;

    foreach(targetplayer in nearbyplayers) {
      sameteam = teamcompare == targetplayer.team;

      if(sameteam) {
        continue;
      }

      var_7459e3ac9f644b43 = !player::isreallyalive(targetplayer) || targetplayer.inlaststand;

      if(var_7459e3ac9f644b43) {
        continue;
      }

      var_22d7b77f1a492b05 = targetplayer isparachuting() || targetplayer isinfreefall();

      if(var_22d7b77f1a492b05) {
        continue;
      }

      time = gettime();
      var_b663e8985328587a = isDefined(targetplayer.heardparachuteoverheadtime) && time - targetplayer.heardparachuteoverheadtime < level.var_cbf6d7a94b0fdd62.var_7a0ef63e9d1bf5cb;

      if(var_b663e8985328587a) {
        continue;
      }

      targetplayer.heardparachuteoverheadtime = time;
      operatorteam = teams::getteamdata(self.targetplayer.team, "players");
      var_ad56e81b377cf4b4 = game["voice"][operatorteam];
      targetplayer queuedialogforplayer(#"queue1", level.activeparachutersfactionvo[var_ad56e81b377cf4b4], "respawning_enemy_in_area", 2);
    }

    waitframe();
  }
}

function function_100353b7081f4f4b(instance) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"hash_1b72c62214db69bc");
  instance waittill(#"redeploy_drone_destroyed");
  self dropoffascender();
}

function function_60305ffbf133cfd3() {
  level endon(#"game_ended");
  level waittill(#"br_circle_set");

  while(level.br_circle.circleindex != level.var_cbf6d7a94b0fdd62.var_93c50a30cdabecab) {
    wait level.var_cbf6d7a94b0fdd62.var_d0553b05b6a9d317;
  }

  foreach(scriptable in level.var_cbf6d7a94b0fdd62.var_dc2234786c8913dd) {
    if(scriptable getscriptablepartstate("redeploy_drone") == "available" || scriptable getscriptablepartstate("redeploy_drone") == "deploy" || scriptable getscriptablepartstate("redeploy_drone") == "retract") {
      scriptable thread function_8085580e5330a29e();
      wait randomintrange(5, 10);
    }
  }
}

function function_200421d609523ac3() {}

function function_e64f6d9b378833f8() {
  if(getdvarint(@ "hash_20d28f147758431b", 0) && level.mapname == "<dev string:x32>") {
    return;
  }

  level endon(#"game_ended");
  ingas = 0;

  while(!ingas) {
    foreach(circle in level.radiation.instances) {
      ingas = circle radiation::function_d02c57280840d25(self.origin);
    }

    wait 1;
  }

  thread redeploy_drone_relocate();
}

function redeploy_drone_relocate() {
  level endon(#"game_ended");
  level notify("forced_kill_callout_" + self.origin);
  calloutmarkerping::function_608710c894185549();
  var_54a52bdd3c03f3b5 = 0;
  i_wait = level.var_cbf6d7a94b0fdd62.var_282669dff723ff8 - level.var_cbf6d7a94b0fdd62.var_c91738a31073297d * var_54a52bdd3c03f3b5;

  if(i_wait < level.var_cbf6d7a94b0fdd62.var_d0553b05b6a9d317) {
    i_wait = level.var_cbf6d7a94b0fdd62.var_d0553b05b6a9d317;
  }

  wait i_wait;

  if(self getscriptablepartstate("redeploy_drone") == "unavailable") {
    return;
  }

  target_scriptable = undefined;
  var_11f0ec46bf524de9 = undefined;

  foreach(scriptable in level.var_cbf6d7a94b0fdd62.var_531f28cf3d055c11) {
    if(scriptable.b_occupied) {
      continue;
    }

    if(scriptable getscriptablepartstate("redeploy_drone") == "available" || scriptable getscriptablepartstate("redeploy_drone") == "deploy" || scriptable getscriptablepartstate("redeploy_drone") == "retract") {
      continue;
    }

    if(isDefined(level.aether_storm.radiation) && level.aether_storm.radiation radiation::function_d02c57280840d25(scriptable.origin)) {
      continue;
    }

    var_6468d285771e5ed2 = distance(scriptable.origin, self.origin) / 489.7;
    var_6468d285771e5ed2 += 3;
    var_291b292f39e2ae67 = level.aether_storm.radiation radiation::function_ca7a405fde79979f(scriptable.origin);

    if(var_291b292f39e2ae67 <= var_6468d285771e5ed2) {
      continue;
    }

    if(scriptable function_e2169a00d5058341()) {
      scriptable function_40b374f871ce7b65();

      continue;
    }

    distance_sq = distance2dsquared(self.origin, scriptable.origin);

    if(!isDefined(var_11f0ec46bf524de9) || distance_sq < var_11f0ec46bf524de9) {
      var_11f0ec46bf524de9 = distance_sq;
      target_scriptable = scriptable;
    }
  }

  if(!isDefined(target_scriptable)) {
    self setscriptablepartstate("redeploy_drone_interact", "disabled");
    cable_retract();
    thread function_c23bc0649c658bea();
    return;
  }

  target_scriptable.b_occupied = 1;
  target_scriptable.b_used = 1;
  cable_retract();

  if(self getscriptablepartstate("redeploy_drone") == "unavailable") {
    return;
  }

  self setscriptablepartstate("redeploy_drone_cable_sfx", "retract_stop");
  function_ea16207935a98bf0();
  drone = spawn("script_model", self.origin);
  drone setModel("jup_ob_mil_air_drone_redeploy_relocate_lights");
  drone.angles = self.angles;
  drone.speed = 0;
  drone setCanDamage(1);
  drone forcenetfieldhighlod(1);

  drone thread debug_sphere(undefined, 25, (1, 0, 0));

  drone thread function_c4d1ea35667e37d4((1, 0, 0));

  drone thread function_f8019c12697fcf50(target_scriptable);
  drone thread function_76cb6eb6a9700637(target_scriptable);
  drone thread redeploy_drone_sfx_watcher(self, target_scriptable);

  while(!(isDefined(drone.var_7b8be66435327a52) && isDefined(drone.var_fe7274eb7e5153e7))) {
    wait 0.05;
  }

  drone notify(#"hash_ebecb86222bf3a1f");
  drone callback::callback("on_redeploy_drone_relocated");
  drone delete();
  target_scriptable cable_deploy();

  if(target_scriptable getscriptablepartstate("redeploy_drone") == "unavailable") {
    return;
  }

  target_scriptable function_a3fd9eb43538a8fc();
  target_scriptable thread function_e64f6d9b378833f8();
}

function function_c23bc0649c658bea() {
  level notify("forced_kill_callout_" + self.origin);
  calloutmarkerping::function_608710c894185549();

  if(getdvarint(@ "hash_94cc2e00dc85444b", 1) && isDefined(self.temp)) {
    self.temp delete();
  }

  self setscriptablepartstate("redeploy_drone", "unavailable");
  self setscriptablepartstate("redeploy_drone_sfx", "disabled");
  self setscriptablepartstate("redeploy_drone_cable_sfx", "disabled");
  self setscriptablepartstate("redeploy_drone_anchor_sfx", "disabled");

  function_a8470b55ba93350();

  self.b_occupied = 0;
  drone = spawn("script_model", self.origin);
  drone setModel("jup_ob_mil_air_drone_redeploy_relocate_lights");
  drone.angles = self.angles;
  drone.speed = 0;
  self notify(#"redeploy_drone_destroyed");
  drone redeploy_drone_freefall();
}

function function_8085580e5330a29e() {
  level endon(#"game_ended");
  var_54a52bdd3c03f3b5 = 0;
  i_wait = level.var_cbf6d7a94b0fdd62.var_282669dff723ff8 - level.var_cbf6d7a94b0fdd62.var_c91738a31073297d * var_54a52bdd3c03f3b5;

  if(i_wait < level.var_cbf6d7a94b0fdd62.var_d0553b05b6a9d317) {
    i_wait = level.var_cbf6d7a94b0fdd62.var_d0553b05b6a9d317;
  }

  wait i_wait;

  if(self getscriptablepartstate("redeploy_drone") == "unavailable") {
    return;
  }

  s_despawn = spawnStruct();
  var_edbf62b3aa438ff0 = br_circle::getsafecircleorigin();
  s_despawn.origin = self.origin + vectorNormalize(self.origin - (var_edbf62b3aa438ff0[0], var_edbf62b3aa438ff0[1], self.origin[2])) * 20000;
  s_despawn.angles = vectortoangles(self.origin - (var_edbf62b3aa438ff0[0], var_edbf62b3aa438ff0[1], self.origin[2]));
  cable_retract();

  if(self getscriptablepartstate("redeploy_drone") == "unavailable") {
    return;
  }

  function_ea16207935a98bf0();
  drone = spawn("script_model", self.origin);
  drone setModel("jup_ob_mil_air_drone_redeploy_relocate_lights");
  drone.angles = self.angles;
  drone.speed = 0;
  drone forcenetfieldhighlod(1);

  drone thread debug_sphere(undefined, 25, (1, 0, 0));

  drone thread function_c4d1ea35667e37d4((1, 0, 0));

  drone thread function_f8019c12697fcf50(s_despawn);
  drone thread function_76cb6eb6a9700637(s_despawn);
  drone thread redeploy_drone_sfx_watcher(self);

  while(!(isDefined(drone.var_7b8be66435327a52) && isDefined(drone.var_fe7274eb7e5153e7))) {
    wait 0.05;
  }

  drone notify(#"hash_ebecb86222bf3a1f");
  drone delete();
}

function redeploy_drone_relocate_destroyed(eattacker, modelname) {
  if(modelname == "ks_airstrike_target_br_ch3") {
    eattacker.var_118d28a879158438++;
  }

  self.owner = eattacker;
  redeploy_drone_freefall();
}

function function_e2169a00d5058341() {
  foreach(scriptable in level.var_cbf6d7a94b0fdd62.var_dc2234786c8913dd) {
    if(scriptable == self) {
      continue;
    }

    if(scriptable.b_occupied) {
      if(distance2dsquared(self.origin, scriptable.origin) < level.var_cbf6d7a94b0fdd62.var_10fed330f6746fa6) {
        return true;
      }
    }
  }

  return false;
}

function function_f8019c12697fcf50(target_scriptable) {
  level endon(#"game_ended");
  self endon(#"entitydeleted");
  self.v_destination = target_scriptable.origin;

  thread function_22c9b53930d26515(target_scriptable);

  while(self.speed < level.var_cbf6d7a94b0fdd62.var_2aa2badb3451a78c) {
    self.speed += 1;

    if(self.speed > level.var_cbf6d7a94b0fdd62.var_2aa2badb3451a78c) {
      self.speed = level.var_cbf6d7a94b0fdd62.var_2aa2badb3451a78c;
    }

    self moveTo(self.origin + self.speed * vectorNormalize(self.v_destination - self.origin), 0.05, 0, 0);
    wait 0.05;
  }

  if(self.speed > level.var_cbf6d7a94b0fdd62.var_2aa2badb3451a78c) {
    while(distance2dsquared(self.origin, self.v_destination) > squared(self.speed * 20 * level.var_cbf6d7a94b0fdd62.var_251b2c6b71a01138)) {
      self moveTo(self.origin + self.speed * vectorNormalize(self.v_destination - self.origin), 0.05, 0, 0);
      wait 0.05;
    }

    self notify(#"hash_c7ed5fd77ecd0018");

    while(distance2dsquared(self.origin, self.v_destination) > 0.01) {
      self moveTo(self.origin + (self.v_destination - self.origin) * 0.05 / level.var_cbf6d7a94b0fdd62.var_251b2c6b71a01138, 0.05, 0, 0);
      self.speed *= 0.95;
      wait 0.05;
    }
  } else {
    while(distance2dsquared(self.origin, self.v_destination) > 250000) {
      self moveTo(self.origin + self.speed * vectorNormalize(self.v_destination - self.origin), 0.05, 0, 0);
      wait 0.05;
    }

    self notify(#"hash_c7ed5fd77ecd0018");

    while(distance2dsquared(self.origin, self.v_destination) > 0.01) {
      self moveTo(self.origin + (self.v_destination - self.origin) * 0.1, 0.05, 0, 0);
      self.speed *= 0.9;
      wait 0.05;
    }
  }

  self moveTo(self.v_destination, 0.05, 0, 0);
  wait 0.05;
  self.speed = 0;
  self.v_destination = undefined;
  self.var_7b8be66435327a52 = 1;
}

function function_76cb6eb6a9700637(target_scriptable) {
  level endon(#"game_ended");
  self endon(#"entitydeleted");
  v_diff = vectorNormalize(target_scriptable.origin - self.origin);
  var_bc58159834f0bee6 = vectortoangles(v_diff)[1] - self.angles[1];

  if(var_bc58159834f0bee6 < -180) {
    var_bc58159834f0bee6 += 360;
  }

  if(var_bc58159834f0bee6 > 180) {
    var_bc58159834f0bee6 -= 360;
  }

  var_d90c62a13a1d87e6 = vectordot(v_diff, anglesToForward(self.angles));
  var_999d2f0daa335631 = vectordot(v_diff, anglestoright(self.angles));
  f_frames = abs(var_bc58159834f0bee6);
  var_8e605a9183d0adda = f_frames - 90;

  if(var_8e605a9183d0adda > 0) {
    var_cdd066867dc4ec27 = var_8e605a9183d0adda / f_frames;
    self rotateby((30 * var_d90c62a13a1d87e6 + 15, var_bc58159834f0bee6 * var_cdd066867dc4ec27, 30 * var_999d2f0daa335631), var_8e605a9183d0adda * 0.025, var_8e605a9183d0adda / 2 * 0.025, 0);
    wait var_8e605a9183d0adda * 0.025;
    var_9b14118f1a9651d5 = f_frames - var_8e605a9183d0adda;
    self rotateTo((30, vectortoangles(v_diff)[1], 0), var_9b14118f1a9651d5 * 0.025, 0, var_9b14118f1a9651d5 / 2 * 0.025);
    wait var_9b14118f1a9651d5 * 0.025;
  } else {
    f_halftime = f_frames / 2 * 0.025;

    if(f_halftime < 1) {
      f_halftime = 1;
    }

    self rotateby((15 * var_d90c62a13a1d87e6, var_bc58159834f0bee6 / 2, 15 * var_999d2f0daa335631), f_halftime, f_halftime / 2, 0);
    wait f_halftime;
    self rotateTo((30, vectortoangles(v_diff)[1], 0), f_halftime, 0, f_halftime / 2);
    wait f_halftime;
  }

  self waittill(#"hash_c7ed5fd77ecd0018");
  var_bc58159834f0bee6 = target_scriptable.angles[1] - self.angles[1];

  if(var_bc58159834f0bee6 < -180) {
    var_bc58159834f0bee6 += 360;
  }

  if(var_bc58159834f0bee6 > 180) {
    var_bc58159834f0bee6 -= 360;
  }

  var_d90c62a13a1d87e6 = vectordot(anglesToForward(self.angles), anglesToForward(target_scriptable.angles));
  var_999d2f0daa335631 = vectordot(anglestoright(self.angles), anglesToForward(target_scriptable.angles));
  f_halftime = 1;
  self rotateby((-30 * var_d90c62a13a1d87e6 - 30, var_bc58159834f0bee6 / 2, 30 * var_999d2f0daa335631), f_halftime, f_halftime / 2, 0);
  wait f_halftime;
  self rotateTo((0, target_scriptable.angles[1], 0), f_halftime, 0, f_halftime / 2);
  wait f_halftime;
  self.var_fe7274eb7e5153e7 = 1;
}

function redeploy_drone_sfx_watcher(departure_scriptable, arrival_scriptable) {
  self endon(#"entitydeleted");
  wait 1;
  self setscriptablepartstate("redeploy_drone_relocation_sfx", "relocation_loop");

  if(isDefined(departure_scriptable)) {
    departure_scriptable setscriptablepartstate("redeploy_drone_sfx", "disabled");
  }

  self waittill(#"hash_c7ed5fd77ecd0018");

  if(isDefined(arrival_scriptable)) {
    arrival_scriptable setscriptablepartstate("redeploy_drone_sfx", "relocation_sfx_end");
    wait 0.5;
    arrival_scriptable setscriptablepartstate("redeploy_drone_sfx", "engine_idle_sfx");
  }

  self setscriptablepartstate("redeploy_drone_relocation_sfx", "relocation_end");
}

function function_eea18adbdbb5777c() {}

function debug_init() {
  level waittill(#"player_spawned");
  level thread function_6c025e2cb9e2dd26();
  function_2da17367471b94e9(@ "hash_20d28f147758431b", &function_44cc73900f4ab5c4);
  function_2da17367471b94e9(@ "hash_1b823e69b7bcb477", &function_35e87715d9077624);
  function_2da17367471b94e9(@ "hash_7206433d469d7d0a", &function_74861cf53dcd878b);
  function_2da17367471b94e9(@ "hash_44c9b804cfee044b", &function_9ad0ac1dbf305540);
  function_2da17367471b94e9(@ "hash_61419e769e38b201", &function_41c7a536982a6ff5);
}

function function_6c025e2cb9e2dd26() {
  devgui::function_9082edeb5db93280("<dev string:x42>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x55>", "<dev string:x5b>", &function_f55fb32a09a9c23e);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x71>", "<dev string:x87>", &function_23db4a1fa55837bc);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xad>", "<dev string:xc8>", &function_e9f706dab8fb7f39);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xf3>", "<dev string:x103>", &function_f2bc4e0f4fdee368);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x123>", "<dev string:x132>", &function_64a9e6a7b755d1ae);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x149>", "<dev string:x159>", &function_5b4d67b87505f46f);
  devgui::function_77df7fe7dd273e10();
}

function function_2da17367471b94e9(dvar, func) {
  if(getdvarint(dvar, 0)) {
    [[func]]();
  }
}

function function_f55fb32a09a9c23e() {
  if(!getdvarint(@ "scr_debug_redeploy_drones", 0)) {
    function_3ac4f9785cd1eae();
    return;
  }

  function_e0eee23b41f48d50();
}

function function_3ac4f9785cd1eae() {
  setDvar(@ "scr_debug_redeploy_drones", 1);
  iprintlnbold("<dev string:x171>");
}

function function_e0eee23b41f48d50() {
  setDvar(@ "scr_debug_redeploy_drones", 0);
  iprintlnbold("<dev string:x19b>");
}

function function_23db4a1fa55837bc() {
  if(!getdvarint(@ "hash_1b823e69b7bcb477", 0)) {
    function_35e87715d9077624();
    return;
  }

  function_9591370c4b42ee9e();
}

function function_35e87715d9077624() {
  setDvar(@ "hash_1b823e69b7bcb477", 1);
  iprintlnbold("<dev string:x1c6>");
  level thread function_456dc53c4ccc3357();
}

function function_456dc53c4ccc3357(v_position, i_radius) {
  level endon(#"game_ended");
  level endon(#"hash_319d3c57e79e627c");
  var_4ef8ad119102a654 = getdvarint(@ "hash_9bd3724f70106775", 30000);

  while(true) {
    var_941acd95e00fe300 = -1;
    scr_closest = undefined;

    foreach(scriptable in level.var_cbf6d7a94b0fdd62.var_dc2234786c8913dd) {
      v_player = anglesToForward(level.players[0] getplayerangles());
      v_scriptable = vectorNormalize(scriptable.origin - level.players[0] getEye());
      f_dot = vectordot(v_player, v_scriptable);

      if(f_dot >= var_941acd95e00fe300) {
        var_941acd95e00fe300 = f_dot;
        scr_closest = scriptable;
      }
    }

    foreach(scriptable in level.var_cbf6d7a94b0fdd62.var_dc2234786c8913dd) {
      if(scriptable == scr_closest) {
        sphere(scriptable.origin, 200, (1, 1, 1), 0, 2);
        cylinder(scriptable.origin - (0, 0, 10), scriptable.origin + (0, 0, 10), var_4ef8ad119102a654, (0, 0, 1), 0, 2);
        continue;
      }

      cylinder(scriptable.origin - (0, 0, 10), scriptable.origin + (0, 0, 10), var_4ef8ad119102a654, (0.5, 0.5, 0.5), 0, 2);
    }

    waitframe();
  }
}

function function_9591370c4b42ee9e() {
  setDvar(@ "hash_1b823e69b7bcb477", 0);
  iprintlnbold("<dev string:x200>");
  level notify(#"hash_319d3c57e79e627c");
}

function function_e9f706dab8fb7f39() {
  if(!getdvarint(@ "hash_7206433d469d7d0a", 0)) {
    function_74861cf53dcd878b();
    return;
  }

  function_1055ac56ead996af();
}

function function_74861cf53dcd878b() {
  setDvar(@ "hash_7206433d469d7d0a", 1);
  iprintlnbold("<dev string:x23b>");
  level thread function_aefb6f1dcf5f9218();
}

function function_aefb6f1dcf5f9218(v_position, i_radius) {
  level endon(#"game_ended");
  level endon(#"hash_11cdd87366d33bf9");
  var_75d3c72461966741 = getdvarint(@ "hash_59c137234dad4ad6", 8000);

  while(true) {
    var_941acd95e00fe300 = -1;
    scr_closest = undefined;

    foreach(scriptable in level.var_cbf6d7a94b0fdd62.var_dc2234786c8913dd) {
      v_player = anglesToForward(level.players[0] getplayerangles());
      v_scriptable = vectorNormalize(scriptable.origin - level.players[0] getEye());
      f_dot = vectordot(v_player, v_scriptable);

      if(f_dot >= var_941acd95e00fe300) {
        var_941acd95e00fe300 = f_dot;
        scr_closest = scriptable;
      }
    }

    foreach(scriptable in level.var_cbf6d7a94b0fdd62.var_dc2234786c8913dd) {
      if(scriptable == scr_closest) {
        sphere(scriptable.origin, 200, (1, 1, 1), 0, 2);
        cylinder(scriptable.origin - (0, 0, 10), scriptable.origin + (0, 0, 10), var_75d3c72461966741, (1, 1, 0), 0, 2);
        continue;
      }

      cylinder(scriptable.origin - (0, 0, 10), scriptable.origin + (0, 0, 10), var_75d3c72461966741, (0.5, 0.5, 0.5), 0, 2);
    }

    waitframe();
  }
}

function function_1055ac56ead996af() {
  setDvar(@ "hash_7206433d469d7d0a", 0);
  iprintlnbold("<dev string:x27a>");
  level notify(#"hash_11cdd87366d33bf9");
}

function function_f2bc4e0f4fdee368() {
  if(!getdvarint(@ "hash_44c9b804cfee044b", 0)) {
    function_9ad0ac1dbf305540();
    return;
  }

  function_a962db6b7771f3da();
}

function function_9ad0ac1dbf305540() {
  setDvar(@ "hash_44c9b804cfee044b", 1);
  iprintlnbold("<dev string:x2ba>");

  foreach(scriptable in level.var_cbf6d7a94b0fdd62.var_dc2234786c8913dd) {
    scriptable thread function_acb1eaea68b43a3e();
  }
}

function function_acb1eaea68b43a3e() {
  level endon(#"game_ended");
  level endon(#"hash_ff6880a7db0a6828");

  while(true) {
    switch (self.str_surftype) {
      case #"hash_296fec58e16e327":
      case #"hash_1f2e430eca34d788":
      case #"hash_2dc2bd39328def65":
      case #"hash_2fa4167540164873":
      case #"hash_3990683480267242":
      case #"hash_588c5c47805606eb":
      case #"hash_5f33d5485b7f33ed":
      case #"hash_5ff12d0a2c109d2c":
      case #"hash_6dc36f3e31f59c8b":
      case #"hash_d4e7d6c49368be7f":
        print3d(self.var_bd4fec0091dedb5c + (0, 0, 200), self.str_surftype, (1, 1, 1), 1, 10, 2, 1);
        sphere(self.var_bd4fec0091dedb5c, 20, (1, 1, 1), 0, 2);
        break;
      default:
        print3d(self.var_bd4fec0091dedb5c + (0, 0, 200), self.str_surftype, (1, 0, 0), 1, 10, 2, 1);
        sphere(self.var_bd4fec0091dedb5c, 20, (1, 0, 0), 0, 2);
        break;
    }

    waitframe();
  }
}

function function_a962db6b7771f3da() {
  setDvar(@ "scr_debug_redeploy_drones", 0);
  iprintlnbold("<dev string:x19b>");
  level notify(#"hash_ff6880a7db0a6828");
}

function function_64a9e6a7b755d1ae() {
  foreach(scriptable in level.var_cbf6d7a94b0fdd62.var_dc2234786c8913dd) {
    scriptable thread function_f82737388fc2162c();
  }
}

function function_f82737388fc2162c() {
  cable_deploy();
  function_a3fd9eb43538a8fc();
}

function function_5b4d67b87505f46f() {
  foreach(scriptable in level.var_cbf6d7a94b0fdd62.var_dc2234786c8913dd) {
    scriptable thread cable_retract();
  }
}

function function_44cc73900f4ab5c4() {
  if(level.mapname != "<dev string:x32>") {
    return;
  }

  level notify(#"hash_a48f1e6117d0ea8d");
  level endon(#"hash_a48f1e6117d0ea8d");
  scr_static = spawnscriptable("<dev string:x38e>", (0, 0, 2740));
  var_45bdde538ab6ef4e = spawnscriptable("<dev string:x38e>", (0, 0, 0));
  var_45bddd538ab6ed1b = spawnscriptable("<dev string:x38e>", (0, 0, 0));
  level.var_cbf6d7a94b0fdd62.var_dc2234786c8913dd[level.var_cbf6d7a94b0fdd62.var_dc2234786c8913dd.size] = scr_static;
  level.var_cbf6d7a94b0fdd62.var_dc2234786c8913dd[level.var_cbf6d7a94b0fdd62.var_dc2234786c8913dd.size] = var_45bdde538ab6ef4e;
  level.var_cbf6d7a94b0fdd62.var_dc2234786c8913dd[level.var_cbf6d7a94b0fdd62.var_dc2234786c8913dd.size] = var_45bddd538ab6ed1b;
  var_45bdde538ab6ef4e.i_random = randomint(360);
  var_45bdde538ab6ef4e.origin = scr_static.origin + 5500 * anglesToForward((0, var_45bdde538ab6ef4e.i_random, 0));
  var_45bddd538ab6ed1b.i_random = var_45bdde538ab6ef4e.i_random + randomintrange(90, 270);

  if(var_45bddd538ab6ed1b.i_random >= 360) {
    var_45bddd538ab6ed1b.i_random -= 360;
  }

  var_45bddd538ab6ed1b.origin = scr_static.origin + 5500 * anglesToForward((0, var_45bddd538ab6ed1b.i_random, 0));
  scr_static function_a3fd9eb43538a8fc();
  scr_static setscriptablepartstate("<dev string:x3a0>", "<dev string:x3b3>");
  scr_static setscriptablepartstate("<dev string:x3c3>", "<dev string:x3d6>");
  var_45bdde538ab6ef4e function_92558e2048ced142();
  var_45bddd538ab6ed1b function_a3fd9eb43538a8fc();
  var_45bddd538ab6ed1b setscriptablepartstate("<dev string:x3a0>", "<dev string:x3b3>");
  var_45bddd538ab6ed1b setscriptablepartstate("<dev string:x3c3>", "<dev string:x3d6>");

  while(true) {
    scr_static thread redeploy_drone_relocate();
    wait 6;
    var_45bddd538ab6ed1b redeploy_drone_relocate();
    wait 6;
    var_45bddd538ab6ed1b.i_random = var_45bdde538ab6ef4e.i_random + randomintrange(90, 270);

    if(var_45bddd538ab6ed1b.i_random >= 360) {
      var_45bddd538ab6ed1b.i_random -= 360;
    }

    var_45bddd538ab6ed1b.origin = scr_static.origin + 5500 * anglesToForward((0, var_45bddd538ab6ed1b.i_random, 0));
    var_45bddd538ab6ed1b function_92558e2048ced142();
    var_45bddd538ab6ed1b setscriptablepartstate("<dev string:x3a0>", "<dev string:x3de>");
    scr_static thread redeploy_drone_relocate();
    wait 6;
    var_45bdde538ab6ef4e redeploy_drone_relocate();
    wait 6;
    var_45bdde538ab6ef4e.i_random = var_45bddd538ab6ed1b.i_random + randomintrange(90, 270);

    if(var_45bdde538ab6ef4e.i_random >= 360) {
      var_45bdde538ab6ef4e.i_random -= 360;
    }

    var_45bdde538ab6ef4e.origin = scr_static.origin + 5500 * anglesToForward((0, var_45bdde538ab6ef4e.i_random, 0));
    var_45bdde538ab6ef4e function_92558e2048ced142();
    var_45bdde538ab6ef4e setscriptablepartstate("<dev string:x3a0>", "<dev string:x3de>");
  }
}

function function_824ce39a43f46e7(instance, time) {
  wait time;
  instance redeploy_drone_destroyed();
}

function function_92558e2048ced142() {
  self setscriptablepartstate("<dev string:x3e7>", "<dev string:x3f6>");
  self setscriptablepartstate("<dev string:x402>", "<dev string:x3de>");
  self setscriptablepartstate("<dev string:x41b>", "<dev string:x3de>");
  self.b_occupied = 0;
  function_a8470b55ba93350();
}

function function_65401ca948591d1e() {
  function_24c539ca7be1d0ca((0, 1, 0));
}

function function_a8470b55ba93350() {
  function_24c539ca7be1d0ca((1, 1, 0));
}

function function_7a2988a0d2d64f3b() {
  function_24c539ca7be1d0ca((0, 1, 1));
}

function function_40b374f871ce7b65() {
  function_24c539ca7be1d0ca((0, 0, 1));
}

function function_21f17ba620ead39e() {
  function_24c539ca7be1d0ca((1, 0, 0));
}

function function_205ac32211ef7d20() {
  function_24c539ca7be1d0ca((1, 0.5, 0));
}

function function_24c539ca7be1d0ca(var_12db7f1af2b8a2e0) {
  self notify(#"hash_a3bf32387f8edf95");
  thread debug_sphere(self.origin, 100, var_12db7f1af2b8a2e0);
  thread debug_line(self.origin, self.origin - (0, 0, 2700), var_12db7f1af2b8a2e0);
}

function debug_line(var_16b17372f24ea78c, var_16b17672f24eae25, var_12db7f1af2b8a2e0) {
  self endon(#"hash_a3bf32387f8edf95");

  while(isDefined(self)) {
    if(getdvarint(@ "scr_debug_redeploy_drones", 0)) {
      line(var_16b17372f24ea78c, var_16b17672f24eae25, var_12db7f1af2b8a2e0, 1, 0, 2);
    }

    waitframe();
  }
}

function debug_sphere(v_pos, i_radius, var_12db7f1af2b8a2e0) {
  self endon(#"hash_a3bf32387f8edf95");

  while(isDefined(self)) {
    if(getdvarint(@ "scr_debug_redeploy_drones", 0)) {
      if(isDefined(v_pos)) {
        sphere(v_pos, i_radius, var_12db7f1af2b8a2e0, 0, 2);
      } else {
        sphere(self.origin, i_radius, var_12db7f1af2b8a2e0, 0, 2);
      }
    }

    waitframe();
  }
}

function function_22c9b53930d26515(target_scriptable) {
  self endon(#"hash_c7ed5fd77ecd0018");

  while(isDefined(self)) {
    if(getdvarint(@ "scr_debug_redeploy_drones", 0)) {
      line(self.origin, target_scriptable.origin, (1, 1, 0), 1, 0, 2);
    }

    waitframe();
  }
}

function function_c4d1ea35667e37d4(var_12db7f1af2b8a2e0) {
  if(!getdvarint(@ "scr_debug_redeploy_drones", 0)) {
    return;
  }

  while(isDefined(self)) {
    if(getdvarint(@ "scr_debug_redeploy_drones", 0)) {
      line(self.origin, self.origin + anglesToForward(self.angles) * 100, var_12db7f1af2b8a2e0, 1, 0, 2);
      line(self.origin - anglestoright(self.angles) * 75, self.origin + anglestoright(self.angles) * 75, var_12db7f1af2b8a2e0, 1, 0, 2);
    }

    waitframe();
  }
}

function function_41c7a536982a6ff5() {
  if(!getdvarint(@ "scr_debug_redeploy_drones", 0)) {
    return;
  }

  foreach(scriptable in level.var_cbf6d7a94b0fdd62.var_531f28cf3d055c11) {
    scriptable spawn_redeploy_drone();
  }

  foreach(scriptable in level.var_cbf6d7a94b0fdd62.var_dc2234786c8913dd) {
    scriptable cable_deploy();
    scriptable function_a3fd9eb43538a8fc();
  }
}

# /