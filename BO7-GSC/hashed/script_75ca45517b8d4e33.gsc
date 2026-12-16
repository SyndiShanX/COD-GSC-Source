/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_75ca45517b8d4e33.gsc
**********************************************/

#using scripts\mp\zm\systems\zm_save.gsc;
#using script_35efc59124dbb5db;
#using scripts\mp\zm\systems\zm_vo.gsc;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\callbacks;
#using scripts\common\scriptable;
#using scripts\common\utility;

#namespace namespace_b57d3f6e99f615fe;

function init() {
  level.var_f65c2466da709f8.var_1e5d963acb8a335e.sink = utility::getent_or_struct("ww_quest_step_3_sink", "script_noteworthy");
  level.var_f65c2466da709f8.var_1e5d963acb8a335e.var_52e85675780fd852 = getentitylessscriptablearray("sat_zm_mantis_ww_acid_pool")[0];
}

function execute(skipped, var_e4988207ae5366a6) {
  scriptable::scriptable_addusedcallback(&function_df74413d53562f6f);

  if(skipped || var_e4988207ae5366a6) {
    return;
  }

  if(zm_quest::function_73720cdf21c3cfd7(#"hash_14b84c237e411165", #"hash_859e803c77a4aeda")) {
    function_53645fc953b499f();
  }

  utility::flag_wait("ww_acid_picked_up");
}

function cleanup(skipped, var_e4988207ae5366a6) {
  var_d9dc85da8753dbe1 = level.var_f65c2466da709f8.var_1e5d963acb8a335e;

  if(!var_d9dc85da8753dbe1.var_52e85675780fd852.var_86bdefcb655274be) {
    var_d9dc85da8753dbe1.var_52e85675780fd852 setscriptablepartstate("effects", "explosion");
    var_d9dc85da8753dbe1.var_52e85675780fd852.var_86bdefcb655274be = 1;
  }

  utility::flag_set("ww_sulfur_poured");
  utility::flag_set("ww_acid_picked_up");
  function_14c31e4891bb354f();

  if(!level callback::exists(#"player_connect", &function_89050b7ee119175c)) {
    level callback::add(#"player_connect", &function_89050b7ee119175c);
  }
}

function function_df74413d53562f6f(instance, part, state, player, bautouse, usestring) {
  if(instance.type != "sat_zm_mantis_ww_acid_pool") {
    return;
  }

  if(!instance.var_86bdefcb655274be && zm_quest::function_6b5f09e88a4edfce(#"mantis_instruments", 0, #"sat_zm_quest_mantis_wwq_acid", player)) {
    function_53645fc953b499f();
    player thread zm_vo::function_8c1a12974bd11f01(#"hash_a719f0fa00a82a3d", #"bc_flavor_player_positive");
  } else if(instance.var_86bdefcb655274be && isDefined(player.var_7c67ffa2457cf1ee) && player.var_7c67ffa2457cf1ee < 3) {
    player function_d57aeecd47d1ad33();
    utility::flag_set("ww_acid_picked_up");
    playsoundatpos(instance.origin, "evt_zm_mantis_wwq_sulfur_fill");
  }

  wait 0.3;
}

function private function_53645fc953b499f() {
  var_d9dc85da8753dbe1 = level.var_f65c2466da709f8.var_1e5d963acb8a335e;
  var_52e85675780fd852 = var_d9dc85da8753dbe1.var_52e85675780fd852;
  var_52e85675780fd852 setscriptablepartstate("effects", "explosion");
  var_52e85675780fd852.var_86bdefcb655274be = 1;
  function_14c31e4891bb354f();
  utility::flag_set("ww_sulfur_poured");
  zm_quest::function_4eefe6de31f5ddab(#"hash_14b84c237e411165", #"hash_859e803c77a4aeda", 1);

  if(zm_quest::function_b0a5181ebe7bb905()) {
    level.var_f65c2466da709f8.var_1e5d963acb8a335e.var_52e85675780fd852 setscriptablepartstate("base", "usable_hint_fill");
    level.var_f65c2466da709f8.var_1e5d963acb8a335e.var_52e85675780fd852 childthread function_f30e42baf7e182c6();
  }
}

function private function_14c31e4891bb354f() {
  while(level.players.size == 0) {
    wait 1;
  }

  utility::flag_wait("ww_sulfur_picked_up");

  foreach(player in level.players) {
    player function_89050b7ee119175c();
  }
}

function private function_89050b7ee119175c(params) {
  if(isDefined(self.var_7c67ffa2457cf1ee)) {
    return;
  }

  if(zm_save::function_fcccc3d2a616b1c7()) {
    zm_save::function_1f44a48caae2acbf();
  }

  self.var_7c67ffa2457cf1ee = zm_quest::function_73720cdf21c3cfd7(#"hash_14b84c237e411165", #"hash_23c57b64f11e763f") ?? 0;
  zm_quest::function_b57dfe9625966b0b(#"mantis_instruments", 0, #"sat_zm_quest_mantis_wwq_acid", self.var_7c67ffa2457cf1ee + 2, 1, self);
}

function private function_d57aeecd47d1ad33() {
  if(!self.var_d5f09e73c34cf057) {
    zm_quest::function_55fa563df88a2834(#"mantis_instruments", #"sat_zm_quest_mantis_wwq_acid", 5, self);
    self.var_d5f09e73c34cf057 = 1;
  }

  self.var_7c67ffa2457cf1ee = 3;
  zm_quest::function_b57dfe9625966b0b(#"mantis_instruments", 0, #"sat_zm_quest_mantis_wwq_acid", self.var_7c67ffa2457cf1ee + 2, 1, self);
  zm_quest::function_4eefe6de31f5ddab(#"hash_14b84c237e411165", #"hash_23c57b64f11e763f", 3);
  level notify(#"hash_cee8e467f313a215");
}

function function_2bad0ababb88dbd9() {
  foreach(player in level.players) {
    if(player function_f167bbe7c6c0876a()) {
      return true;
    }
  }

  return false;
}

function function_f167bbe7c6c0876a() {
  if(self.var_7c67ffa2457cf1ee > 0) {
    return true;
  }

  return false;
}

function function_bcdd8958faa3f63b() {
  if(zm_quest::function_81d3aa805b848ed8(#"hash_14b84c237e411165", #"hash_6e4be9ca1c6f94c")) {
    return false;
  }

  self endon(#"hash_2c4eefaf7e2b24b6");
  var_d9dc85da8753dbe1 = level.var_f65c2466da709f8.var_1e5d963acb8a335e;

  if(!utility::flag("ww_sulfur_poured")) {
    thread zm_quest::update_guidance(undefined, #"hash_4670d9548e1da722", #"hash_76163d5d9aa4ef55", 1);
    namespace_a7211835085600d5::function_a68f63eef3fbdba7(#"hash_4670d9548e1da722", var_d9dc85da8753dbe1.sink.origin, "wwq_mark_sink", 30, 1, {
      #var_b8acd07eb7e38c4e: {
        #future: #"hash_13c1630bcde247b6", #past: #"hash_5d0e2eca82d48d3d"}, #var_7be076c9078045aa: #"hash_76163d5d9aa4ef55"});
    utility::flag_wait("ww_sulfur_poured");
  }

  namespace_a7211835085600d5::function_db4d51a2aeb2492a(#"hash_4670d9548e1da722");

  if(!utility::flag("ww_acid_picked_up")) {
    thread zm_quest::update_guidance(undefined, #"hash_4670d9548e1da722", #"hash_76163c5d9aa4eda2", 1);
    namespace_a7211835085600d5::function_a68f63eef3fbdba7(#"hash_4670d9548e1da722", var_d9dc85da8753dbe1.sink.origin, "wwq_mark_sink", 30, 1, {
      #var_b8acd07eb7e38c4e: {
        #future: #"hash_13c1630bcde247b6", #past: #"hash_5d0e2eca82d48d3d"}, #var_7be076c9078045aa: #"hash_76163c5d9aa4eda2"});
    utility::flag_wait("ww_acid_picked_up");
  }

  namespace_a7211835085600d5::function_db4d51a2aeb2492a(#"hash_4670d9548e1da722");
  return true;
}

function private function_f30e42baf7e182c6() {
  self notify(#"hash_93032152ed29dbfe");
  self endon(#"hash_93032152ed29dbfe");
  level endon(#"game_ended");

  while(true) {
    foreach(player in level.players) {
      if(player.var_7c67ffa2457cf1ee == 3) {
        self disablescriptableplayeruse(player);
        continue;
      }

      self enablescriptableplayeruse(player);
    }

    wait 1;
  }
}