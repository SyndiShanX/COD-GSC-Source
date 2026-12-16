/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_791efa6e26314cd5.gsc
**********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_vox.gsc;
#using scripts\common\ai\aitypes\zombie_base\zombie_base_dismemberment.gsc;
#using script_df8c162c8d4de02;
#using scripts\asm\asm_bb;
#using scripts\common\callbacks;
#using scripts\common\math;
#using scripts\common\throttle;
#using scripts\common\utility;
#using scripts\common\values;

#namespace zombie_base_audio;

function function_505df9a98fba7e16() {
  if(utility::flag("zombie_base_audio")) {
    return;
  }

  utility::flag_set("zombie_base_audio");
  zombie_vox::function_28083d2f068d5967("spawn", "spawn", "vox_ai_zombie_spawn", 2, 500);
  zombie_vox::function_28083d2f068d5967("ambient_normal", "ambient_normal", "vox_ai_zombie_ambient", 1, 2500);
  zombie_vox::function_28083d2f068d5967("ambient_crawl", "ambient_crawl", "vox_ai_zombie_crawl", 1, 2500);
  zombie_vox::function_28083d2f068d5967("ambient_sprint", "ambient_sprint", "vox_ai_zombie_sprint", 1, 3000);
  zombie_vox::function_28083d2f068d5967("ambient_investigate", "ambient_investigate", "vox_ai_zombie_investigate", 1, 2500);
  zombie_vox::function_28083d2f068d5967("ambient_redzone", "ambient_redzone", "vox_ai_zombie_ambient_redzone", 1, 2500);
  zombie_vox::function_28083d2f068d5967("ambient_lowgrav", "ambient_lowgrav", "vox_ai_zombie_ambient_lowgrav", 1, 2500);
  zombie_vox::function_28083d2f068d5967("anim_redzone", "anim_redzone", "vox_ai_zombie_idle_to_aware", 1, 2500);
  zombie_vox::function_28083d2f068d5967("zombie_pain_start", "pain", "vox_ai_zombie_pain", 2, 200);
  zombie_vox::function_28083d2f068d5967("pain_electric_vox", "pain_electric", "vox_ai_zombie_pain_electric", 3, 1500);
  zombie_vox::function_28083d2f068d5967("melee_vox", "attack", "vox_ai_zombie_attack", 2, 300);
  zombie_vox::function_28083d2f068d5967("toss_vox", "throw", "vox_ai_zombie_attack", 2, 300);
  zombie_vox::function_28083d2f068d5967("behind_vox", "behind", "vox_ai_zombie_behind", 3, 2600);
  zombie_vox::function_28083d2f068d5967("zombie_transform", "transform", "vox_ai_zombie_transform", 3, 1500);
  zombie_vox::function_3e1f4a0d10aabdeb("zombie_base_abom_crawler", "ambient_normal", "ambient_normal", "vox_ai_abom_crawl_ambient", 1, 1500);
  zombie_vox::function_3e1f4a0d10aabdeb("zombie_base_abom_crawler", "ambient_crawl", "ambient_normal", "vox_ai_abom_crawl_ambient", 1, 1500);
  zombie_vox::function_3e1f4a0d10aabdeb("zombie_base_abom_crawler", "ambient_sprint", "ambient_normal", "vox_ai_abom_crawl_ambient", 1, 1500);
  zombie_vox::function_3e1f4a0d10aabdeb("zombie_base_abom_crawler", "ambient_investigate", "ambient_normal", "vox_ai_abom_crawl_ambient", 1, 1500);
  zombie_vox::function_3e1f4a0d10aabdeb("zombie_base_abom_crawler", "ambient_redzone", "ambient_normal", "vox_ai_abom_crawl_ambient", 1, 1500);
  level callback::add(#"player_connect", &function_e5163a9e84ebf8dd, self.basearchetype);
  level callback::add(#"player_spawned", &function_e430de4ec76f3d35, self.basearchetype);
  level.var_1489e624e989670 = throttle::throttle_initialize("zombie_behind_vo_throttle", 1, undefined, 5);

  foreach(player in level.players) {
    player thread function_e5163a9e84ebf8dd(undefined, self.basearchetype);
  }

  level thread function_b148545d1d1e411();
  callback::get_template(self.animsetname) callback::add("killed_body_cloned", &function_7920cd06bcb55c15);
  callback::get_template(self.animsetname) callback::add("shocked", &function_51175f48624a6788);
  callback::get_template(self.animsetname) callback::add("on_zombie_ai_damaged", &function_2be843e3414ac34d);
  thread function_5b9514e060bb4725();
}

function function_7d3f19c8327a48d0() {
  thread play_zombie_ambient_repeating();
  zombie_vox::function_7d3ef48380693515(&function_8dbbaafd4479600f);
  utility::delaycall(1, &setentitysoundcontext, "gender", "zombie");
}

function function_5b9514e060bb4725() {
  level endon(#"game_ended");
  waittillframeend();
  thread audio_utility::snd_transient_load("zm_ai_zombie_base");
}

function private function_8dbbaafd4479600f(event, zombie, scriptable_state, alias, priority, var_9a3bc44f9b1e1618) {
  if(!zombie val::get("allow_vo")) {
    return;
  }

  switch (event) {
    case #"hash_17116e75dd0568d1":
    case #"hash_b694a70b9092bed1":
      zombie zombie_vox::function_bb5be6a2c88bc5f4(utility::function_4b74c15943231980(1.5), 1);
      break;
    default:
      break;
  }

  zombie_vox::function_e7828eef0e4316d6(zombie, scriptable_state, alias, priority, var_9a3bc44f9b1e1618);
}

function private function_7920cd06bcb55c15(params) {
  if(!isDefined(params.body)) {
    return;
  }

  if(self.var_b387b5c15ccd406) {
    return;
  }

  if(isDefined(self)) {
    if(self isscriptable()) {
      utility::function_7c10ea82c1e305b8("sound_vo", "off");
    }

    if(!val::get("allow_vo")) {
      return;
    }

    var_41fd1f667b65256d = zombie_vox::function_60b4e7f5dcc09735();

    if(function_9ab89894f4bcc56c(var_41fd1f667b65256d)) {
      self stopsoundchannel(var_41fd1f667b65256d);
    }
  }

  var_6c792fb6dfa2db61 = "death";

  if(isDefined(self.var_f7d02d1022565946)) {
    var_6c792fb6dfa2db61 = self.var_f7d02d1022565946;
  }

  if(isDefined(self) && self.subclass == "zombie_base_abom_crawler") {
    level thread function_8dbbaafd4479600f("abom_crawl_death", params.body, "abom_crawl_death", "vox_ai_abom_crawl_death", 4);
    return;
  }

  if(!params.var_b387b5c15ccd406) {
    level thread function_8dbbaafd4479600f(var_6c792fb6dfa2db61, params.body, var_6c792fb6dfa2db61, "vox_ai_zombie_death", 4);
  }
}

function private function_2be843e3414ac34d(params) {
  if(!val::get("allow_vo")) {
    return;
  }

  if(gettime() < self.var_c192ef94a97cd79e) {
    return;
  }

  self.var_c192ef94a97cd79e = gettime() + 1000;
  zombie_vox::function_5ac4bed4a907abf5("zombie_pain_start");
}

function private function_51175f48624a6788(params) {
  zombie_vox::function_5ac4bed4a907abf5("pain_electric_vox");
}

function play_zombie_ambient_repeating() {
  var_fd16a9c5c5ac1ab1 = 3;
  self endon(#"death");
  utility::flag_wait("scriptables_ready");
  waitframe();

  if(!isDefined(level.var_15379cdf516d01bd)) {
    level.var_15379cdf516d01bd = throttle::throttle_initialize("play_zombie_ambient_repeating", 20);
  }

  wait randomfloatrange(0.2, 0.85);
  zombie_vox::function_5ac4bed4a907abf5("spawn");
  waitframe();
  utility::function_adae3a467e19ce3("playing_vo");
  var_44bb78e47c206b2b = 0;

  while(true) {
    throttle::throttle_wait_in_queue(level.var_15379cdf516d01bd, self);

    if(self.subclass == "zombie_base_abom_crawler") {
      if(self.movemode == "stop") {
        wait 1;
        continue;
      }
    }

    if(!val::get("play_ambient_vo")) {
      wait 1;
      continue;
    }

    if(isDefined(level.var_7538460147be1e93)) {
      level.var_7538460147be1e93++;

      if(level.var_7538460147be1e93 < var_fd16a9c5c5ac1ab1) {
        var_44bb78e47c206b2b = 1;
        var_71ab6a9a43dcf7e6 = function_104f04b2baceb06f();
        zombie_vox::function_5ac4bed4a907abf5(var_71ab6a9a43dcf7e6);
        waitframe();
        utility::function_adae3a467e19ce3("playing_vo");
      }
    }

    if(var_44bb78e47c206b2b) {
      var_44bb78e47c206b2b = 0;
      wait randomfloatrange(0.3, 1);
      continue;
    }

    wait 0.1;
  }
}

function private function_104f04b2baceb06f() {
  if(self._blackboard.var_ea5eb773cb969ee1) {
    return "ambient_redzone";
  }

  if(utility::ent_flag("in_low_grav")) {
    return "ambient_lowgrav";
  }

  if(isDefined(self.enemy)) {
    if(namespace_b76ff2659823e89d::is_crawling()) {
      return "ambient_crawl";
    } else if(asm_bb::bb_movetyperequested("run") || asm_bb::bb_movetyperequested("sprint") || asm_bb::bb_movetyperequested("super_sprint")) {
      return "ambient_sprint";
    } else if(asm_bb::bb_movetyperequested("wander_agitated")) {
      return "ambient_redzone";
    } else if(asm_bb::bb_movetyperequested("investigate")) {
      return "ambient_investigate";
    }
  } else if(asm_bb::bb_movetyperequested("wander_agitated")) {
    return "ambient_redzone";
  } else if(asm_bb::bb_movetyperequested("investigate")) {
    return "ambient_investigate";
  }

  return "ambient_normal";
}

function private function_b148545d1d1e411() {
  level endon(#"game_ended");
  level.var_7538460147be1e93 = 0;

  while(true) {
    level.var_7538460147be1e93 = 0;
    wait 0.1;
  }
}

function private function_e5163a9e84ebf8dd(params, archetype) {
  if(!isbot(self)) {
    thread function_57e9892c9249c859(archetype);
  }
}

function private function_e430de4ec76f3d35(params, archetype) {
  if(!isbot(self)) {
    thread function_57e9892c9249c859(archetype);
  }
}

function private function_57e9892c9249c859(archetype) {
  self notify(#"hash_116d1404d861a91b");
  self endon(#"hash_116d1404d861a91b");
  level endon(#"game_ended");
  self endon(#"disconnect");
  self endon(#"death");

  while(true) {
    wait 0.5;
    throttle::throttle_wait_in_queue(level.var_1489e624e989670, self);
    var_6756cbca40e7210a = 250;
    ai_array = getaiarrayinradius(self.origin, var_6756cbca40e7210a);

    if(isDefined(ai_array)) {
      foreach(ai in ai_array) {
        if(!(isDefined(ai) && isDefined(ai.basearchetype)) || ai.basearchetype != archetype) {
          continue;
        }

        if(ai.var_647e0dd4847547fb) {
          continue;
        }

        if(ai.enemy != self || !isPlayer(ai.enemy)) {
          continue;
        }

        var_e2aad1c3ea9c1c0b = function_fd19cdf98bd90a07(ai);

        if(isDefined(var_e2aad1c3ea9c1c0b)) {
          ai zombie_vox::function_5ac4bed4a907abf5(var_e2aad1c3ea9c1c0b);

          if(var_e2aad1c3ea9c1c0b == "behind_vox") {
            ai thread function_d1e393c94b59db2d(5);
          } else {
            ai thread function_d1e393c94b59db2d(2.5);
          }

          wait 0.3;
        }
      }
    }
  }
}

function private function_fd19cdf98bd90a07(zombie) {
  var_add4d5eb56b95a1a = 150;

  if(zombie asm_bb::bb_movetyperequested("walk")) {
    var_add4d5eb56b95a1a = 175;
  } else if(zombie asm_bb::bb_movetyperequested("run")) {
    var_add4d5eb56b95a1a = 200;
  } else if(zombie asm_bb::bb_movetyperequested("sprint")) {
    var_add4d5eb56b95a1a = 225;
  } else if(zombie asm_bb::bb_movetyperequested("super_sprint")) {
    var_add4d5eb56b95a1a = 250;
  }

  var_2925bbbf7daa6903 = distance2dsquared(self.origin, zombie.origin);
  var_f93ee538c1b1b99a = abs(self.origin[2] - zombie.origin[2]) < 140;
  var_f440efae06e66ad4 = var_2925bbbf7daa6903 < var_add4d5eb56b95a1a * var_add4d5eb56b95a1a;
  var_44f46061722243d = var_2925bbbf7daa6903 < 30625;
  var_9d5f8c7585a3645c = var_2925bbbf7daa6903 > 10000;
  assert(isPlayer(zombie.enemy));

  if(var_f440efae06e66ad4 && var_f93ee538c1b1b99a && !math::within_fov_2d(zombie.enemy.origin, zombie.enemy.angles, zombie.origin, cos(95))) {
    return "behind_vox";
  }

  if(var_44f46061722243d && !var_9d5f8c7585a3645c) {
    return "melee_vox";
  }
}

function private function_d1e393c94b59db2d(waittime) {
  self endon(#"death");
  self.var_647e0dd4847547fb = 1;
  wait waittime;
  self.var_647e0dd4847547fb = 0;
}