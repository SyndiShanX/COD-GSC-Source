/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3e48ed23bd5dcb8f.gsc
**********************************************/

#using script_4f9ce8d249a99f4a;
#using scripts\common\ai\ai_spawn_director;
#using scripts\common\devgui;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\hud_util;

#namespace namespace_545777b9d4ec3e74;

function private autoexec __init__system__() {
  system::register(#"hash_189df0c370dbb427", #"ai_spawn_director", undefined, &function_fb9090288d4068af);
}

function private function_fb9090288d4068af() {
  if(!aispawndirectorisenabled()) {
    return;
  }

  if(!level.var_bb86f77304f193c4.var_5ee972fa2341f03f) {
    return;
  }

  level thread init_devgui();

  var_b079f8b880b9022c = getDvar(@ "hash_8e319061a6442c81", "");

  switch (var_b079f8b880b9022c) {
    case #"hash_7a79227b6abedfe7":
    case #"hash_df2acf14444d46fe":
    case #"hash_df2ad114444d4a24":
    case #"hash_df2ad214444d4bb7":
    case #"hash_df2ad414444d4edd":
      function_5f5590339ab1f600(var_b079f8b880b9022c);
      return;
  }

  thread function_9dc705bc690cae2e();
}

function init_devgui() {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_cd4e263c1f3018ae("<dev string:x3a>", "<dev string:x3c>" + "<dev string:x58>", &function_9b8e9d79542914a6);
  devgui::function_cd4e263c1f3018ae("<dev string:x6a>", "<dev string:x3c>" + "<dev string:x6c>", &function_9b8e9d79542914a6);
  devgui::function_cd4e263c1f3018ae("<dev string:x7e>", "<dev string:x3c>" + "<dev string:x80>", &function_9b8e9d79542914a6);
  devgui::function_cd4e263c1f3018ae("<dev string:x92>", "<dev string:x3c>" + "<dev string:x94>", &function_9b8e9d79542914a6);
  devgui::function_cd4e263c1f3018ae("<dev string:xa6>", "<dev string:x3c>" + "<dev string:xae>", &function_9b8e9d79542914a6);
  devgui::function_77df7fe7dd273e10();
}

function function_9b8e9d79542914a6(params) {
  stage = params[0];
  function_5f5590339ab1f600(stage);
}

function function_9dc705bc690cae2e() {
  var_f95c4f17410a01c = getdvarint(@ "hash_612ea7e770b918fa", 0);
  var_912506f104be98bc = getdvarfloat(@ "hash_dbc5cf7f81c9c9aa", 0.15);
  var_94c1967750a42abb = getdvarfloat(@ "hash_a6fb7440646cafb7", 0.25);
  var_bf6814be1554a22a = getdvarfloat(@ "hash_3af3339ce8549a58", 0.25);
  assert(var_912506f104be98bc + var_94c1967750a42abb + var_bf6814be1554a22a < 1, "<dev string:xc1>");
  var_eacf89230de1a270 = var_f95c4f17410a01c * var_912506f104be98bc;
  var_25ab17462b418f1b = var_f95c4f17410a01c * var_94c1967750a42abb;
  var_391d8b83e1ed7f6e = var_f95c4f17410a01c * var_bf6814be1554a22a;
  var_d3c8a0d015c6a059 = var_f95c4f17410a01c - var_eacf89230de1a270 + var_25ab17462b418f1b + var_391d8b83e1ed7f6e;
  utility::flag_wait("ob_systems_init_complete");
  function_5f5590339ab1f600("ob_ambient_stage1");
  wait var_eacf89230de1a270;
  function_5f5590339ab1f600("ob_ambient_stage2");
  wait var_25ab17462b418f1b;
  function_5f5590339ab1f600("ob_ambient_stage3");
  wait var_391d8b83e1ed7f6e;
  function_5f5590339ab1f600("ob_ambient_stage4");
  wait var_d3c8a0d015c6a059;
  function_41a81b981dbf87e2();
}

function function_41a81b981dbf87e2() {
  function_5f5590339ab1f600("ob_ambient_endgame");
  function_a25acb62ddab20e2("ob_zombie_ambient", 1);
  function_a25acb62ddab20e2("ob_zombie_encounter_dense", 1);
  function_a25acb62ddab20e2("ob_merc_ambient_dynamic", 0);
  zones = function_439821f7c1510694();

  foreach(zone in zones) {
    if(getdvarint(@ "hash_466d098eed7d3d9f", 0)) {
      subzones = function_6978793539ff1cb4(zone.zoneindex);

      foreach(subzone in subzones) {
        if(!subzone.var_20d6d0656474ee79) {
          function_5866063fb64cf1a9(zone.zoneindex, subzone.subzoneindex, "ob_merc_ambient_dynamic", 0);
        }
      }

      continue;
    }

    function_2a814d41ec6b9609(zone.zoneindex, "ob_merc_ambient_dynamic", 0);
  }

  ai_spawn_director::function_ae3cb26bc2f24781(0, 1);
  ai_spawn_director::function_30967cc65fd6cba3(1);
}

function function_5f5590339ab1f600(stage) {
  level thread function_ee0f25c9b043712(stage);
  function_fe563686405f6897(stage);
  function_a25acb62ddab20e2(stage, 1);
  function_76df1ff243dfb9f4();
}

function private function_76df1ff243dfb9f4() {
  if(getdvarint(@ "hash_c2256bc76ef6417d", 0)) {
    return;
  }

  foreach(player in level.players) {
    player thread function_28b850bde5cf7dc();
    waitframe();
  }
}

function private function_28b850bde5cf7dc() {
  self endon(#"death");
  var_d3040c76784053e8 = gettime() + utility::function_4b74c15943231980(20);

  while(gettime() < var_d3040c76784053e8) {
    if(!player::isaliveandnotinlaststand(self)) {
      return;
    }

    if(self isvehicleactive()) {
      wait 1;
      continue;
    }

    spawnpos = getclosestpointonnavmesh(self.origin);

    if(isDefined(spawnpos) && distancesquared(spawnpos, self.origin) < squared(250)) {
      requestid = ai_spawn_director::spawn_request(%"hash_3f4915457331c151", self.origin, 600, 1, 1, 0, 0);

      if(!isDefined(requestid)) {
        wait 1;
        continue;
      }

      function_1a9d724a960fa19d(requestid, "ob_zombie_ambient", 1);
      function_1a9d724a960fa19d(requestid, "ob_zombie_encounter_dense", 1);
      return;
    }

    wait 1;
  }
}

function private function_ee0f25c9b043712(stage) {
  var_54b9630e32f3f591 = undefined;
  var_a467f0b84071bae8 = undefined;

  switch (stage) {
    case #"hash_df2ad414444d4edd":
      break;
    case #"hash_df2ad114444d4a24":
      var_54b9630e32f3f591 = % "sat_cradle_ambient_stage_flash";
      break;
    case #"hash_df2ad214444d4bb7":
      var_54b9630e32f3f591 = % "sat_cradle_ambient_stage_flash";
      var_a467f0b84071bae8 = % "sat_cradle_ambient_stage3";
      break;
    case #"hash_df2acf14444d46fe":
      var_a467f0b84071bae8 = % "sat_cradle_ambient_stage4";
      break;
    case #"hash_7a79227b6abedfe7":
      break;
    default:
      break;
  }

  if(isDefined(var_54b9630e32f3f591)) {
    pbgpostfxbundlestart(#"all", var_54b9630e32f3f591);
    wait 0.1;
  }

  if(isDefined(var_a467f0b84071bae8)) {
    pbgpostfxbundlestart(#"all", var_a467f0b84071bae8);
  }
}

function private function_fe563686405f6897(stage) {
  var_3d5b45f716852725 = undefined;

  switch (stage) {
    case #"hash_df2ad414444d4edd":
      break;
    case #"hash_df2ad114444d4a24":
      var_3d5b45f716852725 = #"hash_b81b37c7780a53aa";
      break;
    case #"hash_df2ad214444d4bb7":
      var_3d5b45f716852725 = #"hash_b81b38c7780a555d";
      break;
    case #"hash_df2acf14444d46fe":
      var_3d5b45f716852725 = #"hash_b81b31c7780a4978";
      break;
    case #"hash_7a79227b6abedfe7":
      break;
    default:
      break;
  }

  if(isDefined(var_3d5b45f716852725)) {
    hud_util::showsplashtoall(var_3d5b45f716852725);
  }
}