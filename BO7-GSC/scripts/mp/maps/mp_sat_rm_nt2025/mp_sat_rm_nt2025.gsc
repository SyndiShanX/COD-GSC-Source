/*****************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\maps\mp_sat_rm_nt2025\mp_sat_rm_nt2025.gsc
*****************************************************************/

#using script_12a881b6c7ad6f5e;
#using script_16ea1b94f0f381b3;
#using script_22f61a68d5c6190b;
#using script_353e34c229ca1589;
#using script_49e4a4c208f44b76;
#using script_56e2519a4d33f9a2;
#using scripts\mp\common\equipment\gas_grenade.gsc;
#using script_7c5632db7555b4f5;
#using script_df8c162c8d4de02;
#using scripts\common\callbacks;
#using scripts\common\scene;
#using scripts\common\scriptable;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\weapon;
#using scripts\mp\compass;
#using scripts\mp\emp_debuff;
#using scripts\mp\equipment;
#using scripts\mp\gamelogic;
#using scripts\mp\load;
#using scripts\mp\maps\mp_sat_rm_nt2025\gen\mp_sat_rm_nt2025_art;
#using scripts\mp\maps\mp_sat_rm_nt2025\mp_sat_rm_nt2025_fx;
#using scripts\mp\maps\mp_sat_rm_nt2025\mp_sat_rm_nt2025_lighting;

#namespace mp_sat_rm_nt2025;

function main() {
  mp_sat_rm_nt2025_art::main();
  namespace_ff78cf67db67d4d7::main();
  namespace_f3b6a6706afacdbd::main();
  load::main();
  level.kill_border_triggers = getEntArray("kill_border_trigger", #targetname);
  level.outofboundstriggers = getEntArray("OutOfBounds", #targetname);
  level.var_750dbf45607817fd = getEntArray("Drone_OutOfBounds", #targetname);
  level.var_f11fa8013d4e241c = getEntArray("VTOL_OutOfBounds", #targetname);
  compass::setupminimap("compass_map_mp_sat_rm_nt2025");
  game["attackers"] = "allies";
  game["defenders"] = "axis";
  game["allies_outfit"] = "urban";
  game["axis_outfit"] = "woodland";
  callback::add(#"game_ended", &on_game_ended);
  callback::add(#"hash_cd794c5c744a7eeb", &function_a4695d1ba575480a);
  function_431ffae9d97d6e98();
  level thread function_10cf0604d38868d2();
}

function function_a4695d1ba575480a(params) {}

function private on_game_ended(params) {
  if(level.var_a4851fe642803397) {
    [[utility::getsharedfunc(#"hash_bb64c53aee1652d8", #"hash_bb64c53aee1652d8")]]("sat_mp_nuketown_end", 6800);
  }
}

function function_23dd2e4f33f2097b() {}

function function_10cf0604d38868d2() {
  level endon(#"game_ended");
  var_4f616ab1921ac8df = game_utility_mp::privatematch();
  var_60dc813d209798d4 = getdvarint(@ "hash_368f1d610a4de2e7", 0);

  var_4f616ab1921ac8df = 1;

  if(!var_4f616ab1921ac8df || var_60dc813d209798d4) {
    return;
  }

  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"easteregg", &function_defedb64c78baa40);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_d3416ac7fd4361f2", &function_548ced1c25f2a929);

  level waittill(#"hash_f2ff4030c52067cd");
  level.var_552873b7abd58eaf = 28;
  scriptable::scriptable_addnotifycallback("head_shot", &function_9e60c03a7d45ad10);
  level thread function_5ad0be552e2d27a9();
  function_5b4105eae0ef5a92();
}

function private function_9e60c03a7d45ad10(e_instance, str_part, str_state, e_player, var_a0da730933ebe81a, var_6b931c745ae749b7) {
  level.var_552873b7abd58eaf--;
  var_6c6163353b11650e = 2;

  if(level.var_552873b7abd58eaf == 0) {
    level notify(#"hash_a705486324787fb7");
    scriptable::function_65c9f35ffd4310f8("head_shot", &function_9e60c03a7d45ad10);
    return;
  }

  iprintlnbold("<dev string:x24>" + level.var_552873b7abd58eaf + "<dev string:x30>");

  wait var_6c6163353b11650e;
  level.var_dc54880b147638d5[e_instance] = undefined;
}

function private function_5ad0be552e2d27a9() {
  level endon(#"game_ended");
  level endon(#"hash_a705486324787fb7");

  if(level.prematchperiodend > 0) {
    level waittill(#"matchStartTimer_done");
  }

  var_59e2c3c693d45fba = gettime();
  var_d751ed2fd1424209 = 0;
  var_575af62f0df0ed85 = getdvarint(@ "hash_3809fb9f40612a21", 120);

  if(var_575af62f0df0ed85 == -1) {
    return;
  }

  while(var_d751ed2fd1424209 <= var_575af62f0df0ed85 * 1000) {
    waitframe();
    var_d751ed2fd1424209 = gettime() - var_59e2c3c693d45fba;
  }

  level notify(#"hash_76c3e699a3210f1b");

  iprintlnbold("<dev string:x42>");

  scriptable::function_65c9f35ffd4310f8("head_shot", &function_9e60c03a7d45ad10);
}

function private function_defedb64c78baa40(params) {
  level notify(#"hash_a705486324787fb7");
}

function private function_5b4105eae0ef5a92() {
  level endon(#"game_ended");
  level endon(#"hash_76c3e699a3210f1b");

  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"cradle", &function_a34505e7f7b33cf6);

  level waittill(#"hash_a705486324787fb7");
  level.var_ce0cc7271d4f6e45 = 1;

  iprintlnbold("<dev string:x6b>");

  audio_utility::snd_transient_load("mp_sat_rm_nt2025_giant_manne");
  level musicbank_utility::function_5aca66c390aa347d(level.players, #"nuketown_ee");
  emp_blast();
  var_e4cd6b131b647b4f = level.mapcenter;
  playsoundatpos(var_e4cd6b131b647b4f, "evt_airraid_siren");
  var_9a83c033357b2842 = function_35d8f623767cc082();
  level thread function_5c095fea64b12675(var_9a83c033357b2842);
  level.skipfinalkillcam = 1;
  level thread function_f81cf9c2ebd43641(8.25);
  wait 9;
  function_137210f385ea639b();
  earthquake(0.3, 20, level.mapcenter, 2000);
  wait 0.25;

  foreach(e_player in level.players) {
    e_player kill();
  }

  level.disablespawning = 1;
  wait 1;
  level thread gamelogic_mp::forceend();
}

function private function_f81cf9c2ebd43641(delay) {
  wait delay;
  level musicbank_utility::function_4f253fd35ec68cbc(level.players, #"nuketown_ee");

  foreach(player in level.players) {
    player setsoundsubmix(%"hash_8343ea1e18bb9ef");
    player playsoundtoplayer(#"hash_bcdf09532dc6a2d3", player);
  }

  nuke::function_9d0bbd078749eaa9();
  wait 3;

  foreach(player in level.players) {
    level thread game_utility::fadetoblackforplayer(player, 0, 1);
  }
}

function private emp_blast() {
  var_96c7735b317454db = killstreak_utility::createstreakinfo("emp_blast", undefined);
  var_5cc8815e64db8908 = level.mapcenter + (0, 0, 5000);
  e_fx = spawn("script_model", var_5cc8815e64db8908);
  e_fx setModel("sat_killstreak_emp_blast_mp");
  e_fx setscriptablepartstate(#"emp_air_explosion", #"on", 0);

  foreach(e_player in level.players) {
    function_c4e95ad9f1614b27(e_player);
  }

  level callback::add(#"player_connect", &on_player_connect);
  var_2896b3f44bd5d856 = makeweapon("sat_emp_blast_dmg_weapon_mp");
  var_4e00ee8d01ee7fa3 = 33033;
  level.var_89fe7f9fa2bc945d = function_5713d46873b29625(level.var_89fe7f9fa2bc945d);
  var_459fe4d32b74cc10 = level.var_89fe7f9fa2bc945d;
  var_b2e448b8050ed259 = level.activekillstreaks;
  var_1da931d511f20082 = weapon::function_3aafcaf7ff6dea9e();
  var_6311d76951452dfb = level.allsupportboxes;
  var_a4886dba1a474190 = [];
  var_a4886dba1a474190 = arraycombineunique(var_a4886dba1a474190, var_459fe4d32b74cc10, var_b2e448b8050ed259, var_1da931d511f20082, var_6311d76951452dfb);

  foreach(e_ent in var_a4886dba1a474190) {
    if(e_ent.isdestroyed) {
      continue;
    }

    if(e_ent.var_c5ccf9dff3b5e393) {
      e_ent[[e_ent.var_c5ccf9dff3b5e393]]();
      continue;
    }

    e_ent dodamage(var_4e00ee8d01ee7fa3, e_ent.origin, undefined, undefined, "MOD_EXPLOSIVE", var_2896b3f44bd5d856);
  }
}

function private function_137210f385ea639b() {
  s_bundle = equipment_mp::function_c90a9aa89b223dd7("equip_gas_grenade");

  foreach(e_player in level.players) {
    if(s_bundle.var_1aadfb29005ffaa4) {
      e_player thread gas_grenade::gas_applyblur();
      e_player thread gas_grenade::function_f45f8371a30fea6b(undefined);

      if(gas_grenade::function_7a528b347ace56de()) {
        e_player thread gas_grenade::function_a44651426befb4e2(undefined);
        continue;
      }

      e_player thread gas_grenade::gas_applycough(undefined, 0);
    }
  }

  foreach(e_player in level.players) {
    e_player setscriptablepartstate(#"gas_vfx", #"vfx_on", 1);
  }
}

function private on_player_connect(params) {
  if(level.var_ce0cc7271d4f6e45) {
    function_c4e95ad9f1614b27(self);
  }
}

function private function_c4e95ad9f1614b27(e_player) {
  if(e_player.var_9169e6e8e1b6fc53) {
    e_player thread[[e_player.var_9169e6e8e1b6fc53]]();
  }

  e_player.ksempd = 1;
  e_player val::set("ksEMPBlast", "supers", 0);
  e_player val::set("ksEMPBlast", "killstreaks", 0);
  e_player playsoundtoplayer(#"hash_e537c3a826c5a0ba", e_player);
  e_player emp_debuff::play_emp_scramble(3, 1);
}

function private function_35d8f623767cc082() {
  var_a493e8d41475eab5 = utility::getStruct("scene_harper_boss", "targetname");

  var_25372a365e1f368e = getDvar(@ "hash_c035d1b6b5706290", "<dev string:x80>");

  if(var_25372a365e1f368e != "<dev string:x80>") {
    var_a493e8d41475eab5 = structcopy(var_a493e8d41475eab5);
    var_a493e8d41475eab5.script_scenescriptbundle = var_25372a365e1f368e;
  }

  var_d1e229c5b9da26b8["shot_010"] = "shot_010";
  var_9a83c033357b2842 = spawnStruct();
  var_9a83c033357b2842.s_scene = var_a493e8d41475eab5;
  var_9a83c033357b2842.var_77b1209bc9aad79e = utility::queue_create();
  var_9a83c033357b2842.var_d1e229c5b9da26b8 = var_d1e229c5b9da26b8;
  return var_9a83c033357b2842;
}

function private function_5c095fea64b12675(var_9a83c033357b2842) {
  self notify(#"hash_6e5501b67f2986cd");
  self endon(#"hash_6e5501b67f2986cd");
  level endon(#"game_over");

  while(true) {
    var_286cc7a2aaf7eed7 = utility::queue_isempty(var_9a83c033357b2842.var_77b1209bc9aad79e);

    if(var_286cc7a2aaf7eed7) {
      utility::queue_enqueue(var_9a83c033357b2842.var_77b1209bc9aad79e, "idle");
    }

    var_10d0ec8539ca87f8 = utility::queue_peek(var_9a83c033357b2842.var_77b1209bc9aad79e);
    utility::function_6aa5e41ca11dd304(var_9a83c033357b2842.var_77b1209bc9aad79e);
    var_9a83c033357b2842.s_scene scene::play(undefined, var_9a83c033357b2842.var_d1e229c5b9da26b8[var_10d0ec8539ca87f8]);
  }
}

function function_4abbceed02953212() {}

function private function_548ced1c25f2a929(params) {
  emp_blast();
}

function private function_a34505e7f7b33cf6(params) {
  function_137210f385ea639b();
}

# /