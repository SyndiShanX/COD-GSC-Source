/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3397bed1b741f042.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\ai;
#using scripts\common\devgui;
#using scripts\common\math;
#using scripts\common\metabone;
#using scripts\common\trace;
#using scripts\common\utility;

#namespace zombie_deathworm;

function function_c656aff8b16e1569(aitypescriptbundle) {
  settings = zombie_utils::function_a225e7aa4a243fb2(aitypescriptbundle);

  if(isDefined(settings)) {
    utility::add_fx("deathworm_beam_vfx", settings.beamvfx);
  }
}

function function_239d52aeeea5099f() {
  self.var_37a9fb5377b0af05 = undefined;
  self.var_88ab1c52f71478cb = 0;
  self.var_349b707e6f202680 = 400;
  self.var_ff47c90d8e7e1966 = 0;
  self.var_6bb47f7753e4188d = 0;
  self.var_e772b21032e2f411 = undefined;
  self.var_d2345c617e4e4fc1 = spawn("script_model", self.origin);
  self.var_d2345c617e4e4fc1 setModel(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_f4615ecafed1394d);
  thread utility::delete_on_death(self.var_d2345c617e4e4fc1);
  thread function_7c758e39cf7d3bc4();

  function_5b0fa9d8d55bc092();
}

function function_6a45376d254099c2(asmname, statename, tostatename, params) {
  var_d1bc21baf5f18f5d = gettime() - self.var_ff47c90d8e7e1966;
  var_eb521c2b49a782ab = function_2829b8b0cdd3a4ac() + function_7e22754258e59d49();

  if(var_eb521c2b49a782ab > 0 && var_d1bc21baf5f18f5d >= var_eb521c2b49a782ab) {
    function_ba3b0c32f8e1d7a1("<dev string:x24>");

    return true;
  }

  return false;
}

function private function_7e22754258e59d49() {
  return getdvarfloat(@ "worm_beam_pause_time", 600);
}

function private function_2829b8b0cdd3a4ac() {
  return self.var_a4a2b1f3f3b58ce9;
}

function private function_4f723fcaf2ed1d76() {
  self endon(#"death");
  self endon(#"beam_attack_end");
  self.var_a4a2b1f3f3b58ce9 = getdvarfloat(@ "worm_beam_time", 2000);
  var_4912869f02b165bf = [[self.var_24610c747736231e]]();
  var_9c18eb30cf6a1214 = [[self.var_3c8a8a999d3d0d2e]]();
  var_121423597bb042b0 = self.health < self.maxhealth * 0.5;

  if(gettime() - self.var_6bb47f7753e4188d < 30000 || var_4912869f02b165bf >= 4 || var_4912869f02b165bf > 1 && var_9c18eb30cf6a1214 >= 1 || var_121423597bb042b0) {
    self.var_a4a2b1f3f3b58ce9 *= 0.5;
  }

  target_yaw = 0;

  if(isDefined(self.var_37a9fb5377b0af05)) {
    var_a6d03668774ca8ed = (0, 0, 0);

    if(isagent(self.var_37a9fb5377b0af05) || isPlayer(self.var_37a9fb5377b0af05)) {
      var_a6d03668774ca8ed = self.var_37a9fb5377b0af05 getvelocity();

      if(isDefined(self.var_37a9fb5377b0af05.vehicle)) {
        var_a6d03668774ca8ed = self.var_37a9fb5377b0af05.vehicle vehicle_getvelocity();
      }
    }

    var_44f7929c9bf080a4 = self.var_37a9fb5377b0af05.origin;
    var_3ef0280c1b384aef = distance2d(self.origin, var_44f7929c9bf080a4) / 2000;
    predicted_pos = var_44f7929c9bf080a4 + var_a6d03668774ca8ed * (function_7e22754258e59d49() + function_2829b8b0cdd3a4ac() * var_3ef0280c1b384aef) / 1000;

    if(function_de2fd9123b8c2eaa()) {
      line(var_44f7929c9bf080a4, predicted_pos, (1, 0, 0));
      function_ba3b0c32f8e1d7a1("<dev string:x41>", predicted_pos);
    }

    var_44f7929c9bf080a4 = predicted_pos;
    target_yaw = utility::getyawtospot(var_44f7929c9bf080a4);
    target_yaw = clamp(target_yaw, -70, 70);
  }

  var_62801b3a7735cac2 = anglesToForward((0, target_yaw + self.angles[1], 0));
  var_2b3b413749ba2e43 = getdvarfloat(@ "worm_beam_max_length", 3000);
  self function_536f8624346a747b(target_yaw);
  self function_ba5334b674dfb9d0(0);
  wait function_7e22754258e59d49() / 1000;
  start_time = gettime();
  end_time = start_time + function_2829b8b0cdd3a4ac();
  self.var_e772b21032e2f411 = playfxontagsbetweenclients(utility::getfx("deathworm_beam_vfx"), self, "tag_fx_beam_rotate", self.var_d2345c617e4e4fc1, "tag_origin");

  if(isDefined(self.var_e772b21032e2f411)) {
    self.var_e772b21032e2f411 namespace_9d8e359c3b1041e5::forcenetfieldhighlod_sharedfunc(1);
    thread utility::function_9a9165839779317f(self.var_e772b21032e2f411, "beam_attack_end");
  }

  self.var_d2345c617e4e4fc1 utility::function_32b24db3127bff40("beam_target", "beam_target_on");
  self.var_d2345c617e4e4fc1 dontinterpolate();
  var_4912869f02b165bf = [[self.var_24610c747736231e]]();

  while(true) {
    var_c394ab79836c283d = self gettagorigin("tag_fx_beam_rotate");
    var_76af8187404125b4 = math::remap(gettime(), start_time, end_time, 0, 1);
    var_3ef0280c1b384aef = var_76af8187404125b4;

    if(var_4912869f02b165bf < 7) {
      var_3ef0280c1b384aef = easepower(var_76af8187404125b4, getdvarfloat(@ "hash_3e747e1d7b24b293", 1.25), 1, 0);
    }

    var_a0d3f1c68d25c770 = math::remap(var_3ef0280c1b384aef, 0, 1, 300, 2000);
    var_a0d3f1c68d25c770 = clamp(var_a0d3f1c68d25c770, 300, 2000);
    var_8f041f9a543db548 = var_62801b3a7735cac2 * var_a0d3f1c68d25c770 + self.origin;
    var_b150449b2916bef9 = vectorNormalize(var_8f041f9a543db548 - var_c394ab79836c283d);
    var_8f041f9a543db548 = var_c394ab79836c283d + var_b150449b2916bef9 * var_2b3b413749ba2e43;
    var_b85fa2f9e72a02e6 = trace::ray_trace_get_all_results(var_c394ab79836c283d, var_8f041f9a543db548);
    var_840926d75db91652 = [];
    hit_position = var_8f041f9a543db548;

    foreach(trace_result in var_b85fa2f9e72a02e6) {
      if(trace_result["hittype"] == "hittype_world") {
        hit_position = trace_result["position"];
        break;
      }

      if(trace_result["hittype"] == "hittype_entity") {
        var_840926d75db91652[var_840926d75db91652.size] = trace_result["entity"];
      }
    }

    blast_radius = 80;
    var_2c4896a24434f88b = getplayersandaiarrayinradius(hit_position, blast_radius);
    var_840926d75db91652 = arraycombineunique(var_840926d75db91652, var_2c4896a24434f88b);

    foreach(var_90ec0886f9ccf215 in var_840926d75db91652) {
      if(!isalive(var_90ec0886f9ccf215) || self == var_90ec0886f9ccf215) {
        continue;
      }

      if(var_90ec0886f9ccf215 utility::ent_flag("worm_beamed")) {
        function_ba3b0c32f8e1d7a1("<dev string:x4f>", var_90ec0886f9ccf215.origin);

        continue;
      }

      var_f170b524015f6863 = 50;
      var_f0cf34941b42ba26 = 0;

      if(isPlayer(var_90ec0886f9ccf215)) {
        var_f170b524015f6863 = 250;
      } else if(isai(var_90ec0886f9ccf215)) {
        if(var_90ec0886f9ccf215.subclass == "zombie_hellhound_pet") {
          var_f170b524015f6863 = 7500;
        } else if((!isDefined(var_90ec0886f9ccf215.aicategory) || var_90ec0886f9ccf215.aicategory == "normal") && !var_90ec0886f9ccf215.damageshield) {
          var_f0cf34941b42ba26 = 1;
        } else if(var_90ec0886f9ccf215.aicategory == "special") {
          var_f170b524015f6863 = 50000;
        } else if(var_90ec0886f9ccf215.aicategory == "elite" || var_90ec0886f9ccf215.aicategory == "hvt") {
          var_f170b524015f6863 = 25000;
        }
      }

      if(var_f0cf34941b42ba26) {
        var_90ec0886f9ccf215 utility::ent_flag_set("dissolve");
        var_90ec0886f9ccf215 kill(var_c394ab79836c283d, self, self, "MOD_PROJECTILE");
        continue;
      }

      if(self.var_60d920f687db580a && self.var_6005157a6615b97f > 1 && isPlayer(var_90ec0886f9ccf215)) {
        var_90ec0886f9ccf215 dodamage(var_f170b524015f6863, var_c394ab79836c283d, self, self, "MOD_PROJECTILE");
      }

      var_90ec0886f9ccf215 dodamage(var_f170b524015f6863, var_c394ab79836c283d, self, self, "MOD_PROJECTILE");
      var_90ec0886f9ccf215 utility::ent_flag_set("worm_beamed");
      var_90ec0886f9ccf215 thread utility::ent_flag_clear_delayed("worm_beamed", 0.5);

      function_ba3b0c32f8e1d7a1("<dev string:x5d>", var_90ec0886f9ccf215.origin);
    }

    if(function_de2fd9123b8c2eaa()) {
      sphere(hit_position, blast_radius, (1, 0, 0));
    }

    self.var_d2345c617e4e4fc1.origin = hit_position;
    self.var_88ab1c52f71478cb = target_yaw;
    self.var_349b707e6f202680 = var_a0d3f1c68d25c770;

    if(function_de2fd9123b8c2eaa()) {
      line(var_c394ab79836c283d, self.var_d2345c617e4e4fc1.origin, (1, 0, 0));
      function_ba3b0c32f8e1d7a1("<dev string:x7b>", self.var_d2345c617e4e4fc1.origin);
      line(self.var_d2345c617e4e4fc1.origin, var_8f041f9a543db548, (1, 1, 0), 0.3);
    }

    self function_536f8624346a747b(self.var_88ab1c52f71478cb);
    self function_ba5334b674dfb9d0(self.var_349b707e6f202680);
    waitframe();
  }
}

function private function_7c758e39cf7d3bc4() {
  self endon(#"death");

  while(true) {
    self waittill(#"beam_attack_start");
    self.var_ff47c90d8e7e1966 = gettime();
    self.var_37a9fb5377b0af05 = self.enemy;
    utility::function_32b24db3127bff40("mouth", "beam");
    metabone::function_169ab69956ed127("beaming_head", 1);
    var_d62666ee610a2c20 = 0;

    if(isDefined(self.enemy)) {
      var_d62666ee610a2c20 = utility::getyawtospot(self.enemy.origin);

      if(abs(var_d62666ee610a2c20) < getdvarfloat(@ "hash_290f687417871da4", 130)) {
        self.turnrate = getdvarfloat(@ "hash_600c759093c68d43", 0.025);
      } else {
        self.turnrate = 0.01;
      }
    }

    thread function_4f723fcaf2ed1d76();
    thread utility::thread_on_notify("beam_attack_end", &function_6177ab4bf8bcfe66, self);
  }
}

function private function_6177ab4bf8bcfe66() {
  utility::function_32b24db3127bff40("mouth", "off");
  utility::function_32b24db3127bff40("audio", "beam_off");
  self.var_d2345c617e4e4fc1 utility::function_32b24db3127bff40("beam_target", "beam_target_off");
  metabone::function_169ab69956ed127("beaming_head", 0);
  ai::function_b60d6069848011a2("beam_attack_cooldown", getdvarint(@ "worm_beam_cooldown", 16000));
  self.var_6bb47f7753e4188d = gettime();
}

function function_5b0fa9d8d55bc092() {
  devgui::function_9082edeb5db93280("<dev string:x86>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:xa2>", "<dev string:xb4>", &function_d6f17b5d67bf4dda);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xcb>", "<dev string:xdd>", &function_1a3b3a6ad2d7ea45);
  devgui::function_77df7fe7dd273e10();
}

function private function_d6f17b5d67bf4dda() {
  var_f39d8960915f9a15 = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:xf4>");

  if(!isDefined(var_f39d8960915f9a15)) {
    var_f39d8960915f9a15 = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x105>");

    if(!isDefined(var_f39d8960915f9a15)) {
      return;
    }
  }

  var_f39d8960915f9a15 function_786bb6aa1b76c7ee("<dev string:x11b>", 1);
}

function private function_de2fd9123b8c2eaa() {
  return getdvarint(@ "hash_f6e0c15a97baed74", 0) > 0;
}

function private function_1a3b3a6ad2d7ea45() {
  devgui::function_3f8a26ec96988e80("<dev string:x12a>", @ "hash_f6e0c15a97baed74");
}

function private function_ba3b0c32f8e1d7a1(text, pos) {
  if(function_de2fd9123b8c2eaa()) {
    if(!isDefined(pos)) {
      pos = self.origin + (0, 0, 70);
    }

    print3d(pos, "<dev string:x146>" + text, (1, 0, 0));
  }
}

# /