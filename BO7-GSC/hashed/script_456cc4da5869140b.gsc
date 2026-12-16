/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_456cc4da5869140b.gsc
**********************************************/

#using script_109eecf951a8092b;
#using script_13e6c475d9c90085;
#using script_1e39fdab579d98bd;
#using script_26449e17ccb5e71b;
#using script_27f04264fa1bb0cd;
#using script_318bf1750f5608d0;
#using script_31ee2a173f3499b7;
#using script_380ce71bf263d28b;
#using script_38390664ae794177;
#using script_3940e26d28ff3a75;
#using script_3f7d19e011d97209;
#using script_404639602411b94b;
#using script_407972ed40797fe5;
#using script_4270f9a42eb76d6f;
#using script_489951dd86bc3532;
#using script_4cbc77054fb47f6c;
#using script_5151aa1c43d055dc;
#using script_5441a11286579ddc;
#using script_54a05cbb2455bc6f;
#using script_6137b1347e4f3445;
#using script_678806a161fee2b3;
#using script_6d87e612fb874e64;
#using script_7390fc30ef0c4bdc;
#using script_75994df35243cb2a;
#using script_764cab28b23ab290;
#using script_76f5f1eaf33e3f1b;
#using script_778531fe28c80026;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\playerstats_interface;

#namespace namespace_e8cf454f51a4286b;

function init() {
  level.ztron.arenas = [];
  level.ztron.var_b6efb062e0563051 = [];
  level.ztron.var_2f2a61ca8ee3ed19 = [];
  level.ztron.var_2202efb0f70ec188 = 0;
  level.ztron.var_a7fdc1fffee375f1 = 0;
  level.ztron.var_7364f0b1911ea3e2 = 0;
  level.ztron.var_316dc0679575bf4d = 0;
  level.ztron.var_e07e459726c5c945 = [];
  level.ztron.var_2b1f629006f6468b = utility::getStructArray("island_player_spawnpoint", "targetname");
  level.ztron.var_fb464311636908a3 = 1;
  level.ztron.var_c2aeee5b2a6443b4 = 0;
  level.ztron.var_6f85d489bfb46b06 = &function_6f85d489bfb46b06;
  level.ztron.var_c68c8726e15520d9 = &function_c68c8726e15520d9;
  arenas = utility::getStructArray("arena_center", "targetname");
  var_1972ad4914848d4f = [];

  foreach(arena in arenas) {
    assert(isDefined(arena.script_parameters), "<dev string:x24>");
    args = strtok(arena.script_parameters, ";");
    order = int(args[0]);
    assert(!isDefined(var_1972ad4914848d4f[order]), "<dev string:x81>" + arena.script_noteworthy);
    var_1972ad4914848d4f[order] = arena;
  }

  id = 0;

  for(index = 0; index < 100; index++) {
    if(isDefined(var_1972ad4914848d4f[index])) {
      function_ecd13de71a2548ca(var_1972ad4914848d4f[index], id);
      id++;
    }
  }

  namespace_50e888b3bf11cfc3::function_740408a841dcb4a5(level.ztron.arenas[0].center.origin);
  level.ztron.var_3a1ceb1de0671b54 = [#"elec_pole", #"lawn_mower", #"Specter", #"hash_97a83f5a04aa379c", #"crate", #"laser_trap", #"Tornado"];
  level.ztron.var_3711b7c53905302d = [#"explo_barrel", #"physicsbox", #"fireball", #"dragonhead", #"pungi", #"flogger", #"killbox", #"hash_6d8f2cfbc061b9f1", #"hash_1180edd619652388", #"hash_f9e5736f0ed27412", #"moving_platform", #"hash_bfae7e38ef5410bb", #"hash_bac383c34f9761fd", #"hash_3acee3f40a38e558", #"conveyor_belt", #"hash_d2ada014c186c2bd", #"hash_7bfd124e091de1ba"];
  level utility::flag_init("ztron_round_spawning");
  level utility::flag_init("ztron_round_paused");
  level utility::flag_init("ztron_round_over");
  initsound();

  if(level.ztron.var_371903e5801e0e08) {
    function_6c0f05eab8f87f6f();
    level.ztron.var_ea94561ca03b6911 = [];
    level callback::add(#"player_spawned", &onplayerspawned);
  }

  function_ac7ee3673d6e340d();
}

function private function_6c0f05eab8f87f6f() {
  function_75b7773b02ffec7b("island", undefined, "babylon", "firebase", "top", "left");
  function_75b7773b02ffec7b("babylon", undefined, "graveyard", "nuketown", "top", "bottom");
  function_75b7773b02ffec7b("firebase", undefined, "graveyard", "nuketown", "right", "left");
  function_75b7773b02ffec7b("lava_cave", undefined, "fort_courtyard", "church", "right", "left", "motel", "museum", "top", "bottom");
  function_75b7773b02ffec7b("fort_courtyard", undefined, "sculpture", "dry_garden", "top", "bottom");
  function_75b7773b02ffec7b("church", undefined, "sculpture", "dry_garden", "top", "bottom");
  function_75b7773b02ffec7b("museum", undefined, "homestead", "melting", "left", "bottom");
  function_75b7773b02ffec7b("motel", undefined, "homestead", "melting", "left", "bottom");
  function_75b7773b02ffec7b("aethereal_swamp", undefined, "aethereal_jungle", undefined, "bottom");
  function_75b7773b02ffec7b("aethereal_jungle", undefined, "silverback_arena", undefined, "bottom");
  function_75b7773b02ffec7b("town_square", undefined, "estate_courtyard", undefined, "left");
  function_75b7773b02ffec7b("estate_courtyard", undefined, "silverback_arena", undefined, "left");
  level.ztron.var_30dc288b7210c158 = ["silverback_arena": ["island"], "aethereal_jungle": ["silverback_arena"], "aethereal_swamp": ["aethereal_jungle"], "melting": ["aethereal_swamp"], "homestead": ["aethereal_swamp"], "museum": ["homestead", "melting"], "motel": ["homestead", "melting"], "estate_courtyard": ["silverback_arena"], "town_square": ["estate_courtyard"], "dry_garden": ["town_square"], "sculpture": ["town_square"], "church": ["sculpture", "dry_garden"], "fort_courtyard": ["sculpture", "dry_garden"], "lava_cave": ["fort_courtyard", "church", "motel", "museum"], "ritual": ["lava_cave"], "nuketown": ["ritual"], "graveyard": ["ritual"], "firebase": ["graveyard", "nuketown"], "babylon": ["graveyard", "nuketown"], "island": ["babylon", "firebase"]];
}

function private initsound() {
  namespace_c6844df2197438db::function_4ac735395b173fe("ztron_teleporter_spawn", "evt_ztron_teleporter_spawn");
  namespace_c6844df2197438db::function_4ac735395b173fe("ztron_teleporter_lp", "evt_ztron_teleporter_lp", 1);
  namespace_c6844df2197438db::function_4ac735395b173fe("ztron_travel_portal_travel", "evt_ztron_travel_portal_travel");
  namespace_c6844df2197438db::function_4ac735395b173fe("ztron_travel_doors_unlocked", "evt_ztron_travel_doors_unlocked");
  namespace_c6844df2197438db::function_4ac735395b173fe("ztron_travel_doors_chosen", "evt_ztron_travel_doors_chosen");
}

function function_c61881897b87656d(name, var_28ee4b0c1de9d792, var_cc6e355299edfbe2) {
  assert(isDefined(name), "<dev string:xc7>");

  if(isDefined(name)) {
    arena = function_973956bb5a6e60f7(name);

    if(isDefined(arena)) {
      arena.var_bcd83d88dfd0997c = var_28ee4b0c1de9d792;
      arena.var_f1f4eb41cbb7930b = var_cc6e355299edfbe2;
    }
  }
}

function function_ecd13de71a2548ca(var_a0ea22c4dcbee483, index) {
  level endon(#"ztron_game_is_over");
  arena = spawnStruct();
  arena.center = var_a0ea22c4dcbee483;
  arena.name = var_a0ea22c4dcbee483.script_noteworthy;
  arena.id = index;

  if(level.ztron.var_95d8c7a469393957) {
    arena.var_84e9c31fbaa384af = getdvarint(@ "hash_1fbc1a1993b9a784", 60);
  } else {
    arena.var_84e9c31fbaa384af = getdvarint(@ "hash_a9401d52263a0d85", 46);
  }

  arena.var_ae48c1fd2b6e2299 = getdvarint(@ "hash_a9ab1ef553c74654", 7);
  arena.var_bbc024c10c8d4b9e = 24;
  arena.var_5fab9e8651b8e54a = utility::getStructArray(arena.name + "_player_spawnpoint", "targetname");
  assert(arena.var_5fab9e8651b8e54a.size == 4, "<dev string:xf2>" + arena.name);
  arena.var_e509f4c9504d1f09 = utility::getStructArray(arena.name + "_pickup", "targetname");
  arena.var_4c2ba721c99aa292 = utility::getStructArray(arena.name + "_bgb", "targetname");
  arena.var_9df48f55f947471f = utility::getStructArray(arena.name + "_drop", "targetname");
  arena.exits = [];
  exits = namespace_52aba2f352ef9408::function_2d9de5c7b97db39(arena.name + "_exit", #targetname);
  assert(exits.size == 4, "<dev string:x124>" + arena.name);

  foreach(exit in exits) {
    arena.exits[exit.script_noteworthy] = exit;
    exit.isdisabled = 1;
    exit.var_44bab85a3b6c8793 = utility::getStructArray(exit.target, "targetname");
    assert(exit.var_44bab85a3b6c8793.size == 4, "<dev string:x150>" + exit.script_noteworthy + "<dev string:x169>" + arena.name);
  }

  var_c3fa10cf5327995 = [];
  var_c3fa10cf5327995["bottom"] = getEntArray(arena.name + "_blocker_bottom", #targetname);
  var_c3fa10cf5327995["left"] = getEntArray(arena.name + "_blocker_left", #targetname);
  var_c3fa10cf5327995["top"] = getEntArray(arena.name + "_blocker_top", #targetname);
  var_c3fa10cf5327995["right"] = getEntArray(arena.name + "_blocker_right", #targetname);

  foreach(blocker in var_c3fa10cf5327995["bottom"]) {
    blocker.var_396d47be1a039b55 = blocker.origin;
    blocker.side = "bottom";
  }

  foreach(blocker in var_c3fa10cf5327995["left"]) {
    blocker.var_396d47be1a039b55 = blocker.origin;
    blocker.side = "left";
  }

  foreach(blocker in var_c3fa10cf5327995["top"]) {
    blocker.var_396d47be1a039b55 = blocker.origin;
    blocker.side = "top";
  }

  foreach(blocker in var_c3fa10cf5327995["right"]) {
    blocker.var_396d47be1a039b55 = blocker.origin;
    blocker.side = "right";
  }

  arena.var_c3fa10cf5327995 = var_c3fa10cf5327995;
  arena.var_ebbd3c542b7f25e0 = utility::getStructArray(arena.name + "_safe_spot", "targetname");
  arena.var_ebbd3c542b7f25e0 = arraycombineunique(arena.var_ebbd3c542b7f25e0, arena.var_5fab9e8651b8e54a);
  arena.var_ebbd3c542b7f25e0 = arraycombineunique(arena.var_ebbd3c542b7f25e0, arena.var_e509f4c9504d1f09);
  arena.var_874d3c7a88b07857 = utility::getStructArray(arena.name + "_hazard", "targetname");
  arena.var_edf0aa8d3cb7d57a = utility::getStructArray(arena.name + "_papaback_spawn", "targetname");
  arena.var_13e779d5bde58881 = utility::getStructArray(arena.name + "_vermin_spawn", "targetname");
  arena.var_cb14c23876606582 = getEntArray(arena.name + "_safety_volume", "targetname");
  var_c67f6afcf562717 = [];
  var_c67f6afcf562717["bottom"] = utility::getStructArray(arena.name + "_enemy_spawn_bottom", "targetname");
  var_c67f6afcf562717["left"] = utility::getStructArray(arena.name + "_enemy_spawn_left", "targetname");
  var_c67f6afcf562717["top"] = utility::getStructArray(arena.name + "_enemy_spawn_top", "targetname");
  var_c67f6afcf562717["right"] = utility::getStructArray(arena.name + "_enemy_spawn_right", "targetname");

  foreach(spot in var_c67f6afcf562717["bottom"]) {
    spot.origin = namespace_52aba2f352ef9408::function_3fe38741460a4a49(spot.origin);
  }

  foreach(spot in var_c67f6afcf562717["left"]) {
    spot.origin = namespace_52aba2f352ef9408::function_3fe38741460a4a49(spot.origin);
  }

  foreach(spot in var_c67f6afcf562717["top"]) {
    spot.origin = namespace_52aba2f352ef9408::function_3fe38741460a4a49(spot.origin);
  }

  foreach(spot in var_c67f6afcf562717["right"]) {
    spot.origin = namespace_52aba2f352ef9408::function_3fe38741460a4a49(spot.origin);
  }

  foreach(key in getarraykeys(var_c67f6afcf562717)) {
    if(var_c67f6afcf562717[key].size < 3) {
      namespace_9b1aa3bb57fcf203::debugmsg("ATTENTION! Side (" + key + ") of map " + arena.name + " only has " + var_c67f6afcf562717[key].size + " enemy spots defined.Minimum is 3");
    }
  }

  arena.var_c67f6afcf562717 = var_c67f6afcf562717;
  arena.var_913d403c0a0102ea = namespace_52aba2f352ef9408::function_2d9de5c7b97db39(arena.name + "_camera_tweak", #targetname);
  var_190e5fd247eb323e = getEnt(arena.name + "_heli_height_lock", #targetname);

  if(var_190e5fd247eb323e && var_190e5fd247eb323e.classname == "script_brushmodel") {
    var_190e5fd247eb323e notsolid();
    arena.var_bd9df22b9216b2af = var_190e5fd247eb323e;
  }

  level.ztron.arenas[arena.id] = arena;
  return arena;
}

function function_973956bb5a6e60f7(name) {
  foreach(arena in level.ztron.arenas) {
    if(arena.name == name) {
      return arena;
    }
  }
}

function function_8aac54c4cf4240af(name) {
  if(!isDefined(name)) {
    return;
  }

  switch (name) {
    case #"hash_d48ee44548bb9e4c":
      return &"ztron_hud/arena_island";
    case #"hash_832bdc229a6a3a":
      return &"ztron_hud/arena_babylon";
    case #"hash_5a4d2b12a19ad464":
      return &"ztron_hud/arena_firebase";
    case #"hash_c7f751358c7a68a6":
      return &"ztron_hud/arena_graveyard";
    case #"hash_f6a69f4bf9bd072":
      return &"ztron_hud/arena_ritual";
    case #"hash_702f1fc838e40139":
      return &"ztron_hud/arena_lava_cave";
    case #"hash_15630a99f1361c04":
      return &"ztron_hud/arena_fort_courtyard";
    case #"hash_31ccf4980e7b0f42":
      return &"ztron_hud/arena_church";
    case #"hash_45b734631b205714":
      return &"ztron_hud/arena_sculpture";
    case #"hash_6f76efa550b671d6":
      return &"ztron_hud/arena_dry_garden";
    case #"hash_70e09da89f425e1d":
      return &"ztron_hud/arena_town_square";
    case #"hash_bbc96d75d7f00a3d":
      return &"ztron_hud/arena_estate_courtyard";
    case #"hash_eeffcb3868e1290a":
      return &"ztron_hud/arena_motel";
    case #"hash_81362f13a0a0d675":
      return &"ztron_hud/arena_museum";
    case #"hash_131dde448a5cd67c":
      return &"ztron_hud/arena_nuketown";
    case #"hash_8623b05fe4b87521":
      return &"ztron_hud/arena_homestead";
    case #"hash_77ce93183dbf4b59":
      return &"ztron_hud/arena_melting";
    case #"hash_8520a2d6e5b67789":
      return &"ztron_hud/arena_aethereal_swamp";
    case #"hash_60b556a73fcd0b86":
      return &"ztron_hud/arena_aethereal_jungle";
    case #"hash_e66e13ca7c39a3f3":
      return &"ztron_hud/arena_silverback_arena";
    default:
      assert(0, "<dev string:x175>" + name);
      break;
  }
}

function function_9b7bf2d5c866b74d(side) {
  arena = level.ztron.var_9b6f9b0f3846ad94;
  assert(arena.var_c67f6afcf562717[side], "<dev string:x18a>" + side + "<dev string:x1a3>" + arena.name);

  if(!isDefined(arena.var_c8f9b99fbab142c3)) {
    arena.var_c8f9b99fbab142c3 = [];
  }

  if(!isDefined(arena.var_c8f9b99fbab142c3[side])) {
    arena.var_c8f9b99fbab142c3[side] = 0;
  }

  spot = arena.var_c67f6afcf562717[side][arena.var_c8f9b99fbab142c3[side]];
  arena.var_c8f9b99fbab142c3[side]++;

  if(arena.var_c8f9b99fbab142c3[side] >= arena.var_c67f6afcf562717[side].size) {
    arena.var_c8f9b99fbab142c3[side] = 0;
  }

  return spot;
}

function function_f689226c25e1df4e() {
  arena = level.ztron.var_9b6f9b0f3846ad94;

  if(isDefined(arena)) {
    assert(arena.var_5fab9e8651b8e54a, "<dev string:x1b6>" + arena.name);
    return arena.var_5fab9e8651b8e54a;
  } else if(level.ztron.var_ad327faac9d676e5) {
    var_9e0493d0bc22c19f = level.ztron.arenas[level.ztron.var_9550382645aa427e];

    if(isDefined(var_9e0493d0bc22c19f)) {
      assert(var_9e0493d0bc22c19f.var_5fab9e8651b8e54a, "<dev string:x1b6>" + var_9e0493d0bc22c19f.name);
      return var_9e0493d0bc22c19f.var_5fab9e8651b8e54a;
    }
  }

  return level.ztron.var_2b1f629006f6468b;
}

function function_df690dba6107f29c() {
  return level.ztron.arenas.size;
}

function function_75b7773b02ffec7b(arenaname, var_14601632149d0d50, var_a72073b6badad331, var_dc543c45b2bd9574, var_149678fa4157d59a, var_b487d80f776d47ab, var_9419960d3c43a13f, var_9a2f2e089d25270a, var_1293e47f2bf0b20, var_d928c47c261371c1) {
  arena = function_973956bb5a6e60f7(arenaname);
  assert(isDefined(arena));
  assert(isDefined(var_a72073b6badad331));
  assert(isDefined(var_149678fa4157d59a));
  assert(!isDefined(level.ztron.var_b6efb062e0563051[arenaname]), "<dev string:x1e3>");
  var_9c603e258ac6a127 = spawnStruct();
  var_9c603e258ac6a127.id = arena.id;
  var_9c603e258ac6a127.var_14601632149d0d50 = var_14601632149d0d50;
  var_9c603e258ac6a127.var_34925b152fed3e31 = [];
  var_9c603e258ac6a127.var_34925b152fed3e31[var_149678fa4157d59a] = var_a72073b6badad331;
  var_9c603e258ac6a127.var_3f7b4ce7750a8e2a = var_a72073b6badad331;

  if(isDefined(var_dc543c45b2bd9574) && isDefined(var_b487d80f776d47ab)) {
    var_9c603e258ac6a127.var_34925b152fed3e31[var_b487d80f776d47ab] = var_dc543c45b2bd9574;
    var_9c603e258ac6a127.var_8ade3438d2e1b7e0 = var_dc543c45b2bd9574;
  }

  if(isDefined(var_9419960d3c43a13f) && isDefined(var_1293e47f2bf0b20)) {
    var_9c603e258ac6a127.var_34925b152fed3e31[var_1293e47f2bf0b20] = var_9419960d3c43a13f;
    var_9c603e258ac6a127.var_5dc9169129d6a5a1 = var_9419960d3c43a13f;
  }

  if(isDefined(var_9a2f2e089d25270a) && isDefined(var_d928c47c261371c1)) {
    var_9c603e258ac6a127.var_34925b152fed3e31[var_d928c47c261371c1] = var_9a2f2e089d25270a;
    var_9c603e258ac6a127.var_c0debeaf1f37c67b = var_9a2f2e089d25270a;
  }

  level.ztron.var_b6efb062e0563051[arenaname] = var_9c603e258ac6a127;
}

function function_d9895b0df04e27ae(arenaid) {
  var_2d6d2a4d49dc472f = level.ztron.var_b6efb062e0563051[level.ztron.arenas[arenaid].name];
  wait 4;
  var_cf30494c821a2d56 = [];

  foreach(key in getarraykeys(var_2d6d2a4d49dc472f.var_34925b152fed3e31)) {
    var_cf30494c821a2d56[var_cf30494c821a2d56.size] = key;
    namespace_9b1aa3bb57fcf203::debugmsg("handleBranchLogic (" + arenaid + ") Found Exit:" + key);
  }

  level function_4019c4a603cd949e(var_2d6d2a4d49dc472f.id, var_cf30494c821a2d56);
  level utility::waittill_any_timeout(isDefined(level.ztron.var_d0972e445894306d) ? level.ztron.var_d0972e445894306d : level.ztron.var_34443329fc6f108f > 0 ? 600 : 300, "ztron_exit_taken", "advance_to_next_arena");
  exit = level.ztron.var_9b6f9b0f3846ad94.var_12a66650a9b5233d;

  if(isDefined(exit)) {
    side = exit.side;
  }

  if(!isDefined(side)) {
    side = var_cf30494c821a2d56[randomint(var_cf30494c821a2d56.size)];
  }

  assert(isDefined(side));
  var_5fa1514cff07edbd = var_2d6d2a4d49dc472f.var_34925b152fed3e31[side];
  level.ztron.var_bdbf6cf2011e0b2d = function_973956bb5a6e60f7(var_5fa1514cff07edbd).id;
  level.ztron.var_d0972e445894306d = undefined;

  if(var_2d6d2a4d49dc472f.var_3f7b4ce7750a8e2a == var_5fa1514cff07edbd) {
    level.ztron.var_a58d52a0faa75a57[level.ztron.var_a58d52a0faa75a57.size] = 0;
  } else if(var_2d6d2a4d49dc472f.var_8ade3438d2e1b7e0 == var_5fa1514cff07edbd) {
    level.ztron.var_a58d52a0faa75a57[level.ztron.var_a58d52a0faa75a57.size] = 1;
  } else if(var_2d6d2a4d49dc472f.var_5dc9169129d6a5a1 == var_5fa1514cff07edbd) {
    level.ztron.var_a58d52a0faa75a57[level.ztron.var_a58d52a0faa75a57.size] = 2;
  } else {
    level.ztron.var_a58d52a0faa75a57[level.ztron.var_a58d52a0faa75a57.size] = 3;
  }

  thread namespace_a9612201fa22447e::function_464c14312837a513();
  level notify(#"ztron_teleporter_taken");
}

function function_c68c8726e15520d9(arenaid) {
  namespace_9b1aa3bb57fcf203::debugmsg("tryBranchingLevel for arena:" + arenaid);
  var_2d6d2a4d49dc472f = level.ztron.var_b6efb062e0563051[level.ztron.arenas[arenaid].name];

  if(isDefined(var_2d6d2a4d49dc472f)) {
    if(isDefined(var_2d6d2a4d49dc472f.var_14601632149d0d50)) {
      return var_2d6d2a4d49dc472f.var_14601632149d0d50;
    } else {
      return &function_d9895b0df04e27ae;
    }
  }

  namespace_9b1aa3bb57fcf203::debugmsg("No Branch Found");
}

function function_4959e0a6f8670b72() {}

function function_90d31e8c6c0eaf9() {
  level.ztron.var_c4ec2f93f5481420 = 0;
}

function function_3323bd8e1303176() {
  level.ztron.var_c4ec2f93f5481420 = 0;
  level.ztron.var_d0972e445894306d = 30;
  var_86bf4a60236433d8 = namespace_4f98d1d7dc3196d::function_de5c10056990b7da("scavenger");
  level.ztron.var_d0972e445894306d += var_86bf4a60236433d8 * 2;
  level.ztron.var_ce1978f284e95152 = 0;
  level.ztron.var_501b246c862a128e = 0;
  level.ztron.var_992f29dbad27ad98 = 0.2;
  level.ztron.var_92c01edd802f6a18 = 0;
  level.ztron.var_be8fbd1178946a9 = 0;
  level.ztron.var_bdb94bcd4b8c89bd = 1;
  level.ztron.var_3ee4688dfd3a7d7c = 0.5;
  level.ztron.var_c7659fc1aabef3f0 = 0.1;
  level.ztron.var_c5d5ecce60380726 = [];

  foreach(entry in level.ztron.var_e0307192a35a7cb7) {
    if(!isDefined(entry.var_4260c6a09331d4c6) || entry.var_4260c6a09331d4c6 == -1) {
      continue;
    }

    level.ztron.var_c5d5ecce60380726[level.ztron.var_c5d5ecce60380726.size] = entry.var_4260c6a09331d4c6;
  }

  level.ztron.var_88b879586dee302f = 0;
  level.ztron.var_acd7346203660b39 = namespace_bf36a39c10a995db::function_71e133b37011bee6("ztron_timepiece");
  level.ztron.var_9a38721bfdf46da = 5;
  level.ztron.var_cbceca19d7ef7c87 = 0;
  level.ztron.var_82d1944280581536 = 0;
  level.ztron.var_baa92581d736bcde = 0;

  if(level.ztron.var_3ec5e0368fd535e4) {
    namespace_4f98d1d7dc3196d::function_156f5e9e41ac12aa();
  }

  foreach(player in level.players) {
    player setclientomnvar("ui_ztron_blitz_meta_hint", 0);
  }
}

function function_6f85d489bfb46b06(currentarena) {
  id = (currentarena + 1) % level.ztron.arenas.size;

  if(isDefined(level.ztron.var_bdbf6cf2011e0b2d)) {
    id = level.ztron.var_bdbf6cf2011e0b2d;
  }

  return id;
}

function main() {
  self notify(#"hash_2e2bed94255635b9");
  self endon(#"hash_2e2bed94255635b9");
  level endon(#"ztron_game_is_over");
  function_f2e9dd5fcbd74bd(0, 1);

  if(level.ztron.arenas.size == 0) {
    return;
  }

  foreach(arena in level.ztron.arenas) {
    arena function_39573751c5fb7f43();
  }

  level.ztron.var_9b6f9b0f3846ad94 = undefined;
  level.ztron.currentarena = 0;
  level.ztron.var_a58d52a0faa75a57 = [];
  level.ztron.var_bdbf6cf2011e0b2d = undefined;
  namespace_a9612201fa22447e::function_464c14312837a513();
  level endon(#"ztron_game_is_over");
  level utility::flag_wait_all("ztron_system_start");
  utility::flag_wait_all("ztron_restore_finished");
  level.ztron.var_f9695c78a52e9ef8 = 1;

  if(level.ztron.var_821569a51a0437ae) {
    function_3323bd8e1303176();
  } else if(level.ztron.var_371903e5801e0e08) {
    function_4959e0a6f8670b72();
  } else if(level.ztron.var_95d8c7a469393957) {
    function_90d31e8c6c0eaf9();
  }

  if(level.ztron.var_173a38989c2cb25f) {
    namespace_a9612201fa22447e::function_37aad40e39a9fdfe("game_starting");
    arena = level.ztron.arenas[level.ztron.currentarena];
    arena.var_bbb74b6dde0dc6bd = 1;
  }

  while(level.ztron.var_f9695c78a52e9ef8) {
    if(level.ztron.var_ad327faac9d676e5) {
      level.ztron.roundnumber = level.ztron.var_3f4113a10dece01d;
      namespace_609fd939f61b7ae1::function_2da19957201c6090();

      if(level.ztron.roundnumber > 5) {
        namespace_609fd939f61b7ae1::function_a14deb691144654e();
      }

      level.ztron.currentarena = level.ztron.var_9550382645aa427e;
      setomnvar("ui_ztron_arena_number", level.ztron.var_9550382645aa427e);
      arena = level.ztron.arenas[level.ztron.var_9550382645aa427e];
      arena.var_bbb74b6dde0dc6bd = undefined;
      level.ztron.var_db337c72253293a4 = undefined;
      level notify(#"hash_4fa5e390364ace2d");
      level thread function_ccdf9ab2d1e56830(level.ztron.currentarena, level.ztron.var_89860c0b6bc5f6e3, 1);
      level.ztron.var_ad327faac9d676e5 = undefined;
      level.ztron.var_89860c0b6bc5f6e3 = undefined;
      level.ztron.var_9550382645aa427e = undefined;
      level.ztron.var_3f4113a10dece01d = undefined;
      thread namespace_a9612201fa22447e::function_464c14312837a513();
    } else {
      level thread function_ccdf9ab2d1e56830(level.ztron.currentarena);
    }

    result = level utility::waittill_any_return("advance_to_next_arena", "return_to_arena_logic");
    var_fcbbc067e2b4df9e = [[level.ztron.var_6f85d489bfb46b06]](level.ztron.currentarena);
    level.ztron.var_bdbf6cf2011e0b2d = undefined;

    if(var_fcbbc067e2b4df9e == 0) {
      if(level.ztron.var_371903e5801e0e08 && level.ztron.var_81b3951997d9b481) {
        thread namespace_609fd939f61b7ae1::endgame("tie", game["end_reason"]["round_limit_reached"]);
        wait 10;
      }

      level.ztron.var_34443329fc6f108f++;
      level notify(#"hash_a8a2c7299e389de5");
      level.ztron.var_a58d52a0faa75a57 = [];
    }

    if(level.ztron.var_371903e5801e0e08) {
      thread namespace_a9612201fa22447e::function_464c14312837a513();
    }

    setomnvar("ui_ztron_arena_number", var_fcbbc067e2b4df9e);

    if(level.ztron.var_821569a51a0437ae) {
      level.ztron.var_f845f668cc11904f = 1;
    }

    function_ec27c480ffdc3c4e(level.ztron.var_f845f668cc11904f, level.ztron.var_451384c8c5191473, var_fcbbc067e2b4df9e);
    level.ztron.var_f845f668cc11904f = undefined;
    level.ztron.var_451384c8c5191473 = undefined;
    level.ztron.currentarena = var_fcbbc067e2b4df9e;
  }
}

function function_eb3bad474c41ae42(type) {
  if(!isDefined(type)) {
    return self.var_874d3c7a88b07857;
  }

  var_20eee2a5921c6537 = [];

  foreach(var_4d080f710fb8349e in self.var_874d3c7a88b07857) {
    if(var_4d080f710fb8349e.script_noteworthy == type) {
      var_20eee2a5921c6537[var_20eee2a5921c6537.size] = var_4d080f710fb8349e;
    }
  }

  return var_20eee2a5921c6537;
}

function function_7c22457f6306a278() {
  foreach(var_4d080f710fb8349e in level.ztron.var_3a1ceb1de0671b54) {
    level thread namespace_8fc6e0acc4895634::function_ed33fea23f0d8109(var_4d080f710fb8349e, #"hash_8cebbcca8d2f6a77");
  }
}

function function_15d63b44db72a92() {
  foreach(var_4d080f710fb8349e in level.ztron.var_3711b7c53905302d) {
    level thread namespace_8fc6e0acc4895634::function_ed33fea23f0d8109(var_4d080f710fb8349e, #"hash_8cebbcca8d2f6a77");
  }
}

function function_d3beb9c94441e455() {
  self notify(#"hash_8d106c9d64fe13d1");
  self endon(#"hash_8d106c9d64fe13d1");
  level endon(#"arena_completed");
  level endon(#"ztron_game_is_over");
  level endon(#"arena_deactivated");
  newpoints = [];

  foreach(lootpoint in level.ztron.var_9b6f9b0f3846ad94.var_9df48f55f947471f) {
    if(!lootpoint.var_655286d1d36bb884) {
      newpoints[newpoints.size] = lootpoint;
    }
  }

  namespace_bf36a39c10a995db::function_6607be6e510e8f54(newpoints);

  foreach(lootpoint in newpoints) {
    lootpoint childthread function_b9ccdb5a4a60da08();
  }
}

function private function_b9ccdb5a4a60da08() {
  self notify(#"hash_8a4310847338c507");
  self endon(#"hash_8a4310847338c507");
  self waittill(#"hash_a4627eaa86b9b0df");

  if(isDefined(self.item)) {
    thread function_5cc5cae8d4e515cf();
  }
}

function private function_5cc5cae8d4e515cf() {
  self notify(#"hash_aa2dad120d2200a9");
  self endon(#"hash_aa2dad120d2200a9");
  self.item endon(#"death");
  self.item waittill(#"picked_up");
  self.var_655286d1d36bb884 = 1;
}

function function_90a4f2d50a50aa33() {
  var_5fab9e8651b8e54a = self.var_5fab9e8651b8e54a ?? level.ztron.var_2b1f629006f6468b;

  foreach(player in level.players) {
    player.ztron.var_7aabe0a5d03f6ef1 = var_5fab9e8651b8e54a[player.sessionuimemberindex % var_5fab9e8651b8e54a.size];
    player namespace_a9612201fa22447e::function_f7e6c4641e827bf8(0);
  }
}

function function_40a8071aef0c59b9() {
  if(level.ztron.var_223d652672c39c36) {
    level.ztron.var_223d652672c39c36 = 0;

    foreach(player in level.players) {
      player thread namespace_50e888b3bf11cfc3::function_d5969d200777318d(1);
    }
  } else {
    foreach(player in level.players) {
      if(player namespace_5dacfe5e65973b06::isplayerspectating()) {
        continue;
      }

      if(!isDefined(player.ztron.var_7aabe0a5d03f6ef1)) {
        if(isDefined(self.var_12a66650a9b5233d)) {
          var_66b9f4e6b259c552 = self.var_12a66650a9b5233d.var_44bab85a3b6c8793[player.sessionuimemberindex];

          if(!isDefined(var_66b9f4e6b259c552.angles)) {
            var_66b9f4e6b259c552.angles = (0, 0, 0);
          }

          player.ztron.var_7aabe0a5d03f6ef1 = var_66b9f4e6b259c552;
        } else {
          player.ztron.var_7aabe0a5d03f6ef1 = self.var_5fab9e8651b8e54a[player.sessionuimemberindex];
        }

        assert(isDefined(player.ztron.var_7aabe0a5d03f6ef1), "<dev string:x21c>" + self.name + "<dev string:x237>");
      }

      spawnpoint = (player.ztron.var_7aabe0a5d03f6ef1.origin[0], player.ztron.var_7aabe0a5d03f6ef1.origin[1], player.ztron.var_7aabe0a5d03f6ef1.origin[2]);
      assert(isDefined(spawnpoint), "<dev string:x252>" + player.name + "<dev string:x275>" + self.name);

      if(isDefined(player.ztron.vehicle)) {
        data = vehicle::get_data(player.ztron.vehicle vehicle::get_ref());

        if(data.canfly) {
          spawnpoint = (spawnpoint[0], spawnpoint[1], spawnpoint[2] + 85);
        }
      }

      player namespace_52aba2f352ef9408::teleport_player(spawnpoint, player.ztron.var_7aabe0a5d03f6ef1.angles);
    }

    level namespace_50e888b3bf11cfc3::function_517f03fc102b896d(1);
    wait 1;
    level namespace_50e888b3bf11cfc3::function_517f03fc102b896d(0);

    foreach(player in level.players) {
      player thread namespace_5dacfe5e65973b06::function_985a085be4ea0ba4();
    }
  }

  level namespace_52aba2f352ef9408::function_52cbd62de5b033c9();

  foreach(player in level.players) {
    var_6b6e3e10de663faa = player val::function_fa30759d39b632a9("show_hud", "ztron_loading");

    if(var_6b6e3e10de663faa == 0) {
      player val::set("ztron_loading", "show_hud", 1);
    }
  }
}

function function_94ed90441a0568ae() {
  foreach(player in level.players) {
    if(!player namespace_5dacfe5e65973b06::function_a120489ddd3aa5ce()) {
      continue;
    }

    if(player namespace_5dacfe5e65973b06::isplayerspectating()) {
      continue;
    }

    player namespace_50e888b3bf11cfc3::function_1873609edbd36982();
  }

  function_40a8071aef0c59b9();
}

function function_d23a1fb605db017d() {
  foreach(player in level.players) {
    player namespace_c67400d02dd6cfd9::function_b3f2e7a97bd8b613();
  }
}

function function_ccdf9ab2d1e56830(arenaid, rounds = 4, var_e20aa4544f3905b8 = 0) {
  self notify(#"hash_dad5a6167013fc64");
  self endon(#"hash_dad5a6167013fc64");
  level endon(#"ztron_game_is_over", #"arena_completed");
  namespace_9b1aa3bb57fcf203::debugmsg("runArenaLogic starting for: " + arenaid);
  arena = level.ztron.arenas[arenaid];

  if(!level.ztron.var_ad327faac9d676e5) {
    rounds = level.ztron.var_bdb94bcd4b8c89bd;
  }

  if(!arena.var_bbb74b6dde0dc6bd) {
    level thread namespace_52aba2f352ef9408::function_52e0fef35e5a26f1();
  }

  arena.var_bbb74b6dde0dc6bd = undefined;
  removeallfxmarks();

  if(level.ztron.var_821569a51a0437ae) {
    namespace_fc6a66b92e03bbb8::function_65f469a70e3d9a68(randomint(4));
  } else {
    namespace_fc6a66b92e03bbb8::function_65f469a70e3d9a68(4 - rounds);
  }

  if(!var_e20aa4544f3905b8) {
    namespace_609fd939f61b7ae1::function_2da19957201c6090(level.ztron.roundnumber + 1);
  }

  namespace_609fd939f61b7ae1::function_6cacd29a4f2b9588(1);
  namespace_652a29c8f9370278::function_be8fbd1178946a9(level.ztron.roundnumber);
  namespace_52aba2f352ef9408::function_9fc51a12002e4f4f();
  function_ef31efadee606b76(arenaid);

  if(var_e20aa4544f3905b8) {
    function_f2e9dd5fcbd74bd(rounds % 2 == 1);
  }

  function_d23a1fb605db017d();
  level.ztron.var_655747f80ba601d9 = rounds;

  if(!level.ztron.var_db337c72253293a4) {
    level.ztron.var_9b6f9b0f3846ad94 function_90a4f2d50a50aa33();
  }

  while(level.ztron.var_655747f80ba601d9 > 0) {
    foreach(player in level.players) {
      if(!player namespace_5dacfe5e65973b06::function_32883fa42c326520()) {
        player namespace_5dacfe5e65973b06::function_dac9f20d4461a130();
      }
    }

    namespace_9b1aa3bb57fcf203::debugmsg(" ##@@@@ NEW ROUND [" + level.ztron.roundnumber + "] @@@@##: " + level.ztron.var_9b6f9b0f3846ad94.name);
    level notify(#"round_about_to_start");
    waitframe();

    if(!level.ztron.var_db337c72253293a4) {
      level.ztron.var_9b6f9b0f3846ad94 thread function_94ed90441a0568ae();
    } else {
      level utility::flag_clear("ztron_screen_faded");
    }

    level.ztron.var_db337c72253293a4 = undefined;
    level thread namespace_8917829bec39bfe7::function_b0d378779942dd03(4 - level.ztron.var_655747f80ba601d9);

    while(level utility::flag("ztron_screen_faded")) {
      wait 0.25;
    }

    level.ztron.var_7364f0b1911ea3e2 += level.players.size;
    level.ztron.roundStartTime = gettime();
    level.ztron.var_dc6d34f4a8b9fad6 = 0;
    level.ztron.var_6a29f05e45e873d0 = 0;
    level.ztron.var_787898a6340dbcbc = 0;
    level.ztron.var_643bcde7c8fa63e3 = 0;
    level.ztron.var_c1a505007543d033 = 0;
    level.ztron.var_388c9898b0f3ccad = 0;
    level.ztron.var_32de363d4305c0c = 0;
    level.ztron.var_316dc0679575bf4d = 0;
    level.ztron.var_91517987ca332e2a = 0;
    level.ztron.var_9b6f9b0f3846ad94 function_88c5627b236319bf();
    level.ztron.var_9b6f9b0f3846ad94 function_221d68c3fc140fa3();
    level.ztron.var_9b6f9b0f3846ad94 function_7c22457f6306a278();
    level.ztron.itemdef.var_a6fb8def3d6b72e9 = 1;
    function_bdf5aff7155ba61c(level.ztron.roundnumber);
    function_ece71b37bd114ed();
    level notify(#"hash_5849d7983ad90165");
    namespace_5dacfe5e65973b06::function_28d3a926aa4df460();
    wait 3;
    var_daa3a9e1e2cdf839 = namespace_e1711960173e16b5::function_d6dad472bec7f9cd(level.ztron.var_9b6f9b0f3846ad94.name, 4 - level.ztron.var_655747f80ba601d9 + 1);

    if(var_daa3a9e1e2cdf839) {
      level waittill(#"challenge_ready", challengename);
      level.ztron.var_ad78e65ee5b822cd = challengename;
      function_f67be8b4fbb24ab9(challengename);
    } else {
      level.ztron.var_ad78e65ee5b822cd = undefined;
    }

    level callback::remove("on_zombie_ai_killed", &on_ai_killed);
    level callback::add("on_zombie_ai_killed", &on_ai_killed);
    level.ztron.var_5d66e2173c3de46f = 0;

    if(level.ztron.var_821569a51a0437ae) {
      level thread function_eaf0cd9998d84176();
    } else if(level.ztron.var_477ba2c6e6ba2820) {
      level thread function_a66946f774c9cea4();
    } else {
      level thread function_8948506f3660f658();
    }

    namespace_af7c1b586821776b::function_61a8de4c804ac998();

    level notify(#"round_begin");

    foreach(player in level.players) {
      player thread namespace_5dacfe5e65973b06::function_af4808ad87d6d3a();
      player notify(#"round_begin");
    }

    level thread function_9b2d66cd16a8a256();

    if(level.ztron.var_821569a51a0437ae && arenaid > 0) {
      level.ztron.var_82d1944280581536 += level.players.size;
      level.ztron.var_baa92581d736bcde++;
      level utility::flag_set("ztron_round_paused");
      namespace_423c46dff63ec005::function_c0ca6b6e15e9ae7f(arenaid);
      level utility::flag_clear("ztron_round_paused");
      level thread namespace_423c46dff63ec005::function_8a34ddd0e9e79242();
    }

    level.ztron.dev.var_2801faffccaf8955[level.ztron.roundnumber] = 0;

    while(level utility::flag("ztron_round_spawning")) {
      level.ztron.dev.var_2801faffccaf8955[level.ztron.roundnumber]++;
      wait 1;
    }

    if(level.ztron.var_655747f80ba601d9 > 1) {
      function_f6b211688053bd4f(level.ztron.currentarena, namespace_fc6a66b92e03bbb8::function_8bfe19c4541053f2());
      var_59e36a5ae1929a41 = namespace_296243f309bcb5e7::function_7e1e5feb0aa2cd09();

      if(isDefined(var_59e36a5ae1929a41)) {
        function_824e42a5208b9a13(var_59e36a5ae1929a41);
      }
    } else if(!level.ztron.var_371903e5801e0e08) {
      var_fcbbc067e2b4df9e = [[level.ztron.var_6f85d489bfb46b06]](level.ztron.currentarena);
      function_f6b211688053bd4f(var_fcbbc067e2b4df9e);
    } else {
      var_89aab78bbf2af943 = level.ztron.arenas[level.ztron.currentarena];
      var_5cdfb89fe4190da = level.ztron.var_b6efb062e0563051[var_89aab78bbf2af943.name];
      var_6dd2dba3d1c32f94 = function_973956bb5a6e60f7(var_5cdfb89fe4190da.var_3f7b4ce7750a8e2a);
      var_6dd2dea3d1c3362d = function_973956bb5a6e60f7(var_5cdfb89fe4190da.var_8ade3438d2e1b7e0);

      if(isDefined(var_6dd2dba3d1c32f94) && isDefined(var_6dd2dea3d1c3362d)) {
        function_7d4a2bf05d98a038(var_6dd2dba3d1c32f94.id, var_6dd2dea3d1c3362d.id);
      }
    }

    level notify(#"hash_d851696ca0764201");

    if(!level.ztron.var_821569a51a0437ae) {
      level.ztron.var_9b6f9b0f3846ad94 function_cd7b5b2d9403d4fe();
    }

    level.ztron.var_a7fdc1fffee375f1 = 15;

    while(utility::flag("ztron_round_paused") || level.hostmigrationtimer) {
      waitframe();
    }

    utility::flag_set("ztron_round_over");
    level.ztron.var_dcf3b8485a3d5606 = gettime();

    if(!level.ztron.var_821569a51a0437ae) {
      namespace_52aba2f352ef9408::function_494e6b73ea596cc7(-1);
    }

    level notify(#"round_over");
    level callback::remove("on_zombie_ai_killed", &on_ai_killed);

    foreach(player in level.players) {
      if(isbot(player)) {
        continue;
      }

      player notify(#"round_over");

      if(!isalive(player) || player.ztron.respawning) {
        player namespace_5dacfe5e65973b06::function_5c03f61d421cb3ef();
      }

      if(isDefined(level.ztron.var_4064026979f81a0c)) {
        self thread[[level.ztron.var_4064026979f81a0c]](player);
        continue;
      }

      function_cbcc1fc81c57144(player);
    }

    waitframe();
    namespace_9b1aa3bb57fcf203::debugmsg(" ##@@@@ ROUND OVER[" + level.ztron.roundnumber + "] @@@@##: " + level.ztron.var_9b6f9b0f3846ad94.name);
    setomnvar("ui_ztron_remaining_enemy_count", 0);
    function_214a788a2800bb8f();
    function_214a788a2800bb8f();

    if(level.var_5b8ce09c8975ae5f.size > 2) {
      function_214a788a2800bb8f();
      function_214a788a2800bb8f();
    }

    if(level.ztron.var_655747f80ba601d9 > 1) {
      level function_4019c4a603cd949e(arenaid);

      if(isDefined(level.ztron.var_3678ff7453f3c5cf)) {
        level waittill(level.ztron.var_3678ff7453f3c5cf);
      }

      function_a869811b814279a6(namespace_609fd939f61b7ae1::function_d0ec00d4cc5debc7(), level.ztron.var_655747f80ba601d9 - 1);

      if(randomint(100) < 30) {
        level thread function_11172d3a2777785d(arenaid);
      }

      if(!level.ztron.var_821569a51a0437ae) {
        namespace_a9612201fa22447e::function_2a3f45a4f0ab93b6(level.ztron.var_34443329fc6f108f > 0 ? 300 : 120);
      }

      result = level utility::function_61754ffd8e0a4959(level.ztron.var_34443329fc6f108f > 0 ? 300 : 120, "ztron_exit_taken");

      if(result["message"] == "timeout") {
        exit = level.ztron.var_9b6f9b0f3846ad94.var_dfd675191ca19e5f[randomint(level.ztron.var_9b6f9b0f3846ad94.var_dfd675191ca19e5f.size)];
        exit notify(#"trigger", level.players[0]);
      }

      if(!level.ztron.var_821569a51a0437ae) {
        namespace_a9612201fa22447e::function_f6f4dd304ac8569b();
      }

      namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_travel_doors_chosen");
      level.ztron.var_9b6f9b0f3846ad94.var_dfd675191ca19e5f = [];
      namespace_52aba2f352ef9408::function_9ecee6f38c56d30f(1);
      var_8d0abbabaa2e1bba = namespace_fc6a66b92e03bbb8::function_26d10b2eea51d79b();
      removeallfxmarks();
      level notify(#"hash_b1af07bb0f13ae04");
      waitframe();
      namespace_5dacfe5e65973b06::function_f0bf0ac112ebf51();
      namespace_fc6a66b92e03bbb8::function_50eedb5998facaab();

      if(namespace_296243f309bcb5e7::function_f0074a88198bb785(result[0].openedby, var_8d0abbabaa2e1bba)) {
        level waittill(#"hash_7dd47c99b7707b1c");
        namespace_c6844df2197438db::function_ac1e49175da7897d("arenaEvent", "arenaActivated", level.ztron.var_9b6f9b0f3846ad94.name);
        namespace_fc6a66b92e03bbb8::function_7a2117987200404f(var_8d0abbabaa2e1bba);
      }

      function_6303eb6c2cd32650();
      function_f2e9dd5fcbd74bd(!level.ztron.var_8b805d05c346798f);
      namespace_52aba2f352ef9408::function_d54d1c1fe00833d6();
      level thread namespace_bf36a39c10a995db::function_25f69b2b896fd56();
    }

    level.ztron.var_655747f80ba601d9--;
    level.ztron.var_e676e7b8c3d951c1 = [];

    if(level.ztron.var_655747f80ba601d9 > 0) {
      namespace_609fd939f61b7ae1::function_2da19957201c6090(level.ztron.roundnumber + 1);
      namespace_652a29c8f9370278::function_be8fbd1178946a9(level.ztron.roundnumber);
    }
  }

  if(isDefined(level.ztron.var_9b6f9b0f3846ad94.var_8c50a50b0635cb23)) {
    thread[[level.ztron.var_9b6f9b0f3846ad94.var_8c50a50b0635cb23]]();
    level waittill(#"hash_525cad6890266ebd");

    if(isDefined(level.ztron.var_9b6f9b0f3846ad94.var_99a3ec7b171ae8b1)) {
      [[level.ztron.var_9b6f9b0f3846ad94.var_99a3ec7b171ae8b1]](arenaid);
    }
  }

  namespace_9b1aa3bb57fcf203::debugmsg(" ##@@@@ ARENA OVER @@@@##: " + level.ztron.var_9b6f9b0f3846ad94.name);
  level notify(#"hash_41f1b3a08b32dbdf");
  level function_f6b0233f60da3e6e();
  var_800b96467397a00f = 1;
  var_38244ce5a43b9f39 = [[level.ztron.var_c68c8726e15520d9]](arenaid);

  if(isDefined(var_38244ce5a43b9f39)) {
    level thread[[var_38244ce5a43b9f39]](arenaid);
    var_800b96467397a00f = 0;
  } else {
    level thread function_c8a59cea321563aa(arenaid);
  }

  level thread function_9dab0d1667a2eadc(arenaid, var_800b96467397a00f);
  waitframe();

  if(!level.ztron.var_313fbf434fa126e9 && !level.ztron.var_95d8c7a469393957) {
    function_5c7f53e41e21ea79(namespace_609fd939f61b7ae1::function_d0ec00d4cc5debc7());
  }

  if(isDefined(level.ztron.var_3678ff7453f3c5cf)) {
    level waittill(level.ztron.var_3678ff7453f3c5cf);
  }

  if(!level.ztron.var_313fbf434fa126e9 && level.ztron.var_95d8c7a469393957) {
    function_5c7f53e41e21ea79(namespace_609fd939f61b7ae1::function_d0ec00d4cc5debc7());
  }

  assert(!isDefined(level.ztron.slayer.var_41aef428e6e941da), "<dev string:x280>");

  if(!level.ztron.var_821569a51a0437ae) {
    namespace_a9612201fa22447e::function_2a3f45a4f0ab93b6(isDefined(level.ztron.var_d0972e445894306d) ? level.ztron.var_d0972e445894306d : level.ztron.var_34443329fc6f108f > 0 ? 600 : 300);
  } else {
    level utility::waittill_any_timeout(10, "teleporter_spawned");
  }

  if(level.ztron.var_821569a51a0437ae) {
    var_940c64155168320e = gettime() + int((isDefined(level.ztron.var_d0972e445894306d) ? level.ztron.var_d0972e445894306d : level.ztron.var_34443329fc6f108f > 0 ? 600 : 300) * 1000);

    for(msg = undefined; msg != "ztron_teleporter_taken"; msg = level utility::waittill_any_timeout(var_b344c2ebee1e57bb, "ztron_teleporter_taken")) {
      if(level utility::flag("ztron_all_players_dead")) {
        msg = "ztron_all_players_dead";
        break;
      }

      var_4bcf1114af79679b = (var_940c64155168320e - gettime()) / 1000;

      if(var_4bcf1114af79679b <= 0) {
        msg = "timeout";
        break;
      }

      var_b344c2ebee1e57bb = var_4bcf1114af79679b < 0.25 ? var_4bcf1114af79679b : 0.25;
    }
  } else {
    msg = level utility::waittill_any_timeout(isDefined(level.ztron.var_d0972e445894306d) ? level.ztron.var_d0972e445894306d : level.ztron.var_34443329fc6f108f > 0 ? 600 : 300, "ztron_teleporter_taken");
  }

  if(level.ztron.var_821569a51a0437ae) {
    setomnvar("ui_ztron_blitz_escape_dur_s", 0);
    namespace_a9612201fa22447e::function_ed63f265289260bb();

    foreach(player in level.players) {
      player namespace_a9612201fa22447e::function_1efa96816bcbb6ae();
    }

    if(msg == "ztron_all_players_dead") {
      return;
    }

    namespace_52aba2f352ef9408::function_9ecee6f38c56d30f(1);
  }

  if(msg == "timeout") {
    level notify(#"ztron_teleporter_taken");
  }

  if(!level.ztron.var_821569a51a0437ae) {
    namespace_a9612201fa22447e::function_f6f4dd304ac8569b();
  }

  if(isDefined(level.ztron.var_9b6f9b0f3846ad94.var_7b32fe236a1111ab)) {
    level thread[[level.ztron.var_9b6f9b0f3846ad94.var_7b32fe236a1111ab]]();
  }

  level notify(#"hash_732e8e1a8db3914a");

  if(isDefined(level.ztron.var_9b6f9b0f3846ad94.var_7b32fe236a1111ab)) {
    level waittill(#"hash_18198cb75d8aea2e");
  }

  namespace_52aba2f352ef9408::function_9fc51a12002e4f4f(1);
  namespace_52aba2f352ef9408::function_d54d1c1fe00833d6();
  timesec = int(utility::function_6f5d2e1f1ff70482(gettime() - level.ztron.roundStartTime));
  level.ztron.var_60f161825b2f68c1 += timesec;
  level notify(#"advance_to_next_arena");
  level.ztron.var_9b6f9b0f3846ad94 thread function_39573751c5fb7f43();
}

function function_6fc50167bb958c08(var_73a67fc30b0d2b8d = 0) {
  if(var_73a67fc30b0d2b8d && !level utility::flag("ztron_round_spawning")) {
    level notify(#"arena_completed");
  }

  level utility::flag_clear("ztron_round_spawning");
  utility::flag_clear("ztron_challenge_round_spawning");
  var_ef6b83c0cbbf3e13 = level.ztron.var_9b6f9b0f3846ad94;

  if(var_ef6b83c0cbbf3e13) {
    if(var_ef6b83c0cbbf3e13.intro.var_fd45c6efcce41ed9 && !var_ef6b83c0cbbf3e13.intro.var_5992604331644eed) {
      return;
    }

    var_874d3c7a88b07857 = var_ef6b83c0cbbf3e13 function_eb3bad474c41ae42("enemy_spawner");

    foreach(var_4d080f710fb8349e in var_874d3c7a88b07857) {
      var_4d080f710fb8349e notify(#"destroy_hazard");
    }

    wait 0.1;
    namespace_52aba2f352ef9408::function_9fc51a12002e4f4f();
  }
}

function function_9b2d66cd16a8a256() {
  self notify(#"hash_b42ac6ab75284294");
  self endon(#"hash_b42ac6ab75284294");

  if(!getdvarint(@ "hash_b78b7af98765db36", 1) || level.ztron.roundnumber == 1) {
    return;
  }

  if(isDefined(level.ztron.var_cd3b78b45db638d8)) {
    var_94406a770c97afe5 = namespace_652a29c8f9370278::function_72a544a5053399fb(level.ztron.var_cd3b78b45db638d8.name);

    if(isDefined(var_94406a770c97afe5)) {
      namespace_a9612201fa22447e::function_50d443b158550ecd(var_94406a770c97afe5);
      level.ztron.var_cd3b78b45db638d8.var_362fd50503443720 = 1;
    }
  }

  if(level.ztron.var_371903e5801e0e08 && !isDefined(level.ztron.var_cd3b78b45db638d8)) {
    foreach(var_d91670033bbce75 in level.ztron.var_6fdc39ee25e5365e) {
      if(var_d91670033bbce75.var_362fd50503443720 == 0) {
        var_94406a770c97afe5 = namespace_652a29c8f9370278::function_72a544a5053399fb(var_d91670033bbce75.name);

        if(isDefined(var_94406a770c97afe5)) {
          namespace_a9612201fa22447e::function_50d443b158550ecd(var_94406a770c97afe5);
          var_d91670033bbce75.var_362fd50503443720 = 1;
        }
      }
    }
  }

  if(level.ztron.var_477ba2c6e6ba2820) {
    if(!level.ztron.var_ea55d63fdfb9014d) {
      namespace_a9612201fa22447e::function_50d443b158550ecd("zombie_difficulty_ai_count_increase");
    }
  } else if(!level.ztron.var_3767fef3d7e028ef) {
    namespace_a9612201fa22447e::function_50d443b158550ecd("zombie_difficulty_round_time_increase");
  }

  if(function_7cb125cd85afe887()) {
    namespace_a9612201fa22447e::function_50d443b158550ecd("zombie_difficulty_ai_speed_increase");

    if(level.ztron.var_f1569c16a29ffcbf < level.ztron.var_6802a5d0daf63432) {
      namespace_a9612201fa22447e::function_50d443b158550ecd("ztron_difficulty_enemy_health_increase");
    }
  }

  level thread namespace_a9612201fa22447e::function_5c32841a472fb828();
}

function function_cbcc1fc81c57144(player) {
  var_55a4db203c084216 = namespace_bb872699c4855b6e::function_8b4ad31227c8bfdf(player);

  namespace_9b1aa3bb57fcf203::debugmsg("<dev string:x2b5>", 1);

  if(!isDefined(player.ztron.var_2a330d09d47a2e6c)) {
    player.ztron.var_2a330d09d47a2e6c = [];
  }

  player.ztron.var_2a330d09d47a2e6c[level.ztron.roundnumber] = var_55a4db203c084216;

  if(!isDefined(level.ztron.var_583f8d32fca61676)) {
    level.ztron.var_583f8d32fca61676 = [];
  }

  if(!isDefined(level.ztron.var_583f8d32fca61676[player.name])) {
    level.ztron.var_583f8d32fca61676[player.name] = 0;
  }

  level.ztron.var_583f8d32fca61676[player.name] += var_55a4db203c084216;
  namespace_9b1aa3bb57fcf203::debugmsg("<dev string:x2e8>" + level.ztron.var_583f8d32fca61676[player.name] + "<dev string:x2fa>", 1);
  var_a9debbd8293d0e85 = int((gettime() - level.ztron.var_d9731bde61f065ba) / 1000);
  namespace_9b1aa3bb57fcf203::debugmsg("<dev string:x2fc>" + var_a9debbd8293d0e85, 1);
  var_fbcd3345772114cc = level.ztron.var_583f8d32fca61676[player.name] / var_a9debbd8293d0e85;
  var_fbcd3345772114cc = int(var_fbcd3345772114cc * 10) / 10;
  namespace_9b1aa3bb57fcf203::debugmsg("<dev string:x31a>" + var_fbcd3345772114cc, 1);
  namespace_9b1aa3bb57fcf203::debugmsg("<dev string:x32b>" + int(var_fbcd3345772114cc * 60) + "<dev string:x33d>", 1);
  namespace_9b1aa3bb57fcf203::debugmsg("<dev string:x353>" + int(var_fbcd3345772114cc * 60 * 60) + "<dev string:x368>", 1);
}

function private function_cd7b5b2d9403d4fe() {
  zombies = level.ztron.zombies;

  foreach(zombie in zombies) {
    if(!isalive(zombie)) {
      continue;
    }

    if(zombie.ztron.boss) {
      continue;
    }

    if(!zombie.marked_for_death) {
      mintime = 30;
      maxtime = 50;
      zombie thread namespace_52aba2f352ef9408::function_ea0a0be5c5468c48(randomfloatrange(mintime, maxtime), undefined, "MOD_UNKNOWN", 0);
    }
  }

  level.ztron.var_cd7b5b2d9403d4fe = 1;

  while(!function_eb0732f92004a95c()) {
    waitframe();
  }

  level.ztron.var_cd7b5b2d9403d4fe = undefined;
}

function private function_eb0732f92004a95c() {
  var_cc9d77325fc05289 = namespace_52aba2f352ef9408::function_cdd411b0cc1f9d80(1).size == 0;

  if(var_cc9d77325fc05289) {
    if(isDefined(self.var_2d9687bd0601271a)) {
      return self[[self.var_2d9687bd0601271a]]();
    }

    return 1;
  }

  return 0;
}

function function_ec27c480ffdc3c4e(var_f845f668cc11904f = 0, fadeout = 1, var_fcbbc067e2b4df9e = [[level.ztron.var_6f85d489bfb46b06]](level.ztron.currentarena)) {
  if(level.ztron.var_fde426ce0f07d8fb != var_fcbbc067e2b4df9e) {
    function_db224292347b1b3d();
    function_f6b211688053bd4f(var_fcbbc067e2b4df9e);
  }

  setomnvar("ui_ztron_arena_number", var_fcbbc067e2b4df9e);

  if(level.ztron.var_371903e5801e0e08) {
    thread namespace_a9612201fa22447e::function_464c14312837a513();
  }

  if(var_f845f668cc11904f) {
    if(fadeout) {
      namespace_52aba2f352ef9408::function_9ecee6f38c56d30f(1);
    }

    return;
  }

  namespace_a9612201fa22447e::function_1f8c50793b1b92a7();

  foreach(player in level.players) {
    player namespace_52aba2f352ef9408::fade_in(1, 0, 0);
  }

  wait 3;
  namespace_5dacfe5e65973b06::function_f0bf0ac112ebf51();

  if(fadeout) {
    namespace_52aba2f352ef9408::function_9ecee6f38c56d30f(1);
  }

  namespace_a9612201fa22447e::function_b459bf478e9a18c0();
}

function function_f2e9dd5fcbd74bd(flip = 0, reset = 0) {
  if(reset) {
    level.ztron.var_8b805d05c346798f = 0;
  } else {
    level.ztron.var_8b805d05c346798f = flip;
  }

  foreach(player in level.players) {
    if(!player namespace_5dacfe5e65973b06::function_a120489ddd3aa5ce()) {
      continue;
    }

    if(player namespace_5dacfe5e65973b06::isplayerspectating()) {
      continue;
    }

    player namespace_50e888b3bf11cfc3::function_9d8dc9576769d96b(level.ztron.var_8b805d05c346798f);
  }

  level notify(#"hash_e2f2f6d0f657e3a3", {
    #var_ea8d603c5cf4fefb: level.ztron.var_8b805d05c346798f
  });
}

function function_ef31efadee606b76(arenaid) {
  level notify(#"arena_switching");
  waitframe();

  if(arenaid >= level.ztron.arenas.size) {
    arenaid = 0;
  }

  level.ztron.var_9b6f9b0f3846ad94 = level.ztron.arenas[arenaid];
  level.ztron.var_9b6f9b0f3846ad94 function_db746578f548d102();
  level.ztron.var_9b6f9b0f3846ad94.var_cb7a6d06c39a2f17 = 1;
  level.ztron.var_3678ff7453f3c5cf = undefined;
  function_f2e9dd5fcbd74bd(0, 1);
  level notify(#"arena_initialized");
  namespace_9b1aa3bb57fcf203::debugmsg("###### NEW ARENA[" + level.ztron.roundnumber + "] #####: " + level.ztron.var_9b6f9b0f3846ad94.name);
  waitframe();
}

function function_9139285068de6e5d() {
  self notify(#"hash_cf3b7621e9da2310");
  self endon(#"hash_cf3b7621e9da2310");
  level endon(#"arena_deactivated", #"arena_completed");

  if(!isDefined(self.var_cb14c23876606582) || self.var_cb14c23876606582.size == 0) {
    return;
  }

  var_66afd2fd6912f1f9 = getdvarint(@ "hash_24ea3422c25b2c1d", 1);

  var_66afd2fd6912f1f9 = level.framedurationseconds;

  while(true) {
    wait var_66afd2fd6912f1f9;

    if(getdvarint(@ "hash_c2b0bd1527a4da6c", 0) == 1) {
      continue;
    }

    if(namespace_609fd939f61b7ae1::function_4da200e9b8d58a3c() == 4) {
      continue;
    }

    if(level utility::flag("ztron_screen_faded")) {
      continue;
    }

    if(level.ztron.var_9b6f9b0f3846ad94.var_dfd675191ca19e5f.size) {
      continue;
    }

    foreach(player in level.players) {
      if(!player.ztron.initialized || player.sessionstate != "playing") {
        continue;
      }

      if(player isnoclip()) {
        continue;
      }

      if(player isufo()) {
        continue;
      }

      var_fa19860cfaa56257 = 0;

      foreach(var_aeee436e98151605 in self.var_cb14c23876606582) {
        if(player istouching(var_aeee436e98151605)) {
          var_fa19860cfaa56257 = 1;
          break;
        }
      }

      if(isDefined(level.ztron.var_8a9067aa4cd65369)) {
        continue;
      }

      if(var_fa19860cfaa56257) {
        player.var_b47462e38b032a5 = player.origin;
        continue;
      }

      namespace_9b1aa3bb57fcf203::debugmsg("<dev string:x37c>" + player.ztron.color + "<dev string:x387>" + self.name + "<dev string:x3a5>" + player.origin);
      durations = 300;
      level thread namespace_9b1aa3bb57fcf203::drawsphere(player.origin, 32, durations, (1, 0, 0), player.name + "<dev string:x3b6>" + player.origin);

      if(player.var_b47462e38b032a5) {
        level thread namespace_9b1aa3bb57fcf203::drawsphere(player.var_b47462e38b032a5, 32, durations, (0, 1, 0), player.name + "<dev string:x3c2>" + player.var_b47462e38b032a5);
        level thread namespace_9b1aa3bb57fcf203::drawline(player.var_b47462e38b032a5, player.origin, durations, (1, 0, 0));
      }

      var_ada8f88c330122d3 = function_8c2aa5e7037af31c(player.origin);
      level thread namespace_52aba2f352ef9408::function_ec9db5424b0ef011(player, var_ada8f88c330122d3, 0, 0);
    }
  }
}

function function_37c3ad87b4c84a3f(name, var_5f3338be9e3baac8 = getdvarint(@ "hash_a9401d52263a0d85", 46), playerscale = getdvarint(@ "hash_a9ab1ef553c74654", 7)) {
  arena = function_973956bb5a6e60f7(name);
  assert(isDefined(arena), "<dev string:x3d4>");
  arena.var_84e9c31fbaa384af = var_5f3338be9e3baac8;
  arena.var_ae48c1fd2b6e2299 = playerscale;
}

function function_db746578f548d102() {
  namespace_fc6a66b92e03bbb8::function_118f675e6049a8e0();

  foreach(var_c132c17bb1fbf5f0 in self.var_913d403c0a0102ea) {
    var_c132c17bb1fbf5f0 thread function_78148da55f00880e();
  }

  thread function_9139285068de6e5d();
  thread namespace_76c71286a169eb9e::function_4c5b1b7fd5fb2b4e();
  function_15d63b44db72a92();

  if(isDefined(self.var_bcd83d88dfd0997c)) {
    self thread[[self.var_bcd83d88dfd0997c]]();
  }

  level thread namespace_c67400d02dd6cfd9::function_e35fe57c35e0fad4();

  if(isDefined(self.var_bd9df22b9216b2af)) {
    setDvar(@ "hash_535b4826432520f3", self.var_bd9df22b9216b2af getentitynumber());
  } else {
    setDvar(@ "hash_535b4826432520f3", -1);
  }

  level.ztron.var_ab714871c4679ba8 = undefined;
  namespace_c6844df2197438db::function_ac1e49175da7897d("arenaEvent", "arenaActivated", self.name);
}

function function_39573751c5fb7f43() {
  profilestart();
  namespace_fc6a66b92e03bbb8::function_118f675e6049a8e0();
  level notify(#"arena_completed");

  foreach(var_c132c17bb1fbf5f0 in self.var_913d403c0a0102ea) {
    if(isDefined(var_c132c17bb1fbf5f0)) {
      var_c132c17bb1fbf5f0 notify(#"deactivate");
    }
  }

  foreach(lootpoint in self.var_9df48f55f947471f) {
    lootpoint.var_655286d1d36bb884 = undefined;
  }

  if(isDefined(self.var_f1f4eb41cbb7930b)) {
    self thread[[self.var_f1f4eb41cbb7930b]]();
  }

  level notify(#"arena_deactivated");
  level.ztron.var_9b6f9b0f3846ad94 = undefined;
  namespace_c6844df2197438db::function_ac1e49175da7897d("arenaEvent", "arenaDeactivated", self.name);
  level.ztron.var_d0972e445894306d = undefined;

  if(level.ztron.var_821569a51a0437ae) {
    level.ztron.var_d0972e445894306d = 30;
  }

  profilestop();
}

function function_78148da55f00880e() {
  self endon(#"deactivate");
  self triggerenable();
  thread function_4d2fb95fba5b301a();
  type = self.script_noteworthy ?? "setCameraDown";
  var_dea69c2e98a0372f = 95;
  var_6d8ea0ef2db9562f = 0;

  if(isDefined(self.script_label)) {
    toks = strtok(self.script_label, ";");
    assert(toks.size >= 1);
    var_6d8ea0ef2db9562f = int(toks[0]);

    if(toks.size >= 2) {
      var_dea69c2e98a0372f = int(toks[1]);
    }
  }

  var_e4c06d259cbd0b12 = 0;
  var_f6d13a7fc30fa0b = 0;

  if(isDefined(self.script_parameters)) {
    toks = strtok(self.script_parameters, ";");
    assert(toks.size >= 2);
    var_e4c06d259cbd0b12 = int(toks[0]);
    var_f6d13a7fc30fa0b = int(toks[1]);
  }

  self.angles = angleclamp180(self.angles);

  while(true) {
    self waittill(#"trigger", ent);

    if(ent vehicle::is_vehicle()) {
      ent = ent.owner;
    }

    if(!isPlayer(ent) || isDefined(ent.var_7f3479cb261e87ed)) {
      continue;
    }

    player = ent;

    if(!self function_b0b72d20769d0233()) {
      continue;
    }

    var_c1e45e865969094e = player function_9c6b868cb9f8a373() ? 2 : 1;

    if((var_6d8ea0ef2db9562f &var_c1e45e865969094e) == 0) {
      continue;
    }

    player function_bcc570093484c238(self, type);
    player thread function_2baf6ed5882b2037(type, self, var_dea69c2e98a0372f, var_6d8ea0ef2db9562f, var_e4c06d259cbd0b12, var_f6d13a7fc30fa0b);
  }
}

function function_2baf6ed5882b2037(type, trigger, var_dea69c2e98a0372f, var_6d8ea0ef2db9562f, var_e4c06d259cbd0b12 = 0, var_f6d13a7fc30fa0b = 0) {
  self notify(#"hash_86234132c2e22304");
  self endon(#"hash_86234132c2e22304");
  self endon(#"disconnect", #"hash_cdf25110ae7b21d7");
  var_e4c06d259cbd0b12 = int(var_e4c06d259cbd0b12);
  var_3a505bbeeb8d437c = int(var_f6d13a7fc30fa0b);
  maxamount = 63;
  maxamount = int(maxamount * (var_dea69c2e98a0372f - 75) / 20);
  var_2a415e061eb7b757 = trigger getboundshalfsize();
  var_ac67598bcb55dcf = var_2a415e061eb7b757[var_e4c06d259cbd0b12] * 2;
  var_2e6320ec7be642c9 = self getboundshalfsize();
  var_c208040473920e3e = var_2e6320ec7be642c9[var_e4c06d259cbd0b12];

  while(true) {
    if(!isDefined(trigger) || !self istouching(trigger) || !trigger function_b0b72d20769d0233()) {
      break;
    }

    var_c1e45e865969094e = self function_9c6b868cb9f8a373() ? 2 : 1;

    if((var_6d8ea0ef2db9562f &var_c1e45e865969094e) == 0) {
      break;
    }

    localpoint = self.origin - trigger.origin;
    var_2b805d094a58f697 = rotatevector(localpoint, trigger.angles * -1);
    var_e0adf6856bb33850 = var_2b805d094a58f697 + trigger.origin;
    dist2 = abs(trigger.origin[var_f6d13a7fc30fa0b] - var_e0adf6856bb33850[var_f6d13a7fc30fa0b]) - var_c208040473920e3e;
    var_721ab155b603ff6c = 1 - dist2 / var_ac67598bcb55dcf;
    var_7ebe905a91dc9926 = int(mapfloat(0, 1, 0, maxamount, var_721ab155b603ff6c));
    function_311163cc3ff9a24f(type, var_7ebe905a91dc9926);
    waitframe();
  }

  function_793958a7b608eb74();
}

function function_bcc570093484c238(trigger, type) {
  self.var_7f3479cb261e87ed = trigger;
  self.var_e3300edb0f032a65 = type;
}

function function_793958a7b608eb74(forceend = 0) {
  if(!self.var_7f3479cb261e87ed || !self.var_e3300edb0f032a65) {
    return;
  }

  function_311163cc3ff9a24f(self.var_e3300edb0f032a65, 0);
  self.var_7f3479cb261e87ed = undefined;
  self.var_e3300edb0f032a65 = undefined;

  if(forceend) {
    self notify(#"hash_cdf25110ae7b21d7");
  }
}

function private function_311163cc3ff9a24f(type, value) {
  switch (type) {
    case #"hash_b62a4e736ac230f0":
      namespace_50e888b3bf11cfc3::setCameraDown(value);
      break;
    default:
      assert(0, "<dev string:x3f0>" + type + "<dev string:x405>");
      break;
  }
}

function function_4d2fb95fba5b301a() {
  self waittill(#"deactivate");
  self triggerdisable();
}

function function_c4ac9d2a474845ee() {
  spot = level.ztron.var_9b6f9b0f3846ad94.var_e509f4c9504d1f09[randomint(level.ztron.var_9b6f9b0f3846ad94.var_e509f4c9504d1f09.size)];

  if(spot == level.ztron.var_ab714871c4679ba8) {
    newarray = arrayremove(level.ztron.var_9b6f9b0f3846ad94.var_e509f4c9504d1f09, spot);
    spot = newarray[randomint(newarray.size)];
  }

  level.ztron.var_ab714871c4679ba8 = spot;
  return spot;
}

function function_e5b1d0f7344e37c3() {
  profilestart();
  var_645268b3cf610f86 = getdvarint(@ "hash_9591e6468d23396b", 30);

  if(randomint(var_645268b3cf610f86) == 0) {
    namespace_bf36a39c10a995db::function_6dc56ae0eba06de1("ztron_armor_plate");
  }

  profilestop();
}

function function_9ee2b02a6c783a7e() {
  self notify(#"hash_c0552584c5190dfd");
  self endon(#"hash_c0552584c5190dfd");
  level endon(#"arena_completed");
  level endon(#"ztron_game_is_over");
  level endon(#"arena_deactivated");
  level endon(#"hash_1cf1c429bb1c9a07");
  wait 8;
  var_d54d0ea430ef43e1 = "";
  level.ztron.var_841c9de1c43b2971 = 0;
  var_f9e32bd0f85aee8c = [];

  foreach(item in level.ztron.itemdef.itemdata) {
    if(item.category != "") {
      continue;
    }

    if(item.var_8b8dc2f3047eeb5c <= level.ztron.roundnumber) {
      var_f9e32bd0f85aee8c[var_f9e32bd0f85aee8c.size] = item;
    }
  }

  function_e5b1d0f7344e37c3();
  level.ztron.var_d32751306128fdeb = var_f9e32bd0f85aee8c;

  while(true) {
    wait 0.25;

    if(level utility::flag("ztron_round_paused")) {
      wait randomintrange(1, 4);
      continue;
    }

    if(level.ztron.var_316dc0679575bf4d > 15) {
      wait 1;
      continue;
    }

    if(gettime() > level.ztron.var_841c9de1c43b2971) {
      if(isDefined(level.ztron.var_ed1e78074e41d7dd) && level.ztron.var_ed1e78074e41d7dd.size) {
        iteminfo = level.ztron.var_ed1e78074e41d7dd[0];
        level.ztron.var_ed1e78074e41d7dd[0] = undefined;
        function_cdc669dbc8ea2101(level.ztron.var_ed1e78074e41d7dd);
        item = namespace_bf36a39c10a995db::function_44d7d2feb29ee403(iteminfo.itemdefname);
        forced = iteminfo.forced;

        if(iteminfo.itemdefname == "ztron_arcade" && level.ztron.slayer.var_2e462b5fc46af2c1 > 0) {
          level.ztron.slayer.var_2e462b5fc46af2c1--;
        }
      } else {
        item = var_f9e32bd0f85aee8c[randomint(var_f9e32bd0f85aee8c.size)];
        forced = 0;
      }

      type = namespace_bf36a39c10a995db::function_8a02cd53a42c0649(item.itemspawnentry);

      if(!forced) {
        if(type == var_d54d0ea430ef43e1) {
          var_d54d0ea430ef43e1 = "";
          continue;
        }
      }

      if(isDefined(level.ztron.var_1aafcf52beca1b11) && !forced) {
        if(gettime() < level.ztron.var_edc387a66e6f8d8c) {
          item = level.ztron.var_1aafcf52beca1b11;
          forced = 1;
        } else {
          level.ztron.var_1aafcf52beca1b11 = undefined;
          level.ztron.var_edc387a66e6f8d8c = undefined;
        }
      }

      var_d54d0ea430ef43e1 = type;
      var_146b3cf4c45b9232 = function_7a4b3bf63110ece9(type);

      while(var_146b3cf4c45b9232) {
        var_146b3cf4c45b9232--;
        spot = function_c4ac9d2a474845ee();

        if(!forced && !namespace_bf36a39c10a995db::function_87641838b6d07c(item.itemspawnentry, spot.origin, type)) {
          continue;
        }

        radius = 70;
        spawnoptions = namespace_bf36a39c10a995db::function_41854e96b8bf4a06(spot.origin + (0, 0, 50));
        namespace_bf36a39c10a995db::function_af944a15bb37bdc9(item.itemspawnentry, spot.origin, radius, spawnoptions);
      }

      minwait = level.ztron.var_293c4b94e80c822a * 11;
      maxwait = level.ztron.var_293c4b94e80c822a * 21;
      level.ztron.var_841c9de1c43b2971 = gettime() + int(randomfloatrange(minwait, maxwait) * 1000);
    }
  }
}

function function_7a4b3bf63110ece9(type) {
  var_146b3cf4c45b9232 = 1;

  switch (type) {
    case #"firstperson":
      var_146b3cf4c45b9232 = level.players.size;
      break;
    case #"clock":
      var_146b3cf4c45b9232 = level.ztron.var_371903e5801e0e08 &level.players.size > 1 ? 2 : 1;
      break;
    case #"air_horn":
      var_146b3cf4c45b9232 = level.ztron.var_371903e5801e0e08 &level.players.size > 1 ? 2 : 1;
      break;
    case #"boost":
      var_146b3cf4c45b9232 = level.ztron.var_371903e5801e0e08 &level.players.size > 1 ? 2 : 1;
      break;
    case #"chicken":
      var_146b3cf4c45b9232 = level.ztron.var_371903e5801e0e08 &level.players.size > 1 ? 2 : 1;
      break;
    case #"barrel":
      var_146b3cf4c45b9232 = level.ztron.var_371903e5801e0e08 &level.players.size > 1 ? 2 : 1;
      break;
    case #"boots":
      var_146b3cf4c45b9232 = level.ztron.var_371903e5801e0e08 &level.players.size > 1 ? 2 : 1;
      break;
    case #"boxing_glove":
      var_146b3cf4c45b9232 = level.ztron.var_371903e5801e0e08 &level.players.size > 1 ? 2 : 1;
      break;
    case #"monkey_bomb":
      var_146b3cf4c45b9232 = level.ztron.var_371903e5801e0e08 &level.players.size > 1 ? 2 : 1;
      break;
    case #"sentry_turret":
      var_146b3cf4c45b9232 = level.ztron.var_371903e5801e0e08 &level.players.size > 1 ? 2 : 1;
      break;
    case #"sawblade":
      var_146b3cf4c45b9232 = level.ztron.var_371903e5801e0e08 &level.players.size > 1 ? level.players.size : 1;
      break;
    case #"tesla_ball":
      var_146b3cf4c45b9232 = level.ztron.var_371903e5801e0e08 &level.players.size > 1 ? level.players.size : 1;
      break;
    case #"tank":
      var_146b3cf4c45b9232 = level.ztron.var_371903e5801e0e08 &level.players.size > 1 ? level.players.size : 1;
      break;
    case #"helicopter":
      var_146b3cf4c45b9232 = level.ztron.var_371903e5801e0e08 &level.players.size > 1 ? level.players.size : 1;
      break;
    case #"mutant_injection":
      var_146b3cf4c45b9232 = level.ztron.var_371903e5801e0e08 &level.players.size > 1 ? level.players.size : 1;
      break;
  }

  return var_146b3cf4c45b9232;
}

function function_c9560777fa9a0b3() {
  self notify(#"hash_f750a28a629b7bbc");
  self endon(#"hash_f750a28a629b7bbc");
  level endon(#"arena_completed");
  level endon(#"ztron_game_is_over");
  level endon(#"arena_deactivated");
  level endon(#"hash_1cf1c429bb1c9a07");
  wait 5;
  level.ztron.var_ee6c88337e58c72e = 0;
  var_3b16e134ef43e0a7 = level.ztron.var_9b6f9b0f3846ad94.var_e509f4c9504d1f09;
  var_6f9d07d4971f482c = level.ztron.var_371903e5801e0e08 ? 70 : 95;
  var_f1d90d74befb7e5b = 30;
  var_81d019ff6867f601 = 40;

  if(level.ztron.var_371903e5801e0e08) {
    var_f1d90d74befb7e5b *= 0.7;
    var_81d019ff6867f601 *= 0.7;
  }

  while(true) {
    wait 0.25;

    if(level utility::flag("ztron_round_paused")) {
      wait randomintrange(1, 4);
      continue;
    }

    if(level.ztron.var_316dc0679575bf4d > 15) {
      wait 1;
      continue;
    }

    if(gettime() > level.ztron.var_ee6c88337e58c72e) {
      var_146b3cf4c45b9232 = 1;

      if(randomint(100) > var_6f9d07d4971f482c) {
        var_146b3cf4c45b9232 = 3;
      }

      itemname = namespace_bf36a39c10a995db::function_f3613b119900d057(#"weapon");

      if(isDefined(itemname)) {
        while(var_146b3cf4c45b9232) {
          spot = function_c4ac9d2a474845ee();
          pos = spot.origin + (0, 0, 30);
          spawnoptions = namespace_bf36a39c10a995db::function_41854e96b8bf4a06(pos);
          namespace_bf36a39c10a995db::function_ab394596dd3619f2(itemname, pos, 1, 52, spawnoptions);
          var_146b3cf4c45b9232--;
        }

        minwait = level.ztron.var_66eddb4a56806387 * var_f1d90d74befb7e5b;
        maxwait = level.ztron.var_66eddb4a56806387 * var_81d019ff6867f601;
        level.ztron.var_ee6c88337e58c72e = gettime() + int(randomfloatrange(minwait, maxwait) * 1000);
      }
    }
  }
}

function function_731f8db476a347a0() {
  self notify(#"hash_bd9a85471f68f512");
  self endon(#"hash_bd9a85471f68f512");
  level endon(#"ztron_game_is_over");
  level endon(#"hash_1cf1c429bb1c9a07");
  wait randomintrange(1, 4);
  level.ztron.var_ae907b7861f41f63 = 0;

  while(true) {
    wait 0.25;

    if(level utility::flag("ztron_round_paused")) {
      wait randomintrange(1, 4);
      continue;
    }

    if(level.ztron.var_316dc0679575bf4d > 15) {
      wait 1;
      continue;
    }

    if(utility::flag("ztron_round_over") || !isDefined(level.ztron.var_9b6f9b0f3846ad94)) {
      continue;
    }

    if(gettime() > level.ztron.var_ae907b7861f41f63) {
      function_214a788a2800bb8f();
      minwait = level.ztron.var_992f29dbad27ad98 * 10;
      maxwait = level.ztron.var_992f29dbad27ad98 * 20;
      level.ztron.var_ae907b7861f41f63 = gettime() + randomfloatrange(minwait, maxwait) * 1000;
    }
  }
}

function function_a50192ac8a81b0c(min = 1, max = 5) {
  rand = randomfloat(1);
  bias = 3;
  var_23d0f492c46b201e = pow(rand, bias);
  return min + var_23d0f492c46b201e * (max - 1);
}

function function_214a788a2800bb8f() {
  spot = level.ztron.var_9b6f9b0f3846ad94.var_e509f4c9504d1f09[randomint(level.ztron.var_9b6f9b0f3846ad94.var_e509f4c9504d1f09.size)];
  pos = spot.origin + (0, 0, 30);
  spawnoptions = namespace_bf36a39c10a995db::function_41854e96b8bf4a06(pos);
  var_146b3cf4c45b9232 = randomintrange(4, 10);
  namespace_bf36a39c10a995db::function_e062f5021d53874e(pos, var_146b3cf4c45b9232, 100, spawnoptions);
  var_c85dc860200243a8 = randomint(100);

  if(var_c85dc860200243a8 < 5) {
    var_146b3cf4c45b9232 = 1;

    if(var_c85dc860200243a8 == 0) {}

    for(var_146b3cf4c45b9232 = 3; var_146b3cf4c45b9232; var_146b3cf4c45b9232--) {
      params = spawnStruct();

      if(!isDefined(params.launchforce)) {
        params.launchforce = (randomintrange(-10, 10), randomintrange(-10, 10), 100);
      }

      params.scale = function_a50192ac8a81b0c();
      namespace_bf36a39c10a995db::function_d0a061baefd87906(pos, 1);
    }
  }
}

function function_ece71b37bd114ed() {
  level thread namespace_bf36a39c10a995db::function_25f69b2b896fd56();
  level thread function_86af0d6360200dd6();
  level thread function_9ee2b02a6c783a7e();
  level thread function_c9560777fa9a0b3();
  level thread function_731f8db476a347a0();
  level thread function_d3beb9c94441e455();
}

function function_86af0d6360200dd6() {
  self notify(#"hash_9dbfed497ba75e86");
  self endon(#"hash_9dbfed497ba75e86");
  level endon(#"arena_completed");
  level endon(#"ztron_game_is_over");
  level endon(#"arena_deactivated");
  level waittill(#"ztron_round_spawning");

  while(level utility::flag("ztron_round_spawning")) {
    wait 1;
  }

  level notify(#"hash_1cf1c429bb1c9a07");
}

function function_bc583ccaf1be1dce(spot, var_4e661efb598d88c9) {
  if(isDefined(level.ztron.var_cd6baaff724ae07d)) {
    spot = [[level.ztron.var_cd6baaff724ae07d]]();
  }

  if(isDefined(level.ztron.var_1cf13cded1683a4e)) {
    var_d91670033bbce75 = [[level.ztron.var_1cf13cded1683a4e]]();
    var_5f818d1c1f901403 = 1;
    var_4e661efb598d88c9 = 1;
  }

  if(!isDefined(var_d91670033bbce75)) {
    if(level.ztron.var_805af7b14c9ae458.size) {
      var_19c3f56ea9ba17b9 = level.ztron.var_805af7b14c9ae458[0];
      var_d91670033bbce75 = var_19c3f56ea9ba17b9.var_d91670033bbce75;
      var_5f818d1c1f901403 = 1;
      var_19c3f56ea9ba17b9.var_8aa08372cc168a21--;

      if(var_19c3f56ea9ba17b9.var_8aa08372cc168a21 <= 0) {
        level.ztron.var_805af7b14c9ae458 = arrayremove(level.ztron.var_805af7b14c9ae458, var_19c3f56ea9ba17b9);
      }
    }
  }

  if(!isDefined(var_d91670033bbce75)) {
    if(level.ztron.var_5d66e2173c3de46f) {
      var_d91670033bbce75 = level.ztron.var_f1b94257edbb1edf;
    } else {
      var_d91670033bbce75 = level.ztron.var_6fdc39ee25e5365e[randomint(level.ztron.var_6fdc39ee25e5365e.size)];
    }

    var_5f818d1c1f901403 = 0;
    var_70af85ef461d44f0 = 1;
  }

  enemy = function_b21056d585c710d(level.players, spot.origin);
  ai = namespace_652a29c8f9370278::function_77e1bf43b991b4a(var_d91670033bbce75, 1, spot.origin, 0, undefined, enemy, undefined, level.ztron.var_9b6f9b0f3846ad94, undefined, undefined, var_d91670033bbce75.var_e95772ef2aa376a0, var_5f818d1c1f901403, var_4e661efb598d88c9);

  if(isDefined(ai)) {
    if(var_70af85ef461d44f0 && !ai.ztron.Basic && ai.var_71c2b26838e90f44 == var_d91670033bbce75) {
      requested = 0;

      if(isDefined(var_d91670033bbce75.var_c855f26d5d21b85b)) {
        requested = var_d91670033bbce75.var_c855f26d5d21b85b;

        if(isDefined(var_d91670033bbce75.var_c832e86d5cfb5aa5)) {
          requested = randomintrange(var_d91670033bbce75.var_c855f26d5d21b85b, var_d91670033bbce75.var_c832e86d5cfb5aa5 + 1);
        }
      } else if(isDefined(var_d91670033bbce75.var_c832e86d5cfb5aa5)) {
        requested = randomintrange(1, var_d91670033bbce75.var_c832e86d5cfb5aa5);
      }

      if(requested > 0) {
        var_19c3f56ea9ba17b9 = spawnStruct();
        var_19c3f56ea9ba17b9.var_8aa08372cc168a21 = requested;
        var_19c3f56ea9ba17b9.var_d91670033bbce75 = var_d91670033bbce75;
        level.ztron.var_805af7b14c9ae458[level.ztron.var_805af7b14c9ae458.size] = var_19c3f56ea9ba17b9;
      }
    }

    if(isDefined(level.ztron.var_e07e459726c5c945[level.ztron.roundnumber])) {
      level.ztron.var_e07e459726c5c945[level.ztron.roundnumber]++;
    }
  }

  return ai;
}

function function_9dab0d1667a2eadc(arenaid, var_261c85f9aa584fd2 = 1) {
  self notify(#"hash_1e84d51e35d73faa");
  self endon(#"hash_1e84d51e35d73faa");
  level endon(#"arena_deactivated");

  if(!level.ztron.var_c4ec2f93f5481420) {
    return;
  }

  if(level.ztron.var_1729f8d362aa04bf) {
    return;
  }

  arena = level.ztron.arenas[arenaid];
  center = arena.center;

  if(isDefined(arena.var_9bb85fe0e31af014) && arena.var_9bb85fe0e31af014.size > 0) {
    return;
  }

  if(var_261c85f9aa584fd2) {
    level utility::waittill_any("teleporter_spawned");
    center = function_688e222d8cf08155(arena);
  }

  arena.var_9bb85fe0e31af014 = [];

  for(i = 0; i < level.players.size; i++) {
    if(i < arena.var_4c2ba721c99aa292.size) {
      spot = arena.var_4c2ba721c99aa292[i];
      origin = spot.origin;
      angles = spot.angles;
    } else {
      spot = namespace_52aba2f352ef9408::function_b1b04d15b778298b(arena.var_e509f4c9504d1f09, center.origin);
      origin = spot.origin;
      direction = arena.center.origin - origin;
      angles = (0, vectortoyaw(vectorNormalize(direction)), 0);
    }

    var_adb04aeb7ba103ef = namespace_4697217bbc76d2ed::function_98975c6fe78877b(origin, angles);
    playFX(utility::getfx("ztron_radial_purple_128"), origin + (0, 0, 40));
    playFX(utility::getfx("lightning_strike"), origin);
    arena.var_9bb85fe0e31af014[arena.var_9bb85fe0e31af014.size] = var_adb04aeb7ba103ef;
  }

  level thread function_3a67d4c5a56efdbd(arena);
}

function function_3a67d4c5a56efdbd(arena) {
  self notify(#"hash_c9e4afc0212fbe5b");
  self endon(#"hash_c9e4afc0212fbe5b");
  level endon(#"ztron_game_is_over");
  level utility::waittill_any("arena_deactivated", "kill_bgb_machine");

  foreach(var_adb04aeb7ba103ef in arena.var_9bb85fe0e31af014) {
    if(isDefined(var_adb04aeb7ba103ef)) {
      var_adb04aeb7ba103ef namespace_4697217bbc76d2ed::function_a6356b4f4c66e255();
    }
  }

  arena.var_9bb85fe0e31af014 = [];
}

function function_db224292347b1b3d(var_5edd91130718bebb = 0, lightstate = 0) {
  level.ztron.var_fde426ce0f07d8fb = undefined;

  foreach(player in level.players) {
    player thread namespace_5dacfe5e65973b06::function_af4808ad87d6d3a();
  }

  if(var_5edd91130718bebb) {
    level thread function_f6b211688053bd4f(level.ztron.currentarena, lightstate);
  }
}

function function_ce4ea3ff56399ff1(hintpos, which = 0, lightstate = 0) {
  if(which == 0) {
    foreach(player in level.players) {
      player thread namespace_5dacfe5e65973b06::function_fa760210c6b56964(hintpos, undefined, lightstate);
    }

    return;
  }

  if(which == 1) {
    foreach(player in level.players) {
      player thread namespace_5dacfe5e65973b06::function_53a479766e307885(hintpos, undefined, lightstate);
    }
  }
}

function function_f6b211688053bd4f(var_3b0d28d281aeaa21, lightstate = 0) {
  assert(isDefined(var_3b0d28d281aeaa21));
  var_1a9924ef58feb7b0 = level.ztron.arenas[var_3b0d28d281aeaa21];
  var_dcb1a2d4afd47cba = function_688e222d8cf08155(var_1a9924ef58feb7b0);
  hintpos = var_dcb1a2d4afd47cba.origin;
  level.ztron.var_fde426ce0f07d8fb = var_3b0d28d281aeaa21;
  function_ce4ea3ff56399ff1(hintpos, 0, lightstate);
}

function function_824e42a5208b9a13(room, lightstate = 0) {
  assert(isDefined(room));
  var_dcb1a2d4afd47cba = room.var_b67846cbb36ed549[0];
  hintpos = var_dcb1a2d4afd47cba.origin;
  function_ce4ea3ff56399ff1(hintpos, 1, lightstate);
}

function function_6303eb6c2cd32650() {
  foreach(player in level.players) {
    player namespace_5dacfe5e65973b06::function_1a460fd0c0d7c699();
  }
}

function function_7d4a2bf05d98a038(var_614d83649d3d11d3, var_62a061a765fa15c0, lightstate = 0) {
  assert(isDefined(var_614d83649d3d11d3));
  assert(isDefined(var_62a061a765fa15c0));
  var_1a9924ef58feb7b0 = level.ztron.arenas[var_614d83649d3d11d3];
  var_dcb1a2d4afd47cba = function_688e222d8cf08155(var_1a9924ef58feb7b0);
  hintpos = var_dcb1a2d4afd47cba.origin;
  level.ztron.var_fde426ce0f07d8fb = var_614d83649d3d11d3;
  function_ce4ea3ff56399ff1(hintpos, 0, lightstate);
  var_1a9924ef58feb7b0 = level.ztron.arenas[var_62a061a765fa15c0];
  var_dcb1a2d4afd47cba = function_688e222d8cf08155(var_1a9924ef58feb7b0);
  hintpos = var_dcb1a2d4afd47cba.origin;
  function_ce4ea3ff56399ff1(hintpos, 1, lightstate);
}

function function_3f42f859ddaaacdb(hintpos, which = 0, duration = (level.ztron.var_34443329fc6f108f > 0 ? 300 : 120) + 1, lightstate = 0, ...) {
  assert(isDefined(vararg) && vararg.size > 0, "<dev string:x414>");
  level endon(#"killStreamerWaitOnNotify", #"ztron_game_is_over");
  level notify("killStreamerWaitOnNotify" + which);
  level endon("killStreamerWaitOnNotify" + which);
  level utility::waittill_any_in_array_or_timeout(vararg, duration);
  level notify(#"hash_42b7a9c1673c310b");
  waittillframeend();

  if(which == 0) {
    foreach(player in level.players) {
      player thread namespace_5dacfe5e65973b06::function_fa760210c6b56964(hintpos, duration, lightstate);
    }

    return;
  }

  if(which == 1) {
    foreach(player in level.players) {
      player thread namespace_5dacfe5e65973b06::function_53a479766e307885(hintpos, duration, lightstate);
    }
  }
}

function function_8ece8896a459622e(var_2c70970ac2439783 = 0, timeout = 10, lightstate = 3, ...) {
  self notify(#"hash_7ef2eb5ad94ded89");
  self endon(#"hash_7ef2eb5ad94ded89");
  assert(isDefined(vararg) && vararg.size > 0, "<dev string:x414>");
  level endon(#"hash_42b7a9c1673c310b", #"ztron_game_is_over");
  level utility::waittill_any_in_array_or_timeout(vararg, timeout);
  level notify(#"killStreamerWaitOnNotify");
  waittillframeend();
  function_db224292347b1b3d(var_2c70970ac2439783, lightstate);
}

function function_688e222d8cf08155(arena) {
  center = arena.center;

  if(isDefined(arena.center.target)) {
    var_944d5742f6e058c = utility::getStruct(arena.center.target, "targetname");

    if(isDefined(var_944d5742f6e058c)) {
      center = var_944d5742f6e058c;
    }
  }

  return center;
}

function function_f6b0233f60da3e6e() {
  level notify(#"hash_e8b06486fd6606eb");
  waitframe();
}

function function_c8a59cea321563aa(arenaid) {
  level endon(#"ztron_game_is_over", #"hash_de7231834b51fa26");
  level notify(#"hash_824e1ffce3b44832");
  waitframe();

  while(level utility::flag("arena_hold_teleporter")) {
    waitframe();
  }

  arena = level.ztron.arenas[arenaid];
  center = function_688e222d8cf08155(arena);
  var_fcbbc067e2b4df9e = [[level.ztron.var_6f85d489bfb46b06]](level.ztron.currentarena);
  function_f6b211688053bd4f(var_fcbbc067e2b4df9e);

  if(isDefined(center)) {
    var_b8818609015d4c7 = utility::spawn_model("sat_zm_ztron_props_teleporter", center.origin - (0, 0, 128), center.angles);
    var_b8818609015d4c7 moveTo(center.origin, 3);
    var_b8818609015d4c7 waittill(#"movedone");
    playFX(utility::getfx("ztron_protal_radial_burst"), var_b8818609015d4c7.origin + (0, 0, 24));
    level thread namespace_8898f05447e219f9::function_14c306bcc0c9e83f(var_b8818609015d4c7);
    playFXOnTag(utility::getfx("ztron_arena_teleporter"), var_b8818609015d4c7, "tag_origin");
    arena.var_aeb6275702bb090a = spawn("trigger_radius", center.origin + (0, 0, 30), 0, 40, 72);
    arena.var_aeb6275702bb090a.var_8dbd63b14b4b0b40 = var_b8818609015d4c7;
    arena.var_aeb6275702bb090a thread function_ebac74fcc3f5d924();
    namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_teleporter_spawn", arena.var_aeb6275702bb090a.origin);
    namespace_c6844df2197438db::function_ac1e49175da7897d("arenaEvent", "teleporterSpawn", arena.name);
    level notify(#"teleporter_spawned");
    level.ztron.var_1a2187c5b2cc5a1c = 1;

    if(level.ztron.var_821569a51a0437ae && !level.ztron.var_9b6f9b0f3846ad94.var_268787f5dbba37c) {
      namespace_a9612201fa22447e::function_a9f44f8a92e81c65();
    }

    level utility::waittill_any_return("ztron_teleporter_taken", "close_all_doors", "slayer_arena_activated");
    level.ztron.var_1a2187c5b2cc5a1c = 0;
    wait 3;
    arena.var_aeb6275702bb090a function_73f90694864f2eae();
    arena.var_aeb6275702bb090a delete();
  }

  level.ztron.var_3678ff7453f3c5cf = undefined;
}

function function_ebac74fcc3f5d924(timeout = isDefined(level.ztron.var_d0972e445894306d) ? level.ztron.var_d0972e445894306d : level.ztron.var_34443329fc6f108f > 0 ? 600 : 300) {
  level endon(#"ztron_game_is_over");
  level endon(#"ztron_teleporter_taken", #"arena_completed", #"close_all_doors", #"hash_de7231834b51fa26");
  self endon(#"death");

  if(isDefined(self.var_8dbd63b14b4b0b40)) {
    self.var_8dbd63b14b4b0b40 thread namespace_52aba2f352ef9408::function_4906e5def3339380(60);
    namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_teleporter_lp", undefined, self.var_8dbd63b14b4b0b40);
  }

  self triggerdisable();

  if(isDefined(level.ztron.var_3678ff7453f3c5cf)) {
    level waittill(level.ztron.var_3678ff7453f3c5cf);
  } else {
    wait level.ztron.var_3ee4688dfd3a7d7c;
  }

  self triggerenable();
  function_58e6a12ecfe3c747(undefined, undefined, "ui_hud_ztron_icon_round_exit");
  var_b14357184468ba1e = 0;
  waitingtime = 0;
  var_2462fb78077b135e = 0;

  while(true) {
    if(level utility::flag("ztron_all_players_dead")) {
      level.ztron.var_1a2187c5b2cc5a1c = 0;
      self triggerdisable();
      return;
    }

    drawtrigger(self, (0, 1, 0), 0, 1, 0, (0, 1, 0));

    istouching = 0;
    var_1af2f040fa3bd8d1 = 0;

    foreach(player in level.players) {
      var_6cc57aa4ad10585c = player.ztron.vehicle && player.ztron.vehicle istouching(self);
      playertouching = player istouching(self);
      istouching |= playertouching || var_6cc57aa4ad10585c;
      var_1af2f040fa3bd8d1 |= player.var_d9f82b082e1118d3;
    }

    waitingtime += level.framedurationseconds;

    if(istouching) {
      var_b14357184468ba1e += level.framedurationseconds;
    } else {
      var_b14357184468ba1e = 0;
    }

    var_c4a177c0afa2e224 = level.ztron.var_c7659fc1aabef3f0;

    if(var_b14357184468ba1e > var_c4a177c0afa2e224 || waitingtime > timeout) {
      if(var_1af2f040fa3bd8d1 == 0) {
        break;
      } else if(gettime() > var_2462fb78077b135e) {
        level thread namespace_a9612201fa22447e::function_6e791be3702fa2a8("STORE_PLAYER_IS_BROWSNING_HINT", 0, 8, 1);
        var_2462fb78077b135e = gettime() + 12000;
      }
    }

    waitframe();
  }

  foreach(player in level.players) {
    player notify(#"ztron_teleporter_taken");
  }

  namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_travel_portal_travel");
  level notify(#"ztron_teleporter_taken");
}

function function_4019c4a603cd949e(arenaid, var_cf30494c821a2d56) {
  profilestart();
  arena = level.ztron.arenas[arenaid];
  var_fe3d8444bc431e10 = 0;
  arena.var_dfd675191ca19e5f = [];
  arena.var_12a66650a9b5233d = undefined;
  var_66f23793a51f314a = ["bottom", "top", "right", "left"];

  if(isDefined(var_cf30494c821a2d56) && var_cf30494c821a2d56.size) {
    var_66f23793a51f314a = var_cf30494c821a2d56;
    num = var_cf30494c821a2d56.size;
    var_fe3d8444bc431e10 = 1;
  } else {
    var_fb464311636908a3 = level.ztron.var_fb464311636908a3;

    if(isDefined(level.ztron.var_d5a46a191654f0dd)) {
      var_66f23793a51f314a = level.ztron.var_d5a46a191654f0dd;
    }

    var_fb464311636908a3 = var_fb464311636908a3 > var_66f23793a51f314a.size ? var_66f23793a51f314a.size : var_fb464311636908a3;
    num = randomintrange(1, var_fb464311636908a3 + 1);
    num = int(clamp(num, 1, 4));
  }

  for(i = 0; i < num; i++) {
    side = utility::array_random(var_66f23793a51f314a);
    var_66f23793a51f314a = arrayremove(var_66f23793a51f314a, side);
    exit = arena.exits[side];

    if(isDefined(exit)) {
      exit.side = side;
      var_34925b152fed3e31 = undefined;

      if(level.ztron.var_371903e5801e0e08 && var_fe3d8444bc431e10) {
        var_2d6d2a4d49dc472f = level.ztron.var_b6efb062e0563051[arena.name];
        var_9396540bc270bdfe = var_2d6d2a4d49dc472f.var_34925b152fed3e31[side];
        var_34925b152fed3e31 = function_8aac54c4cf4240af(var_9396540bc270bdfe);
        exit.var_fcbbc067e2b4df9e = function_973956bb5a6e60f7(var_9396540bc270bdfe);
      }

      namespace_9b1aa3bb57fcf203::debugmsg(" Opening Exit: " + exit.side + (isDefined(exit.var_fcbbc067e2b4df9e) ? " Target: " + exit.var_fcbbc067e2b4df9e.name : ""));
      arena thread function_1ba3406a47673903(side, level.ztron.var_3678ff7453f3c5cf);
      level.ztron.var_9b6f9b0f3846ad94.var_dfd675191ca19e5f[level.ztron.var_9b6f9b0f3846ad94.var_dfd675191ca19e5f.size] = exit;
      exit thread function_a5c57f75d04e7f56(var_34925b152fed3e31, level.ztron.var_3678ff7453f3c5cf);
    }
  }

  assert(level.ztron.var_9b6f9b0f3846ad94.var_dfd675191ca19e5f.size > 0, "<dev string:x427>");
  namespace_9b1aa3bb57fcf203::debugmsg("Exits Opened: " + level.ztron.var_9b6f9b0f3846ad94.var_dfd675191ca19e5f.size);
  namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_travel_doors_unlocked");
  profilestop();
}

function function_a5c57f75d04e7f56(var_34925b152fed3e31, var_d6fa238b8ce1c6b2) {
  level endon(#"ztron_game_is_over");

  if(var_d6fa238b8ce1c6b2) {
    level waittill(var_d6fa238b8ce1c6b2);
  }

  if(isDefined(level.ztron.var_9b6f9b0f3846ad94.var_dfd675191ca19e5f[0].var_fcbbc067e2b4df9e) && level.ztron.var_9b6f9b0f3846ad94.var_dfd675191ca19e5f[0] == self) {
    var_dcb1a2d4afd47cba = function_688e222d8cf08155(level.ztron.var_9b6f9b0f3846ad94.var_dfd675191ca19e5f[0].var_fcbbc067e2b4df9e);
    hintpos = var_dcb1a2d4afd47cba.origin;
    function_ce4ea3ff56399ff1(hintpos, 0);
  } else if(isDefined(level.ztron.var_9b6f9b0f3846ad94.var_dfd675191ca19e5f[1].var_fcbbc067e2b4df9e) && level.ztron.var_9b6f9b0f3846ad94.var_dfd675191ca19e5f[1] == self) {
    var_dcb1a2d4afd47cba = function_688e222d8cf08155(level.ztron.var_9b6f9b0f3846ad94.var_dfd675191ca19e5f[1].var_fcbbc067e2b4df9e);
    hintpos = var_dcb1a2d4afd47cba.origin;
    function_ce4ea3ff56399ff1(hintpos, 1);
  } else if(!isDefined(level.ztron.var_86ab4cc5041791bb)) {
    function_f6b211688053bd4f(level.ztron.currentarena, namespace_fc6a66b92e03bbb8::function_8bfe19c4541053f2());
  }

  function_58e6a12ecfe3c747("tag_origin", level.ztron.var_9b6f9b0f3846ad94.var_d7ef1cfe4c011dca ?? "ztron_arena_exit", "ui_hud_ztron_icon_round_exit", undefined, var_34925b152fed3e31);
  thread function_699e5d2b0a2caef0();
  namespace_9b1aa3bb57fcf203::debugmsg("Exit is now open and waiting " + self.side + (isDefined(var_34925b152fed3e31) ? " target " + var_34925b152fed3e31 : ""));
  msg = level utility::waittill_any_return("ztron_exit_taken", "close_all_doors");
  namespace_9b1aa3bb57fcf203::debugmsg("Exit is closing because it receieved msg " + msg);
  function_73f90694864f2eae();
}

function function_58e6a12ecfe3c747(model, vfx, objectiveicon, origin, text = &"ztron_hud/exit", var_5e996ded56f04bfd, var_afd26528b55a0944) {
  namespace_9b1aa3bb57fcf203::debugmsg("Enabling Trigger on side: " + self.side);
  self.isdisabled = 0;

  if(isDefined(model)) {
    if(isDefined(self.var_8dbd63b14b4b0b40)) {
      self.var_8dbd63b14b4b0b40 delete();
    }

    if(!isDefined(origin)) {
      origin = namespace_52aba2f352ef9408::function_edbdef29925b4c66(self.origin);
    }

    self.var_8dbd63b14b4b0b40 = utility::spawn_model(model, origin, self.angles);

    if(isDefined(vfx)) {
      playFXOnTag(utility::getfx(vfx), self.var_8dbd63b14b4b0b40, "tag_origin");
    }
  }

  if(isDefined(objectiveicon)) {
    objectiveindex = objidpoolmanager::requestobjectiveid();

    if(objectiveindex != -1) {
      var_37871f69fcddf182 = (0, 0, 80);
      objidpoolmanager::objective_add_objective(objectiveindex, "current", self.origin + var_37871f69fcddf182, objectiveicon);
      objidpoolmanager::update_objective_setbackground(objectiveindex, 1);
      objidpoolmanager::objective_set_play_intro(objectiveindex, 1);
      objidpoolmanager::objective_set_play_outro(objectiveindex, 0);
      objidpoolmanager::objective_playermask_showtoall(objectiveindex);
      objidpoolmanager::objective_showdistance(objectiveindex, 0);
      objidpoolmanager::update_objective_setfriendlylabel(objectiveindex, text);
      objidpoolmanager::update_objective_setneutrallabel(objectiveindex, text);
      objidpoolmanager::update_objective_setenemylabel(objectiveindex, text);

      if(var_5e996ded56f04bfd && var_afd26528b55a0944) {
        objidpoolmanager::function_de3fb937d4f45f38(objectiveindex, var_5e996ded56f04bfd, var_afd26528b55a0944);
      }
    }

    self.objectiveindex = objectiveindex;
  }
}

function function_73f90694864f2eae() {
  namespace_9b1aa3bb57fcf203::debugmsg("Disabling Trigger on side: " + self.side);
  self.isdisabled = 1;

  if(isDefined(self.var_8dbd63b14b4b0b40)) {
    self.var_8dbd63b14b4b0b40 delete();
  }

  if(isDefined(self.objectiveindex)) {
    objidpoolmanager::returnobjectiveid(self.objectiveindex);
    self.objectiveindex = undefined;
  }
}

function function_699e5d2b0a2caef0() {
  level endon(#"ztron_game_is_over", #"ztron_exit_taken", #"close_all_doors");

  while(true) {
    self waittill(#"trigger", var_38e917398d4a17bd);

    if(isbot(var_38e917398d4a17bd)) {
      continue;
    }

    if(isent(var_38e917398d4a17bd)) {
      if(isPlayer(var_38e917398d4a17bd)) {
        break;
      }

      if(var_38e917398d4a17bd vehicle::is_vehicle()) {
        break;
      }
    }
  }

  level.ztron.var_9b6f9b0f3846ad94.var_12a66650a9b5233d = self;

  foreach(player in level.players) {
    var_66b9f4e6b259c552 = self.var_44bab85a3b6c8793[player.sessionuimemberindex];
    assert(isDefined(var_66b9f4e6b259c552));

    if(!isDefined(var_66b9f4e6b259c552.angles)) {
      var_66b9f4e6b259c552.angles = (0, 0, 0);
    }

    player.ztron.var_7aabe0a5d03f6ef1 = var_66b9f4e6b259c552;
    player notify(#"ztron_exit_taken", {
      #openedby: var_38e917398d4a17bd
    });
  }

  namespace_9b1aa3bb57fcf203::debugmsg("Exit Triggered: " + self.side + " triggered by: " + (isDefined(var_38e917398d4a17bd.owner) ? var_38e917398d4a17bd.owner.name : var_38e917398d4a17bd.name));
  level notify(#"ztron_exit_taken", {
    #openedby: var_38e917398d4a17bd
  });
}

function function_88c5627b236319bf() {
  namespace_9b1aa3bb57fcf203::debugmsg("Resetting all Blockers!");

  foreach(side in self.var_c3fa10cf5327995) {
    foreach(blocker in side) {
      blocker.origin = blocker.var_396d47be1a039b55;
      namespace_9b1aa3bb57fcf203::debugmsg("Moving blocker: " + blocker.side + " to original position " + blocker.origin);
    }
  }
}

function function_1ba3406a47673903(side, var_19d4348554a83788) {
  level endon(#"ztron_game_is_over");

  if(var_19d4348554a83788) {
    level waittill(var_19d4348554a83788);
  }

  foreach(blocker in self.var_c3fa10cf5327995[side]) {
    blocker.origin = blocker.var_396d47be1a039b55 + (0, 0, -50000);
    namespace_9b1aa3bb57fcf203::debugmsg("Moving blocker: " + side + " to down position " + blocker.origin);
  }
}

function function_221d68c3fc140fa3() {
  namespace_9b1aa3bb57fcf203::debugmsg("disableAllTrigger called");

  foreach(exit in self.exits) {
    exit function_73f90694864f2eae();
  }

  level notify(#"close_all_doors");
  self.var_dfd675191ca19e5f = [];
}

function function_69fe8a9947caddcd(arenaid, rounds) {
  self notify(#"hash_3c448e91259929f4");
  self endon(#"hash_3c448e91259929f4");
  namespace_9b1aa3bb57fcf203::debugmsg("changeArena called: " + arenaid);
  level notify(#"arena_completed");
  level notify(#"round_over");
  level utility::flag_clear("ztron_round_spawning");
  level utility::flag_set("ztron_round_over");
  namespace_52aba2f352ef9408::function_9fc51a12002e4f4f();
  namespace_52aba2f352ef9408::function_494e6b73ea596cc7(3);
  namespace_52aba2f352ef9408::function_d54d1c1fe00833d6();
  namespace_52aba2f352ef9408::function_4430e75095fb2a8();

  if(isDefined(level.ztron.var_9b6f9b0f3846ad94)) {
    arena = level.ztron.var_9b6f9b0f3846ad94;
    arena function_88c5627b236319bf();
    arena function_221d68c3fc140fa3();
    arena function_39573751c5fb7f43();
  }

  level.ztron.currentarena = arenaid;
  setomnvar("ui_ztron_arena_number", arenaid);
  prevround = level.ztron.roundnumber;
  var_bdb94bcd4b8c89bd = level.ztron.var_bdb94bcd4b8c89bd;
  var_28a1bd9e3a501518 = level.ztron.currentarena * var_bdb94bcd4b8c89bd + level.ztron.var_34443329fc6f108f * level.ztron.arenas.size * var_bdb94bcd4b8c89bd;
  namespace_609fd939f61b7ae1::function_2da19957201c6090(var_28a1bd9e3a501518);
  var_8c9f25be7256357d = level.ztron.roundnumber + 1;
  var_58765e42f7c54251 = var_8c9f25be7256357d - prevround;

  if(var_58765e42f7c54251 >= 0) {
    if(level.ztron.var_be8fbd1178946a9) {
      namespace_652a29c8f9370278::function_be8fbd1178946a9(var_8c9f25be7256357d);
    }
  } else {
    namespace_652a29c8f9370278::function_15d12af6ebc93bf0(var_8c9f25be7256357d);
  }

  level thread function_ccdf9ab2d1e56830(level.ztron.currentarena, rounds);
}

function function_7cb125cd85afe887() {
  return true;
}

function function_bdf5aff7155ba61c(var_42c61cf725529c) {
  profilestart();
  var_1b3355af7191771 = var_42c61cf725529c;

  if(level.ztron.var_821569a51a0437ae) {
    var_1b3355af7191771 = var_42c61cf725529c * 4;
  }

  level.ztron.var_5c005c1cbe763ef0 = 0;

  if(level.ztron.var_95d8c7a469393957) {
    level.ztron.var_5c005c1cbe763ef0 = 50;
  }

  level.ztron.var_5c005c1cbe763ef0 += var_1b3355af7191771 * 5;
  var_5f16a6c84472df3d = level.ztron.arenas.size * 4;
  level.ztron.var_f1569c16a29ffcbf = 90 + level.ztron.var_34443329fc6f108f * 600;
  level.ztron.var_f1569c16a29ffcbf += var_1b3355af7191771 * level.ztron.var_59391a7932a474b4;

  if(level.ztron.var_b3bd899c956ebef1 && level.ztron.var_f1569c16a29ffcbf > level.ztron.var_6802a5d0daf63432) {
    level.ztron.var_f1569c16a29ffcbf = level.ztron.var_6802a5d0daf63432;
  }

  var_4db9b51ea03841af = level.ztron.var_95d8c7a469393957 ? 10 : 0;
  var_4db9b51ea03841af += level.ztron.var_821569a51a0437ae ? var_42c61cf725529c * 2 : 0;

  if(level.ztron.var_34443329fc6f108f > 0) {
    var_4db9b51ea03841af += level.ztron.var_34443329fc6f108f * getdvarint(@ "hash_f5e5173cadf4212f", 15) + int(var_42c61cf725529c % var_5f16a6c84472df3d / int(var_5f16a6c84472df3d / 5));
  }

  foreach(var_fab3abfc27889d5f in level.ztron.var_6fdc39ee25e5365e) {
    if(var_fab3abfc27889d5f.var_56fd5a2eeb6cab96 > 0 && var_fab3abfc27889d5f.var_56fd5a2eeb6cab96 < 100) {
      var_fab3abfc27889d5f.var_d135f928b19777ae = clampint(var_fab3abfc27889d5f.var_56fd5a2eeb6cab96 + var_4db9b51ea03841af + level.players.size, 1, 100);
    }

    if(level.ztron.var_34443329fc6f108f > 0 && level.ztron.var_34443329fc6f108f > var_fab3abfc27889d5f.var_de74cae86cad2e9b) {
      if(!isDefined(var_fab3abfc27889d5f.var_c855f26d5d21b85b) && var_fab3abfc27889d5f.var_6a1cedaf05dbaf69) {
        var_fab3abfc27889d5f.var_c855f26d5d21b85b = 1;
        var_fab3abfc27889d5f.var_c832e86d5cfb5aa5 = var_fab3abfc27889d5f.var_6a1cedaf05dbaf69;
      }

      if(isDefined(var_fab3abfc27889d5f.var_c855f26d5d21b85b)) {
        var_fab3abfc27889d5f.var_c855f26d5d21b85b += level.ztron.var_34443329fc6f108f - var_fab3abfc27889d5f.var_de74cae86cad2e9b;
        var_fab3abfc27889d5f.var_c832e86d5cfb5aa5 += level.ztron.var_34443329fc6f108f - var_fab3abfc27889d5f.var_de74cae86cad2e9b;
      }

      if(isDefined(var_fab3abfc27889d5f.maxaicount)) {
        var_fab3abfc27889d5f.maxaicount += level.ztron.var_34443329fc6f108f - var_fab3abfc27889d5f.var_de74cae86cad2e9b;

        if(isDefined(var_fab3abfc27889d5f.var_9c9bebd72fa2dbe9)) {
          var_fab3abfc27889d5f.maxaicount = clampint(var_fab3abfc27889d5f.maxaicount, 0, var_fab3abfc27889d5f.var_9c9bebd72fa2dbe9);
        }
      }

      var_fab3abfc27889d5f.var_de74cae86cad2e9b = level.ztron.var_34443329fc6f108f;
    }
  }

  profilestop();
}

function function_c8af49e5a83c7404(var_2740b265d85ddeca, radiussquared) {
  if(namespace_609fd939f61b7ae1::function_4da200e9b8d58a3c() == 1) {
    spots = level.ztron.var_9b6f9b0f3846ad94.var_ebbd3c542b7f25e0;
  }

  if(namespace_609fd939f61b7ae1::function_4da200e9b8d58a3c() == 5) {
    spots = level.ztron.slayer.var_9b6f9b0f3846ad94.var_ebbd3c542b7f25e0;
  }

  var_ebbd3c542b7f25e0 = [];

  foreach(spot in spots) {
    var_a4af7496de331174 = 1;

    foreach(player in level.players) {
      if(distance2dsquared(spot.origin, player.origin) < radiussquared) {
        var_a4af7496de331174 = 0;
        break;
      }
    }

    if(var_a4af7496de331174) {
      var_ebbd3c542b7f25e0[var_ebbd3c542b7f25e0.size] = spot;
    }
  }

  return namespace_52aba2f352ef9408::function_c5ac6dde1c89cb8f(var_ebbd3c542b7f25e0, var_2740b265d85ddeca);
}

function function_8c2aa5e7037af31c(var_2740b265d85ddeca) {
  if(namespace_609fd939f61b7ae1::function_4da200e9b8d58a3c() == 1) {
    if(!isDefined(level.ztron.var_9b6f9b0f3846ad94)) {
      namespace_9b1aa3bb57fcf203::debugmsg("getASafeSpot: active_arena is undefined (arena deactivated during AI thread)", 1);
      return;
    }

    var_ebbd3c542b7f25e0 = level.ztron.var_9b6f9b0f3846ad94.var_ebbd3c542b7f25e0;
  } else if(namespace_609fd939f61b7ae1::function_4da200e9b8d58a3c() == 5) {
    if(!isDefined(level.ztron.slayer.var_9b6f9b0f3846ad94)) {
      namespace_9b1aa3bb57fcf203::debugmsg("getASafeSpot: slayer active_arena is undefined", 1);
      return;
    }

    var_ebbd3c542b7f25e0 = level.ztron.slayer.var_9b6f9b0f3846ad94.var_ebbd3c542b7f25e0;
  } else {
    namespace_9b1aa3bb57fcf203::debugmsg("getASafeSpot called in illegal context: " + namespace_609fd939f61b7ae1::function_4da200e9b8d58a3c(), 1);
    return;
  }

  arenaname = isDefined(level.ztron.var_9b6f9b0f3846ad94) ? level.ztron.var_9b6f9b0f3846ad94.name : "unknown";
  assert(isDefined(var_ebbd3c542b7f25e0) && var_ebbd3c542b7f25e0.size > 0, "<dev string:x437>" + arenaname + "<dev string:x2fa>" + "<dev string:x458>" + string(namespace_609fd939f61b7ae1::function_4da200e9b8d58a3c()));

  if(isDefined(var_ebbd3c542b7f25e0)) {
    if(!isDefined(var_2740b265d85ddeca)) {
      return var_ebbd3c542b7f25e0[randomint(var_ebbd3c542b7f25e0.size)];
    }

    return namespace_52aba2f352ef9408::function_c5ac6dde1c89cb8f(var_ebbd3c542b7f25e0, var_2740b265d85ddeca);
  }
}

function function_c5ca214b01ea2754() {
  if(level.ztron.var_9b6f9b0f3846ad94.var_edf0aa8d3cb7d57a.size > 0) {
    return level.ztron.var_9b6f9b0f3846ad94.var_edf0aa8d3cb7d57a[randomint(level.ztron.var_9b6f9b0f3846ad94.var_edf0aa8d3cb7d57a.size)];
  }

  sides = ["top", "left", "right", "bottom"];

  foreach(exit in level.ztron.var_9b6f9b0f3846ad94.var_dfd675191ca19e5f) {
    if(isDefined(exit)) {
      sides = arrayremove(sides, exit.side);
    }
  }

  return function_9b7bf2d5c866b74d(sides[randomint(sides.size)]);
}

function function_11172d3a2777785d(arenaid) {
  self notify(#"hash_6476df55b4115376");
  self endon(#"hash_6476df55b4115376");
  level endon(#"ztron_game_is_over", #"ztron_exit_taken", #"ztron_teleporter_taken", #"noPapaBack", #"arena_completed");

  if(!level.ztron.var_92c01edd802f6a18) {
    return;
  }

  if(level.ztron.roundnumber <= 4 || level.ztron.var_371903e5801e0e08 || level.ztron.var_313fbf434fa126e9 || isDefined(level.ztron.slayer.var_41aef428e6e941da)) {
    return;
  }

  arena = level.ztron.arenas[arenaid];

  if(getdvarint(@ "hash_21911e56e6bce96e") == 0) {
    wait getdvarint(@ "hash_1f90d031ed5d911c", 30);
  }

  level.ztron.var_c2aeee5b2a6443b4 = level.ztron.roundnumber;
  level thread namespace_4f6b9f859d8abc98::function_13ba7fd249fe8069();
  namespace_c6844df2197438db::function_ac1e49175da7897d("arenaEvent", "papabackSpawn", arena.name);
}

function function_a869811b814279a6(var_b41d92fac9bfa4b0, var_22a30a9977919a62) {
  if(level.ztron.var_821569a51a0437ae) {
    var_2c3c9e32632a1380 = level.ztron.var_d0972e445894306d ?? 30;
    setomnvar("ui_ztron_blitz_escape_dur_s", var_2c3c9e32632a1380);
    namespace_a9612201fa22447e::function_37aad40e39a9fdfe("blitz_threshold_reached");
    return;
  }

  namespace_a9612201fa22447e::function_37aad40e39a9fdfe("round_complete", var_b41d92fac9bfa4b0, var_22a30a9977919a62);
}

function function_5c7f53e41e21ea79(var_b41d92fac9bfa4b0) {
  if(level.ztron.var_821569a51a0437ae) {
    setomnvar("ui_ztron_blitz_escape_dur_s", 0);
    namespace_a9612201fa22447e::function_37aad40e39a9fdfe("blitz_threshold_reached");
    level thread function_11a2473bb4a6d293();
    return;
  }

  if(isDefined(level.ztron.var_e733dbd4ae561ad5)) {
    namespace_a9612201fa22447e::function_37aad40e39a9fdfe(level.ztron.var_e733dbd4ae561ad5, var_b41d92fac9bfa4b0);
    return;
  }

  namespace_a9612201fa22447e::function_37aad40e39a9fdfe("arena_last_round_complete", var_b41d92fac9bfa4b0);
}

function function_11a2473bb4a6d293() {
  level endon(#"ztron_game_is_over", #"ztron_teleporter_taken");
  level waittill(#"teleporter_spawned");
  var_2c3c9e32632a1380 = level.ztron.var_d0972e445894306d ?? 30;
  setomnvar("ui_ztron_blitz_escape_dur_s", var_2c3c9e32632a1380);
}

function private function_f67be8b4fbb24ab9(challengename) {
  namespace_a9612201fa22447e::function_652bebdb4a15c169(challengename);

  switch (challengename) {
    case #"hash_832bdc229a6a3a":
      var_c82423790623f31f = "dx_zm_ztr4_anno_anz4_d4chbyl";
      break;
    case #"hash_5a4d2b12a19ad464":
      var_c82423790623f31f = "dx_zm_ztr4_anno_anz4_d4chfrb";
      break;
    case #"hash_c7f751358c7a68a6":
      var_c82423790623f31f = "dx_zm_ztr4_anno_anz4_d4chgy";
      break;
    case #"hash_f6a69f4bf9bd072":
      var_c82423790623f31f = "dx_zm_ztr4_anno_anz4_d4chrtl";
      break;
    case #"hash_702f1fc838e40139":
      var_c82423790623f31f = "dx_zm_ztr4_anno_anz4_d4chlc";
      break;
    case #"hash_15630a99f1361c04":
      var_c82423790623f31f = "dx_zm_ztr4_anno_anz4_d4chfrtcy";
      break;
    case #"hash_31ccf4980e7b0f42":
      var_c82423790623f31f = "dx_zm_ztr4_anno_anz4_d4chchr";
      break;
    case #"hash_45b734631b205714":
      var_c82423790623f31f = "dx_zm_ztr4_anno_anz4_d4chscp";
      break;
    case #"hash_70e09da89f425e1d":
      var_c82423790623f31f = "dx_zm_ztr4_anno_anz4_d4chts";
      break;
    case #"hash_bbc96d75d7f00a3d":
      var_c82423790623f31f = "dx_zm_ztr4_anno_anz4_d4chetcy";
      break;
    case #"hash_eeffcb3868e1290a":
      var_c82423790623f31f = "dx_zm_ztr4_anno_anz4_d4chmtl";
      break;
    case #"hash_81362f13a0a0d675":
      var_c82423790623f31f = "dx_zm_ztr4_anno_anz4_d4chmsm";
      break;
    case #"hash_131dde448a5cd67c":
      var_c82423790623f31f = "dx_zm_ztr4_anno_anz4_d4chnkt";
      break;
    case #"hash_6f76efa550b671d6":
      var_c82423790623f31f = "dx_zm_ztr4_anno_anz4_d4chdg";
      break;
    case #"hash_8623b05fe4b87521":
      var_c82423790623f31f = "dx_zm_ztr4_anno_anz4_d4chhs";
      break;
    case #"hash_77ce93183dbf4b59":
      var_c82423790623f31f = "dx_zm_ztr4_anno_anz4_d4chmlt";
      break;
    case #"hash_8520a2d6e5b67789":
      var_c82423790623f31f = "dx_zm_ztr4_anno_anz4_d4chswp";
      break;
    case #"hash_60b556a73fcd0b86":
      var_c82423790623f31f = "dx_zm_ztr4_anno_anz4_d4chjng";
      break;
    case #"hash_e66e13ca7c39a3f3":
      var_c82423790623f31f = "dx_zm_ztr4_anno_anz4_d4chsba";
      break;
    default:
      var_c82423790623f31f = undefined;
      break;
  }

  namespace_52aba2f352ef9408::function_40ad6a6cc144aa3f("dx_zm_ztr4_anno_anz4_d4chlrd");
  namespace_52aba2f352ef9408::function_40ad6a6cc144aa3f(var_c82423790623f31f, 1);
}

function function_af7e3641e16060b0() {
  if(level.players.size == 1 && level.ztron.var_ae731d68b2dededc) {
    level.ztron.var_ae731d68b2dededc = 1;
    level.ztron.var_1228c567770e4580 = 1;
    var_108fa12843c386d2 = 0;
    player = level.players[0];

    if(level.onlinegame) {
      var_dc205c7616637b13 = player playerstats_interface::getplayerstat("ztronPlayerStats", "advancedSoloHighestRound", undefined, undefined, undefined, "zm");
      var_9271b3110c7f6f85 = player playerstats_interface::getplayerstat("ztronPlayerStats", "standModeHighestRound", undefined, undefined, undefined, "zm");
      var_108fa12843c386d2 = int(max(var_dc205c7616637b13, var_9271b3110c7f6f85));
      namespace_9b1aa3bb57fcf203::debugmsg("Advanced Start Round: " + var_108fa12843c386d2 + " roundHighAdv : " + var_dc205c7616637b13 + " roundHighSolo : " + var_9271b3110c7f6f85);
    }

    var_108fa12843c386d2 = getdvarint(@ "hash_6839a108ac19733c", var_108fa12843c386d2);

    if(var_108fa12843c386d2 > 4) {
      level notify(#"hash_7b2a4bceea03e620");
      var_24e48bc0c9ac0435 = level.ztron.arenas.size * 4;
      var_108fa12843c386d2 = int(min(var_108fa12843c386d2, var_24e48bc0c9ac0435));
      level utility::flag_set("ztron_advanced_start_process");
      level utility::flag_set("ztron_round_paused");
      level notify(#"advancedstart");
      level notify(#"hash_1cf1c429bb1c9a07");

      if(var_108fa12843c386d2 > 20) {
        level waittill(#"round_begin");
        function_7ba29ded89fa298b();
      }

      var_71483ab64fc14eb4 = 0;

      if(level.onlinegame) {
        var_71483ab64fc14eb4 = player playerstats_interface::getplayerstat("ztronPlayerStats", "highestCurrencyEarned", undefined, undefined, undefined, "zm");
      }

      var_71483ab64fc14eb4 = getdvarint(@ "hash_2cfdc41e53bbb93f", var_71483ab64fc14eb4);

      player namespace_5dacfe5e65973b06::function_8e1155bcebb3b7b3(var_71483ab64fc14eb4, 0, 0);
      arenaid = level function_7d0fd8bf4ff808d7(var_108fa12843c386d2);
      level thread function_b60bc9db288fcdb3(arenaid, player);
      return true;
    }
  }

  return false;
}

function function_7ba29ded89fa298b() {
  level endon(#"arena_switching", #"game_over", #"ztron_game_is_over");
  namespace_a9612201fa22447e::function_37aad40e39a9fdfe("advanced_start_room_of_fate");
  namespace_52aba2f352ef9408::function_40ad6a6cc144aa3f("dx_zm_ztr4_anno_anz4_d4rofch");
  var_726ce7954589b6d0 = arrayrandomize(utility::getStructArray("island_fate_rock_loc", "targetname"));
  var_553daa7b477f09c8 = arrayrandomize(namespace_8ab6993a2b4bab2::function_f457cde738de3145());
  var_ce8fdf352dc31382 = [];

  for(i = 0; i < var_726ce7954589b6d0.size && i < var_553daa7b477f09c8.size; i++) {
    rock = namespace_8ab6993a2b4bab2::function_6aed78eb7ea46ed2(var_553daa7b477f09c8[i], var_726ce7954589b6d0[i].origin, 0, 1);
    var_ce8fdf352dc31382[var_ce8fdf352dc31382.size] = rock;
  }

  timeout = 60000 + gettime();
  Warning = timeout - 15000;
  lasttime = gettime();
  var_8d1f606531959b2d = 0;

  while(!var_8d1f606531959b2d) {
    time = gettime();

    if(time > timeout) {
      break;
    }

    if(lasttime <= Warning && time > Warning) {
      namespace_a9612201fa22447e::function_37aad40e39a9fdfe("fate_hurry");
      namespace_52aba2f352ef9408::function_40ad6a6cc144aa3f("dx_zm_ztr4_anno_anz4_d4hry");
    }

    lasttime = time;
    wait 1;
    var_8d1f606531959b2d = 1;

    foreach(player in level.players) {
      if(!isDefined(player.ztron.var_b11b66f5583f1049)) {
        var_8d1f606531959b2d = 0;
        break;
      }
    }
  }

  foreach(rock in var_ce8fdf352dc31382) {
    if(rock) {
      namespace_bf36a39c10a995db::function_80170eb99c373718(rock);
    }
  }

  namespace_a9612201fa22447e::function_37aad40e39a9fdfe("fate_decided");

  foreach(player in level.players) {
    player namespace_52aba2f352ef9408::function_40ad6a6cc144aa3f("dx_zm_ztr4_anno_anz4_d4rofdn");
  }

  wait 4;
  return var_8d1f606531959b2d;
}

function function_7d0fd8bf4ff808d7(highestRound) {
  arenaid = int((highestRound - 1) / 4);
  arenaid = int(max(0, arenaid));
  return arenaid;
}

function function_b60bc9db288fcdb3(arenaid, player) {
  level endon(#"arena_switching", #"game_over", #"ztron_game_is_over");
  level thread function_c8a59cea321563aa(0);
  var_eeec243ecd6e48a4 = utility::getStruct("island_slayer_mart_loc", "targetname");

  if(isDefined(var_eeec243ecd6e48a4)) {
    level thread namespace_ddd5a5669abed3a6::function_148cea3ddc1d8653(var_eeec243ecd6e48a4, (0, 0, 0), 0, 0, isDefined(level.ztron.var_d0972e445894306d) ? level.ztron.var_d0972e445894306d : level.ztron.var_34443329fc6f108f > 0 ? 600 : 300);
    player namespace_a9612201fa22447e::function_f7e6c4641e827bf8(1);
  }

  level waittill(#"ztron_teleporter_taken");
  var_7b1bd66f52b0873 = int(arenaid / 6) + player namespace_bb872699c4855b6e::function_4f2852a8848fa4ce();
  player namespace_bb872699c4855b6e::function_928d324dea557052(var_7b1bd66f52b0873);
  var_ced9116f15096109 = int(arenaid / 5) + player namespace_a6a7fe92789f4ad9::function_d99937c243f5f1d6();
  player namespace_a6a7fe92789f4ad9::function_8cab6adef8e1bef2(var_ced9116f15096109);
  var_39b3621c06369f48 = int(arenaid / 5) + player namespace_33e886a9a5b55137::function_a4ca73e22464e330();
  player namespace_33e886a9a5b55137::function_992dffefa33a9534(var_39b3621c06369f48);
  level utility::flag_clear("ztron_round_paused");
  level utility::flag_clear("ztron_advanced_start_process");
  level thread function_69fe8a9947caddcd(arenaid);
}

function function_21c084afaad504ad() {
  profilestart();
  var_e648f45ad613cd19 = [];

  if(level.ztron.var_a7fdc1fffee375f1 & 1) {
    var_e648f45ad613cd19[var_e648f45ad613cd19.size] = 1;
  }

  if(level.ztron.var_a7fdc1fffee375f1 & 2) {
    var_e648f45ad613cd19[var_e648f45ad613cd19.size] = 2;
  }

  if(level.ztron.var_a7fdc1fffee375f1 & 4) {
    var_e648f45ad613cd19[var_e648f45ad613cd19.size] = 4;
  }

  if(level.ztron.var_a7fdc1fffee375f1 & 8) {
    var_e648f45ad613cd19[var_e648f45ad613cd19.size] = 8;
  }

  profilestop();
  return var_e648f45ad613cd19;
}

function function_31683be9b388d4dc() {
  profilestart();
  var_e648f45ad613cd19 = [];

  if((level.ztron.var_a7fdc1fffee375f1 & 1) == 0) {
    var_e648f45ad613cd19[var_e648f45ad613cd19.size] = 1;
  }

  if((level.ztron.var_a7fdc1fffee375f1 & 2) == 0) {
    var_e648f45ad613cd19[var_e648f45ad613cd19.size] = 2;
  }

  if((level.ztron.var_a7fdc1fffee375f1 & 4) == 0) {
    var_e648f45ad613cd19[var_e648f45ad613cd19.size] = 4;
  }

  if((level.ztron.var_a7fdc1fffee375f1 & 8) == 0) {
    var_e648f45ad613cd19[var_e648f45ad613cd19.size] = 8;
  }

  profilestop();
  return var_e648f45ad613cd19;
}

function function_9dc96ef85325c7eb(side) {
  profilestart();

  switch (side) {
    case #"hash_6d308d6c437ce11c":
      profilestop();
      return 1;
    case #"hash_c9b3133a17a3b2d0":
      profilestop();
      return 2;
    case #"hash_96815ce4f2a3dbc5":
      profilestop();
      return 4;
    case #"hash_dcbcc9b3083fb78a":
      profilestop();
      return 8;
  }

  profilestop();
  return 0;
}

function function_3f9984ab3a243167(key) {
  profilestart();

  switch (key) {
    case 1:
      profilestop();
      return "top";
    case 2:
      profilestop();
      return "left";
    case 4:
      profilestop();
      return "right";
    case 8:
      profilestop();
      return "bottom";
  }

  profilestop();
  return "none";
}

function private function_2cf802b45af94c34(side) {
  level endon(#"ztron_game_is_over", #"round_over");
  var_77c9ab4e27f4b08b = function_9dc96ef85325c7eb(side);
  waitdelay = 0.35;
  waitdelay -= (level.players.size - 1) * 0.05;
  waitdelay = clamp(waitdelay, 0.2, 0.35);

  level.ztron.waitdelay = waitdelay;

  while(level utility::flag("ztron_round_spawning")) {
    waitframe();

    if(utility::flag("ztron_round_paused") || level.hostmigrationtimer) {
      continue;
    }

    if(level.ztron.var_a7fdc1fffee375f1 &var_77c9ab4e27f4b08b) {
      spot = function_9b7bf2d5c866b74d(side);
      ai = function_bc583ccaf1be1dce(spot, 1);

      if(isDefined(ai)) {
        wait waitdelay;
      }
    }
  }
}

function private function_bd70ef78c6451212(probability) {
  level endon(#"ztron_game_is_over", #"round_over");
  probability = int(clamp(probability, 0, 100));

  if(probability == 0) {
    return;
  }

  var_2129f9dc992dba6e = getdvarint(@ "hash_cb16d4d00466aa91", 5);
  var_34f8738e2021029c = getdvarint(@ "hash_67e37e763abcd557", 12);
  minwaittime = getdvarint(@ "hash_360373bd02a461a8", 1);
  maxwaittime = getdvarint(@ "hash_eb6fbfabaaebbbca", 5);
  var_6be271364e413b83 = undefined;

  while(level utility::flag("ztron_round_spawning")) {
    if(randomint(100) < probability) {
      var_64b9c96a524b09a4 = function_31683be9b388d4dc();

      if(var_64b9c96a524b09a4.size) {
        var_6be271364e413b83 = var_64b9c96a524b09a4[randomint(var_64b9c96a524b09a4.size)];
        level.ztron.var_a7fdc1fffee375f1 |= var_6be271364e413b83;
        var_c1fbb17b40522232 = randomfloatrange(var_2129f9dc992dba6e, var_34f8738e2021029c);
        wait var_c1fbb17b40522232;
        level.ztron.var_a7fdc1fffee375f1 &= ~var_6be271364e413b83;
      }
    }

    wait randomfloatrange(minwaittime, maxwaittime);
  }
}

function function_dc88264180fc0c8c(keys = 3, var_d7c42571043e1b50 = 42) {
  if(level.ztron.var_371903e5801e0e08) {
    var_d7c42571043e1b50 = 47;
  }

  if(level.players.size > 1) {
    var_d7c42571043e1b50 -= (level.players.size - 1) * 6;
  }

  var_9b2a4cb10ebd263a = spawnStruct();
  var_9b2a4cb10ebd263a.var_3697476bd20efe8d = getdvarint(@ "hash_8f482a9baeeaff0f", keys);
  var_9b2a4cb10ebd263a.var_e19d9213bc39473 = getdvarint(@ "hash_a38cb09617ea72f1", var_d7c42571043e1b50);
  var_9b2a4cb10ebd263a.var_733cb91bab93e58b = 0;
  var_9b2a4cb10ebd263a.var_efb770b1e9386f4d = 0;
  probability = 100;
  var_3697476bd20efe8d = var_9b2a4cb10ebd263a.var_3697476bd20efe8d;

  if(isDefined(level.ztron.var_51b2b203836e3a1d)) {
    while(var_3697476bd20efe8d) {
      duration = int(level.ztron.var_51b2b203836e3a1d * probability / 100);
      var_9b2a4cb10ebd263a.var_733cb91bab93e58b += duration;
      var_9b2a4cb10ebd263a.var_efb770b1e9386f4d += int(duration * 2.3);
      probability = int(clamp(probability - var_9b2a4cb10ebd263a.var_e19d9213bc39473, 5, 100));
      var_3697476bd20efe8d--;
    }
  }

  return var_9b2a4cb10ebd263a;
}

function function_b571858e87ed5ad1(var_9b2a4cb10ebd263a) {
  profilestart();
  level.ztron.var_a7fdc1fffee375f1 = 0;
  var_3697476bd20efe8d = var_9b2a4cb10ebd263a.var_3697476bd20efe8d;
  var_e19d9213bc39473 = var_9b2a4cb10ebd263a.var_e19d9213bc39473;
  probability = 100;

  while(var_3697476bd20efe8d) {
    level thread function_bd70ef78c6451212(probability);
    probability -= var_e19d9213bc39473;
    var_3697476bd20efe8d--;
  }

  profilestop();
}

function function_8948506f3660f658() {
  self notify(#"hash_90c939720ae48a15");
  self endon(#"hash_90c939720ae48a15");
  level endon(#"ztron_game_is_over", #"round_over");
  level utility::flag_set("ztron_round_spawning");
  level utility::flag_clear("ztron_round_over");
  level thread function_e087402e224a96c();
  startime = gettime();
  var_19e466ad77855bb5 = 1;
  level.ztron.var_e07e459726c5c945[level.ztron.roundnumber] = 0;

  if(utility::flag("ztron_challenge_round_spawning")) {
    level waittill(#"ztron_challenge_round_spawning");
    var_19e466ad77855bb5 = level.ztron.var_34443329fc6f108f > 0;
  }

  level notify(#"hash_37d3f74f5fcde156");

  if(var_19e466ad77855bb5) {
    level.ztron.var_51b2b203836e3a1d = int(20 + level.ztron.roundnumber * 2 + 120 * level.ztron.var_34443329fc6f108f);

    if(!level.ztron.var_95d8c7a469393957 && level.ztron.var_34443329fc6f108f == 0) {
      level.ztron.var_51b2b203836e3a1d = clampint(level.ztron.var_51b2b203836e3a1d, 20, 180);
      level.ztron.var_3767fef3d7e028ef = level.ztron.var_51b2b203836e3a1d == 180;
    }

    if(getdvarint(@ "hash_1aafaa210ed87b63", 0)) {
      level.ztron.var_51b2b203836e3a1d = 9999999;
    }

    var_84e9c31fbaa384af = level.ztron.var_9b6f9b0f3846ad94.var_84e9c31fbaa384af;

    if(getdvarint(@ "hash_14eebd6257ff6543", 0) != 0) {
      var_84e9c31fbaa384af = getdvarint(@ "hash_14eebd6257ff6543", 0);
    }

    level thread function_3b188500516e4b48(var_84e9c31fbaa384af);
    var_8e8a4ebb0ea7ad93 = function_dc88264180fc0c8c();
    level.ztron.var_bf75d0efde65793 = 0;
    level.ztron.var_184776ed83bf49a1 = int(var_8e8a4ebb0ea7ad93.var_efb770b1e9386f4d);
    level.ztron.var_efb770b1e9386f4d = level.ztron.var_184776ed83bf49a1;
    level function_b571858e87ed5ad1(var_8e8a4ebb0ea7ad93);
    level thread function_2cf802b45af94c34("top");
    level thread function_2cf802b45af94c34("left");
    level thread function_2cf802b45af94c34("bottom");
    level thread function_2cf802b45af94c34("right");
    level.ztron.var_e839340c881d4d4d = level.ztron.var_51b2b203836e3a1d;

    while(true) {
      if(utility::flag("ztron_round_paused") || level.hostmigrationtimer) {
        waitframe();
        continue;
      }

      if(level.ztron.var_51b2b203836e3a1d <= 0) {
        level.ztron.var_51b2b203836e3a1d = 0;

        if(level.ztron.var_184776ed83bf49a1 <= 0) {
          if(level.ztron.var_313fbf434fa126e9) {
            level.ztron.var_184776ed83bf49a1 = 0;
            continue;
          }

          break;
        }
      }

      wait 1;
      level.ztron.var_51b2b203836e3a1d -= 1;
    }
  }

  wait 1;
  level utility::flag_clear("ztron_round_spawning");
}

function function_47d33e24c034668(var_9875a4a4c841bb48) {
  threshold = 60 + var_9875a4a4c841bb48 * 5;

  if(threshold > 150) {
    threshold = 150;
  }

  if(level.players.size > 1) {
    threshold += level.players.size * 15;
  }

  return threshold;
}

function function_eaf0cd9998d84176() {
  self notify(#"hash_f7b32781f23bc88");
  self endon(#"hash_f7b32781f23bc88");
  level endon(#"ztron_game_is_over", #"ztron_teleporter_taken");
  level utility::flag_set("ztron_round_spawning");
  level utility::flag_clear("ztron_round_over");
  level notify(#"hash_6f84e921f58a1be9");
  level.ztron.var_e07e459726c5c945[level.ztron.roundnumber] = 0;
  level.ztron.var_bf75d0efde65793 = 0;
  var_784e036b356329cd = function_47d33e24c034668(level.ztron.currentarena);
  level.ztron.var_ce1978f284e95152 = var_784e036b356329cd;
  level.ztron.var_501b246c862a128e = 0;
  level.ztron.var_91517987ca332e2a = var_784e036b356329cd;
  level thread function_797fed96129b33a6();
  level notify(#"hash_37d3f74f5fcde156");
  var_84e9c31fbaa384af = level.ztron.var_9b6f9b0f3846ad94.var_84e9c31fbaa384af + 12;
  level thread function_3b188500516e4b48(var_84e9c31fbaa384af);
  level.ztron.var_51b2b203836e3a1d = 9999;
  var_8e8a4ebb0ea7ad93 = function_dc88264180fc0c8c();
  level function_cf7ae9686773f14d(var_8e8a4ebb0ea7ad93);
  level thread function_e57630bd095d94c8("top");
  level thread function_e57630bd095d94c8("left");
  level thread function_e57630bd095d94c8("bottom");
  level thread function_e57630bd095d94c8("right");
  level waittill(#"blitz_threshold_reached");
  level utility::flag_clear("ztron_round_spawning");
  wait 8;
  level notify(#"hash_6f84e921f58a1be9");
}

function function_cf7ae9686773f14d(var_9b2a4cb10ebd263a) {
  profilestart();
  level.ztron.var_a7fdc1fffee375f1 = 0;
  var_3697476bd20efe8d = var_9b2a4cb10ebd263a.var_3697476bd20efe8d;
  var_e19d9213bc39473 = var_9b2a4cb10ebd263a.var_e19d9213bc39473;
  probability = 100;

  while(var_3697476bd20efe8d) {
    level thread function_d9ffe4cd3fdf43ae(probability);
    probability -= var_e19d9213bc39473;
    var_3697476bd20efe8d--;
  }

  profilestop();
}

function private function_e57630bd095d94c8(side) {
  level endon(#"ztron_game_is_over", #"ztron_teleporter_taken", #"hash_6f84e921f58a1be9");
  var_77c9ab4e27f4b08b = function_9dc96ef85325c7eb(side);
  waitdelay = 0.15;

  level.ztron.waitdelay = waitdelay;

  while(true) {
    waitframe();

    if(utility::flag("ztron_round_paused") || level.hostmigrationtimer) {
      continue;
    }

    if(level.ztron.var_a7fdc1fffee375f1 &var_77c9ab4e27f4b08b) {
      spot = function_9b7bf2d5c866b74d(side);
      ai = function_bc583ccaf1be1dce(spot, 1);

      if(isDefined(ai)) {
        wait waitdelay;
      }
    }
  }
}

function private function_d9ffe4cd3fdf43ae(probability) {
  level endon(#"ztron_game_is_over", #"ztron_teleporter_taken", #"hash_6f84e921f58a1be9");
  probability = int(clamp(probability, 0, 100));

  if(probability == 0) {
    return;
  }

  var_2129f9dc992dba6e = getdvarint(@ "hash_cb16d4d00466aa91", 5);
  var_34f8738e2021029c = getdvarint(@ "hash_67e37e763abcd557", 12);
  minwaittime = getdvarint(@ "hash_360373bd02a461a8", 1);
  maxwaittime = getdvarint(@ "hash_eb6fbfabaaebbbca", 5);
  var_6be271364e413b83 = undefined;

  while(level utility::flag("ztron_round_spawning")) {
    if(randomint(100) < probability) {
      var_64b9c96a524b09a4 = function_31683be9b388d4dc();

      if(var_64b9c96a524b09a4.size) {
        var_6be271364e413b83 = var_64b9c96a524b09a4[randomint(var_64b9c96a524b09a4.size)];
        level.ztron.var_a7fdc1fffee375f1 |= var_6be271364e413b83;
        var_c1fbb17b40522232 = randomfloatrange(var_2129f9dc992dba6e, var_34f8738e2021029c);
        wait var_c1fbb17b40522232;
        level.ztron.var_a7fdc1fffee375f1 &= ~var_6be271364e413b83;
      }
    }

    wait randomfloatrange(minwaittime, maxwaittime);
  }
}

function private onplayerspawned(params) {
  if(namespace_609fd939f61b7ae1::function_4da200e9b8d58a3c() != 1) {
    return;
  }

  if(level utility::flag("ztron_round_spawning")) {
    if(!isDefined(level.ztron.var_ea94561ca03b6911[level.ztron.roundnumber])) {
      level.ztron.var_ea94561ca03b6911[level.ztron.roundnumber] = 0;
    }

    if(level.ztron.var_ea94561ca03b6911[level.ztron.roundnumber] < 2) {
      level.ztron.var_ea94561ca03b6911[level.ztron.roundnumber]++;
      level.ztron.var_91517987ca332e2a += level.ztron.var_e0421d5e75de6120;
      level.ztron.var_6fa31a82b13f7d9b += level.ztron.var_e0421d5e75de6120;
    }
  }
}

function function_3b188500516e4b48(var_84e9c31fbaa384af) {
  self notify(#"hash_f536bf873ee19fbf");
  self endon(#"hash_f536bf873ee19fbf");
  level endon(#"ztron_game_is_over", #"round_over");

  while(level utility::flag("ztron_round_spawning")) {
    level.ztron.var_9b6f9b0f3846ad94.var_f3d2bdcb7cafb15b = var_84e9c31fbaa384af + level.players.size * level.ztron.var_9b6f9b0f3846ad94.var_ae48c1fd2b6e2299;
    wait 5;
  }
}

function function_e087402e224a96c() {
  self notify(#"hash_43f129aab1725bb8");
  self endon(#"hash_43f129aab1725bb8");
  level endon(#"ztron_game_is_over", #"round_over", #"hash_434de0b04a444a0");
  function_b26dfae9b110de65();

  while(level utility::flag("ztron_round_spawning")) {
    waitframe();
  }

  level.ztron.var_91517987ca332e2a = level.ztron.zombies.size;
  level thread function_bf1d1ae5d9863498();
}

function function_b26dfae9b110de65() {
  level.ztron.var_91517987ca332e2a = 0;
  setomnvar("ui_ztron_remaining_enemy_count", level.ztron.var_91517987ca332e2a);
}

function on_ai_killed(params) {
  if(!isDefined(level.ztron.var_91517987ca332e2a)) {
    level.ztron.var_91517987ca332e2a = 0;
  }

  if(!isDefined(level.ztron.var_bf75d0efde65793)) {
    level.ztron.var_bf75d0efde65793 = 0;
  }

  if(namespace_609fd939f61b7ae1::function_4da200e9b8d58a3c() == 1) {
    level.ztron.var_bf75d0efde65793++;

    if(level.ztron.var_184776ed83bf49a1 > 0) {
      level.ztron.var_184776ed83bf49a1--;
    }

    level.ztron.var_91517987ca332e2a--;

    if(level.ztron.var_91517987ca332e2a < 0) {
      level.ztron.var_91517987ca332e2a = 0;
    }

    if(!level utility::flag("ztron_round_spawning")) {
      if(level.ztron.var_91517987ca332e2a > level.ztron.zombies.size) {
        level.ztron.var_91517987ca332e2a = level.ztron.zombies.size;
      }
    }

    if(level.ztron.var_821569a51a0437ae) {
      if(!isDefined(level.ztron.var_ce1978f284e95152)) {
        level.ztron.var_ce1978f284e95152 = 0;
      }

      if(!level.ztron.var_501b246c862a128e && level.ztron.var_ce1978f284e95152 > 0) {
        level.ztron.var_ce1978f284e95152--;

        if(level.ztron.var_ce1978f284e95152 <= 0) {
          level.ztron.var_501b246c862a128e = 1;
          level notify(#"blitz_threshold_reached");

          if(level.ztron.var_88b879586dee302f < level.ztron.var_c5d5ecce60380726.size) {
            namespace_652a29c8f9370278::function_be8fbd1178946a9(level.ztron.var_c5d5ecce60380726[level.ztron.var_88b879586dee302f]);
            level.ztron.var_88b879586dee302f++;
          }
        }
      }
    }
  }
}

function function_797fed96129b33a6() {
  self notify(#"hash_4906b1e83f4f6712");
  self endon(#"hash_4906b1e83f4f6712");
  level endon(#"ztron_game_is_over", #"round_over", #"hash_434de0b04a444a0");

  while(true) {
    if(level utility::flag("ztron_round_paused")) {
      setomnvar("ui_ztron_remaining_enemy_count", 0);
      waitframe();
      continue;
    }

    if(level utility::flag("ztron_round_spawning") == 0 || !isDefined(level.ztron.var_91517987ca332e2a)) {
      level.ztron.var_91517987ca332e2a = level.ztron.zombies.size;
    } else if(level.ztron.zombies.size > level.ztron.var_91517987ca332e2a) {
      level.ztron.var_91517987ca332e2a = level.ztron.zombies.size;
    }

    remainingcount = level.ztron.var_91517987ca332e2a;

    if(level.ztron.var_821569a51a0437ae) {
      remainingcount = level.ztron.var_ce1978f284e95152;
    }

    setomnvar("ui_ztron_remaining_enemy_count", int(max(remainingcount, 0)));
    waitframe();
  }
}

function function_bf1d1ae5d9863498() {
  self notify(#"hash_35ee417d7e714272");
  self endon(#"hash_35ee417d7e714272");
  level endon(#"ztron_game_is_over", #"round_over", #"hash_434de0b04a444a0");
  level thread function_797fed96129b33a6();
  var_b742c3b020da2103 = 120;

  while(true) {
    if(level.ztron.var_91517987ca332e2a <= 0) {
      var_b742c3b020da2103--;
    }

    if(level.ztron.var_91517987ca332e2a > 0 || var_b742c3b020da2103 > 0) {
      waitframe();
      continue;
    }

    break;
  }

  function_b26dfae9b110de65();
  level notify(#"hash_434de0b04a444a0");
}

function function_3a59352403d79a80() {
  self notify(#"hash_7de807be52439df4");
  self endon(#"hash_7de807be52439df4");
  level endon(#"ztron_game_is_over", #"round_over", #"hash_54d22cbc6baa8cf8");

  while(level.ztron.var_6fa31a82b13f7d9b > 0) {
    waitframe();
  }

  level notify(#"hash_54d22cbc6baa8cf8");
}

function private function_e50ffe943a15b3e0(side) {
  level endon(#"ztron_game_is_over", #"round_over", #"hash_54d22cbc6baa8cf8");
  var_77c9ab4e27f4b08b = function_9dc96ef85325c7eb(side);
  waitdelay = 0.35;
  waitdelay -= (level.players.size - 1) * 0.05;
  waitdelay = clamp(waitdelay, 0.2, 0.35);

  level.ztron.waitdelay = waitdelay;

  while(level utility::flag("ztron_round_spawning")) {
    waitframe();

    if(level utility::flag("ztron_round_paused") || level.hostmigrationtimer) {
      continue;
    }

    if(level.ztron.var_a7fdc1fffee375f1 &var_77c9ab4e27f4b08b && level.ztron.var_6fa31a82b13f7d9b > 0) {
      spot = function_9b7bf2d5c866b74d(side);
      ai = function_bc583ccaf1be1dce(spot, 1);

      if(isDefined(ai)) {
        level.ztron.var_6fa31a82b13f7d9b--;
        wait waitdelay;
      }
    }
  }
}

function function_a66946f774c9cea4() {
  self notify(#"hash_58cffce9862bfbe4");
  self endon(#"hash_58cffce9862bfbe4");
  level endon(#"ztron_game_is_over", #"round_over");
  level utility::flag_set("ztron_round_spawning");
  level utility::flag_clear("ztron_round_over");
  var_7bba100713a27675 = (level.players.size - 1) * level.ztron.var_e0421d5e75de6120;
  level.ztron.var_bf75d0efde65793 = 0;

  if(!isDefined(level.ztron.var_91517987ca332e2a)) {
    level.ztron.var_91517987ca332e2a = 0;
  }

  level.ztron.var_6fa31a82b13f7d9b = level.ztron.var_e1fe5ec6a6e36bb7 + level.ztron.roundnumber * 10 + var_7bba100713a27675;
  var_edea1b5e99e2156a = level.ztron.var_f3a1a68100ae3b6c + var_7bba100713a27675;

  if(level.ztron.var_6fa31a82b13f7d9b > var_edea1b5e99e2156a) {
    level.ztron.var_6fa31a82b13f7d9b = var_edea1b5e99e2156a;
    level.ztron.var_ea55d63fdfb9014d = 1;
  }

  level.ztron.var_91517987ca332e2a = level.ztron.var_6fa31a82b13f7d9b;
  level.ztron.var_e07e459726c5c945[level.ztron.roundnumber] = 0;

  if(isDefined(level.ztron.var_aa9e2c7ca33bc903)) {
    level thread[[level.ztron.var_aa9e2c7ca33bc903]]();
  }

  level thread function_bf1d1ae5d9863498();
  level thread function_3a59352403d79a80();
  var_19e466ad77855bb5 = 1;

  if(utility::flag("ztron_challenge_round_spawning")) {
    level waittill(#"ztron_challenge_round_spawning");
    var_19e466ad77855bb5 = level.ztron.var_34443329fc6f108f > 0;
  }

  level notify(#"hash_37d3f74f5fcde156");

  if(var_19e466ad77855bb5) {
    var_84e9c31fbaa384af = level.ztron.var_9b6f9b0f3846ad94.var_84e9c31fbaa384af;

    if(getdvarint(@ "hash_14eebd6257ff6543", 0) != 0) {
      var_84e9c31fbaa384af = getdvarint(@ "hash_14eebd6257ff6543", 0);
    }

    level thread function_3b188500516e4b48(var_84e9c31fbaa384af);

    if(getdvarint(@ "hash_b00af5d191b02721", 0) == 1) {
      level thread function_3f8628858a7d6f76();
    }

    var_8e8a4ebb0ea7ad93 = function_dc88264180fc0c8c();
    level function_b571858e87ed5ad1(var_8e8a4ebb0ea7ad93);
    level thread function_e50ffe943a15b3e0("left");
    level thread function_e50ffe943a15b3e0("right");
    level thread function_e50ffe943a15b3e0("top");
    level thread function_e50ffe943a15b3e0("bottom");
    level waittill(#"hash_54d22cbc6baa8cf8");
  }

  level utility::flag_clear("ztron_round_spawning");
  wait 1;
}

function function_3f8628858a7d6f76() {
  self notify(#"hash_d8e4cf12368e5044");
  self endon(#"hash_d8e4cf12368e5044");
  level endon(#"ztron_game_is_over", #"round_over", #"hash_434de0b04a444a0");
  x = 1200;
  y = 1100;

  while(true) {
    var_58bdd987d9009546 = "";

    if(level.ztron.var_a7fdc1fffee375f1 & 1) {
      var_58bdd987d9009546 += " TOP";
    }

    if(level.ztron.var_a7fdc1fffee375f1 & 2) {
      var_58bdd987d9009546 += " LEFT";
    }

    if(level.ztron.var_a7fdc1fffee375f1 & 4) {
      var_58bdd987d9009546 += " RIGHT";
    }

    if(level.ztron.var_a7fdc1fffee375f1 & 8) {
      var_58bdd987d9009546 += " BOTTOM";
    }

    namespace_9b1aa3bb57fcf203::function_7a494955e7b24aa3(x, y, "GATES OPEN: " + var_58bdd987d9009546, (1, 1, 0), level.framedurationseconds, 2);
    waitframe();
  }
}

function function_d2a08bf013133960(params) {
  arenaindex = int(params[0]);

  logstring("<dev string:x466>" + arenaindex);

  if(namespace_609fd939f61b7ae1::function_4da200e9b8d58a3c() == 5) {
    level notify(#"hash_3e3da09425db9a9");
    level waittill(#"return_to_arena_logic");
    waittillframeend();
  }

  if(namespace_609fd939f61b7ae1::function_4da200e9b8d58a3c() == 3) {
    namespace_296243f309bcb5e7::function_cbdc7523e6d1f3b();
    wait 2;
  }

  if(isDefined(arenaindex)) {
    level notify(#"hash_7b2a4bceea03e620");
    thread function_69fe8a9947caddcd(arenaindex);
  }
}

function function_4d16891b99caf058(params) {
  function_6fc50167bb958c08();
}

function function_89a76c386a5f75a9(params) {
  namespace_52aba2f352ef9408::function_9fc51a12002e4f4f();
}

function function_1caa69b7d41dd460(params) {
  zombies = getaiarray(level.players[0].team);

  foreach(zombie in zombies) {
    zombie kill();
    waitframe();
  }
}

function function_bb7fbafd7891a010(params) {
  if(!isDefined(level.ztron.var_9b6f9b0f3846ad94)) {
    return;
  }

  if(isDefined(level.ztron.var_9b6f9b0f3846ad94.exits)) {
    foreach(var_8b505dfd5893c537 in level.ztron.var_9b6f9b0f3846ad94.exits) {
      if(isDefined(var_8b505dfd5893c537.var_8dbd63b14b4b0b40)) {
        var_8b505dfd5893c537 notify(#"trigger", level.players[0]);
        return;
      }
    }
  }

  if(isDefined(level.ztron.var_9b6f9b0f3846ad94.var_aeb6275702bb090a)) {
    if(!level.ztron.var_9b6f9b0f3846ad94.var_aeb6275702bb090a function_b0b72d20769d0233()) {
      return;
    }

    level notify(#"ztron_teleporter_taken");
    return;
  }

  if(isDefined(level.ztron.var_8a9067aa4cd65369)) {
    if(isDefined(level.ztron.var_8a9067aa4cd65369.exit)) {
      level.ztron.var_8a9067aa4cd65369.exit notify(#"trigger", level.players[0]);
      return;
    }

    level.ztron.var_8a9067aa4cd65369 notify(#"room_done");
    return;
  }
}

function function_ac7ee3673d6e340d() {
  devgui::function_9082edeb5db93280("<dev string:x499>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x4a8>", "<dev string:x4b9>", &function_89a76c386a5f75a9);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x4d6>", "<dev string:x4f0>", &function_1caa69b7d41dd460);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x512>", "<dev string:x523>", &function_bb7fbafd7891a010);
  function_8651e57d26929263();
  devgui::function_77df7fe7dd273e10();
  devgui::function_9082edeb5db93280("<dev string:x542>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x561>", "<dev string:x577>", &function_7ae8a1d0b4ac4e8a);
  devgui::function_cd4e263c1f3018ae("<dev string:x583>", "<dev string:x58e>", &function_1699487b66f13fb);
  devgui::function_cd4e263c1f3018ae("<dev string:x598>", "<dev string:x5a3>", &function_1699487b66f13fb);
  devgui::function_cd4e263c1f3018ae("<dev string:x5ae>", "<dev string:x5b8>", &function_1699487b66f13fb);
  devgui::function_cd4e263c1f3018ae("<dev string:x5c1>", "<dev string:x5cb>", &function_1699487b66f13fb);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x5d5>", "<dev string:x5eb>", &function_71d4257f72febccb);
  devgui::function_77df7fe7dd273e10();
}

function function_8651e57d26929263() {
  devgui::function_502a7d5e4d9dfa5b("<dev string:x5f8>", "<dev string:x607>", &namespace_8fc6e0acc4895634::function_a4b506ada2fe0fa);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x61a>", "<dev string:x630>", &namespace_8fc6e0acc4895634::function_fc41e0ebb3d095e0);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x641>", "<dev string:x655>", &namespace_8fc6e0acc4895634::function_675c8a21648c7594);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x66c>", "<dev string:x67d>", &namespace_8fc6e0acc4895634::function_c720c9435a214f37);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x692>", "<dev string:x6ab>", &namespace_8fc6e0acc4895634::function_980d15ef3eef7806);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x6c8>", "<dev string:x6dc>", &namespace_8fc6e0acc4895634::function_220aca08eca88b73);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x6f3>", "<dev string:x701>", &namespace_8fc6e0acc4895634::function_29ebea46756ec75d);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x713>", "<dev string:x726>", &namespace_8fc6e0acc4895634::function_a3e3088937e15e65);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x73d>", "<dev string:x74d>", &namespace_8fc6e0acc4895634::function_f12c8c67ef2d8498);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x761>", "<dev string:x771>", &namespace_8fc6e0acc4895634::function_71e123b58aaef93);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x785>", "<dev string:x795>", &namespace_8fc6e0acc4895634::function_c3784b90b971a290);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x7a9>", "<dev string:x7ba>", &namespace_8fc6e0acc4895634::function_aec715fe33ce0ab5);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x7ce>", "<dev string:x7e0>", &namespace_8fc6e0acc4895634::function_573fd08655d82a6f);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x7f6>", "<dev string:x814>", &namespace_8fc6e0acc4895634::function_bae82969d2609056);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x830>", "<dev string:x846>", &namespace_8fc6e0acc4895634::function_4db8a748fec7621);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x85f>", "<dev string:x877>", &namespace_8fc6e0acc4895634::function_988823c8d38b4092);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x893>", "<dev string:x8a6>", &namespace_8fc6e0acc4895634::function_f6829485a195d047);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x8bd>", "<dev string:x8cb>", &namespace_8fc6e0acc4895634::function_1ddcbe07906a45e9);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x8dd>", "<dev string:x8ef>", &namespace_8fc6e0acc4895634::function_ed976f621141163b);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x905>", "<dev string:x91b>", &namespace_8fc6e0acc4895634::function_80346e4f17c8e2d9);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x935>", "<dev string:x947>", &namespace_8fc6e0acc4895634::function_abee33e58dda2fae);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x95d>", "<dev string:x972>", &namespace_8fc6e0acc4895634::function_8f98d51dd657bd1d);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x98b>", "<dev string:x9a1>", &namespace_8fc6e0acc4895634::function_a9327eb83e0ed759);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x9bb>", "<dev string:x9cf>", &namespace_8fc6e0acc4895634::function_3105731cf6762f5b);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x9e3>", "<dev string:x9f3>", &namespace_8fc6e0acc4895634::function_305869585821ae17);
}

function function_71d4257f72febccb() {
  challenge = namespace_e1711960173e16b5::function_d013ebdd9c2ce720(level.ztron.var_9b6f9b0f3846ad94.name);

  if(isDefined(challenge)) {
    challenge.istriggered = 0;
  }

  level thread function_69fe8a9947caddcd(level.ztron.currentarena);
}

function function_1699487b66f13fb(params) {
  amount = int(params[0]);
  var_84e9c31fbaa384af = getdvarint(@ "hash_14eebd6257ff6543", 0);

  if(var_84e9c31fbaa384af == 0) {
    var_84e9c31fbaa384af = level.ztron.var_9b6f9b0f3846ad94.var_84e9c31fbaa384af;
  }

  var_84e9c31fbaa384af = int(clamp(var_84e9c31fbaa384af + amount, 0, 80));
  setDvar(@ "hash_14eebd6257ff6543", var_84e9c31fbaa384af);
}

function function_7ae8a1d0b4ac4e8a() {
  if(level.ztron.dev.var_7ae8a1d0b4ac4e8a) {
    level.ztron.dev.var_7ae8a1d0b4ac4e8a = 0;
    level notify(#"hash_fc7f711ce07b462a");
    return;
  }

  level.ztron.dev.var_7ae8a1d0b4ac4e8a = 1;
  level thread function_ec61e48c4c2a98ce();
}

function function_ec61e48c4c2a98ce() {
  self notify(#"hash_6ff57f124d3bebbf");
  self endon(#"hash_6ff57f124d3bebbf");
  level endon(#"ztron_game_is_over", #"hash_fc7f711ce07b462a");

  while(true) {
    if(isDefined(level.ztron.var_9b6f9b0f3846ad94) && namespace_609fd939f61b7ae1::function_4da200e9b8d58a3c() == 1) {
      var_84e9c31fbaa384af = getdvarint(@ "hash_14eebd6257ff6543", 0);

      if(var_84e9c31fbaa384af == 0) {
        var_84e9c31fbaa384af = level.ztron.var_9b6f9b0f3846ad94.var_84e9c31fbaa384af;
      }

      namespace_9b1aa3bb57fcf203::function_7a494955e7b24aa3(1400, 50, "<dev string:xa07>" + var_84e9c31fbaa384af + "<dev string:xa15>" + level.ztron.var_9b6f9b0f3846ad94.var_ae48c1fd2b6e2299, (1, 1, 0), level.framedurationseconds, 3);
      namespace_9b1aa3bb57fcf203::function_7a494955e7b24aa3(1400, 80, "<dev string:xa2d>" + level.ztron.zombies.size, (1, 1, 0), level.framedurationseconds, 3);
    }

    waitframe();
  }
}

# /