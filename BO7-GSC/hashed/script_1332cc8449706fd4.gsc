/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1332cc8449706fd4.gsc
**********************************************/

#using scripts\mp\zm\systems\zm_save.gsc;
#using script_49e4a4c208f44b76;
#using scripts\mp\zm\systems\zm_round_reward_bundle.gsc;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using script_7c5632db7555b4f5;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\scene;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\bots\bots;
#using scripts\mp\loot\common_item;

#namespace namespace_c8cd07bc5a017259;

function private autoexec __init__system__() {
  system::register(#"hash_7b8fad9d92cc4d4c", undefined, undefined, &init);
}

function init() {
  if(!getdvarint(@ "hash_dfe5227c40e9c4e0", 0)) {
    return;
  }

  if(game_utility::function_21211f3255f8ea58()) {
    return;
  }

  level utility::flag_wait_all("zm_sat_firefly_script_two_sister_ee_cs_completed", "zm_quest_initialized", "scriptables_ready", "ts_ee_tv_spawned");
  level._effect["ts_ee_scene_spawn"] = loadfxasset("vfx_sat_zm_two_sisters_spawn");
  level._effect["ts_ee_reward_spawn"] = loadfxasset("vfx_t10_levels_zm_opal_ritual_bowl_transition");
  zm_quest::register_quest_step(#"hash_716fd2fd2970f520", #"hash_c274ed6b4b9de228", &function_8320f7edb73a569, &function_44565824795ed12);
  zm_quest::register_quest_step(#"hash_716fd2fd2970f520", #"hash_ccfe066b521dbcb8", &function_f71fe67ecdff5371, &function_d587fa822425b3b6);
  zm_quest::register_quest_step(#"hash_716fd2fd2970f520", #"hash_336769656fcd940c", &function_d4e47ba39d8eb2cf, &function_2f7c0219fa8e1cfe);
  zm_quest::register_quest_step(#"hash_716fd2fd2970f520", #"hash_d4b2516b5634fe5b", &function_ea20bb7ec506821e, &function_e6a7058231a7d839);
  zm_quest::register_quest_step(#"hash_716fd2fd2970f520", #"hash_3e77926576bf7064", &function_ff3c16a3bc292cbb, &function_4747719db322caa);
  zm_quest::register_quest_step(#"hash_716fd2fd2970f520", #"hash_4798d797af39df3e", &function_319d2ddc7147c561, &function_1d1b62f7d59750b0);
  var_3f7ff9993c92ef7 = utility::getStruct("ts_ee_tv_loc", "script_noteworthy");
  var_4240bf4125bcb8cc = utility::getStruct(var_3f7ff9993c92ef7.target, "targetname");
  level.var_eafc3735139d91e1.my_interact = zm_quest::function_91f9590e98d57ff6(var_4240bf4125bcb8cc.origin, &function_4559499b23535fa8, &function_5081fc7f6585ffa8);
  level.var_eafc3735139d91e1.my_interact.var_9fdd2673a48332d0 = level.var_eafc3735139d91e1;

  if(!isDefined(level.var_6ec10f74b02b432b)) {
    level.var_6ec10f74b02b432b = [];
  }

  if(!isDefined(level.var_a76e0b4678c282e6)) {
    level.var_a76e0b4678c282e6 = [];
  }

  level utility::flag_wait("begin_round_logic");
  level zm_save::function_1f44a48caae2acbf();
  level thread zm_quest::start_quest(#"hash_716fd2fd2970f520");
  level.var_3756ac23f385af87 = getnoentvolumearray("check_players_in_tv_room", "script_noteworthy")[0];
  level callback::add("on_round_start", &on_round_start);
  level callback::add(#"player_connect", &on_player_connect);
  var_5a7440038d2f4183 = utility::getStruct("ts_ee_chalk_draw_loc", "script_noteworthy");
  spawnscriptable("zm_sat_firefly_two_sister_ee_chalk_drawing", var_5a7440038d2f4183.origin, var_5a7440038d2f4183.angles);
  level.var_8579e313c0fd5de = ["noise_1", "noise_2", "noise_3", "noise_4"];

  init_debug();
}

function function_4559499b23535fa8(player) {
  if(!utility::flag("ts_ee_all_players_can_use_tv")) {
    if(!arraycontains(level.var_6ec10f74b02b432b, player)) {
      return;
    }
  }

  if(!function_36f655ed6710e5d0(player)) {
    return;
  }

  if(utility::flag("ts_ee_use_tv_in_cd")) {
    return;
  }

  level notify(#"hash_35de3353b0cf484a");
  level thread function_7b1ca75762662cf2();
}

function function_5081fc7f6585ffa8(interact, player) {
  return {
    #string: &"", #type: "HINT_NOBUTTON"};
}

function function_7b1ca75762662cf2() {
  level endon(#"game_ended");
  utility::flag_set("ts_ee_use_tv_in_cd");
  wait 1;
  utility::flag_clear("ts_ee_use_tv_in_cd");
}

function function_1a8c1cec23118bd0(players) {
  level endon(#"game_ended");
  level endon(#"hash_416321d98850a098");

  if(!isDefined(players)) {
    players = level.players;
  }

  foreach(player in players) {
    player.var_bee25557c00cac5d = 0;
  }

  while(true) {
    foreach(player in players) {
      if(!isalive(player)) {
        continue;
      }

      if(function_36f655ed6710e5d0(player)) {
        if(!player.var_bee25557c00cac5d) {
          player.var_bee25557c00cac5d = 1;
          player thread function_ca44c881c8ff8df1();
        }

        continue;
      }

      if(player.var_bee25557c00cac5d) {
        player.var_bee25557c00cac5d = 0;
        player notify(#"hash_409ba4727ce201f7");
        player stoplocalsound("evt_ee_ts_tv_stare_riser");
        player playlocalsound(#"evt_ee_ts_tv_stare_riser_cancel");
      }
    }

    waitframe();
  }
}

function function_36f655ed6710e5d0(player) {
  var_7edfb7397d122494 = level.var_eafc3735139d91e1.origin + (0, 0, 10);

  if(!isDefined(player)) {
    player = level.players[0];
  }

  eye_origin = player getEye();
  var_e6aa572a52617aab = distance(eye_origin, var_7edfb7397d122494) < getdvarint(@ "hash_878419bb3cc65e0c", 300);

  if(!var_e6aa572a52617aab) {
    return false;
  }

  if(!function_df921aebd0550f2(player)) {
    return false;
  }

  if(getdvarint(@ "hash_d76d67cf39364cad", 0) || isbot(player)) {
    return true;
  }

  view_angles = player getplayerangles();
  var_bc2e0d8c9229dda3 = utility::within_fov(eye_origin, view_angles, var_7edfb7397d122494, cos(40));

  if(!var_bc2e0d8c9229dda3) {
    return false;
  }

  var_962cc72bdeb1b161 = level.var_eafc3735139d91e1.angles;
  var_5782d0e1532bc457 = utility::within_fov(var_7edfb7397d122494, var_962cc72bdeb1b161, eye_origin, cos(60));

  if(!var_5782d0e1532bc457) {
    return false;
  }

  return true;
}

function private function_df921aebd0550f2(player) {
  eye_origin = player getEye();
  var_7edfb7397d122494 = level.var_eafc3735139d91e1.origin + (0, 0, 10);
  var_962cc72bdeb1b161 = level.var_eafc3735139d91e1.angles;
  var_65866ab9759cea50 = anglestoup(var_962cc72bdeb1b161);
  var_57b7eef3331730ec = var_7edfb7397d122494 - eye_origin;
  var_229309a134624c03 = vectordot(var_65866ab9759cea50, var_57b7eef3331730ec);
  return squared(var_229309a134624c03) <= squared(getdvarint(@ "hash_d51f0a19ac2e76d", 60));
}

function function_ca44c881c8ff8df1() {
  level endon(#"game_ended");
  self endon(#"hash_409ba4727ce201f7");
  self endon(#"death");
  self playlocalsound(#"evt_ee_ts_tv_stare_riser");
  wait getdvarint(@ "hash_c8249696c48c077", 5);
  level notify(#"hash_416321d98850a098");
  self playlocalsound(#"hash_acac62ed7c68acd2");
}

function function_eb7ee44cc16f20f3() {
  var_a9ab97f21c8b6fd4 = zm_quest::get_quest(#"hash_716fd2fd2970f520");
  var_a7b454cfc73e4480 = var_a9ab97f21c8b6fd4.var_3705d250806dcafa ? "completion_2" : "completion_1";
  var_a9ab97f21c8b6fd4.var_3705d250806dcafa = 1;
  var_8b5270de14dff72e = namespace_cd6e66e0a099c35f::function_8cbad2bff5b7cc1("zm_round_reward_bundle_firefly_two_sister_ee_rewards", var_a7b454cfc73e4480);
  var_21c3b67f1a74cd8e = getclosestpointonnavmesh(self.origin + (randomfloatrange(-10, 10), randomfloatrange(-10, 10), 0));
  playFX(level._effect["ts_ee_reward_spawn"], var_21c3b67f1a74cd8e);
  spawnoptions = common_item::function_65c7b093a7001815(var_21c3b67f1a74cd8e);
  spawnoptions.var_c580c0e8b49f1fcc = 1;
  spawnoptions.var_4a4b419f66681601 = level.var_6ec10f74b02b432b;

  for(i = 0; i < var_8b5270de14dff72e.size; i++) {
    var_c46478ea26ca5613 = var_8b5270de14dff72e[i];
    spawneditems = common_item::function_61c2c0251e742ffd(var_c46478ea26ca5613, undefined, spawnoptions);
  }
}

function function_73c4d4357249402a() {
  zone_info = zone_manager::function_90e5c3e2272b0130(self.origin);

  if(!isDefined(zone_info)) {
    return false;
  }

  var_bf66d54bfe517b8 = ["zone_farm_house", "zone_farm_rear", "zone_farm_cellar", "zone_farm_barn", "zone_farm_road", "zone_farm_close_to_sunken", "zone_farm_close_to_tower", "zone_farm"];

  if(arraycontains(var_bf66d54bfe517b8, zone_info.script_zone_name)) {
    return true;
  }

  return false;
}

function function_123ceffc45a708c7() {
  level endon(#"game_ended");
  self endon(#"death");
  level endon(#"hash_d1c00956ee751325");

  while(true) {
    var_ccf7b54c1d9163ac = randomintrange(10, 35);
    wait var_ccf7b54c1d9163ac;

    if(function_73c4d4357249402a()) {
      self playlocalsound(#"hash_7a4f0dd708705a9f");
    }
  }
}

function on_round_start(params) {
  level notify(#"hash_b16325bde4af7ac1");
}

function on_player_connect(params) {
  if(arraycontains(level.var_a76e0b4678c282e6, self getxuid())) {
    if(!arraycontains(level.var_6ec10f74b02b432b, self)) {
      if(!isDefined(level.var_6ec10f74b02b432b)) {
        level.var_6ec10f74b02b432b = [];
      }

      level.var_6ec10f74b02b432b[level.var_6ec10f74b02b432b.size] = self;
    }
  }
}

function function_a9b2e85fcabf5313(str_scene_name, var_b48e25cf9c6fc81d, var_fd882bbcf9ca5d23, var_a4d61dba8aea4292) {
  playFX(level._effect["ts_ee_scene_spawn"], self.origin);
  thread scene::function_b95eab90f9ebc981(level.var_6ec10f74b02b432b);
  thread scene::play(undefined, var_b48e25cf9c6fc81d, str_scene_name);
  thread function_d9a0968c9e3909e4(var_fd882bbcf9ca5d23, str_scene_name, var_a4d61dba8aea4292);
  self.var_fe9ebcd9161bbae8 = [];
  self.var_fe9ebcd9161bbae8 = scene::get_entities();

  foreach(mdl in self.var_fe9ebcd9161bbae8) {
    mdl.var_2fc3a5fb762afb6e = 1;
  }
}

function function_945094ef926472e6(n_delay) {
  level endon(#"game_ended");
  wait n_delay;
  utility::function_7c10ea82c1e305b8("reveal", "reveal_out");
}

function function_770ff9cfc7afaf62() {
  if(!isDefined(level.var_3756ac23f385af87)) {
    return;
  }

  if(self istouching(level.var_3756ac23f385af87) && !arraycontains(level.var_6ec10f74b02b432b, self)) {
    if(!isDefined(level.var_6ec10f74b02b432b)) {
      level.var_6ec10f74b02b432b = [];
    }

    level.var_6ec10f74b02b432b[level.var_6ec10f74b02b432b.size] = self;

    if(!arraycontains(level.var_a76e0b4678c282e6, self getxuid())) {
      if(!isDefined(level.var_a76e0b4678c282e6)) {
        level.var_a76e0b4678c282e6 = [];
      }

      level.var_a76e0b4678c282e6[level.var_a76e0b4678c282e6.size] = self getxuid();
    }
  }
}

function function_ad1b283b48c8f556() {
  if(!isDefined(level.var_3756ac23f385af87)) {
    return;
  }

  if(!self istouching(level.var_3756ac23f385af87) && arraycontains(level.var_6ec10f74b02b432b, self)) {
    level.var_6ec10f74b02b432b = arrayremove(level.var_6ec10f74b02b432b, self);

    if(arraycontains(level.var_a76e0b4678c282e6, self getxuid())) {
      level.var_a76e0b4678c282e6 = arrayremove(level.var_a76e0b4678c282e6, self getxuid());
    }
  }
}

function function_8320f7edb73a569(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    return;
  }

  level utility::flag_set("ts_ee_all_players_can_use_tv");
  var_a38b3c204f6a1f1e = randomintrange(getdvarint(@ "hash_7a6ce71b0e27a445", 5), getdvarint(@ "hash_7a8ff11b0e4e01fb", 10));

  for(i = 0; i < var_a38b3c204f6a1f1e; i++) {
    level waittill(#"hash_35de3353b0cf484a");
    level.var_eafc3735139d91e1 setscriptablepartstate("model", utility::array_random(level.var_8579e313c0fd5de));
  }

  level.var_eafc3735139d91e1 setscriptablepartstate("model", "two_girls");
  level thread function_1a8c1cec23118bd0();
  level waittill(#"hash_416321d98850a098");

  foreach(player in level.players) {
    player function_770ff9cfc7afaf62();
  }

  level utility::flag_clear("ts_ee_all_players_can_use_tv");
  level.var_eafc3735139d91e1 setscriptablepartstate("model", "noise");
}

function function_44565824795ed12(b_skipped, var_97787b06ac7d7c0f) {
  level utility::flag_clear("ts_ee_all_players_can_use_tv");

  if(b_skipped || var_97787b06ac7d7c0f) {
    level.var_eafc3735139d91e1 setscriptablepartstate("model", "noise");
  }
}

function function_f71fe67ecdff5371(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    return;
  }

  var_a38b3c204f6a1f1e = randomintrange(getdvarint(@ "hash_7a6ce71b0e27a445", 5), getdvarint(@ "hash_7a8ff11b0e4e01fb", 10));

  for(i = 0; i < var_a38b3c204f6a1f1e; i++) {
    level waittill(#"hash_35de3353b0cf484a");
    level.var_eafc3735139d91e1 setscriptablepartstate("model", utility::array_random(level.var_8579e313c0fd5de));
  }

  level.var_eafc3735139d91e1 setscriptablepartstate("model", "one_girl");
  var_f6cf0994de384e53 = utility::spawn_model("tag_origin", level.var_eafc3735139d91e1.origin);
  var_f6cf0994de384e53 thread function_facc91eeae3df558();

  foreach(player in level.var_6ec10f74b02b432b) {
    player playsoundtoplayer("dx_zm_ffet_esdt_ltwn_ffesdtsgn", player, var_f6cf0994de384e53);
  }
}

function function_d587fa822425b3b6(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    level.var_eafc3735139d91e1 setscriptablepartstate("model", "one_girl");
  }
}

function function_d4e47ba39d8eb2cf(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    return;
  }

  while(!isDefined(level.players[0])) {
    waitframe();
  }

  if(level.var_6ec10f74b02b432b.size == 0) {
    level.players[0].var_bee25557c00cac5d = 1;
    level.players[0] function_770ff9cfc7afaf62();
  }

  utility::array_thread(level.var_6ec10f74b02b432b, &function_123ceffc45a708c7);
  var_6c6f2ccf78e73e85 = utility::getStruct("ts_ee_girl_loc_1st_1", "script_noteworthy");
  var_6c6f2ccf78e73e85 function_a9b2e85fcabf5313("sat_cin_zm_vig_fly_sisters_chalk", "idle", "exit", 3);
  level thread function_d36e181daca1f191(var_6c6f2ccf78e73e85.origin, ["dx_zm_ffet_esdt_dtwn_ffesdtswi", "dx_zm_ffet_esdt_dtwn_ffesdtsgh"]);
  level waittill(#"hash_eae08171b355b4e0");
  var_f6cf0994de384e53 = utility::spawn_model("tag_origin", var_6c6f2ccf78e73e85.origin);
  var_f6cf0994de384e53 thread function_facc91eeae3df558();

  foreach(player in level.var_6ec10f74b02b432b) {
    player playsoundtoplayer("dx_zm_ffet_esdt_dtwn_ffesdtsgn", player, var_f6cf0994de384e53);
  }
}

function function_2f7c0219fa8e1cfe(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {}
}

function function_d9a0968c9e3909e4(var_9b2b43a6f4af88c7, var_eb7141284782c565, var_a4d61dba8aea4292) {
  level endon(#"game_ended");
  self endon(#"death");

  if(!isDefined(var_a4d61dba8aea4292)) {
    var_a4d61dba8aea4292 = 0;
  }

  while(true) {
    if(isDefined(self) && isDefined(isarray(level.var_6ec10f74b02b432b))) {
      foreach(player in level.var_6ec10f74b02b432b) {
        if(distance(self.origin, player.origin) < 150) {
          if(isDefined(var_9b2b43a6f4af88c7) && isDefined(var_eb7141284782c565)) {
            thread scene::play(undefined, var_9b2b43a6f4af88c7, var_eb7141284782c565);
          }

          foreach(mdl in self.var_fe9ebcd9161bbae8) {
            mdl thread function_945094ef926472e6(var_a4d61dba8aea4292);
          }

          level notify(#"hash_eae08171b355b4e0");
          wait var_a4d61dba8aea4292 + 5;

          foreach(mdl in self.var_fe9ebcd9161bbae8) {
            if(isDefined(mdl)) {
              mdl delete();
            }
          }

          scene::stop();
          return;
        }
      }
    }

    waitframe();
  }
}

function function_4c42986342d6fe0d(var_9583f4484e85bc52) {
  v_dir = vectorNormalize(var_9583f4484e85bc52 - self.origin);
  var_f8ba16c1097a0998 = self.origin + v_dir * randomintrange(50, 200);

  sphere(var_f8ba16c1097a0998, 30, (0.9, 0.7, 0.6));

  return var_f8ba16c1097a0998;
}

function function_d36e181daca1f191(var_9583f4484e85bc52, var_200dc8c5ad7e3f0d) {
  level endon(#"game_ended");
  level endon(#"hash_eae08171b355b4e0");

  while(true) {
    wait randomintrange(6, 20);

    foreach(player in level.var_6ec10f74b02b432b) {
      var_4baa681ad74003db = player function_4c42986342d6fe0d(var_9583f4484e85bc52);
      var_33772b9667e1f2ab = utility::spawn_model("tag_origin", var_4baa681ad74003db);
      var_33772b9667e1f2ab thread function_facc91eeae3df558();
      var_b4103d2679d01a88 = utility::array_random(var_200dc8c5ad7e3f0d);
      player playsoundtoplayer(var_b4103d2679d01a88, player, var_33772b9667e1f2ab);
    }
  }
}

function function_ea20bb7ec506821e(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    return;
  }

  level.var_eafc3735139d91e1 setscriptablepartstate("model", "two_girls");

  while(!isDefined(level.players[0])) {
    waitframe();
  }

  if(level.var_6ec10f74b02b432b.size == 0) {
    level.players[0].var_bee25557c00cac5d = 1;
    level.players[0] function_770ff9cfc7afaf62();
  }

  level thread function_1a8c1cec23118bd0(level.var_6ec10f74b02b432b);
  level waittill(#"hash_416321d98850a098");
  var_3ab817c5d7dd851a = level.var_6ec10f74b02b432b.size;

  for(i = var_3ab817c5d7dd851a - 1; i >= 0; i--) {
    player = level.var_6ec10f74b02b432b[i];

    if(player) {
      player function_ad1b283b48c8f556();
    }
  }

  level.var_eafc3735139d91e1 setscriptablepartstate("model", "noise");
  var_a38b3c204f6a1f1e = randomintrange(getdvarint(@ "hash_7a6ce71b0e27a445", 5), getdvarint(@ "hash_7a8ff11b0e4e01fb", 10));

  for(i = 0; i < var_a38b3c204f6a1f1e; i++) {
    level waittill(#"hash_35de3353b0cf484a");
    level.var_eafc3735139d91e1 setscriptablepartstate("model", utility::array_random(level.var_8579e313c0fd5de));
  }

  level.var_eafc3735139d91e1 setscriptablepartstate("model", "no_girl");
  var_f6cf0994de384e53 = utility::spawn_model("tag_origin", level.var_eafc3735139d91e1.origin);
  var_f6cf0994de384e53 thread function_facc91eeae3df558();

  foreach(player in level.var_6ec10f74b02b432b) {
    player playsoundtoplayer("dx_zm_ffet_esdt_ltwn_ffesdtsgn", player, var_f6cf0994de384e53);
    waitframe();
    player playsoundtoplayer("dx_zm_ffet_esdt_dtwn_ffesdtsgn", player, var_f6cf0994de384e53);
  }
}

function function_e6a7058231a7d839(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    level.var_eafc3735139d91e1 setscriptablepartstate("model", "no_girl");
  }
}

function function_ff3c16a3bc292cbb(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    return;
  }

  while(!isDefined(level.players[0])) {
    waitframe();
  }

  if(level.var_6ec10f74b02b432b.size == 0) {
    level.players[0].var_bee25557c00cac5d = 1;
    level.players[0] function_770ff9cfc7afaf62();
  }

  var_6c6f2ccf78e73e85 = utility::getStruct("ts_ee_girl_loc_2nd_1", "script_noteworthy");
  var_6c6f2ccf78e73e85 function_a9b2e85fcabf5313("sat_cin_zm_vig_fly_sisters_dance", "dance_idle");
  level thread function_d36e181daca1f191(var_6c6f2ccf78e73e85.origin, ["dx_zm_ffet_esdt_ltwn_ffesdtswi", "dx_zm_ffet_esdt_dtwn_ffesdtswi", "dx_zm_ffet_esdt_ltwn_ffesdtsgh", "dx_zm_ffet_esdt_dtwn_ffesdtsgh"]);
  level waittill(#"hash_eae08171b355b4e0");
  var_f6cf0994de384e53 = utility::spawn_model("tag_origin", var_6c6f2ccf78e73e85.origin);
  var_f6cf0994de384e53 thread function_facc91eeae3df558();

  foreach(player in level.var_6ec10f74b02b432b) {
    player playsoundtoplayer("dx_zm_ffet_esdt_ltwn_ffesdtsgn", player, var_f6cf0994de384e53);
    waitframe();
    player playsoundtoplayer("dx_zm_ffet_esdt_dtwn_ffesdtsgn", player, var_f6cf0994de384e53);
  }

  wait 3.5;
  var_7b6c33252829e33f = utility::getStruct("ts_ee_girl_loc_teddy", "script_noteworthy");
  var_7b6c33252829e33f function_eb7ee44cc16f20f3();
  level musicbank_utility::function_5aca66c390aa347d(level.var_6ec10f74b02b432b, #"two_sisters");
  level.var_eafc3735139d91e1 setscriptablepartstate("model", "noise");

  if(level.var_6ec10f74b02b432b.size > 0) {
    foreach(player in level.var_6ec10f74b02b432b) {
      if(!player function_704c3e7a56f55fdd()) {
        player setplayerdata(level.var_6f9b00680ed002d8, "zombieQuest", "ts_ee_unlocked", 1);

        if(player function_704c3e7a56f55fdd()) {
          iprintlnbold("<dev string:x24>");
        }
      }
    }
  }
}

function function_4747719db322caa(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    level.var_eafc3735139d91e1 setscriptablepartstate("model", "noise");
  }
}

function function_facc91eeae3df558() {
  level endon(#"game_ended");
  wait 5;
  self delete();
}

function function_319d2ddc7147c561(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    return;
  }

  while(!isDefined(level.players[0])) {
    waitframe();
  }

  if(level.var_6ec10f74b02b432b.size == 0) {
    level.players[0].var_bee25557c00cac5d = 1;
    level.players[0] function_770ff9cfc7afaf62();
  }

  level thread function_cb20b75fe2077c5f();

  while(true) {
    function_f9e27751a2a46bab(getdvarint(@ "hash_1b4cfba516984c8c", 2));
    var_6c6f2ccf78e73e85 = utility::array_random(utility::getStructArray("ts_ee_sisters_spawn_loc", "script_noteworthy"));

    level.var_6bc30bf17e8408b4 = var_6c6f2ccf78e73e85;

    var_6c6f2ccf78e73e85 function_a9b2e85fcabf5313("sat_cin_zm_vig_fly_sisters_dance", "dance_idle");
    level thread function_d36e181daca1f191(var_6c6f2ccf78e73e85.origin, ["dx_zm_ffet_esdt_ltwn_ffesdtswi", "dx_zm_ffet_esdt_dtwn_ffesdtswi", "dx_zm_ffet_esdt_ltwn_ffesdtsgh", "dx_zm_ffet_esdt_dtwn_ffesdtsgh"]);
    level waittill(#"hash_eae08171b355b4e0");
    wait 3.5;
    var_6c6f2ccf78e73e85 function_eb7ee44cc16f20f3();
  }
}

function private function_f9e27751a2a46bab(var_31e321053dacee32) {
  level endon(#"game_ended");

  for(var_71c8195fe3d6d75b = var_31e321053dacee32; var_71c8195fe3d6d75b > 0; var_71c8195fe3d6d75b--) {
    level waittill(#"hash_b16325bde4af7ac1");
  }
}

function function_1d1b62f7d59750b0(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    level.var_eafc3735139d91e1 setscriptablepartstate("model", "two_girls");
  }
}

function function_704c3e7a56f55fdd() {
  if(isPlayer(self)) {
    if(self getplayerdata(level.var_6f9b00680ed002d8, "zombieQuest", "ts_ee_unlocked")) {
      return true;
    }
  }

  return false;
}

function function_cb20b75fe2077c5f() {
  level endon(#"game_end");

  while(true) {
    level waittill(#"hash_35de3353b0cf484a");
    level.var_eafc3735139d91e1 setscriptablepartstate("model", utility::array_random(level.var_8579e313c0fd5de));
    waitframe();
  }
}

function init_debug() {
  zm_quest::function_bc99f123a684344f(#"hash_716fd2fd2970f520");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x3c>", "<dev string:x3c>", &function_fba2bf9c91eee4c7);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x4d>", "<dev string:x4d>", &function_9526b9f5832b7a8f);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x5e>", "<dev string:x5e>", &function_d908df32ea3b2b93);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x72>", "<dev string:x72>", &function_792deb5f625a0708);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x83>", "<dev string:x8d>", &function_35668da33ad8e166);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x9d>", "<dev string:xa6>", &function_ccdf59fc34648337);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xb9>", "<dev string:xc8>", &function_e1904d567e45bafe);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xe1>", "<dev string:xef>", &function_fdbca62bb46a0a01);
  zm_quest::function_c1400a2f4670c23f();
}

function drawsphere() {
  self notify(#"hash_976065b951fca647");
  self endon(#"hash_976065b951fca647");
  level endon(#"game_ended");

  while(true) {
    color = (1, 1, 1);
    sphere(self.origin, 20, color, 0);
    waitframe();
  }
}

function function_fba2bf9c91eee4c7() {
  var_e690706d325e4ea5 = utility::getStruct("<dev string:x108>", "<dev string:x11d>");
  var_e690706d325e4ea5 thread scene::play(undefined, "<dev string:x12f>", "<dev string:x134>");
  wait 10.13;
  var_e690706d325e4ea5 thread scene::play(undefined, "<dev string:x155>", "<dev string:x134>");
  wait 6.93;
  var_e690706d325e4ea5 scene::stop();
}

function function_9526b9f5832b7a8f() {
  var_e690706d325e4ea5 = utility::getStruct("<dev string:x108>", "<dev string:x11d>");
  var_e690706d325e4ea5 thread scene::play(undefined, "<dev string:x15a>", "<dev string:x165>");
  wait 2.26;
  var_e690706d325e4ea5 thread scene::play(undefined, "<dev string:x186>", "<dev string:x165>");
  wait 6;
  var_e690706d325e4ea5 thread scene::play(undefined, "<dev string:x191>", "<dev string:x165>");
  wait 5.6;
  var_e690706d325e4ea5 scene::stop();
}

function function_d908df32ea3b2b93() {
  var_e690706d325e4ea5 = utility::getStruct("<dev string:x108>", "<dev string:x11d>");
  var_e690706d325e4ea5 thread scene::play(undefined, "<dev string:x19c>", "<dev string:x1a5>");
  wait 3.83;
  var_e690706d325e4ea5 scene::stop();
}

function function_792deb5f625a0708() {
  var_e690706d325e4ea5 = utility::getStruct("<dev string:x108>", "<dev string:x11d>");
  var_e690706d325e4ea5 thread scene::play(undefined, "<dev string:x1c9>", "<dev string:x1d8>");
  wait 9.6;
  var_e690706d325e4ea5 thread scene::play(undefined, "<dev string:x1fc>", "<dev string:x1d8>");
  wait 7.46;
  var_e690706d325e4ea5 thread scene::play(undefined, "<dev string:x20f>", "<dev string:x1d8>");
  wait 4.86;
  var_e690706d325e4ea5 thread scene::play(undefined, "<dev string:x224>", "<dev string:x1d8>");
  wait 10.3;
  var_e690706d325e4ea5 scene::stop();
}

function private function_35668da33ad8e166() {
  self notify(#"hash_4307509e992ae045");
  self endon(#"hash_4307509e992ae045");
  me = level.players[0];
  setDvar(@ "scr_devgui_cmd", "<dev string:x239>");
  wait 1;
  me function_b7c32d7e21abccce();
  me function_9c03e90108e04f5f(level.var_eafc3735139d91e1, "<dev string:x25f>", #"hash_c274ed6b4b9de228", getdvarint(@ "hash_878419bb3cc65e0c", 300));
  me function_9c03e90108e04f5f(level.var_eafc3735139d91e1, "<dev string:x264>", #"hash_ccfe066b521dbcb8");
  wait 3;
  me setOrigin((13748, -4059, 426));
  me setplayerangles((11, 161, 0));
  var_a5e67693c21206c0 = utility::getStruct("<dev string:x27e>", "<dev string:x11d>");
  me function_9c03e90108e04f5f(var_a5e67693c21206c0, "<dev string:x293>", #"hash_336769656fcd940c", 150);
  wait 3;
  me function_b7c32d7e21abccce();
  me function_9c03e90108e04f5f(level.var_eafc3735139d91e1, "<dev string:x2a4>", #"hash_d4b2516b5634fe5b", getdvarint(@ "hash_878419bb3cc65e0c", 300));
  wait 3;
  me setOrigin((15128, -4010, 602));
  me setplayerangles((11, 32, 0));
  var_a308677d02fd02aa = utility::getStruct("<dev string:x2d8>", "<dev string:x11d>");
  me function_9c03e90108e04f5f(var_a308677d02fd02aa, "<dev string:x2ed>", #"hash_3e77926576bf7064", 150);
  reward = utility::getStruct("<dev string:x2fb>", "<dev string:x11d>");
  me thread function_4641de835d2d7cb(reward, "<dev string:x310>");
  wait 5;
  reward notify(#"hash_46463259080ca314");

  for(var_f9e27751a2a46bab = getdvarint(@ "hash_1b4cfba516984c8c", 2); var_f9e27751a2a46bab > 0; var_f9e27751a2a46bab--) {
    setDvar(@ "scr_devgui_cmd", "<dev string:x31d>");
    wait 10;
  }

  while(!level.var_6bc30bf17e8408b4) {
    waitframe();
  }

  me thread function_4641de835d2d7cb(level.var_6bc30bf17e8408b4, "<dev string:x328>", 150);
  function_2359f97046166a98(#"hash_4798d797af39df3e");
  wait 5;
  level notify(#"hash_8c688fcb69ef4f4d");
}

function private function_ccdf59fc34648337() {
  self notify(#"hash_86e654ab0bc24b3e");
  self endon(#"hash_86e654ab0bc24b3e");
  setDvar(@ "scr_devgui_cmd", "<dev string:x239>");
  setDvar(@ "hash_83964ef720fe04d5", 1);
  bot = function_bce7f564cc6f4af(1);
  bot childthread function_5211fd23236d3eb8();
  bot.var_65a8b55c5c68fc4 = "<dev string:x332>";
  wait 1;
  bot function_b7c32d7e21abccce();

  for(i = 0; i < getdvarint(@ "hash_7a8ff11b0e4e01fb", 10); i++) {
    wait 2;
    level.var_eafc3735139d91e1.my_interact function_4559499b23535fa8(bot);
    bot.var_65a8b55c5c68fc4 = "<dev string:x33a>" + getdvarint(@ "hash_7a8ff11b0e4e01fb", 10) - i;
  }

  function_2359f97046166a98(#"hash_c274ed6b4b9de228");
  bot.var_65a8b55c5c68fc4 = "<dev string:x344>";
  wait 2;

  for(i = 0; i < getdvarint(@ "hash_7a8ff11b0e4e01fb", 10); i++) {
    wait 2;
    level.var_eafc3735139d91e1.my_interact function_4559499b23535fa8(bot);
    bot.var_65a8b55c5c68fc4 = "<dev string:x350>" + getdvarint(@ "hash_7a8ff11b0e4e01fb", 10) - i;
  }

  function_2359f97046166a98(#"hash_ccfe066b521dbcb8");
  bot.var_65a8b55c5c68fc4 = "<dev string:x35a>";
  wait 2;
  bot function_999414b4bef949bf();
  bot.var_65a8b55c5c68fc4 = "<dev string:x365>";
  function_2359f97046166a98(#"hash_336769656fcd940c");
  wait 5;
  bot function_b7c32d7e21abccce();
  bot.var_65a8b55c5c68fc4 = "<dev string:x373>";
  wait 2;

  for(i = 0; i < getdvarint(@ "hash_7a8ff11b0e4e01fb", 10); i++) {
    wait 2;
    level.var_eafc3735139d91e1.my_interact function_4559499b23535fa8(bot);
    bot.var_65a8b55c5c68fc4 = "<dev string:x380>" + getdvarint(@ "hash_7a8ff11b0e4e01fb", 10) - i;
  }

  wait 2;
  bot.var_65a8b55c5c68fc4 = "<dev string:x38a>";
  function_2359f97046166a98(#"hash_d4b2516b5634fe5b");
  wait 2;
  bot function_286299257fa1fbe7();
  bot.var_65a8b55c5c68fc4 = "<dev string:x394>";
  wait 5;
  bot.var_65a8b55c5c68fc4 = "<dev string:x3a2>";
  wait 5;
  function_2359f97046166a98(#"hash_3e77926576bf7064");
  bot.var_65a8b55c5c68fc4 = "<dev string:x3b1>";

  for(var_f9e27751a2a46bab = getdvarint(@ "hash_1b4cfba516984c8c", 2); var_f9e27751a2a46bab > 0; var_f9e27751a2a46bab--) {
    setDvar(@ "scr_devgui_cmd", "<dev string:x31d>");
    wait 10;
  }

  bot.var_65a8b55c5c68fc4 = "<dev string:x3bf>";

  while(!level.var_6bc30bf17e8408b4) {
    waitframe();
  }

  if(bot.var_b20ef0bf827d0216) {
    bot.var_b20ef0bf827d0216.origin = level.var_6bc30bf17e8408b4.origin;
    return;
  }

  bot setOrigin(level.var_6bc30bf17e8408b4.origin);
}

function private function_fdbca62bb46a0a01() {
  self notify(#"hash_5d3f4185491c7da3");
  self endon(#"hash_5d3f4185491c7da3");

  if(level.var_48d7e30d09553e2f) {
    level.var_48d7e30d09553e2f = 0;
    level notify(#"hash_8c688fcb69ef4f4d");
    return;
  }

  level.var_48d7e30d09553e2f = 1;
  me = level.players[0];
  me thread function_4641de835d2d7cb(level.var_eafc3735139d91e1, "<dev string:x3cf>", getdvarint(@ "hash_878419bb3cc65e0c", 300));
  var_a5e67693c21206c0 = utility::getStruct("<dev string:x27e>", "<dev string:x11d>");
  me thread function_4641de835d2d7cb(var_a5e67693c21206c0, "<dev string:x3d2>", 150);
  var_a308677d02fd02aa = utility::getStruct("<dev string:x2d8>", "<dev string:x11d>");
  me thread function_4641de835d2d7cb(var_a308677d02fd02aa, "<dev string:x3da>", 150);
  var_e2384ec3a0f7cfa4 = utility::getStructArray("<dev string:x3e2>", "<dev string:x11d>");

  foreach(loc in var_e2384ec3a0f7cfa4) {
    me thread function_4641de835d2d7cb(loc, "<dev string:x3fa>", 150);
  }

  me thread function_490fab8453020ee4();
}

function private function_490fab8453020ee4() {
  level endon(#"game_ended");
  player = self;
  player endon(#"death_or_disconnect");

  while(true) {
    tv = level.var_eafc3735139d91e1;
    var_7edfb7397d122494 = level.var_eafc3735139d91e1.origin + (0, 0, 10);
    eye_origin = player getEye();
    view_angles = player getplayerangles();
    var_bc2e0d8c9229dda3 = utility::within_fov(eye_origin, view_angles, var_7edfb7397d122494, cos(40));
    var_5782d0e1532bc457 = utility::within_fov(var_7edfb7397d122494, tv.angles, eye_origin, cos(60));
    var_146584a63b516e06 = distance(player.origin, var_7edfb7397d122494) < getdvarint(@ "hash_878419bb3cc65e0c", 300);
    var_1fa0216a8b733cc9 = function_df921aebd0550f2(player);
    var_1acd72bf226914da = var_bc2e0d8c9229dda3 && var_5782d0e1532bc457 && var_146584a63b516e06 && var_1fa0216a8b733cc9;
    var_547a4735379fc88a = anglesToForward(tv.angles);
    draw_cone(var_7edfb7397d122494, var_547a4735379fc88a, getdvarint(@ "hash_878419bb3cc65e0c", 300), 60, var_1acd72bf226914da ? (0, 1, 0) : (1, 0, 0), 1);
    var_d6217dde6bd57f29 = anglesToForward(view_angles);
    draw_cone(eye_origin, var_d6217dde6bd57f29, getdvarint(@ "hash_878419bb3cc65e0c", 300), 60, var_1acd72bf226914da ? (0, 0.75, 0) : (1, 0.5, 0), 1);

    if(!var_1acd72bf226914da) {
      str = "<dev string:x404>";

      if(!var_bc2e0d8c9229dda3) {
        str += "<dev string:x405>";
      }

      if(!var_5782d0e1532bc457) {
        if(str != "<dev string:x404>") {
          str += "<dev string:x416>";
        }

        str += "<dev string:x418>";
      }

      if(!var_146584a63b516e06) {
        if(str != "<dev string:x404>") {
          str += "<dev string:x416>";
        }

        str += "<dev string:x429>";
      }

      if(!var_1fa0216a8b733cc9) {
        if(str != "<dev string:x404>") {
          str += "<dev string:x416>";
        }

        str += "<dev string:x439>";
      }

      print3d(var_7edfb7397d122494 + (0, 0, 10), str, (1, 0, 0), 1, 0.2);
    }

    waitframe();
  }
}

function draw_cone(origin, forward, length, angle, color, frames, var_271a6be6721cf4ad) {
  if(!isDefined(var_271a6be6721cf4ad)) {
    var_271a6be6721cf4ad = 16;
  }

  var_62bb6d03381c2446 = (0, 0, 1);
  left = vectorcross(var_62bb6d03381c2446, forward);
  up = vectorcross(forward, left);
  var_cfde89b1f896021e = origin;
  var_af7ba61fe94d638b = var_cfde89b1f896021e + forward * length;
  line(var_cfde89b1f896021e, var_af7ba61fe94d638b, color, 1, 0, frames);
  var_271a6be6721cf4ad = max(var_271a6be6721cf4ad, 3);
  var_f845e1b468e676c1 = 360 / var_271a6be6721cf4ad;
  radius = tan(angle) * length;
  deg = 0;

  while(deg < 360) {
    var_ab87e2d7a3dbf156 = rotatepointaroundvector(forward, up * radius, deg);
    line(var_cfde89b1f896021e, var_af7ba61fe94d638b + var_ab87e2d7a3dbf156, color, 1, 0, frames);
    deg += var_f845e1b468e676c1;
  }
}

function private function_e1904d567e45bafe() {
  me = level.players[0];
  me function_b7c32d7e21abccce();
}

function private function_b7c32d7e21abccce() {
  pos = (13490, -3432, 841);

  if(self.var_b20ef0bf827d0216) {
    self.var_b20ef0bf827d0216.origin = pos;
    return;
  }

  self setOrigin(pos);
  self setplayerangles((0, 141, 0));
}

function private function_999414b4bef949bf() {
  pos = (13582, -3980, 426);

  if(self.var_b20ef0bf827d0216) {
    self.var_b20ef0bf827d0216.origin = pos;
    return;
  }

  self setOrigin(pos);
  self setplayerangles((11, 161, 0));
}

function private function_286299257fa1fbe7() {
  pos = (15283, -3888, 602);

  if(self.var_b20ef0bf827d0216) {
    self.var_b20ef0bf827d0216.origin = pos;
    return;
  }

  self setOrigin(pos);
  self setplayerangles((11, 32, 0));
}

function private function_bce7f564cc6f4af(dont_move) {
  level endon(#"game_ended");
  var_e7a717b43846a16 = level.players.size;

  if(var_e7a717b43846a16 >= 4) {
    iprintlnbold("<dev string:x44a>");
    return;
  }

  bots::spawn_bots(1, "<dev string:x475>");

  while(true) {
    waitframe();
    var_532abd2efdc2a46a = undefined;

    foreach(index, p in level.players) {
      if(index == 0) {
        continue;
      }

      if(p.var_385e40ff6703c565) {
        continue;
      }

      p.var_385e40ff6703c565 = 1;
      var_532abd2efdc2a46a = p;
      break;
    }

    if(var_532abd2efdc2a46a) {
      if(dont_move) {
        var_b20ef0bf827d0216 = spawn("<dev string:x47c>", var_532abd2efdc2a46a.origin, 0);
        var_532abd2efdc2a46a playerlinkTo(var_b20ef0bf827d0216);
        var_b20ef0bf827d0216 thread function_322e983e57b15706(var_532abd2efdc2a46a);
        var_532abd2efdc2a46a.var_b20ef0bf827d0216 = var_b20ef0bf827d0216;
      }

      return var_532abd2efdc2a46a;
    }
  }
}

function private function_9c03e90108e04f5f(target, var_487c7510603edfd9, var_f1fda4194b5323db, radius) {
  if(!isDefined(radius)) {
    radius = 10;
  }

  thread function_4641de835d2d7cb(target, var_487c7510603edfd9, radius);
  function_2359f97046166a98(var_f1fda4194b5323db);
  target notify(#"hash_46463259080ca314");
}

function private function_2359f97046166a98(var_f1fda4194b5323db) {
  level endon(#"game_ended");
  quest = zm_quest::get_quest(#"hash_716fd2fd2970f520");
  quest endon(#"hash_c6f4512e4361dc58", #"hash_7466bf971b3e8c15", #"zm_quest_completed");
  step = zm_quest::function_878e500f7d327f32(#"hash_716fd2fd2970f520", var_f1fda4194b5323db);

  if(!step.completed) {
    step waittill(#"hash_2c4eefaf7e2b24b6");
  }
}

function private function_4641de835d2d7cb(target, var_487c7510603edfd9, sphere_radius, color) {
  if(!isDefined(var_487c7510603edfd9)) {
    var_487c7510603edfd9 = "<dev string:x404>";
  }

  if(!isDefined(sphere_radius)) {
    sphere_radius = 10;
  }

  if(!isDefined(color)) {
    color = (1, 0, 0);
  }

  level endon(#"hash_8c688fcb69ef4f4d");

  if(!target || !self) {
    return;
  }

  target endon(#"death", #"hash_46463259080ca314");

  while(true) {
    if(!target || !target.origin || !self) {
      return;
    }

    line(self.origin, target.origin, color);
    sphere(target.origin, sphere_radius, color);
    distance_to_target = distance(self.origin, target.origin);
    text_color = distance_to_target <= sphere_radius ? (0, 1, 0) : (1, 0, 0);
    print3d(target.origin, var_487c7510603edfd9 + "<dev string:x489>" + distance_to_target + "<dev string:x48c>", text_color);
    waitframe();
  }
}

function private function_322e983e57b15706(parent) {
  if(!parent) {
    self delete();
    return;
  }

  parent waittill(#"death_or_disconnect");
  self delete();
  return;
}

function private function_5211fd23236d3eb8() {
  self notify(#"hash_d9d722cd7c809549");
  self endon(#"hash_d9d722cd7c809549");
  level endon(#"game_ended");
  bot = self;
  bot endon(#"death_or_disconnect");
  color = (0, 1, 0);

  while(true) {
    if(bot.var_65a8b55c5c68fc4) {
      print3d(bot.origin + (0, 0, 10), bot.var_65a8b55c5c68fc4, color);
    }

    waitframe();
  }
}

# /