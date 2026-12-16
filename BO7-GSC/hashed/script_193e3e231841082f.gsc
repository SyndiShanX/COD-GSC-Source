/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_193e3e231841082f.gsc
**********************************************/

#using script_1187904f70bad0ea;
#using script_16ea1b94f0f381b3;
#using script_260830c4068c44eb;
#using script_636b34758a0fb434;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\asm\asm;
#using scripts\common\ai;
#using scripts\common\ai\aitypes\zombie_deathworm\zombie_deathworm_metabones;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\math;
#using scripts\common\metabone;
#using scripts\common\throttle;
#using scripts\common\utility;
#using scripts\common\values;

#namespace zombie_deathworm;

function function_e6d75e5a4c6ce2a(aitypescriptbundle) {
  level thread function_fc0e1deee9cb3d5e();
}

function function_62c27f585ed7ad2() {
  self.var_7e46b2ec66222b8e = [];
  self.var_999c41688f43106a = 0;
  self.var_59bf24d70026a084 = undefined;
  self.var_eec4b26e434824fc = undefined;
  self.var_da953d63dbd6053a = 0;
  self.var_205c771cbff58dbe = throttle::throttle_initialize("worm_unburrow_spot", 1, level.framedurationseconds);
  self.var_83911c99c3fcc262 = 2;
  function_2b718daab88e26a(1);
  self.var_42c5553074544fc8 = [];
  self.var_ab01c4e7e6729879 = spawn("script_model", self.origin);
  self.var_ab01c4e7e6729879 setModel(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_34795e3cf2174cd4);
  self.var_ab01c4e7e6729879 utility::function_7c10ea82c1e305b8("dust_kickup", "off");
  thread utility::delete_on_death(self.var_ab01c4e7e6729879);
  self.var_b0a5bbcd2327e264 = spawn("script_model", self.origin);
  thread function_fbe3d3cb46e1a028(self, self.var_b0a5bbcd2327e264);
  callback::add("on_zombie_ai_killed", &on_death);
  self.var_7b1f7e0bb8df49f = getdvarint(@ "hash_805b4dc0a122c30d", 1);
  asm::asm_setstate("emerge");
  thread function_dc64d46cb981340c();

  function_e59323980bee407();
}

function function_dc64d46cb981340c() {
  self endon(#"death");
  utility::flag_wait("scriptables_ready");
  waitframe();
  state = asm::asm_getcurrentstate(self.asmname);

  if(state == "emerge") {
    utility::function_32b24db3127bff40("audio", "emerge");
  }
}

function function_ef44001f7f580b63(asmname, statename, params) {
  function_8a306f3421cec4a1("<dev string:x24>");

  utility::ent_flag_set("is_underground");
  self setscriptablepartstate("ambient_audio", "off");
  utility::function_32b24db3127bff40("base", "off");
  self.var_83911c99c3fcc262 = 2;

  if(isai(self.enemy)) {
    self.var_83911c99c3fcc262 = 0;
  } else if(isPlayer(self.enemy)) {
    self.var_83911c99c3fcc262 = 1;
  }

  function_2b718daab88e26a(0);
  self.var_999c41688f43106a = gettime();
  self.var_59bf24d70026a084 = undefined;
  self.var_eec4b26e434824fc = undefined;
  self.var_da953d63dbd6053a = 0;
  closest_tacpoint = findclosesttacpoint(self.origin);

  if(isDefined(closest_tacpoint)) {
    self.var_17f45fd4407379ae = closest_tacpoint.roomindex;
  }

  thread function_acb86fef40aff1ad();
  thread function_9271ec1068a2262e(self.var_ab01c4e7e6729879);
  function_3559e36ecd5987e0();
  thread function_933a125e28cb04b5();
  self invisiblenotsolid();
  self hide();
  utility::function_687d8d65c40a5f86("combat", &function_91cb4362245baa84);
}

function function_43cb559dc3586520(asmname, statename, tostatename, params) {
  if(utility::ent_flag("can_emerge")) {
    return true;
  }

  return false;
}

function function_9a0bd3372a7275fc(asmname, statename, tostatename, params) {
  if(utility::ent_flag("can_emerge_attack")) {
    return true;
  }

  return false;
}

function function_410dc01c244d7e23(asmname, statename, tostatename, params) {
  if(utility::ent_flag("can_emerge_attack") && utility::ent_flag("can_emerge_attack_swallow")) {
    return true;
  }

  return false;
}

function function_38a70de9617e067b(asmname, statename, params) {
  function_8a306f3421cec4a1("<dev string:x36>");

  self.var_7e46b2ec66222b8e = function_46f9072493651dc9(self.var_7e46b2ec66222b8e);
  function_2b718daab88e26a(1);
  self function_e8726d980fa12944();
  utility::function_32b24db3127bff40("base", "on");
  utility::delaycall(0.5, &visiblesolid);
  self show();
  self.turnrate = getdvarfloat(@ "hash_3ee5b89399c33924", 0.2);
  utility::ent_flag_clear("can_emerge");
  utility::ent_flag_clear("can_emerge_attack");
  utility::ent_flag_clear("can_emerge_attack_swallow");
  self notify(#"hash_9fe9d150dc329f35");
  self.var_ab01c4e7e6729879 utility::ent_flag_clear("is_underground");

  if(isDefined(self.var_ab01c4e7e6729879)) {
    target_location = self.var_ab01c4e7e6729879.origin;
    var_443b4494d113723d = target_location - self.origin;
    var_1de346794d987ff9 = vectortoyaw(var_443b4494d113723d);
    self forceteleport(target_location, (0, var_1de346794d987ff9, 0));
  }

  thread function_d4261b9e41f64f43();
  thread utility::thread_on_notify("emerge_from_ground", &function_25385e6d5a1cc748, self, self, "leave_underground");
}

function function_689a3485b676dbfe(asmname, statename, params) {
  function_6d96c980e89bc817();
  self visiblesolid();
  self show();
  utility::ent_flag_clear("can_emerge");
  utility::ent_flag_clear("can_emerge_attack");
  utility::ent_flag_clear("can_emerge_attack_swallow");
  utility::ent_flag_clear("is_underground");
  utility::ent_flag_clear("return_home");
  utility::ent_flag_clear("chase_directly");
  self.var_42c5553074544fc8 = [];
  self.var_c6cd6511556ae4e4 = self.health / self.maxhealth;
  var_4912869f02b165bf = [[self.var_24610c747736231e]]();
  cooldown = getdvarint(@ "worm_beam_cooldown", 40000);

  if(var_4912869f02b165bf >= 13) {
    cooldown = int(cooldown * 0.25);
  }

  ai::function_b60d6069848011a2("burrow_cooldown", cooldown);
  self function_786bb6aa1b76c7ee("in_burrow", 0);
  self notify(#"leave_underground");
}

function private function_25385e6d5a1cc748() {
  thread utility::thread_on_notify("release_target_from_mouth", &function_79ae897c56797df4, self, self, "leave_underground");
  state = asm::asm_getcurrentstate(self.asmname);

  if(state == "emerge_attack_swallow") {
    utility::function_32b24db3127bff40("audio", "emerge_sharkbite");
  } else if(state == "emerge" || state == "emerge_attack") {
    utility::function_32b24db3127bff40("audio", "emerge");
  }

  self setscriptablepartstate("ambient_audio", "ambient_aboveground");
  self.var_ab01c4e7e6729879 setscriptablepartstate("ambient_audio", "off");

  if(isDefined(self.var_b0a5bbcd2327e264)) {
    self.var_b0a5bbcd2327e264 thread function_d33fd8873450c93e(self);
    thread utility::thread_on_notify("swallow_in_air", &function_dd960dcb916414f4, self, self, "leave_underground");
  }

  players = namespace_9d8e359c3b1041e5::getplayersinradiussharedfunc(self.origin, 500);

  foreach(player in players) {
    if(distance2dsquared(player.origin, self.origin) > squared(200)) {
      function_bf098f0ff7c9c383(player, self.origin);
    }
  }

  function_8a306f3421cec4a1("<dev string:x43>");
}

function private function_79ae897c56797df4() {
  foreach(var_300d072535d95263 in self.var_7e46b2ec66222b8e) {
    if(!isalive(var_300d072535d95263) || var_300d072535d95263.aicategory == "boss") {
      continue;
    }

    if(!isai(var_300d072535d95263)) {
      continue;
    }

    if(var_300d072535d95263.aicategory != "special" && var_300d072535d95263.aicategory != "elite" && var_300d072535d95263.aicategory != "hvt") {
      continue;
    }

    var_300d072535d95263 kill(var_300d072535d95263.origin, self, self, "MOD_MELEE");
  }

  function_8a306f3421cec4a1("<dev string:x56>");
}

function function_f4a77d5d66639ff4() {
  if(self.var_7e46b2ec66222b8e.size <= 0) {
    return;
  }

  var_f06c3d8143b76949 = self gettagorigin("j_head");
  aim_pos = self.origin + anglesToForward(self.angles) * getdvarfloat(@ "hash_87762a25acc5544a", 1200);
  var_97722ff51b39f8ca = 2000;
  var_142a0989b124374c = vectorNormalize(aim_pos - var_f06c3d8143b76949);
  var_8806c7b13081c5d7 = 50;
  self function_e8726d980fa12944();
  thread function_8ede3699497357a0();
  var_560954bf7c7084d7 = 0;

  foreach(var_300d072535d95263 in self.var_7e46b2ec66222b8e) {
    if(!isalive(var_300d072535d95263) || var_300d072535d95263.aicategory == "boss") {
      continue;
    }

    if(isPlayer(var_300d072535d95263)) {
      var_300d072535d95263 utility::function_32b24db3127bff40("deathwormVFX", "spitout");
      var_300d072535d95263 vision_utility::function_6cb9d8e0202ee81("zm_jup_death_worm", 0.05);
      var_300d072535d95263 val::reset("ai_worm_grab", "freezecontrols");
      var_300d072535d95263 playerunlinkblend(0.2, 1, 1, 1, 1);
      var_300d072535d95263 knockback(var_142a0989b124374c, var_97722ff51b39f8ca);
      var_300d072535d95263 showlegs();
      var_300d072535d95263 val::reset("zm_deathworm", "allow_toggle_third_person");

      if(var_300d072535d95263.var_80b47a6852268227) {
        var_300d072535d95263.var_80b47a6852268227 = undefined;
        var_300d072535d95263 setcamerathirdperson(1);
      }

      function_c167c6d730da0a94(var_300d072535d95263);
      var_300d072535d95263 thread function_a4d4d319b9976483(var_300d072535d95263, self);
      var_300d072535d95263 skydive_beginfreefall();
    } else if(isai(var_300d072535d95263)) {
      if(isDefined(var_300d072535d95263.var_6da303dd1af5281c)) {
        var_300d072535d95263 unlink();
        var_300d072535d95263[[var_300d072535d95263.var_6da303dd1af5281c]](aim_pos, 7500);
      } else {
        var_300d072535d95263 kill(var_300d072535d95263.origin, self, self, "MOD_MELEE");
        corpse = var_300d072535d95263 getcorpseentity();

        if(isDefined(corpse)) {
          corpse startragdollfromimpact("torso_lower", anglesToForward(self.angles) * var_97722ff51b39f8ca * var_8806c7b13081c5d7);
        }
      }
    }

    var_560954bf7c7084d7 = 1;
    var_300d072535d95263 utility::ent_flag_clear("in_worm_mouth");
    self.var_7e46b2ec66222b8e = arrayremove(self.var_7e46b2ec66222b8e, var_300d072535d95263);

    if(function_a426be4866efa385()) {
      function_8a306f3421cec4a1("<dev string:x70>", aim_pos);
      line(var_f06c3d8143b76949, aim_pos, (1, 0, 0));
    }
  }

  if(var_560954bf7c7084d7) {
    utility::function_7c10ea82c1e305b8("mouth_gibbed", "mouth_gibbed_fire_on");
  }
}

function private on_death(params) {
  function_f4a77d5d66639ff4();
}

function private function_8ede3699497357a0() {
  self endon(#"death");
  wait 1;
  self visiblesolid();
}

function private function_d4261b9e41f64f43() {
  self endon(#"death");
  self endon(#"release_target_from_mouth");
  self endon(#"leave_underground");
  var_553ea9de41c02e15 = 0.75;
  var_f06c3d8143b76949 = self gettagorigin("tag_fx_mouth");
  grenades = getentitiesinradiusfrompartitiongrid(var_f06c3d8143b76949, 400, createentitytypemask(["etype_missile"]), []);

  if(isDefined(grenades)) {
    foreach(grenade in grenades) {
      if(isDefined(grenade) && grenade.classname != "rocket") {
        grenade linkTo(self, "j_inner_jaw");
      }
    }
  }

  while(true) {
    var_f06c3d8143b76949 = self gettagorigin("tag_fx_mouth");
    potential_targets = getplayersandaiarrayinradius(var_f06c3d8143b76949, 200);

    foreach(target in potential_targets) {
      if(target == self) {
        continue;
      }

      if(target utility::ent_flag("in_worm_mouth")) {
        continue;
      }

      if(isai(target) && distancesquared(target.origin, var_f06c3d8143b76949) > squared(200 * var_553ea9de41c02e15)) {
        function_8a306f3421cec4a1("<dev string:x82>" + target getentitynumber() + "<dev string:x8f>", target.origin + (0, 0, 70));

        continue;
      }

      if(isPlayer(target) && !arraycontains(self.var_42c5553074544fc8, target)) {
        if(!target utility::ent_flag("knockback_by_unburrow")) {
          target utility::ent_flag_set("knockback_by_unburrow");
          target thread utility::ent_flag_clear_delayed("knockback_by_unburrow", 6);
          target dodamage(250, var_f06c3d8143b76949, self, self, "MOD_IMPACT", undefined, undefined, undefined, 65536);
          target setOrigin(target.origin + (0, 0, 50), 1);
          target knockback((0, 0, 1) + anglesToForward(self.origin) * 0.2, getdvarfloat(@ "hash_55af88022caa829b", 1000));
        }

        continue;
      }

      if(isai(target)) {
        function_e918d59b09e09aa9(target, self.origin, 250);
      }
    }

    if(function_a426be4866efa385()) {
      sphere(var_f06c3d8143b76949, 200, (1, 0, 0));
    }

    waitframe();
  }
}

function private function_67d71a6a52806b3b(var_7c21a910e14bae83) {
  players = utility::playersincylinder(var_7c21a910e14bae83, 200, undefined, 200);

  if(function_a426be4866efa385()) {
    cylinder(var_7c21a910e14bae83, var_7c21a910e14bae83 + (0, 0, 200), 200);
    sphere(var_7c21a910e14bae83, 200, (1, 0, 0));
    function_8a306f3421cec4a1("<dev string:x9b>", var_7c21a910e14bae83);
  }

  if(players.size <= 0) {
    return [];
  }

  var_b6004d37d44e185d = [];

  foreach(player in players) {
    if(!self.var_60d920f687db580a && isDefined(player.armorhealth) && player.armorhealth > 0) {
      continue;
    }

    if(player.health <= 250) {
      var_b6004d37d44e185d[var_b6004d37d44e185d.size] = player;
    }
  }

  return var_b6004d37d44e185d;
}

function private function_dd960dcb916414f4() {
  if(isDefined(self.var_b0a5bbcd2327e264) && isDefined(self.var_b0a5bbcd2327e264.players)) {
    foreach(target in self.var_b0a5bbcd2327e264.players) {
      if(self.var_7b1f7e0bb8df49f) {
        var_e91b2b195e994ecf = arraycontains(self.var_efb9a8da17df5f6d, target);

        if(!var_e91b2b195e994ecf) {
          continue;
        }
      }

      target val::set("ai_worm_grab", "freezecontrols");
      target dodamage(30, self.origin, self, self, "MOD_IMPACT", undefined, undefined, undefined, 65536);
      swallowed = function_e918d59b09e09aa9(target, self.origin, 250, var_e91b2b195e994ecf);

      if(!swallowed) {
        target unlink();
        target setOrigin(target.origin + (0, 0, 50), 1);
        target knockback((0, 0, 1), getdvarfloat(@ "hash_55af88022caa829b", 1000));
        target val::reset("ai_worm_grab", "freezecontrols");
        target dodamage(250, self.origin, self, self, "MOD_IMPACT", undefined, undefined, undefined, 65536);
      }
    }

    self.var_b0a5bbcd2327e264.players = [];
  }

  if(self.var_7b1f7e0bb8df49f) {
    if(self.var_efb9a8da17df5f6d) {
      self.var_efb9a8da17df5f6d = [];
    }

    self notify(#"hash_7e728bca1bfaa8f8");
  }
}

function private function_d33fd8873450c93e(var_f39d8960915f9a15) {
  self endon(#"death");
  self notify(#"hash_c4bc0a08f63d5a37");
  self endon(#"hash_c4bc0a08f63d5a37");
  var_f39d8960915f9a15 endon(#"swallow_in_air");
  player = undefined;
  self.angles = (0, 0, 0);

  foreach(target in var_f39d8960915f9a15.var_42c5553074544fc8) {
    if(!target utility::ent_flag("damaged_by_unburrow")) {
      target utility::ent_flag_set("damaged_by_unburrow");
      target thread utility::ent_flag_clear_delayed("damaged_by_unburrow", 6);

      if(isDefined(var_f39d8960915f9a15.var_b0a5bbcd2327e264)) {
        if(!isDefined(var_f39d8960915f9a15.var_b0a5bbcd2327e264.players)) {
          var_f39d8960915f9a15.var_b0a5bbcd2327e264.players = [];
        }

        var_f39d8960915f9a15.var_b0a5bbcd2327e264.players[var_f39d8960915f9a15.var_b0a5bbcd2327e264.players.size] = target;
        target skydive_beginfreefall();
        target skydive_setdeploymentstatus(0);
        target playsoundevent(%"sndevent_death_worm_swallow_hit_plr");
        self.angles = (90, target.angles[1], 0);
        target playerlinktoblend(var_f39d8960915f9a15.var_b0a5bbcd2327e264, undefined, 1.1, 0.2, 0.2, 0, 1);
        target val::set("ai_worm_grab", "freezecontrols");
      }

      if(target.armorhealth > 0) {
        target dodamage(250, var_f39d8960915f9a15.origin, var_f39d8960915f9a15, var_f39d8960915f9a15, "MOD_IMPACT", undefined, undefined, undefined, 65536);
      }

      target dodamage(1, var_f39d8960915f9a15.origin, var_f39d8960915f9a15, var_f39d8960915f9a15, "MOD_IMPACT");
    }

    player = target;
  }

  start_pos = var_f39d8960915f9a15 gettagorigin("tag_fx_mouth");
  start_pos += anglesToForward(var_f39d8960915f9a15.angles) * getdvarfloat(@ "hash_145e04bf9bf831c", 190);
  self.origin = start_pos;
  var_aa32eeed6e9d8749 = getdvarfloat(@ "hash_7880d7d53a7c6738", 2900) * level.framedurationseconds;
  var_2c3584bb3585dc3b = var_aa32eeed6e9d8749;
  var_4b66c8ac1e971b14 = getdvarfloat(@ "hash_9d41e6f6c42ede2c", 135) * level.framedurationseconds;
  var_75bbad1ef0809f6e = 0;

  while(true) {
    self.origin += (0, 0, var_2c3584bb3585dc3b);
    self.angles = (self.angles[0], math::function_27800ff2fd4867c6(self.angles[1], var_f39d8960915f9a15.angles[1] + 180, 90 * level.framedurationseconds), self.angles[2]);
    var_2c3584bb3585dc3b -= var_4b66c8ac1e971b14;

    if(!var_75bbad1ef0809f6e && var_2c3584bb3585dc3b < 0) {
      if(var_f39d8960915f9a15.var_7b1f7e0bb8df49f) {
        var_f39d8960915f9a15 thread function_caa1a13e3a472941();
      }

      var_75bbad1ef0809f6e = 1;

      foreach(target in var_f39d8960915f9a15.var_42c5553074544fc8) {
        target unlink();

        if(var_f39d8960915f9a15.var_7b1f7e0bb8df49f) {
          target val::set("ai_worm_grab", "freezecontrols", 0);
          target skydive_setdeploymentstatus(1);
          continue;
        }

        target val::set("ai_worm_grab", "freezecontrols", 1);
      }
    }

    function_8a306f3421cec4a1("<dev string:xb2>", self.origin);
    sphere(self.origin, 10, (1, 0, 0));

    waitframe();
  }
}

function private function_fbe3d3cb46e1a028(var_f39d8960915f9a15, var_d33fd8873450c93e) {
  var_f39d8960915f9a15 waittill(#"death");

  if(isDefined(var_d33fd8873450c93e)) {
    if(isDefined(var_d33fd8873450c93e.players)) {
      foreach(player in var_d33fd8873450c93e.players) {
        player unlink();
      }
    }

    var_d33fd8873450c93e delete();
  }
}

function function_e918d59b09e09aa9(target, var_f06c3d8143b76949, damage, var_e91b2b195e994ecf) {
  swallowed = 0;

  if(isPlayer(target)) {
    if(target function_a920418c9153d2d8(damage) && (!target islinked() || var_e91b2b195e994ecf)) {
      swallowed = 1;
    }
  } else if(isai(target)) {
    if(!target.damageshield) {
      swallowed = 1;
    }
  }

  if(swallowed) {
    target utility::ent_flag_set("in_worm_mouth");
    self.var_7e46b2ec66222b8e[self.var_7e46b2ec66222b8e.size] = target;
    utility::function_32b24db3127bff40("mouth_gibbed", "mouth_gibbed_on");

    if(isPlayer(target)) {
      player_vehicle = target utility::callsharedfunc(#"vehicle", #"getvehicle");

      if(isDefined(player_vehicle)) {
        seatid = target utility::callsharedfunc(#"vehicle", #"hash_b5fe1e65eb52639c", player_vehicle, target);
        target thread utility::callsharedfunc(#"vehicle", #"vehicle_occupancy_exit", player_vehicle, seatid, target, undefined, 1);
      }

      if(!var_e91b2b195e994ecf) {
        target skydive_interrupt();
        target setstance("crouch", 1, 1);
        target val::set("ai_worm_grab", "freezecontrols", 1);
        target thread function_e14408d4c53821fa(self);
      }

      target hidelegs();
      target val::set("zm_deathworm", "allow_toggle_third_person", 0);

      if(target getcamerathirdperson()) {
        target.var_80b47a6852268227 = 1;
        target setcamerathirdperson(0);
      }

      target utility::function_32b24db3127bff40("deathwormVFX", "swallowed");
      target vision_utility::function_89d3efe42060754c("zm_jup_death_worm", 0.05);
      function_c167c6d730da0a94(target, 1);
    } else if(isai(target)) {
      target linktoblendtotag(self, "j_inner_jaw", 0);
      target utility::function_32b24db3127bff40("base", "base_off");
    }
  }

  function_8a306f3421cec4a1("<dev string:xbe>" + target getentitynumber() + "<dev string:xc7>", target.origin + (0, 0, 70));

  return swallowed;
}

function private function_a920418c9153d2d8(damage) {
  return self.health <= damage && self.armorhealth <= 0;
}

function private function_caa1a13e3a472941() {
  self endon(#"death");
  self endon(#"hash_7e728bca1bfaa8f8");
  self.var_efb9a8da17df5f6d = [];

  while(true) {
    foreach(target in self.var_42c5553074544fc8) {
      if(arraycontains(self.var_efb9a8da17df5f6d, target)) {
        continue;
      }

      var_7465e60e9fd89489 = self gettagorigin("tag_fx_mouth_inner_player");

      if(distance2d(var_7465e60e9fd89489, target.origin) > 200 || abs(target.origin[2] - var_7465e60e9fd89489[2] - 200) > 200) {
        continue;
      }

      self.var_efb9a8da17df5f6d[self.var_efb9a8da17df5f6d.size] = target;
      target skydive_interrupt();
      target setstance("crouch", 1, 1);
      target val::set("ai_worm_grab", "freezecontrols", 1);
      target thread function_e14408d4c53821fa(self, 1);
    }

    waitframe();
  }
}

function private function_e14408d4c53821fa(var_f39d8960915f9a15, immediate) {
  var_f39d8960915f9a15 endon(#"death");
  self endon(#"death");

  if(!immediate) {
    wait 0.1;
  }

  var_f54f782be41e73c3 = getdvarfloat(@ "hash_4339234d5690eaf8", 20);
  self playerlinkTo(var_f39d8960915f9a15, "tag_fx_mouth_inner_player", 1, 0, 0, var_f54f782be41e73c3, -1 * var_f54f782be41e73c3);
}

function private function_a4d4d319b9976483(player, var_f39d8960915f9a15) {
  player endon(#"death");
  var_f39d8960915f9a15 endon(#"death");
  var_2f0da18202046da7 = level.var_85e1bb3816730b4;
  level.var_85e1bb3816730b4 = 0;

  while(isalive(player) && !player isonground() && !player isswimming()) {
    if(player isparachuting()) {
      player skydive_setdeploymentstatus(1);
      player val::reset("ai_worm_grab", "freezecontrols");
      level.var_85e1bb3816730b4 = var_2f0da18202046da7;
      return;
    }

    waitframe();
  }

  if(isalive(player) && (player isonground() || player isswimming())) {
    function_c167c6d730da0a94(player);

    if(!player.inlaststand) {
      player dodamage(250, var_f39d8960915f9a15.origin, var_f39d8960915f9a15, var_f39d8960915f9a15, "MOD_IMPACT", undefined, undefined, undefined, 65536);
    }

    player skydive_setdeploymentstatus(1);
    player val::reset("ai_worm_grab", "freezecontrols");
  }

  level.var_85e1bb3816730b4 = var_2f0da18202046da7;
}

function private function_c167c6d730da0a94(player, var_d30ffadceb6e5bde) {
  player playRumbleOnEntity(var_d30ffadceb6e5bde ? "heavy_3s" : "heavy_1s");
  player earthquakeforplayer(0.5, var_d30ffadceb6e5bde ? 3 : 1, player.origin, 500);
}

function private function_2b718daab88e26a(is_enabled) {
  if(is_enabled) {
    utility::ent_flag_set("perfect_awareness");
    self function_fa32376aaa88a7a2(self.origin, 2000);
    function_9e813eb869251264(0);

    if(function_a426be4866efa385()) {
      utility::draw_circle(self.origin, 2000, (1, 0, 0), 1, 1, 5);
      function_8a306f3421cec4a1("<dev string:xd1>", function_7f3537fdfe0848b5());
    }

    return;
  }

  utility::ent_flag_clear("perfect_awareness");
  self function_9f3a37eb7b4ca06f();
  self clearenemy();
  function_9e813eb869251264(1);

  function_8a306f3421cec4a1("<dev string:xea>", function_7f3537fdfe0848b5());
}

function private function_9e813eb869251264(is_enabled) {
  if(!is_enabled) {
    self function_32c1ccfe09636874("gunshot");
    self function_32c1ccfe09636874("footstep_sprint");
    self function_32c1ccfe09636874("gunshot_impact");
    self function_32c1ccfe09636874("explosion");
    self function_32c1ccfe09636874("decoy_grenade");
    return;
  }

  self addaieventlistener("gunshot");
  self addaieventlistener("footstep_sprint");
  self addaieventlistener("gunshot_impact");
  self addaieventlistener("explosion");
  self addaieventlistener("decoy_grenade");
}

function private function_91cb4362245baa84(event) {
  if(!utility::ent_flag("perfect_awareness")) {
    thread function_50fc0ff43554804b();
  }
}

function private function_50fc0ff43554804b() {
  self notify(#"hash_8fd93fbbec859819");
  self endon(#"hash_8fd93fbbec859819");
  self endon(#"death");
  self endon(#"leave_underground");
  self endon(#"hash_9fe9d150dc329f35");
  wait 5;
  function_9e813eb869251264(1);
}

function private function_93617273acd11edf() {
  var_9c18eb30cf6a1214 = [[self.var_3c8a8a999d3d0d2e]]();
  var_4b89feccaa3cbfd = isPlayer(self.var_59bf24d70026a084) && self.var_59bf24d70026a084 issprinting();
  var_95c75e03bc3ec762 = isDefined(self.var_59bf24d70026a084) && gettime() < self.var_da953d63dbd6053a;
  var_73b539a997e527d = isPlayer(self.var_59bf24d70026a084) && self.var_60d920f687db580a && var_9c18eb30cf6a1214 > 0.5 && self.var_6005157a6615b97f > 3;
  target_pos = undefined;
  var_f9b74d532d5f1f4d = undefined;

  if(level.var_643e99d5a18faa82.size > 0) {
    var_391ed218f43efcdc = function_47c86977a18df38b(level.var_643e99d5a18faa82, self.origin);

    if(isDefined(var_391ed218f43efcdc) && function_6164d2bd8f96f003(var_391ed218f43efcdc.origin)) {
      var_f9b74d532d5f1f4d = var_391ed218f43efcdc;
    }
  }

  if(isDefined(var_f9b74d532d5f1f4d)) {
    target_pos = var_f9b74d532d5f1f4d.origin;
    self.var_eec4b26e434824fc = target_pos;

    function_8a306f3421cec4a1("<dev string:x106>", target_pos);
  } else if(var_4b89feccaa3cbfd || var_95c75e03bc3ec762 || var_73b539a997e527d) {
    var_b4b69886370ac11c = function_6164d2bd8f96f003(self.var_59bf24d70026a084.origin);

    if(var_b4b69886370ac11c) {
      target_pos = self.var_59bf24d70026a084.origin;
      self.var_eec4b26e434824fc = target_pos;

      function_8a306f3421cec4a1("<dev string:x11a>", target_pos);
    }
  }

  if(!isDefined(target_pos) && isvector(self.var_eec4b26e434824fc)) {
    target_pos = self.var_eec4b26e434824fc;

    function_8a306f3421cec4a1("<dev string:x139>", target_pos);
  }

  if(!isDefined(target_pos)) {
    return;
  }

  var_469bc5f3bcd44865 = getclosestpointonnavmesh(target_pos);

  if(!isDefined(var_469bc5f3bcd44865)) {
    function_8a306f3421cec4a1("<dev string:x154>", var_469bc5f3bcd44865);

    return;
  }

  if(callback::exists_any("validate_death_worm_emerge_position") && !callback::response(2, "validate_death_worm_emerge_position", {
      #pos: var_469bc5f3bcd44865
    })) {
    function_8a306f3421cec4a1("<dev string:x16c>", var_469bc5f3bcd44865);

    return;
  }

  return var_469bc5f3bcd44865;
}

function private function_acb86fef40aff1ad() {
  self notify(#"hash_e2dd2fcc335b5ba2");
  self endon(#"hash_e2dd2fcc335b5ba2");
  self endon(#"death");

  while(utility::ent_flag("is_underground")) {
    self waittill(#"ai_events", events);

    if(utility::ent_flag("ignore_events")) {
      waitframe();
      continue;
    }

    foreach(event in events) {
      if(issentient(event.entity) && (event.entity.ignoreme || event.entity.notarget)) {
        continue;
      }

      var_4b00435da3b7b921 = event.origin;

      if(event.type == "gunshot_impact") {
        var_219c73a6a6f9c057 = 2000;

        if(distance2dsquared(event.entity.origin, self.origin) < squared(var_219c73a6a6f9c057)) {
          var_4b00435da3b7b921 = event.entity.origin;
        }
      }

      var_b4b69886370ac11c = function_6164d2bd8f96f003(var_4b00435da3b7b921);

      if(!var_b4b69886370ac11c) {
        if(utility::ent_flag("chasing_directly")) {
          continue;
        }

        throttle::throttle_wait_in_queue(self.var_205c771cbff58dbe, self);
        var_9e727c8fd7ee75f9 = function_4a4a3abdc931f1b7(var_4b00435da3b7b921, getdvarfloat(@ "hash_5eb7fc0533e937ba", 500), self.var_17f45fd4407379ae, 1);

        var_dc5cdccee3e9cefb = function_93b6d3e8b4c58539(var_9e727c8fd7ee75f9);
        function_8a306f3421cec4a1("<dev string:x191>" + var_dc5cdccee3e9cefb, var_9e727c8fd7ee75f9.origin + (0, 0, 40));

        if(function_dd8bbd755733417a(var_9e727c8fd7ee75f9, 1)) {
          var_4b00435da3b7b921 = var_9e727c8fd7ee75f9.origin;
        } else {
          var_4b00435da3b7b921 = function_7f3537fdfe0848b5();
        }
      } else {
        utility::ent_flag_set("chasing_directly");
      }

      if(event.type == "gunshot") {
        function_142d6d5f227ada4a(event.entity, undefined, var_4b00435da3b7b921);

        function_8a306f3421cec4a1("<dev string:x1b6>", event.entity.origin);

        continue;
      }

      if(event.type == "footstep_sprint") {
        function_142d6d5f227ada4a(event.entity, getdvarfloat(@ "hash_c5c4bd7b0332e15", 500), var_4b00435da3b7b921);

        function_8a306f3421cec4a1("<dev string:x1c5>", event.entity.origin);

        continue;
      }

      if(event.type == "gunshot_impact") {
        function_7645955eaf58d419(var_4b00435da3b7b921);

        function_8a306f3421cec4a1("<dev string:x1d5>", event.origin);

        continue;
      }

      if(event.type == "explosion") {
        function_7645955eaf58d419(var_4b00435da3b7b921);

        function_8a306f3421cec4a1("<dev string:x1eb>", event.origin);

        continue;
      }

      if(event.type == "decoy_grenade") {
        function_7645955eaf58d419(var_4b00435da3b7b921);

        function_8a306f3421cec4a1("<dev string:x1fc>", event.origin);
      }
    }
  }
}

function private function_6164d2bd8f96f003(pos) {
  var_b4b69886370ac11c = 1;
  var_e6caa1ec782c41c7 = distance(self.origin, pos);
  var_41865e01755235a4 = distance(function_7f3537fdfe0848b5(), pos);
  var_22602874834b650 = 5000;

  if(var_e6caa1ec782c41c7 > var_22602874834b650 || var_41865e01755235a4 > var_22602874834b650) {
    var_b4b69886370ac11c = 0;
  } else {
    closest_tacpoint = findclosesttacpoint(pos);

    if(isDefined(closest_tacpoint)) {
      dist = distance(pos, closest_tacpoint.origin);

      if(dist < 200) {
        var_b4b69886370ac11c = function_dd8bbd755733417a(closest_tacpoint, 0);
      } else {
        var_b4b69886370ac11c = 1;
      }
    }

    if(var_b4b69886370ac11c) {
      if(function_9073d5c7012a71b6(pos)) {
        var_b4b69886370ac11c = 0;

        function_8a306f3421cec4a1("<dev string:x211>", pos + (0, 0, 40));
      }
    }
  }

  return var_b4b69886370ac11c;
}

function private function_dd8bbd755733417a(tacpoint, var_eede18c5b70edadd) {
  var_3b85fba8f4d10001 = 1;

  if(isDefined(self.var_17f45fd4407379ae) && self.var_17f45fd4407379ae != tacpoint.roomindex) {
    var_3b85fba8f4d10001 = 0;

    function_8a306f3421cec4a1("<dev string:x23d>", tacpoint.origin + (0, 0, 20));
  } else {
    var_482fafa39cd8bd94 = function_93b6d3e8b4c58539(tacpoint);

    if(var_482fafa39cd8bd94 < (isai(self) ? self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_bb271de51ba65cb6 ?? 0.5 : 0.5)) {
      var_3b85fba8f4d10001 = 0;

      function_8a306f3421cec4a1("<dev string:x25e>" + var_482fafa39cd8bd94, tacpoint.origin + (0, 0, 20));
    } else {
      var_599e581852972aa2 = function_f1f8a8f5f26409b5(tacpoint);

      if(var_599e581852972aa2 <= 300) {
        var_3b85fba8f4d10001 = 0;

        function_8a306f3421cec4a1("<dev string:x281>" + var_599e581852972aa2, tacpoint.origin + (0, 0, 20));
      }
    }
  }

  if(var_3b85fba8f4d10001 && var_eede18c5b70edadd) {
    if(function_9073d5c7012a71b6(tacpoint.origin)) {
      var_3b85fba8f4d10001 = 0;

      function_8a306f3421cec4a1("<dev string:x2aa>", tacpoint.origin + (0, 0, 20));
    }
  }

  if(var_3b85fba8f4d10001) {
    var_4fa862dc75f5aa52 = 300;
    drop_height = 100;
    angle = 0;

    while(angle < 360) {
      forward = anglesToForward((0, angle, 0));
      var_90065b363463cef7 = tacpoint.origin + forward * var_4fa862dc75f5aa52;
      ground_pos = utility::drop_to_ground(var_90065b363463cef7, 200, drop_height * -1);

      if(function_a426be4866efa385()) {
        if(isDefined(ground_pos)) {
          line(var_90065b363463cef7, ground_pos, (1, 1, 0));
          line(ground_pos, var_90065b363463cef7 + (0, 0, drop_height * -1), (1, 0, 0));
        }
      }

      if(!isDefined(ground_pos) || ground_pos == var_90065b363463cef7 || ground_pos == var_90065b363463cef7 + (0, 0, drop_height * -1)) {
        var_3b85fba8f4d10001 = 0;

        function_8a306f3421cec4a1("<dev string:x2d9>", var_90065b363463cef7);

        break;
      }

      angle += 120;
    }
  }

  return var_3b85fba8f4d10001;
}

function private function_142d6d5f227ada4a(ent, var_f702c93939288e4e, target_pos) {
  assert(isDefined(target_pos));
  var_236010ed3482cd45 = gettime() < self.var_da953d63dbd6053a && isDefined(self.var_59bf24d70026a084);

  if(var_236010ed3482cd45) {
    if(distancesquared(self.var_59bf24d70026a084.origin, self.origin) < distancesquared(ent.origin, self.origin)) {
      function_8a306f3421cec4a1("<dev string:x305>", ent.origin + (0, 0, 20));

      return;
    }
  }

  self setstealthstate("combat");
  self.var_ab01c4e7e6729879 setscriptablepartstate("chase_audio", "chase");
  self.var_59bf24d70026a084 = ent;
  self.var_eec4b26e434824fc = target_pos;

  if(isDefined(var_f702c93939288e4e)) {
    self.var_da953d63dbd6053a = gettime() + var_f702c93939288e4e;
  }
}

function private function_7645955eaf58d419(pos) {
  assert(isDefined(pos));
  self setstealthstate("combat");
  self.var_eec4b26e434824fc = pos;
  self.var_ab01c4e7e6729879 setscriptablepartstate("chase_audio", "chase");
}

function private function_bf098f0ff7c9c383(player, damage_point) {
  knockback_magnitude = 1800;
  var_9362b2e99d92a93e = player.origin - damage_point - (0, 0, 100);
  player utility::knockback_flat(var_9362b2e99d92a93e, knockback_magnitude);
  player playRumbleOnEntity("heavy_1s");
  player earthquakeforplayer(0.5, 1, player.origin, 500);
  player dodamage(60, self.origin, self, self, "MOD_IMPACT", undefined, undefined, undefined, 65536);
}

function private function_3559e36ecd5987e0() {
  var_1f6e450ba7409b8d = self.var_ab01c4e7e6729879;
  var_1f6e450ba7409b8d setscriptablepartstate("ambient_audio", "on");
  thread function_d77a0d9ebb169190(var_1f6e450ba7409b8d);
  thread function_dabc216dbe069961(var_1f6e450ba7409b8d);
}

function private function_d77a0d9ebb169190(var_1f6e450ba7409b8d) {
  self endon(#"death");
  var_1f6e450ba7409b8d endon(#"death");
  self endon(#"hash_9fe9d150dc329f35");
  var_1f6e450ba7409b8d.origin = self.origin;
  var_1f6e450ba7409b8d utility::function_32b24db3127bff40("dust_kickup", "dust_light");
  wait 0.25;
  var_1f6e450ba7409b8d utility::function_32b24db3127bff40("dust_kickup", "off");
  wait 5;
  function_2b718daab88e26a(0);
  wait 55;
  utility::ent_flag_set("return_home");
}

function private function_dabc216dbe069961(var_1f6e450ba7409b8d) {
  self endon(#"death");
  var_1f6e450ba7409b8d endon(#"death");
  var_956c1fab341d0053 = getdvarfloat(@ "hash_9232b53fc181491b", 20);
  max_speed = getdvarfloat(@ "hash_534fcc249dc33a8e", 60);
  current_speed = var_956c1fab341d0053;
  current_yaw = self.angles[2];
  var_1f6e450ba7409b8d.var_c0b52854ad46edcd = 1;
  self.var_cc747d516e89a9a9 = 0;
  var_121423597bb042b0 = self.health < self.maxhealth * 0.5;
  var_b7b6dbc57c115cf5 = var_121423597bb042b0 ? getdvarfloat(@ "hash_78e585c859d13a37", 0.5) : getdvarfloat(@ "hash_78e585c859d13a37", 1);
  var_9c18eb30cf6a1214 = [[self.var_3c8a8a999d3d0d2e]]();

  if(getdvarfloat(@ "hash_6f56a8007c2ae785", -1) > 0) {
    var_cbefe2b380fb963c = getdvarfloat(@ "hash_6f56a8007c2ae785", -1);
  } else if(var_9c18eb30cf6a1214 > 0.5 && self.var_6005157a6615b97f > 3) {
    var_cbefe2b380fb963c = 2;
  } else if(var_121423597bb042b0 || self.var_87f2acda8758bab9 <= 0) {
    var_cbefe2b380fb963c = 5;
  } else {
    var_cbefe2b380fb963c = 10;
  }

  utility::ent_flag_set("ignore_events");
  thread utility::ent_flag_clear_delayed("ignore_events", var_cbefe2b380fb963c);
  wait var_b7b6dbc57c115cf5;
  var_2a8e8d1311aa6892 = 1;
  var_d48aa2fcfcd9eb96 = 0;

  while(utility::ent_flag("is_underground")) {
    var_c2955070f2375e26 = function_93617273acd11edf();

    if(isDefined(var_c2955070f2375e26)) {
      if(!var_d48aa2fcfcd9eb96) {
        var_d48aa2fcfcd9eb96 = 1;
        var_1f6e450ba7409b8d.var_c0b52854ad46edcd = 1;
        pause_time = getdvarfloat(@ "hash_103d12cb4e26ffcb", 1);

        if(distance2dsquared(var_c2955070f2375e26, self.origin) < 500) {
          pause_time *= 0.5;
        }

        earthquake(0.5, 0.75, var_1f6e450ba7409b8d.origin, 3000);
        wait pause_time;
        current_yaw = vectortoyaw(var_c2955070f2375e26 - var_1f6e450ba7409b8d.origin);
        continue;
      }

      function_44d9406b6e12e9de(1);
      var_1f6e450ba7409b8d.var_c0b52854ad46edcd = 0;
      var_f616bfe1ab880e6e = distance2d(var_1f6e450ba7409b8d.origin, var_c2955070f2375e26);
      var_8db035ee80620882 = 1 - clamp(math::remap(var_f616bfe1ab880e6e, 200, 1000, 0, 1), 0, 1);

      function_8a306f3421cec4a1("<dev string:x326>" + var_8db035ee80620882 + "<dev string:x338>" + var_f616bfe1ab880e6e, var_1f6e450ba7409b8d.origin + (0, 0, 80));

      var_2a8e8d1311aa6892 = 8 + var_8db035ee80620882 * 12;
      current_yaw = math::function_5cf1e88395e33eba(var_1f6e450ba7409b8d.origin, var_c2955070f2375e26, var_2a8e8d1311aa6892, current_yaw);
      angles = (0, current_yaw, 0);
      forward_vec = anglesToForward(angles);
      var_7596aac9b5bbe8a8 = math::lerp(var_956c1fab341d0053, max_speed, 0.75);
      current_speed = math::lerp(var_7596aac9b5bbe8a8, max_speed, var_8db035ee80620882);
      var_1f6e450ba7409b8d.origin += forward_vec * current_speed;
      var_1f6e450ba7409b8d.angles = angles;
      var_f616bfe1ab880e6e = distance2d(var_1f6e450ba7409b8d.origin, var_c2955070f2375e26);

      if(var_f616bfe1ab880e6e < 250) {
        var_1f6e450ba7409b8d.origin = var_c2955070f2375e26;
        utility::ent_flag_set("can_emerge");
        utility::ent_flag_set("can_emerge_attack");
        var_42c5553074544fc8 = function_67d71a6a52806b3b(var_c2955070f2375e26);

        if(var_42c5553074544fc8.size > 0) {
          utility::ent_flag_set("can_emerge_attack_swallow");
          self.var_42c5553074544fc8 = var_42c5553074544fc8;
        }

        break;
      }
    } else if(function_40ec5fb0d9724ecc() || function_acfbeb209d40be22()) {
      var_1f6e450ba7409b8d.var_c0b52854ad46edcd = 0.5;
      var_c2dcda14eade6ae0 = function_7f3537fdfe0848b5();
      var_f616bfe1ab880e6e = distance2d(var_1f6e450ba7409b8d.origin, var_c2dcda14eade6ae0);

      if(var_f616bfe1ab880e6e < 100) {
        var_1f6e450ba7409b8d.origin = var_c2dcda14eade6ae0;

        if(function_40ec5fb0d9724ecc()) {
          function_44d9406b6e12e9de(2);

          if(!utility::ent_flag("healing")) {
            utility::ent_flag_set("healing");
            thread function_d81cbc035c8079dc();
            self function_e8726d980fa12944();
          }

          var_d5feb6372fff34e6 = self function_f017e352a29a57a1(var_1f6e450ba7409b8d.origin, 1000, 1);

          if(var_d5feb6372fff34e6.size > 0) {
            utility::ent_flag_set("can_emerge");
            break;
          }
        } else {
          utility::ent_flag_set("can_emerge");
        }
      } else {
        current_yaw = math::function_5cf1e88395e33eba(var_1f6e450ba7409b8d.origin, var_c2dcda14eade6ae0, 10, current_yaw);
        forward_vec = anglesToForward((0, current_yaw, 0));
        current_speed = var_956c1fab341d0053;
        var_1f6e450ba7409b8d.origin += forward_vec * current_speed;
      }
    } else if(function_acfbeb209d40be22()) {} else {
      function_44d9406b6e12e9de(3);
      var_88306326856792c7 = getdvarfloat(@ "hash_b76c567afef49143", 0.05);
      var_c9faf90af6dd07cd = getdvarfloat(@ "hash_1f58bf41db502871", 2);
      var_f3e7bc16650a8bae = getdvarfloat(@ "hash_426bdc9deb50e6a2", 3);
      var_58d407a8194fcb0f = sin(gettime() * var_88306326856792c7);

      function_8a306f3421cec4a1("<dev string:x344>" + var_58d407a8194fcb0f, var_1f6e450ba7409b8d.origin + (0, 0, 80));

      var_cabdd61079e0360c = var_1f6e450ba7409b8d.origin - function_7f3537fdfe0848b5();
      var_16078a5f8472ebf0 = -1 * var_cabdd61079e0360c;
      forward_vec = anglesToForward((0, current_yaw, 0));
      var_55573d7924b89555 = vectordot(vectorNormalize(var_cabdd61079e0360c), forward_vec) > -0.5;
      var_6cdbb95f6e3ccc32 = distance2d(var_1f6e450ba7409b8d.origin, function_7f3537fdfe0848b5());
      var_b83cd6480c36a7c2 = math::remap(var_6cdbb95f6e3ccc32, 0, 2000, 0, 1);

      if(var_55573d7924b89555) {
        function_8a306f3421cec4a1("<dev string:x358>" + var_b83cd6480c36a7c2, var_1f6e450ba7409b8d.origin + (0, 0, 120));
      }

      var_2a8e8d1311aa6892 = var_f3e7bc16650a8bae;

      if(var_b83cd6480c36a7c2 > 0.75) {
        if(var_55573d7924b89555) {
          var_2a8e8d1311aa6892 += var_b83cd6480c36a7c2 * var_c9faf90af6dd07cd;
          var_a267d4944fd1d78 = math::function_84e592007021cc09(var_16078a5f8472ebf0, forward_vec);
          var_58d407a8194fcb0f = abs(var_58d407a8194fcb0f) * (var_a267d4944fd1d78 ? -1 : 1);
        }
      }

      var_2a8e8d1311aa6892 *= var_58d407a8194fcb0f;
      current_yaw += var_2a8e8d1311aa6892;
      forward_vec = anglesToForward((0, current_yaw, 0));
      var_a9ec4554ec838469 = getdvarfloat(@ "hash_3b38a28674d7a6fd", 0.05);
      var_bfa2d9ee87604e39 = (sin(gettime() * var_a9ec4554ec838469) + 1) * 0.5;
      var_1f6e450ba7409b8d.var_c0b52854ad46edcd = math::remap(var_bfa2d9ee87604e39, 0, 1, 0.2, 1);
      var_7cbf1eb0b4e91808 = 0;

      if(self.var_83911c99c3fcc262 != 2) {
        var_7cbf1eb0b4e91808 = 0.3;
      }

      var_e075b0cef52b2b46 = math::remap(var_bfa2d9ee87604e39, 0, 1, 0, var_7cbf1eb0b4e91808) * (max_speed - var_956c1fab341d0053);
      current_speed = var_956c1fab341d0053 + var_e075b0cef52b2b46;
      var_1f6e450ba7409b8d.origin += forward_vec * current_speed;
    }

    drop_limit = 200;
    var_b8e96748d1861011 = utility::drop_to_ground(var_1f6e450ba7409b8d.origin, drop_limit, -100);

    if(isDefined(var_b8e96748d1861011)) {
      if(var_b8e96748d1861011[2] < var_1f6e450ba7409b8d.origin[2] - drop_limit + 10) {
        if(function_a426be4866efa385()) {
          utility::draw_arrow(var_1f6e450ba7409b8d.origin, var_b8e96748d1861011, (0, 0, 1));
          sphere(var_b8e96748d1861011, 10, (1, 1, 0));
          function_8a306f3421cec4a1("<dev string:x36c>", var_b8e96748d1861011);
          println("<dev string:x382>");
        }

        var_1f6e450ba7409b8d.origin = function_7f3537fdfe0848b5();
        self forceteleport(function_7f3537fdfe0848b5(), self.angles);
      } else {
        if(function_a426be4866efa385()) {
          utility::draw_arrow(var_1f6e450ba7409b8d.origin, var_b8e96748d1861011, (1, 0, 0));
          sphere(var_b8e96748d1861011, 10, (1, 0, 0));
        }

        var_1f6e450ba7409b8d.origin = var_b8e96748d1861011;
        self forceteleport(var_b8e96748d1861011, self.angles);
      }
    }

    waitframe();
  }

  var_1f6e450ba7409b8d.var_4787256d128d0a37 = undefined;
}

function private function_44d9406b6e12e9de(state) {
  if(self.var_cc747d516e89a9a9 != state) {
    if(utility::ent_flag("healing")) {
      function_6d96c980e89bc817();
    }
  }

  self.var_cc747d516e89a9a9 = state;
}

function private function_9271ec1068a2262e(var_1f6e450ba7409b8d) {
  self endon(#"death");
  var_1f6e450ba7409b8d endon(#"death");
  var_1f6e450ba7409b8d.var_c0b52854ad46edcd = 0;
  var_f74d7df2d78eab60 = 0.5;

  while(utility::ent_flag("is_underground")) {
    players = namespace_9d8e359c3b1041e5::getplayersinradiussharedfunc(var_1f6e450ba7409b8d.origin, 3000);

    if(utility::ent_flag("healing")) {
      var_1f6e450ba7409b8d utility::function_32b24db3127bff40("dust_kickup", "healing");
      earthquake(0.15, var_f74d7df2d78eab60, var_1f6e450ba7409b8d.origin, 3000);

      foreach(player in players) {
        player playrumbleonpositionforclient("rumble_zombie_deathworm_dust_light", var_1f6e450ba7409b8d.origin);
      }
    } else if(var_1f6e450ba7409b8d.var_c0b52854ad46edcd < 0.2) {
      var_1f6e450ba7409b8d utility::function_32b24db3127bff40("dust_kickup", "dust_heavy");
      earthquake(0.25, var_f74d7df2d78eab60, var_1f6e450ba7409b8d.origin, 3000);

      foreach(player in players) {
        player playrumbleonpositionforclient("rumble_zombie_deathworm_dust_heavy", var_1f6e450ba7409b8d.origin);
      }
    } else if(var_1f6e450ba7409b8d.var_c0b52854ad46edcd < 0.3) {
      var_1f6e450ba7409b8d utility::function_32b24db3127bff40("dust_kickup", "dust_medium");
      earthquake(0.2, var_f74d7df2d78eab60, var_1f6e450ba7409b8d.origin, 3000);

      foreach(player in players) {
        player playrumbleonpositionforclient("rumble_zombie_deathworm_dust_medium", var_1f6e450ba7409b8d.origin);
      }
    } else if(var_1f6e450ba7409b8d.var_c0b52854ad46edcd < 0.95) {
      var_1f6e450ba7409b8d utility::function_32b24db3127bff40("dust_kickup", "dust_light");
      earthquake(0.175, var_f74d7df2d78eab60, var_1f6e450ba7409b8d.origin, 3000);

      foreach(player in players) {
        player playrumbleonpositionforclient("rumble_zombie_deathworm_dust_light", var_1f6e450ba7409b8d.origin);
      }
    } else {
      var_1f6e450ba7409b8d utility::function_32b24db3127bff40("dust_kickup", "off");
      var_1f6e450ba7409b8d utility::function_32b24db3127bff40("dust_kickup_audio", "off");
    }

    function_8a306f3421cec4a1("<dev string:x3a3>" + var_1f6e450ba7409b8d.var_c0b52854ad46edcd, var_1f6e450ba7409b8d.origin + (0, 0, 160));

    wait var_f74d7df2d78eab60 * 0.5;
  }

  var_1f6e450ba7409b8d utility::function_32b24db3127bff40("dust_kickup", "off");
  var_1f6e450ba7409b8d utility::function_32b24db3127bff40("dust_kickup_audio", "off");
}

function private function_40ec5fb0d9724ecc() {
  if(self.var_83911c99c3fcc262 != 2) {
    return false;
  }

  if(self.health > self.maxhealth * 0.99) {
    return false;
  }

  var_2d7f69132651dd3e = function_8e9c938af5a3d49a();
  var_50ef2678eb843cdb = var_2d7f69132651dd3e.size;
  var_28755b2381cf7597 = int(self.maxhealth / 6 * var_50ef2678eb843cdb);

  if(self.health >= var_28755b2381cf7597) {
    return false;
  }

  return true;
}

function private function_d81cbc035c8079dc() {
  self endon(#"death");

  while(utility::ent_flag("healing")) {
    var_5140e7c28262a11d = self.maxhealth - self.health;
    var_a32dca02fb15d0eb = int(max(var_5140e7c28262a11d * 0.025, self.maxhealth * 0.01));
    var_2d7f69132651dd3e = function_8e9c938af5a3d49a();
    var_50ef2678eb843cdb = var_2d7f69132651dd3e.size;
    var_28755b2381cf7597 = self.maxhealth / 6 * var_50ef2678eb843cdb;
    var_cc8d6439ddd2a313 = min(var_28755b2381cf7597 - self.health, var_a32dca02fb15d0eb);
    self.health += int(var_cc8d6439ddd2a313);
    var_6cdfa5b911bc12e9 = undefined;
    var_baa07ba9079f0a08 = undefined;

    foreach(var_dc342e0ce4689ca6 in var_2d7f69132651dd3e) {
      health = metabone::function_906751e54d1bf5b3(var_dc342e0ce4689ca6, "open");

      if(!isDefined(var_baa07ba9079f0a08) || health <= var_baa07ba9079f0a08) {
        var_baa07ba9079f0a08 = health;
        var_6cdfa5b911bc12e9 = var_dc342e0ce4689ca6;
      }
    }

    var_f8af9e74698202a2 = self.var_55e1606d1eb021c5 - var_baa07ba9079f0a08;
    assert(var_f8af9e74698202a2 >= 0);
    metabone::function_dbe4a2c3b0797294(var_6cdfa5b911bc12e9, min(var_f8af9e74698202a2, int(var_cc8d6439ddd2a313)), "open");
    wait 1;
  }
}

function private function_acfbeb209d40be22() {
  if(self.var_83911c99c3fcc262 == 2) {
    return false;
  }

  if(utility::ent_flag("return_home")) {
    return true;
  }

  return false;
}

function private function_6d96c980e89bc817() {
  utility::ent_flag_clear("healing");
  utility::function_32b24db3127bff40("healing", "off");
  self invisiblenotsolid();
}

function function_e59323980bee407() {
  devgui::function_9082edeb5db93280("<dev string:x3b3>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x3cf>", "<dev string:x3dc>", &function_60c629dc008f4275);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x3e9>", "<dev string:x3f6>", &function_e62155d4dc90cd20);
  devgui::function_cd4e263c1f3018ae("<dev string:x403>", "<dev string:x425>", &function_c2bd455103722f63);
  devgui::function_cd4e263c1f3018ae("<dev string:x437>", "<dev string:x45b>", &function_c2bd455103722f63);
  devgui::function_cd4e263c1f3018ae("<dev string:x46d>", "<dev string:x492>", &function_c2bd455103722f63);
  devgui::function_cd4e263c1f3018ae("<dev string:x4a4>", "<dev string:x4c8>", &function_c2bd455103722f63);
  devgui::function_77df7fe7dd273e10();
  thread function_bcf012df94a8f326();
}

function private function_60c629dc008f4275() {
  var_79481b4b9f445f8f = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x4da>");

  if(!isDefined(var_79481b4b9f445f8f)) {
    return;
  }

  var_79481b4b9f445f8f function_786bb6aa1b76c7ee("<dev string:x4eb>", 1);
}

function private function_a426be4866efa385() {
  return getdvarint(@ "hash_9fd387aebcb22387", 0) > 0;
}

function private function_c2bd455103722f63(params) {
  var_f39d8960915f9a15 = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x4da>");

  if(!isDefined(var_f39d8960915f9a15)) {
    return;
  }

  state_index = int(params[0]);

  if(state_index == 0) {
    var_f39d8960915f9a15.var_ab01c4e7e6729879 utility::function_7c10ea82c1e305b8("<dev string:x4f5>", "<dev string:x501>");
  }

  if(state_index == 1) {
    var_f39d8960915f9a15.var_ab01c4e7e6729879 utility::function_7c10ea82c1e305b8("<dev string:x4f5>", "<dev string:x505>");
  }

  if(state_index == 2) {
    var_f39d8960915f9a15.var_ab01c4e7e6729879 utility::function_7c10ea82c1e305b8("<dev string:x4f5>", "<dev string:x510>");
  }

  if(state_index == 3) {
    var_f39d8960915f9a15.var_ab01c4e7e6729879 utility::function_7c10ea82c1e305b8("<dev string:x4f5>", "<dev string:x51c>");
  }
}

function private function_e62155d4dc90cd20() {
  devgui::function_3f8a26ec96988e80("<dev string:x527>", @ "hash_9fd387aebcb22387");
}

function private function_8a306f3421cec4a1(text, pos) {
  if(!isai(self) && !isDefined(pos)) {
    return;
  }

  if(function_a426be4866efa385()) {
    if(!isDefined(pos)) {
      pos = self.origin + (0, 0, 70);
    }

    print3d(pos, "<dev string:x53e>" + text, (1, 0, 0));
  }
}

function private function_bcf012df94a8f326() {
  self endon(#"death");

  while(true) {
    if(!function_a426be4866efa385()) {
      waitframe();
      continue;
    }

    var_f39d8960915f9a15 = self;

    if(isDefined(var_f39d8960915f9a15)) {
      var_aaf3810410e21411 = (1, 0.2, 0.2);
      sphere(var_f39d8960915f9a15.var_ab01c4e7e6729879.origin, 30, var_aaf3810410e21411, 1, 1);
      print3d(var_f39d8960915f9a15.var_ab01c4e7e6729879.origin + (0, 0, -10), "<dev string:x551>", var_aaf3810410e21411, 0.8, 0.5);
    }

    waitframe();
  }
}

function private function_fc0e1deee9cb3d5e() {
  self endon(#"death");

  while(true) {
    if(!function_a426be4866efa385()) {
      waitframe();
      continue;
    }

    if(level.players.size > 0 && isalive(level.players[0])) {
      var_f39d8960915f9a15 = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x4da>");

      if(!isDefined(var_f39d8960915f9a15)) {
        var_f39d8960915f9a15 = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x56d>");
      }

      if(!isDefined(var_f39d8960915f9a15)) {
        var_f39d8960915f9a15 = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x583>");
      }

      closest_tacpoint = findclosesttacpoint(level.players[0].origin);

      if(isDefined(closest_tacpoint)) {
        color = function_dd8bbd755733417a(closest_tacpoint, 0) ? (0, 1, 0) : (1, 0, 0);
        printtoscreen2d(400, 400, "<dev string:x598>" + function_93b6d3e8b4c58539(closest_tacpoint), color);
        printtoscreen2d(400, 450, "<dev string:x5c1>" + function_f1f8a8f5f26409b5(closest_tacpoint), color);

        if(distance(level.players[0].origin, closest_tacpoint.origin) > 200) {
          var_8d5dfdb169217742 = function_9073d5c7012a71b6(level.players[0].origin);
          printtoscreen2d(400, 500, "<dev string:x5f3>" + (var_8d5dfdb169217742 ? "<dev string:x620>" : "<dev string:x63b>"), var_8d5dfdb169217742 ? (0, 1, 0) : (1, 0, 0));
        }
      }

      roomindex = undefined;

      if(isDefined(var_f39d8960915f9a15) && isDefined(var_f39d8960915f9a15.var_17f45fd4407379ae)) {
        roomindex = var_f39d8960915f9a15.var_17f45fd4407379ae;
      }

      if(isDefined(roomindex)) {
        tacpoint = function_4a4a3abdc931f1b7(level.players[0].origin, getdvarfloat(@ "hash_5eb7fc0533e937ba", 500), roomindex, 1);

        if(isDefined(tacpoint)) {
          color = function_dd8bbd755733417a(tacpoint, 0) ? (0, 1, 0) : (1, 0, 0);
          sphere(tacpoint.origin, 20, color);
          print3d(tacpoint.origin, "<dev string:x656>" + function_93b6d3e8b4c58539(tacpoint), color);
        }
      }

      if(var_f39d8960915f9a15 && var_f39d8960915f9a15 tagexists("<dev string:x673>")) {
        var_cefe4aff0e0a1075 = var_f39d8960915f9a15 gettagorigin("<dev string:x673>");
        cylinder(var_cefe4aff0e0a1075 - (0, 0, 200), var_cefe4aff0e0a1075 + (0, 0, 200), 200, (1, 1, 0), 0, 1);
      }
    }

    waitframe();
  }
}

# /