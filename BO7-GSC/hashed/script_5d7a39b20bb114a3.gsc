/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5d7a39b20bb114a3.gsc
**********************************************/

#using scripts\mp\zm\systems\zm_save.gsc;
#using scripts\common\status_effects\effect_stun.gsc;
#using scripts\mp\interaction.gsc;
#using scripts\mp\pack_a_punch.gsc;
#using scripts\mp\zm\maps\zm_sat_ruby\zm_sat_ruby_ee_simon_cs.gsc;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\powerups;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_c6fafd648f5b8ef5;

function private autoexec __init__system__() {
  system::register(#"ruby_ee_simon", #"zm_quest", &function_a97922e00a94965a, &function_ca4b3897383b426b);
}

function private function_a97922e00a94965a() {
  if(!getdvarint(@ "hash_3a9ff30b9c2ea1f1", 0) || !getmatchrulesdata("zmData", "sideContentEnabled")) {
    return;
  }

  level.ruby_ee_simon = zm_quest::get_quest(#"ruby_ee_simon");
  zm_quest::register_quest_step(#"ruby_ee_simon", #"find_skulls", &function_fb7aea9e1750425e);
  zm_quest::register_quest_step(#"ruby_ee_simon", #"hash_47a8d4b74bada0e4", &function_5ef5d0ad44d36f99);
  zm_quest::register_quest_step(#"ruby_ee_simon", #"hash_6fb5672f9fa41086", &function_5c708a219d7a9211, &function_ae6ba54bd1447773);
  zm_quest::register_quest_step(#"ruby_ee_simon", #"hash_47a8d7b74bada5fd", &function_5ef5cdad44d36900);
  zm_quest::register_quest_step(#"ruby_ee_simon", #"hash_6fb5662f9fa40ed3", &function_5c7087219d7a8b78, &function_ae6ba64bd14479a6);
  zm_quest::register_quest_step(#"ruby_ee_simon", #"hash_47a8d6b74bada44a", &function_5ef5cead44d36b33);
  zm_quest::register_quest_step(#"ruby_ee_simon", #"hash_6fb5652f9fa40d20", &function_5c7088219d7a8dab, &function_ae6ba74bd1447bd9);
  zm_quest::register_quest_step(#"ruby_ee_simon", #"hash_47a8d1b74bad9bcb", &function_5ef5d3ad44d37632);
  zm_quest::register_quest_step(#"ruby_ee_simon", #"hash_6fb56c2f9fa41905", &function_5c708d219d7a98aa, &function_ae6ba84bd1447e0c);
  zm_quest::register_quest_step(#"ruby_ee_simon", #"hash_47a8d0b74bad9a18", &function_5ef5d4ad44d37865);
  zm_quest::register_quest_step(#"ruby_ee_simon", #"hash_6fb56b2f9fa41752", &function_5c708e219d7a9add, &function_ae6ba94bd144803f);
  zm_quest::register_quest_step(#"ruby_ee_simon", #"hash_f24a01d7548516f", &function_640a0a6b41c75bd7);
  namespace_80228d851fc5163c::main();
}

function private function_ca4b3897383b426b() {
  if(!getdvarint(@ "hash_3a9ff30b9c2ea1f1", 0) || !getmatchrulesdata("zmData", "sideContentEnabled")) {
    return;
  }

  zm_save::function_1f44a48caae2acbf();
  level thread zm_quest::start_quest(#"ruby_ee_simon");
}

function private function_fb7aea9e1750425e(b_skipped, var_97787b06ac7d7c0f) {
  level.ruby_ee_simon.var_6eacfbdbfe3f9b61 = utility::getStructArray("ruby_ee_simon");
}

function private function_5ef5d0ad44d36f99(b_skipped, var_97787b06ac7d7c0f) {
  if(var_97787b06ac7d7c0f) {
    return;
  }

  skull = function_6e1e3d05aa567d82(1);
  skull function_fd8a994ef8ddf61b();
  interaction::function_2558ae94964fd952(skull getlinkedscriptableinstance(), &function_e4f169aa6ae8da);
  level utility::flag_wait("ruby_ee_simon_found_1");
}

function private function_5c708a219d7a9211(b_skipped, var_97787b06ac7d7c0f) {
  function_6e1e3d05aa567d82(1) function_451a8c61b8c8a5c3();
  level utility::flag_wait("ruby_ee_simon_placed_1");
}

function private function_ae6ba54bd1447773(b_skipped, var_97787b06ac7d7c0f) {
  function_6e1e3d05aa567d82(1) function_f9fe56e321621fbf();
  level utility::flag_set("ruby_ee_simon_placed_1");
}

function private function_5ef5cdad44d36900(b_skipped, var_97787b06ac7d7c0f) {
  if(var_97787b06ac7d7c0f) {
    return;
  }

  skull = function_6e1e3d05aa567d82(2);
  skull function_fd8a994ef8ddf61b();
  interaction::function_2558ae94964fd952(skull getlinkedscriptableinstance(), &function_e4f169aa6ae8da);
  level utility::flag_wait("ruby_ee_simon_found_2");
}

function private function_5c7087219d7a8b78(b_skipped, var_97787b06ac7d7c0f) {
  function_6e1e3d05aa567d82(2) function_451a8c61b8c8a5c3();
  level utility::flag_wait("ruby_ee_simon_placed_2");
}

function private function_ae6ba64bd14479a6(b_skipped, var_97787b06ac7d7c0f) {
  function_6e1e3d05aa567d82(2) function_f9fe56e321621fbf();
  level utility::flag_set("ruby_ee_simon_placed_2");
}

function private function_5ef5cead44d36b33(b_skipped, var_97787b06ac7d7c0f) {
  if(var_97787b06ac7d7c0f) {
    return;
  }

  skull = function_6e1e3d05aa567d82(3);
  skull function_fd8a994ef8ddf61b();
  interaction::function_2558ae94964fd952(skull getlinkedscriptableinstance(), &function_e4f169aa6ae8da);
  level utility::flag_wait("ruby_ee_simon_found_3");
}

function private function_5c7088219d7a8dab(b_skipped, var_97787b06ac7d7c0f) {
  function_6e1e3d05aa567d82(3) function_451a8c61b8c8a5c3();
  level utility::flag_wait("ruby_ee_simon_placed_3");
}

function private function_ae6ba74bd1447bd9(b_skipped, var_97787b06ac7d7c0f) {
  function_6e1e3d05aa567d82(3) function_f9fe56e321621fbf();
  level utility::flag_set("ruby_ee_simon_placed_3");
}

function private function_5ef5d3ad44d37632(b_skipped, var_97787b06ac7d7c0f) {
  if(var_97787b06ac7d7c0f) {
    return;
  }

  skull = function_6e1e3d05aa567d82(4);
  skull function_fd8a994ef8ddf61b();
  interaction::function_2558ae94964fd952(skull getlinkedscriptableinstance(), &function_e4f169aa6ae8da);
  level utility::flag_wait("ruby_ee_simon_found_4");
}

function private function_5c708d219d7a98aa(b_skipped, var_97787b06ac7d7c0f) {
  function_6e1e3d05aa567d82(4) function_451a8c61b8c8a5c3();
  level utility::flag_wait("ruby_ee_simon_placed_4");
}

function private function_ae6ba84bd1447e0c(b_skipped, var_97787b06ac7d7c0f) {
  function_6e1e3d05aa567d82(4) function_f9fe56e321621fbf();
  level utility::flag_set("ruby_ee_simon_placed_4");
}

function private function_5ef5d4ad44d37865(b_skipped, var_97787b06ac7d7c0f) {
  if(var_97787b06ac7d7c0f) {
    return;
  }

  skull = function_6e1e3d05aa567d82(5);
  skull function_fd8a994ef8ddf61b();
  interaction::function_2558ae94964fd952(skull getlinkedscriptableinstance(), &function_e4f169aa6ae8da);
  level utility::flag_wait("ruby_ee_simon_found_5");
}

function private function_5c708e219d7a9add(b_skipped, var_97787b06ac7d7c0f) {
  function_6e1e3d05aa567d82(5) function_451a8c61b8c8a5c3();
  level utility::flag_wait("ruby_ee_simon_placed_5");
}

function private function_ae6ba94bd144803f(b_skipped, var_97787b06ac7d7c0f) {
  function_6e1e3d05aa567d82(5) function_f9fe56e321621fbf();
  level utility::flag_set("ruby_ee_simon_placed_5");
}

function private function_6e1e3d05aa567d82(str_id) {
  var_aa7a5566207fc5f4 = getEntArray("ruby_ee_simon", #targetname);

  foreach(skull in var_aa7a5566207fc5f4) {
    if(skull.script_noteworthy == string(str_id)) {
      return skull;
    }
  }
}

function private function_fd8a994ef8ddf61b() {
  self setCanDamage(1);

  while(self) {
    self waittill(#"damage", var_860f7d4ce925a6b5, eattacker, var_2272b26954504d6d, vpoint, smeansofdeath, smodelname, stagname, spartname, idflags, objweapon);

    if(isPlayer(eattacker) && objweapon && eattacker pack_a_punch::get_pap_level(objweapon)) {
      self setCanDamage(0);
      self setscriptablepartstate("vfx", "on");
      self setscriptablepartstate("usable", "on");
      return;
    }
  }
}

function private function_e4f169aa6ae8da(player) {
  skull = self function_f911103fc8a0b6e7();

  if(!level utility::flag("ruby_ee_simon_found_" + skull.script_noteworthy)) {
    player playsoundtoplayer("uin_zm_common_pickup_item", player);
    level utility::flag_set("ruby_ee_simon_found_" + skull.script_noteworthy);
  }
}

function private function_451a8c61b8c8a5c3() {
  self setscriptablepartstate("vfx", "off");
  self setscriptablepartstate("usable", "off");
  self hide();
  var_e22f0b8067281f5f = utility::array_get_first_item(level.ruby_ee_simon.var_6eacfbdbfe3f9b61);
  level.ruby_ee_simon.var_6eacfbdbfe3f9b61[0] = undefined;
  function_cdc669dbc8ea2101(level.ruby_ee_simon.var_6eacfbdbfe3f9b61);
  self.var_e22f0b8067281f5f = var_e22f0b8067281f5f;
  self.origin = var_e22f0b8067281f5f.origin;
  self.angles = var_e22f0b8067281f5f.angles;
  scriptable = self getlinkedscriptableinstance();
  scriptable.var_d8e3b07237845727 = undefined;
  interact = zm_quest::function_91f9590e98d57ff6(var_e22f0b8067281f5f.origin, &function_ebf166af0bacbd86, undefined, "hidden");
  interact.skull = self;
}

function private function_ebf166af0bacbd86(player) {
  if(!level utility::flag("ruby_ee_simon_placed_" + self.skull.script_noteworthy)) {
    player playsoundtoplayer("evt_item_placed_generic", player);
    level utility::flag_set("ruby_ee_simon_placed_" + self.skull.script_noteworthy);
  }

  waitframe();
  self freescriptable();
}

function private function_f9fe56e321621fbf() {
  self show();
}

function private function_640a0a6b41c75bd7(b_skipped, var_97787b06ac7d7c0f) {
  if(var_97787b06ac7d7c0f) {
    return;
  }

  var_aa7a5566207fc5f4 = getEntArray("ruby_ee_simon", #targetname);
  function_887b423538c7749b(var_aa7a5566207fc5f4);

  do {
    function_58e64533eb116112(var_aa7a5566207fc5f4);
  }
  while(level utility::flag("ruby_ee_simon_fail"));

  var_2d5456699ef764c6 = utility::getStruct("ruby_ee_simon_reward").origin + (0, 0, 24);

  foreach(skull in var_aa7a5566207fc5f4) {
    skull playsoundonmovingent("evt_ruby_ee_skull_final_scream");
    skull setscriptablepartstate("vfx", "on");
    skull moveTo(var_2d5456699ef764c6, 3, 2.5);
    skull vibrate((1, 1, 1), 2, 0.1, 3);
  }

  wait 3;

  foreach(player in level.players) {
    player playsoundtoplayer("evt_ee_complete_success_stinger", player);
  }

  foreach(skull in var_aa7a5566207fc5f4) {
    skull delete();
  }

  powerups::powerup_drop("free_perk", var_2d5456699ef764c6, -1);
}

function private function_887b423538c7749b(var_aa7a5566207fc5f4) {
  foreach(skull in var_aa7a5566207fc5f4) {
    wait randomfloatrange(0.3, 0.5);
    skull setscriptablepartstate("vfx", "on");
    skull vibrate((1, 1, 1), 2, 0.1, 5);
  }

  wait 1;

  foreach(skull in var_aa7a5566207fc5f4) {
    skull thread function_673be0986942de85();
  }

  wait 3;
}

function private function_58e64533eb116112(var_aa7a5566207fc5f4) {
  level utility::flag_clear("ruby_ee_simon_fail");
  level utility::flag_clear("ruby_ee_simon_restart");

  if(!isDefined(level.ruby_ee_simon.var_c8beb3997f60dfd2)) {
    level.ruby_ee_simon.var_c8beb3997f60dfd2 = function_2f23ef2bc25a11f9(var_aa7a5566207fc5f4.size);
  }

  for(i = 0; i < level.ruby_ee_simon.var_c8beb3997f60dfd2.size; i++) {
    skull = function_6e1e3d05aa567d82(level.ruby_ee_simon.var_c8beb3997f60dfd2[i]);
    skull function_673be0986942de85();
  }

  foreach(skull in var_aa7a5566207fc5f4) {
    skull setCanDamage(1);
  }

  var_5dddbf1343567c5c = undefined;

  for(i = 0; i < level.ruby_ee_simon.var_c8beb3997f60dfd2.size; i++) {
    var_6fba1c7da9a59050 = utility::array_any_wait_return(var_aa7a5566207fc5f4, "damage");

    if(var_6fba1c7da9a59050.script_noteworthy != string(level.ruby_ee_simon.var_c8beb3997f60dfd2[i])) {
      function_217471ee83e0a95b(var_aa7a5566207fc5f4);
      return;
    }

    var_6fba1c7da9a59050 playsoundonmovingent("evt_ruby_ee_skull_scream_pitch_" + var_6fba1c7da9a59050.script_noteworthy);
    var_6fba1c7da9a59050 setscriptablepartstate("vfx", "hit");
    var_6fba1c7da9a59050 vibrate((1, 1, 1), 2, 0.1, 2);
    var_6fba1c7da9a59050 setCanDamage(0);

    if(var_5dddbf1343567c5c) {
      var_5dddbf1343567c5c setCanDamage(1);
    }

    var_5dddbf1343567c5c = var_6fba1c7da9a59050;
  }
}

function private function_673be0986942de85() {
  self setscriptablepartstate("vfx", "on");
  self vibrate((1, 1, 1), 2, 0.1, 1);
  wait 0.25;
  self playsoundonmovingent("evt_ruby_ee_skull_scream_pitch_" + self.script_noteworthy);
  a_ai = getaiarrayinradius(self.origin, 512);

  foreach(ai in a_ai) {
    ai thread namespace_f4f7019540228268::stun("ee_skream", 5);
  }

  self moveTo(self.origin + (0, 0, 16), 0.25, 0.1);
  wait 0.35;
  self rotateby((0, 360, 0), 0.5, 0.1);
  wait 0.5;
  self moveTo(self.origin + (0, 0, -16), 0.25, 0.1);
  wait 0.35;
  self setscriptablepartstate("vfx", "off");
}

function private function_2f23ef2bc25a11f9(var_6fb4f84e3b5a6b2f) {
  var_65341ffdab3d5b8 = [1, 2, 3, 4, 5];

  while(var_65341ffdab3d5b8.size < 7) {
    var_65341ffdab3d5b8[var_65341ffdab3d5b8.size] = utility::array_random(var_65341ffdab3d5b8);
  }

  var_c8beb3997f60dfd2 = [];

  for(var_a1cb4c4722caf0bf = undefined; var_c8beb3997f60dfd2.size < 7; var_a1cb4c4722caf0bf = var_84cf838d28ec3616) {
    var_5a59e4113644766b = 0;

    do {
      if(var_5a59e4113644766b > 10) {
        var_84cf838d28ec3616 = randomint(var_6fb4f84e3b5a6b2f) + 1;
        continue;
      }

      var_84cf838d28ec3616 = utility::array_random(var_65341ffdab3d5b8);
      var_5a59e4113644766b++;
    }
    while(var_84cf838d28ec3616 == var_a1cb4c4722caf0bf);

    var_c8beb3997f60dfd2[var_c8beb3997f60dfd2.size] = var_84cf838d28ec3616;
    var_65341ffdab3d5b8 = utility::function_d751969553a4bddd(var_65341ffdab3d5b8, var_84cf838d28ec3616);
  }

  return var_c8beb3997f60dfd2;
}

function private function_217471ee83e0a95b(var_aa7a5566207fc5f4) {
  iprintlnbold("SKULLS SAYS FAILED");
  level utility::flag_set("ruby_ee_simon_fail");

  foreach(skull in var_aa7a5566207fc5f4) {
    skull setscriptablepartstate("vfx", "off");
    skull vibrate((0, 0, 0), 0, 1, 1);
    skull setCanDamage(0);
  }

  level waittill(#"on_round_end");
  interact = zm_quest::function_91f9590e98d57ff6(utility::getStruct("ruby_ee_simon_reward").origin, &function_8bd209c62d99079, undefined, "hidden");
  level utility::flag_wait("ruby_ee_simon_restart");
  interact freescriptable();
}

function private function_8bd209c62d99079(player) {
  level utility::flag_set("ruby_ee_simon_restart");
}