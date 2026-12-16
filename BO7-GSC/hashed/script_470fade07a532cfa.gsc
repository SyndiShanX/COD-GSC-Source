/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_470fade07a532cfa.gsc
**********************************************/

#using scripts\mp\zm\systems\time_travel.gsc;
#using script_49e4a4c208f44b76;
#using scripts\mp\zm\systems\zm_vo.gsc;
#using scripts\mp\zm\systems\zm_round_reward_bundle.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\ai\aitypes\zombie_ghoul\zombie_ghoul_blast_attack.gsc;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\devgui;
#using scripts\common\scriptable;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\loot\common_item;

#namespace namespace_f711b4058f44f2aa;

function private autoexec __init__system__() {
  system::register(#"hash_14b54f1860895909", undefined, undefined, &post_init);
}

function post_init() {
  if(!getdvarint(@ "hash_bb9c6e9d56b8b577", 0)) {
    return;
  }

  if(game_utility::function_21211f3255f8ea58()) {
    return;
  }

  level._effect["dbee_cover_fx"] = loadfxasset("vfx_sat_levels_zm_firefly_fog_spawning");
  level._effect["dbee_dust"] = loadfxasset("vfx_sat_energy_trail");
  zm_quest::register_quest_step(#"hash_3fbb6b49a0ac2613", #"trigger_mannequin", &function_cb8737830d06a613, &function_c42cec83de62c902);
  zm_quest::register_quest_step(#"hash_3fbb6b49a0ac2613", #"kill_mannequin", &function_f90819c0d23e6df7, &function_cf3909756edda410);
  namespace_e6ca86cd83989b58::function_bb2be6939cc4c949();
  level utility::flag_wait_all("zm_sat_mantis_quest_ee_dblink_cs_completed", "zm_quest_initialized", "scriptables_ready", "begin_round_logic");

  while(function_76849116fd0c51ff()) {
    if(getdvarint(@ "hash_1ef28e19509f7f3e", 0)) {
      break;
    }

    wait 1;
  }

  level thread zm_quest::start_quest(#"hash_3fbb6b49a0ac2613");

  level thread init_debug();
}

function function_76849116fd0c51ff() {
  wwq = level.var_d5276f667352396b[#"hash_14b84c237e411165"];
  return wwq && !wwq.completed;
}

function function_31f222a468951ec0() {
  var_c70991ae953ae29b = ["m1", "m2", "m3", "m4"];

  if(zm_quest::function_73720cdf21c3cfd7(#"hash_3fbb6b49a0ac2613", #"hash_3a465a0b39865b8b")) {
    var_25a63701fd510264 = zm_quest::function_73720cdf21c3cfd7(#"hash_3fbb6b49a0ac2613", #"hash_3a465a0b39865b8b");
  } else {
    var_25a63701fd510264 = randomint(var_c70991ae953ae29b.size);
    zm_quest::function_4eefe6de31f5ddab(#"hash_3fbb6b49a0ac2613", #"hash_3a465a0b39865b8b", var_25a63701fd510264);
  }

  var_4f9bae735c3058f7 = var_c70991ae953ae29b[var_25a63701fd510264];
  var_7eb57f76b604980f = utility::getStructArray("db_ee_m_loc_future", "script_noteworthy");

  foreach(loc in var_7eb57f76b604980f) {
    if(loc.script_label == var_4f9bae735c3058f7) {
      function_e507594f548c01d0(loc.origin, loc.angles);
    }
  }

  var_8a2b2b4f1c1849ac = utility::getStructArray("db_ee_m_loc_past", "script_noteworthy");

  foreach(loc in var_8a2b2b4f1c1849ac) {
    if(loc.script_label == var_4f9bae735c3058f7) {
      level.var_ba5e74e6797ca70d = spawnscriptable("zm_sat_mantis_dblink_ee_mannquin_p", loc.origin, loc.angles);
      level.var_ba5e74e6797ca70d.var_604c60be41fab00b = utility::getStruct(loc.target, "targetname").origin;
    }
  }
}

function function_e507594f548c01d0(v_pos, v_ang) {
  playFX(level._effect["dbee_cover_fx"], v_pos + (0, 0, 50));
  playsoundatpos(v_pos + (0, 0, 50), #"hash_207fe2e238961aa4");
  level.var_ba5e5ee6797c76ab = spawnscriptable("zm_sat_mantis_dblink_ee_mannquin_f", v_pos, v_ang);
  level.var_29d4803dfdca231c = utility::spawn_model("tag_origin", v_pos, v_ang);
  level.var_ba5e5ee6797c76ab scriptablesetparententity(level.var_29d4803dfdca231c);
  playFXOnTag(level._effect["dbee_dust"], level.var_29d4803dfdca231c, "tag_origin");

  if(!isDefined(level.var_94a274233a48fccd)) {
    level.var_94a274233a48fccd = getEnt("dbee_manq_clp", "script_noteworthy");

    if(level.var_94a274233a48fccd && level.var_29d4803dfdca231c) {
      level.var_94a274233a48fccd solid();
      level.var_94a274233a48fccd disconnectPaths();
      level.var_94a274233a48fccd.origin = level.var_29d4803dfdca231c.origin + (0, 0, 30);
      level.var_94a274233a48fccd linkTo(level.var_29d4803dfdca231c);
    }
  }

  level.var_ba5e5ee6797c76ab thread drawsphere();
}

function function_f4166ac2e3cadf86() {
  level endon(#"game_ended");

  while(!utility::flag("start_boss_fight")) {
    wait 1;
  }

  level notify(#"dbee_mannequin_cleanup");
}

function function_cb8737830d06a613(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    return;
  }

  function_31f222a468951ec0();
  level thread function_da278819119d1f9c();
  level waittill(#"hash_3ce6bf3b99a287e6");
  level.var_29d4803dfdca231c rotateTo(level.var_169f5eaa277d9c7d.angles + (0, -180, 0), 0.1);
}

function function_c42cec83de62c902(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    function_31f222a468951ec0();
  }
}

function function_da278819119d1f9c(players) {
  level endon(#"game_ended");
  level endon(#"hash_3ce6bf3b99a287e6");
  var_e7ac3a162b5d1f2 = level.var_ba5e5ee6797c76ab.origin + (0, 0, 50);

  if(!isDefined(players)) {
    players = level.players;
  }

  foreach(player in players) {
    player.var_84fd5cf96aa94aed = 0;
  }

  while(true) {
    foreach(player in players) {
      if(!isalive(player)) {
        continue;
      }

      if(function_e6c913f7ca81c8cd(player, var_e7ac3a162b5d1f2, 200)) {
        if(!player.var_84fd5cf96aa94aed) {
          player.var_84fd5cf96aa94aed = 1;
          player thread function_598849cca77f04e1();
        }

        continue;
      }

      if(player.var_84fd5cf96aa94aed) {
        player.var_84fd5cf96aa94aed = 0;
        player notify(#"hash_a3eb6420f934035c");
        player stoplocalsound("evt_zm_mantis_ee_db_riser");
        player playlocalsound(#"hash_a07be9b03c81114e");
      }
    }

    waitframe();
  }
}

function function_e6c913f7ca81c8cd(player = level.players[0], var_2122430e7e03235b, dis) {
  var_2c76b71442b9659b = player getEye();

  if(distance(var_2c76b71442b9659b, var_2122430e7e03235b) > dis) {
    return false;
  }

  if(abs(var_2c76b71442b9659b[2] - var_2122430e7e03235b[2]) > 100) {
    return false;
  }

  if(!utility::within_fov(var_2c76b71442b9659b, player getplayerangles(), var_2122430e7e03235b, cos(40))) {
    return false;
  }

  if(!sighttracepassed(player getEye(), var_2122430e7e03235b, 0, undefined)) {
    return false;
  }

  return true;
}

function function_598849cca77f04e1() {
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"hash_a3eb6420f934035c");
  self playlocalsound(#"evt_zm_mantis_ee_db_riser");
  wait 5;
  level notify(#"hash_3ce6bf3b99a287e6");

  if(isDefined(level.var_29d4803dfdca231c)) {
    self playsoundtoplayer(#"hash_f22de827543f5b03", self, level.var_29d4803dfdca231c);
  }

  thread play_vo(#"hash_a3b44093d6feb0e2", 0);
  level.var_169f5eaa277d9c7d = self;
}

function function_f90819c0d23e6df7(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    return;
  }

  level utility::flag_wait("begin_round_logic");

  if(namespace_45988aed0166403c::function_c81048da0a68bc6e().name == "future") {
    if(!level.var_169f5eaa277d9c7d) {
      level.var_169f5eaa277d9c7d = function_1898b1224a8a340f();
    }
  }

  scriptable::scriptable_adddamagedcallback(&function_53bb8b0fff54262a);
  level thread function_63d76c56c5df3a02();
  level thread function_116a48b4e916e8b6();
  level thread function_dfbeceb83667a12e();
  level thread function_f4166ac2e3cadf86();
  level utility::flag_wait("dbee_completed");

  foreach(player in level.players) {
    player playsoundtoplayer("evt_ee_complete_success_stinger", player);
  }
}

function function_cf3909756edda410(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    if(level.var_ba5e5ee6797c76ab) {
      level.var_ba5e5ee6797c76ab freescriptable();
    }

    if(level.var_94a274233a48fccd) {
      level.var_94a274233a48fccd delete();
    }

    if(level.var_29d4803dfdca231c) {
      level.var_29d4803dfdca231c delete();
    }

    if(level.var_ba5e74e6797ca70d) {
      level.var_ba5e74e6797ca70d freescriptable();
    }
  }
}

function function_c1aeea615e1cc314() {
  level endon(#"game_ended");
  level.var_2d647747067faf5e = [];

  while(level.var_169f5eaa277d9c7d) {
    level.var_2d647747067faf5e[level.var_2d647747067faf5e.size] = level.var_169f5eaa277d9c7d.origin;
    waitframe();
  }
}

function function_b611c9f268869612() {
  level endon(#"game_ended");
  level endon(#"dbee_completed");
  level endon(#"dbee_player_catched");
  level endon(#"dbee_mannequin_cleanup");
  level endon(#"dbee_player_death");
  self endon(#"death");

  while(true) {
    if(utility::flag("dbee_mannequin_stops")) {
      wait 1;
      continue;
    }

    if(level.var_2d647747067faf5e.size > 30) {
      if(!isDefined(self)) {
        return;
      }

      playFX(level._effect["dbee_cover_fx"], self.origin + (0, 0, 50));
      playsoundatpos(self.origin + (0, 0, 50), #"hash_9975766607f050b1");
      var_59f3071149555374 = level.var_2d647747067faf5e[level.var_2d647747067faf5e.size - 30];

      if(level.var_94a274233a48fccd) {
        level.var_94a274233a48fccd connectpaths();
        level.var_94a274233a48fccd notsolid();
      }

      waitframe();
      self.origin = getclosestpointonnavmesh(var_59f3071149555374);
      waitframe();

      if(level.var_94a274233a48fccd) {
        level.var_94a274233a48fccd disconnectPaths();
        level.var_94a274233a48fccd solid();
      }

      var_247d22c685c1b9db = level.var_169f5eaa277d9c7d.origin - self.origin;
      var_247d22c685c1b9db = (var_247d22c685c1b9db[0], var_247d22c685c1b9db[1], 0);
      self.angles = axistoangles(var_247d22c685c1b9db, vectorcross(var_247d22c685c1b9db, (0, 0, 1)), (0, 0, 1));
      playFX(level._effect["dbee_cover_fx"], self.origin + (0, 0, 50));
      playsoundatpos(self.origin + (0, 0, 50), #"hash_207fe2e238961aa4");
      level.var_2d647747067faf5e = [];
      zombie_utils::function_607ff821e430d594(self.origin, 100);
      function_53be13fd64653e21();
      wait 5;
    }

    waitframe();
  }
}

function function_53be13fd64653e21() {
  foreach(player in level.players) {
    if(distance(self.origin, player.origin) < 30) {
      level.var_94a274233a48fccd notsolid();
      level.var_94a274233a48fccd connectpaths();
      player namespace_e6ca86cd83989b58::function_8ea31b9698792c75();
      player earthquakeforplayer(0.2, 2, player.origin, 500);
      player playRumbleOnEntity("damage_light");
      player playSound(#"hash_4e3290265d1b422d");
      level notify(#"dbee_player_catched");
    }
  }
}

function function_e9743e7e36a00737() {
  level endon(#"game_ended");
  level endon(#"dbee_completed");
  level endon(#"dbee_player_catched");
  level endon(#"dbee_mannequin_cleanup");
  level endon(#"dbee_mannequin_killed");
  level endon(#"dbee_player_death");

  while(level.var_169f5eaa277d9c7d) {
    var_9b0b4e8fa91e12c4 = 0;

    foreach(player in level.players) {
      if(function_e6c913f7ca81c8cd(player, level.var_ba5e5ee6797c76ab.origin + (0, 0, 50), 9999)) {
        var_9b0b4e8fa91e12c4 = 1;
        break;
      }
    }

    if(var_9b0b4e8fa91e12c4) {
      if(!utility::flag("dbee_mannequin_stops")) {
        utility::flag_set("dbee_mannequin_stops");
      }
    } else if(utility::flag("dbee_mannequin_stops")) {
      utility::flag_clear("dbee_mannequin_stops");
    }

    waitframe();
  }
}

function function_1898b1224a8a340f() {
  if(level.players.size == 1) {
    new_target = level.players[0];
  } else {
    if(!isDefined(var_b249b4cf224fbc16)) {
      var_b249b4cf224fbc16 = [];
    }

    foreach(player in level.players) {
      if(player == level.var_b171be83333ae4b1) {
        continue;
      }

      var_b249b4cf224fbc16[var_b249b4cf224fbc16.size] = player;
    }

    new_target = utility::array_random(var_b249b4cf224fbc16);
  }

  return new_target;
}

function function_53bb8b0fff54262a(einflictor, eattacker, instance, idamage, idflags, smeansofdeath, objweapon, vdir, vpoint, modelindex, partname) {
  if(!isDefined(instance) || !instance getscriptablehaspart("dbee_mannequin_health")) {
    return;
  }

  if(level utility::flag("dbee_mannequin_killed")) {
    return;
  }

  if(!isPlayer(eattacker)) {
    return;
  }

  level utility::flag_set("dbee_mannequin_killed");
  playsoundatpos(eattacker.origin, "evt_zm_firefly_ee_mrpeeks_stinger");
  eattacker thread play_vo(#"hash_14712ab2f16a1ee3", 1);
}

function function_63d76c56c5df3a02() {
  level endon(#"game_ended");
  wait 3;

  if(level.var_ba5e5ee6797c76ab) {
    level.var_ba5e5ee6797c76ab setscriptablepartstate("audio", "on");
  }

  if(level.var_169f5eaa277d9c7d) {
    level thread function_c1aeea615e1cc314();
    level.var_29d4803dfdca231c thread function_b611c9f268869612();
    level thread function_e9743e7e36a00737();
    level thread function_d8dccfb00bb1e8c9();
  }
}

function function_d8dccfb00bb1e8c9() {
  level endon(#"game_ended");
  level endon(#"dbee_player_catched");
  level endon(#"dbee_mannequin_cleanup");
  level endon(#"timetravel_ongoing");

  if(level.var_169f5eaa277d9c7d) {
    level.var_169f5eaa277d9c7d waittill(#"death_or_disconnect");
    level notify(#"dbee_player_death");
  }
}

function function_116a48b4e916e8b6() {
  level endon(#"game_ended");
  level endon(#"dbee_mannequin_killed");

  while(!utility::flag("dbee_mannequin_killed")) {
    level utility::waittill_any("dbee_player_catched", "dbee_mannequin_cleanup", "timetravel_ongoing", "dbee_player_death");
    playFX(level._effect["dbee_cover_fx"], level.var_29d4803dfdca231c.origin + (0, 0, 50));
    playsoundatpos(level.var_29d4803dfdca231c.origin + (0, 0, 50), #"hash_9975766607f050b1");
    level.var_ba5e5ee6797c76ab freescriptable();
    level.var_29d4803dfdca231c delete();
    level.var_b171be83333ae4b1 = level.var_169f5eaa277d9c7d;
    level.var_169f5eaa277d9c7d = undefined;
    wait 30;

    while(namespace_45988aed0166403c::function_c81048da0a68bc6e().name != "future" || utility::flag("start_boss_fight")) {
      wait 1;
    }

    level.var_169f5eaa277d9c7d = function_1898b1224a8a340f();

    if(level.var_169f5eaa277d9c7d) {
      var_a6498bd7370cd6f3 = getclosestpointonnavmesh(level.var_169f5eaa277d9c7d.origin + anglesToForward(level.var_169f5eaa277d9c7d.angles) * 300);
      function_e507594f548c01d0(var_a6498bd7370cd6f3, level.var_169f5eaa277d9c7d.angles + (0, 180, 0));
    }

    level thread function_63d76c56c5df3a02();
  }
}

function function_dfbeceb83667a12e() {
  level endon(#"game_ended");
  level utility::waittill_any("dbee_mannequin_killed");

  if(level.var_94a274233a48fccd) {
    level.var_94a274233a48fccd delete();
  }

  if(level.var_29d4803dfdca231c) {
    level.var_29d4803dfdca231c.var_58874397296b885a freescriptable();
    level.var_29d4803dfdca231c delete();
  }

  level thread function_573094cd67647980(level.var_ba5e74e6797ca70d.origin + (0, 0, 50), level.var_ba5e74e6797ca70d.var_604c60be41fab00b);
  level.var_ba5e74e6797ca70d freescriptable();
  level utility::flag_set("dbee_completed");
}

function function_573094cd67647980(var_eb6cb8fc7a6abd1, var_54ab98a98b57d4a3) {
  level endon(#"game_ended");
  var_8b5270de14dff72e = namespace_cd6e66e0a099c35f::function_8cbad2bff5b7cc1("zm_round_reward_bundle_mantis_dbee_rewards", "default");
  playsoundatpos(var_eb6cb8fc7a6abd1 + (0, 0, 50), #"hash_207fe2e238961aa4");
  playFX(level._effect["dbee_cover_fx"], var_eb6cb8fc7a6abd1);

  for(i = 0; i < var_8b5270de14dff72e.size; i++) {
    if(var_8b5270de14dff72e[i]) {
      random_point = getrandomnavpoint(var_54ab98a98b57d4a3, 100) + (0, 0, 4);
      common_item::function_47324f290423b2d1(var_8b5270de14dff72e[i], var_eb6cb8fc7a6abd1, random_point, undefined, 1);
      wait 0.1;
    }
  }
}

function play_vo(var_5b9974b3989bb6b2, var_1fc51011987c93fe) {
  level endon(#"game_ended");
  var_d737580b6b81a394 = "";

  if(var_1fc51011987c93fe) {
    var_d737580b6b81a394 = #"bc_flavor_player_positive";
  } else {
    var_d737580b6b81a394 = #"bc_flavor_player_negative";
  }

  wait 1;
  thread zm_vo::function_8c1a12974bd11f01(var_5b9974b3989bb6b2, var_d737580b6b81a394);
}

function init_debug() {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x38>", "<dev string:x38>", &function_de56b52b26e8eed2);
  devgui::function_77df7fe7dd273e10();
}

function drawsphere() {
  self notify(#"hash_6404757f8c833856");
  self endon(#"hash_6404757f8c833856");
  level endon(#"game_ended");
  self endon(#"death");

  while(true) {
    color = (1, 1, 1);
    sphere(self.origin, 20, color, 0);
    waitframe();
  }
}

function function_de56b52b26e8eed2() {
  utility::flag_set("<dev string:x4c>");
}

# /