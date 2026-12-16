/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3ce4f9ce5ebf153f.gsc
**********************************************/

#using scripts\mp\zm\systems\zm_loot_buddy_chompy.gsc;
#using scripts\mp\zm\systems\zm_vo.gsc;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\anim\dialogue;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_9c92b66e9b8924aa;

function private autoexec __init__system__() {
  system::register(#"hash_4a984e11e1bbacd5", undefined, &pre_init, &post_init);
}

function pre_init() {
  if(!getdvarint(@ "hash_dfe5227c40e9c4e0", 0) && !getdvarint(@ "hash_27d7e2d0e2e501ea", 0)) {
    return;
  }

  zm_quest::register_quest_step(#"hash_27a6249b3d3faa28", #"check_monkey_bomb", &function_4fb783b22f83e6eb, &function_a665b217dfe6f15e);
  level.var_2738cf46f53e713f = [#"hash_7f7d3a98245e1795", #"hash_7f7d3798245e127c", #"hash_7f7d3898245e142f", #"hash_7f7d3598245e0f16", #"hash_7f7d3698245e10c9", #"hash_7f7d3398245e0bb0", #"hash_7f7d3498245e0d63", #"hash_7f7d4198245e237a", #"hash_7f7d4298245e252d", #"hash_7f80bf9824612f6b"];
}

function post_init() {
  level utility::flag_wait("begin_round_logic");
  zm_quest::start_quest(#"hash_27a6249b3d3faa28");
}

function function_4fb783b22f83e6eb(b_skipped, var_9aa8051c29247bff) {
  if(b_skipped || var_9aa8051c29247bff) {
    return;
  }

  if(!isDefined(level.var_d6fedd26d34c7937)) {
    level.var_d6fedd26d34c7937 = zm_quest::get_quest(#"hash_27a6249b3d3faa28");
  }

  if(!isDefined(level.var_d6fedd26d34c7937.var_66d7008809efe0f8)) {
    level.var_d6fedd26d34c7937.var_66d7008809efe0f8 = 0;
  }

  var_9d894209af04487 = zm_quest::function_73720cdf21c3cfd7(#"hash_27a6249b3d3faa28", #"hash_b9b254f62fe8a4a8");

  if(isDefined(var_9d894209af04487)) {
    level.var_d6fedd26d34c7937.var_66d7008809efe0f8 = var_9d894209af04487;

    if(level.var_d6fedd26d34c7937.var_66d7008809efe0f8 >= 10) {
      return;
    }
  }

  if(!callback::exists(#"hash_9bb2110cc1b3cb2e", &function_973661669ba295fc)) {
    level callback::add(#"hash_9bb2110cc1b3cb2e", &function_973661669ba295fc);
  }

  level utility::flag_wait("finish_loot_devouring_ee");
}

function function_973661669ba295fc(params) {
  if(isDefined(level.var_d6fedd26d34c7937) && params.var_84d654062e17327a == "sat_monkey_bomb_zm") {
    if(!isDefined(level.var_d6fedd26d34c7937.var_66d7008809efe0f8)) {
      level.var_d6fedd26d34c7937.var_66d7008809efe0f8 = 0;
    }

    level.var_d6fedd26d34c7937.var_66d7008809efe0f8++;
    zm_quest::function_4eefe6de31f5ddab(#"hash_27a6249b3d3faa28", #"hash_b9b254f62fe8a4a8", level.var_d6fedd26d34c7937.var_66d7008809efe0f8);
  } else {
    return;
  }

  if(level.var_d6fedd26d34c7937.var_66d7008809efe0f8 < 10) {
    params.CHOMPY setscriptablepartstate("ee_audio", "play_monkey_mus");
    params.CHOMPY thread function_1529ecfe78fc72c1(params.player);
    return;
  }

  params.CHOMPY utility::ent_flag_set("skip_next_reward_drop");
  params.CHOMPY.var_33be0e7cc0a19673 = % "itemspawnentry:zm_t10_item_weapon_pi_raygun";
  params.CHOMPY setscriptablepartstate("ee_audio", "play_finale_sfx");

  if(isDefined(params.CHOMPY)) {
    params.CHOMPY namespace_49c1208de77acd5e::spawn_rewards(5, undefined, "zm_round_reward_bundle_zm_loot_destruction_creature_weapon");
  }

  params.CHOMPY utility::ent_flag_clear("skip_next_reward_drop");
  level utility::flag_set("finish_loot_devouring_ee");
  player = function_47c86977a18df38b(level.players, params.CHOMPY.origin);
  player zm_vo::function_8c1a12974bd11f01(#"hash_4c3432d35482244a");
}

function function_a665b217dfe6f15e(b_skipped, var_9aa8051c29247bff) {
  if(b_skipped) {
    return;
  }

  level callback::remove(#"hash_9bb2110cc1b3cb2e", &function_973661669ba295fc);
}

function function_1529ecfe78fc72c1(player) {
  level endon(#"game_ended");
  var_f6cf0994de384e53 = utility::spawn_model("tag_origin", self.origin);
  var_f6cf0994de384e53 dialogue::say(utility::array_random(level.var_2738cf46f53e713f));
  wait 2;

  if(!player utility::ent_flag("has_played_monkey_responsed_vo")) {
    player utility::ent_flag_set("has_played_monkey_responsed_vo");
    player zm_vo::function_8c1a12974bd11f01(#"hash_eb3b583a78c77eb", #"hash_5212ed7ec42f115a");
  }

  wait 3;
  var_f6cf0994de384e53 delete();
}