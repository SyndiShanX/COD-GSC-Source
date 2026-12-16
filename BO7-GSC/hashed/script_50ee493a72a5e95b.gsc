/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_50ee493a72a5e95b.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using script_24f7ed44210ca8cc;
#using script_35ea2ad71d73089b;
#using scripts\common\callbacks;
#using scripts\common\killstreaks\killstreak_shared;
#using scripts\common\scene;
#using scripts\common\scripted_widgets;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\gametypes\ob;
#using scripts\mp\loot\common_item;

#namespace namespace_abd9cac0d6bfeb1d;

function autoexec main() {
  killstreak_shared::registerkillstreakinitfunction(getxhash("machete_attack"), &init);
}

function init() {
  level callback::add(#"hash_b36aa9fa15cccf82", &function_9b479dd2a24486e1);
  namespace_9d8e359c3b1041e5::registerkillstreaksharedfunc("machete_attack", &function_72c4355e8915e1cc);
  val::group_register("machete_attack_val_group", ["damage", "usability", "killstreaks", "supers", "gesture", "fire", "ads", "weapon_switch", "allow_movement", "offhand_weapons", "allow_jump", "crouch", "prone", "mantle"]);
  utility::flag_set("machete_attack_initialized");
  initparams();
}

function function_e249014363d88413() {
  return utility::ent_flag("machete_attack_active");
}

function private initparams() {
  level.var_159f6d3f8b5b8c04 = {};
  level.var_159f6d3f8b5b8c04.bundle = level.streakglobals.streakbundles["machete_attack"];
  level.var_159f6d3f8b5b8c04.streakname = "machete_attack";
  level.var_159f6d3f8b5b8c04.projectileweapon = level.var_159f6d3f8b5b8c04.bundle.projectileweapon ?? "sat_ks_machete_attack_proj";
  namespace_9d8e359c3b1041e5::registerkillstreakdamagedealingweaponsharedfunc("machete_attack", level.var_159f6d3f8b5b8c04.projectileweapon, #"large");
}

function function_bfee43bcb0dcc192(var_6e74adebfd673e60, var_a1b2e4fab631113f, var_77141bae8b4a69f8, streakinfo) {
  if(!isDefined(var_6e74adebfd673e60)) {
    var_30a37e183937318d = getentitylessscriptablearray("machete_target", #targetname);

    if(!isDefined(level.var_532224678cfbea65)) {
      level.var_532224678cfbea65 = utility::create_deck(level.players, 1, 1);
    }

    player = level.var_532224678cfbea65 utility::deck_draw();
    mindist = 3000;

    foreach(var_4115c7ba790dbd4c in var_30a37e183937318d) {
      disttoplayer = distance(var_4115c7ba790dbd4c.origin, player.origin);

      if(disttoplayer <= mindist && !var_4115c7ba790dbd4c.isused) {
        var_6e74adebfd673e60 = var_4115c7ba790dbd4c;
        mindist = disttoplayer;
      }
    }
  }

  if(isDefined(var_6e74adebfd673e60)) {
    thread function_d06f8289eebe70ae(var_6e74adebfd673e60, var_a1b2e4fab631113f, var_77141bae8b4a69f8, streakinfo);
  }
}

function private function_d06f8289eebe70ae(var_6e74adebfd673e60, var_a1b2e4fab631113f, var_77141bae8b4a69f8, streakinfo) {
  level endon(#"game_ended", #"machete_combat_cleanup");

  if(streakinfo) {
    streakinfo.owner endon(#"death_or_disconnect", #"killstreak_cancel");
  }

  var_6e74adebfd673e60.isused = 1;
  marker = spawn("script_model", var_6e74adebfd673e60.origin);
  marker setModel("sat_ob_machete_attack_marker");
  marker thread function_b674408c582b8c08(streakinfo);

  if(!streakinfo) {
    wait 1;
  }

  machete = spawn("script_model", var_6e74adebfd673e60.origin);
  machete setModel("sat_leo_vista_edge_machete_large_36_anim");
  machete.angles = var_6e74adebfd673e60.angles;
  machete.var_6e74adebfd673e60 = var_6e74adebfd673e60;
  machete.weapon_name = level.var_159f6d3f8b5b8c04.projectileweapon;

  if(ob::nightmare()) {
    machete notsolid();
  }

  if(streakinfo) {
    streakinfo.machete = machete;
    streakinfo.owner cameraunlink();
    machete.var_6e74adebfd673e60 thread scene::play([streakinfo.owner, machete], "impact_vertical", "scene_sat_cin_leo_machete_vertical");
    machete childthread function_162074a9f320b0f8(streakinfo);
  } else {
    machete.var_6e74adebfd673e60 thread scene::play([machete], "impact", "scene_sat_cin_leo_machete");
  }

  machete thread function_ced45d6d73ca168b();
  machete childthread function_91932f2b64ff0e28(var_6e74adebfd673e60, streakinfo);
  machete childthread function_e60472ab1713dc8d(var_a1b2e4fab631113f, var_77141bae8b4a69f8, streakinfo);
}

function private function_b674408c582b8c08(streakinfo) {
  level endon(#"game_ended");
  self setscriptablepartstate("target", "on", 0);

  if(streakinfo) {
    streakinfo.owner namespace_9d8e359c3b1041e5::waittill_notify_or_timeout_hostmigration_pause("killstreak_cancel", 4);
  } else {
    level namespace_9d8e359c3b1041e5::waittill_notify_or_timeout_hostmigration_pause("machete_combat_cleanup", 4);
  }

  if(self) {
    self delete();
  }
}

function private function_91932f2b64ff0e28(var_6e74adebfd673e60, streakinfo) {
  owner = streakinfo.owner ?? self;
  self waittill(#"machete_impact");

  if(streakinfo && streakinfo.owner && streakinfo.owner getactivexcam()) {
    streakinfo.owner playrumbleonpositionforclient("machete_impact_rumble", streakinfo.owner getxcamposition());
  }

  self radiusdamage(var_6e74adebfd673e60.origin, 350, 100, 10, owner, "MOD_EXPLOSIVE", level.var_159f6d3f8b5b8c04.projectileweapon, undefined, 0);
  var_6e74adebfd673e60 setscriptablepartstate("impact", "show");

  if(getdvarint(@ "hash_2b596d9a5a12e905", 0)) {
    sphere(var_6e74adebfd673e60.origin, 350, (1, 1, 0), 1, 200);
  }

  waitframe();

  foreach(enemy in getaiarrayinradius(var_6e74adebfd673e60.origin, 350, "team_hundred_ninety")) {
    if(enemy && isalive(enemy) && !enemy.var_2db3f872d9884a53) {
      enemy dodamage(15000, var_6e74adebfd673e60.origin, owner, self, "MOD_EXPLOSIVE", level.var_159f6d3f8b5b8c04.projectileweapon);
    }
  }

  foreach(vehicle in vehicle_getarrayinradius(var_6e74adebfd673e60.origin, 350)) {
    if(isalive(vehicle)) {
      vehicle dodamage(vehicle.maxhealth, var_6e74adebfd673e60.origin, owner, self, "MOD_EXPLOSIVE", level.var_159f6d3f8b5b8c04.projectileweapon);
    }
  }

  foreach(player in function_d63fe6a4c08ba6f5(var_6e74adebfd673e60.origin, 100, 400)) {
    player dodamage(500, var_6e74adebfd673e60.origin, self, self, "MOD_UNKNOWN", level.var_159f6d3f8b5b8c04.projectileweapon);
  }

  if(getdvarint(@ "hash_2b596d9a5a12e905", 0)) {
    cylinder(var_6e74adebfd673e60.origin, var_6e74adebfd673e60.origin + (0, 0, 400), 100, (1, 0, 0), 0, 200);
  }
}

function private function_e60472ab1713dc8d(var_a1b2e4fab631113f, var_77141bae8b4a69f8, streakinfo) {
  self waittill(#"machete_impact_end");

  if(streakinfo) {
    streakinfo.owner notify(#"machete_impact_end");
    self.var_6e74adebfd673e60 setscriptablepartstate("burrow", "show", 0);
    self.var_6e74adebfd673e60 childthread scene::play([self], "burrow_vertical", "scene_sat_cin_leo_machete_vertical");
    wait 2.5;
    self.var_6e74adebfd673e60 freescriptable();
    self delete();
    return;
  } else if(var_a1b2e4fab631113f) {
    self.var_6e74adebfd673e60 setscriptablepartstate("burrow", "show", 0);
    self.var_6e74adebfd673e60 childthread scene::play([self], "burrow", "scene_sat_cin_leo_machete");
    wait 2.5;

    if(var_77141bae8b4a69f8) {
      spawnoptions = common_item::function_65c7b093a7001815(self.origin, self.angles);
      var_261d5c07fcbeedd7 = common_item::function_325e28c0fb65c36a("machete_attack", 1, spawnoptions);
    }

    self.var_6e74adebfd673e60 setscriptablepartstate("impact", "hide");
    self delete();
    return;
  }

  var_2498ed5a8ad599c5 = self gettagangles("j_machete_blade_1");
  forwardvec = anglesToForward(var_2498ed5a8ad599c5);
  leftvec = anglestoleft(var_2498ed5a8ad599c5);
  rightvec = anglestoright(var_2498ed5a8ad599c5);
  upvec = anglestoup(var_2498ed5a8ad599c5);
  var_2080e8405ebec118 = self gettagorigin("j_machete_blade_1") + forwardvec * 10;
  obstacle = createnavobstaclebybounds(var_2080e8405ebec118, (55, 5, 200), var_2498ed5a8ad599c5);
  self.colmodel = spawn("script_model", self.origin);
  self.colmodel setModel("sat_leo_vista_edge_machete_large_36");
  self.colmodel.angles = var_2498ed5a8ad599c5;
  self.colmodel dontinterpolate();
  self hide();
  var_313743d337627544 = var_2080e8405ebec118 + forwardvec * 10 + upvec * 50;
  var_312b8f21b4e403e8 = var_2080e8405ebec118 - forwardvec * 50 + upvec * 50;
  frontleft = getgroundposition(var_313743d337627544 + leftvec * 35, 5) + upvec * 50;
  frontright = getgroundposition(var_313743d337627544 + rightvec * 35, 5) + upvec * 50;
  backleft = getgroundposition(var_312b8f21b4e403e8 + leftvec * 35, 5) + upvec * 50;
  backright = getgroundposition(var_312b8f21b4e403e8 + rightvec * 35, 5) + upvec * 50;
  var_419b433a6c6af451 = (0, var_2498ed5a8ad599c5[1], 0);
  self.Covernodes = [];
  self.Covernodes["front_left"] = spawncovernode(frontleft, var_419b433a6c6af451 + (0, -90, 0), "Cover Left");
  self.Covernodes["front_right"] = spawncovernode(frontright, var_419b433a6c6af451 + (0, 90, 0), "Cover Right");
  self.Covernodes["back_left"] = spawncovernode(backleft, var_419b433a6c6af451 + (0, -90, 0), "Cover Right");
  self.Covernodes["back_right"] = spawncovernode(backright, var_419b433a6c6af451 + (0, 90, 0), "Cover Left");
  utility::flag_wait("machete_covernode_cleanup");
  destroynavobstacle(obstacle);

  foreach(node in self.Covernodes) {
    despawncovernode(node);
  }

  self.Covernodes = undefined;
}

function private function_9b479dd2a24486e1(params) {
  level notify(#"machete_combat_cleanup");
}

function private function_ced45d6d73ca168b() {
  level endon(#"game_ended");
  self endon(#"machete_impact_end");
  utility::waittill_any_ents(level, "machete_combat_cleanup", self, "machete_combat_cleanup");

  if(!self) {
    return;
  }

  if(self.var_6e74adebfd673e60 scene::get_state() == "Playing") {
    self.var_6e74adebfd673e60 scene::stop();
  }

  if(self.var_6e74adebfd673e60) {
    self.var_6e74adebfd673e60 setscriptablepartstate("impact", "hide");

    if(self.var_6e74adebfd673e60.var_421f978c48dfa61b) {
      self.var_6e74adebfd673e60 freescriptable();
    }
  }

  self delete();
}

function private function_72c4355e8915e1cc(streakinfo) {
  streakinfo endon(#"killstreak_finished_with_deploy_weapon");

  if(level.killstreaktriggeredfunc && !level[[level.killstreaktriggeredfunc]](streakinfo)) {
    streakinfo notify(#"killstreak_failed_use");
    return;
  }

  weaponnone = makeweapon("none");

  if(!killstreakdeploy::candeploykillstreak(streakinfo, weaponnone)) {
    streakinfo notify(#"killstreak_failed_use");
    return;
  }

  player = streakinfo.owner;
  player endon(#"death_or_disconnect");
  startpoints = sortbydistance(utility::function_b7f3d374aa10aa51("machete_killstreak", "targetname", player.origin, 2000), player.origin);

  if(startpoints.size == 0) {
    streakinfo notify(#"killstreak_failed_use");
    return;
  }

  startpoint = startpoints[0];
  streakinfo.forwarddir = vectornormalize2(anglesToForward(startpoint.angles));
  streakinfo.rightdir = vectornormalize2(anglestoright(startpoint.angles));
  streakinfo.centerpos = utility::getStruct(startpoint.target, "targetname").origin;
  streakinfo.cament = utility::function_1808878d1c511ce8(startpoint.origin, startpoint.angles);
  streakinfo.var_e692b107392e27b5 = utility::spawn_tag_origin(streakinfo.centerpos, (0, 0, 0));
  streakinfo.var_e692b107392e27b5 dontinterpolate();
  streakinfo.var_e692b107392e27b5 showtoplayer(player);
  player disablephysicaldepthoffieldscripting();

  if(level.killstreakbeginusefunc && !level[[level.killstreakbeginusefunc]](streakinfo)) {
    streakinfo notify(#"killstreak_finished_with_deploy_weapon");
    return;
  }

  player childthread function_103fe71fb1b9bb6(streakinfo);
  player childthread function_efb0137780f19874(streakinfo);
  player childthread function_a4cec6e15d081e95(streakinfo);
  player childthread function_17e633a38810fe2e(streakinfo);
  result = streakinfo utility::waittill_any_return("machete_attack_succeeded", "machete_attack_cancelled");

  if(result == "machete_attack_succeeded") {
    return 1;
  }
}

function private function_103fe71fb1b9bb6(streakinfo) {
  self endon(#"killstreak_cancel");
  streakinfo endon(#"machete_attack_cancelled");
  level waittill(#"game_ended");
  self.owner namespace_9d8e359c3b1041e5::recordkillstreakendstatssharedfunc(streakinfo);
}

function private function_efb0137780f19874(streakinfo) {
  streakinfo endon(#"killstreak_finished_with_deploy_weapon");
  self waittill(#"killstreak_cancel");
  streakinfo notify(#"machete_attack_cancelled");
  thread function_e0a806397a61ac7(streakinfo, 1);
}

function private function_a4cec6e15d081e95(streakinfo) {
  self endon(#"killstreak_cancel");
  self notify(#"player_enter_machete_attack");
  utility::ent_flag_set("machete_attack_active");
  self startcameratween(0.35);
  self cameralinkTo(streakinfo.cament, "tag_origin", 0, 1);
  val::group_set("machete_attack_val_group", 0);
  val::set("machete_attack", "ignoreme", 1);
  val::set("machete_attack_val_delay", "hide_danger_indicator", 1);
  namespace_2e2cfc2d2aa907c8::hide("MacheteAttack", [#"macheteattack"]);
  self playerhide();
  wait 0.35;
  widgetname = self usinggamepad() ? "scripted_widget_input_prompts_machete_attack" : "scripted_widget_input_prompts_machete_attack_kbm";
  var_9b9a617acbbefcc6 = scripted_widgets::function_652736891a41e948(widgetname);
  scripted_widgets::create("machete_attack_prompts", var_9b9a617acbbefcc6);
  function_49d4f91bffe1794a(streakinfo);
}

function private function_49d4f91bffe1794a(streakinfo) {
  streakinfo endon(#"machete_attack_succeeded", #"machete_attack_cancelled");
  var_71429b3e1232d73c = streakinfo.cament.origin - streakinfo.var_e692b107392e27b5.origin;
  var_32691eddea31a590 = streakinfo.centerpos + streakinfo.rightdir * 550 + streakinfo.forwarddir * 550;
  var_326921ddea31ac29 = streakinfo.centerpos - streakinfo.rightdir * 550 - streakinfo.forwarddir * 550;
  var_bb8894793eac764a = min(var_32691eddea31a590[0], var_326921ddea31ac29[0]);
  var_2e8bd8799298c014 = max(var_32691eddea31a590[0], var_326921ddea31ac29[0]);
  var_bb8895793eac787d = min(var_32691eddea31a590[1], var_326921ddea31ac29[1]);
  var_2e8bd9799298c247 = max(var_32691eddea31a590[1], var_326921ddea31ac29[1]);
  playFXOnTag(utility::getfx("player_machete_marker"), streakinfo.var_e692b107392e27b5, "tag_origin");

  while(true) {
    input = (0, 0, 0);

    if(self usinggamepad()) {
      input = self getnormalizedmovement();
      input = vectornormalize2(input);
    } else {
      var_20af8f4fc91518ab = self function_c54fea69e24b693e() * -1;
      var_84e0f038d0e9bc24 = self function_1f7761513b1a2d9f() * -1;
      input = (var_84e0f038d0e9bc24, var_20af8f4fc91518ab, 0);
    }

    if(length2d(input) > 0) {
      offset = level.frameduration * 0.5;
      forwardoffset = input[0] * offset * streakinfo.forwarddir;
      rightoffset = input[1] * offset * streakinfo.rightdir;
      newpos = streakinfo.var_e692b107392e27b5.origin + forwardoffset + rightoffset;
      var_80fa0f73013f2fbc = clamp(newpos[0], var_bb8894793eac764a, var_2e8bd8799298c014);
      var_80fa1073013f31ef = clamp(newpos[1], var_bb8895793eac787d, var_2e8bd9799298c247);
      streakinfo.var_e692b107392e27b5.origin = (var_80fa0f73013f2fbc, var_80fa1073013f31ef, newpos[2]);
      streakinfo.cament.origin = streakinfo.var_e692b107392e27b5.origin + var_71429b3e1232d73c;
    }

    if(getdvarint(@ "hash_2b596d9a5a12e905", 0)) {
      var_aa76b1ff971ce998 = streakinfo.var_e692b107392e27b5.origin[2];
      topleft = (var_bb8894793eac764a, var_bb8895793eac787d, var_aa76b1ff971ce998);
      topright = (var_2e8bd8799298c014, var_bb8895793eac787d, var_aa76b1ff971ce998);
      bottomleft = (var_bb8894793eac764a, var_2e8bd9799298c247, var_aa76b1ff971ce998);
      bottomright = (var_2e8bd8799298c014, var_2e8bd9799298c247, var_aa76b1ff971ce998);
      debug_color = (1, 1, 0);
      line(topleft, topright, debug_color, 1, 1, 1);
      line(topleft, bottomleft, debug_color, 1, 1, 1);
      line(topright, bottomright, debug_color, 1, 1, 1);
      line(bottomleft, bottomright, debug_color, 1, 1, 1);
    }

    waitframe();
  }
}

function private function_17e633a38810fe2e(streakinfo) {
  self endon(#"killstreak_cancel");

  while(true) {
    var_9204619c81224641 = utility::waittill_any_return("machete_attack_target_confirm", "machete_attack_target_cancel", "killstreak_cancel");

    if(var_9204619c81224641 == "killstreak_cancel") {
      killfxontag(utility::getfx("player_machete_marker"), streakinfo.var_e692b107392e27b5, "tag_origin");
      return;
    }

    if(var_9204619c81224641 == "machete_attack_target_confirm") {
      killfxontag(utility::getfx("player_machete_marker"), streakinfo.var_e692b107392e27b5, "tag_origin");
      scripted_widgets::destroy("machete_attack_prompts");
      targetpos = getgroundposition(streakinfo.var_e692b107392e27b5.origin, 5, 100);
      var_f0aeeb3ef674e5ea = streakinfo.var_e692b107392e27b5.origin[2] - 10;
      targetheight = min(targetpos[2], var_f0aeeb3ef674e5ea);
      targetpos = (targetpos[0], targetpos[1], targetheight);
      targetangles = (0, randomint(359), 0);
      streakinfo.var_6e74adebfd673e60 = spawnscriptable(%"sat_ob_machete_attack_target_bossfight", targetpos, targetangles);
      streakinfo.var_6e74adebfd673e60.var_421f978c48dfa61b = 1;

      if(streakinfo.var_6e74adebfd673e60) {
        streakinfo notify(#"machete_attack_succeeded");
        streakinfo.var_e692b107392e27b5 hide();
        namespace_9d8e359c3b1041e5::fadetoblackforplayersharedfunc(self, 1, 0.1);
        utility::delaythread(0.15, &namespace_9d8e359c3b1041e5::fadetoblackforplayersharedfunc, self, 0, 0.35);
        function_bfee43bcb0dcc192(streakinfo.var_6e74adebfd673e60, undefined, undefined, streakinfo);
        utility::waittill_notify_or_timeout_return("machete_impact_end", 5);
        thread function_e0a806397a61ac7(streakinfo);
        namespace_9d8e359c3b1041e5::recordkillstreakendstatssharedfunc(streakinfo);
        streakinfo notify(#"killstreak_finished_with_deploy_weapon");
        return;
      }

      continue;
    }

    if(var_9204619c81224641 == "machete_attack_target_cancel") {
      killfxontag(utility::getfx("player_machete_marker"), streakinfo.var_e692b107392e27b5, "tag_origin");
      streakinfo notify(#"machete_attack_cancelled");
      level thread namespace_9d8e359c3b1041e5::restorekillstreakplayeranglessharedfunc(self);
      thread function_e0a806397a61ac7(streakinfo);
      streakinfo notify(#"killstreak_finished_with_deploy_weapon");
      return;
    }
  }
}

function private function_e0a806397a61ac7(streakinfo, var_52b478ad5a7d8cb4) {
  self endon(#"death_or_disconnect");

  if(self.var_19c98cd868dac75f) {
    return;
  }

  self.var_19c98cd868dac75f = 1;

  if(var_52b478ad5a7d8cb4) {
    streakinfo.owner stoprumble("machete_attack_warning");

    if(streakinfo.machete) {
      streakinfo.machete notify(#"machete_combat_cleanup");
    }
  }

  if(!var_52b478ad5a7d8cb4) {
    self startcameratween(0.35);
  }

  self cameraunlink();
  scripted_widgets::destroy("machete_attack_prompts");

  if(!var_52b478ad5a7d8cb4) {
    wait 0.35;
  }

  self playershow();
  namespace_2e2cfc2d2aa907c8::reset("MacheteAttack");
  val::group_reset("machete_attack_val_group");
  val::reset_all("machete_attack");
  utility::delaythreadendon(!var_52b478ad5a7d8cb4 ? 0.5 : 0, ["death_or_disconnect", "player_enter_machete_attack"], &val::reset_all, "machete_attack_val_delay");
  streakinfo.cament delete();
  streakinfo.var_e692b107392e27b5 delete();
  utility::ent_flag_clear("machete_attack_active");
  self.var_19c98cd868dac75f = undefined;
}

function private function_162074a9f320b0f8(streakinfo) {
  self endon(#"machete_impact");

  while(self && streakinfo.owner && streakinfo.owner getactivexcam()) {
    streakinfo.owner playrumbleonpositionforclient("machete_attack_warning", streakinfo.owner getxcamposition());
    waitframe();
  }
}