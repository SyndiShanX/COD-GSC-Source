/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6c7fb6f99395d552.gsc
**********************************************/

#using script_120071a48c5721b9;
#using script_2ac9beb1e2a3768f;
#using script_4f9ce8d249a99f4a;
#using script_636bd827a012af12;
#using scripts\asm\asm;
#using scripts\common\ai;
#using scripts\common\callbacks;
#using scripts\common\math;
#using scripts\common\metabone;
#using scripts\common\scene;
#using scripts\common\scriptable;
#using scripts\common\utility;
#using scripts\mp\damagefeedback;
#using scripts\mp\gametypes\ob;
#using scripts\mp\mp_agent_damage;

#namespace namespace_8df5c627f60f0c90;

function function_ef03a666b83ea204() {}

function precache(classname, aitypescriptbundle) {
  level._effect["mars_projectile_explosion"] = loadfxasset("vfx_sat_mp_ob_ari_boss_orb_impact_1");
}

function function_3ee8405e0d6b0de8(taskid) {
  profilestart();
  callback::add(#"on_ai_damaged", &function_e28c6c48eab919a6);
  callback::add(#"on_ai_killed", &function_9f6815fb4ef00ed6);
  scriptable::scriptable_adddamagedcallback(&function_cb524e07fd6bc0cf);
  thread function_636b3ce00cdf1eb4();
  self.juggcontext = {
    #var_fb68c148d6ef3479: 1
  };
  self.ignore_list = [self];
  self.var_c127d6dcc18f3fe5 = [];
  self.phase = 1;
  thread function_8f5f99c32e041d35();
  self.var_9a2cb0d62d7b56fe = 1;
  self.noragdoll = 1;
  self.nocorpse = 1;
  self.team = "neutral";
  self.var_bcf7c6160f060ce4 = gettime() + int(utility::function_4b74c15943231980(3));
  self function_786bb6aa1b76c7ee("mars_init_complete", 1);
  profilestop();
  return anim.success;
}

function function_636b3ce00cdf1eb4() {
  self waittill(#"hash_6e39b4eb4ff01042");
  self.original_angles = self.angles;
  self.var_2cb4615f702ac36c = self gettagorigin("tag_spawn_location");
  var_b5fb4c87f1abfea2 = self gettagangles("tag_spawn_location");
  var_6c63185b6527e5e8 = (175, 1250, 175);
  self.var_8ecbccd48a575406 = spawn("trigger_box", self.var_2cb4615f702ac36c, 0, var_6c63185b6527e5e8, var_6c63185b6527e5e8);
  self.var_8ecbccd48a575406.angles = var_b5fb4c87f1abfea2;
  self.var_8ecbccd48a575406 enablelinkTo();
  self.var_8ecbccd48a575406 linkTo(self, "tag_spawn_location", (1250, 0, 0), (0, 90, 0));
}

function function_8f5f99c32e041d35() {
  self endon(#"death");
  level endon(#"game_ended");

  while(true) {
    foreach(player in level.players) {
      var_e6c91133cb8e6f9b = function_94355b822ef94542(player.origin);
      var_4b6fe86760ff0a11 = player::function_ab853a75bb4247a9(player);

      if(getdvarint(@ "hash_dade3190d513e73c", 0) == 1) {
        function_7ef3959b46836b9();
      }

      if(getdvarint(@ "hash_411da6744f3b2499", 0) == 1) {
        function_407318280eb0bbc7(player.origin);
      }

      if(!var_e6c91133cb8e6f9b || var_4b6fe86760ff0a11) {
        if(arraycontains(self.var_c127d6dcc18f3fe5, player)) {
          self.var_c127d6dcc18f3fe5 = arrayremove(self.var_c127d6dcc18f3fe5, player);
        }

        continue;
      }

      if(!arraycontains(self.var_c127d6dcc18f3fe5, player)) {
        self.var_c127d6dcc18f3fe5[self.var_c127d6dcc18f3fe5.size] = player;
      }
    }

    waitframe();
  }
}

function function_94355b822ef94542(target_pos, radius) {
  forward_vec = vectorNormalize(anglestoup(self.original_angles));
  var_e29a69e99f4d85f9 = vectorNormalize((target_pos[0], target_pos[1], self.origin[2]) - self.origin);
  var_d8d09d30e3724c59 = vectordot(forward_vec, var_e29a69e99f4d85f9);
  angle = acos(var_d8d09d30e3724c59);
  var_6c3617df60a55095 = angle < 60 || angle > 300;

  if(isDefined(radius)) {
    if(distancesquared(target_pos, self.origin) <= radius && var_6c3617df60a55095) {
      return 1;
    }
  }

  return var_6c3617df60a55095;
}

function function_28d3f05a6fe4ac36(var_e01a18a5b828616b) {
  self.phase = var_e01a18a5b828616b;

  if(var_e01a18a5b828616b == 3) {
    self setscriptablepartstate("phase", "final");
    metabone::set_metabone_state("head", "destroyed");
    metabone::function_169ab69956ed127("head", 0);
  }
}

function function_6556a3d9c5cf260e() {
  if(self getscriptablepartstate("phase") == "dead") {
    return 5;
  }

  if(self getaiblackboarddynamic("in_inactive")) {
    return 4;
  }

  if(self getaiblackboarddynamic("in_pain")) {
    return 3;
  }

  if(self getaiblackboarddynamic("in_projectile")) {
    return 2;
  }

  if(self getaiblackboarddynamic("in_dragons_breath")) {
    return 1;
  }

  return 0;
}

function function_10287b60f902efb2(var_1baa08f11fb283b7) {
  self.var_9a2cb0d62d7b56fe = 0;
  function_7a0112b3df4ad640();
  self endon(#"interrupted");
  self function_786bb6aa1b76c7ee("in_inactive", 1);

  switch (var_1baa08f11fb283b7) {
    case 0:
      return;
    case 2:
      self function_786bb6aa1b76c7ee("inactive_exit_to_rage", 1);
      utility::flag_wait("flag_phasetwo_start");
      self function_f2df0257c63f229("in_inactive");
      self.var_9a2cb0d62d7b56fe = 1;
      break;
    case 3:
      self function_786bb6aa1b76c7ee("inactive_exit_to_rage", 1);
      utility::flag_wait("flag_phasethree_start");
      self function_f2df0257c63f229("in_inactive");
      self.var_9a2cb0d62d7b56fe = 1;
      break;
    default:
      self function_f2df0257c63f229("inactive_exit_to_rage");
      thread function_5a8122034ea5bb74();

      if(!utility::flag("FLAG_MARS_HEADS_STUNNED")) {
        level utility::flag_set("FLAG_MARS_HEADS_STUNNED");
      }

      wait 10;
      self function_f2df0257c63f229("in_inactive");
      wait 15;
      self.var_9a2cb0d62d7b56fe = 1;
      break;
  }
}

function function_5a8122034ea5bb74() {
  self setscriptablepartstate("phase", "normal");
  self setscriptablepartstate("inactive", "inactive");
  wait 25;
  self setscriptablepartstate("phase", "vulnerable");
  self setscriptablepartstate("inactive", "normal");
}

function function_8c917487a8054e27() {
  self endon(#"interrupted");
  wait_time = randomfloat(0.75);
  wait wait_time;
  function_7a0112b3df4ad640();
  self function_786bb6aa1b76c7ee("in_pain", 1);
  var_6acc7b81b5df3dd9 = asm::asm_getanim(self.asmname, "pain");
  xanim = asm::asm_getxanim("pain", var_6acc7b81b5df3dd9);
  anim_length = getanimlength(xanim);
  wait anim_length;
  self function_f2df0257c63f229("in_pain");
}

function function_7a0112b3df4ad640() {
  current_state = function_6556a3d9c5cf260e();
  self function_786bb6aa1b76c7ee("interrupted", 1);
  self notify(#"interrupted");
  self notify(#"hash_dac7cb1cf36c4d8c");
  self setscriptablepartstate("attack", "idle");
  self function_f2df0257c63f229("in_projectile");
  self function_f2df0257c63f229("in_dragons_breath");
  self function_f2df0257c63f229("in_inactive");
  self.var_9a2cb0d62d7b56fe = 1;
  self function_f2df0257c63f229("in_pain");
}

function function_9a2e54ca6e558611(var_e01a18a5b828616b) {
  level.var_1ca811e79d967712.phase = var_e01a18a5b828616b;
  var_13ad97044c3b7f07 = level.is_squad_size_small ? 562 : 1125;
  var_147e7301976db302 = level.is_squad_size_small ? 900 : 1800;

  switch (var_e01a18a5b828616b) {
    case 2:
      level.var_1ca811e79d967712.var_1b427daee5caa57c = var_147e7301976db302 * 3;
      break;
    case 3:
      level.var_1ca811e79d967712.var_1b427daee5caa57c = 0;
      break;
    default:
      level.var_1ca811e79d967712.var_1b427daee5caa57c = var_147e7301976db302 * 3 + var_13ad97044c3b7f07 * 4;
      break;
  }

  level.var_1ca811e79d967712.var_1e0c729a105495d0 = 0;
}

function function_db70a947f03fd561() {
  self notify(#"hash_f87416fa1fc25f05");
  self endon(#"hash_f87416fa1fc25f05");
  level endon(#"game_ended");
  var_ef8e2982d3c148b8 = utility::getStruct("str_mars_icon", "targetname");
  obj_id = ob_story_mission_utils::function_b9cb179f9577f32a(var_ef8e2982d3c148b8.origin, undefined, undefined, "sat_ob_objectivemarker_boss", 0, 0, 0);
  objective_state(obj_id, "active");
  utility::flag_wait("aries_boss_phasethree_complete");
  ob_story_mission_utils::function_356faab252b1720a(obj_id);
  obj_id = undefined;
}

function function_cfdd1dd67476a0b6() {}

function function_8743acd63045f816(taskid) {
  if(!self getaiblackboarddynamic("mars_init_complete")) {
    return anim.failure;
  }

  if(gettime() < self.var_bcf7c6160f060ce4) {
    return anim.failure;
  }

  if(function_6556a3d9c5cf260e() != 0) {
    return anim.failure;
  }

  if(self.phase == 2) {
    return anim.failure;
  }

  if(!function_673087d280d9c565()) {
    return anim.failure;
  }

  thread function_8138594e895d03ae();
  return anim.success;
}

function function_2ad7198477b65c3f(taskid) {
  if(!self getaiblackboarddynamic("mars_init_complete")) {
    return anim.failure;
  }

  if(gettime() < self.var_bcf7c6160f060ce4) {
    return anim.failure;
  }

  if(function_6556a3d9c5cf260e() != 0) {
    return anim.failure;
  }

  if(self.phase == 1) {
    return anim.failure;
  }

  if((!isarray(self.var_c127d6dcc18f3fe5) || self.var_c127d6dcc18f3fe5.size <= 0) && self.phase != 3) {
    return anim.failure;
  }

  thread function_cd16434b9390428f();
  return anim.success;
}

function function_75b22651b276eefa() {}

function function_1aaf6882c8bbee1d() {}

function ranged_attack(amount, target_player) {
  self endon(#"death");
  self endon(#"interrupted");
  level endon(#"game_ended");

  if(!isDefined(target_player)) {
    target_player = utility::array_random(self.var_c127d6dcc18f3fe5);
  }

  forward = anglesToForward(self.angles);

  if(isDefined(self.origin)) {
    for(i = 0; i < amount; i++) {
      thread function_aaee5f86a991b81f(self.var_b3122a204c41031d[i], target_player);
    }
  }
}

function function_801fa93f7e58e10() {}

function function_cd16434b9390428f() {
  self endon(#"death");
  self endon(#"interrupted");
  level endon(#"game_ended");
  self.var_be6538d4ad1000cf = [];

  switch (self.phase) {
    case 2:
      cooldown = 8;
      waittime = 4;

      if(level.is_squad_size_small) {
        amount = 4;
      } else {
        amount = 6;
      }

      target_array = self.var_c127d6dcc18f3fe5;
      break;
    case 3:
      cooldown = function_6cf796194f513a9a();
      waittime = 1;

      if(isarray(self.var_c127d6dcc18f3fe5) && self.var_c127d6dcc18f3fe5.size > 0) {
        amount = function_e75124ffa201ec5b();
        target_array = self.var_c127d6dcc18f3fe5;
        self function_f2df0257c63f229("projectile_up");
      } else {
        amount = function_f27df2d01ad2570a();
        target_array = function_7734e172f8439510();
        self function_786bb6aa1b76c7ee("projectile_up", 1);
      }

      break;
    default:
      assertmsg("<dev string:x24>" + self.phase);
      break;
  }

  self waittill(#"hash_d7fc50931463bb39");

  foreach(player in target_array) {
    if(player::isaliveandnotinlaststand(player)) {
      thread ranged_attack(amount, player);
    }
  }

  self waittill(#"hash_467e5cdfff1a26ec");

  if(!utility::flag("flag_mars_first_homing_projectile")) {
    utility::flag_set("flag_mars_first_homing_projectile");
  }

  ai::function_b60d6069848011a2("mars_time_between_attacks", int(utility::function_4b74c15943231980(waittime)));
  ai::function_b60d6069848011a2("mars_projectile_cooldown", int(utility::function_4b74c15943231980(cooldown)));
  self function_f2df0257c63f229("in_projectile");
}

function function_aaee5f86a991b81f(var_8893a84c86b51c, target_player) {
  var_8fa1597c801fa4e5 = self gettagorigin("tag_spawn_location");
  var_6c781c970ee7be3b = self gettagangles("tag_spawn_location");
  var_8893a84c86b51c = spawn("script_model", var_8fa1597c801fa4e5);
  var_8893a84c86b51c.angles = var_6c781c970ee7be3b;
  var_8893a84c86b51c setModel("c_sat_aries_mars_boss_projectile");
  var_8893a84c86b51c setCanDamage(1);
  var_8893a84c86b51c.health = 50;
  self.ignore_list[self.ignore_list.size] = var_8893a84c86b51c;
  target_direction = vectortoangles(target_player.origin - var_8893a84c86b51c.origin);
  var_8893a84c86b51c setCanDamage(1);
  var_8893a84c86b51c.lifetime = 0;
  var_8893a84c86b51c.movement_speed = 50 + randomfloatrange(-10, 10);

  if(self getaiblackboarddynamic("projectile_up") == 1) {
    var_8893a84c86b51c.var_da5505781817efe7 = 0.42;
  } else {
    var_8893a84c86b51c.var_da5505781817efe7 = 0.6;
  }

  var_8893a84c86b51c thread function_6294533bbd09c059(self);
  var_8893a84c86b51c thread function_c2f9ad91613083af(target_player, var_6c781c970ee7be3b, self);
  var_8893a84c86b51c utility::waittill_any_in_array_or_timeout(["destroyed", "death"], 30);
  playFX(level._effect["mars_projectile_explosion"], var_8893a84c86b51c.origin);
  var_8893a84c86b51c delete();

  if(isalive(self)) {
    self.ignore_list = function_5713d46873b29625(self.ignore_list);
  }
}

function function_6294533bbd09c059(mars) {
  self endon(#"death");
  wait 0.5;
  var_62ddc858cee09ea = physics_createcontents(["physicscontents_playerclip", "physicscontents_clipshot", "physicscontents_characterproxy"]);
  var_fca64e6d43316fe8 = physics_createcontents(["physicscontents_characterproxy"]);

  while(true) {
    var_5752da8002ea4859 = self.origin;
    var_ff621bc65348dd4c = var_5752da8002ea4859 + anglesToForward(self.angles) * 50;
    var_cf5ef9b4d334b298 = physics_spherecast(var_5752da8002ea4859, var_ff621bc65348dd4c, 15, var_62ddc858cee09ea, mars.ignore_list, "physicsquery_any");
    var_140728395f8b50ce = physics_spherecast(var_5752da8002ea4859, var_ff621bc65348dd4c, 35, var_fca64e6d43316fe8, mars.ignore_list, "physicsquery_any");

    if(var_cf5ef9b4d334b298 || var_140728395f8b50ce) {
      if(var_cf5ef9b4d334b298) {
        snd::play("evt_aries_boss_orb_impt", self.origin);
      } else {
        snd::play("evt_aries_boss_orb_plr_impt", self.origin);
      }

      function_56b2a28ef5d790(mars, mars.ignore_list);
      self notify(#"destroyed");
    }

    wait 0.1;
  }
}

function function_c2f9ad91613083af(target_player, var_6c781c970ee7be3b, var_c4b641a3f687b8af) {
  self endon(#"death");
  self endon(#"destroyed");
  self endon(#"entity_deleted");

  if(!isDefined(target_player)) {
    self notify(#"destroyed");
    return;
  }

  var_d722011cf54d3d5b = self.origin;
  var_6e2ee2d896bbec08 = target_player getEye() - (0, 0, 25);
  self.var_ea82abf596b826f8 = self.angles;

  if(var_c4b641a3f687b8af getaiblackboarddynamic("projectile_up") == 1) {
    forward = anglesToForward(var_6c781c970ee7be3b) * randomfloatrange(self.movement_speed * 3.5, self.movement_speed * 4.5);
    right = anglestoright(var_6c781c970ee7be3b) * randomfloatrange(self.movement_speed * 0.75, self.movement_speed * 1.5) * (randomint(2) * 2 - 1);
    up = anglestoup(var_6c781c970ee7be3b) * randomfloatrange(self.movement_speed * 0.5, self.movement_speed * 1.5) * (randomint(2) * 2 - 1);
  } else {
    forward = anglesToForward(var_6c781c970ee7be3b) * randomfloatrange(self.movement_speed * 0.5, self.movement_speed * 1.5);
    right = anglestoright(var_6c781c970ee7be3b) * randomfloatrange(self.movement_speed * 0.75, self.movement_speed * 2.5) * (randomint(2) * 2 - 1);
    up = anglestoup(var_6c781c970ee7be3b) * randomfloatrange(self.movement_speed * 0.5, self.movement_speed * 1.5) * (randomint(2) * 2 - 1);
  }

  var_5a0e7d0feed71455 = self.origin + anglesToForward(var_6c781c970ee7be3b) * self.movement_speed;

  var_5a0e7d0feed71455 = var_5a0e7d0feed71455 + forward + right + up;
  var_e77ffdbc91796c3e = 0;

  while(self.lifetime < 1.3) {
    if(distancesquared(self.origin, var_5a0e7d0feed71455) < squared(50)) {
      var_e77ffdbc91796c3e = 1;
    }

    if(!var_e77ffdbc91796c3e) {
      var_267d01d2be2d145 = function_124c909b64a9e036(var_5a0e7d0feed71455, self.var_da5505781817efe7);
    } else {
      var_267d01d2be2d145 = anglesToForward(self.var_ea82abf596b826f8) * self.movement_speed;
    }

    new_pos = self.origin + var_267d01d2be2d145;
    new_angles = vectortoangles(new_pos - self.origin);

    self moveTo(new_pos, 0.1);
    self rotateTo(new_angles, 0.1);
    wait 0.1;

    if(!isDefined(self)) {
      return;
    }

    self.lifetime += 0.1;
    self.var_ea82abf596b826f8 = vectortoangles(self.origin - var_d722011cf54d3d5b);
    var_d722011cf54d3d5b = self.origin;
    var_becbab6b2957d3ea = distancesquared(self.origin, var_5a0e7d0feed71455);

    if(self.lifetime >= 0.52 && self.movement_speed > 15) {
      self.movement_speed *= 0.65;
    }

    if(self.lifetime >= 0.91) {
      self setscriptablepartstate("vfx", "active");
    }
  }

  var_658e30ab648bfd47 = self.lifetime + 0.5;
  self.var_da5505781817efe7 = 0.1;

  while(self.lifetime < var_658e30ab648bfd47) {
    var_267d01d2be2d145 = anglesToForward(self.var_ea82abf596b826f8) * self.movement_speed * 0.5;
    new_pos = self.origin + var_267d01d2be2d145;
    new_angles = function_62eaad298de84854(var_6e2ee2d896bbec08, self.var_da5505781817efe7);
    self moveTo(new_pos, 0.1);
    self rotateTo(new_angles, 0.1);
    wait 0.1;

    if(!isDefined(self)) {
      return;
    }

    self.lifetime += 0.1;
    self.var_ea82abf596b826f8 = vectortoangles(self.origin - var_d722011cf54d3d5b);
    var_d722011cf54d3d5b = self.origin;

    if(player::isaliveandnotinlaststand(target_player)) {
      if(!isDefined(target_player)) {
        self notify(#"destroyed");
        return;
      }

      var_6e2ee2d896bbec08 = target_player getEye() - (0, 0, 25);
    }

    if(self.var_da5505781817efe7 < 0.6) {
      self.var_da5505781817efe7 += 0.2;
    }
  }

  if(var_c4b641a3f687b8af getaiblackboarddynamic("projectile_up") == 1) {
    self.var_da5505781817efe7 = 0.21;
  } else {
    self.var_da5505781817efe7 = 0.6;
  }

  var_88717b9ebef1a384 = 7;
  var_c925f95abe106d37 = 3;
  var_70ad3d2b67564946 = 4;
  var_42eb2fd8a6098ee6 = 0;

  while(true) {
    if(var_42eb2fd8a6098ee6 < var_c925f95abe106d37) {
      self.movement_speed += var_88717b9ebef1a384;
      var_88717b9ebef1a384 += 10;
      var_42eb2fd8a6098ee6++;
    }

    var_267d01d2be2d145 = function_124c909b64a9e036(var_6e2ee2d896bbec08, self.var_da5505781817efe7);
    new_pos = self.origin + var_267d01d2be2d145;
    new_angles = vectortoangles(new_pos - self.origin);
    self moveTo(new_pos, 0.1);
    self rotateTo(new_angles, 0.1);
    wait 0.1;

    if(!isDefined(self)) {
      return;
    }

    self.lifetime += 0.1;
    self.var_ea82abf596b826f8 = vectortoangles(self.origin - var_d722011cf54d3d5b);
    var_d722011cf54d3d5b = self.origin;

    if(player::isaliveandnotinlaststand(target_player)) {
      if(!isDefined(target_player)) {
        self notify(#"destroyed");
        return;
      }

      var_6e2ee2d896bbec08 = target_player getEye() - (0, 0, 25);
    }

    self.movement_speed += 2;

    if(var_70ad3d2b67564946 > 0) {
      self.var_da5505781817efe7 += 0.05;
      var_70ad3d2b67564946--;
      continue;
    }

    if(self.var_da5505781817efe7 > 0.15) {
      self.var_da5505781817efe7 -= 0.05;
    }
  }
}

function function_56b2a28ef5d790(mars, ignore_list) {
  var_6f69c2de53a9549a = getentarrayinradius(undefined, undefined, self.origin, 120);

  if(!ob::nightmare()) {
    damage = level.is_squad_size_small ? 20 : 25;
  } else {
    damage = 100;
  }

  foreach(var_3a43bf5172bb98c1 in var_6f69c2de53a9549a) {
    if(isPlayer(var_3a43bf5172bb98c1) && mars::function_83e549c18a3cd0f9(var_3a43bf5172bb98c1, ["j_head", "j_spine4"], ignore_list)) {
      var_3a43bf5172bb98c1 dodamage(damage, self.origin, mars, undefined, "MOD_EXPLOSIVE");
    }
  }
}

function function_cb524e07fd6bc0cf(einflictor, eattacker, instance, idamage, idflags, smeansofdeath, objweapon, vdir, vpoint, modelindex, partname) {
  if(instance.type != "aries_boss_homing_projectile" || instance.destroyed) {
    return;
  }

  if(isPlayer(eattacker)) {
    eattacker damagefeedback::updatehitmarker("standard", self.health == 0, 0, 1);
  } else if(isPlayer(eattacker.owner)) {
    eattacker.owner damagefeedback::updatehitmarker("standard", self.health == 0, 0, 1);
  }

  if(instance.entity.health <= 0) {
    instance.entity notify(#"destroyed");
    snd::play("evt_aries_boss_orb_impt", instance.entity);
    return;
  }

  instance setscriptablepartstate("health", "damageable");
}

function function_124c909b64a9e036(target_pos, var_60ab41322253e19f) {
  current_angles = self.var_ea82abf596b826f8;
  var_ecd4fa56cce1a01b = anglesToForward(current_angles);
  normal = vectorNormalize(target_pos - self.origin);
  dot = vectordot(var_ecd4fa56cce1a01b, normal);

  if(dot > 0 || self.lifetime < 3) {
    target_angles = function_68874feeafbc6f03(target_pos);
    var_c299fc0ba419775f = math::angle_lerp(current_angles[0], target_angles[0], var_60ab41322253e19f);
    var_c299fb0ba419752c = math::angle_lerp(current_angles[1], target_angles[1], var_60ab41322253e19f);
    var_c299fe0ba4197bc5 = math::angle_lerp(current_angles[2], target_angles[2], var_60ab41322253e19f);
    var_562085c3a13bb970 = (var_c299fc0ba419775f, var_c299fb0ba419752c, var_c299fe0ba4197bc5);
    forward_dir = anglesToForward(var_562085c3a13bb970);
  } else {
    forward_dir = anglesToForward(self.angles);
  }

  return vectorNormalize(forward_dir) * self.movement_speed;
}

function private function_68874feeafbc6f03(target_pos) {
  target_angles = vectortoangles(target_pos - self.origin);
  return target_angles;
}

function private function_62eaad298de84854(target_pos, var_60ab41322253e19f) {
  current_angles = self.var_ea82abf596b826f8;
  target_angles = function_68874feeafbc6f03(target_pos);
  var_c299fc0ba419775f = math::angle_lerp(current_angles[0], target_angles[0], var_60ab41322253e19f);
  var_c299fb0ba419752c = math::angle_lerp(current_angles[1], target_angles[1], var_60ab41322253e19f);
  var_c299fe0ba4197bc5 = math::angle_lerp(current_angles[2], target_angles[2], var_60ab41322253e19f);
  return (var_c299fc0ba419775f, var_c299fb0ba419752c, var_c299fe0ba4197bc5);
}

function private function_6cf796194f513a9a() {
  if(level.is_squad_size_small) {
    switch (level.var_1ca811e79d967712.var_17ea8813001dfbb2) {
      case 2:
        return 10;
      case 1:
        return 5;
      default:
        return 15;
    }

    return;
  }

  switch (level.var_1ca811e79d967712.var_17ea8813001dfbb2) {
    case 2:
      return 7;
    case 1:
      return 5;
    default:
      return 10;
  }
}

function private function_e75124ffa201ec5b() {
  if(level.is_squad_size_small) {
    switch (level.var_1ca811e79d967712.var_17ea8813001dfbb2) {
      case 2:
        return 6;
      case 1:
        return 8;
      default:
        return 4;
    }

    return;
  }

  switch (level.var_1ca811e79d967712.var_17ea8813001dfbb2) {
    case 2:
      return 8;
    case 1:
      return 10;
    default:
      return 6;
  }
}

function private function_f27df2d01ad2570a() {
  if(level.is_squad_size_small) {
    switch (level.var_1ca811e79d967712.var_17ea8813001dfbb2) {
      case 2:
        return 4;
      case 1:
        return 8;
      default:
        return 2;
    }

    return;
  }

  switch (level.var_1ca811e79d967712.var_17ea8813001dfbb2) {
    case 2:
      return 5;
    case 1:
      return 10;
    default:
      return 3;
  }
}

function function_3ea4c2e9658ae55a() {}

function function_8138594e895d03ae(var_e4abc4e8befc38d6) {
  self endon(#"death");
  self endon(#"interrupted");
  level endon(#"game_ended");

  if(!var_e4abc4e8befc38d6) {
    self setscriptablepartstate("attack", "dragons_breath_tell");
    self waittill(#"hash_c85dddc234bbaed6");
    self setscriptablepartstate("attack", "idle");
    self waittill(#"dragons_breath_start");
    childthread function_71c3a1bdcfbc4507();
    self setscriptablepartstate("attack", "dragons_breath");
    self waittill(#"hash_3abcdd3aaaf1ee0d");
    self setscriptablepartstate("attack", "idle");
    self waittill(#"hash_dac7cb1cf36c4d8c");

    if(!utility::flag("flag_mars_first_dragon_breath")) {
      utility::flag_set("flag_mars_first_dragon_breath");
    }
  } else {
    self waittill(#"hash_dac7cb1cf36c4d8c");
  }

  if(var_e4abc4e8befc38d6) {
    cooldown = 0;
    waittime = 0;
  } else {
    switch (self.phase) {
      case 1:
        cooldown = level.is_squad_size_small ? 8 : 6;
        waittime = 2;
        break;
      case 3:
        cooldown = level.is_squad_size_small ? 10 : 8;
        waittime = 1;
        break;
      default:
        assertmsg("<dev string:x58>" + self.phase);
        break;
    }
  }

  ai::function_b60d6069848011a2("mars_time_between_attacks", int(utility::function_4b74c15943231980(waittime)));
  ai::function_b60d6069848011a2("mars_dragons_breath_cooldown", int(utility::function_4b74c15943231980(cooldown)));
  self function_f2df0257c63f229("in_dragons_breath");
}

function function_71c3a1bdcfbc4507() {
  self endon(#"hash_3abcdd3aaaf1ee0d");
  var_3fb89cc70bd41d0 = self.var_8ecbccd48a575406;

  if(getdvarint(@ "hash_a1e14e0a7bfeda9c", 0) == 1) {
    childthread function_9e4798bb69a208c(var_3fb89cc70bd41d0);
  }

  affected_players = [];

  while(self getaiblackboarddynamic("in_dragons_breath")) {
    var_3fb89cc70bd41d0 waittill(#"trigger", triggerer);

    if(isPlayer(triggerer) && !arraycontains(affected_players, triggerer) && mars::function_83e549c18a3cd0f9(triggerer, ["j_head", "j_spine4", "tag_origin"], [self], "j_flower_face") && player::isaliveandnotinlaststand(triggerer)) {
      triggerer thread function_d34c3daa9f3157b7(self);
      affected_players[affected_players.size] = triggerer;
    }
  }
}

function function_d34c3daa9f3157b7(mars) {
  direction = vectorNormalize(self.origin - mars.origin + (0, 0, 700));
  damage = level.is_squad_size_small ? 75 : 100;
  self shellshock("concussion_grenade_mp", 2);
  knock_back(direction, 500);
  self dodamage(damage, self.origin, mars, undefined, "MOD_EXPLOSIVE");
  self playrumbleonpositionforclient("artillery_rumble_heavy", self.origin);
  snd::play("evt_aries_boss_breath_impt");
}

function function_9b235dc3180dade5() {}

function function_e28c6c48eab919a6(params) {
  self.health = 9999;

  if(function_6556a3d9c5cf260e() == 5 || params.smeansofdeath == "MOD_TRIGGER_HURT") {
    return;
  }

  damage = params.idamage;
  params.var_4f9d5587bf9a2b1e = 0;

  if(function_bc3c0223dcb50b0a()) {
    level utility::flag_set("flag_mars_players_shoot_immune_heads");
    damage = 1;
  } else if(self.phase == 3 && params.objweapon.classname == "sniper") {
    damage = min(getdvarfloat(@ "hash_ca4c260c5a56d0a2", 0.5) * damage, 200);
  } else if(params.shitloc != "torso_lower") {
    damage = 1;
  }

  if(isPlayer(params.eattacker)) {
    if(self.phase == 3 && params.shitloc == "torso_lower") {
      params.eattacker damagefeedback::updatehitmarker("standard", self.health == 0, 1, 1);
    } else {
      params.eattacker damagefeedback::updatehitmarker("standard", self.health == 0, 0, 1);
    }
  } else if(isPlayer(params.eattacker.owner)) {
    if(self.phase == 3 && params.shitloc == "torso_lower") {
      params.eattacker.owner damagefeedback::updatehitmarker("standard", self.health == 0, 1, 1);
    } else {
      params.eattacker.owner damagefeedback::updatehitmarker("standard", self.health == 0, 0, 1);
    }
  }

  if(!utility::flag("flag_mars_first_emitter_damaged")) {
    utility::flag_set("flag_mars_first_emitter_damaged");
  }

  if(isexplosivedamagemod(params.smeansofdeath)) {
    damage = 300;
  }

  if(metabone::function_83525a0b05843168()) {
    params.metabonename = metabone::function_b7f4a00525689bee(params);
  } else {
    params.metabonename = metabone::get_metabone_name(params.shitloc, params.partname, params.vpoint, params.vdir);

    if(isexplosivedamagemod(params.smeansofdeath) && !isDefined(params.metabonename)) {
      var_d906f3558dfa031f = metabone::function_30d906ccb9fe2142("Types_Armor");

      if(var_d906f3558dfa031f.size > 0) {
        params.metabonename = utility::array_random(var_d906f3558dfa031f);
      }
    }

    armor_data = metabone::function_ae1fbe819833ff94(params.metabonename, "Types_Armor");

    if(isDefined(armor_data)) {
      params.var_d5020ae6ddd07b6e = isexplosivedamagemod(params.smeansofdeath) ? armor_data.explosivedamagemod : armor_data.damagemod;
      params.var_4f9d5587bf9a2b1e = isDefined(params.var_d5020ae6ddd07b6e);
      assert(isDefined(params.var_d5020ae6ddd07b6e), "<dev string:x89>" + params.metabonename + "<dev string:xb4>" + metabone::function_81906360882441d4(params.metabonename) + "<dev string:xc0>" + (metabone::is_metabone_destroyed(params.metabonename) ? "<dev string:xd1>" : "<dev string:xd6>"));
    }

    if(params.var_4f9d5587bf9a2b1e) {
      assert(params.var_d5020ae6ddd07b6e <= 1);
      damage = 1;
    }
  }

  if(metabone::function_3866ce438fcee825()) {
    params.var_25fe7f0c967938d9 = metabone::function_d985a5fbf5939161(params);
  }

  if(params.metabonename && !metabone::function_30716bbed991d974(params.metabonename)) {
    damage = function_465118f4b59b23c5(params);
  }

  if(self.phase != 3) {
    damage = 1;
  }

  if(self.var_cce7c67ea2da8902) {
    damage = min(damage, self.var_cce7c67ea2da8902);
    self.var_cce7c67ea2da8902 -= damage;
  } else {
    level.var_1ca811e79d967712.var_1e0c729a105495d0 += damage;
  }

  if(level.var_1ca811e79d967712.var_ab17dbc9f24203b5 == 0) {
    level.var_1ca811e79d967712 thread mars::function_395ca69e4bd74f7b();
    level.var_1ca811e79d967712 notify(#"hash_4615bffaa240ac4f");
  }

  if(self.var_cce7c67ea2da8902 <= 0) {
    self notify(#"fake_death");
    function_9f6815fb4ef00ed6(undefined);
  }
}

function function_465118f4b59b23c5(dmg_struct) {
  if(self.damageshield) {
    return dmg_struct.idamage;
  }

  if(isDefined(dmg_struct.metabonename)) {
    var_e891a1a60bae08c5 = metabone::function_906751e54d1bf5b3(dmg_struct.metabonename);
    b_destroyed = metabone::damage_metabone(dmg_struct.metabonename, dmg_struct.idamage, dmg_struct.eattacker, dmg_struct.einflictor, dmg_struct.vdir);

    if(dmg_struct.var_4f9d5587bf9a2b1e && isDefined(self.modifiedidflags)) {
      self.modifiedidflags |= 512;

      if(b_destroyed) {
        self.modifiedidflags |= 1024;
      }
    }

    var_20049f434bd68701 = 0;

    if(isDefined(var_e891a1a60bae08c5)) {
      var_20049f434bd68701 = b_destroyed ? var_e891a1a60bae08c5 : var_e891a1a60bae08c5 - metabone::function_906751e54d1bf5b3(dmg_struct.metabonename);
    }

    return 0;
  }

  return dmg_struct.idamage;
}

function function_9f6815fb4ef00ed6(params) {
  function_7a0112b3df4ad640();
  self setscriptablepartstate("phase", "dead");
  metabone::function_169ab69956ed127("head", 1);
  metabone::set_metabone_state("head", "disabled");
  self function_786bb6aa1b76c7ee("in_death", 1);
  level.var_1ca811e79d967712.var_17ea8813001dfbb2 -= 1;
  level.var_1ca811e79d967712 notify(#"hash_bb1854231d44edd2");
  utility::flag_set("flag_mars_head_destroyed");
}

function function_673087d280d9c565() {
  if(!isarray(self.var_c127d6dcc18f3fe5) || self.var_c127d6dcc18f3fe5.size == 0) {
    return;
  }

  var_bd9e4297979163 = 0;
  var_af539d054e4c8267 = floor(self.var_c127d6dcc18f3fe5.size * 0.5 * 100);

  foreach(player in self.var_c127d6dcc18f3fe5) {
    var_3f2a7cad0c7228e3 = player.origin[2] - level.var_1ca811e79d967712.var_18a3bd3521fb7c95.origin[2] > 250 && !player isjumping();

    if(var_3f2a7cad0c7228e3) {
      var_bd9e4297979163 += 100;
    }
  }

  self function_f2df0257c63f229("dragons_breath_high");

  if(var_bd9e4297979163 > var_af539d054e4c8267) {
    self function_786bb6aa1b76c7ee("dragons_breath_high", 1);
  }

  self function_f2df0257c63f229("dragons_breath_left");
  direction = randomint(2);

  if(direction == 0) {
    self function_786bb6aa1b76c7ee("dragons_breath_left", 1);
  }

  return 1;
}

function knock_back(direction, magnitude) {
  self setOrigin(self.origin + (0, 0, 20));
  self setvelocity(direction * magnitude);
}

function function_e5e4f769eb69796b(mars_stalk_scene) {
  mars_stalk_scene scene::play(self.var_18a3bd3521fb7c95, "idle_loop");
  self notify(#"notify_stalk_idle_finished");
}

function function_b9a054cc6f3e702f() {
  self endon(#"death");
  level endon(#"aries_boss_phasethree_complete");
  var_2a888c8e42f15261 = ["mars_phasetwo_start", "mars_phasethree_start", "weak_point_destroyed", "notify_mars_inactive", "notify_stalk_idle_finished"];
  self.var_18a3bd3521fb7c95 thread function_43dac65d445f4264();

  mars_stalk_scene = utility::getStruct("mars_stalk_scene", "targetname");

  while(true) {
    thread function_e5e4f769eb69796b(mars_stalk_scene);
    var_2b7aca44481707cd = utility::waittill_any_in_array_return(var_2a888c8e42f15261);

    switch (var_2b7aca44481707cd) {
      case #"hash_18b595ff1bc0ac10":
        foreach(head in self.var_e03a976980256ff1) {
          head thread function_8c917487a8054e27();
        }

        mars_stalk_scene scene::play(self.var_18a3bd3521fb7c95, "pain");
        break;
      case #"hash_1cd96563aec122d":
      case #"hash_7d6dcf45ac1f7f87":
        level.var_1ca811e79d967712.var_18a3bd3521fb7c95 setscriptablepartstate("stalk_body", "active");
        mars_stalk_scene scene::play(self.var_18a3bd3521fb7c95, "rage_02");

        foreach(player in level.players) {
          earthquake(10, 4, player.origin, 10);
        }

        break;
      case #"hash_f25677909e4b12b4":
        level.var_1ca811e79d967712.var_18a3bd3521fb7c95 setscriptablepartstate("stalk_body", "inactive");
        break;
      case #"hash_135c71f4358a2e62":
        break;
      default:
        break;
    }
  }
}

function function_43dac65d445f4264() {
  while(true) {
    level.var_1ca811e79d967712.var_18a3bd3521fb7c95 waittill(#"damage", idamage, eattacker, direction_vec, var_5fb4fe43f49ba675, means_of_death);

    if(means_of_death == "MOD_TRIGGER_HURT") {
      continue;
    }

    if(level.var_1ca811e79d967712.var_ab17dbc9f24203b5) {
      mp_agent_damage::function_eb8ba16055d6da7c(eattacker, self, "tag_origin", undefined, undefined, idamage, var_5fb4fe43f49ba675, 1);
      continue;
    }

    mp_agent_damage::function_eb8ba16055d6da7c(eattacker, self, "tag_origin", undefined, undefined, 1, var_5fb4fe43f49ba675);
    level.var_1ca811e79d967712.var_1e0c729a105495d0 += 1;
    level.var_1ca811e79d967712 mars::function_395ca69e4bd74f7b();
  }
}

function private function_bc3c0223dcb50b0a() {
  var_5a0c9f5478994ef6 = level.var_1ca811e79d967712.var_18a3bd3521fb7c95 getscriptablepartstate("stalk_body") == "inactive";
  var_aec122de4e137485 = metabone::function_81906360882441d4("head") == "disabled";
  return !self.var_9a2cb0d62d7b56fe || var_5a0c9f5478994ef6 || var_aec122de4e137485;
}

function private function_7734e172f8439510() {
  active_players = [];

  foreach(player in level.players) {
    if(player::isaliveandnotinlaststand(player)) {
      active_players[active_players.size] = player;
    }
  }

  return active_players;
}

function function_3989edafd8102783() {}

function function_7c53a041cf2aba3f() {
  var_18a3bd3521fb7c95 = self;

  while(true) {
    waitframe();
    partstate = var_18a3bd3521fb7c95 getscriptablepartstate("<dev string:xdc>");

    if(partstate == "<dev string:xe7>") {
      print3d(self.origin, "<dev string:xee>", (0, 1, 0));
      continue;
    }

    if(partstate == "<dev string:x101>") {
      print3d(self.origin, "<dev string:x10a>", (0, 1, 0));
      continue;
    }

    print3d(self.origin, "<dev string:x11f>", (0, 1, 0));
  }
}

function function_7ef3959b46836b9() {
  state = function_6556a3d9c5cf260e();

  switch (state) {
    case 0:
      print3d(self.origin, "<dev string:x133>", (0, 1, 0));
      break;
    case 1:
      print3d(self.origin, "<dev string:x138>", (0, 1, 0));
      break;
    case 2:
      print3d(self.origin, "<dev string:x148>", (0, 1, 0));
      break;
    case 3:
      print3d(self.origin, "<dev string:x153>", (0, 1, 0));
      break;
    case 4:
      print3d(self.origin, "<dev string:x158>", (0, 1, 0));
      break;
    case 5:
      print3d(self.origin, "<dev string:x161>", (0, 1, 0));
      break;
    default:
      break;
  }
}

function function_407318280eb0bbc7(target_pos) {
  forward_vec = vectorNormalize(anglestoup(self.original_angles));
  var_e29a69e99f4d85f9 = vectorNormalize((target_pos[0], target_pos[1], self.origin[2]) - self.origin);
  var_d8d09d30e3724c59 = vectordot(forward_vec, var_e29a69e99f4d85f9);
  angle = acos(var_d8d09d30e3724c59);
  var_1d1cdc486f89ee58 = (1, 0, 0);

  if(angle < 60 || angle > 300) {
    var_1d1cdc486f89ee58 = (0, 1, 0);
  }

  utility::draw_cone(self.origin, forward_vec, 5000, 120, var_1d1cdc486f89ee58, undefined, undefined, undefined, 1);
}

function function_9e4798bb69a208c(var_3fb89cc70bd41d0) {
  while(self getaiblackboarddynamic("<dev string:x166>")) {
    drawtrigger(var_3fb89cc70bd41d0, (0, 1, 1), 0, 2);
    wait 0.025;
  }
}

# /