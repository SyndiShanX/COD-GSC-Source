/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5cdd368b8be4e967.gsc
**********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_attractor_manager.gsc;
#using scripts\mp\zm\systems\zm_save.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_knockdown.gsc;
#using scripts\mp\interaction.gsc;
#using scripts\mp\currency.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using scripts\mp\common\equipment\shock_stick.gsc;
#using scripts\mp\zm\maps\zm_sat_locust\zm_sat_locust_util.gsc;
#using scripts\mp\zm\systems\zm_vo.gsc;
#using scripts\mp\ammomods\brainrot.gsc;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\anim\dialogue;
#using scripts\common\callbacks;
#using scripts\common\status_effects\effect_charm;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\damage;

#namespace namespace_f6b8a7dc0f268b73;

function private autoexec __init__system__() {
  system::register(#"hash_c40e2c20cc576be7", #"zm_quest", &pre_main, &post_main);
}

function private pre_main() {
  if(!getdvarint(@ "hash_427ebffc772911dd", 0) || isusingmatchrulesdata() && !getmatchrulesdata("zmData", "sideContentEnabled") || !getdvarint(@ "hash_a20adc2fd994aec6", 1)) {
    return;
  }

  level.var_9abc5fb8afa90ed5 = {
    #var_11c47092d96cb852: getdvarint(@ "hash_e8ca6ed336efd021", 2), #var_a4bb83afa8dfb214: getdvarint(@ "hash_e90f9f50947d5cc7", 10), #var_c02cbcc6197d870c: getdvarint(@ "hash_4f5d2271f653bea6", 2000), #var_807f489b11082320: getdvarfloat(@ "hash_d1abda8f5ac084a", 60), #var_c8e5532b0e4f89ae: getdvarint(@ "hash_ad9ce3ae3068e663", 300), #var_4a05f5feb3565b90: getdvarfloat(@ "hash_8147c1505005e9bf", 15), #var_c81a917552049716: getdvarint(@ "hash_76e3cdabe2194319", 1000)
  };
  utility::registersharedfunc(#"hash_86f4e49ae129fde9", #"hash_7467f5003c091d84", &function_7907bfc8f77a06ca);
  zm_quest::register_quest_step(#"hash_c40e2c20cc576be7", #"pick_up_bass", &function_7d6d613ab952c071, &function_60062348e78b78d6);
  zm_quest::register_quest_step(#"hash_c40e2c20cc576be7", #"hash_3e98ccb8501c25c9", &function_7d6d5e3ab952b9d8, &function_60062248e78b76a3);
  zm_quest::register_quest_step(#"hash_c40e2c20cc576be7", #"mount_bass", &function_7d6d5f3ab952bc0b, &function_60062148e78b7470);
}

function private post_main() {
  if(!getdvarint(@ "hash_427ebffc772911dd", 0) || isusingmatchrulesdata() && !getmatchrulesdata("zmData", "sideContentEnabled") || !getdvarint(@ "hash_a20adc2fd994aec6", 1)) {
    return;
  }

  if(isofflinetoolrun(31)) {
    return;
  }

  level thread function_751860b2594aec78();
  level thread function_3476a0d48bdb2b52();
  level thread function_57eb79c94880c514();
  zm_save::function_1f44a48caae2acbf();
  level thread zm_quest::start_quest(#"hash_c40e2c20cc576be7");
}

function private function_7d6d613ab952c071(skipped, var_e4988207ae5366a6) {
  if(skipped || var_e4988207ae5366a6) {
    return;
  }

  utility::flag_wait(#"hash_9527c2e2202590a1");
}

function private function_60062348e78b78d6(skipped, var_e4988207ae5366a6) {
  profilestart();

  if(skipped || var_e4988207ae5366a6) {
    utility::flag_set(#"hash_9527c2e2202590a1");
    namespace_e495dd30b8e3f508::function_a70056d3a99eace5(#"hash_d53895475b20b9ad");
  }

  profilestop();
}

function private function_751860b2594aec78() {
  utility::flag_wait_all("scriptables_ready");
  loc = utility::getStruct("william_loc");
  params = {
    #spawntype: #"hash_b3c6952b16ea6ed9", #spawnangles: loc.angles, #spawnorigin: loc.origin, #asset: "zmloot_sat_locust_quest_william"};
  item = namespace_e495dd30b8e3f508::function_ad467a9e3a104c8e(params);
  level callback::add("quest_item_used", &function_c4ba2bc0a7b024bd);
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_d53895475b20b9ad", item);
}

function private function_c4ba2bc0a7b024bd(params) {
  if(params.bundle.scriptable != % "zmloot_sat_locust_quest_william") {
    return;
  }

  namespace_e495dd30b8e3f508::function_63a23256772ea1b9(params.player);
  params.player function_13915f3e921f0f49();
  utility::flag_set(#"hash_9527c2e2202590a1");
  level callback::remove("quest_item_used", &function_c4ba2bc0a7b024bd);
}

function private function_13915f3e921f0f49() {
  wait 2;
  thread zm_vo::function_8c1a12974bd11f01(#"hash_886461537bf2ee65", #"bc_flavor_player_positive");
}

function private function_7d6d5e3ab952b9d8(skipped, var_e4988207ae5366a6) {
  if(skipped || var_e4988207ae5366a6) {
    return;
  }

  utility::flag_wait(#"hash_9527bfe220258b88");
}

function private function_60062248e78b76a3(skipped, var_e4988207ae5366a6) {
  profilestart();

  if(skipped || var_e4988207ae5366a6) {
    utility::flag_set(#"hash_9527bfe220258b88");
    utility::flag_set("picked_up_william_from_tedd_task");
  }

  namespace_e495dd30b8e3f508::function_a70056d3a99eace5(#"hash_6ee534811166ea48");
  profilestop();
}

function private function_3476a0d48bdb2b52() {
  level callback::add("teddtask_begin", &function_d9381e6572bc2ff7);
}

function private function_d9381e6572bc2ff7(params) {
  if(!utility::flag(#"hash_9527c2e2202590a1")) {
    return;
  }

  model = params.var_8ffe4f7f50130b8e.var_8fe329a6d815cd29;
  var_25e5121dcacdffa4 = model.origin + anglestoleft(model.angles) * 10 + anglestoup(model.angles) * 25 + anglesToForward(model.angles) * -5;
  var_82fb01db4c58032 = model.angles - (0, 0, 90);
  model.var_5a8b43a64d31e522 = spawnscriptable("sat_zm_prop_william", var_25e5121dcacdffa4, var_82fb01db4c58032);
  model.var_5a8b43a64d31e522 setscriptablepartstate("usable", "enabled");
  interaction::function_2558ae94964fd952(model.var_5a8b43a64d31e522, &function_a628e5cbd023bc55, undefined, undefined, &function_5b47658b70bff0c9);
  model.var_5a8b43a64d31e522.parent = model;
  model.var_5a8b43a64d31e522 thread function_da62f3590161c382();
}

function private function_da62f3590161c382() {
  level endon(#"game_ended");
  level waittill(#"task_ended");
  self freescriptable();
}

function private function_a628e5cbd023bc55(player) {
  if(!utility::flag_exist("picked_up_william_from_tedd_task")) {
    utility::flag_set("picked_up_william_from_tedd_task");
  }

  if(!utility::flag("picked_up_william_from_tedd_task")) {
    return;
  }

  self setscriptablepartstate("sat_zm_prop_william", "enabled");
  self setscriptablepartstate("usable", "disabled");
  self setscriptablepartstate("fx", "placed");
  namespace_e495dd30b8e3f508::function_63a23256772ea1b9(player);
  self.parent setCanDamage(1);
  self.parent.health = 9999;
  self.parent thread damage::monitordamage(self.parent.health, "hitequip", undefined, &function_33e6e3fa0bcae99c, 0, undefined, undefined, 0);
  utility::flag_clear("picked_up_william_from_tedd_task");
  level callback::add("tedd_task_end", &function_1c99984e29709cb2);
}

function private function_5b47658b70bff0c9(interact, player) {
  return {
    #string: &"", #type: "HINT_NOICON"};
}

function private function_33e6e3fa0bcae99c(params) {
  if(!isDefined(self.var_5a8b43a64d31e522) || self.var_5a8b43a64d31e522 getscriptablepartstate("sat_zm_prop_william") != "enabled") {
    return false;
  }

  if(params.meansofdeath == "MOD_IMPACT" && issubstr(params.inflictor.equipmentref, "shockstick") && !namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_6ee534811166ea48")) {
    thread function_a288f7c1c047c905(params);
  }

  return false;
}

function private function_a288f7c1c047c905(params) {
  self setCanDamage(0);
  params.inflictor utility::delaycall(level.framedurationseconds, &setscriptablepartstate, #"electric", #"active", 0);
  params.inflictor utility::delaycall(level.framedurationseconds, &setscriptablepartstate, #"detonate", #"detonate", 0);
  params.inflictor thread shock_stick::function_1d426c8b1b9484bb();
  self setscriptablepartstate("big_mouth_ee_shocked", "on");
  self.var_a45d1adcc1c8a708 = 1;
}

function private function_1c99984e29709cb2(params) {
  if(!isDefined(level.var_a3eb428773fa9129) || !isDefined(level.var_a3eb428773fa9129.origin) || !isDefined(level.var_a3eb428773fa9129.angles)) {
    return;
  }

  spawn_origin = level.var_a3eb428773fa9129.origin + anglestoup(level.var_a3eb428773fa9129.angles) * 40;
  spawn_angles = level.var_a3eb428773fa9129.angles;
  right_offset = anglestoright(level.var_a3eb428773fa9129.angles);
  end_origin = level.var_a3eb428773fa9129.origin + anglesToForward(level.var_a3eb428773fa9129.angles) * 60;
  var_a45d1adcc1c8a708 = level.var_a3eb428773fa9129.var_8fe329a6d815cd29.var_a45d1adcc1c8a708;
  level.var_a3eb428773fa9129.var_8fe329a6d815cd29 setscriptablepartstate("big_mouth_ee_shocked", "off");
  wait 4;
  var_16fef05b030f508c = {
    #spawntype: #"hash_f532e553493a3bff", #toangles: spawn_angles, #fromorigin: spawn_origin, #toorigin: end_origin + right_offset * 10, #asset: % "zmloot_sat_locust_quest_william"};
  item = namespace_e495dd30b8e3f508::function_ad467a9e3a104c8e(var_16fef05b030f508c);
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_3e378b4045058047", item);
  level callback::add("quest_item_used", &function_d5fe7ad50b88b140);

  if(params.mastery_achieved && var_a45d1adcc1c8a708) {
    var_16fef05b030f508c = {
      #spawntype: #"hash_f532e553493a3bff", #toangles: spawn_angles, #fromorigin: spawn_origin, #toorigin: end_origin - right_offset * 10, #asset: % "zmloot_sat_locust_quest_thurgood"};
    item = namespace_e495dd30b8e3f508::function_ad467a9e3a104c8e(var_16fef05b030f508c);
    namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_6ee534811166ea48", item);
    level callback::add("quest_item_used", &function_90a910c6715e7c77);
    level callback::remove("teddtask_begin", &function_d9381e6572bc2ff7);
  }

  level callback::remove("tedd_task_end", &function_1c99984e29709cb2);
}

function private function_d5fe7ad50b88b140(params) {
  if(params.bundle.scriptable != % "zmloot_sat_locust_quest_william") {
    return;
  }

  namespace_e495dd30b8e3f508::function_63a23256772ea1b9(params.player);
  utility::flag_set("picked_up_william_from_tedd_task");
  level callback::remove("quest_item_used", &function_d5fe7ad50b88b140);
}

function private function_90a910c6715e7c77(params) {
  if(params.bundle.scriptable != % "zmloot_sat_locust_quest_thurgood") {
    return;
  }

  namespace_e495dd30b8e3f508::function_63a23256772ea1b9(params.player);
  utility::flag_set(#"hash_9527bfe220258b88");
  params.player thread function_8bad22ab3d4de6ff();
  level callback::remove("quest_item_used", &function_90a910c6715e7c77);
}

function private function_8bad22ab3d4de6ff() {
  wait 1;
  thread zm_vo::function_8c1a12974bd11f01(#"hash_528567a14ffd5cc6", #"bc_flavor_player_positive");
}

function private function_7d6d5f3ab952bc0b(skipped, var_e4988207ae5366a6) {
  if(skipped || var_e4988207ae5366a6) {
    return;
  }

  trap = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_8acd2d75861c4172");
  trap setscriptablepartstate(#"usable", #"enabled");
  utility::flag_wait(#"hash_9527c0e220258d3b");
}

function private function_60062148e78b7470(skipped, var_e4988207ae5366a6) {
  profilestart();
  trap = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_8acd2d75861c4172");

  if(skipped || var_e4988207ae5366a6) {
    utility::flag_set(#"hash_9527c0e220258d3b");
    trap setscriptablepartstate(#"sat_zm_prop_william_trap", #"enabled");
    trap setscriptablepartstate(#"usable", #"enabled");
    trap setscriptablepartstate(#"ping", #"enabled");
    trap.var_65873e981588c2d0 thread function_c711c89c6fc28018();
  }

  trap interaction::function_9dc19595e406d839(&function_91a2a6c709560d1e);
  trap interaction::function_316e9b54139e4683(&function_b1121e068ad64983);
  profilestop();
}

function private function_57eb79c94880c514() {
  utility::flag_wait("scriptables_ready");
  var_de9aa23bdb59d1f0 = utility::getStruct("william_mount");
  trap = spawnscriptable(%"sat_zm_prop_william_trap", var_de9aa23bdb59d1f0.origin, var_de9aa23bdb59d1f0.angles);
  interaction::function_2558ae94964fd952(trap, &function_b42488b3108612d7, undefined, undefined, &function_8345c0c22bcf764b);
  trap.var_65873e981588c2d0 = utility::spawn_tag_origin(trap.origin, trap.angles);
  trap.var_65873e981588c2d0.team = "allies";
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_8acd2d75861c4172", trap);
  level callback::add(#"on_ai_killed", &function_decd741b757310ca);
}

function private function_decd741b757310ca(params) {
  attacker = params.eattacker;

  if(isDefined(attacker) && isDefined(attacker.var_bd22ba6c600a23a3) && attacker.var_c6e8f7a48520dc46) {
    trap = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_8acd2d75861c4172");

    if(!trap.var_86cf269985455fb1) {
      trap.var_86cf269985455fb1 = 1;
      attacker.var_bd22ba6c600a23a3 thread zm_vo::function_8c1a12974bd11f01(#"hash_610330c821d05ff8", #"bc_flavor_player_positive");
    }

    attacker.var_7f11e524b771bf3e++;

    if(attacker.var_7f11e524b771bf3e >= level.var_9abc5fb8afa90ed5.var_11c47092d96cb852) {
      attacker brainrot::function_8259e310173767bd();
    }
  }
}

function private function_7907bfc8f77a06ca() {
  self.var_e797f68de73ece4e = "_big_mouth";
}

function private function_b42488b3108612d7(player) {
  if(!utility::flag("picked_up_william_from_tedd_task")) {
    return;
  }

  params = {
    #var_c606ae2ef145f67e: &"zm_sat_locust/mounting_tedd", #use_object: self, #hold_time: 3, #var_d7c6a535c5ff30e1: #"hash_765a12a7527099ad"};
  result = player zm_quest::function_e4eb2d1c1bd8fc4e(params);
  self notify(#"hash_94cabf4a1fe4c8c9");

  if(result) {
    self setscriptablepartstate(#"sat_zm_prop_william_trap", #"enabled");
    self setscriptablepartstate(#"ping", #"enabled");
    thread function_1df6e3952535592(player);
    player thread utility::callsharedfunc(#"intel", #"collect_intel", "zmintel_sat_locust_artifact_1");
    utility::flag_set(#"hash_9527c0e220258d3b");
    return;
  }

  wait 1;
  self setscriptablepartstate("usable", "enabled");
}

function private function_8345c0c22bcf764b(interact, player) {
  return {
    #string: &"", #type: "HINT_NOICON"};
}

function private function_91a2a6c709560d1e(player) {
  if(utility::flag("zm_vote_active")) {
    return;
  }

  if(level.var_9abc5fb8afa90ed5.activated || level.var_9abc5fb8afa90ed5.on_cooldown) {
    return;
  }

  if(!player currency::attempt_purchase(#"essence", level.var_9abc5fb8afa90ed5.var_c02cbcc6197d870c, 1)) {
    iprintlnbold("<dev string:x24>");

    return;
  }

  namespace_e495dd30b8e3f508::function_63a23256772ea1b9(player);
  thread function_1df6e3952535592(player);
}

function private function_1df6e3952535592(player) {
  level endon(#"game_ended");
  level.var_9abc5fb8afa90ed5.activated = 1;

  if(self getscriptablepartstate(#"animation") == "nudge") {
    thread function_76ea1bc5eb10d537();
  }

  self setscriptablepartstate(#"fx", #"active");
  self setscriptablepartstate(#"audio", #"song");
  thread function_35461c026ce30e47();
  self.attractor = zombie_attractor_manager::add_attractor(self, 2, level.var_9abc5fb8afa90ed5.var_c81a917552049716, 0, undefined, &function_91bea590dddfe0b0);
  wait level.var_9abc5fb8afa90ed5.var_4a05f5feb3565b90;
  zombie_attractor_manager::remove_attractor(self);
  thread function_f53ef33f658943fe(player);
  wait 25;
  level.var_9abc5fb8afa90ed5.activated = 0;
  self.var_65873e981588c2d0 notify(#"hash_d1d0931afbecbd19");
  self setscriptablepartstate(#"fx", #"off");
  self setscriptablepartstate(#"audio", #"off");
  thread function_d89052547f213a7f();

  if(!self.var_86cf269985455fb1 && isalive(player)) {
    self.var_86cf269985455fb1 = 1;
    player thread zm_vo::function_8c1a12974bd11f01(#"hash_610330c821d05ff8", #"bc_flavor_player_positive");
  }
}

function private function_91bea590dddfe0b0(attractor, zombie) {
  if(self.subclass == "zombie_base" || self.subclass == "zombie_base_luna") {
    zombie.var_e797f68de73ece4e = "_big_mouth";
    return true;
  }

  return false;
}

function private function_f53ef33f658943fe(player) {
  player_team = player.team;
  var_3e5df7c437647749 = getaiarrayinradius(self.origin, level.var_9abc5fb8afa90ed5.var_c8e5532b0e4f89ae, zm_utility::function_bd2c15d9f0354e97());
  self setscriptablepartstate(#"blast", #"on");

  foreach(zombie in var_3e5df7c437647749) {
    zombie zombie_knockdown::function_6fc167d4a3590991(self.origin);
  }

  var_98a6b249fd70f37e = getaiarrayinradius(self.origin, level.var_9abc5fb8afa90ed5.var_c81a917552049716, zm_utility::function_bd2c15d9f0354e97());

  foreach(zombie in var_98a6b249fd70f37e) {
    if(zombie.var_e797f68de73ece4e == "_big_mouth") {
      zombie.var_e797f68de73ece4e = undefined;
    }
  }

  var_5f7ae2b5f87aaea6 = brainrot::function_45642f61c104f71a() + 5;
  var_75e760a8b274ea4c = [];

  foreach(zombie in var_3e5df7c437647749) {
    if(zombie brainrot::function_49ffc995621dbc95()) {
      zombie effect_charm::charm(var_5f7ae2b5f87aaea6, player, &brainrot::function_8259e310173767bd, "toxic");
      zombie brainrot::function_a8dd3ca93248e895(player, undefined, 1);
      zombie.var_c6e8f7a48520dc46 = 1;
      var_75e760a8b274ea4c[var_75e760a8b274ea4c.size] = zombie;
      zombie.var_7f11e524b771bf3e = 0;
    }

    if(var_75e760a8b274ea4c.size > level.var_9abc5fb8afa90ed5.var_a4bb83afa8dfb214) {
      break;
    }
  }

  waitframe();

  if(player_team) {
    var_b1bd125687531701 = [];

    foreach(zombie in var_75e760a8b274ea4c) {
      if(zombie && isalive(zombie) && zombie.var_c6e8f7a48520dc46) {
        var_b1bd125687531701[var_b1bd125687531701.size] = zombie;
      }
    }

    level notify(#"hash_323ddea58a826636", player_team, var_b1bd125687531701, 1);
  }

  if(!self.var_9d94b09243ea86b5) {
    self.var_65873e981588c2d0 thread function_c711c89c6fc28018();
  }
}

function private function_d89052547f213a7f() {
  level endon(#"game_ended");
  level.var_9abc5fb8afa90ed5.on_cooldown = 1;
  wait level.var_9abc5fb8afa90ed5.var_807f489b11082320;
  self setscriptablepartstate(#"usable", #"enabled");
  level.var_9abc5fb8afa90ed5.on_cooldown = 0;
}

function private function_b1121e068ad64983(interact, player) {
  if(isDefined(player) && player.interactions_disabled || interact.var_94d1ab5da995e573) {
    return {
      #string: &"", #type: "HINT_NOICON"};
  }

  hintstring_obj = {
    #interactable: 1, #aux_text: "", #var_d3e5c3e8160e26e1: level.var_9abc5fb8afa90ed5.var_c02cbcc6197d870c, #var_776a268784e089af: &"shared_hintstrings/cost_essence", #icon: "ui_mp_br_icon_fish", #buttoncallout: &"shared_hintstrings/hint_buy", #description: &"zm_sat_locust/big_mouth_desc", #title: &"zm_sat_locust/big_mouth_title", #type: "HINT_BUTTON"};

  if(!player currency::function_a1686337d9f29f1f(#"essence", level.var_9abc5fb8afa90ed5.var_c02cbcc6197d870c)) {
    hintstring_obj.aux_text = &"shared_hintstrings/not_enough_essence";
    hintstring_obj.interactable = 0;
  }

  if(level.var_9abc5fb8afa90ed5.activated) {
    hintstring_obj.aux_text = &"shared_hintstrings/trap_activate_hint";
    hintstring_obj.interactable = 0;
  }

  if(level.var_9abc5fb8afa90ed5.on_cooldown) {
    hintstring_obj.aux_text = &"shared_hintstrings/trap_cooldown_hint";
    hintstring_obj.interactable = 0;
  }

  return hintstring_obj;
}

function private function_76ea1bc5eb10d537() {
  self notify(#"hash_8210685455eab57");
  self endon(#"hash_8210685455eab57");
  level endon(#"game_ended");
  self.var_4148fedecfbeb55b = -1;
  start_time = gettime();

  while(self getscriptablepartstate(#"animation") == "nudge") {
    waitframe();
  }

  self notify(#"hash_de4b85a372016ac3");
  end_time = gettime();
  self.var_4148fedecfbeb55b = (end_time - start_time) / 1000;
}

function private function_35461c026ce30e47() {
  level endon(#"game_ended");
  var_17e53713cad723bb = 0;

  if(self.var_4148fedecfbeb55b == -1) {
    self waittill(#"hash_de4b85a372016ac3");
    var_17e53713cad723bb = self.var_4148fedecfbeb55b;
    self.var_4148fedecfbeb55b = undefined;
  }

  var_178ed919eb5d7384 = level.var_9abc5fb8afa90ed5.var_4a05f5feb3565b90 + 25 - var_17e53713cad723bb;
  var_70f9343ff69097d2 = 11.333;
  var_6a96556f4de3abf4 = 4;

  while(var_178ed919eb5d7384 >= var_70f9343ff69097d2) {
    var_178ed919eb5d7384 -= var_70f9343ff69097d2;
    self setscriptablepartstate(#"animation", #"active");
    wait var_70f9343ff69097d2;
  }

  while(var_178ed919eb5d7384 >= var_6a96556f4de3abf4) {
    var_178ed919eb5d7384 -= var_6a96556f4de3abf4;
    self setscriptablepartstate(#"animation", #"nudge");
    wait var_6a96556f4de3abf4;
  }

  self setscriptablepartstate(#"animation", #"inactive");
}

function function_c711c89c6fc28018() {
  level endon(#"game_ended");
  trap = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_8acd2d75861c4172");
  trap.var_9d94b09243ea86b5 = 1;

  while(true) {
    if(level.var_9abc5fb8afa90ed5.activated) {
      self waittill(#"hash_d1d0931afbecbd19");
      wait 3;
    }

    thread dialogue::say("dx_zm_lesd_estg_slvn_lesdbmsid");
    trap setscriptablepartstate(#"animation", #"nudge");
    wait 5;
    trap setscriptablepartstate(#"animation", #"inactive");
    wait 25;
  }
}