/******************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\maps\zm_sat_ruby\zm_sat_ruby_galileo.gsc
******************************************************************/

#using scripts\mp\zm\systems\agent_manager.gsc;
#using scripts\mp\interaction.gsc;
#using scripts\mp\zm\zm_player.gsc;
#using scripts\mp\zm\systems\zm_vo.gsc;
#using scripts\mp\zm\maps\zm_sat_ruby\zm_sat_ruby_quest_mq.gsc;
#using scripts\mp\zm\systems\zm_round_logic.gsc;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using script_7ebf3468c1644f46;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\anim\dialogue;
#using scripts\common\ai\aitypes\zombie_galileo\zombie_galileo;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\loot\common_item;
#using scripts\mp\loot\common_item_weapon;

#namespace namespace_1e78a1f1fee5e56b;

function private autoexec __init__system__() {
  system::register(#"hash_34d5431995ccfa6a", undefined, undefined, &post_main);
}

function post_main() {
  level thread function_37b7f5f3f1dee982();
}

function function_37b7f5f3f1dee982() {
  level endon(#"game_ended");

  if(utility::flag("disable_galileo_spawn")) {
    return;
  }

  var_1306c62c3d869ccc = utility::getStruct("galileo_patrol_start_point", "script_noteworthy");

  if(isDefined(var_1306c62c3d869ccc)) {
    var_2e7e7f6cf35eda1d = var_1306c62c3d869ccc;
    start_point = spawnStruct();
    start_point.origin = var_2e7e7f6cf35eda1d.origin;
    start_point.var_22393bb0b1ab40c0 = 1;
    level.galileo_patrol_start_point = start_point;
    var_61d227e36b93bb2 = var_2e7e7f6cf35eda1d;
    var_5e7e0d506f2f29c5 = start_point;
    final_point = undefined;

    while(isDefined(var_61d227e36b93bb2.target)) {
      var_61d227e36b93bb2 = utility::getStruct(var_61d227e36b93bb2.target);

      if(isvector(var_61d227e36b93bb2.origin)) {
        next_point = spawnStruct();
        next_point.origin = var_61d227e36b93bb2.origin;
        next_point.prev = var_5e7e0d506f2f29c5;
        var_5e7e0d506f2f29c5.next = next_point;
        var_5e7e0d506f2f29c5 = next_point;
        final_point = var_5e7e0d506f2f29c5;
        continue;
      }

      assertmsg("<dev string:x24>" + var_5e7e0d506f2f29c5);
    }

    level.galileo_patrol_start_point.prev = final_point;
    final_point.next = level.galileo_patrol_start_point;
  }

  utility::registersharedfunc(#"zombie_galileo", #"hash_3e9d23e9e22b6d6d", &function_7a4767b8a0311bc2);
  level callback::add("on_galileo_drone_killed", &function_da2d5773efbd7a15);

  function_effd78cc53889141();

  level utility::flag_wait("begin_round_logic");
  level utility::flag_wait("ruby_papq_complete");
  level callback::add("on_round_start", &function_def1423c2f1eb0d7);
  var_b01fe27d3aa30d56 = 0;

  for(i = level.var_f4f8c9a351eaab32.var_2afe3d6a4d95065b.size - 1; i >= 0; i--) {
    var_d0c6b7fe2f128d03 = level.var_f4f8c9a351eaab32.var_2afe3d6a4d95065b[i];

    if(var_d0c6b7fe2f128d03.aitype == "zombie_galileo") {
      function_41000f6047304b2f(level.galileo_patrol_start_point, var_d0c6b7fe2f128d03);
      var_b01fe27d3aa30d56 = 1;
      level.var_f4f8c9a351eaab32.var_2afe3d6a4d95065b[i] = undefined;

      if(isint(i)) {
        function_cdc669dbc8ea2101(level.var_f4f8c9a351eaab32.var_2afe3d6a4d95065b);
      }
    }
  }

  if(!var_b01fe27d3aa30d56) {
    wait 7;
    level.var_be5dd4426af70bdb = zm_quest::function_73720cdf21c3cfd7(#"ruby_wwq", #"hash_9869962050276745") ?? 0;

    if(level.var_be5dd4426af70bdb <= 0) {
      function_41000f6047304b2f(level.galileo_patrol_start_point);
    } else {
      level callback::add("on_round_start", &function_ab308d0c726769cb);
    }
  }

  utility::registersharedfunc(#"zombie_galileo", #"hash_f0c370d2420ed3ea", &function_41000f6047304b2f);
  utility::registersharedfunc(#"zombie_galileo", #"hash_688117f2993e46d5", &function_9ef61d02f0ae16dc);
  utility::registersharedfunc(#"zombie_galileo", #"teleport_to_location", &function_84919f8f8db67077);
  utility::registersharedfunc(#"zombie_galileo", #"hash_84d9b1d8224b6870", &function_ab308d0c726769cb);
  utility::registersharedfunc(#"zombie_galileo", #"hash_830823cb567739ec", &function_32198e882f4aae0d);
  level callback::add("galileo_check_origin_is_valid", &function_9d849cdf75a1997b);
}

function function_d5d6e1b510003db0() {
  var_9641111602ff6595 = function_9ef61d02f0ae16dc();
  function_41000f6047304b2f(var_9641111602ff6595);
}

function function_41000f6047304b2f(var_9641111602ff6595, var_14329f8e9c8c9011) {
  origin = var_9641111602ff6595.origin;
  galileo = agent_manager::spawn_agent("zombie_galileo", origin);

  if(var_14329f8e9c8c9011) {
    galileo zm_cleanup_manager::function_5a0d7d59f7c4fafd(var_14329f8e9c8c9011);
  }

  if(isDefined(galileo)) {
    galileo.var_825b17c932865df = 1;
    galileo.var_15598d8e493afe88 = 1;
    galileo.ignore_enemy_count = 1;
    galileo.var_1dee334bf7b8a2d9 = 1;
    galileo zombie_galileo::function_edc21fcd9fbe00bf(0.35);
    galileo val::set("galileo", "ignore_cleanup", 1);
    galileo val::set("galileo", "allow_dismember", 0);
    galileo callback::add("on_zombie_ai_killed", &function_60126efbf44e5b4c);
    galileo callback::add("on_galileo_power_on", &on_galileo_power_on);
    galileo callback::add("on_galileo_power_off", &on_galileo_power_off);
    galileo function_32198e882f4aae0d();
    galileo zombie_galileo::DEPLOY(var_9641111602ff6595);
    galileo thread function_ce8228aa57e81805();

    if(!isDefined(level.var_e8893f9b0f558ccf)) {
      level.var_e8893f9b0f558ccf = [];
    }

    level.var_e8893f9b0f558ccf[level.var_e8893f9b0f558ccf.size] = galileo;
  }

  level callback::remove("on_round_start", &function_ab308d0c726769cb);

  if(!getdvarint(@ "hash_3a9ff30b9c2ea1f1", 0)) {
    return galileo;
  } else {
    level thread function_c0fc9c469720e185();
    level thread function_b61fd371f8175760(galileo);
    level.var_37401c80961cea2b = 1;
    level.var_2f39dab6de1e397d.galileo = galileo;
  }

  return galileo;
}

function private function_ce8228aa57e81805() {
  level endon(#"game_ended");
  self endon(#"death");
  utility::flag_wait("scriptables_ready");

  if(self isscriptable()) {
    utility::function_7c10ea82c1e305b8(#"teleport", #"out");
  }
}

function private function_def1423c2f1eb0d7(params) {
  foreach(galileo in level.var_e8893f9b0f558ccf) {
    galileo zombie_galileo::function_1b18ce7f09f20116();
    galileo function_32198e882f4aae0d();
  }
}

function private function_32198e882f4aae0d() {
  roundnumber = zm_round_logic::function_c00961f92fc28240();

  if(roundnumber >= 51 && !zombie_galileo::function_7521809d2a4f433d()) {
    self.var_d8be4c909dc9fbb9 = 1;
    zombie_galileo::toggle_enraged(1);
    zombie_galileo::function_edc21fcd9fbe00bf(0.001);
    thread function_78ccce338f84dc5c();
  }
}

function private function_78ccce338f84dc5c() {
  self notify(#"hash_598860b9e74f4669");
  self endon(#"hash_598860b9e74f4669");
  self endon(#"death");

  while(true) {
    wait 1;

    if(self.teleporting) {
      continue;
    }

    var_f43eb6e734c44585 = [];
    var_47cfa19454838a7a = 0;

    foreach(player in level.players) {
      if(namespace_af5a2e4a7277c1d::function_f37cfdf04b932a03(player, 1)) {
        if(distancesquared(player.origin, self.origin) < 4000000) {
          var_47cfa19454838a7a = 1;
        }

        var_f43eb6e734c44585[var_f43eb6e734c44585.size] = player;
      }
    }

    if(var_f43eb6e734c44585.size == 0 || var_47cfa19454838a7a) {
      continue;
    }

    target_player = utility::array_random(var_f43eb6e734c44585);

    if(function_dbc073cab2b3231e() == target_player function_dbc073cab2b3231e()) {
      continue;
    }

    var_c8958b5f22742811 = function_ab2fa359b9cc3c20(target_player.origin, 1500);

    if(var_c8958b5f22742811.size > 0) {
      var_5fb4fe43f49ba675 = getclosestpointonnavmesh(utility::array_random(var_c8958b5f22742811).origin);
    } else {
      var_5fb4fe43f49ba675 = utility::function_7afe366c29a77c34(target_player.origin, 1500);
    }

    if(var_5fb4fe43f49ba675) {
      thread zombie_galileo::function_84919f8f8db67077(var_5fb4fe43f49ba675);
    }
  }
}

function private function_dbc073cab2b3231e() {
  var_8c4fe62d01999d1e = zone_manager::get_current_zone();

  if(var_8c4fe62d01999d1e.zone_name) {
    return issubstr(var_8c4fe62d01999d1e.zone_name, "zone_temple");
  }

  return 0;
}

function private function_ab2fa359b9cc3c20(v_pos, n_radius) {
  a_points = [];
  var_7ae605d773736268 = squared(n_radius);
  var_5a6abddbc60299d2 = level.galileo_patrol_start_point;

  while(isDefined(var_5a6abddbc60299d2)) {
    if(isvector(var_5a6abddbc60299d2.origin) && distancesquared(v_pos, var_5a6abddbc60299d2.origin) < var_7ae605d773736268) {
      a_points[a_points.size] = var_5a6abddbc60299d2;
    }

    var_5a6abddbc60299d2 = var_5a6abddbc60299d2.next;

    if(var_5a6abddbc60299d2.var_22393bb0b1ab40c0) {
      break;
    }
  }

  return a_points;
}

function private function_7a4767b8a0311bc2() {
  var_5a6abddbc60299d2 = level.galileo_patrol_start_point;
  var_14dd45c5700cf4b3 = undefined;
  var_9e8400b810372b0e = 99999999;

  while(isDefined(var_5a6abddbc60299d2)) {
    if(isvector(var_5a6abddbc60299d2.origin) && self isposreachable(var_5a6abddbc60299d2.origin)) {
      dist_sq = distancesquared(self.origin, var_5a6abddbc60299d2.origin);

      if(dist_sq < var_9e8400b810372b0e) {
        var_9e8400b810372b0e = dist_sq;
        var_14dd45c5700cf4b3 = var_5a6abddbc60299d2;
      }
    }

    var_5a6abddbc60299d2 = var_5a6abddbc60299d2.next;

    if(var_5a6abddbc60299d2.var_22393bb0b1ab40c0) {
      break;
    }
  }

  return var_14dd45c5700cf4b3;
}

function function_ab308d0c726769cb(params) {
  if(level.var_be5dd4426af70bdb <= 0 || level.var_1d953479281b9661 <= 0) {
    level callback::remove("on_zombie_ai_killed", &function_7b7eac4dbaa2994);
    function_d5d6e1b510003db0();
  }

  level.var_be5dd4426af70bdb--;
  zm_quest::function_4eefe6de31f5ddab(#"ruby_wwq", #"hash_9869962050276745", level.var_be5dd4426af70bdb);
}

function private function_60126efbf44e5b4c(params) {
  if(!utility::flag("galileo_first_kill_vo_played") && !isDefined(level.var_53d1f22abed2d7bc.var_42965453ccff4b8)) {
    params.eattacker thread function_d2fd823add90168b();
  }

  level.var_be5dd4426af70bdb = self.var_b2712afddb13f3a4 ?? 1;
  zm_quest::function_4eefe6de31f5ddab(#"ruby_wwq", #"hash_9869962050276745", level.var_be5dd4426af70bdb);

  if(level.var_be5dd4426af70bdb > 1) {
    level.var_1d953479281b9661 = level.var_be5dd4426af70bdb * 38 * (level.players.size ?? 1);

    if(!level callback::exists("on_zombie_ai_killed", &function_7b7eac4dbaa2994)) {
      level callback::add("on_zombie_ai_killed", &function_7b7eac4dbaa2994);
    }
  }

  callback::remove("on_zombie_ai_killed", &function_60126efbf44e5b4c);
  callback::remove("on_galileo_power_on", &on_galileo_power_on);
  callback::remove("on_galileo_power_off", &on_galileo_power_off);

  if(!callback::exists("on_round_start", &function_ab308d0c726769cb)) {
    level callback::add("on_round_start", &function_ab308d0c726769cb);
  }

  level.var_e8893f9b0f558ccf = arrayremove(level.var_e8893f9b0f558ccf, self);

  if(isDefined(level.var_53d1f22abed2d7bc)) {
    level.var_53d1f22abed2d7bc.oscar = undefined;
  }

  if(isDefined(level.var_2f39dab6de1e397d.galileo)) {
    level.var_2f39dab6de1e397d.galileo = undefined;
  }

  if(utility::flag("ruby_wwq_complete") && !utility::flag("mq_directed_platform_clue_heard")) {
    thread zm_quest::update_guidance(undefined, #"hash_7364a14bf3558dcf", #"oscar_return");
  }

  spawnoptions = common_item::function_b5f9898fe07a29f9(self);
  itembundle = getscriptbundle(%"hash_5b85de4a6165089f");
  common_item::function_61c2c0251e742ffd(itembundle, 350, spawnoptions);
}

function function_d2fd823add90168b() {
  self endon(#"disconnect");
  level utility::flag_set("galileo_first_kill_vo_played");
  wait 2;
  var_db75d3de862ce072 = zm_vo::function_8c1a12974bd11f01(#"hash_faf7106948d5a1e6");

  if(!var_db75d3de862ce072) {
    level utility::flag_clear("galileo_first_kill_vo_played");
  }
}

function function_b7fa26641ae94e30(params) {
  if(self) {
    thread zombie_galileo::power_off(params);
  }
}

function private on_galileo_power_on(params) {
  if(self.interact) {
    self.interact delete();
    self.interact = undefined;
  }
}

function private on_galileo_power_off(params) {
  if(params.var_ae4bd309c6ebf19c) {
    if(self.interact) {
      self.interact delete();
      self.interact = undefined;
    }

    self.interact = spawn("script_origin", self gettagorigin("j_spine4"));
    self.interact.owner = self;
    interaction::register_interact(self.interact, params.radius, params.var_ae4bd309c6ebf19c);
  }
}

function private function_7b7eac4dbaa2994(params) {
  if(!self.ignore_enemy_count && isPlayer(params.eattacker)) {
    level.var_1d953479281b9661--;
  }
}

function private function_b61fd371f8175760(galileo) {
  self notify(#"hash_9cdc0113bbfa4190");
  self endon(#"hash_9cdc0113bbfa4190");
  level endon(#"game_ended");
  level endon(#"hash_4dcd6056cdafdec3");
  level utility::flag_wait("ruby_mq_platform_value_set");
  wait 1;

  if(!utility::flag("ruby_mq_key_picked")) {
    namespace_43a44122837a58c7::function_4ef47d3c5c627fb6();
  }

  while(true) {
    if(isalive(galileo) && !utility::flag("zm_vote_active") && !utility::flag("exfil_active")) {
      roundnumber = zm_round_logic::function_c00961f92fc28240();

      if(galileo.var_532281f137d49f48 && roundnumber >= 10 && roundnumber <= 50) {
        function_a6115a9f063da938(galileo);
      } else if(roundnumber >= 51) {
        function_a694ffa6517cd091(galileo);
      }
    }

    if(!isalive(galileo)) {
      return;
    }

    wait randomintrange(15, 20);

    if(utility::flag("ruby_mq_platform_moved")) {
      level notify(#"hash_4dcd6056cdafdec3");
      return;
    }
  }
}

function function_a6115a9f063da938(galileo) {
  var_c9dc6aa38277e8d = level.var_2f39dab6de1e397d.var_483e904399b9c1eb[0];
  var_f4c7684a0536f637 = level.var_2f39dab6de1e397d.var_483e904399b9c1eb[1];
  var_84cc3a3e708b6276 = level.var_2f39dab6de1e397d.var_483e904399b9c1eb[2];
  roundnumber = zm_round_logic::function_c00961f92fc28240();

  if(isalive(galileo) && galileo.var_532281f137d49f48 && roundnumber >= 10) {
    wait 8;

    if(!isalive(galileo) || !galileo.var_532281f137d49f48 || utility::flag("exfil_active")) {
      return;
    }

    if(!level utility::flag("mq_galileo_vo_kill")) {
      level utility::flag_set("mq_galileo_vo_kill");
      level thread function_1afde4997168936d(galileo);
    }

    var_f10f8d2f56ee53e4 = function_b10814adb5fd8fa3(var_c9dc6aa38277e8d);
    var_f10f902f56ee5a7d = function_b10814adb5fd8fa3(var_f4c7684a0536f637);
    var_f10f8f2f56ee584a = function_b10814adb5fd8fa3(var_84cc3a3e708b6276);

    if(!utility::flag("mq_galileo_clue_audio_1")) {
      level utility::flag_set("mq_galileo_clue_audio_1");
      galileo dialogue::say("dx_zm_rumn_1ftc_gali_rm1vra1ln1");

      if(!isalive(galileo) || !galileo.var_532281f137d49f48 || utility::flag("exfil_active")) {
        return;
      }

      galileo dialogue::say("dx_zm_rumn_1ftc_gali_rm1vra1ln2", undefined, undefined, undefined, 1);

      if(!isalive(galileo) || !galileo.var_532281f137d49f48 || utility::flag("exfil_active")) {
        return;
      }

      galileo dialogue::say("dx_zm_rumn_1ftc_gav1_rm1vra1ln3", undefined, undefined, undefined, 1);
      wait 15;

      if(!isalive(galileo) || !galileo.var_532281f137d49f48 || utility::flag("exfil_active")) {
        return;
      }
    }

    if(!utility::flag("mq_galileo_clue_audio_2")) {
      level utility::flag_set("mq_galileo_clue_audio_2");
      galileo dialogue::say("dx_zm_rumn_1ftc_gali_rm1vra2ln1", undefined, undefined, undefined, 1);

      if(!isalive(galileo) || !galileo.var_532281f137d49f48 || utility::flag("exfil_active")) {
        return;
      }

      galileo dialogue::say("dx_zm_rumn_1ftc_gali_rm1vra2ln2", undefined, undefined, undefined, 1);

      if(!isalive(galileo) || !galileo.var_532281f137d49f48 || utility::flag("exfil_active")) {
        return;
      }

      galileo dialogue::say("dx_zm_rumn_1ftc_gav2_rm1vra2ln3", undefined, undefined, undefined, 1);
      wait 15;

      if(!isalive(galileo) || !galileo.var_532281f137d49f48 || utility::flag("exfil_active")) {
        return;
      }
    }

    if(!utility::flag("mq_galileo_clue_audio_3")) {
      level utility::flag_set("mq_galileo_clue_audio_3");
      galileo dialogue::say("dx_zm_rumn_1ftc_gali_rm1vra3ln1", undefined, undefined, undefined, 1);

      if(!isalive(galileo) || !galileo.var_532281f137d49f48 || utility::flag("exfil_active")) {
        return;
      }

      galileo dialogue::say("dx_zm_rumn_1ftc_gali_rm1vra3ln2", undefined, undefined, undefined, 1);

      if(!isalive(galileo) || !galileo.var_532281f137d49f48 || utility::flag("exfil_active")) {
        return;
      }

      galileo dialogue::say("dx_zm_rumn_1ftc_gav3_rm1vra3ln3", undefined, undefined, undefined, 1);
      wait 15;

      if(!isalive(galileo) || !galileo.var_532281f137d49f48 || utility::flag("exfil_active")) {
        return;
      }
    }

    if(!utility::flag("mq_galileo_clue_audio_4")) {
      level utility::flag_set("mq_galileo_clue_audio_4");
      galileo dialogue::say("dx_zm_rumn_1ftc_gali_rm1vra4ln1", undefined, undefined, undefined, 1);

      if(!isalive(galileo) || !galileo.var_532281f137d49f48 || utility::flag("exfil_active")) {
        function_c0fc9c469720e185();
        return;
      }

      galileo dialogue::say("dx_zm_rumn_1ftc_gali_rm1vra4ln2", undefined, undefined, undefined, 1);

      if(!isalive(galileo) || !galileo.var_532281f137d49f48 || utility::flag("exfil_active")) {
        function_c0fc9c469720e185();
        return;
      }

      galileo dialogue::say("dx_zm_rumn_1ftc_thur_rm1vra4ln3", undefined, undefined, undefined, 1);

      if(!isalive(galileo) || !galileo.var_532281f137d49f48 || utility::flag("exfil_active")) {
        function_c0fc9c469720e185();
        return;
      }

      galileo thread dialogue::say(var_f10f8d2f56ee53e4);
      wait 1;

      if(!isalive(galileo) || !galileo.var_532281f137d49f48 || utility::flag("exfil_active")) {
        function_c0fc9c469720e185();
        return;
      }

      galileo thread dialogue::say(var_f10f902f56ee5a7d);
      wait 1;

      if(!isalive(galileo) || !galileo.var_532281f137d49f48 || utility::flag("exfil_active")) {
        function_c0fc9c469720e185();
        return;
      }

      galileo thread dialogue::say(var_f10f8f2f56ee584a);

      if(isDefined(galileo)) {
        var_a973697b8fe90e80 = getplayersinradius(galileo.origin, 1200);

        if(var_a973697b8fe90e80.size >= 1 && !utility::flag("mq_directed_platform_clue_heard")) {
          level utility::flag_set("mq_directed_platform_clue_heard");
          namespace_43a44122837a58c7::function_4ef47d3c5c627fb6();
        }
      }

      function_c0fc9c469720e185();
      wait 1;
    }

    return;
  }

  if(isDefined(galileo) && galileo.var_532281f137d49f48 == 0 && roundnumber >= 10) {
    galileo thread dialogue::stop_dialogue();
    return;
  }

  galileo thread dialogue::stop_dialogue();
}

function function_c0fc9c469720e185() {
  level utility::flag_clear("mq_galileo_clue_audio_1");
  level utility::flag_clear("mq_galileo_clue_audio_2");
  level utility::flag_clear("mq_galileo_clue_audio_3");
  level utility::flag_clear("mq_galileo_clue_audio_4");
}

function function_a694ffa6517cd091(galileo) {
  var_c9dc6aa38277e8d = level.var_2f39dab6de1e397d.var_483e904399b9c1eb[0];
  var_f4c7684a0536f637 = level.var_2f39dab6de1e397d.var_483e904399b9c1eb[1];
  var_84cc3a3e708b6276 = level.var_2f39dab6de1e397d.var_483e904399b9c1eb[2];
  roundnumber = zm_round_logic::function_c00961f92fc28240();

  if(isalive(galileo) && roundnumber >= 51) {
    wait 8;

    if(!isalive(galileo) || utility::flag("exfil_active")) {
      return;
    }

    if(!level utility::flag("mq_galileo_vo_kill")) {
      level utility::flag_set("mq_galileo_vo_kill");
      level thread function_1afde4997168936d(galileo);
    }

    var_f10f8d2f56ee53e4 = function_b10814adb5fd8fa3(var_c9dc6aa38277e8d);
    var_f10f902f56ee5a7d = function_b10814adb5fd8fa3(var_f4c7684a0536f637);
    var_f10f8f2f56ee584a = function_b10814adb5fd8fa3(var_84cc3a3e708b6276);
    galileo dialogue::say("dx_zm_rumn_1ftc_gali_rm1vra1ln1");

    if(!isalive(galileo) || utility::flag("exfil_active")) {
      return;
    }

    galileo dialogue::say("dx_zm_rumn_1ftc_gali_rm1vra1ln2", undefined, undefined, undefined, 1);

    if(!isalive(galileo) || utility::flag("exfil_active")) {
      return;
    }

    galileo dialogue::say("dx_zm_rumn_1ftc_gav1_rm1vra1ln3", undefined, undefined, undefined, 1);
    wait 25;

    if(!isalive(galileo) || utility::flag("exfil_active")) {
      return;
    }

    galileo dialogue::say("dx_zm_rumn_1ftc_gali_rm1vra2ln1", undefined, undefined, undefined, 1);

    if(!isalive(galileo) || utility::flag("exfil_active")) {
      return;
    }

    galileo dialogue::say("dx_zm_rumn_1ftc_gali_rm1vra2ln2", undefined, undefined, undefined, 1);

    if(!isalive(galileo) || utility::flag("exfil_active")) {
      return;
    }

    galileo dialogue::say("dx_zm_rumn_1ftc_gav2_rm1vra2ln3", undefined, undefined, undefined, 1);
    wait 25;

    if(!isalive(galileo) || utility::flag("exfil_active")) {
      return;
    }

    galileo dialogue::say("dx_zm_rumn_1ftc_gali_rm1vra3ln1", undefined, undefined, undefined, 1);

    if(!isalive(galileo) || utility::flag("exfil_active")) {
      return;
    }

    galileo dialogue::say("dx_zm_rumn_1ftc_gali_rm1vra3ln2", undefined, undefined, undefined, 1);

    if(!isalive(galileo) || utility::flag("exfil_active")) {
      return;
    }

    galileo dialogue::say("dx_zm_rumn_1ftc_gav3_rm1vra3ln3", undefined, undefined, undefined, 1);
    wait 25;

    if(!isalive(galileo) || utility::flag("exfil_active")) {
      return;
    }

    galileo dialogue::say("dx_zm_rumn_1ftc_gali_rm1vra4ln1", undefined, undefined, undefined, 1);

    if(!isalive(galileo) || utility::flag("exfil_active")) {
      return;
    }

    galileo dialogue::say("dx_zm_rumn_1ftc_gali_rm1vra4ln2", undefined, undefined, undefined, 1);

    if(!isalive(galileo) || utility::flag("exfil_active")) {
      return;
    }

    galileo dialogue::say("dx_zm_rumn_1ftc_thur_rm1vra4ln3", undefined, undefined, undefined, 1);

    if(!isalive(galileo) || utility::flag("exfil_active")) {
      return;
    }

    var_c9dc6aa38277e8d = level.var_2f39dab6de1e397d.var_483e904399b9c1eb[0];
    var_f10f8d2f56ee53e4 = function_b10814adb5fd8fa3(var_c9dc6aa38277e8d);

    if(isDefined(var_f10f8d2f56ee53e4)) {
      galileo thread dialogue::say(var_f10f8d2f56ee53e4);
      wait 1;
    }

    if(!isalive(galileo) || utility::flag("exfil_active")) {
      return;
    }

    var_f4c7684a0536f637 = level.var_2f39dab6de1e397d.var_483e904399b9c1eb[1];
    var_f10f902f56ee5a7d = function_b10814adb5fd8fa3(var_f4c7684a0536f637);

    if(isDefined(var_f10f902f56ee5a7d)) {
      galileo thread dialogue::say(var_f10f902f56ee5a7d);
      wait 1;
    }

    if(!isalive(galileo) || utility::flag("exfil_active")) {
      return;
    }

    var_84cc3a3e708b6276 = level.var_2f39dab6de1e397d.var_483e904399b9c1eb[2];
    var_f10f8f2f56ee584a = function_b10814adb5fd8fa3(var_84cc3a3e708b6276);

    if(isDefined(var_f10f8f2f56ee584a)) {
      galileo thread dialogue::say(var_f10f8f2f56ee584a);
      wait 1;
    }

    return;
  }

  if(!isalive(galileo)) {
    galileo thread dialogue::stop_dialogue();
  }
}

function private function_1afde4997168936d(galileo) {
  self notify(#"hash_dc8665250da3f051");
  self endon(#"hash_dc8665250da3f051");
  level endon(#"game_ended");
  level endon(#"hash_4dcd6056cdafdec3");

  while(true) {
    if(isDefined(galileo) && galileo.var_532281f137d49f48 == 0) {
      galileo thread dialogue::stop_dialogue();
      level utility::flag_clear("mq_galileo_vo_kill");
      return;
    }

    waitframe();
  }
}

function function_b10814adb5fd8fa3(var_51975fe7144b5f7b) {
  if(isDefined(var_51975fe7144b5f7b)) {
    switch (var_51975fe7144b5f7b) {
      case 1:
        return #"hash_3d0a96eda419cba9";
      case 2:
        return #"hash_3d0a93eda419c690";
      case 3:
        return #"hash_3d0a94eda419c843";
      case 4:
        return #"hash_3d0a99eda419d0c2";
      case 5:
        return #"hash_3d0a97eda419cd5c";
      case 6:
        return #"hash_3d0a9aeda419d275";
      case 7:
        return #"hash_3d0a98eda419cf0f";
      case 8:
        return #"hash_3d0a9deda419d78e";
    }
  }
}

function function_84919f8f8db67077(location, var_783f480cd479fcb8 = 1) {
  if(var_783f480cd479fcb8 || !zombie_galileo::is_in_combat()) {
    thread zombie_galileo::function_84919f8f8db67077(location);
  }
}

function function_9d849cdf75a1997b(origin) {
  if(isvector(origin)) {
    zone_struct = zone_manager::function_90e5c3e2272b0130(origin);
    return zone_struct.is_enabled;
  }

  return 0;
}

function function_9ef61d02f0ae16dc() {
  assert(isDefined(level.galileo_patrol_start_point));
  var_9641111602ff6595 = level.galileo_patrol_start_point;
  var_5a01409ad9f316ac = [];
  var_5e10d8f0c7b256b0 = [];

  while(isDefined(var_9641111602ff6595)) {
    var_8fd4780101261e9a = 1;
    var_66a2470026e45586 = 1;

    if(isvector(var_9641111602ff6595.origin)) {
      zone_struct = zone_manager::function_90e5c3e2272b0130(var_9641111602ff6595.origin);
      var_215a1f8a5989e55f = zone_struct.is_enabled;

      if(var_215a1f8a5989e55f) {
        foreach(player in level.players) {
          if(var_8fd4780101261e9a && distance2dsquared(player.origin, var_9641111602ff6595.origin) < 6250000) {
            var_8fd4780101261e9a = 0;
            continue;
          }

          if(var_66a2470026e45586 && sighttracepassed(player getEye(), var_9641111602ff6595.origin, 0, undefined)) {
            var_66a2470026e45586 = 0;
          }
        }

        if(var_8fd4780101261e9a) {
          var_5a01409ad9f316ac[var_5a01409ad9f316ac.size] = var_9641111602ff6595;
        }

        if(var_66a2470026e45586) {
          var_5e10d8f0c7b256b0[var_5e10d8f0c7b256b0.size] = var_9641111602ff6595;
        }
      }
    }

    var_9641111602ff6595 = var_9641111602ff6595.next;

    if(var_9641111602ff6595.var_22393bb0b1ab40c0) {
      break;
    }
  }

  if(var_5a01409ad9f316ac.size > 0) {
    return utility::array_random(var_5a01409ad9f316ac);
  } else if(var_5e10d8f0c7b256b0.size > 0) {
    return utility::array_random(var_5e10d8f0c7b256b0);
  }

  return level.galileo_patrol_start_point;
}

function private function_da2d5773efbd7a15(params) {
  level endon(#"game_ended");

  if(!utility::flag("galileo_drone_first_kill_vo_played") && isPlayer(params.eattacker)) {
    level utility::flag_set("galileo_drone_first_kill_vo_played");
    var_db75d3de862ce072 = params.eattacker zm_vo::function_8c1a12974bd11f01(#"hash_2915a7574f258927", #"bc_flavor_player_positive");

    if(var_db75d3de862ce072) {
      level callback::remove("on_galileo_drone_killed", &function_da2d5773efbd7a15);
      return;
    }

    level utility::flag_clear("galileo_drone_first_kill_vo_played");
  }
}

function private function_effd78cc53889141() {
  devgui::function_9082edeb5db93280("<dev string:x54>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x5e>", "<dev string:x6c>", &function_a8360604e6ff5e9b);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x80>", "<dev string:x95>", &function_e47be501e3a280d7);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xab>", "<dev string:xd2>", &function_b13aafbdec986856);
  devgui::function_77df7fe7dd273e10();
}

function private function_a8360604e6ff5e9b() {
  function_41000f6047304b2f(level.galileo_patrol_start_point);
}

function private function_e47be501e3a280d7() {
  function_d5d6e1b510003db0();
}

function private function_b13aafbdec986856() {
  if(level.var_afcc446bfb264ca7) {
    params = spawnStruct();
    params.var_ae4bd309c6ebf19c = &function_fd7676d344336f48;
    params.radius = 64;
    level.var_afcc446bfb264ca7 function_b7fa26641ae94e30(params);
  }
}

function private function_fd7676d344336f48(player) {
  galileo = self.owner;
  var_afdb8b8004a4da94 = getscriptbundle("<dev string:xfe>");
  spawnoptions = common_item::function_f5dfaa3bbdf99a33(galileo.origin, galileo.origin + (0, 0, 70));
  spawnoptions.var_fd47e835523b473f = 1;
  item_weapon::function_b960bc85ea91de14(var_afdb8b8004a4da94, spawnoptions);
  self delete();
}

# /