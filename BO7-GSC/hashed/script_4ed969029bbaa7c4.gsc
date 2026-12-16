/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4ed969029bbaa7c4.gsc
**********************************************/

#using scripts\mp\zm\systems\zm_save.gsc;
#using scripts\mp\common\perks\zombie\zombie_perks.gsc;
#using scripts\mp\interaction.gsc;
#using scripts\mp\zm\zm_player.gsc;
#using scripts\mp\zm\maps\zm_sat_hornet\zm_sat_hornet_ee_cafe_cs.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using scripts\mp\zm\systems\zm_vo.gsc;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\anim\dialogue;
#using scripts\common\devgui;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\loot\common_item;

#namespace namespace_94057a272a17c66c;

function private autoexec __init__system__() {
  system::register(#"hash_30413255f1770eed", #"zm_quest", &function_7cf8dacb278a2665, &function_b6be002ded91274c);
}

function private function_7cf8dacb278a2665() {}

function private function_b6be002ded91274c() {
  if(!getdvarint(@ "hash_a7e7c6427056574b", 0) || !getdvarint(@ "hash_69a0d03100d359b3", 1)) {
    return;
  }

  namespace_f24958cce3fe3ad7::main();
  level utility::flag_wait("zm_quest_initialized");
  level.var_b4c470c5e9e2d460 = zm_quest::get_quest(#"hash_a76c003d852b9938");
  zm_quest::register_quest_step(#"hash_a76c003d852b9938", #"hash_5aab76f7027ea46b", &function_f809bc745b13fe3c, &function_fb822a2ce5a15d2d);
  level zm_save::function_1f44a48caae2acbf();
  level thread zm_quest::start_quest(#"hash_a76c003d852b9938");

  function_bbecf23170ccb534();
}

function private function_f809bc745b13fe3c(b_skipped, var_97787b06ac7d7c0f) {
  if(!var_97787b06ac7d7c0f) {
    if(zm_save::function_1dda3554974a999e()) {
      function_e84737f01867e156();
    } else {
      function_189c3f635f1c1703();
    }
  }

  level waittill(#"hash_723432b3a73953f");
}

function private function_fb822a2ce5a15d2d(b_skipped, var_97787b06ac7d7c0f) {
  level thread function_5a1205f1ffca32fe();
  level zm_quest::function_4eefe6de31f5ddab(#"hash_a76c003d852b9938", #"hash_f2be82cad3750969", 1);

  if(!var_97787b06ac7d7c0f) {
    level thread function_776ca2609c67a0ce();
  }
}

function private function_189c3f635f1c1703() {
  level utility::flag_wait("scriptables_ready");
  level.var_b4c470c5e9e2d460.var_af2a32f17d594ef8 = 0;
  level.var_b4c470c5e9e2d460.var_c5429696c757d0c2 = 0;
  level.var_b4c470c5e9e2d460.var_e6214aa5d4882807 = [];
  level.var_b4c470c5e9e2d460.var_b725444b1de4371d = arrayrandomize(utility::getStructArray("cc_fo_loc"));
  level.var_b4c470c5e9e2d460.var_2bf888483a0e56fc = 0;
  level.var_b4c470c5e9e2d460.var_762544f632f6fe10 = [];
  var_ca9de60298de8b8f = sortbydistance(utility::getStructArray("cc_lookit"), (0, 0, 0));
  var_fe8bad6e9fb581f9 = [#"hash_e121531f1bf2b9f2", #"hash_e121541f1bf2bba5", #"hash_e121511f1bf2b68c", #"hash_e121521f1bf2b83f", #"hash_e1214f1f1bf2b326", #"hash_e121501f1bf2b4d9", #"hash_e1214d1f1bf2afc0", #"hash_e1214e1f1bf2b173"];

  for(i = 0; i < var_ca9de60298de8b8f.size; i++) {
    var_ca9de60298de8b8f[i].var_5070887957673e34 = i;
  }

  var_4b9e0698bf633a21 = utility::array_random_slice(arrayrandomize(var_ca9de60298de8b8f), 5);

  foreach(s_spawn in var_4b9e0698bf633a21) {
    level zm_quest::function_4eefe6de31f5ddab(#"hash_a76c003d852b9938", var_fe8bad6e9fb581f9[s_spawn.var_5070887957673e34], 1);

    if(isDefined(s_spawn.target)) {
      var_d0a4336320cd6933 = utility::getStruct(s_spawn.target, "targetname");
      MOUSE = spawnscriptable(%"hash_2177619b86415c3b", var_d0a4336320cd6933.origin, var_d0a4336320cd6933.angles);
      MOUSE setscriptablepartstate("model", "mo_to");
      MOUSE setscriptablepartstate("usable_state", "enabled");
      MOUSE.var_f778b9a7ec4a1898 = s_spawn;
      interaction::function_2558ae94964fd952(MOUSE, &function_7d9ccd6143d29b04, undefined, undefined, &function_7cf797774710f3bd);
    }
  }

  level.var_b4c470c5e9e2d460.var_e6f82df71db1a39b = var_4b9e0698bf633a21;
  level thread function_498c882e36cbe0a0();
}

function private function_e84737f01867e156() {
  level utility::flag_wait("scriptables_ready");
  level.var_b4c470c5e9e2d460.var_af2a32f17d594ef8 = 0;
  level.var_b4c470c5e9e2d460.var_c5429696c757d0c2 = 0;
  level.var_b4c470c5e9e2d460.var_e6214aa5d4882807 = [];
  level.var_b4c470c5e9e2d460.var_b725444b1de4371d = arrayrandomize(utility::getStructArray("cc_fo_loc"));
  level.var_b4c470c5e9e2d460.var_2bf888483a0e56fc = 0;
  level.var_b4c470c5e9e2d460.var_762544f632f6fe10 = [];
  var_ca9de60298de8b8f = sortbydistance(utility::getStructArray("cc_lookit"), (0, 0, 0));
  var_fe8bad6e9fb581f9 = [#"hash_e121531f1bf2b9f2", #"hash_e121541f1bf2bba5", #"hash_e121511f1bf2b68c", #"hash_e121521f1bf2b83f", #"hash_e1214f1f1bf2b326", #"hash_e121501f1bf2b4d9", #"hash_e1214d1f1bf2afc0", #"hash_e1214e1f1bf2b173"];
  var_e6f82df71db1a39b = [];
  var_1462a3e67465e27d = 1;

  for(i = 0; i < var_ca9de60298de8b8f.size; i++) {
    s_spawn = var_ca9de60298de8b8f[i];
    s_spawn.var_5070887957673e34 = i;
    var_22754e38a04d6172 = level zm_quest::function_73720cdf21c3cfd7(#"hash_a76c003d852b9938", var_fe8bad6e9fb581f9[i]) ?? 0;

    if(var_22754e38a04d6172 == 0) {
      continue;
    }

    var_868a7a3ce7a6d1b = var_22754e38a04d6172 == 2 || var_22754e38a04d6172 == 4;
    var_bd1e0f40ac6c962c = var_22754e38a04d6172 == 3 || var_22754e38a04d6172 == 4;

    if(var_868a7a3ce7a6d1b) {
      level.var_b4c470c5e9e2d460.var_c5429696c757d0c2++;

      if(level.var_b4c470c5e9e2d460.var_2bf888483a0e56fc < level.var_b4c470c5e9e2d460.var_b725444b1de4371d.size) {
        var_bf187d1702190a1f = level.var_b4c470c5e9e2d460.var_b725444b1de4371d[level.var_b4c470c5e9e2d460.var_2bf888483a0e56fc];
        toy = spawnscriptable(%"hash_2177619b86415c3b", var_bf187d1702190a1f.origin, var_bf187d1702190a1f.angles);
        toy utility::function_32b24db3127bff40("model", var_bf187d1702190a1f.script_noteworthy);
        level.var_b4c470c5e9e2d460.var_762544f632f6fe10[level.var_b4c470c5e9e2d460.var_762544f632f6fe10.size] = toy;
        level.var_b4c470c5e9e2d460.var_2bf888483a0e56fc++;
      }
    } else if(isDefined(s_spawn.target)) {
      var_d0a4336320cd6933 = utility::getStruct(s_spawn.target, "targetname");
      MOUSE = spawnscriptable(%"hash_2177619b86415c3b", var_d0a4336320cd6933.origin, var_d0a4336320cd6933.angles);
      MOUSE setscriptablepartstate("model", "mo_to");
      MOUSE setscriptablepartstate("usable_state", "enabled");
      MOUSE.var_f778b9a7ec4a1898 = s_spawn;
      interaction::function_2558ae94964fd952(MOUSE, &function_7d9ccd6143d29b04, undefined, undefined, &function_7cf797774710f3bd);
    }

    if(var_bd1e0f40ac6c962c) {
      level.var_b4c470c5e9e2d460.var_af2a32f17d594ef8++;
      cat = function_d5f427d5fc5f939(s_spawn.script_noteworthy);

      if(level.var_b4c470c5e9e2d460.var_af2a32f17d594ef8 == 5) {
        level.var_b4c470c5e9e2d460.var_5f24e14d8375ccfe = cat;
      }
    } else {
      var_e6f82df71db1a39b[var_e6f82df71db1a39b.size] = s_spawn;
      var_1462a3e67465e27d = 0;
    }

    if(!var_bd1e0f40ac6c962c || !var_868a7a3ce7a6d1b) {
      var_1462a3e67465e27d = 0;
    }
  }

  level.var_b4c470c5e9e2d460.var_e6f82df71db1a39b = var_e6f82df71db1a39b;

  if(var_1462a3e67465e27d && level.var_b4c470c5e9e2d460.var_af2a32f17d594ef8 == 5 && level.var_b4c470c5e9e2d460.var_c5429696c757d0c2 == 5) {
    function_286930ea68d84dd5(level.var_b4c470c5e9e2d460.var_5f24e14d8375ccfe);
    return;
  }

  if(var_e6f82df71db1a39b.size > 0) {
    level thread function_498c882e36cbe0a0();
  }
}

function private function_498c882e36cbe0a0() {
  level endon(#"game_ended");
  level.var_b4c470c5e9e2d460 endon(#"hash_7466bf971b3e8c15");

  for(n_index = 0; level.var_b4c470c5e9e2d460.var_e6f82df71db1a39b.size > 0; n_index++) {
    a_spawns = level.var_b4c470c5e9e2d460.var_e6f82df71db1a39b;
    s_spawn = a_spawns[n_index % a_spawns.size];
    cat = spawnscriptable(%"hash_79728dc55b29b7d2", s_spawn.origin, s_spawn.angles);
    cat.s_spawn = s_spawn;
    level.var_b4c470c5e9e2d460.var_e6214aa5d4882807[level.var_b4c470c5e9e2d460.var_e6214aa5d4882807.size] = cat;

    if(s_spawn.script_noteworthy) {
      cat utility::function_32b24db3127bff40("model", s_spawn.script_noteworthy);
      cat.color = s_spawn.script_noteworthy;
    }

    var_ce83f1332e44dc3 = spawn("noent_volume_trigger_radius", s_spawn.origin - (0, 0, 200), 0, 300, 400);
    cat.var_ce83f1332e44dc3 = var_ce83f1332e44dc3;
    s_spawn.var_750525448fc2e91b = cat;
    var_ce83f1332e44dc3 thread function_f6e40fe96c895e9e(cat);

    for(var_dad04b883539382d = 0; var_dad04b883539382d < 2; var_dad04b883539382d++) {
      level waittill(#"on_round_end");
    }

    if(!arraycontains(level.var_b4c470c5e9e2d460.var_e6f82df71db1a39b, s_spawn)) {
      continue;
    }

    if(level.var_b4c470c5e9e2d460.var_e6f82df71db1a39b.size == 1) {
      return;
    }

    s_spawn.var_750525448fc2e91b = undefined;

    if(var_ce83f1332e44dc3) {
      var_ce83f1332e44dc3 delete();
    }

    cat thread function_6d798b8ad46b6646(0);
  }
}

function private function_2980c4688d68fae(s_spawn) {
  level.var_b4c470c5e9e2d460.var_e6f82df71db1a39b = arrayremove(level.var_b4c470c5e9e2d460.var_e6f82df71db1a39b, s_spawn);
  s_spawn.var_750525448fc2e91b = undefined;
}

function private function_f6e40fe96c895e9e(cat, var_852cd214b104d0c4 = &function_6d798b8ad46b6646, angle_threshold = 20) {
  level.var_b4c470c5e9e2d460 endon(#"hash_7466bf971b3e8c15");
  cat endon(#"death");

  while(true) {
    self waittill(#"trigger", ent);

    if(isPlayer(ent) && utility::function_af749a6c1f8241f0(ent, cat.origin, angle_threshold)) {
      var_31b910cf81bdac48 = utility::function_476c996eed246db(ent, cat.origin, 4, angle_threshold);

      if(var_31b910cf81bdac48 && isDefined(cat)) {
        cat[[var_852cd214b104d0c4]]();
        level.var_b4c470c5e9e2d460.team = ent.team;
        return;
      }
    }

    wait 0.1;
  }
}

function private function_6d798b8ad46b6646(var_cb65b00294f2245f = 1) {
  level endon(#"game_ended");
  self endon(#"death");

  if(self.var_6fe2a77127e33b06) {
    return;
  }

  self.var_6fe2a77127e33b06 = 1;

  if(!isDefined(self.mover)) {
    self.mover = utility::spawn_model("tag_origin", self.origin, self.angles);
  }

  if(isDefined(self) && isDefined(self.mover) && !self.linkedparent) {
    utility::scriptable_setparententity(self.mover, (0, 0, 0), (0, 0, 0));
  }

  self.mover rotateby((0, 180, 0), 1, 1, 0);
  self.mover waittill(#"rotatedone");

  if(var_cb65b00294f2245f) {
    playsoundatpos(self.origin, "evt_cat_cafe_single_yowl");
  }

  self setscriptablepartstate("model", "run");
  offset = anglestoright(self.angles) * 100;
  self.mover moveby(offset, 2.5);
  self.mover waittill(#"movedone");

  if(var_cb65b00294f2245f) {
    if(self.s_spawn) {
      function_2980c4688d68fae(self.s_spawn);

      if(isDefined(self.s_spawn.var_5070887957673e34)) {
        var_fe8bad6e9fb581f9 = [#"hash_e121531f1bf2b9f2", #"hash_e121541f1bf2bba5", #"hash_e121511f1bf2b68c", #"hash_e121521f1bf2b83f", #"hash_e1214f1f1bf2b326", #"hash_e121501f1bf2b4d9", #"hash_e1214d1f1bf2afc0", #"hash_e1214e1f1bf2b173"];
        var_1789e3ae5e72b96f = level zm_quest::function_73720cdf21c3cfd7(#"hash_a76c003d852b9938", var_fe8bad6e9fb581f9[self.s_spawn.var_5070887957673e34]) ?? 1;

        if(var_1789e3ae5e72b96f < 4) {
          var_3a115203af9db56b = var_1789e3ae5e72b96f == 2 ? 4 : 3;
          level zm_quest::function_4eefe6de31f5ddab(#"hash_a76c003d852b9938", var_fe8bad6e9fb581f9[self.s_spawn.var_5070887957673e34], var_3a115203af9db56b);
        }
      }
    }

    level.var_b4c470c5e9e2d460.var_af2a32f17d594ef8++;

    if(level.var_b4c470c5e9e2d460.var_af2a32f17d594ef8 == 1) {
      foreach(player in level.players) {
        player thread zm_vo::function_8c1a12974bd11f01("hornet_cat_cafe_first_cat", #"hash_5212ed7ec42f115a");
      }
    }

    cat = function_d5f427d5fc5f939(self.color);

    if(level.var_b4c470c5e9e2d460.var_af2a32f17d594ef8 == 5) {
      level.var_b4c470c5e9e2d460.var_5f24e14d8375ccfe = cat;

      if(level.var_b4c470c5e9e2d460.var_c5429696c757d0c2 == 5) {
        function_286930ea68d84dd5(cat);
      }
    }
  }

  self.var_6fe2a77127e33b06 = undefined;
  self.mover delete();
  self freescriptable();
}

function private function_286930ea68d84dd5(cat) {
  trigger = getnoentvolumearray("cc_thau", #targetname)[0];
  cat.var_ce83f1332e44dc3 = trigger;
  trigger thread function_f6e40fe96c895e9e(cat, &function_68602cda9cb197e8);
}

function private function_68602cda9cb197e8() {
  level notify(#"hash_723432b3a73953f");
}

function private function_7d9ccd6143d29b04(player) {
  var_a7754bc017e65d98 = self.var_f778b9a7ec4a1898;
  self setscriptablepartstate("usable_state", "disabled");
  self freescriptable();

  if(isDefined(var_a7754bc017e65d98) && isDefined(var_a7754bc017e65d98.var_5070887957673e34)) {
    var_fe8bad6e9fb581f9 = [#"hash_e121531f1bf2b9f2", #"hash_e121541f1bf2bba5", #"hash_e121511f1bf2b68c", #"hash_e121521f1bf2b83f", #"hash_e1214f1f1bf2b326", #"hash_e121501f1bf2b4d9", #"hash_e1214d1f1bf2afc0", #"hash_e1214e1f1bf2b173"];
    var_1789e3ae5e72b96f = level zm_quest::function_73720cdf21c3cfd7(#"hash_a76c003d852b9938", var_fe8bad6e9fb581f9[var_a7754bc017e65d98.var_5070887957673e34]) ?? 1;

    if(var_1789e3ae5e72b96f < 4) {
      var_3a115203af9db56b = var_1789e3ae5e72b96f == 3 ? 4 : 2;
      level zm_quest::function_4eefe6de31f5ddab(#"hash_a76c003d852b9938", var_fe8bad6e9fb581f9[var_a7754bc017e65d98.var_5070887957673e34], var_3a115203af9db56b);
    }
  }

  if(level.var_b4c470c5e9e2d460.var_2bf888483a0e56fc < level.var_b4c470c5e9e2d460.var_b725444b1de4371d.size) {
    var_bf187d1702190a1f = level.var_b4c470c5e9e2d460.var_b725444b1de4371d[level.var_b4c470c5e9e2d460.var_2bf888483a0e56fc];
    toy = spawnscriptable(%"hash_2177619b86415c3b", var_bf187d1702190a1f.origin, var_bf187d1702190a1f.angles);
    toy utility::function_32b24db3127bff40("model", var_bf187d1702190a1f.script_noteworthy);
    level.var_b4c470c5e9e2d460.var_762544f632f6fe10[level.var_b4c470c5e9e2d460.var_762544f632f6fe10.size] = toy;
    level.var_b4c470c5e9e2d460.var_2bf888483a0e56fc++;
  }

  level.var_b4c470c5e9e2d460.var_c5429696c757d0c2++;

  if(level.var_b4c470c5e9e2d460.var_c5429696c757d0c2 == 1) {
    player thread zm_vo::function_8c1a12974bd11f01("hornet_cat_cafe_find_first_cat_toy", #"hash_5212ed7ec42f115a");
  }

  if(level.var_b4c470c5e9e2d460.var_c5429696c757d0c2 == 5 && level.var_b4c470c5e9e2d460.var_af2a32f17d594ef8 == 5) {
    function_286930ea68d84dd5(level.var_b4c470c5e9e2d460.var_5f24e14d8375ccfe);
  }
}

function private function_7cf797774710f3bd(usable, player) {
  return {
    #string: &"", #type: "HINT_NOICON"};
}

function private function_d5f427d5fc5f939(color) {
  level.var_b4c470c5e9e2d460.var_84abf58c2ac2c9f0 = arrayrandomize(utility::getStructArray("cc_hau"));

  foreach(struct in level.var_b4c470c5e9e2d460.var_84abf58c2ac2c9f0) {
    if(!isDefined(struct.cat)) {
      struct.cat = spawnscriptable(%"hash_79728dc55b29b7d2", struct.origin, struct.angles);

      if(color) {
        struct.cat utility::function_32b24db3127bff40("model", color);
        struct.cat.color = color;
      }

      return struct.cat;
    }
  }
}

function private function_5a1205f1ffca32fe() {
  level endon(#"game_ended");
  trigger = getnoentvolumearray("cc_thau", #targetname)[0];
  var_adae4bc24d47644a = arrayrandomize(utility::getStructArray("cc_plsp", "targetname"));
  var_a61c4e833159957f = [];
  var_6d4b7207f2f39f02 = 0;
  a_players = level.players;

  foreach(player in a_players) {
    if(player istouching(trigger)) {
      player val::set("ignoreme", "cafe", 1);
      player thread zm_utility::function_9cf333522f114129(1, 0.2, 1, 0.5);
      s_spawn = var_adae4bc24d47644a[var_6d4b7207f2f39f02 % var_adae4bc24d47644a.size];
      player thread function_bd098fcc69dd7bbf(s_spawn);
      var_6d4b7207f2f39f02++;
      var_a61c4e833159957f[var_a61c4e833159957f.size] = player;
    }
  }

  level notify(#"hash_48aaea7cfb9faf8a");
  function_151ab9cb7b6a4cb9();
  var_84abf58c2ac2c9f0 = level.var_b4c470c5e9e2d460.var_84abf58c2ac2c9f0 ?? utility::getStructArray("cc_hau");
  var_13b3968cf45958a4 = arrayrandomize(utility::getStructArray("cc_hau_ins", "targetname"));

  foreach(i, struct in var_84abf58c2ac2c9f0) {
    if(var_13b3968cf45958a4[i]) {
      var_4240922ef07abe9b = spawnscriptable(%"hash_79728dc55b29b7d2", var_13b3968cf45958a4[i].origin, var_13b3968cf45958a4[i].angles);

      if(struct.cat.color) {
        var_4240922ef07abe9b utility::function_32b24db3127bff40("model", struct.cat.color);
      }
    }

    if(struct.cat) {
      struct.cat setscriptablepartstate("model", "off");
      struct.cat utility::delaycall(0.25, &freescriptable);
      struct.cat = undefined;
    }
  }

  foreach(toy in level.var_b4c470c5e9e2d460.var_762544f632f6fe10) {
    if(toy) {
      toy freescriptable();
    }
  }

  level.var_b4c470c5e9e2d460.var_762544f632f6fe10 = [];

  if(!level.var_b4c470c5e9e2d460.var_248c9a267b7f40f3) {
    level.var_b4c470c5e9e2d460.var_248c9a267b7f40f3 = 1;

    foreach(player in var_a61c4e833159957f) {
      if(player) {
        player thread zm_vo::function_8c1a12974bd11f01("hornet_cat_cafe_first_arrival");
      }
    }
  }

  foreach(player in var_a61c4e833159957f) {
    if(isDefined(player)) {
      player val::reset("ignoreme", "cafe");
    }
  }

  level thread function_fac868b2bd8a0678();
  level thread function_d7002bca1ed87bbe();
}

function private function_bd098fcc69dd7bbf(s_spawn) {
  self endon(#"hash_b3dcf8b166624477");
  wait 0.2;
  self setOrigin(s_spawn.origin);
  self setplayerangles(s_spawn.angles);
}

function private function_151ab9cb7b6a4cb9() {
  level utility::flag_wait("scriptables_ready");
  a_structs = utility::getStructArray("cc_prop", "targetname");

  foreach(struct in a_structs) {
    if(struct.script_noteworthy == "sus_cat") {
      utility::spawn_model(%"hash_1b31f4cec6fd48e", struct.origin, struct.angles, undefined, 1);
    } else if(struct.script_noteworthy == "sus_ro") {
      utility::spawn_model(%"hash_324ae510193aa0ea", struct.origin, struct.angles, undefined, 1);
    } else if(struct.script_noteworthy == "cc_sig") {
      utility::spawn_model(%"hash_44764380ab4ea698", struct.origin, struct.angles, undefined, 1);
    } else {
      Cafe = spawnscriptable(%"hash_2177619b86415c3b", struct.origin, struct.angles);
      Cafe utility::function_32b24db3127bff40("model", struct.script_noteworthy);
    }

    waitframe();
  }
}

function private function_fac868b2bd8a0678() {
  level endon(#"game_ended");
  trigger = getnoentvolumearray("cc_hhdea", #targetname)[0];
  var_dae0976d619cc067 = 0;

  while(true) {
    trigger waittill(#"trigger", ent);

    if(isai(ent) && isalive(ent) && issubstr(ent.subclass, "hellhound") && level.var_b4c470c5e9e2d460.team != ent.team && ent != level.var_d24f252481caf90d.var_2e12c4ae0b8318e4) {
      ent kill();
      n_time = gettime();

      if(n_time - var_dae0976d619cc067 >= 2000) {
        playsoundatpos(ent.origin, "evt_cat_cafe_multi_yowl");
        var_dae0976d619cc067 = n_time;
      }

      wait 1;
      continue;
    }

    if(namespace_af5a2e4a7277c1d::function_f37cfdf04b932a03(ent)) {
      objweapon = ent getcurrentweapon();

      if(issubstr(objweapon.basename, "ww_hornet")) {
        ent thread function_dbee200d97241cff();
      }
    }
  }
}

function private function_776ca2609c67a0ce() {
  level endon(#"game_ended");
  level utility::callsharedfunc(#"zombie_challenges", #"hash_15800b43a7bb4ab8", #"hash_c600658fe1a5ad9f", level.players);
  var_688b39b4a9b9374b = [%"itemspawnentry:zm_t10_item_perk_death_perception", %"hash_63a8dbb95fa75efb", %"hash_35bfcd79fa72f41a", %"hash_63a8dbb95fa75efb", %"itemspawnentry:zm_t10_item_perk_juggernog"];
  var_f6dd3752378c7ccd = arrayrandomize(utility::getStructArray("cc_pk_rw", "targetname"));
  var_5c8de804e7f6774d = arrayrandomize(var_688b39b4a9b9374b);

  if(level.players.size == 1 && level.players[0] zombie_perks::function_cda78d45986a51a0()) {
    var_5c8de804e7f6774d = [%"hash_63a8dbb95fa75efb", %"hash_63a8dbb95fa75efb"];
  }

  for(i = 0; i < 2 && i < var_f6dd3752378c7ccd.size; i++) {
    s_loc = var_f6dd3752378c7ccd[i];
    spawn_options = common_item::function_bc5ff2958b71a708(var_f6dd3752378c7ccd[i].origin, var_f6dd3752378c7ccd[i].angles);
    spawn_options.var_fd47e835523b473f = 1;
    common_item::function_61c2c0251e742ffd(var_5c8de804e7f6774d[i], 1, spawn_options);
  }

  wait 1.5;

  foreach(player in level.players) {
    if(isalive(player)) {
      player zombie_perks::function_ab9b4123275d6153();
    }
  }
}

function private function_dbee200d97241cff() {
  self endon(#"death_or_disconnect");

  if(self.var_d672d7e7b4519c94 && !utility::time_has_passed(self.var_d672d7e7b4519c94, 120)) {
    return;
  }

  self.var_d672d7e7b4519c94 = gettime();
  wait 1;
  zm_quest::function_8934bb2a9028bdc5();

  while(dialogue::is_speaking()) {
    wait 0.5;
  }

  objweapon = self getcurrentweapon();

  if(issubstr(objweapon.basename, "ww_hornet")) {
    dialogue::say("dx_zm_hesd_est1_nkmt_hesd1ccarv", undefined, undefined, undefined, undefined, "global");
  }
}

function private function_d7002bca1ed87bbe() {
  level endon(#"game_ended");
  var_e6c8089625d66386 = getnoentvolumearray("cc_pusht", #targetname);

  if(!isDefined(var_e6c8089625d66386) || var_e6c8089625d66386.size == 0) {
    return;
  }

  var_4be421378291fe55 = getnoentvolumearray("cc_thau", #targetname)[0];
  var_dac75f4116c98678 = var_4be421378291fe55.origin;

  foreach(trigger in var_e6c8089625d66386) {
    trigger thread function_b04a1e7f856f8699(var_dac75f4116c98678);
  }
}

function private function_b04a1e7f856f8699(var_dac75f4116c98678) {
  self endon(#"death");
  level endon(#"game_ended");

  while(true) {
    self waittill(#"trigger", ent);

    if(!isPlayer(ent)) {
      continue;
    }

    if(!ent.var_81b818ef3727e9ed) {
      ent thread function_d48524988f947c0b(self, var_dac75f4116c98678);
    }
  }
}

function private function_d48524988f947c0b(trigger, var_dac75f4116c98678) {
  self notify(#"hash_9c3d5a74e870d500");
  self endon(#"hash_9c3d5a74e870d500");
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");
  self.var_81b818ef3727e9ed = 1;

  for(i = 0; i < 5; i++) {
    wait 1;

    if(!isalive(self) || !self istouching(trigger)) {
      self.var_81b818ef3727e9ed = undefined;
      return;
    }
  }

  var_46b767ace215f1f9 = vectorNormalize(var_dac75f4116c98678 - self.origin);
  self knockback(var_46b767ace215f1f9, 400, 1);
  self.var_81b818ef3727e9ed = undefined;
}

function private function_bbecf23170ccb534() {
  zm_quest::function_bc99f123a684344f(#"hash_a76c003d852b9938");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x24>", "<dev string:x35>", &function_151ab9cb7b6a4cb9, 1);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x3e>", "<dev string:x55>", &function_f8ef76cc53b3b9e0, 1);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x5f>", "<dev string:x74>", &function_392d6d9a3970db98, 1);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x7f>", "<dev string:x97>", &function_e317b0097ed55dce, 1);
  zm_quest::function_c1400a2f4670c23f();
}

function private function_f8ef76cc53b3b9e0() {
  foreach(cat in level.var_b4c470c5e9e2d460.var_e6214aa5d4882807) {
    sphere(cat.origin, 25, (255, 255, 0), 0, 6000);
  }
}

function private function_392d6d9a3970db98() {
  var_6db4c3b4d6e6fe36 = utility::getStructArray("<dev string:xa8>");

  foreach(s_spawn in var_6db4c3b4d6e6fe36) {
    cat = spawnscriptable(%"hash_79728dc55b29b7d2", s_spawn.origin, s_spawn.angles);

    if(s_spawn.script_noteworthy) {
      cat utility::function_32b24db3127bff40("<dev string:xb2>", s_spawn.script_noteworthy);
      cat.color = s_spawn.script_noteworthy;
    }

    cat.s_spawn = s_spawn;
    var_ce83f1332e44dc3 = spawn("<dev string:xb8>", s_spawn.origin - (0, 0, 200), 0, 300, 400);
    cat.var_ce83f1332e44dc3 = var_ce83f1332e44dc3;
    var_ce83f1332e44dc3 thread function_f6e40fe96c895e9e(cat);
    level.var_b4c470c5e9e2d460.var_e6214aa5d4882807[level.var_b4c470c5e9e2d460.var_e6214aa5d4882807.size] = cat;
    sphere(s_spawn.origin, 25, (0, 255, 0), 0, 6000);
    iprintlnbold("<dev string:xd4>" + s_spawn.origin);
  }

  iprintlnbold("<dev string:xe4>" + var_6db4c3b4d6e6fe36.size + "<dev string:xed>");
}

function function_e317b0097ed55dce() {
  level notify(#"hash_723432b3a73953f");
}

# /