/***********************************************
 * Decompiled by ATE47 and Edited by SyndiShanX
 * Script: zm\zm_towers_narrative.gsc
***********************************************/

#include scripts\core_common\array_shared;
#include scripts\core_common\callbacks_shared;
#include scripts\core_common\clientfield_shared;
#include scripts\core_common\flag_shared;
#include scripts\core_common\scene_shared;
#include scripts\core_common\struct;
#include scripts\core_common\trigger_shared;
#include scripts\core_common\util_shared;
#include scripts\zm_common\zm_unitrigger;
#include scripts\zm_common\zm_utility;

#namespace zm_towers_narrative;

init() {
  level flag::init(#"hash_64e187377acec152");
  level flag::init(#"hash_61f2d2e8517e7f57");
  level flag::init(#"hash_407e0345ce2708de");
  level flag::init(#"hash_3eea1302aae8fea1");
  level flag::init(#"hash_3bdb012f2eaac96");
  level flag::init(#"hash_506f1fac74cfdd86");
  level flag::init(#"hash_4ea18d3d5847ab0c");
  level flag::init(#"hash_aab8ed14df98649");
  level flag::init(#"hash_3af375942a1c2785");
  level flag::init(#"hash_7b6594521dfb7bb1");
  level flag::init(#"hash_3e90f82a2802b3");
  level flag::init(#"hash_26c9e53e0e558572");
  level flag::init(#"hash_4863d7214aa660e2");
  level flag::init(#"remus_started");

  if(!zm_utility::is_ee_enabled()) {
    hidemiscmodels("mdl_narrative_ix");
    hidemiscmodels("mdl_narrative_ink");
    hidemiscmodels("mdl_narrative_egg");
  }

  mdl_frame = getEnt("narsho", "targetname");
  mdl_frame hide();
  a_s_scrolls = struct::get_array(#"s_narrative_scroll");
  array::thread_all(a_s_scrolls, &function_58c9a8b3, 1);
  a_s_skulls = struct::get_array(#"s_narrative_skull");
  array::thread_all(a_s_skulls, &function_58c9a8b3);
  level thread function_c2e32573("narrative_whispers", array(#"vox_ee_prima_intro_orac_0", #"hash_4af81ddd4ad3f4d1", #"vox_ee_library_orac_0", #"hash_7f6bf79b60f1e8d4"), 1, #"zmb_sq_audiolog_oracle_start", #"zmb_sq_audiolog_oracle_end", 1.5);
  level thread function_c2e32573("narrative_warning", array(#"hash_5c9150da16c41e10", #"hash_66dd1564ba1e9474", #"hash_4489363f604b439c", #"hash_4e2811c0bd19be20", #"hash_7101f8d31ad66888"), 1);
  level thread function_a38e222b();
  level thread function_831dcf3e();
  level thread function_7c66ee1b();
  level thread function_1d63d95a();
  level thread function_e0f3a28d();
  level thread function_bf573b44();
  level thread acid_trap_think();
  level thread function_81c8a125();
  level thread function_a533efc0();
  level thread function_cb2c487d();
  level thread scepter_think();

  if(zm_utility::is_ee_enabled()) {
    var_9ce1269a = getEnt("mdl_narrative_lead", "targetname");
    var_9ce1269a clientfield::set("" + #"hash_2407f687f7d24a83", 1);
  }

  level thread function_b315d709();
}

function_58c9a8b3(var_c1146e81 = 0) {
  level endon(#"end_game");

  if(!zm_utility::is_ee_enabled()) {
    if(var_c1146e81) {
      hidemiscmodels(self.target);
    }

    self struct::delete();
    return;
  }

  e_player = self zm_unitrigger::function_fac87205(&function_77467f4d);

  if(var_c1146e81) {
    hidemiscmodels(self.target);
  }

  if(isDefined(self.var_b35b6be6)) {}

  if(isDefined(self.script_notify)) {
    level notify(self.script_notify, {
      #e_player: e_player, #v_origin: self.origin
    });
  }

  self struct::delete();
}

function_77467f4d(e_player) {
  var_5168e40f = e_player zm_utility::is_player_looking_at(self.stub.related_parent.origin, 0.99, 0);
  var_2d08c5b3 = level flag::get(#"hash_64e187377acec152");
  return !var_2d08c5b3 && var_5168e40f;
}

function_c2e32573(str_notify, a_str_vo, var_4bb99e1c = 1, var_763c80f1, var_109c646f, var_e688ce8f = 0) {
  level endon(#"end_game");

  if(!zm_utility::is_ee_enabled()) {
    return;
  }

  if(!isDefined(a_str_vo)) {
    a_str_vo = [];
  } else if(!isarray(a_str_vo)) {
    a_str_vo = array(a_str_vo);
  }

  foreach(str_vo in a_str_vo) {
    s_waitresult = level waittill(str_notify);
    level flag::set(#"hash_64e187377acec152");
    v_origin = s_waitresult.v_origin;

    if(isDefined(var_763c80f1)) {
      playSoundAtPosition(var_763c80f1, v_origin);
      wait 1.5;
    }

    if(var_4bb99e1c) {
      playSoundAtPosition(str_vo, v_origin);
    } else {
      foreach(e_player in level.players) {
        e_player playsoundtoplayer(str_vo, e_player);
      }
    }

    function_d24a0f09(str_vo, var_e688ce8f);

    if(isDefined(var_109c646f)) {
      playSoundAtPosition(var_109c646f, v_origin);
    }

    level flag::clear(#"hash_64e187377acec152");
  }
}

function_d24a0f09(str_vo, var_e688ce8f = 0) {
  n_duration = soundgetplaybacktime(str_vo);
  n_duration = float(n_duration) / 1000;
  n_duration -= var_e688ce8f;

  if(n_duration > 0) {
    wait n_duration;
  }
}

function_a38e222b() {
  level endon(#"end_game");

  if(!zm_utility::is_ee_enabled()) {
    return;
  }

  for(i = 0; i < 4; i++) {
    waitresult = level waittill(#"narrative_explore");
    level flag::set(#"hash_64e187377acec152");
    var_e25ba3b3 = spawn("script_origin", waitresult.v_origin);
    var_e25ba3b3 playSound(#"zmb_sq_audiolog_scroll_start");
    var_e25ba3b3 playLoopSound(#"zmb_sq_audiolog_scroll_lp");
    wait 2;

    switch (i) {
      case 0:
        a_str_vo = array(#"hash_4e3fb2f478282bfd", #"hash_4e3fb1f478282a4a", #"hash_29468385390c3a5", #"hash_4e3faff4782826e4", #"hash_29462385390b973");
        break;
      case 1:
        a_str_vo = array(#"hash_68fa60075be1fd59", #"hash_5838015b257fcbb8", #"hash_68fa5e075be1f9f3", #"hash_5838035b257fcf1e", #"hash_68fa64075be20425", #"hash_5838055b257fd284", #"hash_68fa62075be200bf", #"hash_5838075b257fd5ea", #"hash_68fa68075be20af1", #"hash_5837f95b257fbe20", #"hash_436b0f8120fe7fe2", #"hash_66f5d6e0b826d9cb", #"hash_436b0d8120fe7c7c");
        break;
      case 2:
        a_str_vo = array(#"hash_4170147034d51e4c", #"hash_4769619b76b935b9", #"hash_4170167034d521b2", #"hash_47695f9b76b93253", #"hash_4170107034d51780", #"hash_4769659b76b93c85", #"hash_4170127034d51ae6", #"hash_4769639b76b9391f", #"hash_41701c7034d52be4", #"hash_4769699b76b94351", #"hash_1146642abcb5f7cb", #"hash_1146632abcb5f618", #"hash_6943aa9c6250957", #"hash_1146652abcb5f97e", #"hash_69438a9c62505f1", #"hash_69437a9c625043e", #"hash_69436a9c625028b");
        break;
      case 3:
        a_str_vo = array(#"hash_56a6dd4f9ee2ba10", #"hash_56a6de4f9ee2bbc3", #"hash_56a6df4f9ee2bd76", #"hash_56a6e04f9ee2bf29");
        break;
    }

    for(a = 0; a < a_str_vo.size; a++) {
      var_d34b6d2b = function_b116e882(i, a, 1);

      if(isDefined(var_d34b6d2b)) {
        playSoundAtPosition(var_d34b6d2b, waitresult.v_origin);
      }

      playSoundAtPosition(a_str_vo[a], waitresult.v_origin);
      function_d24a0f09(a_str_vo[a]);
      var_d34b6d2b = function_b116e882(i, a, 0);

      if(isDefined(var_d34b6d2b)) {
        playSoundAtPosition(var_d34b6d2b, waitresult.v_origin);
      }

      function_cfb5afb3(i, a);
    }

    var_e25ba3b3 stoploopsound();
    var_e25ba3b3 playSound(#"zmb_sq_audiolog_scroll_stop");
    waitframe(1);
    var_e25ba3b3 delete();
    level flag::clear(#"hash_64e187377acec152");
  }
}

function_cfb5afb3(var_237f80b0, var_54bb7f87) {
  n_waittime = undefined;

  switch (var_237f80b0) {
    case 2:
      if(var_54bb7f87 == 9) {
        n_waittime = 0.35;
      }

      if(var_54bb7f87 == 10) {
        n_waittime = 2.23;
      }

      if(var_54bb7f87 == 13) {
        n_waittime = 0.54;
      }

      if(var_54bb7f87 == 14) {
        n_waittime = 5.8;
      }

      if(var_54bb7f87 == 15) {
        n_waittime = 1.6;
      }

      break;
  }

  if(isDefined(n_waittime)) {
    wait n_waittime;
    return;
  }

  waitframe(1);
}

function_b116e882(var_237f80b0, var_54bb7f87, var_5876458) {
  var_d34b6d2b = undefined;

  if(var_5876458) {
    switch (var_237f80b0) {
      case 0:
        if(var_54bb7f87 == 0) {
          var_d34b6d2b = #"zmb_sq_audiolog_quest_sfx_zombies";
        }

        if(var_54bb7f87 == 1) {
          var_d34b6d2b = #"zmb_sq_audiolog_quest_sfx_1";
        }

        if(var_54bb7f87 == 3) {
          var_d34b6d2b = #"zmb_sq_audiolog_quest_sfx_2";
        }

        if(var_54bb7f87 == 4) {
          var_d34b6d2b = #"zmb_sq_audiolog_quest_sfx_3";
        }

        break;
      case 2:
        if(var_54bb7f87 == 9) {
          var_d34b6d2b = #"zmb_sq_audiolog_sacrifice_sfx_1";
        }

        if(var_54bb7f87 == 11) {
          var_d34b6d2b = #"zmb_sq_audiolog_sacrifice_sfx_2";
        }

        if(var_54bb7f87 == 12) {
          var_d34b6d2b = #"zmb_sq_audiolog_sacrifice_sfx_3";
        }

        if(var_54bb7f87 == 13) {
          var_d34b6d2b = #"zmb_sq_audiolog_sacrifice_sfx_4";
        }

        if(var_54bb7f87 == 14) {
          var_d34b6d2b = #"zmb_sq_audiolog_sacrifice_sfx_5";
        }

        break;
      case 3:
        if(var_54bb7f87 == 2) {
          var_d34b6d2b = #"zmb_sq_audiolog_appease_sfx_1";
        }

        break;
    }
  } else {
    switch (var_237f80b0) {
      default:
        var_d34b6d2b = undefined;
        break;
    }
  }

  return var_d34b6d2b;
}

function_831dcf3e() {
  level endon(#"end_game");
  var_8a88c4c8 = getEnt("mdl_narrative_dirt", "targetname");
  a_t_braziers = getEntArray("t_narrative_hoop", "targetname");

  if(!zm_utility::is_ee_enabled()) {
    var_8a88c4c8 delete();
  } else {
    level.var_75fb83c = 0;
    level.var_3d8b20c0 = a_t_braziers.size;

    foreach(t_brazier in a_t_braziers) {
      t_brazier flag::init(#"hash_6e4b1162d4626a6e");
      t_brazier thread function_51f7da68();
    }

    level flag::wait_till(#"hash_61f2d2e8517e7f57");
    callback::on_connect(&function_da2c37fc);
    array::thread_all(level.players, &function_da2c37fc);
    level flag::wait_till(#"hash_407e0345ce2708de");
    callback::remove_on_connect(&function_da2c37fc);
  }

  foreach(t_brazier in a_t_braziers) {
    mdl_fx = getEnt(t_brazier.target, "targetname");

    if(zm_utility::is_ee_enabled()) {
      mdl_fx clientfield::set("" + #"narrative_brazier_fire", 0);
    }

    mdl_fx delete();
    t_brazier delete();
  }

  vol_pedestal = getEnt("vol_narrative_smash", "targetname");
  vol_pedestal delete();
}

function_51f7da68() {
  self notify("1a5e7df7e5c92d42");
  self endon("1a5e7df7e5c92d42");
  level endon(#"end_game");
  self endon(#"death");
  mdl_fx = getEnt(self.target, "targetname");

  if(self flag::get(#"hash_6e4b1162d4626a6e")) {
    mdl_fx clientfield::set("" + #"narrative_brazier_fire", 0);
    self flag::clear(#"hash_6e4b1162d4626a6e");
  }

  while(true) {
    s_waitresult = level waittill(#"wraith_fire_impact");
    v_origin = s_waitresult.var_814c9389;

    if(istouching(v_origin, self)) {
      break;
    }
  }

  var_d34eaa6e = level.var_75fb83c + 1;

  if(var_d34eaa6e == self.script_int) {
    level.var_75fb83c = var_d34eaa6e;
    self flag::set(#"hash_6e4b1162d4626a6e");
    mdl_fx clientfield::set("" + #"narrative_brazier_fire", 1);

    if(level.var_75fb83c >= level.var_3d8b20c0) {
      level flag::set(#"hash_61f2d2e8517e7f57");
    }

    return;
  }

  level.var_75fb83c = 0;
  a_t_braziers = getEntArray("t_narrative_hoop", "targetname");
  arrayremovevalue(a_t_braziers, self);
  array::thread_all(a_t_braziers, &function_51f7da68);
  self thread function_51f7da68();
}

function_da2c37fc() {
  self notify("49bddca4a088db84");
  self endon("49bddca4a088db84");
  level endon(#"end_game", #"hash_407e0345ce2708de");
  self endon(#"disconnect");
  vol_pedestal = getEnt("vol_narrative_smash", "targetname");

  while(true) {
    for(e_storm = self.e_storm; !isDefined(e_storm); e_storm = self.e_storm) {
      waitframe(1);
    }

    if(e_storm istouching(vol_pedestal)) {
      self thread function_2160d544();
      level flag::set(#"hash_407e0345ce2708de");
      break;
    }

    waitframe(1);
  }
}

function_2160d544() {
  level endon(#"end_game");
  var_8a88c4c8 = getEnt("mdl_narrative_dirt", "targetname");
  var_8a88c4c8 clientfield::set("" + #"hash_2407f687f7d24a83", 1);
  self function_964ec142();

  if(!level flag::get(#"hash_3eea1302aae8fea1")) {
    var_8a88c4c8 clientfield::set("" + #"hash_2407f687f7d24a83", 0);
  }
}

function_964ec142() {
  level endon(#"end_game");
  self endon(#"death", #"weapon_change");
  vol_cipher = getEnt("vol_narrative_dirt", "targetname");

  while(true) {
    self waittill(#"weapon_melee");

    if(self getcurrentweapon() == level.hero_weapon[#"hammer"][2]) {
      v_origin = self getweaponmuzzlepoint();
      v_dir = self getweaponforwarddir();
      v_end = v_origin + vectorscale(v_dir, 20000);
      a_trace = beamtrace(v_origin, v_end, 0, self);
      v_hit = a_trace[#"position"];

      if(isDefined(v_hit) && istouching(v_hit, vol_cipher)) {
        level flag::set(#"hash_3eea1302aae8fea1");
        break;
      }
    }
  }
}

function_7c66ee1b() {
  level endon(#"end_game");
  var_8a88c4c8 = getEnt("mdl_narrative_flop", "targetname");
  s_loc = struct::get(#"s_narrative_hand_unitrigger");
  s_hand = struct::get(#"s_narrative_hand");

  if(!zm_utility::is_ee_enabled()) {
    var_8a88c4c8 delete();
    s_loc struct::delete();
    scene::add_scene_func(s_hand.script_narrative_scene, &function_f3c29d33, "init");
    s_hand struct::delete();
    return;
  }

  s_loc zm_unitrigger::function_fac87205(&function_bc24a9ea);
  level thread scene::play(s_hand.script_narrative_scene);
  s_loc struct::delete();
  s_hand struct::delete();
  var_8a88c4c8 clientfield::set("" + #"hash_2407f687f7d24a83", 1);
}

function_f3c29d33(a_ents) {
  level scene::remove_scene_func(self.scriptbundlename, &function_f3c29d33, "init");
  self scene::stop();
  mdl_hand = a_ents[#"prop 1"];
  mdl_hand delete();
}

function_bc24a9ea(e_player) {
  s_hand = struct::get(#"s_narrative_hand");
  str_stance = e_player getstance();
  var_39b20ef6 = e_player zm_utility::is_player_looking_at(s_hand.origin, 0.99, 0);
  var_4e28e4e2 = str_stance == "crouch" || str_stance == "prone";
  return var_39b20ef6 && var_4e28e4e2;
}

function_1d63d95a() {
  level endon(#"end_game");
  var_8a88c4c8 = getEnt("mdl_narrative_crawl", "targetname");

  if(!zm_utility::is_ee_enabled()) {
    var_8a88c4c8 delete();
    return;
  }

  while(true) {
    level flag::wait_till("special_round");
    level thread function_1614d162();
    level thread function_ce1c5cac();
    level flag::wait_till_any(array(#"hash_3bdb012f2eaac96", #"hash_506f1fac74cfdd86"));

    if(level flag::get(#"hash_3bdb012f2eaac96")) {
      break;
    }

    level flag::clear(#"hash_506f1fac74cfdd86");
  }

  t_trigger = getEnt("t_narrative_crawl", "targetname");
  t_trigger delete();
  var_8a88c4c8 clientfield::set("" + #"hash_2407f687f7d24a83", 1);
}

function_1614d162() {
  level endon(#"end_game", #"hash_506f1fac74cfdd86");
  trigger::wait_till("t_narrative_crawl");
  level flag::set(#"hash_3bdb012f2eaac96");
}

function_ce1c5cac() {
  level endon(#"end_game", #"hash_3bdb012f2eaac96");
  level flag::wait_till_clear("special_round");
  level flag::set(#"hash_506f1fac74cfdd86");
}

function_e0f3a28d() {
  level endon(#"end_game");
  var_8a88c4c8 = getEnt("mdl_narrative_soak", "targetname");
  var_86e77481 = getEntArray("t_narrative_soak", "targetname");

  if(!zm_utility::is_ee_enabled()) {
    var_8a88c4c8 delete();
  } else {
    level.var_c51a5ce0 = 0;
    level.var_98d9a07c = var_86e77481.size;
    array::thread_all(var_86e77481, &function_341bdf82);
    level flag::wait_till(#"hash_4ea18d3d5847ab0c");
    var_8a88c4c8 clientfield::set("" + #"hash_2407f687f7d24a83", 1);
  }

  array::delete_all(var_86e77481);
}

function_341bdf82() {
  self notify("45a4563ed2519f47");
  self endon("45a4563ed2519f47");
  level endon(#"end_game");
  self endon(#"death");

  while(true) {
    s_waitresult = self waittill(#"damage");
    w_weapon = s_waitresult.weapon;
    v_origin = s_waitresult.position;

    if(istouching(v_origin, self) && zm_utility::is_frag_grenade(w_weapon)) {
      break;
    }
  }

  var_8bcd06a0 = level.var_c51a5ce0 + 1;

  if(var_8bcd06a0 == self.script_int) {
    level.var_c51a5ce0 = var_8bcd06a0;

    if(level.var_c51a5ce0 >= level.var_98d9a07c) {
      level flag::set(#"hash_4ea18d3d5847ab0c");
    }

    return;
  }

  level.var_c51a5ce0 = 0;
  var_86e77481 = getEntArray("t_narrative_soak", "targetname");
  arrayremovevalue(var_86e77481, self);
  array::thread_all(var_86e77481, &function_341bdf82);
  self thread function_341bdf82();
}

function_bf573b44() {
  level endon(#"end_game");
  var_8a88c4c8 = getEnt("mdl_narrative_payback", "targetname");
  a_vol_statues = getEntArray("vol_narrative_payback", "targetname");

  if(!zm_utility::is_ee_enabled()) {
    var_8a88c4c8 delete();
  } else {
    level.var_1a87adb6 = 0;
    level.var_4cc66ca4 = a_vol_statues.size;
    callback::on_connect(&function_ca4e26c3);
    array::thread_all(level.players, &function_ca4e26c3);
    level flag::wait_till(#"hash_aab8ed14df98649");
    callback::remove_on_connect(&function_ca4e26c3);
    var_8a88c4c8 clientfield::set("" + #"hash_2407f687f7d24a83", 1);
  }

  array::delete_all(a_vol_statues);
}

function_ca4e26c3() {
  self notify("45c9a4f55b11e032");
  self endon("45c9a4f55b11e032");
  level endon(#"end_game", #"hash_aab8ed14df98649");
  self endon(#"disconnect");
  a_w_pistols = array(level.hero_weapon[#"sword_pistol"][0].dualwieldweapon, level.hero_weapon[#"sword_pistol"][1].dualwieldweapon, level.hero_weapon[#"sword_pistol"][2].dualwieldweapon);

  while(true) {
    s_waitresult = self waittill(#"weapon_fired");
    w_weapon = s_waitresult.weapon;

    if(isDefined(w_weapon) && isinarray(a_w_pistols, w_weapon)) {
      v_origin = self getweaponmuzzlepoint();
      v_dir = self getweaponforwarddir();
      n_range = level.hero_weapon_stats[#"sword_pistol"][#"hash_579056d441d637d"];
      v_end = v_origin + vectorscale(v_dir, n_range);
      a_trace = beamtrace(v_origin, v_end, 0, self);
      v_hit = a_trace[#"position"];

      if(isDefined(v_hit)) {
        a_vol_statues = getEntArray("vol_narrative_payback", "targetname");

        foreach(vol_statue in a_vol_statues) {
          if(istouching(v_hit, vol_statue)) {
            var_1044cdc7 = level.var_1a87adb6 + 1;

            if(var_1044cdc7 == vol_statue.script_int) {
              level.var_1a87adb6 = var_1044cdc7;

              if(level.var_1a87adb6 >= level.var_4cc66ca4) {
                level flag::set(#"hash_aab8ed14df98649");
              }
            } else {
              level.var_1a87adb6 = 0;
            }

            break;
          }
        }
      }
    }
  }
}

acid_trap_think() {
  level endon(#"end_game");
  var_8a88c4c8 = getEnt("mdl_narrative_burn", "targetname");

  if(!zm_utility::is_ee_enabled()) {
    var_8a88c4c8 delete();
    return;
  }

  scene::add_scene_func(#"p8_fxanim_zm_towers_trap_acid_02_bundle", &function_89add587, "play");
  var_74331c2 = level.var_482bcfef;
  t_acid_trap = arraygetclosest(var_8a88c4c8.origin, var_74331c2);
  t_acid_trap thread function_e6f26f04();
  t_acid_trap thread function_ffc6c45f();

  while(true) {
    level flag::wait_till_all(array(#"hash_3e90f82a2802b3", #"hash_26c9e53e0e558572"));
    var_8a88c4c8 clientfield::set("" + #"hash_2407f687f7d24a83", 1);
    level flag::wait_till_clear_any(array(#"hash_3e90f82a2802b3", #"hash_26c9e53e0e558572"));
    var_8a88c4c8 clientfield::set("" + #"hash_2407f687f7d24a83", 0);
  }
}

function_89add587(a_ents) {
  var_8a88c4c8 = getEnt("mdl_narrative_burn", "targetname");
  a_s_scenes = struct::get_array(self.scriptbundlename, "scriptbundlename");
  s_closest = arraygetclosest(var_8a88c4c8.origin, a_s_scenes);

  if(s_closest == self) {
    level scene::remove_scene_func(self.scriptbundlename, &function_89add587, "play");
    mdl_acid_trap = a_ents[#"prop 1"];
    var_8a88c4c8 linkTo(mdl_acid_trap, var_8a88c4c8.script_narrative_tag);
  }
}

function_e6f26f04() {
  level endon(#"end_game");
  self endon(#"death");
  str_id = self.script_string;

  while(true) {
    var_33f252eb = level waittill(#"trap_activate");

    if(var_33f252eb === self) {
      level flag::set(#"hash_3e90f82a2802b3");
      s_waitresult = level waittill(#"traps_cooldown");
      str_off = s_waitresult.var_be3f58a;

      if(str_off === str_id) {
        level flag::clear(#"hash_3e90f82a2802b3");
      }
    }
  }
}

function_ffc6c45f() {
  level endon(#"end_game");
  self endon(#"death");

  while(true) {
    wait 1;
    var_89a92e6f = 0;

    foreach(e_player in level.players) {
      if(zm_utility::is_player_valid(e_player, 0, 0) && e_player istouching(self)) {
        var_89a92e6f = 1;
        break;
      }
    }

    if(var_89a92e6f) {
      level flag::set(#"hash_26c9e53e0e558572");
      continue;
    }

    level flag::clear(#"hash_26c9e53e0e558572");
  }
}

function_81c8a125() {
  level endon(#"end_game");
  var_8a88c4c8 = getEnt("mdl_narrative_destiny", "targetname");
  a_t_shields = getEntArray("t_narrative_destiny", "targetname");

  if(!zm_utility::is_ee_enabled()) {
    var_8a88c4c8 delete();
  } else {
    var_8b789c96 = 0;
    var_63e5fc38 = a_t_shields.size;

    while(true) {
      t_shield = trigger::wait_till("t_narrative_destiny");

      if(var_8b789c96 != t_shield.script_int) {
        var_7ef1d61 = var_8b789c96 + 1;

        if(var_7ef1d61 == t_shield.script_int) {
          var_8b789c96 = var_7ef1d61;

          if(var_8b789c96 >= var_63e5fc38) {
            break;
          }

          continue;
        }

        var_8b789c96 = 0;
      }
    }

    mdl_shield = getEnt("mdl_narrative_bash", "targetname");
    mdl_shield movex(-2, 0.5);
    mdl_shield rotatepitch(15, 0.5);
    var_8a88c4c8 clientfield::set("" + #"hash_2407f687f7d24a83", 1);
  }

  array::delete_all(a_t_shields);
}

function_a533efc0() {
  level endon(#"end_game");
  var_8a88c4c8 = getEnt("mdl_narrative_slash", "targetname");

  if(!zm_utility::is_ee_enabled()) {
    var_8a88c4c8 delete();
    return;
  }

  callback::on_ai_killed(&function_d6357bd4);
  level flag::wait_till(#"hash_7b6594521dfb7bb1");
  callback::remove_on_ai_killed(&function_d6357bd4);
  var_8a88c4c8 clientfield::set("" + #"hash_2407f687f7d24a83", 1);
}

function_d6357bd4(s_params) {
  level endon(#"end_game");
  e_player = s_params.eattacker;
  str_mod = s_params.smeansofdeath;
  var_10280e3c = getEnt("e_challenge_center_stage", "targetname");

  if(self.archetype == #"blight_father" && isDefined(self.var_2c2980d3) && self.var_2c2980d3 && self istouching(var_10280e3c) && isPlayer(e_player) && e_player istouching(var_10280e3c) && str_mod === "MOD_UNKNOWN" && isDefined(e_player.var_a70d2cfe) && e_player.var_a70d2cfe) {
    level flag::set(#"hash_7b6594521dfb7bb1");
  }
}

function_cb2c487d() {
  level endon(#"end_game");
  var_8a88c4c8 = getEnt("mdl_narrative_death", "targetname");
  vol_grate = getEnt("vol_narrative_death", "targetname");

  if(!zm_utility::is_ee_enabled()) {
    var_8a88c4c8 delete();
    vol_grate delete();
    return;
  }

  level flag::wait_till(#"hash_1dedcdbd1e528077");
  s_trap = level.var_abf198ff[3];
  var_9f02e39c = s_trap.var_1171b93e[0];
  var_f9b9263d = 0;

  while(true) {
    while(!(isDefined(var_9f02e39c.var_94de9684) && var_9f02e39c.var_94de9684)) {
      waitframe(1);
    }

    while(var_9f02e39c.var_94de9684) {
      b_show = 0;

      foreach(e_player in level.players) {
        if(zm_utility::is_player_valid(e_player, 0, 0) && isDefined(e_player.var_eb319d10) && e_player.var_eb319d10 && e_player istouching(vol_grate)) {
          b_show = 1;
          break;
        }
      }

      if(b_show) {
        if(!var_f9b9263d) {
          var_f9b9263d = 1;
          var_8a88c4c8 clientfield::set("" + #"hash_2407f687f7d24a83", 1);
        }
      } else if(var_f9b9263d) {
        var_f9b9263d = 0;
        var_8a88c4c8 clientfield::set("" + #"hash_2407f687f7d24a83", 0);
      }

      waitframe(1);
    }

    if(var_f9b9263d) {
      var_f9b9263d = 0;
      var_8a88c4c8 clientfield::set("" + #"hash_2407f687f7d24a83", 0);
    }
  }
}

scepter_think() {
  level endon(#"end_game");

  if(zm_utility::is_ee_enabled()) {
    callback::on_connect(&function_cab1990a);
    array::thread_all(level.players, &function_cab1990a);
    level flag::wait_till(#"hash_4863d7214aa660e2");
    callback::remove_on_connect(&function_cab1990a);
    mdl_roof = getEnt("nardel", "targetname");
    mdl_roof delete();
    mdl_frame = getEnt("narsho", "targetname");
    mdl_frame show();
  }

  vol_roof = getEnt("vol_narrative_wipe", "targetname");
  vol_roof delete();
}

function_cab1990a() {
  self notify("68d0201c4315e715");
  self endon("68d0201c4315e715");
  level endon(#"end_game", #"hash_4863d7214aa660e2");
  self endon(#"disconnect");
  vol_roof = getEnt("vol_narrative_wipe", "targetname");

  while(true) {
    while(!(isDefined(self.var_1de56cc8) && self.var_1de56cc8)) {
      waitframe(1);
    }

    b_tracking = 0;

    while(isDefined(self.var_1de56cc8) && self.var_1de56cc8) {
      v_origin = self getweaponmuzzlepoint();
      v_dir = self getweaponforwarddir();
      a_trace = beamtrace(v_origin, v_origin + v_dir * 20000, 1, self);
      v_hit = a_trace[#"position"];

      if(isDefined(v_hit) && istouching(v_hit, vol_roof)) {
        if(!b_tracking) {
          b_tracking = 1;
          n_start_time = gettime();
        }

        n_current_time = gettime();
        n_time_passed = n_current_time - n_start_time;
        n_time_passed = float(n_time_passed) / 1000;

        if(n_time_passed >= 6) {
          level flag::set(#"hash_4863d7214aa660e2");
          return;
        }
      } else {
        b_tracking = 0;
      }

      waitframe(1);
    }
  }
}

function_b315d709() {
  level.s_remus = spawnStruct();
  level.s_remus.var_12b6c455 = 1;
  level.s_remus.a_objects = [];
  level.s_remus.a_objects[1] = getEnt("t_narrative_25", "targetname");
  level.s_remus.a_objects[2] = getEnt("mdl_note_2", "targetname");
  level.s_remus.a_objects[3] = getEnt("mdl_blade_traps", "targetname");
  level.s_remus.a_objects[4] = getEnt("mdl_tattle_tale", "targetname");
  level.s_remus.a_objects[5] = struct::get("s_note_wall_1");
  level.s_remus.a_objects[6] = struct::get("s_note_wall_2");
  level.s_remus.a_objects[7] = struct::get("s_note_wall_3");
  level.s_remus.a_objects[8] = struct::get("s_note_wall_4");
  level.s_remus.a_objects[9] = struct::get("s_note_serpent");
  level.s_remus.a_objects[10] = struct::get("s_note_blood");
  level.s_remus.a_objects[11] = struct::get("s_note_steel");
  level.s_remus.a_objects[12] = struct::get("s_note_observe");
  level.s_remus.a_objects[13] = struct::get("s_note_reveal");
  level.s_remus.a_objects[14] = getEnt("reveal_blocker", "targetname");

  if(!zm_utility::is_ee_enabled()) {
    for(i = 2; i < 14; i++) {
      e_object = level.s_remus.a_objects[i];

      if(isentity(e_object)) {
        e_object delete();
      }
    }

    level.s_remus.a_objects = undefined;
    return;
  }

  level.s_remus.a_objects[2] hide();
  level.s_remus.a_objects[3] hide();
  level.s_remus.a_objects[4] hide();
  level thread function_98d6ce32();
}

function_98d6ce32() {
  trigger::wait_till("t_narrative_25", "targetname");
  function_801b77c0();
  trigger::wait_till("t_rempar_2", "targetname");
  function_801b77c0();
  trigger::wait_till("bladrem", "targetname");
  function_801b77c0();
  trigger::wait_till("remled", "targetname");
  function_2cb83322(#"hash_1404102ec1359017", #"hash_71fcbb6090ff031e");
  function_2cb83322(#"hash_1736e8c7a79a7db8", #"hash_2251bd5cecd3ebdb");
  function_2cb83322(#"hash_642834b4c1587ac9", #"hash_6b02638730f2f88c");
  function_2cb83322(#"hash_4ccddcb7cba5b2d2", #"hash_2897f70604cc0fb6");
  level.var_b2b15659 = 1;
  s_remus = level.s_remus.a_objects[level.s_remus.var_12b6c455];
  playSoundAtPosition(#"hash_2897f80604cc1169", s_remus.origin);
  function_d24a0f09(#"hash_2897f80604cc1169");
  playSoundAtPosition(#"hash_2897f50604cc0c50", s_remus.origin);
  function_d24a0f09(#"hash_2897f50604cc0c50");
  level.var_b2b15659 = 0;
  function_d6e81c01(#"hash_4832047b1941ace1", #"hash_3501eab062d8e553");
  function_d6e81c01(#"hash_2ee2e728ad3b547e", #"hash_4aca0608bf4fa64e");
  function_d6e81c01(#"hash_48477035102bb86f", #"hash_38bae751fa353d99");
  function_d6e81c01(#"hash_49fb781467abd24c", #"hash_634818c98eff6728");
  var_2cff1c1e = getEnt("mdl_massage_wall", "targetname");
  var_2cff1c1e clientfield::set("" + #"hash_2407f687f7d24a83", 1);
  level.s_remus.var_12b6c455++;
  level.s_remus.a_objects[level.s_remus.var_12b6c455] zm_unitrigger::function_fac87205("");
  level.s_remus.var_12b6c455++;
  level.var_b2b15659 = 1;
  s_skull = struct::get("s_remvox");
  playSoundAtPosition(#"hash_46233f5f75541000", s_skull.origin);
  function_d24a0f09(#"hash_46233f5f75541000");
  mdl_wall = level.s_remus.a_objects[level.s_remus.var_12b6c455];
  mdl_wall scene::play(#"p8_fxanim_zm_towers_wall_2_bundle", mdl_wall);
  level.var_b2b15659 = 0;
}

function_801b77c0() {
  level.s_remus.var_12b6c455++;
  level.s_remus.a_objects[level.s_remus.var_12b6c455] show();
}

function_2cb83322(var_1600546f, var_759598cf) {
  level.s_remus.var_12b6c455++;
  s_crying = level.s_remus.a_objects[level.s_remus.var_12b6c455];
  var_9185084 = spawn("script_origin", s_crying.origin);
  level thread function_415b58b1(var_1600546f, s_crying, var_9185084);
  s_crying zm_unitrigger::function_fac87205("");
  level notify(#"quit_crying");
  var_9185084 stopsounds();
  playSoundAtPosition(#"hash_70d9fd993e01154d", s_crying.origin);
  wait 0.75;
  level.var_b2b15659 = 1;
  playSoundAtPosition(var_759598cf, s_crying.origin);
  function_d24a0f09(var_759598cf);
  var_9185084 delete();
  level.var_b2b15659 = 0;
}

function_415b58b1(var_1600546f, s_crying, var_9185084) {
  level endon(#"game_end", #"quit_crying");

  while(true) {
    var_9185084 playSound(var_1600546f);
    wait 12;
  }
}

function_d6e81c01(var_cc9813c7, var_e504825e) {
  level.var_b2b15659 = 1;
  playSoundAtPosition(var_cc9813c7, level.s_remus.a_objects[level.s_remus.var_12b6c455].origin);
  function_d24a0f09(var_cc9813c7);
  level.var_b2b15659 = 0;
  level.s_remus.var_12b6c455++;
  e_activator = level.s_remus.a_objects[level.s_remus.var_12b6c455] zm_unitrigger::function_fac87205("");
  e_activator playsoundtoplayer(#"hash_cfcdb12c4cc0476", e_activator);
  wait 4;

  if(isDefined(var_e504825e)) {
    level.var_b2b15659 = 1;
    playSoundAtPosition(var_e504825e, level.s_remus.a_objects[level.s_remus.var_12b6c455].origin);
    function_d24a0f09(var_e504825e);
    level.var_b2b15659 = 0;
  }
}