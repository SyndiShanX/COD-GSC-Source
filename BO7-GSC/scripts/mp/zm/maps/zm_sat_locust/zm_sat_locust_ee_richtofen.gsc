/***************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\maps\zm_sat_locust\zm_sat_locust_ee_richtofen.gsc
***************************************************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_attractor_manager.gsc;
#using scripts\mp\zm\systems\zm_save.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_knockdown.gsc;
#using script_208a12cbcccbfa63;
#using scripts\mp\common\perks\zombie\zombie_perks.gsc;
#using scripts\mp\interaction.gsc;
#using scripts\mp\zm\systems\weapons\zm_damage.gsc;
#using scripts\mp\common\perks\zombie\perk_m_mod.gsc;
#using scripts\mp\zm\maps\zm_sat_locust\zm_sat_locust_rej.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using script_49e4a4c208f44b76;
#using scripts\mp\zm\systems\zm_round_spawning.gsc;
#using script_4f9ce8d249a99f4a;
#using scripts\mp\zm\maps\zm_sat_locust\zm_sat_locust_util.gsc;
#using scripts\mp\zm\systems\zm_round_logic.gsc;
#using script_7c5632db7555b4f5;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\anim\dialogue;
#using scripts\anim\utility;
#using scripts\common\callbacks;
#using scripts\common\debug;
#using scripts\common\devgui;
#using scripts\common\hud_util;
#using scripts\common\scene;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\damage;
#using scripts\mp\laststand;
#using scripts\mp\loot\common_item;
#using scripts\mp\operator;
#using scripts\mp\supers;

#namespace namespace_bc6cf6669176d9b1;

function private autoexec __init__system__() {
  system::register(#"hash_ff7a8692bfd9781d", #"zm_quest", &pre_main, &post_main);
}

function private pre_main() {
  if(!getdvarint(@ "hash_427ebffc772911dd", 0) || isusingmatchrulesdata() && !getmatchrulesdata("zmData", "sideContentEnabled") || !getdvarint(@ "hash_627fb37fdb9b935c", 1)) {
    return;
  }

  level._effect["richtofen_door_open"] = loadfxasset("vfx_sat_levels_zm_locust_ee_room_door_opening_dust");
  level._effect["richtofen_door_close"] = loadfxasset("vfx_sat_levels_zm_locust_ee_room_door_closing_dust");
  level._effect["richtofen_door_under_smoke"] = loadfxasset("vfx_sat_levels_zm_locust_ee_room_under_door_smoke");
  level._effect["richtofen_prop_spawn"] = loadfxasset("vfx_sat_levels_zm_locust_debris_aether_disapper");
  level._effect["richtofen_dig_medal"] = loadfxasset("vfx_t10_gameplay_zm_ai_zai_dsm_arm");
  level._effect["richtofen_lid_off"] = loadfxasset("vfx_t10_levels_sp_storm_stm_gib_kill_lrg_chunks");
  utility::add_fx("richtofen_teleport_out", "vfx_sat_firefly_player_teleporting_out");
  utility::add_fx("richtofen_crystal", "vfx_sat_levels_zm_locust_115_motes");
  utility::add_fx("richtofen_camera", "vfx_sat_levels_zm_mote_camera_01");
  level.var_b78234c79bc24b97 = {
    #var_4a1630a7ec169dff: getdvarint(@ "hash_e1b4251909292920", 1), #var_cc16d15d20cb8ac5: getdvarint(@ "hash_cde979a40ef929f0", 60), #var_9483bcaade88c506: getdvarint(@ "hash_b3aefde9122e8341", 300), #var_f851405bf5428000: getdvarint(@ "hash_f33edd5e6333bad3", 15), #var_86d2f0958d6cf54b: getdvarfloat(@ "hash_658e7814a9dd4fa2", 5), #var_daface91b18978b9: getdvarfloat(@ "hash_ad4aaa0aea77c23e", 0.25), #var_fd90b188d7de6f4a: getdvarint(@ "hash_a8e7811b57fc4623", 1), #var_148cb15597bd6e10: getdvarint(@ "hash_a02013c99f639f18", 15), #var_c026ddb66595eb4e: [], #zombies: []
  };
  zm_quest::register_quest_step(#"hash_ff7a8692bfd9781d", #"melee_barrel", &function_7d6d613ab952c071, &function_60062348e78b78d6);
  zm_quest::register_quest_step(#"hash_ff7a8692bfd9781d", #"collect_medal", &function_7d6d5e3ab952b9d8, &function_60062248e78b76a3);
  zm_quest::register_quest_step(#"hash_ff7a8692bfd9781d", #"read_notes", &function_7d6d5f3ab952bc0b, &function_60062148e78b7470);
  zm_quest::register_quest_step(#"hash_ff7a8692bfd9781d", #"hash_45db1cbd2969cb8a", &function_e963d59dc8feaa07, &function_66f87d6979309cf4);
  zm_quest::register_quest_step(#"hash_ff7a8692bfd9781d", #"hash_45db1bbd2969c9d7", &function_e963d69dc8feac3a, &function_66f880697930a38d);
  zm_quest::register_quest_step(#"hash_ff7a8692bfd9781d", #"hash_45db1abd2969c824", &function_e963d79dc8feae6d, &function_66f87f697930a15a);
  zm_quest::register_quest_step(#"hash_ff7a8692bfd9781d", #"hash_b5d9fdba380d404b", &function_7d6d643ab952c70a, &function_60062848e78b83d5);
  zm_quest::register_quest_step(#"hash_ff7a8692bfd9781d", #"room_interactions", &function_7d6d653ab952c93d, &function_60062748e78b81a2);
  zm_quest::register_quest_step(#"hash_ff7a8692bfd9781d", #"balance_scale", &function_3fd49f9e08230205, &function_c0b54769bbf47a32);
  zm_quest::register_quest_step(#"hash_ff7a8692bfd9781d", #"tune_radio", &function_3fd49c9e0822fb6c, &function_c0b54669bbf477ff);
  zm_quest::register_quest_step(#"hash_ff7a8692bfd9781d", #"return_sword", &function_3fd49d9e0822fd9f, &function_c0b54569bbf475cc);
  zm_quest::register_quest_step(#"hash_ff7a8692bfd9781d", #"hash_872d47032037d8b3", &function_7d6d623ab952c2a4, &function_60062648e78b7f6f);
  zm_quest::register_quest_step(#"hash_ff7a8692bfd9781d", #"hash_87c9b969b79d70ab", &function_7d6d633ab952c4d7, &function_60062548e78b7d3c);
  zm_quest::register_quest_step(#"hash_ff7a8692bfd9781d", #"hash_6db2651f31d07a4c", &function_7d6d583ab952aca6, &function_60062c48e78b8ca1);

  debug_init();
}

function private post_main() {
  level thread function_5c745d4d6c8aa887();

  if(!getdvarint(@ "hash_427ebffc772911dd", 0) || isusingmatchrulesdata() && !getmatchrulesdata("zmData", "sideContentEnabled") || !getdvarint(@ "hash_627fb37fdb9b935c", 1)) {
    level thread function_a43d6b0eece5999b();
    return;
  }

  if(isofflinetoolrun(31)) {
    return;
  }

  init_dialog();
  level thread function_44f005c492157755();
  level thread function_5431bd441190b0();
  level thread function_b127195ef7ad5ed6();
  level thread function_9fc82136c9f72ab2();
  level thread function_c419e99e4f96232b();
  level thread function_9faf2ce6e7d814da();
  level callback::add("on_round_start", &function_1c2ab91e77f0c6ae);
  zm_save::function_1f44a48caae2acbf();
  level thread function_de5f58d24b50c16();
  level thread zm_quest::start_quest(#"hash_ff7a8692bfd9781d");
}

function private function_a43d6b0eece5999b() {
  var_81b44b5640e7d21f = [];
  var_cce62a7c2036fdd0 = utility::getStructArray("rr_3_side");
  var_9fb261ba8fcd5dc2 = utility::getStructArray("rr_3_end");
  var_ceaa7f1f6b3f547c = arraycombine(var_cce62a7c2036fdd0, var_9fb261ba8fcd5dc2);

  foreach(var_c9d01d7ab0239b9b in var_ceaa7f1f6b3f547c) {
    scriptable = getentitylessscriptablearray(%"t10_door_wooden_panel_03_painted_left_mp", undefined, var_c9d01d7ab0239b9b.origin, 100)[0];

    if(!scriptable) {
      scriptable = getentitylessscriptablearray(%"t10_door_wooden_panel_03_painted_right_mp", undefined, var_c9d01d7ab0239b9b.origin, 100)[0];
    }

    if(scriptable) {
      var_81b44b5640e7d21f[var_81b44b5640e7d21f.size] = scriptable;
    }
  }

  var_6aecb96a7229dace = getEntArray("rr_3_clip", #targetname);

  foreach(clip in var_6aecb96a7229dace) {
    clip hide();
  }

  for(i = 1; i < 4; i++) {
    world_event = "we_rr_3_torch_0" + i;
    activateworldevent(world_event);
  }

  var_532dd15f9d28d89 = getentitylessscriptablearray(%"sat_zm_prop_benjamin");
  utility::flag_wait("scriptables_ready");

  foreach(door in var_81b44b5640e7d21f) {
    door scriptabledoorfreeze(1);
  }

  foreach(banner in var_532dd15f9d28d89) {
    banner setscriptablepartstate(#"hash_9bfe735c9237d99c", #"disabled");
    spawnscriptable(%"sat_zm_prop_benjamin", banner.origin, banner.angles, undefined, function_67b78af3c33ac9a8(0.65));
  }
}

function private function_7d6d613ab952c071(skipped, var_e4988207ae5366a6) {
  if(skipped || var_e4988207ae5366a6) {
    return;
  }

  barrel = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_b5955f59f59f5cad");
  barrel namespace_d50fa30cd4ed0709::function_616a001ab0405289(&function_f4cdb6cb470e289e);
  barrel callback::add(#"hash_11e40a4909e138f7", &function_e6bb5c321ccf3823);
  barrel.health = 9999;
  barrel.var_af70f02bb9462edd = 1;
  barrel.var_436fc13baa7377d8 = 1;
  barrel.var_18d4007b123c953a = 0;
  level callback::add("on_round_end", &function_c61ea7af5e720fa4);
  level callback::add("on_round_start", &function_e5304b2df8d77d5d);
  utility::flag_wait(#"hash_69f4598d347b7803");
}

function private function_60062348e78b78d6(skipped, var_e4988207ae5366a6) {
  profilestart();
  level callback::remove(#"player_spawned", &function_cb6ed8534a92f413);
  level callback::remove("on_round_end", &function_c61ea7af5e720fa4);
  level callback::remove("on_round_start", &function_e5304b2df8d77d5d);
  barrel = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_b5955f59f59f5cad");
  barrel namespace_d50fa30cd4ed0709::function_c31f9d79d5ceb7ec(&function_f4cdb6cb470e289e);
  barrel callback::remove(#"hash_11e40a4909e138f7", &function_e6bb5c321ccf3823);

  if(skipped || var_e4988207ae5366a6) {
    if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_b5955f59f59f5cad")) {
      barrel = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_b5955f59f59f5cad");
      barrel.var_af70f02bb9462edd = 0;
      barrel setscriptablepartstate(#"base", #"open");
      barrel notify(#"hash_36d1e76fbec85879");

      if(barrel.sound_ent) {
        barrel.sound_ent delete();
      }
    }

    utility::flag_set(#"hash_69f4598d347b7803");
  }

  profilestop();
}

function private function_5c745d4d6c8aa887() {
  barrel = getentitylessscriptablearray(%"sat_zm_prop_barrel_02")[0];

  if(!barrel) {
    return;
  }

  barrel.var_de237810227422aa = utility::getStruct("sean_base");
  barrel.lid = utility::spawn_model(%"sat_zm_sean_02", barrel.var_de237810227422aa.origin, barrel.var_de237810227422aa.angles);
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_b5955f59f59f5cad", barrel);
}

function private function_de5f58d24b50c16() {
  if(!zm_save::function_1dda3554974a999e()) {
    return;
  }

  if(utility::flag(#"hash_69f4598d347b7803")) {
    while(!level.players || level.players.size == 0) {
      waitframe();
    }

    if(!namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_b5955f59f59f5cad")) {
      return;
    }

    barrel = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_b5955f59f59f5cad");
    players = function_b3370116b1b41c74();

    foreach(player in players) {
      barrel.lid hidefromplayer(player);
    }
  }
}

function private function_f4cdb6cb470e289e(params) {
  if(!isPlayer(params.eattacker)) {
    return 0;
  }

  if(!function_5e76bbfccc62b846(params.eattacker) && !level.var_b78234c79bc24b97.var_4f4d1954fb08ab) {
    self.var_18d4007b123c953a = 1;
    return 0;
  }

  if(zm_round_logic::function_c00961f92fc28240() < level.var_b78234c79bc24b97.var_148cb15597bd6e10 && !level.var_b78234c79bc24b97.var_4f4d1954fb08ab) {
    self.var_18d4007b123c953a = 1;
    return 0;
  }

  if(level.var_b78234c79bc24b97.var_842c2510ee81cb27) {
    self.var_18d4007b123c953a = 1;
    return 0;
  }

  if(params.smeansofdeath != "MOD_MELEE") {
    self.var_18d4007b123c953a = 1;
    return 0;
  }

  if(utility::flag("zm_vote_active") || utility::flag("mq_encounter_starting")) {
    self notify(#"hash_36d1e76fbec85879");

    if(self.sound_ent) {
      self.sound_ent stopsounds();
    }

    level.var_b78234c79bc24b97.var_842c2510ee81cb27 = 1;
    level.var_b78234c79bc24b97.var_230e4882e689d987 = 0;
    self.var_18d4007b123c953a = 1;
    return 0;
  }

  self.var_18d4007b123c953a = 0;

  if(!params.eattacker namespace_d3eea05efd01cb21::function_6755e68908f3fde7()) {
    self notify(#"hash_36d1e76fbec85879");

    if(self.sound_ent) {
      self.sound_ent stopsounds();
    }

    if(!level.var_b78234c79bc24b97.dialog.var_47203fc1e763c413.played) {
      level.var_b78234c79bc24b97.dialog.var_47203fc1e763c413.played = 1;
      params.eattacker thread function_5ca0e2e5f6c2bd68(level.var_b78234c79bc24b97.dialog.var_47203fc1e763c413);
    }

    level.var_b78234c79bc24b97.var_842c2510ee81cb27 = 1;
    level.var_b78234c79bc24b97.var_230e4882e689d987 = 0;
    return 0;
  }

  return self.health;
}

function private function_e6bb5c321ccf3823(params) {
  self notify(#"hash_36d1e76fbec85879");

  if(self.sound_ent) {
    self.sound_ent stopsounds();
  }

  self setscriptablepartstate(#"base", #"open");
  playFX(utility::getfx("richtofen_lid_off"), self.lid.origin, undefined, anglestoup(self.lid.angles), params.eattacker);

  foreach(player in level.players) {
    if(function_5e76bbfccc62b846(player) || level.var_b78234c79bc24b97.var_4f4d1954fb08ab) {
      self.lid hidefromplayer(player);
    }
  }

  self.lid notsolid();

  if(self.sound_ent) {
    params.eattacker playsoundtoplayer("evt_ee_barrel_lid_open", params.eattacker, self.sound_ent);
    self.sound_ent utility::delaycall(1, &delete);
  }

  var_8b27310baeb9a744 = utility::getStruct("rutherford_pickup");
  params.eattacker thread function_c81e7738b703d3be(vectortoangles(var_8b27310baeb9a744.origin - params.eattacker utility::function_cb612570614b3()), 0.5, 1);
  function_60c1cfc5c448f9aa(params.eattacker, 1, 2);
  function_6facddde2f4fd0f(params.eattacker, undefined, 0, 1, 1);
  utility::flag_set(#"hash_69f4598d347b7803");
}

function private function_c61ea7af5e720fa4(params) {
  if(params.roundnumber < level.var_b78234c79bc24b97.var_148cb15597bd6e10 && !level.var_b78234c79bc24b97.var_4f4d1954fb08ab || utility::flag("richtofen_on_cooldown")) {
    return;
  }

  if(zm_round_spawning::function_2aca523b730669ad(params.roundnumber + 1)) {
    if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_b5955f59f59f5cad")) {
      barrel = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_b5955f59f59f5cad");
      barrel notify(#"hash_36d1e76fbec85879");

      if(barrel.sound_ent) {
        barrel.sound_ent stopsounds();
      }

      level.var_b78234c79bc24b97.var_842c2510ee81cb27 = 1;
      level.var_b78234c79bc24b97.var_230e4882e689d987 = 0;
    }
  }
}

function private function_e5304b2df8d77d5d(params) {
  if(params.roundnumber < level.var_b78234c79bc24b97.var_148cb15597bd6e10 && !level.var_b78234c79bc24b97.var_4f4d1954fb08ab || level.var_b78234c79bc24b97.var_230e4882e689d987 || utility::flag("richtofen_on_cooldown")) {
    return;
  }

  foreach(player in level.players) {
    player thread function_cb6ed8534a92f413();
  }

  level.var_b78234c79bc24b97.var_230e4882e689d987 = 1;
  level.var_b78234c79bc24b97.var_842c2510ee81cb27 = 0;

  if(!level callback::exists(#"player_spawned", &function_cb6ed8534a92f413)) {
    level callback::add(#"player_spawned", &function_cb6ed8534a92f413);
  }
}

function private function_cb6ed8534a92f413(params) {
  self notify(#"hash_a01da66957bc28cf");
  self endon(#"hash_a01da66957bc28cf");
  level endon(#"game_ended", #"zm_game_over");
  self endon(#"death_or_disconnect");

  if(!isPlayer(self) || !function_5e76bbfccc62b846(self) && !level.var_b78234c79bc24b97.var_4f4d1954fb08ab) {
    return;
  }

  if(!namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_b5955f59f59f5cad")) {
    return;
  }

  barrel = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_b5955f59f59f5cad");
  barrel endon(#"hash_36d1e76fbec85879");

  if(!barrel.sound_ent || !isent(barrel.sound_ent)) {
    barrel.sound_ent = utility::spawn_model("tag_origin", barrel.origin, barrel.angles);
  }

  while(true) {
    barrel.sound_ent playsoundtoplayer("evt_ee_people_in_the_barrel", self);
    wait 5;
  }

  debug::print3d(barrel, "<dev string:x24>", (0.5, 0, 1), undefined, "<dev string:x3f>", "<dev string:x52>", 1, 1, 50);
}

function private function_7d6d5e3ab952b9d8(skipped, var_e4988207ae5366a6) {
  if(var_e4988207ae5366a6) {
    function_554f1f7cb558813d(0);
    return;
  }

  if(skipped) {
    return;
  }

  if(level.var_b78234c79bc24b97.var_59e94f68452dd416) {
    utility::flag_wait("richtofen_reset_quest");
  }

  var_8b27310baeb9a744 = utility::getStruct("rutherford_pickup");
  item = utility::spawn_model(%"sat_zm_quest_locust_rutherford_01", var_8b27310baeb9a744.origin, var_8b27310baeb9a744.angles);
  item hide();
  item.starting_origin = item.origin;
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_c472b033024b546a", item);

  foreach(player in level.players) {
    if(function_5e76bbfccc62b846(player) || level.var_b78234c79bc24b97.var_4f4d1954fb08ab) {
      item showtoplayer(player);
      player thread function_a429aaf9409bfd35(level.var_b78234c79bc24b97.dialog.var_ecdc61dba28a4817, 8, 15, item);
    }
  }

  item thread function_735c865d2ca55c5a();
  var_2c128fd4a914d93 = interaction::register_interact(item.origin + (0, 0, 5), 60, &function_d26a6867a3afffdd, &function_6e08b6ac54725861);
  var_2c128fd4a914d93 setusableenabled(1);
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_db7198a1fb071209", var_2c128fd4a914d93);
  level callback::add("on_round_end", &function_744b961dcb8e42ab);
  level callback::add("on_round_start", &function_b96ff131c6d94bc8);
  utility::flag_wait(#"hash_69f45a8d347b79b6");
}

function private function_735c865d2ca55c5a() {
  waitframe();
  self playSound("evt_ee_metal_of_valor_spawn");
  self playLoopSound("evt_ee_metal_of_valor_attract_lp");
}

function private function_60062248e78b76a3(skipped, var_e4988207ae5366a6) {
  profilestart();

  if(skipped) {
    utility::flag_set(#"hash_69f45a8d347b79b6");
    function_8729a1d989e9b954(level.players[0]);
    thread function_8191d57a9d90ae17(level.players[0]);
    level thread function_a91c5f801cc3a1be(level.players[0], 0);
    barrel = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_b5955f59f59f5cad");
    barrel.lid hidefromplayer(level.players[0]);
  }

  namespace_e495dd30b8e3f508::function_a70056d3a99eace5(#"hash_c472b033024b546a");
  namespace_e495dd30b8e3f508::function_a70056d3a99eace5(#"hash_db7198a1fb071209");
  level callback::remove("on_round_end", &function_744b961dcb8e42ab);
  level callback::remove("on_round_start", &function_b96ff131c6d94bc8);
  level.var_b78234c79bc24b97.var_59e94f68452dd416 = 1;
  profilestop();
}

function private function_d26a6867a3afffdd(player) {
  if(!function_5e76bbfccc62b846(player) && !level.var_b78234c79bc24b97.var_4f4d1954fb08ab) {
    return;
  }

  if(!zm_quest::function_f98968f17772726c(1) || utility::flag("zm_vote_active") || utility::flag("mq_encounter_starting")) {
    return;
  }

  self setusableenabled(0);
  thread function_58d2712a43c3c455(player);
}

function private function_58d2712a43c3c455(player) {
  self notify(#"hash_55155db56eb8924a");
  self endon(#"hash_55155db56eb8924a");
  level endon(#"hash_69f45a8d347b79b6");
  player endon(#"disconnect");

  if(!isDefined(self.var_b9ddea02f9288501)) {
    self.var_b9ddea02f9288501 = 4;
  }

  player setscriptablepartstate(#"locust_echo_sfx", #"medal_digging");
  self notify(#"hash_d2182629b3770422");
  self.digging = 1;

  if(self.var_ad1ea99fc9bf2e2d) {
    var_35720e0cce347ecb = (gettime() - self.var_ad1ea99fc9bf2e2d) / 1000;
    self.var_b9ddea02f9288501 = min(self.var_b9ddea02f9288501 + var_35720e0cce347ecb, 4);
    self.falling = 0;
  }

  thread function_1e036659c8ad1dda();
  params = {
    #var_27fce690e19877a5: 1, #var_c606ae2ef145f67e: &"zm_sat_locust/ee_richtofen_digging", #use_object: self, #hold_time: self.var_b9ddea02f9288501, #var_d7c6a535c5ff30e1: #"hash_b1865f590cd6184f"};
  result = player zm_quest::function_e4eb2d1c1bd8fc4e(params);
  self.digging = 0;

  if(player) {
    player setscriptablepartstate(#"locust_echo_sfx", #"off");
  }

  if(result) {
    var_8b27310baeb9a744 = utility::getStruct("rutherford_pickup");
    var_9b9f6779879f26ba = var_8b27310baeb9a744.origin + (0, 0, 2);
    var_87bb286c1ed9b829 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_c472b033024b546a");
    var_87bb286c1ed9b829 moveTo(var_9b9f6779879f26ba, 0.1);
    interaction::function_9dc19595e406d839(&function_385940719aeb9403);
    utility::delaycall(0.1, &setusableenabled, 1);
    return;
  }

  end_time = gettime();
  use_time = (end_time - self.start_time) / 1000;
  self.var_b9ddea02f9288501 = max(self.var_b9ddea02f9288501 - use_time + 0.1, 0.1);
  thread function_236e0c23f7d6a127();
  utility::delaycall(0.35, &setusableenabled, 1);
}

function private function_385940719aeb9403(player) {
  if(!function_5e76bbfccc62b846(player) && !level.var_b78234c79bc24b97.var_4f4d1954fb08ab) {
    return;
  }

  if(!zm_quest::function_f98968f17772726c(1) || utility::flag("zm_vote_active") || utility::flag("mq_encounter_starting") || utility::flag("rr_3_is_busy")) {
    return;
  }

  self setusableenabled(0);
  utility::flag_set("rr_3_is_busy");
  level.var_b78234c79bc24b97.var_59e94f68452dd416 = 1;
  namespace_e495dd30b8e3f508::function_63a23256772ea1b9(player);
  player thread utility::callsharedfunc(#"intel", #"collect_intel", "zmintel_sat_locust_artifact_3");
  level.var_b78234c79bc24b97 notify(#"hash_4dbc6c6709ac4a5e");
  medal = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_c472b033024b546a");

  if(medal) {
    medal stoploopsound();
  }

  medal dialogue::stop_dialogue();
  medal utility::delaycall(level.framedurationseconds, &delete);
  function_8729a1d989e9b954(player);
  thread function_8191d57a9d90ae17(player);
  player function_5ca0e2e5f6c2bd68(level.var_b78234c79bc24b97.dialog.var_67304a617ee4886a);
  wait 1;
  level thread function_a91c5f801cc3a1be(player);
  utility::delaycall(0.5, &delete);
}

function private function_1e036659c8ad1dda() {
  self notify(#"hash_f1dc3bb9a579e228");
  self endon(#"hash_f1dc3bb9a579e228");
  level endon(#"hash_69f45a8d347b79b6");
  var_87bb286c1ed9b829 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_c472b033024b546a");
  var_4c1cb74fbd599725 = var_87bb286c1ed9b829;
  self.start_time = gettime();

  if(!isDefined(self.var_a93bd4169459a1fa)) {
    self.var_a93bd4169459a1fa = 0;
  }

  var_3fbdfe9a26217ff7 = int(16);
  var_dec679b813642c54 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_b5955f59f59f5cad").lid;

  while(self.digging) {
    if(self.var_a93bd4169459a1fa < var_3fbdfe9a26217ff7 && var_4c1cb74fbd599725.origin[2] < var_4c1cb74fbd599725.starting_origin[2] + 2) {
      self.var_a93bd4169459a1fa++;
      var_4c1cb74fbd599725 movez(0.125, 0.25);

      if(self.var_a93bd4169459a1fa % 4 == 0) {
        playFX(utility::getfx("richtofen_dig_medal"), var_dec679b813642c54.origin + (0, 0, -2), undefined, anglestoright(var_dec679b813642c54.angles));
      }
    }

    wait 0.25;
  }
}

function private function_236e0c23f7d6a127() {
  self notify(#"hash_3e44a20e62406339");
  self endon(#"hash_3e44a20e62406339");
  level endon(#"hash_69f45a8d347b79b6");
  self endon(#"hash_d2182629b3770422");
  var_87bb286c1ed9b829 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_c472b033024b546a");
  var_4c1cb74fbd599725 = var_87bb286c1ed9b829;
  self.var_ad1ea99fc9bf2e2d = gettime();
  self.falling = 1;

  while(!self.digging && self.falling) {
    self.var_a93bd4169459a1fa--;
    var_4c1cb74fbd599725 movez(-0.125, 0.25);
    wait 0.25;

    if(self.var_a93bd4169459a1fa <= 0) {
      break;
    }
  }
}

function private function_6e08b6ac54725861(interact, player) {
  return {
    #string: &"", #type: "HINT_NOICON"};
}

function private function_8729a1d989e9b954(player) {
  player val::set(#"hash_89a71cc4ef3c8f78", "fire", 0);
  player val::set(#"hash_90e7a906e736a9ba", "weapon_switch", 0);
  player val::set(#"hash_90e7a906e736a9ba", "killstreaks", 0);
  player val::set(#"hash_90e7a906e736a9ba", "death", 0);
  player val::set(#"hash_90e7a906e736a9ba", "weapon_pickup", 0);
  player val::set(#"hash_90e7a906e736a9ba", "overlord_locked_priority", 150);
  player val::set(#"hash_90e7a906e736a9ba", "supers", 0);
  player val::set(#"hash_e5a70e25939f301e", "allow_battlechatter_vo", 0);
  player val::set(#"hash_d952e388d2ee6de", "interactions", 0);

  if(!level callback::exists(#"player_disconnect", &on_player_disconnect)) {
    level callback::add(#"player_disconnect", &on_player_disconnect);
  }

  if(!level callback::exists("zm_exfil_started", &function_69d18e825270af2f)) {
    level callback::add("zm_exfil_started", &function_69d18e825270af2f);
  }
}

function private function_8191d57a9d90ae17(player) {
  player endon(#"disconnect");
  destination = utility::function_f1933af772476229(level.var_8fe3af26d8a02f6e.var_b705fc2219a6bf9b);

  if(!destination) {
    return;
  }

  if(destination.in_use && destination.player) {
    destination notify(#"hash_6af4da4bf85e432f");
    destination notify(#"hash_24d02f19befb76ac");
    waitframe();
  }

  destination.in_use = 1;
  destination.player = player;
}

function private function_a91c5f801cc3a1be(player, delay = 2) {
  level.var_b78234c79bc24b97 endon(#"hash_4d3a1aa99b571e5");
  player endon(#"death_or_disconnect");
  player thread function_da56c29c7485e84();
  player.var_420915a121e1cc41 = 1;
  player.var_d8b6478c60035b21 = 1;
  barrel = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_b5955f59f59f5cad");
  barrel.lid solid();

  if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_4860e75af5ae1a25")) {
    namespace_e495dd30b8e3f508::function_222215ce3aef9da1(#"hash_4860e75af5ae1a25", player);
  } else {
    namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_4860e75af5ae1a25", player);
  }

  pbgpostfxbundlestart(player, %"cer_zm_topaz_sam_teleport");
  player playsoundevent(%"hash_542b4e0e7408edf4", player);
  level musicbank_utility::function_5aca66c390aa347d(player, #"hash_7e0d7f3390bf563e");
  player setscriptablepartstate(#"locust_echo_sfx", #"trans_in");

  if(delay > 0) {
    wait delay;
  }

  player hud_util::fade_out(0.5, "white");
  playFX(utility::getfx("richtofen_teleport_out"), player.origin);
  pbgpostfxbundleend(player, %"cer_zm_topaz_sam_teleport");
  player val::set(#"hash_d952e388d2ee6de", "allow_movement", 0);
  player val::set(#"hash_90e7a906e736a9ba", "show_hud", 0);
  player function_347b9b0d161d82a8();
  wait 0.5;

  while(true) {
    has_weapon = 0;
    weapons = player getweaponslist("primary");

    foreach(weapon in weapons) {
      if(weapon.basename == "sat_sm_mammoth_mp") {
        has_weapon = 1;
        break;
      }
    }

    if(has_weapon) {
      break;
    }

    waitframe();
  }

  player namespace_e34b8c1692e43f7d::function_49271b9f192f91af();
  function_accbd28aba263c0b();
  destination = utility::function_f1933af772476229(level.var_8fe3af26d8a02f6e.var_b705fc2219a6bf9b);
  player namespace_e34b8c1692e43f7d::function_6b4a863987e3a49(destination.origin, vectortoangles(destination.origin - player.origin));
  player namespace_e34b8c1692e43f7d::function_241d85333be1a0d8(1);
  wait 1;
  player function_5ca0e2e5f6c2bd68(level.var_b78234c79bc24b97.dialog.var_5e6c1bbf08406e7c);
  player namespace_e34b8c1692e43f7d::function_5e6fbf9ef5db2557(destination.origin, 0, destination.angles, 1);
  player val::reset(#"narrative_room", "offhand_weapons");
  player playsoundevent(%"sndevent_teleportation_end_3d");
  utility::flag_set("rr_3_teleport_done");
  utility::flag_set_delayed(#"hash_69f45a8d347b79b6", 1);
  player val::reset_all(#"hash_d952e388d2ee6de");
}

function private function_accbd28aba263c0b() {
  var_9576e1ac2eb09dab = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_e0686e511fd5ae25");

  foreach(var_d72ed0e180b1eb87 in var_9576e1ac2eb09dab) {
    foreach(door in var_d72ed0e180b1eb87) {
      door function_af970380f0e1e43();
    }
  }

  var_ac175a90c53c4187 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_c1cc810120bdd85");

  foreach(statue in var_ac175a90c53c4187) {
    statue setscriptablepartstate(#"hash_b6ec689fb0709622", #"hash_f23ce1f694ad85b7");

    if(statue.script_noteworthy == "4") {
      statue setscriptablepartstate(#"animation", #"hash_f9d4a274785877bd");

      if(!namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_f558e8cbd2ac98fd")) {
        namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_f558e8cbd2ac98fd", statue);
      }

      continue;
    }

    if(statue.script_noteworthy == "5") {
      statue setscriptablepartstate(#"animation", #"hash_f9d4a274785877bd");

      if(!namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_5c78c243ae975468")) {
        namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_5c78c243ae975468", statue);
      }
    }
  }

  var_a38cd54ec83b98d2 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_c23493f42f049840");

  foreach(section in var_a38cd54ec83b98d2) {
    foreach(loc in section.var_e77dac4d507980ef) {
      loc.sword = utility::spawn_model(%"sat_zm_prop_lysander_02", loc.origin, loc.angles);
    }

    section.var_8179f20815122df5 show();
    section.var_8179f20815122df5 disconnectPaths();
  }

  activateworldevent("we_rr_3_cr_torch_01_a");
  activateworldevent("we_rr_3_cr_torch_01_b");
  staged_items = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_67940ffe36651660");

  foreach(item in staged_items) {
    item setscriptablepartstate(item function_84ad2f70189ee7c3(), #"hidden");
  }

  if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_8c6c3edc1e8ad014")) {
    Wallbuy = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_8c6c3edc1e8ad014");
    Wallbuy.var_4714d5bb73b2904e = Wallbuy.origin;
    Wallbuy.origin += anglestoleft(Wallbuy.angles) * 100;
  }

  var_aff160ea473d073e = [];
  var_5053d22452be47b8 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_c5da6c6636303fae");

  foreach(loc in var_5053d22452be47b8) {
    loc.model = utility::spawn_model(loc.var_97708a4dfeddda24, loc.origin, loc.angles, undefined, loc.var_85a25409cde1adf9);
    var_aff160ea473d073e[var_aff160ea473d073e.size] = loc.model;

    foreach(piece in loc.var_702a08a92243f716) {
      piece.model = utility::spawn_model(loc.var_97708a4dfeddda24, piece.origin, piece.angles, undefined, loc.var_85a25409cde1adf9);
      var_aff160ea473d073e[var_aff160ea473d073e.size] = piece.model;
    }
  }

  radio = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_e17b5081bf45b873");
  radio setscriptablepartstate(#"fx", #"static");
  var_c3b26aaa4eb77e0a = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_68737932a0e23129");
  var_c3b26aaa4eb77e0a.sword = utility::spawn_model(%"sat_zm_prop_lysander_02", var_c3b26aaa4eb77e0a.origin, var_c3b26aaa4eb77e0a.angles);
  var_aff160ea473d073e[var_aff160ea473d073e.size] = var_c3b26aaa4eb77e0a.sword;
  var_64e6c6c74cbb77c2 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_bcf7693ffbf95538");
  var_64e6c6c74cbb77c2.sword = utility::spawn_model(%"sat_zm_prop_lysander_02", var_64e6c6c74cbb77c2.origin, var_64e6c6c74cbb77c2.angles);
  var_aff160ea473d073e[var_aff160ea473d073e.size] = var_64e6c6c74cbb77c2.sword;
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_9fd1d446daeec84c", var_aff160ea473d073e);
}

function private function_af970380f0e1e43(var_39e4dbce42bdb925 = 0.3) {
  self setscriptablepartstate(#"door", hashcat(#"explode_", self.var_be56ef18c58fe922, "_90_no_audio"));
  utility::delaycall(var_39e4dbce42bdb925, &scriptabledoorfreeze, 1);
  earthquake(0.2, 0.5, self.origin, 600);
  playsoundatpos(self.origin, "evt_ee_door_wood_heavy_open");
}

function private function_85c5c849d2a74865(var_b387fd928fd67691 = 1, var_39e4dbce42bdb925 = 0.3) {
  self setscriptablepartstate(#"door", #"closed_quick_no_audio");
  utility::delaycall(var_39e4dbce42bdb925, &scriptabledoorfreeze, 1);
  earthquake(0.2, 0.5, self.origin, 600);

  if(var_b387fd928fd67691) {
    playsoundatpos(self.origin, "evt_ee_door_wood_heavy_close");
  }
}

function private function_744b961dcb8e42ab(params) {
  if(zm_round_spawning::function_2aca523b730669ad(params.roundnumber + 1)) {
    if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_c472b033024b546a")) {
      var_87bb286c1ed9b829 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_c472b033024b546a");
      level.var_b78234c79bc24b97 notify(#"hash_4dbc6c6709ac4a5e");

      if(var_87bb286c1ed9b829 dialogue::is_speaking()) {
        var_87bb286c1ed9b829 dialogue::stop_dialogue();
      }

      var_87bb286c1ed9b829 stoploopsound();
      var_87bb286c1ed9b829 hide();
      var_87bb286c1ed9b829.var_d311010f531ea6a3 = 1;
    }

    if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_db7198a1fb071209")) {
      var_2c128fd4a914d93 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_db7198a1fb071209");
      var_2c128fd4a914d93 setusableenabled(0);
    }
  }
}

function private function_b96ff131c6d94bc8(params) {
  if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_c472b033024b546a") && namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_c472b033024b546a").var_d311010f531ea6a3) {
    var_87bb286c1ed9b829 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_c472b033024b546a");

    foreach(player in level.players) {
      if(function_5e76bbfccc62b846(player) || level.var_b78234c79bc24b97.var_4f4d1954fb08ab) {
        var_87bb286c1ed9b829 showtoplayer(player);
        player thread function_a429aaf9409bfd35(level.var_b78234c79bc24b97.dialog.var_ecdc61dba28a4817, 8, 15, var_87bb286c1ed9b829);
      }
    }

    var_87bb286c1ed9b829 thread function_735c865d2ca55c5a();
    var_87bb286c1ed9b829.var_d311010f531ea6a3 = undefined;

    if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_db7198a1fb071209")) {
      var_2c128fd4a914d93 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_db7198a1fb071209");
      var_2c128fd4a914d93 setusableenabled(1);
    }
  }
}

function private function_7d6d5f3ab952bc0b(skipped, var_e4988207ae5366a6) {
  utility::flag_wait("rr_3_teleport_done");

  if(skipped || var_e4988207ae5366a6) {
    return;
  }
}

function private function_60062148e78b7470(skipped, var_e4988207ae5366a6) {
  profilestart();

  if(skipped || var_e4988207ae5366a6) {
    utility::flag_set(#"hash_69f45b8d347b7b69");
  }

  profilestop();
}

function private function_44f005c492157755() {
  function_fd187eb0a7a0ab56();
  var_7335336bed9036eb = getEnt("rr_3_door_l", #targetname);
  var_7335336bed9036eb.var_34bdc3d5f85fe13b = utility::getStruct("door_rotate_ref_left");
  var_7335336bed9036eb.clip = getEnt("rr_3_clip_l", #targetname);
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_85c40662d036ce09", var_7335336bed9036eb);
  var_e86b829eba0726f4 = getEnt("rr_3_door_r", #targetname);
  var_e86b829eba0726f4.var_34bdc3d5f85fe13b = utility::getStruct("door_rotate_ref_right");
  var_e86b829eba0726f4.clip = getEnt("rr_3_clip_r", #targetname);
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_2f43681c3d55276a", var_e86b829eba0726f4);
  var_2a3a20e8a395347 = spawnscriptable(%"sat_zm_prop_dixon", (var_7335336bed9036eb.origin + var_e86b829eba0726f4.origin) / 2, var_e86b829eba0726f4.angles + (0, 180, 0));
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_11265e48ac939248", var_2a3a20e8a395347);
  var_cce62a7c2036fdd0 = utility::getStructArray("rr_3_side");
  var_9576e1ac2eb09dab = [[], [], [], []];

  foreach(var_c9d01d7ab0239b9b in var_cce62a7c2036fdd0) {
    scriptable = getentitylessscriptablearray(%"t10_door_wooden_panel_03_painted_left_mp", undefined, var_c9d01d7ab0239b9b.origin, 100)[0];

    if(scriptable) {
      scriptable.var_b18734a96dda7d41 = var_c9d01d7ab0239b9b.script_noteworthy;

      if(var_c9d01d7ab0239b9b.script_noteworthy == "left") {
        scriptable.var_be56ef18c58fe922 = "right";
      } else {
        scriptable.var_be56ef18c58fe922 = "left";
      }

      scriptable.linked_structs = utility::getStructArray(var_c9d01d7ab0239b9b.target);
      var_9576e1ac2eb09dab[var_c9d01d7ab0239b9b.script_index - 1][var_9576e1ac2eb09dab[var_c9d01d7ab0239b9b.script_index - 1].size] = scriptable;
    }
  }

  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_e0686e511fd5ae25", var_9576e1ac2eb09dab);
  var_9fb261ba8fcd5dc2 = utility::getStructArray("rr_3_end");
  var_bb7b696bfa4b0319 = [];

  foreach(var_c9d01d7ab0239b9b in var_9fb261ba8fcd5dc2) {
    scriptable = getentitylessscriptablearray(%"t10_door_wooden_panel_03_painted_left_mp", undefined, var_c9d01d7ab0239b9b.origin, 100)[0];

    if(!scriptable) {
      scriptable = getentitylessscriptablearray(%"t10_door_wooden_panel_03_painted_right_mp", undefined, var_c9d01d7ab0239b9b.origin, 100)[0];
    }

    if(scriptable) {
      scriptable.var_b18734a96dda7d41 = var_c9d01d7ab0239b9b.script_noteworthy;

      if(var_c9d01d7ab0239b9b.script_noteworthy == "left") {
        scriptable.var_be56ef18c58fe922 = "right";
      } else {
        scriptable.var_be56ef18c58fe922 = "left";
      }

      scriptable.linked_structs = utility::getStructArray(var_c9d01d7ab0239b9b.target);
      var_bb7b696bfa4b0319[var_bb7b696bfa4b0319.size] = scriptable;
    }
  }

  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_cde847cf5595a493", var_bb7b696bfa4b0319);
  utility::flag_wait("wallbuy_ready");

  foreach(var_d72ed0e180b1eb87 in var_9576e1ac2eb09dab) {
    foreach(door in var_d72ed0e180b1eb87) {
      door scriptabledoorfreeze(1);
    }
  }

  foreach(door in var_bb7b696bfa4b0319) {
    door scriptabledoorfreeze(1);
  }

  Wallbuy = getentitylessscriptablearray(%"wallbuy_zm_sat_dm_kara")[0];
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_8c6c3edc1e8ad014", Wallbuy);
}

function private function_fd187eb0a7a0ab56() {
  var_ac175a90c53c4187 = getentitylessscriptablearray(%"sat_zm_prop_lysander");
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_c1cc810120bdd85", var_ac175a90c53c4187);
  var_6aecb96a7229dace = getEntArray("rr_3_clip", #targetname);
  var_37bcc696b05f8ba7 = utility::getStructArray("rr_3_block");
  var_570f7bfa8a60c94c = utility::getStructArray("rr_3_note");
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_428498ec210caeb4", var_570f7bfa8a60c94c);
  var_45e39b04f561204d = [];

  for(i = 1; i < 4; i++) {
    world_event = "we_rr_3_torch_0" + i;
    activateworldevent(world_event);
    section = {
      #world_event: world_event, #var_c93f7ef9625038fb: [], #var_e77dac4d507980ef: [], #var_8179f20815122df5: {}, #var_913de41e37eefc73: []
    };

    foreach(statue in var_ac175a90c53c4187) {
      if(int(statue.script_noteworthy) == i) {
        section.var_913de41e37eefc73[section.var_913de41e37eefc73.size] = statue;
      }
    }

    foreach(clip in var_6aecb96a7229dace) {
      if(int(clip.script_noteworthy) == i) {
        section.var_8179f20815122df5 = clip;
        clip hide();
      }
    }

    foreach(prop in var_37bcc696b05f8ba7) {
      if(prop.script_index == i) {
        if(prop.target) {
          prop.var_7f6133414fdf3b14 = utility::getStruct(prop.target);
          section.var_e77dac4d507980ef[section.var_e77dac4d507980ef.size] = prop;
          continue;
        }

        section.var_c93f7ef9625038fb[section.var_c93f7ef9625038fb.size] = prop;
      }
    }

    foreach(note in var_570f7bfa8a60c94c) {
      if(int(note.script_noteworthy) == i) {
        section.note = note;

        switch (i) {
          case 1:
            section.note.var_ead95e6cdd666ebd = &function_74da4d07ad80a00b;
            break;
          case 2:
            section.note.var_ead95e6cdd666ebd = &function_4f51c8e0509721ee;
            break;
          case 3:
            section.note.var_ead95e6cdd666ebd = &function_fe17838573e6a091;
            break;
        }
      }
    }

    var_45e39b04f561204d[var_45e39b04f561204d.size] = section;
  }

  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_c23493f42f049840", var_45e39b04f561204d);
  utility::add_fx(#"richtofen_prop_spawn", "vfx_sat_gameplay_zm_ai_shade_spawning");
}

function private function_f39526366d5e0086(section) {
  level endon(#"game_ended");
  level.var_b78234c79bc24b97 endon(#"hash_4d3a1aa99b571e5");

  foreach(sword in section.var_e77dac4d507980ef) {
    sword.sword moveTo(sword.var_7f6133414fdf3b14.origin, 1);
    sword.sword rotateTo(sword.var_7f6133414fdf3b14.angles, 1);
  }

  wait 0.75;

  foreach(prop in section.var_c93f7ef9625038fb) {
    prop.scriptable = spawnscriptable(prop.script_noteworthy, prop.origin, prop.angles);
    prop.scriptable setscriptablepartstate(#"base", #"closed");

    if(issubstr(prop.script_noteworthy, "ashwood")) {
      playFX(utility::getfx("richtofen_prop_spawn"), prop.origin + (-20, 0, 60));
      earthquake(0.2, 1, prop.origin + (-20, 0, 60), 800);
    }
  }

  section.var_e77dac4d507980ef[0].sword waittill(#"movedone");

  foreach(sword in section.var_e77dac4d507980ef) {
    sword.sword bobbing(anglestoup(sword.sword.angles), randomfloatrange(0.3, 0.7), randomfloatrange(4, 6));
  }

  wait 1.5;
  intel = spawnscriptable(hashcat(%"hash_3273f2e6bd177df5", section.note.script_noteworthy), section.note.origin, section.note.angles);
  intel setscriptablepartstate(#"fx", #"spawn");
  intel.var_ead95e6cdd666ebd = section.note.var_ead95e6cdd666ebd;
  intel.var_d87a58434e30d30c = section;
  interaction::function_2558ae94964fd952(intel, &function_7939c396b26a786a, undefined, undefined, &function_8a7cc71cc7185d8a);
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(hashcat(#"hash_65a4a21ef448a606", section.note.script_noteworthy), intel);
}

function private function_7939c396b26a786a(player) {
  if(level.var_b78234c79bc24b97.var_4b04b0dc1914a0d7) {
    return;
  }

  namespace_e495dd30b8e3f508::function_63a23256772ea1b9(player);
  self setscriptablepartstate(self function_84ad2f70189ee7c3(), #"hidden");
  self setscriptablepartstate(#"fx", #"pick_up");
  level thread[[self.var_ead95e6cdd666ebd]](self.var_d87a58434e30d30c, player);
  utility::delaycall(0.15, &freescriptable);
  player notify(#"rr_3_interact");
}

function private function_8a7cc71cc7185d8a(interact, player) {
  return {
    #string: &"", #type: "HINT_NOICON"};
}

function private function_e963d59dc8feaa07(skipped, var_e4988207ae5366a6) {
  utility::flag_wait("rr_3_teleport_done");

  if(skipped || var_e4988207ae5366a6) {
    return;
  }

  level thread function_dea3f709d0ce58d9();
  utility::flag_wait(#"hash_124ad1ddc7368f9");
}

function private function_66f87d6979309cf4(skipped, var_e4988207ae5366a6) {
  profilestart();

  if(skipped || var_e4988207ae5366a6) {
    utility::flag_set(#"hash_124ad1ddc7368f9");
  }

  profilestop();
}

function private function_dea3f709d0ce58d9() {
  level endon(#"game_ended");
  level.var_b78234c79bc24b97 endon(#"hash_4d3a1aa99b571e5");
  player = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_4860e75af5ae1a25");
  player endon(#"death_or_disconnect");
  player setdemeanorviewmodel("safe", "iw9_ges_demeanor_lowready");
  player val::set(#"hash_23ed4140309e18d4", "move_speed_scale", 0.05);
  pbgpostfxbundlestart(player, %"cer_zm_ruby_echoes_cave");
  player function_11b08751350445fe();
  player val::reset_all(#"hash_d952e388d2ee6de");
  wait 1.5;
  var_9576e1ac2eb09dab = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_e0686e511fd5ae25");
  var_9576e1ac2eb09dab = arrayreverse(var_9576e1ac2eb09dab);

  for(i = 0; i < var_9576e1ac2eb09dab.size; i++) {
    foreach(door in var_9576e1ac2eb09dab[i]) {
      door thread function_85c5c849d2a74865();
    }

    wait 0.25;
  }

  wait 1;
  var_a38cd54ec83b98d2 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_c23493f42f049840");
  deactivateworldevent(var_a38cd54ec83b98d2[1].world_event);
  wait 0.25;
  deactivateworldevent(var_a38cd54ec83b98d2[0].world_event);
  wait 0.25;
  thread door_open(5, 1, 0, 1);
  door_left = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_85c40662d036ce09");
  player thread function_c81e7738b703d3be(vectortoangles(door_left.origin - player utility::function_cb612570614b3()), 1, 1);
  function_60c1cfc5c448f9aa(player, 2, 4.5);
  function_6facddde2f4fd0f(player);
  section = var_a38cd54ec83b98d2[0];

  foreach(statue in section.var_913de41e37eefc73) {
    statue setscriptablepartstate(#"animation", #"hash_f9d4a274785877bd");
    earthquake(0.1, 0.75, statue.origin, 75);
  }

  level function_f39526366d5e0086(section);
  player val::set(#"hash_23ed4140309e18d4", "move_speed_scale", 0.6);
  player thread function_a429aaf9409bfd35(level.var_b78234c79bc24b97.dialog.var_97b71099dc4b3a14, 3, 7);
}

function private function_74da4d07ad80a00b(var_d87a58434e30d30c, player, skipped = 0) {
  level endon(#"game_ended", #"zm_game_over");
  player endon(#"disconnect");
  level.var_b78234c79bc24b97 endon(#"hash_4d3a1aa99b571e5");
  utility::flag_set("rr_3_doc_1_collected");

  if(!skipped) {
    player function_5ca0e2e5f6c2bd68(level.var_b78234c79bc24b97.dialog.var_8a91047b83917dd);
    wait 1;
  }

  foreach(statue in var_d87a58434e30d30c.var_913de41e37eefc73) {
    statue setscriptablepartstate(#"animation", #"hash_49880b01032267ef");
    earthquake(0.1, 0.75, statue.origin, 75);
  }

  if(!skipped) {
    wait 1;
  }

  function_b18910f3ba0d94c1(var_d87a58434e30d30c);
  var_d87a58434e30d30c.var_8179f20815122df5 hide();
  var_d87a58434e30d30c.var_8179f20815122df5 connectpaths();

  if(!skipped) {
    wait 1;
  }

  activateworldevent(var_d87a58434e30d30c.world_event);
  utility::flag_set(#"hash_124ad1ddc7368f9");
}

function private function_de6024fb8f0c9336(doors, var_f2efdd8a9bc340f7 = 10, var_297c9b32e17dde0c = 0) {
  for(i = 0; i < doors.size; i++) {
    doors[i] thread function_445e830bd0828581(var_f2efdd8a9bc340f7);

    if(var_297c9b32e17dde0c && i == doors.size - 1) {
      doors[i] waittill(#"hash_358b5da3b28929e9");
    }
  }
}

function private function_445e830bd0828581(var_f2efdd8a9bc340f7 = 10) {
  for(i = 0; i < var_f2efdd8a9bc340f7; i++) {
    thread function_af970380f0e1e43();
    wait randomfloatrange(0.31, 0.4);
    thread function_85c5c849d2a74865();
    wait randomfloatrange(0.31, 0.4);
  }

  self notify(#"hash_358b5da3b28929e9");
}

function private function_b18910f3ba0d94c1(var_d87a58434e30d30c) {
  level endon(#"game_ended");

  foreach(prop in var_d87a58434e30d30c.var_c93f7ef9625038fb) {
    if(prop.scriptable) {
      prop.scriptable setscriptablepartstate(#"base", #"opening");
    }

    if(issubstr(prop.script_noteworthy, "ashwood")) {
      earthquake(0.2, 1, prop.origin + (-20, 0, 60), 800);
    }
  }

  foreach(sword in var_d87a58434e30d30c.var_e77dac4d507980ef) {
    if(sword.sword) {
      sword.sword delete();
    }
  }
}

function private function_e963d69dc8feac3a(skipped, var_e4988207ae5366a6) {
  utility::flag_wait("rr_3_teleport_done");

  if(skipped || var_e4988207ae5366a6) {
    return;
  }

  section = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_c23493f42f049840")[1];

  foreach(statue in section.var_913de41e37eefc73) {
    statue setscriptablepartstate(#"animation", #"hash_f9d4a274785877bd");
    earthquake(0.1, 0.75, statue.origin, 75);
  }

  level thread function_f39526366d5e0086(section);
  utility::flag_wait(#"hash_124aa1ddc7363e0");
}

function private function_66f880697930a38d(skipped, var_e4988207ae5366a6) {
  profilestart();

  if(skipped || var_e4988207ae5366a6) {
    utility::flag_set(#"hash_124aa1ddc7363e0");
  }

  profilestop();
}

function private function_4f51c8e0509721ee(var_d87a58434e30d30c, player, skipped = 0) {
  level endon(#"game_ended", #"zm_game_over");
  player endon(#"disconnect");
  level.var_b78234c79bc24b97 endon(#"hash_4d3a1aa99b571e5");
  utility::flag_set("rr_3_doc_2_collected");

  if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_c23493f42f049840")) {
    if(namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_c23493f42f049840")[0].note.note) {
      note = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_c23493f42f049840")[0].note.note;
      note freescriptable();
    }
  }

  if(!skipped) {
    wait 1;
    player function_5ca0e2e5f6c2bd68(level.var_b78234c79bc24b97.dialog.var_8a90d47b8391144);
  }

  foreach(statue in var_d87a58434e30d30c.var_913de41e37eefc73) {
    statue setscriptablepartstate(#"animation", #"hash_49880b01032267ef");
    earthquake(0.1, 0.75, statue.origin, 75);
  }

  if(!skipped) {
    wait 1;
  }

  function_b18910f3ba0d94c1(var_d87a58434e30d30c);
  var_d87a58434e30d30c.var_8179f20815122df5 hide();
  var_d87a58434e30d30c.var_8179f20815122df5 connectpaths();

  if(!skipped) {
    wait 1;
  }

  activateworldevent(var_d87a58434e30d30c.world_event);
  utility::flag_set(#"hash_124aa1ddc7363e0");
}

function private function_e963d79dc8feae6d(skipped, var_e4988207ae5366a6) {
  utility::flag_wait("rr_3_teleport_done");

  if(skipped || var_e4988207ae5366a6) {
    return;
  }

  section = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_c23493f42f049840")[2];

  foreach(statue in section.var_913de41e37eefc73) {
    statue setscriptablepartstate(#"animation", #"hash_f9d4a274785877bd");
    earthquake(0.1, 0.75, statue.origin, 75);
  }

  level thread function_f39526366d5e0086(section);
  utility::flag_wait(#"hash_124ab1ddc736593");
}

function private function_66f87f697930a15a(skipped, var_e4988207ae5366a6) {
  profilestart();

  if(skipped || var_e4988207ae5366a6) {
    utility::flag_set(#"hash_124ab1ddc736593");
  }

  profilestop();
}

function private function_fe17838573e6a091(var_d87a58434e30d30c, player, skipped = 0) {
  level endon(#"game_ended", #"zm_game_over");
  player endon(#"disconnect");
  level.var_b78234c79bc24b97 endon(#"hash_4d3a1aa99b571e5");
  utility::flag_set("rr_3_doc_3_collected");

  if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_c23493f42f049840")) {
    if(namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_c23493f42f049840")[1].note.note) {
      note = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_c23493f42f049840")[1].note.note;
      note freescriptable();
    }
  }

  if(!skipped) {
    wait 1;
    player function_5ca0e2e5f6c2bd68(level.var_b78234c79bc24b97.dialog.var_8a90e47b8391377);
  }

  foreach(statue in var_d87a58434e30d30c.var_913de41e37eefc73) {
    statue setscriptablepartstate(#"animation", #"hash_49880b01032267ef");
    earthquake(0.1, 0.75, statue.origin, 75);
  }

  if(!skipped) {
    wait 1;
  }

  function_b18910f3ba0d94c1(var_d87a58434e30d30c);
  var_d87a58434e30d30c.var_8179f20815122df5 hide();
  var_d87a58434e30d30c.var_8179f20815122df5 connectpaths();

  if(!skipped) {
    wait 1;
  }

  activateworldevent(var_d87a58434e30d30c.world_event);
  utility::flag_set(#"hash_124ab1ddc736593");
}

function private door_open(var_45186bee171d12fa = 1, var_8bffb83ad3bf880e = 1, var_41c77d52f6e01d02 = 1, first_time = 0) {
  door_left = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_85c40662d036ce09");
  door_right = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_2f43681c3d55276a");
  var_2a3a20e8a395347 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_11265e48ac939248");
  open_state = first_time ? #"hash_5ab794f2b2e31d14" : #"open";
  var_2a3a20e8a395347 setscriptablepartstate(#"sat_zm_prop_dixon", open_state);
  var_2a3a20e8a395347.opening = 1;

  if(!door_left.ent) {
    var_2d93159ec1b06de1 = utility::spawn_model("tag_origin", door_left.var_34bdc3d5f85fe13b.origin, door_left.var_34bdc3d5f85fe13b.angles);
    door_left linkTo(var_2d93159ec1b06de1, "tag_origin");
    door_left.clip linkTo(var_2d93159ec1b06de1, "tag_origin");
    var_39d14854483e420a = utility::spawn_model("tag_origin", door_right.var_34bdc3d5f85fe13b.origin, door_right.var_34bdc3d5f85fe13b.angles);
    door_right linkTo(var_39d14854483e420a, "tag_origin");
    door_right.clip linkTo(var_39d14854483e420a, "tag_origin");
    door_left.ent = var_2d93159ec1b06de1;
    door_right.ent = var_39d14854483e420a;
  }

  var_e98907cfcf5dc208 = var_41c77d52f6e01d02 ? 0.3 : 0;
  accel_time = var_45186bee171d12fa * var_e98907cfcf5dc208;
  var_5982b8ddcadb4c8c = var_8bffb83ad3bf880e ? 90 : -90;
  var_8d8ffcef10677be5 = var_8bffb83ad3bf880e ? -90 : 90;
  door_left.ent rotateYaw(var_5982b8ddcadb4c8c, var_45186bee171d12fa, accel_time);
  door_right.ent rotateYaw(var_8d8ffcef10677be5, var_45186bee171d12fa, accel_time);
  door_left.ent waittill(#"rotatedone");
  door_left connectpaths();
  door_left.clip connectpaths();
  door_right connectpaths();
  door_right.clip connectpaths();
  var_2a3a20e8a395347 setscriptablepartstate(#"sat_zm_prop_dixon", #"open_done");
  var_2a3a20e8a395347.opening = 0;
}

function private door_close(close_time = 0.5, var_d06d7fd9499f5cbc = 1, var_41c77d52f6e01d02 = 1, delete_ents = 0) {
  door_left = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_85c40662d036ce09");

  if(!door_left.ent) {
    return;
  }

  door_right = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_2f43681c3d55276a");
  var_2a3a20e8a395347 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_11265e48ac939248");
  var_2a3a20e8a395347 setscriptablepartstate(#"sat_zm_prop_dixon", #"close");

  if(var_2a3a20e8a395347.opening) {
    door_left.ent waittill(#"rotatedone");
  }

  var_e98907cfcf5dc208 = var_41c77d52f6e01d02 ? 0.3 : 0;
  accel_time = close_time * var_e98907cfcf5dc208;
  var_5982b8ddcadb4c8c = var_d06d7fd9499f5cbc ? -90 : 90;
  var_8d8ffcef10677be5 = var_d06d7fd9499f5cbc ? 90 : -90;
  door_left.ent rotateYaw(var_5982b8ddcadb4c8c, close_time, accel_time);
  door_right.ent rotateYaw(var_8d8ffcef10677be5, close_time, accel_time);
  door_left.ent waittill(#"rotatedone");
  door_left disconnectPaths();
  door_left.clip disconnectPaths();
  door_right disconnectPaths();
  door_right.clip disconnectPaths();

  if(var_2a3a20e8a395347) {
    var_2a3a20e8a395347 setscriptablepartstate(#"sat_zm_prop_dixon", #"close_done");
    earthquake(0.3, 1, var_2a3a20e8a395347.origin, 200);
  }

  if(delete_ents) {
    waitframe();

    if(door_left.ent) {
      door_left.ent delete();
    }

    if(door_right.ent) {
      door_right.ent delete();
    }
  }
}

function private function_7d6d643ab952c70a(skipped, var_e4988207ae5366a6) {
  utility::flag_wait("rr_3_teleport_done");

  if(skipped || var_e4988207ae5366a6) {
    return;
  }

  triggers = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_eba1fbe833a539a1");

  foreach(trigger in triggers) {
    trigger triggerenable();
    trigger::makeenterexittrigger(trigger, &function_5ec41be097fb963b);
  }

  utility::flag_wait(#"hash_69f45c8d347b7d1c");
}

function private function_60062848e78b83d5(skipped, var_e4988207ae5366a6) {
  profilestart();

  if(skipped || var_e4988207ae5366a6) {
    utility::flag_set(#"hash_69f45c8d347b7d1c");
  }

  triggers = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_eba1fbe833a539a1");

  foreach(trigger in triggers) {
    trigger triggerdisable();
  }

  profilestop();
}

function private function_5431bd441190b0() {
  triggers = getnoentvolumearray("rr_3_trigger", #targetname);
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_eba1fbe833a539a1", triggers);
  var_7f3618f2328adc52 = [7: {
    #event_name: "we_rr_3_cr_torch_04_b", #on: 0
  }, 6: {
    #event_name: "we_rr_3_cr_torch_04_a", #on: 0
  }, 5: {
    #event_name: "we_rr_3_cr_torch_03_b", #on: 0
  }, 4: {
    #event_name: "we_rr_3_cr_torch_03_a", #on: 0
  }, 3: {
    #event_name: "we_rr_3_cr_torch_02_b", #on: 0
  }, 2: {
    #event_name: "we_rr_3_cr_torch_02_a", #on: 0
  }, 1: {
    #event_name: "we_rr_3_cr_torch_01_b", #on: 0
  }, 0: {
    #event_name: "we_rr_3_cr_torch_01_a", #on: 0
  }];
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_2a56ddea91d7853f", var_7f3618f2328adc52);
}

function private function_5ec41be097fb963b(ent, trigger) {
  if(isPlayer(ent)) {
    if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_c23493f42f049840")) {
      if(namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_c23493f42f049840")[2].note.note) {
        note = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_c23493f42f049840")[2].note.note;
        note freescriptable();
      }
    }

    thread door_close();
    triggers = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_eba1fbe833a539a1");

    foreach(trigger in triggers) {
      trigger triggerdisable();
    }

    level musicbank_utility::function_5aca66c390aa347d(ent, #"hash_7e0d7e3390bf548b");
    ent notify(#"rr_3_interact");
    utility::flag_set(#"hash_69f45c8d347b7d1c");
    var_7f3618f2328adc52 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_2a56ddea91d7853f");

    for(i = 2; i < var_7f3618f2328adc52.size; i++) {
      event = var_7f3618f2328adc52[i];
      activateworldevent(event.event_name);
      event.on = 1;

      if(i % 2 != 0) {
        wait 0.5;
      }
    }

    ent thread function_a429aaf9409bfd35(level.var_b78234c79bc24b97.dialog.var_97b71399dc4b40ad, 3, 7);
  }
}

function private function_7d6d653ab952c93d(skipped, var_e4988207ae5366a6) {
  utility::flag_wait("rr_3_teleport_done");

  if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_4860e75af5ae1a25")) {
    player = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_4860e75af5ae1a25");
    playfxontagforclients(utility::getfx("richtofen_camera"), player, "j_head", player);
    player.var_6ea861b92d5cabb = 1;
  }

  if(skipped || var_e4988207ae5366a6) {
    return;
  }
}

function private function_60062748e78b81a2(skipped, var_e4988207ae5366a6) {
  profilestart();

  if(skipped || var_e4988207ae5366a6) {
    utility::flag_set(#"hash_69f45d8d347b7ecf");
  }

  profilestop();
}

function private function_b127195ef7ad5ed6() {
  var_b87a23344714ea3e = utility::getStructArray("rr_3_intr");

  foreach(loc in var_b87a23344714ea3e) {
    if(loc.script_noteworthy) {
      switch (loc.script_noteworthy) {
        case #"hash_31100fbc01bd387c":
          level thread function_9c7dbacf01b43877(loc);
          break;
        case #"hash_311012bc01bd3d35":
          level thread function_916f5f0940e34b29(loc);
          break;
        case #"hash_311011bc01bd3ba2":
          level thread function_eff952283339ba2(loc);
          break;
      }
    }
  }
}

function private function_3fd49f9e08230205(skipped, var_e4988207ae5366a6) {
  utility::flag_wait("rr_3_teleport_done");

  if(skipped || var_e4988207ae5366a6) {
    return;
  }

  level.var_b78234c79bc24b97.var_1776a6afcae3aee4 = 0;
  level.var_b78234c79bc24b97.var_dc31f8170bb28e0b = 0;
  level.var_b78234c79bc24b97.var_408f34140989c3f = 0;
  level.var_b78234c79bc24b97.var_81e9a50c7c19b4b8 = 0;
  var_2714d589af978709 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_c5da6c6636303fae");

  foreach(loc in var_2714d589af978709) {
    loc.var_2c128fd4a914d93 = interaction::register_interact(loc.origin, 50, &function_522e3ea1c12bdd62);
    loc.var_2c128fd4a914d93.loc = loc;

    foreach(piece in loc.var_702a08a92243f716) {
      piece.placed = 0;
    }
  }

  utility::flag_wait(#"hash_124f1b1de6212d23");
}

function private function_c0b54769bbf47a32(skipped, var_e4988207ae5366a6) {
  profilestart();

  if(skipped || var_e4988207ae5366a6) {
    utility::flag_set(#"hash_124f1b1de6212d23");
  }

  profilestop();
}

function private function_9c7dbacf01b43877(var_a01d2a39d7f923e9) {
  scale = getentitylessscriptablearray(%"sat_zm_prop_alvis")[0];

  if(!scale) {
    scale = spawnscriptable(%"sat_zm_prop_alvis", var_a01d2a39d7f923e9.origin, var_a01d2a39d7f923e9.angles);
  }

  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_4779969803a1ad52", scale);
  var_2714d589af978709 = utility::getStructArray(var_a01d2a39d7f923e9.target);

  foreach(loc in var_2714d589af978709) {
    loc.var_97708a4dfeddda24 = loc.script_noteworthy == "left" ? % "t10_decor_chess_antique_set_01_bishop_black" : % "vfx_mgl_crystal_tempest_shard_02_blue";
    loc.var_85a25409cde1adf9 = loc.script_noteworthy == "left" ? 1 : 5;
    loc.var_702a08a92243f716 = [];
    var_702a08a92243f716 = utility::getStructArray(loc.target);

    foreach(piece in var_702a08a92243f716) {
      if(piece.target) {
        piece.var_b56737dfafe470c6 = utility::getStruct(piece.target);
        loc.var_702a08a92243f716[loc.var_702a08a92243f716.size] = piece;
        continue;
      }

      loc.var_b56737dfafe470c6 = piece;
    }
  }

  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_c5da6c6636303fae", var_2714d589af978709);
  var_b911024c1943c4b3 = utility::getStruct("rr_3_figure");
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_b59cdb33fe4c255", var_b911024c1943c4b3);
  utility::add_fx(#"hash_19fab2951ef8c573", "vfx_sat_levels_zm_locust_von_ghost_idle");
  utility::add_fx(#"hash_570d8eb1b197a74d", "vfx_sat_levels_zm_locust_von_ghost_idle_foot");
  utility::add_fx(#"hash_56a75eb1b140a28b", "vfx_sat_levels_zm_locust_von_ghost_idle_foot");
}

function private function_522e3ea1c12bdd62(player) {
  if(level.var_b78234c79bc24b97.var_4b04b0dc1914a0d7) {
    return;
  }

  scale = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_4779969803a1ad52");
  namespace_e495dd30b8e3f508::function_63a23256772ea1b9(player);
  player notify(#"rr_3_interact");
  var_2714d589af978709 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_c5da6c6636303fae");

  foreach(loc in var_2714d589af978709) {
    if(loc.var_2c128fd4a914d93) {
      loc.var_2c128fd4a914d93 makeunusable();
    }
  }

  var_3fc277930415234 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_9fd1d446daeec84c");

  if(self.loc.script_noteworthy == "left") {
    level.var_b78234c79bc24b97.var_1776a6afcae3aee4++;

    if(level.var_b78234c79bc24b97.var_1776a6afcae3aee4 != 3) {
      if(level.var_b78234c79bc24b97.var_1776a6afcae3aee4 == 1) {
        player thread function_5ca0e2e5f6c2bd68(level.var_b78234c79bc24b97.dialog.var_22bad38635ffeff8);
      }

      foreach(loc in var_2714d589af978709) {
        loc.var_2c128fd4a914d93 utility::delaycall(2, &makeusable);
      }

      foreach(piece in self.loc.var_702a08a92243f716) {
        if(!piece.placed) {
          piece.placed = 1;

          if(piece.model) {
            var_3fc277930415234 = arrayremove(var_3fc277930415234, piece.model);
            piece.model delete();
          }

          break;
        }
      }
    } else {
      self.loc.model delete();
      var_3fc277930415234[var_3fc277930415234.size] = self.loc.model;

      foreach(loc in var_2714d589af978709) {
        if(loc.var_2c128fd4a914d93 && loc.var_2c128fd4a914d93 != self) {
          loc.var_2c128fd4a914d93 utility::delaycall(2, &makeusable);
        }
      }

      self delete();
    }

    scale setscriptablepartstate(#"hash_c363596e39040265", hashcat(#"show_", level.var_b78234c79bc24b97.var_1776a6afcae3aee4));
  } else {
    level.var_b78234c79bc24b97.var_dc31f8170bb28e0b++;

    if(level.var_b78234c79bc24b97.var_dc31f8170bb28e0b != 3) {
      if(level.var_b78234c79bc24b97.var_dc31f8170bb28e0b == 1) {
        player thread function_5ca0e2e5f6c2bd68(level.var_b78234c79bc24b97.dialog.var_aadf07e31a3f72a0);
      }

      foreach(loc in var_2714d589af978709) {
        loc.var_2c128fd4a914d93 utility::delaycall(2, &makeusable);
      }

      foreach(piece in self.loc.var_702a08a92243f716) {
        if(!piece.placed) {
          piece.placed = 1;

          if(piece.model) {
            var_3fc277930415234 = arrayremove(var_3fc277930415234, piece.model);
            piece.model delete();
          }

          break;
        }
      }
    } else {
      self.loc.model delete();
      var_3fc277930415234[var_3fc277930415234.size] = self.loc.model;

      foreach(loc in var_2714d589af978709) {
        if(loc.var_2c128fd4a914d93 && loc.var_2c128fd4a914d93 != self) {
          loc.var_2c128fd4a914d93 utility::delaycall(2, &makeusable);
        }
      }

      self delete();
    }

    scale setscriptablepartstate(#"crystals", hashcat(#"show_", level.var_b78234c79bc24b97.var_dc31f8170bb28e0b));
  }

  current_state = scale getscriptablepartstate(#"animation");

  if(level.var_b78234c79bc24b97.var_1776a6afcae3aee4 == level.var_b78234c79bc24b97.var_dc31f8170bb28e0b) {
    if(current_state == "right" || current_state == "right_rest") {
      scale setscriptablepartstate(#"animation", #"right_return");
    } else if(current_state == "left" || current_state == "left_rest") {
      scale setscriptablepartstate(#"animation", #"left_return");
    }
  } else if(level.var_b78234c79bc24b97.var_1776a6afcae3aee4 > level.var_b78234c79bc24b97.var_dc31f8170bb28e0b) {
    if(current_state == "idle" || current_state == "right_return" || current_state == "left_return") {
      scale setscriptablepartstate(#"animation", #"left");
    }
  } else if(level.var_b78234c79bc24b97.var_1776a6afcae3aee4 < level.var_b78234c79bc24b97.var_dc31f8170bb28e0b) {
    if(current_state == "idle" || current_state == "left_return" || current_state == "right_return") {
      scale setscriptablepartstate(#"animation", #"right");
    }
  }

  if(level.var_b78234c79bc24b97.var_1776a6afcae3aee4 == 3 && level.var_b78234c79bc24b97.var_dc31f8170bb28e0b == 3) {
    level thread function_a1c12a5f67ef7e34(player);
  }
}

function private function_a1c12a5f67ef7e34(player) {
  wait 1;
  level.var_b78234c79bc24b97.var_4b04b0dc1914a0d7 = 1;
  function_f8c0e2b699fab9be();
  var_7b40c24d75314d42 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_b59cdb33fe4c255");
  var_7b40c24d75314d42.model = utility::spawn_model(%"xcomposite_sat_zmb_npc_von_list", var_7b40c24d75314d42.origin, var_7b40c24d75314d42.angles);
  var_2bb3c93124521d70 = ["sitting_01", "idle_01"];
  scene::add_scene_func(var_7b40c24d75314d42, &function_ffac7cd20e6f1d4c, "idle_01");
  var_7b40c24d75314d42 thread scene::play(var_7b40c24d75314d42.model, var_2bb3c93124521d70);
  playFXOnTag(utility::getfx(#"hash_19fab2951ef8c573"), var_7b40c24d75314d42.model, "j_spineupper");
  playFXOnTag(utility::getfx(#"hash_570d8eb1b197a74d"), var_7b40c24d75314d42.model, "j_ankle_le");
  playFXOnTag(utility::getfx(#"hash_56a75eb1b140a28b"), var_7b40c24d75314d42.model, "j_ankle_ri");
  player thread function_c81e7738b703d3be(vectortoangles(var_7b40c24d75314d42.origin + (0, 0, 30) - player utility::function_cb612570614b3()), 0.5, 1);
  function_60c1cfc5c448f9aa(player, 1, 1.5);
  function_6facddde2f4fd0f(player);
  level.var_b78234c79bc24b97 waittill(#"hash_2b9b47630f2d7dd4");
  level.var_b78234c79bc24b97.var_4b04b0dc1914a0d7 = 1;
  function_f8c0e2b699fab9be();
  var_2bb3c93124521d70 = ["sitting_02", "idle_02"];
  scene::add_scene_func(var_7b40c24d75314d42, &function_ffac7cd20e6f1d4c, "idle_02");
  var_7b40c24d75314d42 thread scene::play(var_7b40c24d75314d42.model, var_2bb3c93124521d70);
  level.var_b78234c79bc24b97 waittill(#"hash_2b9b47630f2d7dd4");
  level.var_b78234c79bc24b97.var_4b04b0dc1914a0d7 = 1;
  function_f8c0e2b699fab9be();
  scene::add_scene_func(var_7b40c24d75314d42, &scene_cleanup, "callback_done");
  var_7b40c24d75314d42 thread scene::play(var_7b40c24d75314d42.model, "sitting_03");
}

function private function_ffac7cd20e6f1d4c() {
  player = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_4860e75af5ae1a25");

  if(!level.var_b78234c79bc24b97.var_81e9a50c7c19b4b8) {
    level.var_b78234c79bc24b97.var_81e9a50c7c19b4b8 = 1;
    player function_5ca0e2e5f6c2bd68(level.var_b78234c79bc24b97.dialog.var_b5653ee9af45d19a[1]);
  } else {
    player function_5ca0e2e5f6c2bd68(level.var_b78234c79bc24b97.dialog.var_b5653ee9af45d19a[3]);
  }

  level.var_b78234c79bc24b97 notify(#"hash_2b9b47630f2d7dd4");
}

function private scene_cleanup() {
  if(level.var_b78234c79bc24b97.var_408f34140989c3f) {
    return;
  }

  level.var_b78234c79bc24b97.var_408f34140989c3f = 1;
  level utility::flag_set("rr_scene_complete");
  var_7b40c24d75314d42 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_b59cdb33fe4c255");
  player = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_4860e75af5ae1a25");

  if(var_7b40c24d75314d42.model) {
    stopFXOnTag(utility::getfx(#"hash_19fab2951ef8c573"), var_7b40c24d75314d42.model, "j_spineupper");
    stopFXOnTag(utility::getfx(#"hash_570d8eb1b197a74d"), var_7b40c24d75314d42.model, "j_ankle_le");
    stopFXOnTag(utility::getfx(#"hash_56a75eb1b140a28b"), var_7b40c24d75314d42.model, "j_ankle_ri");
    var_7b40c24d75314d42.model utility::delaycall(0.5, &delete);
  }

  dialog = [level.var_b78234c79bc24b97.dialog.var_b5653ee9af45d19a[5], level.var_b78234c79bc24b97.dialog.var_b5653ee9af45d19a[6]];
  player function_5ca0e2e5f6c2bd68(dialog);
  utility::flag_set(#"hash_124f1b1de6212d23");
}

function private function_3fd49c9e0822fb6c(skipped, var_e4988207ae5366a6) {
  utility::flag_wait("rr_3_teleport_done");

  if(skipped || var_e4988207ae5366a6) {
    return;
  }

  radio = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_e17b5081bf45b873");

  if(!radio.var_d8e3b07237845727) {
    interaction::function_2558ae94964fd952(radio, &function_b87f432fc4ce37fe, undefined, undefined, &function_2a63c8ec9671be26);
  }

  radio setscriptablepartstate(#"usable", #"on");
  utility::flag_wait(#"hash_124f1c1de6212ed6");
}

function private function_c0b54669bbf477ff(skipped, var_e4988207ae5366a6) {
  profilestart();

  if(skipped || var_e4988207ae5366a6) {
    utility::flag_set(#"hash_124f1c1de6212ed6");
  }

  radio = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_e17b5081bf45b873");
  radio setscriptablepartstate(#"usable", #"off");
  profilestop();
}

function private function_916f5f0940e34b29(var_68183958dd5c2aa4) {
  radio = spawnscriptable(%"sat_zm_prop_otto", var_68183958dd5c2aa4.origin, var_68183958dd5c2aa4.angles);
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_e17b5081bf45b873", radio);
}

function private function_b87f432fc4ce37fe(player) {
  if(level.var_b78234c79bc24b97.var_4b04b0dc1914a0d7) {
    return;
  }

  namespace_e495dd30b8e3f508::function_63a23256772ea1b9(player);
  self setscriptablepartstate(#"usable", #"off");

  if(!utility::flag(#"hash_124f1c1de6212ed6")) {
    player notify(#"rr_3_interact");
    self setscriptablepartstate(#"fx", #"hash_1152cc3bbb5cec51");
    thread function_386554586a3ab9e5(player);
    player function_5ca0e2e5f6c2bd68(level.var_b78234c79bc24b97.dialog.var_d19dad2c7617ec0b, self);
    self setscriptablepartstate(#"fx", #"static");
    player function_5ca0e2e5f6c2bd68(level.var_b78234c79bc24b97.dialog.var_4d1a77577e7fbfd7);
    self setscriptablepartstate(#"hash_f6993dc68307bbac", #"off");
    utility::flag_set(#"hash_124f1c1de6212ed6");
    utility::delaycall(5, &setscriptablepartstate, #"usable", #"on");
    return;
  }

  player val::set(#"hash_61ab6a8c8a2761b4", "ignoreme", 1);
  player val::set(#"hash_61ab6a8c8a2761b4", "show_hud", 0);
  player val::set(#"hash_61ab6a8c8a2761b4", "freezecontrols", 1);
  player val::set(#"hash_61ab6a8c8a2761b4", "supers", 0);
  player notifyonplayercommand("lock_combo", "+movedown");
  player notifyonplayercommand("lock_combo", "+stance");
  player notifyonplayercommand("rotate_left", "+smoke");
  player notifyonplayercommand("rotate_left_done", "-smoke");
  player notifyonplayercommand("rotate_right", "+frag");
  player notifyonplayercommand("rotate_right_done", "-frag");
  thread function_64bb1ec08f372fdb(player);
}

function private function_2a63c8ec9671be26(interact, player) {
  return {
    #string: &"", #type: "HINT_NOICON"};
}

function private function_386554586a3ab9e5(player) {
  level endon(#"game_ended", #"zm_game_over", #"hash_124f1c1de6212ed6");
  player endon(#"disconnect");

  while(true) {
    player waittill(#"hash_8f9c22cfdab164c3", var_1b41bc8ba0a48ddb);

    if(var_1b41bc8ba0a48ddb.var_cdc21a4905c4928d == "dx_zm_lors_lpsd_nyrp_rssdtblrdo1intln4") {
      self setscriptablepartstate(#"hash_f6993dc68307bbac", #"fire");
      break;
    }
  }
}

function private function_64bb1ec08f372fdb(player) {
  self notify(#"hash_98e3b4d58b37856b");
  self endon(#"hash_98e3b4d58b37856b");
  level endon(#"game_ended");
  player endon(#"death");
  player endon(#"disconnect");

  if(!isDefined(level.var_b78234c79bc24b97.var_711560c12ac2718)) {
    level.var_b78234c79bc24b97.var_711560c12ac2718 = 0;
  }

  if(!isDefined(level.var_b78234c79bc24b97.var_d6d073718d15c783)) {
    level.var_b78234c79bc24b97.var_d6d073718d15c783 = 0;
  }

  if(!isDefined(level.var_b78234c79bc24b97.var_a4fd26a6c50a2ffe)) {
    level.var_b78234c79bc24b97.var_a4fd26a6c50a2ffe = 0;
  }

  if(!isDefined(level.var_b78234c79bc24b97.var_ffe96afa3dff5965)) {
    level.var_b78234c79bc24b97.var_ffe96afa3dff5965 = 0;
  }

  if(level.var_b78234c79bc24b97.var_d6d073718d15c783 == 0) {
    code = 10105;
    player setclientomnvar("ui_safe_combination", code);
  }

  if(level.var_b78234c79bc24b97.var_a4fd26a6c50a2ffe == 0) {
    code = 90305;
    player setclientomnvar("ui_safe_combination_2", code);
  }

  if(level.var_b78234c79bc24b97.var_ffe96afa3dff5965 == 0) {
    code = 70004;
    player setclientomnvar("ui_safe_combination_3", code);
  }

  while(true) {
    player waittill(#"luinotifyserver", message, value);

    if(message == "ui_safe_combination_input") {
      if(value == 0) {
        thread function_cf322f29678e74a7(player, 1, 0);
        level.var_b78234c79bc24b97.var_d6d073718d15c783 = 1;
        player setclientomnvar("ui_safe_combination", -1);

        self notify(#"hash_5275bd9ac9ea5c7f");
      } else if(value == 3) {
        thread function_cf322f29678e74a7(player, 1, 1);
        level.var_b78234c79bc24b97.var_a4fd26a6c50a2ffe = 1;
        player setclientomnvar("ui_safe_combination_2", -1);

        self notify(#"hash_5275bd9ac9ea5c7f");
      } else if(value == 4) {
        thread function_cf322f29678e74a7(player, 1, 2);
        level.var_b78234c79bc24b97.var_ffe96afa3dff5965 = 1;
        player setclientomnvar("ui_safe_combination_3", -1);

        self notify(#"hash_5275bd9ac9ea5c7f");
      } else if(value == 1) {
        self setscriptablepartstate(#"fx", #"static");
        thread function_cf322f29678e74a7(player);

        self notify(#"hash_5275bd9ac9ea5c7f");
        debug::print3d(self, "<dev string:x61>", (0.5, 0, 1), undefined, "<dev string:x3f>", "<dev string:x6e>", 1, 0.4, 10);
      } else if(value == 2) {
        thread function_cf322f29678e74a7(player);
      }

      break;
    }
  }
}

function private function_cf322f29678e74a7(player, complete, dialog) {
  function_899dac17bef9614a(player);

  if(complete) {
    player notify(#"rr_3_interact");
    self setscriptablepartstate(#"fx", #"hash_1152cc3bbb5cec51");

    switch (dialog) {
      case 0:
        var_1b41bc8ba0a48ddb = level.var_b78234c79bc24b97.dialog.var_e6256a914b54ce91;
        break;
      case 1:
        var_1b41bc8ba0a48ddb = level.var_b78234c79bc24b97.dialog.var_72958e90f6ce179f;
        break;
      case 2:
        var_1b41bc8ba0a48ddb = level.var_b78234c79bc24b97.dialog.var_3dc551918bc60a49;
        break;
    }

    player function_5ca0e2e5f6c2bd68(var_1b41bc8ba0a48ddb, self);

    switch (dialog) {
      case 0:
        level utility::flag_set("115_collected");
        break;
      case 1:
        level utility::flag_set("935_collected");
        break;
      case 2:
        level utility::flag_set("704_collected");
        break;
      default:
        break;
    }

    level.var_b78234c79bc24b97.var_711560c12ac2718++;

    if(level.var_b78234c79bc24b97.var_711560c12ac2718 < 3) {
      self setscriptablepartstate(#"usable", #"on");
    }
  } else {
    utility::delaycall(2, &setscriptablepartstate, #"usable", #"on");
  }

  self setscriptablepartstate(#"fx", #"static");
}

function private function_899dac17bef9614a(player) {
  player setclientomnvar("ui_safe_combination", -1);
  player setclientomnvar("ui_safe_combination_2", -1);
  player setclientomnvar("ui_safe_combination_3", -1);
  player val::reset_all(#"hash_61ab6a8c8a2761b4");
  player notifyonplayercommandremove("lock_combo", "+movedown");
  player notifyonplayercommandremove("lock_combo", "+stance");
  player notifyonplayercommandremove("rotate_left", "+smoke");
  player notifyonplayercommandremove("rotate_left_done", "-smoke");
  player notifyonplayercommandremove("rotate_right", "+frag");
  player notifyonplayercommandremove("rotate_right_done", "-frag");
}

function private function_3fd49d9e0822fd9f(skipped, var_e4988207ae5366a6) {
  utility::flag_wait("rr_3_teleport_done");

  if(skipped || var_e4988207ae5366a6) {
    return;
  }

  statue = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_f558e8cbd2ac98fd");

  if(!statue.var_d8e3b07237845727) {
    interaction::function_2558ae94964fd952(statue, &function_68f621d5877c74d0, undefined, undefined, &function_89ff9392d9e45858);
  }

  statue setscriptablepartstate(#"usable", #"on");
  var_c3b26aaa4eb77e0a = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_68737932a0e23129");

  if(!var_c3b26aaa4eb77e0a.var_d8e3b07237845727) {
    interaction::function_2558ae94964fd952(var_c3b26aaa4eb77e0a.sword getlinkedscriptableinstance(), &function_bcdf75e727489b6b, undefined, undefined, &function_b1b5fd45c50f4bc7);
  }

  var_c3b26aaa4eb77e0a.sword setscriptablepartstate(#"usable", #"on");
  utility::flag_wait(#"hash_124f1d1de6213089");
}

function private function_c0b54569bbf475cc(skipped, var_e4988207ae5366a6) {
  profilestart();

  if(skipped || var_e4988207ae5366a6) {
    if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_f558e8cbd2ac98fd")) {
      statue = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_f558e8cbd2ac98fd");
      statue setscriptablepartstate(#"usable", #"off");
    }

    if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_68737932a0e23129")) {
      sword = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_68737932a0e23129");

      if(sword.sword) {
        sword.sword delete();
      }
    }

    if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_5857e4d69cbf7ebf") && !namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_5857e4d69cbf7ebf").sword) {
      var_6ef4d3c52a7eaa97 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_5857e4d69cbf7ebf");
      var_6ef4d3c52a7eaa97.sword = utility::spawn_model(%"sat_zm_prop_lysander_02", var_6ef4d3c52a7eaa97.origin, var_6ef4d3c52a7eaa97.angles);

      if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_9fd1d446daeec84c")) {
        var_aff160ea473d073e = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_9fd1d446daeec84c");
        var_aff160ea473d073e[var_aff160ea473d073e.size] = var_6ef4d3c52a7eaa97.sword;
      }
    }

    utility::flag_set(#"hash_124f1d1de6213089");
  }

  profilestop();
}

function private function_eff952283339ba2(var_c3b26aaa4eb77e0a) {
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_68737932a0e23129", var_c3b26aaa4eb77e0a);
  var_3c3ea17ce152b59b = utility::getStruct("rr_3_swr_complete");
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_bcf7693ffbf95538", var_3c3ea17ce152b59b);
  var_b8e0ae00a6f3513e = utility::getStruct("rr_3_swr_incomplete");
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_5857e4d69cbf7ebf", var_b8e0ae00a6f3513e);
  utility::add_fx("blood_moon_jumpscare", "vfx_sat_levels_zm_locust_ee_jump_scare");
}

function private function_68f621d5877c74d0(player) {
  if(level.var_b78234c79bc24b97.var_4b04b0dc1914a0d7 || !level.var_b78234c79bc24b97.var_65fa250ea2883d90) {
    return;
  }

  namespace_e495dd30b8e3f508::function_63a23256772ea1b9(player);
  player notify(#"rr_3_interact");
  self setscriptablepartstate(#"usable", #"off");
  self setscriptablepartstate(#"sword", #"show");
  var_6ef4d3c52a7eaa97 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_5857e4d69cbf7ebf");
  var_6ef4d3c52a7eaa97.sword = utility::spawn_model(%"sat_zm_prop_lysander_02", var_6ef4d3c52a7eaa97.origin, var_6ef4d3c52a7eaa97.angles);
  var_6ef4d3c52a7eaa97.sword setscriptablepartstate(#"fx", #"place");
  var_aff160ea473d073e = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_9fd1d446daeec84c");
  var_aff160ea473d073e[var_aff160ea473d073e.size] = var_6ef4d3c52a7eaa97.sword;
  thread function_3b5b149734a01803(player);
}

function private function_89ff9392d9e45858(interact, player) {
  return {
    #string: &"", #type: "HINT_NOICON"};
}

function private function_bcdf75e727489b6b(player) {
  if(level.var_b78234c79bc24b97.var_4b04b0dc1914a0d7) {
    return;
  }

  namespace_e495dd30b8e3f508::function_63a23256772ea1b9(player);
  player notify(#"rr_3_interact");
  level.var_b78234c79bc24b97.var_65fa250ea2883d90 = 1;
  self setscriptablepartstate(#"fx", #"pick_up");

  if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_68737932a0e23129")) {
    var_c3b26aaa4eb77e0a = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_68737932a0e23129");
    var_c3b26aaa4eb77e0a.sword utility::delaycall(level.framedurationseconds, &delete);
  }
}

function private function_b1b5fd45c50f4bc7(interact, player) {
  return {
    #string: &"", #type: "HINT_NOICON"};
}

function private function_3b5b149734a01803(player) {
  level endon(#"game_ended");
  player endon(#"disconnect");
  wait 0.2;
  var_fd513f3642b050f3 = {
    #origin: self.origin + (0, 0, 65)
  };
  player function_5ca0e2e5f6c2bd68(level.var_b78234c79bc24b97.dialog.var_585b4cc83ed3f398, var_fd513f3642b050f3);
  player function_5ca0e2e5f6c2bd68(level.var_b78234c79bc24b97.dialog.var_a55d54b8675c37b8);
  utility::flag_set(#"hash_124f1d1de6213089");
}

function private function_7d6d623ab952c2a4(skipped, var_e4988207ae5366a6) {
  utility::flag_wait("rr_3_teleport_done");

  if(skipped || var_e4988207ae5366a6) {
    return;
  }

  wait 2;
  player = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_4860e75af5ae1a25");
  level.var_b78234c79bc24b97 notify(#"hash_4dbc6c6709ac4a5e");
  player function_5ca0e2e5f6c2bd68(level.var_b78234c79bc24b97.dialog.var_26e3e31d3e1d40e0);
  wait 2;
  var_c9d01d7ab0239b9b = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_37d87a31ba854b57");
  var_2c128fd4a914d93 = interaction::register_interact(var_c9d01d7ab0239b9b.origin, 40, &function_f970cab432569a79);

  debug::print3d(var_2c128fd4a914d93, "<dev string:x7f>", (0.5, 0, 1), undefined, "<dev string:x3f>", "<dev string:x8d>", 1, 1, 50);

  var_2a3a20e8a395347 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_11265e48ac939248");
  var_2a3a20e8a395347 setscriptablepartstate(#"sat_zm_prop_dixon", #"hash_8ba7bd5d0b78e76c");
  player thread function_c81e7738b703d3be(vectortoangles(var_2c128fd4a914d93.origin - player utility::function_cb612570614b3()), 0.5, 1);
  function_60c1cfc5c448f9aa(player, 1, 2);
  function_6facddde2f4fd0f(player);
  utility::flag_wait(#"hash_69f45e8d347b8082");
}

function private function_60062648e78b7f6f(skipped, var_e4988207ae5366a6) {
  profilestart();

  if(skipped || var_e4988207ae5366a6) {
    utility::flag_set(#"hash_69f45e8d347b8082");
  }

  profilestop();
}

function private function_9fc82136c9f72ab2() {
  var_c9d01d7ab0239b9b = utility::getStruct("rr_3_door_intr");
  var_c9d01d7ab0239b9b.var_d4055f57eb96c794 = utility::getStructArray(var_c9d01d7ab0239b9b.target);
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_37d87a31ba854b57", var_c9d01d7ab0239b9b);
}

function private function_5acd195deeabc6d2() {
  level endon(#"game_ended", #"hash_bf2db9463dd1dfb9", #"hash_69f45e8d347b8082");
  level.var_b78234c79bc24b97 endon(#"hash_4d3a1aa99b571e5");
  var_7f3618f2328adc52 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_2a56ddea91d7853f");

  foreach(event in var_7f3618f2328adc52) {
    deactivateworldevent(event.event_name);
    event.on = 0;
  }

  wait 1.5;
  var_7f3618f2328adc52 = arrayrandomize(var_7f3618f2328adc52);

  foreach(event in var_7f3618f2328adc52) {
    event thread function_803aacd5ef568b6();
  }
}

function private function_803aacd5ef568b6() {
  level endon(#"game_ended", #"hash_bf2db9463dd1dfb9", #"hash_69f45e8d347b8082");
  level.var_b78234c79bc24b97 endon(#"hash_4d3a1aa99b571e5");
  wait randomfloat(0.2);

  while(true) {
    if(self.on) {
      deactivateworldevent(self.event_name);
      self.on = 0;
    } else {
      activateworldevent(self.event_name);
      self.on = 1;
    }

    wait randomfloatrange(0.1, 0.5);
  }
}

function private function_f970cab432569a79(player) {
  player endon(#"disconnect");
  self setusableenabled(0);
  namespace_e495dd30b8e3f508::function_63a23256772ea1b9(player);
  player val::set(#"hash_89a71cc4ef3c8f78", "allow_movement", 0);
  player notify(#"rr_3_interact");
  wait 0.2;
  level musicbank_utility::function_5aca66c390aa347d(player, #"hash_7e0d7d3390bf52d8");
  thread function_988b1819d4916a5d(player);
  wait 0.5;
  level notify(#"hash_bf2db9463dd1dfb9");
  thread door_open(0.25, 0);
  utility::flag_set(#"hash_69f45e8d347b8082");
  self delete();
}

function private function_7d6d633ab952c4d7(skipped, var_e4988207ae5366a6) {
  utility::flag_wait("rr_3_teleport_done");

  if(skipped || var_e4988207ae5366a6) {
    return;
  }

  var_ac175a90c53c4187 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_c1cc810120bdd85");

  foreach(statue in var_ac175a90c53c4187) {
    if(statue.script_noteworthy != "4" && statue.script_noteworthy != "5") {
      statue setscriptablepartstate(#"hash_b6ec689fb0709622", #"hash_3c4b36a19d25587");
    }
  }

  if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_4860e75af5ae1a25")) {
    player = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_4860e75af5ae1a25");
  }

  var_c624ae365c2a6062 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_c4017038d46041c9");
  zombies = [];

  foreach(loc in var_c624ae365c2a6062) {
    params = {
      #var_b364a320004f626c: 20, #var_88cfec949544ba31: "sprint", #var_8c952aadf2e827bc: 1, #var_30085f70fc117162: loc, #var_17701b6cda5a0d3a: "zombie_base"};
    zombie = namespace_e495dd30b8e3f508::function_16c90682b43cace7(params);

    if(zombie) {
      if(zombie.var_65f584febac9b370) {
        zombie zombie_attractor_manager::function_dcfb4c31f1d97cd2(zombie.var_65f584febac9b370);
      }

      var_a01a53d8105fe4a7 = {
        #angles: (randomint(360), 0, 0), #origin: zombie.origin
      };
      zombie.var_65f584febac9b370 = zombie zombie_attractor_manager::function_7eb1aaa8bc7cc15(var_a01a53d8105fe4a7, 4);
      zombies[zombies.size] = zombie;
      level.var_b78234c79bc24b97.zombies[level.var_b78234c79bc24b97.zombies.size] = zombie;
      zombie callback::add("on_zombie_ai_killed", &function_582f982b8dbaccaa);
    }
  }

  if(!namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_2dc4db5f0f23cdca")) {
    namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_2dc4db5f0f23cdca", zombies);
  } else {
    namespace_e495dd30b8e3f508::function_222215ce3aef9da1(#"hash_2dc4db5f0f23cdca", zombies);
  }

  triggers = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_14a71f50dace4909");

  foreach(trigger in triggers) {
    trigger triggerenable();
    trigger::makeenterexittrigger(trigger, &function_51625909a03e0c32);
  }

  var_881e8a539f5287de = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_df392d2fd685b908");

  foreach(loc in var_881e8a539f5287de) {
    loc.scriptable = spawnscriptable(%"sat_zm_prop_fire_puddle", loc.origin, loc.angles);
  }

  if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_ae291f79d2603167")) {
    var_532dd15f9d28d89 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_ae291f79d2603167");

    foreach(banner in var_532dd15f9d28d89) {
      banner setscriptablepartstate(#"hash_9bfe735c9237d99c", #"destroyed");
      banner setscriptablepartstate(#"vfx", #"burning");
    }
  }

  wait 1;
  var_3615c963c5c991f0 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_4d405c01daacd177");
  player thread function_c81e7738b703d3be(vectortoangles(var_3615c963c5c991f0.origin - player utility::function_cb612570614b3()), 0.5, 1);
  level thread function_8443692b85e66957(namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_23e13b6ce98cc983"));
  level thread function_ac4dd4926465670e(player);
  level thread function_3d12a968a901f493(player);
  function_f55298f90b00fc4(player);
  wait 1;
  player val::set(#"hash_fcbb1a71755c44fd", "show_hud", 0);
  function_7a800b9feba79de(player, 1);
  player thread function_a429aaf9409bfd35(level.var_b78234c79bc24b97.dialog.var_97b71299dc4b3e7a, 1, 2);
  player thread function_af66df10144619bd();
  var_c9d01d7ab0239b9b = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_37d87a31ba854b57");
  level thread function_634ddd4ef30b2b89(var_c9d01d7ab0239b9b);

  iprintlnbold("<dev string:x93>");

  function_e7f1566dcb30bedb(0);
  damage::function_53c615e576394a8e(&function_2777cf29d5b30aeb);
  utility::flag_wait(#"hash_69f45f8d347b8235");
}

function private function_60062548e78b7d3c(skipped, var_e4988207ae5366a6) {
  profilestart();

  if(skipped || var_e4988207ae5366a6) {
    utility::flag_set(#"hash_69f45f8d347b8235");
  }

  damage::function_d8877aa55ec6518b(&function_2777cf29d5b30aeb);
  profilestop();
}

function private function_c419e99e4f96232b() {
  var_1c6b2683485ec76 = utility::getStructArray("rr_3_end_spawn");
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_1c5cbccc24a36f29", var_1c6b2683485ec76);
  var_c9d01d7ab0239b9b = utility::getStruct("rr_3_exit_intr");
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_4d405c01daacd177", var_c9d01d7ab0239b9b);
  triggers = utility::getStructArray("rr_3_trigger_hallway");

  foreach(trigger in triggers) {
    trigger.var_cf3ad23df0bd6214 = utility::getStruct(trigger.target);
  }

  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_14a71f50dace4909", triggers);
  var_d19f0d97d49a23e4 = utility::getStructArray("rr_3_fire", "script_noteworthy");

  foreach(loc in var_d19f0d97d49a23e4) {
    loc.var_cc1551388bab5139 = utility::getStructArray(loc.target);
  }

  var_cf3ad23df0bd6214 = utility::getStruct("rr_3_fire");
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_df392d2fd685b908", var_d19f0d97d49a23e4);
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_23e13b6ce98cc983", var_cf3ad23df0bd6214);
  var_2491d0e107041dc4 = utility::getStruct("rr_3_timeout_fire");
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_5a725e0c7d6b245f", var_2491d0e107041dc4);
  var_c624ae365c2a6062 = utility::getStructArray("rr_3_zm_spawn");
  var_c624ae365c2a6062 = utility::array_sort_by_script_index(var_c624ae365c2a6062);
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_c4017038d46041c9", var_c624ae365c2a6062);
  var_532dd15f9d28d89 = getentitylessscriptablearray(%"sat_zm_prop_benjamin");
  var_9e56a10aa8897dd4 = utility::getStructArray("dust_falling", "targetname");
  utility::flag_wait("scriptables_ready");
  var_ce9519da51bc8008 = [];

  foreach(banner in var_532dd15f9d28d89) {
    banner setscriptablepartstate(#"hash_9bfe735c9237d99c", #"disabled");
    var_b4edb8ba5ce7c7ab = spawnscriptable(%"sat_zm_prop_benjamin", banner.origin, banner.angles, undefined, function_67b78af3c33ac9a8(0.65));
    var_ce9519da51bc8008[var_ce9519da51bc8008.size] = var_b4edb8ba5ce7c7ab;
  }

  if(var_ce9519da51bc8008.size > 0) {
    namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_ae291f79d2603167", var_ce9519da51bc8008);
  }

  var_66ac700df3844089 = [];

  foreach(dust_falling in var_9e56a10aa8897dd4) {
    scriptable = spawnscriptable(%"sat_zm_prop_winston", dust_falling.origin, dust_falling.angles);
    scriptable.idx = int(dust_falling.script_noteworthy);
    var_66ac700df3844089[var_66ac700df3844089.size] = scriptable;
  }

  if(var_66ac700df3844089.size > 0) {
    namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"dust_falling", var_66ac700df3844089);
  }
}

function private function_988b1819d4916a5d(player) {
  player playsoundevent(%"sndevent_powerup_nuke");
  player function_a17bb0ff89d17835(1);
}

function private function_a17bb0ff89d17835(duration = 0.5) {
  self notify(#"hash_31f34c053e21f6c3");
  self endon(#"death_or_disconnect");
  self endon(#"hash_31f34c053e21f6c3");

  if(!isDefined(self.var_893a22cc81088643)) {
    self.var_893a22cc81088643 = newclienthudelem(self);
    self.var_893a22cc81088643.x = 0;
    self.var_893a22cc81088643.y = 0;
    self.var_893a22cc81088643 setshader("white", 640, 480);
    self.var_893a22cc81088643.alignx = "left";
    self.var_893a22cc81088643.aligny = "top";
    self.var_893a22cc81088643.sort = 1;
    self.var_893a22cc81088643.horzalign = "fullscreen";
    self.var_893a22cc81088643.vertalign = "fullscreen";
    self.var_893a22cc81088643.alpha = 0;
    self.var_893a22cc81088643.foreground = 1;
    self.var_893a22cc81088643.archived = 0;
    self.var_893a22cc81088643.scramblerdisabled = 1;
  }

  var_24c3037417857a23 = 0.2;
  n_target_alpha = 1;
  self.var_893a22cc81088643 fadeovertime(var_24c3037417857a23);
  self.var_893a22cc81088643.alpha = n_target_alpha;

  if(duration > 0) {
    wait duration;
  }

  function_61a240f1bd03847d();
}

function private function_61a240f1bd03847d() {
  self endon(#"disconnect");
  var_24c3037417857a23 = 0.5;

  if(isDefined(self.var_893a22cc81088643)) {
    self.var_893a22cc81088643 fadeovertime(var_24c3037417857a23);
    self.var_893a22cc81088643.alpha = 0;
  }

  wait var_24c3037417857a23;

  if(isDefined(self.var_893a22cc81088643)) {
    self.var_893a22cc81088643 destroy();
  }
}

function private function_8443692b85e66957(struct) {
  locs = [struct];
  var_13491744c99298ac = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_2dc4db5f0f23cdca");

  for(i = 0; i < var_13491744c99298ac.size; i++) {
    var_13491744c99298ac[i] thread function_244ca8cb4dbd6260(0.5 * i);
  }

  while(true) {
    if(!locs || locs.size == 0) {
      break;
    }

    var_84163c0c2a9fab9f = [];

    foreach(loc in locs) {
      if(loc.scriptable getscriptablepartstate(#"hash_cebd99725d9b9959") != "idle") {
        continue;
      }

      state = #"on_ground";

      if(loc.script_label == "wall") {
        state = utility::cointoss() ? #"hash_5c498c33b020d10d" : #"hash_d9a622d29cca5bb5";
      }

      loc.scriptable setscriptablepartstate(#"hash_cebd99725d9b9959", state);

      if(loc.var_cc1551388bab5139) {
        var_84163c0c2a9fab9f = arraycombine(var_84163c0c2a9fab9f, loc.var_cc1551388bab5139);
      }
    }

    locs = var_84163c0c2a9fab9f;
    wait 0.5;
  }
}

function private function_244ca8cb4dbd6260(delay = 0) {
  level endon(#"game_ended");
  self endon(#"death");

  if(!isai(self) || !isalive(self)) {
    return;
  }

  if(delay > 0) {
    wait delay;
  }

  if(self.var_65f584febac9b370) {
    zombie_attractor_manager::function_dcfb4c31f1d97cd2(self.var_65f584febac9b370);
    zombie_knockdown::function_6fc167d4a3590991(self.origin);
  }

  if(self getscriptablehaspart(#"burned")) {
    self setscriptablepartstate(#"burned", #"burned_on");
  }
}

function private function_ac4dd4926465670e(player) {
  level endon(#"game_ended", #"hash_69f45f8d347b8235");
  player endon(#"death_or_disconnect");
  level.var_b78234c79bc24b97 endon(#"hash_4d3a1aa99b571e5");
  var_881e8a539f5287de = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_df392d2fd685b908");

  if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_4e33ab3edb74efee")) {
    var_2aea2067472b8bd1 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_4e33ab3edb74efee");
  } else {
    var_2aea2067472b8bd1 = utility::spawn_model("tag_origin", (0, 0, 0));
    namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_4e33ab3edb74efee", var_2aea2067472b8bd1);
  }

  while(true) {
    var_881e8a539f5287de = sortbydistance(var_881e8a539f5287de, player.origin);

    foreach(loc in var_881e8a539f5287de) {
      if(distancesquared(loc.origin, player.origin) < squared(75)) {
        player dodamage(level.var_b78234c79bc24b97.var_fd90b188d7de6f4a, loc.origin, var_2aea2067472b8bd1, undefined, "MOD_FIRE");
        break;
      }
    }

    wait level.var_b78234c79bc24b97.var_daface91b18978b9;
  }
}

function private function_3d12a968a901f493(player) {
  level endon(#"game_ended", #"hash_69f45f8d347b8235");
  player endon(#"death_or_disconnect");
  level.var_b78234c79bc24b97 endon(#"hash_4d3a1aa99b571e5");
  var_93c3e7bb3f019adf = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_5a725e0c7d6b245f");
  locs = [var_93c3e7bb3f019adf];

  if(!namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_18d838366b3a6991")) {
    level.var_b78234c79bc24b97.var_b8e3fdd65cbe5eef = [];
    namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_18d838366b3a6991", level.var_b78234c79bc24b97.var_b8e3fdd65cbe5eef);
  }

  level.var_b78234c79bc24b97.var_b8e3fdd65cbe5eef = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_18d838366b3a6991");
  level thread function_a5b6f08da05c7d2e(player);

  for(var_dc1e1926c374b4c5 = 1; true; var_dc1e1926c374b4c5++) {
    var_84163c0c2a9fab9f = [];

    foreach(loc in locs) {
      if(!loc.scriptable) {
        if(level.var_b78234c79bc24b97.var_b8e3fdd65cbe5eef.size == level.var_b78234c79bc24b97.var_f851405bf5428000) {
          var_eafb5ade3717e72a = level.var_b78234c79bc24b97.var_b8e3fdd65cbe5eef[0];

          if(var_eafb5ade3717e72a.scriptable) {
            var_eafb5ade3717e72a.scriptable freescriptable();
          }

          level.var_b78234c79bc24b97.var_b8e3fdd65cbe5eef = arrayremove(level.var_b78234c79bc24b97.var_b8e3fdd65cbe5eef, var_eafb5ade3717e72a);
        }

        loc.scriptable = spawnscriptable(%"sat_zm_prop_fire_puddle", loc.origin, loc.angles);
        level.var_b78234c79bc24b97.var_b8e3fdd65cbe5eef[level.var_b78234c79bc24b97.var_b8e3fdd65cbe5eef.size] = loc;
      }

      if(loc.scriptable getscriptablepartstate(#"hash_cebd99725d9b9959") != "idle") {
        continue;
      }

      state = #"on_ground";

      if(loc.script_label == "wall") {
        state = utility::cointoss() ? #"hash_5c498c33b020d10d" : #"hash_d9a622d29cca5bb5";
      }

      loc.scriptable setscriptablepartstate(#"hash_cebd99725d9b9959", state);
      var_cc1551388bab5139 = utility::getStructArray(loc.target);

      if(var_cc1551388bab5139) {
        var_84163c0c2a9fab9f = arraycombine(var_84163c0c2a9fab9f, var_cc1551388bab5139);
      }
    }

    locs = var_84163c0c2a9fab9f;

    if(var_dc1e1926c374b4c5 % 2 == 0) {
      function_f55298f90b00fc4(player);
    }

    wait level.var_b78234c79bc24b97.var_86d2f0958d6cf54b;
  }
}

function private function_a5b6f08da05c7d2e(player) {
  level endon(#"game_ended", #"hash_69f45f8d347b8235");
  player endon(#"death_or_disconnect");
  var_881e8a539f5287de = level.var_b78234c79bc24b97.var_b8e3fdd65cbe5eef;

  if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_4e33ab3edb74efee")) {
    var_2aea2067472b8bd1 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_4e33ab3edb74efee");
  } else {
    var_2aea2067472b8bd1 = utility::spawn_model("tag_origin", (0, 0, 0));
    namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_4e33ab3edb74efee", var_2aea2067472b8bd1);
  }

  while(true) {
    var_881e8a539f5287de = level.var_b78234c79bc24b97.var_b8e3fdd65cbe5eef;
    var_881e8a539f5287de = sortbydistance(var_881e8a539f5287de, player.origin);

    foreach(loc in var_881e8a539f5287de) {
      if(!loc.scriptable || loc.scriptable getscriptablepartstate(#"hash_cebd99725d9b9959") == "idle") {
        continue;
      }

      if(distancesquared(loc.origin, player.origin) < squared(125)) {
        player dodamage(level.var_b78234c79bc24b97.var_fd90b188d7de6f4a * 2, loc.origin, var_2aea2067472b8bd1, undefined, "MOD_FIRE");
        break;
      }
    }

    wait level.var_b78234c79bc24b97.var_daface91b18978b9;
  }
}

function private function_7a800b9feba79de(player, var_7bcb335c6b2a73fb = 0) {
  player val::reset_all(#"hash_89a71cc4ef3c8f78");

  if(var_7bcb335c6b2a73fb) {
    player setdemeanorviewmodel("normal");
    player val::reset(#"narrative_room", "fire");
    return;
  }

  if(isDefined(player.var_693580072a7dffb["perks"])) {
    foreach(perk in player.var_693580072a7dffb["perks"]) {
      player zombie_perks::give_perk(perk.ref, perk.bought, 0, undefined, perk.permanent);
      waitframe();
    }
  }

  player zm_utility::function_663d59490abc834f();
}

function private function_634ddd4ef30b2b89(struct) {
  if(struct.script_noteworthy) {
    var_abcbc97a99c48cd5 = 4 - int(struct.script_noteworthy);
  } else {
    var_abcbc97a99c48cd5 = 4;
  }

  var_9576e1ac2eb09dab = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_e0686e511fd5ae25")[var_abcbc97a99c48cd5 - 1];

  foreach(door in var_9576e1ac2eb09dab) {
    foreach(struct in door.linked_structs) {
      var_30085f70fc117162 = struct;
      params = {
        #var_b364a320004f626c: 20, #var_88cfec949544ba31: "sprint", #var_8c952aadf2e827bc: 1, #var_30085f70fc117162: var_30085f70fc117162, #var_17701b6cda5a0d3a: "zombie_base"};
      zombie = namespace_e495dd30b8e3f508::function_16c90682b43cace7(params);

      if(zombie) {
        zombie thread function_244ca8cb4dbd6260();
        level.var_b78234c79bc24b97.zombies[level.var_b78234c79bc24b97.zombies.size] = zombie;

        if(struct.script_noteworthy == "shot_1" || struct.script_noteworthy == "shot_2") {
          struct thread function_8adf97910fa58051(zombie);
        }

        zombie callback::add("on_zombie_ai_killed", &function_582f982b8dbaccaa);
      }
    }

    door function_af970380f0e1e43();
  }
}

function private function_5a2d85b6af372a76(player, var_964371a922506f84 = 1) {
  var_bb7b696bfa4b0319 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_cde847cf5595a493");

  foreach(door in var_bb7b696bfa4b0319) {
    foreach(struct in door.linked_structs) {
      var_30085f70fc117162 = struct;
      params = {
        #var_b364a320004f626c: 20, #var_88cfec949544ba31: "sprint", #var_8c952aadf2e827bc: 1, #var_30085f70fc117162: var_30085f70fc117162, #var_17701b6cda5a0d3a: "zombie_base"};
      zombie = namespace_e495dd30b8e3f508::function_16c90682b43cace7(params);

      if(zombie) {
        zombie thread function_244ca8cb4dbd6260();
        level.var_b78234c79bc24b97.zombies[level.var_b78234c79bc24b97.zombies.size] = zombie;
        zombie callback::add("on_zombie_ai_killed", &function_582f982b8dbaccaa);
      }
    }

    door function_af970380f0e1e43();
  }

  if(var_964371a922506f84) {
    var_f83aacd15e3b7eac = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_4d405c01daacd177");
    earthquake(0.3, 1, var_f83aacd15e3b7eac.origin, 200);
    player thread function_c81e7738b703d3be(vectortoangles(var_f83aacd15e3b7eac.origin - player utility::function_cb612570614b3()), 0.5, 1);
    thread function_60c1cfc5c448f9aa(player, 1, 2);
    wait 1;
    level thread function_5c8400c41240e3cc(player);
    wait 1;
    function_6facddde2f4fd0f(player, undefined, 0);
    return;
  }

  level thread function_5c8400c41240e3cc(player);
}

function private function_582f982b8dbaccaa(params) {
  if(level.var_b78234c79bc24b97.zombies && level.var_b78234c79bc24b97.zombies.size > 0 && arraycontains(level.var_b78234c79bc24b97.zombies, self)) {
    level.var_b78234c79bc24b97.zombies = arrayremove(level.var_b78234c79bc24b97.zombies, self);
  }
}

function private function_8adf97910fa58051(zombie) {
  waitframe();
  scene::play(zombie, self.script_noteworthy);
}

function private function_51625909a03e0c32(ent, trigger) {
  if(isPlayer(ent)) {
    if(trigger.script_noteworthy == "4") {
      level.var_b78234c79bc24b97 notify(#"hash_4dbc6c6709ac4a5e");
      level thread function_5a2d85b6af372a76(ent);

      iprintlnbold("<dev string:xce>");
    } else {
      level thread function_634ddd4ef30b2b89(trigger);
      level thread function_8443692b85e66957(trigger.var_cf3ad23df0bd6214);
      loc = trigger.script_noteworthy;

      iprintlnbold("<dev string:xe4>" + int(loc) + "<dev string:xf5>");

      function_e7f1566dcb30bedb(int(trigger.script_noteworthy));
      function_f55298f90b00fc4(ent, trigger.origin);
    }

    trigger triggerdisable();
  }
}

function private function_f55298f90b00fc4(player = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_4860e75af5ae1a25"), origin = player.origin) {
  earthquake(0.3, 2, origin, 500);
  playsoundatpos(origin, "evt_ee_hallway_quake_lr");
}

function private function_e7f1566dcb30bedb(idx) {
  var_9e56a10aa8897dd4 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"dust_falling");

  foreach(dust_falling in var_9e56a10aa8897dd4) {
    if(dust_falling.idx == idx) {
      dust_falling setscriptablepartstate("vfx", "on");
    }
  }
}

function private function_5c8400c41240e3cc(player) {
  level endon(#"game_ended");
  player endon(#"disconnect");
  level.var_b78234c79bc24b97 notify(#"hash_68aa4bbbf8f12349");
  s_scene = utility::getStruct("t10_cin_zm_vig_plr_dth_zmb_duo_01_global");
  level.var_b78234c79bc24b97.var_8a973ff2d3392d4d = s_scene;
  scene::add_scene_func(s_scene, &function_c203ac4223dc16f7, "callback_play");
  scene_ents = [player];

  foreach(zombie in level.var_b78234c79bc24b97.zombies) {
    if(isalive(zombie)) {
      scene_ents[scene_ents.size] = zombie;
      level.var_b78234c79bc24b97.zombies = arrayremove(level.var_b78234c79bc24b97.zombies, zombie);
    }

    if(scene_ents.size == 3) {
      break;
    }
  }

  s_scene scene::function_b95eab90f9ebc981(player);
  s_scene thread scene::pre_stream_play(2, scene_ents, "shot_010", "t10_cin_zm_vig_plr_dth_zmb_duo_01_global");
  player val::set(#"hash_5fea0d5d44cab572", "death", 0);
  player val::set(#"hash_5fea0d5d44cab572", "damage", 0);
  game_utility::fadetoblackforplayerkeepui(player, 1, 1);

  foreach(zombie in level.var_b78234c79bc24b97.zombies) {
    zombie namespace_e495dd30b8e3f508::function_44f5bec4abb163f1(1);
  }

  function_a62e9fb7be9ff0a6(namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_85c40662d036ce09").origin, 2000);

  if(isalive(player) && !player isspectatinganyone()) {
    if(player::isinlaststand(player)) {
      player thread laststand::exit("last_stand_self_revive");
    }

    player val::set(#"hash_5fea0d5d44cab572", "ignoreme", 1);
  }

  if(player) {
    if(player::isinlaststand(player)) {
      player thread laststand::exit("last_stand_self_revive");
    }
  }
}

function private function_c203ac4223dc16f7() {
  level endon(#"game_ended");

  if(level.var_b78234c79bc24b97.var_8a973ff2d3392d4d) {
    level thread scene::remove_scene_func(level.var_b78234c79bc24b97.var_8a973ff2d3392d4d, &function_c203ac4223dc16f7, "callback_play");
  }

  player = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_4860e75af5ae1a25");

  if(player && !player isspectatinganyone()) {
    player val::set(#"hash_5fea0d5d44cab572", "show_hud", 0);
    player function_17f470514070e98d();
  }

  var_9ac3bb793f88c30d = scene::get_entities();

  foreach(ai in var_9ac3bb793f88c30d) {
    if(isai(ai)) {
      ai.ignore_enemy_count = 1;

      if(ai getscriptablehaspart(#"burned")) {
        ai setscriptablepartstate(#"burned", #"burned_on");
      }
    }
  }

  if(player) {
    player playlocalsound(#"hash_f32f93cea4f6ec0e");
  }

  game_utility::fadetoblackforplayerkeepui(player, 0, 0.5);
  player thread function_5ca0e2e5f6c2bd68(level.var_b78234c79bc24b97.dialog.death_scene);
  wait 4.1;

  if(player) {
    player setscriptablepartstate(#"locust_echo_sfx", #"trans_out");
  }

  if(player) {
    utility::flag_set(#"hash_69f45f8d347b8235");
  }

  wait 2;
  thread scene::stop();

  if(player) {
    wait 2;
  }

  foreach(zombie in var_9ac3bb793f88c30d) {
    if(isai(zombie)) {
      zombie namespace_e495dd30b8e3f508::function_44f5bec4abb163f1(1);
    }
  }

  function_a62e9fb7be9ff0a6(namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_85c40662d036ce09").origin, 2000);
}

function private function_af66df10144619bd() {
  level endon(#"game_ended", #"hash_69f4608d347b83e8");
  self endon(#"death_or_disconnect");
  level.var_b78234c79bc24b97 endon(#"hash_68aa4bbbf8f12349", #"hash_4d3a1aa99b571e5");

  while(true) {
    msg = utility::waittill_any_timeout(level.var_b78234c79bc24b97.var_cc16d15d20cb8ac5, "rr_3_interact");

    if(msg == "timeout") {
      break;
    }
  }

  thread function_288f22014ae731b6();
}

function private function_288f22014ae731b6() {
  function_17f470514070e98d();
  function_fee9fac4d9234bb9(1);
  pbgpostfxbundleend(self, %"cer_zm_ruby_echoes_cave");
  pbgpostfxbundlestart(self, %"cer_zm_ruby_echoes_cave_intense");

  if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_14a71f50dace4909")) {
    triggers = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_14a71f50dace4909");

    foreach(trigger in triggers) {
      trigger triggerdisable();
    }
  }

  level.var_b78234c79bc24b97 notify(#"hash_4dbc6c6709ac4a5e");
  function_6facddde2f4fd0f(self);
  level thread function_5a2d85b6af372a76(self, 0);
}

function private function_7d6d583ab952aca6(skipped, var_e4988207ae5366a6) {
  if(skipped || var_e4988207ae5366a6) {
    return;
  }

  player = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_4860e75af5ae1a25");
  level thread function_e98ef6613b671233(player);
  player val::reset_all(#"hash_23ed4140309e18d4");
  utility::delaythread(1, &function_37b27adb8fb3067d);
  utility::flag_wait(#"hash_69f4608d347b83e8");
}

function private function_60062c48e78b8ca1(skipped, var_e4988207ae5366a6) {
  profilestart();
  player = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_4860e75af5ae1a25");
  player.var_420915a121e1cc41 = 0;
  level.var_b78234c79bc24b97.var_c026ddb66595eb4e[level.var_b78234c79bc24b97.var_c026ddb66595eb4e.size] = player;
  player namespace_e34b8c1692e43f7d::function_241d85333be1a0d8(0);
  player function_37e122b643059d9();
  player val::reset_all(#"hash_90e7a906e736a9ba");
  player val::reset_all(#"hash_e5a70e25939f301e");
  player.var_d8b6478c60035b21 = undefined;

  if(skipped || var_e4988207ae5366a6) {
    utility::flag_set(#"hash_69f4608d347b83e8");
  }

  thread function_a221a30c3a2d5fff();
  function_318495bde7515829(player);
  level callback::remove(#"player_disconnect", &on_player_disconnect);
  level callback::remove("zm_exfil_started", &function_69d18e825270af2f);
  utility::flag_clear("rr_3_is_busy");
  utility::delaythread(1, &function_554f1f7cb558813d);
  profilestop();
}

function private function_9faf2ce6e7d814da() {
  loc = utility::getStruct("rr_3_land");
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_c5a04643085f8e3a", loc);
}

function private function_e98ef6613b671233(player) {
  player endon(#"death_or_disconnect");
  var_e72cf1b6faed92d6 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_c5a04643085f8e3a");
  player val::set(#"hash_2a4b737ed621233c", "allow_movement", 0);
  player val::set(#"hash_2a4b737ed621233c", "freezecontrols", 1);
  player hud_util::fade_out(0.25, "white");
  stopfxontagforclients(utility::getfx("richtofen_camera"), player, "j_head", player);
  player setscriptablepartstate(#"locust_echo_sfx", #"off");
  wait 1;
  pbgpostfxbundleend(player, %"cer_zm_ruby_echoes_cave");
  pbgpostfxbundlestart(player, %"cer_zm_topaz_sam_teleport");
  player namespace_e34b8c1692e43f7d::function_49271b9f192f91af();
  function_7a800b9feba79de(player);
  player function_fee9fac4d9234bb9();
  player setscriptablepartstate(#"burning", #"active");
  wait 2;
  pbgpostfxbundleend(player, %"cer_zm_topaz_sam_teleport");
  player val::reset_all(#"hash_5fea0d5d44cab572");
  player val::reset_all(#"hash_fcbb1a71755c44fd");
  player namespace_e34b8c1692e43f7d::function_6b4a863987e3a49(var_e72cf1b6faed92d6.origin + (0, 0, var_e72cf1b6faed92d6.script_int), vectortoangles(var_e72cf1b6faed92d6.origin - player.origin));
  player thread namespace_e34b8c1692e43f7d::function_5e6fbf9ef5db2557(var_e72cf1b6faed92d6.origin, var_e72cf1b6faed92d6.script_int, var_e72cf1b6faed92d6.angles, 0);
  wait 0.5;
  player thread function_5ca0e2e5f6c2bd68(level.var_b78234c79bc24b97.dialog.var_346244389bce69be);
  player playsoundevent(%"sndevent_teleportation_end_3d");
  player waittill(#"hash_27f6236b0086be3c");
  destination = utility::function_f1933af772476229(level.var_8fe3af26d8a02f6e.var_b705fc2219a6bf9b);
  destination.in_use = 0;
  destination.player = undefined;
  wait 1;
  level thread function_8e14ce1e3cc561fc();
  player val::reset_all(#"hash_2a4b737ed621233c");
}

function private function_8e14ce1e3cc561fc() {
  player = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_4860e75af5ae1a25");
  player setscriptablepartstate(#"burning", #"neutral");
  level musicbank_utility::function_5aca66c390aa347d(player, #"hash_7e0d843390bf5ebd");
  player thread function_5ca0e2e5f6c2bd68(level.var_b78234c79bc24b97.dialog.var_3ae6ac0eebe64ba7);
  player function_70bdb53f804b216c("sat_vm_gesture_ee_richtofen_ending", "sat_zm_vm_ges_locust_ee_richtofen_ending");
  player val::reset_all(#"hash_b73288e732d73f08");
  utility::flag_set(#"hash_69f4608d347b83e8");
}

function private function_70bdb53f804b216c(var_105d44b16ce5e97d, var_4450ba6666aac19a) {
  self endon(#"death_or_disconnect");
  function_fee9fac4d9234bb9(0);
  val::set(#"hash_b73288e732d73f08", "reload", 0);
  val::set(#"hash_b73288e732d73f08", "ignoreme", 1);
  val::set(#"hash_b73288e732d73f08", "freezecontrols", 1);
  val::set(#"hash_b73288e732d73f08", "death", 0);
  val::set(#"hash_b73288e732d73f08", "show_hud", 0);
  val::set(#"hash_b73288e732d73f08", "fire", 0);
  val::set(#"hash_b73288e732d73f08", "weapon_switch", 0);
  val::set(#"hash_b73288e732d73f08", "killstreaks", 0);
  val::set(#"hash_b73288e732d73f08", "damage", 0);
  val::set(#"hash_b73288e732d73f08", "allow_movement", 0);
  val::set(#"hash_b73288e732d73f08", "interactions", 0);

  while(self getcurrentweapon().type == "none") {
    waitframe();
  }

  if(var_4450ba6666aac19a) {
    utility::function_72b6372d2d8c997(var_4450ba6666aac19a, 1);
  } else {
    self forceplaygestureviewmodel(var_105d44b16ce5e97d);
  }

  var_961463cd2ff4ea9c = self getgestureanimlength(var_105d44b16ce5e97d);
  wait var_961463cd2ff4ea9c;
}

function private function_37b27adb8fb3067d() {
  foreach(zombie in level.var_b78234c79bc24b97.zombies) {
    zombie namespace_e495dd30b8e3f508::function_44f5bec4abb163f1(1);
  }

  function_a62e9fb7be9ff0a6(namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_85c40662d036ce09").origin, 2000);
  var_9576e1ac2eb09dab = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_e0686e511fd5ae25");

  foreach(var_d72ed0e180b1eb87 in var_9576e1ac2eb09dab) {
    foreach(door in var_d72ed0e180b1eb87) {
      door function_85c5c849d2a74865(0, 1);
    }
  }

  var_bb7b696bfa4b0319 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_cde847cf5595a493");

  foreach(door in var_bb7b696bfa4b0319) {
    door function_85c5c849d2a74865(0, 1);
  }

  if(utility::flag(#"hash_69f45e8d347b8082")) {
    thread door_close(0.5, 0, 1, 1);
  } else if(!utility::flag(#"hash_69f45c8d347b7d1c")) {
    thread door_close();
  }

  var_11a9b722c6601cd1 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_11265e48ac939248");
  var_11a9b722c6601cd1 setscriptablepartstate(#"sat_zm_prop_dixon", #"off");
  staged_items = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_67940ffe36651660");

  foreach(item in staged_items) {
    item setscriptablepartstate(item function_84ad2f70189ee7c3(), #"visible");
  }

  if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_8c6c3edc1e8ad014")) {
    Wallbuy = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_8c6c3edc1e8ad014");

    if(Wallbuy.var_4714d5bb73b2904e) {
      Wallbuy.origin = Wallbuy.var_4714d5bb73b2904e;
    }
  }

  var_881e8a539f5287de = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_df392d2fd685b908");

  foreach(loc in var_881e8a539f5287de) {
    if(loc.scriptable) {
      loc.scriptable freescriptable();
    }
  }

  if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_18d838366b3a6991")) {
    var_b8e3fdd65cbe5eef = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_18d838366b3a6991");

    foreach(loc in var_b8e3fdd65cbe5eef) {
      if(loc.scriptable) {
        loc.scriptable freescriptable();
      }
    }
  }

  var_abc21ec33af41c7d = getentitylessscriptablearray(%"sat_zm_prop_fire_puddle");

  if(var_abc21ec33af41c7d.size > 0) {
    foreach(fire in var_abc21ec33af41c7d) {
      fire freescriptable();
    }
  }

  if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"dust_falling")) {
    var_9e56a10aa8897dd4 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"dust_falling");

    foreach(loc in var_9e56a10aa8897dd4) {
      loc setscriptablepartstate(#"vfx", #"off");
    }
  }

  var_ac175a90c53c4187 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_c1cc810120bdd85");

  foreach(statue in var_ac175a90c53c4187) {
    statue setscriptablepartstate(#"hash_b6ec689fb0709622", #"hash_3c4b36a19d25587");
  }

  namespace_e495dd30b8e3f508::function_a70056d3a99eace5(#"hash_9fd1d446daeec84c");
  radio = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_e17b5081bf45b873");
  radio setscriptablepartstate(#"usable", #"off");
  radio setscriptablepartstate(#"fx", #"off");
  radio setscriptablepartstate(#"hash_f6993dc68307bbac", #"off");
  scale = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_4779969803a1ad52");
  scale setscriptablepartstate(#"animation", #"idle");
  scale setscriptablepartstate(#"hash_c363596e39040265", #"hash_aec6707d268cc2b5");
  scale setscriptablepartstate(#"crystals", #"hash_aec6707d268cc2b5");
  scale setscriptablepartstate(#"hash_e8d35b3ef0ea2d38", #"hidden");
  scale setscriptablepartstate(#"hash_e8d35e3ef0ea3251", #"hidden");
  scale setscriptablepartstate(#"hash_e8d35d3ef0ea309e", #"hidden");

  if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_ae291f79d2603167")) {
    var_532dd15f9d28d89 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_ae291f79d2603167");

    foreach(banner in var_532dd15f9d28d89) {
      banner setscriptablepartstate(#"hash_9bfe735c9237d99c", #"default");
      banner setscriptablepartstate(#"vfx", #"off");
    }
  }

  namespace_e495dd30b8e3f508::function_a70056d3a99eace5(#"hash_4e33ab3edb74efee");

  if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_14a71f50dace4909")) {
    triggers = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_14a71f50dace4909");

    foreach(trigger in triggers) {
      trigger triggerdisable();
    }
  }

  var_45e39b04f561204d = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_c23493f42f049840");

  foreach(section in var_45e39b04f561204d) {
    foreach(sword in section.var_e77dac4d507980ef) {
      if(sword.sword) {
        sword.sword delete();
      }
    }

    foreach(prop in section.var_c93f7ef9625038fb) {
      if(prop.scriptable) {
        prop.scriptable freescriptable();
      }
    }

    section.var_8179f20815122df5 hide();
    section.var_8179f20815122df5 connectpaths();
    activateworldevent(section.world_event);
  }

  namespace_e495dd30b8e3f508::function_a70056d3a99eace5(#"hash_ff65b19917726f75");
  namespace_e495dd30b8e3f508::function_a70056d3a99eace5(#"hash_ff65ae9917726a5c");
  namespace_e495dd30b8e3f508::function_a70056d3a99eace5(#"hash_ff65af9917726c0f");

  if(level.var_b78234c79bc24b97.var_1ed1cde6ea5640e0) {
    foreach(ent in level.var_b78234c79bc24b97.var_1ed1cde6ea5640e0) {
      ent delete();
    }
  }
}

function private function_a221a30c3a2d5fff() {
  player = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_4860e75af5ae1a25");

  if(!player) {
    return;
  }

  player endon(#"death_or_disconnect");
  v_landing = player.origin + anglesToForward(player getplayerangles(1)) * 64;
  spawnoptions = common_item::function_b94327aa4c1b718b(v_landing, player);

  if(zm_quest::function_99235977fdf12feb(#"hash_b92f39da6a91c324")) {
    itembundle = getscriptbundle(%"hash_565bef538d2fb8fb");
    common_item::function_61c2c0251e742ffd(itembundle, undefined, spawnoptions);
    wait 0.2;
  }

  if(zm_quest::function_99235977fdf12feb(#"hash_d1612ed5d50da819")) {
    itembundle = getscriptbundle(%"hash_3bcdcc4dc794aa3f");
    common_item::function_61c2c0251e742ffd(itembundle, undefined, spawnoptions);
    wait 0.2;
  }

  common_item::function_577fe3f000fcb275(0.2, 6, %"hash_5a198da2e339f331", spawnoptions);
}

function private function_318495bde7515829(player) {
  if(level utility::flag("rr_3_doc_1_collected")) {
    player thread utility::callsharedfunc(#"intel", #"collect_intel", "zmintel_sat_locust_document_9");
  }

  if(level utility::flag("rr_3_doc_2_collected")) {
    player thread utility::callsharedfunc(#"intel", #"collect_intel", "zmintel_sat_locust_document_10");
  }

  if(level utility::flag("rr_3_doc_3_collected")) {
    player thread utility::callsharedfunc(#"intel", #"collect_intel", "zmintel_sat_locust_document_11");
  }

  if(level utility::flag("935_collected")) {
    player thread utility::callsharedfunc(#"intel", #"collect_intel", "zmintel_sat_locust_audiolog_6", undefined, undefined, 1);
  }

  if(level utility::flag("115_collected")) {
    player thread utility::callsharedfunc(#"intel", #"collect_intel", "zmintel_sat_locust_audiolog_7", undefined, undefined, 1);
  }

  if(level utility::flag("704_collected")) {
    player thread utility::callsharedfunc(#"intel", #"collect_intel", "zmintel_sat_locust_audiolog_8", undefined, undefined, 1);
  }
}

function private function_554f1f7cb558813d(var_2e367b80eda5838) {
  utility::flag_clear("rr_3_doc_1_collected");
  utility::flag_clear("rr_3_doc_2_collected");
  utility::flag_clear("rr_3_doc_3_collected");
  utility::flag_clear("935_collected");
  utility::flag_clear("115_collected");
  utility::flag_clear("704_collected");
  utility::flag_clear(#"hash_69f4598d347b7803");
  utility::flag_clear(#"hash_69f45a8d347b79b6");
  utility::flag_clear(#"hash_69f45b8d347b7b69");
  utility::flag_clear(#"hash_124ad1ddc7368f9");
  utility::flag_clear(#"hash_124aa1ddc7363e0");
  utility::flag_clear(#"hash_124ab1ddc736593");
  utility::flag_clear(#"hash_69f45c8d347b7d1c");
  utility::flag_clear(#"hash_69f45d8d347b7ecf");
  utility::flag_clear(#"hash_124f1b1de6212d23");
  utility::flag_clear(#"hash_124f1c1de6212ed6");
  utility::flag_clear(#"hash_124f1d1de6213089");
  utility::flag_clear(#"hash_69f45e8d347b8082");
  utility::flag_clear(#"hash_69f45f8d347b8235");
  utility::flag_clear(#"hash_69f4608d347b83e8");
  utility::flag_clear("rr_3_is_busy");
  utility::flag_clear("rr_3_teleport_done");
  utility::flag_clear("richtofen_reset_quest");
  utility::flag_set("richtofen_on_cooldown");
  var_d3932654a691b25a = var_2e367b80eda5838 ?? getdvarint(@ "hash_cf364123dd87a577", 1);
  level.var_b78234c79bc24b97.var_83c31e7c6c7b4f50 = zm_utility::get_round_number() + var_d3932654a691b25a;
  level.var_b78234c79bc24b97.var_4b04b0dc1914a0d7 = 0;

  if(level.var_b78234c79bc24b97.var_4a1630a7ec169dff) {
    level thread zm_quest::function_80abdea0cd4c89a7(#"hash_ff7a8692bfd9781d", #"collect_medal");
  }
}

function private function_1c2ab91e77f0c6ae(params) {
  if(utility::flag("richtofen_on_cooldown") && level.var_b78234c79bc24b97.var_83c31e7c6c7b4f50) {
    if(zm_utility::get_round_number() >= level.var_b78234c79bc24b97.var_83c31e7c6c7b4f50) {
      utility::flag_clear("richtofen_on_cooldown");
      utility::flag_set("richtofen_reset_quest");
    }
  }
}

function private function_5e76bbfccc62b846(player) {
  if(!isPlayer(player)) {
    return false;
  }

  if(arraycontains(level.var_b78234c79bc24b97.var_c026ddb66595eb4e, player)) {
    return false;
  }

  if(player operator::getoperatorref() == % "sat_ger_pl_purple") {
    return true;
  }

  return false;
}

function private function_b3370116b1b41c74() {
  var_fb8a93007960da0b = [];

  foreach(player in level.players) {
    if(function_5e76bbfccc62b846(player)) {
      var_fb8a93007960da0b[var_fb8a93007960da0b.size] = player;
    }
  }

  return var_fb8a93007960da0b;
}

function private function_5ca0e2e5f6c2bd68(var_1b41bc8ba0a48ddb, var_bfd3eeabc4d795f8) {
  if(!isDefined(self)) {
    return;
  }

  level endon(#"game_ended", #"zm_game_over", #"start_game_ended");
  self endon(#"disconnect");
  level.var_b78234c79bc24b97 endon(#"hash_4d3a1aa99b571e5");
  level.var_b78234c79bc24b97.var_4b04b0dc1914a0d7 = 1;
  function_f8c0e2b699fab9be();

  if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_9fd1d446daeec84c")) {
    var_3fc277930415234 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_9fd1d446daeec84c");
  }

  if(!isDefined(var_bfd3eeabc4d795f8)) {
    var_bfd3eeabc4d795f8 = self;
  }

  if(!isent(var_bfd3eeabc4d795f8)) {
    var_222f2450b7c9d25e = utility::spawn_model("tag_origin", self.origin);

    if(var_3fc277930415234) {
      var_3fc277930415234[var_3fc277930415234.size] = var_222f2450b7c9d25e;
    }

    var_bfd3eeabc4d795f8 = var_222f2450b7c9d25e;
  }

  if(isarray(var_1b41bc8ba0a48ddb)) {
    for(i = 0; i < var_1b41bc8ba0a48ddb.size; i++) {
      if(var_1b41bc8ba0a48ddb[i].var_c30477c3bb21dc9e > 0) {
        wait var_1b41bc8ba0a48ddb[i].var_c30477c3bb21dc9e;
      }

      if(!isent(var_bfd3eeabc4d795f8)) {
        var_222f2450b7c9d25e = utility::spawn_model("tag_origin", self.origin);

        if(var_3fc277930415234) {
          var_3fc277930415234[var_3fc277930415234.size] = var_222f2450b7c9d25e;
        }

        var_bfd3eeabc4d795f8 = var_222f2450b7c9d25e;
      }

      self notify(#"hash_7a95bdf0de61ac4d", var_1b41bc8ba0a48ddb[i]);
      var_bfd3eeabc4d795f8 notify(#"hash_7a95bdf0de61ac4d", var_1b41bc8ba0a48ddb[i]);
      self playsoundtoplayer(var_1b41bc8ba0a48ddb[i].var_cdc21a4905c4928d, self, var_bfd3eeabc4d795f8);
      duration = lookupsoundlength(var_1b41bc8ba0a48ddb[i].var_cdc21a4905c4928d) * 0.001;
      wait_time = var_1b41bc8ba0a48ddb[i].var_560c21e0db66a7f0 > -1 ? var_1b41bc8ba0a48ddb[i].var_560c21e0db66a7f0 : duration;

      if(wait_time > 0) {
        wait wait_time;
      }

      self notify(#"hash_8f9c22cfdab164c3", var_1b41bc8ba0a48ddb[i]);
      var_bfd3eeabc4d795f8 notify(#"hash_8f9c22cfdab164c3", var_1b41bc8ba0a48ddb[i]);

      if(var_1b41bc8ba0a48ddb[i].var_3baf6a6e48ca2bb9 > 0) {
        wait var_1b41bc8ba0a48ddb[i].var_3baf6a6e48ca2bb9;
      }

      self notify(#"hash_8b002a9029798397", var_1b41bc8ba0a48ddb[i]);
      var_bfd3eeabc4d795f8 notify(#"hash_8b002a9029798397", var_1b41bc8ba0a48ddb[i]);
    }
  } else {
    if(var_1b41bc8ba0a48ddb.var_c30477c3bb21dc9e > 0) {
      wait var_1b41bc8ba0a48ddb.var_c30477c3bb21dc9e;
    }

    if(!isent(var_bfd3eeabc4d795f8)) {
      var_222f2450b7c9d25e = utility::spawn_model("tag_origin", self.origin);

      if(var_3fc277930415234) {
        var_3fc277930415234[var_3fc277930415234.size] = var_222f2450b7c9d25e;
      }

      var_bfd3eeabc4d795f8 = var_222f2450b7c9d25e;
    }

    self notify(#"hash_7a95bdf0de61ac4d", var_1b41bc8ba0a48ddb);
    var_bfd3eeabc4d795f8 notify(#"hash_7a95bdf0de61ac4d", var_1b41bc8ba0a48ddb);
    self playsoundtoplayer(var_1b41bc8ba0a48ddb.var_cdc21a4905c4928d, self, var_bfd3eeabc4d795f8);
    duration = lookupsoundlength(var_1b41bc8ba0a48ddb.var_cdc21a4905c4928d) * 0.001;
    wait duration;
    self notify(#"hash_8f9c22cfdab164c3", var_1b41bc8ba0a48ddb);
    var_bfd3eeabc4d795f8 notify(#"hash_8f9c22cfdab164c3", var_1b41bc8ba0a48ddb);

    if(var_1b41bc8ba0a48ddb.var_3baf6a6e48ca2bb9 > 0) {
      wait var_1b41bc8ba0a48ddb.var_3baf6a6e48ca2bb9;
    }

    self notify(#"hash_8b002a9029798397", var_1b41bc8ba0a48ddb);
    var_bfd3eeabc4d795f8 notify(#"hash_8b002a9029798397", var_1b41bc8ba0a48ddb);
  }

  level.var_b78234c79bc24b97.var_4b04b0dc1914a0d7 = 0;
  level.var_b78234c79bc24b97.var_c7d542bb3f4c3e8f = gettime();

  if(var_222f2450b7c9d25e) {
    if(var_3fc277930415234) {
      var_3fc277930415234 = arrayremove(var_3fc277930415234, var_222f2450b7c9d25e);
    }

    var_222f2450b7c9d25e delete();
  }
}

function private function_a429aaf9409bfd35(var_1b41bc8ba0a48ddb, delay_min = 15, delay_max = 30, var_4cf6b0b584166ee0) {
  self notify(#"hash_d635477c42e008b1");
  self endon(#"hash_d635477c42e008b1");
  level endon(#"game_ended", #"zm_game_over", #"start_game_ended");
  level.var_b78234c79bc24b97 endon(#"hash_4dbc6c6709ac4a5e");
  self endon(#"disconnect");
  var_8a48d96e73009bd3 = var_4cf6b0b584166ee0 ?? function_ec55c81dd1cd00ca(self);
  var_8a48d96e73009bd3.var_324f47f53056948 = self;

  if(!isDefined(level.var_b78234c79bc24b97.var_c7d542bb3f4c3e8f)) {
    level.var_b78234c79bc24b97.var_c7d542bb3f4c3e8f = 0;
  }

  while(true) {
    if(level.var_b78234c79bc24b97.var_4b04b0dc1914a0d7 || gettime() < level.var_b78234c79bc24b97.var_c7d542bb3f4c3e8f + 2000) {
      wait 1;
      continue;
    }

    debug::sphere(var_8a48d96e73009bd3, 5, (0.5, 0, 1), 3);
    debug::print3d(var_8a48d96e73009bd3, "<dev string:x118>", (0.5, 0, 1), 3, undefined, undefined, 1, 0.3);

    var_8a48d96e73009bd3 thread dialogue::say(var_1b41bc8ba0a48ddb.var_cdc21a4905c4928d, undefined, undefined, 1);
    wait randomfloatrange(delay_min, delay_max);
    var_8a48d96e73009bd3 = var_4cf6b0b584166ee0 ?? function_ec55c81dd1cd00ca(self);
    var_8a48d96e73009bd3.var_324f47f53056948 = self;
  }
}

function private function_ec55c81dd1cd00ca(player) {
  if(!isDefined(level.var_b78234c79bc24b97.var_1ed1cde6ea5640e0)) {
    level.var_b78234c79bc24b97.var_1ed1cde6ea5640e0 = [utility::spawn_model("tag_origin")];
  }

  foreach(ent in level.var_b78234c79bc24b97.var_1ed1cde6ea5640e0) {
    if(!ent dialogue::is_speaking()) {
      var_8a48d96e73009bd3 = ent;
      break;
    }
  }

  if(!var_8a48d96e73009bd3) {
    var_8a48d96e73009bd3 = utility::spawn_model("tag_origin");
    level.var_b78234c79bc24b97.var_1ed1cde6ea5640e0[level.var_b78234c79bc24b97.var_1ed1cde6ea5640e0.size] = var_8a48d96e73009bd3;
  }

  origin = utility::getrandompointincircle(player.origin, 150) + (0, 0, randomint(100));
  origin = getclosestpointonnavmesh(origin);
  var_8a48d96e73009bd3.origin = origin;
  return var_8a48d96e73009bd3;
}

function private function_f8c0e2b699fab9be() {
  ents = level.var_b78234c79bc24b97.var_1ed1cde6ea5640e0;

  foreach(ent in ents) {
    ent stopsounds();

    if(ent dialogue::is_speaking()) {
      ent dialogue::stop_dialogue();
    }

    level.var_b78234c79bc24b97.var_1ed1cde6ea5640e0 = arrayremove(level.var_b78234c79bc24b97.var_1ed1cde6ea5640e0, ent);

    if(!isPlayer(ent)) {
      ent utility::delaycall(level.framedurationseconds, &delete);
    }
  }
}

function function_11b08751350445fe() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");

  if(isDefined(self.var_c7b6c9bfdbf8d9fc)) {
    return;
  }

  function_618b5f78fac6b6e();
  thread function_8ed8236d30c81fa6(1, "richtofen_sway_complete", 1);
}

function function_618b5f78fac6b6e() {
  var_550963bbb003c756 = (0, 0, 0);
  self.var_550963bbb003c756 = var_550963bbb003c756;
}

function function_8ed8236d30c81fa6(var_ac410f1d8148059f = 1, flag_endon, var_ff7969d4eb2f286e = 1, var_4114bccfd16215bf) {
  function_e81a960fc2c1cfe0(var_ac410f1d8148059f);
  thread function_91b9d12c388523f9(flag_endon, var_ff7969d4eb2f286e);
}

function function_9ba5ed9b115739b() {
  utility::ent_flag_set("player_camera_sway");
  self.var_c7b6c9bfdbf8d9fc = spawn("script_model", self.origin);
  self.var_c7b6c9bfdbf8d9fc.angles = self getplayerangles();
  self playersetgroundreferenceent(self.var_c7b6c9bfdbf8d9fc);
}

function function_e81a960fc2c1cfe0(var_ac410f1d8148059f = 1, base_duration = 5, var_3d5b2211e88edf48 = 1, var_5246448d7b38f733 = 2, var_383c77ff371414de = 2, var_abf3b8fd5c580283 = 4, var_553c3d5ee85ffb72 = 0.5, var_37564fdc125b1dac = 1) {
  if(!isDefined(self.var_c7b6c9bfdbf8d9fc)) {
    function_9ba5ed9b115739b();
  }

  if(getdvarint(@ "hash_ccecb2781660d0fc") == 1) {
    base_duration *= 4;
    var_ac410f1d8148059f *= 0.25;
  }

  if(var_ac410f1d8148059f >= 1) {
    self.var_c7b6c9bfdbf8d9fc.base_duration = base_duration;
    self.var_c7b6c9bfdbf8d9fc.var_3d5b2211e88edf48 = var_3d5b2211e88edf48;
  } else {
    self.var_c7b6c9bfdbf8d9fc.base_duration = base_duration * 1 / var_ac410f1d8148059f;
    self.var_c7b6c9bfdbf8d9fc.var_3d5b2211e88edf48 = var_3d5b2211e88edf48 * 1 / var_ac410f1d8148059f;
  }

  self.var_c7b6c9bfdbf8d9fc.var_5246448d7b38f733 = var_5246448d7b38f733 * var_ac410f1d8148059f;
  self.var_c7b6c9bfdbf8d9fc.var_383c77ff371414de = var_383c77ff371414de * var_ac410f1d8148059f;
  self.var_c7b6c9bfdbf8d9fc.var_abf3b8fd5c580283 = var_abf3b8fd5c580283 * var_ac410f1d8148059f;
  self.var_c7b6c9bfdbf8d9fc.var_553c3d5ee85ffb72 = var_553c3d5ee85ffb72 * var_ac410f1d8148059f;
  self.var_c7b6c9bfdbf8d9fc.var_37564fdc125b1dac = var_37564fdc125b1dac * var_ac410f1d8148059f;
}

function function_2bba09510ee8823d() {
  if(isDefined(self.var_550963bbb003c756)) {
    return self.var_550963bbb003c756;
  }

  return (0, 0, 0);
}

function function_91b9d12c388523f9(flag_endon, var_ff7969d4eb2f286e = 1) {
  self notify(#"hash_8fa0ee1352548f15");
  self endon(#"hash_8fa0ee1352548f15");
  self endon(#"death_or_disconnect");
  level endon(#"game_ended", #"richtofen_sway_complete");

  if(!isDefined(self.var_c7b6c9bfdbf8d9fc)) {
    function_e81a960fc2c1cfe0();
  }

  if(var_ff7969d4eb2f286e) {
    self.var_c7b6c9bfdbf8d9fc.angles = function_2bba09510ee8823d();
  } else {
    self.var_c7b6c9bfdbf8d9fc.angles = (0, 0, 0);
    duration = self.var_c7b6c9bfdbf8d9fc.base_duration + self.var_c7b6c9bfdbf8d9fc.var_3d5b2211e88edf48;
    self.var_c7b6c9bfdbf8d9fc rotateTo(function_2bba09510ee8823d(), duration, duration * 0.2, duration * 0.4);
    wait duration;
  }

  while(utility::ent_flag("player_camera_sway") && !level utility::flag(flag_endon)) {
    if(self.var_c7b6c9bfdbf8d9fc.paused) {
      waitframe();
      continue;
    }

    duration = randomfloatrange(self.var_c7b6c9bfdbf8d9fc.base_duration - self.var_c7b6c9bfdbf8d9fc.var_3d5b2211e88edf48, self.var_c7b6c9bfdbf8d9fc.base_duration + self.var_c7b6c9bfdbf8d9fc.var_3d5b2211e88edf48);
    yaw = randomfloatrange(self.var_c7b6c9bfdbf8d9fc.var_5246448d7b38f733 * -1 - self.var_c7b6c9bfdbf8d9fc.var_553c3d5ee85ffb72, self.var_c7b6c9bfdbf8d9fc.var_5246448d7b38f733);
    pitch = randomfloatrange(self.var_c7b6c9bfdbf8d9fc.var_383c77ff371414de * -1 - self.var_c7b6c9bfdbf8d9fc.var_553c3d5ee85ffb72, self.var_c7b6c9bfdbf8d9fc.var_383c77ff371414de);
    roll = randomfloatrange(self.var_c7b6c9bfdbf8d9fc.var_abf3b8fd5c580283 * -1 - self.var_c7b6c9bfdbf8d9fc.var_37564fdc125b1dac, self.var_c7b6c9bfdbf8d9fc.var_abf3b8fd5c580283);
    self.var_c7b6c9bfdbf8d9fc rotateTo((yaw, pitch, roll) + function_2bba09510ee8823d(), duration, duration * 0.2, duration * 0.4);
    wait duration + randomfloat(self.var_c7b6c9bfdbf8d9fc.var_3d5b2211e88edf48);

    if(!utility::ent_flag("player_camera_sway") || level utility::flag(flag_endon)) {
      break;
    }

    duration = randomfloatrange(self.var_c7b6c9bfdbf8d9fc.base_duration - self.var_c7b6c9bfdbf8d9fc.var_3d5b2211e88edf48, self.var_c7b6c9bfdbf8d9fc.base_duration + self.var_c7b6c9bfdbf8d9fc.var_3d5b2211e88edf48);
    yaw = randomfloatrange(self.var_c7b6c9bfdbf8d9fc.var_5246448d7b38f733 * -1, self.var_c7b6c9bfdbf8d9fc.var_5246448d7b38f733 + self.var_c7b6c9bfdbf8d9fc.var_553c3d5ee85ffb72);
    pitch = randomfloatrange(self.var_c7b6c9bfdbf8d9fc.var_383c77ff371414de * -1, self.var_c7b6c9bfdbf8d9fc.var_383c77ff371414de + self.var_c7b6c9bfdbf8d9fc.var_553c3d5ee85ffb72);
    roll = randomfloatrange(self.var_c7b6c9bfdbf8d9fc.var_abf3b8fd5c580283 * -1, self.var_c7b6c9bfdbf8d9fc.var_abf3b8fd5c580283 + self.var_c7b6c9bfdbf8d9fc.var_37564fdc125b1dac);
    self.var_c7b6c9bfdbf8d9fc rotateTo((yaw, pitch, roll) + function_2bba09510ee8823d(), duration, duration * 0.2, duration * 0.4);
    wait duration + randomfloat(self.var_c7b6c9bfdbf8d9fc.var_3d5b2211e88edf48);
  }

  if(!level utility::flag(flag_endon)) {
    duration = min(0.5, self.var_c7b6c9bfdbf8d9fc.base_duration * 2);
    self.var_c7b6c9bfdbf8d9fc rotateTo(function_2bba09510ee8823d(), duration, duration * 0.2, duration * 0.4);
    level utility::flag_wait_or_timeout(flag_endon, duration);
  }

  if(!level utility::flag(flag_endon)) {
    duration = min(0.5, self.var_c7b6c9bfdbf8d9fc.base_duration * 4);
  } else {
    duration = min(0.5, self.var_c7b6c9bfdbf8d9fc.base_duration);
  }

  self.var_c7b6c9bfdbf8d9fc rotateTo((0, 0, 0), duration, duration * 0.2, duration * 0.4);
  wait duration;
  wait 0.2;

  if(isDefined(self.var_c7b6c9bfdbf8d9fc)) {
    self playersetgroundreferenceent(undefined);
    self.var_550963bbb003c756 = (0, 0, 0);
    wait 0.2;

    if(self.var_c7b6c9bfdbf8d9fc) {
      self.var_c7b6c9bfdbf8d9fc delete();
    }

    wait 0.2;
    self.var_c7b6c9bfdbf8d9fc = undefined;
  }
}

function private function_17f470514070e98d() {
  level notify(#"richtofen_sway_complete");
  utility::ent_flag_clear("player_camera_sway");
  thread function_9e2ca01b2342148();
}

function private function_9e2ca01b2342148() {
  self endon(#"death_or_disconnect");

  if(!self.var_c7b6c9bfdbf8d9fc.base_duration) {
    return;
  }

  duration = min(0.5, self.var_c7b6c9bfdbf8d9fc.base_duration * 2);
  self.var_c7b6c9bfdbf8d9fc rotateTo((0, 0, 0), duration, duration * 0.2, duration * 0.4);
  wait duration;

  if(isDefined(self.var_c7b6c9bfdbf8d9fc)) {
    self playersetgroundreferenceent(undefined);
    self.var_550963bbb003c756 = (0, 0, 0);
    wait 0.2;

    if(self.var_c7b6c9bfdbf8d9fc) {
      self.var_c7b6c9bfdbf8d9fc delete();
    }

    waitframe();
    self.var_c7b6c9bfdbf8d9fc = undefined;
  }
}

function private function_c81e7738b703d3be(var_5388156e0227b377, n_time = 1, var_899b9bbe505cba96) {
  level endon(#"game_ended");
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

function private function_60c1cfc5c448f9aa(player, var_c53d84bd9d0dbba8 = 2, var_2ca1cd018ecc2b85 = 2, var_1100d18fc32cb22b = 0, var_2d0393e8f3f18551 = 0) {
  level endon(#"game_ended", #"mq_encounter_starting");
  player endon(#"hash_815c5d54c6c22997");
  player function_17f470514070e98d();
  player function_fee9fac4d9234bb9(1);
  pbgpostfxbundleend(player, %"cer_zm_ruby_echoes_cave");

  if(!var_1100d18fc32cb22b) {
    pbgpostfxbundlestart(player, %"cer_zm_ruby_echoes_cave_intense");
  }

  if(!var_2d0393e8f3f18551) {
    player setscriptablepartstate(#"locust_echo_sfx", #"focus_fov_ambience");
  }

  var_c78b70e3d9102fdc = player val::get("move_speed_scale") ?? 1;
  var_c2f5b6f80189d02e = (var_c78b70e3d9102fdc ?? 1) / 100;
  var_3298596b509255cf = (var_c78b70e3d9102fdc ?? 1) / 3;
  player val::set(#"hash_23ed4140309e18d4", "move_speed_scale", var_c2f5b6f80189d02e);
  player capturnrate(0.01, 0.01);

  if(!isDefined(player.defaultbasefov)) {
    player.defaultbasefov = getdvarfloat(@ "cg_targetbasefov", 65);
  }

  defaultbasefov = player.defaultbasefov;
  var_bb2b834c881c250a = defaultbasefov / var_c53d84bd9d0dbba8;
  var_740a7e431ccd7e86 = var_bb2b834c881c250a * 1.5;
  var_d50fd14c99f18d0e = var_2ca1cd018ecc2b85 / 2;
  var_b1950d59b8f72bb6 = var_2ca1cd018ecc2b85 / 3;
  var_91c7d44332ddcf42 = var_2ca1cd018ecc2b85 - var_d50fd14c99f18d0e - var_b1950d59b8f72bb6;
  player playRumbleOnEntity("damage_light");
  player modifybasefov(int(var_740a7e431ccd7e86), var_91c7d44332ddcf42);
  wait var_91c7d44332ddcf42;
  player playRumbleOnEntity("damage_heavy");
  player modifybasefov(int(var_bb2b834c881c250a), var_d50fd14c99f18d0e);
  wait var_d50fd14c99f18d0e;
  player capturnrate(66, 66);
  player val::set(#"hash_23ed4140309e18d4", "move_speed_scale", var_3298596b509255cf);
  player playRumbleOnEntity("damage_heavy");
  player modifybasefov(int(defaultbasefov * 1.2), var_b1950d59b8f72bb6);
  wait var_b1950d59b8f72bb6;
  player capturnrate(222, 222);
  player val::set(#"hash_23ed4140309e18d4", "move_speed_scale", var_c78b70e3d9102fdc);
}

function private function_6facddde2f4fd0f(player, var_126a3362bfb7cae4 = 1, var_138f4e13d29cb06 = 1, var_1100d18fc32cb22b = 0, var_2d0393e8f3f18551 = 0) {
  player notify(#"hash_815c5d54c6c22997");
  player playRumbleOnEntity("damage_heavy");
  player function_fee9fac4d9234bb9(0);

  if(!isDefined(player.defaultbasefov)) {
    player.defaultbasefov = getdvarfloat(@ "cg_targetbasefov", 65);
  }

  player modifybasefov(player.defaultbasefov, var_126a3362bfb7cae4);
  player capturnrate(999, 999);

  if(!var_2d0393e8f3f18551) {
    player setscriptablepartstate(#"locust_echo_sfx", #"main_ambience_loop");
  }

  pbgpostfxbundleend(player, %"cer_zm_ruby_echoes_cave_intense");

  if(!var_1100d18fc32cb22b) {
    pbgpostfxbundlestart(player, %"cer_zm_ruby_echoes_cave");
  }

  if(var_138f4e13d29cb06) {
    player function_11b08751350445fe();
  }
}

function private function_fee9fac4d9234bb9(var_c8adbe9ba6cac90f = 1) {
  if(var_c8adbe9ba6cac90f) {
    val::set(#"hash_187535f66026c256", "weapon", 0);
    val::set(#"hash_187535f66026c256", "reload", 0);
    return;
  }

  val::reset(#"hash_187535f66026c256", "weapon");
  val::reset(#"hash_187535f66026c256", "reload");
}

function private on_player_disconnect(params) {
  if(!namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_4860e75af5ae1a25") || self != namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_4860e75af5ae1a25")) {
    return;
  }

  function_f8c0e2b699fab9be();
  function_37b27adb8fb3067d();
  utility::delaythread(1, &function_554f1f7cb558813d);
}

function private function_da56c29c7485e84() {
  level endon(#"game_ended");
  level.var_b78234c79bc24b97 endon(#"hash_68aa4bbbf8f12349");
  self endon(#"disconnect");

  while(true) {
    msg = utility::waittill_any_timeout(level.var_b78234c79bc24b97.var_9483bcaade88c506, "rr_3_interact", "forced_removal");

    if(msg == "timeout" || msg == "forced_removal") {
      break;
    }
  }

  forced = msg == "forced_removal";

  if(!forced) {
    function_64995a5b9954e65c();
    wait 1;
  }

  level thread function_439b4f25311bdaee(self, forced);
}

function private function_64995a5b9954e65c() {
  val::set(#"hash_3f9f69f557f5bfb9", "show_hud", 0);
  playfxontagforclients(utility::getfx("blood_moon_jumpscare"), self, "j_head", self);
  self playsoundtoplayer("evt_ee_jump_scare_cursed_scream", self);
  wait 1.8;
  val::reset(#"hash_3f9f69f557f5bfb9", "show_hud");
}

function private function_439b4f25311bdaee(player, forced = 0) {
  level.var_b78234c79bc24b97 notify(#"hash_4d3a1aa99b571e5");

  if(player) {
    function_6facddde2f4fd0f(player, undefined, 0, 1, 1);
  }

  level musicbank_utility::function_4f253fd35ec68cbc(player);
  function_899dac17bef9614a(player);
  level.var_b78234c79bc24b97.var_4b04b0dc1914a0d7 = 1;
  player function_17f470514070e98d();
  level.var_b78234c79bc24b97 notify(#"hash_4dbc6c6709ac4a5e");
  function_f8c0e2b699fab9be();
  pbgpostfxbundleend(player, %"cer_zm_ruby_echoes_cave");
  pbgpostfxbundleend(player, %"cer_zm_ruby_echoes_cave_intense");
  var_e72cf1b6faed92d6 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_c5a04643085f8e3a");
  player playsoundevent(%"sndevent_teleportation_begin_3d", player);
  pbgpostfxbundlestart(player, %"cer_zm_topaz_sam_teleport");
  player playsoundevent(%"hash_57425efd488b3f31", player);

  if(!forced) {
    wait 2;
  }

  if(player) {
    player hud_util::fade_out(0.5, "white");

    if(player.var_6ea861b92d5cabb) {
      stopfxontagforclients(utility::getfx("richtofen_camera"), player, "j_head", player);
    }

    pbgpostfxbundleend(player, %"cer_zm_topaz_sam_teleport");
    player namespace_e34b8c1692e43f7d::function_49271b9f192f91af();
    player val::reset_all(#"hash_89a71cc4ef3c8f78");
    player val::reset_all(#"hash_61ab6a8c8a2761b4");
    player val::reset_all(#"hash_3f9f69f557f5bfb9");
    player val::reset_all(#"hash_b73288e732d73f08");
    player val::reset_all(#"hash_5fea0d5d44cab572");
    player val::reset_all(#"hash_e5a70e25939f301e");
    player val::reset_all(#"hash_d952e388d2ee6de");
    player val::reset_all(#"hash_fcbb1a71755c44fd");
    function_7a800b9feba79de(player);
    player val::reset_all(#"hash_23ed4140309e18d4");
    player setscriptablepartstate(#"locust_echo_sfx", #"off");
  }

  if(!forced) {
    wait 1;
  }

  function_37b27adb8fb3067d();

  if(player) {
    player namespace_e34b8c1692e43f7d::function_6b4a863987e3a49(var_e72cf1b6faed92d6.origin + (0, 0, var_e72cf1b6faed92d6.script_int), vectortoangles(var_e72cf1b6faed92d6.origin - player.origin));
    player namespace_e34b8c1692e43f7d::function_5e6fbf9ef5db2557(var_e72cf1b6faed92d6.origin, var_e72cf1b6faed92d6.script_int, var_e72cf1b6faed92d6.angles, 0);
    player setdemeanorviewmodel("normal");
    player val::reset_all(#"hash_90e7a906e736a9ba");
    player.var_d8b6478c60035b21 = undefined;
    player playsoundevent(%"sndevent_teleportation_end_3d");
    function_318495bde7515829(player);
    pbgpostfxbundleend(player, %"cer_zm_ruby_echoes_cave");
    pbgpostfxbundleend(player, %"cer_zm_ruby_echoes_cave_intense");
    pbgpostfxbundleend(player, %"cer_zm_topaz_sam_teleport");
    player function_17f470514070e98d();
  }

  destination = utility::function_f1933af772476229(level.var_8fe3af26d8a02f6e.var_b705fc2219a6bf9b);
  destination.in_use = 0;
  destination.player = undefined;
  utility::delaythread(1, &function_554f1f7cb558813d);
}

function private function_69d18e825270af2f(params) {
  if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_4860e75af5ae1a25") && arraycontains(params.var_957e9d25e3f9e03, namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_4860e75af5ae1a25"))) {
    level thread function_439b4f25311bdaee(namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_4860e75af5ae1a25"));
  }
}

function private function_37e122b643059d9() {
  if(!isPlayer(self)) {
    return;
  }

  params = spawnStruct();
  params.timestamp = gettime();
  params.questname = #"hash_f4e9aa4b1cdb96a9";
  params.var_be82617e5e8087bd = [self];
  params.event = #"zm_sq_quest_complete";
  level callback::callback(#"hash_6c71d319dc089c27", params);
  level callback::callback("zm_sq_quest_complete", params);
}

function private init_dialog() {
  level.var_b78234c79bc24b97.dialog = {
    #var_3ae6ac0eebe64ba7: [{
      #var_3baf6a6e48ca2bb9: 0, #var_560c21e0db66a7f0: -1, #var_c30477c3bb21dc9e: 0, #var_cdc21a4905c4928d: "dx_zm_lors_lpsd_prpl_rsoutseqln1"}, {
      #var_3baf6a6e48ca2bb9: 0, #var_560c21e0db66a7f0: -1, #var_c30477c3bb21dc9e: 0, #var_cdc21a4905c4928d: "dx_zm_lors_lpsd_prpl_rsoutseqln2"}, {
      #var_3baf6a6e48ca2bb9: 0, #var_560c21e0db66a7f0: -1, #var_c30477c3bb21dc9e: 0, #var_cdc21a4905c4928d: "dx_zm_lors_lpsd_prpl_rsoutseqln3"}, {
      #var_3baf6a6e48ca2bb9: 0, #var_560c21e0db66a7f0: -1, #var_c30477c3bb21dc9e: 0, #var_cdc21a4905c4928d: "dx_zm_lors_lpsd_sslo_rsoutseqln4"}, {
      #var_3baf6a6e48ca2bb9: 0, #var_560c21e0db66a7f0: -1, #var_c30477c3bb21dc9e: 0, #var_cdc21a4905c4928d: "dx_zm_lors_lpsd_sslo_rsoutseqln5"}], #var_346244389bce69be: {
      #var_3baf6a6e48ca2bb9: 0, #var_560c21e0db66a7f0: -1, #var_c30477c3bb21dc9e: 0, #var_cdc21a4905c4928d: "dx_zm_lors_lpsd_prpl_rsflfrsky"}, #death_scene: {
      #var_3baf6a6e48ca2bb9: 0, #var_560c21e0db66a7f0: -1, #var_c30477c3bb21dc9e: 0, #var_cdc21a4905c4928d: "dx_zm_lors_lpsd_prpl_rsdtfkout"}, #var_3dc551918bc60a49: [{
      #var_3baf6a6e48ca2bb9: 1, #var_560c21e0db66a7f0: -1, #var_c30477c3bb21dc9e: 1, #var_cdc21a4905c4928d: "evt_ee_radio_record_button_on"}, {
      #var_3baf6a6e48ca2bb9: 0, #var_560c21e0db66a7f0: -1, #var_c30477c3bb21dc9e: 0, #var_cdc21a4905c4928d: "dx_zm_lar7_dcc4_prpl_rsslogdccivln01"}, {
      #var_3baf6a6e48ca2bb9: 0, #var_560c21e0db66a7f0: -1, #var_c30477c3bb21dc9e: 0, #var_cdc21a4905c4928d: "dx_zm_lar7_dcc4_prpl_rsslogdccivln02"}, {
      #var_3baf6a6e48ca2bb9: 0, #var_560c21e0db66a7f0: -1, #var_c30477c3bb21dc9e: 0, #var_cdc21a4905c4928d: "dx_zm_lar7_dcc4_prpl_rsslogdccivln03"}, {
      #var_3baf6a6e48ca2bb9: 0, #var_560c21e0db66a7f0: -1, #var_c30477c3bb21dc9e: 0, #var_cdc21a4905c4928d: "dx_zm_lar7_dcc4_prpl_rsslogdccivln04"}, {
      #var_3baf6a6e48ca2bb9: 0, #var_560c21e0db66a7f0: -1, #var_c30477c3bb21dc9e: 0, #var_cdc21a4905c4928d: "dx_zm_lar7_dcc4_prpl_rsslogdccivln05"}, {
      #var_3baf6a6e48ca2bb9: 0, #var_560c21e0db66a7f0: -1, #var_c30477c3bb21dc9e: 0, #var_cdc21a4905c4928d: "dx_zm_lar7_dcc4_prpl_rsslogdccivln06"}, {
      #var_3baf6a6e48ca2bb9: 0, #var_560c21e0db66a7f0: -1, #var_c30477c3bb21dc9e: 0, #var_cdc21a4905c4928d: "dx_zm_lar7_dcc4_prpl_rsslogdccivln07"}, {
      #var_3baf6a6e48ca2bb9: 0, #var_560c21e0db66a7f0: -1, #var_c30477c3bb21dc9e: 0, #var_cdc21a4905c4928d: "dx_zm_lar7_dcc4_prpl_rsslogdccivln08"}, {
      #var_3baf6a6e48ca2bb9: 0, #var_560c21e0db66a7f0: -1, #var_c30477c3bb21dc9e: 0, #var_cdc21a4905c4928d: "dx_zm_lar7_dcc4_prpl_rsslogdccivln09"}, {
      #var_3baf6a6e48ca2bb9: 0, #var_560c21e0db66a7f0: -1, #var_c30477c3bb21dc9e: 0, #var_cdc21a4905c4928d: "dx_zm_lar7_dcc4_prpl_rsslogdccivln10"}, {
      #var_3baf6a6e48ca2bb9: 0, #var_560c21e0db66a7f0: -1, #var_c30477c3bb21dc9e: 0, #var_cdc21a4905c4928d: "dx_zm_lar7_dcc4_prpl_rsslogdccivln11"}, {
      #var_3baf6a6e48ca2bb9: 1, #var_560c21e0db66a7f0: -1, #var_c30477c3bb21dc9e: 0, #var_cdc21a4905c4928d: "evt_ee_radio_record_button_off"}], #var_72958e90f6ce179f: [{
      #var_3baf6a6e48ca2bb9: 1, #var_560c21e0db66a7f0: -1, #var_c30477c3bb21dc9e: 1, #var_cdc21a4905c4928d: "evt_ee_radio_record_button_on"}, {
      #var_3baf6a6e48ca2bb9: 0, #var_560c21e0db66a7f0: -1, #var_c30477c3bb21dc9e: 0, #var_cdc21a4905c4928d: "dx_zm_lar9_mc3x_prpl_rsalogcm3xvln01"}, {
      #var_3baf6a6e48ca2bb9: 0, #var_560c21e0db66a7f0: -1, #var_c30477c3bb21dc9e: 0, #var_cdc21a4905c4928d: "dx_zm_lar9_mc3x_prpl_rsalogcm3xvln02"}, {
      #var_3baf6a6e48ca2bb9: 0, #var_560c21e0db66a7f0: -1, #var_c30477c3bb21dc9e: 0, #var_cdc21a4905c4928d: "dx_zm_lar9_mc3x_prpl_rsalogcm3xvln03"}, {
      #var_3baf6a6e48ca2bb9: 0, #var_560c21e0db66a7f0: -1, #var_c30477c3bb21dc9e: 0, #var_cdc21a4905c4928d: "dx_zm_lar9_mc3x_prpl_rsalogcm3xvln04"}, {
      #var_3baf6a6e48ca2bb9: 0, #var_560c21e0db66a7f0: -1, #var_c30477c3bb21dc9e: 0, #var_cdc21a4905c4928d: "dx_zm_lar9_mc3x_prpl_rsalogcm3xvln05"}, {
      #var_3baf6a6e48ca2bb9: 0, #var_560c21e0db66a7f0: -1, #var_c30477c3bb21dc9e: 0, #var_cdc21a4905c4928d: "dx_zm_lar9_mc3x_prpl_rsalogcm3xvln06"}, {
      #var_3baf6a6e48ca2bb9: 0, #var_560c21e0db66a7f0: -1, #var_c30477c3bb21dc9e: 0, #var_cdc21a4905c4928d: "dx_zm_lar9_mc3x_prpl_rsalogcm3xvln07"}, {
      #var_3baf6a6e48ca2bb9: 0, #var_560c21e0db66a7f0: -1, #var_c30477c3bb21dc9e: 0, #var_cdc21a4905c4928d: "dx_zm_lar9_mc3x_prpl_rsalogcm3xvln08"}, {
      #var_3baf6a6e48ca2bb9: 0, #var_560c21e0db66a7f0: -1, #var_c30477c3bb21dc9e: 0, #var_cdc21a4905c4928d: "dx_zm_lar9_mc3x_prpl_rsalogcm3xvln09"}, {
      #var_3baf6a6e48ca2bb9: 0, #var_560c21e0db66a7f0: -1, #var_c30477c3bb21dc9e: 0, #var_cdc21a4905c4928d: "dx_zm_lar9_mc3x_prpl_rsalogcm3xvln10"}, {
      #var_3baf6a6e48ca2bb9: 0, #var_560c21e0db66a7f0: -1, #var_c30477c3bb21dc9e: 0, #var_cdc21a4905c4928d: "dx_zm_lar9_mc3x_prpl_rsalogcm3xvln11"}, {
      #var_3baf6a6e48ca2bb9: 1, #var_560c21e0db66a7f0: -1, #var_c30477c3bb21dc9e: 0, #var_cdc21a4905c4928d: "evt_ee_radio_record_button_off"}], #var_e6256a914b54ce91: [{
      #var_3baf6a6e48ca2bb9: 1, #var_560c21e0db66a7f0: -1, #var_c30477c3bb21dc9e: 1, #var_cdc21a4905c4928d: "evt_ee_radio_record_button_on"}, {
      #var_3baf6a6e48ca2bb9: 0, #var_560c21e0db66a7f0: -1, #var_c30477c3bb21dc9e: 0, #var_cdc21a4905c4928d: "dx_zm_lar1_acxv_prpl_rsalogcxvln01"}, {
      #var_3baf6a6e48ca2bb9: 0, #var_560c21e0db66a7f0: -1, #var_c30477c3bb21dc9e: 0, #var_cdc21a4905c4928d: "dx_zm_lar1_acxv_prpl_rsalogcxvln02"}, {
      #var_3baf6a6e48ca2bb9: 0, #var_560c21e0db66a7f0: -1, #var_c30477c3bb21dc9e: 0, #var_cdc21a4905c4928d: "dx_zm_lar1_acxv_prpl_rsalogcxvln03"}, {
      #var_3baf6a6e48ca2bb9: 0, #var_560c21e0db66a7f0: -1, #var_c30477c3bb21dc9e: 0, #var_cdc21a4905c4928d: "dx_zm_lar1_acxv_prpl_rsalogcxvln04"}, {
      #var_3baf6a6e48ca2bb9: 0, #var_560c21e0db66a7f0: -1, #var_c30477c3bb21dc9e: 0, #var_cdc21a4905c4928d: "dx_zm_lar1_acxv_prpl_rsalogcxvln05"}, {
      #var_3baf6a6e48ca2bb9: 0, #var_560c21e0db66a7f0: -1, #var_c30477c3bb21dc9e: 0, #var_cdc21a4905c4928d: "dx_zm_lar1_acxv_prpl_rsalogcxvln06"}, {
      #var_3baf6a6e48ca2bb9: 0, #var_560c21e0db66a7f0: -1, #var_c30477c3bb21dc9e: 0, #var_cdc21a4905c4928d: "dx_zm_lar1_acxv_prpl_rsalogcxvln07"}, {
      #var_3baf6a6e48ca2bb9: 0, #var_560c21e0db66a7f0: -1, #var_c30477c3bb21dc9e: 0, #var_cdc21a4905c4928d: "dx_zm_lar1_acxv_prpl_rsalogcxvln08"}, {
      #var_3baf6a6e48ca2bb9: 0, #var_560c21e0db66a7f0: -1, #var_c30477c3bb21dc9e: 0, #var_cdc21a4905c4928d: "dx_zm_lar1_acxv_prpl_rsalogcxvln09"}, {
      #var_3baf6a6e48ca2bb9: 1, #var_560c21e0db66a7f0: -1, #var_c30477c3bb21dc9e: 0, #var_cdc21a4905c4928d: "evt_ee_radio_record_button_off"}], #var_26e3e31d3e1d40e0: [{
      #var_3baf6a6e48ca2bb9: 0, #var_560c21e0db66a7f0: -1, #var_c30477c3bb21dc9e: 0, #var_cdc21a4905c4928d: "dx_zm_lors_lpsd_vlst_rsofccmpln1"}, {
      #var_3baf6a6e48ca2bb9: 0, #var_560c21e0db66a7f0: -1, #var_c30477c3bb21dc9e: 0, #var_cdc21a4905c4928d: "dx_zm_lors_lpsd_vlst_rsofccmpln2"}, {
      #var_3baf6a6e48ca2bb9: 0, #var_560c21e0db66a7f0: -1, #var_c30477c3bb21dc9e: 0, #var_cdc21a4905c4928d: "dx_zm_lors_lpsd_prpl_rsofccmpln3"}, {
      #var_3baf6a6e48ca2bb9: 0, #var_560c21e0db66a7f0: -1, #var_c30477c3bb21dc9e: 0, #var_cdc21a4905c4928d: "dx_zm_lors_lpsd_sslo_rsofccmpln4"}], #var_a55d54b8675c37b8: [{
      #var_3baf6a6e48ca2bb9: 0, #var_560c21e0db66a7f0: -1, #var_c30477c3bb21dc9e: 0, #var_cdc21a4905c4928d: "dx_zm_lors_lpsd_sslo_rskntlkln08"}, {
      #var_3baf6a6e48ca2bb9: 0, #var_560c21e0db66a7f0: -1, #var_c30477c3bb21dc9e: 0, #var_cdc21a4905c4928d: "dx_zm_lors_lpsd_sslo_rskntlkln09"}], #var_585b4cc83ed3f398: [{
      #var_3baf6a6e48ca2bb9: 0, #var_560c21e0db66a7f0: 0, #var_c30477c3bb21dc9e: 1, #var_cdc21a4905c4928d: "evt_ee_knight_sacrifice"}, {
      #var_3baf6a6e48ca2bb9: 0, #var_560c21e0db66a7f0: -1, #var_c30477c3bb21dc9e: 0, #var_cdc21a4905c4928d: "dx_zm_lors_lpsd_prpl_rskntlkln01"}, {
      #var_3baf6a6e48ca2bb9: 5, #var_560c21e0db66a7f0: -1, #var_c30477c3bb21dc9e: 0, #var_cdc21a4905c4928d: "dx_zm_lors_lpsd_vlst_rskntlkln02"}, {
      #var_3baf6a6e48ca2bb9: 0, #var_560c21e0db66a7f0: -1, #var_c30477c3bb21dc9e: 0, #var_cdc21a4905c4928d: "dx_zm_lors_lpsd_prpl_rskntlkln03"}, {
      #var_3baf6a6e48ca2bb9: 0, #var_560c21e0db66a7f0: 2, #var_c30477c3bb21dc9e: 0, #var_cdc21a4905c4928d: "evt_ee_knight_demon"}, {
      #var_3baf6a6e48ca2bb9: 0, #var_560c21e0db66a7f0: -1, #var_c30477c3bb21dc9e: 0, #var_cdc21a4905c4928d: "dx_zm_lors_lpsd_prpl_rskntlkln04"}, {
      #var_3baf6a6e48ca2bb9: 0, #var_560c21e0db66a7f0: -1, #var_c30477c3bb21dc9e: 0, #var_cdc21a4905c4928d: "dx_zm_lors_lpsd_prpl_rskntlkln05"}, {
      #var_3baf6a6e48ca2bb9: 0, #var_560c21e0db66a7f0: -1, #var_c30477c3bb21dc9e: 0, #var_cdc21a4905c4928d: "dx_zm_lors_lpsd_prpl_rskntlkln06"}, {
      #var_3baf6a6e48ca2bb9: 0, #var_560c21e0db66a7f0: -1, #var_c30477c3bb21dc9e: 0, #var_cdc21a4905c4928d: "dx_zm_lors_lpsd_vlst_rskntlkln07"}], #var_4d1a77577e7fbfd7: [{
      #var_3baf6a6e48ca2bb9: 0, #var_560c21e0db66a7f0: -1, #var_c30477c3bb21dc9e: 0, #var_cdc21a4905c4928d: "dx_zm_lors_lpsd_sslo_rssdtblrdo1intln5"}, {
      #var_3baf6a6e48ca2bb9: 0, #var_560c21e0db66a7f0: -1, #var_c30477c3bb21dc9e: 0, #var_cdc21a4905c4928d: "dx_zm_lors_lpsd_prpl_rssdtblrdo1intln6"}], #var_d19dad2c7617ec0b: [{
      #var_3baf6a6e48ca2bb9: 0, #var_560c21e0db66a7f0: 11, #var_c30477c3bb21dc9e: 1, #var_cdc21a4905c4928d: "evt_ee_radio_first_interact_sfx"}, {
      #var_3baf6a6e48ca2bb9: 0, #var_560c21e0db66a7f0: -1, #var_c30477c3bb21dc9e: 0, #var_cdc21a4905c4928d: "dx_zm_lors_lpsd_nyrp_rssdtblrdo1intln1"}, {
      #var_3baf6a6e48ca2bb9: 0, #var_560c21e0db66a7f0: -1, #var_c30477c3bb21dc9e: 0, #var_cdc21a4905c4928d: "dx_zm_lors_lpsd_nyrp_rssdtblrdo1intln2"}, {
      #var_3baf6a6e48ca2bb9: 5, #var_560c21e0db66a7f0: -1, #var_c30477c3bb21dc9e: 0, #var_cdc21a4905c4928d: "dx_zm_lors_lpsd_nyrp_rssdtblrdo1intln3"}, {
      #var_3baf6a6e48ca2bb9: 6, #var_560c21e0db66a7f0: -1, #var_c30477c3bb21dc9e: 0, #var_cdc21a4905c4928d: "dx_zm_lors_lpsd_nyrp_rssdtblrdo1intln4"}], #var_b5653ee9af45d19a: [{
      #var_3baf6a6e48ca2bb9: 0, #var_560c21e0db66a7f0: -1, #var_c30477c3bb21dc9e: 0, #var_cdc21a4905c4928d: "dx_zm_lors_lpsd_vlst_rscnttblcmpln1"}, {
      #var_3baf6a6e48ca2bb9: 0, #var_560c21e0db66a7f0: -1, #var_c30477c3bb21dc9e: 0, #var_cdc21a4905c4928d: "dx_zm_lors_lpsd_prpl_rscnttblcmpln2"}, {
      #var_3baf6a6e48ca2bb9: 0, #var_560c21e0db66a7f0: -1, #var_c30477c3bb21dc9e: 0, #var_cdc21a4905c4928d: "dx_zm_lors_lpsd_vlst_rscnttblcmpln3"}, {
      #var_3baf6a6e48ca2bb9: 0, #var_560c21e0db66a7f0: -1, #var_c30477c3bb21dc9e: 0, #var_cdc21a4905c4928d: "dx_zm_lors_lpsd_prpl_rscnttblcmpln4"}, {
      #var_3baf6a6e48ca2bb9: 0, #var_560c21e0db66a7f0: -1, #var_c30477c3bb21dc9e: 0, #var_cdc21a4905c4928d: "dx_zm_lors_lpsd_vlst_rscnttblcmpln5"}, {
      #var_3baf6a6e48ca2bb9: 0, #var_560c21e0db66a7f0: -1, #var_c30477c3bb21dc9e: 0, #var_cdc21a4905c4928d: "dx_zm_lors_lpsd_sslo_rscnttblcmpln6"}, {
      #var_3baf6a6e48ca2bb9: 0, #var_560c21e0db66a7f0: -1, #var_c30477c3bb21dc9e: 0, #var_cdc21a4905c4928d: "dx_zm_lors_lpsd_prpl_rscnttblcmpln7"}], #var_22bad38635ffeff8: [{
      #var_3baf6a6e48ca2bb9: 0, #var_560c21e0db66a7f0: -1, #var_c30477c3bb21dc9e: 0, #var_cdc21a4905c4928d: "dx_zm_lors_lpsd_prpl_rssacofrintln1"}, {
      #var_3baf6a6e48ca2bb9: 0, #var_560c21e0db66a7f0: -1, #var_c30477c3bb21dc9e: 0, #var_cdc21a4905c4928d: "dx_zm_lors_lpsd_sslo_rssacofrintln2"}], #var_aadf07e31a3f72a0: [{
      #var_3baf6a6e48ca2bb9: 0, #var_560c21e0db66a7f0: -1, #var_c30477c3bb21dc9e: 0, #var_cdc21a4905c4928d: "dx_zm_lors_lpsd_prpl_rselcxvintln1"}, {
      #var_3baf6a6e48ca2bb9: 0, #var_560c21e0db66a7f0: -1, #var_c30477c3bb21dc9e: 0, #var_cdc21a4905c4928d: "dx_zm_lors_lpsd_prpl_rselcxvintln2"}, {
      #var_3baf6a6e48ca2bb9: 1, #var_560c21e0db66a7f0: -1, #var_c30477c3bb21dc9e: 0, #var_cdc21a4905c4928d: "dx_zm_lors_lpsd_vlst_rselcxvintln3"}, {
      #var_3baf6a6e48ca2bb9: 0, #var_560c21e0db66a7f0: -1, #var_c30477c3bb21dc9e: 0, #var_cdc21a4905c4928d: "dx_zm_lors_lpsd_prpl_rselcxvintln4"}], #var_8a90e47b8391377: [{
      #var_3baf6a6e48ca2bb9: 0, #var_560c21e0db66a7f0: -1, #var_c30477c3bb21dc9e: 0, #var_cdc21a4905c4928d: "dx_zm_lors_lpsd_prpl_rshwflintln1"}, {
      #var_3baf6a6e48ca2bb9: 0, #var_560c21e0db66a7f0: -1, #var_c30477c3bb21dc9e: 0, #var_cdc21a4905c4928d: "dx_zm_lors_lpsd_prpl_rshwflintln2"}, {
      #var_3baf6a6e48ca2bb9: 0, #var_560c21e0db66a7f0: -1, #var_c30477c3bb21dc9e: 0, #var_cdc21a4905c4928d: "dx_zm_lors_lpsd_sslo_rshwflintln3"}, {
      #var_3baf6a6e48ca2bb9: 0, #var_560c21e0db66a7f0: -1, #var_c30477c3bb21dc9e: 0, #var_cdc21a4905c4928d: "dx_zm_lors_lpsd_prpl_rshwflintln4"}], #var_8a90d47b8391144: [{
      #var_3baf6a6e48ca2bb9: 0, #var_560c21e0db66a7f0: -1, #var_c30477c3bb21dc9e: 0, #var_cdc21a4905c4928d: "dx_zm_lors_lpsd_prpl_rshwrpintln1"}, {
      #var_3baf6a6e48ca2bb9: 0, #var_560c21e0db66a7f0: -1, #var_c30477c3bb21dc9e: 0, #var_cdc21a4905c4928d: "dx_zm_lors_lpsd_prpl_rshwrpintln2"}, {
      #var_3baf6a6e48ca2bb9: 0, #var_560c21e0db66a7f0: -1, #var_c30477c3bb21dc9e: 0, #var_cdc21a4905c4928d: "dx_zm_lors_lpsd_sslo_rshwrpintln3"}], #var_8a91047b83917dd: [{
      #var_3baf6a6e48ca2bb9: 0, #var_560c21e0db66a7f0: -1, #var_c30477c3bb21dc9e: 0, #var_cdc21a4905c4928d: "dx_zm_lors_lpsd_sslo_rshwdsintln1"}, {
      #var_3baf6a6e48ca2bb9: 0, #var_560c21e0db66a7f0: -1, #var_c30477c3bb21dc9e: 0, #var_cdc21a4905c4928d: "dx_zm_lors_lpsd_prpl_rshwdsintln2"}, {
      #var_3baf6a6e48ca2bb9: 0, #var_560c21e0db66a7f0: -1, #var_c30477c3bb21dc9e: 0, #var_cdc21a4905c4928d: "dx_zm_lors_lpsd_prpl_rshwdsintln3"}, {
      #var_3baf6a6e48ca2bb9: 0, #var_560c21e0db66a7f0: -1, #var_c30477c3bb21dc9e: 0, #var_cdc21a4905c4928d: "dx_zm_lors_lpsd_prpl_rshwdsintln4"}], #var_97b71299dc4b3e7a: {
      #var_3baf6a6e48ca2bb9: 0, #var_560c21e0db66a7f0: -1, #var_c30477c3bb21dc9e: 0, #var_cdc21a4905c4928d: "dx_zm_lors_lpsd_prpl_rsflhwinth"}, #var_97b71399dc4b40ad: {
      #var_3baf6a6e48ca2bb9: 0, #var_560c21e0db66a7f0: -1, #var_c30477c3bb21dc9e: 0, #var_cdc21a4905c4928d: "dx_zm_lors_lpsd_prpl_rsofcinth"}, #var_97b71099dc4b3a14: {
      #var_3baf6a6e48ca2bb9: 0, #var_560c21e0db66a7f0: -1, #var_c30477c3bb21dc9e: 0, #var_cdc21a4905c4928d: "dx_zm_lors_lpsd_prpl_rshwinth"}, #var_5e6c1bbf08406e7c: [{
      #var_3baf6a6e48ca2bb9: 0, #var_560c21e0db66a7f0: -1, #var_c30477c3bb21dc9e: 0, #var_cdc21a4905c4928d: "dx_zm_lors_lpsd_prpl_rsintseqln1"}, {
      #var_3baf6a6e48ca2bb9: 0, #var_560c21e0db66a7f0: -1, #var_c30477c3bb21dc9e: 0, #var_cdc21a4905c4928d: "dx_zm_lors_lpsd_sslo_rsintseqln2"}], #var_67304a617ee4886a: {
      #var_3baf6a6e48ca2bb9: 0, #var_560c21e0db66a7f0: -1, #var_c30477c3bb21dc9e: 0, #var_cdc21a4905c4928d: "dx_zm_lors_lpsd_prpl_rsmdint"}, #var_ecdc61dba28a4817: {
      #var_3baf6a6e48ca2bb9: 0, #var_560c21e0db66a7f0: -1, #var_c30477c3bb21dc9e: 0, #var_cdc21a4905c4928d: "dx_zm_lors_lpsd_prpl_rsmdatr"}, #var_47203fc1e763c413: {
      #var_3baf6a6e48ca2bb9: 0, #var_560c21e0db66a7f0: -1, #var_c30477c3bb21dc9e: 0, #var_cdc21a4905c4928d: "dx_zm_lors_lpsd_prpl_rsmebrlnomc"}
  };
}

function function_bd49eada343b664e() {
  return utility::flag("rr_3_is_busy");
}

function private function_347b9b0d161d82a8() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  zm_utility::function_d47920bb0d5fa327("locust_eerichtofen_saveloadout");
  function_b6ceb2338f4003d8();
}

function private function_b6ceb2338f4003d8() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  zm_utility::function_92275a9d3969d91d();
  var_693580072a7dffb = [];
  var_693580072a7dffb["perks"] = [];

  foreach(perk in self.perks_active) {
    data = {
      #permanent: self.perma_perks && arraycontains(self.perma_perks, perk), #bought: self.var_9617244d7b4c2ae0 && self.var_9617244d7b4c2ae0[perk], #ref: perk
    };
    var_693580072a7dffb["perks"][var_693580072a7dffb["perks"].size] = data;
  }

  supers_mp::clearsuper(1);
  zombie_perks::function_89001bef9994a3cb(1);
  self.var_693580072a7dffb = var_693580072a7dffb;
  val::reset(#"hash_90e7a906e736a9ba", "weapon_pickup");
  itembundle = getscriptbundle(%"hash_324ce24cfa4cd65f");
  spawnoptions = common_item::function_65c7b093a7001815((0, 0, 0));
  item = common_item::function_61c2c0251e742ffd(itembundle, undefined, spawnoptions);
  common_item::function_2b5e2ff57d5f392(item, 0);
  val::set(#"hash_90e7a906e736a9ba", "weapon_pickup", 0);
}

function private function_2777cf29d5b30aeb(einflictor, eattacker, idamage, idflags, smeansofdeath, objweapon, vpoint, vdir, shitloc, psoffsettime) {
  if(!namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_4860e75af5ae1a25")) {
    return idamage;
  }

  var_2f7cb0efa7f8611 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_4860e75af5ae1a25");

  if(self != var_2f7cb0efa7f8611) {
    return idamage;
  }

  if(self.health - idamage <= 0) {
    thread function_288f22014ae731b6();
    return (self.health - 1);
  }
}

function private debug_init() {
  setdvarifuninitialized(@ "hash_37d0663b76b53d73", 1, 1, 3);
  setdvarifuninitialized(@ "hash_6102e2111be17728", 2, 2, 10);
  zm_quest::function_bc99f123a684344f(#"hash_ff7a8692bfd9781d");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x12a>", "<dev string:x137>", &function_b0590f157e5c1a8e);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x151>", "<dev string:x166>", &function_a231218328d37f87);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x17d>", "<dev string:x188>", &function_95c4ce134231cb6c);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1a0>", "<dev string:x1ac>", &function_ca608da303cbd5b0);
  devgui::function_581b7f2e243b8ae4("<dev string:x1c5>", "<dev string:x1db>");
  devgui::function_581b7f2e243b8ae4("<dev string:x1fd>", "<dev string:x217>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x23d>", "<dev string:x24f>", &function_3a2444a8d35de10e);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x269>", "<dev string:x274>", &function_9a08d8b5091c5c75);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x286>", "<dev string:x298>", &function_c200204ffac269da);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x2a8>", "<dev string:x2b9>", &function_5d05e96c89236ff4);
  devgui::function_cd4e263c1f3018ae("<dev string:x2d2>", "<dev string:x2e7>", &function_733437d819d9eaf8);
  devgui::function_cd4e263c1f3018ae("<dev string:x303>", "<dev string:x317>", &function_733437d819d9eaf8);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x333>", "<dev string:x340>", &function_b3c34b8f1f664141);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x35a>", "<dev string:x369>", &function_bfe12d6e827d4433);
  zm_quest::function_c1400a2f4670c23f();
}

function private function_9a08d8b5091c5c75() {
  function_7a800b9feba79de(level.player, 1);
}

function private function_3a2444a8d35de10e() {
  level thread function_3229d24d4da3d18b();
}

function private function_3229d24d4da3d18b() {
  door = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_37d87a31ba854b57");
  var_3d0c232c0c2eb2b4 = 1;
  level.player thread function_c81e7738b703d3be(vectortoangles(door.origin - level.player utility::function_cb612570614b3()), var_3d0c232c0c2eb2b4, 1);
  wait var_3d0c232c0c2eb2b4 / 2;
  function_60c1cfc5c448f9aa(level.player, getdvarint(@ "hash_37d0663b76b53d73"), getdvarint(@ "hash_6102e2111be17728"));
  function_6facddde2f4fd0f(level.player);
}

function private function_95c4ce134231cb6c() {
  doors = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_e0686e511fd5ae25");

  foreach(var_d72ed0e180b1eb87 in doors) {
    foreach(door in var_d72ed0e180b1eb87) {
      door function_af970380f0e1e43();
    }
  }
}

function private function_ca608da303cbd5b0() {
  doors = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_e0686e511fd5ae25");

  foreach(var_d72ed0e180b1eb87 in doors) {
    foreach(door in var_d72ed0e180b1eb87) {
      door function_85c5c849d2a74865();
    }
  }
}

function private function_b0590f157e5c1a8e() {
  if(level.var_b78234c79bc24b97.var_4f4d1954fb08ab) {
    level.var_b78234c79bc24b97.var_4f4d1954fb08ab = 0;
    level notify(#"hash_3d979d3e9609a3d");
    iprintlnbold("<dev string:x385>");
    return;
  }

  level.var_b78234c79bc24b97.var_4f4d1954fb08ab = 1;
  iprintlnbold("<dev string:x39c>");

  if(!utility::flag(#"hash_69f4598d347b7803")) {
    level.player thread function_cb6ed8534a92f413();
  }
}

function private function_a231218328d37f87() {
  level.player utility::callsharedfunc(#"loot_perks", #"hash_d60bebeaed508539", "<dev string:x3b2>", 0, 0);
}

function private function_c619bb37acac2dd1(params) {
  level notify(#"hash_244a8e3addd94c10");

  if(level.var_b78234c79bc24b97.var_3777ae8e7b54f919 && level.var_b78234c79bc24b97.var_3777ae8e7b54f919.size > 0) {
    foreach(zombie in level.var_b78234c79bc24b97.var_3777ae8e7b54f919) {
      zombie namespace_e495dd30b8e3f508::function_44f5bec4abb163f1(1);
    }
  }

  var_9576e1ac2eb09dab = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_e0686e511fd5ae25")[int(params[0]) - 1];

  foreach(door in var_9576e1ac2eb09dab) {
    door function_85c5c849d2a74865();

    foreach(struct in door.linked_structs) {
      if(struct.script_noteworthy == "<dev string:x3c2>" || struct.script_noteworthy == "<dev string:x3c9>") {
        var_7a65731f0e287ddc = door;
        scene_node = struct;
        continue;
      }

      var_30085f70fc117162 = struct;
    }
  }

  level thread function_15c478339d6d116e(var_7a65731f0e287ddc);
}

function private function_15c478339d6d116e(door) {
  level endon(#"hash_244a8e3addd94c10");

  foreach(struct in door.linked_structs) {
    if(struct.script_noteworthy == "<dev string:x3c2>" || struct.script_noteworthy == "<dev string:x3c9>") {
      scene_node = struct;
      continue;
    }

    var_30085f70fc117162 = struct;
  }

  wait 0.4;
  door function_af970380f0e1e43();

  if(!isDefined(level.var_b78234c79bc24b97.var_3777ae8e7b54f919)) {
    level.var_b78234c79bc24b97.var_3777ae8e7b54f919 = [];
  }

  params = {
    #var_88cfec949544ba31: "<dev string:x3dc>", #var_8c952aadf2e827bc: 1, #var_30085f70fc117162: var_30085f70fc117162, #var_17701b6cda5a0d3a: "<dev string:x3d0>"};
  zombie = namespace_e495dd30b8e3f508::function_16c90682b43cace7(params);

  if(!zombie) {
    iprintlnbold("<dev string:x3e3>");
    return;
  }

  level.var_b78234c79bc24b97.var_3777ae8e7b54f919[level.var_b78234c79bc24b97.var_3777ae8e7b54f919.size] = zombie;
  scene_node thread scene::play(zombie, scene_node.script_noteworthy);
}

function private function_c200204ffac269da() {
  var_9e56a10aa8897dd4 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"dust_falling");

  foreach(dust_falling in var_9e56a10aa8897dd4) {
    dust_falling setscriptablepartstate("<dev string:x3f9>", "<dev string:x3fd>");
  }
}

function private function_5d05e96c89236ff4() {
  if(level.var_b78234c79bc24b97.var_4b04b0dc1914a0d7) {
    iprintlnbold("<dev string:x400>");
    return;
  }

  level.player setOrigin((7257, 10299, 700));
  level.player setplayerangles((0, 0, 0));

  if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_4860e75af5ae1a25")) {
    namespace_e495dd30b8e3f508::function_222215ce3aef9da1(#"hash_4860e75af5ae1a25", level.player);
  } else {
    namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_4860e75af5ae1a25", level.player);
  }

  level.var_b78234c79bc24b97.var_408f34140989c3f = 0;
  level thread function_a1c12a5f67ef7e34(level.player);
}

function private function_733437d819d9eaf8(params) {
  if(params[0] == "<dev string:x418>") {
    level.player thread function_70bdb53f804b216c("<dev string:x41a>", "<dev string:x43d>");
    return;
  }

  level.player thread function_70bdb53f804b216c("<dev string:x466>", "<dev string:x48a>");
}

function private function_b3c34b8f1f664141(params) {
  level.player thread function_347b9b0d161d82a8();
  wait 5;
  function_7a800b9feba79de(level.player, 0);
  level.player setdemeanorviewmodel("<dev string:x4b2>");
}

function private function_bfe12d6e827d4433() {
  if(level.var_b78234c79bc24b97.var_4d238c8da3a336f4) {
    level.var_b78234c79bc24b97.var_4d238c8da3a336f4 = 0;
    stopfxontagforclients(utility::getfx("<dev string:x4b9>"), level.player, "<dev string:x4ca>", level.player);
    iprintlnbold("<dev string:x4d1>");
    return;
  }

  level.var_b78234c79bc24b97.var_4d238c8da3a336f4 = 1;
  playfxontagforclients(utility::getfx("<dev string:x4b9>"), level.player, "<dev string:x4ca>", level.player);
  iprintlnbold("<dev string:x4df>");
}

# /