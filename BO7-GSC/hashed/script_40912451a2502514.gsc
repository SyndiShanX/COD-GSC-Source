/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_40912451a2502514.gsc
**********************************************/

#using scripts\mp\zm\systems\zm_save.gsc;
#using scripts\mp\player_banter.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_knockdown.gsc;
#using scripts\mp\interaction.gsc;
#using scripts\mp\zm\systems\weapons\zm_damage.gsc;
#using script_35ea2ad71d73089b;
#using scripts\mp\zm\zm_utility.gsc;
#using script_4f9ce8d249a99f4a;
#using scripts\mp\ammomods\ammo_mod.gsc;
#using script_5560f3066718e34c;
#using script_56e2519a4d33f9a2;
#using scripts\mp\zm\maps\zm_sat_locust\zm_sat_locust_util.gsc;
#using script_5ad24b30e5045cbe;
#using scripts\mp\zm\systems\zm_vo.gsc;
#using script_75cfaf905999d816;
#using script_7b1e082b2533e255;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\anim\dialogue;
#using scripts\common\callbacks;
#using scripts\common\debug;
#using scripts\common\devgui;
#using scripts\common\system;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\weapon;
#using scripts\mp\supers;

#namespace namespace_a472b557a1093c2e;

function private autoexec __init__system__() {
  system::register(#"hash_1cf7ef91edc75b52", #"zm_quest", &pre_main, &post_main);
}

function private pre_main() {
  if(!getdvarint(@ "hash_427ebffc772911dd", 0) || isusingmatchrulesdata() && !getmatchrulesdata("zmData", "sideContentEnabled") || !getdvarint(@ "hash_b4aab7ef9461b82d", 1)) {
    return;
  }

  level.var_6b6432d6e2ba35d4 = spawnStruct();
  level.var_6b6432d6e2ba35d4.var_e2a76598538eef32 = [];
  level.var_6b6432d6e2ba35d4.var_4a646ba1748ec002 = [];
  level.var_6b6432d6e2ba35d4.var_8908e92938b7b61b = 0;
  level.var_6b6432d6e2ba35d4.var_4f74bfb90244d361 = getdvarint(@ "hash_d26852a2577a035e", 20);
  level.var_6b6432d6e2ba35d4.var_eb5e050b963df92 = getdvarint(@ "hash_59c2d3ede8695f61", 500);
  zm_quest::register_quest_step(#"hash_1cf7ef91edc75b52", #"hash_4be629d8287cef13", &function_7d6d613ab952c071, &function_60062348e78b78d6);
  zm_quest::register_quest_step(#"hash_1cf7ef91edc75b52", #"activate_gnome", &function_7d6d5e3ab952b9d8, &function_60062248e78b76a3);
}

function private post_main() {
  if(!getdvarint(@ "hash_427ebffc772911dd", 0) || isusingmatchrulesdata() && !getmatchrulesdata("zmData", "sideContentEnabled") || !getdvarint(@ "hash_b4aab7ef9461b82d", 1)) {
    return;
  }

  if(isofflinetoolrun(31)) {
    return;
  }

  init_values();
  level thread function_543d9a56ea2a1b6f();
  level callback::add("zone_changed", &function_50102e6d6b9832c9);
  level callback::add("on_zombie_ai_killed", &function_700076fbcf0ce6de);
  level callback::add(#"hash_2fc46531ebe36dde", &function_7a96d8fc84444088);
  level callback::add(#"start_game_ended", &on_game_ended);
  zm_save::function_1f44a48caae2acbf();
  function_d56bd1c5e4cf0a39();
  level thread zm_quest::start_quest(#"hash_1cf7ef91edc75b52");

  debug_init();
}

function private init_values() {
  level val::group_register(#"hash_45269bc998eb511e", ["usability", "weapon_pickup", "supers", "allow_scripted_bgb_use", "gesture", "killstreaks", "crouch", "prone", "slide_boost", "slide", "sprint", "equipment_primary", "equipment_secondary", "damage", "weapon", "ads", "allow_grab", "allow_battlechatter_vo", "breath_system", "allow_wall_jump", "melee"]);
}

function private function_d56bd1c5e4cf0a39() {
  if(!zm_save::function_1dda3554974a999e()) {
    return;
  }

  value = zm_quest::function_73720cdf21c3cfd7(#"hash_1cf7ef91edc75b52", #"hash_5e0205058e0fe8d6") ?? 0;

  if(value == 0) {
    return;
  }

  foreach(Gnome in level.var_6b6432d6e2ba35d4.var_e2a76598538eef32) {
    if(!utility::function_e98a690ce7443031(value, Gnome.idx)) {
      continue;
    }

    Gnome function_9e8a86a8525e9703();
  }
}

function private function_7d6d613ab952c071(skipped, var_e4988207ae5366a6) {
  if(skipped || var_e4988207ae5366a6) {
    return;
  }

  utility::flag_wait("ee_wr_step_01");
}

function private function_60062348e78b78d6(skipped, var_e4988207ae5366a6) {
  profilestart();

  if(skipped || var_e4988207ae5366a6) {
    foreach(Gnome in level.var_6b6432d6e2ba35d4.var_e2a76598538eef32) {
      Gnome function_9e8a86a8525e9703();
    }
  }

  profilestop();
}

function private function_543d9a56ea2a1b6f() {
  utility::flag_wait("scriptables_ready");
  var_aaa9059722bc99c8 = utility::getStructArray("eegn_gn_wo");
  var_aaa9059722bc99c8 = arrayrandomize(var_aaa9059722bc99c8);
  var_51e29f9add7a9a2d = utility::getStructArray("eegn_gn_as");
  var_51e29f9add7a9a2d = arrayrandomize(var_51e29f9add7a9a2d);
  var_506615c80e4c98ff = [];

  foreach(idx, loc in var_aaa9059722bc99c8) {
    Gnome = spawnscriptable(%"sat_zm_prop_woodrow", loc.origin, loc.angles);
    Gnome setscriptablepartstate(#"model", "version_" + idx + 1);
    Gnome.idx = idx;
    Gnome.var_25d33d9d2622526c = var_51e29f9add7a9a2d[idx];
    Gnome.var_af70f02bb9462edd = 1;
    Gnome.var_436fc13baa7377d8 = 1;
    Gnome.health = 100;
    Gnome.basearchetype = "none";
    Gnome namespace_d50fa30cd4ed0709::function_616a001ab0405289(&function_c9654221a19a0f7e);
    Gnome callback::add(#"hash_11e40a4909e138f7", &function_9e8a86a8525e9703);
    var_506615c80e4c98ff[var_506615c80e4c98ff.size] = Gnome;
  }

  level.var_6b6432d6e2ba35d4.var_e2a76598538eef32 = var_506615c80e4c98ff;
  level.var_6b6432d6e2ba35d4.var_488e69d8b1d96190 = 0;
  level.var_6b6432d6e2ba35d4.var_184e7445435e4487 = var_506615c80e4c98ff.size;
  utility::add_fx("woodrow_form_in", "vfx_sat_zm_levels_locust_ee_gnome_form_in");
  utility::add_fx("woodrow_form_out", "vfx_sat_zm_levels_locust_ee_gnome_form_out");
  utility::add_fx("woodrow_jump", "vfx_sat_zm_levels_locust_ee_gnome_aoe_pulse");
  utility::add_fx("woodrow_interact", "vfx_sat_zm_levels_locust_ee_gnome_activate");
  utility::add_fx("woodrow_projectile", "vfx_sat_zm_levels_locust_ee_gnome_lantern_loop");
}

function private function_c9654221a19a0f7e(params) {
  if(utility::isbulletdamage(params.smeansofdeath) || damage::isprojectiledamage(params.smeansofdeath)) {
    if(params.eattacker ammo_mod::function_ba9b2ecd18bdbdd8(params.objweapon, "shadowvortex")) {
      if(ammo_mod::function_8690b51476bd5e87(0, params.einflictor, params.eattacker, params.idamage, params.idflags, params.smeansofdeath, params.sweapon, params.vpoint, params.vdir, params.shitloc, params.timeoffset, params.modelindex, params.partname, params.objweapon)) {
        return self.health;
      }
    }
  }

  return 0;
}

function private function_9e8a86a8525e9703(params) {
  var_cd7e65b8ba554f52 = spawnscriptable(%"sat_zm_prop_woodrow", self.var_25d33d9d2622526c.origin, self.var_25d33d9d2622526c.angles);
  var_cd7e65b8ba554f52 setscriptablepartstate(#"model", "version_" + self.idx + 1);
  level.var_6b6432d6e2ba35d4.var_4a646ba1748ec002[level.var_6b6432d6e2ba35d4.var_4a646ba1748ec002.size] = var_cd7e65b8ba554f52;
  self setscriptablepartstate(#"model", #"hidden");
  utility::delaycall(level.framedurationseconds, &freescriptable);

  if(isDefined(params)) {
    self setscriptablepartstate(#"effects", #"vortex");
    var_cd7e65b8ba554f52 utility::delaycall(0.5, &setscriptablepartstate, #"effects", #"vortex");
  }

  level.var_6b6432d6e2ba35d4.var_488e69d8b1d96190++;

  if(params.eattacker) {
    self.var_42ad252ed55abadf = utility::spawn_tag_origin(self.origin, self.angles);
    self.var_42ad252ed55abadf thread utility::function_439f7faeb95d2028(5);
    self.var_42ad252ed55abadf thread dialogue::say_self("dx_zm_lesd_est2_lofg_lesd2gngnid");

    if(level.var_6b6432d6e2ba35d4.var_488e69d8b1d96190 == 1) {
      params.eattacker utility::delaythread(2, &zm_vo::function_8c1a12974bd11f01, #"hash_a3d20b6e489dd4b7", #"hash_5212ed7ec42f115a");
    }
  }

  value = zm_quest::function_73720cdf21c3cfd7(#"hash_1cf7ef91edc75b52", #"hash_5e0205058e0fe8d6") ?? 0;
  value = utility::function_5362640c80ccf9c5(value, self.idx);
  zm_quest::function_4eefe6de31f5ddab(#"hash_1cf7ef91edc75b52", #"hash_5e0205058e0fe8d6", value);

  if(level.var_6b6432d6e2ba35d4.var_488e69d8b1d96190 == level.var_6b6432d6e2ba35d4.var_184e7445435e4487) {
    utility::flag_set("ee_wr_step_01");
  }
}

function private function_7d6d5e3ab952b9d8(skipped, var_e4988207ae5366a6) {
  var_cc9dbb3fbaaec44e = utility::getStruct("eegn_gn_in");
  helmet = level callback::response(0, #"hash_95d2fe8a74e011f8", {
    #angles: var_cc9dbb3fbaaec44e.angles, #origin: var_cc9dbb3fbaaec44e.origin
  });

  if(!helmet) {
    interact = spawnscriptable(%"sat_zm_interact_woodrow", var_cc9dbb3fbaaec44e.origin, var_cc9dbb3fbaaec44e.angles);
    interact setscriptablepartstate(#"interact", #"hash_20cf5a8f8a49e47");
    interaction::function_2558ae94964fd952(interact, &function_3cbea4eb6c84fb82);
    namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_6d7228e474fabe7e", interact);
  } else {
    level callback::add(#"hash_cce1f9ca7f216f81", &function_98851f234097ec14);
    level callback::add(#"hash_9e91383fd1158a63", &function_14dba867d6d5b442);
  }

  if(skipped || var_e4988207ae5366a6) {
    return;
  }

  utility::flag_wait("ee_wr_step_02");
}

function private function_60062248e78b76a3(skipped, var_e4988207ae5366a6) {
  profilestart();

  if(skipped || var_e4988207ae5366a6) {
    utility::flag_set("ee_wr_step_02");
  }

  profilestop();
}

function private function_3cbea4eb6c84fb82(player) {
  if(self.in_use) {
    return;
  }

  playFX(utility::getfx("woodrow_interact"), self.origin);
  function_98851f234097ec14({
    #player: player
  });
  utility::delaycall(level.framedurationseconds, &freescriptable);
}

function function_98851f234097ec14(params) {
  if(!utility::flag("ee_wr_step_02")) {
    utility::flag_set("ee_wr_step_02");

    if(params.player) {
      params.player thread zm_vo::function_8c1a12974bd11f01(#"hash_8028ab1132604a78");
    }
  }

  params.player thread function_e12daa32bc251158();
}

function function_14dba867d6d5b442(params) {
  if(params.player.var_f3255c562efdd19.progress == 0) {
    return;
  }

  params.player notify(#"hash_36f455373b2c6a85");
}

function private function_e12daa32bc251158(time = getdvarfloat(@ "hash_89bd342928d82886", 30)) {
  self notify(#"hash_5d62b7d301d89645");
  self endon(#"hash_5d62b7d301d89645");
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"hash_36f455373b2c6a85");
  self.var_f3255c562efdd19 = {
    #var_d6a75dbe7eef89c3: undefined, #var_fd1af58d8ead2402: 0, #end_time: undefined, #total_time: time, #progress: 1, #active: 0
  };

  while(true) {
    if(!self.var_f3255c562efdd19.active) {
      if(self crouchbuttonPressed() && function_2615a637054d2022()) {
        function_e2587c737afb137();
        wait 1;
        continue;
      }
    } else if(self.var_f3255c562efdd19.active) {
      if(self crouchbuttonPressed() && (!self.var_f3255c562efdd19.var_d6a75dbe7eef89c3 || utility::time_has_passed(self.var_f3255c562efdd19.var_d6a75dbe7eef89c3, 0.5) && self isonground()) || !function_6691e5d6efa88c07()) {
        function_ab15ef2a910ade6f();
        wait 1;
        continue;
      }
    }

    waitframe();
  }
}

function private function_e2587c737afb137() {
  self endon(#"death_or_disconnect");
  function_8dccc63e0b07e4ee();
  wait getdvarfloat(@ "hash_10978674f3152d9c", 0.2);
  thread function_70e8820406caee17();
  function_a887d433f6cefa2e();
  function_fcc3c291b837389b();
  function_ddd7556bf73a7145();
  function_1f00c959c67ac69f(1);
  level callback::callback(#"hash_1775b5a01b4f4346", {
    #player: self
  });
}

function private function_70e8820406caee17() {
  self endon(#"death_or_disconnect");

  if(!self getcamerathirdperson()) {
    self notify(#"zm_down_toggle");
    self.var_80b47a6852268227 = 0;
    waitframe();
  } else {
    self.var_80b47a6852268227 = 1;
  }

  self.disable_third_person_toggle = 1;
}

function private function_a887d433f6cefa2e() {
  if(!zm_quest::function_9b18c35fba5c3d31()) {
    return;
  }

  supers_mp::superusefinished(0, undefined, undefined, 1);
}

function private function_fcc3c291b837389b() {
  self canceloffhands();
  self releaseoffhand();
  self stopanimscriptsceneevent();
  self stopgestureviewmodel();
  killstreakdeploy::streakdeploy_cancelalldeployments();
  self notify(#"equip_deploy_cancel");

  if(self isviewmodelanimplaying()) {
    self stopviewmodelanim();
  }
}

function private function_8dccc63e0b07e4ee() {
  weapon_utility::saveweaponstates();
  val::group_set(#"hash_45269bc998eb511e", 0);
}

function private function_ddd7556bf73a7145() {
  player_utility::function_dbe5a52a6654a982();
  playFX(utility::getfx("woodrow_form_in"), self.origin);
  self playsoundevent(%"hash_64bfe4703a9f3de7");
  self playsoundevent(%"hash_47ed0d70bbd9ec22");
  self.prop = spawn("script_model", self.origin);
  self.prop.angles = self.angles;
  self.prop.targetname = "prop";
  self.prop.host = self;
  self.prop setentityisprop(1);
  self.prop linkTo(self, "tag_sync");
  self.prop function_7207895b28c71c79(1);
  self.prop notsolid();
  self.prop setModel(%"sat_zm_prop_woodrow_01");
  self.prop function_efe38a5aece1fe83(0);
  self setpropentity(self.prop);
  self function_b63e3c462f2e452b((-150, 0, 0));
  self function_16332a7775f10aa9();
  utility::ent_flag_set("blizzard_immune");
}

function private function_ab15ef2a910ade6f() {
  self endon(#"death_or_disconnect");
  function_50d0564a42d0285f();
  function_3e7b4a73169fcd6();
  function_c381f9cb94d45f8d();
  function_1f00c959c67ac69f(0);
  level callback::callback(#"hash_4860b292b1e63c3e", {
    #player: self
  });
}

function private function_50d0564a42d0285f() {
  self.disable_third_person_toggle = undefined;

  if(self.var_80b47a6852268227) {
    return;
  }

  self notify(#"zm_down_toggle");
  self.var_80b47a6852268227 = undefined;
}

function private function_3e7b4a73169fcd6() {
  val::group_reset(#"hash_45269bc998eb511e");
  weapon_utility::restoreweaponstates(self.lastdroppableweaponobj);
}

function private function_c381f9cb94d45f8d() {
  if(isalive(self)) {
    playFX(utility::getfx("woodrow_form_out"), self.origin);
    player_utility::function_b54a1e23734ef07();
    self playsoundevent(%"hash_64bfe4703a9f3de7");
    self playsoundevent(%"hash_47ed0d70bbd9ec22");
    self setpropentity();
    self function_b63e3c462f2e452b((0, 0, 0));
  }

  self.prop unlink();
  self.prop delete();
  utility::ent_flag_clear("blizzard_immune");
}

function private function_1f00c959c67ac69f(active) {
  self.var_f3255c562efdd19.active = active;
  self.var_f3255c562efdd19.start_time = gettime();

  if(active) {
    thread function_a3195a90c7324012(1);
    thread function_e47e0cd84cc0251a();
    thread function_f7b6b6013626b161();
    thread function_48b973042be1a6b0();
    thread function_ffeb1bc2396c594c();
    thread function_9e68a13f95826530();
    val::group_set(#"hash_45269bc998eb511e", 0);
    callback::callback(#"hash_2fc46531ebe36dde");
    return;
  }

  function_e5859b7a159193d1();
  function_57b0330a77f6a979();
  callback::callback(#"hash_7f9d491bb0ff6a88");
  dialogue::stop_dialogue(1, 1);
  self notify(#"hash_7245b0213d72d509");

  if(self.var_f3255c562efdd19.progress == 0) {
    if(!player_banter::function_4e1aff6241ebea8()) {
      if(!level.var_6b6432d6e2ba35d4.var_8908e92938b7b61b) {
        utility::delaythread(level.framedurationseconds, &zm_vo::function_8c1a12974bd11f01, #"hash_15a684ea55b27118", #"hash_5212ed7ec42f115a");
        level.var_6b6432d6e2ba35d4.var_8908e92938b7b61b = 1;
      }
    }

    self notify(#"hash_36f455373b2c6a85");
    return;
  }

  self notify(#"hash_28009ab3010672e9");
}

function private function_a3195a90c7324012(delay) {
  self notify(#"hash_8657fedf59544657");
  self endon(#"hash_8657fedf59544657");
  self endon(#"death_or_disconnect");
  self endon(#"hash_28009ab3010672e9");
  self endon(#"hash_36f455373b2c6a85");
  function_e42057300d2035b0(delay);

  for(;;) {
    wait 0.25;
    function_c971a1bf454fbb01();
  }
}

function private function_e5859b7a159193d1() {
  foreach(var_749caa3c5a2fb2bc in self.var_f3255c562efdd19.var_a43d31ba56e63d3d) {
    var_749caa3c5a2fb2bc function_1453c7a10e7d502f(1);
  }
}

function private function_d432dbc77581f621(params) {
  return true;
}

function private function_e42057300d2035b0(delay) {
  if(delay) {
    self endon(#"death_or_disconnect");
    self endon(#"hash_28009ab3010672e9");
    self endon(#"hash_36f455373b2c6a85");
    wait delay;
  }

  var_a43d31ba56e63d3d = [];

  for(i = 0; i < 2; i++) {
    var_749caa3c5a2fb2bc = spawn("script_model", self.prop gettagorigin("tag_lamp"));
    var_749caa3c5a2fb2bc setModel(%"tag_origin_woodrow_projectile");
    var_749caa3c5a2fb2bc solid();
    var_749caa3c5a2fb2bc show();
    var_749caa3c5a2fb2bc setnonstick(1);
    var_749caa3c5a2fb2bc utility::function_32b24db3127bff40("base", "swarm_on");
    var_749caa3c5a2fb2bc.var_d62ad5bfd64ba592 = "tag_origin";
    var_749caa3c5a2fb2bc.host = self;
    var_749caa3c5a2fb2bc.isactive = 1;
    var_749caa3c5a2fb2bc.team = var_749caa3c5a2fb2bc.host.team;
    var_749caa3c5a2fb2bc.isactive = 1;
    var_749caa3c5a2fb2bc.duration = 5;
    namespace_62d6417c8f47a982::function_825925e0a97eedb7(var_749caa3c5a2fb2bc);
    namespace_62d6417c8f47a982::function_9d6fcfde1a685656(var_749caa3c5a2fb2bc, 80, 10, 150, 2000);
    namespace_62d6417c8f47a982::function_192e744d83b3f2aa(var_749caa3c5a2fb2bc, 200);
    namespace_62d6417c8f47a982::function_f209b09df560f7db(var_749caa3c5a2fb2bc, 0);
    namespace_62d6417c8f47a982::function_358b2f64cc5d878d(var_749caa3c5a2fb2bc);
    var_749caa3c5a2fb2bc callback::add("homing_ball_hit_character", &function_e03924ad097a8c66);
    var_749caa3c5a2fb2bc linkTo(self.prop, "tag_lamp", (0, 0, 0), (0, 0, 0));
    var_a43d31ba56e63d3d[var_a43d31ba56e63d3d.size] = var_749caa3c5a2fb2bc;
  }

  self.var_f3255c562efdd19.var_a43d31ba56e63d3d = var_a43d31ba56e63d3d;
  self.var_f3255c562efdd19.var_a8c21176f04b3e0e = 2;
}

function private function_e03924ad097a8c66(params) {
  var_90ec0886f9ccf215 = params.var_14e87d44408dd566;
  index = zm_utility::get_round_number() > level.var_6b6432d6e2ba35d4.var_4f74bfb90244d361;

  switch (var_90ec0886f9ccf215.aicategory) {
    case #"hash_84fcf5e68d7230b2":
      scalar = [getdvarfloat(@ "hash_eef832ea8550e100", 0.5), getdvarfloat(@ "hash_c309f798f1583809", 0.5)];
      break;
    case #"hash_8c089e813083e510":
      scalar = [getdvarfloat(@ "hash_39c4ab75f65a2336", 0.1), getdvarfloat(@ "hash_c34f84b0b910ab57", 0.08)];
      break;
    case #"hash_7b0e2f2ed84f34":
    case #"hash_4e47eb6c32f5b165":
      scalar = [getdvarfloat(@ "hash_29e1f4564f993902", 0.05), getdvarfloat(@ "hash_b34d283aaac7c553", 0.05)];
      break;
    default:
      assertmsg("<dev string:x24>" + var_90ec0886f9ccf215.aicategory);
      var_f6eb03c51cbf209b = 1;
      break;
  }

  if(!var_f6eb03c51cbf209b) {
    var_90ec0886f9ccf215 dodamage(round(var_90ec0886f9ccf215.maxhealth * scalar[index]), var_90ec0886f9ccf215.origin, self, self, "MOD_PROJECTILE", level.weaponnone);
  }

  function_1453c7a10e7d502f();
}

function private function_c971a1bf454fbb01(var_2d4c2390a86582fa) {
  self endon(#"death_or_disconnect");
  self endon(#"hash_28009ab3010672e9");
  self endon(#"hash_36f455373b2c6a85");
  ball = undefined;

  for(i = 0; i < 2; i++) {
    if(self.var_f3255c562efdd19.var_a43d31ba56e63d3d[i].isactive) {
      ball = self.var_f3255c562efdd19.var_a43d31ba56e63d3d[i];
      break;
    }
  }

  if(!isDefined(ball)) {
    return;
  }

  if(!function_e23dbc34b32dcba6(ball)) {
    return;
  }
}

function private function_e23dbc34b32dcba6(ball) {
  target_ent = function_488e567e4c18d7ec(ball);

  if(!isDefined(target_ent)) {
    return 0;
  }

  ball unlink();
  velocity = function_dbeabb23964c1b0d(ball);
  ball namespace_62d6417c8f47a982::function_e47e242b17d4abc3(velocity, 3, 0);
  ball namespace_62d6417c8f47a982::function_b625b72e05da5660(ball, target_ent);
  namespace_62d6417c8f47a982::function_cf9c0c9c03fe5550(ball, 1);
  ball setCanDamage(0);
  ball function_b398682b38f521f5(1);
  ball thread function_a76a71b55ac1da8f();
  ball thread function_4c8c3eb5bcd35a03(target_ent);
}

function private function_488e567e4c18d7ec(ball) {
  player = ball.host;
  var_898b2d8d5239223c = player.origin + (0, 0, 32);
  zombies = getaiarrayinradius(var_898b2d8d5239223c, level.var_6b6432d6e2ba35d4.var_eb5e050b963df92, zm_utility::function_bd2c15d9f0354e97());
  zombies = sortbydistance(zombies, var_898b2d8d5239223c);

  foreach(zombie in zombies) {
    if(!isalive(zombie)) {
      continue;
    }

    if(zombie.var_66f3cbed3259b86f) {
      continue;
    }

    if(!zm_utility::function_b93288512cab9b8c(zombie)) {
      continue;
    }

    if(!zombie val::get("damage")) {
      continue;
    }

    target = zombie;
    break;
  }

  return target;
}

function private function_dbeabb23964c1b0d(ball) {
  var_1b067d6bdd1926b5 = vectorNormalize(ball.origin - self getcentroid());
  var_b475796b918a8a8d = 80;
  return var_1b067d6bdd1926b5 * var_b475796b918a8a8d;
}

function private function_a76a71b55ac1da8f() {
  self endon(#"death");
  self endon(#"hash_2457c7e5bd220f1f");
  self.var_ac56b3ded19dd645 = gettime();

  for(;;) {
    if(distancesquared(self.origin, self.host.origin) > self.var_30d41208260198b1) {
      function_1453c7a10e7d502f();
      break;
    }

    if(gettime() - self.var_ac56b3ded19dd645 > self.duration * 1000) {
      function_1453c7a10e7d502f();
      break;
    }

    wait 1;
  }
}

function private function_4c8c3eb5bcd35a03(target) {
  self endon(#"death");
  self endon(#"hash_2457c7e5bd220f1f");

  if(isDefined(target)) {
    target waittill(#"death");
    function_1453c7a10e7d502f();
  }
}

function private function_1453c7a10e7d502f(immediately = 0) {
  if(self.isactive) {
    state = "swarm_destroyed";
    utility::function_32b24db3127bff40("base", state);
    namespace_62d6417c8f47a982::function_6299c776502742fa(self);
    self setCanDamage(0);
    self notsolid();
    self.var_57baddd81c53e5b3 = undefined;
    thread function_e2cdbee5282232cf(immediately);
    self notify(#"hash_2457c7e5bd220f1f");
  }
}

function private function_e2cdbee5282232cf(immediately = 0) {
  self.isactive = 0;

  if(!immediately) {
    thread utility::function_439f7faeb95d2028(1);
  } else {
    self delete();
  }

  self.host.var_f3255c562efdd19.var_a8c21176f04b3e0e--;

  if(self.host.var_f3255c562efdd19.active && self.host.var_f3255c562efdd19.var_a8c21176f04b3e0e == 0) {
    self.host function_a3195a90c7324012(1);
  }
}

function private function_e47e0cd84cc0251a() {
  self.var_f3255c562efdd19.var_91532aed788fe4a2 = undefined;
  callback::add(#"jump_begin", &function_35bad142f9d837f4);
  callback::add(#"jump_end", &function_a1dbb427b67fbed);
  callback::add(#"mantle_begin", &function_13d064a3cac800d6);
}

function private function_35bad142f9d837f4(params) {
  if(dialogue::function_8231932c5efc0648()) {
    dialogue::stop_dialogue();
  }

  thread dialogue::say_self("dx_zm_lesd_est2_lofg_lesd2gngnjpef");
}

function private function_a1dbb427b67fbed(params) {
  if(dialogue::function_8231932c5efc0648()) {
    dialogue::stop_dialogue();
  }

  thread dialogue::say_self("dx_zm_lesd_est2_lofg_lesd2gngnldef");

  if(self.var_f3255c562efdd19.var_91532aed788fe4a2 && !utility::time_has_passed(self.var_f3255c562efdd19.var_91532aed788fe4a2, 2)) {
    return;
  }

  playFX(utility::getfx("woodrow_jump"), self.origin);
  self playsoundevent(%"hash_715f820a60cd27cc");
  self playsoundevent(%"hash_47f10d0a91d21e45");
  zombies = getaiarrayinradius(self.origin, 192, zm_utility::function_bd2c15d9f0354e97());

  foreach(zombie in zombies) {
    if(!zm_utility::function_b93288512cab9b8c(zombie)) {
      continue;
    }

    if(!zombie val::get("damage")) {
      continue;
    }

    if(zombie zombie_knockdown::function_19d6107cb6bdff5c()) {
      continue;
    }

    zombie zombie_knockdown::function_6fc167d4a3590991(self.origin, 500, 30);
  }

  self.prop utility::function_32b24db3127bff40("jump_pulse", "enabled");
  self.var_f3255c562efdd19.var_91532aed788fe4a2 = gettime();
}

function private function_13d064a3cac800d6(params) {
  self.var_f3255c562efdd19.var_d6a75dbe7eef89c3 = gettime();

  if(dialogue::function_8231932c5efc0648()) {
    dialogue::stop_dialogue();
  }

  thread dialogue::say_self("dx_zm_lesd_est2_lofg_lesd2gngnmtef");
}

function private function_57b0330a77f6a979() {
  callback::remove(#"jump_begin", &function_35bad142f9d837f4);
  callback::remove(#"jump_end", &function_a1dbb427b67fbed);
  callback::remove(#"mantle_begin", &function_13d064a3cac800d6);
}

function private function_2615a637054d2022() {
  if(!function_6691e5d6efa88c07()) {
    return false;
  }

  if(self getstanceblocked("stand") || self getstanceblocked("crouch")) {
    return false;
  }

  if(supers_mp::function_ec7e2ab9a462557b()) {
    return false;
  }

  if(self isthrowinggrenade()) {
    return false;
  }

  if(self ismantling()) {
    return false;
  }

  if(self ismeleeing()) {
    return false;
  }

  if(!self getgroundentity()) {
    return false;
  }

  superdata = supers_mp::getcurrentsuper();

  if(isDefined(superdata)) {
    if(superdata.state == 3 && function_727b517dbb3c512b(function_620de7149cc44669())) {
      return false;
    }
  }

  if(killstreak_utility::function_a5054fd7c6a8fbf8()) {
    return false;
  }

  if(self isswitchingweapon()) {
    if(function_727b517dbb3c512b(self function_ca1904a5dd87fd53())) {
      return false;
    }
  }

  if(function_727b517dbb3c512b(self getcurrentweapon())) {
    return false;
  }

  return true;
}

function private function_6691e5d6efa88c07() {
  if(!isalive(self)) {
    return false;
  }

  if(self isswimming() || self function_fbf06f80548d841d()) {
    return false;
  }

  if(self isparachuting() || self isparachutedeployed() || self isinfreefall()) {
    return false;
  }

  if(self isonladder()) {
    return false;
  }

  if(player::isinlaststand(self)) {
    return false;
  }

  if(self isinexecutionattack() || self isinexecutionvictim()) {
    return false;
  }

  if(self ismeatshieldattacker() || self ismeatshieldvictim()) {
    return false;
  }

  if(self.var_420915a121e1cc41) {
    return false;
  }

  if(utility::flag("gnome_form_disabled")) {
    return false;
  }

  if(utility::flag("zm_game_over")) {
    return false;
  }

  return true;
}

function private function_620de7149cc44669() {
  return !self isswitchingweapon() ? self getcurrentweapon() : self function_ca1904a5dd87fd53();
}

function private function_6d2804f389d6aeb() {
  weapon = function_620de7149cc44669();

  if(isDefined(weapon) && weapon::iskillstreakweapon(weapon)) {
    self notify(#"cancel_all_killstreak_deployments");
    self notify(#"equip_deploy_cancel");
    return true;
  }

  return false;
}

function private function_727b517dbb3c512b(weapon) {
  if(killstreak_utility::iskillstreakdeployweapon(weapon)) {
    return true;
  } else if(killstreak_utility::function_ca1af65b4230eb71(weapon)) {
    return true;
  } else if(killstreak_utility::function_2910a801443e6b84(weapon)) {
    return true;
  } else if(killstreak_utility::function_603ce692d8e119af(weapon)) {
    return true;
  } else if(killstreak_utility::function_8bec29aceea719c3(weapon)) {
    return true;
  }

  return false;
}

function private function_f7b6b6013626b161() {
  self endon(#"death_or_disconnect");
  self endon(#"hash_28009ab3010672e9");
  self endon(#"hash_36f455373b2c6a85");
  start_time = gettime();
  end_time = int(self.var_f3255c562efdd19.progress * self.var_f3255c562efdd19.total_time * 1000) + start_time;

  while(self.var_f3255c562efdd19.progress > 0) {
    waitframe();
    time_left = max(0, (end_time - gettime()) * 0.001);
    progress = max(0, time_left / self.var_f3255c562efdd19.total_time);
    self.var_f3255c562efdd19.progress = progress;

    self iprintlnbold("<dev string:x38>" + progress + "<dev string:x43>" + time_left);
  }

  level callback::callback(#"hash_47ee442f8d4a2047", {
    #player: self
  });
  function_ab15ef2a910ade6f();
}

function private function_48b973042be1a6b0() {
  level endon(#"zm_game_over");
  self endon(#"hash_7245b0213d72d509");
  self waittill(#"death_or_disconnect");
  level callback::callback(#"hash_4860b292b1e63c3e", {
    #player: self
  });
  function_c381f9cb94d45f8d();
  function_1f00c959c67ac69f(0);
}

function private function_ffeb1bc2396c594c() {
  level endon(#"zm_game_over");
  self endon(#"hash_7245b0213d72d509");
  level waittill(#"hash_d32f0ecbffc3d37e");
  thread function_e28b59d485ebb043();
  thread function_ab15ef2a910ade6f();
}

function private function_e28b59d485ebb043() {
  level endon(#"zm_game_over");

  if(!utility::flag("gnome_form_disabled")) {
    utility::flag_set("gnome_form_disabled");
  }

  utility::flag_wait("flag_locust_boss_players_entered");
  utility::flag_clear("gnome_form_disabled");
}

function private function_50102e6d6b9832c9(params) {
  if(params.zone_struct.zone_name != "zone_downtown_shop") {
    return;
  }

  if(!self.var_f3255c562efdd19.active) {
    return;
  }

  thread function_fb357f302b14ed04();
}

function private function_7a96d8fc84444088(params) {
  zone = zone_manager::get_current_zone();

  if(zone.zone_name != "zone_downtown_shop") {
    return;
  }

  thread function_fb357f302b14ed04();
}

function private function_fb357f302b14ed04() {
  level endon(#"zm_game_over");
  self endon(#"death_or_disconnect");
  level callback::remove("zone_changed", &function_50102e6d6b9832c9);
  level callback::remove(#"hash_2fc46531ebe36dde", &function_7a96d8fc84444088);

  if(player_banter::function_4e1aff6241ebea8()) {
    player_banter::function_850de641659a4090();
  }

  var_26bd643275dc76da = utility::spawn_tag_origin((3136.5, 3746.92, 196.43));
  var_26bd643275dc76da thread dialogue::say_self("dx_zm_lesd_est2_alvn_lesd2gnanstgntf");
  var_26bd643275dc76da thread utility::function_439f7faeb95d2028(10);
}

function private function_9e68a13f95826530(immediate = 0) {
  level endon(#"zm_game_over");
  level endon(#"special_round_end");
  self endon(#"death");

  if(isPlayer(self)) {
    self endon(#"disconnect");
    self endon(#"hash_7245b0213d72d509");
  }

  if(!immediate) {
    wait randomintrange(5, 16);
  }

  for(;;) {
    self.var_9e68a13f95826530 = 1;

    if(!isPlayer(self)) {
      self.var_42ad252ed55abadf = utility::spawn_tag_origin(self.origin, self.angles);
      self.var_42ad252ed55abadf dialogue::say_self("dx_zm_lesd_est2_lofg_lesd2gngnid");
      self.var_42ad252ed55abadf delete();
    } else {
      dialogue::say_self("dx_zm_lesd_est2_lofg_lesd2gngnid");
    }

    self notify(#"gnome_chatter_done");
    self.var_9e68a13f95826530 = 0;
    wait randomintrange(25, 51);
  }
}

function private function_700076fbcf0ce6de(params) {
  if(!isDefined(params.eattacker.host)) {
    return;
  }

  player = params.eattacker.host;

  if(!player.var_f3255c562efdd19.active) {
    return;
  }

  if(params.smeansofdeath != "MOD_PROJECTILE") {
    return;
  }

  if(params.objweapon != level.weaponnone) {
    return;
  }

  player callback::callback("zombie_score_event", {
    #scoreevent: #"zombie_kia_gnome"});

  if(!utility::cointoss()) {
    return;
  }

  if(!utility::time_has_passed(player.var_f3255c562efdd19.var_fd1af58d8ead2402, 60)) {
    return;
  }

  player thread function_4335ab148e48a1a2();
}

function private function_4335ab148e48a1a2() {
  level endon(#"zm_game_over");
  self endon(#"death_or_disconnect");
  self.var_f3255c562efdd19.var_fd1af58d8ead2402 = gettime();

  if(self.var_9e68a13f95826530) {
    utility::waittill_notify_or_timeout("gnome_chatter_done", 5);
  }

  thread dialogue::say_self("dx_zm_lesd_est2_lofg_lesd2gngnklln");
}

function private on_game_ended(params) {
  utility::flag_set("gnome_form_disabled");
}

function private debug_init() {
  devgui_init();
}

function private devgui_init() {
  zm_quest::function_bc99f123a684344f(#"hash_1cf7ef91edc75b52");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x52>", "<dev string:x60>", &function_4d45f82243372c5);
  devgui::function_cd4e263c1f3018ae("<dev string:x71>", "<dev string:x88>", &function_2f29b43fc97ceeea);
  devgui::function_cd4e263c1f3018ae("<dev string:xa0>", "<dev string:xba>", &function_2f29b43fc97ceeea);
  zm_quest::function_c1400a2f4670c23f();
}

function private function_4d45f82243372c5() {
  level thread function_71dfb722fc60c94a();
}

function private function_71dfb722fc60c94a() {
  if(utility::flag("<dev string:x60>")) {
    utility::flag_clear("<dev string:x60>");
    return;
  } else {
    utility::flag_set("<dev string:x60>");
  }

  foreach(Gnome in level.var_6b6432d6e2ba35d4.var_e2a76598538eef32) {
    debug::sphere(Gnome, 64, (1, 0, 0), undefined, "<dev string:x60>", "<dev string:xd4>");
  }
}

function private function_2f29b43fc97ceeea(params) {
  if(params[0] == "<dev string:xda>") {
    player = level.players[0];
  } else {
    contents = trace::create_character_contents();
    trace = namespace_e495dd30b8e3f508::function_b478c8317b58c808(level.players[0], getaiarray(), contents);

    if(trace["<dev string:xdf>"] && isPlayer(trace["<dev string:xdf>"])) {
      player = trace["<dev string:xdf>"];
    }
  }

  player thread function_4be5cd91b1cef783();
}

function private function_4be5cd91b1cef783() {
  thread function_e12daa32bc251158();
}

# /