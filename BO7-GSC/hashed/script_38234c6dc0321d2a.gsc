/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_38234c6dc0321d2a.gsc
**********************************************/

#using scripts\mp\zm\systems\zm_save.gsc;
#using scripts\mp\interaction.gsc;
#using scripts\mp\zm\systems\zm_vo.gsc;
#using scripts\mp\common\weapons\weap_scarabww.gsc;
#using scripts\mp\zm\systems\zm_round_reward_bundle.gsc;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\easing;
#using scripts\common\scriptable;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\damagefeedback;
#using scripts\mp\loot\common_item;

#namespace namespace_5d17a4414aff63f6;

function private autoexec __init__system__() {
  system::register(#"hash_9e80305c34cf8aeb", undefined, undefined, &init);
}

function init() {
  if(!getdvarint(@ "hash_7e39a2e30610efde", 1)) {
    return;
  }

  level utility::flag_wait_all("zm_sat_scarab_script_astral_motes_cs_completed");
  level function_ff5082fe4919922c();

  level function_6ba81296e00f0414();
}

function private function_ff5082fe4919922c() {
  level.var_15313fda32ee3aa3 = spawnStruct();
  level.var_15313fda32ee3aa3.var_c9b8f22d382189d6 = [];
  level.var_15313fda32ee3aa3.var_6a02f400b41d36dc = utility::getStructArray("astral_mote_spawn", "targetname");
  level.var_15313fda32ee3aa3.var_cda555f949bd894f = [];
  level.var_15313fda32ee3aa3.var_6e3c6f36c083ea80 = [];

  foreach(struct in level.var_15313fda32ee3aa3.var_6a02f400b41d36dc) {
    if(struct.script_noteworthy == "forge") {
      level.var_15313fda32ee3aa3.var_cda555f949bd894f[level.var_15313fda32ee3aa3.var_cda555f949bd894f.size] = struct;
    }
  }

  level.var_15313fda32ee3aa3.var_b759989b5445e789 = utility::getStruct("forge_center", "targetname");
  level.var_15313fda32ee3aa3.var_1f1a821edcdf00b = level.var_15313fda32ee3aa3.var_b759989b5445e789.radius;
  level callback::add("special_round_start", &function_f21caa42fa17f904);

  if(level zm_quest::function_b0a5181ebe7bb905()) {
    level callback::add("on_round_start", &function_ed06cbc89f507a65);
  }

  level scriptable::scriptable_adddamagedcallback(&function_8c4121fe3b19c9b3);
  level callback::add(#"hash_db23ebf23acc8885", &function_9816680c54da63c0);
  level callback::add("usurped_power_land", &function_4776a0a96ca05cd6);

  if(level zm_save::function_1dda3554974a999e()) {
    level thread function_9f0c629ddc8a82dd();
    return;
  }

  level function_b2d1b97cc6d9006e(6);
}

function private function_9f0c629ddc8a82dd() {
  level zm_save::function_1f44a48caae2acbf();
  var_4827f53ab276e8f2 = zm_quest::function_73720cdf21c3cfd7(#"hash_76889bf443d125bb", #"hash_4e4ce48fc0c2da14");
  level function_b2d1b97cc6d9006e(var_4827f53ab276e8f2);
}

function private function_f21caa42fa17f904(params) {
  if(level zm_save::function_1dda3554974a999e()) {
    return;
  }

  function_b2d1b97cc6d9006e(6);
}

function private function_ed06cbc89f507a65(params) {
  if(level zm_save::function_1dda3554974a999e()) {
    return;
  }

  var_25f94f48fad13ab6 = level.var_15313fda32ee3aa3.var_c9b8f22d382189d6.size;

  if(var_25f94f48fad13ab6 < 4) {
    function_b2d1b97cc6d9006e(6);
    return;
  }

  var_d72b1982ba01c3b1 = 0;

  foreach(var_1057042939a83249 in level.var_15313fda32ee3aa3.var_c9b8f22d382189d6) {
    if(isDefined(var_1057042939a83249.current_struct) && var_1057042939a83249.current_struct.script_noteworthy == "forge") {
      var_d72b1982ba01c3b1 = 1;
      break;
    }
  }

  if(!var_d72b1982ba01c3b1) {
    function_c1a01b0c963ba4f1();
  }
}

function private function_c1a01b0c963ba4f1() {
  if(level.var_15313fda32ee3aa3.var_c9b8f22d382189d6.size >= 18 || level.var_15313fda32ee3aa3.var_cda555f949bd894f.size <= 0) {
    return;
  }

  var_480c5932eaad505 = utility::array_random(level.var_15313fda32ee3aa3.var_cda555f949bd894f);
  function_9ff53054c89e44ed(var_480c5932eaad505);
  level zm_quest::function_4eefe6de31f5ddab(#"hash_76889bf443d125bb", #"hash_4e4ce48fc0c2da14", function_f79b35cb34a606db());
  level callback::callback(#"hash_cafd4d00f2edf8b6");
}

function private function_b2d1b97cc6d9006e(num_to_spawn) {
  level utility::flag_wait("scriptables_ready");

  for(i = 0; i < num_to_spawn; i++) {
    if(level.var_15313fda32ee3aa3.var_c9b8f22d382189d6.size >= 18) {
      return;
    }

    if(i == 0) {
      var_53a7cee5eb8419c6 = level.var_15313fda32ee3aa3.var_cda555f949bd894f;
    } else {
      var_53a7cee5eb8419c6 = level.var_15313fda32ee3aa3.var_6a02f400b41d36dc;
    }

    var_53a7cee5eb8419c6 = arrayrandomize(var_53a7cee5eb8419c6);

    for(j = 0; j < var_53a7cee5eb8419c6.size; j++) {
      s_spawn = var_53a7cee5eb8419c6[j];
      var_82b8d7ae34870d77 = 1;

      foreach(var_1057042939a83249 in level.var_15313fda32ee3aa3.var_c9b8f22d382189d6) {
        if(distancesquared(var_1057042939a83249.origin, s_spawn.origin) < squared(250)) {
          var_82b8d7ae34870d77 = 0;
          break;
        }
      }

      if(!var_82b8d7ae34870d77) {
        s_spawn = undefined;
        waitframe();
        continue;
      }

      break;
    }

    if(!s_spawn) {
      continue;
    }

    function_9ff53054c89e44ed(s_spawn);
  }

  level zm_quest::function_4eefe6de31f5ddab(#"hash_76889bf443d125bb", #"hash_4e4ce48fc0c2da14", function_f79b35cb34a606db());
  level callback::callback(#"hash_cafd4d00f2edf8b6");
}

function private function_f79b35cb34a606db() {
  var_cc0161afe33b0d45 = 0;

  foreach(var_1057042939a83249 in level.var_15313fda32ee3aa3.var_c9b8f22d382189d6) {
    if(!var_1057042939a83249 utility::ent_flag("mote_moved_from_spawn")) {
      var_cc0161afe33b0d45++;
    }
  }

  return var_cc0161afe33b0d45;
}

function function_9ff53054c89e44ed(s_spawn, var_acbf7bfd5fda4971 = 1) {
  var_1057042939a83249 = spawnscriptable(%"hash_f0f7fe871fe20d1", s_spawn.origin, s_spawn.angles);
  var_1057042939a83249.e_mover = utility::spawn_model("tag_origin", s_spawn.origin, s_spawn.angles);
  var_1057042939a83249.e_mover.var_1057042939a83249 = var_1057042939a83249;
  var_1057042939a83249 scriptablesetparententity(var_1057042939a83249.e_mover);
  var_1057042939a83249.current_struct = s_spawn;
  level.var_15313fda32ee3aa3.var_c9b8f22d382189d6[level.var_15313fda32ee3aa3.var_c9b8f22d382189d6.size] = var_1057042939a83249;
  var_1057042939a83249.var_110cede20771938 = var_1057042939a83249.e_mover;
  var_1057042939a83249.var_66f56a71f5cd80d7 = &function_67ed7f40bfecabb7;

  if(getdvarint(@ "hash_b8ee93201da8c7fc", 1)) {
    var_1057042939a83249 function_4ff4796dbc764f93();
  }

  if(var_acbf7bfd5fda4971) {
    var_1057042939a83249.e_mover bobbing((0, 0, 1), 4, 2);
  }

  level callback::callback(#"hash_6d92532e6d7f196d", {
    #var_1057042939a83249: var_1057042939a83249
  });
  level notify(#"hash_6d92532e6d7f196d");
  return var_1057042939a83249;
}

function private function_8c4121fe3b19c9b3(einflictor, eattacker, instance, idamage, idflags, smeansofdeath, objweapon, vdir, vpoint, modelindex, partname) {
  if(instance.type != % "hash_f0f7fe871fe20d1") {
    return;
  }

  if(instance utility::ent_flag("mote_moving") || instance utility::ent_flag("mote_in_use")) {
    return;
  }

  if(namespace_fb063fc109fff64c::function_3a1514a781375202(einflictor)) {
    instance.eattacker = eattacker;
    instance thread function_93c1b3bdcf06d895();
    instance thread function_7e3986eb52189fc1();
  }
}

function private function_cb84dbb1eed98691(var_1057042939a83249) {
  if(!isDefined(var_1057042939a83249) || var_1057042939a83249.type != % "hash_f0f7fe871fe20d1") {
    return false;
  }

  if(var_1057042939a83249 utility::ent_flag("mote_moving") || var_1057042939a83249 utility::ent_flag("mote_in_use") || var_1057042939a83249 utility::ent_flag("no_grapple")) {
    return false;
  }

  return true;
}

function private function_9816680c54da63c0(params) {
  var_2854b8eb37b8a008 = params.scriptable;

  if(!function_cb84dbb1eed98691(var_2854b8eb37b8a008)) {
    return;
  }

  if(isPlayer(self)) {
    damagefeedback::updatehitmarker("standard", undefined, undefined, 0, undefined);
  }

  var_2854b8eb37b8a008 function_aaba290a61861601(self);
}

function private function_67ed7f40bfecabb7(var_1057042939a83249) {
  if(!isPlayer(self) || !isDefined(level.var_15313fda32ee3aa3) || !function_cb84dbb1eed98691(var_1057042939a83249)) {
    return false;
  }

  var_1057042939a83249 function_aaba290a61861601(self);
  return true;
}

function private function_aaba290a61861601(player) {
  if(self.e_mover) {
    self.e_mover notify(#"stop_curve");
  }

  if(self.current_struct) {
    self.current_struct = undefined;
  }

  utility::ent_flag_set("mote_moving");
  thread function_f5bf920cdaf0efcd(player);
  thread function_7e3986eb52189fc1();
}

function private function_7e3986eb52189fc1() {
  self notify(#"hash_d2a87953031ead4");
  self endon(#"hash_d2a87953031ead4");
  self endon(#"clean_up_mote");
  wait 180;

  if(!utility::ent_flag("mote_in_forge") && !self.var_648eef0ab0822c74 && !utility::ent_flag("mote_in_use")) {
    thread clean_up_mote();
  }
}

function private function_93c1b3bdcf06d895() {
  if(self.e_mover) {
    self.e_mover notify(#"stop_curve");
  }

  utility::ent_flag_set("mote_moving");
  v_start_origin = self.e_mover.origin;
  v_launch = self.e_mover.origin + (0, 0, 1) * 600;
  utility::function_7c10ea82c1e305b8("body", "idle_forge");
  self.e_mover moveTo(self.e_mover.origin + (0, 0, 15), 0.6, 0.6);
  distance = distance(self.e_mover.origin, v_launch);
  move_time = distance / 100;
  level callback::callback(#"hash_3cc6ad69f4fc9bca", {
    #var_1057042939a83249: self
  });
  self.e_mover utility::follow_spiral(10, 50, (0, 0, 1), 600, move_time, self.e_mover.origin, 3.9, undefined, undefined, 0, 0, move_time * 0.95);

  if(!self.var_648eef0ab0822c74) {
    self.e_mover moveTo(v_start_origin, move_time * 0.7, move_time / 4, move_time / 4);
    self.e_mover waittill(#"movedone");
    self notify(#"hash_773759a7b2a12f60");
    utility::function_7c10ea82c1e305b8("body", "idle");
    function_af255fa65d6d08f7(1);
  }
}

function private function_f5bf920cdaf0efcd(player) {
  self.e_mover endon(#"death");
  utility::ent_flag_set("mote_moved_from_spawn");
  level zm_quest::function_4eefe6de31f5ddab(#"hash_76889bf443d125bb", #"hash_4e4ce48fc0c2da14", function_f79b35cb34a606db());
  level callback::callback(#"hash_94cf26f78221f00c", {
    #player: player, #var_1057042939a83249: self
  });
  self setscriptablepartstate("body", "grabbed");

  if(function_1de2a456e1ff2e6e(player)) {
    function_a77af03d7d28b3e1(player);
    return;
  }

  var_2703026dc982147c = player getcentroid();
  var_e56e6defeb358835 = vectorNormalize(self.e_mover.origin - var_2703026dc982147c);
  var_7f7a59c9f2197bd4 = var_2703026dc982147c + var_e56e6defeb358835 * 50;
  var_7f7a59c9f2197bd4 = getclosestpointonnavmesh(var_7f7a59c9f2197bd4);
  var_7f7a59c9f2197bd4 += (0, 0, 50);
  distance = distance(self.e_mover.origin, var_7f7a59c9f2197bd4);
  move_time = distance / 800;
  jitter_strength = clamp(distance / 100, 0.3, 5);
  deceleration_time = distance > 350 ? move_time / 5 : move_time / 2;
  self.e_mover function_690ea02774aaaeaf(move_time, var_7f7a59c9f2197bd4, 0, deceleration_time, jitter_strength);
  function_af255fa65d6d08f7();
}

function function_690ea02774aaaeaf(var_407f503d55badee3, var_7f7a59c9f2197bd4, acceleration_time = 0, deceleration_time = 0, jitter_strength = 1) {
  self endon(#"death");
  start_origin = self.origin;
  start_time = gettime();
  time_elapsed = 0;
  var_9e77f887aabaa9f7 = var_407f503d55badee3 - deceleration_time;

  while(time_elapsed < var_407f503d55badee3) {
    if(!isDefined(self)) {
      break;
    }

    var_11f899aa77e6099c = min(1, time_elapsed / var_407f503d55badee3);
    var_1ccc664edf819117 = easing::ease_power(0, 1, var_11f899aa77e6099c, acceleration_time > 0, deceleration_time > 0);
    target_pos = (1 - var_1ccc664edf819117) * start_origin + var_1ccc664edf819117 * var_7f7a59c9f2197bd4;

    if(acceleration_time > 0 && time_elapsed <= acceleration_time) {
      jitter_scalar = easing::ease_power(0, jitter_strength, time_elapsed / acceleration_time, 1, 0);
    } else if(deceleration_time > 0 && time_elapsed >= var_9e77f887aabaa9f7) {
      jitter_scalar = easing::ease_power(jitter_strength, 0, (time_elapsed - var_9e77f887aabaa9f7) / deceleration_time, 0, 1);
    } else {
      jitter_scalar = jitter_strength;
    }

    var_a05dccfd7258f88a = (randomfloatrange(-1, 1) * jitter_scalar, randomfloatrange(-1, 1) * jitter_scalar, randomfloatrange(-1, 1) * jitter_scalar);
    new_pos = target_pos + var_a05dccfd7258f88a;
    self moveTo(new_pos, level.framedurationseconds);
    self waittill(#"movedone");
    time_elapsed = utility::function_6f5d2e1f1ff70482(gettime() - start_time);
  }
}

function private function_4ff4796dbc764f93() {
  self.interaction = interaction::function_2558ae94964fd952(self, &function_6c5422647d4d47e2, undefined, undefined, &function_467c7c7696c81dcf);
  self.interaction.var_1057042939a83249 = self;
  self setscriptablepartstate("usable", "usable");
}

function private function_6c5422647d4d47e2(player) {
  if(player && player.interactions_disabled) {
    return;
  }

  if(self.var_1057042939a83249 utility::ent_flag("mote_in_use") || self.var_1057042939a83249 utility::ent_flag("mote_in_forge") || self.var_1057042939a83249 utility::ent_flag("mote_moving") || self.var_1057042939a83249.var_648eef0ab0822c74) {
    return;
  }

  var_cdbf41de8853ec2f = getclosestpointonnavmesh(self.var_1057042939a83249.origin);

  if(var_cdbf41de8853ec2f && distancesquared(var_cdbf41de8853ec2f, self.var_1057042939a83249.origin) <= squared(150)) {
    if(!level utility::flag("first_mote_loot_vo_played")) {
      level utility::flag_set("first_mote_loot_vo_played");
      player utility::delaythread(1, &zm_vo::function_8c1a12974bd11f01, #"hash_711383f504d11112");
    }

    level function_4df7c15a9c9b6d9d(self.var_1057042939a83249, var_cdbf41de8853ec2f);
  }
}

function private function_467c7c7696c81dcf(interact, player) {
  return {
    #string: &"", #type: "HINT_NOBUTTON"};
}

function private function_4df7c15a9c9b6d9d(var_1057042939a83249, var_cdbf41de8853ec2f) {
  level endon(#"game_ended");
  var_1057042939a83249 setscriptablepartstate("usable", "off");
  var_1057042939a83249 utility::ent_flag_set("mote_in_use");
  var_983f12b6a7563e04 = var_1057042939a83249.origin;
  level callback::callback(#"hash_aaf65c4358cf66a2", {
    #var_1057042939a83249: var_1057042939a83249
  });
  var_1057042939a83249 clean_up_mote();
  spawnoptions = common_item::function_f5dfaa3bbdf99a33(var_cdbf41de8853ec2f, var_983f12b6a7563e04);
  spawnoptions.var_9161cf0784b6951d = 0;
  spawnoptions.var_2321e933cbdf46d8 = 8;
  spawnoptions.var_34444f0dda11f0d5 = 8;
  spawnoptions.var_18608bd8660b3a19 = 2;
  spawnoptions.var_789c456dda9c8572 = var_983f12b6a7563e04;
  var_8b5270de14dff72e = namespace_cd6e66e0a099c35f::function_8cbad2bff5b7cc1("sat_zm_scarab_astral_mote_round_rewards", "default");
  spawnoptions.var_44d5025c8cfbd48e = var_8b5270de14dff72e.size;

  if(utility::percent_chance(3)) {
    additionalitems = namespace_cd6e66e0a099c35f::function_8cbad2bff5b7cc1("sat_zm_scarab_astral_mote_round_rewards", "default");
    var_8b5270de14dff72e = arraycombine(var_8b5270de14dff72e, additionalitems);
  }

  for(i = 0; i < var_8b5270de14dff72e.size; i++) {
    var_c46478ea26ca5613 = var_8b5270de14dff72e[i];

    if(!var_c46478ea26ca5613) {
      continue;
    }

    common_item::function_61c2c0251e742ffd(var_c46478ea26ca5613, undefined, spawnoptions);
    wait 0.1;
  }
}

function private function_1de2a456e1ff2e6e(player) {
  if(distance2dsquared(player.origin, level.var_15313fda32ee3aa3.var_b759989b5445e789.origin) < squared(level.var_15313fda32ee3aa3.var_1f1a821edcdf00b)) {
    return true;
  }

  return false;
}

function private function_a77af03d7d28b3e1(player) {
  self.e_mover endon(#"death");
  self setscriptablepartstate("usable", "off");
  utility::ent_flag_set("mote_in_forge");

  if(level.var_15313fda32ee3aa3.var_6e3c6f36c083ea80.size >= 1) {
    foreach(var_1057042939a83249 in level.var_15313fda32ee3aa3.var_6e3c6f36c083ea80) {
      level.var_15313fda32ee3aa3.var_6e3c6f36c083ea80 = arrayremove(level.var_15313fda32ee3aa3.var_6e3c6f36c083ea80, var_1057042939a83249);
      var_1057042939a83249 setscriptablepartstate("body", "despawn");
      utility::delaythread(0.5, &function_61145f6050d28889, var_1057042939a83249);
    }
  }

  level.var_15313fda32ee3aa3.var_6e3c6f36c083ea80[level.var_15313fda32ee3aa3.var_6e3c6f36c083ea80.size] = self;
  self setscriptablepartstate("health", "ignore_damage");
  self setscriptablepartstate("grapple", "off");
  utility::ent_flag_set("mote_moving");
  var_58d09328015d2828 = player getcentroid();
  var_58d09328015d2828 = (var_58d09328015d2828[0], var_58d09328015d2828[1], level.var_15313fda32ee3aa3.var_b759989b5445e789.origin[2]);
  self.e_mover moveTo(var_58d09328015d2828, 1);
  self.e_mover waittill(#"movedone");
  level utility::flag_set("astral_mote_in_forge_area");
  level callback::callback(#"hash_5c9ab8f9aa9fa81b", {
    #var_1057042939a83249: self
  });
  self setscriptablepartstate("body", "idle_forge");
  utility::function_7c10ea82c1e305b8("extra_explosion_fx", "on");
  var_32b5f0bc77155033 = distance2d(self.e_mover.origin, level.var_15313fda32ee3aa3.var_b759989b5445e789.origin);
  self.e_mover utility::follow_spiral(var_32b5f0bc77155033, 150, (0, 0, 0), 0, 3.5, level.var_15313fda32ee3aa3.var_b759989b5445e789.origin, 5);
  thread function_e9dbcd7d40a34341();
}

function function_e9dbcd7d40a34341() {
  level endon(#"overcharge_motes_active");

  if(level utility::flag("overcharge_motes_active")) {
    return;
  }

  while(true) {
    self.e_mover thread utility::follow_circle(150, 2, level.var_15313fda32ee3aa3.var_b759989b5445e789.origin, 1);
    self.e_mover waittill(#"hash_178b30eec613e765");
  }
}

function function_9061591a110584b5() {
  level utility::flag_set("overcharge_motes_active");

  foreach(var_1057042939a83249 in level.var_15313fda32ee3aa3.var_6e3c6f36c083ea80) {
    var_1057042939a83249 thread function_2c397d66a4054b07();
  }
}

function private function_2c397d66a4054b07() {
  var_1057042939a83249 = self;
  var_1057042939a83249.e_mover endon(#"death");
  level.var_15313fda32ee3aa3.var_c9b8f22d382189d6 = arrayremove(level.var_15313fda32ee3aa3.var_c9b8f22d382189d6, var_1057042939a83249);
  level.var_15313fda32ee3aa3.var_6e3c6f36c083ea80 = arrayremove(level.var_15313fda32ee3aa3.var_6e3c6f36c083ea80, var_1057042939a83249);
  var_1057042939a83249.e_mover notify(#"hash_85eaafb1a4703057");
  var_1057042939a83249.e_mover notify(#"hash_2da5abc0d9cf41ac");
  var_1057042939a83249 setscriptablepartstate("body", "fly_into_forge");
  var_1057042939a83249.e_mover utility::follow_spiral(150, 0, (0, 0, 0), 0, 1.5, level.var_15313fda32ee3aa3.var_b759989b5445e789.origin, 3);
  playworldsound(var_1057042939a83249.origin, #"hash_f58df4f625baa44f");
  var_491266d2d2a0808 = spawnscriptable(%"hash_f0f7fe871fe20d1", var_1057042939a83249.origin, var_1057042939a83249.angles);
  var_491266d2d2a0808 setscriptablepartstate("body", "fly_into_forge");
  var_491266d2d2a0808.e_mover = utility::spawn_model("tag_origin", var_1057042939a83249.origin, var_1057042939a83249.angles);
  var_491266d2d2a0808 utility::scriptable_setparententity(var_491266d2d2a0808.e_mover);
  var_1057042939a83249 function_5a1de8ae888b8b1a(level.var_790317d5e6e353b3.var_c6b9e23aac03b4d0[0]);
  var_491266d2d2a0808 function_5a1de8ae888b8b1a(level.var_790317d5e6e353b3.var_c6b9e23aac03b4d0[1]);
  var_1057042939a83249.e_mover waittill(#"off_bezier_curve");
  level notify(#"motes_in_forge_charged_braziers");
  var_1057042939a83249 clean_up_mote("despawn_explo");
  var_491266d2d2a0808 clean_up_mote("despawn_explo");
  level utility::flag_clear("overcharge_motes_active");
}

function private function_5a1de8ae888b8b1a(Brazier) {
  var_1057042939a83249 = self;
  start_pos = var_1057042939a83249.e_mover.origin;
  end_pos = Brazier.origin + (0, 0, 25);
  midpoint = (start_pos + end_pos) / 2;
  control_point = midpoint + (0, 0, 215);
  var_1057042939a83249.e_mover thread utility::function_8001268940441423(start_pos, end_pos, control_point, 0.75);
}

function clean_up_mote(str_state) {
  if(!self) {
    return;
  }

  if(self.var_648eef0ab0822c74) {
    return;
  }

  self.var_be69453720c739ad = 1;
  self notify(#"clean_up_mote");
  logstring("Mote cleaned up at " + self.origin + " with state " + str_state);

  if(arraycontains(level.var_15313fda32ee3aa3.var_c9b8f22d382189d6, self)) {
    level.var_15313fda32ee3aa3.var_c9b8f22d382189d6 = arrayremove(level.var_15313fda32ee3aa3.var_c9b8f22d382189d6, self);
  }

  if(arraycontains(level.var_15313fda32ee3aa3.var_6e3c6f36c083ea80, self)) {
    level.var_15313fda32ee3aa3.var_6e3c6f36c083ea80 = arrayremove(level.var_15313fda32ee3aa3.var_6e3c6f36c083ea80, self);
  }

  self setscriptablepartstate("body", str_state ?? "despawn");
  utility::delaythread(1, &function_61145f6050d28889, self);
  level callback::callback(#"hash_f6fe6e9f66f0e5f4");
}

function private function_61145f6050d28889(var_1057042939a83249) {
  assert(!var_1057042939a83249.var_648eef0ab0822c74, "<dev string:x24>");

  if(var_1057042939a83249.e_mover) {
    var_1057042939a83249.e_mover delete();
  }

  if(var_1057042939a83249) {
    var_1057042939a83249 freescriptable();
  }
}

function function_af255fa65d6d08f7(var_92a5b32b3fca8541 = 0) {
  level callback::callback(#"hash_aea7afa2ef607bca", {
    #var_1057042939a83249: self
  });
  self setscriptablepartstate("body", "idle");
  var_885ae7b997cb36 = var_92a5b32b3fca8541 ? (0, 0, -1) : (0, 0, 1);
  self.e_mover bobbing(var_885ae7b997cb36, 4, 2);
  utility::ent_flag_clear("mote_moving");
}

function private function_4776a0a96ca05cd6(params) {
  if(params.var_55bc4979ee147531) {
    if(!level utility::flag("its_raining")) {
      return;
    }

    var_69920889d77b6206 = getentitylessscriptablearray(%"hash_f0f7fe871fe20d1", undefined, params.var_55bc4979ee147531, 64);

    if(var_69920889d77b6206.size >= 1) {
      params.equipinfo.var_8734182cd0379cd7 = 1;
      level utility::delaythread(0.05, &function_24b3d440708b288, params);

      if(isPlayer(params.player)) {
        params.player damagefeedback::updatehitmarker("standard", undefined, undefined, 0, undefined);
      }
    } else {
      level function_4c56fc9bf21b715(params.var_55bc4979ee147531, params.player);
    }

    foreach(var_1057042939a83249 in var_69920889d77b6206) {
      if(!var_1057042939a83249 utility::ent_flag("mote_in_use") || var_1057042939a83249.var_648eef0ab0822c74) {
        level function_c87ccf324024219f(var_1057042939a83249, params.player);
      }
    }
  }
}

function private function_24b3d440708b288(params) {
  if(params.equipinfo) {
    params.equipinfo.var_8734182cd0379cd7 = 0;
  }
}

function private function_4c56fc9bf21b715(var_55bc4979ee147531, player) {
  for(var_8af4bb0185feb88 = 1; var_8af4bb0185feb88 <= 4; var_8af4bb0185feb88++) {
    var_5b6fc0847b50a220 = utility::getStruct("sst_head_center" + var_8af4bb0185feb88);

    if(level utility::flag("sst_asey_check" + var_8af4bb0185feb88) && !level utility::flag("sst_made_nice" + var_8af4bb0185feb88)) {
      if(distance(var_55bc4979ee147531, var_5b6fc0847b50a220.origin) <= 64) {
        var_1057042939a83249 = function_9ff53054c89e44ed(var_5b6fc0847b50a220);
        var_1057042939a83249.var_648eef0ab0822c74 = 1;
        var_1057042939a83249.var_8af4bb0185feb88 = var_8af4bb0185feb88;

        if(isPlayer(player)) {
          player damagefeedback::updatehitmarker("standard", undefined, undefined, 0, undefined);
        }

        level function_c87ccf324024219f(var_1057042939a83249, player);
        logstring("expected to find monkey at temple: " + var_8af4bb0185feb88 + " but didn't, so hit failsafe 1");
        function_edb6620471493f5d(var_5b6fc0847b50a220.origin);
      }
    }
  }
}

function function_716ebb0b24af874a() {
  level endon(#"sst_made_nice_all");

  while(true) {
    for(var_8af4bb0185feb88 = 1; var_8af4bb0185feb88 <= 4; var_8af4bb0185feb88++) {
      if(level utility::flag("sst_asey_check" + var_8af4bb0185feb88) && !level utility::flag("sst_made_nice" + var_8af4bb0185feb88)) {
        var_5b6fc0847b50a220 = utility::getStruct("sst_head_center" + var_8af4bb0185feb88);
        var_69920889d77b6206 = getentitylessscriptablearray(%"hash_f0f7fe871fe20d1", undefined, var_5b6fc0847b50a220.origin, 64);

        if(var_69920889d77b6206.size > 0) {
          continue;
        }

        var_1057042939a83249 = function_9ff53054c89e44ed(var_5b6fc0847b50a220, 0);
        var_1057042939a83249.var_648eef0ab0822c74 = 1;
        var_1057042939a83249.var_8af4bb0185feb88 = var_8af4bb0185feb88;
        logstring("expected to find monkey at temple: " + var_8af4bb0185feb88 + " but didn't, so hit failsafe 2");
        function_edb6620471493f5d(var_5b6fc0847b50a220.origin);
      }
    }

    wait 1;
  }
}

function private function_edb6620471493f5d(var_d28da43959472613) {
  var_53f00c70fb6e2670 = gettime() / 1000;
  logstring("monkey found missing at: " + var_53f00c70fb6e2670 + " seconds from level start. Generating snapshot: ");

  foreach(player in level.players) {
    var_3dcff50288da379e = player getplayerclientnum();
    var_e94d3e1b606a3040 = player.origin;
    var_aadce114e6fbcfe5 = distance(var_e94d3e1b606a3040, var_d28da43959472613);
    logstring("Player " + var_3dcff50288da379e + " was at: " + var_e94d3e1b606a3040 + " which is " + var_aadce114e6fbcfe5 + " units from expected loc");
  }
}

function private function_c87ccf324024219f(var_1057042939a83249, player) {
  var_1057042939a83249 utility::ent_flag_set("mote_in_use");
  params = spawnStruct();
  params.attacker = player;
  params.origin = var_1057042939a83249.origin;
  params.var_1057042939a83249 = var_1057042939a83249;

  if(utility::issharedfuncdefined(#"zm", #"hash_e0b1c7d4bf83c32e")) {
    params thread utility::callsharedfunc(#"zm", #"hash_e0b1c7d4bf83c32e", params);
  }

  level callback::callback(#"hash_f66882b6a668fd78", params);
  var_1057042939a83249 clean_up_mote("despawn_lightning");
}

function private function_6ba81296e00f0414() {
  devgui::function_9082edeb5db93280("<dev string:x56>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x6e>", "<dev string:x85>", &function_48174472e20b337e);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x9b>", "<dev string:xb0>", &function_40052c3246f002bf);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xca>", "<dev string:xde>", &function_f33f91450600ac0e);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xf1>", "<dev string:x103>", &function_7b835d69bd6ad922);
  devgui::function_77df7fe7dd273e10();
}

function private function_f33f91450600ac0e() {
  s_spawn = spawnStruct();
  s_spawn.origin = level.players[0].origin + (0, 0, 48);
  s_spawn.var_b6a2148450c57614 = level.players[0].angles;
  function_9ff53054c89e44ed(s_spawn);
}

function private function_48174472e20b337e() {
  foreach(s_spawn in level.var_15313fda32ee3aa3.var_6a02f400b41d36dc) {
    function_9ff53054c89e44ed(s_spawn);
  }
}

function private function_40052c3246f002bf() {
  random_spawn = level.var_15313fda32ee3aa3.var_cda555f949bd894f[0];
  var_1057042939a83249 = function_9ff53054c89e44ed(random_spawn);
  var_1057042939a83249 function_a77af03d7d28b3e1(level.players[0]);
}

function private function_ba153e2a8f7206f2() {}

function private function_7b835d69bd6ad922() {
  iprintlnbold("<dev string:x11b>");

  foreach(var_1057042939a83249 in level.var_15313fda32ee3aa3.var_c9b8f22d382189d6) {
    function_61145f6050d28889(var_1057042939a83249);
  }
}

# /