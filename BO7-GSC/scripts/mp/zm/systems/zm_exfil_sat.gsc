/**************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\systems\zm_exfil_sat.gsc
**************************************************/

#using scripts\mp\overlord.gsc;
#using script_16ea1b94f0f381b3;
#using scripts\mp\zm\systems\zm_exfil.gsc;
#using scripts\mp\zm\systems\zm_laststand.gsc;
#using script_194f8050b4a6d3a1;
#using scripts\mp\zm\systems\agent_manager.gsc;
#using scripts\mp\zm\spawners\zone_spawner.gsc;
#using scripts\mp\zm\systems\zm_fasttravel.gsc;
#using scripts\mp\interaction.gsc;
#using scripts\mp\br\gametypes\br_public.gsc;
#using scripts\mp\zm\zm_player.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using script_44cd18225e55c2ac;
#using script_49e4a4c208f44b76;
#using scripts\mp\br\gametypes\br_utility.gsc;
#using script_4bf223434bdc0646;
#using scripts\mp\zm\systems\zm_round_spawning.gsc;
#using script_4f9ce8d249a99f4a;
#using scripts\mp\zm\systems\zm_vo.gsc;
#using script_6995a3eb7d571a9f;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\mp\zm\systems\zm_round_logic.gsc;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using scripts\mp\content_manager.gsc;
#using script_7c5632db7555b4f5;
#using script_7ebf3468c1644f46;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using script_d661692006989e6;
#using scripts\common\ai;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\system;
#using scripts\common\throttle;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\calloutmarkerping;
#using scripts\mp\gamescore;
#using scripts\mp\hud_message;
#using scripts\mp\matchdata;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\playerlogic;

#namespace namespace_6538eb3d75c4239b;

function private autoexec __init__system__() {
  system::register(#"zm_sat_exfil", undefined, &pre_init, &post_init);
}

function pre_init() {}

function post_init() {
  if(!isDefined(level.var_d59cf14644e9665e)) {
    level.var_d59cf14644e9665e = utility::getStruct("zm_exfil", "targetname");
  }

  if(!isDefined(level.var_d59cf14644e9665e)) {
    return;
  }

  level._effect["exfil_hvt_spawn_portal_vfx"] = loadfxasset("vfx_sat_levels_zm_firefly_phone_booth_spawn");
  level._effect["dark_energy_beam"] = loadfxasset("vfx_sat_levels_zm_firefly_phone_booth_active_beam");
  level._effect["dark_energy_explosion"] = loadfxasset("vfx_t10_levels_zm_quartz_transmit_armory_clearing_explode");
  level._effect["dark_energy_fly_vfx"] = loadfxasset("vfx_sat_levels_zm_firefly_phone_booth_trail");
  level._effect["energy_charged_cam_vfx"] = loadfxasset("vfx_sat_zm_exfil_camera");
  level._effect["exfil_area_vfx"] = loadfxasset("vfx_sat_mark_evacuation_area");
  level._effect["hvt_energy_beam"] = loadfxasset("vfx_sat_levels_zm_firefly_phone_booth_active_beam");
  level utility::flag_wait("scriptables_ready");
  function_374b5d81a47f2090();
  level.var_d59cf14644e9665e function_53179dc52eae87c0();
  function_e6d25909c7962ebf("disable");
  level.zm_exfil_throttle = throttle::throttle_initialize("zm_exfil_throttle", 3, level.framedurationseconds);
  level utility::flag_set("rbz_allow_exfil");
  utility::registersharedfunc(#"zm_exfil", #"hash_631bbf5b40b743ec", &function_854bf01376ad2493);
  zm_quest::function_3c363613c60958f5("exfil_start");
  content_manager::function_b22ad8ec92b40d3d("exfil", &content_manager::function_5d04e50a29a2142c, &function_c4fd4bb2713ee299, &function_808b25c17cbd5c92);
  callback::add("on_round_start", &on_round_start);
  callback::add("on_round_end", &on_round_end);

  function_f9d0937c45acb483();

  if(getdvarint(@ "hash_af9f3b894ff6a556", 0)) {
    level thread function_5f8dd7f4c8fd2bd9(1800);
  }
}

function private function_6cfdc47bfec6eef4(str_fx_name, v_origin) {
  if(level utility::flag("use_custom_exfil_vfx") && isDefined(level._effect[str_fx_name + "_custom"])) {
    str_fx_name += "_custom";
  }

  playFX(level._effect[str_fx_name], v_origin);
}

function private function_da7dcd71b3d2c834(str_fx_name) {
  if(level utility::flag("use_custom_exfil_vfx")) {
    return (str_fx_name + "_custom");
  }

  return str_fx_name;
}

function function_5f8dd7f4c8fd2bd9(var_2e9555c142dc3d74) {
  level utility::flag_clear("rbz_allow_exfil");
  level.var_ae6ec3d5ec830a1 = 1;
  level thread function_308d6096485c73dd(var_2e9555c142dc3d74);
}

function private function_308d6096485c73dd(var_2e9555c142dc3d74) {
  self notify(#"hash_4306d5e697b89cab");
  self endon(#"hash_4306d5e697b89cab");
  level endon(#"game_ended");

  if(!isDefined(var_2e9555c142dc3d74)) {
    var_2e9555c142dc3d74 = 21600;
  }

  utility::flag_wait("begin_round_logic");
  var_989a85c171fa19b7 = gettime();

  while(true) {
    var_4aecf4a42bd3345b = gettime() - var_989a85c171fa19b7;
    var_e178ed096c704725 = getdvarint(@ "hash_1b68e1153add8a89", var_2e9555c142dc3d74) * 1000;

    if(var_4aecf4a42bd3345b >= var_e178ed096c704725) {
      msg = level utility::waittill_any_return("bgb_time_out_on_round_end", "on_round_end");

      if(msg == "bgb_time_out_on_round_end") {
        level utility::waittill_any_timeout(15, "on_round_end");
        continue;
      }

      foreach(player in level.players) {
        player.var_6668cc2adaf417ca = 1;
      }

      function_e6d25909c7962ebf("available");
      a_alive_players = utility::get_alive_players();
      var_688192361f9f8f3d = utility::get_array_of_closest(a_alive_players[0].origin, level.var_d59cf14644e9665e.var_c7cfc464905e7bcd);

      foreach(s_exfil in var_688192361f9f8f3d) {
        if(!isDefined(s_exfil.interact)) {
          continue;
        }

        level.var_d1c505330bef7d45 = undefined;
        a_alive_players = utility::get_alive_players();
        utility::flag_clear("zm_vote_active");
        b_success = s_exfil.interact function_cc7cbc67cac45bf1(a_alive_players[0]);

        if(b_success) {
          game["telemetry"].var_ade14de06a57e010 = 1;
          level.var_fe9e4f6f7a5b0965 = 1;
          return;
        }
      }
    }

    wait 1;
  }
}

function function_854bf01376ad2493() {
  level endon(#"game_ended");
  level utility::flag_wait("sat_exfil_game_over_scene_played");
  wait 10;
}

function function_374b5d81a47f2090() {
  if(!isDefined(level.var_d59cf14644e9665e)) {
    level.var_d59cf14644e9665e = utility::getStruct("zm_exfil", "targetname");
  }

  if(isDefined(level.var_d59cf14644e9665e.var_1abed65063896f65)) {
    return;
  }

  var_5f6b32dd7bd76afc = getscriptbundlenames("zmsatexfilsettings");
  var_67616c3b20fb7f53 = function_22bd469b7d3ee894(var_5f6b32dd7bd76afc);
  var_b0a50984b82946f1 = getscriptbundle(var_67616c3b20fb7f53);

  if(!isDefined(var_b0a50984b82946f1)) {
    return;
  }

  level.var_d59cf14644e9665e.var_60451de0b132b4cd = var_b0a50984b82946f1.var_60451de0b132b4cd;
  level.var_d59cf14644e9665e.var_9443086510150b8e = var_b0a50984b82946f1.var_9443086510150b8e;
  level.var_d59cf14644e9665e.var_9d0258e8e88f9640 = var_b0a50984b82946f1.var_9d0258e8e88f9640;
  level.var_d59cf14644e9665e.var_368ab947748c1692 = var_b0a50984b82946f1.var_368ab947748c1692;
  level.var_d59cf14644e9665e.var_9fc2271010a97eb = var_b0a50984b82946f1.var_9fc2271010a97eb;
  level.var_d59cf14644e9665e.var_8bebb26a2e66edb1 = var_b0a50984b82946f1.var_dc790c8b4c8b7abc;
  level.var_d59cf14644e9665e.var_8ac805a964a915a2 = var_b0a50984b82946f1.exfiltimelimit;
  level.var_d59cf14644e9665e.var_c7361e742d32caab = var_b0a50984b82946f1.var_c7361e742d32caab;
  level.var_d59cf14644e9665e.var_3c8ba041e5770316 = var_b0a50984b82946f1.var_3c8ba041e5770316;
  level.var_d59cf14644e9665e.var_648d02accc079541 = var_b0a50984b82946f1.var_648d02accc079541;
  level.var_d59cf14644e9665e.var_f5327ec3103427b5 = var_b0a50984b82946f1.var_f5327ec3103427b5;
  level.var_d59cf14644e9665e.var_1d5da24652eeb2a4 = var_b0a50984b82946f1.var_1d5da24652eeb2a4;
  level.var_d59cf14644e9665e.var_1d5da24652eeb2a4 = var_b0a50984b82946f1.var_1d5da24652eeb2a4;
  level.var_d59cf14644e9665e.var_69dff7c1809931cc = [];
  level.var_d59cf14644e9665e.var_10c0281725395dde = [];
  level.var_d59cf14644e9665e.var_2620ba4bfbc1a7fe = var_b0a50984b82946f1.var_2620ba4bfbc1a7fe ?? 5;
  level.var_d59cf14644e9665e.var_55bdde1b903c0550 = var_b0a50984b82946f1.var_55bdde1b903c0550;

  foreach(element in var_b0a50984b82946f1.var_96396cc381ddc3c7) {
    level.var_d59cf14644e9665e.var_69dff7c1809931cc[level.var_d59cf14644e9665e.var_69dff7c1809931cc.size] = element.subclass;
  }

  if(isDefined(var_b0a50984b82946f1.var_fad87452aea72056)) {
    level.var_d59cf14644e9665e.var_5d36042a94f277fa = [];

    foreach(element in var_b0a50984b82946f1.var_fad87452aea72056) {
      level.var_d59cf14644e9665e.var_5d36042a94f277fa[level.var_d59cf14644e9665e.var_5d36042a94f277fa.size] = element.subclass;
    }
  }

  foreach(element in var_b0a50984b82946f1.var_10c0281725395dde) {
    if(!isDefined(level.var_d59cf14644e9665e.var_10c0281725395dde[element.sublocationname])) {
      level.var_d59cf14644e9665e.var_10c0281725395dde[element.sublocationname] = spawnStruct();
    }

    level.var_d59cf14644e9665e.var_10c0281725395dde[element.sublocationname].sublocationsize = int(element.sublocationsize);
  }

  level.var_d59cf14644e9665e.var_dbfc57b46719ecfd = var_b0a50984b82946f1.var_dbfc57b46719ecfd;
  level.var_d59cf14644e9665e.var_c3d74588ec89ed6c = var_b0a50984b82946f1.var_c3d74588ec89ed6c;
  level.var_d59cf14644e9665e.var_528f7bd73acf7734 = var_b0a50984b82946f1.var_528f7bd73acf7734;
  level.var_d59cf14644e9665e.var_475baef5c7628029 = var_b0a50984b82946f1.var_475baef5c7628029;
  level.var_d59cf14644e9665e.var_bdae60804c3326c8 = var_b0a50984b82946f1.var_bdae60804c3326c8;
  level.var_d59cf14644e9665e.var_e1695707c19c3d9d = var_b0a50984b82946f1.var_e1695707c19c3d9d;
  level.var_d59cf14644e9665e.var_de2b84d676c3afec = var_b0a50984b82946f1.var_de2b84d676c3afec;
  level.var_d59cf14644e9665e.var_d3d0e039b1d275b4 = var_b0a50984b82946f1.var_d3d0e039b1d275b4;
  level.var_d59cf14644e9665e.var_dbe53c05a8f45aa9 = var_b0a50984b82946f1.var_dbe53c05a8f45aa9;
  level.var_d59cf14644e9665e.var_6ccc7e5ec20a4d48 = var_b0a50984b82946f1.var_6ccc7e5ec20a4d48;
  level.var_d59cf14644e9665e.var_bc2f90154f6bdb47 = var_b0a50984b82946f1.var_bc2f90154f6bdb47;
  level.var_d59cf14644e9665e.var_4dbd024e110745d0 = var_b0a50984b82946f1.var_6af459865458555c;
  level.var_d59cf14644e9665e.var_86b9f726f091b618 = var_b0a50984b82946f1.var_5dcb3efec6ce0d4c;
  level.var_d59cf14644e9665e.interactionicon = var_b0a50984b82946f1.var_76851fd112fea27b;
  level.var_d59cf14644e9665e.objectiveicon = var_b0a50984b82946f1.exfilobjectiveicon;
  level.var_d59cf14644e9665e.var_c1d10a2f7991e2e2 = [];
  level.var_d59cf14644e9665e.var_c1d10a2f7991e2e2["available"] = spawnStruct();
  level.var_d59cf14644e9665e.var_c1d10a2f7991e2e2["available"].title = var_b0a50984b82946f1.var_b50fd22a2e6eb146.title;
  level.var_d59cf14644e9665e.var_c1d10a2f7991e2e2["available"].description = var_b0a50984b82946f1.var_b50fd22a2e6eb146.description;
  level.var_d59cf14644e9665e.var_c1d10a2f7991e2e2["available"].button = var_b0a50984b82946f1.var_b50fd22a2e6eb146.button;
  level.var_d59cf14644e9665e.var_c1d10a2f7991e2e2["fasttravel"] = spawnStruct();
  level.var_d59cf14644e9665e.var_c1d10a2f7991e2e2["fasttravel"].title = var_b0a50984b82946f1.var_f857ff6d71b6884d.title;
  level.var_d59cf14644e9665e.var_c1d10a2f7991e2e2["fasttravel"].description = var_b0a50984b82946f1.var_f857ff6d71b6884d.description;
  level.var_d59cf14644e9665e.var_c1d10a2f7991e2e2["fasttravel"].button = var_b0a50984b82946f1.var_f857ff6d71b6884d.button;
  level.var_d59cf14644e9665e.var_c1d10a2f7991e2e2["exit"] = spawnStruct();
  level.var_d59cf14644e9665e.var_c1d10a2f7991e2e2["exit"].title = var_b0a50984b82946f1.var_3023be873d56c457.title;
  level.var_d59cf14644e9665e.var_c1d10a2f7991e2e2["exit"].description = var_b0a50984b82946f1.var_3023be873d56c457.description;
  level.var_d59cf14644e9665e.var_c1d10a2f7991e2e2["exit"].button = var_b0a50984b82946f1.var_3023be873d56c457.button;
  function_24b07fa711a26fa9();
}

function function_22bd469b7d3ee894(var_c2c4feee856ed83e) {
  if(var_c2c4feee856ed83e.size <= 1) {
    return % "hash_c0839ba8e63b548";
  }

  var_fdffff8320fbecc0 = [];

  foreach(var_694c439bafe1dda1 in var_c2c4feee856ed83e) {
    var_47d914a9930914ac = getscriptbundle(var_694c439bafe1dda1);

    if(isDefined(var_47d914a9930914ac.var_d5a9f257ee10e89)) {
      if(var_47d914a9930914ac.var_d5a9f257ee10e89 == game_utility::getgametype()) {
        return var_694c439bafe1dda1;
      }

      continue;
    }

    if(var_694c439bafe1dda1 != % "hash_c0839ba8e63b548") {
      var_fdffff8320fbecc0[var_fdffff8320fbecc0.size] = var_694c439bafe1dda1;
    }
  }

  if(var_fdffff8320fbecc0.size == 0) {
    return % "hash_c0839ba8e63b548";
  }

  return var_fdffff8320fbecc0[0];
}

function on_round_start(params) {
  if(utility::callsharedfunc(#"zombie", #"hash_8b52dcc4e869e5e5")) {
    on_round_end(params, 1);
  }
}

function on_round_end(params, var_e388a39e979aa425) {
  if(level.var_f26901c860968ae9) {
    return;
  }

  if(!isarray(level.var_d59cf14644e9665e.var_c7cfc464905e7bcd) || level.var_d59cf14644e9665e.var_c7cfc464905e7bcd.size == 0 || isDefined(level.var_d59cf14644e9665e.var_d867cc41c15a2fd1)) {
    return;
  }

  if(level.var_ae6ec3d5ec830a1) {
    return;
  }

  if(utility::flag("exfil_start")) {
    return;
  }

  var_ce3ed9b3b5f106bc = zm_utility::get_round_number();

  if(var_e388a39e979aa425) {
    var_ce3ed9b3b5f106bc--;
  }

  if(var_ce3ed9b3b5f106bc >= 10 && int(var_ce3ed9b3b5f106bc) % 5 == 0 || level.var_f78688c167b4bb9d) {
    level thread zm_exfil::function_3b2df1e6755a8537(var_ce3ed9b3b5f106bc);
    level thread function_21a86762c018a414();
  }
}

function function_21a86762c018a414() {
  self notify(#"hash_8d9d59c64cfc6002");
  self endon(#"hash_8d9d59c64cfc6002");
  level endon(#"game_ended");
  level endon(#"exfil_start");
  level utility::flag_wait("rbz_allow_exfil");
  function_e6d25909c7962ebf("available");
  function_ca4b478da8448624(1);
  level val::set("task_exfil", "task_logic_activate", 0);
  level utility::flag_set("exfil_window_active");
  var_f9073b9a68fe2fe = level.var_d59cf14644e9665e.var_3c8ba041e5770316;
  var_e8faf713c5403d27 = utility::flag("rbz_allow_exfil");

  while(var_f9073b9a68fe2fe > 0 || level.var_4d146d09c3834279) {
    if(var_e8faf713c5403d27 && !utility::flag("rbz_allow_exfil")) {
      level utility::flag_clear("exfil_window_active");
      function_ca4b478da8448624(0, 0);
      var_e8faf713c5403d27 = 0;
    } else if(!var_e8faf713c5403d27 && utility::flag("rbz_allow_exfil")) {
      function_ca4b478da8448624(1, 0);
      level utility::flag_set("exfil_window_active");
      var_e8faf713c5403d27 = 1;
    }

    wait 1;
    var_f9073b9a68fe2fe -= 1;
  }

  level utility::flag_clear("exfil_window_active");
  level val::reset("task_exfil", "task_logic_activate");
  function_e6d25909c7962ebf("disable");
  function_ca4b478da8448624(0);
}

function function_ca4b478da8448624(b_show, var_1bc308edf1a51162 = 1) {
  foreach(s_exfil in level.var_d59cf14644e9665e.var_c7cfc464905e7bcd) {
    if(!isDefined(s_exfil.var_c6883f07ae9a466)) {
      var_c6883f07ae9a466 = objidpoolmanager::requestobjectiveid(1);
      s_exfil.var_c6883f07ae9a466 = var_c6883f07ae9a466;

      if(s_exfil.scriptable) {
        calloutmarkerping::function_9bd4bf4f8fe74b16(s_exfil.scriptable, s_exfil.var_c6883f07ae9a466, 6);
      }

      objidpoolmanager::objective_add_objective(s_exfil.var_c6883f07ae9a466, "current", self.origin, level.var_d59cf14644e9665e.objectiveicon, "icon_regular");
      objidpoolmanager::update_objective_setbackground(s_exfil.var_c6883f07ae9a466, 1);
      objidpoolmanager::update_objective_position(s_exfil.var_c6883f07ae9a466, s_exfil.origin + (0, 0, 50));
      objidpoolmanager::function_de3fb937d4f45f38(s_exfil.var_c6883f07ae9a466, 100, 70);
      objective_setlabel(s_exfil.var_c6883f07ae9a466, &"shared_hintstrings/exfil");
      objective_setplayintro(s_exfil.var_c6883f07ae9a466, 0);

      foreach(player in level.players) {
        objective_addclienttomask(s_exfil.var_c6883f07ae9a466, player);
        objective_showtoplayersinmask(s_exfil.var_c6883f07ae9a466);
      }
    }

    if(b_show) {
      s_exfil utility::ent_flag_set("exfil_phone_booth_active");

      foreach(player in level.players) {
        player thread function_2c9de8bd6c87cea7();
      }

      continue;
    }

    level notify(#"hash_ec6654c49ad9e02b");
    s_exfil utility::ent_flag_clear("exfil_phone_booth_active");

    if(!objidpoolmanager::function_fb05d646a96ed99e(s_exfil.var_c6883f07ae9a466)) {
      objidpoolmanager::returnobjectiveid(s_exfil.var_c6883f07ae9a466);
    }

    s_exfil.var_c6883f07ae9a466 = undefined;
  }

  if(b_show) {
    if(var_1bc308edf1a51162) {
      wait 0.5;
      utility::array_thread(level.players, &hud_message::showsplash, "cp_mp_exfil_ready");
    }
  }

  setomnvar("ui_is_exfil_available", b_show);
}

function function_fc7d35392371aadd() {
  foreach(s_exfil in level.var_d59cf14644e9665e.var_c7cfc464905e7bcd) {
    if(s_exfil utility::ent_flag("exfil_phone_booth_active")) {
      return true;
    }
  }

  return false;
}

function function_38f731e2eb1871b0(player) {
  if(!isalive(player)) {
    return false;
  }

  if(player.var_3edb080f749fcb9c) {
    return false;
  }

  return true;
}

function function_2c9de8bd6c87cea7() {
  level endon(#"game_ended");
  self endon(#"disconnect");
  level endon(#"hash_ec6654c49ad9e02b");

  while(true) {
    if(!function_38f731e2eb1871b0(self)) {
      foreach(s_exfil in level.var_d59cf14644e9665e.var_c7cfc464905e7bcd) {
        if(isDefined(s_exfil.var_c6883f07ae9a466)) {
          objidpoolmanager::objective_playermask_hidefrom(s_exfil.var_c6883f07ae9a466, self);
        }
      }

      wait 0.1;
      continue;
    }

    var_33a48fe6ff621900 = sortbydistance(level.var_d59cf14644e9665e.var_c7cfc464905e7bcd, self.origin);

    if(!isDefined(var_33a48fe6ff621900)) {
      wait 0.1;
      continue;
    }

    var_b6e77594861d3773 = 0;

    for(i = 0; i < var_33a48fe6ff621900.size; i++) {
      var_c04568f659618389 = var_33a48fe6ff621900[i];

      if(!isDefined(var_c04568f659618389.var_c6883f07ae9a466)) {
        continue;
      }

      if(distancesquared(self.origin, var_c04568f659618389.origin) <= squared(var_c04568f659618389.script_radius) && i == 0) {
        objidpoolmanager::objective_playermask_addshowplayer(var_c04568f659618389.var_c6883f07ae9a466, self);
        var_b6e77594861d3773 = 1;
        continue;
      }

      objidpoolmanager::objective_playermask_hidefrom(var_c04568f659618389.var_c6883f07ae9a466, self);
    }

    if(!var_b6e77594861d3773) {
      for(i = 0; i < var_33a48fe6ff621900.size; i++) {
        if(!isDefined(var_33a48fe6ff621900[i].var_c6883f07ae9a466)) {
          continue;
        }

        var_c04568f659618389 = var_33a48fe6ff621900[i];

        if(i < level.var_d59cf14644e9665e.var_c7361e742d32caab) {
          objidpoolmanager::objective_playermask_addshowplayer(var_c04568f659618389.var_c6883f07ae9a466, self);
          continue;
        }

        objidpoolmanager::objective_playermask_hidefrom(var_c04568f659618389.var_c6883f07ae9a466, self);
      }
    }

    wait 0.1;
  }
}

function function_e6d25909c7962ebf(str_state, var_1a26599ccad01b93) {
  foreach(s_exfil in level.var_d59cf14644e9665e.var_c7cfc464905e7bcd) {
    if(s_exfil == var_1a26599ccad01b93) {
      continue;
    }

    s_exfil.states = str_state;

    switch (str_state) {
      case #"hash_c1c88ef798270243":
        s_exfil function_bb6c83c5d8558eb1(0, 0, 0);

        if(s_exfil.scriptable) {
          s_exfil.scriptable utility::function_32b24db3127bff40("anim", "close");
          s_exfil.scriptable utility::function_32b24db3127bff40("objective", "on");
          calloutmarkerping::function_ab4e5514677fba94(s_exfil.scriptable);
        }

        break;
      case #"hash_a88617e0414db78":
        s_exfil function_bb6c83c5d8558eb1(1, 0, 1);
        break;
      case #"hash_bee8aefcdf5a9a8f":
        s_exfil function_bb6c83c5d8558eb1(0, 1, 0);

        if(s_exfil.scriptable) {
          s_exfil.scriptable utility::function_32b24db3127bff40("objective", "on");
        }

        break;
      case #"hash_fdfc392e8f7ce863":
        s_exfil function_bb6c83c5d8558eb1(1, 1, 0);

        if(s_exfil.scriptable) {
          s_exfil.scriptable utility::function_32b24db3127bff40("anim", "open");
          calloutmarkerping::function_ab4e5514677fba94(s_exfil.scriptable);
        }

        break;
      case #"hash_7c31479cf04292f":
        s_exfil function_bb6c83c5d8558eb1(1, 1, 0);
        break;
    }
  }
}

function function_67ea1c632232000e(str_state, original_position) {
  [s_exfil] = sortbydistance(level.var_d59cf14644e9665e.var_c7cfc464905e7bcd, original_position);
  s_exfil.states = str_state;

  switch (str_state) {
    case #"hash_c1c88ef798270243":
      s_exfil function_bb6c83c5d8558eb1(0, 0, 0);
      break;
    case #"hash_a88617e0414db78":
      s_exfil function_bb6c83c5d8558eb1(1, 0, 1);
      break;
    case #"hash_bee8aefcdf5a9a8f":
      s_exfil function_bb6c83c5d8558eb1(0, 1, 0);
      break;
    case #"hash_fdfc392e8f7ce863":
      s_exfil function_bb6c83c5d8558eb1(1, 1, 0);
      break;
    case #"hash_7c31479cf04292f":
      s_exfil function_bb6c83c5d8558eb1(1, 1, 0);
      break;
  }

  if(!isDefined(s_exfil.var_c6883f07ae9a466)) {
    var_c6883f07ae9a466 = objidpoolmanager::requestobjectiveid(1);
    s_exfil.var_c6883f07ae9a466 = var_c6883f07ae9a466;
    objidpoolmanager::objective_add_objective(s_exfil.var_c6883f07ae9a466, "current", self.origin, level.var_d59cf14644e9665e.objectiveicon, "icon_regular");
    objidpoolmanager::update_objective_setbackground(s_exfil.var_c6883f07ae9a466, 1);
    objidpoolmanager::update_objective_position(s_exfil.var_c6883f07ae9a466, s_exfil.origin + (0, 0, 50));
    objective_setlabel(s_exfil.var_c6883f07ae9a466, &"shared_hintstrings/exfil");
    objective_setplayintro(s_exfil.var_c6883f07ae9a466, 0);

    foreach(player in level.players) {
      objective_addclienttomask(s_exfil.var_c6883f07ae9a466, player);
      objective_showtoplayersinmask(s_exfil.var_c6883f07ae9a466);
    }
  }

  return s_exfil;
}

function function_bb6c83c5d8558eb1(var_a869d16693c12f35 = 1, var_ce24080e00c3ee85 = 1, var_414c8a7d6e5c4900 = 1) {
  if(isDefined(self.interact)) {
    if(var_a869d16693c12f35) {
      self.interact utility::function_32b24db3127bff40("base", "small");
    } else {
      self.interact utility::function_32b24db3127bff40("base", "off");
    }
  }

  if(isDefined(self.scriptable)) {
    if(var_ce24080e00c3ee85) {
      if(level utility::flag("use_custom_exfil_vfx") && self.scriptable getscriptableparthasstate("fx", self.states + "_custom")) {
        self.scriptable utility::function_32b24db3127bff40("fx", self.states + "_custom");
      } else {
        self.scriptable utility::function_32b24db3127bff40("fx", self.states);
      }
    } else {
      self.scriptable utility::function_32b24db3127bff40("fx", "off");
    }
  }

  if(isDefined(self.scriptable)) {
    if(var_414c8a7d6e5c4900) {
      self.scriptable utility::function_32b24db3127bff40("sfx", "on");
      return;
    }

    self.scriptable utility::function_32b24db3127bff40("sfx", "off");
  }
}

function function_53179dc52eae87c0() {
  var_c7cfc464905e7bcd = utility::getStructArray(self.target, "targetname");
  var_a5051245410eb180 = [];

  foreach(s_exfil in var_c7cfc464905e7bcd) {
    if(s_exfil content_manager::function_e0f0562adcd2c071()) {
      var_a5051245410eb180[var_a5051245410eb180.size] = s_exfil;
    }
  }

  assert(isarray(var_a5051245410eb180) && var_a5051245410eb180.size != 0, "<dev string:x24>");
  level.var_d59cf14644e9665e.var_c7cfc464905e7bcd = var_a5051245410eb180;

  foreach(var_d3ca73a9b551e263 in level.var_d59cf14644e9665e.var_c7cfc464905e7bcd) {
    var_d3ca73a9b551e263.states = "disable";
    var_d3ca73a9b551e263 function_50e4131b11f82b59();
    var_d3ca73a9b551e263.scriptable = spawnscriptable(level.var_d59cf14644e9665e.var_60451de0b132b4cd, var_d3ca73a9b551e263.origin, var_d3ca73a9b551e263.angles);
    var_d3ca73a9b551e263.interact = spawnscriptable("zm_sat_exfil_scriptable_interact", var_d3ca73a9b551e263.var_b03fab8f4be015ad.origin);

    if(!isDefined(var_d3ca73a9b551e263.script_radius)) {
      var_d3ca73a9b551e263.script_radius = 10000;
    }

    var_d3ca73a9b551e263.var_5542f497e2de8809 = level.var_d59cf14644e9665e.var_10c0281725395dde[var_d3ca73a9b551e263.script_noteworthy].sublocationsize ?? 1250;

    if(isDefined(var_d3ca73a9b551e263.interact)) {
      var_d3ca73a9b551e263.interact.s_exfil = var_d3ca73a9b551e263;
      interaction::function_2558ae94964fd952(var_d3ca73a9b551e263.interact, &function_cc7cbc67cac45bf1, undefined, undefined, &function_ac8d0e7bd667ef23);
      var_d3ca73a9b551e263.interact interaction::function_e4a4753e6eac02d7();
    }

    var_d3ca73a9b551e263 utility::callsharedfunc(#"zombie", #"hash_896b88a46f6a4c15", "exfil");
  }
}

function function_50e4131b11f82b59() {
  var_3010f232fa3880d9 = utility::getStructArray(self.target, "targetname");
  assert(isarray(var_3010f232fa3880d9) && var_3010f232fa3880d9.size != 0, "<dev string:x60>");

  foreach(pos in var_3010f232fa3880d9) {
    if(pos.script_noteworthy == "hvt_spawn_pos") {
      self.hvt_spawn_pos = pos;
      continue;
    }

    if(pos.script_noteworthy == "teleport_pos") {
      self.teleport_pos = pos;
      continue;
    }

    if(pos.script_noteworthy == "interact") {
      self.var_b03fab8f4be015ad = pos;
      continue;
    }

    if(pos.script_noteworthy == "override_exfil_center") {
      self.override_exfil_center = pos;
    }
  }
}

function function_ac8d0e7bd667ef23(usable, player) {
  if(utility::flag("zm_vote_active") || !zm_quest::function_f98968f17772726c(1, ["exfil_start"]) || player.var_1a98782093ca2c08 || player.interactions_disabled && !usable.var_69c82d94dce882a5 || !level val::get("allow_exfil") || usable.var_3604ebf28ebcdb39) {
    return {
      #string: &"", #type: "HINT_NOBUTTON"};
  }

  if(!isDefined(usable.s_exfil) || usable.s_exfil.states == "active") {
    return {
      #string: &"", #type: "HINT_NOBUTTON"};
  }

  return {
    #icon: level.var_d59cf14644e9665e.interactionicon, #buttoncallout: level.var_d59cf14644e9665e.var_c1d10a2f7991e2e2[usable.s_exfil.states].button, #description: level.var_d59cf14644e9665e.var_c1d10a2f7991e2e2[usable.s_exfil.states].description, #title: level.var_d59cf14644e9665e.var_c1d10a2f7991e2e2[usable.s_exfil.states].title, #string: &"shared_hintstrings/exfil_start_use_sat", #type: "HINT_BUTTON"};
}

function function_cc7cbc67cac45bf1(player) {
  if(utility::flag("zm_vote_active") || !zm_quest::function_f98968f17772726c(1, ["exfil_start"]) || player.var_1a98782093ca2c08 || !level val::get("allow_exfil") || self.var_3604ebf28ebcdb39) {
    return;
  }

  if(!isDefined(self.s_exfil)) {
    return;
  }

  if(self.s_exfil.states == "active") {
    return;
  }

  switch (self.s_exfil.states) {
    case #"hash_a88617e0414db78":
      level callback::callback("zm_sat_exfil_vote_initiated");
      level.var_d59cf14644e9665e.var_d867cc41c15a2fd1 = self.s_exfil;
      level.var_d59cf14644e9665e.activator = player;
      level.var_d59cf14644e9665e.var_d867cc41c15a2fd1.scriptable utility::function_32b24db3127bff40("anim", "open");
      var_3faf858e79cd17bb = spawnStruct();
      var_3faf858e79cd17bb.header = &"hash_510efaac2b9620ac";
      var_3faf858e79cd17bb.var_13b821efe9485acc = level.var_d59cf14644e9665e.var_4dbd024e110745d0;
      var_3faf858e79cd17bb.description = level.var_d59cf14644e9665e.var_86b9f726f091b618;
      var_3faf858e79cd17bb.var_6c8c12c741515514 = 1;

      if(level.players.size == 1) {
        var_3faf858e79cd17bb.var_926b5e4bfc8821e8 = [player];
        level thread function_225afb92969abdfd(var_3faf858e79cd17bb, 1);
        return 1;
      } else {
        foreach(e_player in level.players) {
          if(isalive(player)) {
            if(isPlayer(e_player) && soundexists("uin_ob_splash_exfil_available")) {
              e_player playlocalsound("uin_ob_splash_exfil_available");
            }

            e_player thread hud_message::showsplash("zm_exfil_initiated", undefined, player);
          }
        }
      }

      level thread zm_quest::function_c18b4d9b23790934(player, var_3faf858e79cd17bb, &function_225afb92969abdfd, 0.5, level.var_d59cf14644e9665e.var_9fc2271010a97eb ?? 15, 0, 1);
      return 1;
    case #"hash_fdfc392e8f7ce863":
      level thread function_a3e72946f92db23f(player);
      break;
    case #"hash_cf84b0041cf92be5":
      level thread function_29042ff5bd626104(player);
      break;
  }
}

function function_8ad47476a1273ccb(params) {
  newhealth = self.health - params.idamage;

  if(newhealth <= 150) {
    self.health = 150;
  }
}

function function_952ebe590ae54bac() {
  level endon(#"game_ended");

  if(!isDefined(self.interact)) {
    return;
  }

  self.interact.var_3604ebf28ebcdb39 = 1;
  wait level.var_d59cf14644e9665e.var_368ab947748c1692;
  self.interact.var_3604ebf28ebcdb39 = 0;
}

function function_225afb92969abdfd(var_4757d34809a7954c, b_passed) {
  level endon(#"game_ended");

  foreach(player in level.players) {
    if(player) {
      player.var_472e2d036e427d3b = undefined;
    }
  }

  if(var_4757d34809a7954c.var_926b5e4bfc8821e8.size == 0) {
    level.var_d59cf14644e9665e.var_d867cc41c15a2fd1 thread function_952ebe590ae54bac();
    callback::callback("zm_sat_exfil_declined");
    return;
  } else {
    level.var_d59cf14644e9665e.var_926b5e4bfc8821e8 = function_b5a8500a6a96fbd4(var_4757d34809a7954c.var_926b5e4bfc8821e8);
  }

  level thread function_4d8cfb99e941e86c();
  setomnvar("ui_is_exfil_active", 1);
  level callback::callback("zm_exfil_started", {
    #var_957e9d25e3f9e03: level.var_d59cf14644e9665e.var_926b5e4bfc8821e8, #s_exfil: level.var_d59cf14644e9665e, #var_5a5626a7d4b2feb: level.var_d59cf14644e9665e.activator
  });
  level.var_916aae8097d37e9e = &function_32996f57d7652cac;

  if(level.var_d59cf14644e9665e.var_926b5e4bfc8821e8.size == level.players.size) {
    level.var_d59cf14644e9665e.var_ec79a780dfbb2ad7 = 1;
  }

  callback::add(#"player_death", &function_16ec67c3f3ee8f87);
  callback::add(#"player_disconnect", &function_16ec67c3f3ee8f87);
  callback::add("on_zombie_viper_eject", &function_fd0163c8bbedff53);
  level thread function_91abdecf0075c42a();
  level.var_d59cf14644e9665e.var_d867cc41c15a2fd1.states = "active";
  level utility::flag_set("exfil_start");
  wait 1;
  level utility::flag_set("exfil_active");
  level utility::flag_set("exfil_kill_hvt_start");
  function_ca4b478da8448624(0);
  zm_quest::function_61f7df5fddf96cd1();
  level musicbank_utility::function_5aca66c390aa347d(level.players, #"exfil");
  level.var_d59cf14644e9665e.var_d867cc41c15a2fd1 function_bb6c83c5d8558eb1(0, 1, 0);
  level.var_d59cf14644e9665e.var_d867cc41c15a2fd1 function_3eac0e6e5ed080d(string(level.var_d59cf14644e9665e.var_d867cc41c15a2fd1.var_5542f497e2de8809));
  function_e6d25909c7962ebf("fasttravel", level.var_d59cf14644e9665e.var_d867cc41c15a2fd1);
  level thread function_a8dd03453ad3f0d5();
  var_dd280264802c2ca0 = function_c51e7f107743f337();
  function_feae7068c6b1cb67();
  level thread function_f9c1fbf2b01845ea(var_dd280264802c2ca0);
  level thread function_22712be10b3582e3(var_dd280264802c2ca0);
  level waittill(#"hash_abee498883512ca8");
  level thread function_e39777516c0241e4(var_dd280264802c2ca0);
}

function function_fd0163c8bbedff53(params) {
  if(params.var_6c6162db63a5f98e == "exfil_spawned") {
    var_3017d07087bdb6c1 = level.var_a74764204d9643c;
    level.var_a74764204d9643c = undefined;

    if(isDefined(level.var_d59cf14644e9665e.var_d867cc41c15a2fd1.var_252e8e6c9dc02edd) && !objidpoolmanager::function_fb05d646a96ed99e(level.var_d59cf14644e9665e.var_d867cc41c15a2fd1.var_252e8e6c9dc02edd)) {
      objidpoolmanager::returnobjectiveid(level.var_d59cf14644e9665e.var_d867cc41c15a2fd1.var_252e8e6c9dc02edd);
    }

    level.var_d59cf14644e9665e.var_d550813bd98b6d66 = params.var_2b369b25435c6dbe;
    level.var_d59cf14644e9665e.var_d867cc41c15a2fd1.var_252e8e6c9dc02edd = zm_quest::function_dc297429579c6e7f("zm_sat_exfil_hvt", 1, "ui_icon_zm_objective", "icon_small_medium", "current", params.var_2b369b25435c6dbe, 100, undefined, undefined, 1, 1);
    params.var_2b369b25435c6dbe thread function_10415e2a28b3e7d0();
    level.var_a74764204d9643c = var_3017d07087bdb6c1;
  }
}

function function_16ec67c3f3ee8f87(params) {
  level thread function_6633fb63c580c1d6();
}

function function_6633fb63c580c1d6() {
  if(isDefined(level.var_d59cf14644e9665e.var_926b5e4bfc8821e8) && level.var_d59cf14644e9665e.var_926b5e4bfc8821e8.size != 0) {
    var_343afccde2833150 = 0;

    foreach(player in level.var_d59cf14644e9665e.var_926b5e4bfc8821e8) {
      if(player::isinlaststand(player)) {
        var_343afccde2833150 = 1;
        break;
      }
    }

    if(var_343afccde2833150) {
      return;
    }
  }

  var_741060df695c7f61 = zm_laststand::function_d96558297a3c2b2b(undefined, level.var_d59cf14644e9665e.var_926b5e4bfc8821e8);

  if(!var_741060df695c7f61) {
    level thread exfil_failed();
  }
}

function function_91abdecf0075c42a() {
  level endon(#"game_ended");
  var_dd280264802c2ca0 = function_c51e7f107743f337();
  var_958eb3d7915dabd5 = utility::function_b7f3d374aa10aa51("zone_def", "script_noteworthy", var_dd280264802c2ca0, 3000);
  level.var_d59cf14644e9665e.var_2c35e1f3da109a5e = [];

  foreach(struct in var_958eb3d7915dabd5) {
    if(isDefined(struct.script_zone_name)) {
      level.var_d59cf14644e9665e.var_2c35e1f3da109a5e[level.var_d59cf14644e9665e.var_2c35e1f3da109a5e.size] = struct.script_zone_name;
      zone_spawner::function_2ce7db1d59b307d8(struct.script_zone_name);
    }
  }

  level.var_d59cf14644e9665e.var_2c35e1f3da109a5e = arrayremoveduplicates(level.var_d59cf14644e9665e.var_2c35e1f3da109a5e);
  zm_quest::function_97dffdc4f7e787fe(0, level.var_d59cf14644e9665e.var_2c35e1f3da109a5e, undefined, undefined, 1, 0, 1, 1);
}

function function_feae7068c6b1cb67() {
  var_3017d07087bdb6c1 = level.var_a74764204d9643c;
  level.var_a74764204d9643c = undefined;
  level.var_d59cf14644e9665e.var_d867cc41c15a2fd1.var_c6883f07ae9a466 = zm_quest::function_b98d4144845ffc13("zm_sat_exfil", 1, "ui_icon_zm_objective", "icon_small_medium", "current", level.var_d59cf14644e9665e.var_d867cc41c15a2fd1.origin, (0, 0, 50)[2], &"shared_hintstrings/exfil", undefined, 1, 0);

  if(isDefined(level.var_d59cf14644e9665e.var_d867cc41c15a2fd1.var_c6883f07ae9a466)) {
    foreach(player in level.players) {
      objidpoolmanager::objective_playermask_hidefrom(level.var_d59cf14644e9665e.var_d867cc41c15a2fd1.var_c6883f07ae9a466, player);
    }
  }

  level.var_a74764204d9643c = var_3017d07087bdb6c1;
}

function function_f9c1fbf2b01845ea(var_dd280264802c2ca0) {
  if(isDefined(level.var_d59cf14644e9665e.var_d867cc41c15a2fd1.var_c6883f07ae9a466)) {
    var_fc0d83f3a8281f1c = level.var_d59cf14644e9665e.var_d867cc41c15a2fd1.var_5542f497e2de8809 > 0;

    foreach(player in level.players) {
      if(isalive(player) && function_38f731e2eb1871b0(player) && var_fc0d83f3a8281f1c && distancesquared(player.origin, var_dd280264802c2ca0) < squared(level.var_d59cf14644e9665e.var_d867cc41c15a2fd1.var_5542f497e2de8809)) {
        objidpoolmanager::objective_playermask_addshowplayer(level.var_d59cf14644e9665e.var_d867cc41c15a2fd1.var_c6883f07ae9a466, player);
      }
    }
  }

  level thread function_9f3ab2c455a846ef(var_dd280264802c2ca0);
}

function function_9f3ab2c455a846ef(var_dd280264802c2ca0) {
  level endon(#"game_ended");
  level endon(#"exfil_escape_step_start");
  level endon(#"exfil_failed");

  while(true) {
    var_fc0d83f3a8281f1c = level.var_d59cf14644e9665e.var_d867cc41c15a2fd1.var_5542f497e2de8809 > 0;

    foreach(player in level.players) {
      if(isalive(player)) {
        if(!function_38f731e2eb1871b0(player)) {
          if(isDefined(level.var_d59cf14644e9665e.var_d867cc41c15a2fd1.var_c6883f07ae9a466) && !objidpoolmanager::function_fb05d646a96ed99e(level.var_d59cf14644e9665e.var_d867cc41c15a2fd1.var_c6883f07ae9a466)) {
            objidpoolmanager::objective_playermask_hidefrom(level.var_d59cf14644e9665e.var_d867cc41c15a2fd1.var_c6883f07ae9a466, player);
          }

          if(isDefined(level.var_d59cf14644e9665e.var_d867cc41c15a2fd1.var_252e8e6c9dc02edd) && !objidpoolmanager::function_fb05d646a96ed99e(level.var_d59cf14644e9665e.var_d867cc41c15a2fd1.var_252e8e6c9dc02edd)) {
            objidpoolmanager::objective_playermask_hidefrom(level.var_d59cf14644e9665e.var_d867cc41c15a2fd1.var_252e8e6c9dc02edd, player);
          }

          continue;
        }

        if(var_fc0d83f3a8281f1c && distancesquared(player.origin, var_dd280264802c2ca0) < squared(level.var_d59cf14644e9665e.var_d867cc41c15a2fd1.var_5542f497e2de8809)) {
          if(isDefined(level.var_d59cf14644e9665e.var_d867cc41c15a2fd1.var_c6883f07ae9a466) && !objidpoolmanager::function_fb05d646a96ed99e(level.var_d59cf14644e9665e.var_d867cc41c15a2fd1.var_c6883f07ae9a466)) {
            objidpoolmanager::objective_playermask_hidefrom(level.var_d59cf14644e9665e.var_d867cc41c15a2fd1.var_c6883f07ae9a466, player);
          }

          if(isDefined(level.var_d59cf14644e9665e.var_d867cc41c15a2fd1.var_252e8e6c9dc02edd) && !objidpoolmanager::function_fb05d646a96ed99e(level.var_d59cf14644e9665e.var_d867cc41c15a2fd1.var_252e8e6c9dc02edd)) {
            objidpoolmanager::objective_playermask_addshowplayer(level.var_d59cf14644e9665e.var_d867cc41c15a2fd1.var_252e8e6c9dc02edd, player);
          }

          continue;
        }

        if(isDefined(level.var_d59cf14644e9665e.var_d867cc41c15a2fd1.var_c6883f07ae9a466) && !objidpoolmanager::function_fb05d646a96ed99e(level.var_d59cf14644e9665e.var_d867cc41c15a2fd1.var_c6883f07ae9a466)) {
          objidpoolmanager::objective_playermask_addshowplayer(level.var_d59cf14644e9665e.var_d867cc41c15a2fd1.var_c6883f07ae9a466, player);
        }

        if(isDefined(level.var_d59cf14644e9665e.var_d867cc41c15a2fd1.var_252e8e6c9dc02edd) && !objidpoolmanager::function_fb05d646a96ed99e(level.var_d59cf14644e9665e.var_d867cc41c15a2fd1.var_252e8e6c9dc02edd)) {
          objidpoolmanager::objective_playermask_addshowplayer(level.var_d59cf14644e9665e.var_d867cc41c15a2fd1.var_252e8e6c9dc02edd, player);
        }
      }
    }

    throttle::throttle_wait_in_queue(level.zm_exfil_throttle, level.var_d59cf14644e9665e);
  }
}

function function_22712be10b3582e3(var_dd280264802c2ca0) {
  level endon(#"game_ended");
  level endon(#"exfil_escape_step_start");
  level endon(#"exfil_failed");

  while(true) {
    if(!isDefined(level.var_d59cf14644e9665e.var_926b5e4bfc8821e8) || level.var_d59cf14644e9665e.var_926b5e4bfc8821e8.size == 0) {
      wait 1;
      continue;
    }

    var_fc0d83f3a8281f1c = level.var_d59cf14644e9665e.var_d867cc41c15a2fd1.var_5542f497e2de8809 > 0;

    foreach(player in level.var_d59cf14644e9665e.var_926b5e4bfc8821e8) {
      if(isalive(player) && var_fc0d83f3a8281f1c && distancesquared(player.origin, var_dd280264802c2ca0) > squared(level.var_d59cf14644e9665e.var_d867cc41c15a2fd1.var_5542f497e2de8809)) {
        if(!player utility::ent_flag("has_entered_exfil_area")) {
          continue;
        }

        if(!player utility::ent_flag("exfil_camera_vfx_played")) {
          player utility::ent_flag_set("exfil_camera_vfx_played");
          playfxontagforclients(level._effect["energy_charged_cam_vfx"], player, "j_head", player);
        }

        if(!isDefined(level.var_d59cf14644e9665e.attack_entity)) {
          level.var_d59cf14644e9665e.attack_entity = utility::spawn_model("tag_origin");
        }

        player dodamage(level.var_d59cf14644e9665e.var_9d0258e8e88f9640, player.origin, level.var_d59cf14644e9665e.attack_entity);
        continue;
      }

      if(!player utility::ent_flag("has_entered_exfil_area")) {
        player utility::ent_flag_set("has_entered_exfil_area");
      }

      if(player utility::ent_flag("exfil_camera_vfx_played")) {
        player utility::ent_flag_clear("exfil_camera_vfx_played");
        stopfxontagforclients(level._effect["energy_charged_cam_vfx"], player, "j_head", player);
      }
    }

    wait 1;
  }
}

function function_fd31b5e2c3ae17fe() {
  level endon(#"game_ended");

  if(!isDefined(level.var_d59cf14644e9665e.var_485e186edfa9f496)) {
    level.var_d59cf14644e9665e.var_485e186edfa9f496 = utility::spawn_model("tag_origin", level.var_d59cf14644e9665e.var_d867cc41c15a2fd1.origin + (0, 0, 50));
  }

  foreach(player in level.var_d59cf14644e9665e.var_926b5e4bfc8821e8) {
    if(!isDefined(player)) {
      return;
    }

    if(isDefined(player.var_32e8baf4eacfb2cd)) {
      return;
    }

    if(isDefined(player)) {
      str_fx = function_da7dcd71b3d2c834("dark_energy_beam");
      player.var_32e8baf4eacfb2cd = playfxontagsbetweenclients(level._effect[str_fx], player, "j_spine4", level.var_d59cf14644e9665e.var_485e186edfa9f496, "tag_origin");
    }
  }

  wait 3;

  foreach(player in level.var_d59cf14644e9665e.var_926b5e4bfc8821e8) {
    if(isDefined(player) && isDefined(player.var_32e8baf4eacfb2cd)) {
      player.var_32e8baf4eacfb2cd delete();
    }
  }
}

function function_e39777516c0241e4(var_dd280264802c2ca0) {
  level thread function_4aed135545a15d00(var_dd280264802c2ca0);

  if(isDefined(level.var_7e97ab6e80e19ffa)) {
    level thread function_e3f4c8aa85b987c1(level.var_7e97ab6e80e19ffa);
    return;
  }

  level thread function_e3f4c8aa85b987c1(level.var_d59cf14644e9665e.var_8bebb26a2e66edb1);
}

function function_4aed135545a15d00(var_dd280264802c2ca0) {
  level endon(#"game_ended");
  level endon(#"hash_db9e0230721b176f");
  level endon(#"exfil_escape_step_start");

  while(true) {
    var_fc0d83f3a8281f1c = level.var_d59cf14644e9665e.var_d867cc41c15a2fd1.var_5542f497e2de8809 > 0;

    foreach(player in level.players) {
      if(isalive(player) && var_fc0d83f3a8281f1c && distancesquared(player.origin, var_dd280264802c2ca0) < squared(level.var_d59cf14644e9665e.var_d867cc41c15a2fd1.var_5542f497e2de8809)) {
        player thread function_af50db2abe5ef508(1);
        continue;
      }

      player thread function_af50db2abe5ef508(0);
    }

    throttle::throttle_wait_in_queue(level.zm_exfil_throttle, level.var_d59cf14644e9665e);
  }
}

function function_e3f4c8aa85b987c1(n_time) {
  level endon(#"game_ended");
  level endon(#"exfil_escape_step_start");
  level endon(#"exfil_failed");
  var_d19ffa05935919ac = gettime();
  var_3867b250a8978e46 = n_time * 1000;

  while(true) {
    var_3718e9a05221fcc1 = gettime() - var_d19ffa05935919ac;
    var_f03e7b02ed1df859 = var_3867b250a8978e46 - var_3718e9a05221fcc1;
    var_f03e7b02ed1df859 = max(var_f03e7b02ed1df859, 0);
    n_time_left = var_f03e7b02ed1df859 / 1000;
    level.var_d59cf14644e9665e.var_77be3669189a4fe3 = int(n_time_left);

    if(isDefined(level.var_d59cf14644e9665e.var_d550813bd98b6d66) && isDefined(level.var_d59cf14644e9665e.var_d550813bd98b6d66.maxhealth)) {
      var_e4f9c7ba1ee3e69e = level.var_d59cf14644e9665e.var_d550813bd98b6d66.health / level.var_d59cf14644e9665e.var_d550813bd98b6d66.maxhealth;
      var_e4f9c7ba1ee3e69e = clamp(var_e4f9c7ba1ee3e69e, 0, 1);
      var_e4f9c7ba1ee3e69e *= 999;
    }

    level notify(#"hash_5a809c9aa58073b2", level.var_d59cf14644e9665e.var_77be3669189a4fe3, level.var_d59cf14644e9665e);

    foreach(player in level.players) {
      player zm_quest::function_612a9ad0db22c29c(var_f03e7b02ed1df859, 0, #"sat_exfil", #"kill_hvt");
      player zm_quest::function_612a9ad0db22c29c(var_f03e7b02ed1df859, 0, #"sat_exfil", #"hash_9ea04767c4b7c4dd");
      player zm_quest::function_612a9ad0db22c29c(var_f03e7b02ed1df859, 0, #"sat_exfil", level.var_d59cf14644e9665e.var_cbdf7bc34db9bbcb);
      player zm_quest::function_612a9ad0db22c29c(var_f03e7b02ed1df859, 0, #"sat_exfil", #"escape");
      player zm_quest::function_612a9ad0db22c29c(var_f03e7b02ed1df859, 0, #"sat_exfil", #"hash_7cb81f038a004833");
      player zm_quest::function_612a9ad0db22c29c(var_f03e7b02ed1df859, 0, #"sat_exfil", #"reach_site");

      if(isDefined(level.var_d59cf14644e9665e.var_d550813bd98b6d66) && isDefined(level.var_d59cf14644e9665e.var_d550813bd98b6d66.maxhealth) && isDefined(var_e4f9c7ba1ee3e69e)) {
        player zm_quest::function_9f49b2a045ece8ae(var_e4f9c7ba1ee3e69e, 0, #"sat_exfil", #"kill_hvt");
        player zm_quest::function_9f49b2a045ece8ae(var_e4f9c7ba1ee3e69e, 0, #"sat_exfil", #"hash_9ea04767c4b7c4dd");
      }
    }

    if(var_f03e7b02ed1df859 <= 0) {
      level thread function_d88f211bfba4937e();
      return;
    }

    throttle::throttle_wait_in_queue(level.zm_exfil_throttle, level.var_d59cf14644e9665e);
  }
}

function function_9515b3c2d065c86b() {
  utility::ent_flag_clear("show_exfil_hud");
  zm_quest::function_fba942a1cfd85f5d(0, 0, #"sat_exfil", #"kill_hvt");
  zm_quest::function_fba942a1cfd85f5d(0, 0, #"sat_exfil", #"escape");
  zm_quest::function_fba942a1cfd85f5d(0, 0, #"sat_exfil", #"hash_9ea04767c4b7c4dd");
  zm_quest::function_fba942a1cfd85f5d(0, 0, #"sat_exfil", level.var_d59cf14644e9665e.var_cbdf7bc34db9bbcb);
  zm_quest::function_fba942a1cfd85f5d(0, 0, #"sat_exfil", #"reach_site");
  zm_quest::function_fba942a1cfd85f5d(0, 0, #"sat_exfil", #"hash_7cb81f038a004833");
}

function function_af50db2abe5ef508(var_e1d6724ac712dc52) {
  var_1bc308edf1a51162 = !utility::ent_flag("showed_exfil_hud_splash");
  var_4516da9459df6b2b = !level utility::flag("exfil_escape_step_start");
  utility::ent_flag_set("show_exfil_hud");

  if(var_4516da9459df6b2b) {
    if(var_1bc308edf1a51162) {
      utility::ent_flag_set("showed_exfil_hud_splash");

      if(!var_e1d6724ac712dc52) {
        if(!utility::ent_flag("showed_reach_exfil_hud")) {
          utility::ent_flag_set("showed_reach_exfil_hud");
          utility::ent_flag_clear("showed_kill_hvt_hud");
          zm_quest::function_cd1f2fee4749fb0a(0, #"sat_exfil", #"hash_7cb81f038a004833");
          zm_quest::function_612a9ad0db22c29c(level.var_d59cf14644e9665e.var_8bebb26a2e66edb1, 0, #"sat_exfil", #"hash_7cb81f038a004833");
          zm_quest::function_194bde735238c397(0, 0, #"sat_exfil", #"hash_7cb81f038a004833");
        }
      } else if(!utility::ent_flag("showed_kill_hvt_hud")) {
        utility::ent_flag_set("showed_kill_hvt_hud");
        utility::ent_flag_clear("showed_reach_exfil_hud");
        zm_quest::function_cd1f2fee4749fb0a(0, #"sat_exfil", #"hash_9ea04767c4b7c4dd");
        zm_quest::function_612a9ad0db22c29c(level.var_d59cf14644e9665e.var_8bebb26a2e66edb1, 0, #"sat_exfil", #"hash_9ea04767c4b7c4dd");
        zm_quest::function_194bde735238c397(0, 0, #"sat_exfil", #"hash_9ea04767c4b7c4dd");
      }
    } else if(!var_e1d6724ac712dc52) {
      if(!utility::ent_flag("showed_reach_exfil_hud")) {
        utility::ent_flag_set("showed_reach_exfil_hud");
        utility::ent_flag_clear("showed_kill_hvt_hud");
        zm_quest::function_cd1f2fee4749fb0a(0, #"sat_exfil", #"reach_site");
        zm_quest::function_612a9ad0db22c29c(level.var_d59cf14644e9665e.var_8bebb26a2e66edb1, 0, #"sat_exfil", #"reach_site");
        zm_quest::function_194bde735238c397(0, 0, #"sat_exfil", #"reach_site");
      }
    } else if(!utility::ent_flag("showed_kill_hvt_hud")) {
      utility::ent_flag_set("showed_kill_hvt_hud");
      utility::ent_flag_clear("showed_reach_exfil_hud");
      zm_quest::function_cd1f2fee4749fb0a(0, #"sat_exfil", #"kill_hvt");
      zm_quest::function_612a9ad0db22c29c(level.var_d59cf14644e9665e.var_8bebb26a2e66edb1, 0, #"sat_exfil", #"kill_hvt");
      zm_quest::function_194bde735238c397(0, 0, #"sat_exfil", #"kill_hvt");
    }

    return;
  }

  zm_quest::function_cd1f2fee4749fb0a(0, #"sat_exfil", level.var_d59cf14644e9665e.var_cbdf7bc34db9bbcb);
  zm_quest::function_612a9ad0db22c29c(level.var_d59cf14644e9665e.var_8bebb26a2e66edb1, 0, #"sat_exfil", level.var_d59cf14644e9665e.var_cbdf7bc34db9bbcb);
  zm_quest::function_194bde735238c397(0, 0, #"sat_exfil", level.var_d59cf14644e9665e.var_cbdf7bc34db9bbcb);
}

function function_24b07fa711a26fa9(var_cbdf7bc34db9bbcb) {
  level.var_d59cf14644e9665e.var_cbdf7bc34db9bbcb = var_cbdf7bc34db9bbcb ?? #"hash_d245b687007c4bcb";
}

function function_a3e72946f92db23f(player) {
  if(!isDefined(level.var_d59cf14644e9665e.var_d867cc41c15a2fd1)) {
    return;
  }

  zm_fasttravel::function_cbb08198e7c84adf(level.var_d59cf14644e9665e.var_d867cc41c15a2fd1.teleport_pos, player);
}

function function_a8dd03453ad3f0d5() {
  level thread function_26e066e38f5c1257();
  level thread function_42e7aa7b635e7cd();
}

function function_26e066e38f5c1257() {
  level endon(#"game_ended");
  assert(isDefined(level.var_d59cf14644e9665e.var_69dff7c1809931cc), "<dev string:xa3>");
  var_e8be34fa0506ebf5 = function_d65c50426aabb58b();
  assert(isDefined(var_e8be34fa0506ebf5), "<dev string:xbf>");
  var_b76d493ca09b8dfa = function_da7dcd71b3d2c834("dark_energy_fly_vfx");
  var_a1e8dfaaff769f1d = [#"hash_a21b1287df31f23c", #"hash_2d0306a34d329805"];
  var_9a0f3bebde6c9aed = utility::spawn_model("tag_origin", level.var_d59cf14644e9665e.var_d867cc41c15a2fd1.origin + (0, 0, 50));
  var_9a0f3bebde6c9aed zm_quest::function_b8743f5a9219cf9b(undefined, var_e8be34fa0506ebf5 + (0, 0, 50), var_b76d493ca09b8dfa, undefined, undefined, undefined, undefined, var_a1e8dfaaff769f1d);
  level.var_d59cf14644e9665e.var_b17f878571b1da3f = utility::array_random(level.var_d59cf14644e9665e.var_69dff7c1809931cc);
  function_6cfdc47bfec6eef4("exfil_hvt_spawn_portal_vfx", var_e8be34fa0506ebf5);
  playsoundatpos(var_e8be34fa0506ebf5, #"hash_cc140a598e5d2f19");
  var_8eac3ec23584335d = function_b3988325430ce242(level.var_d59cf14644e9665e.var_b17f878571b1da3f);
  sparams = spawnStruct();
  sparams.ai_subclass = level.var_d59cf14644e9665e.var_b17f878571b1da3f;
  sparams.position = var_e8be34fa0506ebf5;
  sparams.round_number = zm_round_logic::function_c00961f92fc28240();
  wait 1;

  if(isDefined(level.var_d59cf14644e9665e.var_b17f878571b1da3f) && isDefined(var_e8be34fa0506ebf5)) {
    zombies = getaiarray("team_two_hundred");

    if(zombies.size >= level.var_a009ab14ee0d3223.var_63a0ca44b877a390) {
      var_7c9a7935da03026 = zm_utility::function_9f6754719bfeaeb1(["normal"], &function_f9aab6699c5fdd42, sparams);
    } else {
      var_7c9a7935da03026 = function_f9aab6699c5fdd42(sparams);
    }

    var_7c9a7935da03026.var_e29cf96ffe5ad58e = 3;
  }
}

function function_2f999203e21528aa() {
  if(!isDefined(self.var_d6894f01a36b4ff3.healthscriptbundle)) {
    return;
  }

  var_abae9347abb107f1 = getscriptbundle("healthscalinground:" + self.var_d6894f01a36b4ff3.healthscriptbundle);

  if(!isDefined(var_abae9347abb107f1)) {
    return;
  }

  base = self.health ?? 100;
  var_c719ece9b2544f68 = var_abae9347abb107f1.var_674ca87a808f9ea1;

  if(isDefined(var_c719ece9b2544f68) && level.var_d59cf14644e9665e.var_926b5e4bfc8821e8.size > 1) {
    base += base * (level.var_d59cf14644e9665e.var_926b5e4bfc8821e8.size - 1) * var_c719ece9b2544f68;
  }

  ai::function_38dbe69f03da5207(int(base));
  self.health = self.maxhealth;
}

function function_8bfa48ae01c0951b(target_position) {
  level endon(#"game_ended");

  if(isDefined(level.var_d59cf14644e9665e.var_d867cc41c15a2fd1)) {
    var_47ab389d1547a444 = utility::spawn_model("tag_origin", level.var_d59cf14644e9665e.var_d867cc41c15a2fd1.origin + (0, 0, 160));
    var_e531f675cc8ead4f = utility::spawn_model("tag_origin", target_position);
    str_fx = function_da7dcd71b3d2c834("hvt_energy_beam");
    var_2a55bb6ec946dc2e = playfxontagsbetweenclients(level._effect[str_fx], var_47ab389d1547a444, "tag_origin", var_e531f675cc8ead4f, "tag_origin");
    wait 2;

    if(isDefined(var_2a55bb6ec946dc2e)) {
      var_2a55bb6ec946dc2e delete();
    }

    if(isDefined(var_47ab389d1547a444)) {
      var_47ab389d1547a444 delete();
    }

    if(isDefined(var_e531f675cc8ead4f)) {
      var_e531f675cc8ead4f delete();
    }
  }
}

function function_f9aab6699c5fdd42(sparams) {
  var_7c9a7935da03026 = agent_manager::spawn_agent(sparams.ai_subclass, sparams.position, (0, 0, 0), "team_two_hundred");

  if(isDefined(var_7c9a7935da03026)) {
    var_7c9a7935da03026 val::set("sat_exfil", "ignore_cleanup", 1);
    var_7c9a7935da03026.var_33d9fb83f023e633 = 1;
    var_7c9a7935da03026.ignore_enemy_count = 1;
    var_7c9a7935da03026.var_a13bed1ac47e1b2c = 1;
    var_7c9a7935da03026.var_b6206f35623ae208 = 1;
    var_7c9a7935da03026 zombie_utils::function_b9f07a39b299f9d6(sparams.round_number);
    var_7c9a7935da03026 namespace_9d8e359c3b1041e5::function_b2ccfa9f49ce6938(1);
    level.var_d59cf14644e9665e.var_d550813bd98b6d66 = var_7c9a7935da03026;
    var_7c9a7935da03026 thread function_10415e2a28b3e7d0();
    var_7c9a7935da03026 thread function_4ccebf660408c7c9();
    var_3017d07087bdb6c1 = level.var_a74764204d9643c;
    level.var_a74764204d9643c = undefined;

    if(isDefined(level.var_d59cf14644e9665e) && isDefined(level.var_d59cf14644e9665e.var_d867cc41c15a2fd1)) {
      level.var_d59cf14644e9665e.var_d867cc41c15a2fd1 thread function_8bfa48ae01c0951b(var_7c9a7935da03026 gettagorigin("j_spine4") ?? var_7c9a7935da03026.origin);
      level.var_d59cf14644e9665e.var_d867cc41c15a2fd1.var_252e8e6c9dc02edd = zm_quest::function_dc297429579c6e7f("zm_sat_exfil_hvt", 1, "ui_icon_zm_objective", "icon_small_medium", "current", level.var_d59cf14644e9665e.var_d550813bd98b6d66, 100, undefined, undefined, 1, 1);
    }

    level.var_a74764204d9643c = var_3017d07087bdb6c1;

    if(issubstr(sparams.ai_subclass, "zombie_viper")) {
      var_7c9a7935da03026.var_d3b87382618c1f10 = "exfil_spawned";
    }

    level notify(#"hash_abee498883512ca8");
  }

  return var_7c9a7935da03026;
}

function function_d65c50426aabb58b() {
  level endon(#"game_ended");

  while(true) {
    if(level.var_d59cf14644e9665e.var_d867cc41c15a2fd1.hvt_spawn_pos) {
      radius = randomintrange(150, 250);
      var_5d5eef00a2918fa4 = utility::function_8ae0ea62537eafc5(level.var_d59cf14644e9665e.var_d867cc41c15a2fd1.hvt_spawn_pos.origin, radius);
      zone = zone_manager::function_90e5c3e2272b0130(var_5d5eef00a2918fa4);

      if(isDefined(zone) && zone.is_active) {
        return var_5d5eef00a2918fa4;
      }
    }

    throttle::throttle_wait_in_queue(level.zm_exfil_throttle, level.var_d59cf14644e9665e);
  }
}

function function_4ccebf660408c7c9() {
  level endon(#"game_ended");
  level endon(#"exfil_failed");
  self endon(#"death");
  var_dd280264802c2ca0 = function_c51e7f107743f337();
  var_f007eff7d8f8c628 = 0;

  while(true) {
    if(!isvector(var_dd280264802c2ca0)) {
      wait 1;
      continue;
    }

    if(!isDefined(level.var_d59cf14644e9665e.var_d867cc41c15a2fd1)) {
      wait 1;
      continue;
    }

    if(isDefined(self.origin) && !ispointonnavmesh(self.origin, self, 1, 0, 0, 1) && !self.var_2259f0a89be4759f) {
      if(!isDefined(self.var_e608508467efd935)) {
        self.var_e608508467efd935 = gettime();
      }

      if(gettime() - self.var_e608508467efd935 >= level.var_d59cf14644e9665e.var_55bdde1b903c0550 * 1000) {
        var_f007eff7d8f8c628 = 1;
      }
    } else {
      self.var_e608508467efd935 = undefined;
      var_f007eff7d8f8c628 = 0;
    }

    if(!(isDefined(var_dd280264802c2ca0) && isDefined(level.var_d59cf14644e9665e.var_d867cc41c15a2fd1.hvt_spawn_pos))) {
      wait 1;
      continue;
    }

    var_fc0d83f3a8281f1c = level.var_d59cf14644e9665e.var_d867cc41c15a2fd1.var_5542f497e2de8809 > 0;

    if(var_f007eff7d8f8c628 || var_fc0d83f3a8281f1c && distancesquared(self.origin, var_dd280264802c2ca0) > squared(level.var_d59cf14644e9665e.var_d867cc41c15a2fd1.var_5542f497e2de8809)) {
      val::set("zm_sat_exfil", "ignoreall", 1);
      var_d722011cf54d3d5b = self.origin;
      function_6cfdc47bfec6eef4("exfil_hvt_spawn_portal_vfx", var_d722011cf54d3d5b);
      playsoundatpos(var_d722011cf54d3d5b, #"hash_cc140a598e5d2f19");
      self forceteleport(level.var_d59cf14644e9665e.var_d867cc41c15a2fd1.hvt_spawn_pos.origin, self.angles);
      function_6cfdc47bfec6eef4("exfil_hvt_spawn_portal_vfx", level.var_d59cf14644e9665e.var_d867cc41c15a2fd1.hvt_spawn_pos.origin);
      playsoundatpos(level.var_d59cf14644e9665e.var_d867cc41c15a2fd1.hvt_spawn_pos.origin, #"hash_cc140a598e5d2f19");
      thread function_54552c8dec18df8e();

      if(!callback::exists("on_zombie_ai_damaged", &function_4f66184920328a46)) {
        callback::add("on_zombie_ai_damaged", &function_4f66184920328a46);
      }

      if(var_f007eff7d8f8c628) {
        self.var_e608508467efd935 = undefined;
        var_f007eff7d8f8c628 = 0;
      }
    }

    wait 1;
  }
}

function function_4f66184920328a46(params) {
  val::reset("zm_sat_exfil", "ignoreall");
  self notify(#"hash_9e180b1a8a3e8efa");
  callback::remove("on_zombie_ai_damaged", &function_4f66184920328a46);
}

function private function_54552c8dec18df8e() {
  self notify(#"hash_442fe48599497eef");
  self endon(#"hash_442fe48599497eef");
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"hash_9e180b1a8a3e8efa");

  while(true) {
    foreach(player in level.players) {
      if(isDefined(level.var_d59cf14644e9665e.var_d867cc41c15a2fd1) && isalive(player) && distancesquared(player.origin, function_c51e7f107743f337()) < squared(level.var_d59cf14644e9665e.var_d867cc41c15a2fd1.var_5542f497e2de8809 * 1.5)) {
        val::reset("zm_sat_exfil", "ignoreall");
        callback::remove("on_zombie_ai_damaged", &function_4f66184920328a46);
        self notify(#"hash_9e180b1a8a3e8efa");
        return;
      }
    }

    wait 1;
  }
}

function function_42e7aa7b635e7cd() {
  level endon(#"game_ended");
  level endon(#"exfil_escape_step_start");
  level endon(#"exfil_failed");
  level.var_d59cf14644e9665e.var_65fa64827d570601 = level.var_a009ab14ee0d3223.var_63a0ca44b877a390 ?? 40;
  round_number = zm_round_logic::function_c00961f92fc28240();
  level.var_d59cf14644e9665e.var_d0905d62662e6f10 = [];
  var_633925332b78b69b = 0;
  var_c4367792a95ab0dc = 0;
  var_648d02accc079541 = level.var_d59cf14644e9665e.var_648d02accc079541 + level.var_d59cf14644e9665e.var_f5327ec3103427b5 * ((level.var_d59cf14644e9665e.var_926b5e4bfc8821e8.size ?? 1) - 1);
  zm_round_spawning::function_7dc7e5157b1cdad1(level.var_d59cf14644e9665e.var_65fa64827d570601 - var_648d02accc079541);

  if(round_number > level.var_d59cf14644e9665e.var_de2b84d676c3afec) {
    var_633925332b78b69b += level.var_d59cf14644e9665e.var_d3d0e039b1d275b4 * (level.var_d59cf14644e9665e.var_926b5e4bfc8821e8.size ?? 1);
    var_633925332b78b69b += int((round_number - level.var_d59cf14644e9665e.var_de2b84d676c3afec) / level.var_d59cf14644e9665e.var_dbe53c05a8f45aa9) * level.var_d59cf14644e9665e.var_6ccc7e5ec20a4d48;
    var_9dfe8005290ce017 = level.var_d59cf14644e9665e.var_bc2f90154f6bdb47 + (level.var_d59cf14644e9665e.var_926b5e4bfc8821e8.size ?? 1);
    var_633925332b78b69b = clamp(var_633925332b78b69b, 1, var_9dfe8005290ce017);
  }

  if(round_number > level.var_d59cf14644e9665e.var_c3d74588ec89ed6c) {
    var_c4367792a95ab0dc += level.var_d59cf14644e9665e.var_528f7bd73acf7734 * (level.var_d59cf14644e9665e.var_926b5e4bfc8821e8.size ?? 1);
    var_c4367792a95ab0dc += int((round_number - level.var_d59cf14644e9665e.var_c3d74588ec89ed6c) / level.var_d59cf14644e9665e.var_475baef5c7628029) * level.var_d59cf14644e9665e.var_bdae60804c3326c8;
    var_c4367792a95ab0dc = clamp(var_c4367792a95ab0dc, 1, var_648d02accc079541 - var_633925332b78b69b);
  }

  var_9a1501461bd00a30 = [];
  var_9a1501461bd00a30["normal"] = [];
  var_9a1501461bd00a30["armored"] = [];
  var_9a1501461bd00a30["special"] = [];
  var_ca7f167025374d23 = gettime();
  var_7d7457c9bb67b801 = gettime();
  var_c412d18b74fd50e9 = namespace_c7157c2cd884c5d5::function_e05919b47b9a0cda("special");

  if(isDefined(level.var_d59cf14644e9665e.var_5d36042a94f277fa) && level.var_d59cf14644e9665e.var_5d36042a94f277fa.size != 0) {
    var_c412d18b74fd50e9 = level.var_d59cf14644e9665e.var_5d36042a94f277fa;
  }

  while(true) {
    zombies = getaiarray("team_two_hundred");
    level.var_d59cf14644e9665e.var_d0905d62662e6f10 = function_46f9072493651dc9(level.var_d59cf14644e9665e.var_d0905d62662e6f10);

    if(!isDefined(level.var_d59cf14644e9665e.var_d550813bd98b6d66) || level.var_d59cf14644e9665e.var_d0905d62662e6f10.size >= var_648d02accc079541) {
      throttle::throttle_wait_in_queue(level.zm_exfil_throttle, level.var_d59cf14644e9665e);
      continue;
    }

    var_9a1501461bd00a30["special"] = function_46f9072493651dc9(var_9a1501461bd00a30["special"]);

    if(var_9a1501461bd00a30["special"].size < var_633925332b78b69b && gettime() - var_ca7f167025374d23 > level.var_d59cf14644e9665e.var_e1695707c19c3d9d * 1000) {
      ai_subclass = utility::array_random(var_c412d18b74fd50e9);
      zombie = function_56add4ac2531e36b(ai_subclass);

      if(isDefined(zombie)) {
        iprintlnbold("<dev string:xe1>");

        zombie zombie_utils::function_b9f07a39b299f9d6(round_number);
        zombie namespace_9d8e359c3b1041e5::function_b2ccfa9f49ce6938(1);
        var_9a1501461bd00a30["special"][var_9a1501461bd00a30["special"].size] = zombie;
        level.var_d59cf14644e9665e.var_d0905d62662e6f10[level.var_d59cf14644e9665e.var_d0905d62662e6f10.size] = zombie;
      }

      throttle::throttle_wait_in_queue(level.zm_exfil_throttle, level.var_d59cf14644e9665e);
      var_ca7f167025374d23 = gettime();
    }

    var_9a1501461bd00a30["armored"] = function_46f9072493651dc9(var_9a1501461bd00a30["armored"]);

    if(var_9a1501461bd00a30["armored"].size < var_c4367792a95ab0dc && gettime() - var_7d7457c9bb67b801 > level.var_d59cf14644e9665e.var_dbfc57b46719ecfd * 1000) {
      var_6c6540a282ea53da = 0;
      ai_subclass = utility::array_random(["zombie_base_armored_heavy", "zombie_base_armored_light"]);
      n_spawn_count = var_c4367792a95ab0dc - var_9a1501461bd00a30["armored"].size;
      zombie = function_56add4ac2531e36b(ai_subclass);

      if(isDefined(zombie)) {
        iprintlnbold("<dev string:xfe>");

        zombie zombie_utils::function_b9f07a39b299f9d6(round_number);
        zombie namespace_9d8e359c3b1041e5::function_b2ccfa9f49ce6938(1);
        zombie utility::function_7c10ea82c1e305b8("base", "base_purple_eyes");
        var_9a1501461bd00a30["armored"][var_9a1501461bd00a30["armored"].size] = zombie;
        level.var_d59cf14644e9665e.var_d0905d62662e6f10[level.var_d59cf14644e9665e.var_d0905d62662e6f10.size] = zombie;
      }

      throttle::throttle_wait_in_queue(level.zm_exfil_throttle, level.var_d59cf14644e9665e);
      var_7d7457c9bb67b801 = gettime();
    }

    var_9a1501461bd00a30["normal"] = function_46f9072493651dc9(var_9a1501461bd00a30["normal"]);

    if(var_9a1501461bd00a30["normal"].size < var_648d02accc079541 - var_c4367792a95ab0dc - var_633925332b78b69b && gettime() - var_7d7457c9bb67b801 > level.var_d59cf14644e9665e.var_dbfc57b46719ecfd * 1000) {
      zombie = function_56add4ac2531e36b("zombie_base");

      if(isDefined(zombie)) {
        iprintlnbold("<dev string:x11b>");

        zombie zombie_utils::function_b9f07a39b299f9d6(round_number);
        zombie namespace_9d8e359c3b1041e5::function_b2ccfa9f49ce6938(1);
        zombie utility::function_7c10ea82c1e305b8("base", "base_purple_eyes");
        var_9a1501461bd00a30["normal"][var_9a1501461bd00a30["normal"].size] = zombie;
        level.var_d59cf14644e9665e.var_d0905d62662e6f10[level.var_d59cf14644e9665e.var_d0905d62662e6f10.size] = zombie;
      }

      throttle::throttle_wait_in_queue(level.zm_exfil_throttle, level.var_d59cf14644e9665e);
      var_7d7457c9bb67b801 = gettime();
    }

    throttle::throttle_wait_in_queue(level.zm_exfil_throttle, level.var_d59cf14644e9665e);
  }
}

function function_56add4ac2531e36b(ai_subclass) {
  round_number = zm_round_logic::function_c00961f92fc28240();
  sparams = spawnStruct();
  sparams.ai_subclass = ai_subclass;
  zombies = zm_round_spawning::function_45bd2c072cb4631a();

  if(zombies.size >= level.var_a009ab14ee0d3223.var_63a0ca44b877a390) {
    zombie = zm_utility::function_9f6754719bfeaeb1(["normal"], &function_6f926a2c91be4215, sparams);
  } else {
    zombie = function_6f926a2c91be4215(sparams);
  }

  return zombie;
}

function function_6f926a2c91be4215(sparams) {
  if(!isDefined(level.var_d59cf14644e9665e.var_d550813bd98b6d66)) {
    return;
  }

  zone = zone_manager::function_90e5c3e2272b0130(level.var_d59cf14644e9665e.var_d550813bd98b6d66.origin);
  aitype = function_b3988325430ce242(sparams.ai_subclass);
  zombie = zone_spawner::spawn_agent(aitype, {
    #zones: [zone]
  });

  if(isDefined(zombie)) {
    zombie val::set("sat_exfil", "ignore_cleanup", 1);
    zombie.ignore_enemy_count = 1;
    zombie.var_a13bed1ac47e1b2c = 1;
    zombie.var_b6206f35623ae208 = 1;
    return zombie;
  }
}

function function_10415e2a28b3e7d0() {
  level endon(#"game_ended");
  level endon(#"exfil_failed");

  if(issubstr(self.subclass, "zombie_viper") && !issubstr(self.subclass, "zombie_viper_mini")) {
    return;
  }

  self waittill(#"death");
  level thread function_c81878d0f9bbe2ec(self.origin, 3000, 0.5);
  level thread function_6f5d57806f5be4f0(self.origin);
}

function function_6f5d57806f5be4f0(var_30f3e8e94c1936bb) {
  level endon(#"game_ended");
  level utility::flag_set("exfil_escape_step_start");
  nearby_players = getplayersinradius(function_c51e7f107743f337() ?? (0, 0, 0), level.var_d59cf14644e9665e.var_d867cc41c15a2fd1.var_5542f497e2de8809 ?? 3000);

  foreach(nearby_player in nearby_players) {
    nearby_player thread zm_utility::function_9cf333522f114129(undefined, 0.1);
  }

  foreach(player in level.players) {
    if(isDefined(level.var_d59cf14644e9665e.var_d867cc41c15a2fd1.var_c6883f07ae9a466)) {
      objidpoolmanager::objective_playermask_hidefrom(level.var_d59cf14644e9665e.var_d867cc41c15a2fd1.var_c6883f07ae9a466, player);
    }
  }

  wait 0.1;

  if(isDefined(level.var_d59cf14644e9665e.var_d867cc41c15a2fd1)) {
    level.var_d59cf14644e9665e.var_d867cc41c15a2fd1 thread function_2291f39050adb26c();
  }

  if(isDefined(var_30f3e8e94c1936bb)) {
    function_6cfdc47bfec6eef4("exfil_hvt_spawn_portal_vfx", var_30f3e8e94c1936bb);
    wait 1;

    if(isDefined(level.var_d59cf14644e9665e.var_d867cc41c15a2fd1)) {
      level.var_d59cf14644e9665e.var_d867cc41c15a2fd1 thread function_8bfa48ae01c0951b(var_30f3e8e94c1936bb + (0, 0, 62));
      var_b76d493ca09b8dfa = function_da7dcd71b3d2c834("dark_energy_fly_vfx");
      var_a1e8dfaaff769f1d = [#"hash_a21b1287df31f23c", #"hash_2d0306a34d329805"];
      var_9a0f3bebde6c9aed = utility::spawn_model("tag_origin", var_30f3e8e94c1936bb + (0, 0, 50));
      var_9a0f3bebde6c9aed thread zm_quest::function_b8743f5a9219cf9b(undefined, level.var_d59cf14644e9665e.var_d867cc41c15a2fd1.origin + (0, 0, 50), var_b76d493ca09b8dfa, undefined, undefined, undefined, undefined, var_a1e8dfaaff769f1d);
    }
  }

  level notify(#"exfil_escape_step_start");

  if(isDefined(level.var_d59cf14644e9665e.var_d867cc41c15a2fd1)) {
    level.var_d59cf14644e9665e.var_d867cc41c15a2fd1.states = "exit";
    level.var_d59cf14644e9665e.var_d867cc41c15a2fd1 function_bb6c83c5d8558eb1(1, 1, 0);
  }

  foreach(player in level.players) {
    player function_af50db2abe5ef508();

    if(isDefined(level.var_d59cf14644e9665e.var_d867cc41c15a2fd1.var_c6883f07ae9a466)) {
      if(function_38f731e2eb1871b0(player)) {
        objidpoolmanager::objective_playermask_addshowplayer(level.var_d59cf14644e9665e.var_d867cc41c15a2fd1.var_c6883f07ae9a466, player);
        continue;
      }

      objidpoolmanager::objective_playermask_hidefrom(level.var_d59cf14644e9665e.var_d867cc41c15a2fd1.var_c6883f07ae9a466, player);
    }
  }

  waitframe();

  if(isDefined(level.var_d59cf14644e9665e.var_d867cc41c15a2fd1.var_c6883f07ae9a466)) {
    objidpoolmanager::function_de3fb937d4f45f38(level.var_d59cf14644e9665e.var_d867cc41c15a2fd1.var_c6883f07ae9a466, 100, 70);
  }

  foreach(zone_name in level.var_d59cf14644e9665e.var_2c35e1f3da109a5e) {
    zone_spawner::function_8a020f24a3b73c79(zone_name);
  }

  level thread function_b1aacaee86092345();

  if(isDefined(level.var_d59cf14644e9665e.var_d867cc41c15a2fd1.var_252e8e6c9dc02edd) && !objidpoolmanager::function_fb05d646a96ed99e(level.var_d59cf14644e9665e.var_d867cc41c15a2fd1.var_252e8e6c9dc02edd)) {
    objidpoolmanager::returnobjectiveid(level.var_d59cf14644e9665e.var_d867cc41c15a2fd1.var_252e8e6c9dc02edd);
  }

  if(isDefined(level.var_d59cf14644e9665e.var_485e186edfa9f496)) {
    level.var_d59cf14644e9665e.var_485e186edfa9f496 delete();
  }

  foreach(player in level.var_d59cf14644e9665e.var_926b5e4bfc8821e8) {
    if(namespace_af5a2e4a7277c1d::function_f37cfdf04b932a03(player, 0, 1)) {
      stopfxontagforclients(level._effect["energy_charged_cam_vfx"], player, "j_head", player);
    }
  }

  level thread function_e3f4c8aa85b987c1(level.var_d59cf14644e9665e.var_8ac805a964a915a2);
}

function function_b1aacaee86092345() {
  level endon(#"game_ended");
  level thread zm_round_spawning::function_b1aacaee86092345(1, "sat_exfil_pause_spawning");
  wait level.var_d59cf14644e9665e.var_1d5da24652eeb2a4;
  level thread zm_round_spawning::function_b1aacaee86092345(0, "sat_exfil_pause_spawning");
}

function function_d88f211bfba4937e() {
  if(utility::flag("exfil_escape_step_start")) {
    level thread function_8a74bf56c9817af9();
    return;
  }

  level thread exfil_failed();
}

function function_8a74bf56c9817af9() {
  if(!isDefined(level.var_d59cf14644e9665e.var_926b5e4bfc8821e8) || level.var_d59cf14644e9665e.var_926b5e4bfc8821e8.size == 0) {
    return;
  }

  var_3b04edb8419534bb = [];

  foreach(player in level.var_d59cf14644e9665e.var_926b5e4bfc8821e8) {
    if(!isDefined(player) || arraycontains(var_3b04edb8419534bb, player)) {
      continue;
    }

    var_e63d9699e9be7824 = function_c7acd4587cb59372(player);

    foreach(var_fecfb16accc29d23 in var_e63d9699e9be7824) {
      var_3b04edb8419534bb = arraycombineunique(var_3b04edb8419534bb, [var_fecfb16accc29d23]);
    }

    if(function_f358d595dc82fb87(player)) {
      var_bea62b7b989861ff = 0;

      foreach(var_fecfb16accc29d23 in var_e63d9699e9be7824) {
        if(var_fecfb16accc29d23 utility::ent_flag("sat_exfil_completed") || namespace_af5a2e4a7277c1d::function_f37cfdf04b932a03(var_fecfb16accc29d23, 0, 0)) {
          var_bea62b7b989861ff = 1;
          break;
        }
      }

      if(var_bea62b7b989861ff) {
        level thread function_29042ff5bd626104(player);
      } else {
        level thread function_7192ca3c2c335db3(player, 0);
      }

      continue;
    }

    if(isDefined(level.var_519fe94beba8d651)) {
      level thread[[level.var_519fe94beba8d651]](player);
      continue;
    }

    if(namespace_af5a2e4a7277c1d::function_f37cfdf04b932a03(player, 0, 1) && !player utility::ent_flag("sat_exfil_completed")) {
      player.var_1a98782093ca2c08 = 1;
      player utility::ent_flag_set("sat_exfil_completed");
      level thread function_2c9edb782b5f848d(player, 1);
      continue;
    }

    level thread function_2c9edb782b5f848d(player, 0);
  }

  reset_exfil();
}

function private function_c7acd4587cb59372(player) {
  var_e63d9699e9be7824 = [player];

  if(player issplitscreenplayer()) {
    var_1f0d6d55fe7c62ec = player getothersplitscreenplayer();

    if(isDefined(var_1f0d6d55fe7c62ec)) {
      var_e63d9699e9be7824 = arraycombineunique(var_e63d9699e9be7824, [var_1f0d6d55fe7c62ec]);
    }
  }

  return var_e63d9699e9be7824;
}

function private function_e92b59d8239c5e75(player) {
  var_e63d9699e9be7824 = function_c7acd4587cb59372(player);

  if(var_e63d9699e9be7824.size != level.players.size) {
    return false;
  }

  foreach(level_player in level.players) {
    if(!arraycontains(var_e63d9699e9be7824, level_player)) {
      return false;
    }
  }

  return true;
}

function private function_96ab27962efdc07b(player) {
  if(!function_f358d595dc82fb87(player)) {
    return [player];
  }

  if(!isDefined(level.var_d59cf14644e9665e.var_926b5e4bfc8821e8)) {
    var_8e8c0a4770bd595c = [player];
    var_1f0d6d55fe7c62ec = player getothersplitscreenplayer();

    if(var_1f0d6d55fe7c62ec && function_7ec0cb7ae7a3ff70(var_1f0d6d55fe7c62ec)) {
      var_8e8c0a4770bd595c = arraycombineunique(var_8e8c0a4770bd595c, [var_1f0d6d55fe7c62ec]);
    }

    return var_8e8c0a4770bd595c;
  }

  var_e63d9699e9be7824 = [player];
  var_1f0d6d55fe7c62ec = player getothersplitscreenplayer();

  if(var_1f0d6d55fe7c62ec && arraycontains(level.var_d59cf14644e9665e.var_926b5e4bfc8821e8, var_1f0d6d55fe7c62ec)) {
    var_e63d9699e9be7824 = arraycombineunique(var_e63d9699e9be7824, [var_1f0d6d55fe7c62ec]);
  }

  return var_e63d9699e9be7824;
}

function private function_f358d595dc82fb87(player) {
  return player issplitscreenplayer();
}

function private function_7ec0cb7ae7a3ff70(player) {
  return isalive(player) || player.inlaststand;
}

function private function_e9d898b8eaf79749(player) {
  return !function_f358d595dc82fb87(player) || player == level.var_d59cf14644e9665e.activator || function_7ec0cb7ae7a3ff70(player);
}

function private function_4d8cfb99e941e86c() {
  activator = level.var_d59cf14644e9665e.activator;

  if(!activator || !function_f358d595dc82fb87(activator)) {
    return;
  }

  partner = activator getothersplitscreenplayer();

  if(!partner) {
    return;
  }

  if(isalive(partner) || partner.inlaststand) {
    level thread function_a3e72946f92db23f(partner);
  }
}

function private function_b5a8500a6a96fbd4(var_926b5e4bfc8821e8) {
  var_356fd2b0f8805642 = [];

  foreach(player in var_926b5e4bfc8821e8) {
    if(!isDefined(player)) {
      continue;
    }

    if(!function_e9d898b8eaf79749(player)) {
      continue;
    }

    var_356fd2b0f8805642 = arraycombineunique(var_356fd2b0f8805642, [player]);

    foreach(var_fecfb16accc29d23 in function_c7acd4587cb59372(player)) {
      if(var_fecfb16accc29d23 == player || function_7ec0cb7ae7a3ff70(var_fecfb16accc29d23)) {
        var_356fd2b0f8805642 = arraycombineunique(var_356fd2b0f8805642, [var_fecfb16accc29d23]);
      }
    }
  }

  return var_356fd2b0f8805642;
}

function private function_7192ca3c2c335db3(player, var_6b7ddb30cb82d43, var_888c85470ca583ef) {
  foreach(var_fecfb16accc29d23 in function_c7acd4587cb59372(player)) {
    if(!isDefined(var_fecfb16accc29d23)) {
      continue;
    }

    if(var_6b7ddb30cb82d43) {
      var_fecfb16accc29d23.var_1a98782093ca2c08 = 1;
      var_fecfb16accc29d23 utility::ent_flag_set("sat_exfil_completed");
    }

    level thread function_2c9edb782b5f848d(var_fecfb16accc29d23, var_6b7ddb30cb82d43, var_888c85470ca583ef);
  }
}

function function_29042ff5bd626104(player, var_888c85470ca583ef) {
  if(!level.var_d59cf14644e9665e.var_ec79a780dfbb2ad7 && function_e92b59d8239c5e75(player)) {
    level.var_d59cf14644e9665e.var_ec79a780dfbb2ad7 = 1;
  }

  if(function_f358d595dc82fb87(player)) {
    if(isDefined(level.var_519fe94beba8d651)) {
      foreach(var_fecfb16accc29d23 in function_96ab27962efdc07b(player)) {
        if(isDefined(var_fecfb16accc29d23)) {
          level thread[[level.var_519fe94beba8d651]](var_fecfb16accc29d23);
        }
      }

      return;
    }

    level thread function_7192ca3c2c335db3(player, 1, var_888c85470ca583ef);
    return;
  }

  if(isDefined(level.var_519fe94beba8d651)) {
    level thread[[level.var_519fe94beba8d651]](player);
    return;
  }

  player.var_1a98782093ca2c08 = 1;
  player utility::ent_flag_set("sat_exfil_completed");
  level thread function_2c9edb782b5f848d(player, 1, var_888c85470ca583ef);
}

function function_cc99e9d2d4cb0837(var_9d6a772a7881a455, var_888c85470ca583ef) {
  level endon(#"game_ended");
  self endon(#"disconnect");
  val::reset_all("quest_final_exfil");

  if(isDefined(self) && self ishost()) {
    return;
  }

  self setclientomnvar("post_game_state", 20);
  winner = var_9d6a772a7881a455 ? "allies" : "axis";
  level thread namespace_2c0a06b7d96890b6::updatematchbonusscores(winner, self);
  self notify(#"give_match_bonus");
  wait 1;
  spawnpoint = spawnStruct();
  spawnpoint.origin = self.origin;
  spawnpoint.angles = self.angles;

  if(isalive(self) && arraycontains(level.teamdata[self.team]["alivePlayers"], self)) {
    playerlogic::removefromalivecount();
    teams::validatealivecount("extract", self.team, self);
    thread playerlogic::spawnspectator(spawnpoint.origin, spawnpoint.angles, 1);
  }

  self freezecontrols(1);
  self playerhide();
  gamescore::updateplacement([self]);
  namespace_2c0a06b7d96890b6::function_442747bb1b929abf(self);
  namespace_2c0a06b7d96890b6::function_390d913e65520bec(self);
  namespace_2c0a06b7d96890b6::updateplayerleaderboardstats();
  matchdata::function_5a1951caa8fc2b02(self);

  if(!isDefined(self)) {
    return;
  }

  self setclientdvar(@ "ui_opensummary", 1);
  self setclientomnvar("post_game_state", 5);

  if(var_9d6a772a7881a455) {
    thread hud_message::teamoutcomenotify(self.team, 0, game["end_reason"]["objective_completed"]);
  } else {
    thread hud_message::teamoutcomenotify(self.team, 0, game["end_reason"]["objective_failed"]);
  }

  wait 5;

  if(!isDefined(self)) {
    return;
  }

  if(var_9d6a772a7881a455) {
    if(var_888c85470ca583ef) {
      kick(self getentitynumber(), &"hash_5090362a3211b839");
    } else {
      kick(self getentitynumber(), &"hash_24f839b6ced13e47");
    }

    return;
  }

  if(var_888c85470ca583ef) {
    kick(self getentitynumber(), &"hash_6300447b45ca0c45");
    return;
  }

  kick(self getentitynumber(), &"hash_15041e9cf312eeb");
}

function function_8f261015e4f861ae(var_9d6a772a7881a455) {
  self endon(#"disconnect");

  if(var_9d6a772a7881a455) {
    callback::add(#"player_damaged", &function_8ad47476a1273ccb);
  }

  self playlocalsound(#"hash_5e8a994a614cdfa9");
  level musicbank_utility::function_4f253fd35ec68cbc(self, #"exfil");
  self setsoundsubmix("cer_zm_rbz_endgame");
  zm_quest::function_9983e3b5a8247550(0.5, 1);
  thread zm_quest::function_6d1da30199c231db(0.5);
  self setclientomnvar("post_game_state", 1);

  if(var_9d6a772a7881a455) {
    self setclientomnvar("ui_dmz_extract_successful", 1);
  }

  self setclientomnvar("ui_br_squad_eliminated_active", 1);

  if(var_9d6a772a7881a455) {
    self playlocalsound(#"hash_6b0841301cd2bd0d");
  } else {
    self playlocalsound(#"hash_38bb00fcb53eb873");
  }

  wait 1.75;
}

function exfil_failed() {
  level endon(#"game_ended");
  level notify(#"exfil_failed");

  if(level.var_41e82ca9c2b4c55a) {
    return;
  }

  if(!level.var_d59cf14644e9665e.var_ec79a780dfbb2ad7) {
    nearby_players = getplayersinradius(function_c51e7f107743f337() ?? (0, 0, 0), level.var_d59cf14644e9665e.var_d867cc41c15a2fd1.var_5542f497e2de8809 ?? 3000);

    foreach(nearby_player in nearby_players) {
      nearby_player thread zm_utility::function_9cf333522f114129(undefined, 0.5);
    }
  }

  if(isDefined(level.var_d59cf14644e9665e.var_485e186edfa9f496)) {
    level.var_d59cf14644e9665e.var_485e186edfa9f496 delete();
  }

  if(isDefined(level.var_d59cf14644e9665e.var_d867cc41c15a2fd1.var_252e8e6c9dc02edd) && !objidpoolmanager::function_fb05d646a96ed99e(level.var_d59cf14644e9665e.var_d867cc41c15a2fd1.var_252e8e6c9dc02edd)) {
    objidpoolmanager::returnobjectiveid(level.var_d59cf14644e9665e.var_d867cc41c15a2fd1.var_252e8e6c9dc02edd);
  }

  if(!level.var_d59cf14644e9665e.var_ec79a780dfbb2ad7) {
    level thread function_c81878d0f9bbe2ec(level.var_d59cf14644e9665e.var_d867cc41c15a2fd1.origin, 5000);
  }

  wait 0.5;

  if(isDefined(level.var_d59cf14644e9665e.var_d867cc41c15a2fd1)) {
    level.var_d59cf14644e9665e.var_d867cc41c15a2fd1 thread function_2291f39050adb26c();
  }

  foreach(zone_name in level.var_d59cf14644e9665e.var_2c35e1f3da109a5e) {
    zone_spawner::function_8a020f24a3b73c79(zone_name);
  }

  if(!level.var_d59cf14644e9665e.var_ec79a780dfbb2ad7) {
    foreach(player in level.players) {
      if(isDefined(level.var_d59cf14644e9665e.var_926b5e4bfc8821e8) && isDefined(player) && arraycontains(level.var_d59cf14644e9665e.var_926b5e4bfc8821e8, player)) {
        if(namespace_af5a2e4a7277c1d::function_f37cfdf04b932a03(player, 0, 1)) {
          stopfxontagforclients(level._effect["energy_charged_cam_vfx"], player, "j_head", player);
          wait 0.1;

          if(isDefined(player)) {
            player suicide();
          }
        }
      }
    }

    wait 1;
    var_3b04edb8419534bb = [];

    foreach(player in level.var_d59cf14644e9665e.var_926b5e4bfc8821e8) {
      if(!isDefined(player) || arraycontains(var_3b04edb8419534bb, player)) {
        continue;
      }

      foreach(var_fecfb16accc29d23 in function_c7acd4587cb59372(player)) {
        if(isDefined(var_fecfb16accc29d23)) {
          var_3b04edb8419534bb = arraycombineunique(var_3b04edb8419534bb, [var_fecfb16accc29d23]);

          if(isDefined(var_fecfb16accc29d23.var_893a22cc81088643)) {
            var_fecfb16accc29d23 notify(#"hash_cc7c23af0fb7caa2");
            var_fecfb16accc29d23 notify(#"hash_a71f322fc70ec58c");
            var_fecfb16accc29d23.var_893a22cc81088643 destroy();
          }
        }
      }

      level thread function_7192ca3c2c335db3(player, 0);
    }

    level thread reset_exfil();
    return;
  }

  var_cadcf850a34a7e32 = level.var_d59cf14644e9665e.activator;

  if(!isDefined(var_cadcf850a34a7e32)) {
    var_cadcf850a34a7e32 = level.players[0];
  }

  foreach(player in level.players) {
    player notify(#"hash_cc7c23af0fb7caa2");
    player val::set("zm_death", "ignoreme", 1);
    player val::set("zm_death", "allow_battlechatter_vo", 0);
    player val::set("zm_death", "freezecontrols", 1);
    player lower_message::clearlowermessages();
    player killstreaks::clearkillstreaks();

    if(isDefined(player) && player != var_cadcf850a34a7e32) {
      player childthread zm_laststand::function_5d6a634bb68613e6(player != var_cadcf850a34a7e32, "game_over_scene_fade_in");
    }
  }

  level notify(#"hash_c3feb4193eacaf44");
  zm_exfil::function_e6ec4f11056ffdc7();
  level.var_41e82ca9c2b4c55a = 1;
  level utility::flag_set("zm_game_over");
  level thread end_game();
  overlord::function_2fb527a541b257(0);
  level thread zm_laststand::function_ab2c39348fbcf6d6();
  level utility::flag_clear("exfil_active");
  setomnvarforallclients("post_game_state", 20);

  if(utility::flag("begin_round_logic") && isDefined(var_cadcf850a34a7e32)) {
    level.var_1b2bc7c44eeecd0b = level.var_d59cf14644e9665e.var_d550813bd98b6d66;
    var_7b8ffaa6c63ef003 = zm_laststand::function_5189df1acc69397e(level.var_d59cf14644e9665e.var_b17f878571b1da3f);
    var_cc0ee74b868e5b05 = var_cadcf850a34a7e32 zm_laststand::function_400be99570de9f41(var_7b8ffaa6c63ef003);
    var_cadcf850a34a7e32 zm_laststand::function_329ff51e7377c8ed(var_cc0ee74b868e5b05, var_7b8ffaa6c63ef003.scenebundle);
  }

  level utility::flag_set("sat_exfil_game_over_scene_played");
  level thread namespace_c0b4f2882c9d100f::function_bf5218ef598f0235(namespace_c0b4f2882c9d100f::function_157326aa0e824343(#"game_over"));
  wait 0.25;

  foreach(player in level.players) {
    player.br_iseliminated = 1;
    player br_public::function_7813786b92d850ff(1);
    player br_utility::updateplayereliminatedomnvar();
    player playlocalsound(#"cin_t10_zm_vig_squad_eliminated");
    player thread playerlogic::spawnintermission(undefined, undefined, 0);
    player notify(#"game_over_scene_fade_in");
  }

  setomnvarforallclients("ui_br_squad_eliminated_active", 1);
  level notify(#"zm_end_game_notify");
  level thread reset_exfil();
}

function private end_game() {
  level endon(#"game_ended");
  utility::waittill_notify_or_timeout("zm_end_game_notify", 20);
  thread namespace_2c0a06b7d96890b6::endgame("none", game["end_reason"]["mp_faction_eliminated"]);
}

function function_2c9edb782b5f848d(player, var_6b7ddb30cb82d43, var_888c85470ca583ef) {
  level endon(#"game_ended");
  player endon(#"disconnect");

  if(player.var_472e2d036e427d3b) {
    return;
  }

  player.var_472e2d036e427d3b = 1;

  if(var_6b7ddb30cb82d43) {
    if(getdvarint(@ "hash_9e65802ccf655e9b", 0) <= 0) {
      namespace_af5a2e4a7277c1d::function_9ccfbe4c13cff176(player);
    }

    level callback::callback("zm_exfil_success", {
      #var_957e9d25e3f9e03: [player]
    });
  } else {
    level callback::callback("zm_exfil_failure", {
      #var_957e9d25e3f9e03: [player]
    });
  }

  if(utility::issharedfuncdefined(#"zm_sat_exfil", #"hash_47c6e605071f9f2a")) {
    utility::callsharedfunc(#"zm_sat_exfil", #"hash_47c6e605071f9f2a");
  }

  if(!isalive(player)) {
    player.br_iseliminated = 1;
    player br_public::function_7813786b92d850ff(1);
    player br_utility::updateplayereliminatedomnvar();
    player playlocalsound(#"cin_t10_zm_vig_squad_eliminated");
    player thread playerlogic::spawnintermission(undefined, undefined, 0);
  }

  player val::set("zm_exfil", "ignoreme", 1);
  player val::set("zm_death", "allow_battlechatter_vo", 0);
  player function_8f261015e4f861ae(var_6b7ddb30cb82d43);
  player thread function_cc99e9d2d4cb0837(var_6b7ddb30cb82d43, var_888c85470ca583ef);
}

function function_c81878d0f9bbe2ec(position, radius, start_delay) {
  level endon(#"game_ended");

  if(isDefined(start_delay)) {
    wait start_delay;
  }

  if(!isDefined(position)) {
    return;
  }

  function_6cfdc47bfec6eef4("dark_energy_explosion", position);

  if(level.var_d59cf14644e9665e.var_d0905d62662e6f10.size) {
    level.var_d59cf14644e9665e.var_d0905d62662e6f10 = function_46f9072493651dc9(level.var_d59cf14644e9665e.var_d0905d62662e6f10);

    foreach(zombie in level.var_d59cf14644e9665e.var_d0905d62662e6f10) {
      if(isalive(zombie)) {
        if(zombie.magic_bullet_shield) {
          zombie ai::stop_magic_bullet_shield();
        }

        if(distancesquared(zombie.origin, position) < squared(radius)) {
          delay_time = distance(zombie.origin, position) / 1000;
          zombie thread utility::delaythread(delay_time, &function_10bb9ac2b125d0cd);
          continue;
        }

        zombie kill();
      }
    }
  }

  if(isalive(level.var_d59cf14644e9665e.var_d550813bd98b6d66)) {
    if(isDefined(level.var_d59cf14644e9665e.var_d550813bd98b6d66) && issubstr(level.var_d59cf14644e9665e.var_d550813bd98b6d66.subclass, "zombie_viper") && !issubstr(level.var_d59cf14644e9665e.var_d550813bd98b6d66.subclass, "zombie_viper_mini")) {
      level.var_d59cf14644e9665e.var_d550813bd98b6d66.var_c3746c711044489d = 1;
    }

    level.var_d59cf14644e9665e.var_d550813bd98b6d66 kill();
  }

  zombies = getaiarrayinradius(position, radius, "team_two_hundred");
  zombies = function_46f9072493651dc9(zombies);

  foreach(zombie in zombies) {
    if(isalive(zombie)) {
      if(zombie.magic_bullet_shield) {
        zombie ai::stop_magic_bullet_shield();
      }

      delay_time = distance(zombie.origin, position) / 1000;
      zombie thread utility::delaythread(delay_time, &function_44f5bec4abb163f1);
    }
  }
}

function function_44f5bec4abb163f1() {
  var_915257d4b1251540 = self;

  if(var_915257d4b1251540.var_698cf8d8d4a8cbb9) {
    if(!var_915257d4b1251540 val::get("damageshield")) {
      var_915257d4b1251540.nuked = 1;
      var_915257d4b1251540.full_gib = 1;
      var_915257d4b1251540.forceannihilate = 1;
      var_915257d4b1251540.no_powerups = 1;
      var_915257d4b1251540.var_a13bed1ac47e1b2c = 1;
      var_915257d4b1251540 kill();
    }

    return;
  }

  if(var_915257d4b1251540.aicategory != "normal") {
    if(var_915257d4b1251540.aicategory == "hvt" || var_915257d4b1251540.aicategory == "boss") {
      return;
    }

    var_915257d4b1251540 zm_cleanup_manager::function_44f5bec4abb163f1(undefined, 1);
    return;
  }

  var_915257d4b1251540.nuked = 1;
  var_915257d4b1251540.full_gib = 1;
  var_915257d4b1251540.forceannihilate = 1;
  var_915257d4b1251540.no_powerups = 1;
  var_915257d4b1251540.var_a13bed1ac47e1b2c = 1;
  var_915257d4b1251540 zm_cleanup_manager::function_dd62e2042418b7e5();
  var_915257d4b1251540 kill();
}

function function_10bb9ac2b125d0cd() {
  if(isalive(self)) {
    self kill();
  }
}

function reset_exfil() {
  level endon(#"game_ended");

  if(isDefined(level.var_d59cf14644e9665e.var_d867cc41c15a2fd1.scriptable)) {
    level.var_d59cf14644e9665e.var_d867cc41c15a2fd1.scriptable utility::function_32b24db3127bff40("anim", "close");
  }

  level notify(#"hash_db9e0230721b176f");
  level musicbank_utility::function_4f253fd35ec68cbc(level.players, #"exfil");
  callback::remove(#"player_death", &function_16ec67c3f3ee8f87);
  callback::remove(#"player_disconnect", &function_16ec67c3f3ee8f87);
  callback::remove("on_zombie_viper_eject", &function_fd0163c8bbedff53);

  if(isDefined(level.var_d59cf14644e9665e.var_d867cc41c15a2fd1.var_c6883f07ae9a466) && !objidpoolmanager::function_fb05d646a96ed99e(level.var_d59cf14644e9665e.var_d867cc41c15a2fd1.var_c6883f07ae9a466)) {
    objidpoolmanager::returnobjectiveid(level.var_d59cf14644e9665e.var_d867cc41c15a2fd1.var_c6883f07ae9a466);
    level.var_d59cf14644e9665e.var_d867cc41c15a2fd1.var_c6883f07ae9a466 = undefined;
  }

  function_e6d25909c7962ebf("disable");
  zm_quest::function_a62dc5b7c911530();

  foreach(player in level.players) {
    if(isDefined(player)) {
      player function_9515b3c2d065c86b();
      player utility::ent_flag_clear("showed_exfil_hud_splash");
      player utility::ent_flag_clear("show_exfil_hud");
      player utility::ent_flag_clear("showed_reach_exfil_hud");
      player utility::ent_flag_clear("showed_kill_hvt_hud");
    }
  }

  level utility::flag_clear("exfil_start");
  level utility::flag_clear("exfil_active");
  level utility::flag_clear("exfil_kill_hvt_start");
  level utility::flag_clear("exfil_escape_step_start");

  if(utility::flag("sat_exfil_completed")) {
    utility::flag_clear("sat_exfil_completed");
  }

  level.var_916aae8097d37e9e = undefined;
  zm_round_spawning::function_2f0d03da6725e4b9();
  level.var_d59cf14644e9665e.var_926b5e4bfc8821e8 = undefined;
  level.var_d59cf14644e9665e.var_d867cc41c15a2fd1 = undefined;
  level.var_d59cf14644e9665e.var_ec79a780dfbb2ad7 = 0;
  setomnvar("ui_is_exfil_available", 0);
  setomnvar("ui_is_exfil_active", 0);
}

function function_32996f57d7652cac() {
  self notify(#"hash_9caa96948a3851d2");
  self endon(#"hash_9caa96948a3851d2");
  level endon(#"game_ended");

  if(level.var_41e82ca9c2b4c55a || level.gameended) {
    return;
  }

  wait 1;

  if(isDefined(level.players) && level.players.size > 0) {
    var_213f9bfe19ad2d4d = 0;

    foreach(player in level.players) {
      if(namespace_af5a2e4a7277c1d::function_f37cfdf04b932a03(player, 0, 1)) {
        var_213f9bfe19ad2d4d = 1;
        break;
      }
    }

    if(var_213f9bfe19ad2d4d) {
      return;
    }
  }

  if(level.var_41e82ca9c2b4c55a || level.gameended) {
    return;
  }

  if(!level utility::flag("sat_exfil_game_over_scene_played")) {
    exfil_failed();
  }

  level.var_41e82ca9c2b4c55a = 1;
  level utility::flag_set("zm_game_over");
  thread namespace_2c0a06b7d96890b6::endgame("none", game["end_reason"]["mp_faction_eliminated"]);
}

function function_3eac0e6e5ed080d(radius) {
  if(!isDefined(self)) {
    return;
  }

  spawn_pos = self.override_exfil_center.origin ?? self.origin;
  self.var_9bb38cfdf24092d5 = spawnscriptable(level.var_d59cf14644e9665e.var_9443086510150b8e, spawn_pos);
  waitframe();
  str_state = string(radius);

  if(level utility::flag("use_custom_exfil_vfx") && self.var_9bb38cfdf24092d5 getscriptableparthasstate("area_fx", str_state + "_custom")) {
    str_state += "_custom";
  }

  self.var_9bb38cfdf24092d5 utility::function_32b24db3127bff40("area_fx", str_state);
}

function function_2291f39050adb26c() {
  if(isDefined(self.var_9bb38cfdf24092d5)) {
    self.var_9bb38cfdf24092d5 freescriptable();
  }
}

function function_c51e7f107743f337() {
  return level.var_d59cf14644e9665e.var_d867cc41c15a2fd1.override_exfil_center.origin ?? level.var_d59cf14644e9665e.var_d867cc41c15a2fd1.origin;
}

function function_3b6fdecae0ef008a() {
  return utility::flag("zm_vote_active") || utility::flag("exfil_start");
}

function private function_c4fd4bb2713ee299(feature) {
  s_exfil = feature;
  s_exfil.last_state = s_exfil.states;
  function_e6d25909c7962ebf("disable");
  s_exfil thread function_52d6f3b3ec113558();
}

function private function_808b25c17cbd5c92(feature) {
  s_exfil = feature;

  if(!utility::flag("exfil_escape_step_start")) {
    assert(s_exfil.last_state, "<dev string:x137>" + s_exfil.states);
    function_e6d25909c7962ebf(s_exfil.last_state);
  }
}

function private function_52d6f3b3ec113558() {
  self endon(#"hash_2bff5419e96111b9");
  utility::flag_wait("exfil_escape_step_start");

  while(self.states != "exit") {
    waitframe();
  }

  content_manager::function_13d44270fee9b51c(self, "exfil");
}

function function_f9d0937c45acb483() {
  devgui::function_9082edeb5db93280("<dev string:x16c>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x17a>", "<dev string:x17a>", &function_4143812c60f4d351);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x195>", "<dev string:x195>", &function_f4b9e583ff03e0b8);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1b1>", "<dev string:x1c6>", &function_71fa564f4dc3f49b);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1db>", "<dev string:x1db>", &function_2c498449aa88cdc8);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1eb>", "<dev string:x1eb>", &function_4909f0012d3ddaf);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1fd>", "<dev string:x1fd>", &function_c0ebc34f028c64a7);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x206>", "<dev string:x206>", &function_d7cafb3dfb885bbe);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x21e>", "<dev string:x21e>", &function_bbc1a0349fa56aa);
  devgui::function_cd4e263c1f3018ae("<dev string:x239>", "<dev string:x256>", &function_d2b47ba829ea2be8);
  devgui::function_cd4e263c1f3018ae("<dev string:x273>", "<dev string:x291>", &function_d2b47ba829ea2be8);
  devgui::function_cd4e263c1f3018ae("<dev string:x2af>", "<dev string:x2c3>", &function_5e7a82b5ff72dc0a);
  devgui::function_cd4e263c1f3018ae("<dev string:x2d7>", "<dev string:x2ec>", &function_5e7a82b5ff72dc0a);
  devgui::function_cd4e263c1f3018ae("<dev string:x301>", "<dev string:x316>", &function_5e7a82b5ff72dc0a);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x32b>", "<dev string:x32b>", &function_58aadf1b05709fe0);
  devgui::function_77df7fe7dd273e10();
}

function function_58aadf1b05709fe0() {
  foreach(var_d3ca73a9b551e263 in level.var_d59cf14644e9665e.var_c7cfc464905e7bcd) {
    var_d3ca73a9b551e263 function_3eac0e6e5ed080d(string(var_d3ca73a9b551e263.var_5542f497e2de8809));
  }
}

function function_5e7a82b5ff72dc0a(params) {
  foreach(var_d3ca73a9b551e263 in level.var_d59cf14644e9665e.var_c7cfc464905e7bcd) {
    var_d3ca73a9b551e263 function_3eac0e6e5ed080d(params[0]);
  }
}

function function_d2b47ba829ea2be8(params) {
  state = params[0];

  foreach(s_exfil in level.var_d59cf14644e9665e.var_c7cfc464905e7bcd) {
    s_exfil.scriptable utility::function_32b24db3127bff40("<dev string:x342>", state);
  }
}

function function_bbc1a0349fa56aa() {
  level.var_7e97ab6e80e19ffa = 15;
}

function function_d7cafb3dfb885bbe() {
  if(isDefined(level.var_d59cf14644e9665e.var_d550813bd98b6d66)) {
    level.var_d59cf14644e9665e.var_d550813bd98b6d66 kill();
  }
}

function function_c0ebc34f028c64a7() {
  level.players[0] thread function_8f261015e4f861ae(1);
  level.players[0] thread function_cc99e9d2d4cb0837(1);
}

function function_71fa564f4dc3f49b() {
  level.players[0] zm_quest::function_fba942a1cfd85f5d(1, 0, #"sat_exfil", #"hash_9ea04767c4b7c4dd");
  level.players[0] zm_quest::function_cd1f2fee4749fb0a(0, #"sat_exfil", #"hash_9ea04767c4b7c4dd");
  level.players[0] zm_quest::function_612a9ad0db22c29c(level.var_d59cf14644e9665e.var_8bebb26a2e66edb1, 0, #"sat_exfil", #"hash_9ea04767c4b7c4dd");
  level.players[0] zm_quest::function_194bde735238c397(0, 0, #"sat_exfil", #"hash_9ea04767c4b7c4dd");
}

function function_4909f0012d3ddaf() {
  level.players[0] function_8f261015e4f861ae(1);
}

function function_2c498449aa88cdc8() {
  playsoundatpos(level.players[0].origin, "<dev string:x1db>");
}

function function_4143812c60f4d351() {
  function_e6d25909c7962ebf("<dev string:x347>");
  function_ca4b478da8448624(1);
}

function function_f4b9e583ff03e0b8() {
  function_e6d25909c7962ebf("<dev string:x351>");
  function_ca4b478da8448624(0);
}

# /