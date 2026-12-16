/********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_f98fbfa0e7dab5.gsc
********************************************/

#using scripts\mp\zm\systems\zm_save.gsc;
#using scripts\mp\zm\maps\zm_sat_locust\zm_sat_locust_util.gsc;
#using scripts\mp\zm\maps\zm_sat_locust\zm_sat_locust_fergus.gsc;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_6f70b84a0b489887;

function private autoexec __init__system__() {
  system::register(#"hash_ee6c8b2aae13c83", #"zm_quest", &pre_main, &post_main);
}

function private pre_main() {
  zm_quest::register_quest_step(#"hash_ee6c8b2aae13c83", #"collect_pole", &function_7d6d613ab952c071, &function_60062348e78b78d6);
}

function private post_main() {
  zm_save::function_1f44a48caae2acbf();
  utility::flag_wait("onStartGameTypeFinished");
  level thread zm_quest::start_quest(#"hash_ee6c8b2aae13c83");
}

function private function_7d6d613ab952c071(skipped, var_e4988207ae5366a6) {
  if(skipped || var_e4988207ae5366a6) {
    return;
  }

  level callback::add("quest_item_used", &function_61cc5423beb9936e);
  level callback::add("fishing_barrel_used", &function_64de174215b37e3f);
  utility::flag_wait(#"hash_2e5c1831365c139b");
  level callback::remove("quest_item_used", &function_61cc5423beb9936e);
  level callback::remove("fishing_barrel_used", &function_64de174215b37e3f);
}

function private function_60062348e78b78d6(skipped, var_e4988207ae5366a6) {
  profilestart();

  if(skipped || var_e4988207ae5366a6) {
    utility::flag_set(#"hash_2e5c1831365c139b");

    if(zm_save::function_1dda3554974a999e()) {
      level thread function_b3be3f673f14b77a();
    }
  }

  if(zm_quest::function_b0a5181ebe7bb905()) {
    utility::flag_set(#"hash_fdfdc31dcb64df13");
    level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
  }

  profilestop();
}

function private function_61cc5423beb9936e(params) {
  if(params.bundle.scriptable == % "zmloot_sat_locust_quest_fergus" || params.bundle.scriptable == % "hash_2748f9c3ea15c1e8") {
    utility::flag_set(#"hash_2e5c1831365c139b");
  }
}

function private function_64de174215b37e3f(params) {
  utility::flag_set(#"hash_2e5c1831365c139b");
}

function function_b3be3f673f14b77a() {
  level endon(#"game_ended", #"zm_game_over");
  utility::flag_wait("poles_initalized");
  player = level.players[0];

  if(player) {
    player namespace_e80b62c27f88cd32::function_c58d10b4f34e8525(1);
  }

  if(level.var_6eb19557a84e3314.rod_barrel.var_5dbe424e52272333 < 4) {
    level.var_6eb19557a84e3314.rod_barrel.var_5dbe424e52272333++;
  }

  var_da97fa56b19bde65 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_cfb312ccb01e6431");

  sphere(var_da97fa56b19bde65[0].origin, 10, (0.5, 0, 1), 0, 600);

  var_da97fa56b19bde65[0] freescriptable();
  namespace_e80b62c27f88cd32::function_49218c16f4815e4();
}