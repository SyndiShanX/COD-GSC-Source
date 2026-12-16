/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_56b2a816e88029e4.gsc
**********************************************/

#using scripts\mp\zm\systems\zm_save.gsc;
#using scripts\mp\zm\systems\agent_manager.gsc;
#using scripts\mp\zm\systems\zm_fasttravel.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using script_49e4a4c208f44b76;
#using scripts\mp\zm\fasttravel\zm_fasttravel_jumppad.gsc;
#using scripts\mp\zm\systems\zm_round_reward_bundle.gsc;
#using scripts\mp\zm\systems\zm_round_logic.gsc;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\powerups;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\loot\common_item;

#namespace namespace_ef2f8123a02e38c9;

function private autoexec __init__system__() {
  system::register(#"hash_17ed6426abfa9d27", undefined, undefined, &function_af49c8e9c2ffd6d1);
}

function function_af49c8e9c2ffd6d1() {
  var_1b5f750124116b6c = utility::function_30dbabe3200518b("zm_jumppad_light_fixture", #targetname);

  if(var_1b5f750124116b6c) {
    level.var_1b5f750124116b6c = spawnStruct();
    level.var_1b5f750124116b6c.sbl = var_1b5f750124116b6c;
  } else {
    level.var_1b5f750124116b6c = utility::getStruct("zm_jumppad_light_fixture", "targetname");
    level.var_1b5f750124116b6c.sbl = spawnscriptable("sat_zm_firefly_jumppad_ee_light", level.var_1b5f750124116b6c.origin, level.var_1b5f750124116b6c.angles);
  }

  if(!getdvarint(@ "hash_dfe5227c40e9c4e0", 0)) {
    return;
  }

  if(!level.gametypebundle.var_809dd58f8a112f22) {
    return;
  }

  zm_quest::register_quest_step(#"hash_17ed6426abfa9d27", #"hash_afa63e0d8eee8c39", &function_67327e76fe76d33b, &function_84429ca4cb68d836);
  zm_quest::register_quest_step(#"hash_17ed6426abfa9d27", #"hash_d57e6de7e571b86", &function_531e9bb76ad3ed28, &function_5b9b683b10a5931b);
  zm_quest::register_quest_step(#"hash_17ed6426abfa9d27", #"enter_rift", &function_5c00fc6400dd301b, &function_3536e3e790a4b3ec);
  level.var_3420c3b459efe467 = zm_quest::get_quest(#"hash_17ed6426abfa9d27");
  level zm_save::function_1f44a48caae2acbf();
  level utility::flag_wait_all("zm_quest_initialized", "jps_inited");
  level function_c1be601bb8ef60d6();
  level thread zm_quest::start_quest(#"hash_17ed6426abfa9d27");

  level thread function_791bd867564fe8dd();
}

function private function_c1be601bb8ef60d6() {
  level endon(#"game_ended");
  level utility::flag_wait("begin_round_logic");
  var_b70b56ba7a8cb29a = arrayrandomize(level.var_29dee4dd5bc6e9a0);
  level.var_3420c3b459efe467.var_68a84458df606370 = utility::array_slice(var_b70b56ba7a8cb29a, 0, 3);

  for(i = 0; i < level.var_3420c3b459efe467.var_68a84458df606370.size; i++) {
    var_47aa52fbfb03fb03 = level.var_3420c3b459efe467.var_68a84458df606370[i];
    var_47aa52fbfb03fb03.var_b915c9e510df0c37 = utility::spawn_tag_origin(var_47aa52fbfb03fb03.origin, var_47aa52fbfb03fb03.angles);
    var_47aa52fbfb03fb03.var_bde645934ace0323[#"hash_e9c39b6fa3c65709"]["banterName"] = #"hash_e9c39b6fa3c65709";
    var_47aa52fbfb03fb03.var_b915c9e510df0c37.var_3bd0ce298a91260d = randomintrange(0, var_47aa52fbfb03fb03.paths.size);
    var_f78511be97bccc3f = var_47aa52fbfb03fb03.paths[var_47aa52fbfb03fb03.var_b915c9e510df0c37.var_3bd0ce298a91260d];
    var_bd112cbcc29d0292 = utility::spawn_tag_origin(var_47aa52fbfb03fb03.var_b915c9e510df0c37.origin, var_47aa52fbfb03fb03.var_b915c9e510df0c37.angles);
    var_47aa52fbfb03fb03.var_b915c9e510df0c37 linkTo(var_bd112cbcc29d0292);
    var_bd112cbcc29d0292 utility::function_8001268940441423(var_f78511be97bccc3f["start"], var_f78511be97bccc3f["end"], var_f78511be97bccc3f["handle"], 0.5, 1, 0, 0.5);
    var_47aa52fbfb03fb03.var_b915c9e510df0c37 unlink();
    var_47aa52fbfb03fb03.var_b915c9e510df0c37.origin = var_bd112cbcc29d0292.origin;
    var_bd112cbcc29d0292 delete();
    var_47aa52fbfb03fb03.var_b915c9e510df0c37.sbl = spawnscriptable(%"sat_zm_firefly_aethertear", var_47aa52fbfb03fb03.var_b915c9e510df0c37.origin, var_47aa52fbfb03fb03.var_b915c9e510df0c37.angles);
  }

  level.var_3420c3b459efe467.var_d3ad43f2386429ee = "zone_sunken";
  var_327a2e9bdae68f5d = zone_manager::function_9dd25e9fb0ecd45b(level.var_3420c3b459efe467.var_d3ad43f2386429ee);
  var_c60f339200573c2 = utility::function_54fdde0a73217354(var_327a2e9bdae68f5d, 1, 1);
  level.var_3420c3b459efe467.var_19d5ca1c740198dd = spawnscriptable(%"sat_zm_firefly_aethertear", var_c60f339200573c2 + (-100, -100, 150), (0, 0, 0));
  level utility::flag_set("ft_jp_ee_init_finished");
}

function private function_34072089d7d4fb78(sparams) {
  var_47aa52fbfb03fb03 = sparams.var_47aa52fbfb03fb03;
  var_650afee77554228c = level.var_3420c3b459efe467.var_606830d3c20ceb36;
  var_cdb665c03b873a33 = var_650afee77554228c.var_cdb665c03b873a33;

  logstring("<dev string:x24>" + var_47aa52fbfb03fb03.var_a0e88660bda69230 + "<dev string:x40>");
  iprintlnbold("<dev string:x24>" + var_47aa52fbfb03fb03.var_a0e88660bda69230 + "<dev string:x40>");

  var_8c68a39e6fe6eaee = var_650afee77554228c.var_bf42fdcaf3995260[var_47aa52fbfb03fb03.var_a0e88660bda69230];

  if(var_8c68a39e6fe6eaee) {
    if(var_650afee77554228c.var_e527c81aad587786 && var_650afee77554228c.var_d644d9553c126cca[var_47aa52fbfb03fb03.var_a0e88660bda69230] != var_47aa52fbfb03fb03.var_979f054f8705c487) {
      level utility::flag_set("t_jp_i_i_o");
    }

    return;
  }

  if(var_650afee77554228c.var_e527c81aad587786) {
    if(!level utility::flag("f_t_jp_i_o_a")) {
      level utility::flag_set("f_t_jp_i_o_a");

      logstring("<dev string:x47>" + var_47aa52fbfb03fb03.var_a0e88660bda69230);
      iprintlnbold("<dev string:x47>" + var_47aa52fbfb03fb03.var_a0e88660bda69230);
    }

    var_5fbfb8436341f7bf = var_650afee77554228c.var_e527c81aad587786[var_650afee77554228c.var_bf42fdcaf3995260.size];
    var_a0e88660bda69230 = var_47aa52fbfb03fb03.var_a0e88660bda69230;

    if(var_a0e88660bda69230 != var_5fbfb8436341f7bf) {
      level utility::flag_set("t_jp_i_i_o");
      return;
    }

    var_650afee77554228c.var_d644d9553c126cca[var_47aa52fbfb03fb03.var_a0e88660bda69230] = var_47aa52fbfb03fb03.var_979f054f8705c487;
  }

  var_650afee77554228c.var_bf42fdcaf3995260[var_47aa52fbfb03fb03.var_a0e88660bda69230] = 1;

  if(var_650afee77554228c.var_bdba46c83b4c0d1) {
    save_key = hashcat(#"hash_c1f3dd4c18762ca8", var_cdb665c03b873a33);
    storage_int = level zm_quest::function_73720cdf21c3cfd7(#"hash_17ed6426abfa9d27", save_key) ?? 0;
    storage_int = utility::function_5362640c80ccf9c5(storage_int, var_47aa52fbfb03fb03.var_a0e88660bda69230);
    level zm_quest::function_4eefe6de31f5ddab(#"hash_17ed6426abfa9d27", save_key, storage_int);
  }

  if(var_650afee77554228c.var_bf42fdcaf3995260.size >= level.var_29dee4dd5bc6e9a0.size) {
    level utility::flag_set(var_cdb665c03b873a33);
  }
}

function private function_67327e76fe76d33b(b_skipped, var_97787b06ac7d7c0f) {
  level utility::flag_wait("ft_jp_ee_init_finished");

  if(b_skipped || var_97787b06ac7d7c0f) {
    return;
  }

  save_key = hashcat(#"hash_c1f3dd4c18762ca8", "t_a_jp");
  storage_int = zm_quest::function_73720cdf21c3cfd7(#"hash_17ed6426abfa9d27", save_key) ?? 0;

  if(storage_int != 0) {
    for(i = 1; i < level.var_29dee4dd5bc6e9a0.size + 1; i++) {
      var_66ca81bdeb7158a2 = utility::function_e98a690ce7443031(storage_int, i);
      level.var_3420c3b459efe467.var_bf42fdcaf3995260[i] = var_66ca81bdeb7158a2 ? 1 : undefined;
    }
  }

  level.var_3420c3b459efe467.var_606830d3c20ceb36 = {
    #var_bdba46c83b4c0d1: 1, #var_bf42fdcaf3995260: level.var_3420c3b459efe467.var_bf42fdcaf3995260, #var_cdb665c03b873a33: "t_a_jp"};
  level callback::remove("on_player_ft_jp_entered", &function_34072089d7d4fb78);
  level callback::add("on_player_ft_jp_entered", &function_34072089d7d4fb78);
  level utility::flag_wait("t_a_jp");
}

function private function_84429ca4cb68d836(b_skipped, var_97787b06ac7d7c0f) {
  if(!level.var_3420c3b459efe467.var_a541351e94e554d9) {
    level.var_3420c3b459efe467.var_a541351e94e554d9 = 1;
    var_22cfb93ab03df48b = level zm_quest::function_73720cdf21c3cfd7(#"hash_17ed6426abfa9d27", #"hash_9552d230fb056a6e");

    if(b_skipped && !var_22cfb93ab03df48b) {
      level.var_3420c3b459efe467.var_a541351e94e554d9 = 0;
    }
  }

  if(b_skipped) {
    level utility::flag_set("t_a_jp");
    level utility::flag_set("jp_ee_start");
  }
}

function private function_531e9bb76ad3ed28(b_skipped, var_97787b06ac7d7c0f) {
  level utility::flag_wait("ft_jp_ee_init_finished");

  if(b_skipped || var_97787b06ac7d7c0f) {
    return;
  }

  if(level.var_3420c3b459efe467.var_a541351e94e554d9) {
    var_49f7091014d2c59 = zm_round_logic::function_c00961f92fc28240();
    var_3c9ece8e74710d65 = var_49f7091014d2c59 + randomintrange(4, 6);
    var_22cfb93ab03df48b = level zm_quest::function_73720cdf21c3cfd7(#"hash_17ed6426abfa9d27", #"hash_9552d230fb056a6e") ?? var_3c9ece8e74710d65;
    level zm_quest::function_4eefe6de31f5ddab(#"hash_17ed6426abfa9d27", #"hash_9552d230fb056a6e", var_22cfb93ab03df48b);

    do {
      level waittill(#"on_round_start");
      var_49f7091014d2c59 = zm_round_logic::function_c00961f92fc28240();
    }
    while(var_49f7091014d2c59 < var_22cfb93ab03df48b);

    level zm_quest::function_6265be8d0549e1b1(#"hash_17ed6426abfa9d27", #"hash_9552d230fb056a6e");
  }

  level.var_3420c3b459efe467.var_a541351e94e554d9 = 0;
  level.var_3420c3b459efe467.var_9c05ef8ba3c3429d = [];
  level.var_3420c3b459efe467.var_d1582e8bfcf16d26 = utility::array_random([[7, 4, 1, 2, 3, 5, 6], [7, 2, 1, 4, 3, 6, 5], [7, 4, 1, 2, 3, 5, 6], [7, 4, 1, 2, 3, 6, 5], [3, 5, 6, 7, 4, 1, 2], [3, 5, 6, 7, 2, 1, 4], [3, 6, 5, 7, 4, 1, 2], [3, 6, 5, 7, 2, 1, 4]]);
  level.var_3420c3b459efe467.var_4b7a283ccd4fd109 = [];
  level thread function_75b9285134cae4fa();
  var_c64fc6ff1bd93e19 = "";

  foreach(var_a0e88660bda69230 in level.var_3420c3b459efe467.var_d1582e8bfcf16d26) {
    var_c64fc6ff1bd93e19 += " " + var_a0e88660bda69230 + " ";
  }

  logstring("<dev string:x8c>" + var_c64fc6ff1bd93e19);
  iprintlnbold("<dev string:x8c>" + var_c64fc6ff1bd93e19);

  level.var_3420c3b459efe467.var_606830d3c20ceb36 = {
    #var_bf42fdcaf3995260: level.var_3420c3b459efe467.var_9c05ef8ba3c3429d, #var_e527c81aad587786: level.var_3420c3b459efe467.var_d1582e8bfcf16d26, #var_d644d9553c126cca: level.var_3420c3b459efe467.var_4b7a283ccd4fd109, #var_cdb665c03b873a33: "t_jp_i_o"};
  level utility::flag_clear("t_jp_i_o");
  level utility::flag_clear("t_jp_i_i_o");
  level utility::flag_clear("f_t_jp_i_o_a");
  level utility::flag_wait("f_t_jp_i_o_a");
  level utility::flag_wait_any_timeout(240, "t_jp_i_o", "t_jp_i_i_o", "t_jp_i_o_f_to");
  level notify(#"hash_91e7258bb7f88b36");
  level.var_1b5f750124116b6c.sbl utility::function_7c10ea82c1e305b8("fx", "off");

  if(!level utility::flag("t_jp_i_o")) {
    if(level utility::flag("t_jp_i_i_o")) {
      logstring("<dev string:xbe>");
      iprintlnbold("<dev string:xbe>");
    } else if(!level utility::flag("t_jp_i_o_f_to")) {
      logstring("<dev string:xfb>");
      iprintlnbold("<dev string:xfb>");
    }

    level thread zm_quest::function_80abdea0cd4c89a7(#"hash_17ed6426abfa9d27", #"hash_d57e6de7e571b86");
    level waittill(#"never");
  }

  logstring("<dev string:x138>");
  iprintlnbold("<dev string:x138>");

  wait 8;
}

function private function_5b9b683b10a5931b(b_skipped, var_97787b06ac7d7c0f) {
  level utility::flag_set("t_jp_i_o");
  level utility::flag_set("f_t_jp_i_o_a");
  level notify(#"hash_91e7258bb7f88b36");
  level.var_1b5f750124116b6c.sbl utility::function_7c10ea82c1e305b8("fx", "off");
}

function private function_75b9285134cae4fa() {
  self notify(#"hash_c7cdafeae129d815");
  self endon(#"hash_c7cdafeae129d815");
  level endon(#"game_ended");
  level endon(#"hash_91e7258bb7f88b36");
  wait 3;

  while(!level utility::flag("t_jp_i_o")) {
    for(i = 0; i < level.var_3420c3b459efe467.var_d1582e8bfcf16d26.size; i++) {
      var_23ef870c8f42e6f0 = level.var_3420c3b459efe467.var_d1582e8bfcf16d26[i];

      for(var_d5611fc5f0414087 = 0; var_d5611fc5f0414087 < var_23ef870c8f42e6f0; var_d5611fc5f0414087++) {
        level.var_1b5f750124116b6c.sbl utility::function_7c10ea82c1e305b8("fx", "on");
        wait 0.25;
        level.var_1b5f750124116b6c.sbl utility::function_7c10ea82c1e305b8("fx", "off");
        wait 0.25;
      }

      wait 0.75;
    }

    level.var_1b5f750124116b6c.sbl utility::function_7c10ea82c1e305b8("fx", "on");
    wait 3;
    level.var_1b5f750124116b6c.sbl utility::function_7c10ea82c1e305b8("fx", "off");
    wait 3;
  }
}

function private function_5c00fc6400dd301b(b_skipped, var_97787b06ac7d7c0f) {
  level utility::flag_wait("ft_jp_ee_init_finished");
  var_abebc87adc0e386b = level zm_quest::function_73720cdf21c3cfd7(#"hash_17ed6426abfa9d27", #"hash_dcf65999cbf1e9a");

  if(b_skipped || var_97787b06ac7d7c0f || var_abebc87adc0e386b) {
    return;
  }

  var_47aa52fbfb03fb03 = utility::array_random(level.var_3420c3b459efe467.var_68a84458df606370);
  level.var_3420c3b459efe467.var_aeed379e47cb1b23 = var_47aa52fbfb03fb03;
  level.var_3420c3b459efe467.var_aeed379e47cb1b23.var_94327e40bc639663 = 1;
  var_47aa52fbfb03fb03.var_b915c9e510df0c37.sbl utility::function_32b24db3127bff40("entrance_vfx", "on");
  var_47aa52fbfb03fb03.paths[var_47aa52fbfb03fb03.var_b915c9e510df0c37.var_3bd0ce298a91260d]["path_percent_override"] = 0.45;
  level callback::remove("on_player_ft_jp_exited", &function_edd35865250b5844);
  level callback::add("on_player_ft_jp_exited", &function_edd35865250b5844);
  level utility::flag_wait("t_r_jp");
}

function private function_edd35865250b5844(sparams) {
  self endon(#"death_or_disconnect");
  var_47aa52fbfb03fb03 = sparams.var_47aa52fbfb03fb03;
  b_reset = !level utility::flag("t_r_jp") && (level.var_3420c3b459efe467.var_aeed379e47cb1b23 != var_47aa52fbfb03fb03 || level.var_3420c3b459efe467.var_aeed379e47cb1b23.var_b915c9e510df0c37.var_3bd0ce298a91260d != var_47aa52fbfb03fb03.var_ea43fc36897ea11c);
  level.var_3420c3b459efe467.var_aeed379e47cb1b23.paths[level.var_3420c3b459efe467.var_aeed379e47cb1b23.var_b915c9e510df0c37.var_3bd0ce298a91260d]["path_percent_override"] = undefined;
  level.var_3420c3b459efe467.var_aeed379e47cb1b23.var_b915c9e510df0c37.sbl utility::delaythread(2.5, &utility::function_32b24db3127bff40, "entrance_vfx", "closing");
  level utility::delaythread(2.5, &callback::remove, "on_player_ft_jp_exited", &function_edd35865250b5844);
  level.var_3420c3b459efe467.var_aeed379e47cb1b23.var_94327e40bc639663 = 0;

  if(b_reset) {
    level.var_3420c3b459efe467.var_19d5ca1c740198dd utility::delaythread(2.5, &utility::function_32b24db3127bff40, "entrance_vfx", "closing");
    level.var_3420c3b459efe467.var_a541351e94e554d9 = 1;
    level thread zm_quest::function_80abdea0cd4c89a7(#"hash_17ed6426abfa9d27", #"hash_d57e6de7e571b86");
    return;
  }

  if(!level utility::flag("jp_r_g")) {
    level spawn_reward(self);
  }

  level utility::flag_set("jp_r_g");
}

function private function_3536e3e790a4b3ec(b_skipped, var_97787b06ac7d7c0f) {
  level callback::remove("on_player_ft_jp_entered", &function_34072089d7d4fb78);
  level utility::flag_set("t_r_jp");
  var_abebc87adc0e386b = level zm_quest::function_73720cdf21c3cfd7(#"hash_17ed6426abfa9d27", #"hash_dcf65999cbf1e9a");

  if(b_skipped && !level utility::flag("jp_r_g") && !var_abebc87adc0e386b) {
    level spawn_reward(level.players[0]);
    level utility::flag_set("jp_r_g");
  }

  level function_c47a916808704f69();
}

function private spawn_reward(var_f8257e0c00235a2a) {
  level.var_3420c3b459efe467.var_19d5ca1c740198dd utility::function_32b24db3127bff40("entrance_vfx", "on");
  level utility::flag_set("t_r_jp");
  var_327a2e9bdae68f5d = zone_manager::function_9dd25e9fb0ecd45b(level.var_3420c3b459efe467.var_d3ad43f2386429ee);
  teleportpos = utility::array_random(var_327a2e9bdae68f5d);
  var_f8257e0c00235a2a thread zm_fasttravel::function_cbb08198e7c84adf(teleportpos, var_f8257e0c00235a2a, undefined, 1, 0);
  var_f8257e0c00235a2a waittill(#"fasttravel_done");
  wait 5;

  for(i = 0; i < 10; i++) {
    var_5da531956c557870 = round(level.var_a009ab14ee0d3223.var_5c8829ccd69f3862 / 8) + 1;
    var_d7b3a1f33b95bf77 = zm_utility::function_922d522db5f1ceda(int(var_5da531956c557870), ["normal"]);

    if(!var_d7b3a1f33b95bf77) {
      continue;
    }

    var_5239473c3fae77e8 = utility::spawn_tag_origin(level.var_3420c3b459efe467.var_19d5ca1c740198dd.origin, (0, 0, 0));
    var_d2dea1eb5c269d79 = randomfloatrange(0.1, 0.5);
    wait var_d2dea1eb5c269d79;
    var_17701b6cda5a0d3a = function_b3988325430ce242("zombie_shade");
    zombie = agent_manager::spawn_agent(var_17701b6cda5a0d3a, level.var_3420c3b459efe467.var_19d5ca1c740198dd.origin, (0, 0, 0), "team_two_hundred");

    if(isDefined(zombie)) {
      zombie linkTo(var_5239473c3fae77e8);
      var_5239473c3fae77e8 hide();
      zombie val::set("jumppad_ee", "ignore_cleanup", 1);
      zombie val::set("jumppad_ee", "damage", 0);
      zombie.var_772c1d46c61305f8 = 1;
      zombie.ignore_enemy_count = 1;
      zombie.var_a13bed1ac47e1b2c = 1;
      zombie.no_powerups = 1;
      zombie.var_15598d8e493afe88 = 1;
      zombie.var_2fc3a5fb762afb6e = 1;
      zombie.var_5fd54450fc8a5f1f = 1;
      zombie.var_5927d2279779cec0 = 0;
      zombie.var_eb92c31552620100 = 1;
      zombie.do_immediate_ragdoll = 1;
      zombie.var_1c0e0c6ae48aa459 = 1;
      zombie.var_d29d3d6aae60e71e = 1;
      zombie utility::delaycall(0.05, &unlink);
      zombie utility::delaycall(0.05, &kill);
      playsoundatpos(zombie.origin, #"prj_ammomod_shadowvortex_disappear");
    }

    var_5239473c3fae77e8 utility::delaycall(0.1, &show);
    var_5239473c3fae77e8 utility::delaycall(0.3, &delete);
  }

  wait 3;
  ground_pos = getgroundposition(level.var_3420c3b459efe467.var_19d5ca1c740198dd.origin, 1);
  vdir = vectorNormalize(level.var_3420c3b459efe467.var_19d5ca1c740198dd.origin - ground_pos);
  spawnoptions = common_item::function_65c7b093a7001815(level.var_3420c3b459efe467.var_19d5ca1c740198dd.origin, vdir);
  spawnoptions.var_9161cf0784b6951d = 0;
  spawnoptions.dropradiusscale = 2;
  var_998f9040e608619a = namespace_cd6e66e0a099c35f::function_8cbad2bff5b7cc1("zm_round_reward_bundle_firefly_ft_jp_ee", "Default");
  playsoundatpos(level.var_3420c3b459efe467.var_19d5ca1c740198dd.origin, #"hash_c79e51b8fd6204f3");

  if(level.var_3420c3b459efe467.var_aeed379e47cb1b23 && var_f8257e0c00235a2a) {
    level.var_3420c3b459efe467.var_aeed379e47cb1b23 utility::delaythread(1.75, &namespace_e7c0089ef7995b8c::function_f03330a037a88f47, #"hash_e9c39b6fa3c65709", undefined, var_f8257e0c00235a2a);
  }

  for(i = 0; i < var_998f9040e608619a.size; i++) {
    var_c46478ea26ca5613 = var_998f9040e608619a[i];
    itembundle = getscriptbundle(var_c46478ea26ca5613);
    common_item::function_61c2c0251e742ffd(itembundle, undefined, spawnoptions);
    wait 0.2;
  }

  random_points = getrandomnavpoints(ground_pos, 150, 3);

  for(i = 0; i < random_points.size; i++) {
    if(game_utility::getgametype() == "zm_rb_daisy") {
      level powerups::powerup_drop("nuke", random_points[i] + (0, 0, 32), undefined, undefined, "quest");
      continue;
    }

    level powerups::powerup_drop("bonus_points_team", random_points[i] + (0, 0, 32), undefined, undefined, "quest");
  }

  wait 2;
  level.var_3420c3b459efe467.var_19d5ca1c740198dd utility::function_32b24db3127bff40("entrance_vfx", "closing");
}

function private function_c47a916808704f69() {
  level endon(#"game_ended");
  level zm_quest::function_4eefe6de31f5ddab(#"hash_17ed6426abfa9d27", #"hash_dcf65999cbf1e9a", 1);
  var_49f7091014d2c59 = zm_round_logic::function_c00961f92fc28240();
  var_d573ae91a5032f2e = level zm_quest::function_73720cdf21c3cfd7(#"hash_17ed6426abfa9d27", #"hash_ffd66704e480f2fb") ?? var_49f7091014d2c59 + 6;
  level zm_quest::function_4eefe6de31f5ddab(#"hash_17ed6426abfa9d27", #"hash_ffd66704e480f2fb", var_d573ae91a5032f2e);

  do {
    level waittill(#"on_round_start");
    var_49f7091014d2c59 = zm_round_logic::function_c00961f92fc28240();
  }
  while(var_49f7091014d2c59 < var_d573ae91a5032f2e);

  level callback::remove("on_player_ft_jp_entered", &function_34072089d7d4fb78);
  level callback::add("on_player_ft_jp_entered", &function_34072089d7d4fb78);
  level utility::flag_clear("t_a_jp");
  level utility::flag_clear("f_t_jp_i_o_a");
  level utility::flag_clear("t_jp_i_o");
  level utility::flag_clear("jp_ee_start");
  level utility::flag_clear("t_r_jp");
  level utility::flag_clear("jp_r_g");
  level zm_quest::function_6265be8d0549e1b1(#"hash_17ed6426abfa9d27", #"hash_ffd66704e480f2fb");
  level zm_quest::function_6265be8d0549e1b1(#"hash_17ed6426abfa9d27", #"hash_dcf65999cbf1e9a");
  level thread zm_quest::function_80abdea0cd4c89a7(#"hash_17ed6426abfa9d27", #"hash_d57e6de7e571b86");
  level waittill(#"never");
}

function private function_791bd867564fe8dd() {
  zm_quest::function_1b5b11caffa04d9a(#"hash_17ed6426abfa9d27", #"hash_d57e6de7e571b86");
  devgui::function_cd4e263c1f3018ae("<dev string:x170>", "<dev string:x187>", &function_39c4d564aef44367);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x193>", "<dev string:x1a9>", &function_8c2b1fcf33952d70);
  zm_quest::function_394bdba74beda0aa();
  zm_quest::function_1b5b11caffa04d9a(#"hash_17ed6426abfa9d27", #"enter_rift");
  devgui::function_cd4e263c1f3018ae("<dev string:x1bc>", "<dev string:x1cf>", &function_39c4d564aef44367);
  zm_quest::function_394bdba74beda0aa();
}

function private function_39c4d564aef44367(params) {
  var_8bb25cabe74d6fba = params[0];

  if(var_8bb25cabe74d6fba == "<dev string:x1db>") {
    var_c64fc6ff1bd93e19 = "<dev string:x1dd>";

    foreach(var_a0e88660bda69230 in level.var_3420c3b459efe467.var_d1582e8bfcf16d26) {
      var_c64fc6ff1bd93e19 += "<dev string:x1de>" + var_a0e88660bda69230 + "<dev string:x1de>";
    }

    iprintlnbold("<dev string:x1e0>" + var_c64fc6ff1bd93e19);
    return;
  }

  if(var_8bb25cabe74d6fba == "<dev string:x1f4>") {
    if(level.var_3420c3b459efe467.var_7be076c9078045aa != 2) {
      return;
    }

    path = level.var_3420c3b459efe467.var_aeed379e47cb1b23.paths[level.var_3420c3b459efe467.var_aeed379e47cb1b23.var_b915c9e510df0c37.var_3bd0ce298a91260d];
    iprintlnbold("<dev string:x1f6>" + level.var_3420c3b459efe467.var_aeed379e47cb1b23.script_noteworthy + "<dev string:x206>" + path["<dev string:x20b>"]);
  }
}

function private function_8c2b1fcf33952d70(parameters) {
  iprintlnbold("<dev string:x210>");
  level utility::flag_set("<dev string:x262>");
  waitframe();
  level utility::flag_clear("<dev string:x262>");
}

# /