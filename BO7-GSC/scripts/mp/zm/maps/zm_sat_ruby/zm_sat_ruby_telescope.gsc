/********************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\maps\zm_sat_ruby\zm_sat_ruby_telescope.gsc
********************************************************************/

#using script_16ea1b94f0f381b3;
#using scripts\mp\interaction.gsc;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\callbacks;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;

#namespace namespace_d5b50a63442b1dde;

function init() {
  level utility::flag_wait("zm_init_done");
  level thread function_e868ffd43d335e98();
}

function private function_e868ffd43d335e98() {
  level utility::flag_wait("zm_sat_ruby_quest_wwq_cs_completed");
  level utility::flag_wait("zm_sat_ruby_telescope_cs_completed");
  level.ruby_telescope = spawnStruct();
  level.ruby_telescope.var_320758f2946bf86 = [];
  level.ruby_telescope.scriptable = utility::function_30dbabe3200518b("ruby_telescope", #targetname);
  level.ruby_telescope.var_c2de959a9c05e657 = utility::function_30dbabe3200518b("ruby_telescope_base", #targetname);
  level.ruby_telescope.var_b9a87e299822edf4 = utility::getStructArray("telescope_target_positions", "targetname");

  if(!getdvarint(@ "hash_6e1acf80a28a210b", 0)) {
    level utility::flag_wait("wwq_step_1_complete");
  }

  level.ruby_telescope.scriptable setscriptablepartstate("angle", "unlocked");
  level.ruby_telescope.var_c2de959a9c05e657 setscriptablepartstate("anim", "unlocked");
  wait 5;
  var_af5b63e167a05a23 = utility::getStruct("telescope_interact", "targetname");
  level.ruby_telescope.telescope_interact = spawnscriptable("ruby_scriptable_interact", var_af5b63e167a05a23.origin);
  level.ruby_telescope.telescope_interact = interaction::function_2558ae94964fd952(level.ruby_telescope.telescope_interact, &function_7e3422c752542d23);
  level.ruby_telescope.telescope_interact interaction::function_316e9b54139e4683(&function_cae56029dbc64633);
  level.ruby_telescope.starting_angles = utility::getStruct("telescope_view_pos", "targetname").angles;
  level.ruby_telescope.var_424dc41544eb4b65 = utility::getStruct("telescope_view_pos", "targetname");
  level.ruby_telescope.var_16fe894dd0b1b6ee = 3;
  level callback::add("on_round_start", &function_a35706e6ce2c736f);
  level utility::flag_set("ruby_telescope_setup_complete");
}

function private function_cae56029dbc64633(usable, player) {
  if(zm_quest::function_b0a5181ebe7bb905() && !player.interactions_disabled && level.ruby_telescope.var_16fe894dd0b1b6ee > 0) {
    return {
      #var_26bbd300351fde34: 0, #string: &"zm_sat_ruby/use_telescope", #type: "HINT_BUTTON"};
  }

  return {
    #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOBUTTON"};
}

function private function_7e3422c752542d23(user) {
  if(!isPlayer(user) || user.var_e39ecdb6e8092826 || level.ruby_telescope.var_16fe894dd0b1b6ee <= 0) {
    return;
  }

  level endon(#"hash_7204514368c42e73");
  function_c86d4e4710ad6541();
  user val::set("telescope", "ignoreme", 1);
  user val::set("telescope", "death", 0);
  user val::set("telescope", "damage", 0);
  user val::set("telescope", "melee", 0);
  user val::set("telescope", "allow_movement", 0);
  user val::set("telescope", "crouch", 0);
  user val::set("telescope", "prone", 0);
  user val::set("telescope", "sprint", 0);
  user val::set("telescope", "weapon", 0);
  user val::set("telescope", "killstreaks", 0);
  user val::set("telescope", "gesture", 0);
  user setcinematicmotionoverride("disabled");
  level.ruby_telescope.var_16fe894dd0b1b6ee--;
  level.ruby_telescope.defaultbasefov = user.defaultbasefov ?? getdvarfloat(@ "cg_targetbasefov", 65);
  user.var_ec5f97dd422959aa = user getplayerangles();
  level.ruby_telescope.var_5c2bcd7427b332a7 = utility::spawn_model("tag_player", level.ruby_telescope.var_424dc41544eb4b65.origin, level.ruby_telescope.var_424dc41544eb4b65.angles);

  if(isDefined(user)) {
    level callback::add(#"player_disconnect", &function_a9cc832acf68890b);
    user capturnrate(0.01, 0.01);
    user playsoundtoplayer("evt_wwq_telescope_use", user);
    user setscriptablepartstate("ruby_telescope_use_sfx", "on_no_movement");
  }

  namespace_9d8e359c3b1041e5::fadetoblackforplayersharedfunc(user, 1, 0.5);
  user setplayerangles(level.ruby_telescope.var_424dc41544eb4b65.angles);
  var_598dd515f27d4bb = anglesdelta((0, level.ruby_telescope.var_424dc41544eb4b65.angles[1], 0), (0, level.ruby_telescope.starting_angles[1] - 18, 0));
  var_36e8926dae26b22e = anglesdelta((0, level.ruby_telescope.var_424dc41544eb4b65.angles[1], 0), (0, level.ruby_telescope.starting_angles[1] + 18, 0));
  var_92c91d636fad6f56 = anglesdelta((level.ruby_telescope.var_424dc41544eb4b65.angles[0], 0, 0), (level.ruby_telescope.starting_angles[0] - 9, 0, 0));
  var_b946747aff82eee3 = anglesdelta((level.ruby_telescope.var_424dc41544eb4b65.angles[0], 0, 0), (level.ruby_telescope.starting_angles[0] + 9, 0, 0));
  user playerlinkweaponviewtodelta(level.ruby_telescope.var_5c2bcd7427b332a7, "tag_player", 0, var_598dd515f27d4bb, var_36e8926dae26b22e, var_92c91d636fad6f56, var_b946747aff82eee3);
  user modifybasefov(12);
  user lerpfovscalefactor(0, 0);
  user function_f3f05a362d4b7712(1);
  user capturnrate(2.3, 2.3);
  pbgpostfxbundlestart(user, %"cer_zm_hidden_smoke_vignette");
  namespace_9d8e359c3b1041e5::fadetoblackforplayersharedfunc(user, 0, 0);
  user setclientomnvar("ui_telescope_countdown_timer", 30);
  user setclientomnvar("ui_is_in_telescope", 1);
  level.ruby_telescope.user = user;
  user thread function_b3c7dca7b26142e7();
  user thread function_168f9d358e0ec87f();
  user thread function_bf335ac608021dcf();
  user thread function_84221b4cbc29ba90();

  foreach(player in level.players) {
    if(player != user) {
      player thread function_1544f97c9c445887();
    }
  }

  wait 30;
  function_72b79a760dd653d6(user);
}

function private function_bf335ac608021dcf() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");

  while(isDefined(level.ruby_telescope.user)) {
    var_125c5b9d0780f686 = self getplayerangles();
    input = self getnormalizedmovement();

    if(input[0] != 0 || input[1] != 0) {
      self setplayerangles(var_125c5b9d0780f686 + (input[0] * -0.07, input[1] * -0.07, 0));
    }

    waitframe();
    var_73b8a991bbd99914 = self getplayerangles();
    var_c3b60c5016508b8f = abs(var_125c5b9d0780f686[0] - var_73b8a991bbd99914[0]) + abs(var_125c5b9d0780f686[1] - var_73b8a991bbd99914[1]);
    self.var_f2cae08b76071729 = var_c3b60c5016508b8f > 0.01;

    if(self.var_f2cae08b76071729 == 1) {
      if(self.var_6ca410c6055ef516 != 1) {
        self.var_6ca410c6055ef516 = 1;
        self playrumblelooponentity("damage_light");
        self setscriptablepartstate("ruby_telescope_use_sfx", "on_movement", 1);
      }

      continue;
    }

    if(self.var_6ca410c6055ef516 == 1) {
      self.var_6ca410c6055ef516 = 0;
      self stoprumble("damage_light");
      self setscriptablepartstate("ruby_telescope_use_sfx", "on_no_movement", 1);
    }
  }

  self.var_6ca410c6055ef516 = 0;
  self stoprumble("damage_light");
  self setscriptablepartstate("ruby_telescope_use_sfx", "off", 1);
}

function private function_b3c7dca7b26142e7() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");

  while(isDefined(level.ruby_telescope.user)) {
    var_ae475a5a8bd70a82 = self getplayerangles();

    if(var_ae475a5a8bd70a82[1] < 0) {
      ra = 2.4 - abs(var_ae475a5a8bd70a82[1] + 162) / 15;
    } else {
      ra = 2.4 - (18 + 180 - var_ae475a5a8bd70a82[1]) / 15;
    }

    var_db88e691282ba4ac = maxint(int(ra), 0);
    var_78d8825f5df860 = clampint(int((ra - var_db88e691282ba4ac) * 60), 0, 59);
    self setclientomnvar("ui_telescope_right_ascension_hours", var_db88e691282ba4ac);
    self setclientomnvar("ui_telescope_right_ascension_minutes", var_78d8825f5df860);

    if(level.var_dfedda3c993ff77e) {
      if(isDefined(level.ruby_mq.var_6a8c11b354fab0ba)) {
        Dec = level.ruby_mq.var_6a8c11b354fab0ba.Dec;
        var_3776c366a2a6296d = level.ruby_mq.var_6a8c11b354fab0ba.var_3776c366a2a6296d;
      }
    } else {
      Dec = clampint(int(abs(var_ae475a5a8bd70a82[0])), 0, 90);
      var_3776c366a2a6296d = clampint(int((abs(var_ae475a5a8bd70a82[0]) - Dec) * 60), 0, 59);
    }

    self setclientomnvar("ui_telescope_declination_degrees", Dec);
    self setclientomnvar("ui_telescope_declination_minutes", var_3776c366a2a6296d);
    wait 0.2;
  }
}

function private function_168f9d358e0ec87f() {
  level endon(#"game_ended");

  while(isDefined(level.ruby_telescope.user)) {
    function_3ab500e5ce6eeec3();
    wait 1;
  }
}

function private function_3ab500e5ce6eeec3() {
  if(level.ruby_telescope.var_5c2bcd7427b332a7 && level.ruby_telescope.var_320758f2946bf86 && level.ruby_telescope.user) {
    a_trace = trace::ray_trace_ents(level.ruby_telescope.var_5c2bcd7427b332a7.origin, level.ruby_telescope.var_5c2bcd7427b332a7.origin + anglesToForward(level.ruby_telescope.user getplayerangles()) * 10000, level.ruby_telescope.var_320758f2946bf86, undefined, undefined, undefined, 1);

    if(a_trace["entity"].info != "mars") {
      level.var_dfedda3c993ff77e = 0;
    }

    if(a_trace["hittype"] == "hittype_entity") {
      iprintlnbold("<dev string:x24>" + a_trace["<dev string:x38>"].model);

      params = spawnStruct();
      params.ent = a_trace["entity"];
      params.spotter = self;
      level callback::callback("telescope_target_acquired", params);

      if(params.ent.var_23d07a260ea5e8a8) {
        level.ruby_telescope.telescope_interact function_72b79a760dd653d6(self);
      }

      return;
    }

    level notify(#"hash_6c9d582df1401e3d");
  }
}

function private function_1544f97c9c445887() {
  level endon(#"game_ended");
  level endon(#"hash_7204514368c42e73");
  self endon(#"disconnect");

  while(true) {
    if(self getspectatingplayer() == level.ruby_telescope.user) {
      self modifybasefov(12);
    } else {
      self modifybasefov(level.ruby_telescope.defaultbasefov);
    }

    wait 0.1;
  }
}

function private function_84221b4cbc29ba90() {
  level endon(#"game_ended");
  level endon(#"hash_7204514368c42e73");
  self endon(#"death_or_disconnect");
  self notifyonplayercommand("telescope_exit", "+stance");
  self notifyonplayercommand("telescope_exit", "+prone");
  self notifyonplayercommand("telescope_exit", "+movedown");
  self waittill(#"telescope_exit");
  level.ruby_telescope.telescope_interact function_72b79a760dd653d6(self);
}

function function_72b79a760dd653d6(user) {
  if(!isDefined(level.ruby_telescope.user)) {
    return;
  }

  if(level utility::flag("ruby_js_active")) {
    return;
  }

  if(user) {
    user notifyonplayercommandremove("telescope_exit", "+stance");
    user notifyonplayercommandremove("telescope_exit", "+prone");
    user notifyonplayercommandremove("telescope_exit", "+movedown");
    user setscriptablepartstate("ruby_telescope_use_sfx", "off", 1);
    user playsoundtoplayer("evt_wwq_telescope_leave", user);
    user capturnrate(0.01, 0.01);
    namespace_9d8e359c3b1041e5::fadetoblackforplayersharedfunc(user, 1, 0.5);
    level.ruby_telescope.var_424dc41544eb4b65.angles = user getplayerangles();
    user setclientomnvar("ui_is_in_telescope", 0);
    user modifybasefov(level.ruby_telescope.defaultbasefov);
    user lerpfovscalefactor(1, 0);
    user function_f3f05a362d4b7712(0);
    user unlink(1);
    user setplayerangles(user.var_ec5f97dd422959aa);
    user clearcinematicmotionoverride();
    user capturnrate(999, 999);
    pbgpostfxbundleend(user, %"cer_zm_hidden_smoke_vignette");
    namespace_9d8e359c3b1041e5::fadetoblackforplayersharedfunc(user, 0, 0);
    user val::reset_all("telescope");

    foreach(player in level.players) {
      if(player getspectatingplayer() == user) {
        player modifybasefov(level.ruby_telescope.defaultbasefov);
      }
    }
  }

  level.ruby_telescope.user = undefined;

  if(level.ruby_telescope.var_5c2bcd7427b332a7) {
    level.ruby_telescope.var_5c2bcd7427b332a7 delete();
  }

  function_b3590bc167617aa6();
  level callback::remove(#"player_disconnect", &function_a9cc832acf68890b);

  if(level.ruby_telescope.var_16fe894dd0b1b6ee <= 0) {
    level.power_station setscriptablepartstate("telescope_screens", "off");
  }

  level notify(#"hash_7204514368c42e73");
}

function private function_a35706e6ce2c736f(params) {
  level.ruby_telescope.var_16fe894dd0b1b6ee = 3;
  level.power_station setscriptablepartstate("telescope_screens", "on");
}

function function_b095db21aed570fe(target_ent, var_81fa525069d75529, var_ed100f9a07836d02) {
  target_ent.var_23d07a260ea5e8a8 = var_81fa525069d75529;
  level.ruby_telescope.var_320758f2946bf86[level.ruby_telescope.var_320758f2946bf86.size] = target_ent;

  if(!isDefined(var_ed100f9a07836d02)) {
    do {
      var_cdbaf2feb0ddfce0 = utility::array_random(level.ruby_telescope.var_b9a87e299822edf4);
    }
    while(target_ent == level.var_53d1f22abed2d7bc.var_77f8e537a62f3650 && var_cdbaf2feb0ddfce0.script_noteworthy == "no_sun");

    level.ruby_telescope.var_b9a87e299822edf4 = arrayremove(level.ruby_telescope.var_b9a87e299822edf4, var_cdbaf2feb0ddfce0);
    target_ent.origin = var_cdbaf2feb0ddfce0.origin;
    target_ent.angles = var_cdbaf2feb0ddfce0.angles;
    return var_cdbaf2feb0ddfce0;
  }
}

function function_b28785f5286548e3(target_ent) {
  level.ruby_telescope.var_320758f2946bf86 = arrayremove(level.ruby_telescope.var_320758f2946bf86, target_ent);
}

function function_b3590bc167617aa6() {
  level.ruby_telescope.telescope_interact function_e203bba36cfb19d0();
  level.ruby_telescope.telescope_interact setscriptablepartstate("base", "small");
}

function function_c86d4e4710ad6541() {
  level.ruby_telescope.telescope_interact function_7653c765b6c7b815();
  level.ruby_telescope.telescope_interact setscriptablepartstate("base", "off");
}

function function_e31deed3aaa2f253(var_bc2fdc2ec0561d26 = 18, var_faea2c02e2dc374 = 9) {
  var_11704e87a146e45a = randomfloat(var_bc2fdc2ec0561d26 * 2) - var_bc2fdc2ec0561d26;
  var_ecd488d350246971 = randomfloat(var_faea2c02e2dc374 * 2) - var_faea2c02e2dc374;
  level.ruby_telescope.var_424dc41544eb4b65.angles += (var_ecd488d350246971, var_11704e87a146e45a, 0);
}

function private function_a9cc832acf68890b(params) {
  level.ruby_telescope.telescope_interact function_72b79a760dd653d6();
}