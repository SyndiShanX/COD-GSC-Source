/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\traps\fire_trap.gsc
*********************************************/

#using script_16ea1b94f0f381b3;
#using script_208a12cbcccbfa63;
#using scripts\mp\interaction.gsc;
#using scripts\mp\currency.gsc;
#using scripts\mp\zm\traps\trap_core.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_stun.gsc;
#using scripts\mp\ammomods\napalmburst.gsc;
#using scripts\mp\zm\systems\zm_vo.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\mp\content_manager.gsc;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\status_effects\effect_burn;
#using scripts\common\utility;

#namespace namespace_3f111107c49ee3c;

function pre_init() {
  level.var_541bf6f0b8135f8c = {
    #first_kill: 0
  };
  level thread function_cf365415746d2ab5();

  debug_init();
}

function function_cf365415746d2ab5() {
  utility::flag_wait("scriptables_ready");
  namespace_10a2622e5cab3909::function_63a557f0f22161af("fire_trap_switch", &function_32702fa60a89f4ea, &function_aa1885d7aa656995, &function_93a1878f1901b4f7);
  utility::flag_wait("fire_trap_switch_trap_init_finished");
  var_5f4dd12997d563e9 = utility::getStructArray("fire_trap_switch");
  level zombie_utils::function_dfae6a5bd222c586(&function_dd004f257ca25262);
  level callback::add("on_zombie_ai_killed", &function_89e5d11605a5e3bd);
  content_manager::function_b22ad8ec92b40d3d("fire_trap_switch", &content_manager::function_5d04e50a29a2142c, &function_28425da836592bc3, &function_cf6dda8d2da8b668);

  foreach(var_701627f1f9c48fe in var_5f4dd12997d563e9) {
    var_701627f1f9c48fe.var_8622ed559ae149a4 = var_701627f1f9c48fe.var_8cb293bbcf96b67[0].var_8622ed559ae149a4;
    var_701627f1f9c48fe.var_7aec9808165fa725 = var_701627f1f9c48fe.var_243a1acc47edb76[0].var_7aec9808165fa725;
    var_701627f1f9c48fe.var_7aec9808165fa725.var_32f1e7774266024b = var_701627f1f9c48fe.var_8622ed559ae149a4.var_32f1e7774266024b;
    var_701627f1f9c48fe.var_9b77c26f2d3b39f7 = 0;
    var_701627f1f9c48fe.var_7aec9808165fa725.var_a8bcf71c6d68c659 = [];
    var_1423de136c84cc98 = getnoentvolumearray(var_701627f1f9c48fe.var_243a1acc47edb76[0].target, #targetname);
    var_1ae45eeca9ce77c2 = sortbydistance(var_1423de136c84cc98, var_701627f1f9c48fe.var_8cb293bbcf96b67[0].origin);

    for(i = 0; i < 3; i++) {
      var_1423de136c84cc98[i].parent = var_701627f1f9c48fe.var_7aec9808165fa725;
      var_1423de136c84cc98[i].var_347a287e3c00ee50 = [];
      var_701627f1f9c48fe.var_7aec9808165fa725.var_a8bcf71c6d68c659[i] = var_1423de136c84cc98[i];
    }

    var_701627f1f9c48fe.var_7aec9808165fa725.var_112c06556f2b1aa0 = utility::spawn_model("tag_origin", var_701627f1f9c48fe.var_7aec9808165fa725.origin, var_701627f1f9c48fe.var_7aec9808165fa725.angles);
    var_701627f1f9c48fe.var_7aec9808165fa725.var_75cd1af17cee4971 = [];
    var_701627f1f9c48fe.var_7aec9808165fa725.interact = interaction::function_2558ae94964fd952(var_701627f1f9c48fe.var_7aec9808165fa725, &function_7e01510598efcf4a, undefined, undefined, &function_e4807e2615e9ea5c);
    var_701627f1f9c48fe.var_7aec9808165fa725 thread function_8f18198a1c4e8d35();
  }
}

function function_32702fa60a89f4ea(activator) {
  level endon(#"game_ended");
  self endon(#"deactivate_trap");
  var_32f1e7774266024b = self.var_32f1e7774266024b;

  if(var_32f1e7774266024b.var_9b77c26f2d3b39f7) {
    return;
  }

  var_32f1e7774266024b.var_9b77c26f2d3b39f7 = 1;
  params = spawnStruct();
  params.activator = activator;
  params.var_359a765be5422f83 = self;
  level callback::callback("on_fire_trap_activated", params);
  var_7aec9808165fa725 = self.var_7aec9808165fa725;
  var_7aec9808165fa725 setscriptablepartstate("anim", "intro");
  var_7aec9808165fa725 setscriptablepartstate("sfx", "nozzle_active");
  var_7aec9808165fa725 setscriptablepartstate("VFX", "on");
  function_e2ced34d1f7ededa(activator);
  var_7aec9808165fa725 thread function_a459800a136be55b(var_32f1e7774266024b.script_duration);
}

function function_aa1885d7aa656995(activator) {
  var_32f1e7774266024b = self.var_32f1e7774266024b;
  var_32f1e7774266024b thread function_6f5ce972179bb662();
  params = spawnStruct();
  params.activator = activator;
  params.var_359a765be5422f83 = self;
  level callback::callback("on_fire_trap_deactivated", params);
  thread function_db86fe04b8ae24f7();
  var_1b91b0e87ee50587 = 60;

  if(getdvarint(@ "hash_cfcdb945d0507870", 0) == 1) {
    var_1b91b0e87ee50587 = level.var_d6ac96657b3d40e7;
  }

  thread function_ab773724c547d5d6(var_1b91b0e87ee50587);
}

function function_93a1878f1901b4f7(activator, interact) {
  currency_type = self.var_8622ed559ae149a4.var_32f1e7774266024b.script_currency;
  var_4b5d250d918f028f = self.var_8622ed559ae149a4.var_32f1e7774266024b.script_cost;

  if(!activator currency::attempt_purchase(currency_type, var_4b5d250d918f028f, 1)) {
    return false;
  }

  return !self.var_243a1acc47edb76[0].var_32f1e7774266024b.var_9b77c26f2d3b39f7;
}

function private function_a459800a136be55b(duration) {
  level endon(#"game_ended");
  self endon(#"deactivate_trap");
  duration -= 5;
  wait duration;
  playsoundatpos(self.origin, "evt_trap_flame_warning");
}

function private function_8f18198a1c4e8d35() {
  level endon(#"game_ended");
  utility::flag_wait("power_on");

  if(self getscriptablepartstate(#"model") != #"hidden") {
    self setscriptablepartstate(#"sfx", #"idle");
    self setscriptablepartstate(#"model", #"pilot_on");
  }
}

function function_e2ced34d1f7ededa(activator) {
  foreach(var_b8e83be2f3020130 in self.var_7aec9808165fa725.var_a8bcf71c6d68c659) {
    var_b8e83be2f3020130.owner = activator;
    var_b8e83be2f3020130 thread function_5b301c1fcb1d03b1(self);

    if(getdvarint(@ "hash_70a068aeb52261a6", 0) == 1) {
      var_b8e83be2f3020130 thread function_455cacb8e8fd6b83();
    }
  }
}

function function_db86fe04b8ae24f7() {
  self notify(#"deactivate_trap");
  self.var_7aec9808165fa725 setscriptablepartstate("model", "default");
  self.var_7aec9808165fa725 setscriptablepartstate("anim", "off");
  self.var_7aec9808165fa725 setscriptablepartstate("sfx", "nozzle_off");
  self.var_7aec9808165fa725 setscriptablepartstate("VFX", "cooldown");

  foreach(var_b8e83be2f3020130 in self.var_7aec9808165fa725.var_a8bcf71c6d68c659) {
    var_b8e83be2f3020130 notify(#"deactivate_trap");
    var_b8e83be2f3020130.owner = undefined;

    foreach(player in var_b8e83be2f3020130.var_347a287e3c00ee50) {
      player setscriptablepartstate("burning", "neutral");
      player.var_4c0ff83fa1459a94 = 0;
    }
  }
}

function private function_ab773724c547d5d6(wait_time) {
  self notify(#"hash_57a9024abfef17e3");
  self endon(#"hash_57a9024abfef17e3");
  level endon(#"game_ended");
  wait wait_time;
  self.var_7aec9808165fa725 setscriptablepartstate("sfx", "idle");
  self.var_7aec9808165fa725 setscriptablepartstate("model", "pilot_on");
}

function function_ce412c0d87692b96() {}

function function_5b301c1fcb1d03b1(var_359a765be5422f83) {
  level endon(#"game_ended");
  self endon(#"deactivate_trap");
  self.var_ea914de8e35d26cd = 1;

  while(true) {
    self waittill(#"trigger", entity);

    if(isPlayer(entity) && isalive(entity) && !entity issprintsliding()) {
      if(!entity.var_4c0ff83fa1459a94) {
        var_7afc05f34cb47254 = getdvarfloat(@ "hash_1dd1e620f3ef63ea", 0.05);
        entity.var_4c0ff83fa1459a94 = 1;
        entity setscriptablepartstate("burning", "all_parts");
        self.var_347a287e3c00ee50 = arraycombineunique(self.var_347a287e3c00ee50, [entity]);
        entity thread function_7c612544c00715d8(var_7afc05f34cb47254, self, var_359a765be5422f83);
        entity thread function_f5d83dfc3626b8f7(self, var_359a765be5422f83);
      }

      continue;
    }

    if(isai(entity) && isalive(entity)) {
      if(isDefined(entity.aicategory)) {
        round_difficulty = namespace_9d8e359c3b1041e5::function_57de0ca2e80536a1(self.origin);
        zombie_base_health = namespace_9d8e359c3b1041e5::function_870440d8340968c0("zombie_base", round_difficulty);
        duration = 5;
        var_e075a984c6896e4a = 0.25;
        attacker = var_359a765be5422f83.attack_entity;
        var_9ae14164a0c5484 = zombie_base_health * 0.2;
        entity utility::ent_flag_set("flame_trap_kill");

        if(!entity.var_4c0ff83fa1459a94) {
          entity.var_4c0ff83fa1459a94 = 1;

          switch (entity.aicategory) {
            case #"hash_84fcf5e68d7230b2":
              entity thread function_3973d53b34f00246(self, var_359a765be5422f83);
              break;
            case #"hash_8c089e813083e510":
              var_6600e7795e253c24 = getdvarfloat(@ "hash_629d9e0e31d6f208", 0.03);
              entity thread function_8dac813586f2e3eb(var_359a765be5422f83);
              entity thread function_7c612544c00715d8(var_6600e7795e253c24, self, var_359a765be5422f83);
              entity thread function_f5d83dfc3626b8f7(self, var_359a765be5422f83);
              var_9ae14164a0c5484 = 0;
              break;
            case #"hash_7b0e2f2ed84f34":
              var_6600e7795e253c24 = getdvarfloat(@ "hash_d174fd5e9a8c22c8", 0.02);
              entity thread function_8dac813586f2e3eb(var_359a765be5422f83);
              entity thread function_7c612544c00715d8(var_6600e7795e253c24, self, var_359a765be5422f83);
              entity thread function_f5d83dfc3626b8f7(self, var_359a765be5422f83);
              var_9ae14164a0c5484 = 0;
            case #"hash_4e47eb6c32f5b165":
              var_6600e7795e253c24 = getdvarfloat(@ "hash_cda5ea4b49ed0da9", 0.01);
              entity thread function_8dac813586f2e3eb(var_359a765be5422f83);
              entity thread function_7c612544c00715d8(var_6600e7795e253c24, self, var_359a765be5422f83);
              entity thread function_f5d83dfc3626b8f7(self, var_359a765be5422f83);
              var_9ae14164a0c5484 = 0;
              break;
          }
        }

        entity thread effect_burn::burn(duration, var_9ae14164a0c5484, var_e075a984c6896e4a, attacker, "_fire_trap", undefined, attacker, undefined, 1, undefined, 0, 0);
      }
    }
  }
}

function function_3973d53b34f00246(dmg_trig, var_359a765be5422f83) {
  self endon(#"death");
  waitframe();

  if(!level.var_541bf6f0b8135f8c.first_kill) {
    level.var_541bf6f0b8135f8c.first_kill = 1;
    var_359a765be5422f83.attack_entity.activator thread zm_vo::function_8c1a12974bd11f01(#"hash_766aba30c7778a1a", #"bc_flavor_player_positive");
  }

  function_7bbaf393b8ba7e79(dmg_trig, var_359a765be5422f83);
}

function function_7bbaf393b8ba7e79(dmg_trig, var_359a765be5422f83) {
  if(isalive(self)) {
    if(self.magic_bullet_shield) {
      return;
    }

    if(isDefined(dmg_trig.owner)) {}

    utility::ent_flag_set("flame_trap_kill");
    self kill(undefined, undefined, var_359a765be5422f83.attack_entity);
  }
}

function function_7c612544c00715d8(var_2b3142f4c7f4ed9f, var_91e815a3c3577e51, var_359a765be5422f83) {
  level endon(#"game_ended");
  var_359a765be5422f83 endon(#"deactivate_trap");
  self endon(#"death_or_disconnect");

  while(self istouching(var_91e815a3c3577e51) && isalive(self)) {
    var_4e00ee8d01ee7fa3 = self.maxhealth * var_2b3142f4c7f4ed9f;

    if(isPlayer(self)) {
      if(self issprintsliding()) {
        var_4e00ee8d01ee7fa3 = 0;
      }
    }

    if(isai(self) && var_4e00ee8d01ee7fa3 >= self.health) {
      function_7bbaf393b8ba7e79(var_91e815a3c3577e51, var_359a765be5422f83);
    } else {
      self dodamage(var_4e00ee8d01ee7fa3, self.origin, var_359a765be5422f83.attack_entity, var_359a765be5422f83.attack_entity);
    }

    wait 0.5;
  }
}

function function_f5d83dfc3626b8f7(var_91e815a3c3577e51, var_359a765be5422f83) {
  level endon(#"game_ended");
  var_359a765be5422f83 endon(#"deactivate_trap");
  self endon(#"death");

  while(self istouching(var_91e815a3c3577e51)) {
    waitframe();
  }

  if(arraycontains(var_91e815a3c3577e51.var_347a287e3c00ee50, self)) {
    var_91e815a3c3577e51.var_347a287e3c00ee50 = arrayremove(var_91e815a3c3577e51.var_347a287e3c00ee50, self);
  }

  self.var_4c0ff83fa1459a94 = 0;

  if(isPlayer(self) || isbot(self)) {
    self setscriptablepartstate("burning", "neutral");
    return;
  }

  if(isai(self) && isalive(self) && var_91e815a3c3577e51.var_ea914de8e35d26cd && isstartstr(self.subclass, "zombie_base")) {
    utility::ent_flag_set("flame_trap_kill");
    thread function_3973d53b34f00246(var_91e815a3c3577e51, var_359a765be5422f83);
  }
}

function function_8dac813586f2e3eb(var_359a765be5422f83) {
  if(!isDefined(self.var_82019f7191582221)) {
    self.var_82019f7191582221 = [];
  }

  if(!arraycontains(self.var_82019f7191582221, var_359a765be5422f83)) {
    self.var_82019f7191582221[self.var_82019f7191582221.size] = var_359a765be5422f83;
    zombie_stun::stun_ai(1.5, "stunned_on");
    thread function_53af34bdb2c3bed1(var_359a765be5422f83);
  }
}

function function_53af34bdb2c3bed1(var_359a765be5422f83) {
  level endon(#"game_ended");
  self endon(#"death");
  wait 40;
  self.var_82019f7191582221 = arrayremove(self.var_82019f7191582221, var_359a765be5422f83);
}

function function_bf80fe41d951fc98() {}

function private function_e4807e2615e9ea5c(usable, player) {
  if(!isDefined(player) || !isDefined(usable) || level.var_65cedb384457695e.var_aaff0301aebe08c7) {
    return {
      #string: &"", #type: "HINT_NOICON"};
  }

  var_32f1e7774266024b = usable.var_32f1e7774266024b;
  var_f1a32beb7defea56 = level.var_1bc31921d079dc44[var_32f1e7774266024b.targetname];
  state = var_32f1e7774266024b.var_8cb293bbcf96b67[0].interact.state;

  if(!player currency::function_a1686337d9f29f1f(#"essence", var_32f1e7774266024b.script_cost)) {
    aux_text = &"shared_hintstrings/not_enough_essence";
    var_4815cf7722667dab = 0;
  }

  switch (state) {
    case #"hash_7b6614415d1b2e48":
      aux_text = var_f1a32beb7defea56.var_bd2515d409a23c21;
      var_4815cf7722667dab = 0;
      break;
    case #"hash_4fdec2979b2f4017":
      var_4815cf7722667dab = 1;
      break;
    case #"hash_5ff4908e6e9a0426":
      aux_text = var_f1a32beb7defea56.var_d4e63793cbc4c264;
      var_4815cf7722667dab = 0;
      break;
    case #"hash_b389e7ddef378fd0":
      aux_text = var_f1a32beb7defea56.var_2b5efbe74b39722c;
      var_4815cf7722667dab = 0;
      break;
  }

  if(isDefined(level.var_4d9092a6949e967)) {
    return {
      #interactable: var_4815cf7722667dab, #var_d3e5c3e8160e26e1: 0, #var_776a268784e089af: &"shared_hintstrings/cost_essence", #icon: "ui_icon_zm_ping_trap", #buttoncallout: &"shared_hintstrings/hint_buy", #aux_text: aux_text ?? &"", #description: &"shared_hintstrings/alt_fire_trap_hint", #title: &"shared_hintstrings/trap_title_fire", #params: [0], #string: &"", #type: "HINT_BUTTON"};
  }

  return {
    #interactable: var_4815cf7722667dab, #var_d3e5c3e8160e26e1: 1000, #var_776a268784e089af: &"shared_hintstrings/cost_essence", #icon: "ui_icon_zm_ping_trap", #buttoncallout: &"shared_hintstrings/hint_buy", #aux_text: aux_text ?? &"", #description: &"shared_hintstrings/alt_fire_trap_hint", #title: &"shared_hintstrings/trap_title_fire", #params: [1000], #string: &"", #type: "HINT_BUTTON"};
}

function function_7e01510598efcf4a(player) {
  level endon(#"game_ended");

  if(!utility::flag("power_on") || level.var_65cedb384457695e.var_aaff0301aebe08c7) {
    return;
  }

  var_32f1e7774266024b = self.var_32f1e7774266024b;
  var_8622ed559ae149a4 = var_32f1e7774266024b.var_8622ed559ae149a4;
  var_b0424ed330cd2212 = var_32f1e7774266024b.var_8cb293bbcf96b67[0];
  var_d6a5d825f629ce44 = self.interact;
  var_17888d5c26b21672 = self.var_17888d5c26b21672;
  currency_type = var_32f1e7774266024b.script_currency;
  var_4b5d250d918f028f = var_32f1e7774266024b.script_cost;

  if(!isDefined(var_8622ed559ae149a4) || !isDefined(var_b0424ed330cd2212.interact)) {
    return;
  }

  if(var_32f1e7774266024b.var_9b77c26f2d3b39f7) {
    return;
  }

  if(isDefined(player) && isDefined(currency_type) && isDefined(var_4b5d250d918f028f)) {
    if(!player currency::attempt_purchase(currency_type, var_4b5d250d918f028f, 1)) {
      return;
    }
  }

  var_32f1e7774266024b.var_9b77c26f2d3b39f7 = 1;
  var_b0424ed330cd2212 function_ff7cbcf86a04dffa("activate");
  var_b0424ed330cd2212.interact.var_3604ebf28ebcdb39 = 0;
  self setscriptablepartstate("model", "alt_activated");
  self setscriptablepartstate("anim", "intro");
  self setscriptablepartstate("sfx", "ring_active");
  self setscriptablepartstate("vfx", "ring_of_fire");
  var_17888d5c26b21672 = spawn("trigger_radius", self.origin, 0, 200, 200);
  var_17888d5c26b21672.parent = self;
  var_17888d5c26b21672.script_int = 0;
  var_17888d5c26b21672.attacker = player;
  trigger::makeenterexittrigger(var_17888d5c26b21672, &function_aaa6c84c38b3cdba, &function_365ca85bee0b084d, undefined, "exit_alt_fire_trap");
  utility::callsharedfunc(#"hash_e0a3f4f5c77a87ef", #"add_zone", var_17888d5c26b21672);

  if(getdvarint(@ "hash_70a068aeb52261a6", 0) == 1) {
    var_17888d5c26b21672 thread function_44dac9b155fb06d3();
  }

  var_db385542ef4615a2 = {
    #trap: self, #duration: var_32f1e7774266024b.script_duration
  };
  level callback::callback(#"hash_a692035c56341eea", var_db385542ef4615a2);
  var_32f1e7774266024b.script_duration = var_db385542ef4615a2.duration;
  thread function_a459800a136be55b(var_32f1e7774266024b.script_duration);
  utility::waittill_notify_or_timeout("deactivate_trap", var_32f1e7774266024b.script_duration);

  if(self getscriptablepartstate(#"model") != #"hidden") {
    self setscriptablepartstate("model", "default");
  }

  self setscriptablepartstate("anim", "off");
  self setscriptablepartstate("sfx", "ring_off");
  self setscriptablepartstate("vfx", "off");
  var_32f1e7774266024b.var_243a1acc47edb76[0] notify(#"deactivate_trap");
  var_b0424ed330cd2212 function_ff7cbcf86a04dffa("cooldown");

  foreach(player_in_trigger in self.var_75cd1af17cee4971) {
    player_in_trigger function_365ca85bee0b084d(player_in_trigger, var_17888d5c26b21672);
  }

  utility::callsharedfunc(#"hash_e0a3f4f5c77a87ef", #"remove_zone", var_17888d5c26b21672);
  var_17888d5c26b21672 delete();
  self.var_17888d5c26b21672 = undefined;

  if(var_32f1e7774266024b.var_7aec9808165fa725.var_4f015c6b3b66d58c) {
    return;
  }

  var_1b91b0e87ee50587 = 0;

  if(isDefined(var_32f1e7774266024b.script_timeout)) {
    var_1b91b0e87ee50587 = var_32f1e7774266024b.script_timeout;
  }

  if(getdvarint(@ "hash_cfcdb945d0507870", 0) == 1) {
    var_1b91b0e87ee50587 = level.var_d6ac96657b3d40e7;
  }

  wait var_1b91b0e87ee50587;
  var_32f1e7774266024b.var_9b77c26f2d3b39f7 = 0;
  var_b0424ed330cd2212 function_ff7cbcf86a04dffa("ready");
  var_b0424ed330cd2212.interact.var_3604ebf28ebcdb39 = 1;

  if(self getscriptablepartstate(#"model") != #"hidden") {
    self setscriptablepartstate("sfx", "idle");
    self setscriptablepartstate("model", "pilot_on");
  }

  if(var_32f1e7774266024b.var_cbb554cf9aa5e2c0) {
    var_32f1e7774266024b.script_duration = var_32f1e7774266024b.var_cbb554cf9aa5e2c0;
    var_32f1e7774266024b.var_cbb554cf9aa5e2c0 = undefined;
  }

  if(var_32f1e7774266024b.var_7a83a14be38d73d3) {
    var_32f1e7774266024b.script_timeout = var_32f1e7774266024b.var_7a83a14be38d73d3;
    var_32f1e7774266024b.var_7a83a14be38d73d3 = undefined;
  }
}

function function_ff7cbcf86a04dffa(new_state) {
  var_1707af50dcbc1589 = new_state == "ready" ? "buyable" : new_state;
  self.state = new_state;
  self.var_32f1e7774266024b namespace_10a2622e5cab3909::function_ef7f83b5c18ca699("base", self.state);
  self.interact.state = var_1707af50dcbc1589;
}

function function_6f5ce972179bb662() {
  var_1b91b0e87ee50587 = 0;

  if(isDefined(self.script_timeout)) {
    var_1b91b0e87ee50587 = self.script_timeout;
  }

  if(getdvarint(@ "hash_cfcdb945d0507870", 0) == 1) {
    var_1b91b0e87ee50587 = level.var_d6ac96657b3d40e7;
  }

  wait var_1b91b0e87ee50587;
  self.var_9b77c26f2d3b39f7 = 0;
}

function function_aaa6c84c38b3cdba(ent, trigger) {
  if(!isDefined(trigger) || !isalive(ent) || !isPlayer(ent) && !isai(ent)) {
    return;
  }

  if(isPlayer(ent) && !ent.var_48fc1f163fceea29) {
    ent thread function_1feaf7a0d780fb11();
    trigger.parent.var_75cd1af17cee4971 = arraycombineunique(trigger.parent.var_75cd1af17cee4971, [ent]);
    ent.var_48fc1f163fceea29 = 1;
    level callback::callback(#"hash_4b6e460a881d6da6", {
      #player: ent, #trap: trigger.parent
    });
    pct = getdvarfloat(@ "hash_8379b60642863712", 1);
    var_115206356caeab7f = getdvarfloat(@ "hash_c81e2cdb58db69bb", 0.1);
    ent.var_ca2963c47f0ba72b = {
      #var_115206356caeab7f: var_115206356caeab7f, #pct: pct, #var_33cf61c072127c5: 1
    };
  }
}

function function_365ca85bee0b084d(ent, trigger) {
  self notify(#"hash_64043d71bad293c6");
  self.var_48fc1f163fceea29 = 0;

  if(!isDefined(trigger)) {
    return;
  }

  if(arraycontains(trigger.parent.var_75cd1af17cee4971, self) || !isalive(self)) {
    trigger.parent.var_75cd1af17cee4971 = arrayremove(trigger.parent.var_75cd1af17cee4971, self);
    level callback::callback(#"hash_4b57400860de234e", {
      #player: self, #trap: trigger
    });
  }
}

function function_89e5d11605a5e3bd(params) {
  if(isPlayer(params.eattacker) && params.eattacker.var_48fc1f163fceea29 || params.evictim.var_93dda308b67b1560) {
    inventorytype = params.objweapon.inventorytype;

    if(utility::isbulletdamage(params.smeansofdeath) || inventorytype == "primary") {
      self.var_e797f68de73ece4e = "_fire_trap";
    }

    var_6f88a6bfefadea5e = {};
    var_6f88a6bfefadea5e.player = params.eattacker;
    var_6f88a6bfefadea5e.smeansofdeath = "";
    utility::ent_flag_set("flame_trap_kill");
    callback::callback("on_zombie_ai_killed_by_alt_fire_trap", var_6f88a6bfefadea5e);

    if(!level.var_541bf6f0b8135f8c.first_kill) {
      level.var_541bf6f0b8135f8c.first_kill = 1;
      params.eattacker thread zm_vo::function_8c1a12974bd11f01(#"hash_766aba30c7778a1a", #"bc_flavor_player_positive");
    }
  }
}

function private function_1feaf7a0d780fb11() {
  self notify(#"hash_a68962f4e9db8682");
  self endon(#"hash_a68962f4e9db8682");
  level endon(#"game_ended");
  self endon(#"hash_64043d71bad293c6");
  self endon(#"death");

  while(true) {
    wait 0.5;

    if(utility::callsharedfunc(#"hash_4ec2f0575cdb9a26", #"has_weapon")) {
      utility::callsharedfunc(#"hash_4ec2f0575cdb9a26", #"hash_75515290edb3968f", 15);
    }
  }
}

function function_8b524aa559fdd4ed() {}

function function_dd004f257ca25262(params) {
  attacker = params.eattacker;

  if(!isPlayer(attacker) || !isalive(attacker) || !attacker.var_48fc1f163fceea29 || !(utility::isbulletdamage(params.smeansofdeath) || utility::ismeleedamage(params.smeansofdeath))) {
    return -1;
  }

  if(!attacker.var_ca2963c47f0ba72b.var_33cf61c072127c5) {
    return -1;
  }

  center = self getcentroid();
  success = randomfloat(1) <= attacker.var_ca2963c47f0ba72b.pct;

  if(success) {
    napalmburst::function_2d2890b8aaa96ed4(0, attacker, undefined, nullweapon(), center, "none", undefined, 1, 1, "_fire_trap");
    self.var_93dda308b67b1560 = 1;
    attacker.var_ca2963c47f0ba72b.var_33cf61c072127c5 = 0;
    level thread function_4efb0425adfdd6a9(attacker);
  }

  return -1;
}

function function_4efb0425adfdd6a9(player) {
  player endon(#"disconnect");
  wait player.var_ca2963c47f0ba72b.var_115206356caeab7f;
  player.var_ca2963c47f0ba72b.var_33cf61c072127c5 = 1;
}

function private function_28425da836592bc3(feature) {
  var_1cc07e1c8946e18a = feature;
  var_b04a343afe9c06d1 = var_1cc07e1c8946e18a.var_7aec9808165fa725;
  var_1cc07e1c8946e18a namespace_10a2622e5cab3909::function_962dd996e58ee7d0("base", "no_power");
  var_b04a343afe9c06d1 function_7653c765b6c7b815();
  var_b04a343afe9c06d1 setscriptablepartstate("sfx", "off");
  var_b04a343afe9c06d1 setscriptablepartstate("model", "default");

  foreach(s_switch in var_1cc07e1c8946e18a.var_8cb293bbcf96b67) {
    if(s_switch.interact.state == "cooldown") {
      s_switch.interact notify(#"hash_955a9472d9eab0a1");
    }

    s_switch.interact.state = "no_power";
    s_switch namespace_10a2622e5cab3909::function_ef7f83b5c18ca699("base", s_switch.interact.state);
    s_switch.interact.var_94d1ab5da995e573 = 1;
  }
}

function private function_cf6dda8d2da8b668(feature) {
  var_1cc07e1c8946e18a = feature;
  var_b04a343afe9c06d1 = var_1cc07e1c8946e18a.var_7aec9808165fa725;
  var_1cc07e1c8946e18a namespace_10a2622e5cab3909::function_962dd996e58ee7d0("base", "ready");
  var_b04a343afe9c06d1 function_e203bba36cfb19d0();
  var_b04a343afe9c06d1 setscriptablepartstate("sfx", "idle");
  var_b04a343afe9c06d1 setscriptablepartstate("model", "pilot_on");

  foreach(s_switch in var_1cc07e1c8946e18a.var_8cb293bbcf96b67) {
    s_switch.interact.state = "buyable";
    s_switch.interact.var_94d1ab5da995e573 = 0;
    s_switch.interact.var_3604ebf28ebcdb39 = 1;
    s_switch namespace_10a2622e5cab3909::function_ef7f83b5c18ca699("base", s_switch.interact.state);
  }
}

function __debug() {}

function private debug_init() {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x37>", "<dev string:x49>", &function_7c6627801f820b4e);
  devgui::function_77df7fe7dd273e10();
}

function function_7c6627801f820b4e() {
  setdevdvarifuninitialized(@ "hash_70a068aeb52261a6", 0);
  var_a4f587aaa40a5e66 = getdvarint(@ "hash_70a068aeb52261a6");

  if(getdvarint(@ "hash_70a068aeb52261a6", 0) == 0) {
    var_6edb1f2424780458 = 1;
  } else {
    var_6edb1f2424780458 = 0;
  }

  setDvar(@ "hash_70a068aeb52261a6", var_6edb1f2424780458);
}

function function_455cacb8e8fd6b83() {
  level endon(#"game_ended");
  self endon(#"deactivate_trap");
  var_4d669af7532e39b9 = self.struct;
  dimensions = (var_4d669af7532e39b9.var_2786cd7f4a19a76f[0] + var_4d669af7532e39b9.var_2763db7f49f37e81[0], var_4d669af7532e39b9.var_2786cd7f4a19a76f[1] + var_4d669af7532e39b9.var_2763db7f49f37e81[1], var_4d669af7532e39b9.var_2786cd7f4a19a76f[2] + var_4d669af7532e39b9.var_2763db7f49f37e81[2]);

  while(true) {
    orientedbox(var_4d669af7532e39b9.origin, dimensions, var_4d669af7532e39b9.angles, (1, 0.5, 0), 1, 35);
    wait 1;
  }
}

function function_44dac9b155fb06d3() {
  level endon(#"game_ended");
  self.parent.var_32f1e7774266024b.var_243a1acc47edb76[0] endon(#"deactivate_trap");

  while(true) {
    sphere(self.origin, 200, (1, 0.5, 0), 1, 35);
    wait 1;
  }
}

# /