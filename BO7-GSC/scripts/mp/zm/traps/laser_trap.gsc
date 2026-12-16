/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\traps\laser_trap.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\mp\zm\traps\trap_core.gsc;
#using script_4f9ce8d249a99f4a;
#using scripts\mp\zm\systems\zm_vo.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\ai\aitypes\zombie_base\zombie_base_dismemberment.gsc;
#using scripts\common\callbacks;
#using scripts\common\metabone;
#using scripts\common\status_effects\effect_burn;
#using scripts\common\status_effects\status_effects;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;

#namespace namespace_9d4f19770614a08d;

function init() {
  level._effect["laser_trap_beam"] = loadfxasset("vfx_sat_levels_zm_ruby_laser_trap_red");
  level._effect["laser_trap_beam_trail"] = loadfxasset("vfx_sat_levels_zm_ruby_laser_trap_red_t");
  level._effect["laser_trap_mirror_impact"] = loadfxasset("vfx_sat_levels_zm_ruby_laser_trap_mirrors_impact");
  level.var_2ecf6f4762804dbe = getdvarint(@ "hash_f7d23d3c07de4f6c", 0);
  level.var_6d1e61931ddffebb = getdvarint(@ "hash_99b4e751ae5391e5", 1);
  level utility::flag_wait("begin_round_logic");
  var_72be1d6859e3c373 = getEntArray("corridor_ent", #script_noteworthy);

  foreach(ent in var_72be1d6859e3c373) {
    ent disconnectPaths();
  }

  namespace_10a2622e5cab3909::function_63a557f0f22161af("laser_trap_switch", &function_5103a473c11743ab, &function_5332008bf3c15082);
  level utility::flag_wait("laser_trap_switch_trap_init_finished");
  level.laser_trap_emitter = getEnt("laser_trap_emitter", #targetname);
  level.laser_trap_coil = getEnt("laser_trap_coil", #targetname);
  var_b7d3551bf7dac03e = [];

  foreach(var_f5d93163bb80f7b in level.var_f301c0b95ea728e2) {
    if(var_f5d93163bb80f7b.targetname == "laser_trap_switch") {
      var_b7d3551bf7dac03e = arraycombine(var_b7d3551bf7dac03e, var_f5d93163bb80f7b.var_243a1acc47edb76);
      var_f5d93163bb80f7b.var_8cb293bbcf96b67[0].interact.origin += (0, 8, 45);
    }
  }

  foreach(var_aa790d02e7514cad in var_b7d3551bf7dac03e) {
    var_aa790d02e7514cad.sbl = var_aa790d02e7514cad.var_7aec9808165fa725;
    var_2d24cb374d17f3cc = var_aa790d02e7514cad;

    while(true) {
      var_2d24cb374d17f3cc.original_position = var_2d24cb374d17f3cc.origin;

      if(!isDefined(var_2d24cb374d17f3cc.target)) {
        break;
      }

      var_10ad08b54bcfb943 = utility::getStruct(var_2d24cb374d17f3cc.target, "targetname");
      var_10ad08b54bcfb943.sbl = utility::spawn_model(var_10ad08b54bcfb943.script_modelname, var_10ad08b54bcfb943.origin, var_10ad08b54bcfb943.angles);
      var_2d24cb374d17f3cc.reflector = var_10ad08b54bcfb943;
      var_2d24cb374d17f3cc = var_10ad08b54bcfb943;
      var_2d24cb374d17f3cc.attack_entity = var_aa790d02e7514cad.attack_entity;
    }
  }
}

function function_5103a473c11743ab(activator) {
  params = spawnStruct();
  params.activator = activator;
  params.var_359a765be5422f83 = self;
  level.laser_trap_emitter setscriptablepartstate("fx", "on");
  level.laser_trap_coil setscriptablepartstate("fx", "start");
  level callback::callback("on_laser_trap_activated", params);

  if(isDefined(activator) && !activator utility::ent_flag("laser_trap_first_kill_vo")) {
    if(!level callback::exists("on_zombie_ai_killed", &function_f00c0f833e8147fc)) {
      level callback::add("on_zombie_ai_killed", &function_f00c0f833e8147fc);
    }
  }

  thread function_31180ced8739f3a();
}

function function_5332008bf3c15082(activator) {
  params = spawnStruct();
  params.activator = activator;
  params.var_359a765be5422f83 = self;
  level.laser_trap_emitter setscriptablepartstate("fx", "off");
  level.laser_trap_coil setscriptablepartstate("fx", "end");
  level callback::callback("on_laser_trap_deactivated", params);
  level callback::remove("on_zombie_ai_killed", &function_f00c0f833e8147fc);
  thread function_a0283160c3c6c552();
}

function function_31180ced8739f3a() {
  for(var_2d24cb374d17f3cc = self; true; var_2d24cb374d17f3cc = var_2d24cb374d17f3cc.reflector) {
    if(!isDefined(var_2d24cb374d17f3cc.reflector)) {
      break;
    }

    var_2d24cb374d17f3cc thread function_e4db3ed92b22cbb6();
    var_2d24cb374d17f3cc thread function_9f4f43d9cb546a86();
  }
}

function function_e4db3ed92b22cbb6() {
  if(self.reflector.script_noteworthy == "moveable") {
    self.beam_fx = playfxontagsbetweenclients(level._effect["laser_trap_beam"], self.sbl, "tag_origin", self.reflector.sbl, "tag_origin");
    self.reflector thread function_e9e19762bec914b0(int(self.reflector.script_parameters));
  } else {
    self.var_6eaba06e400e8633 = utility::spawn_tag_origin(self.origin, self.reflector.sbl.origin - self.sbl.origin);
    self.var_6eaba06e400e8633 show();
    playFXOnTag(utility::getfx("laser_trap_beam_trail"), self.var_6eaba06e400e8633, "tag_origin");
    thread function_760cde12bfdbf079(self.sbl.origin, self.reflector.sbl.origin);
  }

  playFXOnTag(utility::getfx("laser_trap_mirror_impact"), self.reflector.sbl, "tag_origin");
}

function function_760cde12bfdbf079(start_pos, end_pos) {
  level endon(#"game_ended");
  self endon(#"laser_fully_stopped");

  while(true) {
    self.var_6eaba06e400e8633 moveTo(end_pos, 0.2);
    self.var_6eaba06e400e8633 waittill(#"movedone");
    self.var_6eaba06e400e8633 moveTo(start_pos, 0.2);
    self.var_6eaba06e400e8633 waittill(#"movedone");
  }
}

function function_e9e19762bec914b0(range) {
  level endon(#"game_ended");
  self endon(#"hash_364ee2c9467c44cc");

  while(true) {
    move_offset = (randomfloatrange(range * -1, range), randomfloatrange(range * -1, range), 0);
    var_6a5d874d33e714ad = self.original_position + move_offset;
    move_time = length(var_6a5d874d33e714ad - self.original_position) / 20;
    self.sbl moveTo(var_6a5d874d33e714ad, move_time);
    self.sbl waittill(#"movedone");
    self.sbl moveTo(self.original_position, move_time);
    self.sbl waittill(#"movedone");
  }
}

function function_9f4f43d9cb546a86() {
  level endon(#"game_ended");
  self endon(#"laser_fully_stopped");

  while(true) {
    hit_result = trace::ray_trace_get_all_results(self.sbl.origin, self.reflector.sbl.origin, [self.sbl, self.reflector.sbl]);

    foreach(var_f3c8f7159485774c in hit_result) {
      if(isai(var_f3c8f7159485774c["entity"]) || isPlayer(var_f3c8f7159485774c["entity"])) {
        thread function_94ec982093de4b87(var_f3c8f7159485774c["entity"], var_f3c8f7159485774c["position"]);
      }
    }

    wait 0.25;
  }
}

function function_94ec982093de4b87(ent, hit_pos) {
  if(isPlayer(ent) && !player::isinlaststand(ent)) {
    var_f170b524015f6863 = ent.maxhealth / 30;
    ent dodamage(var_f170b524015f6863, ent.origin, self.attack_entity, self.attack_entity, "MOD_PROJECTILE");
    ent earthquakeforplayer(0.3, 0.2, ent.origin, 200);
    ent playRumbleOnEntity("damage_heavy");
    return;
  }

  var_39f6df9d1df03aa6 = 0;

  if(!isDefined(ent.var_9e2003a231a8ec2f) || gettime() - ent.var_9e2003a231a8ec2f > 10000) {
    var_39f6df9d1df03aa6 = 1;
    ent.var_9e2003a231a8ec2f = gettime();
  }

  if(var_39f6df9d1df03aa6) {
    wait 0.2;
  }

  if(isalive(ent) && !ent isragdoll() && isagent(ent) && isDefined(self.attack_entity.activator)) {
    ent thread effect_burn::burn(2, 10, 1);
    function_528fae578354c46a(ent, self.attack_entity, hit_pos);
  }
}

function function_528fae578354c46a(zombie, eattacker, trace_position) {
  if(isai(zombie) && isalive(zombie) && isDefined(zombie.subclass) && !zombie status_effects::function_98e705c3c729bbbc("charm")) {
    current_round = undefined;

    if(zombie.type == "zombie") {
      current_round = zombie zombie_utils::function_4bf8f8029470b1a();
    } else {
      current_round = namespace_9d8e359c3b1041e5::function_57de0ca2e80536a1();
    }

    n_damage = namespace_9d8e359c3b1041e5::function_870440d8340968c0("zombie_base", current_round) * 0.4;
    var_f787c4352c571edd = zombie.aicategory;
    var_b224b23a0e5acc9d = zombie.subclass;

    if(level.var_6d1e61931ddffebb) {
      zombie function_143569cb3466f472();
    }

    zombie.var_a13bed1ac47e1b2c = 1;

    switch (zombie.subclass) {
      case #"hash_99a38be9e88b5244":
      case #"hash_f297af39454fdc7b":
        if(zombie.health > n_damage) {
          zombie thread function_d7e2441210a5f41a(eattacker);
        }

        zombie dodamage(n_damage, zombie.origin, eattacker, eattacker, "MOD_UNKNOWN", "<explicitweaponnone>", trace_position, undefined, 1073741824);
        break;
      case #"hash_2f5c52f1e6ef9284":
        if(!isDefined(zombie.var_f5b407724684cb72)) {
          zombie.var_f5b407724684cb72 = 0;
        }

        zombie.var_f5b407724684cb72++;

        if(zombie.var_f5b407724684cb72 == 1) {
          zombie thread metabone::destroy_metabone("armored_head");
        } else if(zombie.var_f5b407724684cb72 >= 2 && zombie.health > n_damage) {
          zombie thread metabone::destroy_metabone("armored_torso");
        }

        zombie dodamage(n_damage, zombie.origin, eattacker, eattacker, "MOD_UNKNOWN", "<explicitweaponnone>", trace_position, undefined, 1073741824);
        break;
      default:
        zombie dodamage(n_damage, trace_position, eattacker, eattacker, "MOD_UNKNOWN", "<explicitweaponnone>", trace_position, undefined, 1073741824);
        break;
    }
  }
}

function function_143569cb3466f472() {
  if(!val::get("allow_dismember") || self.damageshield) {
    return;
  }

  if(isDefined(self.var_2d3d09afa922ca52)) {
    if(gettime() - self.var_2d3d09afa922ca52 < 2000) {
      return;
    }
  }

  rand = randomintrange(0, 100);

  if(rand <= 15) {
    namespace_b76ff2659823e89d::function_6b9f02ef952ce7bc();
  } else if(rand <= 30) {
    namespace_b76ff2659823e89d::function_a3c15cd570e1bb61();
  } else if(rand <= 70) {
    namespace_b76ff2659823e89d::function_23662fef6059e456();
    namespace_b76ff2659823e89d::function_5ffc67d5fab935e3();
  } else {
    namespace_b76ff2659823e89d::dismember_head(0);
  }

  self.var_2d3d09afa922ca52 = gettime();
}

function private function_d7e2441210a5f41a(eattacker) {
  var_7d8cbf3bab4a1695 = ["armored_head", "armored_torso"];

  foreach(part in var_7d8cbf3bab4a1695) {
    thread metabone::destroy_metabone(part);
  }

  if(self.health / 3 > 10) {
    self dodamage(self.health / 3, self.origin, eattacker, eattacker, "MOD_UNKNOWN", "<explicitweaponnone>");
  }
}

function function_a0283160c3c6c552() {
  var_2d24cb374d17f3cc = self;

  while(true) {
    var_2d24cb374d17f3cc notify(#"hash_364ee2c9467c44cc");

    if(var_2d24cb374d17f3cc.sbl.origin != var_2d24cb374d17f3cc.original_position) {
      var_2d24cb374d17f3cc.sbl moveTo(var_2d24cb374d17f3cc.original_position, 1);
    }

    if(isDefined(var_2d24cb374d17f3cc.beam_fx)) {
      var_2d24cb374d17f3cc.beam_fx utility::delaycall(1, &delete);
      var_2d24cb374d17f3cc thread utility::delay_notify(1, "laser_fully_stopped");
    } else if(isDefined(var_2d24cb374d17f3cc.var_6eaba06e400e8633)) {
      utility::noself_delaycall(1, &killfxontag, level._effect["laser_trap_beam_trail"], var_2d24cb374d17f3cc.var_6eaba06e400e8633, "tag_origin");
      var_2d24cb374d17f3cc thread utility::delay_notify(1, "laser_fully_stopped");
      var_2d24cb374d17f3cc.var_6eaba06e400e8633 utility::delaycall(1 + level.framedurationseconds, &delete);
    }

    if(!isDefined(var_2d24cb374d17f3cc.reflector)) {
      break;
    }

    var_2d24cb374d17f3cc = var_2d24cb374d17f3cc.reflector;
    utility::noself_delaycall(1, &killfxontag, level._effect["laser_trap_mirror_impact"], var_2d24cb374d17f3cc.sbl, "tag_origin");
  }
}

function private function_f00c0f833e8147fc(params) {
  if(!isDefined(params.eattacker.activator)) {
    return;
  }

  if(params.eattacker.activator utility::ent_flag("laser_trap_first_kill_vo")) {
    return;
  }

  level callback::remove("on_zombie_ai_killed", &function_f00c0f833e8147fc);
  params.eattacker.activator utility::ent_flag_set("laser_trap_first_kill_vo");
  var_db75d3de862ce072 = params.eattacker.activator zm_vo::function_8c1a12974bd11f01(#"laser_trap_first_kill_vo");

  if(!var_db75d3de862ce072) {
    params.eattacker.activator utility::ent_flag_clear("laser_trap_first_kill_vo");
  }
}