/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5c5e5032f1170bc6.gsc
**********************************************/

#using script_35efc59124dbb5db;
#using script_3ee737e622a49ddb;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\battlechatter_mp;
#using scripts\mp\loot\common_item;

#namespace namespace_2a9676437b2f197b;

function init() {
  level callback::add(#"player_connect", &on_player_connect);
  data = {
    #var_5aeac48fc66a9173: undefined, #var_3d34bc001775ed61: 0, #var_24e2171da1a27d84: [destructible::function_a6a7be5792dac66d("clean::sat_destructible_wall_mantis_01")[0], destructible::function_a6a7be5792dac66d("clean::sat_destructible_wall_mantis_02")[0], destructible::function_a6a7be5792dac66d("clean::sat_destructible_wall_mantis_03")[0]], #var_3c2deedba643d73: [destructible::function_a6a7be5792dac66d("sat_destructible_wall_mantis_01_hardened")[0], destructible::function_a6a7be5792dac66d("sat_destructible_wall_mantis_02_hardened")[0], destructible::function_a6a7be5792dac66d("sat_destructible_wall_mantis_03_hardened")[0]], #var_5aaba4a89d246ffd: utility::getStructArray("ww_quest_step_1_spawn_node_ichor", "script_noteworthy"), #var_b3daf67a5a5ba863: utility::getStructArray("ww_quest_step_1_spawn_node", "script_noteworthy"), #var_11f947e28dc97f68: undefined
  };
  level.var_f65c2466da709f8.var_1e5d943acb8a2ef8 = data;
  function_4624492893e304a(data.var_24e2171da1a27d84);
  function_dfacf9194361f759(data.var_3c2deedba643d73, data.var_5aaba4a89d246ffd);
  utility::flag_set(#"hash_d6d4f73ab7728d02");
}

function private on_player_connect(params) {
  callback::add("quest_item_used", &function_f9b91f79e464401b);
}

function execute(skipped, var_e4988207ae5366a6) {
  function_b383cba9a674761e();
  function_38ac8fa3bff07172();

  if(skipped || var_e4988207ae5366a6) {
    return;
  }

  utility::flag_wait("ww_part_stock_picked_up");
}

function cleanup(skipped, var_e4988207ae5366a6) {
  zm_quest::function_b57dfe9625966b0b(#"hash_14b84c237e411165", 0, #"sat_zm_quest_mantis_wwq_stock", 1, 1);
}

function private function_4624492893e304a(walls) {
  foreach(wall in walls) {
    wall destructible::function_12e4a9779677a8b8("destructible_destruction", {
      #execute: &function_7d37f4492eaf497c
    });
  }
}

function private function_dfacf9194361f759(walls, var_5aaba4a89d246ffd) {
  foreach(wall in walls) {
    foreach(var_5bddfe726e51757c in var_5aaba4a89d246ffd) {
      if(wall.targetname == var_5bddfe726e51757c.targetname) {
        wall.var_50d1bc4f011aaa0f = utility::spawn_model("sat_zm_ichor_wall_" + wall.targetname, var_5bddfe726e51757c.origin, var_5bddfe726e51757c.angles);
      }
    }
  }
}

function private function_b383cba9a674761e() {
  foreach(wall in level.var_f65c2466da709f8.var_1e5d943acb8a2ef8.var_24e2171da1a27d84) {
    var_bbc27118092e0508 = 0;

    switch (wall.script_noteworthy) {
      case #"hash_ee66e54b8d9dfe44":
        var_bbc27118092e0508 = zm_quest::function_73720cdf21c3cfd7(#"hash_14b84c237e411165", #"hash_abe60d153e917a59");
        break;
      case #"hash_ee66e84b8d9e02fd":
        var_bbc27118092e0508 = zm_quest::function_73720cdf21c3cfd7(#"hash_14b84c237e411165", #"hash_481dffe8a30f6520");
        break;
      case #"hash_ee66e74b8d9e016a":
        var_bbc27118092e0508 = zm_quest::function_73720cdf21c3cfd7(#"hash_14b84c237e411165", #"hash_8e88f59d5db46613");
        break;
    }

    if(var_bbc27118092e0508) {
      level.var_f65c2466da709f8.var_1e5d943acb8a2ef8.var_3d34bc001775ed61++;
      level.var_f65c2466da709f8.var_1e5d943acb8a2ef8.var_4cbb26d6e2e585be = 1;
      wall destructible::destroy();
    }
  }
}

function private function_81401fc764e272d4(var_240864092b915b8e) {
  switch (var_240864092b915b8e) {
    case #"hash_ee66e54b8d9dfe44":
      zm_quest::function_4eefe6de31f5ddab(#"hash_14b84c237e411165", #"hash_abe60d153e917a59", 1);
      break;
    case #"hash_ee66e84b8d9e02fd":
      zm_quest::function_4eefe6de31f5ddab(#"hash_14b84c237e411165", #"hash_481dffe8a30f6520", 1);
      break;
    case #"hash_ee66e74b8d9e016a":
      zm_quest::function_4eefe6de31f5ddab(#"hash_14b84c237e411165", #"hash_8e88f59d5db46613", 1);
      break;
  }
}

function private function_7d37f4492eaf497c(params) {
  var_d9dc85da8753dbe1 = level.var_f65c2466da709f8.var_1e5d943acb8a2ef8;
  var_240864092b915b8e = self.script_noteworthy;

  foreach(var_d45383eb0d1017b2 in level.var_f65c2466da709f8.var_1e5d943acb8a2ef8.var_3c2deedba643d73) {
    if(var_d45383eb0d1017b2.script_noteworthy == var_240864092b915b8e) {
      var_d45383eb0d1017b2 destructible::destroy();

      if(isDefined(var_d45383eb0d1017b2.item)) {
        var_d45383eb0d1017b2.item setscriptablepartstate(var_d45383eb0d1017b2.item.type, "visible");
      }

      if(isDefined(var_d45383eb0d1017b2.var_50d1bc4f011aaa0f)) {
        var_d45383eb0d1017b2.var_50d1bc4f011aaa0f delete();
      }
    }
  }

  if(var_240864092b915b8e == var_d9dc85da8753dbe1.var_5aeac48fc66a9173) {
    utility::flag_set("ww_wall_destroyed");
  }

  function_81401fc764e272d4(var_240864092b915b8e);
  var_d9dc85da8753dbe1.var_3d34bc001775ed61++;

  if(!var_d9dc85da8753dbe1.var_4cbb26d6e2e585be && var_d9dc85da8753dbe1.var_3d34bc001775ed61 == 1) {
    thread function_ebcbd93731474cf7(self.origin);
  }
}

function private function_38ac8fa3bff07172() {
  utility::flag_wait(#"hash_d6d4f73ab7728d02");
  var_d9dc85da8753dbe1 = level.var_f65c2466da709f8.var_1e5d943acb8a2ef8;
  var_b3daf67a5a5ba863 = arraysort(var_d9dc85da8753dbe1.var_b3daf67a5a5ba863, undefined, &namespace_a7211835085600d5::function_47c84fef8317b8f1);
  var_1d889a48d1b26017 = utility::callsharedfunc(#"zombie", #"hash_2f99f14e1392a3ab") ?? randomint(10);
  var_5815866890b8810a = var_1d889a48d1b26017 % var_b3daf67a5a5ba863.size;

  for(i = 0; i < var_b3daf67a5a5ba863.size; i++) {
    origin = var_b3daf67a5a5ba863[i].origin;
    angles = var_b3daf67a5a5ba863[i].angles;
    wall = function_b21056d585c710d(var_d9dc85da8753dbe1.var_3c2deedba643d73, origin);

    if(i == var_5815866890b8810a) {
      item = zm_quest::function_ad467a9e3a104c8e(origin, angles, getscriptbundle(%"hash_7c5f3d4608ece083"));

      if(!wall destructible::is_destroyed()) {
        item setscriptablepartstate(item.type, "hint");
      }

      thread namespace_a7211835085600d5::function_d5a2c6e5a0e2040e(item, "mantis_item_hint_light_stock", "mantis_item_hint_medium_stock");
      var_d9dc85da8753dbe1.var_11f947e28dc97f68 = item;
      var_d9dc85da8753dbe1.var_5aeac48fc66a9173 = wall.script_noteworthy;
    } else if(!wall destructible::is_destroyed()) {
      spawnoptions = common_item::function_bc5ff2958b71a708(origin, angles);
      spawnoptions.var_fd47e835523b473f = 1;
      spawnoptions.critical = 1;
      item = common_item::function_61c2c0251e742ffd(%"itemspawnentry:zm_t10_item_essence_small_200", 200, spawnoptions);
      item setscriptablepartstate(item.type, "hidden");
    }

    wall.item = item;
    wall.var_1a3910644f73b74d = origin - wall.origin;
  }
}

function private function_a18d1bca3a6b9ce3(wall) {
  var_d9dc85da8753dbe1 = level.var_f65c2466da709f8.var_1e5d943acb8a2ef8;
  var_24e2171da1a27d84 = var_d9dc85da8753dbe1.var_24e2171da1a27d84;
  var_3c2deedba643d73 = var_d9dc85da8753dbe1.var_3c2deedba643d73;
  var_cd5ce912cef1f5f2 = arraycontains(var_24e2171da1a27d84, wall) ? var_3c2deedba643d73 : var_24e2171da1a27d84;

  foreach(var_6f3c10a9945acd27 in var_cd5ce912cef1f5f2) {
    if(wall.script_noteworthy == var_6f3c10a9945acd27.script_noteworthy) {
      return var_6f3c10a9945acd27;
    }
  }
}

function private function_f9b91f79e464401b(params) {
  if(params.scriptable != level.var_f65c2466da709f8.var_1e5d943acb8a2ef8.var_11f947e28dc97f68) {
    return;
  }

  zm_quest::function_55fa563df88a2834(#"hash_14b84c237e411165", #"sat_zm_quest_mantis_wwq_stock", 1, self);
  utility::flag_set("ww_part_stock_picked_up");
  level thread battlechatter_mp::trysaylocalsound(params.player, #"bc_flavor_player_positive");
}

function private function_ebcbd93731474cf7(location) {
  utility::flag_waitopen("mantis_vo_twins_banter_active");
  utility::flag_set("mantis_vo_twins_banter_active");
  var_e08e43086d97578a = randomint(2);

  if(var_e08e43086d97578a == 0) {
    playsoundatpos(location, "dx_zm_mawn_mntw_lvtw_mw1brkwla1ln1");
    wait 3;
    playsoundatpos(location, "dx_zm_mawn_mntw_detw_mw1brkwla1ln2");
    wait 4;
  } else {
    playsoundatpos(location, "dx_zm_mawn_mntw_detw_mw1brkwla2ln1");
    wait 5;
    playsoundatpos(location, "dx_zm_mawn_mntw_lvtw_mw1brkwla2ln2");
    wait 4;
  }

  utility::flag_clear("mantis_vo_twins_banter_active");
}

function function_bcdd8958faa3f63b() {
  if(zm_quest::function_81d3aa805b848ed8(#"hash_14b84c237e411165", #"hash_d1f2694a69086659")) {
    return false;
  }

  self endon(#"hash_2c4eefaf7e2b24b6");
  var_d9dc85da8753dbe1 = level.var_f65c2466da709f8.var_1e5d943acb8a2ef8;

  foreach(var_d3178170d1e8301f in var_d9dc85da8753dbe1.var_24e2171da1a27d84) {
    if(var_d3178170d1e8301f.script_noteworthy == var_d9dc85da8753dbe1.var_5aeac48fc66a9173) {
      var_98fcdea006a5796c = function_a18d1bca3a6b9ce3(var_d3178170d1e8301f);
      var_55a9906de07b1c67 = isDefined(var_98fcdea006a5796c.var_1a3910644f73b74d) ? var_d3178170d1e8301f.origin + var_98fcdea006a5796c.var_1a3910644f73b74d : var_d3178170d1e8301f.origin;
      thread zm_quest::update_guidance(undefined, #"hash_4670d9548e1da722", #"hash_c2883441cd054c54", 1);
      namespace_a7211835085600d5::function_a68f63eef3fbdba7(#"hash_4670d9548e1da722", var_55a9906de07b1c67, "wwq_mark_breakable_wall", 5, 1, {
        #var_b8acd07eb7e38c4e: {
          #future: #"hash_13c1630bcde247b6", #past: #"hash_5d0e2eca82d48d3d"}, #var_7be076c9078045aa: #"hash_c2883441cd054c54"});
      utility::flag_wait("ww_wall_destroyed");
    }
  }

  namespace_a7211835085600d5::function_db4d51a2aeb2492a(#"hash_4670d9548e1da722");

  if(isDefined(var_d9dc85da8753dbe1.var_11f947e28dc97f68)) {
    thread zm_quest::update_guidance(undefined, #"hash_4670d9548e1da722", #"hash_c2883741cd05516d", 1);
    namespace_a7211835085600d5::function_a68f63eef3fbdba7(#"hash_4670d9548e1da722", var_d9dc85da8753dbe1.var_11f947e28dc97f68.origin, "wwq_mark_stock", 10, 1, {
      #var_b8acd07eb7e38c4e: {
        #future: #"hash_13c1630bcde247b6", #past: #"hash_5d0e2eca82d48d3d"}, #var_7be076c9078045aa: #"hash_c2883741cd05516d"});
    utility::flag_wait("ww_part_stock_picked_up");
  }

  namespace_a7211835085600d5::function_db4d51a2aeb2492a(#"hash_4670d9548e1da722");
  return true;
}