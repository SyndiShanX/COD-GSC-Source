/*********************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\maps\zm_sat_ruby\zm_sat_ruby_boss_fight.gsc
*********************************************************************/

#using scripts\mp\overlord.gsc;
#using script_16ea1b94f0f381b3;
#using scripts\mp\zm\zm.gsc;
#using scripts\mp\common\perks\zombie\zombie_perks.gsc;
#using scripts\mp\zm\systems\zm_fasttravel_core.gsc;
#using scripts\mp\augments\zombie_augments.gsc;
#using scripts\mp\zm\systems\zm_armor.gsc;
#using scripts\mp\currency.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using scripts\mp\zm\maps\zm_sat_ruby\zm_sat_ruby.gsc;
#using script_437ee0f94301721b;
#using script_49e4a4c208f44b76;
#using script_4ca4034d0b68a7d4;
#using scripts\mp\zm\systems\zm_round_spawning.gsc;
#using scripts\mp\pack_a_punch.gsc;
#using script_4f9ce8d249a99f4a;
#using scripts\mp\ammomods\ammo_mod.gsc;
#using scripts\mp\zm\systems\zm_vo.gsc;
#using script_6995a3eb7d571a9f;
#using script_707daae07e6d6aa2;
#using scripts\common\ai\aitypes\shared\zombie\zombie_boss_healthbar.gsc;
#using scripts\mp\zm\maps\zm_sat_ruby\zm_sat_ruby_quest_mq.gsc;
#using scripts\mp\zm\systems\zm_round_logic.gsc;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using script_7c5632db7555b4f5;
#using script_9b5f893c39bde3a;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\anim\dialogue;
#using scripts\asm\asm;
#using scripts\common\ai\aitypes\zombie_neptune\zombie_neptune_metabones;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\powerups;
#using scripts\common\scene;
#using scripts\common\script;
#using scripts\common\shellshock_utility;
#using scripts\common\system;
#using scripts\common\throttle;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\mp\armor;
#using scripts\mp\laststand;
#using scripts\mp\loot\common_item_weapon;
#using scripts\mp\playerachievements;
#using scripts\mp\playerlogic;

#namespace namespace_8e068254785149ca;

function private autoexec __init__system__() {
  system::register(#"hash_57fdf1b66795d906", #"zm_quest", &pre_main, &post_main);
}

function private pre_main() {
  level.var_3f6e35b403af11e4 = {
    #var_be82617e5e8087bd: []
  };
  level._effect["pillar_beam"] = loadfxasset("vfx_sat_levels_zm_ruby_boss_intro_pillar_beam");
  callback::get_template("zombie_uranus") callback::add("on_ai_init", &function_48421ceb63765173);
  callback::get_template("zombie_neptune") callback::add("on_ai_init", &function_8b7b1bf2b1eab1d8);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_7d1b4b7b23fd890d", &function_ec6ec96f66b0dc71);
  thread function_e7e946f3039f4a38();
  function_9e51b12ceac8e74d();

  devgui_init();
}

function private post_main() {
  level utility::flag_wait("zm_sat_ruby_quest_boss_cs_completed");
  var_cf5b011bc5592c76 = utility::getStructArray("boss_mars_spawn", "targetname");

  if(var_cf5b011bc5592c76.size <= 0) {
    utility::addstruct({
      #angles: (0, 0, 0), #origin: (4080.21, -40883.6, -12798.5), #targetname: "boss_mars_spawn"});
    utility::addstruct({
      #angles: (0, 0, 0), #origin: (4147.21, -40884.4, -12798.5), #targetname: "boss_mars_spawn"});
    utility::addstruct({
      #angles: (0, 0, 0), #origin: (4215.96, -40886.1, -12798.5), #targetname: "boss_mars_spawn"});
    utility::addstruct({
      #angles: (0, 0, 0), #origin: (4016.96, -40883.6, -12798.5), #targetname: "boss_mars_spawn"});
  }

  var_141c1425428e9c20 = utility::getStructArray("ruby_boss_neptune_spawn_pos", "targetname");

  if(var_141c1425428e9c20.size > 0) {
    level.var_4cf3138664b652b6 = var_141c1425428e9c20[0];
  }

  if(!level.var_4cf3138664b652b6) {
    if(!isDefined(level.var_4cf3138664b652b6)) {
      level.var_4cf3138664b652b6 = {
        #var_c58c73b693c2719b: "zm_sat_ruby_quest_boss_cs", #name: "script_struct", #angles: (0, 90, 0), #origin: (4130, -41892, -12936), #targetname: "boss_mars_spawn"};
    }
  }

  level thread function_d76ee400182419c8();
  assert(isDefined(level.var_4cf3138664b652b6.origin) && isDefined(level.var_4cf3138664b652b6.angles));
}

function function_d76ee400182419c8() {
  level endon(#"game_ended");
  utility::flag_wait("scriptables_ready");
  level.var_22f5ba5e1e70b9b3 = getEnt("boss_entrance_clip", "targetname");
  level.var_22f5ba5e1e70b9b3.mdl = utility::spawn_model("tag_origin", level.var_22f5ba5e1e70b9b3.origin + (0, -20, -300), level.var_22f5ba5e1e70b9b3.angles + (0, 90, 0));
  level.var_22f5ba5e1e70b9b3.sbl = spawnscriptable("ruby_mars_entrance_barrier", level.var_22f5ba5e1e70b9b3.mdl.origin, level.var_22f5ba5e1e70b9b3.mdl.angles);
  function_16340aacd29be271(0);
}

function function_e7e946f3039f4a38() {
  level utility::flag_wait("zm_quest_initialized");

  if(getdvarint(@ "hash_ac90b7dcb1a6c3f8", 0)) {
    level thread start_boss_fight();
  }

  callback::add(#"player_connect", &on_player_connect);
  callback::add(#"hash_22fdd0c3eb081084", &function_faa65c55f256000b);
}

function function_9e51b12ceac8e74d() {
  level.var_a72401b213fd000e = utility::getStructArray("sat_cin_zm_vig_player_dth_neptune")[0];

  if(level.var_a72401b213fd000e) {
    scene::add_scene_func(level.var_a72401b213fd000e, &function_8854f7023073f1db, "callback_play");
  }
}

function function_8854f7023073f1db() {
  level endon(#"game_ended");
  boss = scene::get_entity("neptune");
  settings = level.zombie_neptune.var_d6894f01a36b4ff3.var_d3de1a9faac42deb;
  model = settings.var_8dd4e61c890f6cf6 ?? "c_sat_zmb_neptune_3";
  boss setModel(model);
  boss utility::function_32b24db3127bff40("eye", "on_3");
  boss utility::function_32b24db3127bff40("movement", "on_3");
  zombie_neptune_metabones::function_bc9300a17f3a6e6e(level.zombie_neptune, boss, 3);

  if(isai(boss)) {
    boss function_786bb6aa1b76c7ee("disable_think", 1);
  }

  var_ec5239099646d099 = getdvarint(@ "hash_e6194c46ef879958", 1);

  if(var_ec5239099646d099) {
    player = scene::get_entity("Player 1");

    if(player) {
      wait 5;

      if(player) {
        player playerhide();
      }

      wait 2.7;

      if(player) {
        player playershow();
      }
    }
  }
}

function function_48421ceb63765173(params) {
  callback::add(#"hash_7d96b0fd9c6eff63", &function_8fb5cb13b65a1fed);
  callback::add(#"on_ai_killed", &function_4c3c58b0ad321dd0);
  utility::registersharedfunc(#"zombie_uranus", #"hash_a06ba1d2c3f0c223", &function_f638dc0b6cb7687d);
  utility::registersharedfunc(#"zombie_uranus", #"hash_c57353fb61f49516", &function_e0abb2491e0b0ba);
  thread function_dba6d7a64cc47976();
  settings = utility::callsharedfunc(#"zombie_uranus", #"hash_6a335156d7ce17de");

  if(settings.meteormodel && !level.var_ad589ba7b363a7a5) {
    level.var_ad589ba7b363a7a5 = utility::spawn_model(settings.meteormodel, self.origin, self.angles);
  }

  if(level.var_ad589ba7b363a7a5) {
    level.var_ad589ba7b363a7a5 utility::function_32b24db3127bff40("debris", "on");
  }
}

function function_8b7b1bf2b1eab1d8(params) {
  callback::add(#"hash_b5e0b8a43edf3a0a", &function_1525877ffd149121);
  callback::add(#"on_ai_killed", &function_c0bc06730c05e207);
  callback::add(#"hash_2f8220e252370c19", &function_d2431ec8aa1e7fd2);
  callback::add(#"hash_a8c190693150f3fb", &function_f298e01af0de3d68);
  thread function_dba6d7a64cc47976();
  thread function_7f245b14d9828f0a();
}

function private function_dba6d7a64cc47976() {
  level endon(#"game_ended");
  self endon(#"death");
  threshold = getdvarfloat(@ "hash_427987469908259f", 0.1);

  if(threshold <= 0) {
    return;
  }

  if(!isDefined(self.var_5629c34060bf5021)) {
    self.var_5629c34060bf5021 = self.health;
  }

  threshold = max(0.1, threshold);

  while(true) {
    diff = self.var_5629c34060bf5021 - self.health;

    if(diff < 0 && abs(diff) / self.maxhealth > threshold) {
      script::function_2e2007575f92910d(self.agent_type + " Boss" + " unexpected health regen from " + self.var_5629c34060bf5021 + " to " + self.health);
      self.health = self.var_5629c34060bf5021;
    } else if(diff != 0) {
      self.var_5629c34060bf5021 = self.health;
    }

    waitframe();
  }
}

function start_boss_fight(var_6b06ffd46fa486eb) {
  self notify(#"hash_e85f85f57274be80");
  self endon(#"hash_e85f85f57274be80");
  level endon(#"game_ended");
  utility::flag_set("ruby_boss_fight_start");

  foreach(var_235266b511e8a2ee in level.var_cc5333971c918a27) {
    zone_manager::function_b59ce32b3b1a7b17(var_235266b511e8a2ee, 1);
  }

  function_16340aacd29be271(1);
  namespace_152f7b00a4d40a84::function_298f7e021b71004("portal_temple_b", 1, 1);
  zm_sat_ruby::function_198c9c1c95647900(1);
  level thread namespace_43a44122837a58c7::function_cc977b5a019a1486();

  if(!callback::exists(#"player_laststand", &function_aefa58643dd2fbe3)) {
    callback::add(#"player_laststand", &function_aefa58643dd2fbe3);
  }

  if(!callback::exists(#"player_spawned", &on_player_spawned)) {
    level callback::add(#"player_spawned", &on_player_spawned);
  }

  if(!callback::exists(#"hash_7d450bcc4887da1e", &function_3e74c5bb707f3d05)) {
    level callback::add(#"hash_7d450bcc4887da1e", &function_3e74c5bb707f3d05);
  }

  if(getdvarint(@ "hash_ac90b7dcb1a6c3f8", 0) || level.var_8bd966e8e0c1bbaa) {
    n_round = level.var_5b30c08562022091 ?? function_b80976b7930587b4();

    if(zm_utility::get_round_number() != n_round) {
      level notify(#"restart_round");
      zm_round_logic::function_68bdb49c82c0f892(n_round);
      zm_utility::function_1bd2eda42461fad1(n_round);
    }

    function_82d79b414f7830b0();
    waitframe();
  }

  if(level.var_a009ab14ee0d3223.var_3dc3592654238f63) {
    zm_round_logic::function_895fdc21ab019efe();
  }

  zm_round_spawning::function_b1aacaee86092345(1, "ruby_boss_fight_pause_spawning");

  if(!var_6b06ffd46fa486eb) {
    function_7820f770ed85e9be();
  }

  boss = utility::callsharedfunc(#"zombie_uranus", #"hash_8aa4e7e3e44dbeb1");

  if(!boss) {
    utility::callsharedfunc(#"zombie_uranus", #"hash_82cf0aa52d6d6117");
  }

  level musicbank_utility::function_5aca66c390aa347d(level.players, #"boss_intro");

  foreach(player in level.players) {
    player setsoundsubmix("sat_zm_ruby_boss", -1, 1);
  }

  utility::callsharedfunc(#"zombie_uranus", #"hash_c381381c8d11497b");
  wait 2;
  boss = utility::callsharedfunc(#"zombie_uranus", #"hash_8aa4e7e3e44dbeb1");
  boss utility::callsharedfunc(#"zombie_uranus", #"hash_bb468dfe138a9a08");
  level.var_9c0d12c8f8edeb3d = undefined;
  level.var_528647642745abab = undefined;
  level.var_654073823a58b613 = &function_e5bc572edb237317;
  level.var_9075568a1189c7c9 = 1;

  if(var_6b06ffd46fa486eb) {
    boss kill();
    return;
  }

  if(zm_quest::function_b0a5181ebe7bb905()) {
    wait 3;
    thread zm_quest::update_guidance(undefined, #"hash_7364a14bf3558dcf", #"boss_1");
    zm_quest::function_c2af37f835cd840b(namespace_566139a8e395eed9::function_586f0dbb1a81827f(1), 1, #"hash_7364a14bf3558dcf", #"boss_1");
  }
}

function function_7820f770ed85e9be() {
  var_db977a3564129ced = [];
  var_863b7f9ec39694a8 = [];
  var_16ec4d9f8ebab4d = utility::getStruct("ruby_boss_neptune_spawn_pos", "targetname").origin + (0, 0, 400);
  var_618139f5f13fa334 = utility::getStruct("ruby_boss_uranus_spawn_pos", "targetname").origin + (0, 0, 4000);

  for(i = 0; i < level.var_2f39dab6de1e397d.var_e2f32ef1fd6fc6d3.size; i++) {
    var_863b7f9ec39694a8[i] = utility::spawn_model("tag_origin", level.var_2f39dab6de1e397d.var_e2f32ef1fd6fc6d3[i].origin);
  }

  wait 5;
  var_a612adb76c8fe11a = spawnscriptable("ruby_uranus_summon", var_16ec4d9f8ebab4d, vectortoangles(var_618139f5f13fa334 - var_16ec4d9f8ebab4d));
  var_aa0a8532ab75592e = utility::spawn_model("tag_origin", var_16ec4d9f8ebab4d);
  level.var_2f39dab6de1e397d.var_e2f32ef1fd6fc6d3[0].var_863fcbee4224ee90 setscriptablepartstate("boss_summon", "charging");
  var_db977a3564129ced[0] = playfxontagsbetweenclients(level._effect["pillar_beam"], var_863b7f9ec39694a8[0], "tag_origin", var_aa0a8532ab75592e, "tag_origin");
  level.var_2f39dab6de1e397d.var_e2f32ef1fd6fc6d3[1].var_863fcbee4224ee90 setscriptablepartstate("boss_summon", "charging");
  var_db977a3564129ced[1] = playfxontagsbetweenclients(level._effect["pillar_beam"], var_863b7f9ec39694a8[1], "tag_origin", var_aa0a8532ab75592e, "tag_origin");
  wait 1;
  level.var_2f39dab6de1e397d.var_e2f32ef1fd6fc6d3[2].var_863fcbee4224ee90 setscriptablepartstate("boss_summon", "charging");
  var_db977a3564129ced[2] = playfxontagsbetweenclients(level._effect["pillar_beam"], var_863b7f9ec39694a8[2], "tag_origin", var_aa0a8532ab75592e, "tag_origin");
  wait 1;
  level.var_2f39dab6de1e397d.var_e2f32ef1fd6fc6d3[3].var_863fcbee4224ee90 setscriptablepartstate("boss_summon", "charging");
  var_db977a3564129ced[3] = playfxontagsbetweenclients(level._effect["pillar_beam"], var_863b7f9ec39694a8[3], "tag_origin", var_aa0a8532ab75592e, "tag_origin");
  wait 1;
  level.var_2f39dab6de1e397d.var_e2f32ef1fd6fc6d3[4].var_863fcbee4224ee90 setscriptablepartstate("boss_summon", "charging");
  var_db977a3564129ced[4] = playfxontagsbetweenclients(level._effect["pillar_beam"], var_863b7f9ec39694a8[4], "tag_origin", var_aa0a8532ab75592e, "tag_origin");
  wait 2;

  for(i = 0; i < level.var_2f39dab6de1e397d.var_e2f32ef1fd6fc6d3.size; i++) {
    level.var_2f39dab6de1e397d.var_e2f32ef1fd6fc6d3[i].var_863fcbee4224ee90 setscriptablepartstate("boss_summon", "off");
    var_db977a3564129ced[i] delete();
  }

  soundorigin = utility::getStruct("step4_perfusion_mars_boss_interact", "targetname");
  playsoundatpos(soundorigin.origin + (0, 0, 50), "evt_mq_pillar_symbol_all_play");

  if(isDefined(level.var_2f39dab6de1e397d.var_e2f32ef1fd6fc6d3)) {
    foreach(trigger in level.var_2f39dab6de1e397d.var_e2f32ef1fd6fc6d3) {
      if(isDefined(trigger.var_863fcbee4224ee90)) {
        trigger.var_863fcbee4224ee90 utility::function_7c10ea82c1e305b8("trigger_1", "off");
        trigger.var_863fcbee4224ee90 utility::function_7c10ea82c1e305b8("trigger_2", "off");
        trigger.var_863fcbee4224ee90 utility::function_7c10ea82c1e305b8("trigger_3", "off");
        trigger.var_863fcbee4224ee90 utility::function_7c10ea82c1e305b8("trigger_4", "off");
        trigger.var_863fcbee4224ee90 utility::function_7c10ea82c1e305b8("trigger_5", "off");
      }
    }
  }

  var_a612adb76c8fe11a setscriptablepartstate("vfx", "beam");
  activateworldevent("we_vfx_boss_intro_buildup");
  function_ad915db840c90fb3(1023, 3, 1);
  soundpos = (4085, -42615, -12458);
  playsoundatpos(soundpos, #"hash_f3633e7c48055575");
  wait 3;
  var_a612adb76c8fe11a freescriptable();
  wait 2;
  thread zm_utility::function_1d82e63812f9640a(var_16ec4d9f8ebab4d, 2000, 6, "damage_heavy", 0.3);
  playsoundatpos(soundpos, #"hash_7ff2af0509d6a8db");
  wait 3;
  playsoundatpos(soundpos, #"hash_b3a35426ebb009e5");
  deactivateworldevent("we_vfx_boss_intro_buildup", 1);
  activateworldevent("we_vfx_boss_intro_spawn");
  function_ad915db840c90fb3(1023, 1, 4);
}

function private function_3e74c5bb707f3d05(params) {
  level callback::remove(#"hash_7d450bcc4887da1e", &function_3e74c5bb707f3d05);

  if(!utility::flag("ruby_boss_fight_start")) {
    return;
  }

  foreach(player in level.players) {
    player namespace_83b3fe93c7a4b9b4::function_4aa93fe15c8cfb69();
  }

  wait 4;

  if(!isalive(level.zombie_neptune)) {
    level dialogue::say("dx_zm_rumb_5rbf_ssru_rm5spd");
    return;
  }

  level dialogue::say("dx_zm_rumb_5rbf_ssru_rm5rpd");
}

function function_f969020a2402be95(var_fe6eefcb57b80510, time) {
  foreach(player in level.players) {
    game_utility::fadetoblackforplayer(player, var_fe6eefcb57b80510, time);
  }
}

function on_player_spawned(params) {
  if(!utility::flag("ruby_boss_fight_complete")) {
    var_43747d0d59c49190 = utility::getStructArray("boss_mars_spawn", "targetname");
    start_struct = var_43747d0d59c49190[self getentitynumber()];

    if(start_struct) {
      thread function_cd96995d9a559038(start_struct);
    }
  }
}

function function_8fb5cb13b65a1fed(params) {
  boss = params.ent;
  phase = params.phase;

  if(phase > 1) {
    boss utility::callsharedfunc(#"zombie_uranus", #"hash_d5432c97d3e46ec7", 1);
    wait 5;
    boss utility::callsharedfunc(#"zombie_uranus", #"hash_d5432c97d3e46ec7", 0);
    boss utility::callsharedfunc(#"zombie_uranus", #"hash_bb468dfe138a9a08");

    if(zm_quest::function_b0a5181ebe7bb905()) {
      thread zm_quest::update_guidance(undefined, #"hash_7364a14bf3558dcf", #"boss_1");
      zm_quest::function_c2af37f835cd840b(namespace_566139a8e395eed9::function_586f0dbb1a81827f(phase), 1, #"hash_7364a14bf3558dcf", #"boss_1");
      zm_quest::function_9f49b2a045ece8ae(0, 1, #"hash_7364a14bf3558dcf", #"boss_1");
    }
  }

  if(params.callback) {
    [[params.callback]]({});
  }
}

function function_4c3c58b0ad321dd0(params) {
  level endon(#"game_ended");
  utility::callsharedfunc(#"zombie_uranus", #"hash_567859af2c010066");
  utility::callsharedfunc(#"zombie_uranus", #"hash_8488c9e136de573a");
  thread function_f638dc0b6cb7687d();
  thread function_e0abb2491e0b0ba();
  level musicbank_utility::function_5aca66c390aa347d(level.players, #"hash_bc952cb23607305");
  level waittill(#"hash_9ff1c994a9593088", spawnpos);
  level musicbank_utility::function_5aca66c390aa347d(level.players, #"hash_a12e9297235e8e1");
  var_22f30f4d98ec7b99 = spawnscriptable("scriptable_zombie_neptune_spawn", spawnpos, (0, 0, 1));
  var_22f30f4d98ec7b99 utility::function_32b24db3127bff40("spawn", "on");

  if(level.var_3f6e35b403af11e4.var_79e1a9f832b78fb7) {
    utility::callsharedfunc(#"zombie_uranus", #"hash_82cf0aa52d6d6117");
    level.var_3f6e35b403af11e4.var_79e1a9f832b78fb7 = 0;
    return;
  }

  wait 1.5;
  var_dd98ae64d97ba471 = level.var_4cf3138664b652b6;
  NEPTUNE = utility::callsharedfunc(#"zombie_neptune", #"hash_158570cc727fd014", spawnpos, var_dd98ae64d97ba471.angles);
  NEPTUNE.ignoreall = 1;
  NEPTUNE.spawnpos = spawnpos;
  wait 2;
  level thread function_6b01801b08f66717();
  level thread function_c44556cd17a3323c(NEPTUNE);
  level thread function_d962effc1ef8402d();
  NEPTUNE.ignoreall = 0;
  thread zm_quest::update_guidance(undefined, #"hash_7364a14bf3558dcf", #"boss_3");
  level.zombie_neptune = NEPTUNE;
  level.var_5813417cdbda6704 = throttle::throttle_initialize("neptune_zombies", 1, level.framedurationseconds ?? 0.1);
  level thread function_322281b557910b7b();
  utility::callsharedfunc(#"zombie_neptune", #"hash_ac8eb8136345157e");
  utility::callsharedfunc(#"zm_laststand", #"hash_7f936b8cb61507e7", NEPTUNE.subclass);
  level.var_9c0d12c8f8edeb3d = "sat_cin_zm_vig_player_dth_neptune";
  level.var_528647642745abab = utility::getStructArray("sat_cin_zm_vig_player_dth_neptune")[0];
}

function private function_e0abb2491e0b0ba() {
  level endon(#"game_ended");

  if(getdvarint(@ "hash_8c90f14a1ea97909", 0)) {
    return;
  }

  settings = utility::callsharedfunc(#"zombie_uranus", #"hash_6a335156d7ce17de");
  delay = getdvarfloat(@ "hash_e8b80dd1895f1e7", settings.var_e2a6836aaa93aea8);

  if(delay > 0) {
    wait delay;
  }

  foreach(player in level.players) {
    player thread zm_utility::function_9cf333522f114129(3, 1);
  }

  wait 0.5;

  if(level.var_ad589ba7b363a7a5) {
    level.var_ad589ba7b363a7a5 utility::function_32b24db3127bff40("debris", "off");
  }

  foreach(player in level.players) {
    if(isDefined(player.currentweapon) && isDefined(player.currentprimaryweapon) && !isnullweapon(player.currentweapon)) {
      player forceplaygestureviewmodel("t10_ges_streak_nuke_death");
    }
  }
}

function private function_f638dc0b6cb7687d() {
  level endon(#"game_ended");
  URANUS = self;
  origin = URANUS.origin;

  if(isalive(self)) {
    namespace_9cd089cdedbfd3bd::death();
  }

  settings = utility::callsharedfunc(#"zombie_uranus", #"hash_6a335156d7ce17de");
  delay = settings.var_899cc5d942b83631;

  delay = getdvarfloat(@ "hash_83325ec81fcabab8", delay);

  if(delay > 0) {
    wait delay;
  }

  deathearthquake = settings.deathearthquake;
  center = level.var_4cf3138664b652b6.origin + (0, 0, 500);
  earthquakeadvanced(deathearthquake.magnitudemax, deathearthquake.magnitudemid, deathearthquake.magnitudemin, deathearthquake.duration, center, deathearthquake.radiusmin, deathearthquake.radiusmid, deathearthquake.radiusmax);
  earthquake = settings.fireballearthquake;
  wait 1.5;
  var_1082d45fa42b2ed9 = settings.var_a31d785e89584f20;
  var_ee8b3c1e22698859 = randomintrange(int(var_1082d45fa42b2ed9 * 0.8), var_1082d45fa42b2ed9);
  contents = trace::create_default_contents(1);
  randdist = 500;

  for(i = 0; i < var_1082d45fa42b2ed9; i++) {
    offset = (randomfloatrange(randdist * -1, randdist), randomfloatrange(randdist * -1, randdist), randomfloatrange(randdist * -1, randdist));
    sourcepos = origin + offset;
    targetpos = level.var_4cf3138664b652b6.origin;

    if(i == var_ee8b3c1e22698859) {
      var_e4d93b16d5dd7dcb = 1;
    } else {
      targetpos += vectornormalize2(offset) * randomfloatrange(300, settings.var_88fc319c4d18ad5);
      targetpos = utility::drop_to_ground(targetpos, 100, -500);
      var_e4d93b16d5dd7dcb = 0;
    }

    dir = vectorNormalize(targetpos - sourcepos);
    meteor = utility::spawn_model(settings.meteormodel, origin, vectortoangles(dir));
    meteor.var_e4d93b16d5dd7dcb = var_e4d93b16d5dd7dcb;
    duration = randomfloatrange(7, 10);
    result = trace::ray_trace(sourcepos, targetpos, self, contents);

    if(result["fraction"] < 1) {
      targetpos = result["position"];
    }

    meteor thread function_af4fad449fc4eb76(sourcepos, targetpos, duration, earthquake);
  }
}

function private function_af4fad449fc4eb76(sourcepos, targetpos, duration, earthquake) {
  level endon(#"game_ended");
  self endon(#"death");
  settings = utility::callsharedfunc(#"zombie_uranus", #"hash_6a335156d7ce17de");
  utility::function_32b24db3127bff40("trail", "on");
  dir = vectorNormalize(targetpos - sourcepos);
  dir2 = vectornormalize2(dir);
  right = vectorcross(dir2, (0, 0, 1));
  var_f43c1a02e2323cae = 30;
  var_752e3a0410243efe = rotatepointaroundvector(right, dir, var_f43c1a02e2323cae);
  distance2 = distance2d(targetpos, sourcepos);
  var_96e81673dd3580eb = sourcepos + var_752e3a0410243efe * distance2 * 0.5;
  thread utility::function_8001268940441423(sourcepos, targetpos, var_96e81673dd3580eb, duration, 0);
  wait duration;
  utility::function_32b24db3127bff40("trail", "off");
  utility::function_32b24db3127bff40("explosion", "on");
  earthquakeadvanced(earthquake.magnitudemax, earthquake.magnitudemid, earthquake.magnitudemin, earthquake.duration, targetpos, earthquake.radiusmin, earthquake.radiusmid, earthquake.radiusmax);
  targets = getplayersandaiarrayinradius(targetpos, settings.var_e2ab98647ae64b55);

  if(utility::flag("l_g_active")) {
    var_70f36bfc5d07ccb0 = settings.var_acfab589da173482;

    var_70f36bfc5d07ccb0 = getdvarfloat(@ "hash_a8539db5d57b7105", var_70f36bfc5d07ccb0);
  } else {
    var_70f36bfc5d07ccb0 = settings.var_f8c301dd10a294d5;

    var_70f36bfc5d07ccb0 = getdvarfloat(@ "hash_d4b9485442b0b53b", var_70f36bfc5d07ccb0);
  }

  var_66cd12c1cf130d63 = 500;

  foreach(target in targets) {
    damage = settings.var_572dedac5b335be6;

    if(isPlayer(target)) {
      if(target.inlaststand) {
        continue;
      }

      damage = getdvarint(@ "hash_996956f716d36d65", settings.var_572dedac5b335be6);

      if(damage >= target.health) {
        damage = target.health - 1;
      }

      if(var_70f36bfc5d07ccb0 > 0 && (!target.var_686063127f3de9af || gettime() > target.var_686063127f3de9af)) {
        dir2 = vectornormalize2(target.origin - targetpos);
        right = vectorcross(dir2, (0, 0, 1));
        dir = rotatepointaroundvector(right, dir2, 30);
        target knockback(dir, var_70f36bfc5d07ccb0, 1);
        target.var_686063127f3de9af = gettime() + var_66cd12c1cf130d63;
      }
    }

    if(damage > 0) {
      target dodamage(damage, targetpos, self, undefined, "MOD_EXPLOSIVE", undefined, targetpos);
    }
  }

  if(self.var_e4d93b16d5dd7dcb) {
    level notify(#"hash_9ff1c994a9593088", targetpos);
  }

  wait 2;
  self delete();
}

function function_81bb9d06d0c4a338(center, minradius, maxradius, var_f915fa734f458bf7) {
  angle = var_f915fa734f458bf7 ?? randomfloat(360);
  distance = minradius < maxradius ? randomfloatrange(minradius, maxradius) : maxradius;
  xoffset = distance * cos(angle);
  yoffset = distance * sin(angle);
  var_639794d3fec083a5 = (center[0] + xoffset, center[1] + yoffset, center[2]);
  position = getclosestpointonnavmesh(var_639794d3fec083a5);
  position = utility::drop_to_ground(position, 50, -300);
  return position;
}

function function_d2431ec8aa1e7fd2(params) {
  if(randomint(100) < 20) {
    level thread zm_quest::function_d5ef98341fd6a057([#"hash_24d086146fc4011c"]);
  }
}

function function_f298e01af0de3d68(params) {
  if(randomint(100) < 20) {
    level thread zm_quest::function_d5ef98341fd6a057([#"hash_4000b97d1909e5a"]);
  }
}

function function_c0bc06730c05e207(params) {
  if(self != level.zombie_neptune) {
    return;
  }

  level thread function_15ade5ade9335125();
  waitframe();
  utility::callsharedfunc(#"zombie_neptune", #"hash_d8982ad6d42f3c36");
  utility::callsharedfunc(#"zombie_neptune", #"hash_175433f148bd8ff3");
  level notify(#"clear_high_round_gas");
  level thread zm_quest::function_d5ef98341fd6a057([#"hash_c41fa34081e4f0c0"]);
  level musicbank_utility::function_5aca66c390aa347d(level.players, #"boss_end");

  foreach(player in level.players) {
    player clearsoundsubmix("sat_zm_ruby_boss");
  }

  function_16340aacd29be271(0);
  level utility::waittill_notify_or_timeout("death_start_scene", 9);
  callback::remove(#"player_laststand", &function_aefa58643dd2fbe3);
  utility::flag_set("ruby_boss_fight_complete");
  utility::flag_clear("ruby_boss_fight_start");
  level.var_9c0d12c8f8edeb3d = undefined;
  level.var_528647642745abab = undefined;
  level.var_654073823a58b613 = undefined;
  level.var_9075568a1189c7c9 = undefined;
  level.zombie_neptune = undefined;
}

function function_7f245b14d9828f0a() {
  level endon(#"game_ended");
  self waittill(#"hash_7b331537b02c28cd", var_43ff4e66eade0a81);
  self.var_77e3d8b60993d1fa = 1;
  self function_786bb6aa1b76c7ee("neptune_disable_move", 1);
  self function_786bb6aa1b76c7ee("neptune_disable_melee", 1);

  foreach(value in self.var_157122fd854d543d) {
    value.var_5e0cc036603c881d = 999999;
    value.var_5a4e1b29b5d9d41a = gettime();
  }

  function_383c8dbc4622c3ac();
  thread utility::callsharedfunc(#"zombie_neptune", #"hash_de07abc80a636fba");

  foreach(player in level.players) {
    if(player::isinlaststand(player)) {
      player laststand::exit("last_stand_revived", player);
    }
  }

  utility::waittill_notify_or_timeout("transition_trails_done", 9);
  function_4206acc90807391d();

  if(level.var_4cf3138664b652b6.angles[1]) {
    self orientmode("face angle", level.var_4cf3138664b652b6.angles[1]);
  }

  self setbtgoalstationary(0);
  self function_786bb6aa1b76c7ee("immune", 0);
  utility::ent_flag_set("kill_neptune");
  wait 0.1;
  var_7577981311cf7694 = self.health + 1;

  if(isstruct(var_43ff4e66eade0a81)) {
    source = var_43ff4e66eade0a81.vpoint ?? self.origin;
    attacker = var_43ff4e66eade0a81.eattacker;
    inflictor = var_43ff4e66eade0a81.einflictor;
    mod = var_43ff4e66eade0a81.smeansofdeath;
    weapon = var_43ff4e66eade0a81.sweapon;
    hitloc = var_43ff4e66eade0a81.shitloc;
    flags = var_43ff4e66eade0a81.idflags;
    self dodamage(var_7577981311cf7694, source, attacker, inflictor, mod, weapon, hitloc, undefined, flags);
    return;
  }

  self dodamage(var_7577981311cf7694, self.origin);
}

function function_383c8dbc4622c3ac() {
  asm::function_7256f5ba459c840b("idle_in");
  self invisiblenotsolid();
  self hide();
  self hideallparts();
  zombie_neptune_metabones::function_c35ccbc3b1fbcab9();
  utility::function_32b24db3127bff40("eye", "off");
  utility::function_32b24db3127bff40("movement", "off");
  utility::function_32b24db3127bff40("speed_boost", "off");
}

function function_4206acc90807391d() {
  settings = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb;
  models = [self.model, settings.var_8dd4e71c890f6f29, settings.var_8dd4e61c890f6cf6];
  self setModel(models[self.var_c1a14ef3b76e22c5 - 1]);
  var_dd98ae64d97ba471 = level.var_4cf3138664b652b6;
  self setOrigin(var_dd98ae64d97ba471.origin, 0);
  self.angles = var_dd98ae64d97ba471.angles;
  self visiblesolid();
  self show();
  self function_aa8ac009edde3f04();
  utility::function_32b24db3127bff40("eye", "on_" + self.var_c1a14ef3b76e22c5);
  utility::function_32b24db3127bff40("movement", "on_" + self.var_c1a14ef3b76e22c5);
}

function function_db4fbace6dc84ab6(immune) {
  var_47c35ddc0630df4 = self.maxhealth / 3;
  settings = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb;
  var_6f40a5ae8e5bd4ce = [self.var_6f21c22a420f0038, settings.var_59ae47570a49763c, settings.var_59ae48570a49786f];

  foreach(player in level.players) {
    if(player) {
      player namespace_83b3fe93c7a4b9b4::function_b0e23ac80da814d8(var_6f40a5ae8e5bd4ce[self.var_c1a14ef3b76e22c5 - 1], self);
      player namespace_83b3fe93c7a4b9b4::function_d4d30f8437fafce1(var_47c35ddc0630df4, var_47c35ddc0630df4);
      player.var_600fb1f95cfa7ecd = undefined;
      player namespace_83b3fe93c7a4b9b4::function_db02000f515bd5c6(var_47c35ddc0630df4);

      if(immune) {
        player namespace_83b3fe93c7a4b9b4::function_e5a4de300c61a650();
      }
    }
  }
}

function function_ddfc9c386998bbb7() {
  assert(self.var_c1a14ef3b76e22c5 < 3);
  self.var_c1a14ef3b76e22c5 += 1;
  callback::callback(#"hash_696b6f168d1d9c5c");
}

function function_1525877ffd149121(params) {
  level endon(#"game_ended");
  self endon(#"death");
  utility::callsharedfunc(#"zombie_neptune", #"hash_d8982ad6d42f3c36");
  settings = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb;

  if(self.var_c1a14ef3b76e22c5 >= 2) {
    self.var_6b413efe024099f0 = 1;
    self.var_5a9c952260ab1cf = 1;
    self.var_6c41e8e873b7594e = settings.meleedamage;
    self.var_c8cf90daee0f67a3 = settings.var_e5070b52534334ac;
    self.var_ac883db486049731 = settings.var_25df278a9d8c3f64;
    self.var_8eed320b7873f7d6 = settings.var_6707cfb0acb9e092;
    self.var_2966c3d9ec29d388 = settings.var_402bd8e634cdb1bc;
  }

  musicevent = hashcat(#"hash_d7f4973314172c56", self.var_c1a14ef3b76e22c5);
  level musicbank_utility::function_5aca66c390aa347d(level.players, musicevent);
  self function_786bb6aa1b76c7ee("immune", 1);

  foreach(player in level.players) {
    if(player) {
      player namespace_83b3fe93c7a4b9b4::function_4aa93fe15c8cfb69();
    }
  }

  utility::ent_flag_set("zm_mod_health_regen_disable");
  thread utility::callsharedfunc(#"zombie_neptune", #"hash_5bde7c89509f5672");
  utility::waittill_any_in_array(["transition_explode_end", "special_pain_end"]);
  function_ddfc9c386998bbb7();
  function_383c8dbc4622c3ac();
  wait settings.transitionwait;
  thread utility::callsharedfunc(#"zombie_neptune", #"hash_de07abc80a636fba");
  utility::waittill_notify_or_timeout("transition_trails_done", 9);
  function_4206acc90807391d();
  function_db4fbace6dc84ab6(1);
  utility::callsharedfunc(#"zombie_neptune", #"hash_eb8d89c8bd2c4362");
  utility::function_32b24db3127bff40("transition_hibernation", "on_" + self.var_c1a14ef3b76e22c5);
  utility::callsharedfunc(#"zombie_neptune", #"hash_42faa336e7782fac");
  thread function_8a502def428e9e18();
  thread function_9f70e42031434a44();

  if(self.var_c1a14ef3b76e22c5 == 2) {
    level thread function_84349ee0ba98242d();
  } else if(self.var_c1a14ef3b76e22c5 == 3) {
    level thread zm_quest::function_d5ef98341fd6a057([#"hash_866c8166a0559b07"]);
    level thread function_774a2917371110fb();
  }

  var_ad30c944bbd232d7 = 30;

  if(level.var_658fb0b2495595d4) {
    var_ad30c944bbd232d7 = level.var_658fb0b2495595d4;
  }

  wait var_ad30c944bbd232d7;
  utility::callsharedfunc(#"zombie_neptune", #"hash_cf482ff582551787");
  utility::waittill_notify_or_timeout("hibernation_breaking_off", 4);
  utility::function_32b24db3127bff40("transition_hibernation_out", "on_" + self.var_c1a14ef3b76e22c5);
  utility::waittill_notify_or_timeout("neptune_hibernation_end", 4);
  musicevent = hashcat(#"hash_66a034d9d7a7d92a", self.var_c1a14ef3b76e22c5);
  level musicbank_utility::function_5aca66c390aa347d(level.players, musicevent);
  utility::function_32b24db3127bff40("transition_hibernation", "off");
  utility::callsharedfunc(#"zombie_neptune", #"hash_4ad26c2e9c84ce0d");
  self function_786bb6aa1b76c7ee("immune", 0);
  function_db4fbace6dc84ab6(0);
  utility::ent_flag_clear("zm_mod_health_regen_disable");
  self.var_d200801f77f0de0 = self.health;
  utility::callsharedfunc(#"zombie_neptune", #"hash_ac8eb8136345157e");
  self.var_8f1c21afe4877bb5 = 0;
}

function private function_8a502def428e9e18() {
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"neptune_hibernation_end");
  var_48bfdc95313d4804 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_6246b6056559a60f;
  damage = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_38bf96003eaf2746;
  wait 0.5;

  while(true) {
    foreach(player in level.players) {
      if(isDefined(player)) {
        if(distance2dsquared(player.origin, self.origin) > 62500) {
          continue;
        }

        if(!isDefined(player.var_408f7c83c1370745)) {
          player.var_408f7c83c1370745 = 0;
        }

        if(gettime() - player.var_408f7c83c1370745 > 1000) {
          var_959e392b43754772 = player.origin - self.origin;
          var_959e392b43754772 = (var_959e392b43754772[0], var_959e392b43754772[1], 0);
          player shellshock_utility::_shellshock(var_48bfdc95313d4804, #"damage", 1.5);
          player knockback(var_959e392b43754772, 300, 1);
          player dodamage(damage, self.origin, self, self, "MOD_UNKNOWN");
          player.var_408f7c83c1370745 = gettime();
        }
      }
    }

    wait 0.1;
  }
}

function private function_774a2917371110fb() {
  level endon(#"game_ended");
  self endon(#"death");

  if(!function_afdc3402f9f12a60() && !getdvarint(@ "hash_f2661b0abc7dfb2c", 0)) {
    return;
  }

  var_7c06ccff26c8744e = utility::getStruct("pedestal_spawn", "targetname");
  wait 17;

  foreach(player in level.players) {
    player thread zm_utility::function_9cf333522f114129(0.75, 0.5);
    player playsoundtoplayer("evt_mq_white_out", player);
  }

  level thread zm_quest::function_d5ef98341fd6a057([#"hash_9f485847708e4b0e"]);
  wait 1;
  spawnscriptable("ruby_neptune_pedestal", var_7c06ccff26c8744e.origin, var_7c06ccff26c8744e.angles);
  wait 2;
  Blessing = powerups::powerup_drop("ruby_boss", var_7c06ccff26c8744e.origin + (0, 0, 200), -1);
  Blessing playsoundonmovingent("evt_ruby_boss_neptune_powerup_spawn");
  Blessing.angles += (0, 180, 0);
  Blessing moveTo(var_7c06ccff26c8744e.origin + (0, 0, 60), 1.8, 0, 1.8);
}

function private function_afdc3402f9f12a60() {
  return level.var_c899e35460b47f8c;
}

function on_player_connect(params) {
  if(!level.var_c899e35460b47f8c) {
    var_c484894512e568bd = 54420;
    playerachievements::getstate(self, var_c484894512e568bd);
    var_6ecb2481cd81dd86 = 63431;
    playerachievements::getstate(self, var_6ecb2481cd81dd86);
  }
}

function function_faa65c55f256000b(params) {
  if(!isPlayer(self)) {
    return;
  }

  if(level.var_c899e35460b47f8c) {
    return;
  }

  if(params.achievementid == 54420) {
    var_d9ecc1cbe0f8ebf7 = playerachievements::function_ce48098d17912e1f(self, 54420, "progress", 0);
  } else if(params.achievementid == 63431) {
    var_8137f9da4d70a0b8 = playerachievements::function_ce48098d17912e1f(self, 63431, "progress", 0);
  }

  if(isPlayer(self) && (var_d9ecc1cbe0f8ebf7 || var_8137f9da4d70a0b8)) {
    level.var_c899e35460b47f8c = 1;
  }
}

function function_15ade5ade9335125() {
  params = spawnStruct();
  params.timestamp = gettime();
  params.questname = #"zm_sat_ruby_mq";
  params.var_b109f2cfa7459e97 = 1;
  params.var_be82617e5e8087bd = level.players;
  level callback::callback(#"zm_mq_quest_complete", params);
  params.event = #"zm_mq_quest_complete";
  level callback::callback(#"hash_6c71d319dc089c27", params);
}

function private function_aefa58643dd2fbe3(params) {
  if(utility::percent_chance(50)) {
    level thread zm_quest::function_d5ef98341fd6a057([#"hash_d7ecc8d394c065ce"]);
  }
}

function private function_d962effc1ef8402d(params) {
  level endon(#"game_ended");
  var_62eb3c7975252f03 = function_1b9aca015902dbdf();
  wait 4;
  level zm_quest::function_d5ef98341fd6a057([#"hash_62a6d17ee49c4b8a"]);

  if(isDefined(var_62eb3c7975252f03)) {
    var_62eb3c7975252f03 zm_vo::function_8c1a12974bd11f01(#"hash_39ee4e9e2b9f8dc7");
    return;
  }

  level zm_quest::function_d5ef98341fd6a057([#"hash_f396ca00e6ea0a71"]);
}

function private function_84349ee0ba98242d(params) {
  level endon(#"game_ended");
  var_62eb3c7975252f03 = function_1b9aca015902dbdf();
  level zm_quest::function_d5ef98341fd6a057([#"hash_877f81d1af9c721b"]);

  if(isDefined(var_62eb3c7975252f03)) {
    var_62eb3c7975252f03 zm_vo::function_8c1a12974bd11f01(#"hash_7aa99140c6fbbb3c");
    return;
  }

  level zm_quest::function_d5ef98341fd6a057([#"hash_f652da896a30d26c"]);
}

function private function_1b9aca015902dbdf() {
  var_52a111264f33ff56 = [];

  foreach(player in level.players) {
    if(player zm_vo::function_c8eac744bb525580() && zm_utility::function_de1e44f3eebff7d(player) && !player::isinlaststand(player)) {
      var_52a111264f33ff56[var_52a111264f33ff56.size] = player;
    }
  }

  if(var_52a111264f33ff56.size > 0) {
    var_4efaf33c51758bd7 = utility::array_random(var_52a111264f33ff56);
    return var_4efaf33c51758bd7;
  }
}

function function_16340aacd29be271(var_5c3520bba7a90ca) {
  if(var_5c3520bba7a90ca) {
    level.var_22f5ba5e1e70b9b3 solid();
    level.var_22f5ba5e1e70b9b3.mdl forcenetfieldhighlod(1);
    level.var_22f5ba5e1e70b9b3.sbl utility::function_32b24db3127bff40("vfx", "on");
    return;
  }

  level.var_22f5ba5e1e70b9b3 notsolid();
  level.var_22f5ba5e1e70b9b3.mdl forcenetfieldhighlod(0);
  level.var_22f5ba5e1e70b9b3.sbl utility::function_32b24db3127bff40("vfx", "off");
}

function function_82d79b414f7830b0(param) {
  zm_utility::open_sesame();
  zm_round_logic::function_895fdc21ab019efe();
  var_8b3e3d4082f46120 = zone_manager::function_9dd25e9fb0ecd45b("zone_temple");

  foreach(i, player in level.players) {
    player thread function_cd96995d9a559038(var_8b3e3d4082f46120[0].var_f448a26cf56f4a2a[i]);
  }
}

function function_cd96995d9a559038(var_e94b45e0030d64e4) {
  self endon(#"disconnect");

  if(!isalive(self) || self.sessionstate == "spectator") {
    thread playerlogic::spawnclient();

    if(!isalive(self) || self.sessionstate == "spectator") {
      utility::waittill_any_timeout(5, "spawned_player");
    }
  }

  if(player::isinlaststand(self)) {
    laststand::exit("last_stand_revived", self);
  }

  if(self == level.var_625b3a7ed1302925.var_254dfb80f2d7a854) {
    level callback::callback("end_echoes_sq");
  }

  if(!isalive(self) || self.sessionstate == "spectator") {
    thread playerlogic::spawnclient();

    if(!isalive(self) || self.sessionstate == "spectator") {
      utility::waittill_any_timeout(5, "spawned_player");
    }
  }

  if(isalive(self) && self.sessionstate != "spectator") {
    self dontinterpolate();
    self setOrigin(var_e94b45e0030d64e4.origin);
    self setplayerangles(var_e94b45e0030d64e4.angles);
  }

  self.var_7ab4c9acb317c405 = var_e94b45e0030d64e4.origin;
  level.var_3f6e35b403af11e4.var_be82617e5e8087bd = arraycombineunique(level.var_3f6e35b403af11e4.var_be82617e5e8087bd, [self]);
}

function function_ec6ec96f66b0dc71(params) {
  function_2fbaac2680cfd365(params);

  if(isarray(params) && arraycontains(params, "neptune")) {
    thread start_boss_fight(1);
    return;
  }

  namespace_43a44122837a58c7::function_e71c6b59bfc4b3c6(1);
  level utility::flag_set("ruby_boss_triggered");
  thread start_boss_fight();
}

function function_1cf6e88bd2bce341(params) {
  namespace_43a44122837a58c7::function_e71c6b59bfc4b3c6(1);
  level utility::flag_set("ruby_boss_triggered");
  function_2fbaac2680cfd365(params);
  thread start_boss_fight();
}

function function_81d16042a00a2f86(params) {
  function_2fbaac2680cfd365(params);
  thread start_boss_fight(1);
}

function function_2fbaac2680cfd365(params = ["weapons", "round30"]) {
  if(arraycontains(params, "weapons")) {
    level thread function_5f0a50b61f3da74c();
    params = arrayremove(params, "weapons");
  }

  foreach(param in params) {
    if(issubstr(param, "round")) {
      n_round = int(removesubstr(param, "round"));
    }
  }

  zm_quest::function_f0baf1d85e044baf();

  if(zm_quest::function_b0a5181ebe7bb905()) {
    n_round = zm_round_logic::function_67630f81d99519bb();
  }

  level.var_5b30c08562022091 = n_round;
  level.var_8bd966e8e0c1bbaa = 1;
}

function private function_5f0a50b61f3da74c() {
  foreach(player in level.players) {
    player thread function_e5292169f3b94171();
  }
}

function private function_e5292169f3b94171() {
  self notify(#"hash_e19773f4151ac628");
  self endon(#"hash_e19773f4151ac628");
  player = self;
  player zombie_augments::function_eae5368ab01aaa9f();
  player zombie_augments::function_6dec499dd490fc54();
  player zombie_augments::function_ae34f860566cce0b(1, 1);

  if(getdvarint(@ "hash_348d280a97829389", 0)) {
    weapon_rarity = 3;
    var_86f6be54bad92b97 = 2;
  } else {
    weapon_rarity = 4;
    var_86f6be54bad92b97 = 3;
  }

  ammo_mods = ["brainrot", "deadwire", "napalmburst", "cryofreeze", "shadowvortex", "lightray"];
  killstreaks = ["zm_dinj", "death_machine_gun"];
  var_30d4e33cc4e1705f = utility::array_random(["super_aether_shroud"]);
  thread perkpackage::perkpackage_givedebug(var_30d4e33cc4e1705f);

  if(laststand::function_7072b516e6cffb7c() == 0) {
    player laststand::function_a2e03a85015b1897();
  }

  player zombie_perks::function_89001bef9994a3cb();
  player zombie_perks::give_perk("specialty_juggernog");
  player zombie_perks::give_perk("specialty_quickrevive");
  player zombie_perks::give_perk("specialty_speedcola");
  player zombie_perks::give_perk("specialty_staminup");
  player zombie_perks::give_perk("specialty_elemental_pop");
  player zombie_perks::give_perk("specialty_phd_flopper");
  player zombie_perks::give_perk("specialty_death_perception");
  player zombie_perks::give_perk("specialty_deadshot");
  player zombie_perks::give_perk("specialty_m_mod");
  player zombie_perks::give_perk("specialty_d_mod");
  player zombie_perks::give_perk("specialty_w_mod");
  player zombie_perks::give_perk("specialty_z_mod");
  player zombie_perks::give_perk("specialty_vulture_aid");
  player namespace_74c85f0ddf2d285f::function_fdbe2cad6d8bb7e7(3);
  player armor::setarmorhealth(player.maxarmorhealth);
  player armor::function_164c824617d7e8d7(armor::function_db9ebf086f67fe92());
  player currency::add_currency_amount(#"essence", 50000);
  player killstreaks::awardkillstreak(utility::array_random(killstreaks), "other", undefined, undefined, undefined, 1);
  player thread zm::function_ac57ca8aaf8e8179();
  weapon = player function_cb38c050042391c5();
  player item_weapon::function_40e1cbd0e1f47d1a(weapon, weapon_rarity);
  weapon = player pack_a_punch::pap_weapon(weapon, int(max(var_86f6be54bad92b97 - 1, 0)));
  player ammo_mod::add_ammo_mod_to_weapon(weapon, utility::array_random(ammo_mods));

  if(isarray(weapon) && isweapon(weapon[1])) {
    weapon = weapon[1];
  } else {
    weapon = player function_cb38c050042391c5();
  }

  weapon = player pack_a_punch::pap_weapon(weapon, int(max(var_86f6be54bad92b97 - 1, 0)));
  player item_weapon::function_40e1cbd0e1f47d1a(weapon, weapon_rarity);
  player ammo_mod::add_ammo_mod_to_weapon(weapon, utility::array_random(ammo_mods));
  wait 5;

  for(i = 0; i < 10; i++) {
    player thread zm::function_1693f9e934b707ea(undefined, var_86f6be54bad92b97);
  }
}

function private function_cb38c050042391c5() {
  self endon(#"disconnect");
  currentweapon = self getcurrentweapon();

  while(isnullweapon(currentweapon)) {
    currentweapon = self getcurrentweapon();
    waitframe();
  }

  return currentweapon;
}

function private function_6b01801b08f66717() {
  if(zm_utility::get_round_number() >= 100) {
    overlord::playevent("zm_special_round_start_vo", level.players, undefined, 1);
  }
}

function private function_c44556cd17a3323c(NEPTUNE) {
  if(zm_utility::get_round_number() >= 100) {
    namespace_4fea501e92e18bcd::function_d47f39c122c791fb(NEPTUNE, NEPTUNE.origin, "clear_high_round_gas");
  }
}

function private function_e5bc572edb237317(var_be866219ba036c6, var_77fc4ed806f5cac9, var_51c533560222849c, var_9e41dd30435985b7) {
  var_141c1425428e9c20 = utility::getStructArray("ruby_boss_neptune_spawn_pos", "targetname");
  return var_141c1425428e9c20[self getentitynumber()];
}

function private function_9f70e42031434a44() {
  self endon(#"death");
  self endon(#"neptune_hibernation_end");
  var_dd98ae64d97ba471 = level.var_4cf3138664b652b6;
  var_c2415934082ca93a = gettime();
  var_8c159cccb5a2746a = utility::function_4b74c15943231980(30);

  while(true) {
    self forceteleport(var_dd98ae64d97ba471.origin, var_dd98ae64d97ba471.angles, 1000);

    if(gettime() - var_c2415934082ca93a >= var_8c159cccb5a2746a) {
      break;
    }

    waitframe();
  }
}

function private function_b80976b7930587b4() {
  if(isDefined(level.var_1e1564f4cf6aa674) || getdvarint(@ "hash_b397850099975023", 0)) {
    return 15;
  }

  if(level.players.size == 1) {
    return 25;
  }

  return 30;
}

function private function_322281b557910b7b() {
  level.zombie_neptune endon(#"death");
  var_5201119a03d17845 = getdvarfloat(@ "hash_f5a9ddba5445d0b2", 250);
  var_7aca0c778a72e3ef = level.var_4cf3138664b652b6.origin[2];

  while(true) {
    if(level.zombie_neptune.origin[2] - var_7aca0c778a72e3ef > var_5201119a03d17845) {
      level.zombie_neptune forceteleport(level.var_4cf3138664b652b6.origin, level.var_4cf3138664b652b6.angles);
    }

    wait 2;
  }
}

function devgui_init() {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x41>", "<dev string:x53>", &function_82d79b414f7830b0);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x69>", "<dev string:x92>", &function_1cf6e88bd2bce341);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xaa>", "<dev string:xd4>", &function_81d16042a00a2f86);
  devgui::function_77df7fe7dd273e10();
}

# /