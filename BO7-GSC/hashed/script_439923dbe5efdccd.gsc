/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_439923dbe5efdccd.gsc
**********************************************/

#using script_14d76aa023628152;
#using script_16ea1b94f0f381b3;
#using scripts\mp\common\perks\zombie\zombie_perks.gsc;
#using scripts\mp\interaction.gsc;
#using scripts\mp\ob\jailbreak_machine.gsc;
#using scripts\mp\currency.gsc;
#using scripts\mp\pack_a_punch.gsc;
#using script_9b5f893c39bde3a;
#using scripts\common\ai\ai_spawn_director;
#using scripts\common\devgui;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\common\vehicle_spawn;
#using scripts\mp\armor;
#using scripts\mp\bots\bots_debug;
#using scripts\mp\equipment;
#using scripts\mp\loot\common_item;
#using scripts\mp\loot\common_item_weapon;
#using scripts\mp\operator;
#using scripts\mp\radiation;
#using scripts\mp\supers;

#namespace namespace_b8d72de9b59ab016;

function init() {
  if(getbuildversion() == "SHIP") {
    return;
  }

  level thread function_60251d3506f7495();

  level thread function_34ef55ae0b095247();
  level thread function_67678b2f7f957859();
  level thread function_9fdc20133b0544ab();

  level thread function_e02851a347aacb55();
}

function private function_34ef55ae0b095247() {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  killstreaks = function_d587e5aeac731cc();

  for(i = 0; i < killstreaks.size; i++) {
    itembundle = getscriptbundle(killstreaks[i]);
    name = debugtranslatestring(itembundle.ref);
    assetname = getxhashsourcename(killstreaks[i]);
    devgui::function_cd4e263c1f3018ae(name, "<dev string:x37>" + assetname, &function_1cc7e320c1c6fdf, undefined, i + 1);
  }

  devgui::function_77df7fe7dd273e10();
}

function private function_67678b2f7f957859() {
  level waittill(#"hash_e1e9cc3708ec052d");
  devgui::function_9082edeb5db93280("<dev string:x48>");

  foreach(superdata in level.superglobals.staticsuperdata) {
    devgui::add_devgui_command(superdata.ref, "<dev string:x60>" + superdata.ref);
  }

  devgui::function_77df7fe7dd273e10();
}

function private function_9fdc20133b0544ab() {
  devgui::function_9082edeb5db93280("<dev string:x7e>");

  foreach(skillref, var_e21c841510c61e3c in level.var_5ff959d4abc65644) {
    foreach(tier, skillbundle in var_e21c841510c61e3c) {
      var_e5cfb0667f6d0934 = getxhashsourcename(skillref);
      devgui::add_devgui_command(var_e5cfb0667f6d0934 + "<dev string:x93>" + tier, "<dev string:x9a>" + var_e5cfb0667f6d0934 + "<dev string:xba>" + tier);
    }
  }

  devgui::function_77df7fe7dd273e10();
}

function private function_e02851a347aacb55() {
  level utility::flag_wait("vehicle_init_done");
  var_225c423c7fe2f699 = "veh_" + tolower(getprojectname());
  devgui::function_9082edeb5db93280("OB/Vehicles/");

  foreach(vehicleref in utility::alphabetize(vehicle::function_75acd2d48a8f3605(0))) {
    data = vehicle::get_data(vehicleref);

    if(!isDefined(data)) {
      continue;
    }

    if(!isstartstr(data.ref, var_225c423c7fe2f699)) {
      continue;
    }

    devgui::add_devgui_command(function_ed1ffa101598d7b6(data) + vehicleref, "setsv cheat_spawn_ob_vehicle " + vehicleref);
  }

  devgui::function_77df7fe7dd273e10();
}

function private function_ed1ffa101598d7b6(vehicledata) {
  category = "Land Vehicles/";

  if(vehicledata.canfly) {
    category = "Air Vehicles/";
  } else if(vehicledata.isboat) {
    category = "Water Vehicles/";
  } else if(vehicledata.istank) {
    category = "Tank Vehicles/";
  }

  return category;
}

function function_1b37392eee01f859() {}

function private function_9f267c79590e71b2(player) {
  if(!isPlayer(player)) {
    return;
  }

  if(player.inlaststand || !isalive(player)) {
    return;
  }

  if(player isreloading() || player isgestureplaying()) {
    return;
  }

  if(isDefined(self.var_58c716ea2bcfef26)) {
    function_a609520d9907524c(player, self.var_58c716ea2bcfef26);
  }

  self delete();
}

function private function_60251d3506f7495() {
  var_d14e5a0d68e83b5b = [];

  while(true) {
    if(!isDefined(level.players)) {
      waitframe();
      continue;
    }

    var_aaf458f9e5eadff4 = level.players;
    var_e86be276c7687a73 = getDvar(@ "hash_6680968c4b8d69c3");

    if(var_e86be276c7687a73) {
      foreach(player in level.players) {
        if(player.name == var_e86be276c7687a73) {
          var_aaf458f9e5eadff4 = [player];
          break;
        }
      }
    }

    var_79ab9254f57009f0 = function_d736a179632efa58();

    if(var_79ab9254f57009f0.size == 0) {
      waitframe();
      continue;
    }

    if(var_79ab9254f57009f0[#"power_lvl"]) {
      thread function_c16cf39e34938c34(var_aaf458f9e5eadff4, var_79ab9254f57009f0[#"power_lvl"]);
    }

    if(var_79ab9254f57009f0[#"hash_a66ff6928e3c303a"]) {
      thread function_d0299008c7fa43a0(var_aaf458f9e5eadff4, var_79ab9254f57009f0[#"hash_a66ff6928e3c303a"], var_d14e5a0d68e83b5b);
    }

    if(var_79ab9254f57009f0[#"hash_6afc49a1cec163b"]) {
      function_c1add2d6bd64174d(var_d14e5a0d68e83b5b);
    }

    if(var_79ab9254f57009f0[#"cash_amount"]) {
      thread function_a0d769e1d05c9934(var_aaf458f9e5eadff4, var_79ab9254f57009f0[#"cash_amount"]);
    }

    if(var_79ab9254f57009f0[#"give_weapon"]) {
      thread function_a096d379a6a5ca3f(var_aaf458f9e5eadff4, var_79ab9254f57009f0[#"give_weapon"]);
    }

    if(var_79ab9254f57009f0[#"hash_797ba09a0de5dd61"]) {
      thread function_2c7731457d44d43f(var_aaf458f9e5eadff4, var_79ab9254f57009f0[#"hash_797ba09a0de5dd61"]);
    }

    if(var_79ab9254f57009f0[#"give_equipment"]) {
      thread function_b813ad6cbb43d701(var_aaf458f9e5eadff4, var_79ab9254f57009f0[#"give_equipment"]);
    }

    if(var_79ab9254f57009f0[#"hash_9d6092753e37ec8b"]) {
      thread function_1b35ecc31781d1e9(var_aaf458f9e5eadff4, var_79ab9254f57009f0[#"hash_9d6092753e37ec8b"]);
    }

    if(var_79ab9254f57009f0[#"hash_4ef2258e31d0c8b0"]) {
      thread function_7dfa8478ea57bde2(var_aaf458f9e5eadff4, var_79ab9254f57009f0[#"hash_4ef2258e31d0c8b0"]);
    }

    if(var_79ab9254f57009f0[#"hash_9f5de7edf6d01403"]) {
      thread function_f7766136e7d696a3(var_aaf458f9e5eadff4, var_79ab9254f57009f0[#"hash_9f5de7edf6d01403"]);
    }

    if(var_79ab9254f57009f0[#"hash_18364d8c53f708ad"]) {
      thread function_585fb0378ba1d4b3(var_aaf458f9e5eadff4, var_79ab9254f57009f0[#"hash_18364d8c53f708ad"]);
    }

    if(var_79ab9254f57009f0[#"hash_e9eae57a960e47ae"]) {
      thread function_b9645af39a7fde45(var_aaf458f9e5eadff4, var_79ab9254f57009f0[#"hash_e9eae57a960e47ae"]);
    }

    if(var_79ab9254f57009f0[#"hash_aa647e32380c224e"]) {
      thread function_e0a5c928e184774f(var_aaf458f9e5eadff4);
    }

    if(var_79ab9254f57009f0[#"hash_537167eedece0a25"]) {
      thread function_9175b4097a431dd2(var_aaf458f9e5eadff4);
    }

    if(var_79ab9254f57009f0[#"hash_cd66d72fee7e90ad"]) {
      thread function_daf1d8785701c7bc(var_aaf458f9e5eadff4, var_79ab9254f57009f0[#"hash_cd66d72fee7e90ad"]);
    }

    if(var_79ab9254f57009f0[#"ai_type"]) {
      thread function_b86b23fd49d5c3ea(var_aaf458f9e5eadff4, var_79ab9254f57009f0[#"ai_type"]);
    }

    if(var_79ab9254f57009f0[#"difficulty"]) {
      thread function_b6f6451608f790a1(var_aaf458f9e5eadff4, var_79ab9254f57009f0[#"difficulty"]);
    }

    if(var_79ab9254f57009f0[#"hash_eb8e33368de862ce"]) {
      function_389ee279ffa78ada();
    }

    if(var_79ab9254f57009f0[#"hash_b1dd3b7142a5faaf"]) {
      function_44bfecdac1f8d979();
    }

    if(var_79ab9254f57009f0[#"hash_de2337ffc19a4d09"]) {
      function_b381456ded2c4eff();
    }

    if(var_79ab9254f57009f0[#"hash_de6e9379c5fe6287"]) {
      thread function_b4804aa00f9bba81(var_aaf458f9e5eadff4, var_79ab9254f57009f0[#"hash_de6e9379c5fe6287"]);
    }

    if(var_79ab9254f57009f0[#"hash_c7d4c712027a1d81"]) {
      function_8bf51d00a6f21058(var_aaf458f9e5eadff4, var_79ab9254f57009f0[#"hash_c7d4c712027a1d81"], 1);
    }

    if(var_79ab9254f57009f0[#"hash_71785889d6edd6ed"]) {
      function_8bf51d00a6f21058(var_aaf458f9e5eadff4, var_79ab9254f57009f0[#"hash_71785889d6edd6ed"], 2);
    }

    if(var_79ab9254f57009f0[#"hash_cf2d24fc4aa521f9"]) {
      function_8bf51d00a6f21058(var_aaf458f9e5eadff4, var_79ab9254f57009f0[#"hash_cf2d24fc4aa521f9"], 0);
    }

    if(var_79ab9254f57009f0[#"hash_e6e84f21736ca829"]) {
      function_8bf51d00a6f21058(var_aaf458f9e5eadff4, var_79ab9254f57009f0[#"hash_e6e84f21736ca829"], 3);
    }

    if(var_79ab9254f57009f0[#"hash_e561e7f75babee63"]) {
      thread function_8c1160501e63b16c(var_aaf458f9e5eadff4);
    }

    if(var_79ab9254f57009f0[#"hash_39fb0c4c0109e13a"]) {
      thread function_3587137dfdba620f(var_aaf458f9e5eadff4);
    }

    if(var_79ab9254f57009f0[#"hash_cfa0f30fd5db3225"]) {
      thread function_c333c51e1bb68234(var_aaf458f9e5eadff4);
    }

    waitframe();
  }
}

function private function_d736a179632efa58() {
  return [#"hash_cfa0f30fd5db3225": utility::function_53bb2e3fbe1dcc9e(@ "hash_245020556fef40d6", 0), #"hash_39fb0c4c0109e13a": utility::function_53bb2e3fbe1dcc9e(@ "hash_356b2a01344adb2d", 0), #"hash_e561e7f75babee63": utility::function_53bb2e3fbe1dcc9e(@ "hash_5993d9483f6472fc", 0), #"hash_e6e84f21736ca829": utility::consume_dvar(@ "hash_58d4875c039c2c1d", ""), #"hash_cf2d24fc4aa521f9": utility::consume_dvar(@ "hash_70855de2771befa", ""), #"hash_71785889d6edd6ed": utility::consume_dvar(@ "hash_9b2540eafa93219a", ""), #"hash_c7d4c712027a1d81": utility::consume_dvar(@ "hash_242a3260d860611e", ""), #"hash_de6e9379c5fe6287": utility::consume_dvar(@ "hash_58c65a855e58848a", ""), #"hash_de2337ffc19a4d09": utility::function_53bb2e3fbe1dcc9e(@ "hash_42c4d96f20c9f088", 0), #"hash_b1dd3b7142a5faaf": utility::function_53bb2e3fbe1dcc9e(@ "hash_f55c880f7c1feaaa", 0), #"hash_eb8e33368de862ce": utility::function_53bb2e3fbe1dcc9e(@ "hash_d43d9df4f7077b8f", 0), #"difficulty": utility::consume_dvar(@ "hash_3e2c81d9efbcdc6f", ""), #"ai_type": utility::consume_dvar(@ "hash_46f4229f30dc1316", ""), #"hash_cd66d72fee7e90ad": utility::consume_dvar(@ "hash_1409424c8c9fc5b8", ""), #"hash_537167eedece0a25": utility::function_53bb2e3fbe1dcc9e(@ "hash_32ce28977b6786e9", -1), #"hash_aa647e32380c224e": utility::function_53bb2e3fbe1dcc9e(@ "hash_c6520ab62e00f18a", -1), #"hash_e9eae57a960e47ae": utility::consume_dvar(@ "hash_48f50a96b43491d3", ""), #"hash_18364d8c53f708ad": utility::consume_dvar(@ "hash_a8be6f8118b2e28c", ""), #"hash_9f5de7edf6d01403": utility::consume_dvar(@ "hash_4f0ea476d9b6f422", ""), #"hash_4ef2258e31d0c8b0": utility::consume_dvar(@ "hash_5b7a4b7f1870c907", ""), #"hash_9d6092753e37ec8b": utility::consume_dvar(@ "cheat_give_killstreak", ""), #"give_equipment": utility::consume_dvar(@ "cheat_give_equipment", ""), #"hash_797ba09a0de5dd61": utility::consume_dvar(@ "hash_2c8caf10644e834", ""), #"give_weapon": utility::consume_dvar(@ "cheat_give_weapon", ""), #"cash_amount": utility::function_53bb2e3fbe1dcc9e(@ "hash_2ae4ec9bce607d9f", -1), #"hash_6afc49a1cec163b": utility::function_53bb2e3fbe1dcc9e(@ "hash_60a7c4fa4b51e27f", -1), #"hash_a66ff6928e3c303a": utility::function_53bb2e3fbe1dcc9e(@ "hash_e9161181da8e368d", -1), #"power_lvl": utility::function_53bb2e3fbe1dcc9e(@ "hash_89f5285b9abcc3b2", -1)];
}

function private function_389ee279ffa78ada() {
  if(utility::callsharedfunc(#"hash_ff1b49febccdd6b5", #"hash_1642b63b4618debb")) {
    function_840f0c0a650e5901(level.aether_storm.var_ddadcc992aaf985);
  }
}

function private function_44bfecdac1f8d979() {
  if(utility::callsharedfunc(#"hash_ff1b49febccdd6b5", #"hash_1642b63b4618debb")) {
    var_ecefd36efef8aed3 = level.aether_storm.radiation.radius;
    function_840f0c0a650e5901(var_ecefd36efef8aed3);
  }
}

function private function_b381456ded2c4eff() {
  if(!utility::callsharedfunc(#"hash_ff1b49febccdd6b5", #"hash_1642b63b4618debb")) {
    utility::callsharedfunc(#"hash_ff1b49febccdd6b5", #"hash_5fa67b2df42b2b18");
  }
}

function private function_840f0c0a650e5901(radius) {
  level.aether_storm.radiation radiation::destroy();
  level.aether_storm.radiation = radiation::create(level.aether_storm.starting_origin, radius, level.aether_storm.var_4174d31098d8b9f8, level.aether_storm.var_98273f946a00c9b5, 1);
  level.aether_storm.radiation radiation::function_1de5a68ddcf339aa(level.aether_storm.var_69e0a784e0cbf010);

  if(utility::issharedfuncdefined(#"hash_ff1b49febccdd6b5", #"hash_a1d2902514cb93e", 0)) {
    thread[[utility::getsharedfunc(#"hash_ff1b49febccdd6b5", #"hash_a1d2902514cb93e")]]();
  }

  if(utility::issharedfuncdefined(#"hash_ff1b49febccdd6b5", #"hash_b8c6224f358331f5", 0)) {
    thread[[utility::getsharedfunc(#"hash_ff1b49febccdd6b5", #"hash_b8c6224f358331f5")]]();
  }
}

function private function_c16cf39e34938c34(var_aaf458f9e5eadff4, LVL) {
  if(LVL > 3 || LVL < 1) {
    return;
  }

  foreach(var_614fea39bca8344f in var_aaf458f9e5eadff4) {
    function_a609520d9907524c(var_614fea39bca8344f, LVL);
    waitframe();
  }
}

function function_a609520d9907524c(player, LVL, wait_time) {
  if(isDefined(wait_time)) {
    wait wait_time;
  }

  function_8df311bd47b755b6(player, LVL);
  function_b648722fe0f69586(player, int(min(LVL + 1, 4)));
  function_98f432fe0062d71e(player);
  waitframe();
  function_2570e59d9c79e59c(player, LVL);
  function_9b14c4038991853e(player, LVL);

  if(getdvarint(@ "hash_cd4ab555eb22ea4", 1)) {
    function_f3a474424f076f7c(player, LVL);
  }
}

function private function_c1add2d6bd64174d(var_d14e5a0d68e83b5b) {
  foreach(var_6d592d80f3810e06 in var_d14e5a0d68e83b5b) {
    if(isent(var_6d592d80f3810e06)) {
      var_6d592d80f3810e06 delete();
    }
  }

  while(var_d14e5a0d68e83b5b.size) {
    var_d14e5a0d68e83b5b[var_d14e5a0d68e83b5b.size - 1] = undefined;
  }
}

function private function_d0299008c7fa43a0(var_aaf458f9e5eadff4, var_4f72d0363c24fc89, var_d14e5a0d68e83b5b) {
  self notify(#"hash_9dfd37d33071ca2d");
  self endon(#"hash_9dfd37d33071ca2d");

  if(var_4f72d0363c24fc89 > 3 || var_4f72d0363c24fc89 < 1) {
    return;
  }

  function_c1add2d6bd64174d(var_d14e5a0d68e83b5b);

  foreach(var_614fea39bca8344f in var_aaf458f9e5eadff4) {
    var_d14e5a0d68e83b5b[var_d14e5a0d68e83b5b.size] = function_724af64f22754d93(var_614fea39bca8344f, var_4f72d0363c24fc89);
  }
}

function private function_724af64f22754d93(player, var_58c716ea2bcfef26) {
  var_6d592d80f3810e06 = interaction::register_interact(player.origin, 128, &function_9f267c79590e71b2, &"jup_ob_objectives/interact_activate");
  var_6d592d80f3810e06.var_58c716ea2bcfef26 = var_58c716ea2bcfef26;
  return var_6d592d80f3810e06;
}

function private function_f3a474424f076f7c(player, LVL) {
  var_359cad62d73f79e5 = ["ob_jup_item_killstreak_sentrygun", "ob_jup_item_killstreak_cluster_spike", "ob_jup_item_killstreak_precision_airstrike", "ob_jup_item_killstreak_juggernaut", "ob_jup_item_killstreak_clusterstrike"];
  var_654aa29a00f7afa6 = ["ob_jup_item_weapon_pi_raygun", "ob_jup_item_weapon_la_plasmagun", "ob_jup_item_weapon_ar_dg2"];
  var_ab0e50a042eacab9 = ["ob_jup_item_ammomod_napalmburst", "ob_jup_item_ammomod_deadwire", "ob_jup_item_ammomod_cryofreeze", "ob_jup_item_ammomod_brainrot", "ob_jup_item_ammomod_shatterblast"];

  switch (LVL) {
    case 3:
      var_f0110ccab3f4a8a6 = ["ob_jup_item_gasmask_durable", "ob_jup_item_backpack_large", "ob_jup_item_revive_self_revive", utility::array_random(var_ab0e50a042eacab9), utility::array_random(var_359cad62d73f79e5), utility::array_random(var_359cad62d73f79e5), utility::array_random(var_654aa29a00f7afa6), "ob_jup_item_aether_crystal_3", "ob_jup_item_generic_valuable_turret_trap_circuit", "ob_jup_item_lethal_thermite", "ob_jup_item_lethal_thermite", "ob_jup_item_lethal_c4", "ob_jup_item_lethal_c4", "ob_jup_item_tactical_blackhole_bomb", "ob_jup_item_tactical_blackhole_bomb", "ob_jup_item_tactical_monkey_bomb", "ob_jup_item_tactical_monkey_bomb", "ob_jup_item_armor_plate", "ob_jup_item_armor_plate", "ob_jup_item_armor_plate", "ob_jup_item_armor_plate", "ob_jup_item_armor_plate", "ob_jup_item_armor_plate"];
      break;
    case 2:
      var_f0110ccab3f4a8a6 = ["ob_jup_item_gasmask", "ob_jup_item_backpack_medium", "ob_jup_item_revive_self_revive", utility::array_random(var_359cad62d73f79e5), "ob_jup_item_lethal_semtex", "ob_jup_item_lethal_semtex", utility::array_random(var_ab0e50a042eacab9), "ob_jup_item_tactical_blackhole_bomb", "ob_jup_item_tactical_monkey_bomb", "ob_jup_item_armor_plate", "ob_jup_item_armor_plate", "ob_jup_item_armor_plate", "ob_jup_item_armor_plate"];
      break;
    case 1:
      var_f0110ccab3f4a8a6 = ["ob_jup_item_gasmask", "ob_jup_item_revive_self_revive", utility::array_random(var_359cad62d73f79e5), "ob_jup_item_lethal_semtex", "ob_jup_item_lethal_semtex", "ob_jup_item_tactical_shockstick", "ob_jup_item_tactical_shockstick", "ob_jup_item_armor_plate", "ob_jup_item_armor_plate", "ob_jup_item_armor_plate"];
    default:
      var_f0110ccab3f4a8a6 = [];
      break;
  }

  foreach(item in var_f0110ccab3f4a8a6) {
    itembundle = getscriptbundle("itemspawnentry:" + item);

    if(isDefined(itembundle)) {
      common_item::function_a87dc047f584d2c7(itembundle, player.origin);
    }

    waitframe();
  }
}

function private function_9b14c4038991853e(player, LVL) {
  player endon(#"death_or_disconnect");
  player.platecarrierlevel = LVL;
  player.maxarmorhealth = player.platecarrierlevel * level.var_1bfbe247e8d32b1b;
  player armor::setarmorhealth(player.maxarmorhealth, 1);
}

function private function_8df311bd47b755b6(player, LVL) {
  foreach(player in level.players) {
    currentweapons = player getweaponslistall();

    foreach(weap in currentweapons) {
      pap_lvl = player pack_a_punch::get_pap_level(weap);

      if(player pack_a_punch::can_pap(weap) || pap_lvl == 3 && LVL < 3) {
        player pack_a_punch::pap_weapon(weap, LVL - 1);
      }
    }
  }
}

function private function_b648722fe0f69586(player, LVL) {
  currentweapons = player getweaponslistall();

  foreach(weap in currentweapons) {
    player item_weapon::function_40e1cbd0e1f47d1a(weap, LVL);
  }
}

function private function_2570e59d9c79e59c(player, var_543bf92c0a37d911) {
  perks = [];

  switch (var_543bf92c0a37d911) {
    case 3:
      perks[perks.size] = "specialty_elemental_pop";
      perks[perks.size] = "specialty_death_perception";
      perks[perks.size] = "specialty_tombstone";
    case 2:
      perks[perks.size] = "specialty_staminup";
      perks[perks.size] = "specialty_deadshot";
      perks[perks.size] = "specialty_phd_flopper";
    case 1:
      perks[perks.size] = "specialty_juggernog";
      perks[perks.size] = "specialty_quickrevive";
      perks[perks.size] = "specialty_speedcola";
      break;
  }

  foreach(perk in perks) {
    function_e5de18fbbb9dff87(player, perk);
    waitframe();
  }
}

function private function_a096d379a6a5ca3f(var_aaf458f9e5eadff4, give_weapon) {
  string_array = strtoksubstr(give_weapon, ",");

  foreach(var_614fea39bca8344f in var_aaf458f9e5eadff4) {
    function_7bdf5a9e895716a6(var_614fea39bca8344f, string_array[0], string_array[1]);
    waitframe();
  }
}

function private function_7bdf5a9e895716a6(player, weaponname, weaponref) {
  fakeitem = spawnStruct();
  max_stock_ammo = weaponmaxammo(weaponname);
  item_bundle = getscriptbundle("itemspawnentry:" + weaponref);
  var_34cdd5cda21b2ad1 = item_bundle.scriptable;
  fakeitem.count = common_item::function_598dd39282efb544(max_stock_ammo);
  player common_item::function_3f39e7be347cf7e1(item_bundle, fakeitem);
}

function private function_b9645af39a7fde45(var_aaf458f9e5eadff4, var_796d3c28f47bbe7f) {
  foreach(var_614fea39bca8344f in var_aaf458f9e5eadff4) {
    item_bundle_name = hashcat(%"itemspawnentry:", var_796d3c28f47bbe7f);
    item_bundle = getscriptbundle(item_bundle_name);
    spawn_options = common_item::function_65c7b093a7001815((0, 0, 0));
    var_33eb9653c605b125 = common_item::function_61c2c0251e742ffd(item_bundle, 1, spawn_options);
    var_614fea39bca8344f common_item::function_2b5e2ff57d5f392(var_33eb9653c605b125, 0);

    if(!isDefined(level.var_140c381e0354b90)) {
      level.var_140c381e0354b90 = [];
    }

    if(isDefined(var_33eb9653c605b125.weaponobj.basename)) {
      level.var_140c381e0354b90[var_33eb9653c605b125.weaponobj.basename] = item_bundle_name;
    }

    waitframe();
  }
}

function private function_2c7731457d44d43f(var_aaf458f9e5eadff4, operator) {
  foreach(var_614fea39bca8344f in var_aaf458f9e5eadff4) {
    function_c038aef7c04da826(var_614fea39bca8344f, operator);
    waitframe();
  }
}

function private function_c038aef7c04da826(player, operator) {
  operatorbundle = getoperatorscriptbundle(operator);
  player operator::createoperatorcustomization(operator, operatorbundle.defaultskin);
  player utility::callsharedfunc(#"bodysize", #"hash_9199843bbf95cbf8");

  if(isDefined(player.operatorcustomization.reactiveoperator) && player.operatorcustomization.reactiveoperator != "") {
    player function_184d7ec010cfaa92(player.operatorcustomization.reactiveoperator);
  }

  player notify(#"hash_2850830e14552c44");
  gender = operator::getoperatorgender(operator);

  if(gender == "female") {
    player setclientgender("female");
    player.operatorcustomization.gender = "female";
  } else {
    player setclientgender("");
    player.operatorcustomization.gender = "male";
  }

  clothtype = operator::function_b1788ccf1b3c0ae9(operatorbundle.defaultskin);

  if(isDefined(clothtype) && clothtype != "") {
    if(!isDefined(player.operatorcustomization)) {
      player.operatorcustomization = {};
    }

    if(!isDefined(player.operatorcustomization.clothtype)) {
      player.operatorcustomization.clothtype = "";
    }

    if(isDefined(player.operatorcustomization.clothtype) && player.operatorcustomization.clothtype != clothtype) {
      player.operatorcustomization.clothtype = clothtype;
      player setclothtype(getxhash(clothtype));
    }
  } else {
    player setclothtype(#"vestlight");
  }

  geartype = operator::function_d633420b529828e8(operatorbundle.defaultskin);

  if(isDefined(geartype) && geartype != "") {
    if(!isDefined(player.operatorcustomization)) {
      player.operatorcustomization = {};
    }

    if(!isDefined(player.operatorcustomization.geartype)) {
      player.operatorcustomization.geartype = "";
    }

    if(isDefined(player.operatorcustomization.geartype) && player.operatorcustomization.geartype != geartype) {
      player.operatorcustomization.geartype = geartype;
      player setgeartype(getxhash(geartype));
    }
  } else {
    player setgeartype(#"millghtgr");
  }

  if(isDefined(operatorbundle.abilityrefs.var_f60df0d59ad18b14)) {
    superlootid = getscriptbundlefieldvalue(operatorbundle.abilityrefs.var_f60df0d59ad18b14, #"lootid");
    lootinfo = getlootiteminfofromid(superlootid);
    function_73bbdf3eb4360efd(player, lootinfo.itemref);
  }

  if(isDefined(operatorbundle.abilityrefs.var_6141c20f6b9af588)) {
    superlootid = getscriptbundlefieldvalue(operatorbundle.abilityrefs.var_6141c20f6b9af588, #"lootid");
    lootinfo = getlootiteminfofromid(superlootid);
    player equipment_mp::giveequipment("equip_" + lootinfo.itemref, "secondary");
  }
}

function private function_f7766136e7d696a3(var_aaf458f9e5eadff4, var_60223267ea846f6a) {
  foreach(var_614fea39bca8344f in var_aaf458f9e5eadff4) {
    function_fce4ed5298060634(var_614fea39bca8344f, var_60223267ea846f6a);
    waitframe();
  }
}

function private function_fce4ed5298060634(player, var_60223267ea846f6a) {
  super = supers_mp::function_5ffd3dfa9cc1e8de(var_60223267ea846f6a);

  if(!super) {
    assertmsg("<dev string:xd8>" + var_60223267ea846f6a + "<dev string:xe0>");
    return;
  }

  if(super.isMajorAbility) {
    function_73bbdf3eb4360efd(player, var_60223267ea846f6a);
    return;
  }

  if(super.isMinorAbility) {
    level.superglobals.var_1a7a620a960090b9 = 1;
    player equipment_mp::giveequipment("equip_" + var_60223267ea846f6a, "secondary");
    level.superglobals.var_1a7a620a960090b9 = undefined;
    return;
  }

  assertmsg("<dev string:xd8>" + var_60223267ea846f6a + "<dev string:x13b>");
}

function private function_b813ad6cbb43d701(var_aaf458f9e5eadff4, item) {
  foreach(var_614fea39bca8344f in var_aaf458f9e5eadff4) {
    function_80bb1b285c53c70e(var_614fea39bca8344f, item);
    waitframe();
  }
}

function private function_80bb1b285c53c70e(player, item) {
  item_bundle = getscriptbundle("itemspawnentry:" + item);
  common_item::function_a87dc047f584d2c7(item_bundle, player.origin);
  waitframe();
}

function private function_d587e5aeac731cc() {
  killstreaklist = getscriptbundle(%"itemspawnlist:ob_sat_items_killstreaks");

  if(!killstreaklist) {
    killstreaklist = getscriptbundle(%"hash_5ab1cdece558ebb4");
  }

  itementries = [];

  foreach(var_2f2b6a73ca8d71fc in killstreaklist.itementries) {
    if(isDefined(var_2f2b6a73ca8d71fc.weight) && var_2f2b6a73ca8d71fc.weight != 0) {
      itementries[itementries.size] = var_2f2b6a73ca8d71fc.itemspawnentry;
    }
  }

  return itementries;
}

function private function_1cc7e320c1c6fdf(item) {
  function_f5f61a5a8858a50(level.player, item[0], 0);
}

function private function_1b35ecc31781d1e9(var_aaf458f9e5eadff4, item, var_f40085005ca9448e = 1) {
  foreach(var_614fea39bca8344f in var_aaf458f9e5eadff4) {
    function_f5f61a5a8858a50(var_614fea39bca8344f, item, var_f40085005ca9448e);
    waitframe();
  }
}

function private function_f5f61a5a8858a50(player, item, var_f40085005ca9448e = 1) {
  if(item == "all") {
    var_359cad62d73f79e5 = function_d587e5aeac731cc();
    var_f40085005ca9448e = 0;
  } else {
    var_359cad62d73f79e5 = [item];
  }

  foreach(item_spawn in var_359cad62d73f79e5) {
    if(var_f40085005ca9448e) {
      assetname = "itemspawnentry:" + item_spawn;
    } else {
      assetname = item_spawn;
    }

    item_bundle = getscriptbundle(assetname);
    common_item::function_a87dc047f584d2c7(item_bundle, player.origin);
    waitframe();
  }
}

function private function_7dfa8478ea57bde2(var_aaf458f9e5eadff4, super) {
  foreach(var_614fea39bca8344f in var_aaf458f9e5eadff4) {
    function_73bbdf3eb4360efd(var_614fea39bca8344f, super);
    waitframe();
  }
}

function private function_585fb0378ba1d4b3(var_aaf458f9e5eadff4, super) {
  foreach(var_614fea39bca8344f in var_aaf458f9e5eadff4) {
    var_d45e0fbb266f3b6d = var_614fea39bca8344f squad_utility::function_c0c042f61085310b(1);

    if(!isDefined(var_d45e0fbb266f3b6d)) {
      continue;
    }

    function_73bbdf3eb4360efd(var_d45e0fbb266f3b6d, super);
    var_d45e0fbb266f3b6d bots_debug::function_3dc1d19e01d21d40();
    waitframe();
  }
}

function private function_73bbdf3eb4360efd(player, super) {
  player perkpackage::perkpackage_givedebug(super);
}

function private function_e5de18fbbb9dff87(player, perk_name) {
  if(player zombie_perks::has_perk(perk_name)) {
    return;
  }

  player zombie_perks::give_perk(perk_name, 0);
}

function private function_98f432fe0062d71e(player) {
  keys = getarraykeys(level._custom_perks);

  foreach(key in keys) {
    str_notify = key + "_stop";
    player notify(str_notify);
  }
}

function private function_a0d769e1d05c9934(var_aaf458f9e5eadff4, amount) {
  foreach(var_614fea39bca8344f in var_aaf458f9e5eadff4) {
    function_d1bd00fb38788309(var_614fea39bca8344f, amount);
    waitframe();
  }
}

function private function_d1bd00fb38788309(player, amount) {
  player currency::add_currency_amount(#"essence", amount);
}

function private function_daf1d8785701c7bc(var_aaf458f9e5eadff4, vehicle_ref) {
  foreach(var_614fea39bca8344f in var_aaf458f9e5eadff4) {
    function_c1576b34481b904f(var_614fea39bca8344f, vehicle_ref);
    waitframe();
  }
}

function private function_c1576b34481b904f(player, vehicle_ref) {
  spawndata = spawnStruct();
  spawndata.origin = player.origin + (0, 0, 100);
  spawndata.angles = player.angles;
  spawndata.initai = 0;
  spawndata vehicle_spawn::prevent_respawn();
  vehicle::spawn(vehicle_ref, spawndata);
}

function private function_b86b23fd49d5c3ea(var_aaf458f9e5eadff4, ai_type) {
  foreach(var_614fea39bca8344f in var_aaf458f9e5eadff4) {
    function_5338055a1268cbe(var_614fea39bca8344f, ai_type);
    waitframe();
  }
}

function private function_5338055a1268cbe(player, ai_type) {
  location = player.origin + anglesToForward(player.angles) * 300;
  location = getclosestpointonnavmesh(location);
  var_20f9e9213a0c9854 = namespace_9d8e359c3b1041e5::spawnnewaitype_sharedfunc(ai_type, location, (0, 0, 0), "team_two_hundred");
}

function private function_b6f6451608f790a1(var_aaf458f9e5eadff4, difficulty) {
  foreach(var_614fea39bca8344f in var_aaf458f9e5eadff4) {
    function_88e35c9ce42a484f(var_614fea39bca8344f, difficulty);
    waitframe();
  }
}

function private function_88e35c9ce42a484f(player, difficulty) {
  difficulties = ["difficulty_easy", "difficulty_normal", "difficulty_hard", "difficulty_darkaether"];

  if(arraycontains(difficulties, difficulty)) {
    encounter = "ai_encounter:enc_ob_large_ambush_escort_bigmap";
    location = player.origin + anglesToForward(player.angles) * 600;
    location = getclosestpointonnavmesh(location);
    request_id = ai_spawn_director::spawn_request(encounter, location, 400, 1, 1, 0);
    request_id = function_1a9d724a960fa19d(request_id, difficulty, 1);
  }
}

function private function_b4804aa00f9bba81(var_aaf458f9e5eadff4, var_402e89fa59ab5eb8) {
  foreach(var_614fea39bca8344f in var_aaf458f9e5eadff4) {
    var_614fea39bca8344f utility::callsharedfunc(#"hash_a10db0602f417877", #"hash_3269b552c6ce7634", var_402e89fa59ab5eb8);
    waitframe();
  }
}

function private function_8bf51d00a6f21058(var_aaf458f9e5eadff4, var_a939450d478056f5, range) {
  foreach(var_614fea39bca8344f in var_aaf458f9e5eadff4) {
    var_614fea39bca8344f thread utility::callsharedfunc(#"hash_a10db0602f417877", #"hash_58e5601d13fdffef", var_a939450d478056f5, range);
  }
}

function private function_8c1160501e63b16c(var_aaf458f9e5eadff4) {
  var_4f657a3c21524fff = getdvarint(@ "hash_a8df45f09221614e", 0);

  foreach(var_614fea39bca8344f in var_aaf458f9e5eadff4) {
    origin = var_614fea39bca8344f.origin + anglesToForward(var_614fea39bca8344f.angles) * 200;
    jailbreak_machine::function_455ec409a27f78d9(origin, [var_614fea39bca8344f], var_4f657a3c21524fff, 1, 1);
    waitframe();
  }
}

function private function_e0a5c928e184774f(var_aaf458f9e5eadff4) {
  foreach(var_614fea39bca8344f in var_aaf458f9e5eadff4) {
    currentweapon = var_614fea39bca8344f getcurrentweapon();

    if(currentweapon.conversionkit != "") {
      iprintlnbold(currentweapon.conversionkit);
    }

    waitframe();
  }
}

function private function_9175b4097a431dd2(var_aaf458f9e5eadff4) {
  foreach(var_614fea39bca8344f in var_aaf458f9e5eadff4) {
    weaponobj = var_614fea39bca8344f getcurrentweapon();
    var_bce51b6a44a3de47 = level.var_140c381e0354b90[weaponobj.basename];
    newweapon = jailbreak_machine::function_65beb4d48e86186c(var_614fea39bca8344f, var_bce51b6a44a3de47);

    if(newweapon.conversionkit != "") {
      iprintlnbold(newweapon.conversionkit);
    }

    waitframe();
  }
}

function private function_3587137dfdba620f(var_aaf458f9e5eadff4) {
  rescueTokenLootID = getscriptbundlefieldvalue(%"consumable:sat_ob_rescue_token", #"lootid");

  foreach(var_614fea39bca8344f in var_aaf458f9e5eadff4) {
    var_614fea39bca8344f setplayerdata("common", "rescueTokenLootID", rescueTokenLootID);
    rescueTokenBalance = var_614fea39bca8344f getplayerdata("common", "rescueTokenBalance");
    var_614fea39bca8344f setplayerdata("common", "rescueTokenBalance", rescueTokenBalance + 1);
    str = "Gave " + (var_614fea39bca8344f.name ?? "") + " one rescue token so their balance is now " + rescueTokenBalance + 1;
    logstring(str);
    iprintlnbold(str);
    waitframe();
  }
}

function private function_c333c51e1bb68234(var_aaf458f9e5eadff4) {
  foreach(var_614fea39bca8344f in var_aaf458f9e5eadff4) {
    var_614fea39bca8344f setplayerdata("common", "rescueTokenLootID", 0);
    var_614fea39bca8344f setplayerdata("common", "rescueTokenBalance", 0);
    str = "Cleared " + (var_614fea39bca8344f.name ?? "") + "'s rescue token balance";
    logstring(str);
    iprintlnbold(str);
    waitframe();
  }
}