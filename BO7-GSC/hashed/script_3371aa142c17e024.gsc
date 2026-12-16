/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3371aa142c17e024.gsc
**********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_attractor_manager.gsc;
#using scripts\mp\zm\systems\zm_save.gsc;
#using scripts\mp\zm\systems\agent_manager.gsc;
#using scripts\mp\zm\maps\zm_sat_ruby\zm_sat_ruby_ee_bongo_cs.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using scripts\mp\zm\systems\zm_round_spawning.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_traverse.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\ai\subclass_to_aitype_map;
#using scripts\common\callbacks;
#using scripts\common\scene;
#using scripts\common\system;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\loot\common_item;
#using scripts\mp\weapons;

#namespace namespace_4126c26041daf396;

function private autoexec __init__system__() {
  system::register(#"ruby_ee_bongo", #"zm_quest", &function_8c571c0988acfa8f, &function_3cd6ca42ef9901ac);
}

function private function_8c571c0988acfa8f() {
  if(!getdvarint(@ "hash_3a9ff30b9c2ea1f1", 0) || !getmatchrulesdata("zmData", "sideContentEnabled")) {
    return;
  }

  weapons::registerusedcallback("decoy_trinket", &function_5da57f3631402b3a);
  level.ruby_ee_bongo = zm_quest::get_quest(#"ruby_ee_bongo");
  level.ruby_ee_bongo.var_ae34c587915399a4 = loadfxasset("vfx_sat_gameplay_zm_ai_shade_consume_item_blue");
  zm_quest::register_quest_step(#"ruby_ee_bongo", #"feed_bongo", &function_4cc9079ccb3b8589, &function_4cb6e6cb887452f3);
  zm_quest::register_quest_step(#"ruby_ee_bongo", #"hash_15d0bf5adbc9441f", &function_a29fb69d7cac3414);
  zm_quest::register_quest_step(#"ruby_ee_bongo", #"hash_15d0c05adbc945d2", &function_a29fb99d7cac3aad);
  zm_quest::register_quest_step(#"ruby_ee_bongo", #"hash_15d0c15adbc94785", &function_a29fb89d7cac387a);
  namespace_db225512b8b4c571::main();
}

function private function_3cd6ca42ef9901ac() {
  if(!getdvarint(@ "hash_3a9ff30b9c2ea1f1", 0) || !getmatchrulesdata("zmData", "sideContentEnabled")) {
    return;
  }

  zm_save::function_1f44a48caae2acbf();
  level callback::add(#"hash_91ec125653fdd485", &function_f1ac4932a912195a);
  level thread zm_quest::start_quest(#"ruby_ee_bongo");
}

function private function_4cc9079ccb3b8589(b_skipped, var_97787b06ac7d7c0f) {
  level utility::flag_wait("begin_round_logic");
  level callback::add("on_zombie_ai_killed", &function_fd1590f2abaac98b);
  level callback::add("oscar_trap_success", &function_fd1590f2abaac98b);
}

function private function_4cb6e6cb887452f3(b_skipped, var_97787b06ac7d7c0f) {
  if(var_97787b06ac7d7c0f) {
    var_c50f749e8cfd5137 = zm_quest::function_73720cdf21c3cfd7(#"ruby_ee_bongo", #"hash_5220abb5c066368b");

    if(var_c50f749e8cfd5137) {
      level callback::remove("on_zombie_ai_killed", &function_fd1590f2abaac98b);
      level callback::remove("oscar_trap_success", &function_fd1590f2abaac98b);
      return;
    }
  }

  level thread function_568901a073a2fc45(b_skipped || var_97787b06ac7d7c0f);
}

function private function_568901a073a2fc45(b_skipped) {
  level utility::flag_wait("initial_player_spawned");

  if(b_skipped && !level.ruby_ee_bongo.var_d58aae27ba4da82e) {
    level.ruby_ee_bongo.var_d58aae27ba4da82e = function_a837e85a522ba45c();
  }

  level.ruby_ee_bongo.var_d58aae27ba4da82e thread function_3c6372d6a7d285a9();
}

function private function_a29fb69d7cac3414(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    return;
  }

  function_5fe4e64e4b33b303();
}

function private function_a29fb99d7cac3aad(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    return;
  }

  level thread function_3e8340d7adccc1ad(level.ruby_ee_bongo.var_d58aae27ba4da82e);
  level waittill(#"on_round_end");
  function_5fe4e64e4b33b303();
}

function private function_a29fb89d7cac387a(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    return;
  }

  level thread function_3e8340d7adccc1ad(level.ruby_ee_bongo.var_d58aae27ba4da82e);
  level waittill(#"on_round_end");
  function_5fe4e64e4b33b303();
}

function private function_3c6372d6a7d285a9() {
  self endon(#"death");
  self unlink();
  val::reset_all("ruby_ee_bongo");
  var_1fb3065670f8e51 = function_2088b0bf21ccbfe1();
  zombie_utils::function_c2cee1190760989c(var_1fb3065670f8e51);
  self setsafeguardent(var_1fb3065670f8e51);
  self setsafeguardrange(512);
  level utility::flag_set("bongo_follows");
  level notify(#"hash_323ddea58a826636", var_1fb3065670f8e51.team ?? "allies", [self]);
  level callback::add("using_healing_aura", &function_f5c552abb0681776);
  callback::add("on_zombie_ai_damaged", &function_8d83ee969b3b551);
  callback::add("on_zombie_ai_killed", &function_753d74aafb5f154e);

  if(self.attractor.source) {
    iprintlnbold("<dev string:x24>");

    self.attractor.source.origin = var_1fb3065670f8e51.origin;
    self.attractor.source.team = level.var_ece703e3d116381c;
    function_6c9f1a7bffece67f(self.attractor.source.origin, 6400);

    if(var_1fb3065670f8e51) {
      var_1fb3065670f8e51 playsoundtoplayer("evt_ee_complete_success_stinger", var_1fb3065670f8e51);
    }

    function_c882568c7d53772d();
    zombie_attractor_manager::function_dcfb4c31f1d97cd2(self.attractor);
    self.attractor = undefined;
  }

  thread function_3ef4f82a63504acf();

  while(true) {
    wait 15;

    if(self.attractor || self.var_75e53b8c5a932466) {
      continue;
    }

    if(isalive(self.enemy) && !issubstr(self.enemy.subclass, "galileo")) {
      continue;
    }

    if(!var_1fb3065670f8e51) {
      var_1fb3065670f8e51 = function_2088b0bf21ccbfe1();
    }

    self setsafeguardent(var_1fb3065670f8e51);
    self setsafeguardrange(512);

    if(distancesquared(self.origin, var_1fb3065670f8e51.origin) < 1000000) {
      continue;
    }

    s_attractor = spawnStruct();
    s_attractor.origin = var_1fb3065670f8e51.origin;
    self.attractor = zombie_attractor_manager::function_7eb1aaa8bc7cc15(s_attractor, 98, undefined, undefined, undefined, undefined, undefined, level.var_ece703e3d116381c);
    function_6c9f1a7bffece67f(var_1fb3065670f8e51, 6400);
    wait 1;
    zombie_attractor_manager::function_dcfb4c31f1d97cd2(self.attractor);
    self.attractor = undefined;
  }
}

function private function_2088b0bf21ccbfe1() {
  var_a3681dd2dec74e57 = 0;

  foreach(player in level.players) {
    if(player.var_b70ae82d0884cf2a && player.var_b70ae82d0884cf2a > var_a3681dd2dec74e57) {
      var_1fb3065670f8e51 = player;
      var_a3681dd2dec74e57 = player.var_b70ae82d0884cf2a;
    }
  }

  if(!var_1fb3065670f8e51) {
    var_1fb3065670f8e51 = utility::get_array_of_closest(self.origin, level.players, undefined, 1)[0];
  }

  return var_1fb3065670f8e51 ?? level.players[0];
}

function private function_f1ac4932a912195a(params) {
  level callback::remove(#"hash_91ec125653fdd485", &function_f1ac4932a912195a);

  if(level utility::flag("bongo_follows") && !level.ruby_ee_bongo.var_d58aae27ba4da82e) {
    return;
  }

  wait 1;
  level utility::flag_wait("bongo_follows");
  var_eb9e84cf2757c035 = params.scriptable;
  trigger = spawn("noent_volume_trigger_radius", var_eb9e84cf2757c035.origin, 0, 512, 64);

  while(var_eb9e84cf2757c035 && level.ruby_ee_bongo.var_d58aae27ba4da82e) {
    trigger waittill(#"trigger", ent);

    if(ent != level.ruby_ee_bongo.var_d58aae27ba4da82e) {
      continue;
    }

    if(level.ruby_ee_bongo.var_d58aae27ba4da82e.health == level.ruby_ee_bongo.var_d58aae27ba4da82e.maxhealth) {
      continue;
    }

    while(self.attractor || self.var_75e53b8c5a932466) {
      wait 1;
    }

    break;
  }

  level utility::flag_set("ruby_ee_brn_etn");
  var_eb9e84cf2757c035.e_mover = utility::spawn_model("tag_origin", var_eb9e84cf2757c035.origin, var_eb9e84cf2757c035.angles);
  var_eb9e84cf2757c035 scriptablesetparententity(var_eb9e84cf2757c035.e_mover);
  s_attractor = spawnStruct();
  s_attractor.origin = var_eb9e84cf2757c035.origin;
  level.ruby_ee_bongo.var_d58aae27ba4da82e.attractor = level.ruby_ee_bongo.var_d58aae27ba4da82e zombie_attractor_manager::function_7eb1aaa8bc7cc15(s_attractor, 100, undefined, undefined, undefined, undefined, undefined, level.var_ece703e3d116381c);
  level.ruby_ee_bongo.var_d58aae27ba4da82e function_3571d72f4c4b3c70(var_eb9e84cf2757c035, 9999);
  level thread function_f5c552abb0681776();
  var_eb9e84cf2757c035 freescriptable();
  level.ruby_ee_bongo.var_d58aae27ba4da82e function_c882568c7d53772d();
  wait 1;
  level.ruby_ee_bongo.var_d58aae27ba4da82e zombie_attractor_manager::function_dcfb4c31f1d97cd2(s_attractor);
  level utility::flag_clear("ruby_ee_brn_etn");
  trigger delete();
}

function private function_3ef4f82a63504acf() {
  self endon(#"death");

  while(true) {
    self waittill(#"hash_7709cabef5d24ef5", var_33ec7cfcdafb7fd1);

    if(!level utility::flag("ruby_ee_brn_etn")) {
      self notify(#"hash_8b9b5ac69c0e0048");
    }

    iprintlnbold("<dev string:x35>");

    s_attractor = spawnStruct();
    s_attractor.origin = var_33ec7cfcdafb7fd1.origin;
    self.var_75e53b8c5a932466 = zombie_attractor_manager::function_7eb1aaa8bc7cc15(s_attractor, 99, undefined, undefined, undefined, undefined, undefined, level.var_ece703e3d116381c);
    val::set("bongo_chases", "ignore_ai_collision", 1);
    function_6c9f1a7bffece67f(s_attractor.origin);
    val::set("bongo_chases", "ignore_ai_collision", 0);

    if(var_33ec7cfcdafb7fd1) {
      thread function_a939faf4b148dbf(var_33ec7cfcdafb7fd1);
      function_c882568c7d53772d();
    }

    zombie_attractor_manager::function_dcfb4c31f1d97cd2(self.var_75e53b8c5a932466);
    self.var_75e53b8c5a932466 = undefined;
  }
}

function private function_a939faf4b148dbf(var_33ec7cfcdafb7fd1) {
  e_mover = utility::spawn_model("tag_origin", var_33ec7cfcdafb7fd1.origin, var_33ec7cfcdafb7fd1.angles);

  if(!var_33ec7cfcdafb7fd1) {
    e_mover delete();
    return;
  }

  var_33ec7cfcdafb7fd1 scriptablesetparententity(e_mover);
  e_mover rotateTo((0, 0, 0), 0.666);
  e_mover moveTo(e_mover.origin + (0, 0, -4), 0.666);
  e_mover waittill(#"rotatedone");
  e_mover vibrate((0, 1, 0), 2, 1, 7);

  if(isalive(self)) {
    utility::waittill_any_timeout(7, "death");
  }

  e_mover vibrate((0, 0, 0), 1, 1, 1);
  e_mover rotateTo((-90, 0, 0), 0.2);
  e_mover moveTo(e_mover.origin + (0, 0, 4), 0.2);
  e_mover waittill(#"rotatedone");
  e_mover delete();
}

function private function_f5c552abb0681776(params) {
  if(!isalive(level.ruby_ee_bongo.var_d58aae27ba4da82e)) {
    return;
  }

  level.ruby_ee_bongo.var_d58aae27ba4da82e setscriptablepartstate("healing_aura_fx", "super_fx_on", 0);
  level.ruby_ee_bongo.var_d58aae27ba4da82e.health = level.ruby_ee_bongo.var_d58aae27ba4da82e.maxhealth;
  wait 1;

  if(isalive(level.ruby_ee_bongo.var_d58aae27ba4da82e)) {
    level.ruby_ee_bongo.var_d58aae27ba4da82e setscriptablepartstate("healing_aura_fx", "super_fx_off", 0);
  }
}

function private function_8d83ee969b3b551(params) {
  if(params.idamage > 100) {
    self.health += int(params.idamage);
    self.health -= 100;
    zm_quest::function_4eefe6de31f5ddab(#"ruby_ee_bongo", #"hash_2c0ecac262cacdb1", self.health);
  } else {
    zm_quest::function_4eefe6de31f5ddab(#"ruby_ee_bongo", #"hash_2c0ecac262cacdb1", self.health - params.idamage);
  }

  if(!params.eattacker || !params.eattacker val::get("ignoreme")) {
    return;
  }

  var_9032ebed1df79c81 = zm_round_spawning::function_45bd2c072cb4631a();

  if(var_9032ebed1df79c81 && var_9032ebed1df79c81.size < 3) {
    self endon(#"death");
    val::set("bongo_last_zombie", "ignoreme", 1);
    val::set("bongo_last_zombie", "ignore_ai_collision", 1);
    params.eattacker waittill(#"death");
    val::reset_all("bongo_last_zombie");
  }
}

function private function_753d74aafb5f154e(params) {
  zm_quest::function_4eefe6de31f5ddab(#"ruby_ee_bongo", #"hash_5220abb5c066368b", 1);
  zm_quest::function_6265be8d0549e1b1(#"ruby_ee_bongo", #"hash_2c0ecac262cacdb1");
  level callback::remove("on_zombie_ai_killed", &function_fd1590f2abaac98b);
  level callback::remove("oscar_trap_success", &function_fd1590f2abaac98b);
  level callback::remove("using_healing_aura", &function_f5c552abb0681776);
}

function private function_c882568c7d53772d() {
  self endon(#"death");
  self.scenedata = undefined;
  self.script_scenescriptbundle = "zm_sat_ruby_ee_bongo_dance";
  thread scene::play(self);
  self waittill(#"escape_attach_cymbals");
  self setscriptablepartstate("loot_consume_escape_special", "cymbals");
  self waittill(#"stop_dance");
  self setscriptablepartstate("loot_consume_escape_special", "off");
  scene::stop();
}

function private function_a837e85a522ba45c() {
  s_spawn = function_c3128cd85d53c19();
  ai_type = subclass_to_aitype_map::function_427ae77ce1056e01("zombie_shade", ["stam_zm_sat_ruby_bongo"]);

  do {
    waitframe();
    var_d58aae27ba4da82e = agent_manager::spawn_agent(ai_type, s_spawn.origin, s_spawn.angles, level.var_ece703e3d116381c);
  }
  while(!var_d58aae27ba4da82e);

  var_d58aae27ba4da82e.b_ignore_cleanup = 1;
  var_d58aae27ba4da82e.var_772c1d46c61305f8 = 1;
  var_d58aae27ba4da82e.var_825b17c932865df = 1;
  var_d58aae27ba4da82e.var_15598d8e493afe88 = 1;
  var_d58aae27ba4da82e.ignore_enemy_count = 1;
  var_d58aae27ba4da82e.var_a13bed1ac47e1b2c = 1;
  var_d58aae27ba4da82e.var_bfbdd882fff3fed0 = 1;
  var_d58aae27ba4da82e.var_3807d4363cfee498 = 1;
  var_d58aae27ba4da82e.var_c966b63c8a2e3877 = 1;
  var_d58aae27ba4da82e.var_7ee152b43c7188e1 = 1;
  var_d58aae27ba4da82e.team = "neutral";
  var_d58aae27ba4da82e.maxhealth = 11500;
  var_d58aae27ba4da82e.health = 11500;
  var_d58aae27ba4da82e val::set("ruby_ee_bongo", "ignoreme", 1);
  var_d58aae27ba4da82e val::set("ruby_ee_bongo", "ignoreall", 1);
  var_d58aae27ba4da82e val::set("ruby_ee_bongo", "death", 0);
  var_d58aae27ba4da82e val::set("ruby_ee_bongo", "show_healthbar", 0);
  var_d58aae27ba4da82e val::set("ruby_ee_bongo", "allow_brot", 0);
  var_d58aae27ba4da82e setscriptablepartstate("eyes", "brainrot_eyes");
  var_d58aae27ba4da82e disableaimassist();
  s_attractor = structcopy(s_spawn);
  var_d58aae27ba4da82e.attractor = var_d58aae27ba4da82e zombie_attractor_manager::function_7eb1aaa8bc7cc15(s_attractor, 99);
  var_d58aae27ba4da82e.var_1adf8929b9ebe4da = utility::getStruct(s_spawn.target).origin;
  var_f93a08c86c2cd513 = zm_quest::function_73720cdf21c3cfd7(#"ruby_ee_bongo", #"hash_2c0ecac262cacdb1");

  if(var_f93a08c86c2cd513) {
    var_d58aae27ba4da82e.health = var_f93a08c86c2cd513;
  }

  return var_d58aae27ba4da82e;
}

function private function_c3128cd85d53c19() {
  a_spawns = utility::getStructArray("ruby_ee_bongo");

  while(true) {
    s_spawn = utility::array_random(a_spawns);

    if(s_spawn == level.ruby_ee_bongo.var_1f379f3f74481e28) {
      continue;
    }

    foreach(player in level.players) {
      if(player zm_utility::function_9a02825c59859e49(s_spawn.origin, 1024)) {
        var_31efbf5fc75c045b = 1;
        break;
      }
    }

    if(var_31efbf5fc75c045b) {
      var_31efbf5fc75c045b = undefined;
      waitframe();
      continue;
    }

    level.ruby_ee_bongo.var_1f379f3f74481e28 = s_spawn;
    return s_spawn;
  }
}

function private function_3e8340d7adccc1ad(var_d58aae27ba4da82e) {
  if(!isalive(var_d58aae27ba4da82e)) {
    return;
  }

  level.ruby_ee_bongo.var_d58aae27ba4da82e = undefined;
  var_d58aae27ba4da82e.attractor.source.origin = var_d58aae27ba4da82e.var_1adf8929b9ebe4da;
  var_d58aae27ba4da82e function_6c9f1a7bffece67f(var_d58aae27ba4da82e.var_1adf8929b9ebe4da);
  var_d58aae27ba4da82e val::set("ruby_ee_bongo", "death", 1);
  var_d58aae27ba4da82e zombie_attractor_manager::function_dcfb4c31f1d97cd2(var_d58aae27ba4da82e.attractor);
  var_d58aae27ba4da82e invisiblenotsolid();
  var_d58aae27ba4da82e kill();
}

function private function_aacaaacf2a62a6ba(bongo) {
  while(isalive(bongo)) {
    utility::draw_circle(bongo.origin, 32, (0, 1, 1));
    waitframe();
  }
}

function private function_5fe4e64e4b33b303() {
  level.ruby_ee_bongo.var_d58aae27ba4da82e = function_a837e85a522ba45c();
  var_2b5735cebe76a081 = utility::spawn_model("tag_origin", level.ruby_ee_bongo.var_d58aae27ba4da82e.origin, level.ruby_ee_bongo.var_d58aae27ba4da82e.angles);

  while(level.ruby_ee_bongo.var_d58aae27ba4da82e) {
    level.ruby_ee_bongo.var_d58aae27ba4da82e linkTo(var_2b5735cebe76a081);
    level.ruby_ee_bongo.var_d58aae27ba4da82e thread zm_utility::function_4c161e50ce2233e6(["damage", "bongo_happy", "death"]);
    results = level.ruby_ee_bongo.var_d58aae27ba4da82e utility::waittill_any_return_params("damage", "bongo_happy");
    level.ruby_ee_bongo.var_d58aae27ba4da82e unlink();

    if(results["message"] == "bongo_happy") {
      var_b465fdb07bf6f6a1 = results[0];
      level.ruby_ee_bongo.var_d58aae27ba4da82e function_3571d72f4c4b3c70(var_b465fdb07bf6f6a1);
      break;
    }

    level.ruby_ee_bongo.var_d58aae27ba4da82e playsoundonmovingent("vox_ai_shade_jump_onto_vehicle");
    level thread function_3e8340d7adccc1ad(level.ruby_ee_bongo.var_d58aae27ba4da82e);
    level waittill(#"on_round_end");
    level.ruby_ee_bongo.var_d58aae27ba4da82e = function_a837e85a522ba45c();
    var_2b5735cebe76a081 dontinterpolate();
    var_2b5735cebe76a081.origin = level.ruby_ee_bongo.var_d58aae27ba4da82e.origin;
    var_2b5735cebe76a081.angles = level.ruby_ee_bongo.var_d58aae27ba4da82e.angles;
  }

  var_2b5735cebe76a081 delete();
}

function private function_3571d72f4c4b3c70(var_b465fdb07bf6f6a1, n_timeout = 5000) {
  var_44616205278e62f2 = var_b465fdb07bf6f6a1.origin + vectorNormalize(self.origin - var_b465fdb07bf6f6a1.origin) * 12;
  self.attractor.source.origin = var_44616205278e62f2;

  debugstar(var_44616205278e62f2, (1, 0, 0), 99);

  function_6c9f1a7bffece67f(var_44616205278e62f2, 1024, n_timeout);
  wait 0.5;
  var_b465fdb07bf6f6a1.e_mover vibrate((1, 1, 1), 2, 0.7, 10);

  if(isalive(self)) {
    v_move = getclosestpointonnavmesh(self gettagorigin("tag_fx_loot"));

    if(v_move) {
      var_b465fdb07bf6f6a1.e_mover moveTo(v_move + (0, 0, 3), 1, 0.9);
    }

    if(isent(var_b465fdb07bf6f6a1)) {
      playFXOnTag(level.ruby_ee_bongo.var_ae34c587915399a4, var_b465fdb07bf6f6a1, "tag_origin");
    }

    self setscriptablepartstate("loot_consume", "consume");
    self.script_scenescriptbundle = "zm_sat_ruby_ee_bongo_consume";
    scene::play(self);

    if(isalive(self)) {
      self setscriptablepartstate("loot_consume", "off");
    }

    if(isent(var_b465fdb07bf6f6a1)) {
      stopFXOnTag(level.ruby_ee_bongo.var_ae34c587915399a4, var_b465fdb07bf6f6a1, "tag_origin");
    }
  }

  if(var_b465fdb07bf6f6a1.owner.var_b70ae82d0884cf2a) {
    var_b465fdb07bf6f6a1.owner.var_b70ae82d0884cf2a++;
  } else if(var_b465fdb07bf6f6a1.owner) {
    var_b465fdb07bf6f6a1.owner.var_b70ae82d0884cf2a = 1;
  }

  var_b465fdb07bf6f6a1.e_mover delete();

  if(isent(var_b465fdb07bf6f6a1)) {
    var_b465fdb07bf6f6a1 thread utility::function_439f7faeb95d2028(0.1);
  }
}

function private function_6c9f1a7bffece67f(var_4a6bbc88e568319d, var_58a6f24bd421ce6c = 1024, n_timeout = 9999) {
  self endon(#"hash_8b9b5ac69c0e0048");
  self function_e8726d980fa12944();
  var_eccfb3f36aa5a623 = gettime() + n_timeout;

  while(isalive(self) && distance2dsquared(self.origin, function_7ac3f256f3f35057(var_4a6bbc88e568319d)) > var_58a6f24bd421ce6c) {
    wait 0.5;

    if(gettime() > var_eccfb3f36aa5a623) {
      break;
    }

    if(!var_4a6bbc88e568319d || isPlayer(var_4a6bbc88e568319d) && !isalive(var_4a6bbc88e568319d)) {
      var_4a6bbc88e568319d = function_2088b0bf21ccbfe1();
    }
  }

  while(zombie_traverse::is_traversing()) {
    wait 0.5;
  }

  self visiblesolid();
}

function private function_7ac3f256f3f35057(var_5028e1344f739806) {
  if(isent(var_5028e1344f739806)) {
    return var_5028e1344f739806.origin;
  }

  return var_5028e1344f739806;
}

function private function_5da57f3631402b3a(grenade) {
  grenade endon(#"death");
  grenade waittill(#"missile_stuck", stuckto);
  grenade.e_mover = utility::spawn_model("tag_origin", grenade.origin, grenade.angles);

  if(!grenade) {
    grenade.e_mover delete();
    return;
  }

  grenade linkTo(grenade.e_mover);
  grenade.e_mover moveTo((round(grenade.origin[0]), round(grenade.origin[1]), round(grenade.origin[2]) + 3), 0.25);

  if(grenade.angles[0] < 90) {
    var_79141f687771bba6 = -90;
  } else {
    var_79141f687771bba6 = 270;
  }

  grenade.e_mover rotateTo((var_79141f687771bba6, grenade.angles[1], 0), 0.2, 0.19);
  wait 0.25;
  var_8c4fe62d01999d1e = grenade zone_manager::get_current_zone();

  if(level.ruby_ee_bongo.var_d58aae27ba4da82e) {
    if(!var_8c4fe62d01999d1e || level utility::flag("bongo_follows")) {
      a_ai = getaiarrayinradius(grenade.origin, 256);

      foreach(ai in a_ai) {
        if(ai == level.ruby_ee_bongo.var_d58aae27ba4da82e) {
          if(!level utility::flag("bongo_follows") && !ai trace::ray_trace_passed(ai getEye(), grenade.origin + (0, 0, 5), ai)) {
            break;
          }

          bongo = ai;
          bongo notify(#"bongo_happy", grenade);
          break;
        }
      }
    }
  }

  if(!bongo || level utility::flag("bongo_follows")) {
    grenade.e_mover delete();

    if(var_8c4fe62d01999d1e) {
      grenade function_b10b4fb97162fe9b();
      return;
    }

    grenade thread utility::function_439f7faeb95d2028(15);
  }
}

function private function_b10b4fb97162fe9b() {
  spawnoptions = common_item::function_bc5ff2958b71a708(self.origin, self.angles);
  spawnoptions.var_8d4f327170228364 = 1;
  spawnoptions.baseorigin = self.origin;
  spawnoptions.overrideorigin = self.origin;
  spawnoptions.var_5c41ec8e64770998 = self.origin;
  spawnoptions.dropradiusscale = 0;
  spawnoptions.var_9b09286183ced731 = 1;
  spawnoptions.var_23d3495c57d61bdf = 1;
  spawnoptions.var_b8402e625c429a31 = 1;
  spawnoptions.var_18608bd8660b3a19 = 0;
  spawnoptions.var_f35b5b18b029c493 = 0;
  itembundle = getscriptbundle(%"hash_4533c64507f62d7d");
  item = common_item::function_61c2c0251e742ffd(itembundle, 1, spawnoptions);

  if(level.ruby_ee_bongo.var_d58aae27ba4da82e) {
    level.ruby_ee_bongo.var_d58aae27ba4da82e notify(#"hash_7709cabef5d24ef5", item);
  }

  self delete();
}

function private function_fd1590f2abaac98b(params) {
  if(isai(params.oscar)) {
    ai = params.oscar;
  } else {
    if(!issubstr(self.subclass, "zombie_galileo")) {
      return;
    }

    if(issubstr(self.subclass, "drone")) {
      return;
    }

    ai = self;
  }

  spawnoptions = common_item::function_b5f9898fe07a29f9(ai);
  itembundle = getscriptbundle(%"hash_4533c64507f62d7d");
  common_item::function_61c2c0251e742ffd(itembundle, 1, spawnoptions);
}