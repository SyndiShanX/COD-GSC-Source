/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_25c4ed88766feb47.gsc
**********************************************/

#using scripts\mp\player_banter.gsc;
#using script_35efc59124dbb5db;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\callbacks;
#using scripts\common\scriptable;
#using scripts\common\utility;
#using scripts\mp\battlechatter_mp;

#namespace namespace_ff6878b512b89ab2;

function init() {
  data = {
    #var_165c8e5b31133867: getentitylessscriptablearray("sat_zm_mantis_ww_chemistry_set")[0]
  };
  level.var_f65c2466da709f8.var_1e5d963acb8a335e = data;
}

function execute(skipped, var_e4988207ae5366a6) {
  if(skipped || var_e4988207ae5366a6) {
    return;
  }

  var_d9dc85da8753dbe1 = level.var_f65c2466da709f8.var_1e5d963acb8a335e;

  if(zm_quest::function_b0a5181ebe7bb905()) {
    var_d9dc85da8753dbe1.var_165c8e5b31133867 setscriptablepartstate("base", "usable_hint");
  }

  scriptable::scriptable_addusedcallback(&function_e0ec687812020bda);
  utility::flag_wait("ww_sulfur_picked_up");
}

function cleanup(skipped, var_e4988207ae5366a6) {
  var_d9dc85da8753dbe1 = level.var_f65c2466da709f8.var_1e5d963acb8a335e;
  var_d9dc85da8753dbe1.var_165c8e5b31133867 setscriptablepartstate("base", "used");
  function_c9a42ee2c3c0d583();
}

function private function_e0ec687812020bda(instance, part, state, player, bautouse, usestring) {
  if(instance.type != "sat_zm_mantis_ww_chemistry_set" || utility::flag("ww_sulfur_picked_up")) {
    return;
  }

  utility::flag_set("ww_sulfur_picked_up");
  player_banter::function_850de641659a4090();
  level thread battlechatter_mp::trysaylocalsound(player, #"hash_5212ed7ec42f115a");

  if(zm_quest::function_b0a5181ebe7bb905()) {
    level.var_f65c2466da709f8.var_1e5d963acb8a335e.var_52e85675780fd852 setscriptablepartstate("base", "usable_hint_pour");
  }
}

function private function_c9a42ee2c3c0d583() {
  while(level.players.size == 0) {
    wait 1;
  }

  foreach(player in level.players) {
    player function_d2cd51be7e673884();
    zm_quest::function_55fa563df88a2834(#"mantis_instruments", #"sat_zm_quest_mantis_wwq_acid", 1, player);
  }

  level callback::add(#"player_connect", &function_d2cd51be7e673884);
  utility::flag_set("ww_sulfur_picked_up");
}

function private function_d2cd51be7e673884(params) {
  if(!utility::flag("ww_acid_picked_up")) {
    zm_quest::function_b57dfe9625966b0b(#"mantis_instruments", 0, #"sat_zm_quest_mantis_wwq_acid", 1, 1, self);
  }
}

function function_bcdd8958faa3f63b() {
  if(zm_quest::function_81d3aa805b848ed8(#"hash_14b84c237e411165", #"hash_acf8828e1be3f348")) {
    return false;
  }

  self endon(#"hash_2c4eefaf7e2b24b6");
  var_d9dc85da8753dbe1 = level.var_f65c2466da709f8.var_1e5d963acb8a335e;

  if(!utility::flag("ww_sulfur_picked_up")) {
    thread zm_quest::update_guidance(undefined, #"hash_4670d9548e1da722", #"hash_76163a5d9aa4ea3c", 1);
    namespace_a7211835085600d5::function_a68f63eef3fbdba7(#"hash_4670d9548e1da722", var_d9dc85da8753dbe1.var_165c8e5b31133867.origin, "wwq_mark_sulfur", 20, 1, {
      #var_b8acd07eb7e38c4e: {
        #future: #"hash_13c1630bcde247b6", #past: #"hash_5d0e2eca82d48d3d"}, #var_7be076c9078045aa: #"hash_76163a5d9aa4ea3c"});
    utility::flag_wait("ww_sulfur_picked_up");
  }

  namespace_a7211835085600d5::function_db4d51a2aeb2492a(#"hash_4670d9548e1da722");
  return true;
}