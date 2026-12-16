/************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\maps\zm_sat_hornet\zm_sat_hornet_ee_rocker.gsc
************************************************************************/

#using scripts\mp\zm\systems\zm_save.gsc;
#using script_16ea1b94f0f381b3;
#using scripts\mp\zm\maps\zm_sat_hornet\zm_sat_hornet_ee_rocker_cs.gsc;
#using script_5a0c375c28690264;
#using scripts\mp\zm\systems\zm_vo.gsc;
#using scripts\mp\zm\systems\zm_round_reward_bundle.gsc;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\scriptable;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\damagefeedback;
#using scripts\mp\loot\common_item;

#namespace namespace_6e941f41ff03e967;

function private autoexec __init__system__() {
  system::register(#"hash_f60bbc4186169d02", #"zm_quest", &function_7cf8dacb278a2665, &function_b6be002ded91274c);
}

function private function_7cf8dacb278a2665() {}

function private function_b6be002ded91274c() {
  if(!getdvarint(@ "hash_a7e7c6427056574b", 0) || !getdvarint(@ "hash_8f2f5ea98074bef4", 1)) {
    return;
  }

  namespace_1d7729b375539fe6::main();
  level utility::flag_wait("zm_quest_initialized");
  level.var_3f8500f016bb987b = zm_quest::get_quest(#"hash_fc4896d0976e5e13");
  zm_quest::register_quest_step(#"hash_fc4896d0976e5e13", #"hash_160327767dbbd621", &function_5d9c7f7fddc4a870, &function_ce2713bd6124307b);
  level zm_save::function_1f44a48caae2acbf();
  level thread zm_quest::start_quest(#"hash_fc4896d0976e5e13");
  function_d635ab966d301088();
  level scriptable::scriptable_adddamagedcallback(&function_add639fd60a28ea9);

  function_392600e0d0a6464d();

  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_491f820e8df7395f", &function_22936b6485273800);
}

function private function_d635ab966d301088() {
  var_22844758d7486c43 = utility::getStructArray("rkr_sta", "targetname");
  paths = [];
  var_41307f4ffadbf90b = [];

  foreach(s_start in var_22844758d7486c43) {
    path = [s_start.origin];
    node = s_start;

    while(node.target) {
      node = utility::getStruct(node.target, "targetname");
      path[path.size] = node.origin;
    }

    paths[s_start.script_noteworthy] = path;
    var_41307f4ffadbf90b[s_start.script_noteworthy] = s_start;
  }

  level.var_3f8500f016bb987b.paths = paths;
  level.var_3f8500f016bb987b.var_41307f4ffadbf90b = var_41307f4ffadbf90b;
  var_382127f32cb6fca3 = [];
  var_382127f32cb6fca3["rkr_bt"] = 96;
  var_382127f32cb6fca3["rkr_lg_in"] = 72;
  var_382127f32cb6fca3["rkr_lg_out"] = 80;
  var_382127f32cb6fca3["rkr_sb"] = 48;
  var_382127f32cb6fca3["rkr_tb"] = 48;
  var_382127f32cb6fca3["rkr_tors"] = 22;
  level.var_3f8500f016bb987b.var_382127f32cb6fca3 = var_382127f32cb6fca3;
  level utility::flag_set("rkr_pth_setup_complete");
}

function private function_5d9c7f7fddc4a870(b_skipped, var_97787b06ac7d7c0f) {
  level callback::add("on_round_start", &on_round_start);
}

function private function_ce2713bd6124307b(b_skipped, var_97787b06ac7d7c0f) {}

function private on_round_start(sparams) {
  level thread function_9d3414f071c471e2();
}

function private function_9d3414f071c471e2() {
  self notify(#"hash_c0f203414d825e8c");
  self endon(#"hash_c0f203414d825e8c");
  level endon(#"on_round_end");
  wait 15;
  var_837486f15a0e0e84 = [];

  for(i = 0; i < 5; i++) {
    var_22217b91e8b9eeed = function_a021b083cd8f0139(var_837486f15a0e0e84);
    var_837486f15a0e0e84[var_837486f15a0e0e84.size] = var_22217b91e8b9eeed;

    if(getdvarint(@ "hash_9d8a02655bb54490", 0)) {
      iprintlnbold(var_22217b91e8b9eeed);
    }

    function_49a6f3d88d8f4381(var_22217b91e8b9eeed);
    var_20b9ddf5990fdb6d = randomintrange(30, 60);
    wait var_20b9ddf5990fdb6d;
  }
}

function private function_a021b083cd8f0139(var_a839ec98f324b067) {
  var_6210a36ac06c4520 = arraycopy(["rkr_lg_in", "rkr_lg_out", "rkr_sb", "rkr_tb"]);
  var_6210a36ac06c4520 = arrayremove(var_6210a36ac06c4520, var_a839ec98f324b067);
  var_d9662461fbddd8e6 = utility::getStructArray("lf_parent", "targetname");

  foreach(Flow in var_d9662461fbddd8e6) {
    if(Flow.script_noteworthy == "westbailey" && Flow.var_720d76073251b89a) {
      var_6210a36ac06c4520 = arrayremove(var_6210a36ac06c4520, "rkr_tb");
      continue;
    }

    if(Flow.script_noteworthy == "secondbailey" && Flow.var_720d76073251b89a) {
      var_6210a36ac06c4520 = arrayremove(var_6210a36ac06c4520, "rkr_sb");
    }
  }

  if(var_6210a36ac06c4520.size > 0) {
    return utility::array_random(var_6210a36ac06c4520);
  }

  return utility::array_random(["rkr_lg_in", "rkr_lg_out"]);
}

function function_49a6f3d88d8f4381(var_22217b91e8b9eeed) {
  var_d00b944707343dc9 = level.var_3f8500f016bb987b.paths[var_22217b91e8b9eeed];
  duration = level.var_3f8500f016bb987b.var_382127f32cb6fca3[var_22217b91e8b9eeed];
  s_start = level.var_3f8500f016bb987b.var_41307f4ffadbf90b[var_22217b91e8b9eeed];
  rock = spawnscriptable(%"hash_455cb111a1325647", s_start.origin, s_start.angles);
  function_df014fab06de0500(rock);
  rock.mover = utility::spawn_model(%"tag_origin", s_start.origin, s_start.angles);
  rock utility::scriptable_setparententity(rock.mover);

  if(!isDefined(level.var_3f8500f016bb987b.platform)) {
    level.var_3f8500f016bb987b.platform = getEnt("rky_pc_bm", #targetname);
  }

  if(level.var_3f8500f016bb987b.platform && var_22217b91e8b9eeed == "rkr_bt") {
    level.var_3f8500f016bb987b.platform.origin = s_start.origin;
    level.var_3f8500f016bb987b.platform.angles = s_start.angles;
    level.var_3f8500f016bb987b.platform unlink();
    level.var_3f8500f016bb987b.platform.var_7e6086a5e693f198 = rock.mover;
    level.var_3f8500f016bb987b.platform linkTo(rock.mover);
  }

  var_2fc917213ef7c7e0 = utility::array_random(["type3", "type4"]);
  rock utility::function_32b24db3127bff40("model", var_2fc917213ef7c7e0);
  rock.mover thread utility::play_loop_sound_on_entity("evt_neigh_race_flame_lp");
  rock.mover thread utility::function_2159dd4196ff4b81(var_d00b944707343dc9, duration, 1, 1);
  level thread function_1d8571b50c4cd243(rock);

  if(var_22217b91e8b9eeed == "rkr_tb") {
    level thread function_af0fa28d8f31f1c5(rock, "lava_flow_started_cooling_westbailey");
    return;
  }

  if(var_22217b91e8b9eeed == "rkr_sb") {
    level thread function_af0fa28d8f31f1c5(rock, "lava_flow_started_cooling_secondbailey");
  }
}

function private function_1d8571b50c4cd243(rock) {
  rock.mover endon(#"deleted");
  rock.mover endon(#"hash_e4dcebe07727829e");
  rock.mover waittill(#"stop_curve");

  if(level.var_3f8500f016bb987b.platform && level.var_3f8500f016bb987b.platform.var_7e6086a5e693f198 == rock.mover) {
    level.var_3f8500f016bb987b.platform unlink();
    level.var_3f8500f016bb987b.platform.origin += (0, 0, -100);
    function_dfc684adac52f9e9(rock);
  }

  rock.mover thread utility::stop_loop_sound_on_entity("evt_neigh_race_flame_lp");
  rock.mover delete();
  rock freescriptable();
}

function private function_af0fa28d8f31f1c5(rock, var_75c20b9bed3ea249) {
  rock.mover endon(#"death");
  rock.mover endon(#"deleted");
  level waittill(var_75c20b9bed3ea249);
  wait 0.75;
  rock.mover notify(#"hash_e4dcebe07727829e");
  rock.mover notify(#"stop_curve");
  rock.mover moveTo(rock.mover.origin + (0, 0, -100), 5);
  rock.mover waittill(#"movedone");
  rock.mover utility::stop_loop_sound_on_entity("evt_neigh_race_flame_lp");
  rock.mover delete();
  rock freescriptable();
}

function private function_dfc684adac52f9e9(rock) {
  a_players = getplayersinradius(rock.origin, 80);

  foreach(player in a_players) {
    dir = vectorNormalize(player.origin - rock.origin);
    player knockback(dir, 300);
  }
}

function private function_df014fab06de0500(rock) {
  rock.tier = utility::random_weighted([0, 1, 2, 3], [85, 10, 4, 1]);

  switch (rock.tier) {
    case 3:
      rock.health = 8000;
      rock.var_f0d51e21121cfb61 = 4;
      break;
    case 2:
      rock.health = 4000;
      rock.var_f0d51e21121cfb61 = 3;
      break;
    case 1:
      rock.health = 2000;
      rock.var_f0d51e21121cfb61 = 3;
      break;
    case 0:
    default:
      rock.health = 500;
      rock.var_f0d51e21121cfb61 = 2;
      break;
  }
}

function function_e5b4858e27850ba9(var_22217b91e8b9eeed, prop, var_c93c205b4f3bd8a1) {
  var_d00b944707343dc9 = level.var_3f8500f016bb987b.paths[var_22217b91e8b9eeed];
  duration = level.var_3f8500f016bb987b.var_382127f32cb6fca3[var_22217b91e8b9eeed];
  s_start = var_c93c205b4f3bd8a1 ?? level.var_3f8500f016bb987b.var_41307f4ffadbf90b[var_22217b91e8b9eeed];
  prop = utility::spawn_model(prop, s_start.origin, s_start.angles);
  prop thread utility::function_2159dd4196ff4b81(var_d00b944707343dc9, duration, 1, 1);
  return prop;
}

function private function_add639fd60a28ea9(einflictor, eattacker, instance, idamage, idflags, smeansofdeath, objweapon, vdir, vpoint, modelindex, partname) {
  if(!isDefined(instance.type) || getxhashasset(instance.type) != % "hash_455cb111a1325647") {
    return;
  }

  player_attacker = isPlayer(eattacker) ? eattacker : eattacker.owner;

  if(!isPlayer(player_attacker)) {
    return;
  }

  instance.health -= idamage;
  player_attacker damagefeedback::updatehitmarker("standard", instance.health <= 0, 0, 0, undefined);

  if(!instance.b_destroyed && instance.health <= 0) {
    instance.b_destroyed = 1;
    instance utility::function_32b24db3127bff40("fx", "dest");
    playsoundatpos(instance.origin, "evt_trail_impact");
    instance.mover notify(#"stop_curve");
    function_bdbf59a6b31f81f9(instance, player_attacker);

    if(randomfloat(1) <= 0.5) {
      n_time = gettime();

      if(!isDefined(player_attacker.var_748895d06ad9265c) || n_time - player_attacker.var_748895d06ad9265c >= 120000) {
        player_attacker.var_748895d06ad9265c = n_time;
        player_attacker thread zm_vo::function_8c1a12974bd11f01("hornet_hesd2_loot_geode_collect_loot", #"bc_flavor_player_positive");
      }
    }

    if(isfunction(level.var_3f8500f016bb987b.var_a01e8692e9c5d076)) {
      [[level.var_3f8500f016bb987b.var_a01e8692e9c5d076]](instance, player_attacker);
    }
  }
}

function private function_bdbf59a6b31f81f9(rock, player) {
  v_destination = namespace_923cf551235ca152::function_697b336296162337(rock.origin, player.origin);

  if(distancesquared(v_destination, player.origin) > 2500) {
    v_destination = (v_destination + player.origin) / 2;
  }

  var_d2380c374f0bc72c = getgroundposition(v_destination + (0, 0, 48), 5);
  var_b6e3eaaae70d6106 = rock.origin + (0, 0, 48);
  spawn_options = common_item::function_f5dfaa3bbdf99a33(var_d2380c374f0bc72c, var_b6e3eaaae70d6106);
  spawn_options.var_90cdc5dbcd319e5d = 1;
  spawn_options.var_9161cf0784b6951d = 0;
  spawn_options.var_d72f168a0f299753 = 2;
  spawn_options.var_d7522c8a0f500f6d = 4;
  spawn_options.var_789c456dda9c8572 = var_b6e3eaaae70d6106;
  var_e9564cd22ae43276 = namespace_cd6e66e0a099c35f::function_fbc9326d735aa670("zm_round_reward_bundle_loot_geode_rewards", "Default");
  loot = common_item::function_38cde6a6acb68ea6(var_e9564cd22ae43276, rock.var_f0d51e21121cfb61, spawn_options);
}

function private function_392600e0d0a6464d() {
  zm_quest::function_bc99f123a684344f(#"hash_fc4896d0976e5e13");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x24>", "<dev string:x36>", &function_3f7254223f4f6b50, 1);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x3f>", "<dev string:x5a>", &function_22936b6485273800, 1);
  zm_quest::function_c1400a2f4670c23f();
}

function private function_3f7254223f4f6b50() {
  foreach(var_22217b91e8b9eeed in ["<dev string:x66>", "<dev string:x70>", "<dev string:x7b>", "<dev string:x82>"]) {
    function_49a6f3d88d8f4381(var_22217b91e8b9eeed);
  }
}

function private function_22936b6485273800(params) {
  function_49a6f3d88d8f4381("rkr_bt");
}