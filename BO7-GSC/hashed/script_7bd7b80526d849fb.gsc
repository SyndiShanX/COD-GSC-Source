/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7bd7b80526d849fb.gsc
**********************************************/

#using scripts\mp\zm\systems\zm_save.gsc;
#using script_2ed27b7aecded97e;
#using scripts\common\ai\aitypes\shared\zombie\zombie_damage.gsc;
#using scripts\mp\common\weapons\lightning_chain.gsc;
#using scripts\mp\zm\maps\zm_sat_ruby\zm_sat_ruby_ee_turret_cs.gsc;
#using script_7c5632db7555b4f5;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle;
#using scripts\common\vehicle_spawn;
#using scripts\mp\loot\common_item;

#namespace namespace_85b5a7e41d2b403f;

function private autoexec __init__system__() {
  system::register(#"hash_a2ebcc318a0a3073", #"zm_quest", &function_dd8ace13231bc6e8, &function_2dd013ce82e7b719);
}

function private function_dd8ace13231bc6e8() {
  if(!getdvarint(@ "hash_3a9ff30b9c2ea1f1", 0) || !getmatchrulesdata("zmData", "sideContentEnabled")) {
    return;
  }

  level.var_fa86d6be519d387c = zm_quest::get_quest(#"hash_a2ebcc318a0a3073");
  zm_quest::register_quest_step(#"hash_a2ebcc318a0a3073", #"make_path", &function_14d14efa75edbadc, &function_c5986fced796b4a8);
  zm_quest::register_quest_step(#"hash_a2ebcc318a0a3073", #"pickup_barrel", &function_ab75a6a0e6433859, &function_f0a83b2abf892557);
  zm_quest::register_quest_step(#"hash_a2ebcc318a0a3073", #"repair_turret", &function_285653ce0448e64b, &function_63a748e16e434a1);
  namespace_278dc8e9f70b305e::main();
}

function private function_2dd013ce82e7b719() {
  var_dd2322cb31a79d48 = getEnt("ee_ruby_rock_path_clip", #targetname);
  var_dd2322cb31a79d48 notsolid();

  if(!getdvarint(@ "hash_3a9ff30b9c2ea1f1", 0) || !getmatchrulesdata("zmData", "sideContentEnabled")) {
    return;
  }

  zm_save::function_1f44a48caae2acbf();
  level thread zm_quest::start_quest(#"hash_a2ebcc318a0a3073");
}

function private function_14d14efa75edbadc(b_skipped, var_97787b06ac7d7c0f) {
  level utility::flag_wait("begin_round_logic");
  level utility::flag_wait("scriptables_ready");

  if(getdvarint(@ "hash_39f1ba275a25b1f1", 0)) {
    function_63a748e16e434a1();
  }

  function_ee3b563f49823bb3();
}

function private function_ee3b563f49823bb3() {
  var_f004548ba7fd3b91 = getEnt("ee_ruby_rock_start", #targetname);
  var_34e522a66e946a91 = getEnt("ee_ruby_rock_link", #targetname);
  var_34e522a66e946a91 linkTo(var_f004548ba7fd3b91);
  var_f004548ba7fd3b91 bobbing((0, 0, 1), 5, 5);
  var_f004548ba7fd3b91 setCanDamage(1);

  while(true) {
    var_f004548ba7fd3b91 waittill(#"damage", idamage, eattacker, vdir, vpoint, smeansofdeath, modelname, attachtagname, partname, dflags, objweapon);

    if(isPlayer(eattacker) && (zombie_damage::is_explosive_damage(smeansofdeath) || smeansofdeath == "MOD_GRENADE") && idamage > 25) {
      str_name = objweapon.basename;

      if(str_name && (issubstr(str_name, "raygun") || issubstr(str_name, "molotov"))) {
        continue;
      }

      break;
    }
  }
}

function private function_213ef1b5174652b8() {
  var_f004548ba7fd3b91 = getEnt("ee_ruby_rock_start", #targetname);
  var_f004548ba7fd3b91 bobbing((0, 0, 0), 1, 1);
  var_34e522a66e946a91 = getEnt("ee_ruby_rock_link", #targetname);
  var_34e522a66e946a91 unlink();
  var_ae71a96061622f62 = utility::getStruct("ee_ruby_rock_away");
  var_34e522a66e946a91 moveTo(var_ae71a96061622f62.origin, 16);
  var_34e522a66e946a91 rotateTo(var_ae71a96061622f62.angles, 8.2, 0.1, 8);
  var_f78511be97bccc3f = utility::getStruct("ee_ruby_rock_path");
  var_f004548ba7fd3b91 moveTo(var_f78511be97bccc3f.origin, 5, 0.1, 4.8);
  var_f004548ba7fd3b91 rotateTo(var_f78511be97bccc3f.angles, 5.2, 0.1, 5);
  wait 5.2;
  var_dd2322cb31a79d48 = getEnt("ee_ruby_rock_path_clip", #targetname);
  var_dd2322cb31a79d48 solid();
  var_dd2322cb31a79d48 linkTo(var_f004548ba7fd3b91);
  var_f004548ba7fd3b91 bobbing(anglestoup(var_f004548ba7fd3b91.angles), 3, 7);
  var_34e522a66e946a91 waittill(#"rotatedone");
  var_34e522a66e946a91 bobbing(anglestoup(var_34e522a66e946a91.angles), 5, 8);
}

function private function_c5986fced796b4a8(b_skipped, var_97787b06ac7d7c0f) {
  level thread function_213ef1b5174652b8();

  if(b_skipped || var_97787b06ac7d7c0f) {
    var_dd2322cb31a79d48 = getEnt("ee_ruby_rock_path_clip", #targetname);
    var_dd2322cb31a79d48 solid();
  }
}

function private function_ab75a6a0e6433859(b_skipped, var_97787b06ac7d7c0f) {
  level thread function_660074fc26e56f55();

  if(b_skipped && !level utility::flag("ee_path_item_spawned")) {
    function_a6dbb01e2bf498fe();
  }

  level utility::flag_wait("ee_path_item_picked_up");
}

function private function_660074fc26e56f55() {
  trigger = getnoentvolumearray("ee_ruby_rock_path_trigger", #targetname)[0];
  var_f78511be97bccc3f = utility::getStruct("ee_ruby_rock_path_start");
  var_ba224a725e733a5 = [];

  while(var_f78511be97bccc3f.target) {
    var_ba224a725e733a5[var_ba224a725e733a5.size] = var_f78511be97bccc3f.origin;
    var_f78511be97bccc3f = utility::getStruct(var_f78511be97bccc3f.target);
  }

  var_ba224a725e733a5[var_ba224a725e733a5.size] = var_f78511be97bccc3f.origin;

  while(true) {
    trigger waittill(#"trigger", player);

    if(isPlayer(player) && !player.var_f6742b0008b02246) {
      player.var_f6742b0008b02246 = 1;
      player val::set("ee_ruby_rock_path", "ignore_playable_area_check", 1);
      player val::set("ee_ruby_rock_path", "killstreaks", 0);
      player val::set("ee_ruby_rock_path", "weapon", 0);
      player zm_quest::disable_specific_player_bgb(1);
      player thread function_ef0417f858311e7b(var_ba224a725e733a5);

      if(!level utility::flag("ee_path_item_spawned")) {
        function_a6dbb01e2bf498fe();
      }
    }
  }
}

function private function_ef0417f858311e7b(var_ba224a725e733a5) {
  self endon(#"death_or_disconnect");
  e_mover = utility::spawn_model("tag_origin", self.origin, self.angles);
  musicbank_utility::function_fc6bd251f203728e();
  self.var_61a7b5db3cf27971["cooldownEndTimes"] = [];
  level musicbank_utility::function_5aca66c390aa347d(self, #"hash_ce18df08d0861bba");
  var_15598453bb30f76e = self getcamerathirdperson();

  if(var_15598453bb30f76e) {
    self setcamerathirdperson(0);
    self setclientomnvar("ui_toggle_third_person", 0);
  }

  val::set("ruby_ee_space", "allow_toggle_third_person", 0);
  self playerlinkTo(e_mover, "tag_origin", 1, 45, 45, 45, 10);
  self capturnrate(18, 18);
  s_start = utility::getStruct("ee_ruby_rock_path_start");
  e_mover rotateTo(s_start.angles, 1);
  var_ba224a725e733a5 = arraycombine([self.origin], var_ba224a725e733a5);
  e_mover thread utility::function_2159dd4196ff4b81(var_ba224a725e733a5, 47.5, 0, 0, 0, 1);
  var_4b4e6b999024cf0d = utility::getStruct("ee_ruby_rock_path_end");
  e_mover utility::delaycall(32.5, &rotateto, var_4b4e6b999024cf0d.angles + (-15, 0, 0), 10);
  e_mover waittill(#"stop_curve");
  self unlink(1);
  e_mover delete();
  self knockback((0, 0, -1), 666);
  self capturnrate(999, 999);
  val::reset("ruby_ee_space", "allow_toggle_third_person");

  if(var_15598453bb30f76e) {
    self setcamerathirdperson(1);
    self setclientomnvar("ui_toggle_third_person", 1);
  }

  self.var_f6742b0008b02246 = undefined;
  zm_quest::disable_specific_player_bgb(0);
  val::reset_all("ee_ruby_rock_path");
}

function private function_a6dbb01e2bf498fe() {
  level utility::flag_set("ee_path_item_spawned");
  var_c5fb7b9c0ca383b7 = utility::getStruct("ee_ruby_path_item");
  spawnoptions = common_item::function_bc5ff2958b71a708(var_c5fb7b9c0ca383b7.origin, var_c5fb7b9c0ca383b7.angles);
  spawnoptions.var_fd47e835523b473f = 1;
  spawnoptions.dropradiusscale = 0;
  spawnoptions.critical = 1;
  level.var_fa86d6be519d387c.var_d5a2309951a61519 = common_item::function_61c2c0251e742ffd(%"hash_4cd553126f3209b7", 1, spawnoptions);
  level.var_fa86d6be519d387c.var_d5a2309951a61519 setscriptablepartstate("zmloot_quest_firefly_pluto_mg_part", "bobbing_no_collision");
  level callback::add(#"player_item_pickup", &function_b86685df79c29a4a);
}

function private function_b86685df79c29a4a(params) {
  if(params.item == level.var_fa86d6be519d387c.var_d5a2309951a61519) {
    level utility::flag_set("ee_path_item_picked_up");
    level callback::remove(#"player_item_pickup", &function_b86685df79c29a4a);
  }
}

function private function_f0a83b2abf892557(b_skipped, var_97787b06ac7d7c0f) {
  level utility::flag_set("ee_path_item_picked_up");

  if((b_skipped || var_97787b06ac7d7c0f) && level.var_fa86d6be519d387c.var_d5a2309951a61519) {
    level.var_fa86d6be519d387c.var_d5a2309951a61519 freescriptable();
  }
}

function private function_285653ce0448e64b(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    return;
  }

  function_fbbd255c7d974bc2();
  level utility::flag_wait("ruby_ee_spawn_turret");
}

function private function_fbbd255c7d974bc2() {
  var_e3317567061a2182 = utility::getStruct("ee_ruby_turret");
  interact = zm_quest::function_91f9590e98d57ff6(var_e3317567061a2182.origin + (0, 0, 16), &function_c8d026d4c665e6d);
  interact setscriptablepartstate("base", "hidden");
  level utility::flag_wait("ruby_ee_spawn_turret");
  interact freescriptable();
}

function private function_c8d026d4c665e6d(player) {
  player playrumblelooponentity("low_highfreq");
  params = {
    #var_ab427d3665ee48f7: 1, #var_53e80457bcd11c41: self, #var_c606ae2ef145f67e: &"hash_7ce37613092acab7", #use_object: self, #hold_time: 5, #var_d7c6a535c5ff30e1: #"hash_d7b4bb5f9df45654"};
  result = player zm_quest::function_e4eb2d1c1bd8fc4e(params);

  if(result) {
    level utility::flag_set("ruby_ee_spawn_turret");

    if(self.var_d8e3b07237845727) {
      self.var_d8e3b07237845727 = arrayremove(self.var_d8e3b07237845727, &function_c8d026d4c665e6d);
    }
  }

  if(player) {
    player stoprumble("low_highfreq");
  }
}

function private function_915539c58be93a3e() {
  var_e3317567061a2182 = utility::getStruct("ee_ruby_turret");
  spawndata = {
    #targetname: "veh_sat_zm_ee_ruby_turret", #angles: var_e3317567061a2182.angles, #origin: var_e3317567061a2182.origin
  };
  spawndata vehicle_spawn::set_flag(12);
  faildata = spawnStruct();
  turret = vehicle::spawn("veh_sat_zm_ee_ruby_turret", spawndata, faildata);
  level.wonder_veh = turret;
  turret setCanDamage(0);
  turret setscriptablepartstate("turret_fx", "turret_fx_on");
  turret setscriptablepartstate("single", "vehicle_use");
  turret thread function_3847cbd0e2d48fa();
}

function private function_63a748e16e434a1(b_skipped, var_97787b06ac7d7c0f) {
  namespace_9154afce9aa785d8::function_978dcc37106478e(%"hash_7d9d7a9c4a0829f");
  function_915539c58be93a3e();
  var_91da3a34fabd3425 = getEnt("ruby_crashed_turret", #targetname);
  var_91da3a34fabd3425 connectpaths();
  var_e31b595076222716 = getEnt("ruby_crashed_turret", #targetname);
  var_e31b595076222716 delete();
}

function private function_3847cbd0e2d48fa() {
  self endon(#"death");

  while(true) {
    self waittill(#"missile_fire", projectile, objweapon);
    v_loc = self gettagorigin("tag_gunner_flash1");
    a_ai = getaiarrayinradius(v_loc, 64, level.var_ece703e3d116381c);

    if(a_ai.size && self.occupants && self.occupants.size) {
      player = self.occupants["gunner"];
      v_eye = player utility::function_cb612570614b3();
      trace = trace::ray_trace_ents(v_eye, v_loc, a_ai);

      if(trace["entity"]) {
        iprintlnbold("<dev string:x24>");

        projectile.var_e76eebdb259e385b = 1;
        player.var_40619328d00ca2e0 = 1;
        player.var_6a8018c50244433a = undefined;
        player.var_9f9a21aa61089e2e = 0;
        player.var_35ff0d14f2a02cd = 1;
        var_ff9dff6d5982ce27 = structcopy(level.var_3bcb3c1cbfd1e8fd);
        var_ff9dff6d5982ce27.weapon = objweapon;
        var_ff9dff6d5982ce27.attacker = player;
        var_ff9dff6d5982ce27.lc_id = string(player getentitynumber()) + gettime();
        var_ff9dff6d5982ce27.source_enemy = trace["entity"];
        var_ff9dff6d5982ce27.arc_origin = trace["position"];
        var_ff9dff6d5982ce27.inflictor = level.wonder_veh;
        var_ff9dff6d5982ce27.var_cf3d764fcbd3988 = 1;
        trace["entity"] thread lightning_chain::arc_damage(trace["entity"], player, var_ff9dff6d5982ce27);
        projectile detonate();
      }
    }
  }
}