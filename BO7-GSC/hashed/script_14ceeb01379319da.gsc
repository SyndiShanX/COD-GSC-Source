/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_14ceeb01379319da.gsc
**********************************************/

#using scripts\mp\br\gametypes\br_infils_common.gsc;
#using scripts\mp\br\gametypes\br_public.gsc;
#using script_353e34c229ca1589;
#using scripts\mp\br\gametypes\br_c130.gsc;
#using scripts\common\devgui;
#using scripts\common\scene;
#using scripts\common\utility;
#using scripts\mp\compass;
#using scripts\mp\flags;

#namespace namespace_1c614c97369e0819;

function autoexec main() {
  if(getdvarint(@ "hash_a9df41b469b5dbe2", 1) <= 0) {
    return;
  }

  utility::registersharedfunc(#"hash_a771d628a6c9e042", #"hash_823c0f506a4fe9b9", &function_7ca2cc336dac0cf0);
  init();

  level thread debug_init();
}

function private init() {
  level.br_destruction_scenario = function_10f98d677bcaef4f();

  if(!isDefined(level.br_destruction_scenario)) {
    return;
  }

  function_47c1b4dc2a7a6389();
  scenario = function_7c6bd9db860afa92();
  function_accd4d19aa850fb1(scenario);
  thread function_988168357fe5ed07(scenario);
  function_2e56b4d2a31d82fa(scenario);
}

function function_10f98d677bcaef4f() {
  scriptbundle = game_utility_mp::function_cb7ed8e67866f9d0("brdestructionscenarios_list");

  if(!isDefined(scriptbundle)) {
    return;
  }

  if(scriptbundle.var_1e3ccc8dc31d1aa5.size < 1) {
    return;
  }

  var_f4ca69eb8d4c12ca = scriptbundle.var_1e3ccc8dc31d1aa5[0].destructionscenario;
  var_9da79ce423baf77a = getDvar(@ "hash_12debc3ddf3a6d17", "");

  if(var_9da79ce423baf77a != "") {
    var_f4ca69eb8d4c12ca = hashcat(%"hash_7fa0abbafe544979", var_9da79ce423baf77a);
  }

  var_a06764e77a57c3d1 = getscriptbundle(var_f4ca69eb8d4c12ca);
  assert(isDefined(var_a06764e77a57c3d1), "<dev string:x24>" + var_f4ca69eb8d4c12ca + "<dev string:x43>");
  return {
    #var_9f5746f82ead2ec9: var_a06764e77a57c3d1
  };
}

function function_8fb272f7c79ddd64(origin, var_bfe2d1f3b2c7b7bb, var_1ca78b28945ad63d) {
  var_4bb347b254be2a35 = level.br_destruction_scenario.var_4bb347b254be2a35;

  if(!isDefined(var_4bb347b254be2a35)) {
    return;
  }

  if(var_4bb347b254be2a35.name != var_bfe2d1f3b2c7b7bb) {
    return 0;
  }

  if(isDefined(var_1ca78b28945ad63d) && isDefined(var_4bb347b254be2a35.destructionstate.state) && var_1ca78b28945ad63d != var_4bb347b254be2a35.destructionstate.state) {
    return 0;
  }

  isinareaswap = function_37bea690ca7f846d(origin, var_bfe2d1f3b2c7b7bb, var_4bb347b254be2a35.defaultstate);
  return isinareaswap;
}

function private function_7ca2cc336dac0cf0(poiname) {
  var_85c1736fc74c4be1 = level.br_destruction_scenario.var_4bb347b254be2a35.var_85c1736fc74c4be1;

  if(!var_85c1736fc74c4be1 || var_85c1736fc74c4be1.size == 0) {
    return false;
  }

  foreach(var_ed7d00a62d697245 in var_85c1736fc74c4be1) {
    var_3a552db7a0f65d25 = getscriptbundle(var_ed7d00a62d697245.var_a06740239ae5a7bb);
    targetname = var_3a552db7a0f65d25.targetpoi;

    if(targetname == poiname) {
      return true;
    }
  }

  return false;
}

function private function_47c1b4dc2a7a6389() {
  validoverrides = function_ffbc4eec067bef85();

  if(validoverrides.size <= 0) {
    return;
  }

  var_d90c21c892d0495e = [];

  foreach(index, scenario in level.br_destruction_scenario.var_9f5746f82ead2ec9.scenarios) {
    scenario.scenarioname = tolower(scenario.scenarioname);
    scenario.weight = 0;
    var_d90c21c892d0495e[scenario.scenarioname] = index;
  }

  foreach(validoverride in validoverrides) {
    var_a08796ae21693960 = var_d90c21c892d0495e[validoverride.scenarioname];
    level.br_destruction_scenario.var_9f5746f82ead2ec9.scenarios[var_a08796ae21693960].weight = validoverride.weight;
  }
}

function private function_ffbc4eec067bef85() {
  weightoverrides = getDvar(@ "hash_d8db6ac022cc3906", "");
  var_ce01f009b883ba6c = strtok(weightoverrides, ",");
  validoverrides = [];

  foreach(pair in var_ce01f009b883ba6c) {
    pairarray = strtok(pair, " ");

    if(pairarray.size > 1 && isstring(pairarray[0])) {
      validoverride = spawnStruct();
      validoverride.scenarioname = tolower(pairarray[0]);
      validoverride.weight = int(pairarray[1]);
      validoverrides[validoverrides.size] = validoverride;
      continue;
    }

    assertmsg("<dev string:x50>" + getxhashsourcename(@ "hash_d8db6ac022cc3906") + "<dev string:x59>" + pair + "<dev string:x68>");
  }

  return validoverrides;
}

function private function_7c6bd9db860afa92() {
  totalweight = 0;

  foreach(index, scenario in level.br_destruction_scenario.var_9f5746f82ead2ec9.scenarios) {
    totalweight += scenario.weight;
    scenario.index = index;
  }

  choosenweight = randomfloat(totalweight);
  cumulativeweight = 0;

  foreach(scenario in level.br_destruction_scenario.var_9f5746f82ead2ec9.scenarios) {
    cumulativeweight += scenario.weight;

    if(cumulativeweight > choosenweight) {
      return scenario;
    }
  }
}

function private function_accd4d19aa850fb1(scenario) {
  level.br_destruction_scenario.var_4bb347b254be2a35 = scenario;
  setomnvar("ui_br_destruction_scenario_selected_index", scenario.index + 1);
}

function private function_988168357fe5ed07(scenario) {
  level endon(#"game_ended");

  if(!isDefined(scenario)) {
    return;
  }

  if(isDefined(scenario.scenename)) {
    scenario.scene = function_cd122ee37a0fbcbb(scenario.scenename);
  }

  if(scenario.var_b26cff4d28f13870) {
    game["dialog"][scenario.var_b26cff4d28f13870] = scenario.var_b26cff4d28f13870;
    game["dialog_prefix"][scenario.var_b26cff4d28f13870] = scenario.var_11e50d3a797dbeec;
  }

  if(!scenario.debugplay) {
    flags::function_2f3408423ccc9b2e("prematch_done");
  }

  function_907d333eda98c00b(scenario);

  if(scenario.debugplay) {
    waitframe();
  } else {
    flags::gameflagwait("prematch_fade_done");
  }

  thread function_260c7f92658e3b8b(scenario);
  function_c256434a9a75a409(scenario);
  thread function_10094e36961b0e90(scenario);
  thread function_670158f14beb8ce8(scenario);
  thread function_bb7349c5fc046a7a(scenario);
  function_a2a8841886bc452f(scenario);
}

function private function_cd122ee37a0fbcbb(scenename) {
  scene = spawnStruct();
  scene scene::set_scriptbundle(scenename);
  scene scene::function_a44b4d616d61172d(1);
  return scene;
}

function private function_907d333eda98c00b(scenario) {
  if(isDefined(scenario.flyinstate)) {
    setareaswaphint(scenario.name, scenario.flyinstate);
  }

  if(isDefined(scenario.var_867cd596a2640a9)) {
    compass::setupminimap(scenario.var_867cd596a2640a9);
  }
}

function private function_260c7f92658e3b8b(scenario) {
  if(isDefined(scenario.defaultstate)) {
    utility::clean_area_swap_state(scenario.name, scenario.defaultstate);
  }

  if(isDefined(scenario.flyinstate)) {
    setareaswapstate(scenario.name, scenario.flyinstate);
  }

  waitframe();

  if(isDefined(scenario.scene)) {
    scenario.scene scene::pre_stream();
    scenario.scene scene::init();
    scenario.scene scene::function_c3c55ba95cf75724(1);
  }

  if(isDefined(scenario.destructionstate.state)) {
    setareaswaphint(scenario.name, scenario.destructionstate.state);
  }
}

function private function_c256434a9a75a409(scenario) {
  if(scenario.debugplay) {
    waitframe();
    waitframe();
    return;
  }

  if(isDefined(level.br_ac130)) {
    msg = utility::waittill_any_ents_return(level, "infil_animatic", level.br_ac130, "start_moving");
  } else {
    flags::gameflagwait("infil_animatic_complete");
  }

  switch (msg ?? "") {
    case #"hash_6f46b18d51d2c1e":
      duration = br_infils_common::function_939f0d1a2134fe0e() + br_c130::function_1a0e2af4b3229059();
      break;
    case #"hash_362b0b988997a926":
      duration = br_c130::function_1a0e2af4b3229059();
      break;
    default:
      duration = 0;
      break;
  }

  waittime = duration - scenario.var_4b75af02b331b63f;

  if(waittime > 0) {
    wait waittime;
  }
}

function private function_10094e36961b0e90(scenario) {
  if(!isDefined(scenario.scene)) {
    return;
  }

  scenario.scene thread scene::play();
  level thread function_cf76abe168b4586a(scenario);
}

function private function_a2a8841886bc452f(scenario) {
  wait scenario.destructionstate.delay;

  if(isDefined(scenario.destructionstate.state)) {
    setareaswapstate(scenario.name, scenario.destructionstate.state);
  }

  waittime = getdvarint(@ "hash_c83d487ec3dec085", 2);

  if(waittime > 0) {
    wait waittime;
  }

  if(!isDefined(scenario.scene)) {
    return;
  }

  scenario.scene scene::cleanup();
}

function private function_bb7349c5fc046a7a(scenario) {
  var_b35aa375dee62cc2 = scenario.var_85c1736fc74c4be1;
  startdelay = scenario.debugplay ? 0 : scenario.var_de2e97388a44d0d8;

  if(!isDefined(var_b35aa375dee62cc2)) {
    return;
  }

  utility::callsharedfunc(#"game", #"hash_83813268d7766e3d", var_b35aa375dee62cc2, startdelay);
}

function private function_cf76abe168b4586a(scenario) {
  if(scenario.exploders.size <= 0) {
    return;
  }

  foreach(exploder in scenario.exploders) {
    if(!(isDefined(exploder) && isDefined(exploder.name))) {
      continue;
    }

    if(exploder.delay == 0) {
      thread utility::exploder(exploder.name, level.players);
      continue;
    }

    if(exploder.delay > 0) {
      utility::delaythreadendon(exploder.delay, "game_ended", &utility::exploder, exploder.name, level.players);
    }
  }
}

function private function_670158f14beb8ce8(scenario) {
  if(!isDefined(scenario.var_b26cff4d28f13870)) {
    return;
  }

  if(isDefined(scenario.var_a1db2315f9261b11)) {
    wait scenario.var_a1db2315f9261b11;
  }

  br_public::brleaderdialog(scenario.var_b26cff4d28f13870);
}

function private function_2e56b4d2a31d82fa(scenario) {
  eventparams = ["scenario_name", scenario.scenarioname];
  dlog_recordevent("dlog_event_br_destruction_scenario", eventparams);
}

function debug_init() {
  devgui_init();
}

function devgui_init() {
  if(!isDefined(level.br_destruction_scenario.var_9f5746f82ead2ec9.scenarios)) {
    return;
  }

  level.br_destruction_scenario.var_ecf8c211ca0c4db3 = [];

  foreach(scenario in level.br_destruction_scenario.var_9f5746f82ead2ec9.scenarios) {
    level.br_destruction_scenario.var_ecf8c211ca0c4db3[level.br_destruction_scenario.var_ecf8c211ca0c4db3.size] = scenario;
  }

  function_3083613e027cb227("<dev string:x6a>", &function_eab0266ef93156eb);
}

function function_3083613e027cb227(blockid, callback) {
  devgui::function_9082edeb5db93280("<dev string:x78>" + blockid + "<dev string:x92>");

  for(i = 0; i < level.br_destruction_scenario.var_ecf8c211ca0c4db3.size; i++) {
    scenario = level.br_destruction_scenario.var_ecf8c211ca0c4db3[i];
    devgui::function_cd4e263c1f3018ae(scenario.scenarioname, blockid + "<dev string:x94>" + i, callback);
  }

  devgui::function_77df7fe7dd273e10();
}

function function_eab0266ef93156eb(params) {
  scenario = level.br_destruction_scenario.var_ecf8c211ca0c4db3[int(params[0])];
  scenario.debugplay = 1;

  if(isDefined(scenario.destructionstate.state)) {
    setareaswapstate(scenario.name, scenario.defaultstate);
  }

  utility::callsharedfunc(#"game", #"hash_5a923eb4a3810b51");
  waitframe();
  iprintlnbold("<dev string:x96>" + scenario.scenarioname);
  function_988168357fe5ed07(scenario);
}

# /