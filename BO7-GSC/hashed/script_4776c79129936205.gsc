/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4776c79129936205.gsc
**********************************************/

#using scripts\mp\overlord.gsc;
#using scripts\mp\zm\systems\zm_save.gsc;
#using script_16ea1b94f0f381b3;
#using scripts\mp\zm\systems\agent_manager.gsc;
#using scripts\mp\zm\spawners\zone_spawner.gsc;
#using scripts\mp\zm\systems\zm_fasttravel.gsc;
#using scripts\mp\common\perks\zombie\zombie_perks.gsc;
#using scripts\mp\interaction.gsc;
#using scripts\mp\zm\zm_player.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using script_49e4a4c208f44b76;
#using script_4c1c79908638037;
#using script_4f9ce8d249a99f4a;
#using script_56e2519a4d33f9a2;
#using scripts\mp\zm\systems\zm_vo.gsc;
#using scripts\mp\zm\systems\zm_round_reward_bundle.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using script_7c5632db7555b4f5;
#using script_aa3bac81ad4fc8e;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\anim\dialogue;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\status_effects\effect_burn;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\loot\common_item;
#using scripts\mp\loot\common_item_weapon;
#using scripts\mp\supers;

#namespace namespace_c082eecc4fc0417;

function private autoexec __init__system__() {
  system::register(#"hash_3f870c99a28b4473", #"zm_quest", &function_7cf8dacb278a2665, &function_b6be002ded91274c);
}

function function_7cf8dacb278a2665() {
  function_c99930ba1f304036(0);

  if(!getdvarint(@ "hash_a848de4270c1778d", 0) || zm_quest::function_b0a5181ebe7bb905()) {
    return;
  }

  level utility::flag_wait("zm_quest_initialized");
  level.var_adef12a62989db1a = zm_quest::get_quest(#"hash_3f870c99a28b4473");
  zm_quest::register_quest_step(#"hash_3f870c99a28b4473", #"hash_96cc81eea7a99e11", &function_4e781ceb33acabf4, &function_b0489d7b00623f49);
  zm_quest::register_quest_step(#"hash_3f870c99a28b4473", #"hash_96cc7eeea7a998f8", &function_4e781feb33acb28d, &function_b0489a7b006238b0);
  zm_quest::register_quest_step(#"hash_3f870c99a28b4473", #"hash_96cc7feea7a99aab", &function_4e781eeb33acb05a, &function_b0489b7b00623ae3);
  zm_quest::register_quest_step(#"hash_3f870c99a28b4473", #"hash_4b63c44b25e991fa", &function_4e7819eb33aca55b, &function_b048a07b006245e2);
  callback::add(#"player_spawned", &function_ec2d4c99e7cfa7f8);
  callback::add(#"grenade_fire", &function_cadf2d49d2505379);
  callback::add(#"player_death", &function_b1f6637eef435b04);
  callback::add(#"player_disconnect", &function_b1f6637eef435b04);
  callback::add(#"player_laststand", &function_27ba57181c16731f);
  callback::add(#"hash_8a9074faaf7b732f", &function_dad37515d9a95f85);
  callback::add(#"player_connect", &function_18009e53f7dfab76);
  utility::registersharedfunc(#"zombie", #"hash_ec597a712c9bb135", &function_2923e4e60f984da);
  level.var_adef12a62989db1a.var_dd217d98bc8a2321 = [];

  level thread function_1240b5ea6a2c6924();
}

function function_b6be002ded91274c() {
  if(!getdvarint(@ "hash_a848de4270c1778d", 0) || game_utility::function_21211f3255f8ea58() || zm_quest::function_b0a5181ebe7bb905()) {
    return;
  }

  level thread function_bfad22a0d43eb483();
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"sq", &function_c124f114472e4210);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_695f85365d3dedba", &function_c24e9e42a87314c7);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_109ef05e71e258f6", &function_79ce990edf623413);
}

function function_18009e53f7dfab76(params) {
  xuid = self getxuid();
  var_bf436af334f022e6 = level.var_adef12a62989db1a.var_dd217d98bc8a2321;

  if(isDefined(var_bf436af334f022e6)) {
    if(arraycontains(var_bf436af334f022e6, xuid)) {
      self.var_6716a7bd8a14a48 = 1;
    }
  }
}

function function_ec2d4c99e7cfa7f8(params) {
  if(isDefined(level.var_304fb0e63fa22534)) {
    level.var_304fb0e63fa22534 hidefromplayer(self);
  }
}

function function_b1f6637eef435b04(params) {
  if(self == level.var_5ef1853dde7df266) {
    level utility::flag_set("bro_done");
    self.var_3be847287ab525d = undefined;
    wait 1;
    function_1992d12f52259d5a();
  }

  level utility::flag_clear("twins_dialogue_playing");
}

function function_27ba57181c16731f(params) {
  if(self == level.var_5ef1853dde7df266) {
    level utility::flag_set("bro_done");
    self.var_26f437a4c6495be8 = 1;
    function_e989b71efc8d526e("downed");
  }

  thread function_bc54081b30c2213c();
}

function function_dad37515d9a95f85(params) {
  if(isDefined(self.var_26f437a4c6495be8)) {
    self.var_26f437a4c6495be8 = undefined;
    waitframe();
    function_a7363c4b6db881c(0);
    function_ca72ec13bf33b972(0);
  }
}

function function_2923e4e60f984da(params) {
  idamage = params.idamage;

  if(isDefined(level.var_5ef1853dde7df266) && level.var_5ef1853dde7df266 == self) {
    if(idamage > self.health && !isDefined(self.is_dead)) {
      self.health = self.maxhealth;
      self.is_dead = 1;
      val::set("progress", "damage", 0);
      val::set("progress", "death", 0);
      val::set("progress", "ignoreme", 1);
      val::set("progress", "freezecontrols", 1);
      thread function_56648da1ef128b85();
      return 0;
    }
  }

  return idamage;
}

function function_bfad22a0d43eb483() {
  zm_save::function_1f44a48caae2acbf();
  level utility::flag_wait("begin_round_logic");
  level utility::flag_wait("power_on");
  function_75a9f496a1c29bb9();
  level thread function_9a92d71730796e87();
  level thread function_4d73fbb37134406c();
  level thread zm_quest::start_quest(#"hash_3f870c99a28b4473");
}

function function_4e781ceb33acabf4(b_skipped, var_97787b06ac7d7c0f) {
  level utility::flag_wait("completed_sq_step_1");
}

function function_b0489d7b00623f49(b_skipped, var_97787b06ac7d7c0f) {
  level utility::flag_set("completed_sq_step_1");
}

function function_4e781feb33acb28d(b_skipped, var_97787b06ac7d7c0f) {
  level utility::flag_wait("completed_sq_step_2");
}

function function_b0489a7b006238b0(b_skipped, var_97787b06ac7d7c0f) {
  level utility::flag_set("completed_sq_step_2");
}

function function_4e781eeb33acb05a(b_skipped, var_97787b06ac7d7c0f) {
  level utility::flag_wait("completed_sq_step_3");
}

function function_b0489b7b00623ae3(b_skipped, var_97787b06ac7d7c0f) {
  level utility::flag_set("completed_sq_step_3");
}

function function_4e7819eb33aca55b(b_skipped, var_97787b06ac7d7c0f) {
  level utility::flag_wait("completed_sq_step_4");
}

function function_b048a07b006245e2(b_skipped, var_97787b06ac7d7c0f) {
  level utility::flag_set("completed_sq_step_4");
}

function function_12b8971e4f39a73f() {
  level endon(#"hash_5264147b0f723f50");
  level utility::waittill_any("hornet_mq_bossfight_fasttravel_started", "hornet_mq_onryo_fight_fasttravel_started");

  if(isDefined(level.var_5ef1853dde7df266)) {
    level.var_5ef1853dde7df266 unlink();
    level.var_5ef1853dde7df266 function_ca72ec13bf33b972(0);
    level.var_5ef1853dde7df266 function_a7363c4b6db881c(0);
    level.var_5ef1853dde7df266 function_ea288a1204994a5b(0);
    level.var_5ef1853dde7df266 function_7f332a44b75c254d(0);
    level.var_5ef1853dde7df266 setscriptablepartstate("hornet_sq_audio", "deactivate");
    level.var_5ef1853dde7df266 player::hideminimap(0);
    level musicbank_utility::function_4f253fd35ec68cbc(level.var_5ef1853dde7df266);
    function_895ffaf5f35e0f3d(0);
    deactivateworldevent("we_vfx_camera_motes");

    if(level.var_5ef1853dde7df266.var_15598453bb30f76e) {
      level.var_5ef1853dde7df266 setcamerathirdperson(1);
      level.var_5ef1853dde7df266 setclientomnvar("ui_toggle_third_person", 1);
    }

    level.var_5ef1853dde7df266 val::reset_all("sq_hud");
    level.var_5ef1853dde7df266 val::reset_all("sq_transition");
    level.var_5ef1853dde7df266 function_ab905ade457d70c6(0, "cer_zm_ruby_echoes_cave_intro");
    level.var_5ef1853dde7df266 function_ab905ade457d70c6(0, "cer_zm_ruby_echoes_cave");
    level.var_5ef1853dde7df266 setscriptablepartstate("hornet_sq", "camera_off");
    level thread game_utility::fadetoblackforplayer(level.var_5ef1853dde7df266, 0, 0.5);
  }

  function_1992d12f52259d5a();
}

function function_c99930ba1f304036(var_6fb860f7c9723d4e) {
  var_a77bb00f025e9731 = function_351065181d1590dd();

  foreach(var_4cdafb4532dd9de4 in var_a77bb00f025e9731) {
    zone_manager::function_b59ce32b3b1a7b17(var_4cdafb4532dd9de4, var_6fb860f7c9723d4e);
  }
}

function function_9a92d71730796e87() {
  var_cc9dbb3fbaaec44e = utility::getStruct("sq_trigger_item");
  level.var_304fb0e63fa22534 = utility::spawn_model("sat_wm_me_elnath", var_cc9dbb3fbaaec44e.origin, var_cc9dbb3fbaaec44e.angles);
  function_f640ead7cf9833e9();
}

function function_7972f90ff57fc45(player) {
  level endon(#"hornet_mq_bossfight_fasttravel_started", #"hornet_mq_onryo_fight_fasttravel_started", #"hash_5264147b0f723f50");

  if(isDefined(level.var_304fb0e63fa22534)) {
    level.var_304fb0e63fa22534 endon(#"death");
  }

  player endon(#"death");
  var_359cad62d73f79e5 = player killstreak_utility::function_9215693d851efb5();

  if(self.var_41ee188bd6fdabde || player.interactions_disabled || !player zm_vo::function_91b0f0914eff4e9d() || !namespace_af5a2e4a7277c1d::function_f37cfdf04b932a03(player) || player.var_6716a7bd8a14a48 || var_359cad62d73f79e5.size || level utility::flag("mq_step_36_complete")) {
    return;
  }

  if(level utility::flag("solo_game")) {
    zm_quest::function_4eefe6de31f5ddab(#"hash_3f870c99a28b4473", #"hash_e44cca401a6d498a", 1);
  }

  level thread function_12b8971e4f39a73f();
  level.var_5ef1853dde7df266 = player;
  player.var_6716a7bd8a14a48 = 1;
  player.var_d8b6478c60035b21 = 1;
  player.v_org = player.origin;
  player.v_ang = player.angles;
  xuid = player getxuid();
  level.var_adef12a62989db1a.var_dd217d98bc8a2321[level.var_adef12a62989db1a.var_dd217d98bc8a2321.size] = xuid;

  if(!player.var_99a9c058f9664c9c) {
    self.var_41ee188bd6fdabde = 1;
  }

  if(isDefined(player.var_82d6de6bb0b4a788)) {
    var_e97a4f4962bc3f25 = player bgb::function_ad853cdb036bfd57("helping_hound");

    if(isDefined(var_e97a4f4962bc3f25)) {
      player bgb::take(var_e97a4f4962bc3f25);
    }
  }

  player val::set("squest", "show_hud", 0);
  s_start = utility::getStruct("transition_start");
  player predictstreamposuntilcleared(s_start.origin);
  player function_ca72ec13bf33b972(1);
  player forceweaponinspect();
  player function_a7363c4b6db881c(1);
  level.var_37cf7e3cad2ca8b6 = zm_utility::get_round_number();

  if(level.var_37cf7e3cad2ca8b6 < 15) {
    level.var_37cf7e3cad2ca8b6 = 15;
  }

  level utility::flag_set("sq_triggered");

  if(!player.var_99a9c058f9664c9c && isDefined(level.var_304fb0e63fa22534)) {
    level.var_304fb0e63fa22534 hide();
  }

  level musicbank_utility::function_5aca66c390aa347d(player, #"hash_d113b1f54eb4087d");
  wait 0.5;
  level utility::flag_set("twins_dialogue_playing");
  player dialogue::say_dialogue("dx_zm_hoss_htsd_scar_tsdkain", [player]);
  level utility::flag_clear("twins_dialogue_playing");
  player setscriptablepartstate("hornet_sq_audio", "active");
  wait 0.25;
  game_utility::fadetoblackforplayer(player, 1, 0.5);
  wait 1;
  function_c99930ba1f304036(1);
  function_895ffaf5f35e0f3d(1);
  level thread function_4552ac2ab522aeed();

  if(!player.var_99a9c058f9664c9c) {
    function_f640ead7cf9833e9();
  }

  player sq_transition();
  player function_a7363c4b6db881c(0);
  player function_ea288a1204994a5b(1);
  player player::hideminimap(1);
  player setscriptablepartstate("hornet_sq_audio", "active_noloop");
  game_utility::fadetoblackforplayer(player, 0, 1);
  level musicbank_utility::function_5aca66c390aa347d(player, #"hash_108f6647f760ce7f");
  player thread function_938560acbeb9881f();
  t_return = getEnt("t_return", "targetname");
  t_return thread function_ceb3f9b1064a1b7d();
  player clearpredictedstreampos();

  if(!player.var_99a9c058f9664c9c && isDefined(self)) {
    self delete();
  }
}

function function_895ffaf5f35e0f3d(var_b0e144194be51c26) {
  foreach(player in level.players) {
    if(isDefined(player) && isDefined(level.var_5ef1853dde7df266) && level.var_5ef1853dde7df266 != player) {
      if(var_b0e144194be51c26) {
        level.var_5ef1853dde7df266 hidefromplayer(player);
        continue;
      }

      level.var_5ef1853dde7df266 showtoplayer(player);
    }
  }
}

function function_7f332a44b75c254d(var_b0e144194be51c26) {
  if(isDefined(self)) {
    self setclientomnvar("ui_zm_is_bear_attack_quest", var_b0e144194be51c26);
    self setclientomnvar("ui_zm_is_bear_attack_quest_show_loadout", 0);
  }
}

function function_a7363c4b6db881c(var_b0e144194be51c26) {
  if(var_b0e144194be51c26) {
    val::set("squest", "auto_pickup", 0);
    val::set("squest", "crouch", 0);
    val::set("squest", "allow_last_stand", 0);
    val::set("squest", "allow_battlechatter_vo", 0);
    val::set("squest", "damage", 0);
    val::set("squest", "death", 0);
    val::set("squest", "interactions", 0);
    val::set("squest", "item_pickup", 0);
    val::set("squest", "killstreaks", 0);
    val::set("squest", "melee", 0);
    val::set("squest", "allow_movement", 0);
    val::set("squest", "offhand_weapons", 0);
    val::set("squest", "allow_ping", 0);
    val::set("squest", "prone", 0);
    val::set("squest", "allow_scripted_bgb_use", 0);
    val::set("squest", "supers", 0);
    val::set("squest", "fire", 0);
    val::set("squest", "weapon_pickup", 0);
    val::set("squest", "ignoreme", 1);
    val::set("squest", "ignore_playable_area_check", 1);
    val::set("squest", "round_spawning_ignore_player", 1);

    if(utility::ent_flag("field_upgrade_in_use")) {
      supers_mp::superusefinished();
    }

    return;
  }

  val::reset_all("squest");
  val::reset_all("focus");
}

function function_ea288a1204994a5b(var_b0e144194be51c26) {
  if(var_b0e144194be51c26) {
    val::set("progress", "allow_battlechatter_vo", 0);
    val::set("progress", "item_pickup", 0);
    val::set("progress", "allow_last_stand", 0);
    val::set("progress", "killstreaks", 0);
    val::set("progress", "allow_ping", 0);
    val::set("progress", "allow_scripted_bgb_use", 0);
    val::set("progress", "supers", 0);
    val::set("progress", "round_spawning_ignore_player", 1);
    return;
  }

  val::reset_all("progress");
}

function sq_transition() {
  level endon(#"hornet_mq_bossfight_fasttravel_started", #"hornet_mq_onryo_fight_fasttravel_started", #"hash_5264147b0f723f50");
  self endon(#"death");
  activateworldevent("we_vfx_camera_motes");
  s_start = utility::getStruct("transition_start");
  var_2b0c20cebe23ba0b = utility::spawn_model("tag_origin", s_start.origin, s_start.angles);
  var_15598453bb30f76e = self getcamerathirdperson();

  if(var_15598453bb30f76e) {
    self.var_15598453bb30f76e = 1;
    self setcamerathirdperson(0);
    self setclientomnvar("ui_toggle_third_person", 0);
  }

  val::set("sq_transition", "allow_toggle_third_person", 0);
  val::set("sq_transition", "freezecontrols", 1);
  val::set("sq_transition", "freezecontrols_allowlook", 1);
  var_4169338884b17622 = spawnscriptable(%"hash_6b69381a0e3b995", self.origin);
  var_4169338884b17622 setscriptablepartstate("visual", "sq_teleport");
  val::set("sq_hud", "show_hud", 0);
  val::set("squest", "weapon", 0);

  if(!self.var_99a9c058f9664c9c) {
    self setOrigin(var_2b0c20cebe23ba0b.origin);
    self setplayerangles(var_2b0c20cebe23ba0b.angles);
    self playerlinktodelta(var_2b0c20cebe23ba0b, "tag_origin", 0, 0, 0, 0, 0);
    path = [s_start.origin];

    for(node = s_start; isDefined(node.target); node = var_c27efcf4d873bd51) {
      var_c27efcf4d873bd51 = utility::getStruct(node.target);
      path[path.size] = var_c27efcf4d873bd51.origin;
    }

    level thread function_abf257f0b9587bc2(1);
  }

  wait 1;
  var_4169338884b17622 freescriptable();
  function_ab905ade457d70c6(1, "cer_zm_ruby_echoes_cave_intro");

  if(!self.var_99a9c058f9664c9c) {
    level utility::flag_set("twins_dialogue_playing");
    level thread overlord::playconversation(#"hash_fd53a89739d5404a", [self]);
  }

  level thread game_utility::fadetoblackforplayer(self, 0, 0.5);

  if(!self.var_99a9c058f9664c9c) {
    var_2b0c20cebe23ba0b thread utility::function_2159dd4196ff4b81(path, 37, 1, 0, 0, 1);
    wait 37 - 1.5;
  }

  level utility::flag_set("transition_outro");
  game_utility::fadetoblackforplayer(self, 1, 1);
  wait 2;
  level utility::flag_set("transition_done");

  if(self.var_15598453bb30f76e) {
    self setcamerathirdperson(1);
    self setclientomnvar("ui_toggle_third_person", 1);
  }

  level thread function_abf257f0b9587bc2(0);
  val::reset("sq_transition", "allow_toggle_third_person");
  val::reset("sq_transition", "freezecontrols");
  val::reset("sq_transition", "freezecontrols_allowlook");

  if(isDefined(var_2b0c20cebe23ba0b)) {
    var_2b0c20cebe23ba0b delete();
  }

  var_ed100f9a07836d02 = utility::getStruct("sq_pos");
  self setOrigin(var_ed100f9a07836d02.origin);
  self setplayerangles(var_ed100f9a07836d02.angles);
  function_ab905ade457d70c6(0, "cer_zm_ruby_echoes_cave_intro");
  function_ab905ade457d70c6(1, "cer_zm_ruby_echoes_cave");
  val::reset("squest", "weapon");
  level utility::flag_clear("twins_dialogue_playing");
}

function private function_c473ef2ca3032767(var_2618c0603ec357a0 = 0.5, var_42a43669a309a041 = 0.5) {
  self endon(#"death_or_disconnect");
  self playsoundtoplayer("evt_power_on_white_out", self);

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
  }

  n_target_alpha = 0.8;
  self.var_893a22cc81088643 fadeovertime(var_2618c0603ec357a0);
  self.var_893a22cc81088643.alpha = n_target_alpha;
  wait 1;
  self.var_893a22cc81088643 fadeovertime(var_42a43669a309a041);
  self.var_893a22cc81088643.alpha = 0;
  wait var_42a43669a309a041;

  if(isDefined(self.var_893a22cc81088643)) {
    self.var_893a22cc81088643 destroy();
  }
}

function private function_ab905ade457d70c6(var_b22e3cac0af0c307, str_bundle) {
  if(var_b22e3cac0af0c307) {
    pbgpostfxbundlestart(self, str_bundle);
    return;
  }

  pbgpostfxbundleend(self, str_bundle);
}

function function_fc391d4794d47d46(interact, player) {
  return {
    #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOICON"};
}

function function_ca72ec13bf33b972(var_6a8390f12c65981d) {
  self endon(#"death");

  if(var_6a8390f12c65981d) {
    n_rarity = 4;
    var_951c89546ec50477 = 3;
    self.current_weapon = self.currentweapon;
    zm_utility::function_d47920bb0d5fa327("hornet_sqquest_swordswitch");
    zm_utility::function_92275a9d3969d91d();
    spawnoptions = common_item::function_bc5ff2958b71a708(self.origin);
    var_298fe7dcdb17fe4f = [];
    var_298fe7dcdb17fe4f["perks"] = [];

    foreach(perk in self.perks_active) {
      data = {
        #permanent: self.perma_perks && arraycontains(self.perma_perks, perk), #bought: self.var_9617244d7b4c2ae0 && self.var_9617244d7b4c2ae0[perk], #ref: perk
      };
      var_298fe7dcdb17fe4f["perks"][var_298fe7dcdb17fe4f["perks"].size] = data;
    }

    zombie_perks::function_89001bef9994a3cb(1);
    self.var_298fe7dcdb17fe4f = var_298fe7dcdb17fe4f;
    wait 0.5;
    weapon = makeweapon(%"sat_me_elnath_mp", ["sat_rec_me_elnath_dissolve"]);
    item_weapon::function_96add18b226ff731(weapon);
    item_weapon::function_40e1cbd0e1f47d1a(weapon, n_rarity);
    self switchtoweapon(weapon);
    self.var_36b68ee90f4ff072 = weapon;
    return;
  }

  if(!isDefined(self.var_26f437a4c6495be8)) {
    self.var_36b68ee90f4ff072 = undefined;

    if(isDefined(self.var_298fe7dcdb17fe4f["perks"])) {
      foreach(perk in self.var_298fe7dcdb17fe4f["perks"]) {
        zombie_perks::give_perk(perk.ref, perk.bought, 0, undefined, perk.permanent);
        waitframe();
      }
    }

    if(self.a_saved_weapons) {
      zm_utility::function_663d59490abc834f(self.current_weapon);
    }
  }
}

function function_351065181d1590dd() {
  var_aa6a7d050293c5f2 = [];

  foreach(zone_name, zone_struct in level.zone_manager.inited_defs) {
    if(issubstr(zone_name, "takeo")) {
      var_aa6a7d050293c5f2[var_aa6a7d050293c5f2.size] = zone_name;
    }
  }

  return var_aa6a7d050293c5f2;
}

function function_75a9f496a1c29bb9() {
  var_a77bb00f025e9731 = function_351065181d1590dd();

  foreach(var_4cdafb4532dd9de4 in var_a77bb00f025e9731) {
    zone_spawner::function_2ce7db1d59b307d8(var_4cdafb4532dd9de4);
  }
}

function function_938560acbeb9881f() {
  level endon(#"hornet_mq_bossfight_fasttravel_started", #"hornet_mq_onryo_fight_fasttravel_started", #"hash_5264147b0f723f50");
  self endon(#"death");
  level.var_666a392ace1245bb = [];
  level.var_d1a317e0dabbfa14 = 0;
  level.var_891a57139f32fabf = [];
  level.var_f11a1936aefc000c = 0;
  level.var_5b433a669aca2713 = [];
  level.var_733b43b2c0ebf766 = 0;
  s_center = utility::getStruct("arena_1_center");
  s_spawn = utility::getStructArray("arena_1_spawn_1st");
  var_c04fe6401200c960 = utility::getStructArray("arena_1_spawn");
  thread function_3652b0485e263985();
  thread function_ec810f013ce9dc70(getdvarint(@ "hash_df46a6be68bff5bf", 90));
  function_c30b8aba4384e71a(s_center);
  function_7f332a44b75c254d(1);
  function_5f5a4c78392f70e1(s_spawn, "zombie_hellhound");
  wait 1.5;
  level thread function_8b13aa4b6dd7b33e();
  function_5f5a4c78392f70e1(var_c04fe6401200c960, "zombie_hellhound");
  level thread function_9773e79da1b81112();

  while(true) {
    if(!level.var_d1a317e0dabbfa14) {
      level utility::flag_set("hellhounds_done");
      level utility::flag_set("completed_sq_step_1");
      break;
    }

    wait 1;
  }

  s_center = utility::getStruct("arena_2_center");
  function_c30b8aba4384e71a(s_center);
  level notify(#"end_timer");
  thread function_ec810f013ce9dc70(getdvarint(@ "hash_df46a7be68bff7f2", 120));
  function_7f332a44b75c254d(1);
  activateworldevent("we_vfx_zm_hornet_sq_spaces_ambient");
  function_5d3f74a19fde0a77();

  while(true) {
    if(!level.var_f11a1936aefc000c) {
      level utility::flag_set("scorch_done");
      level utility::flag_set("completed_sq_step_2");
      break;
    }

    wait 1;
  }

  s_center = utility::getStruct("arena_3_center");
  function_c30b8aba4384e71a(s_center);
  level utility::flag_set("final_battle");
  level notify(#"end_timer");
  thread function_ec810f013ce9dc70(getdvarint(@ "hash_df46a8be68bffa25", 240));
  level thread function_574ca898ad0bcc6c();
  function_7f332a44b75c254d(1);
}

function function_c30b8aba4384e71a(s_center) {
  level endon(#"hornet_mq_bossfight_fasttravel_started", #"hornet_mq_onryo_fight_fasttravel_started", #"hash_5264147b0f723f50");
  self endon(#"death");
  var_92b21ca8efb6aef2 = squared(s_center.radius);

  while(distance2dsquared(self.origin, s_center.origin) >= var_92b21ca8efb6aef2) {
    wait 1;
  }

  if(isDefined(s_center.script_noteworthy)) {
    level utility::flag_set(s_center.script_noteworthy);
  }
}

function function_5f5a4c78392f70e1(var_c04fe6401200c960, var_ff75798b22968d50) {
  level endon(#"hornet_mq_bossfight_fasttravel_started", #"hornet_mq_onryo_fight_fasttravel_started", #"hash_5264147b0f723f50");

  if(isstruct(var_c04fe6401200c960)) {
    var_c04fe6401200c960 = [var_c04fe6401200c960];
  }

  for(i = 0; i < var_c04fe6401200c960.size; i++) {
    var_ea616919227739f = agent_manager::spawn_agent(var_ff75798b22968d50, var_c04fe6401200c960[i].origin, var_c04fe6401200c960[i].angles, "team_two_hundred");

    if(isDefined(var_ea616919227739f)) {
      var_ea616919227739f thread function_e4c8787c3f3f4e6b();
      var_ea616919227739f thread function_b31cd313e8893e77();

      if(var_ff75798b22968d50 == "zombie_hellhound") {
        level.var_666a392ace1245bb[level.var_666a392ace1245bb.size] = var_ea616919227739f;
        var_ea616919227739f thread function_1ece6d49fbd4527b();
        var_ea616919227739f thread function_e1d4399815731afc(var_c04fe6401200c960[i]);
        level.var_d1a317e0dabbfa14++;
        wait 0.75;
      } else if(var_ff75798b22968d50 == "zombie_base_armored_agni") {
        level.var_891a57139f32fabf[level.var_891a57139f32fabf.size] = var_ea616919227739f;
        level.var_f11a1936aefc000c++;
        var_ea616919227739f thread function_fa2729fa362bdfad(var_c04fe6401200c960[i]);
        var_ea616919227739f thread function_d8e6e72e257f307c();
      } else if(var_ff75798b22968d50 == "sat_spawner_zombie_base_zm_hornet_sq_samurai") {
        level.var_5b433a669aca2713[level.var_5b433a669aca2713.size] = var_ea616919227739f;
        level.var_733b43b2c0ebf766++;
        var_ea616919227739f thread function_fa2729fa362bdfad(var_c04fe6401200c960[i]);
        var_ea616919227739f thread function_80c9aa5438294f10();
        var_ea616919227739f thread function_9395b53b1faf262a();
        var_ea616919227739f zombie_utils::function_a8ce00e0448cb6f0("run", "sq", 6);
      }
    }

    wait 0.25;
  }
}

function function_58b30884fc3ec7e0(s_spawn) {
  s_spawn.script_animation = "spawn";
  zone_spawner::function_ce10e453e7f7bb8e(s_spawn);
}

function function_e1d4399815731afc(s_spawn) {
  level endon(#"hornet_mq_bossfight_fasttravel_started", #"hornet_mq_onryo_fight_fasttravel_started", #"hash_5264147b0f723f50");
  self endon(#"death");
  function_58b30884fc3ec7e0(s_spawn);
  thread function_1baaf31771ed97e0(s_spawn);
  var_be17fae8e83d6e7b = utility::getStruct(s_spawn.target);
  self setgoalpos(var_be17fae8e83d6e7b.origin, 8);
  self waittill(#"hash_6bd38dcef38d92e2");
  self.var_2b0c20cebe23ba0b = utility::spawn_model("tag_origin", self.origin, self.angles);
  self linkTo(self.var_2b0c20cebe23ba0b);
  waitframe();
  wait 1.5;
  thread function_bb65cada8a7796cf();
}

function function_1baaf31771ed97e0(s_spawn) {
  level endon(#"hornet_mq_bossfight_fasttravel_started", #"hornet_mq_onryo_fight_fasttravel_started", #"hash_5264147b0f723f50");
  self endon(#"death");
  zombie_utils::function_a8ce00e0448cb6f0("run", "side_quest", 99);
  thread function_3261700c9e39ad9c(s_spawn);
  self waittill(#"attack");
  utility::ent_flag_set("attack");

  if(isDefined(self.var_2b0c20cebe23ba0b)) {
    self.var_2b0c20cebe23ba0b delete();
  }
}

function function_bb65cada8a7796cf() {
  level endon(#"hornet_mq_bossfight_fasttravel_started", #"hornet_mq_onryo_fight_fasttravel_started", #"hash_5264147b0f723f50");
  self endon(#"attack", #"death");
  self.var_2b0c20cebe23ba0b = utility::spawn_model("tag_origin", self.origin, self.angles);
  self linkTo(self.var_2b0c20cebe23ba0b);

  while(true) {
    if(utility::ent_flag("attack") || level utility::flag("attack")) {
      break;
    }

    var_c92fd117651f9a60 = vectortoangles(level.var_5ef1853dde7df266.origin - self.var_2b0c20cebe23ba0b.origin);
    self.var_2b0c20cebe23ba0b rotateTo(var_c92fd117651f9a60, 0.1);
    self.var_2b0c20cebe23ba0b waittill(#"rotatedone");
  }

  if(isDefined(self.var_2b0c20cebe23ba0b)) {
    self.var_2b0c20cebe23ba0b delete();
  }
}

function function_1ece6d49fbd4527b() {
  self waittill(#"death");

  if(isDefined(self.var_2b0c20cebe23ba0b)) {
    self.var_2b0c20cebe23ba0b delete();
  }

  level.var_d1a317e0dabbfa14--;
}

function function_3261700c9e39ad9c(s_spawn) {
  level endon(#"hornet_mq_bossfight_fasttravel_started", #"hornet_mq_onryo_fight_fasttravel_started", #"hash_5264147b0f723f50");
  self endon(#"death", #"attack");
  var_be17fae8e83d6e7b = utility::getStruct(s_spawn.target);
  var_92b21ca8efb6aef2 = squared(var_be17fae8e83d6e7b.radius);

  while(true) {
    if(isDefined(level.var_5ef1853dde7df266) && distance2dsquared(self.origin, level.var_5ef1853dde7df266.origin) <= var_92b21ca8efb6aef2) {
      level utility::flag_set("attack");
      self notify(#"attack");
    }

    wait 0.1;
  }
}

function function_9773e79da1b81112() {
  level endon(#"hornet_mq_bossfight_fasttravel_started", #"hornet_mq_onryo_fight_fasttravel_started", #"hash_5264147b0f723f50");
  level.var_666a392ace1245bb = arrayrandomize(level.var_666a392ace1245bb);

  for(i = 0; i < level.var_666a392ace1245bb.size; i++) {
    wait randomfloatrange(1.5, 2.5);

    if(isalive(level.var_666a392ace1245bb[i])) {
      level.var_666a392ace1245bb[i] notify(#"attack");
    }
  }
}

function function_8b13aa4b6dd7b33e(v_org) {
  level endon(#"hornet_mq_bossfight_fasttravel_started", #"hornet_mq_onryo_fight_fasttravel_started", #"hash_5264147b0f723f50");
  wait 1;
  level.var_92f81be3ffbd28a9 utility::function_32b24db3127bff40("visual", "fire_loop");
  activateworldevent("we_vfx_hornet_sq_arena_1_fire_01");
  level thread function_727014d6ccd969be(1, 1);
  wait 2;
  activateworldevent("we_vfx_hornet_sq_arena_1_fire_02");
  level thread function_727014d6ccd969be(1, 2);
  wait 0.25;
  activateworldevent("we_vfx_hornet_sq_arena_1_fire_10");
  level thread function_727014d6ccd969be(1, 10);
  wait 1.5;
  activateworldevent("we_vfx_hornet_sq_arena_1_fire_03");
  level thread function_727014d6ccd969be(1, 3);
  wait 0.1;
  activateworldevent("we_vfx_hornet_sq_arena_1_fire_09");
  level thread function_727014d6ccd969be(1, 9);
  wait 2;
  activateworldevent("we_vfx_hornet_sq_arena_1_fire_04");
  level thread function_727014d6ccd969be(1, 4);
  wait 0.2;
  activateworldevent("we_vfx_hornet_sq_arena_1_fire_08");
  level thread function_727014d6ccd969be(1, 8);
  wait 1.5;
  activateworldevent("we_vfx_hornet_sq_arena_1_fire_07");
  level thread function_727014d6ccd969be(1, 7);
  wait 0.1;
  activateworldevent("we_vfx_hornet_sq_arena_1_fire_05");
  level thread function_727014d6ccd969be(1, 5);
  wait 1;
  activateworldevent("we_vfx_hornet_sq_arena_1_fire_06");
  level thread function_727014d6ccd969be(1, 6);
}

function function_727014d6ccd969be(var_79bdfdacb52a708c, var_b61e464adec53205) {
  level endon(#"hornet_mq_bossfight_fasttravel_started", #"hornet_mq_onryo_fight_fasttravel_started", #"hash_5264147b0f723f50", "stop_fire_" + var_79bdfdacb52a708c);

  if(isDefined(level.var_5ef1853dde7df266)) {
    level.var_5ef1853dde7df266 endon(#"death");
  }

  var_da77fd45804d2fc = utility::getStruct("arena_" + var_79bdfdacb52a708c + "_fire_" + var_b61e464adec53205);

  if(!isDefined(var_da77fd45804d2fc)) {
    return;
  }

  n_radius = squared(var_da77fd45804d2fc.radius);

  while(level.var_5ef1853dde7df266 && var_da77fd45804d2fc) {
    if(distance2dsquared(level.var_5ef1853dde7df266.origin, var_da77fd45804d2fc.origin) < n_radius && !level.var_5ef1853dde7df266 player::isinlaststand()) {
      level.var_5ef1853dde7df266 utility::function_32b24db3127bff40("burning", "active");
      level.var_5ef1853dde7df266 effect_burn::burn(1, 50, 1, var_da77fd45804d2fc, "arena_fire");
    } else {
      level.var_5ef1853dde7df266 utility::function_32b24db3127bff40("burning", "neutral");
    }

    wait 1;
  }
}

function function_5d24163f395d7c4f() {
  level endon(#"hornet_mq_bossfight_fasttravel_started", #"hornet_mq_onryo_fight_fasttravel_started", #"hash_5264147b0f723f50");
  self endon(#"hash_fcfd885de5a5e412");

  if(isDefined(level.var_5ef1853dde7df266)) {
    level.var_5ef1853dde7df266 endon(#"death");
  }

  if(!isDefined(self)) {
    return;
  }

  n_radius = squared(self.radius);

  while(true) {
    if(distance2dsquared(level.var_5ef1853dde7df266.origin, self.origin) < n_radius && !level.var_5ef1853dde7df266 player::isinlaststand() && isDefined(level.var_5ef1853dde7df266) && isDefined(self)) {
      level.var_5ef1853dde7df266 utility::function_32b24db3127bff40("burning", "active");
      level.var_5ef1853dde7df266 effect_burn::burn(1, 50, 1, self, "arena_fire");
    } else {
      level.var_5ef1853dde7df266 utility::function_32b24db3127bff40("burning", "neutral");
    }

    wait 1;
  }
}

function function_5d3f74a19fde0a77() {
  level endon(#"hornet_mq_bossfight_fasttravel_started", #"hornet_mq_onryo_fight_fasttravel_started", #"hash_5264147b0f723f50");
  var_fb1f92f5a18047d0 = utility::getStructArray("arena_fire_approach");
  var_3165c99006f7c948 = utility::getStruct("arena_2_center");
  var_c04fe6401200c960 = utility::getStructArray("arena_2_spawn");
  var_2385148d8f7930c = utility::getStructArray("arena_2_spawn_reinforce");
  level utility::flag_wait(var_3165c99006f7c948.script_noteworthy);

  foreach(var_da77fd45804d2fc in var_fb1f92f5a18047d0) {
    var_da77fd45804d2fc.var_be17fae8e83d6e7b = utility::getStruct(var_da77fd45804d2fc.target);
    var_da77fd45804d2fc.e_mover = utility::spawn_model("tag_origin", var_da77fd45804d2fc.origin, var_da77fd45804d2fc.angles);
    var_da77fd45804d2fc.var_895a54f09bac963d = spawnscriptable(%"hash_6b69381a0e3b995", var_da77fd45804d2fc.origin, var_da77fd45804d2fc.angles);
    var_da77fd45804d2fc.var_895a54f09bac963d utility::function_32b24db3127bff40("visual", "fire_exit");
    var_da77fd45804d2fc.var_895a54f09bac963d utility::scriptable_setparententity(var_da77fd45804d2fc.e_mover);
    var_da77fd45804d2fc.e_mover moveTo(var_da77fd45804d2fc.var_be17fae8e83d6e7b.origin, 6);
    var_da77fd45804d2fc.var_895a54f09bac963d thread function_c922be370e007354("scorch_vo", 3);
  }

  wait 2.5;
  level thread function_4d5fe8c4e0cc225f();
  function_5f5a4c78392f70e1(var_c04fe6401200c960, "zombie_base_armored_agni");
  level utility::flag_set("scorch_vo");

  foreach(var_da77fd45804d2fc in var_fb1f92f5a18047d0) {
    var_da77fd45804d2fc.e_mover delete();
  }

  level.var_92f818e3ffbd2210 setscriptablepartstate("visual", "fire_loop");

  if(isDefined(level.var_5ef1853dde7df266)) {
    level.var_5ef1853dde7df266 thread function_bb719f86dc63c1be();
  }

  wait 5;
  function_5f5a4c78392f70e1(var_2385148d8f7930c, "zombie_base_armored_agni");
  level utility::flag_set("scorch_reinforce");
}

function function_4d5fe8c4e0cc225f() {
  level endon(#"hornet_mq_bossfight_fasttravel_started", #"hornet_mq_onryo_fight_fasttravel_started", #"hash_5264147b0f723f50");
  activateworldevent("we_vfx_hornet_sq_arena_2_fire_16");
  level thread function_727014d6ccd969be(2, 16);
  wait 1;
  activateworldevent("we_vfx_hornet_sq_arena_2_fire_15");
  level thread function_727014d6ccd969be(2, 15);
  wait 1;
  activateworldevent("we_vfx_hornet_sq_arena_2_fire_01");
  level thread function_727014d6ccd969be(2, 1);
  wait 1;
  activateworldevent("we_vfx_hornet_sq_arena_2_fire_14");
  level thread function_727014d6ccd969be(2, 14);
  wait 1;
  activateworldevent("we_vfx_hornet_sq_arena_2_fire_02");
  level thread function_727014d6ccd969be(2, 2);
  wait 1;
  activateworldevent("we_vfx_hornet_sq_arena_2_fire_13");
  level thread function_727014d6ccd969be(2, 13);
  wait 1;
  activateworldevent("we_vfx_hornet_sq_arena_2_fire_03");
  level thread function_727014d6ccd969be(2, 3);
  level utility::flag_wait("scorch_reinforce");
  activateworldevent("we_vfx_hornet_sq_arena_2_fire_12");
  level thread function_727014d6ccd969be(2, 12);
  wait 0.25;
  activateworldevent("we_vfx_hornet_sq_arena_2_fire_04");
  level thread function_727014d6ccd969be(2, 4);
  wait 0.25;
  activateworldevent("we_vfx_hornet_sq_arena_2_fire_11");
  level thread function_727014d6ccd969be(2, 11);
  wait 0.25;
  activateworldevent("we_vfx_hornet_sq_arena_2_fire_05");
  level thread function_727014d6ccd969be(2, 5);
  wait 0.25;
  activateworldevent("we_vfx_hornet_sq_arena_2_fire_10");
  level thread function_727014d6ccd969be(2, 10);
  wait 0.25;
  activateworldevent("we_vfx_hornet_sq_arena_2_fire_06");
  level thread function_727014d6ccd969be(2, 6);
  wait 0.25;
  activateworldevent("we_vfx_hornet_sq_arena_2_fire_09");
  level thread function_727014d6ccd969be(2, 9);
  wait 0.25;
  activateworldevent("we_vfx_hornet_sq_arena_2_fire_07");
  level thread function_727014d6ccd969be(2, 7);
  wait 0.25;
  activateworldevent("we_vfx_hornet_sq_arena_2_fire_08");
  level thread function_727014d6ccd969be(2, 8);

  if(isDefined(level.var_5ef1853dde7df266)) {
    level.var_5ef1853dde7df266 thread function_2424ff5825b058d8();
    level.var_5ef1853dde7df266 thread function_9525914be5e69e21();
  }
}

function function_abf257f0b9587bc2(var_b0e144194be51c26) {
  level endon(#"hornet_mq_bossfight_fasttravel_started", #"hornet_mq_onryo_fight_fasttravel_started", #"hash_5264147b0f723f50");

  if(var_b0e144194be51c26) {
    wait 18;
    activateworldevent("we_vfx_hornet_sq_arena_2_fire_08");
    wait 0.65;
    activateworldevent("we_vfx_hornet_sq_arena_2_fire_07");
    wait 0.65;
    activateworldevent("we_vfx_hornet_sq_arena_2_fire_09");
    wait 0.65;
    activateworldevent("we_vfx_hornet_sq_arena_2_fire_06");
    wait 0.65;
    activateworldevent("we_vfx_hornet_sq_arena_2_fire_10");
    wait 0.65;
    activateworldevent("we_vfx_hornet_sq_arena_2_fire_10");
    wait 0.65;
    activateworldevent("we_vfx_hornet_sq_arena_2_fire_05");
    wait 0.65;
    activateworldevent("we_vfx_hornet_sq_arena_2_fire_11");
    wait 0.65;
    activateworldevent("we_vfx_hornet_sq_arena_2_fire_04");
    wait 0.65;
    activateworldevent("we_vfx_hornet_sq_arena_2_fire_12");
    wait 0.65;
    activateworldevent("we_vfx_hornet_sq_arena_2_fire_03");
    wait 0.65;
    activateworldevent("we_vfx_hornet_sq_arena_2_fire_13");
    wait 0.65;
    activateworldevent("we_vfx_hornet_sq_arena_2_fire_02");
    wait 0.65;
    activateworldevent("we_vfx_hornet_sq_arena_2_fire_14");
    wait 0.65;
    activateworldevent("we_vfx_hornet_sq_arena_2_fire_01");
    wait 0.65;
    activateworldevent("we_vfx_hornet_sq_arena_2_fire_15");
    wait 0.65;
    activateworldevent("we_vfx_hornet_sq_arena_2_fire_16");
    return;
  }

  if(isDefined(level.var_5ef1853dde7df266)) {
    level.var_5ef1853dde7df266 setscriptablepartstate("hornet_sq", "camera_off");
  }

  for(i = 1; i < 17; i++) {
    if(i < 10) {
      deactivateworldevent("we_vfx_hornet_sq_arena_2_fire_0" + i);
      continue;
    }

    deactivateworldevent("we_vfx_hornet_sq_arena_2_fire_" + i);
  }
}

function function_2424ff5825b058d8() {
  level endon(#"hornet_mq_bossfight_fasttravel_started", #"hornet_mq_onryo_fight_fasttravel_started", #"hash_5264147b0f723f50");
  self endon(#"death");
  self setscriptablepartstate("hornet_sq", "engulfed");
  t_fire_exit = getEnt("t_fire_exit", "targetname");

  while(true) {
    t_fire_exit waittill(#"trigger", ent);

    if(ent == self && !isDefined(ent.var_d983df8c03accc75)) {
      ent.var_d983df8c03accc75 = 1;
      self setscriptablepartstate("hornet_sq", "camera_off");
      return;
    }
  }
}

function function_9525914be5e69e21() {
  level endon(#"wall_jump", #"hash_5264147b0f723f50", #"hornet_mq_bossfight_fasttravel_started", #"hornet_mq_onryo_fight_fasttravel_started");
  self endon(#"death");
  t_wall_jump = getEnt("t_wall_jump", "targetname");

  while(true) {
    t_wall_jump waittill(#"trigger", ent);

    if(ent == self && !isDefined(ent.var_c1bf15639f3c206d)) {
      ent.var_c1bf15639f3c206d = 1;
      level utility::flag_set("wall_jump");
      return;
    }
  }
}

function function_d8e6e72e257f307c() {
  self waittill(#"death");
  level.var_f11a1936aefc000c--;
}

function function_574ca898ad0bcc6c() {
  level endon(#"hornet_mq_bossfight_fasttravel_started", #"hornet_mq_onryo_fight_fasttravel_started", #"hash_5264147b0f723f50");
  level.var_fca570d05b93e46e = [];
  var_c04fe6401200c960 = utility::getStructArray("arena_3_spawn");
  function_5f5a4c78392f70e1(var_c04fe6401200c960, "sat_spawner_zombie_base_zm_hornet_sq_samurai");
  wait 5;
  var_c04fe6401200c960 = utility::getStructArray("arena_3_reinforce");
  function_5f5a4c78392f70e1(var_c04fe6401200c960, "sat_spawner_zombie_base_zm_hornet_sq_samurai");
  level.var_ad15c4e8c7178e23 = var_c04fe6401200c960.size;
  level utility::flag_wait("samurai_done");
  wait 2;
  level utility::flag_clear("samurai_done");
  level musicbank_utility::function_5aca66c390aa347d(level.var_5ef1853dde7df266, #"hash_95641dbf45cc67c3");

  foreach(var_b4ccff30d877fa31 in level.var_fca570d05b93e46e) {
    level thread function_ec2ad5103ddddef1(var_b4ccff30d877fa31);
  }
}

function function_ec2ad5103ddddef1(var_b4ccff30d877fa31) {
  level endon(#"hornet_mq_bossfight_fasttravel_started", #"hornet_mq_onryo_fight_fasttravel_started", #"hash_5264147b0f723f50");
  var_7eeca3426600cbba = utility::spawn_model("tag_origin", var_b4ccff30d877fa31, (0, 0, 0));
  var_7eeca3426600cbba.var_8a93c8d541818cdf = spawnscriptable(%"zm_sat_hornet_pap_fx", var_7eeca3426600cbba.origin, var_7eeca3426600cbba.angles);
  waitframe();
  var_7eeca3426600cbba.var_8a93c8d541818cdf utility::function_32b24db3127bff40("visual", "katana_spawn");
  var_7eeca3426600cbba.var_8a93c8d541818cdf utility::scriptable_setparententity(var_7eeca3426600cbba);
  wait 1;
  var_7eeca3426600cbba.var_8a93c8d541818cdf utility::function_32b24db3127bff40("visual", "katana_trail");
  wait 0.5;
  var_7eeca3426600cbba thread function_61ecd43ef1c7521();
}

function function_61ecd43ef1c7521() {
  level endon(#"hornet_mq_bossfight_fasttravel_started", #"hornet_mq_onryo_fight_fasttravel_started", #"hash_5264147b0f723f50", #"mq_step_35_complete");
  var_f59f629951d5c376 = utility::getStruct("sq_boss");
  self movez(60, 2);
  self waittill(#"movedone");
  wait randomfloatrange(1, 1.5);
  self moveTo(var_f59f629951d5c376.origin + (0, 0, 40), 1);
  self waittill(#"movedone");
  self.var_8a93c8d541818cdf freescriptable();
  self delete();
  level.var_ad15c4e8c7178e23--;

  if(!level.var_ad15c4e8c7178e23) {
    level thread function_80930ab25114f511();
  }
}

function function_80930ab25114f511() {
  level endon(#"hornet_mq_bossfight_fasttravel_started", #"hornet_mq_onryo_fight_fasttravel_started", #"hash_5264147b0f723f50", #"mq_step_35_complete");

  if(isDefined(level.var_5ef1853dde7df266)) {
    level.var_5ef1853dde7df266 endon(#"death");
  }

  s_spawn = utility::getStruct("sq_boss");

  if(isDefined(level.var_5ef1853dde7df266)) {
    var_c92fd117651f9a60 = vectortoangles(level.var_5ef1853dde7df266.origin - s_spawn.origin);
  } else {
    var_c92fd117651f9a60 = s_spawn.angles;
  }

  level.var_6377e097a582f524 = utility::spawn_model(%"sat_wm_me_elnath", s_spawn.origin + (0, 0, 40), var_c92fd117651f9a60);
  var_8a93c8d541818cdf = spawnscriptable(%"hash_6b69381a0e3b995", level.var_6377e097a582f524.origin + (0, 0, 20));
  waitframe();
  var_8a93c8d541818cdf setscriptablepartstate("visual", "onryo_spawn");
  var_c92fd117651f9a60 = vectortoangles(vectorNormalize(level.var_5ef1853dde7df266.origin - s_spawn.origin));
  var_c92fd117651f9a60 = (0, var_c92fd117651f9a60[1], 0);
  var_ea616919227739f = agent_manager::spawn_agent("zombie_orion_hvt_sq", s_spawn.origin, var_c92fd117651f9a60, "team_two_hundred");

  if(isDefined(var_ea616919227739f)) {
    var_ea616919227739f.var_2cbc6c4c75a41aee = 1;
    var_ea616919227739f zombie_utils::function_b9f07a39b299f9d6(level.var_37cf7e3cad2ca8b6);
    var_ea616919227739f thread function_b31cd313e8893e77();
    var_ea616919227739f.var_1c0e0c6ae48aa459 = 1;
    var_ea616919227739f.spawn_fast = 1;
    var_acd8400c1dae5884 = spawnscriptable(%"hash_6b69381a0e3b995", var_ea616919227739f.origin);
    waitframe();
    var_acd8400c1dae5884 setscriptablepartstate("visual", "oni_spawn");

    if(!isDefined(level.var_37cf7e3cad2ca8b6)) {
      level.var_37cf7e3cad2ca8b6 = 15;
    }

    var_ea616919227739f thread function_e4c8787c3f3f4e6b(1);
    var_ea616919227739f thread function_a8b0455763c9d8d3();
    var_ea616919227739f thread function_1ec3245f093fca84();
    wait 1;
    var_8a93c8d541818cdf freescriptable();
    var_acd8400c1dae5884 freescriptable();
    wait 1;
    level.var_6377e097a582f524 hide();
    level utility::flag_set("takeshi");
  }
}

function function_1ec3245f093fca84() {
  level endon(#"hornet_mq_bossfight_fasttravel_started", #"hornet_mq_onryo_fight_fasttravel_started", #"hash_5264147b0f723f50");
  self endon(#"death", #"detach");
  var_361da79f0252fec = self.health;
  var_6bb4dc0b16a4fc0e = int(var_361da79f0252fec * 0.75);
  var_804f2a91cd329af5 = int(var_361da79f0252fec * 0.5);
  var_e38b8b1ec317e265 = int(var_361da79f0252fec * 0.25);

  while(true) {
    self waittill(#"damage", damage, attacker, direction_vec, point, meansofdeath, modelname, tagname, partname, idflags, objweapon, origin, angles, normal, inflictor);

    if(self.health <= var_6bb4dc0b16a4fc0e && !isDefined(self.var_dc0a8f90e5e7f872)) {
      self.var_dc0a8f90e5e7f872 = 1;
      thread function_180b81fd58c78fe3(2);
      continue;
    }

    if(self.health <= var_804f2a91cd329af5 && !isDefined(self.var_7b3eda0990b0ffa1)) {
      self.var_7b3eda0990b0ffa1 = 1;
      thread function_180b81fd58c78fe3(3);
      continue;
    }

    if(self.health <= var_e38b8b1ec317e265 && !isDefined(self.var_3253f155cb5da581)) {
      self.var_3253f155cb5da581 = 1;
      thread function_180b81fd58c78fe3(4);
    }
  }
}

function function_80c9aa5438294f10() {
  v_org = self gettagorigin("j_mid_ri_1");
  v_ang = self gettagangles("j_mid_ri_1");
  knife = utility::spawn_model(%"execution_p47_me_sword01_v0", v_org, v_ang);
  knife linkTo(self, "j_mid_ri_1", (0, 1, 0), (180, 180, 180));
  knife thread function_fd346ae1020b55ef(self);
}

function function_fd346ae1020b55ef(zombie) {
  zombie waittill(#"death");
  self delete();
}

function function_9395b53b1faf262a() {
  level endon(#"hornet_mq_bossfight_fasttravel_started", #"hornet_mq_onryo_fight_fasttravel_started", #"hash_5264147b0f723f50");
  self waittill(#"death");
  level.var_fca570d05b93e46e[level.var_fca570d05b93e46e.size] = self.origin;
  level.var_733b43b2c0ebf766--;

  if(!level.var_733b43b2c0ebf766) {
    level utility::flag_set("samurai_done");
  }
}

function function_a8b0455763c9d8d3() {
  level endon(#"hornet_mq_bossfight_fasttravel_started", #"hornet_mq_onryo_fight_fasttravel_started", #"hash_5264147b0f723f50");
  self waittill(#"death");
  level notify(#"end_timer");
  level utility::flag_set("bro_done");

  if(isDefined(level.var_5ef1853dde7df266)) {
    level.var_5ef1853dde7df266 function_7f332a44b75c254d(0);
  }

  level.var_6377e097a582f524 unlink();
  waitframe();
  var_c5fb7b9c0ca383b7 = utility::getStruct("sq_exit_item");
  var_2b0c20cebe23ba0b = utility::spawn_model("tag_origin", level.var_6377e097a582f524.origin);
  level.var_6377e097a582f524 linkTo(var_2b0c20cebe23ba0b);
  waitframe();
  level.var_6377e097a582f524 rotatepitch(720, 1);
  var_af18b3855614b3a8 = (level.var_6377e097a582f524.origin + var_c5fb7b9c0ca383b7.origin) / 2 + (0, 0, 200);
  var_2b0c20cebe23ba0b thread utility::function_8001268940441423(level.var_6377e097a582f524.origin, var_c5fb7b9c0ca383b7.origin, var_af18b3855614b3a8, 1, undefined, 1);
  var_2b0c20cebe23ba0b utility::waittill_any_timeout(3.1, "off_bezier_curve");
  var_2b0c20cebe23ba0b delete();
  level.var_6377e097a582f524 delete();
  var_92515c1c7e997dfb = spawnscriptable(%"hash_6b69381a0e3b995", var_c5fb7b9c0ca383b7.origin, var_c5fb7b9c0ca383b7.angles);
  var_92515c1c7e997dfb setscriptablepartstate("visual", "katana_reveal");
  level.var_cd7c72b72f141df4 = utility::spawn_model("sat_wm_me_elnath", var_c5fb7b9c0ca383b7.origin, var_c5fb7b9c0ca383b7.angles);
  playsoundatpos(var_c5fb7b9c0ca383b7.origin, "evt_hornet_sq_sword_appear");
  wait 1;
  level.var_5ef1853dde7df266 thread function_c81e7738b703d3be(vectortoangles(level.var_cd7c72b72f141df4.origin - level.var_5ef1853dde7df266 utility::function_cb612570614b3()), 3, 1);
  function_13b98587f2622369();
  wait 3.5;

  if(isDefined(level.var_5ef1853dde7df266)) {
    level.var_5ef1853dde7df266 setscriptablepartstate("hornet_sq", "hair_on");
  }

  wait 1;
  level thread function_1ac86d519cc66bfd();
  level.var_cd7c72b72f141df4 delete_after_time(8);
  var_92515c1c7e997dfb freescriptable();
  level utility::flag_set("completed_sq_step_3");
}

function function_180b81fd58c78fe3(var_c930de9b95c7b6dd) {
  level endon(#"hornet_mq_bossfight_fasttravel_started", #"hornet_mq_onryo_fight_fasttravel_started", #"hash_5264147b0f723f50");
  self endon(#"death");
  var_c04fe6401200c960 = utility::getStructArray("arena_3_final");
  var_c04fe6401200c960 = utility::get_array_of_farthest(self.origin, var_c04fe6401200c960);

  for(i = 0; i < var_c930de9b95c7b6dd; i++) {
    thread function_a6ed1ef7781383b7(var_c04fe6401200c960[i]);
    wait 0.5;
  }
}

function function_a6ed1ef7781383b7(s_spawn) {
  level endon(#"hornet_mq_bossfight_fasttravel_started", #"hornet_mq_onryo_fight_fasttravel_started", #"hash_5264147b0f723f50");
  self endon(#"death");
  v_pos = self gettagorigin("j_spine4");
  var_2b0c20cebe23ba0b = utility::spawn_model("tag_origin", v_pos, (0, 0, 0));
  var_2b0c20cebe23ba0b linkTo(self, "j_spine4");
  var_2b0c20cebe23ba0b.var_8a93c8d541818cdf = spawnscriptable(%"zm_sat_hornet_pap_fx", var_2b0c20cebe23ba0b.origin, var_2b0c20cebe23ba0b.angles);
  var_2b0c20cebe23ba0b.var_8a93c8d541818cdf thread delete_after_time(7);
  var_2b0c20cebe23ba0b thread delete_after_time(8);
  waitframe();
  var_2b0c20cebe23ba0b.var_8a93c8d541818cdf utility::function_32b24db3127bff40("visual", "katana_spawn");
  var_2b0c20cebe23ba0b.var_8a93c8d541818cdf utility::scriptable_setparententity(var_2b0c20cebe23ba0b);
  wait 2;
  var_2b0c20cebe23ba0b.var_8a93c8d541818cdf utility::function_32b24db3127bff40("visual", "katana_trail");
  waitframe();
  var_af18b3855614b3a8 = (var_2b0c20cebe23ba0b.origin + s_spawn.origin) / 2 + (0, 0, 200);
  var_2b0c20cebe23ba0b unlink();
  waitframe();
  var_2b0c20cebe23ba0b thread utility::function_8001268940441423(self gettagorigin("j_spine4"), s_spawn.origin, var_af18b3855614b3a8, 2, undefined, 1);
  var_2b0c20cebe23ba0b utility::waittill_any_timeout(3.1, "off_bezier_curve");
  var_acd8400c1dae5884 = spawnscriptable(%"hash_6b69381a0e3b995", s_spawn.origin, s_spawn.angles);
  var_acd8400c1dae5884 utility::function_32b24db3127bff40("visual", "samurai_spawn");
  var_acd8400c1dae5884 thread delete_after_time(8);

  if(!level utility::flag("bro_done")) {
    var_ea616919227739f = agent_manager::spawn_agent("sat_spawner_zombie_base_zm_hornet_sq_samurai", s_spawn.origin, s_spawn.angles, "team_two_hundred");

    if(isDefined(var_ea616919227739f)) {
      var_ea616919227739f thread function_e4c8787c3f3f4e6b();
      var_ea616919227739f thread function_80c9aa5438294f10();
      var_ea616919227739f thread function_b31cd313e8893e77();
      var_ea616919227739f zombie_utils::function_a8ce00e0448cb6f0("run", "sq", 6);
    }
  }

  wait 1;

  if(isDefined(var_2b0c20cebe23ba0b.var_8a93c8d541818cdf)) {
    var_2b0c20cebe23ba0b.var_8a93c8d541818cdf freescriptable();
  }

  if(isDefined(var_2b0c20cebe23ba0b)) {
    var_2b0c20cebe23ba0b delete();
  }

  if(isDefined(var_acd8400c1dae5884)) {
    var_acd8400c1dae5884 freescriptable();
  }
}

function delete_after_time(n_time) {
  self endon(#"death");
  wait n_time;

  if(isDefined(self)) {
    if(isent(self)) {
      self delete();
      return;
    }

    self freescriptable();
  }
}

function function_b31cd313e8893e77() {
  self endon(#"death");
  level utility::flag_wait("bro_done");
  thread zm_utility::function_5bbd540197e3fd(100);
}

function function_1ac86d519cc66bfd() {
  level endon(#"hornet_mq_bossfight_fasttravel_started", #"hornet_mq_onryo_fight_fasttravel_started", #"hash_5264147b0f723f50");

  if(!isDefined(level.var_5ef1853dde7df266)) {
    return;
  }

  level.var_5ef1853dde7df266 endon(#"death");
  level utility::flag_set("twins_dialogue_playing");
  level.var_5ef1853dde7df266 dialogue::say_dialogue("dx_zm_hoss_htsd_scar_tsdtakatln01", [level.var_5ef1853dde7df266]);
  wait 0.5;
  level.var_5ef1853dde7df266 dialogue::say_dialogue("dx_zm_hoss_htsd_scar_tsdtakatln02", [level.var_5ef1853dde7df266]);
  level utility::flag_clear("twins_dialogue_playing");
  level utility::flag_set("completed_sq_step_4");
  level.var_5ef1853dde7df266 thread function_e989b71efc8d526e("success");
}

function function_56648da1ef128b85() {
  level endon(#"hornet_mq_bossfight_fasttravel_started", #"hornet_mq_onryo_fight_fasttravel_started");
  self endon(#"death");
  level notify(#"hash_5264147b0f723f50", "bro_done");
  thread function_6943561c0d8f3b73(undefined, 3.5);
  self setscriptablepartstate("hornet_sq", "hair_on");
  wait 2;
  thread function_e989b71efc8d526e("death");
  var_32d7310b7c94c555 = utility::spawn_model("tag_origin", self.origin + (0, 0, 80), self.angles);
  level utility::flag_set("twins_dialogue_playing");
  var_32d7310b7c94c555 dialogue::say_dialogue("dx_zm_otka_aitk_ortk_aiorpldthcmtc", [self]);
  level utility::flag_clear("twins_dialogue_playing");
}

function function_e989b71efc8d526e(var_66071b7285da1614) {
  level endon(#"hornet_mq_bossfight_fasttravel_started", #"hornet_mq_onryo_fight_fasttravel_started");
  self endon(#"death");
  level notify(#"hash_5264147b0f723f50");

  if(self.var_3be847287ab525d) {
    return;
  }

  self.var_3be847287ab525d = 1;
  utility::function_32b24db3127bff40("burning", "neutral");
  var_3bfd1ad32ac1f2be = utility::getStruct("sq_return");
  self predictstreamposuntilcleared(var_3bfd1ad32ac1f2be.origin);

  if(var_66071b7285da1614 == "success") {
    v_ang = var_3bfd1ad32ac1f2be.angles;
    v_pos = var_3bfd1ad32ac1f2be.origin;
  } else if(var_66071b7285da1614 == "death") {
    v_ang = self.v_ang;
    v_pos = self.v_org;
  } else {
    v_ang = self.v_ang;
    v_pos = self.v_org;
  }

  val::set("squest", "ignoreme", 1);
  val::set("squest", "damage", 0);
  val::set("squest", "death", 0);
  val::set("squest", "allow_movement", 0);
  val::set("squest", "freezecontrols_allowlook", 0);
  self.var_7c8276cffd74c17c = undefined;
  zm_fasttravel::function_4f89a22055949335(1);
  self setscriptablepartstate("hornet_sq_audio", "deactivate");
  level musicbank_utility::function_4f253fd35ec68cbc(self);
  game_utility::fadetoblackforplayer(self, 1, 1);
  self setscriptablepartstate("hornet_sq", "camera_off");
  function_ab905ade457d70c6(0, "cer_zm_ruby_echoes_cave");
  deactivateworldevent("we_vfx_camera_motes");
  player::showminimap();
  level utility::flag_set("bro_done");
  wait 2;
  self setplayerangles(v_ang);
  self setOrigin(v_pos);
  deactivateworldevent("we_vfx_zm_hornet_sq_spaces_ambient");
  zm_fasttravel::function_4f89a22055949335(0);
  wait 0.1;
  var_4169338884b17622 = spawnscriptable(%"hash_6b69381a0e3b995", self.origin);
  var_4169338884b17622 setscriptablepartstate("visual", "sq_teleport");
  self setscriptablepartstate(#"gas_vfx", #"vfx_on", 1);
  function_895ffaf5f35e0f3d(0);
  self.var_d8b6478c60035b21 = undefined;
  game_utility::fadetoblackforplayer(self, 0, 1);
  function_1992d12f52259d5a();
  self playSound(#"hash_55f133ceefcbd964");

  if(var_66071b7285da1614 == "success") {
    thread function_1d9349b6af0bc9fe();
    level utility::flag_set("twins_dialogue_playing");
    overlord::playconversation(#"hash_9ddbde7c94183d59", [self], 1);
    level utility::flag_clear("twins_dialogue_playing");
  }

  val::reset("squest", "round_spawning_ignore_player");
  val::reset("squest", "ignoreme");
  val::reset("squest", "damage");
  val::reset("squest", "death");
  val::reset("squest", "freezecontrols_allowlook");
  val::reset("squest", "allow_movement");
  val::reset("squest", "show_hud");
  val::reset("sq_hud", "show_hud");
  function_7f332a44b75c254d(0);

  if(var_66071b7285da1614 != "downed") {
    function_ca72ec13bf33b972(0);
  }

  function_ea288a1204994a5b(0);
  var_4169338884b17622 freescriptable();
  self clearpredictedstreampos();
  self.var_3be847287ab525d = undefined;

  if(var_66071b7285da1614 == "success") {
    function_450c12db0c8bb0ac();
    level thread utility::callsharedfunc(#"zombie_challenges", #"hash_15800b43a7bb4ab8", #"hash_b0a4a3586a7d8781", [self]);
  }
}

function function_450c12db0c8bb0ac() {
  var_3bfd1ad32ac1f2be = utility::getStruct("sq_return");
  var_8b5270de14dff72e = namespace_cd6e66e0a099c35f::function_8cbad2bff5b7cc1("zm_round_reward_bundle_takeo_sq", "Default");
  var_21c3b67f1a74cd8e = getclosestpointonnavmesh(var_3bfd1ad32ac1f2be.origin);

  if(!isDefined(var_21c3b67f1a74cd8e)) {
    var_21c3b67f1a74cd8e = var_3bfd1ad32ac1f2be.origin;
  }

  spawnoptions = common_item::function_65c7b093a7001815(var_21c3b67f1a74cd8e);

  for(i = 0; i < var_8b5270de14dff72e.size; i++) {
    var_c46478ea26ca5613 = var_8b5270de14dff72e[i];
    spawneditems = common_item::function_61c2c0251e742ffd(var_c46478ea26ca5613, undefined, spawnoptions);
    spawneditems.var_86918c8abfcc1332 = 1;
  }

  intel::function_b5b0f2028390608c(undefined, "zmintel_sat_hornet_audiolog_6", undefined, undefined, "zmintel_sat_hornet_audiolog_6");
}

function function_1b92f3b36303b4b9() {
  self endon(#"death");
  wait 2.6;
  self setscriptablepartstate("hornet_sword_inspect", "inspect");
}

function function_1d9349b6af0bc9fe() {
  level endon(#"hornet_mq_bossfight_fasttravel_started", #"hornet_mq_onryo_fight_fasttravel_started");
  self endon(#"death");
  self forceweaponinspect();
  thread function_1b92f3b36303b4b9();
  wait 4.6;
  self giveweapon(level.defaultfist, undefined, 0, 0, 1, 1);
  self switchtoweaponimmediate(level.defaultfist);
  self forceweaponinspect();
}

function function_ceb3f9b1064a1b7d() {
  level endon(#"hornet_mq_bossfight_fasttravel_started", #"hornet_mq_onryo_fight_fasttravel_started", #"hash_5264147b0f723f50");

  while(true) {
    self waittill(#"trigger", ent);

    if(ent == level.var_5ef1853dde7df266 && !isDefined(ent.var_7c8276cffd74c17c)) {
      ent.var_7c8276cffd74c17c = 1;
      game_utility::fadetoblackforplayer(ent, 1, 0.1);

      if(isDefined(ent)) {
        ent thread function_e989b71efc8d526e("fall");
        return;
      }

      function_1992d12f52259d5a();
      return;
    }
  }
}

function function_4552ac2ab522aeed() {
  level endon(#"hornet_mq_bossfight_fasttravel_started", #"hornet_mq_onryo_fight_fasttravel_started", #"hash_5264147b0f723f50");

  if(isDefined(level.var_5ef1853dde7df266)) {
    level.var_5ef1853dde7df266 endon(#"death");
  }

  level.var_c99ec767510100ed = [];
  level.var_2ea13692fc6602b2 = [];

  for(i = 0; i < 5; i++) {
    level.var_c99ec767510100ed[i] = utility::getStructArray("tree_" + i);
  }

  for(i = 0; i < 5; i++) {
    level.var_2ea13692fc6602b2[i] = [];

    foreach(var_f6f96163bcc5370 in level.var_c99ec767510100ed[i]) {
      var_9bd95e77d565802d = spawnscriptable(%"hash_6b69381a0e3b995", var_f6f96163bcc5370.origin, var_f6f96163bcc5370.angles);
      level.var_2ea13692fc6602b2[i][level.var_2ea13692fc6602b2[i].size] = var_9bd95e77d565802d;
    }
  }

  var_3165cc9006f7cfe1 = utility::getStruct("arena_1_center");
  var_3165c99006f7c948 = utility::getStruct("arena_2_center");
  var_3165ca9006f7cb7b = utility::getStruct("arena_3_center");
  var_6d3afe6bd2283c9c = utility::getStruct("fire_exit_1");
  var_6d3b016bd2284335 = utility::getStruct("fire_exit_2");
  level.var_92f81be3ffbd28a9 = spawnscriptable(%"hash_6b69381a0e3b995", var_6d3afe6bd2283c9c.origin, var_6d3afe6bd2283c9c.angles);
  level.var_92f818e3ffbd2210 = spawnscriptable(%"hash_6b69381a0e3b995", var_6d3b016bd2284335.origin, var_6d3b016bd2284335.angles);

  foreach(var_9bd95e77d565802d in level.var_2ea13692fc6602b2[1]) {
    var_9bd95e77d565802d setscriptablepartstate("visual", "bamboo");
  }

  level utility::flag_wait(var_3165cc9006f7cfe1.script_noteworthy);

  foreach(var_9bd95e77d565802d in level.var_2ea13692fc6602b2[0]) {
    var_9bd95e77d565802d setscriptablepartstate("visual", "bamboo");
  }

  foreach(var_9bd95e77d565802d in level.var_2ea13692fc6602b2[3]) {
    var_9bd95e77d565802d setscriptablepartstate("visual", "bamboo");
  }

  level utility::flag_wait("hellhounds_done");
  wait 3;
  level.var_92f81be3ffbd28a9 setscriptablepartstate("visual", "fire_exit");
  var_6d3afe6bd2283c9c thread function_5d24163f395d7c4f();
  level.var_5ef1853dde7df266 function_7f332a44b75c254d(0);
  level.var_5ef1853dde7df266 thread function_c81e7738b703d3be(vectortoangles(level.var_92f81be3ffbd28a9.origin + (0, 0, 80) - level.var_5ef1853dde7df266 utility::function_cb612570614b3()), 3, 1);

  foreach(var_9bd95e77d565802d in level.var_2ea13692fc6602b2[1]) {
    var_9bd95e77d565802d setscriptablepartstate("visual", "bamboo_burn");
    var_9bd95e77d565802d thread function_c922be370e007354("fire_approach", 0.5);
  }

  wait 4.5;
  level utility::flag_set("bamboo_burn_1");
  var_6d3afe6bd2283c9c notify(#"hash_fcfd885de5a5e412");
  level.var_92f81be3ffbd28a9 setscriptablepartstate("visual", "hidden");
  level utility::flag_wait(var_3165c99006f7c948.script_noteworthy);
  level.var_92f81be3ffbd28a9 freescriptable();

  foreach(var_9bd95e77d565802d in level.var_2ea13692fc6602b2[2]) {
    var_9bd95e77d565802d setscriptablepartstate("visual", "bamboo");
  }

  level utility::flag_wait("scorch_done");
  wait 1.5;
  level.var_5ef1853dde7df266 function_7f332a44b75c254d(0);
  level.var_5ef1853dde7df266 thread function_c81e7738b703d3be(vectortoangles(level.var_92f818e3ffbd2210.origin + (0, 0, 80) - level.var_5ef1853dde7df266 utility::function_cb612570614b3()), 3, 1);
  level.var_92f818e3ffbd2210 setscriptablepartstate("visual", "fire_exit");
  var_6d3b016bd2284335 thread function_5d24163f395d7c4f();

  foreach(var_9bd95e77d565802d in level.var_2ea13692fc6602b2[3]) {
    var_9bd95e77d565802d setscriptablepartstate("visual", "bamboo_burn");
    var_9bd95e77d565802d thread function_c922be370e007354("final_battle", 0.5);
  }

  wait 4.5;
  level utility::flag_set("bamboo_burn_2");
  var_6d3b016bd2284335 notify(#"hash_fcfd885de5a5e412");
  level.var_92f818e3ffbd2210 freescriptable();
  level utility::flag_wait(var_3165ca9006f7cb7b.script_noteworthy);

  foreach(var_9bd95e77d565802d in level.var_2ea13692fc6602b2[4]) {
    var_9bd95e77d565802d setscriptablepartstate("visual", "bamboo");
  }
}

function function_c922be370e007354(str_notify, n_delay = 0.1) {
  level endon(#"game_ended");
  self endon(#"death");
  level waittill(str_notify);
  wait n_delay;

  if(isDefined(self)) {
    self freescriptable();
  }
}

function function_4d73fbb37134406c() {
  level endon(#"hornet_mq_bossfight_fasttravel_started", #"hornet_mq_onryo_fight_fasttravel_started", #"hash_5264147b0f723f50");
  var_30d864f957e174dc = getEnt("clip_clearing_1", "targetname");
  var_30d867f957e17b75 = getEnt("clip_clearing_2", "targetname");
  var_30d866f957e17942 = getEnt("clip_clearing_3", "targetname");
  var_30d861f957e16e43 = getEnt("clip_clearing_4", "targetname");
  var_30d860f957e16c10 = getEnt("clip_clearing_5", "targetname");
  var_30d864f957e174dc notsolid();
  level utility::flag_wait("hellhound");
  var_30d864f957e174dc solid();
  level utility::flag_wait("bamboo_burn_1");
  var_30d867f957e17b75 notsolid();
  var_30d866f957e17942 notsolid();
  level utility::flag_wait("fire_approach");
  level notify(#"hash_2b1fa1f7a99bf0d2");
  var_30d867f957e17b75 solid();
  var_30d866f957e17942 solid();
  level utility::flag_wait("bamboo_burn_2");
  var_30d861f957e16e43 notsolid();
  var_30d860f957e16c10 notsolid();
  level utility::flag_wait("final_battle");
  level notify(#"hash_2b1fa0f7a99bef1f");
  var_30d861f957e16e43 solid();
  var_30d860f957e16c10 solid();
}

function function_e4c8787c3f3f4e6b(var_226cfd1b41ff82e4) {
  if(!isDefined(var_226cfd1b41ff82e4)) {
    zombie_utils::function_b9f07a39b299f9d6(zm_utility::get_round_number());
  }

  val::set("takeshi_zombie", "ignore_cleanup", 1);
  self.var_eb92c31552620100 = 1;
  self.var_772c1d46c61305f8 = 1;
  self.var_15598d8e493afe88 = 1;
  self.var_825b17c932865df = 1;
  self.var_a13bed1ac47e1b2c = 1;
  self.var_a8fa61d92872fc74 = 1;
  self.var_7ee152b43c7188e1 = 1;
  self.ignore_enemy_count = 1;
  self.no_powerups = 1;

  if(self.aicategory == "elite") {
    self.kiastring = #"zombie_kia_mission_kill_elite";
    return;
  }

  if(self.aicategory == "special") {
    self.kiastring = #"zombie_kia_mission_kill_special";
    return;
  }

  self.kiastring = #"zombie_kia_mission_kill";
}

function function_cadf2d49d2505379(params) {
  if(params.grenade.weapon_name == "sat_gas_grenade_zm") {
    if(level utility::flag("mq_step_36_complete")) {
      return;
    }

    if(level utility::flag("solo_game") && zm_quest::function_73720cdf21c3cfd7(#"hash_3f870c99a28b4473", #"hash_e44cca401a6d498a")) {
      return;
    }

    if(isDefined(params.grenade.owner) && params.grenade.owner zm_vo::function_91b0f0914eff4e9d() && !params.grenade.owner.var_6716a7bd8a14a48) {
      player = params.grenade.owner;
      player thread function_46bee20788a5884b();
      player thread function_2354e1eb41c531f6();
    }
  }
}

function function_2354e1eb41c531f6() {
  self endon(#"death", #"hash_a0d8a2f44d934313");
  wait 6.5;
  self notify(#"hash_a0d8a2f44d934313");
}

function function_46bee20788a5884b() {
  self endon(#"death", #"hash_a0d8a2f44d934313");
  var_f3d675b5b3a7c6ef = getEnt("t_second_floor", "targetname");

  while(!isDefined(self.decoys)) {
    wait 0.1;
  }

  wait 0.1;

  while(true) {
    foreach(decoy in self.decoys) {
      if(!isDefined(decoy.var_19bf5b4f670e93b9) && decoy istouching(var_f3d675b5b3a7c6ef)) {
        decoy.var_19bf5b4f670e93b9 = 1;

        if(isDefined(decoy.weaponent)) {
          decoy.weaponent hide();
        }

        decoy thread function_68e7e5e7621aede8(self);
        decoy.var_ec33c64544b86c4b = utility::spawn_model(%"c_sat_gear_scarlet_proto_katana_blade", decoy.origin, decoy.angles);
        decoy.var_ec33c64544b86c4b linkTo(decoy, "tag_weapon_right", (0, 0, 0), (0, 0, 0));
        decoy scriptmodelplayanim("ch_cin_zm_ruby_outro_sh120_tak", "gasVictim_notify");
        decoy.var_ec33c64544b86c4b scriptmodelplayanim("ch_cin_zm_ruby_outro_sh120_tak_katana", "gasVictim_notify");
        decoy hide();
        decoy.var_ec33c64544b86c4b hide();
        decoy.var_ec33c64544b86c4b showtoplayer(self);
        decoy showtoplayer(self);
      }
    }

    wait 0.1;
  }
}

function function_68e7e5e7621aede8(player) {
  player endon(#"death");
  var_f3d675b5b3a7c6ef = getEnt("t_second_floor", "targetname");
  v_org = self.origin;
  self waittill(#"death");

  if(isDefined(self.var_ec33c64544b86c4b)) {
    self.var_ec33c64544b86c4b delete();
  }

  if(distance2dsquared(v_org, player.origin) <= 14400 && player zm_vo::function_91b0f0914eff4e9d() && isDefined(level.var_304fb0e63fa22534) && !isDefined(level.var_304fb0e63fa22534.is_visible) && self istouching(var_f3d675b5b3a7c6ef)) {
    var_354e4af6c1a9498b = vectorNormalize(anglesToForward(player.angles)) * 100 + player.origin;
    var_a6c472c7f8fa4121 = getclosestpointonnavmesh(var_354e4af6c1a9498b);
    v_ground_pos = utility::groundpos(var_a6c472c7f8fa4121);
    level.var_304fb0e63fa22534.is_visible = 1;
    level.var_304fb0e63fa22534.origin = v_ground_pos + (0, 0, 50);
    level.var_304fb0e63fa22534 showtoplayer(player);
    level.var_304fb0e63fa22534.owner = player;
    level.var_304fb0e63fa22534 moveTo(v_ground_pos + (0, 0, 24), 0.25);
    level.var_304fb0e63fa22534 waittill(#"movedone");
    level.var_304fb0e63fa22534 thread function_2f9cd79691259fee();
    level.var_304fb0e63fa22534 thread function_c41ee1dcfcef07cc(player);
    player thread katana_reveal(v_ground_pos);
    level.var_e834bad3e9f6a8fd = interaction::register_interact(level.var_304fb0e63fa22534.origin + (0, 0, 20), 40, &function_7972f90ff57fc45, undefined, undefined, undefined, 1);
    level.var_e834bad3e9f6a8fd interaction::function_316e9b54139e4683(&function_fc391d4794d47d46);
    level.var_e834bad3e9f6a8fd.var_ec33c64544b86c4b = level.var_304fb0e63fa22534;
  }
}

function function_c41ee1dcfcef07cc(player) {
  level endon(#"sq_triggered");
  wait 60;
  player function_bc54081b30c2213c();
}

function function_bc54081b30c2213c() {
  if(isDefined(level.var_304fb0e63fa22534)) {
    if(self == level.var_304fb0e63fa22534.owner) {
      level.var_304fb0e63fa22534 hide();
      level.var_304fb0e63fa22534.is_visible = undefined;
    }
  }

  if(isDefined(level.var_e834bad3e9f6a8fd)) {
    level.var_e834bad3e9f6a8fd delete();
  }
}

function katana_reveal(v_org) {
  self endon(#"death");
  var_7c170ceae0649b57 = [#"teamselect", self getentitynumber()];
  var_8a93c8d541818cdf = spawnscriptable(%"hash_7b4ed00577ad7cd8", v_org, (0, 0, 0), undefined, var_7c170ceae0649b57);
  var_8a93c8d541818cdf utility::function_32b24db3127bff40("base", "visible");
  wait 2;
  var_8a93c8d541818cdf freescriptable();
}

function function_f640ead7cf9833e9() {
  foreach(player in level.players) {
    if(isDefined(level.var_304fb0e63fa22534)) {
      level.var_304fb0e63fa22534 hide();
    }
  }
}

function function_1992d12f52259d5a() {
  if(isDefined(level.var_5ef1853dde7df266)) {
    level.var_5ef1853dde7df266 = undefined;
  }

  if(isDefined(level.var_e834bad3e9f6a8fd.var_41ee188bd6fdabde)) {
    level.var_e834bad3e9f6a8fd.var_41ee188bd6fdabde = 0;
  }

  level utility::flag_clear("completed_sq_step_1");
  level utility::flag_clear("completed_sq_step_2");
  level utility::flag_clear("completed_sq_step_3");
  level utility::flag_clear("completed_sq_step_4");
  level utility::flag_clear("sq_triggered");
  level utility::flag_clear("transition_outro");
  level utility::flag_clear("transition_done");
  level utility::flag_clear("attack");
  level utility::flag_clear("scorch_vo");
  level utility::flag_clear("scorch_reinforce");
  level utility::flag_clear("wall_jump");
  level utility::flag_clear("takeshi");
  level utility::flag_clear("bro_done");
  level utility::flag_clear("bamboo_burn_1");
  level utility::flag_clear("bamboo_burn_2");
  level utility::flag_clear("final_battle");
  var_3165cc9006f7cfe1 = utility::getStruct("arena_1_center");
  var_3165c99006f7c948 = utility::getStruct("arena_2_center");
  var_3165ca9006f7cb7b = utility::getStruct("arena_3_center");
  level utility::flag_clear(var_3165cc9006f7cfe1.script_noteworthy);
  level utility::flag_clear(var_3165c99006f7c948.script_noteworthy);
  level utility::flag_clear(var_3165ca9006f7cb7b.script_noteworthy);
  level utility::flag_clear("hellhounds_done");
  level utility::flag_clear("scorch_done");
  level utility::flag_clear("samurai_done");

  for(i = 0; i < 5; i++) {
    foreach(var_f6f96163bcc5370 in level.var_2ea13692fc6602b2[i]) {
      if(isDefined(var_f6f96163bcc5370)) {
        var_f6f96163bcc5370 freescriptable();
      }
    }
  }

  if(isDefined(level.var_92f81be3ffbd28a9)) {
    level.var_92f81be3ffbd28a9 freescriptable();
  }

  if(isDefined(level.var_92f818e3ffbd2210)) {
    level.var_92f818e3ffbd2210 freescriptable();
  }

  function_c99930ba1f304036(0);

  if(isDefined(level.var_304fb0e63fa22534)) {
    level.var_304fb0e63fa22534 delete();
  }

  if(isDefined(level.var_cd7c72b72f141df4)) {
    level.var_cd7c72b72f141df4 delete();
  }

  for(i = 1; i < 11; i++) {
    if(i < 10) {
      deactivateworldevent("we_vfx_hornet_sq_arena_1_fire_0" + i);
      continue;
    }

    deactivateworldevent("we_vfx_hornet_sq_arena_1_fire_10");
  }

  level thread function_abf257f0b9587bc2(0);
  level thread zm_quest::function_80abdea0cd4c89a7(#"hash_3f870c99a28b4473", #"hash_96cc81eea7a99e11");
  level thread function_9a92d71730796e87();
  level thread function_4d73fbb37134406c();
}

function function_2f9cd79691259fee() {
  level endon(#"sq_triggered", #"game_ended");
  self endon(#"death");
  var_a24b06ee08924b7e = squared(360);
  var_3dbacf98e3fa62e6 = "dx_zm_hoss_htsd_scar_tsdktat";

  while(true) {
    foreach(player in level.players) {
      if(isDefined(player) && player zm_vo::function_91b0f0914eff4e9d() && distancesquared(player.origin, self.origin) <= var_a24b06ee08924b7e && !isDefined(player.var_f0855a219c4be561)) {
        player.var_f0855a219c4be561 = 1;
        player thread function_4ad11f1462e44537();
        player thread dialogue::say_dialogue(var_3dbacf98e3fa62e6, [player]);
      }
    }

    wait 1;
  }
}

function function_4ad11f1462e44537() {
  level endon(#"sq_triggered", #"game_ended");
  self endon(#"death");
  wait randomintrange(15, 31);
  self.var_f0855a219c4be561 = undefined;
}

function function_63ac4fb1f05a8912(n_index, str_endon) {
  self endon(#"death");
  level endon(str_endon, #"bro_done", #"hash_5264147b0f723f50");
  str_vo = "dx_zm_hoss_htsd_scar_tsdintrth" + n_index;
  wait randomfloatrange(1, 2);

  while(true) {
    thread dialogue::say_dialogue(str_vo, [self]);
    wait randomintrange(7, 21);
  }
}

function function_3652b0485e263985() {
  self endon(#"death");
  level endon(#"game_ended", #"bro_done", #"hash_5264147b0f723f50");
  level utility::flag_set("twins_dialogue_playing");
  overlord::playconversation(#"hash_c443b7192093e8e2", [self], 1);
  wait 1.5;
  function_63ac4fb1f05a8912(1, "fire_approach");
  level utility::flag_wait("fire_approach");
  wait 1;
  function_63ac4fb1f05a8912(2, "scorch_done");
  level utility::flag_wait("scorch_vo");
  overlord::playconversation(#"hash_95945dc15f8fb9c8", [self], 2);
  wait 1.5;
  overlord::playconversation(#"scorch_done", [self]);
  level utility::flag_wait("wall_jump");
  function_63ac4fb1f05a8912(3, "final_battle");
  overlord::playconversation(#"hash_641d4a3e1ffe6412", [self]);
  level utility::flag_wait("takeshi");
  overlord::playconversation(#"hash_f7e38159b03da46d", [self], 2);
  level utility::flag_wait("bro_done");
  wait 1.5;
  dialogue::say_dialogue("dx_zm_hoss_htsd_scar_tsdtkshd", [self]);
  level utility::flag_clear("twins_dialogue_playing");
}

function function_bb719f86dc63c1be() {
  level endon(#"scorch_done", #"hash_5264147b0f723f50");
  s_center = utility::getStruct("arena_2_center");

  while(true) {
    zombies = getaiarrayinradius(s_center.origin, s_center.radius + 200, "team_two_hundred");

    if(zombies.size) {
      speaker = utility::array_random(zombies);

      if(isDefined(speaker)) {
        speaker dialogue::say_dialogue("dx_zm_hoss_htsd_ghrm_tsdhnptcalls", [self]);
      }
    }

    wait randomfloatrange(4, 8);
  }
}

function function_13b98587f2622369() {
  level endon(#"game_ended");

  if(isDefined(level.var_5ef1853dde7df266)) {
    level.var_5ef1853dde7df266 endon(#"death");
  }

  dialogue::say_dialogue("dx_zm_hoss_htsd_psor_tsdapkta", [level.var_5ef1853dde7df266]);
}

function function_fa2729fa362bdfad(s_spawn) {
  s_spawn.spawning = 1;

  if(!isDefined(s_spawn.script_animation)) {
    if(issubstr(self.subclass, "zombie_base")) {
      s_spawn.script_animation = "spawn";
    }
  }

  zone_spawner::function_ce10e453e7f7bb8e(s_spawn);
  s_spawn.spawning = undefined;
}

function private function_ec810f013ce9dc70(var_3cd5bea2a8d3e74) {
  self notify(#"hash_77783bc9a9c22f25");
  self endon(#"hash_77783bc9a9c22f25");
  self endon(#"death");
  level endon(#"game_ended", #"end_timer", #"hash_8d599488361bba0b", #"hash_5264147b0f723f50");

  if(getdvarint(@ "hash_cdc4ebc756651bf9", 0)) {
    return;
  }

  wait var_3cd5bea2a8d3e74;
  thread function_e989b71efc8d526e("timeout");
}

function private function_c81e7738b703d3be(var_5388156e0227b377, n_time = 1, var_899b9bbe505cba96) {
  level endon(#"game_ended", #"end_timer", #"hash_5264147b0f723f50");
  self endon(#"death_or_disconnect");
  val::set("focus", "freezecontrols", 1);
  val::set("focus", "freezecontrols_allowlook", 1);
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
      val::reset("focus", "freezecontrols");
      val::reset("focus", "freezecontrols_allowlook");
      break;
    }

    waitframe();
  }
}

function function_6943561c0d8f3b73(gestureref, duration) {
  self endon(#"death_or_disconnect");

  if(!isDefined(gestureref)) {
    gestureref = "vm_ges_shockstick_react";
  }

  curweapon = self getcurrentweapon();

  if(!isDefined(curweapon) || curweapon.basename === "none") {
    return;
  }

  while(!self isgestureplaying(gestureref)) {
    self forceplaygestureviewmodel(gestureref);
    waitframe();
  }

  wait duration;
  self stopgestureviewmodel(gestureref, 0.5);
}

function function_c24e9e42a87314c7(params) {
  level utility::flag_set("open_sesame");
  function_75a9f496a1c29bb9();
  level thread function_4d73fbb37134406c();
  level.player.var_99a9c058f9664c9c = 1;
  level thread function_7972f90ff57fc45(level.player);
}

function function_79ce990edf623413(params) {
  level.var_5ef1853dde7df266 = level.player;
  level thread function_80930ab25114f511();
}

function function_c124f114472e4210(params) {
  function_c99930ba1f304036(1);
  function_75a9f496a1c29bb9();
  zm_quest::function_317ab028e5aff982();
  var_30d864f957e174dc = getEnt("clip_clearing_1", "targetname");
  var_30d867f957e17b75 = getEnt("clip_clearing_2", "targetname");
  var_30d866f957e17942 = getEnt("clip_clearing_3", "targetname");
  var_30d861f957e16e43 = getEnt("clip_clearing_4", "targetname");
  var_30d860f957e16c10 = getEnt("clip_clearing_5", "targetname");
  var_30d864f957e174dc notsolid();
  var_30d867f957e17b75 notsolid();
  var_30d866f957e17942 notsolid();
  var_30d861f957e16e43 notsolid();
  var_30d860f957e16c10 notsolid();
  var_ed100f9a07836d02 = utility::getStruct("sq_pos");
  level.player setOrigin(var_ed100f9a07836d02.origin);
  level.player setplayerangles(var_ed100f9a07836d02.angles);
  level.player function_ca72ec13bf33b972(1);
}

function function_b9ac30107a7eef85() {
  level.players[0] setscriptablepartstate("<dev string:x24>", "<dev string:x39>");
  level.players[0] function_ca72ec13bf33b972(1);
}

function function_2e866c6611436c8f() {
  level.players[0] function_1d9349b6af0bc9fe();
  wait 3;
  level.players[0] function_ca72ec13bf33b972(0);
}

function function_81e091a53a4ede85() {
  level.var_e834bad3e9f6a8fd function_7972f90ff57fc45(level.players[0]);
}

function function_1240b5ea6a2c6924() {
  devgui::function_9082edeb5db93280("<dev string:x3f>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x58>", "<dev string:x61>", &function_81e091a53a4ede85);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x6a>", "<dev string:x7b>", &function_b9ac30107a7eef85);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x8c>", "<dev string:x9d>", &function_2e866c6611436c8f);
  devgui::function_77df7fe7dd273e10();
}

# /