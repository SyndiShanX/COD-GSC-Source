/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6dba81423ee30b72.gsc
**********************************************/

#using script_35efc59124dbb5db;
#using script_3ee737e622a49ddb;
#using script_467dfbfe670c1b03;
#using scripts\mp\zm\systems\zm_vo.gsc;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\loot\common_item;

#namespace namespace_3616833acae377c7;

function init() {
  level callback::add(#"player_connect", &on_player_connect);
  data = {
    #var_6ae0e03ef966d2ef: undefined
  };
  level.var_f65c2466da709f8.var_1e5d973acb8a3591 = data;
  utility::flag_set(#"hash_acbe8f1dccca6cf6");
}

function private on_player_connect(params) {
  callback::add("quest_item_used", &function_f9b91f79e464401b);
}

function execute(skipped, var_e4988207ae5366a6) {
  utility::flag_wait(#"hash_acbe8f1dccca6cf6");

  if(skipped || var_e4988207ae5366a6) {
    return;
  }

  function_3f465a2cc4fad2cb();
  utility::flag_wait("ww_part_barrel_picked_up");
}

function cleanup(skipped, var_e4988207ae5366a6) {
  zm_quest::function_b57dfe9625966b0b(#"hash_14b84c237e411165", 0, #"sat_zm_quest_mantis_wwq_barrel", 1, 1);
}

function private function_3f465a2cc4fad2cb() {
  destructible::function_21cb832e0190a7a0("sat_destructible_souleater_cyst_01");
  var_1d889a48d1b26017 = utility::callsharedfunc(#"zombie", #"hash_2f99f14e1392a3ab") ?? randomint(10);
  cysts = destructible::function_c28a5f35d1a84d43("sat_destructible_souleater_cyst_01");
  cysts = arraysort(cysts, undefined, &namespace_a7211835085600d5::function_47c84fef8317b8f1);
  cysts = utility::function_40662075b6c8798c(cysts, var_1d889a48d1b26017);

  foreach(cyst in cysts) {
    if(!cyst destructible::function_31ba46fce3c9ee93()) {
      cyst destructible::function_cd514c3fde86c821("destructible_destruction", namespace_d523d87f2dbbb310::function_ac2ba61b9f601475(#"spawn_loot"));
      cyst destructible::function_12e4a9779677a8b8("destructible_destruction", {
        #execute: &function_f20d47192d6eabe6
      });
      cyst setscriptablepartstate("style", "wwq");
      waitframe();
      cyst destructible::spawn();
      cyst function_80081afa6e2ec6a3();
      level.var_f65c2466da709f8.var_1e5d973acb8a3591.var_6ae0e03ef966d2ef = cyst;
      utility::flag_set("ww_part_barrel_setup");
      return;
    }
  }
}

function private function_f20d47192d6eabe6(params) {
  var_985da84c1a3a2aa0 = anglestoright(self.angles) * (0, 100, 0)[0];
  var_e3eb0afdf490177f = anglesToForward(self.angles) * (0, 100, 0)[1];
  var_980aaf00e75507bf = anglestoup(self.angles) * (0, 100, 0)[2];
  spawn_vector = var_985da84c1a3a2aa0 + var_e3eb0afdf490177f + var_980aaf00e75507bf;
  var_4d43cdb89a84569b = utility::drop_to_ground(self.origin + spawn_vector, 1);
  var_4d43cdb89a84569b = getclosestpointonnavmesh(var_4d43cdb89a84569b);
  spawn_options = common_item::function_b94327aa4c1b718b(var_4d43cdb89a84569b, self);
  spawn_options.var_fd47e835523b473f = 1;
  spawn_options.critical = 1;
  item_bundle = getscriptbundle(%"hash_7dd2b6e20379520f");
  level.var_f65c2466da709f8.var_1e5d973acb8a3591.var_11f947e28dc97f68 = level common_item::function_61c2c0251e742ffd(item_bundle, 1, spawn_options);
  destructible::function_cd514c3fde86c821("destructible_destruction", {
    #execute: &function_f20d47192d6eabe6
  });
  destructible::function_12e4a9779677a8b8("destructible_destruction", namespace_d523d87f2dbbb310::function_ac2ba61b9f601475(#"spawn_loot"));
  function_e9bc2b2ea432686c();
  wait 1;
  self setscriptablepartstate("style", "default");
  level.var_f65c2466da709f8.var_1e5d973acb8a3591.var_6ae0e03ef966d2ef = undefined;
  level notify(#"hash_641341387705d5c7");
}

function private function_f9b91f79e464401b(params) {
  if(params.scriptable != level.var_f65c2466da709f8.var_1e5d973acb8a3591.var_11f947e28dc97f68) {
    return;
  }

  zm_quest::function_55fa563df88a2834(#"hash_14b84c237e411165", #"sat_zm_quest_mantis_wwq_barrel", 1, self);
  utility::flag_set("ww_part_barrel_picked_up");
  params.player thread zm_vo::function_8c1a12974bd11f01(#"hash_d079ad55a1a5d1f4", #"bc_flavor_player_positive");
}

function private function_80081afa6e2ec6a3() {
  if(!isDefined(level.var_f65c2466da709f8.var_1e5d973acb8a3591.hint)) {
    var_f45957729b915acb = self.origin + anglesToForward(self.angles) * 20;
    var_8bef195d99a98568 = spawnscriptable("sat_zm_mantis_ww_part_barrel", var_f45957729b915acb);
    var_8bef195d99a98568 setscriptablepartstate(var_8bef195d99a98568.type, "hint");
    thread namespace_a7211835085600d5::function_d5a2c6e5a0e2040e(var_8bef195d99a98568, "mantis_item_hint_light_barrel", "mantis_item_hint_medium_barrel");
    level.var_f65c2466da709f8.var_1e5d973acb8a3591.hint = var_8bef195d99a98568;
  }
}

function private function_e9bc2b2ea432686c() {
  if(isDefined(level.var_f65c2466da709f8.var_1e5d973acb8a3591.hint)) {
    level.var_f65c2466da709f8.var_1e5d973acb8a3591.hint freescriptable();
    level.var_f65c2466da709f8.var_1e5d973acb8a3591.hint = undefined;
  }
}

function function_bcdd8958faa3f63b() {
  if(zm_quest::function_81d3aa805b848ed8(#"hash_14b84c237e411165", #"hash_fb9fc3d20170d9ad")) {
    return false;
  }

  self endon(#"hash_2c4eefaf7e2b24b6");
  utility::flag_wait("ww_part_barrel_setup");
  var_d9dc85da8753dbe1 = level.var_f65c2466da709f8.var_1e5d973acb8a3591;

  if(isDefined(var_d9dc85da8753dbe1.var_6ae0e03ef966d2ef)) {
    thread zm_quest::update_guidance(undefined, #"hash_4670d9548e1da722", #"hash_14f861cf21a773b6", 1);
    namespace_a7211835085600d5::function_a68f63eef3fbdba7(#"hash_4670d9548e1da722", var_d9dc85da8753dbe1.var_6ae0e03ef966d2ef.origin, "wwq_mark_loot_cyst", 30, 1, {
      #var_b8acd07eb7e38c4e: {
        #future: #"hash_13c1630bcde247b6", #past: #"hash_5d0e2eca82d48d3d"}, #var_7be076c9078045aa: #"hash_14f861cf21a773b6"});
    level waittill(#"hash_641341387705d5c7");
  }

  namespace_a7211835085600d5::function_db4d51a2aeb2492a(#"hash_4670d9548e1da722");

  if(!utility::flag("ww_part_barrel_picked_up")) {
    thread zm_quest::update_guidance(undefined, #"hash_4670d9548e1da722", #"hash_14f860cf21a77203", 1);
    namespace_a7211835085600d5::function_a68f63eef3fbdba7(#"hash_4670d9548e1da722", var_d9dc85da8753dbe1.var_11f947e28dc97f68.origin, "wwq_mark_barrel", 15, 1, {
      #var_b8acd07eb7e38c4e: {
        #future: #"hash_13c1630bcde247b6", #past: #"hash_5d0e2eca82d48d3d"}, #var_7be076c9078045aa: #"hash_14f860cf21a77203"});
    utility::flag_wait("ww_part_barrel_picked_up");
  }

  namespace_a7211835085600d5::function_db4d51a2aeb2492a(#"hash_4670d9548e1da722");
  return true;
}