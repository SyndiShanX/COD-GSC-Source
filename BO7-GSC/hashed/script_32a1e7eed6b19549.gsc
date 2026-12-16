/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_32a1e7eed6b19549.gsc
**********************************************/

#using scripts\mp\zm\systems\zm_save.gsc;
#using script_16ea1b94f0f381b3;
#using script_35efc59124dbb5db;
#using script_75ca45517b8d4e33;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\callbacks;
#using scripts\common\powerups;
#using scripts\common\scriptable;
#using scripts\common\utility;
#using scripts\mp\battlechatter_mp;
#using scripts\mp\loot\common_item;

#namespace namespace_289f383f7afd552c;

function init() {
  level callback::add(#"player_connect", &on_player_connect);
  var_ef9c873f75d839be = getentitylessscriptablearray("ww_quest_step_3_spawn_node_mannequin_past", #script_noteworthy);
  var_e753dafe63961097 = getentitylessscriptablearray("ww_quest_step_3_spawn_node_mannequin_future", #script_noteworthy);

  if(!isDefined(var_ef9c873f75d839be) || !isDefined(var_e753dafe63961097) || var_ef9c873f75d839be.size == 0 || var_e753dafe63961097.size == 0) {
    return;
  }

  level.var_f65c2466da709f8.var_1e5d963acb8a335e.var_ef9c873f75d839be = function_d80c6bb9dcef2a11(var_ef9c873f75d839be, 1);
  level.var_f65c2466da709f8.var_1e5d963acb8a335e.var_e753dafe63961097 = function_d80c6bb9dcef2a11(var_e753dafe63961097, 0);
  level.var_f65c2466da709f8.var_1e5d963acb8a335e.var_59abac7fc5ba5112 = undefined;
  level.var_f65c2466da709f8.var_1e5d963acb8a335e.var_11f947e28dc97f68 = undefined;
  utility::flag_set(#"hash_4c9e49f806068ca9");
}

function private on_player_connect(params) {
  callback::add("quest_item_used", &function_f9b91f79e464401b);
}

function execute(skipped, var_e4988207ae5366a6) {
  scriptable::scriptable_addusedcallback(&function_5c9900f3adcaeb97);

  if(skipped || var_e4988207ae5366a6) {
    return;
  }

  function_9e2cf961b20ecfd0();
  utility::flag_wait("ww_part_core_picked_up");
}

function cleanup(skipped, var_e4988207ae5366a6) {
  var_d9dc85da8753dbe1 = level.var_f65c2466da709f8.var_1e5d963acb8a335e;
  zm_quest::function_b57dfe9625966b0b(#"hash_14b84c237e411165", 0, #"sat_zm_quest_mantis_wwq_core", 1, 1);

  if(level.melted_mannequins.size == 12 && isDefined(var_d9dc85da8753dbe1.sink)) {
    var_d9dc85da8753dbe1.sink delete();
    var_d9dc85da8753dbe1.var_52e85675780fd852 setscriptablepartstate("effects", "none");
    scriptable::function_ecfda6e42bbe0ddc(&namespace_b57d3f6e99f615fe::function_df74413d53562f6f);
  }
}

function private function_d80c6bb9dcef2a11(var_1b497e7ce34254ff, var_531fa9a65e9536db) {
  if(zm_save::function_fcccc3d2a616b1c7()) {
    zm_save::function_1f44a48caae2acbf();
    melted_mannequins = utility::callsharedfunc(#"zombie", #"hash_ed0f5b9f2833fd0d") ?? [];
    level.melted_mannequins = melted_mannequins;
  }

  if(!isDefined(level.melted_mannequins)) {
    level.melted_mannequins = [];
  }

  foreach(Mannequin in var_1b497e7ce34254ff) {
    Mannequin.id = int(Mannequin.targetname);
    Mannequin.var_531fa9a65e9536db = var_531fa9a65e9536db;
    Mannequin setscriptablepartstate("model", var_531fa9a65e9536db ? "pristine" : "burned");

    if(arraycontains(level.melted_mannequins, Mannequin.id)) {
      if(var_531fa9a65e9536db) {
        Mannequin setscriptablepartstate("effects", "melting");
        continue;
      }

      Mannequin setscriptablepartstate("effects", "melted");
    }
  }

  return var_1b497e7ce34254ff;
}

function private function_9e2cf961b20ecfd0() {
  utility::flag_wait(#"hash_4c9e49f806068ca9");
  var_d9dc85da8753dbe1 = level.var_f65c2466da709f8.var_1e5d963acb8a335e;
  var_1b497e7ce34254ff = var_d9dc85da8753dbe1.var_e753dafe63961097;
  var_1d889a48d1b26017 = utility::callsharedfunc(#"zombie", #"hash_2f99f14e1392a3ab") ?? randomint(10);
  var_1b497e7ce34254ff = utility::function_40662075b6c8798c(var_1b497e7ce34254ff, var_1d889a48d1b26017);

  for(i = 0; i < var_1b497e7ce34254ff.size; i++) {
    var_804d0e7e04a2734c = var_1b497e7ce34254ff[i] getscriptablepartstate("effects");

    if(var_804d0e7e04a2734c != "melted" && var_804d0e7e04a2734c != "melting") {
      var_1b497e7ce34254ff[i].var_cdbf86857f90b63b = 1;
      var_d9dc85da8753dbe1.var_59abac7fc5ba5112 = var_1b497e7ce34254ff[i];
      function_80081afa6e2ec6a3(var_1b497e7ce34254ff[i].origin, var_1b497e7ce34254ff[i].angles);
      utility::flag_set("ww_part_core_setup");
      return;
    }
  }

  function_591a2574e03cc020(var_1b497e7ce34254ff[0]);
}

function private function_5c9900f3adcaeb97(instance, part, state, player, bautouse, usestring) {
  if(!instance.var_531fa9a65e9536db || !isDefined(player.var_7c67ffa2457cf1ee) || !arraycontains(["sat_zm_mantis_ww_mannequin_01", "sat_zm_mantis_ww_mannequin_02", "sat_zm_mantis_ww_mannequin_03", "sat_zm_mantis_ww_mannequin_04"], instance.type)) {
    return;
  }

  if(player.var_7c67ffa2457cf1ee > 0 && instance getscriptablepartstate("effects") == "base") {
    player.var_7c67ffa2457cf1ee--;
    zm_quest::function_b57dfe9625966b0b(#"mantis_instruments", 0, #"sat_zm_quest_mantis_wwq_acid", player.var_7c67ffa2457cf1ee + 2, 1, player);
    zm_quest::function_4eefe6de31f5ddab(#"hash_14b84c237e411165", #"hash_23c57b64f11e763f", player.var_7c67ffa2457cf1ee);
    playsoundatpos(instance.origin, "evt_zm_mantis_wwq_sulfur_pour");
    instance setscriptablepartstate("effects", "melting");
    instance notify(#"ww_quest_step_3_mannequin_melted");
    level.melted_mannequins = arraycombineunique(level.melted_mannequins, [instance.id]);

    if(level.melted_mannequins.size == 1) {
      thread function_60949800ac6c4ab5(instance.origin);
    }

    var_cf55322922c2ae56 = undefined;

    foreach(Mannequin in level.var_f65c2466da709f8.var_1e5d963acb8a335e.var_e753dafe63961097) {
      if(Mannequin.id == instance.id) {
        var_cf55322922c2ae56 = Mannequin;
        Mannequin setscriptablepartstate("effects", "melted");

        if(Mannequin.var_cdbf86857f90b63b) {
          function_591a2574e03cc020(Mannequin);
          continue;
        }

        spawn_item(Mannequin);
      }
    }

    if(level.melted_mannequins.size == 12 && isDefined(level.var_f65c2466da709f8.var_1e5d963acb8a335e.var_52e85675780fd852)) {
      level.var_f65c2466da709f8.var_1e5d963acb8a335e.sink delete();
      level.var_f65c2466da709f8.var_1e5d963acb8a335e.var_52e85675780fd852 setscriptablepartstate("effects", "none");
      scriptable::function_ecfda6e42bbe0ddc(&namespace_b57d3f6e99f615fe::function_df74413d53562f6f);
      thread function_f2292d21afc841d1(var_cf55322922c2ae56);
    }
  }
}

function private function_591a2574e03cc020(Mannequin) {
  level.var_f65c2466da709f8.var_1e5d963acb8a335e.var_11f947e28dc97f68 = zm_quest::function_ad467a9e3a104c8e(Mannequin.origin + (0, 0, 15), Mannequin.angles, %"hash_b6f1df2ce25b654");
}

function private spawn_item(Mannequin) {
  var_58a31def5c6857cf = getscriptbundle(%"itemspawnentry:zm_t10_item_essence_small_200");
  spawnoptions = common_item::function_bc5ff2958b71a708(Mannequin.origin + (0, 0, 15), Mannequin.angles);
  spawnoptions.var_fd47e835523b473f = 1;
  spawnoptions.critical = 1;
  var_7e03606c14a6558a = common_item::function_61c2c0251e742ffd(var_58a31def5c6857cf, 200, spawnoptions);
  var_7e03606c14a6558a setscriptablepartstate(var_7e03606c14a6558a.type, "visible_no_obst");
  return var_7e03606c14a6558a;
}

function private function_f2292d21afc841d1(Mannequin) {
  level waittill(#"timetravel_done");
  level.var_f65c2466da709f8.var_1e5d963acb8a335e.var_13de1fd6e62e8739 = namespace_9d8e359c3b1041e5::droppowerupsharedfunc("free_perk", Mannequin.origin + (0, 0, 30), -1);
  level callback::add("pre_timetravel_done", &function_fb6323982036c166);
}

function private function_fb6323982036c166(params) {
  if(isDefined(level.var_f65c2466da709f8.var_1e5d963acb8a335e.var_13de1fd6e62e8739)) {
    level.var_f65c2466da709f8.var_1e5d963acb8a335e.var_13de1fd6e62e8739 powerups::powerup_delete();
  }

  level callback::remove("pre_timetravel_done", &function_fb6323982036c166);
}

function private function_f9b91f79e464401b(params) {
  if(params.scriptable != level.var_f65c2466da709f8.var_1e5d963acb8a335e.var_11f947e28dc97f68) {
    return;
  }

  zm_quest::function_55fa563df88a2834(#"hash_14b84c237e411165", #"sat_zm_quest_mantis_wwq_core", 1, self);
  utility::flag_set("ww_part_core_picked_up");
  function_e9bc2b2ea432686c();
  level thread battlechatter_mp::trysaylocalsound(params.player, #"hash_5212ed7ec42f115a");
}

function private function_80081afa6e2ec6a3(location, angles) {
  if(!isDefined(level.var_f65c2466da709f8.var_1e5d963acb8a335e.hint)) {
    var_8bef195d99a98568 = spawnscriptable("sat_zm_mantis_ww_part_core", location + (0, 0, 15));
    var_8bef195d99a98568 setscriptablepartstate(var_8bef195d99a98568.type, "hint");
    thread namespace_a7211835085600d5::function_d5a2c6e5a0e2040e(var_8bef195d99a98568, "mantis_item_hint_light_hammer", "mantis_item_hint_medium_hammer");
    level.var_f65c2466da709f8.var_1e5d963acb8a335e.hint = var_8bef195d99a98568;
  }
}

function private function_e9bc2b2ea432686c() {
  if(isDefined(level.var_f65c2466da709f8.var_1e5d963acb8a335e.hint)) {
    level.var_f65c2466da709f8.var_1e5d963acb8a335e.hint freescriptable();
    level.var_f65c2466da709f8.var_1e5d963acb8a335e.hint = undefined;
  }
}

function private function_60949800ac6c4ab5(location) {
  utility::flag_waitopen_all_array(["mantis_vo_twins_banter_active", "end_of_round_vo_playing"]);
  utility::flag_set("mantis_vo_twins_banter_active");
  var_e08e43086d97578a = randomint(2);

  if(var_e08e43086d97578a == 0) {
    playsoundatpos(location, "dx_zm_mawn_mntw_lvtw_mw3aplaca1ln1");
    wait 4;
    playsoundatpos(location, "dx_zm_mawn_mntw_detw_mw3aplaca1ln2");
    wait 4.5;
  } else {
    playsoundatpos(location, "dx_zm_mawn_mntw_detw_mw3aplaca2ln1");
    wait 6;
    playsoundatpos(location, "dx_zm_mawn_mntw_lvtw_mw3aplaca2ln2");
    wait 3.5;
  }

  utility::flag_clear("mantis_vo_twins_banter_active");
}

function function_bcdd8958faa3f63b() {
  if(zm_quest::function_81d3aa805b848ed8(#"hash_14b84c237e411165", #"hash_711abfae8818f88a")) {
    return false;
  }

  self endon(#"hash_2c4eefaf7e2b24b6");
  utility::flag_wait("ww_part_core_setup");
  var_d9dc85da8753dbe1 = level.var_f65c2466da709f8.var_1e5d963acb8a335e;
  var_20be87097c28c53b = undefined;

  foreach(Mannequin in var_d9dc85da8753dbe1.var_ef9c873f75d839be) {
    Mannequin setscriptablepartstate("interaction", "interaction_hint");
    Mannequin thread function_54f4b81f6f149bb1();

    if(Mannequin.id == var_d9dc85da8753dbe1.var_59abac7fc5ba5112.id) {
      var_20be87097c28c53b = Mannequin;
    }
  }

  while(!utility::flag("ww_part_core_picked_up")) {
    if(isDefined(var_d9dc85da8753dbe1.var_11f947e28dc97f68)) {
      thread zm_quest::update_guidance(undefined, #"hash_4670d9548e1da722", #"hash_7616365d9aa4e370", 1);
      namespace_a7211835085600d5::function_a68f63eef3fbdba7(#"hash_4670d9548e1da722", var_d9dc85da8753dbe1.var_11f947e28dc97f68.origin, "wwq_mark_hammer", 30, 1, {
        #var_b8acd07eb7e38c4e: {
          #future: #"hash_13c1630bcde247b6", #past: #"hash_5d0e2eca82d48d3d"}, #var_7be076c9078045aa: #"hash_7616365d9aa4e370"});
      utility::flag_wait("ww_part_core_picked_up");
    } else if(namespace_b57d3f6e99f615fe::function_2bad0ababb88dbd9()) {
      thread zm_quest::update_guidance(undefined, #"hash_4670d9548e1da722", #"hash_7616375d9aa4e523", 1);
      namespace_a7211835085600d5::function_a68f63eef3fbdba7(#"hash_4670d9548e1da722", var_20be87097c28c53b.origin, "wwq_mark_mannequin", 100, 1, {
        #var_b8acd07eb7e38c4e: {
          #future: #"hash_13c1630bcde247b6", #past: #"hash_5d0e2eca82d48d3d"}, #var_7be076c9078045aa: #"hash_7616375d9aa4e523"});
      utility::waittill_any_ents_return_params(var_20be87097c28c53b, "ww_quest_step_3_mannequin_melted", level, "players_cannot_melt");
    } else {
      thread zm_quest::update_guidance(undefined, #"hash_4670d9548e1da722", #"hash_76163c5d9aa4eda2", 1);
      namespace_a7211835085600d5::function_a68f63eef3fbdba7(#"hash_4670d9548e1da722", var_d9dc85da8753dbe1.sink.origin, "wwq_mark_sink", 30, 1, {
        #var_b8acd07eb7e38c4e: {
          #future: #"hash_13c1630bcde247b6", #past: #"hash_5d0e2eca82d48d3d"}, #var_7be076c9078045aa: #"hash_76163c5d9aa4eda2"});
      utility::waittill_any_ents_return_params(level, "player_refilled_acid_vial", level, "players_can_melt");
    }

    namespace_a7211835085600d5::function_db4d51a2aeb2492a(#"hash_4670d9548e1da722");
    waitframe();
  }

  namespace_a7211835085600d5::function_db4d51a2aeb2492a(#"hash_4670d9548e1da722");
  return true;
}

function private function_54f4b81f6f149bb1() {
  self notify(#"hash_8e837a5bf7ae5046");
  self endon(#"hash_8e837a5bf7ae5046");
  level endon(#"game_ended");

  while(true) {
    var_305ee3b31cb6baf3 = 0;

    foreach(player in level.players) {
      if(!player namespace_b57d3f6e99f615fe::function_f167bbe7c6c0876a()) {
        self disablescriptableplayeruse(player);
        continue;
      }

      self enablescriptableplayeruse(player);
      var_305ee3b31cb6baf3++;
    }

    if(var_305ee3b31cb6baf3 == 0) {
      level notify(#"players_cannot_melt");
    } else {
      level notify(#"players_can_melt");
    }

    wait 1;
  }
}