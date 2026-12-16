/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5d86bb4b776e468a.gsc
**********************************************/

#using scripts\mp\zm\maps\zm_sat_hornet\zm_sat_hornet_ee_rocker.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_attractor_manager.gsc;
#using scripts\mp\overlord.gsc;
#using scripts\mp\zm\systems\zm_save.gsc;
#using script_16ea1b94f0f381b3;
#using scripts\common\ai\aitypes\shared\zombie\zombie_knockdown.gsc;
#using scripts\mp\zm\systems\agent_manager.gsc;
#using scripts\mp\interaction.gsc;
#using scripts\mp\zm\zm_player.gsc;
#using scripts\mp\currency.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using script_4775ad0a02cebe9c;
#using scripts\common\ai\aitypes\shared\zombie\zombie_stun.gsc;
#using script_4ee44c794c53009e;
#using scripts\mp\loot\common_item_database.gsc;
#using script_5a0c375c28690264;
#using scripts\mp\zm\systems\zm_vo.gsc;
#using script_6995a3eb7d571a9f;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\mp\zm\maps\zm_sat_hornet\zm_sat_hornet_ee_bat_cs.gsc;
#using script_71028291285363d;
#using script_7af4b8f37e520205;
#using script_7c5632db7555b4f5;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\system;
#using scripts\common\throttle;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\loot\common_item;

#namespace namespace_3230d7398d8b0fc;

function private autoexec __init__system__() {
  system::register(#"hash_eeed79fca44d4a33", undefined, &function_7cf8dacb278a2665, &function_b6be002ded91274c);
}

function private function_7cf8dacb278a2665() {}

function private function_b6be002ded91274c() {
  if(!getdvarint(@ "hash_a7e7c6427056574b", 0) || !getdvarint(@ "hash_9c0b073f3d8f9609", 1)) {
    return;
  }

  namespace_c742e2e61da10d87::main();
  level utility::flag_wait("zm_quest_initialized");
  level.var_f0ea9a852a0b0cdf = zm_quest::get_quest(#"hash_567a58bbe4197778");
  zm_quest::function_3c363613c60958f5("bat_ee_active");
  level.var_f0ea9a852a0b0cdf.var_8e47f8b777e4229e = 0;
  level callback::add("on_round_start", &on_round_start);
  zm_quest::register_quest_step(#"hash_567a58bbe4197778", #"hash_f52ddb405936a9b8", &function_3f6edca52db9c317, &function_f35b591f467474de);
  zm_quest::register_quest_step(#"hash_567a58bbe4197778", #"hash_b4a9d39e1edc6f0c", &function_a2af088590a79349, &function_39b0516f8a29f0c2);
  zm_quest::register_quest_step(#"hash_567a58bbe4197778", #"hash_b4b3ff9e1ee50e55", &function_18b5112fe295a1ad, &function_b55b48dec00b14b6);
  level zm_save::function_1f44a48caae2acbf();
  level thread zm_quest::start_quest(#"hash_567a58bbe4197778");
  level callback::add(#"killstreak_activated", &function_de1ecc357c566838);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_d410edeed7861003", &function_875147c303e760ce);
  level.var_2794781b61e20ff4 = getnoentvolumearray("disallow_rr_area", #targetname);

  function_dce360dc47c7781a();
}

function private function_3f6edca52db9c317(b_skipped, var_97787b06ac7d7c0f) {
  if(!var_97787b06ac7d7c0f) {
    var_e68b2e20681b86d0 = level zm_quest::function_73720cdf21c3cfd7(#"hash_567a58bbe4197778", #"hash_b480266f5821cdd1") ?? 0;
    level.var_f0ea9a852a0b0cdf.var_8e47f8b777e4229e = var_e68b2e20681b86d0;
    level utility::flag_wait("all_mkbp_coll");
  }
}

function private function_f35b591f467474de(b_skipped, var_97787b06ac7d7c0f) {
  level.var_f0ea9a852a0b0cdf.var_a5528119e634132d = 1;
  level utility::flag_set("all_mkbp_coll");
}

function private function_a2af088590a79349(b_skipped, var_97787b06ac7d7c0f) {
  if(zm_save::function_1dda3554974a999e()) {
    level utility::flag_wait("rkr_pth_setup_complete");
  }

  prop = namespace_6e941f41ff03e967::function_e5b4858e27850ba9("rkr_tors", %"c_t10_zmb_viper_mini_old_head_prop");
  level thread function_90c1fa85945a3f61(prop);

  if(!var_97787b06ac7d7c0f) {
    level utility::flag_wait("all_kla_def");
  }
}

function private function_39b0516f8a29f0c2(b_skipped, var_97787b06ac7d7c0f) {
  var_585932997d0ffaea = level.var_f0ea9a852a0b0cdf.var_f4ad706946d12dd;

  if(!var_585932997d0ffaea) {
    [var_585932997d0ffaea] = utility::getStructArray("kb_dpos_tr", "targetname");
  }

  level thread function_531a13e6343689b4(var_585932997d0ffaea);
  level thread function_68d941b41da1c089(var_585932997d0ffaea);
  level utility::flag_set("all_kla_def");

  if(var_97787b06ac7d7c0f) {
    var_a22b71f86276c8f1 = level zm_quest::function_73720cdf21c3cfd7(#"hash_567a58bbe4197778", #"hash_1affb54f0a375c65") ?? 0;

    if(var_a22b71f86276c8f1 > 0) {
      level.var_f0ea9a852a0b0cdf.var_2b53e32ba0c4f3bd = var_a22b71f86276c8f1;
    }
  }
}

function private function_18b5112fe295a1ad(b_skipped, var_97787b06ac7d7c0f) {
  if(!var_97787b06ac7d7c0f) {
    level utility::flag_wait("all_mkbp_def");
  }
}

function private function_b55b48dec00b14b6(b_skipped, var_97787b06ac7d7c0f) {
  level utility::flag_set("all_mkbp_def");
  level.var_f0ea9a852a0b0cdf.interact interaction::function_316e9b54139e4683(&function_c03ea5dd0f8f1c91);
}

function private function_90c1fa85945a3f61(prop) {
  prop endon(#"deleted");
  prop waittill(#"stop_curve");
  interact = interaction::register_interact(prop.origin + (0, 0, 30), 48, &function_6a1e28491c27952a, undefined, undefined, undefined, 1, undefined, 1);
  interact.prop = prop;
}

function private on_round_start(sparams) {
  if(level.var_f0ea9a852a0b0cdf.var_54b098e7a42b3481) {
    function_678eb60dc98d7217();
  }

  if(level.var_f0ea9a852a0b0cdf.var_a5528119e634132d) {
    if(level.var_3f8500f016bb987b.var_a01e8692e9c5d076) {
      level.var_3f8500f016bb987b.var_a01e8692e9c5d076 = undefined;
    }

    return;
  }

  n_round = zm_utility::get_round_number();

  if(n_round >= 2 && (n_round - 2) % 2 == 0) {
    level.var_3f8500f016bb987b.var_a01e8692e9c5d076 = &function_936d599392b5385f;
    return;
  }

  if(level.var_3f8500f016bb987b.var_a01e8692e9c5d076) {
    level.var_3f8500f016bb987b.var_a01e8692e9c5d076 = undefined;
  }
}

function private function_936d599392b5385f(rock, player) {
  if(level.var_f0ea9a852a0b0cdf.var_54b098e7a42b3481 || level.var_f0ea9a852a0b0cdf.var_a5528119e634132d) {
    return;
  }

  var_2a345ab3ef50328c = [%"c_t10_zmb_viper_mini_pickup_arm_le", %"c_t10_zmb_viper_mini_pickup_arm_ri", %"c_t10_zmb_viper_mini_prop_leg_le", %"c_t10_zmb_viper_mini_prop_leg_ri"];
  var_d11b9946c90809e0 = var_2a345ab3ef50328c[level.var_f0ea9a852a0b0cdf.var_8e47f8b777e4229e];
  v_destination = namespace_923cf551235ca152::function_697b336296162337(rock.origin, player.origin);
  v_destination = getgroundposition(v_destination, 1, 75);
  mdl = utility::spawn_model(var_d11b9946c90809e0, v_destination, (90, 0, 0));
  mdl.interact = interaction::register_interact(mdl.origin + (0, 0, 30), 48, &function_98a86b1d3c3a954e, undefined, undefined, undefined, 1, undefined, 1);
  mdl.interact interaction::function_316e9b54139e4683(&function_aa6637b2c0590f64);
  mdl.interact linkTo(mdl);
  mdl.outline_id = outline::outlineenableforall(mdl, "outline_depth_orange", "equipment");
  level.var_f0ea9a852a0b0cdf.var_54b098e7a42b3481 = 1;
  level.var_f0ea9a852a0b0cdf.var_da5079f846860132 = mdl;
  level.var_3f8500f016bb987b.var_a01e8692e9c5d076 = undefined;
}

function private function_98a86b1d3c3a954e(player) {
  mdl = self getlinkedparent();
  self delete();
  player playsoundtoplayer("uin_zm_common_pickup_item_mechanical", player);

  if(mdl) {
    if(isDefined(mdl.outline_id)) {
      outline::outlinedisable(mdl.outline_id, mdl);
    }

    mdl delete();
  }

  level.var_f0ea9a852a0b0cdf.var_8e47f8b777e4229e++;
  level.var_f0ea9a852a0b0cdf.var_54b098e7a42b3481 = 0;
  level.var_f0ea9a852a0b0cdf.var_da5079f846860132 = undefined;
  var_2a345ab3ef50328c = [%"c_t10_zmb_viper_mini_pickup_arm_le", %"c_t10_zmb_viper_mini_pickup_arm_ri", %"c_t10_zmb_viper_mini_prop_leg_le", %"c_t10_zmb_viper_mini_prop_leg_ri"];
  level zm_quest::function_4eefe6de31f5ddab(#"hash_567a58bbe4197778", #"hash_b480266f5821cdd1", level.var_f0ea9a852a0b0cdf.var_8e47f8b777e4229e);

  if(level.var_f0ea9a852a0b0cdf.var_8e47f8b777e4229e >= var_2a345ab3ef50328c.size) {
    level.var_f0ea9a852a0b0cdf.var_a5528119e634132d = 1;
    level utility::flag_set("all_mkbp_coll");
  }
}

function private function_aa6637b2c0590f64(usable, player) {
  if(player.interactions_disabled) {
    return {
      #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOICON"};
  }

  return {
    #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOICON"};
}

function private function_6a1e28491c27952a(player) {
  v_spawn_origin = self.origin;
  playsoundatpos(v_spawn_origin, "uin_zm_common_pickup_item_mechanical");
  zombie = agent_manager::spawn_agent("zombie_viper_mini", v_spawn_origin, (0, 0, 0), "team_two_hundred");

  if(!zombie) {
    return;
  }

  zombie.var_a13bed1ac47e1b2c = 1;
  zombie.no_powerups = 1;
  zombie.var_7ee152b43c7188e1 = 1;
  zombie.var_825b17c932865df = 1;
  zombie.ignore_enemy_count = 1;
  zombie zombie_utils::function_b9f07a39b299f9d6(17, 1, 1);
  zombie val::set("bat_viper", "ammomod_immune", 1);
  zombie val::set("bat_viper", "ignore_cleanup", 1);
  zombie thread function_3698bad1f66976b6();
  zombie thread function_9fbe92b91ff79da9();
  zombie thread function_1febd960631817b5();
  self.prop delete();
  self delete();
}

function private function_9fbe92b91ff79da9() {
  self endon(#"death");
  self waittill(#"self_destruct_approach");
  self notify(#"hash_7bf615e78ac77059");
}

function private function_1febd960631817b5() {
  self waittill(#"death");

  while(isalive(self)) {
    wait 5;
  }

  wait 2;

  if(!level utility::flag("all_kla_def")) {
    level utility::flag_set("all_kla_def");
  }
}

function private function_3698bad1f66976b6() {
  self endon(#"death");
  zombie_utils::function_dfae6a5bd222c586(&function_adecd5bfef368091);
  callback::add("killed_body_cloned", &function_997c99dc612c9f15);
  self waittill(#"hash_25d4434efb51ed1c");
  var_60be343f8e4f0a99 = utility::getStructArray("kb_dpos_tr", "targetname");
  [var_585932997d0ffaea] = sortbydistance(var_60be343f8e4f0a99, self.origin);
  zombie_attractor_manager::function_7eb1aaa8bc7cc15(var_585932997d0ffaea);
  function_8939721024cb8259(self, var_585932997d0ffaea, 60);
  level.var_f0ea9a852a0b0cdf.var_f4ad706946d12dd = var_585932997d0ffaea;
  level thread function_7cb71acdd83e250(self, var_585932997d0ffaea);
}

function private function_8939721024cb8259(Klaus, s_dest, var_fcd63a6acdc56338) {
  Klaus endon(#"death");
  var_26ab86035332ab92 = distancesquared(s_dest.origin, Klaus.origin);
  var_7d8faea645677843 = var_fcd63a6acdc56338 * var_fcd63a6acdc56338;

  while(var_26ab86035332ab92 > var_7d8faea645677843) {
    wait 0.25;
    var_26ab86035332ab92 = distancesquared(s_dest.origin, Klaus.origin);
  }
}

function private function_7cb71acdd83e250(zombie, var_585932997d0ffaea) {
  level endon(#"game_ended");

  if(isalive(zombie)) {
    zombie kill();
  }

  wait 0.5;
  level utility::flag_set("all_kla_def");
}

function private function_adecd5bfef368091(params) {
  if(self.in_death_sequence) {
    return 0;
  } else if(params.idamage >= self.health) {
    damage = 0;
    self.in_death_sequence = 1;
    val::set("viper_death", "damage", 0);
    val::set("viper_death", "show_healthbar", 0);
    self.ignoreall = 1;
    self notify(#"hash_25d4434efb51ed1c");
    return damage;
  }

  return params.idamage;
}

function private function_997c99dc612c9f15(sparams) {
  level endon(#"game_ended");
  body = zombie_utils::function_4e99fb1239980783(sparams);

  if(isDefined(body)) {
    body endon(#"hash_11f59b57b3cf7b4f");
  }

  wait 1;

  if(isDefined(body)) {
    foreach(player in level.players) {
      if(distancesquared(player.origin, body.origin) <= 250000) {
        player shellshock("flashbang_mp", 2);
      }
    }

    body delete();
  }
}

function private function_531a13e6343689b4(var_16af6624858ffa21) {
  level.var_f0ea9a852a0b0cdf.var_54d449531d7ad3b9 = utility::spawn_model(%"c_t10_zmb_viper_mini_old_head_prop", var_16af6624858ffa21.origin, var_16af6624858ffa21.angles);
  level.var_f0ea9a852a0b0cdf.interact = interaction::register_interact(var_16af6624858ffa21.origin + (0, 0, 30), 48, &function_93970d0257bb9f47, undefined, undefined, undefined, 1, undefined, 1);
}

function private function_68d941b41da1c089(var_585932997d0ffaea) {
  level.var_f0ea9a852a0b0cdf.var_d205d69e26d65b8f = [];

  for(var_2cee09997960deda = var_585932997d0ffaea; var_2cee09997960deda.target; var_2cee09997960deda = var_7b97f011bb3a6659) {
    var_7b97f011bb3a6659 = utility::getStruct(var_2cee09997960deda.target, "targetname");

    if(!var_7b97f011bb3a6659) {
      break;
    }

    mdl = function_a6adb7109f50efe3(var_7b97f011bb3a6659);

    if(mdl) {
      var_2e38c038bad1e406 = utility::spawn_model(mdl, var_7b97f011bb3a6659.origin, var_7b97f011bb3a6659.angles ?? (0, 0, 0));
      level.var_f0ea9a852a0b0cdf.var_d205d69e26d65b8f[level.var_f0ea9a852a0b0cdf.var_d205d69e26d65b8f.size] = var_2e38c038bad1e406;
    }
  }
}

function private function_a6adb7109f50efe3(var_975f27ea6cda883c) {
  if(var_975f27ea6cda883c.script_noteworthy == "vmini_ra") {
    return % "c_t10_zmb_viper_mini_pickup_arm_ri";
  }

  if(var_975f27ea6cda883c.script_noteworthy == "vmini_la") {
    return % "c_t10_zmb_viper_mini_pickup_arm_le";
  }

  if(var_975f27ea6cda883c.script_noteworthy == "vmini_rl") {
    return % "c_t10_zmb_viper_mini_prop_leg_ri";
  }

  if(var_975f27ea6cda883c.script_noteworthy == "vmini_ll") {
    return % "c_t10_zmb_viper_mini_prop_leg_le";
  }
}

function private function_c03ea5dd0f8f1c91(usable, player) {
  if(player.interactions_disabled) {
    return {
      #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOICON"};
  }

  if(!level utility::flag("all_mkbp_def")) {
    return {
      #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOBUTTON"};
  }

  var_fbd232ee1a76496 = player killstreaks::getequippedkillstreakbyname("remote_robot");

  if(isDefined(var_fbd232ee1a76496) && var_fbd232ee1a76496.available > 0) {
    return {
      #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOICON"};
  }

  obj = {
    #icon: "sat_ui_icon_scorestreak_juggerbot", #var_d3e5c3e8160e26e1: 1750, #var_776a268784e089af: &"shared_hintstrings/cost_salvage", #description: &"ZM_SAT_HORNET/ROBOT_INTERACT_DESC", #title: &"ZM_SAT_HORNET/ROBOT_INTERACT_TITLE", #buttoncallout: &"shared_hintstrings/hint_buy", #type: "HINT_BUTTON"};

  if(player currency::function_a1686337d9f29f1f(#"salvage", 1750)) {
    return obj;
  }

  obj.var_776a268784e089af = &"shared_hintstrings/cost_salvage_not_enough";
  obj.interactable = 0;
  return obj;
}

function private function_a2c049da0a906c02() {
  if(!zm_quest::function_f98968f17772726c(1) || level utility::flag("hornet_mq_blocking_horse_ee") || level utility::flag("exfil_active") || level.var_3e5ca5a028ad7ad2.var_3f5a99125501442b || function_52d564524977be61() || level.var_1f83316744346a68.var_eb302e9eae9188ff || function_594447b3dac28e21("bossfight_fasttravel_active") || level utility::flag("hornet_mq_mem_playing") || level utility::flag("zm_vote_think") || level.var_5ef1853dde7df266) {
    return true;
  }

  return false;
}

function private function_594447b3dac28e21(flag) {
  foreach(player in level.players) {
    if(player utility::ent_flag_set(flag)) {
      return true;
    }
  }

  return false;
}

function private function_52d564524977be61() {
  foreach(player in level.players) {
    if(player.var_21705a2222b59815) {
      return true;
    }
  }

  return false;
}

function private function_93970d0257bb9f47(player) {
  if(function_a2c049da0a906c02()) {
    return;
  }

  if(!level utility::flag("all_mkbp_def")) {
    if(level.var_f0ea9a852a0b0cdf.var_9c444f4cb49b2a94) {
      return;
    }

    var_49f7091014d2c59 = zm_utility::get_round_number();

    if(isDefined(level.var_f0ea9a852a0b0cdf.var_2b53e32ba0c4f3bd) && var_49f7091014d2c59 - level.var_f0ea9a852a0b0cdf.var_2b53e32ba0c4f3bd < 5) {
      return;
    }

    level utility::flag_set("bat_ee_active");
    level.var_f0ea9a852a0b0cdf.var_9c444f4cb49b2a94 = 1;
    self makeunusable();
    player thread function_d4eb68470027550();
    player utility::waittill_any_timeout(120, "remote_robot_ended", "death_or_disconnect");
    self makeusable();
    level.var_f0ea9a852a0b0cdf.var_9c444f4cb49b2a94 = undefined;
    level utility::flag_clear("bat_ee_active");
    return;
  }

  var_fbd232ee1a76496 = player killstreaks::getequippedkillstreakbyname("remote_robot");

  if(isDefined(var_fbd232ee1a76496) && var_fbd232ee1a76496.available > 0) {
    return;
  }

  if(player currency::attempt_purchase(#"salvage", 1750, 1, 0, #"hash_fd40b60f7d5c40e7")) {
    item_bundle_name = common_item_database::function_a4f0a21951180013("remote_robot");

    if(isDefined(item_bundle_name)) {
      scriptable_name = getscriptbundlefieldvalue(item_bundle_name, #"scriptable");
      var_706753ca54ba727b = {
        #count: 1, #type: scriptable_name
      };
      success = player common_item::function_2b5e2ff57d5f392(var_706753ca54ba727b, 0, 1);
    }
  }
}

function private function_43182b99e358b3b8() {
  if(isDefined(level.rcxds) && level.rcxds.size) {
    foreach(rcxd in level.rcxds) {
      rcxd rcxd_shared::rcxd_explode();
    }
  }

  foreach(player in level.players) {
    player thread namespace_543b7a436c37c5c8::function_6fa2b0b46d2abcf7(1);
  }
}

function private function_7d638dfa0508cd67() {
  level endon(#"game_ended");

  foreach(player in level.players) {
    while(namespace_af5a2e4a7277c1d::function_f37cfdf04b932a03(player) && player.var_d1c4c78b9fb7d153) {
      wait 0.25;
    }
  }
}

function private function_d4eb68470027550() {
  self endon(#"disconnect");
  function_7d638dfa0508cd67();
  function_43182b99e358b3b8();
  var_b802db040b85531b = self.origin;
  var_200f434dacba6555 = self.angles;
  var_d457345ff8206c7e = self getcamerathirdperson();
  var_4004f65ef32d4824 = utility::getStructArray("ab_sp_watch", "targetname");
  var_1bf9bd17b1452a91 = var_4004f65ef32d4824[randomint(var_4004f65ef32d4824.size)];
  function_41072bcfa704d11c(var_1bf9bd17b1452a91);

  if(level.players.size > 1) {
    level thread function_799dd9f616606c2d(self);
  }

  var_10ad95f4e3eb6525 = utility::getStruct("zs_kju_sp", "targetname");
  Zursa = agent_manager::spawn_agent("zombie_callisto", var_10ad95f4e3eb6525.origin, var_10ad95f4e3eb6525.angles ?? (0, 0, 0), "team_two_hundred");
  var_fb23800a7c018370 = undefined;

  if(Zursa) {
    Zursa zombie_utils::function_b9f07a39b299f9d6(20);

    if(var_10ad95f4e3eb6525.target) {
      var_1e992a3ec15e921 = utility::getStruct(var_10ad95f4e3eb6525.target, "targetname");
      var_fb23800a7c018370 = Zursa zombie_attractor_manager::function_7eb1aaa8bc7cc15(var_1e992a3ec15e921);
    }
  }

  wait 3;
  var_986c865f94b81793 = utility::getStruct("ab_kju_sp", "targetname");
  Abom = agent_manager::spawn_agent("zombie_abom", var_986c865f94b81793.origin, var_986c865f94b81793.angles ?? (0, 0, 0), "team_two_hundred");
  var_14dc2ee2f8dbedda = undefined;

  if(Abom) {
    Abom zombie_utils::function_b9f07a39b299f9d6(12);

    if(var_986c865f94b81793.target) {
      var_e696ba84722684af = utility::getStruct(var_986c865f94b81793.target, "targetname");
      var_14dc2ee2f8dbedda = Abom zombie_attractor_manager::function_7eb1aaa8bc7cc15(var_e696ba84722684af);
    }
  }

  wait 3;
  thread utility::fadetoblackforplayer(self, 1, 0.5);
  wait 0.5;
  function_bdc9b5dd67cea636();
  var_de8bcef24be90d30 = utility::getStruct("rr_isl_sp", "targetname");
  self setplayerangles(var_de8bcef24be90d30.angles ?? (0, 0, 0));
  function_6685d49541ceb10d();

  if(self.juggcontext) {
    self.juggcontext.activationorigin = var_b802db040b85531b;
    self.juggcontext.activationangles = var_200f434dacba6555;
  }

  self.var_cfc6520f0f180b48 = var_d457345ff8206c7e;
  var_6f5c0bece5deb66e = [];

  if(Zursa) {
    var_6f5c0bece5deb66e[var_6f5c0bece5deb66e.size] = Zursa;
  }

  if(Abom) {
    var_6f5c0bece5deb66e[var_6f5c0bece5deb66e.size] = Abom;
  }

  if(isDefined(Zursa) && isalive(Zursa) && var_fb23800a7c018370) {
    Zursa utility::delaythread(5, &zombie_attractor_manager::function_dcfb4c31f1d97cd2, var_fb23800a7c018370);
  }

  if(isDefined(Abom) && isalive(Abom) && var_14dc2ee2f8dbedda) {
    Abom utility::delaythread(5, &zombie_attractor_manager::function_dcfb4c31f1d97cd2, var_14dc2ee2f8dbedda);
  }

  thread utility::fadetoblackforplayer(self, 0, 0.5);
  musicbank_utility::function_5aca66c390aa347d(level.players, #"hash_a9a7deee1b3f1238");
  thread function_f4ff77bc2b96c9f5(var_6f5c0bece5deb66e);
  thread function_604859da4f5a1ac1(var_6f5c0bece5deb66e);
  thread function_5c838675ab6d75f3();
  thread function_163904de662d01a4();
  level thread function_4437900a30bdb9bd(var_6f5c0bece5deb66e, self);
  self waittill(#"remote_robot_ended");

  if(var_b802db040b85531b) {
    streamhint::playerstreamhintlocation(var_b802db040b85531b);
  }

  self setOrigin(var_b802db040b85531b);
  self setplayerangles(var_200f434dacba6555);
  function_14393606183750f0();
  self.var_9b5ed3c45d5a5535 = undefined;
  self.var_15a44af9d0e4010b = undefined;
  self.var_12f41c530720cd5d = undefined;
}

function private function_bdc9b5dd67cea636() {
  function_14393606183750f0();
  self unlink();

  if(self.var_50d1adaf1f68b916) {
    self.var_50d1adaf1f68b916 delete();
    self.var_50d1adaf1f68b916 = undefined;
  }

  if(self.var_ac0ab53b70447405) {
    self.var_ac0ab53b70447405 delete();
    self.var_ac0ab53b70447405 = undefined;
  }

  if(isDefined(self.var_18976542bf54139e) && !self.var_18976542bf54139e) {
    self setcamerathirdperson(0);
  }

  self.var_18976542bf54139e = undefined;
  self playershow();
  self.var_12f41c530720cd5d = undefined;
}

function private function_14393606183750f0() {
  val::reset("bat_spectator", "ignoreme");
  val::reset("bat_spectator", "damage");
  val::reset("bat_spectator", "show_hud");
  val::reset("bat_spectator", "hide_viewmodel");
  val::reset("bat_spectator", "weapon");
  val::reset("bat_spectator", "weapon_switch");
  val::reset("bat_spectator", "supers");
  val::reset("bat_spectator", "gesture");
  val::reset("bat_spectator", "killstreaks");
  val::reset("bat_spectator", "fire");
  val::reset("bat_spectator", "offhand_weapons");
  val::reset("bat_spectator", "offhand_primary_weapons");
  val::reset("bat_spectator", "offhand_secondary_weapons");
  val::reset("bat_spectator", "allow_toggle_third_person");
  val::reset("bat_spectator", "prone");
  val::reset("bat_spectator", "crouch");
  val::reset("bat_spectator", "allow_jump");
}

function private function_6685d49541ceb10d() {
  self endon(#"disconnect");
  var_de8bcef24be90d30 = utility::getStruct("rr_isl_sp", "targetname");
  v_original_origin = self.origin;
  var_3fc727dd13e5100b = self.angles;
  drop_pos = spawnStruct();
  drop_pos.origin = var_de8bcef24be90d30.origin;
  drop_pos.angles = var_de8bcef24be90d30.angles ?? (0, 0, 0);
  drop_pos.yaw = drop_pos.angles[1];
  drop_pos.inuse = 0;
  var_7b6df955843209c7 = level.var_e2f4b643d9aa57ae;
  level.var_e2f4b643d9aa57ae = [drop_pos];
  self.var_adc43141e2117c18 = 1;
  self.var_7193c22a10fb5738 = 1;
  var_c7dbf60fa4ae1a06 = killstreaks::getkillstreakinslot(1);
  var_7beab0b5954061b4 = isDefined(var_c7dbf60fa4ae1a06) ? var_c7dbf60fa4ae1a06.streakname : undefined;
  self.var_cfc6520f0f180b48 = self getcamerathirdperson();
  killstreaks::awardkillstreak("remote_robot", "other", undefined, undefined, undefined, 1);
  var_9ac8395af2f8d3ea = killstreaks::getkillstreakinslot(1);
  success = killstreaks::triggerkillstreak(var_9ac8395af2f8d3ea, 1);
  level.var_e2f4b643d9aa57ae = var_7b6df955843209c7;

  if(success) {
    self.juggcontext.activationorigin = v_original_origin;
    self.juggcontext.activationangles = var_3fc727dd13e5100b;
    thread function_479ce5a05cb4cc26(var_7beab0b5954061b4);
  }

  killstreaks::removekillstreak(1);

  if(!success && isDefined(var_7beab0b5954061b4)) {
    killstreaks::awardkillstreak(var_7beab0b5954061b4, "other", undefined, undefined, undefined, 1);
  }
}

function private function_479ce5a05cb4cc26(var_7beab0b5954061b4) {
  self endon(#"disconnect");
  self waittill(#"remote_robot_ended");
  self.var_adc43141e2117c18 = undefined;
  self.var_7193c22a10fb5738 = undefined;

  if(isDefined(self.var_cfc6520f0f180b48) && self.var_cfc6520f0f180b48) {
    self setcamerathirdperson(1);
  } else {
    self setcamerathirdperson(0);
  }

  self.var_cfc6520f0f180b48 = undefined;

  if(isDefined(var_7beab0b5954061b4)) {
    killstreaks::awardkillstreak(var_7beab0b5954061b4, "other", undefined, undefined, undefined, 1);
  }
}

function private function_de1ecc357c566838(params) {
  if(params.streakitem.streakname != "remote_robot") {
    return;
  }

  thread function_3d815405834b715c();
  thread function_278d8073ab0d6313();
}

function private function_3d815405834b715c() {
  self endon(#"disconnect");
  result = utility::waittill_any_return("remote_robot_landed", "remote_robot_ended");

  if(result != "remote_robot_landed") {
    return;
  }

  helmet = utility::spawn_model(%"hash_53430b10dcfbc181", self gettagorigin("j_head"), self gettagangles("j_head"));
  helmet linkTo(self, "j_head", (-12, 0, 0), (0, 0, 0));
  self.var_5a12de780c63318d = 1;
  self waittill(#"remote_robot_ended");

  if(self.var_5a12de780c63318d) {
    helmet unlink();
    helmet delete();
    self.var_5a12de780c63318d = undefined;
  }
}

function private function_278d8073ab0d6313() {
  self endon(#"disconnect");
  result = utility::waittill_any_return("remote_robot_landed", "remote_robot_ended");

  if(result != "remote_robot_landed") {
    return;
  }

  self endon(#"remote_robot_ended");

  while(true) {
    utility::waittill_any("weapon_fired", "melee_fired");

    if(!isalive(self)) {
      continue;
    }

    var_9d4550d562f890d7 = self gettagorigin("tag_eye") + (0, 0, 5);
    var_2f4d750bcced51a = vectorNormalize(anglesToForward(self getgunangles()));
    var_b0ec4782a33e87a5 = vectorNormalize(anglestoright(self getgunangles()));
    v_end = var_9d4550d562f890d7 + var_2f4d750bcced51a * 5000;
    var_a8e3976a66c5cfe2 = var_9d4550d562f890d7 + var_b0ec4782a33e87a5 * 20 + var_2f4d750bcced51a * -25;
    var_b8ff73115d10734d = vectorNormalize(v_end - var_a8e3976a66c5cfe2) * 1000;
    var_b516b09e4bd8b2ec = magicgrenademanual("points_of_power_mp_dagger", var_a8e3976a66c5cfe2, var_b8ff73115d10734d, 1.5, self);
    var_b516b09e4bd8b2ec.team = self.team;
    var_b516b09e4bd8b2ec.angles = vectortoangles(var_b8ff73115d10734d);
    var_b516b09e4bd8b2ec playSound("evt_trail_impact");
    thread function_8980cbc9b8198d3e(var_b516b09e4bd8b2ec);
    var_b516b09e4bd8b2ec thread function_a63b260eb7ac45fa(self);
    wait 0.4;

    if(!isalive(self)) {
      continue;
    }

    var_9d4550d562f890d7 = self gettagorigin("tag_eye");
    var_2f4d750bcced51a = vectorNormalize(anglesToForward(self getgunangles()));
    var_b0ec4782a33e87a5 = vectorNormalize(anglestoright(self getgunangles()));
    v_end = var_9d4550d562f890d7 + var_2f4d750bcced51a * 5000;
    var_10ffb5aca4ffdfe3 = var_9d4550d562f890d7 + var_b0ec4782a33e87a5 * -20 + var_2f4d750bcced51a * -25;
    var_9f46bc7a3e4e44 = vectorNormalize(v_end - var_10ffb5aca4ffdfe3) * 1000;
    var_b516c69e4bd8e34e = magicgrenademanual("points_of_power_mp_dagger", var_10ffb5aca4ffdfe3, var_9f46bc7a3e4e44, 1.5, self);
    var_b516c69e4bd8e34e.team = self.team;
    var_b516c69e4bd8e34e.angles = vectortoangles(var_9f46bc7a3e4e44);
    var_b516c69e4bd8e34e playSound("evt_trail_impact");
    thread function_8980cbc9b8198d3e(var_b516c69e4bd8e34e);
    var_b516c69e4bd8e34e thread function_a63b260eb7ac45fa(self);
  }
}

function private function_8980cbc9b8198d3e(projectile) {
  level endon(#"game_ended");
  self endon(#"disconnect");
  round_difficulty = zm_utility::get_round_number();
  zombie_base_health = namespace_9d8e359c3b1041e5::function_870440d8340968c0("zombie_base", round_difficulty);
  damage = int(zombie_base_health * 0.2);
  projectile waittill(#"death");

  if(!isDefined(projectile.origin)) {
    return;
  }

  var_5a77848db06a6800 = projectile.origin;
  var_3e5df7c437647749 = getaiarrayinradius(var_5a77848db06a6800, 75);

  foreach(var_4bb0e1fba6e89f7d in var_3e5df7c437647749) {
    if(isalive(var_4bb0e1fba6e89f7d) && isPlayer(self)) {
      if(!isDefined(level.var_f6df644a29468234)) {
        level.var_f6df644a29468234 = throttle::throttle_initialize("bat_dagger_projectile_dmg", 1);
      }

      throttle::throttle_wait_in_queue(level.var_f6df644a29468234, var_4bb0e1fba6e89f7d);
      var_4bb0e1fba6e89f7d dodamage(damage, var_5a77848db06a6800, self, self, "MOD_UNKNOWN", "none", "none", undefined, 1073741824);

      if(isalive(var_4bb0e1fba6e89f7d) && utility::percent_chance(7)) {
        if(isDefined(var_4bb0e1fba6e89f7d.aicategory)) {
          if(var_4bb0e1fba6e89f7d.aicategory == "normal") {
            var_4bb0e1fba6e89f7d zombie_knockdown::function_a113e6ee43535d37(self.origin, damage);
            continue;
          }

          if(var_4bb0e1fba6e89f7d.aicategory != "hvt" && var_4bb0e1fba6e89f7d.aicategory != "boss") {
            n_time = gettime();

            if(!isDefined(var_4bb0e1fba6e89f7d.var_76dd8dcfc38c5b6) || n_time - var_4bb0e1fba6e89f7d.var_76dd8dcfc38c5b6 >= 10000) {
              var_4bb0e1fba6e89f7d.var_76dd8dcfc38c5b6 = n_time;
              var_4bb0e1fba6e89f7d zombie_stun::stun_ai(2);
            }
          }
        }
      }
    }
  }
}

function private function_a63b260eb7ac45fa(player) {
  self notify(#"hash_4a04b9fcdf0d882c");
  self endon(#"hash_4a04b9fcdf0d882c");
  level endon(#"game_ended");
  self endon(#"death");
  wait 1.5;

  if(isDefined(self)) {
    self delete();
  }
}

function private function_f4ff77bc2b96c9f5(var_6f5c0bece5deb66e) {
  self endon(#"disconnect");
  self.var_91aa3bc85e57d496 = 0;
  self.var_257b753312bc8810 = var_6f5c0bece5deb66e.size;

  foreach(enemy in var_6f5c0bece5deb66e) {
    if(isDefined(enemy) && isalive(enemy)) {
      enemy thread function_c8599ddb8ba24007(self);
    }
  }

  result = utility::waittill_any_return("bat_fight_all_killed", "remote_robot_ended");

  if(result == "bat_fight_all_killed") {
    wait 1;
    self playsoundtoplayer("evt_ee_complete_success_stinger", self);
    thread zm_vo::function_8c1a12974bd11f01("hornet_hesd2_mecha_kaiju_defeat_last_enemy");
    level utility::flag_set("all_mkbp_def");
    wait 2;
    self notify(#"hash_a0fa485c49c43c68");
    level utility::callsharedfunc(#"zombie_challenges", #"hash_15800b43a7bb4ab8", #"hash_7a419acaa1cd605f", [self]);
  } else {
    wait 1;
    self playsoundtoplayer("evt_ee_fail_stinger", self);
    level thread function_74c1a7068090d334(var_6f5c0bece5deb66e);
    function_c6698e7419e536b1();
    level.var_f0ea9a852a0b0cdf.var_2b53e32ba0c4f3bd = zm_utility::get_round_number();
    level zm_quest::function_4eefe6de31f5ddab(#"hash_567a58bbe4197778", #"hash_1affb54f0a375c65", level.var_f0ea9a852a0b0cdf.var_2b53e32ba0c4f3bd);
  }

  self.var_91aa3bc85e57d496 = undefined;
  self.var_257b753312bc8810 = undefined;
  musicbank_utility::function_4f253fd35ec68cbc(level.players, #"hash_a9a7deee1b3f1238");
  level notify(#"bat_arena_ended");
}

function private function_c8599ddb8ba24007(player) {
  player endon(#"disconnect");
  player endon(#"remote_robot_ended");
  self waittill(#"death");
  player.var_91aa3bc85e57d496++;

  if(player.var_91aa3bc85e57d496 >= player.var_257b753312bc8810) {
    player notify(#"bat_fight_all_killed");
  }
}

function private function_604859da4f5a1ac1(var_6f5c0bece5deb66e) {
  level endon(#"game_ended");
  level endon(#"bat_arena_ended");
  self waittill(#"disconnect");
  musicbank_utility::function_4f253fd35ec68cbc(level.players, #"hash_a9a7deee1b3f1238");
  level thread function_74c1a7068090d334(var_6f5c0bece5deb66e);
  function_c6698e7419e536b1();
  level.var_f0ea9a852a0b0cdf.var_2b53e32ba0c4f3bd = zm_utility::get_round_number();
  level zm_quest::function_4eefe6de31f5ddab(#"hash_567a58bbe4197778", #"hash_1affb54f0a375c65", level.var_f0ea9a852a0b0cdf.var_2b53e32ba0c4f3bd);
  level notify(#"bat_arena_ended");
}

function private function_74c1a7068090d334(var_6f5c0bece5deb66e) {
  wait 1;

  foreach(enemy in var_6f5c0bece5deb66e) {
    if(isDefined(enemy) && isalive(enemy)) {
      enemy kill();
    }
  }
}

function private function_678eb60dc98d7217() {
  mdl = level.var_f0ea9a852a0b0cdf.var_da5079f846860132;

  if(isDefined(mdl)) {
    if(isDefined(mdl.interact)) {
      mdl.interact delete();
    }

    if(isDefined(mdl.outline_id)) {
      outline::outlinedisable(mdl.outline_id, mdl);
    }

    mdl delete();
  }

  level.var_f0ea9a852a0b0cdf.var_54b098e7a42b3481 = 0;
  level.var_f0ea9a852a0b0cdf.var_da5079f846860132 = undefined;
}

function private function_c6698e7419e536b1() {
  var_1bd2b7f4172f500b = getentitylessscriptablearray("bat_mnhs", #targetname);

  foreach(HOUSE in var_1bd2b7f4172f500b) {
    HOUSE utility::function_7c10ea82c1e305b8("model", "default");
    HOUSE utility::function_7c10ea82c1e305b8("fx", "none");
  }
}

function private function_4437900a30bdb9bd(var_6f5c0bece5deb66e, var_6d00ee6134de5b12) {
  level endon(#"game_ended");
  level endon(#"bat_arena_ended");
  var_1bd2b7f4172f500b = getentitylessscriptablearray("bat_mnhs", #targetname);

  while(true) {
    wait 0.25;

    foreach(HOUSE in var_1bd2b7f4172f500b) {
      if(HOUSE utility::function_9f2c41c1dcc8c94("model", "default")) {
        var_af193668c71a6d96 = 0;

        if(isDefined(var_6d00ee6134de5b12) && isalive(var_6d00ee6134de5b12)) {
          if(distancesquared(var_6d00ee6134de5b12.origin, HOUSE.origin) <= 400) {
            var_af193668c71a6d96 = 1;
          }
        }

        if(!var_af193668c71a6d96) {
          foreach(enemy in var_6f5c0bece5deb66e) {
            if(isDefined(enemy) && isalive(enemy)) {
              if(distancesquared(enemy.origin, HOUSE.origin) <= 400) {
                var_af193668c71a6d96 = 1;
                break;
              }
            }
          }
        }

        if(var_af193668c71a6d96) {
          var_e83379e4a374f832 = isent(var_6d00ee6134de5b12) && isalive(var_6d00ee6134de5b12) ? var_6d00ee6134de5b12 : undefined;
          HOUSE scriptabledodamage(9999, var_e83379e4a374f832, var_e83379e4a374f832, undefined, undefined, "MOD_MELEE");
        }
      }
    }
  }
}

function private function_799dd9f616606c2d(var_9f4a1af935c7ab8) {
  level endon(#"game_ended");
  var_4004f65ef32d4824 = utility::getStructArray("ab_sp_watch", "targetname");

  if(var_4004f65ef32d4824.size == 0 || level.players.size <= 1) {
    return;
  }

  var_ce67142cda649590 = [];
  var_b5bdfe7cd4a0bf4f = 0;

  foreach(player in level.players) {
    if(player == var_9f4a1af935c7ab8 || player == level.var_5ef1853dde7df266 || player.sessionstate == "spectator") {
      continue;
    }

    var_fa37f88a7b0482d3 = var_4004f65ef32d4824[var_b5bdfe7cd4a0bf4f % var_4004f65ef32d4824.size];
    var_b5bdfe7cd4a0bf4f++;
    player thread function_41072bcfa704d11c(var_fa37f88a7b0482d3);
    var_ce67142cda649590[var_ce67142cda649590.size] = player;
  }

  level utility::waittill_any_timeout(90, "bat_arena_ended");
  function_77caaea5d4a11fbd(var_ce67142cda649590);
}

function private function_41072bcfa704d11c(var_fa37f88a7b0482d3) {
  self endon(#"disconnect");

  while(!self isonground()) {
    wait 0.1;
  }

  thread utility::fadetoblackforplayer(self, 1, 0.5);
  self setstance("stand");
  val::set("bat_spectator", "prone", 0);
  val::set("bat_spectator", "crouch", 0);
  val::set("bat_spectator", "allow_jump", 0);
  wait 0.5;
  self.var_9b5ed3c45d5a5535 = self.origin;
  self.var_15a44af9d0e4010b = self.angles;
  self.var_18976542bf54139e = self getcamerathirdperson();

  if(!self getcamerathirdperson()) {
    self setcamerathirdperson(1);
  }

  val::set("bat_spectator", "allow_toggle_third_person", 0);
  val::set("bat_spectator", "ignoreme", 1);
  val::set("bat_spectator", "damage", 0);
  val::set("bat_spectator", "show_hud", 0);
  val::set("bat_spectator", "hide_viewmodel", 1);
  val::set("bat_spectator", "weapon", 0);
  val::set("bat_spectator", "weapon_switch", 0);
  val::set("bat_spectator", "supers", 0);
  val::set("bat_spectator", "gesture", 0);
  val::set("bat_spectator", "killstreaks", 0);
  val::set("bat_spectator", "fire", 0);
  val::set("bat_spectator", "offhand_weapons", 0);
  val::set("bat_spectator", "offhand_primary_weapons", 0);
  val::set("bat_spectator", "offhand_secondary_weapons", 0);
  var_48d7479b5e64f60d = var_fa37f88a7b0482d3.origin + (0, 0, 0);
  self.var_ac0ab53b70447405 = utility::spawn_model(%"hash_2426c25c9a3c52bd", var_48d7479b5e64f60d, var_fa37f88a7b0482d3.angles ?? (0, 0, 0), undefined, 5);
  self.var_50d1adaf1f68b916 = utility::spawn_model("tag_origin", var_fa37f88a7b0482d3.origin + anglesToForward(var_fa37f88a7b0482d3.angles) * -14 + (0, 0, -50), var_fa37f88a7b0482d3.angles ?? (0, 0, 0));
  self setOrigin(self.var_50d1adaf1f68b916.origin);
  self setplayerangles(self.var_50d1adaf1f68b916.angles);
  self playerlinktodelta(self.var_50d1adaf1f68b916, undefined, 1, 180, 180, -6, 30);
  self playerhide();
  pbgpostfxbundlestart(self, %"cer_mp_rcxd_drive");
  self.var_12f41c530720cd5d = 1;
  thread function_224e93e36d36ddd();
  wait 1;
  thread utility::fadetoblackforplayer(self, 0, 0.5);
}

function private function_ca428fa22375c56a() {
  self endon(#"disconnect");

  if(self.var_9b5ed3c45d5a5535) {
    streamhint::playerstreamhintlocation(self.var_9b5ed3c45d5a5535);
  }

  thread utility::fadetoblackforplayer(self, 1, 0.5);
  wait 0.5;
  function_14393606183750f0();
  self unlink();

  if(isDefined(self.var_50d1adaf1f68b916)) {
    self.var_50d1adaf1f68b916 delete();
    self.var_50d1adaf1f68b916 = undefined;
  }

  if(isDefined(self.var_ac0ab53b70447405)) {
    self.var_ac0ab53b70447405 delete();
    self.var_ac0ab53b70447405 = undefined;
  }

  if(isDefined(self.var_9b5ed3c45d5a5535)) {
    self setOrigin(self.var_9b5ed3c45d5a5535);
    self setplayerangles(self.var_15a44af9d0e4010b);
    self.var_9b5ed3c45d5a5535 = undefined;
    self.var_15a44af9d0e4010b = undefined;
  }

  if(isDefined(self.var_18976542bf54139e) && !self.var_18976542bf54139e) {
    self setcamerathirdperson(0);
  }

  self.var_18976542bf54139e = undefined;
  pbgpostfxbundleend(self, %"cer_mp_rcxd_drive");
  self playershow();
  self.var_12f41c530720cd5d = undefined;
  thread utility::fadetoblackforplayer(self, 0, 0.5);
}

function private function_77caaea5d4a11fbd(var_ce67142cda649590) {
  foreach(player in var_ce67142cda649590) {
    if(isDefined(player)) {
      player thread function_ca428fa22375c56a();
    }
  }
}

function private function_224e93e36d36ddd() {
  self endon(#"disconnect");
  level endon(#"bat_arena_ended");

  while(isDefined(self.var_12f41c530720cd5d) && self.var_12f41c530720cd5d) {
    if(self useButtonPressed() && self.var_ac0ab53b70447405) {
      playsoundatpos(self.var_ac0ab53b70447405.origin, "evt_kaijuu_battle_single_scream");

      while(self useButtonPressed()) {
        waitframe();
      }

      wait 0.5;
    } else if(self.var_ac0ab53b70447405) {
      self.var_ac0ab53b70447405.angles = self.angles + (0, 30, 0);
    }

    waitframe();
  }
}

function private function_5c838675ab6d75f3() {
  self endon(#"disconnect");
  self endon(#"remote_robot_ended");
  wait 2;
  thread zm_vo::function_8c1a12974bd11f01("hornet_hesd2_mecha_kaiju_battle_start");
}

function private function_163904de662d01a4() {
  self endon(#"disconnect");
  level endon(#"bat_arena_ended");
  var_1bd2b7f4172f500b = getentitylessscriptablearray("bat_mnhs", #targetname);
  var_4e01a507adaedfc5 = [];
  var_ca5736092f9530b7 = 0;
  var_4ba618e95f5b036d = 0;
  var_58cb17d702f5e445 = [];
  var_58cb17d702f5e445[0] = #"hash_8fed5f8b107782a7";
  var_58cb17d702f5e445[1] = #"hash_8fed608b1077845a";
  var_58cb17d702f5e445[2] = #"hash_8fed618b1077860d";
  var_58cb17d702f5e445[3] = #"hash_8fed5a8b10777a28";
  var_58cb17d702f5e445[4] = #"hash_8fed5b8b10777bdb";
  var_58cb17d702f5e445[5] = #"hash_8fed5c8b10777d8e";
  var_58cb17d702f5e445[6] = #"hash_8fed5d8b10777f41";
  var_58cb17d702f5e445[7] = #"hash_8fed568b1077735c";
  var_f0c7bbe9f1f92ce2 = [];
  var_f0c7bbe9f1f92ce2[0] = "hesd2_mecha_kaiju_destroy_structure_alt09";
  var_f0c7bbe9f1f92ce2[1] = "hesd2_mecha_kaiju_destroy_structure_alt10";
  var_f0c7bbe9f1f92ce2[2] = "hesd2_mecha_kaiju_destroy_structure_alt11";
  var_f0c7bbe9f1f92ce2[3] = "hesd2_mecha_kaiju_destroy_structure_alt12";

  while(true) {
    wait 0.5;

    foreach(HOUSE in var_1bd2b7f4172f500b) {
      if(!arraycontains(var_4e01a507adaedfc5, HOUSE)) {
        if(!HOUSE utility::function_9f2c41c1dcc8c94("model", "default")) {
          var_4e01a507adaedfc5[var_4e01a507adaedfc5.size] = HOUSE;
          n_time = gettime();

          if(n_time - var_4ba618e95f5b036d >= 500) {
            playsoundatpos(HOUSE.origin, "evt_kaijuu_battle_crowd_scream");
            var_4ba618e95f5b036d = n_time;
          }

          n_time = gettime();

          if(randomfloat(1) <= 0.5 && n_time - var_ca5736092f9530b7 >= 30000) {
            var_ca5736092f9530b7 = n_time;
            var_4c90e8ccc0317f0 = randomint(12);

            if(var_4c90e8ccc0317f0 < 8) {
              level thread overlord::playevent(var_58cb17d702f5e445[var_4c90e8ccc0317f0], level.players);
              continue;
            }

            var_d9d79007ea66bf2c = var_4c90e8ccc0317f0 - 8;
            level thread overlord::playconversation(var_f0c7bbe9f1f92ce2[var_d9d79007ea66bf2c], level.players);
          }
        }
      }
    }
  }
}

function private function_875147c303e760ce(params) {
  foreach(player in level.players) {
    if(isalive(player)) {
      player killstreaks::awardkillstreak("remote_robot", "other", undefined, undefined, undefined, 1);
    }
  }
}

function private function_dce360dc47c7781a() {
  zm_quest::function_bc99f123a684344f(#"hash_567a58bbe4197778");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x24>", "<dev string:x3b>", &function_9dec469f863cdb78, 1);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x4b>", "<dev string:x63>", &function_986ce4cafbd32646, 1);
  zm_quest::function_c1400a2f4670c23f();
}

function private function_9dec469f863cdb78() {
  player = level.players[0];

  if(!isDefined(player)) {
    return;
  }

  if(isDefined(player.var_12f41c530720cd5d) && player.var_12f41c530720cd5d) {
    player thread function_ca428fa22375c56a();
    return;
  }

  var_4004f65ef32d4824 = utility::getStructArray("<dev string:x72>", "<dev string:x7e>");

  if(var_4004f65ef32d4824.size == 0) {
    return;
  }

  if(!isDefined(level.var_f0ea9a852a0b0cdf.var_e2f3e6b126c5f3e6)) {
    level.var_f0ea9a852a0b0cdf.var_e2f3e6b126c5f3e6 = 0;
  }

  player thread function_41072bcfa704d11c(var_4004f65ef32d4824[level.var_f0ea9a852a0b0cdf.var_e2f3e6b126c5f3e6]);
  level.var_f0ea9a852a0b0cdf.var_e2f3e6b126c5f3e6++;
  level.var_f0ea9a852a0b0cdf.var_e2f3e6b126c5f3e6 %= var_4004f65ef32d4824.size;
}

function private function_986ce4cafbd32646() {
  player = level.players[0];

  if(!player) {
    return;
  }

  player thread function_d4eb68470027550();
}

# /