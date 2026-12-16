/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2456bc7aab0c01ca.gsc
**********************************************/

#using script_35efc59124dbb5db;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\battlechatter_mp;

#namespace namespace_50685f569b0b612f;

function init() {
  level callback::add(#"player_connect", &on_player_connect);
  data = {
    #var_11f947e28dc97f68: undefined, #var_20855ba5189e9cf1: utility::getStruct("ww_quest_step_4_spawn_node_sealant", "script_noteworthy")
  };
  level.var_f65c2466da709f8.var_1e5d993acb8a39f7 = data;
  utility::flag_set(#"hash_20d381cbe3fbbfa6");
}

function private on_player_connect(params) {
  callback::add("quest_item_used", &function_f9b91f79e464401b);
}

function execute(skipped, var_e4988207ae5366a6) {
  utility::flag_wait(#"hash_20d381cbe3fbbfa6");

  if(skipped || var_e4988207ae5366a6) {
    return;
  }

  function_591a2574e03cc020();
  utility::flag_wait("ww_part_sealant_picked_up");
}

function cleanup(skipped, var_e4988207ae5366a6) {
  zm_quest::function_b57dfe9625966b0b(#"hash_14b84c237e411165", 0, #"sat_zm_quest_mantis_wwq_sealant", 1, 1);
}

function private function_591a2574e03cc020() {
  var_d9dc85da8753dbe1 = level.var_f65c2466da709f8.var_1e5d993acb8a39f7;
  var_30085f70fc117162 = var_d9dc85da8753dbe1.var_20855ba5189e9cf1;

  if(!isDefined(var_30085f70fc117162)) {
    return;
  }

  var_d9dc85da8753dbe1.var_11f947e28dc97f68 = zm_quest::function_ad467a9e3a104c8e(var_30085f70fc117162.origin, var_30085f70fc117162.angles, getscriptbundle(%"hash_6fbf66ac1435cd77"));
  utility::flag_set("ww_part_sealant_setup");

  if(zm_quest::function_b0a5181ebe7bb905()) {
    var_d9dc85da8753dbe1.var_11f947e28dc97f68 setscriptablepartstate("sat_zm_mantis_ww_part_sealant", "usable_hint");
  }
}

function private function_f9b91f79e464401b(params) {
  if(params.scriptable != level.var_f65c2466da709f8.var_1e5d993acb8a39f7.var_11f947e28dc97f68) {
    return;
  }

  zm_quest::function_55fa563df88a2834(#"hash_14b84c237e411165", #"sat_zm_quest_mantis_wwq_sealant", 1, self);
  utility::flag_set("ww_part_sealant_picked_up");
  level thread battlechatter_mp::trysaylocalsound(params.player, #"hash_5212ed7ec42f115a");
}

function function_bcdd8958faa3f63b() {
  if(zm_quest::function_81d3aa805b848ed8(#"hash_14b84c237e411165", #"hash_8f874c86ba6e603d")) {
    return false;
  }

  self endon(#"hash_2c4eefaf7e2b24b6");
  utility::flag_wait("ww_part_sealant_setup");
  var_d9dc85da8753dbe1 = level.var_f65c2466da709f8.var_1e5d993acb8a39f7;

  if(!utility::flag("ww_part_sealant_picked_up")) {
    thread zm_quest::update_guidance(undefined, #"hash_4670d9548e1da722", #"hash_5246414867487154", 1);
    namespace_a7211835085600d5::function_a68f63eef3fbdba7(#"hash_4670d9548e1da722", var_d9dc85da8753dbe1.var_11f947e28dc97f68.origin, "wwq_mark_sealant", 10, 1, {
      #var_b8acd07eb7e38c4e: {
        #future: #"hash_13c1630bcde247b6", #past: #"hash_5d0e2eca82d48d3d"}, #var_7be076c9078045aa: #"hash_5246414867487154"});
    utility::flag_wait("ww_part_sealant_picked_up");
  }

  namespace_a7211835085600d5::function_db4d51a2aeb2492a(#"hash_4670d9548e1da722");
  return true;
}