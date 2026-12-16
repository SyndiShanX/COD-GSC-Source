/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_30f6bcc4528ad312.gsc
**********************************************/

#using scripts\mp\zm\systems\zm_save.gsc;
#using scripts\mp\zm\systems\agent_manager.gsc;
#using scripts\mp\interaction.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using script_49e4a4c208f44b76;
#using script_4f9ce8d249a99f4a;
#using scripts\common\ai\aitypes\zombie_shade\zombie_shade_loot_consume.gsc;
#using scripts\mp\zm\maps\zm_sat_ruby\zm_sat_ruby_sq_echoes_cs.gsc;
#using script_7c5632db7555b4f5;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\anim\utility;
#using scripts\common\callbacks;
#using scripts\common\math;
#using scripts\common\scene;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\laststand;
#using scripts\mp\loot\common_item;
#using scripts\mp\operator;

#namespace namespace_e43853fd2f2b1362;

function private autoexec __init__system__() {
  system::register(#"hash_13a91aea61aad80e", #"zm_quest", &function_16506755340ed4ef, &function_a749dd42b24cf80c);
}

function private function_16506755340ed4ef() {
  if(!getdvarint(@ "hash_3a9ff30b9c2ea1f1", 0) || !getmatchrulesdata("zmData", "sideContentEnabled")) {
    return;
  }

  level.var_625b3a7ed1302925 = zm_quest::get_quest(#"hash_13a91aea61aad80e");
  level callback::add(#"player_spawned", &function_d885e083919d43eb);
  zm_quest::register_quest_step(#"hash_13a91aea61aad80e", #"hash_cf115dcedd9a3637", &function_3406df719f36177c, &function_d1162c145d3c2f54);
  zm_quest::register_quest_step(#"hash_13a91aea61aad80e", #"hash_3e9707c967798d0d", &function_bd705982ffec051b, &function_d1c07be5ee80d280);
  zm_quest::register_quest_step(#"hash_13a91aea61aad80e", #"hash_3e9704c9677987f4", &function_6d813ef3aa3521e2, &function_4e103be56175b763);
  zm_quest::register_quest_step(#"hash_13a91aea61aad80e", #"hash_3e9705c9677989a7", &function_9d0f7074dfabd515, &function_b3609d3819be3652);
  zm_quest::register_quest_step(#"hash_13a91aea61aad80e", #"toy_interact", &function_176ca5ed69b5062f, &function_ba3bdf7e81327343);
  zm_quest::register_quest_step(#"hash_13a91aea61aad80e", #"enter_cave", &function_c821ff5a1e4d8182, &function_afdaf4f8895fe543);
  namespace_9feb2df7e25386cd::main();
}

function private function_a749dd42b24cf80c() {
  if(!getdvarint(@ "hash_3a9ff30b9c2ea1f1", 0) || !getmatchrulesdata("zmData", "sideContentEnabled")) {
    return;
  }

  zm_save::function_1f44a48caae2acbf();
  level thread zm_quest::start_quest(#"hash_13a91aea61aad80e");
}

function private function_3406df719f36177c(b_skipped, var_97787b06ac7d7c0f) {
  level utility::flag_wait("begin_round_logic");

  dvar = getdvarint(@ "hash_d1782feba257ea89", 0);

  if(dvar >= 2) {
    wait 2;
    b_complete = dvar == 5;
    level thread zm_quest::function_11b75e2232ce3d4(["<dev string:x24>", b_complete]);
  }
}

function private function_2fea282e0f59dcaf(str_id) {
  trigger = getEnt("echoes_fp_trigger_" + str_id, #targetname);

  while(trigger) {
    trigger waittill(#"damage", var_860f7d4ce925a6b5, eattacker, var_2272b26954504d6d, vpoint, smeansofdeath, smodelname, stagname, spartname, idflags, objweapon);

    if(issubstr(objweapon.basename, "molotov") && function_93710e83257200db(eattacker)) {
      if(str_id == 1) {
        eattacker thread utility::delaycall(2, &playsoundtoplayer, #"hash_51d917dd53049915", eattacker, eattacker);
      } else if(str_id == 3) {
        eattacker thread utility::delaycall(2, &playsoundtoplayer, #"hash_633a65dd5ce1694f", eattacker, eattacker);
      }

      break;
    }
  }
}

function private function_bd705982ffec051b(b_skipped, var_97787b06ac7d7c0f) {
  function_2fea282e0f59dcaf(1);
}

function private function_d1c07be5ee80d280(b_skipped, var_97787b06ac7d7c0f) {
  activateworldevent("we_ruby_sq_echoes_fp_1", 0, function_25c270ba1815b151());
}

function private function_6d813ef3aa3521e2(b_skipped, var_97787b06ac7d7c0f) {
  function_2fea282e0f59dcaf(2);
}

function private function_4e103be56175b763(b_skipped, var_97787b06ac7d7c0f) {
  activateworldevent("we_ruby_sq_echoes_fp_2", 0, function_25c270ba1815b151());
}

function private function_9d0f7074dfabd515(b_skipped, var_97787b06ac7d7c0f) {
  function_2fea282e0f59dcaf(3);
}

function private function_b3609d3819be3652(b_skipped, var_97787b06ac7d7c0f) {
  activateworldevent("we_ruby_sq_echoes_fp_3", 0, function_25c270ba1815b151());
}

function private function_d1162c145d3c2f54(b_skipped, var_97787b06ac7d7c0f) {}

function private function_176ca5ed69b5062f(b_skipped, var_97787b06ac7d7c0f) {
  if(var_97787b06ac7d7c0f) {
    return;
  }

  level thread function_23633ffccd36dcdb();
  level utility::flag_wait("sq_echoes_activated");
}

function private function_23633ffccd36dcdb() {
  var_1e89bea37961a811 = utility::getStruct("sq_echoes_toy");
  level.var_625b3a7ed1302925.var_8d42655160ed67c3 = utility::spawn_model("sat_zm_goat_toy_fxanim", var_1e89bea37961a811.origin, var_1e89bea37961a811.angles);
  level.var_625b3a7ed1302925.var_8d42655160ed67c3 hide();

  foreach(player in level.players) {
    player function_d885e083919d43eb();
  }

  level thread function_76e6e5a949313b36(var_1e89bea37961a811.origin - (0, 0, 48));
  level.var_625b3a7ed1302925.var_e0cb2cf80daf02f0 = spawnscriptable(%"zm_sat_ruby_sq_echoes_toy_interact", var_1e89bea37961a811.origin);
  level.var_625b3a7ed1302925.var_e0cb2cf80daf02f0 = interaction::function_2558ae94964fd952(level.var_625b3a7ed1302925.var_e0cb2cf80daf02f0, &function_494b827f5866c483);
}

function private function_d885e083919d43eb(params) {
  if(function_93710e83257200db(self) && level.var_625b3a7ed1302925.var_8d42655160ed67c3 && (!level.var_625b3a7ed1302925.var_58e9b8de8d7aede2 || !arraycontains(level.var_625b3a7ed1302925.var_58e9b8de8d7aede2, self))) {
    level.var_625b3a7ed1302925.var_8d42655160ed67c3 showtoplayer(self);
    thread function_465b156e482605c0();

    if(params) {
      wait 10;

      if(!self) {
        return;
      }

      if(zm_quest::function_81d3aa805b848ed8(#"hash_13a91aea61aad80e", #"hash_3e9707c967798d0d")) {
        activateworldevent("we_ruby_sq_echoes_fp_1", 1, self);
      }

      if(zm_quest::function_81d3aa805b848ed8(#"hash_13a91aea61aad80e", #"hash_3e9704c9677987f4")) {
        activateworldevent("we_ruby_sq_echoes_fp_2", 1, self);
      }

      if(zm_quest::function_81d3aa805b848ed8(#"hash_13a91aea61aad80e", #"hash_3e9705c9677989a7")) {
        activateworldevent("we_ruby_sq_echoes_fp_3", 1, self);
      }
    }
  }
}

function private function_76e6e5a949313b36(v_spawn) {
  wait 8;
  trigger = spawn("noent_volume_trigger_radius", v_spawn, 0, 512, 64);

  while(!level utility::flag("sq_echoes_activated")) {
    trigger waittill(#"trigger", ent);

    if(isPlayer(ent) && isalive(ent)) {
      ent notify(#"hash_72a90f293ddf39c3");
    }
  }
}

function private function_465b156e482605c0() {
  self notify(#"hash_abf9d4def1844d9b");
  self endon(#"hash_abf9d4def1844d9b");
  self endon(#"death_or_disconnect");
  level endon(#"sq_echoes_activated");
  n_wait = lookupsoundlength(#"hash_2684badc04cb5daf", 1) * 0.001;

  while(level.var_625b3a7ed1302925.var_8d42655160ed67c3) {
    self waittill(#"hash_72a90f293ddf39c3");
    self playsoundtoplayer(#"hash_2684badc04cb5daf", self, level.var_625b3a7ed1302925.var_8d42655160ed67c3);
    wait n_wait;
    wait randomintrange(7, 15);
  }
}

function private function_494b827f5866c483(player) {
  if(level utility::flag("sq_echoes_activated")) {
    return;
  }

  if(level.var_625b3a7ed1302925.var_58e9b8de8d7aede2 && arraycontains(level.var_625b3a7ed1302925.var_58e9b8de8d7aede2, player)) {
    return;
  }

  if(!function_93710e83257200db(player)) {
    return;
  }

  level utility::flag_set("sq_echoes_activated");
  self setscriptablepartstate("usable", "off");
  level.var_625b3a7ed1302925.var_254dfb80f2d7a854 = player;
  player playRumbleOnEntity("damage_light");
}

function private function_ba3bdf7e81327343(b_skipped, var_97787b06ac7d7c0f) {
  level utility::flag_set("sq_echoes_activated");

  if(b_skipped || var_97787b06ac7d7c0f) {
    return;
  }
}

function private function_c821ff5a1e4d8182(b_skipped, var_97787b06ac7d7c0f) {
  level utility::flag_wait("begin_round_logic");

  if(!isDefined(level.var_625b3a7ed1302925.var_254dfb80f2d7a854)) {
    level.var_625b3a7ed1302925.var_254dfb80f2d7a854 = level.players[0];
  }

  if(b_skipped || var_97787b06ac7d7c0f) {
    return;
  }

  level.var_625b3a7ed1302925.var_254dfb80f2d7a854 zm_quest::disable_specific_player_bgb(1);
  level.var_625b3a7ed1302925.var_254dfb80f2d7a854.var_c966b63c8a2e3877 = 1;
  level.var_625b3a7ed1302925.var_254dfb80f2d7a854.bcdisabled = 1;
  level.var_625b3a7ed1302925.var_254dfb80f2d7a854.var_107a85bc107517bf = 1;
  level.var_625b3a7ed1302925.var_254dfb80f2d7a854.var_d8b6478c60035b21 = 1;

  if(!level callback::exists("end_echoes_sq", &function_b73ceb436fed298f)) {
    level callback::add("end_echoes_sq", &function_b73ceb436fed298f);
  }

  if(!level callback::exists("zm_exfil_started", &function_69d18e825270af2f)) {
    level callback::add("zm_exfil_started", &function_69d18e825270af2f);
  }

  level thread function_3fb67f8fde88c5fc();

  if(getdvarint(@ "hash_d1782feba257ea89", 0) == 4) {
    level thread function_c564328baeaf49ba(level.players[0]);
    return;
  }

  level thread function_4cb1a2ebc9e32eaa();
  level utility::flag_wait("sq_echoes_cave_complete");
}

function private function_3fb67f8fde88c5fc() {
  level endon(#"hash_b321384b80cbcc2d");
  function_b866fb24354a94da("start");
  var_df19b786705b4115 = utility::getStruct("sq_echoes_cave");
  player = level.var_625b3a7ed1302925.var_254dfb80f2d7a854;
  player val::set("sq_echoes_vals_in_cave", "sprint", 0);
  player val::set("sq_echoes_vals_in_cave", "killstreaks", 0);
  player val::set("sq_echoes_vals_in_cave", "ignore_playable_area_check", 1);
  player val::set("sq_echoes_vals_in_cave", "round_spawning_ignore_player", 1);

  if(!player isspectatinganyone()) {
    player val::set("sq_echoes_vals_in_cave", "show_hud", 0);
  }

  player function_b6f642b7867fa363();
  level thread function_ec0a96b7fbe0197c(player);
  pbgpostfxbundlestart(player, %"cer_zm_ruby_echoes_cave_intro");
  s_scene = utility::getStruct("tag_align_hallucination");
  s_scene.script_scenescriptbundle = "sat_zm_ruby_hallucination_enter_cave";
  s_scene thread scene::play([level.var_625b3a7ed1302925.var_8d42655160ed67c3, player]);
  player playSound(#"hash_fda787dc38dc4964");
  wait 4.5;
  player setscriptablepartstate("ruby_echo_sfx", "transition_in", 0);
  level musicbank_utility::function_5aca66c390aa347d(player, #"echoes");
  game_utility::fadetoblackforplayerkeepui(player, 1, 2.5);
  player player::hideminimap(1);
  wait 0.5;
  level utility::flag_wait("sq_echoes_begin");

  if(player) {
    playFX(level._effect["teleport_splash_3p"], player.origin);
  }

  wait 0.2;

  if(!isalive(player) || player isspectatinganyone()) {
    function_b73ceb436fed298f();
    return;
  }

  player dontinterpolate();
  player setOrigin(var_df19b786705b4115.origin);
  player setplayerangles(var_df19b786705b4115.angles);
  pbgpostfxbundleend(player, %"cer_zm_ruby_echoes_cave_intro");
  pbgpostfxbundlestart(player, %"cer_zm_ruby_echoes_cave");
  wait 1;

  if(player) {
    player unlink();
    level thread game_utility::fadetoblackforplayerkeepui(player, 0, 3);
  }

  wait 1;

  if(isalive(player) && !player isspectatinganyone()) {
    level utility::flag_set("sq_echoes_in_cave");
    player function_f8e75eb2ce204b74();
    return;
  }

  function_b73ceb436fed298f();
  return;
}

function private function_ec0a96b7fbe0197c(player) {
  level endon(#"hash_b321384b80cbcc2d");
  player endon(#"death_or_disconnect");

  if(getdvarint(@ "hash_d1782feba257ea89", 0) >= 2) {
    level utility::flag_set("sq_echoes_begin");
    return;
  }

  player playsoundtoplayer(#"hash_2684c2dc04cb6b47", player);
  wait 7;

  if(level.var_625b3a7ed1302925.var_8d42655160ed67c3) {
    level.var_625b3a7ed1302925.var_8d42655160ed67c3 delete();
  }

  if(level.var_625b3a7ed1302925.var_e0cb2cf80daf02f0) {
    level.var_625b3a7ed1302925.var_e0cb2cf80daf02f0 freescriptable();
  }

  player playsoundtoplayer(#"hash_22d06cd0ccbbdc7d", player);
  n_wait = lookupsoundlength(#"hash_22d06cd0ccbbdc7d") * 0.001;
  wait n_wait;
  player playsoundtoplayer(#"hash_bad079f76d897bd", player);
  n_wait = lookupsoundlength(#"hash_bad079f76d897bd") * 0.001;
  wait n_wait;
  level utility::flag_set("sq_echoes_begin");
}

function private function_4cb1a2ebc9e32eaa() {
  level endon(#"hash_b321384b80cbcc2d", #"game_ended");
  level.var_625b3a7ed1302925.var_254dfb80f2d7a854 endon(#"death_or_disconnect");
  function_a608e1c5405a43e6("a1");
  function_a608e1c5405a43e6("a2");
  function_a608e1c5405a43e6("a3");
  function_a608e1c5405a43e6("b1");
  function_a608e1c5405a43e6("b2");
  function_a608e1c5405a43e6("b3");
  function_a608e1c5405a43e6("c3");
  function_a608e1c5405a43e6("d3");
  var_fecfc168ca57b395 = getnoentvolumearray("sq_echoes_trigger_objects_a", #targetname)[0];
  var_fecfbe68ca57acfc = getnoentvolumearray("sq_echoes_trigger_objects_b", #targetname)[0];
  var_fecfbf68ca57af2f = getnoentvolumearray("sq_echoes_trigger_objects_c", #targetname)[0];
  var_fecfbc68ca57a896 = getnoentvolumearray("sq_echoes_trigger_objects_d", #targetname)[0];

  if(getdvarint(@ "hash_d1782feba257ea89", 0) != 3) {
    level.var_625b3a7ed1302925.var_d6e9d29777fe9078 = #"hash_5767badba31d79dc";
    function_b866fb24354a94da("a1");
    var_fecfbe68ca57acfc waittill(#"trigger");
    function_a608e1c5405a43e6("start");
    function_b866fb24354a94da("b1");
    level thread function_b8acbde3ccb300bb();
    var_fecfc168ca57b395 waittill(#"trigger");
    function_a608e1c5405a43e6("a1");
    function_b866fb24354a94da("a2");
    var_fecfbe68ca57acfc waittill(#"trigger");
    function_a608e1c5405a43e6("b1");
    function_b866fb24354a94da("b2");
    var_fecfbf68ca57af2f waittill(#"trigger");
    function_b866fb24354a94da("c3");
    var_fecfc168ca57b395 waittill(#"trigger");
    function_a608e1c5405a43e6("a2");
    var_fecfbe68ca57acfc waittill(#"trigger");
    function_a608e1c5405a43e6("b2");
    var_fecfbc68ca57a896 waittill(#"trigger");
  } else {
    level thread function_b8acbde3ccb300bb();
    function_a608e1c5405a43e6("start");
    function_b866fb24354a94da("c3");
  }

  function_b866fb24354a94da("a3");
  function_b866fb24354a94da("b3");
  var_1be5586316eb3191 = utility::getStruct("sq_echoes_cave_skull");
  level.var_625b3a7ed1302925.var_e08fb3ecef124223 = utility::spawn_model("sat_zm_death_altar_goat_skull", var_1be5586316eb3191.origin, var_1be5586316eb3191.angles, undefined, 0.8);
  level.var_625b3a7ed1302925.var_e08fb3ecef124223.targetname = "sq_echoes_objects_b3";
  level.var_625b3a7ed1302925.var_e08fb3ecef124223 playLoopSound(#"hash_3fa404e950070705");
  var_cc9dbb3fbaaec44e = utility::getStruct("sq_echoes_cave_interact");
  interact = zm_quest::function_91f9590e98d57ff6(var_cc9dbb3fbaaec44e.origin, &function_e91be82651e5c7f3);
  interact setscriptablepartstate("base", "hidden");
  level thread function_a90e00bae5cb1a37(interact);
  level utility::flag_wait("sq_echoes_toor_interact");
  level notify(#"hash_19b46f384c44345d");
  level notify(#"hash_19be5f384c4c6db2");

  while(true) {
    var_fecfbe68ca57acfc waittill(#"trigger", ent);

    if(isPlayer(ent)) {
      function_a608e1c5405a43e6("b3");
      function_a608e1c5405a43e6("a3");
      function_b866fb24354a94da("d3");
      break;
    }
  }
}

function private function_a90e00bae5cb1a37(interact) {
  interact endon(#"death");
  wait 90;
  interact interaction::function_316e9b54139e4683(&function_3511a6d4badc1930);
  interact setscriptablepartstate("base", "small");
}

function private function_3511a6d4badc1930(usable, player) {
  if(player::isreallyalive(player) && !player::isinlaststand(player)) {
    return {
      #var_26bbd300351fde34: 0, #string: &"shared_hintstrings/hint_interact", #type: "HINT_BUTTON"};
  }

  return {
    #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOBUTTON"};
}

function private function_b866fb24354a94da(var_dbed2f4bd5ce85ad) {
  level thread function_7ec9554f5c90b9d4(var_dbed2f4bd5ce85ad);
  str_targetname = "sq_echoes_objects_" + var_dbed2f4bd5ce85ad;
  var_2a345ab3ef50328c = getEntArray(str_targetname, #targetname);

  foreach(model in var_2a345ab3ef50328c) {
    model show();
    model solid();

    if(model.classname == "script_brushmodel") {
      model disconnectPaths();
    }
  }

  a_scriptables = getentitylessscriptablearray(str_targetname, #targetname);

  foreach(scriptable in a_scriptables) {
    scriptable setscriptablepartstate("model", scriptable.script_noteworthy);
  }

  activateworldevent("we_lgt_nikolai_sq_" + var_dbed2f4bd5ce85ad);

  if(var_dbed2f4bd5ce85ad == "b2") {
    activateworldevent("we_lgt_nikolai_sq_toor_drawing");
  }
}

function private function_a608e1c5405a43e6(var_dbed2f4bd5ce85ad) {
  level notify("clear_vision_trigger_" + var_dbed2f4bd5ce85ad);
  str_targetname = "sq_echoes_objects_" + var_dbed2f4bd5ce85ad;

  if(level.var_625b3a7ed1302925.var_254dfb80f2d7a854.var_5b11742d5f111826 == var_dbed2f4bd5ce85ad) {
    level thread function_6facddde2f4fd0f(level.var_625b3a7ed1302925.var_254dfb80f2d7a854);
  }

  var_2a345ab3ef50328c = getEntArray(str_targetname, #targetname);

  foreach(model in var_2a345ab3ef50328c) {
    if(model.classname == "script_brushmodel") {
      model connectpaths();
    }

    model hide();
    model notsolid();
  }

  a_scriptables = getentitylessscriptablearray(str_targetname, #targetname);

  foreach(scriptable in a_scriptables) {
    scriptable setscriptablepartstate("model", "off");
  }

  if(var_dbed2f4bd5ce85ad != "a3" && var_dbed2f4bd5ce85ad != "c3") {
    deactivateworldevent("we_lgt_nikolai_sq_" + var_dbed2f4bd5ce85ad);
  }
}

function private function_f0280f4bb63ca7f5() {
  self endon(#"death_or_disconnect");
  level endon(#"hash_b321384b80cbcc2d", #"game_ended");
  level.var_625b3a7ed1302925.var_d6e9d29777fe9078 = undefined;
  self playsoundtoplayer(#"hash_8ca0b7c3152e678a", self);
  n_wait = lookupsoundlength(#"hash_8ca0b7c3152e678a") * 0.001;
  wait n_wait;
  self playsoundtoplayer(#"hash_25eff9aef6e59974", self, self);
  n_wait = lookupsoundlength(#"hash_25eff9aef6e59974") * 0.001;
  wait n_wait;
  self playsoundtoplayer(#"hash_73f7395b778006bd", self);
  n_wait = lookupsoundlength(#"hash_73f7395b778006bd") * 0.001;
  wait n_wait + 1;
  level.var_625b3a7ed1302925.var_d6e9d29777fe9078 = #"hash_5767bddba31d7ef5";
}

function private function_b8acbde3ccb300bb() {
  level endon(#"hash_b321384b80cbcc2d", #"game_ended");
  level.var_625b3a7ed1302925.var_254dfb80f2d7a854 endon(#"death_or_disconnect");
  wait randomfloatrange(3, 5);
  n_count = 0;

  while(!level utility::flag("sq_echoes_cave_ending")) {
    if(level.var_625b3a7ed1302925.var_d6e9d29777fe9078) {
      v_forward = anglesToForward(level.var_625b3a7ed1302925.var_254dfb80f2d7a854 getplayerangles(1)) * 500;
      v_loc = math::function_78a5b128a3e32460(level.var_625b3a7ed1302925.var_254dfb80f2d7a854.origin + v_forward, randomintrange(600, 1200)) + (0, 0, randomint(100));
      level.var_625b3a7ed1302925.var_254dfb80f2d7a854 thread play_ambient_vo(v_loc);

      debugstar(v_loc);

      n_count++;

      if(n_count > 5) {
        wait randomfloatrange(4, 7);
      }
    }

    wait randomfloatrange(2, 6);
  }
}

function private function_7ec9554f5c90b9d4(var_dbed2f4bd5ce85ad) {
  a_triggers = getnoentvolumearray("sq_echoes_trigger_vision", #targetname);

  foreach(trigger in a_triggers) {
    if(trigger.script_noteworthy == var_dbed2f4bd5ce85ad) {
      level thread function_42e3c579e95435dd(trigger);
    }
  }
}

function private function_42e3c579e95435dd(trigger) {
  level endon(#"hash_b321384b80cbcc2d", #"game_ended");
  level endon("clear_vision_trigger_" + trigger.script_noteworthy);
  level endon(#"sq_echoes_toor_interact");
  level.var_625b3a7ed1302925.var_254dfb80f2d7a854 endon(#"death_or_disconnect");

  while(true) {
    trigger waittill(#"trigger", player);

    if(isPlayer(player)) {
      break;
    }
  }

  if(trigger.script_noteworthy == "b2") {
    level.var_625b3a7ed1302925.var_254dfb80f2d7a854 thread function_f0280f4bb63ca7f5();
  } else if(trigger.script_noteworthy == "b3") {
    level.var_625b3a7ed1302925.var_d6e9d29777fe9078 = undefined;
  }

  a_targets = arrayrandomize(utility::getStructArray(trigger.target));
  var_3fe9f3f568d59851 = 1;

  if(!isDefined(player.defaultbasefov)) {
    player.defaultbasefov = getdvarfloat(@ "cg_targetbasefov", 65);
  }

  do {
    var_c76024e3dc293272 = player utility::function_cb612570614b3();
    var_85c1642ce2d404e2 = var_c76024e3dc293272 + anglesToForward(player getplayerangles()) * 100;

    foreach(var_5990ce3727e634d1 in a_targets) {
      var_e2621754b4d5328c = math::anglebetweenvectors(var_5990ce3727e634d1.origin - var_c76024e3dc293272, var_85c1642ce2d404e2 - var_c76024e3dc293272);
      var_ef4f210f25a5b05c = var_5990ce3727e634d1.script_noteworthy ?? 10;

      if(var_e2621754b4d5328c < int(var_ef4f210f25a5b05c)) {
        if(!player.var_5b11742d5f111826) {
          player.var_5b11742d5f111826 = trigger.script_noteworthy;
          pbgpostfxbundleend(player, %"cer_zm_ruby_echoes_cave");
          pbgpostfxbundlestart(player, %"cer_zm_ruby_echoes_cave_intense");
          player setscriptablepartstate("ruby_echo_sfx", "memory_ambience", 0);
          player function_fee9fac4d9234bb9();
          player thread play_ambient_vo(var_5990ce3727e634d1.origin);
        }

        player thread function_c81e7738b703d3be(vectortoangles(var_5990ce3727e634d1.origin - var_c76024e3dc293272));

        if(var_5990ce3727e634d1.script_label == "move") {
          var_6311a7f3c7c26b84 = getentitylessscriptablearray("hand", #script_noteworthy, var_5990ce3727e634d1.origin, 64);

          foreach(scriptable in var_6311a7f3c7c26b84) {
            if(scriptable getscriptablepartstate("model") == "hand") {
              scriptable setscriptablepartstate("model", "move");
            }
          }
        }

        function_60c1cfc5c448f9aa(player, var_3fe9f3f568d59851);
        a_targets = arrayremove(a_targets, var_5990ce3727e634d1);
        var_3fe9f3f568d59851 = undefined;
        wait 1;
        break;
      }
    }

    wait 0.1;
  }
  while((a_targets.size || trigger.script_noteworthy == "b3") && distance2d(player.origin, trigger.origin) < trigger.radius + 10);

  function_6facddde2f4fd0f(player);

  if(trigger.script_noteworthy == "b2") {
    deactivateworldevent("we_lgt_nikolai_sq_toor_drawing");
  }

  if(trigger.script_noteworthy == "b3" && !level utility::flag("sq_echoes_toor_interact")) {
    level.var_625b3a7ed1302925.var_d6e9d29777fe9078 = #"hash_5767bddba31d7ef5";
    level thread function_42e3c579e95435dd(trigger);
  }
}

function private function_6facddde2f4fd0f(player, var_126a3362bfb7cae4 = 1) {
  player playRumbleOnEntity("damage_heavy");
  player.var_5b11742d5f111826 = undefined;
  player val::reset_all("sq_echoes_vis");
  player function_fee9fac4d9234bb9(0);
  player modifybasefov(player.defaultbasefov, var_126a3362bfb7cae4);
  player capturnrate(999, 999);
  player setscriptablepartstate("ruby_echo_sfx", "main_ambience", 0);
  pbgpostfxbundleend(player, %"cer_zm_ruby_echoes_cave_intense");
  pbgpostfxbundlestart(player, %"cer_zm_ruby_echoes_cave");
}

function private function_60c1cfc5c448f9aa(player, var_3fe9f3f568d59851) {
  level endon(#"hash_b321384b80cbcc2d", #"game_ended");
  player val::set("sq_echoes_vis", "move_speed_scale", 0.01);
  player capturnrate(0.01, 0.01);
  defaultbasefov = player.defaultbasefov;
  player playRumbleOnEntity("damage_light");
  player modifybasefov(int(defaultbasefov * 0.6), 0.45);
  wait 0.45;
  player playRumbleOnEntity("damage_heavy");
  player modifybasefov(int(defaultbasefov * 0.35), 1.25);
  wait 1.25;

  if(var_3fe9f3f568d59851 || utility::cointoss()) {
    player capturnrate(11, 11);
    player playRumbleOnEntity("damage_light");
    player modifybasefov(int(defaultbasefov * 0.5), 1);
    wait 1;
  }

  player capturnrate(66, 66);
  player val::set("sq_echoes_vis", "move_speed_scale", 0.2);
  player playRumbleOnEntity("damage_heavy");
  player modifybasefov(int(defaultbasefov * 1.2), 0.7);
  wait 0.7;
  player capturnrate(222, 222);
  player val::set("sq_echoes_vis", "move_speed_scale", 0.65);
}

function private function_c81e7738b703d3be(var_5388156e0227b377, n_time = 1, var_899b9bbe505cba96) {
  level endon(#"hash_b321384b80cbcc2d", #"game_ended");
  self endon(#"death_or_disconnect");
  lerpfraction = 0;
  starttime = gettime();
  lerpduration = n_time * 1000;

  if(!var_899b9bbe505cba96) {
    var_5388156e0227b377 += (0, 0, randomintrange(-33, 33));
  }

  while(true) {
    timepassed = gettime() - starttime;
    lerpfraction = timepassed / lerpduration;

    if(lerpfraction < 1) {
      v_angles = anglelerpquatfrac(self getplayerangles(), var_5388156e0227b377, lerpfraction);
      self setplayerangles(v_angles);
    } else {
      break;
    }

    waitframe();
  }
}

function private function_e91be82651e5c7f3(player) {
  if(level.var_625b3a7ed1302925.var_254dfb80f2d7a854 != player) {
    return;
  }

  level utility::flag_set("sq_echoes_toor_interact");
  self setscriptablepartstate("base", "off");
  level thread function_a41e18946c1a5e0e(player, self.angles);
  self freescriptable();
}

function private function_a41e18946c1a5e0e(player, var_d967c9a61ccbb884) {
  level endon(#"hash_b321384b80cbcc2d", #"game_ended");
  player endon(#"death_or_disconnect");
  player callback::add(#"player_death", &function_b73ceb436fed298f);
  player callback::add(#"player_disconnect", &function_b73ceb436fed298f);
  function_6facddde2f4fd0f(player, 0.1);
  player function_b6f642b7867fa363();
  player function_fee9fac4d9234bb9();
  pbgpostfxbundleend(player, %"cer_zm_ruby_echoes_cave");
  pbgpostfxbundlestart(player, %"cer_zm_ruby_echoes_cave_intense");
  s_spawn = utility::getStruct("sq_echoes_cave_monster");
  var_3cea0c85ade3ba0a = utility::spawn_model("tag_origin", s_spawn.origin, s_spawn.angles);
  level.var_625b3a7ed1302925.var_3cea0c85ade3ba0a = var_3cea0c85ade3ba0a;
  var_e08fb3ecef124223 = level.var_625b3a7ed1302925.var_e08fb3ecef124223;
  var_3cea0c85ade3ba0a linkTo(var_e08fb3ecef124223);
  level thread function_63ba54e679b0111d(player);
  wait 7;
  player thread function_d299a527e56f2132("sat_vm_gesture_hallucination_touch_drawings", "sat_zm_vm_ges_ruby_hallucination_touch", 0.75);
  wait 3.7;
  var_e08fb3ecef124223 stoploopsound();
  var_e08fb3ecef124223 playSound(#"hash_3d4923607eca48f9");
  var_e08fb3ecef124223 rotateTo(var_e08fb3ecef124223.angles - (35, 0, 0), 5);
  wait 5;
  var_c76024e3dc293272 = player utility::function_cb612570614b3();
  var_247d22c685c1b9db = vectortoangles(var_c76024e3dc293272 - var_e08fb3ecef124223.origin);
  v_move = var_e08fb3ecef124223.origin + anglesToForward(var_247d22c685c1b9db) * 10;
  var_247d22c685c1b9db = vectortoangles(var_c76024e3dc293272 - v_move);
  var_e08fb3ecef124223 rotateTo((var_247d22c685c1b9db[0], var_247d22c685c1b9db[1], var_e08fb3ecef124223.angles[2]), 0.1);
  var_e08fb3ecef124223 moveTo(v_move, 0.1);
  wait 0.1;
  var_e08fb3ecef124223 playSound(#"hash_3d4920607eca43e0");
  var_e08fb3ecef124223 vibrate((0, 1, 0), 1, 0.1, 15);
  player playrumblelooponentity("low_highfreq");
  level utility::flag_wait("sq_echoes_spawn_toor");
  var_e08fb3ecef124223 playSound(#"hash_3d4921607eca4593");
  var_3cea0c85ade3ba0a unlink();
  var_3cea0c85ade3ba0a.var_cc22bbf14bf916db = spawnscriptable(%"zm_sat_ruby_sq_echoes_monster", (0, 0, 0), (0, 0, 0), var_3cea0c85ade3ba0a);
  var_e08fb3ecef124223 vibrate((1, 0, 1), 8, 0.08, 3.5);
  wait 3.5;
  var_3cea0c85ade3ba0a.var_cc22bbf14bf916db setscriptablepartstate("vfx", "aura");
  player function_f8e75eb2ce204b74();
  v_dir = vectorNormalize(player.origin - s_spawn.origin);
  player knockback(utility::flatten_vector(v_dir), 333, 1);
  player dodamage(5, var_3cea0c85ade3ba0a.origin, var_3cea0c85ade3ba0a);
  player stoprumble("low_highfreq");
  player playRumbleOnEntity("damage_heavy");
  player thread function_c81e7738b703d3be(vectortoangles(var_3cea0c85ade3ba0a.origin - player utility::function_cb612570614b3()), 1, 1);
  level utility::flag_clear("sq_echoes_cave_ending");
  level thread function_8e767d0167de42c5(var_3cea0c85ade3ba0a, player);
  level thread function_4dcaf984b93f41e3(var_3cea0c85ade3ba0a, player);
  wait 1;
  var_e08fb3ecef124223 delete();
  wait 4;
  player callback::remove(#"player_death", &function_b73ceb436fed298f);
  player callback::remove(#"player_disconnect", &function_b73ceb436fed298f);
  level thread function_c564328baeaf49ba(player, var_3cea0c85ade3ba0a);
}

function private function_63ba54e679b0111d(player) {
  level endon(#"hash_b321384b80cbcc2d");
  player modifybasefov(int(player.defaultbasefov * 1.2), 2);
  player thread utility::delaycall(2, &modifybasefov, int(player.defaultbasefov * 0.8), 25);
  var_e08fb3ecef124223 = level.var_625b3a7ed1302925.var_e08fb3ecef124223;
  var_d11d43c41aba7be7 = lookupsoundlength(#"hash_863e5c2539ff63f2") * 0.001 + 1;
  var_d11d44c41aba7e1a = lookupsoundlength(#"hash_863e5b2539ff623f") * 0.001 + 1;
  player thread function_c81e7738b703d3be(vectortoangles(var_e08fb3ecef124223.origin + (0, 0, -1) - player utility::function_cb612570614b3()), var_d11d43c41aba7be7 + var_d11d44c41aba7e1a, 1);
  player playsoundtoplayer(#"hash_863e5c2539ff63f2", player);
  wait var_d11d43c41aba7be7;

  if(!player) {
    level utility::flag_set("sq_echoes_spawn_toor");
    return;
  }

  player playsoundtoplayer(#"hash_863e5b2539ff623f", player);
  wait var_d11d44c41aba7e1a;

  if(!player) {
    level utility::flag_set("sq_echoes_spawn_toor");
    return;
  }

  player playsoundtoplayer(#"hash_863e5a2539ff608c", player);
  n_wait = lookupsoundlength(#"hash_863e5a2539ff608c") * 0.001 - 2.5;
  wait n_wait;
  level utility::flag_set("sq_echoes_spawn_toor");

  if(player) {
    player playsoundtoplayer(#"hash_a777057376c9ae7a", player);
    player modifybasefov(int(player.defaultbasefov * 0.85), 0.15);
  }

  wait 0.15;

  if(player) {
    player modifybasefov(player.defaultbasefov, 6);
  }

  wait lookupsoundlength(#"hash_a777057376c9ae7a") * 0.001 + 2;
  level.var_625b3a7ed1302925.var_d6e9d29777fe9078 = #"hash_5767bcdba31d7d42";
}

function private function_4dcaf984b93f41e3(var_3cea0c85ade3ba0a, player) {
  level endon(#"hash_b321384b80cbcc2d");

  while(var_3cea0c85ade3ba0a && !level utility::flag("sq_echoes_cave_ending") && isalive(player) && !player isspectatinganyone()) {
    a_players = getplayersinradius(var_3cea0c85ade3ba0a.origin, 64);

    if(a_players[0] == player) {
      player dodamage(2, var_3cea0c85ade3ba0a.origin, var_3cea0c85ade3ba0a);
      v_dir = vectorNormalize(player.origin - var_3cea0c85ade3ba0a.origin);
      player knockback(utility::flatten_vector(v_dir), 100);
    }

    wait 0.2;
  }
}

function private function_8e767d0167de42c5(var_3cea0c85ade3ba0a, player) {
  level endon(#"hash_b321384b80cbcc2d");

  while(!level utility::flag("sq_echoes_cave_ending") && isalive(player) && !player isspectatinganyone() && var_3cea0c85ade3ba0a) {
    var_b6081b1b6ba5e8b5 = distance2d(player.origin, var_3cea0c85ade3ba0a.origin);
    v_dir = vectorNormalize(player.origin + (0, 0, 48) - var_3cea0c85ade3ba0a.origin);
    v_move = var_3cea0c85ade3ba0a.origin + v_dir * var_b6081b1b6ba5e8b5 * 0.85;
    var_3cea0c85ade3ba0a moveTo(v_move, 2.5, 0.1, 2.4);
    wait 2.5;
  }
}

function private function_c564328baeaf49ba(player, var_3cea0c85ade3ba0a) {
  a_ai = [];
  var_333ed03c6ac52ca6 = [];
  a_spawns = utility::getStructArray("echoes_shade_spawn");
  player val::set("sq_echoes_vals_in_cave", "sprint", 1);
  player val::set("sq_echoes_vals_in_cave", "show_compass", 0);
  player val::set("sq_echoes_vals_in_cave", "show_hud", 1);
  player thread function_91da363c4fc13c5a();

  while(isalive(player) && !player isspectatinganyone() && !level utility::flag("ruby_boss_fight_start") && !level utility::flag("sq_echoes_cave_ending") && level utility::flag("sq_echoes_begin")) {
    var_f1136104cf02594e = utility::get_array_of_farthest(player.origin, a_spawns, var_333ed03c6ac52ca6);
    var_34371a3f77041b8f = utility::array_slice(var_f1136104cf02594e, 0, 4);

    foreach(s_spawn in var_34371a3f77041b8f) {
      var_4dc5821adc8b010a = agent_manager::spawn_agent("zombie_shade", s_spawn.origin, s_spawn.angles);
      var_4dc5821adc8b010a zm_utility::function_3954de7ad69d2e6d();
      var_4dc5821adc8b010a setscriptablepartstate("eyes", "red_eyes");
      var_4dc5821adc8b010a val::set("cave_shade", "allow_brot", 0);
      var_4dc5821adc8b010a namespace_5b17cb78d88b124c::function_20b7d83929d84799(1);
      var_4dc5821adc8b010a callback::add("on_zombie_ai_killed", &function_14b0dc50f2ddca2e);
      a_ai[a_ai.size] = var_4dc5821adc8b010a;
      waitframe();
    }

    var_333ed03c6ac52ca6 = arraycombine(var_333ed03c6ac52ca6, var_34371a3f77041b8f);

    if(var_333ed03c6ac52ca6.size > 9) {
      var_333ed03c6ac52ca6 = [];
    }

    do {
      if(level utility::flag("sq_echoes_shade_attack_time_up")) {
        var_5a0249e41c520efa = 8;
        wait 0.5;
      } else {
        var_5a0249e41c520efa = 4;
        wait 6;
      }

      a_ai = function_46f9072493651dc9(a_ai);

      if(level utility::flag("ruby_boss_fight_start") || level utility::flag("sq_echoes_cave_ending") || !level utility::flag("sq_echoes_begin")) {
        break;
      }
    }
    while(a_ai.size > var_5a0249e41c520efa);
  }

  if(level utility::flag("ruby_boss_fight_start") || !level utility::flag("sq_echoes_cave_ending") || !level utility::flag("sq_echoes_begin") || !isalive(player) || player isspectatinganyone()) {
    wait 5;
    level thread function_b73ceb436fed298f();

    foreach(ai in a_ai) {
      ai kill();
    }

    return;
  }

  level thread function_da6fa576363c5b4a(player, var_3cea0c85ade3ba0a, a_ai);
}

function private function_91da363c4fc13c5a() {
  self endon(#"death_or_disconnect");
  level endon(#"sq_echoes_cave_ending");
  level endon(#"hash_b321384b80cbcc2d");
  wait 40;

  iprintlnbold("<dev string:x2f>");

  level utility::flag_set("sq_echoes_shade_attack_time_up");
  level thread utility::flag_set_delayed("sq_echoes_cave_ending", 20);
  val::set("sq_echoes_hallucination", "death", 0);

  while(true) {
    self waittill(#"damage", idamage, eattacker);

    if(self.health < 51) {
      break;
    }

    a_ai = getaiarrayinradius(self.origin, 128, zm_utility::function_bd2c15d9f0354e97());

    if(a_ai.size > 1) {
      break;
    }
  }

  level utility::flag_set("sq_echoes_cave_ending");
}

function private function_14b0dc50f2ddca2e(params) {
  if(randomint(100) >= 75) {
    spawnoptions = common_item::function_b5f9898fe07a29f9(self);
    common_item::function_61c2c0251e742ffd(%"itemspawnentry:zm_sat_item_ammo", 1, spawnoptions);
  }
}

function private function_17f1c64b124e73ba() {
  self endon(#"death");

  while(true) {
    utility::draw_tag_axis("<dev string:x44>", (1, 0, 0));
    waitframe();
  }
}

function private function_da6fa576363c5b4a(player, var_3cea0c85ade3ba0a, a_ai) {
  level endon(#"hash_b321384b80cbcc2d");
  player callback::add(#"player_death", &function_b73ceb436fed298f);
  player callback::add(#"player_disconnect", &function_b73ceb436fed298f);
  s_scene = utility::getStruct("sat_cin_zm_vig_plr_dth_shade_01", "targetname");
  level.var_625b3a7ed1302925.var_8a973ff2d3392d4d = s_scene;
  scene::add_scene_func(s_scene, &function_255a72e41c2a4018, "callback_play");
  s_scene thread scene::pre_stream_play(2, [player], "shot_010", "sat_cin_zm_vig_plr_dth_shade_01");
  player val::set("sq_echoes_hallucination", "death", 0);
  player val::set("sq_echoes_hallucination", "damage", 0);
  game_utility::fadetoblackforplayerkeepui(player, 1, 1);

  foreach(ai in a_ai) {
    ai hide();
  }

  if(isalive(player) && !player isspectatinganyone()) {
    if(player::isinlaststand(player)) {
      player thread laststand::exit("last_stand_self_revive");
    }

    player val::set("sq_echoes_hallucination", "ignoreme", 1);
    pbgpostfxbundleend(player, %"cer_zm_ruby_echoes_cave_intense");
    pbgpostfxbundlestart(player, %"cer_zm_ruby_echoes_cave_outro");
  }

  var_b6315a2f42fb6218 = utility::getStruct("sq_echoes_cave_monster_scene");
  var_3cea0c85ade3ba0a moveTo(var_b6315a2f42fb6218.origin, 1);
  level utility::flag_wait("sq_echoes_cave_complete");

  if(player) {
    if(player::isinlaststand(player)) {
      player thread laststand::exit("last_stand_self_revive");
    }

    player callback::remove(#"player_death", &function_b73ceb436fed298f);
    player callback::remove(#"player_disconnect", &function_b73ceb436fed298f);
  }

  var_3cea0c85ade3ba0a.var_cc22bbf14bf916db freescriptable();
  var_3cea0c85ade3ba0a delete();
  wait 2;

  foreach(ai in a_ai) {
    ai.ignore_enemy_count = 1;
    ai kill();
    corpse = ai getcorpseentity();

    if(corpse) {
      corpse delete();
    }
  }
}

function private function_255a72e41c2a4018() {
  level endon(#"hash_b321384b80cbcc2d");

  if(level.var_625b3a7ed1302925.var_8a973ff2d3392d4d) {
    level thread scene::remove_scene_func(level.var_625b3a7ed1302925.var_8a973ff2d3392d4d, &function_255a72e41c2a4018, "callback_play");
  }

  if(level.var_625b3a7ed1302925.var_254dfb80f2d7a854 && !level.var_625b3a7ed1302925.var_254dfb80f2d7a854 isspectatinganyone()) {
    level.var_625b3a7ed1302925.var_254dfb80f2d7a854 val::set("sq_echoes_death_scene", "show_hud", 0);
  }

  var_9ac3bb793f88c30d = scene::get_entities();

  foreach(ai in var_9ac3bb793f88c30d) {
    if(isai(ai)) {
      ai.ignore_enemy_count = 1;
      ai setscriptablepartstate("eyes", "red_eyes");
    }
  }

  if(level.var_625b3a7ed1302925.var_254dfb80f2d7a854) {
    level.var_625b3a7ed1302925.var_254dfb80f2d7a854 playlocalsound(#"hash_f32f93cea4f6ec0e");
  }

  game_utility::fadetoblackforplayerkeepui(level.var_625b3a7ed1302925.var_254dfb80f2d7a854, 0, 0.5);
  wait 6.2;

  if(level.var_625b3a7ed1302925.var_254dfb80f2d7a854) {
    level.var_625b3a7ed1302925.var_254dfb80f2d7a854 setscriptablepartstate("ruby_echo_sfx", "transition_out", 0);
    level.var_625b3a7ed1302925.var_254dfb80f2d7a854 setsoundsubmix("sat_zm_echoes_transition_out");
    game_utility::fadetoblackforplayerkeepui(level.var_625b3a7ed1302925.var_254dfb80f2d7a854, 1, 1);
  }

  thread scene::stop();

  if(level.var_625b3a7ed1302925.var_254dfb80f2d7a854) {
    level.var_625b3a7ed1302925.var_254dfb80f2d7a854 thread function_4a4e23c551b618ed();
  }

  level utility::flag_wait("sq_echoes_cave_complete");

  if(level.var_625b3a7ed1302925.var_254dfb80f2d7a854) {
    level.var_625b3a7ed1302925.var_254dfb80f2d7a854 clearsoundsubmix("sat_zm_echoes_transition_out");
  }

  wait 2;

  foreach(ai in var_9ac3bb793f88c30d) {
    if(isai(ai) && isalive(ai)) {
      ai kill();
    }
  }
}

function private function_4a4e23c551b618ed() {
  self endon(#"death_or_disconnect");
  level endon(#"hash_b321384b80cbcc2d");
  level utility::delaythread(30, &utility::flag_set, "sq_echoes_cave_complete");
  wait 1;
  function_b6f642b7867fa363();
  self playsoundtoplayer(#"hash_52ba15b74610c6f6", self);
  n_wait = lookupsoundlength(#"hash_52ba15b74610c6f6") * 0.001;
  wait n_wait - 1;
  self playsoundtoplayer(#"hash_d46598b47aebe715", self);
  n_wait = lookupsoundlength(#"hash_d46598b47aebe715") * 0.001;
  wait n_wait;
  level utility::flag_set("sq_echoes_cave_complete");
  level utility::flag_wait("sq_echoes_exit_complete");
  self playlocalsound(#"hash_48ac2191b2f2cec9");
  thread function_26f883533a881a10();
  self playsoundtoplayer(#"hash_a407242090cc62fa", self);
  n_wait = lookupsoundlength(#"hash_a407242090cc62fa") * 0.001;
  wait n_wait;
  self playsoundtoplayer(#"hash_a407232090cc6147", self);
  n_wait = lookupsoundlength(#"hash_a407232090cc6147") * 0.001;
  wait n_wait;
  pbgpostfxbundleend(self, %"cer_zm_ruby_echoes_cave_outro");
  self playsoundtoplayer(#"hash_c64cc6cf8726ec8d", self);
}

function private function_26f883533a881a10() {
  self endon(#"death_or_disconnect");
  level endon(#"hash_b321384b80cbcc2d");
  wait 4;
  function_d299a527e56f2132("sat_vm_gesture_hallucination_ending", "sat_zm_vm_ges_ruby_hallucination_ending");
}

function private function_afdaf4f8895fe543(b_skipped, var_97787b06ac7d7c0f) {
  level endon(#"hash_b321384b80cbcc2d");
  player = level.var_625b3a7ed1302925.var_254dfb80f2d7a854;

  if(b_skipped || getdvarint(@ "hash_d1782feba257ea89", 0) == 5) {
    level utility::flag_wait("<dev string:x4f>");
    player = level.players[0];
    pbgpostfxbundlestart(player, %"cer_zm_ruby_echoes_cave_outro");
    player thread function_4a4e23c551b618ed();
    level utility::flag_wait("<dev string:x66>");
    game_utility::fadetoblackforplayerkeepui(player, 1, 1);
  }

  wait 1;

  if(player && !var_97787b06ac7d7c0f && level utility::flag("sq_echoes_cave_complete")) {
    var_30f37fb796562d78 = utility::getStruct("sq_echoes_cave_exit");
    player unlink(1);
    player dontinterpolate();
    player setOrigin(var_30f37fb796562d78.origin);
    player setplayerangles(var_30f37fb796562d78.angles);
    playFX(level._effect["teleport_splash_3p"], var_30f37fb796562d78.origin);
    player player::showminimap();
    deactivateworldevent("we_ruby_sq_echoes_fp_1", 1, player);
    deactivateworldevent("we_ruby_sq_echoes_fp_2", 1, player);
    deactivateworldevent("we_ruby_sq_echoes_fp_3", 1, player);
    level thread game_utility::fadetoblackforplayerkeepui(player, 0, 2);
    player function_37e122b643059d9();
    level musicbank_utility::function_4f253fd35ec68cbc(player, #"echoes");
    player function_b6f642b7867fa363();
    player function_fee9fac4d9234bb9();

    if(!isDefined(level.var_625b3a7ed1302925.var_58e9b8de8d7aede2)) {
      level.var_625b3a7ed1302925.var_58e9b8de8d7aede2 = [];
    }

    level.var_625b3a7ed1302925.var_58e9b8de8d7aede2[level.var_625b3a7ed1302925.var_58e9b8de8d7aede2.size] = player;
  }

  level utility::flag_set("sq_echoes_exit_complete");
  wait 6;

  while(player && player isgestureplaying("sat_vm_gesture_hallucination_ending")) {
    waitframe();
  }

  if(player && !var_97787b06ac7d7c0f) {
    level thread function_4b2658b5c40b54c(player);
    player.var_c966b63c8a2e3877 = undefined;
    player.bcdisabled = undefined;
    player.var_107a85bc107517bf = undefined;
    player.var_d8b6478c60035b21 = undefined;
    player val::set("sq_echoes_death_scene", "show_hud", 1);
    player zm_quest::disable_specific_player_bgb(0);
    player function_f8e75eb2ce204b74(1);
  }

  if(level.players.size > 1) {
    function_5ac44e521ff444f8(player);
    return;
  }

  function_23eb4faff5aa5e38();
  level utility::flag_clear("sq_echoes_activated");
  level.var_625b3a7ed1302925 = undefined;
}

function private function_4b2658b5c40b54c(player) {
  v_landing = player.origin + anglesToForward(player getplayerangles(1)) * 64;
  spawnoptions = common_item::function_b94327aa4c1b718b(v_landing, player);
  common_item::function_577fe3f000fcb275(0.2, 6, %"hash_75a00c69c69ac021", spawnoptions);
}

function private function_37e122b643059d9() {
  if(!isPlayer(self)) {
    return;
  }

  params = spawnStruct();
  params.timestamp = gettime();
  params.questname = #"zm_sat_ruby_sq_echoes";
  params.var_be82617e5e8087bd = [self];
  params.event = #"zm_sq_quest_complete";
  level callback::callback(#"hash_6c71d319dc089c27", params);
  level callback::callback("zm_sq_quest_complete", params);
}

function private function_23eb4faff5aa5e38() {
  level callback::remove("end_echoes_sq", &function_b73ceb436fed298f);
  level callback::remove("zm_exfil_started", &function_69d18e825270af2f);
}

function private function_b73ceb436fed298f(params) {
  level notify(#"hash_b321384b80cbcc2d");

  if(!level.var_625b3a7ed1302925) {
    function_23eb4faff5aa5e38();
    level utility::flag_clear("sq_echoes_activated");
    return;
  }

  if(level.var_625b3a7ed1302925.var_254dfb80f2d7a854) {
    level.var_625b3a7ed1302925.var_254dfb80f2d7a854 function_f8e75eb2ce204b74();
    level.var_625b3a7ed1302925.var_254dfb80f2d7a854.var_c966b63c8a2e3877 = undefined;
    level.var_625b3a7ed1302925.var_254dfb80f2d7a854.bcdisabled = undefined;
    level.var_625b3a7ed1302925.var_254dfb80f2d7a854.var_107a85bc107517bf = undefined;
    level.var_625b3a7ed1302925.var_254dfb80f2d7a854.var_d8b6478c60035b21 = undefined;
    level.var_625b3a7ed1302925.var_254dfb80f2d7a854 zm_quest::disable_specific_player_bgb(0);
    level.var_625b3a7ed1302925.var_254dfb80f2d7a854 val::reset_all("sq_echoes_vals_in_cave");
    level.var_625b3a7ed1302925.var_254dfb80f2d7a854 val::reset_all("sq_echoes_weapons");
    level.var_625b3a7ed1302925.var_254dfb80f2d7a854 val::reset_all("sq_echoes_death_scene");
    level.var_625b3a7ed1302925.var_254dfb80f2d7a854 val::reset_all("sq_echoes_vis");
    s_scene = utility::getStruct("tag_align_hallucination");

    if(s_scene scene::get_state() == "Playing") {
      s_scene thread scene::stop();
    }

    if(level.var_625b3a7ed1302925.var_8a973ff2d3392d4d) {
      level thread scene::remove_scene_func(level.var_625b3a7ed1302925.var_8a973ff2d3392d4d, &function_255a72e41c2a4018, "callback_play");
      level.var_625b3a7ed1302925.var_8a973ff2d3392d4d thread scene::stop();
    }

    level.var_625b3a7ed1302925.var_254dfb80f2d7a854 unlink(1);
    level thread game_utility::fadetoblackforplayerkeepui(level.var_625b3a7ed1302925.var_254dfb80f2d7a854, 0, 0.1);
    level.var_625b3a7ed1302925.var_254dfb80f2d7a854 player::showminimap();
    level.var_625b3a7ed1302925.var_254dfb80f2d7a854 callback::remove(#"player_death", &function_b73ceb436fed298f);
    level.var_625b3a7ed1302925.var_254dfb80f2d7a854 callback::remove(#"player_disconnect", &function_b73ceb436fed298f);
    pbgpostfxbundleend(level.var_625b3a7ed1302925.var_254dfb80f2d7a854, %"cer_zm_ruby_echoes_cave");
    pbgpostfxbundleend(level.var_625b3a7ed1302925.var_254dfb80f2d7a854, %"cer_zm_ruby_echoes_cave_intense");
    pbgpostfxbundleend(level.var_625b3a7ed1302925.var_254dfb80f2d7a854, %"cer_zm_ruby_echoes_cave_intro");
    pbgpostfxbundleend(level.var_625b3a7ed1302925.var_254dfb80f2d7a854, %"cer_zm_ruby_echoes_cave_outro");

    if(level.var_625b3a7ed1302925.var_254dfb80f2d7a854.defaultbasefov) {
      level.var_625b3a7ed1302925.var_254dfb80f2d7a854 modifybasefov(level.var_625b3a7ed1302925.var_254dfb80f2d7a854.defaultbasefov);
    }

    level.var_625b3a7ed1302925.var_254dfb80f2d7a854 capturnrate(999, 999);

    if(params.var_595f125c8f1c5155) {
      var_30f37fb796562d78 = utility::getStruct("sq_echoes_cave_exit");
      level.var_625b3a7ed1302925.var_254dfb80f2d7a854 dontinterpolate();
      level.var_625b3a7ed1302925.var_254dfb80f2d7a854 setOrigin(var_30f37fb796562d78.origin);
      level.var_625b3a7ed1302925.var_254dfb80f2d7a854 setplayerangles(var_30f37fb796562d78.angles);
      playFX(level._effect["teleport_splash_3p"], var_30f37fb796562d78.origin);
    }
  }

  if(level.var_625b3a7ed1302925.var_8d42655160ed67c3) {
    level.var_625b3a7ed1302925.var_8d42655160ed67c3 delete();
  }

  if(level.var_625b3a7ed1302925.var_e0cb2cf80daf02f0) {
    level.var_625b3a7ed1302925.var_e0cb2cf80daf02f0 freescriptable();
  }

  if(level.var_625b3a7ed1302925.var_3cea0c85ade3ba0a.var_cc22bbf14bf916db) {
    level.var_625b3a7ed1302925.var_3cea0c85ade3ba0a.var_cc22bbf14bf916db freescriptable();
  }

  if(level.var_625b3a7ed1302925.var_3cea0c85ade3ba0a) {
    level.var_625b3a7ed1302925.var_3cea0c85ade3ba0a delete();
  }

  if(level.var_625b3a7ed1302925.var_e08fb3ecef124223) {
    level.var_625b3a7ed1302925.var_e08fb3ecef124223 delete();
  }

  if(level.var_625b3a7ed1302925.var_4b1bd9a1fe2cf074) {
    level.var_625b3a7ed1302925.var_4b1bd9a1fe2cf074 delete();
  }

  level.var_625b3a7ed1302925.var_d6e9d29777fe9078 = undefined;
  deactivateworldevent("we_lgt_nikolai_sq_a1");
  deactivateworldevent("we_lgt_nikolai_sq_b1");
  deactivateworldevent("we_lgt_nikolai_sq_a2");
  deactivateworldevent("we_lgt_nikolai_sq_b2");
  deactivateworldevent("we_lgt_nikolai_sq_a3");
  deactivateworldevent("we_lgt_nikolai_sq_b3");
  deactivateworldevent("we_lgt_nikolai_sq_c3");
  deactivateworldevent("we_lgt_nikolai_sq_d3");
  function_5ac44e521ff444f8();
}

function private function_5ac44e521ff444f8(player) {
  level utility::flag_clear("sq_echoes_activated");
  level utility::flag_clear("sq_echoes_begin");
  level utility::flag_clear("sq_echoes_in_cave");
  level utility::flag_clear("sq_echoes_toor_interact");
  level utility::flag_clear("sq_echoes_spawn_toor");
  level utility::flag_clear("sq_echoes_shade_attack_time_up");
  level utility::flag_clear("sq_echoes_cave_ending");
  level utility::flag_clear("sq_echoes_cave_complete");
  level utility::flag_clear("sq_echoes_exit_complete");

  if(player) {
    if(!isDefined(level.var_625b3a7ed1302925.var_58e9b8de8d7aede2)) {
      level.var_625b3a7ed1302925.var_58e9b8de8d7aede2 = [];
    }

    level.var_625b3a7ed1302925.var_58e9b8de8d7aede2[level.var_625b3a7ed1302925.var_58e9b8de8d7aede2.size] = player;
    player.var_c966b63c8a2e3877 = undefined;
    player.var_d8b6478c60035b21 = undefined;
  }

  level.var_625b3a7ed1302925.var_254dfb80f2d7a854 = undefined;
  level thread zm_quest::function_80abdea0cd4c89a7(#"hash_13a91aea61aad80e", #"toy_interact");
}

function private function_69d18e825270af2f(params) {
  if(level utility::flag("sq_echoes_activated") && level.var_625b3a7ed1302925.var_254dfb80f2d7a854 && arraycontains(params.var_957e9d25e3f9e03, level.var_625b3a7ed1302925.var_254dfb80f2d7a854)) {
    level thread function_b73ceb436fed298f({
      #var_595f125c8f1c5155: 1
    });
  }
}

function private function_93710e83257200db(player) {
  if(player operator::getoperatorref() == % "sat_rus_pl_magenta") {
    return true;
  }

  if(getdvarint(@ "hash_d1782feba257ea89", 0)) {
    return true;
  }

  return false;
}

function private function_25c270ba1815b151() {
  var_932a1e1237cef33e = [];

  foreach(player in level.players) {
    if(function_93710e83257200db(player)) {
      var_932a1e1237cef33e[var_932a1e1237cef33e.size] = player;
    }
  }

  return var_932a1e1237cef33e;
}

function private play_ambient_vo(v_loc) {
  if(!level.var_625b3a7ed1302925.var_d6e9d29777fe9078) {
    return;
  }

  if(!level.var_625b3a7ed1302925.var_4b1bd9a1fe2cf074) {
    level.var_625b3a7ed1302925.var_4b1bd9a1fe2cf074 = utility::spawn_model("tag_origin", v_loc);
  } else {
    level.var_625b3a7ed1302925.var_4b1bd9a1fe2cf074 dontinterpolate();
    level.var_625b3a7ed1302925.var_4b1bd9a1fe2cf074.origin = v_loc;
  }

  if(!self) {
    return;
  }

  self playsoundtoplayer(level.var_625b3a7ed1302925.var_d6e9d29777fe9078, self, level.var_625b3a7ed1302925.var_4b1bd9a1fe2cf074);
}

function private function_b6f642b7867fa363() {
  val::set("sq_echoes_hallucination", "ignoreme", 1);
  val::set("sq_echoes_hallucination", "freezecontrols", 1);
  val::set("sq_echoes_hallucination", "death", 0);
  val::set("sq_echoes_hallucination", "reload", 0);
}

function private function_f8e75eb2ce204b74(var_157341d7c24eaa86) {
  val::reset_all("sq_echoes_hallucination");
  function_fee9fac4d9234bb9(0);

  if(var_157341d7c24eaa86) {
    self endon(#"death");
    val::set("sq_echoes_hallucination", "ignoreme", 1);
    wait 5;
    val::reset_all("sq_echoes_hallucination");
    val::reset_all("sq_echoes_vals_in_cave");
  }
}

function private function_d299a527e56f2132(var_105d44b16ce5e97d, var_4450ba6666aac19a, var_337a903dfd3158a8 = 0) {
  self endon(#"death_or_disconnect");
  level endon(#"hash_b321384b80cbcc2d");
  function_fee9fac4d9234bb9(0);

  while(self getcurrentweapon().type == "none") {
    waitframe();
  }

  val::set("sq_echoes_weapons", "reload", 0);
  var_961463cd2ff4ea9c = self getgestureanimlength(var_105d44b16ce5e97d);

  if(var_4450ba6666aac19a) {
    utility::function_72b6372d2d8c997(var_4450ba6666aac19a, 1);
  } else {
    self forceplaygestureviewmodel(var_105d44b16ce5e97d);
  }

  wait var_961463cd2ff4ea9c - var_337a903dfd3158a8;

  if(!level utility::flag("sq_echoes_exit_complete")) {
    function_fee9fac4d9234bb9();
  }
}

function private function_fee9fac4d9234bb9(var_c8adbe9ba6cac90f = 1) {
  if(var_c8adbe9ba6cac90f) {
    val::set("sq_echoes_weapons", "weapon", 0);
    val::set("sq_echoes_weapons", "reload", 0);
    return;
  }

  val::set("sq_echoes_weapons", "weapon", 1);
  val::set("sq_echoes_weapons", "reload", 1);
}