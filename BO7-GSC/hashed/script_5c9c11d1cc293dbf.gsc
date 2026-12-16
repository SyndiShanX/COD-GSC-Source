/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5c9c11d1cc293dbf.gsc
**********************************************/

#using script_35efc59124dbb5db;
#using scripts\mp\zm\systems\zm_vo.gsc;
#using scripts\mp\zm\maps\zm_sat_mantis\zm_sat_mantis.gsc;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\anim\dialogue;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace namespace_c358c502db1450a7;

function init() {
  level callback::add(#"player_connect", &on_player_connect);
  data = {
    #var_50dcba76aad82cf0: [["door_cul_to_back2_f"], ["door_cul_to_downstairs2_f"], ["door_cul_to_garage2_f"]], #var_f8462ec78d5da786: function_b2316be5c844befa()
  };
  level.var_c5f7d1ce60726379.var_1e5d943acb8a2ef8 = data;
  utility::flag_set(#"hash_db7ca544f5bb3e10");
}

function private on_player_connect(params) {
  if(utility::flag("papq_truck_keys_picked_up")) {
    zm_quest::function_b57dfe9625966b0b(#"mantis_instruments", 0, #"sat_zm_quest_mantis_papq_truck_keys", 1, 1, self);
  }

  callback::add("quest_item_used", &function_72d23666df81d131);
}

function execute(skipped, var_e4988207ae5366a6) {
  if(skipped || var_e4988207ae5366a6) {
    return;
  }

  utility::flag_wait(#"hash_db7ca544f5bb3e10");
  level thread function_4915a58579af1aa9();
  utility::flag_wait_any("papq_truck_keys_picked_up", "open_sesame");
}

function cleanup(skipped, var_e4988207ae5366a6) {
  var_d9dc85da8753dbe1 = level.var_c5f7d1ce60726379.var_1e5d943acb8a2ef8;

  foreach(player in level.players) {
    zm_quest::function_b57dfe9625966b0b(#"mantis_instruments", 0, #"sat_zm_quest_mantis_papq_truck_keys", 1, 1, player);
  }

  if(isDefined(var_d9dc85da8753dbe1.var_f8462ec78d5da786)) {
    var_d9dc85da8753dbe1.var_f8462ec78d5da786 freescriptable();
  }

  utility::flag_set("papq_truck_keys_picked_up");
  namespace_a7211835085600d5::function_db4d51a2aeb2492a(#"hash_69a26aa656916aca");
}

function private function_b2316be5c844befa(var_b1de2e295c40684) {
  var_30085f70fc117162 = utility::getStruct("pap_quest_step_1_spawn_node_truck_keys", "script_noteworthy");

  if(!isDefined(var_30085f70fc117162)) {
    return;
  }

  return zm_quest::function_ad467a9e3a104c8e(var_30085f70fc117162.origin, var_30085f70fc117162.angles, getscriptbundle(%"hash_47cc02901afa720a"));
}

function private function_72d23666df81d131(params) {
  if(params.scriptable != level.var_c5f7d1ce60726379.var_1e5d943acb8a2ef8.var_f8462ec78d5da786) {
    return;
  }

  foreach(player in level.players) {
    player playsoundtoplayer("evt_quest_pap_turck_key_pickup", player);
    zm_quest::function_55fa563df88a2834(#"mantis_instruments", #"sat_zm_quest_mantis_papq_truck_keys", 1, player);
  }

  utility::flag_set("papq_truck_keys_picked_up");

  while(dialogue::function_364375dbc0613c64()) {
    wait 1;
  }

  params.player thread zm_vo::function_8c1a12974bd11f01(#"hash_5db21f5065eba2db", #"hash_5212ed7ec42f115a");
}

function private function_4915a58579af1aa9() {
  var_f8462ec78d5da786 = level.var_c5f7d1ce60726379.var_1e5d943acb8a2ef8.var_f8462ec78d5da786;

  if(!level zm_sat_mantis::function_80daf2f20b4e6e6d() && isDefined(var_f8462ec78d5da786)) {
    namespace_a7211835085600d5::function_a68f63eef3fbdba7(#"hash_69a26aa656916aca", var_f8462ec78d5da786.origin + (0, 20, 50), "papq_truck_keys", undefined, 1, {
      #var_b8acd07eb7e38c4e: {
        #future: #"hash_a580f6b981b231ff", #past: #"hash_f71e6b42189a1a3c"}, #var_7be076c9078045aa: #"hash_5db21f5065eba2db"});
  }

  foreach(player in level.players) {
    player thread function_2c166621dcc593e0(var_f8462ec78d5da786);
  }
}

function private function_2c166621dcc593e0(var_f8462ec78d5da786) {
  self endon(#"death_or_disconnect");

  while(isDefined(self) && isDefined(var_f8462ec78d5da786) && !utility::flag("papq_truck_keys_picked_up")) {
    var_7d4a023b9d427fa0 = distance2d(self.origin, var_f8462ec78d5da786.origin);
    var_b813a17c57d7c206 = undefined;

    if(var_7d4a023b9d427fa0 <= 400) {
      var_b813a17c57d7c206 = "dx_zm_ffet_esdt_dtwn_ffesdtsgn";
    } else if(var_7d4a023b9d427fa0 <= 1200) {
      var_b813a17c57d7c206 = "dx_zm_ffet_esdt_dtwn_ffesdtswi";
    }

    if(isDefined(var_b813a17c57d7c206)) {
      self playsoundtoplayer(var_b813a17c57d7c206, self);
      wait 5;
    }

    wait 1;
  }
}