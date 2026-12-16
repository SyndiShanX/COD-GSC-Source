/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_404639602411b94b.gsc
**********************************************/

#using scripts\mp\zm\systems\zm_save.gsc;
#using script_21a04df18edbd7c9;
#using script_26449e17ccb5e71b;
#using script_27f04264fa1bb0cd;
#using script_31ee2a173f3499b7;
#using script_380ce71bf263d28b;
#using scripts\mp\common\field_upgrades\field_upgrades.gsc;
#using script_3d91366b290e8832;
#using script_407972ed40797fe5;
#using script_44d041e3f6378fc4;
#using script_451a85c4240fcc59;
#using script_456cc4da5869140b;
#using script_4ce55cfc81c444ad;
#using script_5151aa1c43d055dc;
#using script_5441a11286579ddc;
#using script_54a05cbb2455bc6f;
#using script_678806a161fee2b3;
#using script_7390fc30ef0c4bdc;
#using script_75994df35243cb2a;
#using script_764cab28b23ab290;
#using script_778531fe28c80026;
#using script_7c5632db7555b4f5;
#using script_fb7329659c768f6;
#using scripts\anim\dialogue;
#using scripts\common\callbacks;
#using scripts\common\damage_effects;
#using scripts\common\ui;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\weapon;
#using scripts\mp\damage;
#using scripts\mp\juggernaut;
#using scripts\mp\laststand;
#using scripts\mp\matchdata;
#using scripts\mp\playerstats_interface;

#namespace ztron_player;

function init() {
  level callback::add(#"player_connect", &onplayerconnect);
  level callback::add(#"player_spawned", &onplayerspawned);
  level callback::add(#"player_disconnect", &onplayerdisconnect);
  level callback::add(#"player_laststand", &onplayerlaststand);
  level callback::add("onEnterVehicle", &onplayerentervehicle);
  level callback::add("onExitVehicle", &function_97288f7c45162af2);
  level callback::add(#"stance_changed_post", &function_1c41da54dd8820c0);
  level callback::add(#"player_death", &onplayerdeath);
  ui::lui_registercallback("versus_done", &function_cf19e94b24424278);
  ui::lui_registercallback("ztron_enable_crab_tutorial_update", &function_563416d80c6ff24c);
  ui::lui_registercallback("ztron_enable_pickup_dialogue", &function_fb2c163041df7e1);
  ui::lui_registercallback("ztron_enable_text_bubble", &function_b151c4988a72eee);
  ui::lui_registercallback("ztron_enable_alternative_field_upgrade_mapping", &function_5cce32fbd37324a9);
  ui::lui_registercallback("end_game", &function_f462e5f9238d0f94);
  utility::registersharedfunc(#"damage", #"hash_b78ec0f2ad4cfbe1", &function_4fb500e9e444152a);
  utility::registersharedfunc(#"player", #"hash_9bc79685259c8dd2", &function_abb0ee7d4cad2339);
  level.var_c998633bab11f3f8 = 1;

  if(isDefined(level.ztron.var_bc0c5e47155ba997)) {
    level.callbackplayerdamage = level.ztron.var_bc0c5e47155ba997;
  }

  level.var_a44ba6c01eac941 = &function_bea9caf67da14a3e;
  namespace_c6844df2197438db::function_4ac735395b173fe("ztron_player_shield_start", "evt_ztron_player_shield_start");
  namespace_c6844df2197438db::function_4ac735395b173fe("ztron_player_shield_full", "evt_ztron_player_shield_full");
  namespace_c6844df2197438db::function_4ac735395b173fe("ztron_player_shield_half", "evt_ztron_player_shield_half");
  namespace_c6844df2197438db::function_4ac735395b173fe("ztron_player_shield_stop", "evt_ztron_player_shield_stop");
  namespace_c6844df2197438db::function_4ac735395b173fe("ztron_ragdoll_launched", "zmb_ragdoll_launched");
  namespace_c6844df2197438db::function_4ac735395b173fe("ztron_playerNovaPoisonedOS", "zmb_ragdoll_launched");
  namespace_c6844df2197438db::function_4ac735395b173fe("ztron_playerSpeedFeetOS", "zmb_ragdoll_launched");
  namespace_c6844df2197438db::function_4ac735395b173fe("ztron_player_death", "evt_ztron_player_death");
  namespace_c6844df2197438db::function_4ac735395b173fe("ztron_player_respawn", "evt_ztron_player_spawn");
  namespace_c6844df2197438db::function_4ac735395b173fe("ztron_shield_break_OS", "evt_ztron_player_armor_break");
  namespace_c6844df2197438db::function_4ac735395b173fe("hallelujah", "collinfixme");
  disconnect_event_aggregator::function_11efe509aba577f7(&function_293f29891405519c);
  level.ztron.var_82559eefe1a83993 = ["super_tesla_storm", "super_mary_paris", "super_energy_mine", "super_dark_flare", "super_aether_shroud", "super_frost_blast"];
  level.ztron.var_f8dd7f00b18f4e69 = function_ec1db69b5bd19b83(level.ztron.var_82559eefe1a83993);
  level.ztron.var_6c96caea03d7b13c = [];

  foreach(super in level.ztron.var_f8dd7f00b18f4e69) {
    level.ztron.var_6c96caea03d7b13c[getxhash(super)] = super;
  }

  level.ztron.var_909f9ee392414e7 = [];
  level thread function_413ebd5b86bf447f();
  level.var_64b7737168df26be = createentitytypemask(["etype_ai"]);
}

function function_ec1db69b5bd19b83(var_46e262622714cf85) {
  var_4d3c5ccb5b397319 = [];

  foreach(superid in var_46e262622714cf85) {
    superbundle = field_upgrades::function_1fcc83f10e7752e5(superid);

    if(isDefined(superbundle)) {
      var_4d3c5ccb5b397319[var_4d3c5ccb5b397319.size] = superid;
    }
  }

  return var_4d3c5ccb5b397319;
}

function main() {
  self notify(#"hash_c9f28906aab5cf02");
  self endon(#"hash_c9f28906aab5cf02");
  level endon(#"ztron_game_is_over");
  level endon(#"ztron_game_reset");
  level.var_14cf8f3dc7322363 = 0;
  level utility::flag_wait_all("ztron_system_start");

  while(true) {
    waitframe();
    var_588a7d80c65d45f8 = gettime();
    aliveplayers = 0;

    foreach(player in level.players) {
      player namespace_bb872699c4855b6e::function_2fd5f74d7a2aaa60();
      player namespace_388683a08a841bc8::UpdateWeapon();

      if(player.birthtime + 500 > var_588a7d80c65d45f8) {
        continue;
      }

      if((!player.inlaststand || player.ztron.score.lives > 0 || player.ztron.var_c29d80b2517669ba || player.ztron.var_1978e4bc3fd889e7) && !player.ztron.dead) {
        aliveplayers++;
      }

      if(!player.inlaststand) {
        player function_ee029d5797912179();
        player namespace_bf36a39c10a995db::function_56cfc1fd654af986();
        player namespace_bf36a39c10a995db::function_4ccc2a210994178c();
      }
    }

    var_d05160ecdad98c5 = 0;

    if(namespace_609fd939f61b7ae1::function_4da200e9b8d58a3c() == 1) {
      var_d05160ecdad98c5 = 1;
    } else if(namespace_609fd939f61b7ae1::function_4da200e9b8d58a3c() == 5) {
      var_d05160ecdad98c5 = 0;
    } else if(namespace_609fd939f61b7ae1::function_4da200e9b8d58a3c() == 3) {
      if(isDefined(level.ztron.var_8a9067aa4cd65369) && level.ztron.var_8a9067aa4cd65369.var_4eaf327a7cf50e64) {
        var_d05160ecdad98c5 = 1;
      }
    }

    if(aliveplayers == 0 && var_d05160ecdad98c5) {
      level utility::flag_set("ztron_all_players_dead");
    }
  }
}

function function_413ebd5b86bf447f() {
  level endon(#"ztron_game_is_over");
  level waittill(#"hash_193c122758be0943");
  rejoin_utility::function_70467cdf042579e5(&function_dd1fa62b48800adb);
}

function function_4fb500e9e444152a() {
  return namespace_50e888b3bf11cfc3::function_4963ef31446ec8d9(self.ztron.var_a46fa357ac82e4a);
}

function function_abb0ee7d4cad2339() {
  currentpos = self.origin;

  if(isDefined(self.ztron.vehicle)) {
    currentpos = self.ztron.vehicle.origin;
  }

  if(namespace_609fd939f61b7ae1::function_4da200e9b8d58a3c() == 1 && isDefined(level.ztron.var_9b6f9b0f3846ad94)) {
    currentarena = level.ztron.arenas[level.ztron.currentarena];
    spot = currentarena namespace_e8cf454f51a4286b::function_8c2aa5e7037af31c(currentpos);
    currentpos = spot.origin;
  } else if(namespace_609fd939f61b7ae1::function_4da200e9b8d58a3c() == 5 && isDefined(level.ztron.slayer.var_9b6f9b0f3846ad94)) {
    spot = level.ztron.slayer.var_9b6f9b0f3846ad94.var_ebbd3c542b7f25e0[randomint(level.ztron.slayer.var_9b6f9b0f3846ad94.var_ebbd3c542b7f25e0.size)];
    currentpos = spot.origin;
  }

  return currentpos;
}

function function_eca1101cf19ba4d1(startorigin) {
  self endon(#"disconnect");

  while(isalive(self)) {
    if(distance2d(startorigin, self.origin) > 16) {
      break;
    }

    wait 1;
  }

  self notify(#"player_moved_after_hot_join");
}

function function_791dcf0ce4bf51e7() {
  if(isbot(self)) {
    return true;
  }

  return istrue(self.versusdone);
}

function private function_92dd64e788a3774e(time) {
  self endon(#"disconnect");
  timerms = time * 1000;
  start_time = gettime();

  while(true) {
    if(function_791dcf0ce4bf51e7() || gettime() >= start_time + timerms) {
      utility::ent_flag_set("loading_screen_over");
      break;
    }

    wait 1;
  }
}

function private onplayerdisconnect(params) {
  namespace_bb872699c4855b6e::function_8b4ad31227c8bfdf(self);

  if(namespace_5dacfe5e65973b06::function_baf22e7b5779b533(self)) {
    level.ztron.var_909f9ee392414e7 = arrayremove(level.ztron.var_909f9ee392414e7, self getentitynumber());
  }
}

function private onplayerconnect(params) {
  self.var_3ed25ea600729b93 = 1;

  if(!level.ztron.var_f9695c78a52e9ef8 && !level.var_40ae21600d471de7) {
    level.var_40ae21600d471de7 = 1;

    if(!isDefined(level.ztron.var_223d652672c39c36)) {
      level.ztron.var_223d652672c39c36 = 1;
    }

    self waittill(#"spawned_player");
    val::set("ztron_player", "freezecontrols", 1);
    thread function_d2486f8c87b4c42c();
    thread function_92dd64e788a3774e(getdvarint(@ "hash_57a4ee29a59a7d8b", 120));
    utility::ent_flag_wait_or_timeout("loading_screen_over", getdvarint(@ "hash_57a4ee29a59a7d8b", 120));

    if(isDefined(self)) {
      val::reset("ztron_player", "freezecontrols");
    }

    if(isDefined(self) && self issplitscreenplayer()) {
      var_1f0d6d55fe7c62ec = self getothersplitscreenplayer();

      if(isDefined(var_1f0d6d55fe7c62ec)) {
        var_1f0d6d55fe7c62ec val::reset("ztron_player", "ignoreme");
      }
    }

    level zm_save::function_1f44a48caae2acbf();
    utility::flag_set("begin_ztron_logic");
  } else {
    self waittill(#"spawned_player");
    thread function_d2486f8c87b4c42c();
    thread function_eca1101cf19ba4d1(self.origin);
    thread function_92dd64e788a3774e(getdvarint(@ "hash_57a4ee29a59a7d8b", 120));
    val::set("ztron_player", "ignoreme", 1);
    var_7f3375288c5c43c8 = ["melee_swipe_start", "weapon_fired", "offhand_fired", "special_weapon_fired", "jump", "player_moved_after_hot_join", "loading_screen_over"];
    utility::waittill_any_in_array_or_timeout(var_7f3375288c5c43c8, 180);

    if(isDefined(self)) {
      val::reset("ztron_player", "ignoreme");
    }
  }

  if(!level.ztron.var_f9695c78a52e9ef8 && level.players.size > 1) {
    var_ca56cc6a29da597e = 0;

    foreach(player in level.players) {
      if(player function_791dcf0ce4bf51e7()) {
        var_ca56cc6a29da597e++;
      }
    }

    if(var_ca56cc6a29da597e >= level.players.size) {
      return;
    }

    namespace_a9612201fa22447e::function_37aad40e39a9fdfe("join_waiting");
    level.ztron.var_173a38989c2cb25f = 1;
    namespace_52aba2f352ef9408::fade_in(1, 1, 3);
    val::set("ztron_loading", "show_hud", 1);
  }
}

function private function_d2486f8c87b4c42c() {
  self notify(#"hash_b7af7bec159d24d");
  self endon(#"hash_b7af7bec159d24d");
  level endon(#"ztron_game_is_over");
  self endon(#"death_or_disconnect");
  namespace_52aba2f352ef9408::fade_out(1, 1);

  if(level utility::flag("ztron_screen_faded")) {
    level utility::flag_waitopen("ztron_screen_faded");
    namespace_52aba2f352ef9408::fade_in(1, 1);
    return;
  }

  namespace_52aba2f352ef9408::fade_in(1, 1);
}

function function_711470d3d1399644() {
  if(level utility::flag("ztron_game_is_over")) {
    return;
  }

  if(self.ztron.dead) {
    return;
  }

  if(!self.ztron.var_771d2734cee765da) {
    return;
  }

  if(self.ztron.var_a4c2f70bbc713f98) {
    return;
  }

  if(self.ztron.vehicle) {
    return;
  }

  return "ztron_player_indicator";
}

function function_ea6afe1c8551fed8() {
  if(!self.ztron.var_f2e745eaefae4418) {
    return;
  }

  if(self getscriptablehaspart(self.ztron.var_f2e745eaefae4418)) {
    self setscriptablepartstate(self.ztron.var_f2e745eaefae4418, "off");
  }

  self.ztron.var_f2e745eaefae4418 = undefined;
}

function private function_60d74279aa5c31bd() {
  fx = function_711470d3d1399644();

  if(!fx) {
    function_ea6afe1c8551fed8();
    return;
  }

  if(self.ztron.var_f2e745eaefae4418) {
    return;
  }

  if(self getscriptablehaspart(fx)) {
    self setscriptablepartstate(fx, "on");
    self.ztron.var_f2e745eaefae4418 = fx;
  }
}

function private function_f6db71bae46d1e49() {
  self notify(#"hash_45b386336013a970");
  self endon(#"hash_45b386336013a970");
  self endon(#"disconnect");

  if(!isDefined(self.ztron.var_771d2734cee765da)) {
    self.ztron.var_771d2734cee765da = 1;
  }

  while(true) {
    self waittill(#"luinotifyserver", message, value);

    if(!isDefined(message)) {
      continue;
    }

    if(message == "ztron_weapon_indicator_enabled") {
      self.ztron.var_771d2734cee765da = value == 1;
      function_60d74279aa5c31bd();
    }
  }
}

function private function_8cf68a360b7aa26() {
  self notify(#"hash_dcf3c31615f46917");
  self endon(#"hash_dcf3c31615f46917");
  self endon(#"disconnect");
  childthread function_f6db71bae46d1e49();

  if(!level.ztron.var_f9695c78a52e9ef8) {
    waitframe();
  }

  function_60d74279aa5c31bd();

  while(true) {
    msg = utility::waittill_any_return("topdown_camera_changed", "ztron_weapon_change_finish", "vehicle_enter", "vehicle_exit", "death", "ztron_game_is_over");
    function_60d74279aa5c31bd();

    if(msg == "death" || msg == "ztron_game_is_over") {
      break;
    }
  }
}

function private onplayerspawned(params) {
  namespace_5dacfe5e65973b06::function_104577d25effaff();

  if(isDefined(level.ztron.var_ed3d142da5d88117)) {
    self thread[[level.ztron.var_ed3d142da5d88117]]();
  }

  if(isDefined(level.ztron.var_e0684383d714e65b)) {
    self thread[[level.ztron.var_e0684383d714e65b]]();
  }

  self.ztron.var_54a4aec01fb5111a = gettime();

  if(!isbot(self)) {
    thread function_9855be5084f7f6c3();
    thread function_62470c5faf9288ea();
    thread function_a84cc50a4f098b04();
    thread function_6c7010d74540b1c1();
  }

  thread function_428442c6a62cf307();
  thread function_a7601f6b3e989c50();
  thread function_1208aaa17961a8c3();

  if(getdvarint(@ "hash_716ad7c0f79af650", 1) == 1) {
    thread function_8cf68a360b7aa26();
  }

  self setclientomnvar("ui_show_objectives_title_inrange_force_show", 1);
  self setclientomnvar("ui_omnvar_use_alternative_fx", 1);

  if(level.ztron.var_371903e5801e0e08) {
    namespace_5dacfe5e65973b06::function_9aa1bbdc9d266832(0);
  }

  self setclientomnvar("ui_ztron_is_highest_score", 0);

  if(!level.ztron.var_ae731d68b2dededc) {
    self.ztron.highestscore = playerstats_interface::getplayerstat("ztronPlayerStats", "highestScore", undefined, undefined, undefined, "zm");
  }

  if(!level.ztron.var_f9695c78a52e9ef8) {
    val::set("ztron_loading", "show_hud", 0);
  }

  self setclientomnvar("ui_ztron_disable_scoreboard", 1);
  namespace_a9612201fa22447e::function_d3d5fb2ecccb6e13();
  val::set("ztron_player", "prone", 0);

  if(getdvarint(@ "hash_84b84037c8997c2a", 0) == 1) {
    clientnum = self getplayerclientnum();
    entitynum = self getentitynumber();

    logstring("<dev string:x24>" + self.name + "<dev string:x50>" + clientnum + "<dev string:x5c>" + entitynum);
  }

  thread function_7d06fc830e0ee9a7();
}

function private function_7d06fc830e0ee9a7() {
  self notify(#"hash_c5dc74c554132953");
  self endon(#"hash_c5dc74c554132953");
  level endon(#"ztron_game_is_over");
  self endon(#"disconnect");

  while(true) {
    time_played = matchdata::gettimefrommatchstart(gettime());
    time_played = int(clamp(time_played, 0, 2147483647) / 1000);
    var_d12557dbb4a7bff2 = isDefined(self.pers["telemetry"].saveddata);

    if(var_d12557dbb4a7bff2) {
      time_played += self.pers["telemetry"].saveddata.timeplayed;
    }

    time_played = clampint(time_played, 0, 360000);
    self setclientomnvar("ui_ztron_time_played", time_played);
    wait 0.5;
  }
}

function private onplayerlaststand(params) {
  if(namespace_609fd939f61b7ae1::function_4da200e9b8d58a3c() == 4) {
    return;
  }

  if(!self.ztron.var_8487be91b45f17c5) {
    self notify(#"kill_shield");
  }

  namespace_bb872699c4855b6e::function_5c25e66ab18c5162();
  namespace_388683a08a841bc8::function_913be41a44d6ca7a(self.ztron.var_41622d4a61117eb5);
  namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_player_death", undefined, self);

  if(self.ztron.score.lives <= 0) {
    var_81c4a2c9c3bbb902 = utility::spawn_model("tag_origin", self.origin + (0, 0, 20), self.angles);

    if(isDefined(var_81c4a2c9c3bbb902)) {
      var_81c4a2c9c3bbb902 linkTo(self);
      playFXOnTag(utility::getfx("attackerhighlightSentient"), var_81c4a2c9c3bbb902, "tag_origin");
      var_81c4a2c9c3bbb902 thread namespace_52aba2f352ef9408::function_1544885c712921f8(self);
      var_81c4a2c9c3bbb902 thread namespace_52aba2f352ef9408::function_2dcb2513692d8ffa(4);
    }

    level.ztron.var_bef4ae0ef8ed4c9f[level.ztron.var_bef4ae0ef8ed4c9f.size] = self;

    if(!level.ztron.var_95d8c7a469393957) {
      foreach(player in level.players) {
        if(player == self) {
          continue;
        }

        if(!player function_38143fa3db3815be()) {
          continue;
        }

        player namespace_a9612201fa22447e::function_787d89891b886acf("LIFEDONATE_HINT", 8, 1);
      }
    }
  }

  function_356003f95be5bad5(params.attacker);
  namespace_2dd658552b1714b4::function_927bb94feca983e8(getxhash("player_last_stand_group"), 0, 0);
  namespace_9b1aa3bb57fcf203::debugmsg("Player Died to " + (params.attacker.classname ?? "unknown"), 1);
}

function function_38143fa3db3815be(var_700d480463f4e196) {
  if(self.inlaststand) {
    return false;
  }

  if(self.ztron.score.lives < 2) {
    return false;
  }

  time = gettime();

  if(time < self.ztron.var_21d2be38b2ea20ae) {
    return false;
  }

  if(isDefined(var_700d480463f4e196)) {
    if(time < var_700d480463f4e196) {
      return false;
    }
  }

  return true;
}

function private function_356003f95be5bad5(attacker) {
  if(namespace_609fd939f61b7ae1::function_4da200e9b8d58a3c() == 3 && isDefined(level.ztron.var_71e541b75fbd7ce5)) {
    return;
  }

  if(namespace_609fd939f61b7ae1::function_4da200e9b8d58a3c() == 5) {
    return;
  }

  if(self.pers["deaths"] >= 999) {
    return;
  }

  if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(self))) {
    if(isDefined(self.leaderboarddata["deaths"])) {
      self.leaderboarddata["deaths"] = self.leaderboarddata["deaths"] + 1;
    }

    if(isDefined(level.leaderboardfunc["deaths"])) {
      [[level.leaderboardfunc["deaths"]]](self, 1);
    }

    assert(isint(1) || isfloat(1), "<dev string:x68>");

    if(isDefined(self.pers["deaths"])) {
      self.pers["deaths"] = self.pers["deaths"] + 1;
    }
  }

  if(isagent(attacker)) {
    if(!isDefined(self.pers["telemetry"].var_e3103b223b34ee91)) {
      self.pers["telemetry"].var_e3103b223b34ee91 = 0;
    }

    self.pers["telemetry"].var_e3103b223b34ee91++;
  }

  self.deaths = self.pers["deaths"];
}

function private onplayerentervehicle(params) {
  if(isPlayer(params.player)) {
    params.player namespace_2dd658552b1714b4::function_927bb94feca983e8(getxhash("ztron_item_vehicle_group"), 0, 0);
    params.player utility::function_7c10ea82c1e305b8("ztron_player_trail_fx", "off");
  }
}

function private function_97288f7c45162af2(params) {
  if(isPlayer(params.player)) {
    params.player utility::function_7c10ea82c1e305b8("ztron_player_trail_fx", params.player.ztron.color);
  }
}

function function_b3f2e7a97bd8b613() {
  self notify(#"hash_e3f1007ca68e5f0c");
  self setclientomnvar("ui_ztron_show_player_position", 1);
  thread function_a0e046bfc272ece9();
}

function function_a0e046bfc272ece9() {
  self endon(#"disconnect");
  self endon(#"hash_e3f1007ca68e5f0c");
  wait 5;
  self setclientomnvar("ui_ztron_show_player_position", 0);
}

function private function_ee029d5797912179() {
  profilestart();

  if(self.ztron.var_d7d14e7f8296da4d) {
    profilestop();
    return;
  }

  if(!self.ztron.var_40578ab5a6caa4dd) {
    function_6685c0d7e7f9ef24();
    function_aae4b26d790b4935();
  }

  function_c14550dfd040395d();
  profilestop();
}

function function_5cce32fbd37324a9(value) {
  if(getdvarint(@ "hash_6e0ecda872e1958e") > 0) {
    if(value == 1) {
      self.ztron.var_40578ab5a6caa4dd = 1;
      self notifyonplayercommand("ztron_nuke", "+frag");
      self notifyonplayercommand("ztron_boost", "+smoke");
      thread function_428442c6a62cf307();
      thread function_6c7010d74540b1c1();
      self notify(#"ztron_enable_alternative_field_upgrade_mapping");
      return;
    }

    self.ztron.var_40578ab5a6caa4dd = 0;
    self notifyonplayercommandremove("ztron_nuke", "+frag");
    self notifyonplayercommandremove("ztron_boost", "+smoke");
    self notify(#"hash_5f84cee0453da33c");
  }
}

function private function_6c7010d74540b1c1() {
  self notify(#"hash_ae7eb2458c167848");
  self endon(#"hash_ae7eb2458c167848");
  level endon(#"ztron_game_is_over");
  self endon(#"disconnect");
  self endon(#"hash_5f84cee0453da33c");

  while(true) {
    self waittill(#"ztron_nuke");

    if(getdvarint(@ "hash_24e31ef141864d3f", 1) == 1) {
      if(self.ztron.var_557a2e6d2ffa015c || self.ztron.var_d7d14e7f8296da4d) {
        continue;
      }
    }

    var_59e152b4863fedbe = namespace_a6a7fe92789f4ad9::function_d99937c243f5f1d6();

    if(var_59e152b4863fedbe > 0) {
      thread namespace_a6a7fe92789f4ad9::function_35260497c4cb7b2c();
    }
  }
}

function private function_428442c6a62cf307() {
  self notify(#"hash_14d49a9489cf6b8d");
  self endon(#"hash_14d49a9489cf6b8d");
  level endon(#"ztron_game_is_over");
  self endon(#"disconnect");
  self endon(#"hash_5f84cee0453da33c");

  while(true) {
    self waittill(#"ztron_boost");

    if(getdvarint(@ "hash_16aeebd4114c7bf7", 1) == 1) {
      if(level.ztron.var_60510d818b24a822 || self.ztron.var_d7d14e7f8296da4d || self.ztron.var_54df4fa299d172d2) {
        continue;
      }
    }

    if(self.ztron.isboosting || isDefined(self.ztron.vehicle)) {
      continue;
    }

    if(self.health <= 0) {
      continue;
    }

    if(namespace_33e886a9a5b55137::function_a4ca73e22464e330() > 0) {
      namespace_33e886a9a5b55137::function_c11d82e8b3649f83();
    }
  }
}

function private function_a7601f6b3e989c50() {
  self notify(#"hash_5877c92f7e06d683");
  self endon(#"hash_5877c92f7e06d683");
  self endon(#"disconnect");
  level endon(#"ztron_game_is_over");

  if(isbot(self)) {
    return;
  }

  while(true) {
    self waittill(#"topdown_camera_changed", var_4e63d1b535a5c79);

    if(var_4e63d1b535a5c79) {
      thread damage_effects::onexitdeathsdoor(1);
      thread laststand::function_868e31a5bb6baef();
    }
  }
}

function private function_62470c5faf9288ea() {
  self endon(#"disconnect");
  level endon(#"ztron_game_is_over");
  self notifyonplayercommand("flipTopdownCamera", "killstreak1");
  self notifyonplayercommand("flipTopdownCamera", "+actionslot 2");

  while(true) {
    self waittill(#"flipTopdownCamera");

    if(!isDefined(self.ztron)) {
      continue;
    }

    if(!level.ztron.var_a700dfcc9277d4e9) {
      continue;
    }

    namespace_50e888b3bf11cfc3::flipTopdownCamera(!self.ztron.var_13805a047e18bac9);
  }
}

function function_8792ad3e4c833631(a, b) {
  return a.ztron.score.lives > b.ztron.score.lives;
}

function function_e35fe57c35e0fad4() {
  self notify(#"hash_5b9793cd064cc362");
  self endon(#"hash_5b9793cd064cc362");
  level endon(#"ztron_game_is_over");

  while(!level.ztron.var_95d8c7a469393957) {
    wait 1.5;
    var_12e53f8f2f5693a1 = [];

    if(level.ztron.var_bef4ae0ef8ed4c9f.size) {
      if(level.ztron.var_34443329fc6f108f > 0 && level utility::flag("ztron_round_spawning")) {
        var_5ca9f1c46652dd5a = [];
        aliveplayers = namespace_5dacfe5e65973b06::function_f39a4b7692450805();

        foreach(player in aliveplayers) {
          if(player function_38143fa3db3815be(player.ztron.var_a2dfad0f9eaffed3)) {
            var_5ca9f1c46652dd5a[var_5ca9f1c46652dd5a.size] = player;
          }
        }

        var_12e53f8f2f5693a1 = arraysort(var_5ca9f1c46652dd5a, undefined, &function_8792ad3e4c833631);
      }
    }

    if(level.ztron.var_bef4ae0ef8ed4c9f.size && var_12e53f8f2f5693a1.size) {
      time = gettime();
      var_852d7a569cae188d = var_12e53f8f2f5693a1[0];
      candidates = sortbydistance(level.ztron.var_bef4ae0ef8ed4c9f, var_852d7a569cae188d.origin);

      foreach(player in candidates) {
        if(var_852d7a569cae188d === player) {
          continue;
        }

        if(player.ztron.var_1978e4bc3fd889e7) {
          continue;
        }

        if(player.ztron.var_70fade37a9dbadde - player.ztron.var_5e35ed3218334afd < 2500) {
          continue;
        }

        var_852d7a569cae188d.ztron.var_a2dfad0f9eaffed3 = time + 120;
        var_852d7a569cae188d.ztron.var_21d2be38b2ea20ae = time + 2000;
        var_852d7a569cae188d thread function_f0e9a4bc2c9a5fa4(player, 1);
        break;
      }
    }
  }
}

function private function_a84cc50a4f098b04() {
  self endon(#"disconnect");
  level endon(#"ztron_game_is_over");

  if(level.ztron.var_95d8c7a469393957) {
    return;
  }

  self notifyonplayercommand("donateLife", "+toggleweapalt");
  self notifyonplayercommand("donateLife", "+actionslot 1");

  while(true) {
    self waittill(#"donateLife");
    time = gettime();

    if(!isDefined(self.ztron) || time < self.ztron.var_21d2be38b2ea20ae) {
      continue;
    }

    if(self.ztron.score.lives >= 1 && !self.inlaststand) {
      players = sortbydistance(level.ztron.var_bef4ae0ef8ed4c9f, self.origin);

      foreach(player in players) {
        if(self === player) {
          continue;
        }

        if(player.ztron.var_1978e4bc3fd889e7) {
          continue;
        }

        self.ztron.var_a2dfad0f9eaffed3 = time + 120;
        self.ztron.var_21d2be38b2ea20ae = time + 2000;
        thread function_f0e9a4bc2c9a5fa4(player, 0);
        break;
      }
    }
  }
}

function private function_f0e9a4bc2c9a5fa4(target, forced = 0) {
  if(self.ztron.score.lives > 0) {
    if(isDefined(target)) {
      target.ztron.var_1978e4bc3fd889e7 = 1;
    }

    namespace_bb872699c4855b6e::function_928d324dea557052(self.ztron.score.lives - 1);
    namespace_c6844df2197438db::function_877f67a87f79e14d("hallelujah", undefined, self);
    thread namespace_5dacfe5e65973b06::function_985a085be4ea0ba4();
    model = utility::spawn_model("sat_zm_ztron_props_extra_life", self.origin, self.angles);

    if(isDefined(model)) {
      var_65770ce40ad6ff95 = utility::getfx("ztron_player_trail_" + self.ztron.color);
      playFXOnTag(var_65770ce40ad6ff95, model, "tag_origin");
      var_d4e7133503528341 = utility::getfx("glow_" + self.ztron.color);
      playFXOnTag(var_d4e7133503528341, model, "tag_origin");
      distsq = distancesquared(target.origin, self.origin);
      time = mapfloat(0, squared(1000), 0.25, 1, distsq);
      model moveTo(target.origin, time);
      wait time;
      model delete();
    }

    if(isDefined(target)) {
      target.ztron.var_1978e4bc3fd889e7 = undefined;
      target.ztron.score.lives++;
      target namespace_5dacfe5e65973b06::function_5c03f61d421cb3ef();

      if(isDefined(self)) {
        thread function_cb45a28aa581fd7e(forced ? 100 : 120);

        if(namespace_8ab6993a2b4bab2::function_6fcf7828e56ddf78(6) && !forced) {
          target thread function_cb45a28aa581fd7e(50);
        }
      }

      return;
    }

    if(isDefined(self)) {
      namespace_bb872699c4855b6e::function_928d324dea557052(self.ztron.score.lives + 1);
    }
  }
}

function private function_cb45a28aa581fd7e(range = 100) {
  self endon(#"disconnect");
  roll = randomint(range);

  if(roll == range - 1 && self.ztron.score.lives < namespace_bb872699c4855b6e::function_405ab62430552c9f()) {
    namespace_bf36a39c10a995db::function_d2dd7af394ebdbdd("ztron_extra_life");
    wait 0.5;
  }

  if(roll > 94 && self.ztron.score.bombs < namespace_bb872699c4855b6e::function_b986c55261cc358e()) {
    namespace_bf36a39c10a995db::function_d2dd7af394ebdbdd("ztron_nuke");
    wait 0.5;
  }

  if(roll > 88) {
    namespace_bf36a39c10a995db::function_d2dd7af394ebdbdd("ztron_boxing_glove");
    wait 0.5;
  }

  if(roll > 75 && self.ztron.score.var_59f1f1595961cbe < namespace_bb872699c4855b6e::function_5bde26bff303d7bc()) {
    namespace_bf36a39c10a995db::function_d2dd7af394ebdbdd("ztron_boost");
    wait 0.5;
  }

  if(roll > 50) {
    namespace_bf36a39c10a995db::function_d2dd7af394ebdbdd("ztron_chicken");
    wait 0.5;
    namespace_bf36a39c10a995db::function_d2dd7af394ebdbdd("ztron_chicken");
    wait 0.5;
  }

  if(roll > 35) {
    namespace_bf36a39c10a995db::function_d2dd7af394ebdbdd("ztron_sawblade");
    wait 0.5;
  }

  if(roll > 15) {
    namespace_bf36a39c10a995db::function_d2dd7af394ebdbdd("ztron_magnet");
    wait 0.5;
  }

  namespace_bf36a39c10a995db::function_d2dd7af394ebdbdd("ztron_chicken");
  wait 0.5;

  if(roll == 0) {
    namespace_bf36a39c10a995db::function_d2dd7af394ebdbdd("ztron_extra_life");
  }
}

function private function_1208aaa17961a8c3() {
  level endon(#"ztron_game_is_over");
  self endon(#"disconnect");
  childthread function_127a97e2c7abcff1();

  while(true) {
    wait 0.1;

    if(self.var_410881f05b3bf752) {
      continue;
    }

    if(utility::ent_flag("in_toxic_gas")) {
      thread namespace_716664f8e46a5c3f::function_bc65bed6aed12009(5);
      wait 5;
      utility::ent_flag_clear("in_toxic_gas");
    }
  }
}

function private function_127a97e2c7abcff1() {
  level endon(#"ztron_game_is_over");
  self endon(#"disconnect");

  while(true) {
    self waittill(#"damage", dmg, attacker, dir, point, meansofdeath);

    if(attacker.var_6820d1249495110a && meansofdeath == "MOD_GRENADE") {
      thread namespace_716664f8e46a5c3f::function_bc65bed6aed12009(5);
    }
  }
}

function private function_9855be5084f7f6c3() {
  self notify(#"hash_b1bab0ab0cf21020");
  self endon(#"hash_b1bab0ab0cf21020");
  self endon(#"disconnect");
  level endon(#"ztron_game_is_over");
  self notifyonplayercommand("topdownCameraNext", "+weapnext");
  self notifyonplayercommand("topdownCameraPrev", "+weapprev");

  while(true) {
    msg = utility::waittill_any_return("topdownCameraNext", "topdownCameraPrev");
    var_3039979337e756b0 = msg == "topdownCameraNext";

    if(level.var_823f78c605f46c5c) {
      continue;
    }

    if(self.birthtime + 500 > gettime()) {
      continue;
    }

    if(!isDefined(self.ztron) || self.ztron.var_8a46e28ad02229a8 || self.ztron.var_d7d14e7f8296da4d || self.inlaststand) {
      continue;
    }

    nowtime = gettime();

    if(self.ztron.var_a2ffbb8c10b1bfe0 && nowtime - self.ztron.var_a2ffbb8c10b1bfe0 < 500) {
      continue;
    }

    self.ztron.var_a2ffbb8c10b1bfe0 = nowtime;

    if(!self.ztron.var_a4c2f70bbc713f98) {
      var_e6cf0b860f50da23 = var_3039979337e756b0 ? namespace_50e888b3bf11cfc3::function_9e0e667097229f7b(self.ztron.var_a46fa357ac82e4a) : namespace_50e888b3bf11cfc3::function_be3daddd800c42b3(self.ztron.var_a46fa357ac82e4a);
      namespace_50e888b3bf11cfc3::function_79d64be315aa51c9(var_e6cf0b860f50da23);

      if(namespace_609fd939f61b7ae1::function_4da200e9b8d58a3c() == 5) {
        namespace_50e888b3bf11cfc3::function_e907a99451bc212c(self.ztron.var_a46fa357ac82e4a);
      } else {
        namespace_50e888b3bf11cfc3::function_55ff170984e4b286(self.ztron.var_a46fa357ac82e4a);
      }
    }

    self notify(#"ztron_camera_changed");
  }
}

function private function_6685c0d7e7f9ef24() {
  if(self.ztron.var_557a2e6d2ffa015c) {
    return;
  }

  if(self fragButtonPressed() && !self.ztron.var_387ff2019a2192cf) {
    self.ztron.var_387ff2019a2192cf = 1;

    if(namespace_a6a7fe92789f4ad9::function_d99937c243f5f1d6() > 0) {
      thread namespace_a6a7fe92789f4ad9::function_35260497c4cb7b2c();
    }
  }

  if(self fragButtonPressed() == 0) {
    self.ztron.var_387ff2019a2192cf = 0;
  }
}

function private function_aae4b26d790b4935() {
  if(level.ztron.var_60510d818b24a822) {
    return;
  }

  if(isDefined(self.ztron.vehicle)) {
    return;
  }

  if(self.ztron.var_54df4fa299d172d2) {
    return;
  }

  if(self.ztron.isboosting) {
    time = gettime();

    if(time < self.ztron.var_8fa04884678eac37) {
      self setvelocity(self.ztron.var_d8bce0922d0aee06);
      namespace_9b1aa3bb57fcf203::debugmsg("Player(" + self.ztron.color + ") BOOSTING active");

      if(self.ztron.var_9b2b1b27f628ceb1 < time) {
        level notify(#"boostlane", {
          #origin: self.origin
        });
        self.ztron.var_9b2b1b27f628ceb1 = time + 250;
      }

      return;
    }

    self.ztron.isboosting = 0;
    thread namespace_5dacfe5e65973b06::function_985a085be4ea0ba4();

    if(isDefined(self.ztron.var_f566a419af3206df)) {
      self.ztron.var_f566a419af3206df delete();
    }

    self notify(#"hash_396c6bfdf459d055");
    namespace_9b1aa3bb57fcf203::debugmsg("Player(" + self.ztron.color + ") BOOSTING deactivating");
  }

  if(self.ztron.var_d30947b2f4baa2d5) {
    if(self secondaryoffhandbuttonPressed()) {
      return;
    }

    self.ztron.var_d30947b2f4baa2d5 = undefined;
  }

  if(self secondaryoffhandbuttonPressed() || self.ztron.var_29e08d3ddcf03140) {
    if(namespace_33e886a9a5b55137::function_a4ca73e22464e330() > 0) {
      namespace_33e886a9a5b55137::function_c11d82e8b3649f83();
    }
  }
}

function private function_c14550dfd040395d() {
  if(level.var_ba362d5be96483cb) {
    return;
  }

  if(self isuseinprogress() || self isuseavailable() || self isonascender()) {
    return;
  }

  if(self useButtonPressed()) {
    self.ztron.var_723a1c076ec63480 = 1;
    return;
  }

  if(self.ztron.var_723a1c076ec63480) {
    if(self.ztron.var_d270d1f08a5e0f8c) {
      self.ztron.var_723a1c076ec63480 = undefined;
      self.ztron.var_d270d1f08a5e0f8c = undefined;
      return;
    }

    if(isDefined(self.ztron.vehicle)) {
      if(val::get("vehicle_exit")) {
        self notify(#"ztron_player_dump_vehicle");
      }
    } else if(self.var_e39ecdb6e8092826 && isDefined(self.ztron.var_607326a01e81ad4f)) {
      self thread[[self.ztron.var_607326a01e81ad4f]]();
    } else if(self.isjuggernaut) {
      self notify(#"hash_a0fa485c49c43c68");
    } else if(self.ztron.var_c5c31e76e1c42198 != self.ztron.var_41622d4a61117eb5) {
      namespace_388683a08a841bc8::function_bc64ca2e375587c(1, 1);
    }

    self.ztron.var_723a1c076ec63480 = undefined;
  }
}

function private function_cf19e94b24424278(param) {
  self.versusdone = 1;

  if(self issplitscreenplayer()) {
    otherplayer = self getothersplitscreenplayer();

    if(otherplayer) {
      otherplayer.versusdone = 1;
      otherplayer setclientomnvar("ui_ztron_disable_scoreboard", 0);
    }
  }

  self setclientomnvar("ui_ztron_disable_scoreboard", 0);
}

function private function_563416d80c6ff24c(value) {
  self.ztron.var_8a4455464a940cd9 = value == 1;

  if(!self.ztron.var_8a4455464a940cd9 && level.ztron.var_98b3d7b76e30093b) {
    level.ztron.var_98b3d7b76e30093b dialogue::stop_dialogue(1, 1);
  }
}

function private function_fb2c163041df7e1(value) {
  self.ztron.var_2360e803c32a15a7 = value == 1;
}

function private function_b151c4988a72eee(value) {
  if(!isDefined(self.ztron)) {
    self.ztron = spawnStruct();
  }

  self.ztron.var_a388563989f94084 = value == 1;
}

function callback_playerdamage(einflictor, eattacker, idamage, idflags, smeansofdeath, fdistance, objweapon, vpoint, vdir, shitloc, psoffsettime, modelindex, partname, var_2300d396e46c0fe7, var_cdd29ad5d1362c2, var_6e998899533df3cf, willknockdown, additionalparams) {
  if(isDefined(level.var_a44ba6c01eac941) && [[level.var_a44ba6c01eac941]](einflictor, eattacker, self, idamage, idflags, smeansofdeath, fdistance, objweapon, vpoint, vdir, shitloc, psoffsettime, modelindex, partname, var_2300d396e46c0fe7, var_cdd29ad5d1362c2)) {
    return;
  }

  if(namespace_5dacfe5e65973b06::function_afac1199d03801b2()) {
    return;
  }

  if(level.ztron.var_821569a51a0437ae && utility::flag("ztron_round_paused")) {
    return;
  }

  if(self.ztron.isboosting) {
    return;
  }

  time = gettime();

  if(smeansofdeath == "MOD_MELEE" && self.var_b55310a2bb584f36 == eattacker && isDefined(self.var_65163f070ca46a02)) {
    deltatime = time - self.var_65163f070ca46a02;

    if(deltatime < 100) {
      return;
    }
  }

  if(!isbot(self) && self iscontrolsfrozen()) {
    if(eattacker.var_8cb3c9f5176399ed != self) {
      return;
    }
  }

  if(time < self.ztron.var_b228cef2930a663a) {
    return;
  }

  if(smeansofdeath == "MOD_CRUSH") {
    if(isDefined(eattacker) && eattacker.var_738843d49c08f322) {
      return;
    }
  }

  if(isDefined(objweapon) && objweapon.basenamehash == % "sat_molotov_zm_hellhound") {
    smeansofdeath = "MOD_FIRE";
  }

  if(isDefined(eattacker) && eattacker.team == self.team) {
    if(smeansofdeath != "MOD_FIRE") {
      return;
    }
  }

  if(isDefined(einflictor) && (einflictor.team == self.team || isDefined(einflictor.owner) && einflictor.owner.team == self.team)) {
    if(smeansofdeath != "MOD_FIRE") {
      return;
    }
  }

  selement = "none";

  if(objweapon.basenamehash == % "sat_snowball_ztron") {
    if(self.var_3729e99427f12e73) {
      return;
    }

    smeansofdeath = "MOD_ELEMENTAL_COLD";
  }

  if(objweapon.basenamehash == % "sat_la_ztron_fireball" || objweapon.basenamehash == % "sat_ztron_lava_grenade") {
    if(self.var_3729e99427f12e73) {
      return;
    }

    smeansofdeath = "MOD_FIRE";
  }

  if(smeansofdeath == "MOD_FIRE" || smeansofdeath == "MOD_ELEMENTAL_FIRE") {
    selement = "fire";

    if(self.ztron.var_2588c7465d7536b2 & 16) {
      idamage = int(idamage * 0.5);
    }
  } else if(smeansofdeath == "MOD_ELEMENTAL_ELEC") {
    selement = "electrical";
  } else if(smeansofdeath == "MOD_ELEMENTAL_COLD") {
    selement = "cold";
  } else if(smeansofdeath == "MOD_ELEMENTAL_TOXIC") {
    selement = "toxic";
  }

  if(smeansofdeath == "MOD_FALLING" && isDefined(level.ztron.var_d77b8b935a461811)) {
    idamage = [[level.ztron.var_d77b8b935a461811]](idamage);

    if(idamage <= 0) {
      return;
    }
  }

  if(smeansofdeath == "MOD_TRIGGER_HURT" && self.var_3729e99427f12e73) {
    return;
  }

  if(!einflictor.var_cef5832c47f5e009) {
    self.ztron.var_b228cef2930a663a = time + (self.ztron.var_a4c2f70bbc713f98 ? 2000 : 1000);
    self.var_65163f070ca46a02 = time;
    self.var_b55310a2bb584f36 = eattacker;
    self.var_5812f44cd938ce65 = time + 3000;

    if(self.ztron.var_6fe8ea86c8758aec > 0 && !level.ztron.Hardcore && !self.ztron.var_c516f6d55a2165b4) {
      namespace_52aba2f352ef9408::function_eb8ba16055d6da7c(self, self, "none", smeansofdeath, undefined, idamage, vpoint, undefined, selement, 1, 1);
      self.ztron.var_6fe8ea86c8758aec--;
      namespace_a9612201fa22447e::function_38a72e402dc87ace();

      if(self.ztron.var_6fe8ea86c8758aec == 0) {
        playFXOnTag(utility::getfx("ztron_shield_break"), self, "J_Spine4");
        namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_shield_break_OS", self.origin);
      }

      self playRumbleOnEntity("damage_heavy");
      return;
    }
  }

  idamage = int(idamage);
  originaldamage = idamage;

  if(!isDefined(var_35a7aa7c8c26a89b)) {
    var_35a7aa7c8c26a89b = eattacker.var_35a7aa7c8c26a89b;
  }

  if(namespace_609fd939f61b7ae1::function_4da200e9b8d58a3c() == 1) {
    idamage = self.maxhealth;

    if(!shouldoneshot(eattacker, var_35a7aa7c8c26a89b, self.ztron.var_a4c2f70bbc713f98)) {
      if(!self.ztron.var_a4c2f70bbc713f98) {
        idamage = int(self.maxhealth * 0.65);
      } else {
        idamage = int(self.maxhealth * 0.45);
      }
    }

    if(function_c90d4d92a605aebd(smeansofdeath)) {
      idamage = originaldamage;
    }

    if(level.ztron.var_821569a51a0437ae && !shouldoneshot(eattacker, var_35a7aa7c8c26a89b, self.ztron.var_a4c2f70bbc713f98)) {
      idamage = int(clamp(idamage, 0, 125));
    }
  } else if(namespace_609fd939f61b7ae1::function_4da200e9b8d58a3c() == 5) {
    if(level.players.size == 1) {
      maxdamage = int(self.maxhealth * 0.4);
    } else {
      maxdamage = int(self.maxhealth * 0.7);
    }

    if(idamage > maxdamage) {
      idamage = maxdamage;
    }
  }

  var_bd59c7b4045a960f = 1;
  var_bd59c7b4045a960f |= selement != "none";
  var_bd59c7b4045a960f |= smeansofdeath != "MOD_MELEE";
  var_bd59c7b4045a960f |= istrue(eattacker.var_35a7aa7c8c26a89b);

  if(self.isjuggernaut) {
    if(idamage > 60) {
      idamage = 60;
    }

    if(idamage >= self.health && self.var_e4dae87a649544c3) {
      self.var_e4dae87a649544c3 = 0;
      damagedata = {
        #hitloc: shitloc, #isfauxdeath: 0, #objweapon: objweapon, #meansofdeath: smeansofdeath, #inflictor: einflictor, #victim: self, #attacker: eattacker
      };
      thread juggernaut::jugg_removejuggernaut(damagedata);
      idamage = 0;
    }
  }

  if(var_bd59c7b4045a960f) {
    namespace_52aba2f352ef9408::function_eb8ba16055d6da7c(self, self, "none", smeansofdeath, undefined, idamage, vpoint, undefined, selement, 1, 0, 16, level.var_de79f65048631206[selement]);
  }

  if(idamage >= self.health && self != eattacker) {
    thread namespace_5dacfe5e65973b06::function_1a1ce727b34f0721(eattacker);
  }

  namespace_9b1aa3bb57fcf203::debugmsg("<dev string:x8e>");
  namespace_9b1aa3bb57fcf203::debugmsg("<dev string:xf7>");
  namespace_9b1aa3bb57fcf203::debugmsg("<dev string:x160>" + self.name, 1);
  namespace_9b1aa3bb57fcf203::debugmsg("<dev string:x171>" + idamage + "<dev string:x17b>" + smeansofdeath + "<dev string:x18d>" + fdistance + "<dev string:x19a>" + vpoint, 1);
  namespace_9b1aa3bb57fcf203::debugmsg("<dev string:x1a4>" + function_9828937e4768fc1f(einflictor), 1);
  namespace_9b1aa3bb57fcf203::debugmsg("<dev string:x1b1>" + function_9828937e4768fc1f(eattacker), 1);
  namespace_9b1aa3bb57fcf203::debugmsg("<dev string:x1bd>" + (isDefined(objweapon) ? objweapon.basename : "<dev string:x1c9>"), 1);
  namespace_9b1aa3bb57fcf203::debugmsg("<dev string:x8e>");

  self playRumbleOnEntity("damage_heavy");
  damage::finishplayerdamagewrapper(einflictor, eattacker, idamage, idflags, smeansofdeath, fdistance, objweapon, vpoint, vdir, shitloc, psoffsettime, modelindex, partname);
  iskillstreakweapon = isDefined(objweapon) && weapon::iskillstreakweapon(objweapon);
  damage::handledamagefeedback(einflictor, eattacker, self, idamage, smeansofdeath, objweapon, shitloc, idflags, 0, 0, iskillstreakweapon, partname, willknockdown);
  damage_effects::playerdamageeffects(idamage, einflictor, eattacker, self, smeansofdeath, vpoint, 0, objweapon, shitloc, vdir);

  if(!self function_acbf60ca18b9864b()) {
    healthratio = self.health / self.maxhealth;

    if(healthratio <= self.var_b487d47112fa93d && !self.deathsdoor) {
      thread damage_effects::onenterdeathsdoor();
    }
  }
}

function function_9828937e4768fc1f(ent) {
  if(!isDefined(ent)) {
    return "unknown";
  }

  if(isDefined(ent.basearchetype)) {
    return ent.basearchetype;
  }

  if(isDefined(ent.targetname)) {
    return ent.targetname;
  }

  if(isDefined(ent.weapon_name)) {
    return ent.weapon_name;
  }

  if(isDefined(ent.owner)) {
    return function_9828937e4768fc1f(ent.owner);
  }

  if(isDefined(ent.script_noteworthy)) {
    return ent.script_noteworthy;
  }

  if(isDefined(ent.classname)) {
    return ent.classname;
  }

  if(isDefined(ent.asmname)) {
    return ent.asmname;
  }

  if(isDefined(ent.model) && ent.model != "") {
    return ent.model;
  }

  if(isDefined(ent.script_model) && ent.script_model.model != "") {
    return ent.script_model.model;
  }

  return "ENT ID: " + ent getentitynumber();
}

function private shouldoneshot(eattacker, var_35a7aa7c8c26a89b, var_a4c2f70bbc713f98) {
  if(eattacker.isoneshot || eattacker.ztron.boss) {
    return true;
  }

  if(level.ztron.var_371903e5801e0e08 || level.ztron.var_821569a51a0437ae || var_35a7aa7c8c26a89b || var_a4c2f70bbc713f98) {
    return false;
  }

  return true;
}

function private function_c90d4d92a605aebd(smeansofdeath) {
  var_9411fab913ef707e = ["MOD_ELEMENTAL_COLD", "MOD_TRIGGER_HURT", "MOD_PROJECTILE", "MOD_PROJECTILE_SPLASH", "MOD_EXPLOSIVE", "MOD_FALLING", "MOD_FIRE", "MOD_ELEMENTAL_FIRE", "MOD_GRENADE", "MOD_ELEMENTAL_TOXIC"];
  return arraycontains(var_9411fab913ef707e, smeansofdeath);
}

function function_bea9caf67da14a3e(einflictor, eattacker, victim, idamage, idflags, smeansofdeath, fdistance, objweapon, vpoint, vdir, shitloc, psoffsettime, modelindex, partname, var_2300d396e46c0fe7, var_cdd29ad5d1362c2) {
  if(smeansofdeath == "MOD_FALLING" && level.var_8972cc8b6869f399) {
    return true;
  }

  return !victim namespace_5dacfe5e65973b06::function_b22546586c836fe9();
}

function function_293f29891405519c(player) {
  if(!isDefined(player)) {
    return;
  }

  player.versusdone = 0;
  level.ztron.var_909f9ee392414e7 = arraycombineunique(level.ztron.var_909f9ee392414e7, [player getentitynumber()]);

  foreach(var_d1b9a1ee24a15dc1 in level.players) {
    if(!namespace_5dacfe5e65973b06::function_baf22e7b5779b533(var_d1b9a1ee24a15dc1)) {
      playfxontagforclients(utility::getfx("ztron_explosive_warning_light"), player, "tag_origin", var_d1b9a1ee24a15dc1);
    }
  }
}

function function_dd1fa62b48800adb(player) {
  if(namespace_5dacfe5e65973b06::function_baf22e7b5779b533(player)) {
    level.ztron.var_909f9ee392414e7 = arrayremove(level.ztron.var_909f9ee392414e7, player getentitynumber());
  }

  player namespace_fc6a66b92e03bbb8::function_71715e0f568a17c();
  player namespace_eef853ad4be91b48::function_381204d14efffd6f();

  foreach(var_d1b9a1ee24a15dc1 in level.players) {
    stopfxontagforclients(utility::getfx("ztron_explosive_warning_light"), player, "tag_origin", var_d1b9a1ee24a15dc1);
  }

  if(utility::issharedfuncdefined(#"player", #"onrejoin")) {
    utility::callsharedfunc(#"player", #"onrejoin", player);
  }

  level notify(#"hash_2bc51110a02eb3c3", player);
  player thread function_d0241d6be14a068c();
}

function private function_d0241d6be14a068c() {
  self notify(#"hash_69b5c774cb4fa647");
  self endon(#"hash_69b5c774cb4fa647");
  self endon(#"disconnect");

  while(true) {
    if(function_791dcf0ce4bf51e7()) {
      break;
    }

    waitframe();
  }

  active_event = self.var_61a7b5db3cf27971["activeEvent"];

  if(active_event) {
    self.var_61a7b5db3cf27971["activeEvent"] = undefined;
    level thread musicbank_utility::function_5aca66c390aa347d(self, active_event);
  }
}

function function_9886753b3100ebd0() {
  self endon(#"disconnect");
  waitframe();
  val::reset_all("ztron_vehicle_block");
  wait 0.5;
  self.ztron.var_3a0e59b5edb3607a = undefined;
}

function function_37facbabb748eff2() {
  self playerhide();
  self function_16332a7775f10aa9();
}

function function_ca94aec68892d78f() {
  self playershow();

  if(isDefined(self.operatorcustomization.reactiveoperator) && self.operatorcustomization.reactiveoperator != "") {
    self function_184d7ec010cfaa92(self.operatorcustomization.reactiveoperator);
  }
}

function function_1c41da54dd8820c0(params) {
  stance = self getstance();

  if(!params.isalive || stance == "prone") {
    return;
  }

  namespace_5dacfe5e65973b06::function_2ba72a066a86b89d();
}

function private onplayerdeath(params) {
  utility::function_7c10ea82c1e305b8("JetGunVFX", "off");
}

function function_f462e5f9238d0f94(params) {
  if(level.players.size <= 1 && level utility::flag("ztron_game_is_over")) {
    level notify(#"request_end_game_again");
  }
}