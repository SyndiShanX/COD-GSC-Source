/*****************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\zombie_viper_mini\zombie_viper_mini.gsc
*****************************************************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_init.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_projectile_attack.gsc;
#using script_16ea1b94f0f381b3;
#using scripts\common\ai\aitypes\shared\zombie\zombie_knockdown.gsc;
#using scripts\common\ai\aitypes\zombie_viper_mini\zombie_viper_mini_audio.gsc;
#using scripts\common\ai\aitypes\zombie_viper_mini\zombie_viper_mini_shield.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using script_9add55567111158;
#using scripts\asm\asm;
#using scripts\common\ai;
#using scripts\common\callbacks;
#using scripts\common\metabone;
#using scripts\common\shellshock_utility;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;

#namespace zombie_viper_mini;

function precache(classname, aitypescriptbundle) {
  settings = zombie_utils::function_a225e7aa4a243fb2(aitypescriptbundle);
  namespace_9de97735f5f4d7e7::precache(aitypescriptbundle);
  namespace_55d38ee0bc42059f::precache(aitypescriptbundle);
  var_22e5e17527a4b653 = getscriptbundle("zombieaisettings:" + aitypescriptbundle.zombieaisetting);

  if(isDefined(var_22e5e17527a4b653.var_797c1121c94f9afb)) {
    utility::add_fx("zombie_viper_mini_damage_impact_shield", var_22e5e17527a4b653.var_797c1121c94f9afb);
  }
}

function private function_b80edc60f9e6ee6f(params) {
  callback::get_template(self.animsetname) callback::add("killed_body_cloned", &function_7967b606bd03ebf0);
  callback::get_template(self.animsetname) callback::add("on_zombie_ai_damaged", &function_41e3bd7068227e98);
  callback::get_template(self.animsetname) callback::add("on_turned", &function_fd7643c56d126ffd);
  callback::get_template(self.animsetname) callback::add("on_brainrot_end", &function_16751232a9e10970);
  callback::get_template(self.animsetname) callback::add("shocked", &function_ce4fe5b7b95b73f6);
  callback::get_template(self.animsetname) callback::add("shocked_end", &function_f8cbef2738adcd18);
  callback::get_template(self.animsetname) callback::add("poisoned", &function_91e753b101229a2);
  callback::get_template(self.animsetname) callback::add("poisoned_end", &function_8c2a60ae74d8ce34);
  callback::get_template(self.animsetname) callback::add("wraith_burned", &function_9a92f215ba32b261);
  callback::get_template(self.animsetname) callback::add("wraith_burned_end", &function_c9afe0de75edf987);
  callback::get_template(self.animsetname) callback::add("burned", &function_2080c9a8a657bc17);
  callback::get_template(self.animsetname) callback::add("burned_end", &function_ef6cb4c9a207699d);
  callback::get_template(self.animsetname) callback::add("napalm_burned", &function_2b8879e19ccaeef3);
  callback::get_template(self.animsetname) callback::add("napalm_burned_thermite", &function_aa4be0297708a8fa);
  callback::get_template(self.animsetname) callback::add("napalm_burned_end", &function_8b959aabb4069e99);
  namespace_9de97735f5f4d7e7::function_dac9152f7581d586();
  namespace_5bb62e04d5b4ab12::function_dac9152f7581d586();
}

function function_bc5712cc209b5631(taskid) {
  assert(isDefined(self.zombieaisetting));
  callback::add("on_first_ai_init", &function_b80edc60f9e6ee6f);
  callback::add("on_move_speed_changed", &on_move_speed_changed);
  zombie_init::function_5d23979c4c7c9a52(self.zombieaisetting);
  namespace_9de97735f5f4d7e7::init();
  namespace_5bb62e04d5b4ab12::init();
  self.var_cdf48282bb6d1237 = 75;
  self.allowstrafe = 0;
  self function_786bb6aa1b76c7ee("float_move_skip_intro_anim", 1);
  thread function_a071100741971776();
  thread function_204a0fc5e2dd9c00();
  self._blackboard.var_3b99c1a3e6725c32 = 1.05;
  return anim.success;
}

function private function_a071100741971776() {
  self endon(#"death");
  waitframe();

  if(!self.var_92ac8cd80988b8be && utility::callsharedfunc(#"ai", #"hash_eeabeb442ca0054", "spawn_portal")) {
    thread namespace_9d8e359c3b1041e5::animscripted_sharedfunc("spawn_portal", "spawn_portal", undefined, undefined, "spawn_animating");
  }

  utility::flag_wait("scriptables_ready");
  waitframe();

  if(self.var_72a847bc385703e0) {
    return;
  }

  thread spawn_reveal();
  thread function_ded0c4bedb01f639();
}

function private spawn_reveal() {
  self endon(#"death");
  utility::function_32b24db3127bff40("base", "base_on");

  if(!self.var_92ac8cd80988b8be) {
    self clearpath();
    self setbtgoalstationary(0);
    self function_786bb6aa1b76c7ee("in_spawn_reveal", 1);

    if(!self.var_1c0e0c6ae48aa459) {
      utility::function_32b24db3127bff40("spawn_reveal", "spawn_reveal");
    } else {
      utility::function_32b24db3127bff40("spawn_reveal", "spawn_reveal_audio_only");
    }

    if(utility::ent_flag("stealth_enabled")) {
      self.stealth_enabled = 0;
    }

    wait 1.2;
    self function_f2df0257c63f229("in_spawn_reveal");
    utility::function_32b24db3127bff40("spawn_reveal", "off");
  }

  if(utility::ent_flag("stealth_enabled")) {
    self.stealth_enabled = 1;
  }
}

function private function_7967b606bd03ebf0(params) {
  body = zombie_utils::function_4e99fb1239980783(params);

  if(isDefined(body)) {
    body utility::function_32b24db3127bff40("base", "base_off");

    if(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.disableragdoll) {
      body utility::function_32b24db3127bff40("death_reveal", "death_reveal_explo");
      wait 0.1;

      if(isDefined(body)) {
        body delete();
      }

      return;
    }

    body utility::function_32b24db3127bff40("death_reveal", "death_reveal");
  }
}

function private function_ded0c4bedb01f639() {
  self endon(#"death");
  var_4f20aa04b16db83e = "run";
  zombie_utils::function_a8ce00e0448cb6f0("run", "aitype_default", 0);

  while(true) {
    var_7d83f520111c08a5 = isDefined(self._blackboard) && self._blackboard.zombieattractoristarget;
    var_82c44be158826209 = 0;
    var_ac93ac9cf12a7928 = "run";

    if(!var_7d83f520111c08a5 && isalive(self.enemy)) {
      var_3ed8ec071289b253 = self seerecently(self.enemy, 1);
      var_4b2ce735265d99f8 = self.enemy.origin - self.origin;
      dist_sqr = lengthsquared(var_4b2ce735265d99f8);
      var_82c44be158826209 = var_3ed8ec071289b253 && dist_sqr < 2560000;

      if(var_82c44be158826209) {
        if(self.var_a4d7ad445f64c817) {
          var_aae9e7f102accf7b = self pathdisttogoal(1);

          if(var_aae9e7f102accf7b < 100) {
            var_82c44be158826209 = 0;
          }
        }

        if(var_82c44be158826209 && isDefined(self.smartfacingpos)) {
          var_f47fe178ccb1c333 = self.smartfacingpos - self.origin;

          if(vectordot(var_f47fe178ccb1c333, var_4b2ce735265d99f8) <= 0) {
            var_82c44be158826209 = 0;
          }
        }
      }

      if(dist_sqr > 490000) {
        var_ac93ac9cf12a7928 = "sprint";
      }
    }

    self.allowstrafe = var_82c44be158826209;

    if(var_4f20aa04b16db83e != var_ac93ac9cf12a7928) {
      var_4f20aa04b16db83e = var_ac93ac9cf12a7928;
      zombie_utils::function_a8ce00e0448cb6f0(var_ac93ac9cf12a7928, "aitype_default", 0);
    }

    waitframe();
  }
}

function private on_move_speed_changed(params) {
  if(asm::asm_currentstatehasflag(self.asmname, "move")) {
    asm::asm_fireevent_internal(self.asmname, "loop_reroll_anim");
  }
}

function private function_41e3bd7068227e98(params) {
  if(params.metabonename == "chest_reactor") {
    utility::function_32b24db3127bff40("reactor_impact", "reactor_impact");
  }
}

function private function_204a0fc5e2dd9c00() {
  self endon(#"death");
  self endon(#"hash_7bf615e78ac77059");
  self function_786bb6aa1b76c7ee("self_destruct_health_threshold", self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_504bea73f92e7263);
  self waittill(#"self_destruct_approach");
  self.var_a8abaf1c82812365 = 1;
  self setscriptablepartstate("self_destruct", "start");
  self setscriptablepartstate("base", "self_destruct");

  if(!self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_b17258776a94529f) {
    namespace_415d265e98b0fd91::function_8e775b09910aa56c(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_504bea73f92e7263);
  }

  metabone::set_metabone_state("chest_reactor", "exposed");
  metabone::function_169ab69956ed127("chest_reactor", 1);
  zombie_utils::function_a8ce00e0448cb6f0("sprint", "self_destruct", 30);
  thread zombie_knockdown::function_a0c03faf3694150c();
  namespace_5bb62e04d5b4ab12::function_726ea9c78a3aeb64();
  utility::waittill_any_timeout(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.selfdestructtimeout, "self_destruct");
  self function_70576dbab4f88e19(#"hash_c8d360d1e1c9a480", 1);
  self setscriptablepartstate("self_destruct", "rise");
  asm::function_7256f5ba459c840b("self_destruct_in");
  msg = utility::waittill_any_timeout(5, "self_destruct_explode");

  if(msg != "timeout") {
    self setscriptablepartstate("self_destruct", "explode");
    self_destruct_explode();
    wait 0.2;
  }

  if(isalive(self)) {
    self.nocorpse = 1;

    if(self.magic_bullet_shield) {
      ai::stop_magic_bullet_shield();
    }

    if(val::get("damageshield")) {
      val::nuke("damageshield");
    }

    self kill();
  }
}

function private self_destruct_explode(damage_point) {
  damage_radius = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.selfdestructdamageradius;
  rumble_radius = max(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.selfdestructrumbleradius, damage_radius);
  var_73ab0f5e7a91fe45 = max(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_27fca7ff87fe5434, damage_radius);
  player_damage = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.selfdestructplayerdamage * (self.var_fe048a2106d8ef00[#"self_destruct"] ?? 1);
  damage_point = self.origin;
  self.var_cab75db7e9e5b64c = undefined;
  players = namespace_9d8e359c3b1041e5::getplayersinradiussharedfunc(damage_point, rumble_radius);

  if(players.size > 0) {
    foreach(player in players) {
      var_1f1605854588df22 = damage_point - player.origin;
      var_27419f7ebc5d2950 = lengthsquared(var_1f1605854588df22);
      var_c14efa20e5f66fa4 = var_27419f7ebc5d2950 <= squared(damage_radius);
      var_8eba82ead0f19157 = 0;

      if(var_c14efa20e5f66fa4) {
        var_29d80535d06f807a = player utility::function_f02ebab438642e16("prone");
        contents = trace::create_contents(0, 1, 1, 1, 0, 1, 1);
        var_8eba82ead0f19157 = trace::ray_trace_passed(damage_point, var_29d80535d06f807a, undefined, contents);

        if(var_8eba82ead0f19157) {
          player utility::knockback_flat(player.origin - damage_point, 400);
          player earthquakeforplayer(0.8, 0.8, damage_point, damage_radius);
          player playRumbleOnEntity("heavy_1s");
          player thread shellshock_utility::bloodmeleeeffect();
          player shellshock_utility::_shellshock(%"shock_zombie_viper_mini", #"explosion", 2);
          player dodamage(player_damage, damage_point, self, self, "MOD_EXPLOSIVE", "<explicitweaponnone>", undefined, undefined, 65536);
        }
      }

      if(!var_8eba82ead0f19157) {
        player playRumbleOnEntity("light_1s");
        player earthquakeforplayer(0.4, 0.8, damage_point, rumble_radius);
      }
    }
  }

  var_a9230a9277528281 = getaiarrayinradius(damage_point, var_73ab0f5e7a91fe45);

  foreach(ai in var_a9230a9277528281) {
    if(isalive(ai) && ai != self && ai.subclass != "zombie_viper_mini_hvt_wwq" && ai.subclass != "zombie_viper_hvt_wwq_for") {
      if((!isDefined(ai.aicategory) || ai.aicategory == "normal") && !ai zombie_knockdown::function_19d6107cb6bdff5c()) {
        ai zombie_knockdown::function_6fc167d4a3590991(damage_point);
      }

      var_27419f7ebc5d2950 = distancesquared(damage_point, ai.origin);
      var_c14efa20e5f66fa4 = var_27419f7ebc5d2950 <= squared(damage_radius);
      var_3ec54bf9c46a16ed = ai.maxhealth * 0.1;

      if(var_c14efa20e5f66fa4) {
        if(ai.aicategory == "elite" || ai.aicategory == "hvt") {
          ai_damage = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_3066be23909978f2 * ai.maxhealth;
        } else if(ai.aicategory == "special") {
          ai_damage = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_6477332c3d506a52 * ai.maxhealth;
        } else {
          ai_damage = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_166c9c31a990125a * ai.maxhealth;
        }

        ai.var_c513c9032dfc2f0d = self.subclass;
        ai.var_cda6c8bc587acedf = self.var_57700436ec65d38c;
        ai dodamage(ai_damage, damage_point, self, self, "MOD_EXPLOSIVE", "<explicitweaponnone>");

        if(isalive(ai)) {
          ai.var_c513c9032dfc2f0d = undefined;
          ai.var_cda6c8bc587acedf = undefined;
        }
      }
    }
  }

  var_6f88a6bfefadea5e = {
    #damage_point: damage_point, #attacker: self
  };
  level callback::callback(#"hash_ed1524659474f73", var_6f88a6bfefadea5e);
}

function function_d0504f954ce9beeb() {
  if(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_504bea73f92e7263 > 0) {
    self.health = int(min(self.health, self.maxhealth * self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_504bea73f92e7263));
  }
}

function function_2c378b4eb20426ff() {
  namespace_415d265e98b0fd91::function_8e775b09910aa56c(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_504bea73f92e7263);
  utility::function_32b24db3127bff40("chest_reactor_armor", "destroyed");
  metabone::set_metabone_state("chest_reactor_armor", "destroyed");
  metabone::function_169ab69956ed127("chest_reactor_armor", 0);
  metabone::set_metabone_state("chest_reactor", "exposed");
  metabone::function_169ab69956ed127("chest_reactor", 1);
}

function private function_fd7643c56d126ffd(var_75e7c1be4fd022be) {
  utility::function_32b24db3127bff40("brainrot", "brainrot_on");
}

function private function_16751232a9e10970(params) {
  utility::function_7c10ea82c1e305b8("brainrot", "brainrot_off");
}

function private function_ce4fe5b7b95b73f6(var_e413418973ad5ea2) {
  utility::function_32b24db3127bff40("shocked", "shocked_on");
}

function private function_f8cbef2738adcd18(var_e413418973ad5ea2) {
  utility::function_7c10ea82c1e305b8("shocked", "shocked_off");
}

function private function_91e753b101229a2(var_33fdfc6a4e62e0b3) {
  utility::function_32b24db3127bff40("poisoned", "poisoned_on");
}

function private function_8c2a60ae74d8ce34(var_33fdfc6a4e62e0b3) {
  utility::ent_flag_clear("poisoned");
  utility::function_7c10ea82c1e305b8("poisoned", "poisoned_off");
}

function private function_9a92f215ba32b261(var_33fdfc6a4e62e0b3) {
  utility::function_32b24db3127bff40("wraith_burned", "wraith_burned_on");
}

function private function_c9afe0de75edf987(var_33fdfc6a4e62e0b3) {
  utility::ent_flag_clear("wraith_burned");
  utility::function_7c10ea82c1e305b8("wraith_burned", "wraith_burned_off");
}

function private function_2080c9a8a657bc17(var_33fdfc6a4e62e0b3) {
  var_7dddc60e0205506b = var_33fdfc6a4e62e0b3.var_7dddc60e0205506b ?? "";
  utility::function_32b24db3127bff40("burned" + var_7dddc60e0205506b, "burned_on");
}

function private function_ef6cb4c9a207699d(var_33fdfc6a4e62e0b3) {
  var_7dddc60e0205506b = var_33fdfc6a4e62e0b3.var_7dddc60e0205506b ?? "";
  utility::function_7c10ea82c1e305b8("burned" + var_7dddc60e0205506b, "burned_off");
}

function private function_2b8879e19ccaeef3(var_33fdfc6a4e62e0b3) {
  utility::function_32b24db3127bff40("napalm_burned", "napalm_burned_on");
}

function private function_aa4be0297708a8fa(var_33fdfc6a4e62e0b3) {
  utility::function_32b24db3127bff40("napalm_burned", "napalm_burned_on_thermite");
}

function private function_8b959aabb4069e99(var_33fdfc6a4e62e0b3) {
  utility::function_7c10ea82c1e305b8("napalm_burned", "napalm_burned_off");
}