/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_b08cfd938b4688f.gsc
*********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_attractor_manager.gsc;
#using scripts\mp\zm\systems\zm_save.gsc;
#using script_214060780e647f61;
#using script_236edd51aea4c314;
#using scripts\mp\interaction.gsc;
#using scripts\mp\zm\systems\weapons\zm_damage.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using scripts\mp\zm\systems\zm_music.gsc;
#using scripts\mp\zm\maps\zm_sat_locust\zm_sat_locust_util.gsc;
#using scripts\mp\zm\systems\zm_vo.gsc;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\anim\dialogue;
#using scripts\common\callbacks;
#using scripts\common\debug;
#using scripts\common\devgui;
#using scripts\common\powerups;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\battlechatter_mp;

#namespace namespace_ee77ed3d068c5ad5;

function private autoexec __init__system__() {
  system::register(#"hash_9a9f22ecb2a5ad11", [#"zm_quest", #"locust_mq"], &pre_main, &post_main);
}

function private pre_main() {
  if(!getdvarint(@ "hash_42aabbfc77596f77", 0)) {
    return;
  }

  level.var_7e07a266d5318a7f.var_76336fa201b3661d = spawnStruct();
  level.var_7e07a266d5318a7f.var_76336fa201b3661d.zone_name = "zone_downtown_meadhall";
  level.var_7e07a266d5318a7f.var_76336fa201b3661d.var_7a018e34c90cd7f9 = zm_quest::function_b0a5181ebe7bb905() ? getdvarint(@ "hash_b32cdc4ccacd78f6", 2) : getdvarint(@ "hash_15b6c9f300071645", 5);
  level.var_7e07a266d5318a7f.var_76336fa201b3661d.var_e168ad22c5f220d = getdvarint(@ "hash_ea463703f533f210", 72);
  zm_quest::register_quest_step(#"hash_9a9f22ecb2a5ad11", #"attack_ss", &function_7d6d613ab952c071, &function_60062348e78b78d6);
  zm_quest::register_quest_step(#"hash_9a9f22ecb2a5ad11", #"collect_fragment", &function_7d6d5e3ab952b9d8, &function_60062248e78b76a3);
  zm_quest::register_quest_step(#"hash_9a9f22ecb2a5ad11", #"hash_1f2495b745507c45", &function_7d6d5f3ab952bc0b, &function_60062148e78b7470);
  zm_quest::register_quest_step(#"hash_9a9f22ecb2a5ad11", #"place_fragment", &function_e963d59dc8feaa07, &function_66f87d6979309cf4);
  zm_quest::register_quest_step(#"hash_9a9f22ecb2a5ad11", #"hash_46057803af6dcc8b", &function_e963d69dc8feac3a, &function_66f880697930a38d);
  zm_quest::register_quest_step(#"hash_9a9f22ecb2a5ad11", #"hash_1a6c2f18426c14d7", &function_e963d79dc8feae6d, &function_66f87f697930a15a);
  zm_quest::register_quest_step(#"hash_9a9f22ecb2a5ad11", #"holdout", &function_e963d09dc8fe9f08, &function_66f87a697930965b);
  zm_quest::register_quest_step(#"hash_9a9f22ecb2a5ad11", #"hash_be030634210db169", &function_e963d19dc8fea13b, &function_66f8796979309428);
  zm_quest::register_quest_step(#"hash_9a9f22ecb2a5ad11", #"make_offering", &function_7d6d643ab952c70a, &function_60062848e78b83d5);
  zm_quest::register_quest_step(#"hash_9a9f22ecb2a5ad11", #"hash_abf52d69bd7c3f52", &function_31f8869dfe36254a, &function_cc5da069c3749c2d);
  zm_quest::register_quest_step(#"hash_9a9f22ecb2a5ad11", #"activate_offering", &function_31f8859dfe362317, &function_cc5d9d69c3749594);
  zm_quest::register_quest_step(#"hash_9a9f22ecb2a5ad11", #"hash_6b5a806498d19632", &function_7d6d653ab952c93d, &function_60062748e78b81a2);
}

function private post_main() {
  level thread function_27a5e2a2fdbb4841();

  if(!getdvarint(@ "hash_42aabbfc77596f77", 0)) {
    return;
  }

  if(isofflinetoolrun(31)) {
    return;
  }

  level thread function_efd10cb86b28854f();
  level thread function_cf8782cbf8347566();
  level thread function_d25f5b9c820b6358();
  level thread function_39d77a454dfa20b3();
  zm_save::function_1f44a48caae2acbf();
  utility::flag_wait("onStartGameTypeFinished");
  level thread zm_quest::start_quest(#"hash_9a9f22ecb2a5ad11");

  debug_init();
}

function private function_7d6d613ab952c071(skipped, var_e4988207ae5366a6) {
  if(skipped || var_e4988207ae5366a6) {
    return;
  }

  level thread function_9b3d6619db6cd8fd();
  utility::flag_wait("mq_rl_step_01");
}

function private function_60062348e78b78d6(skipped, var_e4988207ae5366a6) {
  profilestart();

  if(skipped || var_e4988207ae5366a6) {
    function_66361e45e91d83f6(1);
    utility::flag_set("mq_rl_step_01");
  } else {
    level thread function_66361e45e91d83f6();
  }

  if(zm_quest::function_b0a5181ebe7bb905()) {
    level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
    level thread zm_quest::function_ad7936cf139a7fd7(15, 1, 0);
  }

  profilestop();
}

function private function_9b3d6619db6cd8fd() {
  level endon(#"mq_rl_step_01");
  level waittill(#"hash_8f18bfbbb60f1164");
  utility::flag_set("mq_rl_step_01");
}

function private function_66361e45e91d83f6(skipped = 0) {
  var_ff3f156fcd8fe422 = utility::getStruct("mqlo_ss_dr");
  end_pos = var_ff3f156fcd8fe422.origin;

  if(!skipped && namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_902a769e04a661fc")) {
    var_7e4ab9184003381 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_902a769e04a661fc");
    start_pos = var_7e4ab9184003381 gettagorigin("tag_r_chest");
    mdl = utility::spawn_model(%"sat_zm_locust_mack_01", start_pos, (0, 0, 0), undefined, 2.5);
    mdl utility::function_8001268940441423(start_pos, end_pos, (end_pos[0], end_pos[1], start_pos[2]), 1.5, 1, 1);
    mdl delete();
    playFX(utility::getfx("ejection_tube_splat"), end_pos);
  }

  params = {
    #spawntype: #"hash_b3c6952b16ea6ed9", #spawnangles: var_ff3f156fcd8fe422.angles, #spawnorigin: end_pos, #asset: % "zmloot_sat_locust_quest_mack"};
  item = namespace_e495dd30b8e3f508::function_ad467a9e3a104c8e(params);
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_b1ac45e87d3c09c3", item);
}

function private function_7d6d5e3ab952b9d8(skipped, var_e4988207ae5366a6) {
  if(skipped || var_e4988207ae5366a6) {
    return;
  }

  level callback::add("quest_item_used", &function_b737e1af0d05ce6d);
  utility::flag_wait("mq_rl_step_02");
}

function private function_60062248e78b76a3(skipped, var_e4988207ae5366a6) {
  profilestart();

  if(skipped || var_e4988207ae5366a6) {
    utility::flag_set("mq_rl_step_02");

    if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_b1ac45e87d3c09c3")) {
      item = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_b1ac45e87d3c09c3");
      item freescriptable();
    }

    zm_quest::function_b57dfe9625966b0b(#"hash_9a9f22ecb2a5ad11", 0, #"item_mack", 1);
  }

  level callback::remove("quest_item_used", &function_b737e1af0d05ce6d);

  if(zm_quest::function_b0a5181ebe7bb905()) {
    level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
  }

  profilestop();
}

function private function_b737e1af0d05ce6d(params) {
  if(params.bundle.scriptable == % "zmloot_sat_locust_quest_mack") {
    utility::flag_set("mq_rl_step_02");
    zm_quest::function_b57dfe9625966b0b(#"hash_9a9f22ecb2a5ad11", 0, #"item_mack", 1);
    zm_quest::function_55fa563df88a2834(#"hash_9a9f22ecb2a5ad11", #"item_mack", 1, params.player);
    namespace_e495dd30b8e3f508::function_63a23256772ea1b9(params.player);
    params.player thread zm_vo::function_8c1a12974bd11f01(#"hash_77d8e8f8655d0da1", #"hash_5212ed7ec42f115a");
  }
}

function private function_7d6d5f3ab952bc0b(skipped, var_e4988207ae5366a6) {
  if(skipped || var_e4988207ae5366a6) {
    return;
  }
}

function private function_60062148e78b7470(skipped, var_e4988207ae5366a6) {
  profilestart();
  utility::flag_set("mq_rl_step_03");

  if(zm_quest::function_b0a5181ebe7bb905()) {
    level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
  }

  profilestop();
}

function private function_27a5e2a2fdbb4841() {
  blocker = getEnt("mq_locate_blocker", #targetname);

  if(!isDefined(blocker)) {
    return;
  }

  blocker hide();
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"mq_locate_blocker", blocker);
}

function private function_efd10cb86b28854f() {
  utility::flag_wait("scriptables_ready");
  var_5496d297a2955fd7 = utility::getStruct("mqlo_ha_fi");
  var_31aedea5f21482ec = utility::getStruct(var_5496d297a2955fd7.target);

  if(zm_quest::function_b0a5181ebe7bb905()) {
    hint = utility::callsharedfunc(#"hash_7bccf9be907a0c7d", #"hash_705192ed21807ad9", #"hash_1c92cec617cca51f");
  }

  hall_fire = spawnscriptable(%"sat_zm_firepit_reginald", var_5496d297a2955fd7.origin, var_5496d297a2955fd7.angles);
  hall_fire.interact = spawnscriptable(%"sat_zm_prop_mack", var_31aedea5f21482ec.origin, var_31aedea5f21482ec.angles);
  hall_fire.interact = interaction::function_2558ae94964fd952(hall_fire.interact, &function_3a77470615a8aea8, undefined, undefined, hint);
  hall_fire setscriptablepartstate(#"body", #"visible");
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_8d00b8d1f10e5389", hall_fire);
}

function private function_e963d59dc8feaa07(skipped, var_e4988207ae5366a6) {
  if(skipped || var_e4988207ae5366a6) {
    return;
  }

  hall_fire = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_8d00b8d1f10e5389");
  hall_fire.interact setscriptablepartstate(#"hash_b1bc449d68727094", #"enabled");
  utility::flag_wait("mq_rl_step_03_a");
}

function private function_66f87d6979309cf4(skipped, var_e4988207ae5366a6) {
  profilestart();

  if(skipped || var_e4988207ae5366a6) {
    hall_fire = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_8d00b8d1f10e5389");
    hall_fire.interact function_3a77470615a8aea8();
  }

  if(zm_quest::function_b0a5181ebe7bb905()) {
    level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
  }

  profilestop();
}

function private function_3a77470615a8aea8(player) {
  if(isDefined(self)) {
    self setscriptablepartstate(#"hash_b1bc449d68727094", #"placed");
  }

  var_5496d297a2955fd7 = utility::getStruct("mqlo_ha_fi");
  var_31aedea5f21482ec = utility::getStruct(var_5496d297a2955fd7.target);
  namespace_e495dd30b8e3f508::function_63a23256772ea1b9(player);

  if(player) {
    level thread battlechatter_mp::trysaylocalsound(player, #"hash_5212ed7ec42f115a");
  }

  var_bf5c9cf5da353342 = utility::spawn_model(%"sat_zm_locust_mack_01", var_31aedea5f21482ec.origin, var_31aedea5f21482ec.angles);
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_1ab0feb7cfae1bd0", var_bf5c9cf5da353342);
  utility::flag_set("mq_rl_step_03_a");
}

function private function_c8b2c1e362716da5() {
  self endon(#"death");
  var_12a282766c13c22a = 20;

  while(true) {
    self rotatepitch(360, var_12a282766c13c22a);
    wait var_12a282766c13c22a;
  }
}

function private function_e963d69dc8feac3a(skipped, var_e4988207ae5366a6) {
  if(skipped || var_e4988207ae5366a6) {
    return;
  }

  hall_fire = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_8d00b8d1f10e5389");
  hall_fire.health = 100;
  hall_fire.var_af70f02bb9462edd = 1;
  hall_fire.var_436fc13baa7377d8 = 1;
  hall_fire.var_18d4007b123c953a = 0;
  hall_fire namespace_d50fa30cd4ed0709::function_616a001ab0405289(&function_f79d28193278c4fb);
  hall_fire callback::add(#"hash_11e40a4909e138f7", &function_75d0e26e1c7db03e);
  utility::flag_wait("mq_rl_step_03_b");
}

function private function_66f880697930a38d(skipped, var_e4988207ae5366a6) {
  profilestart();
  hall_fire = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_8d00b8d1f10e5389");
  hall_fire setscriptablepartstate(#"lit", #"begin");

  if(skipped || var_e4988207ae5366a6) {
    hall_fire.health = 0;
    hall_fire.var_af70f02bb9462edd = 0;
    hall_fire namespace_d50fa30cd4ed0709::function_c31f9d79d5ceb7ec(&function_f79d28193278c4fb);
    hall_fire callback::remove(#"hash_11e40a4909e138f7", &function_75d0e26e1c7db03e);
    utility::flag_set("mq_rl_step_03_b");
  }

  if(zm_quest::function_b0a5181ebe7bb905()) {
    level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
  }

  profilestop();
}

function private function_f79d28193278c4fb(params) {
  if(namespace_e625df044ece0a58::function_c531ee6013cf3d72(params)) {
    return self.health;
  }

  return 0;
}

function private function_75d0e26e1c7db03e(params) {
  if(params.eattacker) {
    params.eattacker thread zm_vo::function_8c1a12974bd11f01(#"hash_cfe387c1d121c73b", #"bc_flavor_player_positive");
  }

  utility::flag_set("mq_rl_step_03_b");
}

function private function_e963d79dc8feae6d(skipped, var_e4988207ae5366a6) {
  if(skipped || var_e4988207ae5366a6) {
    return;
  }

  level.var_6eb19557a84e3314.var_52c648448262fe13 = 1;
  level callback::add(#"hash_462433e659e82d48", &function_1577c5038f287ec0);
  function_6f4d5facaa056b86();
  level callback::add(#"hash_2ae271dee4ec81dc", &function_7ba2b2aed0fde63b);
  level callback::add(#"hash_495068f01155197e", &function_516b8f40eb34e8c1);
  utility::flag_wait("mq_rl_step_03_c");
}

function private function_66f87f697930a15a(skipped, var_e4988207ae5366a6) {
  profilestart();
  level.var_6eb19557a84e3314.var_52c648448262fe13 = 0;
  level callback::remove(#"hash_2ae271dee4ec81dc", &function_7ba2b2aed0fde63b);
  hall_fire = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_8d00b8d1f10e5389");
  hall_fire setscriptablepartstate(#"lit", #"complete");

  if(skipped || var_e4988207ae5366a6) {
    utility::flag_set("mq_rl_step_03_c");
  }

  if(zm_quest::function_b0a5181ebe7bb905()) {
    level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
  }

  profilestop();
}

function private function_6f4d5facaa056b86() {
  hall_fire = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_8d00b8d1f10e5389");
  hall_fire.var_d650190d6c9bc640 = level.var_7e07a266d5318a7f.var_76336fa201b3661d.var_7a018e34c90cd7f9;
}

function private function_7ba2b2aed0fde63b(params) {
  profilestart();

  if(!function_d3f76a2718ec2dbe(params, params.mover.origin)) {
    profilestop();
    return;
  }

  params.player namespace_a2ac018b5e2d48d3::function_31e00c35c13bd665();
  params.var_754a66704be18e9f = 0;
  function_6cf778806f9705ad(params.player);
  profilestop();
}

function private function_6cf778806f9705ad(player) {
  hall_fire = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_8d00b8d1f10e5389");

  if(!isDefined(hall_fire.var_b8cc0df54c3ba509)) {
    hall_fire.var_b8cc0df54c3ba509 = 0;
  }

  hall_fire.var_b8cc0df54c3ba509++;
  hall_fire setscriptablepartstate(#"lit", "consumed_" + hall_fire.var_b8cc0df54c3ba509);

  iprintlnbold("<dev string:x24>" + hall_fire.var_b8cc0df54c3ba509);

  if(hall_fire.var_b8cc0df54c3ba509 == 1 && namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_1ab0feb7cfae1bd0")) {
    var_bf5c9cf5da353342 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_1ab0feb7cfae1bd0");
    var_bf5c9cf5da353342 thread function_c8b2c1e362716da5();
  }

  if(hall_fire.var_b8cc0df54c3ba509 == hall_fire.var_d650190d6c9bc640) {
    utility::flag_set("mq_rl_step_03_c" + "_completed");
    level callback::remove(#"hash_2ae271dee4ec81dc", &function_7ba2b2aed0fde63b);
    level thread utility::flag_set_delayed("mq_rl_step_03_c", 2);

    if(player) {
      hall_fire.var_dd682273ab8c4a44 = player;
      players = utility::get_alive_players(0);

      if(players.size > 1) {
        players = arrayremove(players, player);
        var_dc4fa75655c6106d = sortbydistancecullbyradius(players, player.origin, 512);
        var_9339bbb1ae6d46bb = utility::array_random(var_dc4fa75655c6106d);

        if(var_9339bbb1ae6d46bb) {
          var_9339bbb1ae6d46bb thread zm_vo::function_8c1a12974bd11f01(#"hash_7facaea22922933a", #"bc_flavor_player_positive");
        }
      }
    }

    return true;
  }

  return false;
}

function private function_516b8f40eb34e8c1(params) {
  if(!function_d3f76a2718ec2dbe(params, params.end)) {
    return;
  }

  hall_fire = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_8d00b8d1f10e5389");
  params.end = hall_fire.origin;
}

function private function_d3f76a2718ec2dbe(params, end) {
  radius = level.var_7e07a266d5318a7f.var_76336fa201b3661d.var_e168ad22c5f220d;
  hall_fire = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_8d00b8d1f10e5389");

  if(params.trace["hittype"] == "hittype_scriptable" && params.trace["scriptable"] == hall_fire) {
    return true;
  } else if(params.trace["hittype"] == "hittype_world") {
    if(!isDefined(end) || !isDefined(hall_fire.origin)) {
      return false;
    }

    if(distance2dsquared(end, hall_fire.origin) <= squared(radius)) {
      return true;
    }
  }

  if(!isDefined(end) || !isDefined(hall_fire.origin)) {
    return false;
  }

  zone = params.player zone_manager::get_current_zone();

  if(zone.zone_name != "zone_downtown_meadhall") {
    return false;
  }

  var_5960c2bca87c75c6 = end - hall_fire.origin;

  if(var_5960c2bca87c75c6[2] > 32) {
    return false;
  }

  if(!utility::within_fov(params.player getcamerathirdpersonorigin(), params.player getplayerangles(), hall_fire.origin, cos(60))) {
    return false;
  }

  player_fwd = anglesToForward(params.player.angles);
  var_91ed3aab298be8cc = vectorNormalize(hall_fire.origin - params.player.origin);
  dot = vectordot(player_fwd, var_91ed3aab298be8cc);
  dist = distance2d(hall_fire.origin, params.player.origin);
  var_f837b64d3c041b1b = mapfloat(40, 1000, 0.9, 0.995, dist);

  if(abs(dot) >= var_f837b64d3c041b1b) {
    return true;
  }

  return false;
}

function private function_1577c5038f287ec0(params) {
  return false;
}

function private function_e963d09dc8fe9f08(skipped, var_e4988207ae5366a6) {
  if(skipped || var_e4988207ae5366a6) {
    return;
  }

  zm_quest::function_3c363613c60958f5("mq_locate_lockdown");
  utility::flag_set("mq_locate_lockdown");
  params = namespace_e495dd30b8e3f508::function_5174cc6676c87a1("mq_locate_holdout", "zone_downtown_meadhall", &function_5715145c110ebe04, &function_94f7f341f5a3f1a9);
  namespace_e495dd30b8e3f508::function_ab2a8e7992fd39fe(params);
  function_91338a819cdb2e5();
  utility::flag_wait("mq_rl_step_03_d");
}

function private function_66f87a697930965b(skipped, var_e4988207ae5366a6) {
  profilestart();
  zm_quest::function_7fb356c0028d0a64("mq_locate_lockdown");
  utility::flag_clear("mq_locate_lockdown");
  level callback::remove(#"hash_462433e659e82d48", &function_1577c5038f287ec0);

  if(namespace_e495dd30b8e3f508::function_2843f52d4913dcda("mq_locate_holdout")) {
    namespace_e495dd30b8e3f508::function_f994152baff649dc("mq_locate_holdout");
    var_59168c103bd46228 = namespace_e495dd30b8e3f508::function_af18f666095ad854("rl_wave_0");

    if(var_59168c103bd46228) {
      namespace_e495dd30b8e3f508::function_19389ef61ee729d0("rl_wave_0");
    }

    if(isDefined(level.var_7e07a266d5318a7f.var_76336fa201b3661d.hvt)) {
      level.var_7e07a266d5318a7f.var_76336fa201b3661d.hvt.invulnerable = 0;
      level.var_7e07a266d5318a7f.var_76336fa201b3661d.hvt kill();
    }
  }

  level thread namespace_3a4065374e79757b::function_e9fd14ede793ef0d("meadhall_holdout");

  if(namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"mq_locate_blocker")) {
    blocker = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"mq_locate_blocker");
    blocker delete();
  }

  if(isDefined(level.var_8774f821e260ceba)) {
    foreach(var_457abbc0f5d99f6f in level.var_8774f821e260ceba) {
      var_457abbc0f5d99f6f setscriptablepartstate(#"hash_b20e0e05ae485750", #"off");
      var_457abbc0f5d99f6f freescriptable();
    }

    utility::array_delete(level.var_8774f821e260ceba);
  }

  if(skipped || var_e4988207ae5366a6) {
    utility::flag_set("mq_rl_step_03_d");
  }

  if(zm_quest::function_b0a5181ebe7bb905()) {
    level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
  }

  profilestop();
}

function private function_5715145c110ebe04(params) {
  blocker = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"mq_locate_blocker");
  blocker show();
  flags = ["rej_is_busy"];

  if(utility::flag("rr_3_is_busy")) {
    flags[flags.size] = #"hash_69f45a8d347b79b6";
    utility::flag_wait("rr_3_teleport_done");
    var_7a61228ab64a3dfe = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_4860e75af5ae1a25");
    var_7a61228ab64a3dfe notify(#"forced_removal");
  }

  utility::flag_waitopen_all_array(flags);
}

function private function_94f7f341f5a3f1a9(params) {
  level.var_8774f821e260ceba = [];
  var_e015876f55128a7a = utility::getStructArray("mqlo_do_blo", "targetname");

  foreach(blocker in var_e015876f55128a7a) {
    var_457abbc0f5d99f6f = spawnscriptable(%"sat_zm_locust_door_blocker", blocker.origin, blocker.angles);
    var_457abbc0f5d99f6f setscriptablepartstate(#"hash_b20e0e05ae485750", #"on");
    level.var_8774f821e260ceba[level.var_8774f821e260ceba.size] = var_457abbc0f5d99f6f;
  }
}

function private function_91338a819cdb2e5() {
  var_e8b77d1973666ee7 = utility::getStruct("mqlo_hv_sp");
  level thread powerups::powerup_drop("full_ammo", var_e8b77d1973666ee7.origin + (0, 0, 8), 60, undefined, "quest");
  wait 2.5;
  var_8d82cf78be6870d3 = {
    #var_b364a320004f626c: function_7ccd586506b77039(), #var_30085f70fc117162: var_e8b77d1973666ee7, #var_17701b6cda5a0d3a: "zombie_karkinos_hvt"};
  hvt = namespace_e495dd30b8e3f508::function_16c90682b43cace7(var_8d82cf78be6870d3);
  wait 1;
  earthquake(0.65, 1.5, var_e8b77d1973666ee7.origin, 768);
  level.var_7e07a266d5318a7f.var_76336fa201b3661d.hvt = hvt;
  hvt thread function_4a29780498969406();
  hvt thread function_4b83db67fafe47a7();
  var_5cfd36d664316522 = level.players.size == 1 ? getdvarint(@ "hash_3e43fd36ad709baa", 10) : getdvarint(@ "hash_75fb0c828dcb2c41", 15);
  params = {
    #var_201aaa0c57618626: 1, #var_aad97459ddb147b7: var_5cfd36d664316522, #var_98f23c369371e8ec: 1, #var_d346909023f61570: function_c905725a4bb3636(), #var_b364a320004f626c: function_c905725a4bb3636(), #var_91df80e0d510012c: ["zombie_base_luna": "ld_normal", "zombie_base_armored_light": {
      #armored: "ld_normal_armored", #normal: "ld_normal"}, "zombie_base": "ld_normal"], #aitypes: [{
      #type: "zombie_base_luna", #weight: 40
    }, {
      #type: "zombie_base_armored_light", #weight: 30
    }, {
      #type: "zombie_base", #weight: 30
    }], #var_1e899b25f3766233: 1, #var_5b9a86092022ff31: [zone_manager::function_14488b22d0abde53(level.var_7e07a266d5318a7f.var_76336fa201b3661d.zone_name)], #name: "rl_wave_0"};

  if(isDefined(params)) {
    level thread namespace_e495dd30b8e3f508::function_901a247a61053ba6(params);
  }

  level thread namespace_3a4065374e79757b::function_c2dc5fbb02fcae3a("meadhall_holdout", ["zone_downtown_meadhall"], #"hash_bbaf3ba6bcd8337e");
  utility::flag_wait("pause_rl_holdout_loop");
  completed = !isalive(hvt);

  if(completed) {
    if(isDefined(params.name)) {
      level thread namespace_e495dd30b8e3f508::function_19389ef61ee729d0(params.name);
    }
  }

  level thread namespace_3a4065374e79757b::function_e9fd14ede793ef0d("meadhall_holdout");
  utility::flag_clear("pause_rl_holdout_loop");
}

function private function_8fad42fbdec1025f(params) {
  return namespace_e625df044ece0a58::function_c531ee6013cf3d72(params);
}

function private function_4a29780498969406() {
  self waittill(#"death");
  level.var_7e07a266d5318a7f.var_76336fa201b3661d.hvt = undefined;
  utility::flag_set("pause_rl_holdout_loop");
  utility::flag_set("mq_rl_step_03_d");
}

function private function_c905725a4bb3636() {
  if(zm_quest::function_b0a5181ebe7bb905()) {
    round_difficulty = zm_utility::get_round_number();
  } else {
    round_difficulty = zm_utility::get_round_number() + getdvarint(@ "hash_a88a003f32fd2ac", 2);
  }

  return round_difficulty;
}

function private function_7ccd586506b77039() {
  if(zm_quest::function_b0a5181ebe7bb905()) {
    round_difficulty = zm_utility::get_round_number();
  } else {
    round_difficulty = zm_utility::get_round_number() + getdvarint(@ "hash_532fe5610704dc7", 10);
  }

  return round_difficulty;
}

function private function_4b83db67fafe47a7() {
  level endon(#"game_ended");
  level endon(#"zm_game_over");
  self endon(#"death");
  spawn_pos = utility::getStruct("mqlo_hv_sp");

  for(;;) {
    zone = zone_manager::get_current_zone();

    if(zone.zone_name != "zone_downtown_meadhall" && !self.attractor) {
      self.attractor = zombie_attractor_manager::function_7eb1aaa8bc7cc15(spawn_pos, 4);
    } else if(zone.zone_name == "zone_downtown_meadhall" && self.attractor) {
      utility::waittill_notify_or_timeout("damage", randomfloatrange(0.5, 1.5));

      if(zombie_attractor_manager::function_dcfb4c31f1d97cd2(self.attractor)) {
        self.attractor = undefined;
      }

      continue;
    }

    wait 1;
  }
}

function private function_e963d19dc8fea13b(skipped, var_e4988207ae5366a6) {
  hall_fire = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_8d00b8d1f10e5389");
  hall_fire.interact setscriptablepartstate(#"hash_b1bc449d68727094", #"hash_ff53a2fac9d46bc9");
  hall_fire.interact utility::delaycall(0.1, &freescriptable);
  hall_fire utility::delaycall(1, &setscriptablepartstate, #"lit", #"unlit");
  var_cdbf41de8853ec2f = getclosestpointonnavmesh(hall_fire.origin + anglesToForward(hall_fire.interact.angles) * -96);
  params = {
    #spawntype: #"hash_f532e553493a3bff", #toangles: hall_fire.angles, #fromorigin: hall_fire.interact.origin, #toorigin: var_cdbf41de8853ec2f, #asset: % "zmloot_sat_locust_quest_rudyard"};
  Sunstone = namespace_e495dd30b8e3f508::function_ad467a9e3a104c8e(params);
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_576eab2f9ebd38b0", Sunstone);

  if(zm_quest::function_b0a5181ebe7bb905()) {
    Sunstone setscriptablepartstate("objective", "enabled");
  }

  namespace_e495dd30b8e3f508::function_a70056d3a99eace5(#"hash_1ab0feb7cfae1bd0");

  if(skipped || var_e4988207ae5366a6) {
    return;
  }

  level callback::add("quest_item_used", &function_767b8b778812706c);
  utility::flag_wait("mq_rl_step_03_e");
}

function private function_66f8796979309428(skipped, var_e4988207ae5366a6) {
  profilestart();

  if(skipped || var_e4988207ae5366a6) {
    utility::flag_set("mq_rl_step_03_e");

    if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_576eab2f9ebd38b0")) {
      item = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_576eab2f9ebd38b0");
      namespace_e495dd30b8e3f508::function_7bf944a5a2b76f39(#"hash_576eab2f9ebd38b0");
      item freescriptable();
    }

    zm_quest::function_b57dfe9625966b0b(#"hash_9a9f22ecb2a5ad11", 0, #"item_rudyard", 1);
  }

  if(zm_quest::function_b0a5181ebe7bb905()) {
    level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
  }

  profilestop();
}

function private function_767b8b778812706c(params) {
  if(params.bundle.scriptable == % "zmloot_sat_locust_quest_rudyard") {
    utility::flag_set("mq_rl_step_03_e");
    zm_quest::function_b57dfe9625966b0b(#"hash_9a9f22ecb2a5ad11", 0, #"item_rudyard", 1);
    zm_quest::function_55fa563df88a2834(#"hash_9a9f22ecb2a5ad11", #"item_rudyard", 1, params.player);
    namespace_e495dd30b8e3f508::function_63a23256772ea1b9(params.player);
    params.player thread zm_vo::function_8c1a12974bd11f01(#"hash_14c955ad9b250bb6", #"bc_flavor_player_positive");
  }
}

function private function_7d6d643ab952c70a(skipped, var_e4988207ae5366a6) {
  if(skipped || var_e4988207ae5366a6) {
    return;
  }
}

function private function_60062848e78b83d5(skipped, var_e4988207ae5366a6) {
  profilestart();
  utility::flag_set("mq_rl_step_04");

  if(zm_quest::function_b0a5181ebe7bb905()) {
    level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
  }

  profilestop();
}

function private function_31f8869dfe36254a(skipped, var_e4988207ae5366a6) {
  if(skipped || var_e4988207ae5366a6) {
    return;
  }

  PEDESTAL = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_130cb3bad407461d");
  PEDESTAL setusableenabled(1);
  utility::flag_wait("mq_rl_step_04_a");
}

function private function_cc5da069c3749c2d(skipped, var_e4988207ae5366a6) {
  profilestart();

  if(skipped || var_e4988207ae5366a6) {
    PEDESTAL = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_130cb3bad407461d");
    PEDESTAL function_9b528b97fdc6967d();
  }

  if(zm_quest::function_b0a5181ebe7bb905()) {
    level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
  }

  profilestop();
}

function private function_cf8782cbf8347566() {
  var_ff5b1c9ad4bb942d = utility::getStruct("mqlo_pe_lo");

  if(zm_quest::function_b0a5181ebe7bb905()) {
    hint = utility::callsharedfunc(#"hash_7bccf9be907a0c7d", #"hash_74b3d58bf2db2276", #"hash_abf52d69bd7c3f52");
  }

  PEDESTAL = interaction::register_interact(var_ff5b1c9ad4bb942d.origin, var_ff5b1c9ad4bb942d.radius, &function_9b528b97fdc6967d, hint);
  PEDESTAL setusableenabled(0);
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_130cb3bad407461d", PEDESTAL);
}

function private function_9b528b97fdc6967d(player) {
  self setusableenabled(0);
  params = {
    #spawntype: #"hash_b3c6952b16ea6ed9", #spawnangles: self.angles, #spawnorigin: self.origin, #asset: % "zmloot_sat_locust_quest_rudyard"};
  Sunstone = namespace_e495dd30b8e3f508::function_ad467a9e3a104c8e(params);
  Sunstone setscriptablepartstate(Sunstone function_84ad2f70189ee7c3(), #"hash_b4f06daf7fc95b64");

  if(player) {
    namespace_e495dd30b8e3f508::function_63a23256772ea1b9(player);
    player thread zm_vo::function_8c1a12974bd11f01(#"hash_6e9036a5b05a10c2", #"hash_5212ed7ec42f115a");
  }

  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_576eab2f9ebd38b0", Sunstone);
  thread utility::function_439f7faeb95d2028(level.framedurationseconds);
  utility::flag_set("mq_rl_step_04_a");
}

function private function_31f8859dfe362317(skipped, var_e4988207ae5366a6) {
  if(skipped || var_e4988207ae5366a6) {
    return;
  }

  var_3e919c1915edaba3 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_49fe01f298f554e2");
  var_3e919c1915edaba3.health = 100;
  var_3e919c1915edaba3.var_af70f02bb9462edd = 1;
  var_3e919c1915edaba3.var_436fc13baa7377d8 = 1;
  var_3e919c1915edaba3.var_18d4007b123c953a = 0;
  var_3e919c1915edaba3 namespace_d50fa30cd4ed0709::function_616a001ab0405289(&function_c18ff2bfbab202ab);
  var_3e919c1915edaba3 callback::add(#"hash_11e40a4909e138f7", &function_1697971017656eec);
  utility::flag_wait("mq_rl_step_04_b");
}

function private function_cc5d9d69c3749594(skipped, var_e4988207ae5366a6) {
  profilestart();
  var_3e919c1915edaba3 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_49fe01f298f554e2");
  var_3e919c1915edaba3 namespace_d50fa30cd4ed0709::function_c31f9d79d5ceb7ec(&function_c18ff2bfbab202ab);

  if(skipped || var_e4988207ae5366a6) {
    utility::flag_set("mq_rl_step_04_b");
  }

  profilestop();
}

function private function_d25f5b9c820b6358() {
  var_572d728626abe652 = utility::getStruct("mqlo_di_lo");
  payload = function_67b78af3c33ac9a8(2);
  var_3e919c1915edaba3 = spawnscriptable(%"sat_zm_prop_rupert", var_572d728626abe652.origin, var_572d728626abe652.angles, undefined, payload);
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_49fe01f298f554e2", var_3e919c1915edaba3);
}

function private function_c18ff2bfbab202ab(params) {
  if(namespace_e625df044ece0a58::function_c531ee6013cf3d72(params)) {
    return self.health;
  }

  return 0;
}

function private function_1697971017656eec(params) {
  utility::flag_set("mq_rl_step_04_b");
  self setscriptablepartstate(#"fx", #"active");
  level thread battlechatter_mp::trysaylocalsound(params.eattacker, #"hash_5212ed7ec42f115a");
}

function private function_7d6d653ab952c93d(skipped, var_e4988207ae5366a6) {
  if(!namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_e254894438a37f89")) {
    function_39d77a454dfa20b3();
    utility::flag_wait("initial_player_spawned");
  }

  if(skipped || var_e4988207ae5366a6) {
    return;
  }

  compass = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_e254894438a37f89");
  Sunstone = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_576eab2f9ebd38b0");
  beam = function_767584b2d3ddf986(utility::getfx("uther_beam"), compass.origin, vectortoangles(compass.origin - Sunstone.origin), Sunstone.origin);
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_789c304adecfa1dc", beam);
  function_9e35d9e096a75e20();
  utility::flag_wait("mq_rl_step_05");
}

function private function_60062748e78b81a2(skipped, var_e4988207ae5366a6) {
  profilestart();
  function_fc20ef8141f72e45(1);

  if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_fe8af74b7a14db1e")) {
    var_8745eab4352b2f5d = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_fe8af74b7a14db1e");

    foreach(var_f5b16abc1d32185c in var_8745eab4352b2f5d) {
      var_f5b16abc1d32185c setscriptablepartstate(#"body", #"default");
      var_f5b16abc1d32185c.base setscriptablepartstate(#"body", #"default");
    }
  }

  compass = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_e254894438a37f89");
  compass thread function_86677aab8cb180f6(skipped);
  level thread function_c86aa975cc7e4908();

  if(namespace_e495dd30b8e3f508::function_af18f666095ad854("pyre_holdout")) {
    namespace_e495dd30b8e3f508::function_19389ef61ee729d0("pyre_holdout");
  }

  level notify(#"hash_b2e167e73689a02f");

  if(skipped || var_e4988207ae5366a6) {
    utility::flag_set("mq_rl_step_05");
    utility::flag_set("mq_rl_core");
  }

  if(zm_quest::function_b0a5181ebe7bb905()) {
    level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
  }

  profilestop();
}

function private function_d07cf90bfd3dee4() {
  var_8745eab4352b2f5d = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_fe8af74b7a14db1e");
  compass = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_e254894438a37f89");
  var_d8c4e9fd1c11e160 = [];

  foreach(var_f5b16abc1d32185c in var_8745eab4352b2f5d) {
    if(arraycontains(compass.var_fb4d6e54090ed7e9, var_f5b16abc1d32185c.code)) {
      var_d8c4e9fd1c11e160[var_d8c4e9fd1c11e160.size] = var_f5b16abc1d32185c;
    }
  }

  var_8745eab4352b2f5d = arrayremove(var_8745eab4352b2f5d, var_d8c4e9fd1c11e160);
  var_4bcf6e7512fb1423 = utility::array_random_slice(var_8745eab4352b2f5d, 2);
  var_ae385fc2d6a4273f = arraycombine(var_d8c4e9fd1c11e160, var_4bcf6e7512fb1423);
  return var_ae385fc2d6a4273f;
}

function private function_8d0c192eae3e11de() {
  compass = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_e254894438a37f89");

  foreach(var_f5b16abc1d32185c in compass.var_8745eab4352b2f5d) {
    if(var_f5b16abc1d32185c getscriptablepartstate(#"lit") == "lit" || var_f5b16abc1d32185c.code > 8) {
      continue;
    }

    var_f5b16abc1d32185c.health = 100;
    var_f5b16abc1d32185c.var_af70f02bb9462edd = 1;
    var_f5b16abc1d32185c.var_436fc13baa7377d8 = 1;
    var_f5b16abc1d32185c.var_18d4007b123c953a = 0;
    var_f5b16abc1d32185c namespace_d50fa30cd4ed0709::function_616a001ab0405289(&function_849367bc681da858);
    var_f5b16abc1d32185c callback::add(#"hash_11e40a4909e138f7", &function_d057e3bf16069779);
    var_f5b16abc1d32185c utility::function_32b24db3127bff40(#"body", #"visible");
    var_f5b16abc1d32185c.base utility::function_32b24db3127bff40(#"body", #"visible");
    var_f5b16abc1d32185c setscriptablepartstate(#"hash_bfedd21f6f583ddd", "ver_0" + var_f5b16abc1d32185c.code);
  }
}

function private function_849367bc681da858(params) {
  if(namespace_e625df044ece0a58::function_c531ee6013cf3d72(params)) {
    return self.health;
  }

  return 0;
}

function private function_d057e3bf16069779(params) {
  compass = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_e254894438a37f89");

  if(!isDefined(compass.var_561dd49a29e04ae3)) {
    compass.var_561dd49a29e04ae3 = 0;
  }

  if(!isDefined(compass.var_712e47eb7a324e22)) {
    compass.var_712e47eb7a324e22 = 0;
  }

  if(compass.var_fb4d6e54090ed7e9[compass.var_1e77188bbab73740] == self.code) {
    self setscriptablepartstate(#"lit", #"lit");
    compass.var_1e77188bbab73740++;

    if(compass.var_1e77188bbab73740 == 1 && !compass.var_561dd49a29e04ae3) {
      compass.var_561dd49a29e04ae3 = 1;
      level thread battlechatter_mp::trysaylocalsound(params.eattacker, #"bc_flavor_player_positive");
    }

    var_eb2b0603168cc82c = utility::getStruct(self.base.target);
    var_9e09a855ebce97f3 = zone_manager::function_90e5c3e2272b0130(var_eb2b0603168cc82c.origin);

    foreach(zombie in level.var_901a247a61053ba6["pyre_holdout"].var_4c6516944983d5d8) {
      zone = zombie zone_manager::get_current_zone();

      if(zone != var_9e09a855ebce97f3) {
        continue;
      }

      zombie thread namespace_e495dd30b8e3f508::function_ec0ab3aac69f6cd4();
    }

    level.var_901a247a61053ba6["pyre_holdout"].var_de0e7ba14e831fa0 = arrayremove(level.var_901a247a61053ba6["pyre_holdout"].var_de0e7ba14e831fa0, var_9e09a855ebce97f3);

    if(compass.var_1e77188bbab73740 == compass.var_fb4d6e54090ed7e9.size) {
      compass thread function_1293aee8aea10da7(1, params.eattacker);
      return;
    }

    if(zm_quest::function_b0a5181ebe7bb905()) {
      level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
    }

    return;
  }

  compass thread function_147ab48c2accd35b();

  if(!compass.var_712e47eb7a324e22) {
    compass.var_712e47eb7a324e22 = 1;
    level thread battlechatter_mp::trysaylocalsound(params.eattacker, #"bc_flavor_player_negative");
  }
}

function private function_1293aee8aea10da7(set_flag = 1, eattacker) {
  var_156edbbce622cae7 = [];

  foreach(var_f5b16abc1d32185c in self.var_8745eab4352b2f5d) {
    if(var_f5b16abc1d32185c getscriptablepartstate(#"lit") != "lit") {
      continue;
    }

    var_f5b16abc1d32185c namespace_d50fa30cd4ed0709::function_c31f9d79d5ceb7ec(&function_849367bc681da858);
    var_f5b16abc1d32185c callback::remove(#"hash_11e40a4909e138f7", &function_d057e3bf16069779);
    var_156edbbce622cae7[var_156edbbce622cae7.size] = var_f5b16abc1d32185c;
  }

  wait 1;

  foreach(var_f5b16abc1d32185c in var_156edbbce622cae7) {
    var_f5b16abc1d32185c setscriptablepartstate(#"lit", #"hash_6c0cb1fa4dd88418");
  }

  if(set_flag) {
    level thread function_4be35b2d7a221a6(eattacker);
  }

  wait 2;
  namespace_e495dd30b8e3f508::function_19389ef61ee729d0("pyre_holdout");

  if(set_flag) {
    utility::flag_set("mq_rl_step_05");
    utility::flag_set("mq_rl_core");
  }
}

function private function_4be35b2d7a221a6(eattacker) {
  var_65873e981588c2d0 = utility::spawn_tag_origin((2538.96, 11507.2, 2866.12));
  var_65873e981588c2d0 dialogue::say_self("dx_locust_virgil_exert_pain");
  var_65873e981588c2d0 delete();

  if(eattacker && isalive(eattacker) && eattacker zm_vo::function_c8eac744bb525580()) {
    eattacker thread zm_vo::function_8c1a12974bd11f01(#"hash_f296370c3456b4b0");
  }
}

function private function_147ab48c2accd35b() {
  level notify(#"hash_b2e167e73689a02f");

  namespace_e495dd30b8e3f508::function_19389ef61ee729d0("pyre_holdout");

  foreach(var_f5b16abc1d32185c in self.var_8745eab4352b2f5d) {
    var_f5b16abc1d32185c setscriptablepartstate(#"lit", #"hash_3a8333ba611ab365");
  }

  wait 2;
  function_fc20ef8141f72e45(1);
  function_62fd8de46c149c69();
  thread function_629468129e8e515c();
}

function private function_fc20ef8141f72e45(reset = 0) {
  if(!namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_e254894438a37f89")) {
    return;
  }

  compass = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_e254894438a37f89");

  foreach(var_f5b16abc1d32185c in compass.var_8745eab4352b2f5d) {
    var_f5b16abc1d32185c.health = 0;
    var_f5b16abc1d32185c namespace_d50fa30cd4ed0709::function_c31f9d79d5ceb7ec(&function_849367bc681da858);
    var_f5b16abc1d32185c callback::remove(#"hash_11e40a4909e138f7", &function_d057e3bf16069779);

    if(var_f5b16abc1d32185c.blockers) {
      utility::array_delete(var_f5b16abc1d32185c.blockers);
    }

    var_f5b16abc1d32185c utility::function_32b24db3127bff40(#"hash_bfedd21f6f583ddd", #"default");

    if(reset) {
      var_f5b16abc1d32185c setscriptablepartstate(#"body", #"default");
      var_f5b16abc1d32185c setscriptablepartstate(#"lit", #"unlit");
      var_f5b16abc1d32185c.base setscriptablepartstate(#"body", #"default");
    }
  }
}

function private function_989be8e9a1edbdc9(damagedata) {
  if(namespace_e625df044ece0a58::function_c531ee6013cf3d72(damagedata)) {
    return self.health;
  }

  return damagedata.damage;
}

function private function_98b5a7837c13d7c8(damagedata) {
  self.var_f5b16abc1d32185c.blockers = arrayremove(self.var_f5b16abc1d32185c.blockers, self);

  if(self.var_f5b16abc1d32185c.blockers.size == 1) {
    var_8512b583dc5be089 = self.var_f5b16abc1d32185c.blockers[0];
    var_8512b583dc5be089 thread namespace_e495dd30b8e3f508::function_3fa3cd4714495cf7(96, 1.5, var_8512b583dc5be089.var_f5b16abc1d32185c, 1, undefined, 1);
  }

  self setscriptablepartstate(#"effects", #"destroyed");
  utility::function_439f7faeb95d2028(1);
}

function private function_28077e55bc195191(var_8745eab4352b2f5d) {
  var_4fc9b62ba71956f8 = [1, 2, 3, 4, 5, 6, 7, 8];
  var_4fc9b62ba71956f8 = arrayrandomize(var_4fc9b62ba71956f8);
  var_fff0aa6cdfe75f70 = 0;

  for(i = 0; i < var_8745eab4352b2f5d.size; i++) {
    digit = var_4fc9b62ba71956f8[i];
    var_fff0aa6cdfe75f70 = int(var_fff0aa6cdfe75f70 + digit * int(pow(10, i)));
  }

  return var_fff0aa6cdfe75f70;
}

function private function_39d77a454dfa20b3() {
  utility::add_fx("uther_beam", "vfx_sat_levels_zm_locust_rupert_beam");
  var_8745eab4352b2f5d = getentitylessscriptablearray(%"sat_zm_pyre_leonard");

  if(zm_save::function_1dda3554974a999e()) {
    if(!utility::flag("zm_save_level_restore_keys_complete")) {
      return;
    }

    var_fff0aa6cdfe75f70 = zm_quest::function_73720cdf21c3cfd7(#"hash_9a9f22ecb2a5ad11", #"hash_d7ecc671fd731625");
  } else {
    var_fff0aa6cdfe75f70 = function_28077e55bc195191(var_8745eab4352b2f5d);
  }

  zm_quest::function_4eefe6de31f5ddab(#"hash_9a9f22ecb2a5ad11", #"hash_d7ecc671fd731625", var_fff0aa6cdfe75f70);
  var_e1c9c1919deaeecb = [];

  foreach(idx, var_f5b16abc1d32185c in var_8745eab4352b2f5d) {
    var_f5b16abc1d32185c.base = getentitylessscriptablearray(var_f5b16abc1d32185c.target, #targetname)[0];
    assert(isDefined(var_f5b16abc1d32185c.base));
    var_e1c9c1919deaeecb[int(var_f5b16abc1d32185c.base.script_noteworthy)] = var_f5b16abc1d32185c;
  }

  var_d3171d851a1a1977 = "" + var_fff0aa6cdfe75f70;

  foreach(idx, var_f5b16abc1d32185c in var_e1c9c1919deaeecb) {
    digit = int(var_d3171d851a1a1977[idx - 1]);
    var_f5b16abc1d32185c.code = digit;
    assert(var_f5b16abc1d32185c.code > 0);
  }

  level.var_7e07a266d5318a7f.var_76336fa201b3661d.var_fff0aa6cdfe75f70 = var_fff0aa6cdfe75f70;
  level.var_7e07a266d5318a7f.var_76336fa201b3661d.var_156edbbce622cae7 = 0;
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_fe8af74b7a14db1e", var_8745eab4352b2f5d);
  var_fe531c30449a7efb = utility::getStruct("mqlo_co_lo");
  compass = spawnscriptable(%"sat_zm_prop_uther_base", var_fe531c30449a7efb.origin, var_fe531c30449a7efb.angles);
  var_f7979387493b8160 = 22.5;
  var_c4ee686de4669900 = [];

  for(i = 1; i <= 3; i++) {
    switch (i) {
      case 1:
        var_316406344c5bbf4e = 11;
        yaw = var_f7979387493b8160 * 8;
        break;
      case 2:
        var_316406344c5bbf4e = 5;
        yaw = var_f7979387493b8160 * 2;
        break;
      case 3:
        var_316406344c5bbf4e = 1;
        yaw = var_f7979387493b8160 * -2;
        break;
    }

    layer = utility::spawn_model(%"sat_zm_prop_uther_arrow", var_fe531c30449a7efb.origin, var_fe531c30449a7efb.angles + (0, yaw, 0));
    layer forcenetfieldhighlod(1);
    layer.idx = i - 1;
    layer.var_c9f63af5b5fffea4 = layer.angles;
    layer.var_316406344c5bbf4e = var_316406344c5bbf4e;
    layer hide();
    var_c4ee686de4669900[var_c4ee686de4669900.size] = layer;
  }

  compass.var_c4ee686de4669900 = var_c4ee686de4669900;
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_e254894438a37f89", compass);
  compass function_62fd8de46c149c69();
  utility::flag_wait("scriptables_ready");

  foreach(layer in var_c4ee686de4669900) {
    layer setscriptablepartstate(#"sat_zm_prop_uther_arrow", hashcat(#"hash_19c81b7638d27c71", layer.idx + 1));
  }
}

function private function_9e35d9e096a75e20() {
  level endon(#"mq_rl_step_05");
  compass = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_e254894438a37f89");
  compass setscriptablepartstate(#"model", #"visible");
  compass setscriptablepartstate(#"effects", #"active");
  compass function_629468129e8e515c();
}

function private function_4dfcd3afd8facab0() {
  var_6cbf858c1897165d = [1, 2, 3, 4, 5, 6, 7, 8];
  var_7d1512a458722c27 = arraycopy(var_6cbf858c1897165d);
  var_bca04b8a3370c006 = [];

  for(i = 0; i < 3; i++) {
    digit = utility::array_random(var_7d1512a458722c27);
    var_7d1512a458722c27 = arrayremove(var_7d1512a458722c27, digit);
    var_bca04b8a3370c006[var_bca04b8a3370c006.size] = digit;
  }

  return var_bca04b8a3370c006;
}

function private function_62fd8de46c149c69() {
  codes = function_4dfcd3afd8facab0();

  for(i = 0; i < codes.size; i++) {
    self.var_c4ee686de4669900[i].old_pos = self.var_c4ee686de4669900[i].var_3ab88e0dc4b80ece ?? self.var_c4ee686de4669900[i].var_316406344c5bbf4e;
    self.var_c4ee686de4669900[i].var_3ab88e0dc4b80ece = codes[i];
  }

  self.var_fb4d6e54090ed7e9 = codes;
  self.var_1e77188bbab73740 = 0;
  self.var_8745eab4352b2f5d = function_d07cf90bfd3dee4();
}

function private function_629468129e8e515c() {
  foreach(layer in self.var_c4ee686de4669900) {
    layer show();
    layer.var_d423660d79252da3 = undefined;
    layer.var_3ab88e0dc4b80ece = undefined;
  }

  if(utility::ent_flag("rotate_done")) {
    utility::ent_flag_clear("rotate_done");
  } else {
    var_4709b3293e6dd823 = [];
    points = function_5245578b24385b1c(self.origin, 415, 16, 22.5);

    for(i = 0; i < points.size; i++) {
      point = points[i];
      idx = i + 1;

      if(i > 7) {
        idx = i - 7;
      }

      obj = spawnscriptable(%"sat_zm_prop_uther_rune", point, vectortoangles(point - self.origin));
      obj setscriptablepartstate("effects", "rune_0" + idx);
      obj.var_38af0e3c2d900b9e = idx;
      obj.position = i;
      var_4709b3293e6dd823[var_4709b3293e6dd823.size] = obj;
    }

    self.var_4709b3293e6dd823 = var_4709b3293e6dd823;
  }

  self setscriptablepartstate(#"reset", #"hash_d78b0e56f1a63f58");
  self.rotations = 0;
  function_75e5de37169d8001();
  thread function_684aa639bb20060d();

  foreach(idx, layer in self.var_c4ee686de4669900) {
    thread function_83d464d1378a00ea(layer);
    wait randomfloatrange(0.25, 0.75);
  }

  utility::ent_flag_wait("rotate_done");

  foreach(obj in self.var_4709b3293e6dd823) {
    obj setscriptablepartstate("effects", "rune_0" + obj.var_38af0e3c2d900b9e);
  }

  self setscriptablepartstate(#"reset", #"hash_2f3caf0be7408793");
  function_8d0c192eae3e11de();
  level thread function_b6bf15d00dd56a8e();

  if(zm_quest::function_b0a5181ebe7bb905()) {
    level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
  }

  if(self.var_bec5b700010dc803) {
    function_e197959697b3a954();
    function_e36c0cf30254a861();
  }
}

function private function_75e5de37169d8001() {
  var_4709b3293e6dd823 = arrayrandomize(self.var_4709b3293e6dd823);
  var_6abcffdde0903dda = [];
  var_926d27615aa158e8 = [];

  for(i = 0; i < self.var_fb4d6e54090ed7e9.size; i++) {
    code = self.var_fb4d6e54090ed7e9[i];
    assert(isDefined(code));

    foreach(obj in var_4709b3293e6dd823) {
      assert(isDefined(obj.var_38af0e3c2d900b9e));

      if(obj.var_38af0e3c2d900b9e == code) {
        safe = 1;

        foreach(position in var_926d27615aa158e8) {
          if(abs(position - obj.position) == 8) {
            safe = 0;
            break;
          }
        }

        if(safe) {
          self.var_c4ee686de4669900[i].var_3ab88e0dc4b80ece = obj.position;
          self.var_c4ee686de4669900[i].var_d423660d79252da3 = obj.var_38af0e3c2d900b9e;
          var_926d27615aa158e8[var_926d27615aa158e8.size] = obj.position;
          var_6abcffdde0903dda[var_6abcffdde0903dda.size] = obj;
          assert(isDefined(obj.var_38af0e3c2d900b9e));
          assert(isDefined(self.var_c4ee686de4669900[i].var_3ab88e0dc4b80ece));
          assert(isDefined(self.var_c4ee686de4669900[i].var_d423660d79252da3));
          assert(self.var_c4ee686de4669900[i].var_d423660d79252da3 == code);
          break;
        }
      }
    }

    assert(var_926d27615aa158e8.size == i + 1);
    assert(self.var_c4ee686de4669900[i].var_d423660d79252da3 == code);
  }

  if(self.var_bec5b700010dc803) {
    function_b02f11d5e37add33();
  }
}

function private function_684aa639bb20060d(var_e8fb86694955a311 = 0) {
  if(!var_e8fb86694955a311) {
    self endon(#"rotate_done");
  }

  while(true) {
    foreach(obj in self.var_4709b3293e6dd823) {
      i = randomint(8) + 1;
      obj setscriptablepartstate("effects", "rune_0" + i);
    }

    wait 0.2;
  }
}

function private function_83d464d1378a00ea(layer, var_2e4df02eab19fbc6 = 3, var_5a385538a11a3beb = 1, var_e98907cfcf5dc208 = 0.25, var_52111543b7c8ac41 = 0.5) {
  layer notify(#"rotating");
  var_f7979387493b8160 = 360 / self.var_4709b3293e6dd823.size;
  rotate_time = var_5a385538a11a3beb * var_2e4df02eab19fbc6;
  accel_time = var_e98907cfcf5dc208 > 0 ? rotate_time * var_e98907cfcf5dc208 : 0;
  layer rotateYaw(360 * var_2e4df02eab19fbc6, rotate_time, accel_time);
  layer waittill(#"rotatedone");
  var_f78b36ea0945086d = 0;
  current_pos = layer.old_pos;

  for(i = 0; i < self.var_4709b3293e6dd823.size; i++) {
    if(current_pos == layer.var_3ab88e0dc4b80ece) {
      var_f78b36ea0945086d = i;
      break;
    }

    current_pos++;

    if(current_pos == self.var_4709b3293e6dd823.size) {
      current_pos = 0;
    }
  }

  rotate_time = var_5a385538a11a3beb / self.var_4709b3293e6dd823.size * var_f78b36ea0945086d;
  decel_time = var_52111543b7c8ac41 > 0 ? rotate_time * var_52111543b7c8ac41 : 0;

  if(rotate_time > 0) {
    layer rotateYaw(var_f78b36ea0945086d * var_f7979387493b8160, rotate_time, 0, decel_time);
    layer waittill(#"rotatedone");
  }

  self.rotations++;

  if(self.rotations == self.var_c4ee686de4669900.size) {
    utility::ent_flag_set("rotate_done");
  }
}

function private function_b6bf15d00dd56a8e() {
  var_6363020203d4315f = function_d07cf90bfd3dee4();
  var_7ad17415ec48d958 = [];

  foreach(var_f5b16abc1d32185c in var_6363020203d4315f) {
    var_eb2b0603168cc82c = utility::getStruct(var_f5b16abc1d32185c.base.target);
    spawn_zone = zone_manager::function_90e5c3e2272b0130(var_eb2b0603168cc82c.origin);
    var_7ad17415ec48d958[var_7ad17415ec48d958.size] = spawn_zone;
  }

  if(zm_quest::function_b0a5181ebe7bb905()) {
    var_b364a320004f626c = zm_utility::get_round_number();
  } else {
    var_b364a320004f626c = 15;
  }

  params = {
    #var_aad97459ddb147b7: 15, #var_88cfec949544ba31: "sprint", #var_d346909023f61570: var_b364a320004f626c, #var_b364a320004f626c: var_b364a320004f626c, #var_8c952aadf2e827bc: 0, #aitypes: [{
      #type: "zombie_base_luna", #weight: 50
    }, {
      #type: "zombie_base_armored_light", #weight: 20
    }, {
      #type: "zombie_base_armored_heavy", #weight: 30
    }], #var_1e899b25f3766233: 0, #var_5b9a86092022ff31: var_7ad17415ec48d958, #name: "pyre_holdout"};
  level thread namespace_e495dd30b8e3f508::function_901a247a61053ba6(params);
}

function private function_86677aab8cb180f6(skipped = 0) {
  self endon(#"death");

  if(skipped) {
    if(self getscriptablepartstate(#"effects", 0, 1) != #"active") {
      self setscriptablepartstate(#"model", #"visible");
      self setscriptablepartstate(#"effects", #"active");
      var_4709b3293e6dd823 = [];
      points = function_5245578b24385b1c(self.origin, 415, 16, 22.5);

      for(i = 0; i < points.size; i++) {
        point = points[i];
        idx = i + 1;

        if(i > 7) {
          idx = i - 7;
        }

        obj = spawnscriptable(%"sat_zm_prop_uther_rune", point, vectortoangles(point - self.origin));
        obj setscriptablepartstate("effects", "rune_0" + idx);
        obj.var_38af0e3c2d900b9e = idx;
        obj.position = i;
        var_4709b3293e6dd823[var_4709b3293e6dd823.size] = obj;
      }

      self.var_4709b3293e6dd823 = var_4709b3293e6dd823;

      foreach(layer in self.var_c4ee686de4669900) {
        layer show();
        layer setscriptablepartstate(#"sat_zm_prop_uther_arrow", hashcat(#"hash_19c81b7638d27c71", layer.idx + 1));
      }

      self.rotations = 0;
      function_75e5de37169d8001();
      thread function_684aa639bb20060d();

      foreach(idx, layer in self.var_c4ee686de4669900) {
        thread function_83d464d1378a00ea(layer, 1);
        wait randomfloatrange(0.25, 0.75);
      }

      utility::ent_flag_wait("rotate_done");
      utility::ent_flag_clear("rotate_done");
      self.rotations = 0;
    }
  }

  for(i = 0; i < 3; i++) {
    self.var_c4ee686de4669900[i].old_pos = self.var_c4ee686de4669900[i].var_3ab88e0dc4b80ece;
    self.var_c4ee686de4669900[i].var_3ab88e0dc4b80ece = 2;
  }

  thread function_684aa639bb20060d();

  foreach(idx, layer in self.var_c4ee686de4669900) {
    thread function_83d464d1378a00ea(layer, 6);
    wait randomfloatrange(0.25, 0.75);
  }

  utility::ent_flag_wait("rotate_done");
  self setscriptablepartstate(#"reset", #"off");
}

function private function_c86aa975cc7e4908() {
  utility::flag_wait_any("boss_fight_start", "mq_step_02");
  compass = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_e254894438a37f89");
  utility::array_delete(compass.var_c4ee686de4669900);

  foreach(obj in compass.var_4709b3293e6dd823) {
    obj freescriptable();
  }

  compass setscriptablepartstate(#"effects", #"end");
  namespace_e495dd30b8e3f508::function_a70056d3a99eace5(#"hash_789c304adecfa1dc");
  namespace_e495dd30b8e3f508::function_a70056d3a99eace5(#"hash_49fe01f298f554e2");
  namespace_e495dd30b8e3f508::function_a70056d3a99eace5(#"hash_576eab2f9ebd38b0");
  namespace_e495dd30b8e3f508::function_a70056d3a99eace5(#"hash_e254894438a37f89");
}

function private function_5245578b24385b1c(origin, radius, num_points, yaw = 0) {
  points = [];
  var_46f55ab0c22fe66b = 360 / num_points;

  for(i = 0; i < num_points; i++) {
    theta = mod(var_46f55ab0c22fe66b * i + yaw, 360);
    offset = (radius * cos(theta), radius * sin(theta), 0);
    point = origin + offset;
    points[points.size] = point;
  }

  return points;
}

function private debug_init() {
  devgui_init();
}

function private devgui_init() {
  zm_quest::function_bc99f123a684344f(#"hash_9a9f22ecb2a5ad11");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x3a>", "<dev string:x52>", &function_f022c6f67cf1d803);
  zm_quest::function_c1400a2f4670c23f();
  zm_quest::function_1b5b11caffa04d9a(#"hash_9a9f22ecb2a5ad11", #"hash_1a6c2f18426c14d7");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x62>", "<dev string:x75>", &function_2643366036f9bea3);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x8f>", "<dev string:xa3>", &function_fc35c7859fc817a2);
  zm_quest::function_c1400a2f4670c23f();
  zm_quest::function_1b5b11caffa04d9a(#"hash_9a9f22ecb2a5ad11", #"hash_6b5a806498d19632");
  devgui::function_cd4e263c1f3018ae("<dev string:xb8>", "<dev string:xd3>", &function_a79ae89ab3c8383a);
  devgui::function_cd4e263c1f3018ae("<dev string:xed>", "<dev string:x10a>", &function_a79ae89ab3c8383a);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x124>", "<dev string:x132>", &function_fe9e1b166363242);
  devgui::function_cd4e263c1f3018ae("<dev string:x147>", "<dev string:x161>", &function_d7fa9930286358c2);
  devgui::function_cd4e263c1f3018ae("<dev string:x178>", "<dev string:x192>", &function_d7fa9930286358c2);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1a9>", "<dev string:x1bb>", &function_32ec10e9141102c2);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1d5>", "<dev string:x1eb>", &function_f298cc582ee0a30a);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x207>", "<dev string:x211>", &function_1a0107a9a75a33b6);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x22a>", "<dev string:x23c>", &function_6c98b13fcee51ec6);
  zm_quest::function_c1400a2f4670c23f();
}

function private function_f022c6f67cf1d803() {
  zm_utility::open_sesame();
  var_3fb6e6959465a40a = [#"hash_b92f39da6a91c324", #"hash_709d77ab2b2005c5", #"hash_d1612ed5d50da819", #"hash_7b26a8bb39d7312"];

  foreach(quest in var_3fb6e6959465a40a) {
    if(!zm_quest::function_99235977fdf12feb(quest)) {
      zm_quest = zm_quest::get_quest(quest);

      foreach(step in zm_quest.steps) {
        zm_quest::function_e65609834444650c(step);
      }
    }
  }

  utility::flag_wait("<dev string:x25b>");
  waitframe();
  level notify(#"hash_8f18bfbbb60f1164");
}

function private function_2643366036f9bea3() {
  function_6cf778806f9705ad(level.player);
}

function private function_a79ae89ab3c8383a(params) {
  compass = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_e254894438a37f89");

  if(params[0] == "<dev string:x269>") {
    foreach(var_f5b16abc1d32185c in compass.var_8745eab4352b2f5d) {
      if(compass.var_fb4d6e54090ed7e9[compass.var_1e77188bbab73740] == var_f5b16abc1d32185c.code) {
        var_f5b16abc1d32185c setscriptablepartstate(#"lit", #"lit");
        utility::array_delete(var_f5b16abc1d32185c.blockers);
        compass.var_1e77188bbab73740++;

        if(compass.var_1e77188bbab73740 == compass.var_fb4d6e54090ed7e9.size) {
          compass thread function_1293aee8aea10da7();
          return;
        }
      }
    }

    iprintlnbold("<dev string:x26b>");
    return;
  }

  compass thread function_147ab48c2accd35b();
  iprintlnbold("<dev string:x286>");
}

function private function_fe9e1b166363242() {
  level notify(#"hash_b2e167e73689a02f");
  compass = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_e254894438a37f89");
  function_fc20ef8141f72e45(1);
  compass function_62fd8de46c149c69();
  compass thread function_629468129e8e515c();
}

function private function_d7fa9930286358c2(params) {
  compass = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_e254894438a37f89");

  if(params[0] == "<dev string:x269>") {
    compass thread function_1293aee8aea10da7(0);
    return;
  }

  var_156edbbce622cae7 = [];
  var_50ed1b4545a07f7a = [];

  foreach(var_f5b16abc1d32185c in compass.var_8745eab4352b2f5d) {
    if(var_f5b16abc1d32185c getscriptablepartstate(#"lit") == "<dev string:x2a3>") {
      var_156edbbce622cae7[var_156edbbce622cae7.size] = var_f5b16abc1d32185c;
    } else {
      var_50ed1b4545a07f7a[var_50ed1b4545a07f7a.size] = var_f5b16abc1d32185c;
    }

    var_f5b16abc1d32185c setscriptablepartstate(#"lit", #"hash_3a8333ba611ab365");
  }

  level thread function_2cc53994b5ca24c6(var_156edbbce622cae7, var_50ed1b4545a07f7a);
}

function private function_2cc53994b5ca24c6(var_156edbbce622cae7, var_50ed1b4545a07f7a) {
  wait 3;

  foreach(var_f5b16abc1d32185c in var_156edbbce622cae7) {
    var_f5b16abc1d32185c setscriptablepartstate(#"lit", #"lit");
  }

  foreach(var_f5b16abc1d32185c in var_50ed1b4545a07f7a) {
    var_f5b16abc1d32185c setscriptablepartstate(#"lit", #"unlit");
  }
}

function private function_32ec10e9141102c2() {
  compass = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_e254894438a37f89");

  if(compass.var_bec5b700010dc803) {
    compass.var_bec5b700010dc803 = 0;
    level notify(#"hash_b2e167e73689a02f");
    compass notify(#"hash_80dce0bc6d03f434");

    foreach(layer in compass.var_c4ee686de4669900) {
      layer notify(#"hash_80dce0bc6d03f434");
    }

    foreach(obj in compass.var_4709b3293e6dd823) {
      obj notify(#"hash_80dce0bc6d03f434");
    }

    return;
  }

  compass.var_bec5b700010dc803 = 1;
  function_e197959697b3a954();
  function_b02f11d5e37add33();
  function_e36c0cf30254a861();
}

function private function_e197959697b3a954() {
  compass = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_e254894438a37f89");

  foreach(idx, layer in compass.var_c4ee686de4669900) {
    layer notify(#"hash_80dce0bc6d03f434");
    debug::print3d(layer, "<dev string:x2a7>" + idx + 1 + "<dev string:x2ae>" + layer.var_d423660d79252da3, (0, 1, 0), undefined, undefined, "<dev string:x2b8>", undefined, undefined, 10 * idx);
  }

  compass notify(#"hash_80dce0bc6d03f434");
  debug::print3d(compass, "<dev string:x2c3>" + compass.var_fb4d6e54090ed7e9[0] + "<dev string:x2ca>" + compass.var_fb4d6e54090ed7e9[1] + "<dev string:x2ca>" + compass.var_fb4d6e54090ed7e9[2], (1, 1, 0), undefined, undefined, "<dev string:x2b8>", undefined, undefined, 50);
}

function private function_b02f11d5e37add33() {
  compass = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_e254894438a37f89");

  foreach(obj in compass.var_4709b3293e6dd823) {
    obj notify(#"hash_80dce0bc6d03f434");
    debug::print3d(obj, "<dev string:x2cd>" + obj.var_38af0e3c2d900b9e, (0, 1, 0), undefined, undefined, "<dev string:x2b8>", undefined, undefined, 30);
    debug::print3d(obj, "<dev string:x2d9>" + obj.position, (0, 0, 1), undefined, undefined, "<dev string:x2b8>", undefined, undefined, 15);
  }
}

function private function_e36c0cf30254a861() {
  compass = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_e254894438a37f89");

  foreach(layer in compass.var_c4ee686de4669900) {
    end = layer.origin + anglestoleft(layer.angles) * 300;
    debug::line(compass, end, (1, 1, 1), undefined, "<dev string:x2ec>");
    debug::print3d(end, "<dev string:x2fa>" + layer.idx + "<dev string:x2ff>" + layer.var_d423660d79252da3, (1, 1, 0), undefined, "<dev string:x2ec>", undefined, 1, 5, 24);

    foreach(var_f5b16abc1d32185c in compass.var_8745eab4352b2f5d) {
      if(var_f5b16abc1d32185c.code == layer.var_d423660d79252da3) {
        debug::line(end, var_f5b16abc1d32185c.origin, (1, 1, 1), undefined, "<dev string:x2ec>");
        debug::print3d(var_f5b16abc1d32185c.origin, "<dev string:x2fa>" + layer.idx + "<dev string:x2ff>" + layer.var_d423660d79252da3, (1, 1, 0), undefined, "<dev string:x2ec>", undefined, 1, 5);
      }
    }
  }
}

function private function_fc35c7859fc817a2() {
  hall_fire = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_8d00b8d1f10e5389");

  for(;;) {
    player_fwd = anglesToForward(level.player.angles);
    var_91ed3aab298be8cc = vectorNormalize(hall_fire.origin - level.player.origin);
    dot = vectordot(player_fwd, var_91ed3aab298be8cc);
    debug::print3d(hall_fire, abs(dot), (1, 1, 1), level.framedurationseconds);
    debug::print3d(hall_fire, distance2d(level.player.origin, hall_fire.origin), (1, 1, 1), level.framedurationseconds, undefined, undefined, undefined, undefined, 16);
    waitframe();
  }
}

function private function_f298cc582ee0a30a() {
  var_8745eab4352b2f5d = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_fe8af74b7a14db1e");

  if(level.var_7e07a266d5318a7f.var_76336fa201b3661d.var_1c0084bdacbb7281) {
    level.var_7e07a266d5318a7f.var_76336fa201b3661d.var_1c0084bdacbb7281 = 0;
    level notify(#"hash_4566889668a327ca");
    iprintlnbold("<dev string:x302>");

    foreach(var_f5b16abc1d32185c in var_8745eab4352b2f5d) {
      var_f5b16abc1d32185c utility::function_32b24db3127bff40(#"body", #"default");
      var_f5b16abc1d32185c.base utility::function_32b24db3127bff40(#"body", #"default");
      var_f5b16abc1d32185c setscriptablepartstate(#"hash_bfedd21f6f583ddd", "<dev string:x317>");
    }

    return;
  }

  level.var_7e07a266d5318a7f.var_76336fa201b3661d.var_1c0084bdacbb7281 = 1;
  iprintlnbold("<dev string:x31f>");

  foreach(var_f5b16abc1d32185c in var_8745eab4352b2f5d) {
    var_f5b16abc1d32185c utility::function_32b24db3127bff40(#"body", #"visible");
    var_f5b16abc1d32185c.base utility::function_32b24db3127bff40(#"body", #"visible");
    var_f5b16abc1d32185c setscriptablepartstate(#"hash_bfedd21f6f583ddd", "<dev string:x333>" + var_f5b16abc1d32185c.code);
    var_9bcb2b53305c15a3 = var_f5b16abc1d32185c.origin + (0, 0, 260);
    debug::line(var_9bcb2b53305c15a3, var_9bcb2b53305c15a3 + (0, 0, 1000), (0, 1, 0), undefined, "<dev string:x339>");
    debug::print3d(var_f5b16abc1d32185c.origin, "<dev string:x34f>" + var_f5b16abc1d32185c.code, (0, 1, 0), undefined, "<dev string:x339>", undefined, 1, 2, 240);
  }
}

function private function_1a0107a9a75a33b6() {
  var_8745eab4352b2f5d = getentitylessscriptablearray(%"sat_zm_pyre_leonard");

  for(i = 0; i < 50; i++) {
    var_fff0aa6cdfe75f70 = function_28077e55bc195191(var_8745eab4352b2f5d);
    var_4fc9b62ba71956f8 = [];
    var_d3171d851a1a1977 = "<dev string:x355>" + var_fff0aa6cdfe75f70;

    foreach(idx, var_f5b16abc1d32185c in var_8745eab4352b2f5d) {
      digit = int(var_d3171d851a1a1977[idx]);
      var_f5b16abc1d32185c.code = digit;
      assert(!arraycontains(var_4fc9b62ba71956f8, digit));
      var_4fc9b62ba71956f8[var_4fc9b62ba71956f8.size] = digit;
    }
  }
}

function private function_6c98b13fcee51ec6() {
  compass = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_e254894438a37f89");

  for(i = 0; i < 200; i++) {
    level notify(#"hash_b2e167e73689a02f");

    if(namespace_e495dd30b8e3f508::function_af18f666095ad854("<dev string:x356>")) {
      namespace_e495dd30b8e3f508::function_19389ef61ee729d0("<dev string:x356>");
    }

    function_fc20ef8141f72e45(1);
    compass function_62fd8de46c149c69();
    compass function_629468129e8e515c();

    foreach(code in compass.var_fb4d6e54090ed7e9) {
      valid = 0;

      foreach(var_f5b16abc1d32185c in compass.var_8745eab4352b2f5d) {
        if(var_f5b16abc1d32185c.code == code) {
          valid = 1;
          break;
        }
      }

      assert(valid);
    }
  }
}

# /