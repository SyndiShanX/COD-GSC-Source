/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6da29e3ae241e21.gsc
*********************************************/

#using scripts\mp\zm\maps\zm_sat_mantis\zm_sat_mantis_quest_mq.gsc;
#using scripts\mp\zm\systems\zm_music.gsc;
#using scripts\mp\zm\systems\zm_vo.gsc;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\ai;
#using scripts\common\utility;
#using scripts\common\values;

#namespace namespace_6f8905547d0e74ed;

function function_5ffb332377e93258() {
  if(!isDefined(level.var_7837ac835106c029)) {
    level.var_7837ac835106c029 = spawnStruct();
  }

  level.var_7837ac835106c029.var_fa795a9c34416db2 = utility::getStruct("zombiejacks_center", "targetname");
  level.var_7837ac835106c029.var_d7471cf7f600bf44 = utility::getStruct("zombiejacks_start_pos", "targetname");
  level.var_7837ac835106c029.interaction = zm_quest::function_91f9590e98d57ff6(level.var_7837ac835106c029.var_d7471cf7f600bf44.origin + (0, 0, 10), &function_192ba0a8a95b0b14, &function_b332f6a876e92eb8);
  level.var_7837ac835106c029.var_6fdd2f80be44e1bf = utility::spawn_model(level.var_7837ac835106c029.var_d7471cf7f600bf44.script_noteworthy, level.var_7837ac835106c029.var_d7471cf7f600bf44.origin, level.var_7837ac835106c029.var_d7471cf7f600bf44.angles);
  level.var_7837ac835106c029.var_6fdd2f80be44e1bf utility::function_7c10ea82c1e305b8("fx", "glow");
  level.var_7837ac835106c029 thread function_d5f263f90c265822();
  playFX(level._effect["goggles_pickup"], level.var_7837ac835106c029.var_d7471cf7f600bf44.origin);

  level thread function_98f2489eb60da2fc();
}

function function_287c24a4064e3db2(player) {
  if(utility::issharedfuncdefined(#"hash_35a8a38414b22d5", #"disable")) {
    utility::callsharedfunc(#"hash_35a8a38414b22d5", #"disable");
  }

  level thread namespace_3a4065374e79757b::function_c2dc5fbb02fcae3a("jacks_game_music", ["zone_street_1_p", "zone_street_2_p"], #"hash_45407f5a18fefe7");
  level.var_7837ac835106c029.interaction zm_quest::function_9170db4686f796e2();
  level.var_7837ac835106c029.var_ca2d0ce0b3113291 = spawnscriptable("sat_zm_sat_scriptable_mantis_mq_child_game_sound", level.var_7837ac835106c029.var_fa795a9c34416db2.origin);
  level.var_7837ac835106c029.var_ca2d0ce0b3113291 utility::function_7c10ea82c1e305b8("laughter_sound", "playing");
  level.var_7837ac835106c029.var_4b4b97c0e2dda8b1 = namespace_2d09656773c0c203::function_5cb04c35b2faa393("zombiejack_circle", level.var_7837ac835106c029.var_fa795a9c34416db2);
  level.var_7837ac835106c029.var_6fdd2f80be44e1bf thread function_ebbb44d244ca0531();
  level.var_7837ac835106c029.var_6fdd2f80be44e1bf thread function_eb22c93736d9f626(player);
  level.var_7837ac835106c029 thread function_822f6cf46f6ee8da(player);
  level.var_7837ac835106c029 thread function_823b4f0c4057dce5(player);
}

function function_adb88602161e4e22(b_success) {
  level endon(#"game_ended");
  level thread namespace_3a4065374e79757b::function_e9fd14ede793ef0d("jacks_game_music");
  wait 1;

  if(isDefined(level.var_7837ac835106c029.var_4b4b97c0e2dda8b1)) {
    level.var_7837ac835106c029.var_4b4b97c0e2dda8b1 freescriptable();
  }

  if(utility::issharedfuncdefined(#"hash_35a8a38414b22d5", #"enable")) {
    utility::callsharedfunc(#"hash_35a8a38414b22d5", #"enable");
  }

  if(isDefined(level.var_7837ac835106c029.var_6fdd2f80be44e1bf)) {
    if(b_success) {
      playFX(level._effect["zombiejacks_ball_disappear"], level.var_7837ac835106c029.var_6fdd2f80be44e1bf.origin);
    } else {
      playFX(level._effect["goggles_pickup"], level.var_7837ac835106c029.var_6fdd2f80be44e1bf.origin);
    }
  }

  waitframe();

  if(isDefined(level.var_7837ac835106c029)) {
    level.var_7837ac835106c029.var_ca2d0ce0b3113291 freescriptable();
    level.var_7837ac835106c029.var_6fdd2f80be44e1bf delete();
  }
}

function private function_59dc61eb047a6759() {
  level endon(#"game_ended");
  self endon(#"death");
  self.var_6fdd2f80be44e1bf endon(#"hash_c971de69f46f5be9");
  var_402653d154a75a2 = vectortoangles(utility::randomvector(1));

  while(true) {
    if(isDefined(self.var_6fdd2f80be44e1bf)) {
      self.var_6fdd2f80be44e1bf rotateby(var_402653d154a75a2, 10, 0, 0);
      wait 10;
    }

    waitframe();
  }
}

function private function_b332f6a876e92eb8(instance, player) {
  if(!zm_quest::function_b0a5181ebe7bb905() || !zm_quest::function_f98968f17772726c() || player.var_e39ecdb6e8092826) {
    return {
      #string: &"", #type: "HINT_NOBUTTON"};
  }

  return {
    #icon: "ui_icon_zm_ping_work_bench", #buttoncallout: &"zm_sat_mantis/maintis_minigame_btn", #description: &"zm_sat_mantis/maintis_minigame_des", #title: &"zm_sat_mantis/maintis_minigame_tile", #type: "HINT_BUTTON"};
}

function private function_192ba0a8a95b0b14(player) {
  if(!zm_quest::function_f98968f17772726c(0, ["progressing_soul_charging"])) {
    return;
  }

  if(player.var_e39ecdb6e8092826) {
    return;
  }

  level.var_7837ac835106c029.activator = player;
  level utility::flag_set("progressing_mini_games");
  namespace_2d09656773c0c203::function_4ef47d3c5c627fb6();
  level thread function_287c24a4064e3db2(player);
  player thread zm_vo::function_8c1a12974bd11f01(#"start_zombiejacks", #"bc_flavor_player_positive");
}

function private function_823b4f0c4057dce5(player) {
  level endon(#"game_ended");
  level endon(#"zombiejacks_game_completed");
  ball = level.var_7837ac835106c029.var_6fdd2f80be44e1bf;
  n_round = 0;
  player val::set("zjck_active", "ignoreme", 1);
  level.var_7837ac835106c029.activator = player;

  while(true) {
    ball waittill(#"hash_be05466f55c5efeb");
    level thread function_6e05b949797347c8(n_round);
    playsoundatpos(ball.origin, #"hash_f514305b450ae2ea");
    ball waittill(#"hash_be05466f55c5efeb");
    utility::array_thread(level.var_7837ac835106c029.var_5ac7a8efabb8c784, &function_3cc4739557e6fe9e, ball);
    playsoundatpos(ball.origin, #"hash_777691667df5b891");
    var_f3711fe07c8612a1 = getdvarfloat(@ "hash_dcf43c26767e4249", -600);
    ball.gravity = var_f3711fe07c8612a1 / squared(ball.time_scale);
    ball.velocity /= ball.time_scale;
    ball waittill(#"hash_be05466f55c5efeb");
    ball.gravity *= squared(ball.time_scale);
    ball.velocity *= ball.time_scale;
    wait 0.05;

    if(level.var_7837ac835106c029.var_5ac7a8efabb8c784.size > 0) {
      level notify(#"zombiejacks_game_completed", 0, "zombie_hit_ground");
      return;
    }

    n_round++;

    if(n_round >= 4) {
      break;
    }
  }

  level notify(#"zombiejacks_game_completed", 1);
}

function private function_6e05b949797347c8(n_round) {
  level endon(#"game_ended");
  level endon(#"zombiejacks_game_completed");
  level.var_7837ac835106c029.var_5ac7a8efabb8c784 = [];
  var_5b64fd1d9acccb9b = 2 + n_round * 1;
  var_5662da626ac6bfe7 = 50 + n_round * 40 + 40;
  var_5662da626ac6bfe7 = clamp(var_5662da626ac6bfe7, 0, 150);
  spawn_points = ai::function_7bcb54b16c07d1ec(var_5b64fd1d9acccb9b, level.var_7837ac835106c029.var_fa795a9c34416db2.origin, 50, var_5662da626ac6bfe7, 50);

  foreach(point in spawn_points) {
    zombie = zm_quest::function_75b5ce2a6ca0c943("zombie_base", point, 1, 0, undefined, 1, 1, 1)[0];
    zombie utility::callsharedfunc(#"zombie", #"stunzombie", 10);
    zombie utility::ent_flag_set("dissolve_purple");
    zombie utility::ent_flag_set("dark_aether_bubble");
    zombie.forceragdollimmediate = 1;
    linkto_ent = utility::spawn_model("tag_origin", zombie.origin);
    zombie linkTo(linkto_ent);
    zombie.linkto_ent = linkto_ent;
    zombie thread function_c0a243ebedbd47c9(linkto_ent);
    zombie utility::function_7c10ea82c1e305b8("simple_dissolve", "hide_immediately");
    zombie utility::function_7c10ea82c1e305b8("simple_dissolve", "fade_in");
    zombie val::set("zombiejacks", "ignoreall", 1);
    zombie val::set("zombiejacks", "ignoreme", 1);
    zombie val::set("zombiejacks", "damageshield", 1);
    zombie val::set("zombiejacks", "ammomod_immune", 1);
    zombie val::set("zombiejacks", "play_ambient_vo", 0);
    zombie.var_77e3d8b60993d1fa = 1;
    playFX(utility::getfx("zombie_game_spawn"), zombie.origin + (0, 0, 50));
    level.var_7837ac835106c029.var_5ac7a8efabb8c784[level.var_7837ac835106c029.var_5ac7a8efabb8c784.size] = zombie;
    wait 0.2;
  }
}

function private function_3cc4739557e6fe9e(ball) {
  if(isDefined(self.linkto_ent) && isDefined(ball)) {
    self.linkto_ent linkTo(ball);
  }

  if(isDefined(self)) {
    val::reset("zombiejacks", "damageshield");
  }
}

function private function_c0a243ebedbd47c9(linkto_ent) {
  utility::waittill_any_ents(self, "death", level, "zombiejacks_game_completed");

  if(isDefined(linkto_ent)) {
    linkto_ent delete();
  }

  if(isalive(self)) {
    val::nuke("damageshield");
    playFX(level._effect["zombiejack_despawn"], self gettagorigin("j_spine4"));
    self.forceannihilate = 1;
    self kill();
  } else if(isDefined(level.var_7837ac835106c029.var_5ac7a8efabb8c784)) {
    level.var_7837ac835106c029.var_5ac7a8efabb8c784 = function_46f9072493651dc9(level.var_7837ac835106c029.var_5ac7a8efabb8c784);
  }

  corpse = self getcorpseentity();

  if(isDefined(corpse)) {
    corpse thread utility::function_439f7faeb95d2028(6);
  }
}

function private function_822f6cf46f6ee8da(player) {
  level endon(#"game_ended");
  level endon(#"zombiejacks_game_completed");

  while(true) {
    msg = player utility::waittill_any_timeout(1, "death_or_disconnect");

    if(msg != "timeout") {
      level notify(#"zombiejacks_game_completed", 0, "player_death_or_disconnect");
      return;
    }

    if(distancesquared(player.origin, level.var_7837ac835106c029.var_fa795a9c34416db2.origin) > squared(300)) {
      level notify(#"zombiejacks_game_completed", 0, "player_out_of_game_area");
      return;
    }
  }
}

function private function_d5f263f90c265822() {
  level endon(#"game_ended");
  level waittill(#"zombiejacks_game_completed", b_success, reason);

  iprintlnbold("<dev string:x24>" + (b_success ? "<dev string:x40>" : "<dev string:x48>") + "<dev string:x4d>" + (reason ?? "<dev string:x52>"));

  function_adb88602161e4e22(b_success);

  if(isDefined(level.var_7837ac835106c029.activator)) {
    level.var_7837ac835106c029.activator utility::delaythread(2, &val::reset, "zjck_active", "ignoreme");
  }

  if(!b_success) {
    if(!level.var_7837ac835106c029.var_6f783d42b80c3b4b) {
      level.var_7837ac835106c029.var_6f783d42b80c3b4b = 1;
      level utility::delaythread(1, &zm_quest::function_d5ef98341fd6a057, [#"hash_e2fda6bd431fdac2", #"hash_e2fda5bd431fd90f", #"hash_e2fda4bd431fd75c"]);
    }
  }
}

function private function_eb22c93736d9f626(player) {
  level endon(#"game_ended");
  level endon(#"zombiejacks_game_completed");
  self setCanDamage(1);

  while(true) {
    self waittill(#"damage", damage, attacker, direction_vec, point, smeansofdeath, modelname, tagname, partname, idflags, objweapon);

    if(!isPlayer(attacker)) {
      continue;
    }

    level notify(#"zombiejacks_game_completed", 0, "hit_the_ball");
  }
}

function private function_ebbb44d244ca0531() {
  self notify(#"hash_c971de69f46f5be9");
  level endon(#"game_ended");
  self endon(#"death");
  self.velocity = (0, 0, getdvarfloat(@ "hash_7cce23101b0e8720", 300));
  self.time_scale = level.players.size < 2 ? 2 : 1;
  self.gravity = getdvarfloat(@ "hash_dcf43c26767e4249", -600);

  while(true) {
    var_ec6ccdd6bccca71e = self.velocity[2];
    var_3b153a39b1443d9d = self.velocity[2] * 0.02 + 0.5 * self.gravity * squared(0.02);
    var_82658b1e6c50e408 = self.velocity[2] + self.gravity * 0.02;
    var_b1f700964c2fb850 = (self.velocity[0] * 0.02, self.velocity[1] * 0.02, 0);
    self.velocity = (self.velocity[0], self.velocity[1], var_82658b1e6c50e408);

    if(var_ec6ccdd6bccca71e >= 0 && var_82658b1e6c50e408 < 0) {
      wait getdvarfloat(@ "hash_cd23f1b9d6e9c8ca", 0.25);
    }

    if(utility::ent_flag("has_bounced") && var_82658b1e6c50e408 < 0) {
      utility::ent_flag_clear("has_bounced");
    }

    if(self.origin[2] + var_3b153a39b1443d9d + -5 <= level.var_7837ac835106c029.var_fa795a9c34416db2.origin[2] && !utility::ent_flag("has_bounced")) {
      self.velocity = (self.velocity[0], self.velocity[1], var_82658b1e6c50e408 * -1);
      utility::ent_flag_set("has_bounced");
      playFX(utility::getfx("zombie_ball_bounce"), self.origin);
      playsoundatpos(self.origin, #"hash_1ef91b4b48404da1");
      self notify(#"hash_be05466f55c5efeb");
    }

    self.origin = self.origin + (0, 0, var_3b153a39b1443d9d) + var_b1f700964c2fb850;
    wait 0.02;
  }
}

function private function_98f2489eb60da2fc() {
  circle(level.var_7837ac835106c029.var_fa795a9c34416db2.origin, 150, (0, 0, 1), (1, 0, 0), 0, 10000);
  circle(level.var_7837ac835106c029.var_fa795a9c34416db2.origin, 300, (0, 0, 1), (0, 1, 0), 0, 10000);
}

# /