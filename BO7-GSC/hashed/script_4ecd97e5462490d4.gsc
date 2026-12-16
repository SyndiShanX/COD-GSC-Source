/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4ecd97e5462490d4.gsc
**********************************************/

#using scripts\mp\zm\systems\zm_save.gsc;
#using scripts\mp\interaction.gsc;
#using scripts\mp\zm\zm_player.gsc;
#using scripts\mp\zm\maps\zm_sat_locust\zm_sat_locust_util.gsc;
#using scripts\mp\zm\systems\zm_vo.gsc;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\battlechatter_mp;
#using scripts\mp\loot\common_item;

#namespace namespace_51b8e453cf2aaa68;

function private autoexec __init__system__() {
  system::register(#"hash_eb1a9e1e9b73ed64", [#"zm_quest", #"hash_709d77ab2b2005c5"], &pre_main, &post_main);
}

function private pre_main() {
  if(!getdvarint(@ "hash_42cdb7fc777fae63", 0)) {
    return;
  }

  level.var_7da7a066d4c8cd9f.var_66db3d63c621912e = spawnStruct();
  level.var_7da7a066d4c8cd9f.var_66db3d63c621912e.var_f0637eeb5ce80694 = 0;
  zm_quest::register_quest_step(#"hash_eb1a9e1e9b73ed64", #"hash_aa48d5bef44324c6", &function_7d6d613ab952c071, &function_60062348e78b78d6);
  zm_quest::register_quest_step(#"hash_eb1a9e1e9b73ed64", #"collect_chain", &function_7d6d5e3ab952b9d8, &function_60062248e78b76a3);
}

function private post_main() {
  if(!getdvarint(@ "hash_42cdb7fc777fae63", 0)) {
    return;
  }

  if(isofflinetoolrun(31)) {
    return;
  }

  function_6f2a8af7d7ad800e();
  level thread function_4ddd6ec9f3d641a3();
  level thread function_b7e2cbe93c2ab2bb();
  zm_save::function_1f44a48caae2acbf();
  level thread zm_quest::start_quest(#"hash_eb1a9e1e9b73ed64");
}

function private function_6f2a8af7d7ad800e() {
  walljump = getEnt("wwq_wall_jump_raised_pos", #targetname);
  walljump.clip = getEnt(walljump.target, #targetname);
  walljump.life_brush = getnoentvolumearray("wall_jump_life", #targetname)[0];
  walljump.clip linkTo(walljump, "j_cargo");
  namespace_af5a2e4a7277c1d::function_ff714b8751ab0002(walljump.life_brush);
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_e1836faad65717bc", walljump);
}

function private function_7d6d613ab952c071(skipped, var_e4988207ae5366a6) {
  if(skipped || var_e4988207ae5366a6) {
    return;
  }

  utility::flag_wait("pap_step_04");
}

function private function_60062348e78b78d6(skipped, var_e4988207ae5366a6) {
  profilestart();

  if(zm_quest::function_b0a5181ebe7bb905()) {
    level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
  }

  profilestop();
}

function private function_7d6d5e3ab952b9d8(skipped, var_e4988207ae5366a6) {
  var_7a469f83c9b997a7 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_1cb916ba3ee31df5");
  var_7a469f83c9b997a7 setscriptablepartstate(#"usable", #"enabled");

  if(skipped || var_e4988207ae5366a6) {
    return;
  }

  level callback::add("quest_item_used", &function_b737e1af0d05ce6d);
  utility::flag_wait("ww_billiam_step_02");
}

function private function_60062248e78b76a3(skipped, var_e4988207ae5366a6) {
  profilestart();

  if(skipped || var_e4988207ae5366a6) {
    utility::flag_set("ww_billiam_step_02");
    var_4f6c89bfdeb1905f = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_4e09c158ba9f0b1");
    var_4f6c89bfdeb1905f freescriptable();
    zm_quest::function_b57dfe9625966b0b(#"hash_709d77ab2b2005c5", 0, #"chainlink", 1);
  }

  level callback::remove("quest_item_used", &function_b737e1af0d05ce6d);
  level callback::remove(#"wall_jump_begin", &function_62f9ff1b9efee96);
  level callback::remove(#"wall_jump_end", &function_7716a179be465393);
  utility::flag_set("ww_billiam_core");

  if(zm_quest::function_b0a5181ebe7bb905()) {
    level thread zm_quest::function_ad7936cf139a7fd7(7, 1, 0);
    level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
  }

  profilestop();
}

function private function_4ddd6ec9f3d641a3() {
  utility::flag_wait("scriptables_ready");
  var_1408c9844ed8e52e = utility::getStruct("ww_cr_us");
  var_7a469f83c9b997a7 = spawnscriptable(%"sat_zm_prop_earnest", var_1408c9844ed8e52e.origin, var_1408c9844ed8e52e.angles);
  var_7a469f83c9b997a7.wall = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_e1836faad65717bc");
  var_7a469f83c9b997a7.var_84f91a64f19fcd70 = spawnscriptable("sat_zm_locust_crane_engine_sfx", (211, 3807, 397));

  if(zm_quest::function_b0a5181ebe7bb905()) {
    hint = utility::callsharedfunc(#"hash_7bccf9be907a0c7d", #"hash_705192ed21807ad9", %"sat_zm_prop_earnest");
  }

  interaction::function_2558ae94964fd952(var_7a469f83c9b997a7, &function_a5734add44b12100, undefined, undefined, hint);
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_1cb916ba3ee31df5", var_7a469f83c9b997a7);
}

function private function_a5734add44b12100(player) {
  self setscriptablepartstate(#"usable", #"disabled");
  function_aab5147b2d35d9ee(0);
  namespace_e495dd30b8e3f508::function_63a23256772ea1b9(player);

  if(player && !level.var_7da7a066d4c8cd9f.var_66db3d63c621912e.var_f0637eeb5ce80694) {
    level.var_7da7a066d4c8cd9f.var_66db3d63c621912e.var_f0637eeb5ce80694 = 1;
    level thread battlechatter_mp::trysaylocalsound(player, #"bc_flavor_player_positive");
  }
}

function private function_aab5147b2d35d9ee(reverse = 0, skipped = 0, completed = 0) {
  if(!skipped) {
    if(reverse) {
      var_a793146e0562ccca = "sat_zm_machinery_crane_cargo_raise_anim";

      if(!completed) {
        utility::flag_clear("activate_crane");
      }
    } else {
      var_a793146e0562ccca = "sat_zm_machinery_crane_cargo_anim";
      utility::flag_set("activate_crane");
    }

    self.wall scriptmodelplayanim(var_a793146e0562ccca, "movedone");
    self.var_84f91a64f19fcd70 setscriptablepartstate("engine", "moving");
    thread function_e366d9812795da64(reverse, completed);
  }

  if(zm_quest::function_b0a5181ebe7bb905()) {
    level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
  }
}

function private function_e366d9812795da64(reverse = 0, completed) {
  level endon(#"game_ended");
  var_a17f05814ce73cfb = reverse ? self.wall.origin : self.wall.origin - (0, 0, 1200);
  var_8b3c8112863fc937 = reverse ? 2048 : 1024;
  self.wall setscriptablepartstate(#"event", reverse ? #"moving_up" : #"moving_down");
  earthquake(0.3, 0.5, var_a17f05814ce73cfb, var_8b3c8112863fc937);
  playrumbleonposition("grenade_rumble", var_a17f05814ce73cfb);
  self.wall waittill(#"movedone");
  self.wall stopanimScripted();
  self.var_84f91a64f19fcd70 setscriptablepartstate("engine", "stop");
  earthquake(0.3, 0.5, var_a17f05814ce73cfb, var_8b3c8112863fc937);
  playrumbleonposition("grenade_rumble", var_a17f05814ce73cfb);

  if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_4e09c158ba9f0b1")) {
    var_4f6c89bfdeb1905f = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_4e09c158ba9f0b1");
  }

  if(reverse) {
    if(var_4f6c89bfdeb1905f) {
      var_4f6c89bfdeb1905f setscriptablepartstate(var_4f6c89bfdeb1905f function_84ad2f70189ee7c3(), #"hash_b4f06daf7fc95b64");
    }

    self setscriptablepartstate(#"usable", #"enabled");
    return;
  }

  if(var_4f6c89bfdeb1905f) {
    var_4f6c89bfdeb1905f setscriptablepartstate(var_4f6c89bfdeb1905f function_84ad2f70189ee7c3(), #"visible");
  }

  if(!utility::flag("ww_billiam_step_02")) {
    level callback::add(#"wall_jump_begin", &function_62f9ff1b9efee96);
    level callback::add(#"wall_jump_end", &function_7716a179be465393);
  }

  wait 20;
  level callback::remove(#"wall_jump_begin", &function_62f9ff1b9efee96);
  level callback::remove(#"wall_jump_end", &function_7716a179be465393);
  function_aab5147b2d35d9ee(1, 0);
}

function private function_b7e2cbe93c2ab2bb() {
  utility::flag_wait("scriptables_ready");
  var_897cfba1e566d876 = utility::getStruct("ww_ch_li");
  asset = namespace_e495dd30b8e3f508::function_cfc5f86962c886fd(%"zmloot_sat_locust_quest_billiam");
  params = {
    #spawntype: #"hash_b3c6952b16ea6ed9", #spawnangles: var_897cfba1e566d876.angles, #spawnorigin: var_897cfba1e566d876.origin, #asset: asset
  };
  var_4f6c89bfdeb1905f = namespace_e495dd30b8e3f508::function_ad467a9e3a104c8e(params);
  var_4f6c89bfdeb1905f setscriptablepartstate(var_4f6c89bfdeb1905f function_84ad2f70189ee7c3(), #"hash_b4f06daf7fc95b64");
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_4e09c158ba9f0b1", var_4f6c89bfdeb1905f);
}

function private function_b737e1af0d05ce6d(params) {
  switch (params.bundle.scriptable) {
    case % "zmloot_sat_locust_quest_billiam_guided":
    case % "zmloot_sat_locust_quest_billiam":
      utility::flag_set("ww_billiam_step_02");
      zm_quest::function_b57dfe9625966b0b(#"hash_709d77ab2b2005c5", 0, #"chainlink", 1);
      zm_quest::function_55fa563df88a2834(#"hash_709d77ab2b2005c5", #"chainlink", 1, params.player);
      params.player thread zm_vo::function_8c1a12974bd11f01(#"hash_47780eeb333cd030", #"bc_flavor_player_positive");
      namespace_e495dd30b8e3f508::function_63a23256772ea1b9(params.player);
      break;
  }
}

function private function_62f9ff1b9efee96(params) {
  walljump = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_e1836faad65717bc");
  brush = walljump.life_brush;

  if(self istouching(brush)) {
    thread function_e25d95cccc056c32(brush);
  }
}

function private function_7716a179be465393(params) {
  if(self.var_776a8b109744b202.var_e59e24fbb46d7d5e) {
    self notify(#"hash_9767a80b957b26fd");
    self.var_776a8b109744b202.var_e59e24fbb46d7d5e = 0;
  }
}

function private function_e25d95cccc056c32(brush) {
  self notify(#"hash_521c01c84d055862");
  self endon(#"hash_521c01c84d055862");
  level endon(#"game_ended");
  level endon(#"ww_billiam_step_02");
  self endon(#"death_or_disconnect");
  self endon(#"last_stand_enter");
  self endon(#"hash_9767a80b957b26fd");

  if(!isDefined(self.var_776a8b109744b202)) {
    self.var_776a8b109744b202 = {
      #var_4b20842f31683799: 0, #var_2e232aa87d84b943: 0, #var_e59e24fbb46d7d5e: 0
    };
  }

  self.var_776a8b109744b202.var_e59e24fbb46d7d5e = 1;
  self.var_776a8b109744b202.var_2e232aa87d84b943++;

  if(zm_quest::function_b0a5181ebe7bb905()) {
    var_a932ebcd2eba05a0 = 2;
  } else {
    var_a932ebcd2eba05a0 = 10;
  }

  if(!namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_4e09c158ba9f0b1")) {
    return;
  }

  var_4f6c89bfdeb1905f = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_4e09c158ba9f0b1");
  min_dist = squared(110);
  end_time = gettime() + int(2000);

  while(gettime() <= end_time) {
    if(!isDefined(var_4f6c89bfdeb1905f)) {
      return;
    }

    if(distancesquared(var_4f6c89bfdeb1905f.origin, self.origin) <= min_dist) {
      self.var_776a8b109744b202.var_4b20842f31683799++;

      if(self.var_776a8b109744b202.var_4b20842f31683799 == var_a932ebcd2eba05a0 || self useButtonPressed()) {
        part = var_4f6c89bfdeb1905f function_84ad2f70189ee7c3();
        state = var_4f6c89bfdeb1905f getscriptablepartstate(part);
        level thread common_item::function_22b9c8f7c5be4264(var_4f6c89bfdeb1905f, part, state, self, 0);
        level callback::remove(#"wall_jump_begin", &function_62f9ff1b9efee96);
        level callback::remove(#"wall_jump_end", &function_7716a179be465393);
      }

      return;
    }

    waitframe();
  }
}