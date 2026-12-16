/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_26f8e8fd97898722.gsc
**********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_vehicle_attack.gsc;
#using scripts\common\status_effects\effect_stun.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using scripts\mp\zm\systems\zm_round_spawning.gsc;
#using scripts\common\callbacks;
#using scripts\common\math;
#using scripts\common\throttle;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\damagefeedback;

#namespace namespace_9154afce9aa785d8;

function function_15d83b116cc098b9() {
  if(!utility::ent_flag("pluto_abom_data_init")) {
    utility::add_fx("abom_beam_fx", "vfx_jup_ob_gameplay_zm_ai_zai_abom_beam");
    thread function_d877cff8fb31d97d();
    thread function_f32af1bbcbe45a06();
    thread function_b4df9767de0742e5();

    thread function_29ce0aa583a83cd8();

    if(!level callback::exists("on_powerup_pickup", &function_3ef4301b19476dfd)) {
      level callback::add("on_powerup_pickup", &function_3ef4301b19476dfd);
    }

    utility::ent_flag_set("pluto_abom_data_init");
  }
}

function function_b4df9767de0742e5() {
  self endon(#"death");
  level endon(#"game_ended");
  cooldownmax = utility::function_4b74c15943231980(getdvarint(@ "hash_bb1b373df49681dd", 15));
  attacktime = utility::function_4b74c15943231980(5.5);

  while(true) {
    if(level utility::flag("disable_pluto_beam")) {
      setomnvar("ui_pluto_show_beam_attack", 0);
      setomnvar("ui_pluto_beam_attack_charge", 0);
      waitframe();
      continue;
    }

    current_time = gettime();
    var_696b107166a55407 = 1;

    if(level utility::flag("pluto_beam_attack_in_progress") && isDefined(self.var_7e3d23baf896e48e)) {
      var_696b107166a55407 = 1 - clamp((current_time - self.var_7e3d23baf896e48e) / attacktime, 0, 1);
    } else if(isDefined(self.var_fcf38702b3c23b92)) {
      var_696b107166a55407 = clamp((current_time - self.var_fcf38702b3c23b92) / cooldownmax, 0, 1);
    }

    setomnvar("ui_pluto_beam_attack_charge", var_696b107166a55407);
    waitframe();
  }
}

function private function_d877cff8fb31d97d() {
  self notify(#"hash_6bea8caa1f0757d8");
  self endon(#"hash_6bea8caa1f0757d8");
  level endon(#"game_ended");
  self endon(#"death");

  if(!isDefined(level.var_18eb5d4a85defe2)) {
    level.var_18eb5d4a85defe2 = throttle::throttle_initialize("pluto_beam_attack", 1);
  }

  if(!isDefined(self.var_e845cbcbde8f9fbb)) {
    self.var_e845cbcbde8f9fbb = [];
    function_e7db96bd462515e9();
  }

  var_344206aa22899062 = 0;

  while(true) {
    if(level utility::flag("disable_pluto_beam")) {
      waitframe();
      continue;
    }

    if(self.var_7493baa2cd62443 < 3) {
      waitframe();
      continue;
    }

    if(!isPlayer(self.occupants["driver"])) {
      var_344206aa22899062 = 0;
      waitframe();
      continue;
    }

    player = self.occupants["driver"];

    if(player attackButtonPressed()) {
      if(player isinvehicleleanout()) {
        var_344206aa22899062 = 1;
      } else if(!var_344206aa22899062) {
        var_344206aa22899062 = 1;
        function_306ec02e1a73e6bf();
      }
    } else {
      var_344206aa22899062 = 0;
    }

    waitframe();
  }
}

function private function_e7db96bd462515e9() {
  var_2d93159ec1b06de1 = utility::spawn_model("tag_origin_abom_beam_tip", self gettagorigin("tag_fx_jaw_le"), (0, 0, 0));
  thread utility::delete_on_death(var_2d93159ec1b06de1);
  self.var_e845cbcbde8f9fbb[0] = var_2d93159ec1b06de1;
  var_39d14854483e420a = utility::spawn_model("tag_origin_abom_beam_tip", self gettagorigin("tag_fx_jaw_center"), (0, 0, 0));
  thread utility::delete_on_death(var_39d14854483e420a);
  self.var_e845cbcbde8f9fbb[1] = var_39d14854483e420a;
  var_2d93159ec1b06de1 = utility::spawn_model("tag_origin_abom_beam_tip", self gettagorigin("tag_fx_jaw_ri"), (0, 0, 0));
  thread utility::delete_on_death(var_2d93159ec1b06de1);
  self.var_e845cbcbde8f9fbb[2] = var_2d93159ec1b06de1;
}

function private function_306ec02e1a73e6bf(var_875c9511dceaf852 = 0) {
  level endon(#"game_ended");
  self endon(#"death");

  if(!var_875c9511dceaf852) {
    current_time = gettime();

    if(isDefined(self.var_fcf38702b3c23b92) && current_time - self.var_fcf38702b3c23b92 <= utility::function_4b74c15943231980(getdvarint(@ "hash_bb1b373df49681dd", 15))) {
      return;
    }
  }

  if(level utility::flag("pluto_beam_attack_in_progress")) {
    return;
  }

  level utility::flag_set("pluto_beam_attack_in_progress");
  setomnvar("ui_pluto_is_beam_attack_active", 1);
  self.var_7e3d23baf896e48e = gettime();
  self setscriptablepartstate("abom_fxanim", "beam_attack");
  wait 0.5;
  thread function_34ee068143ebda7d();
  thread function_4c0370f5bc377c4f("tag_fx_jaw_center");
  thread function_4c0370f5bc377c4f("tag_fx_jaw_le");
  thread function_4c0370f5bc377c4f("tag_fx_jaw_ri");
  var_305b9cb5a101de49 = self function_2e04b4dffc94a46d("tag_ai_linkto_front");

  if(isDefined(var_305b9cb5a101de49) && !var_305b9cb5a101de49 val::get("damageshield")) {
    var_305b9cb5a101de49.forceannihilate = 1;
    var_305b9cb5a101de49 kill(var_305b9cb5a101de49.origin, self);
  }

  wait 5;
  function_125a2294422fd6e9();
}

function private function_34ee068143ebda7d() {
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"beam_attack_end");
  var_928a0a6921163787 = "damage_light";
  var_1488d5b0b0d8e0ea = 0.2;

  while(true) {
    foreach(player in level.players) {
      if(arraycontains(self.occupants, player)) {
        player playRumbleOnEntity(var_928a0a6921163787);
        player earthquakeforplayer(var_1488d5b0b0d8e0ea, 0.1, self.origin, 500);
        continue;
      }

      if(player getmovingplatformparent() == self) {
        player playRumbleOnEntity(var_928a0a6921163787);
        player earthquakeforplayer(var_1488d5b0b0d8e0ea, 0.1, self.origin, 500);
      }
    }

    waitframe();
  }
}

function private function_4c0370f5bc377c4f(tag_name) {
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"beam_attack_end");

  switch (tag_name) {
    case #"hash_f619e229e9def66b":
      var_14758ae0006b43b9 = self.var_e845cbcbde8f9fbb[0];
      break;
    case #"hash_1d893814a31092f1":
      var_14758ae0006b43b9 = self.var_e845cbcbde8f9fbb[1];
      break;
    case #"hash_f65ee229ea151065":
      var_14758ae0006b43b9 = self.var_e845cbcbde8f9fbb[2];
      break;
    default:
      assertmsg("<dev string:x24>");
      break;
  }

  var_14758ae0006b43b9.origin = self gettagorigin(tag_name);
  waitframe();
  var_14758ae0006b43b9 setscriptablepartstate("beam_tip", "hit");
  beam_fx = playfxontagsbetweenclients(utility::getfx("abom_beam_fx"), self, tag_name, var_14758ae0006b43b9, "tag_origin");
  thread utility::delete_on_death(beam_fx);

  if(!isDefined(self.var_a583d1aecdef6108)) {
    self.var_a583d1aecdef6108 = [];
  }

  self.var_a583d1aecdef6108[self.var_a583d1aecdef6108.size] = beam_fx;
  thread function_18b766b9326ba03b(tag_name, var_14758ae0006b43b9);
}

function private function_125a2294422fd6e9(var_42e879335fac4f8a) {
  self setscriptablepartstate("abom_fxanim", "idle");

  foreach(end_point in self.var_e845cbcbde8f9fbb) {
    end_point setscriptablepartstate("beam_tip", "end");
  }

  foreach(beam_fx in self.var_a583d1aecdef6108) {
    beam_fx delete();
  }

  self notify(#"beam_attack_end");
  self.var_7e3d23baf896e48e = undefined;
  self.var_3f6837c8cfb37b04 = undefined;
  self.var_fcf38702b3c23b92 = gettime();
  level utility::flag_clear("pluto_beam_attack_in_progress");
  setomnvar("ui_pluto_is_beam_attack_active", 0);
}

function private function_18b766b9326ba03b(tag_name, var_14758ae0006b43b9) {
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"beam_attack_end");
  trace_contents = trace::create_contents(1, 1, 0, 1, 0, 0, 0);
  var_4a510287ba2baaff = anglesToForward(self.angles)[2];

  while(true) {
    var_a10e419b1643fb4 = self gettagorigin(tag_name);
    fwd = anglesToForward(self.angles);
    fwd = (fwd[0], fwd[1], clamp(fwd[2], -10, 10));

    if(abs(var_4a510287ba2baaff - fwd[2]) > 1) {
      if(fwd[2] > var_4a510287ba2baaff) {
        fwd[2] = var_4a510287ba2baaff + 1;
      } else {
        fwd[2] = var_4a510287ba2baaff - 1;
      }
    }

    var_4a510287ba2baaff = fwd[2];
    fwd = vectorNormalize(fwd);
    target_pos = var_a10e419b1643fb4 + fwd * 1000 + (0, 0, -80);
    var_8f6f7b9e768f8fe9 = getdvarfloat(@ "hash_e643b78fc8e8a6d9", 400);
    var_699225d11510ae19 = function_2143c0da8ff4bf8(var_a10e419b1643fb4, target_pos, var_8f6f7b9e768f8fe9, tag_name, var_14758ae0006b43b9);

    if(var_699225d11510ae19) {
      var_14758ae0006b43b9.origin = math::function_b642fd3e37ae7eb4(var_14758ae0006b43b9.origin, var_699225d11510ae19, var_8f6f7b9e768f8fe9 * level.framedurationseconds);
      waitframe();
      continue;
    }

    trace = trace::ray_trace(var_a10e419b1643fb4, target_pos, [self], trace_contents, 0, 0, 1);

    if(trace["hittype"] == "hittype_entity") {
      var_90ec0886f9ccf215 = trace["entity"];
      var_90ec0886f9ccf215 = var_90ec0886f9ccf215.owner ?? var_90ec0886f9ccf215;

      if(isai(var_90ec0886f9ccf215) && isalive(var_90ec0886f9ccf215) && var_90ec0886f9ccf215.team == zm_utility::function_bd2c15d9f0354e97()) {
        var_90ec0886f9ccf215 thread function_9551d8d9c71e2979(self);
      } else if(isPlayer(var_90ec0886f9ccf215) && isalive(var_90ec0886f9ccf215)) {
        var_90ec0886f9ccf215 thread function_c4fedad78b625fb0(self);
      }

      var_46e1b95efe7bb898 = trace["position"];
    } else if(trace["hittype"] == "hittype_scriptable" && arraycontains([%"zm_sat_urchin_large", %"zm_loot_veh_barnacle_grown", %"zm_loot_veh_barnacle", #"zm_loot_veh_barnacle_boss"], trace["scriptable"].type)) {
      trace["scriptable"] thread function_945a7bdd07d210bd(self);

      if(isPlayer(self.occupants["driver"]) && trace["scriptable"].type != "zm_loot_veh_barnacle_grown") {
        self.occupants["driver"] damagefeedback::updatehitmarker("standard", 1, 0, 0, undefined);
      }

      var_46e1b95efe7bb898 = trace["position"];
    } else if(isDefined(trace["hittype"]) && trace["hittype"] != "hittype_none") {
      var_46e1b95efe7bb898 = trace["position"];
    } else {
      var_46e1b95efe7bb898 = target_pos;
    }

    var_46e1b95efe7bb898 += (randomintrange(-3, 4), randomintrange(-3, 4), randomintrange(-3, 4));
    var_14758ae0006b43b9.origin = var_46e1b95efe7bb898;
    throttle::throttle_wait_in_queue(level.var_18eb5d4a85defe2, self);
  }
}

function private function_2143c0da8ff4bf8(var_a10e419b1643fb4, target_pos, var_8f6f7b9e768f8fe9, tag_name, var_14758ae0006b43b9) {
  foreach(beam in level.var_799248d6e9435274 ?? []) {
    if(!beam.var_2b0b441fd0a70659 || !beam.target_ent) {
      continue;
    }

    var_4bd19079e6df516c = math::remap(gettime(), self.var_7e3d23baf896e48e, self.var_7e3d23baf896e48e + utility::function_4b74c15943231980(5), 0, 1);
    var_748007074fc934c8 = math::remap(sin(gettime() * 0.001 * 9), -1, 1, 0.4, 0.6);

    if(var_4bd19079e6df516c > 0.5 && !isDefined(self.var_3f6837c8cfb37b04)) {
      if(!level.var_db456471145bf757) {
        level.var_db456471145bf757 = 1;
        self.var_3f6837c8cfb37b04 = 1;
      } else {
        self.var_3f6837c8cfb37b04 = utility::array_random([0, 1, 1]);
      }
    }

    if(var_4bd19079e6df516c >= 0.95 && self.var_3f6837c8cfb37b04) {
      beam.var_7471a60b4fde86f7 = 1;
    }

    if(isDefined(self.var_3f6837c8cfb37b04)) {
      var_748007074fc934c8 = self.var_3f6837c8cfb37b04;
    }

    mid_point = vectorlerp(var_a10e419b1643fb4, beam.var_2b0b441fd0a70659.origin, var_748007074fc934c8);
    var_58e6df77a50f979e = math::function_2e0e9b10b9c74d9e(mid_point, var_a10e419b1643fb4, target_pos);
    var_d35525b26f7131b9 = math::function_2e0e9b10b9c74d9e(mid_point, beam.var_2b0b441fd0a70659.origin, beam.target_ent.origin);
    var_8032aeabd375006e = 500;
    var_5e57573ace1279c9 = -0.75;
    var_1ea693cbc61f7d6e = 50;
    var_b306c6bf4bcd9f8e = distance(var_58e6df77a50f979e, mid_point) < var_8032aeabd375006e;
    var_6435535501acce97 = distance(var_d35525b26f7131b9, mid_point) < var_8032aeabd375006e;
    var_49ffda15eda3ad1b = distance(beam.target_ent.origin, beam.var_2b0b441fd0a70659.origin);
    dot_product = vectordot(vectorNormalize(target_pos - var_a10e419b1643fb4), vectorNormalize(beam.target_ent.origin - beam.var_2b0b441fd0a70659.origin));

    if(dot_product < var_5e57573ace1279c9 || var_49ffda15eda3ad1b <= var_1ea693cbc61f7d6e) {
      if(tag_name === "tag_fx_jaw_center") {
        beam.target_ent.var_969b18d02e2ae5a5 = gettime();
        beam.target_ent.var_86829f9bd999ba9 = mid_point;
        beam.target_ent.var_e36f197d6f01c100 = var_8f6f7b9e768f8fe9;
        beam.target_ent.var_c27c2431c8cafacc = var_14758ae0006b43b9;
      }

      return mid_point;
    }

    if(getdvarint(@ "hash_bb6fc845e5a842b5", 0) > 0) {
      sphere(mid_point, var_8032aeabd375006e, (1, 0.3, 0));
    }
  }
}

function private function_c4fedad78b625fb0(veh) {
  if(!isDefined(self.var_36edb7360e4bfe98)) {
    self.var_36edb7360e4bfe98 = 0;
  }

  current_time = gettime();

  if(current_time - self.var_36edb7360e4bfe98 < utility::function_4b74c15943231980(0.5)) {
    return;
  }

  self.var_36edb7360e4bfe98 = gettime();
  n_damage = self.maxhealth * 0.03 + 1;
  self dodamage(n_damage, self getcentroid(), veh function_1426dbae9165f4b1(), veh, "MOD_ELEMENTAL_ELEC");
  self playsoundevent(%"sndevent_abom_beam_hit_player");
  thread function_f57cd51cba6a98fc();
}

function private function_f57cd51cba6a98fc() {
  self notify(#"hash_c8d839247a32c13f");
  self endon(#"hash_c8d839247a32c13f");
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");
  utility::function_32b24db3127bff40("shockStickVFX", "vfx_start");
  wait 2;
  utility::function_32b24db3127bff40("shockStickVFX", "off");
}

function private function_9551d8d9c71e2979(veh) {
  if(!isDefined(self.var_36edb7360e4bfe98)) {
    self.var_36edb7360e4bfe98 = 0;
  }

  current_time = gettime();

  if(current_time - self.var_36edb7360e4bfe98 < utility::function_4b74c15943231980(0.5)) {
    return;
  }

  self.var_36edb7360e4bfe98 = gettime();

  switch (self.aicategory) {
    case #"hash_8c089e813083e510":
      veh thread function_c1902eaff9d5e919(self);
      break;
    case #"hash_7b0e2f2ed84f34":
      veh thread function_74e22aa467dee2bd(self);
      break;
    case #"hash_4e47eb6c32f5b165":
      veh thread function_74e22aa467dee2bd(self);
      break;
    case #"hash_7e8a002ed096276c":
      veh thread function_2727424110ab33e5(self);
      break;
    default:
      veh thread function_622b009db1eee5f(self);
      break;
  }
}

function private function_622b009db1eee5f(var_bd2c4ac1948d79c6) {
  if(var_bd2c4ac1948d79c6 val::get("damageshield") && !var_bd2c4ac1948d79c6 val::get("damageshield_allow_quest_kill")) {
    return;
  }

  if(var_bd2c4ac1948d79c6 val::get("damageshield_allow_quest_kill")) {
    var_bd2c4ac1948d79c6 utility::callsharedfunc(#"ai", #"hash_c649178f35fe47cf");
  }

  var_bd2c4ac1948d79c6.full_gib = 1;
  var_bd2c4ac1948d79c6.forceannihilate = 1;
  var_bd2c4ac1948d79c6 kill(var_bd2c4ac1948d79c6.origin, function_1426dbae9165f4b1(), self);

  if(isPlayer(self.occupants["driver"])) {
    driver = self.occupants["driver"];
    driver damagefeedback::updatehitmarker("standard", 1, 0, 0, undefined);
  }
}

function private function_c1902eaff9d5e919(var_bd2c4ac1948d79c6) {
  var_bd2c4ac1948d79c6 thread namespace_f4f7019540228268::stun("deadwire", 2, undefined, "shocked_on", undefined, "electrical");
  n_damage = var_bd2c4ac1948d79c6.maxhealth * 0.07 + 1;
  var_bd2c4ac1948d79c6 dodamage(n_damage, var_bd2c4ac1948d79c6 getcentroid(), function_1426dbae9165f4b1(), self, "MOD_ELEMENTAL_ELEC");

  if(isPlayer(self.occupants["driver"])) {
    driver = self.occupants["driver"];
    driver damagefeedback::updatehitmarker("standard", var_bd2c4ac1948d79c6.health <= 0, 0, 0, undefined);
  }
}

function private function_2727424110ab33e5(var_bd2c4ac1948d79c6) {
  n_damage = var_bd2c4ac1948d79c6.maxhealth * 0.003 + 1;
  var_bd2c4ac1948d79c6 dodamage(n_damage, var_bd2c4ac1948d79c6 getcentroid(), function_1426dbae9165f4b1(), self, "MOD_ELEMENTAL_ELEC");

  if(isPlayer(self.occupants["driver"])) {
    driver = self.occupants["driver"];
    driver damagefeedback::updatehitmarker("standard", var_bd2c4ac1948d79c6.health <= 0, 0, 0, undefined);
  }
}

function private function_74e22aa467dee2bd(var_bd2c4ac1948d79c6) {
  if(var_bd2c4ac1948d79c6.aicategory == "hvt") {
    n_damage = var_bd2c4ac1948d79c6.maxhealth * 0.02 + 1;
  } else {
    n_damage = var_bd2c4ac1948d79c6.maxhealth * 0.034 + 1;
  }

  var_bd2c4ac1948d79c6 dodamage(n_damage, var_bd2c4ac1948d79c6 getcentroid(), function_1426dbae9165f4b1(), self, "MOD_ELEMENTAL_ELEC");

  if(isPlayer(self.occupants["driver"])) {
    driver = self.occupants["driver"];
    driver damagefeedback::updatehitmarker("standard", var_bd2c4ac1948d79c6.health <= 0, 0, 0, undefined);
  }
}

function private function_945a7bdd07d210bd(veh) {
  self endon(#"death");

  switch (self.type) {
    case #"hash_9e4005df176d437a":
      if(isDefined(self.var_e879fe825d235c88)) {
        [[self.var_e879fe825d235c88]](veh, veh.occupants["driver"], self, 1, undefined, "MOD_ELEMENTAL_ELEC", undefined, undefined, self.origin);
      }

      break;
    case #"hash_3df9a2bb912653f3":
      if(isDefined(self.var_e879fe825d235c88)) {
        [[self.var_e879fe825d235c88]](veh, veh.occupants["driver"], self, self.health, undefined, "MOD_ELEMENTAL_ELEC", undefined, undefined, self.origin);
      }

      break;
    case #"hash_80add04522c70d86":
      if(isDefined(self.var_e879fe825d235c88)) {
        [[self.var_e879fe825d235c88]](veh, veh.occupants["driver"], self, self.health, undefined, "MOD_ELEMENTAL_ELEC", undefined, undefined, self.origin);
      }

      break;
    case #"hash_b986558bb965212a":
      if(isDefined(self.var_e879fe825d235c88)) {
        [[self.var_e879fe825d235c88]](veh, veh.occupants["driver"], self, self.health, undefined, "MOD_ELEMENTAL_ELEC", undefined, undefined, self.origin);
      }

      break;
    default:
      break;
  }
}

function private function_f32af1bbcbe45a06() {
  level endon(#"game_ended");
  self endon(#"death");

  if(!isDefined(level.var_7c3690a13831cfa7)) {
    level.var_7c3690a13831cfa7 = throttle::throttle_initialize("pluto_bite_attack", 1);
  }

  while(true) {
    if(self.var_7493baa2cd62443 < 3 || self getscriptablepartstate("single") == "vehicle_unusable") {
      waitframe();
      continue;
    }

    level throttle::throttle_wait_in_queue(level.var_7c3690a13831cfa7, self);

    if(level utility::flag("pluto_beam_attack_in_progress") || self function_141a0b921cd37703()) {
      continue;
    }

    var_a56a3831f8d577bf = function_10584f185f2a258a();

    if(var_a56a3831f8d577bf.size > 0) {
      if(var_a56a3831f8d577bf.size >= zm_round_spawning::function_f8f9048f8658271c()) {
        waitframe();
        continue;
      }

      if(utility::percent_chance(0.33)) {
        wait randomintrange(2, 9);
        continue;
      }

      self setscriptablepartstate("abom_fxanim", "bite");
      wait 0.3;

      foreach(var_bd2c4ac1948d79c6 in var_a56a3831f8d577bf) {
        if(isalive(var_bd2c4ac1948d79c6)) {
          n_damage = function_453c8ec67fc04db1(var_bd2c4ac1948d79c6);

          if(var_bd2c4ac1948d79c6.health - n_damage <= 0) {
            var_bd2c4ac1948d79c6.full_gib = 1;
            var_bd2c4ac1948d79c6.forceannihilate = 1;
            var_bd2c4ac1948d79c6.var_efc8dd6782b7f37e = 1;
          }

          var_bd2c4ac1948d79c6 dodamage(n_damage, var_bd2c4ac1948d79c6 getcentroid(), function_1426dbae9165f4b1(), self, "MOD_CRUSH");

          if(isalive(var_bd2c4ac1948d79c6)) {
            var_bd2c4ac1948d79c6.var_efc8dd6782b7f37e = 0;
          }
        }
      }

      wait 0.5;

      if(self getscriptablepartstate("abom_fxanim") != "beam_attack") {
        self setscriptablepartstate("abom_fxanim", "idle");
      }

      wait randomintrange(2, 9);
    }
  }
}

function private function_453c8ec67fc04db1(var_bd2c4ac1948d79c6) {
  if(var_bd2c4ac1948d79c6.subclass == "zombie_shade") {
    return var_bd2c4ac1948d79c6.maxhealth;
  }

  switch (var_bd2c4ac1948d79c6.aicategory) {
    case #"hash_8c089e813083e510":
      return (var_bd2c4ac1948d79c6.maxhealth * 0.015 + 1);
    case #"hash_7b0e2f2ed84f34":
      return (var_bd2c4ac1948d79c6.maxhealth * 0.008 + 1);
    case #"hash_4e47eb6c32f5b165":
      return (var_bd2c4ac1948d79c6.maxhealth * 0.005 + 1);
    case #"hash_7e8a002ed096276c":
      return 0;
    default:
      return (var_bd2c4ac1948d79c6.maxhealth * 0.5 + 1);
  }
}

function private function_10584f185f2a258a() {
  if(self.var_7493baa2cd62443 < 3 || self getscriptablepartstate("single") == "vehicle_unusable") {
    return;
  }

  var_8cf6bca07fa8d6e7 = [];
  var_fbd8618d7fbedb7f = vectorNormalize(anglesToForward(self.angles));
  speed = self vehicle_getspeed();
  topspeed = self vehicle_gettopspeedforward();
  distcheck = min(speed, topspeed) * 6;
  var_c3b7a94e412513f0 = clamp(distcheck, 6, topspeed * 6);
  var_5a7d8050335c77cf = self gettagorigin("tag_fx_jaw_center") + var_fbd8618d7fbedb7f;
  var_2b7b20b454ab93cd = getdvarint(@ "hash_15bf80c4eb46fbbb", 100);
  corner_a = self gettagorigin("tag_fx_jaw_le") + var_fbd8618d7fbedb7f;
  corner_b = corner_a + var_fbd8618d7fbedb7f * var_c3b7a94e412513f0;
  corner_d = self gettagorigin("tag_fx_jaw_ri") + var_fbd8618d7fbedb7f;

  if(getdvarint(@ "hash_c3c85a0049800cc0", 0)) {
    corner_c = corner_d + var_fbd8618d7fbedb7f * var_c3b7a94e412513f0;
    utility::draw_rectangle(corner_a, corner_b, corner_c, corner_d, (0, 0, 1), 1, 10, undefined);
    utility::draw_circle(var_5a7d8050335c77cf, var_2b7b20b454ab93cd, (0, 1, 0), 1, undefined, 100);
  }

  var_305b9cb5a101de49 = self function_2e04b4dffc94a46d("tag_ai_linkto_front");
  var_a56a3831f8d577bf = getaiarrayinradius(var_5a7d8050335c77cf, var_2b7b20b454ab93cd, zm_utility::function_bd2c15d9f0354e97());

  foreach(var_bd2c4ac1948d79c6 in var_a56a3831f8d577bf) {
    if(isalive(var_bd2c4ac1948d79c6)) {
      if(var_bd2c4ac1948d79c6 namespace_20f61628c2a5aebc::function_80e29e81af8dfa24() && var_bd2c4ac1948d79c6 != var_305b9cb5a101de49) {
        continue;
      }

      if(utility::function_f1534d42bbbf62e(var_bd2c4ac1948d79c6.origin, corner_a, corner_b, corner_d)) {
        var_8cf6bca07fa8d6e7[var_8cf6bca07fa8d6e7.size] = var_bd2c4ac1948d79c6;

        if(getdvarint(@ "hash_c3c85a0049800cc0", 0)) {
          utility::draw_circle(var_bd2c4ac1948d79c6.origin, 20, (1, 0, 0), 1, undefined, 100);
        }
      }
    }
  }

  return var_8cf6bca07fa8d6e7;
}

function private function_1426dbae9165f4b1() {
  if(isPlayer(self.occupants["driver"])) {
    eattacker = self.occupants["driver"];
  } else {
    eattacker = self;
  }

  return eattacker;
}

function private function_3ef4301b19476dfd(params) {
  if(isDefined(level.wonder_veh) && params.str_powerup == "full_power") {
    level.wonder_veh.var_fcf38702b3c23b92 = 0;
  }
}

function private function_29ce0aa583a83cd8() {
  level endon(#"game_ended");
  self endon(#"death");

  while(true) {
    if(getdvarint(@ "hash_bb6fc845e5a842b5")) {
      thread function_306ec02e1a73e6bf(1);
      setDvar(@ "hash_bb6fc845e5a842b5", 0);
    }

    waitframe();
  }
}

# /