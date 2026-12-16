/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1f0925d68f1e342a.gsc
**********************************************/

#using script_208a12cbcccbfa63;
#using script_353e34c229ca1589;
#using scripts\common\active_env\utility;
#using scripts\common\utility;

#namespace namespace_7f4016b1e5df5533;

function function_297c978f34e89546(var_4d6dc349c60b57d1 = 0) {
  level endon(#"game_ended");
  utility::flag_init("moving_platforms_initialized");
  utility::flag_wait("scriptables_ready");
  var_79baeba341c6ec7b = getEntArray("moving_platform", #script_noteworthy);

  foreach(var_d524bbdd7eeebf9e in var_79baeba341c6ec7b) {
    if(getdvarint(@ "hash_c44408646a3564c2", 0)) {
      if(var_d524bbdd7eeebf9e.script_translation_amount == (1, 2, 3)) {
        var_d524bbdd7eeebf9e.script_translation_amount = (22.8, 0, 0);
      }

      if(var_d524bbdd7eeebf9e.script_rotation_amount == (1, 2, 3)) {
        var_d524bbdd7eeebf9e.script_rotation_amount = (22.8, 0, 0);
      }

      if(var_d524bbdd7eeebf9e.script_rotation_speed == (1, 2, 3)) {
        var_d524bbdd7eeebf9e.script_rotation_speed = (22.8, 0, 0);
      }
    }

    function_73aac0c93a513428(var_d524bbdd7eeebf9e);

    if(isDefined(var_d524bbdd7eeebf9e.targetname)) {
      var_d524bbdd7eeebf9e.var_bef131da06a9a52e = [];
      var_d524bbdd7eeebf9e.var_cfee50379361341b = getEntArray(var_d524bbdd7eeebf9e.targetname, #target);
      a_scriptables = getscriptablearray(var_d524bbdd7eeebf9e.targetname, #target);

      if(a_scriptables.size == 0) {
        a_scriptables = getscriptablearray(var_d524bbdd7eeebf9e.targetname, #script_noteworthy);
      }

      var_56836c41cc824aeb = getentitylessscriptablearray(var_d524bbdd7eeebf9e.targetname, #target);
      var_d524bbdd7eeebf9e.a_scriptables = arraycombine(a_scriptables, var_56836c41cc824aeb);
      var_e45ca62c33a8406d = arraycombine(var_d524bbdd7eeebf9e.var_cfee50379361341b, var_d524bbdd7eeebf9e.a_scriptables);

      foreach(var_2d1d4c883906db28 in var_e45ca62c33a8406d) {
        if(isent(var_2d1d4c883906db28)) {
          if(var_2d1d4c883906db28 isscriptable() && issubstr(var_d524bbdd7eeebf9e.script_parameters, "no_linked_scriptables")) {
            function_73aac0c93a513428(var_2d1d4c883906db28);
            continue;
          }

          function_73aac0c93a513428(var_2d1d4c883906db28, var_d524bbdd7eeebf9e);
        }
      }

      if(issubstr(var_d524bbdd7eeebf9e.script_parameters, "link_arcwire")) {
        var_653253f3014b4813 = [];

        foreach(scriptable in var_d524bbdd7eeebf9e.a_scriptables) {
          if(scriptable getscriptablehaspart("button") || issubstr(scriptable.script_parameters, "moving_platform_button")) {
            var_653253f3014b4813[var_653253f3014b4813.size] = scriptable;
          }
        }

        var_d524bbdd7eeebf9e.var_d82656ea8d40c73f = var_653253f3014b4813;
        var_d524bbdd7eeebf9e thread function_6af9e780863f1a09();
      }
    }

    if(var_d524bbdd7eeebf9e.var_d78ee8402fdd6558) {
      var_d524bbdd7eeebf9e.var_4d10215f783a3d91 = utility::getStruct(var_d524bbdd7eeebf9e.target, "targetname");

      if(!isDefined(var_d524bbdd7eeebf9e.var_4d10215f783a3d91)) {
        logstring("Moving platform is set to translate but is not attached to any valid structs");
        continue;
      }

      var_d524bbdd7eeebf9e.var_2257316b641a53c3 = var_d524bbdd7eeebf9e.var_4d10215f783a3d91;
      var_d524bbdd7eeebf9e.var_1c5d1f639385aa8a = 1;
      var_d524bbdd7eeebf9e function_a3b45b9cea6c9739();
      waitframe();
      var_d524bbdd7eeebf9e function_a3b45b9cea6c9739(0);
      var_d524bbdd7eeebf9e function_5aa8703134dee560(var_d524bbdd7eeebf9e.var_4d10215f783a3d91.origin);
      waitframe();
      var_d524bbdd7eeebf9e thread function_95710aa5c905e919(1);
      var_d524bbdd7eeebf9e function_a3b45b9cea6c9739();
      continue;
    }

    if(var_d524bbdd7eeebf9e.var_fcf6651f5d103047) {
      var_d524bbdd7eeebf9e function_a3b45b9cea6c9739();
      waitframe();
      var_d524bbdd7eeebf9e function_a3b45b9cea6c9739(0);
    }
  }

  if(isofflinetoolrun(4)) {
    return;
  }

  foreach(var_d524bbdd7eeebf9e in var_79baeba341c6ec7b) {
    var_d524bbdd7eeebf9e function_905ce0ef40f861fe();
  }

  if(var_4d6dc349c60b57d1 == 0) {
    var_4d6dc349c60b57d1 = getdvarint(@ "hash_d2174dcc7d1a6869", 0);
  }

  if(var_4d6dc349c60b57d1) {
    return;
  }

  foreach(var_d524bbdd7eeebf9e in var_79baeba341c6ec7b) {
    var_d524bbdd7eeebf9e.var_32fb357f1788ddd7 = 0;

    if(!issubstr(var_d524bbdd7eeebf9e.script_parameters, "no_start")) {
      function_5dc510628c277e22(var_d524bbdd7eeebf9e);
    }
  }

  utility::flag_set("moving_platforms_initialized");
}

function function_5dc510628c277e22(e_mover) {
  if(isofflinetoolrun(4)) {
    return;
  }

  if(e_mover.script_noteworthy != "moving_platform") {
    logstring("Calling moving_platform_activate on a non-mover");
    return;
  }

  if(e_mover.var_d78ee8402fdd6558) {
    e_mover thread function_310b6a9e79b584fb();
  }

  if(e_mover.var_fcf6651f5d103047) {
    e_mover function_48533745b6d2ca09();
  }
}

function function_5aa8703134dee560(var_3b79d91bbb07b45) {
  if(self.var_506d5484904ee4b0 == 0) {
    self.origin = var_3b79d91bbb07b45;
  }
}

function function_fc391854ab85ce9a(var_a320ecae04821823) {
  if(self.var_be409590d085d881 == 0) {
    self.angles = var_a320ecae04821823;
  }
}

function function_c7008eecc4f9fc68() {
  if(self.script_noteworthy != "moving_platform") {
    logstring("Entity is not a moving_platform");
    return;
  }

  if(issubstr(self.script_animation_type, "_pause")) {
    return (self.var_32fb357f1788ddd7 != 1);
  }

  if(issubstr(self.script_parameters, "no_start")) {
    return (self.var_32fb357f1788ddd7 != 1);
  }

  return 0;
}

function function_a17fe131b16589bc() {
  if(self.script_noteworthy != "moving_platform") {
    logstring("Entity is not a moving_platform");
    return;
  }

  return self.var_32fb357f1788ddd7;
}

function function_acf461cffd0bd79c() {
  if(!level.var_982d914e4e9905da) {
    var_1534eb4c2eb71098 = [];

    foreach(platform in getEntArray("moving_platform", #script_noteworthy, 1)) {
      var_1534eb4c2eb71098 = arraycombine(var_1534eb4c2eb71098, platform.var_cfee50379361341b);
    }

    level.var_982d914e4e9905da = var_1534eb4c2eb71098;
  }

  return level.var_982d914e4e9905da;
}

function private function_73aac0c93a513428(e_mover, var_8293dcbfaa9d666e = undefined) {
  switch (e_mover.code_classname) {
    case #"hash_342450278210465":
    case #"hash_102733429cf8175d":
    case #"hash_8040aa10d9cac1e8":
    case #"hash_d00e4b22d715f1e5":
      if(isDefined(e_mover.script_noteworthy)) {
        switch (e_mover.script_noteworthy) {
          case #"hash_5189556aab7779fb":
            e_mover function_3f65d11dae09c696(var_8293dcbfaa9d666e);
            break;
          case #"hash_72e46202402b724":
            var_8293dcbfaa9d666e.var_72f92061535b847e = e_mover;
            break;
          case #"hash_400bed0e8e40d537":
            var_8293dcbfaa9d666e.var_86dca9acb681e3b9 = e_mover;
            trigger::makeenterexittrigger(e_mover, &function_a19b17b205fa734f, &function_276dcf2c21b9a36b);
            break;
          case #"hash_be56c51ace81577a":
            e_mover thread function_37b9d9bb44869f92();
            break;
          default:
            break;
        }
      }

      e_mover enablelinkTo();
      break;
    case #"hash_efad986c2d96044e":
      e_mover enablelinkTo();
      break;
    case #"hash_d582c3286e5c390f":
      break;
    case #"hash_6318af6067faf262":
      if(isDefined(e_mover.spawnflags)) {
        if(e_mover.spawnflags > 0) {
          e_mover.var_1c2692052bde8ec1 = (e_mover.spawnflags & 4) > 0 && e_mover function_43cbc762fd86d084();
          e_mover.var_9562e5ab1ca5041b = (e_mover.spawnflags & 1) > 0;
        }
      }

      if(issubstr(e_mover.script_parameters, "custom_unresolved")) {
        e_mover.unresolved_collision_func = &function_eb5313797f153ae7;
      }
    default:
      e_mover forcenetfieldhighlod(1);
      e_mover setmoveroptimized(1);
      e_mover setmoverantilagged(1);
      e_mover markkeyframedmover();

      if(!isDefined(e_mover.script_noteworthy)) {
        e_mover.script_noteworthy = "train_";
      }

      utility::function_68d5b3e37629956a(e_mover);
      var_8eea36d5c48ff4e = e_mover.script_label ?? "defaultmovingplatform";
      e_mover setmovingplatformdef(var_8eea36d5c48ff4e);

      if(!isDefined(e_mover.script_animation_type)) {
        e_mover.script_animation_type = "default";
      }

      break;
  }

  if(isDefined(e_mover.script_translation_amount)) {
    e_mover.var_d78ee8402fdd6558 = 1;
  }

  if(isDefined(e_mover.target)) {
    if(isDefined(utility::getStruct(e_mover.target, "targetname"))) {
      e_mover.var_d78ee8402fdd6558 = 1;
    }
  }

  e_mover.var_fcf6651f5d103047 = isDefined(e_mover.script_rotation_amount);
  e_mover.var_506d5484904ee4b0 = issubstr(e_mover.script_parameters, "dont_translate") ?? 0;
  e_mover.var_be409590d085d881 = issubstr(e_mover.script_parameters, "dont_rotate") ?? 0;
  e_mover.var_75024a4c962bff6 = issubstr(e_mover.script_parameters, "dont_undock") ?? 0;
  e_mover.var_eb84564e35b49310 = issubstr(e_mover.script_parameters, "dont_follow_parent") ?? 0;

  if(issubstr(e_mover.script_parameters, "no_deploy")) {
    e_mover setnodeploy(1);
  }

  if(issubstr(e_mover.script_parameters, "no_solid") ?? 0) {
    e_mover.var_6ba8f9601c0df935 = 1;
    e_mover notsolid();
  }

  e_mover.var_4fe974536c5554f9 = issubstr(e_mover.script_parameters, "train_method");
  e_mover.var_4fe974536c5554f9 = !issubstr(e_mover.script_parameters, "dont_use_train_method");
  e_mover.var_1824f43d89cb041d = issubstr(e_mover.script_parameters, "hide_on_repeat");
  e_mover.var_52a6c3ea196c9357 = issubstr(e_mover.script_parameters, "waittill_matchstart_countdown");

  if(isDefined(var_8293dcbfaa9d666e)) {
    if(e_mover.var_eb84564e35b49310 != 1) {
      e_mover linkTo(var_8293dcbfaa9d666e);
    }

    e_mover.var_8293dcbfaa9d666e = var_8293dcbfaa9d666e;
    e_mover.var_299b3f166eed6b42 = (0, 0, 0);

    if(e_mover.var_1c2692052bde8ec1 == 1) {
      var_8293dcbfaa9d666e.var_bef131da06a9a52e[var_8293dcbfaa9d666e.var_bef131da06a9a52e.size] = e_mover;
    }
  }
}

function private function_8f96975c524664da(var_3a8e480375ff9a9c = undefined, node) {
  var_40726c5330aca026 = self.a_scriptables;

  if(isDefined(node)) {
    var_a6bf7d023596d07c = getscriptablearray(node.target, #script_noteworthy);
    var_70587d32467fc945 = getentitylessscriptablearray(node.target, #targetname);
    var_40726c5330aca026 = arraycombine(self.a_scriptables, var_a6bf7d023596d07c, var_70587d32467fc945);
  }

  foreach(var_e96549b0a78437c0 in var_40726c5330aca026) {
    if(var_e96549b0a78437c0 getscriptablehaspart("moving_platform_anim") && var_e96549b0a78437c0 getscriptableparthasstate("moving_platform_anim", var_3a8e480375ff9a9c)) {
      var_e96549b0a78437c0 setscriptablepartstate("moving_platform_anim", var_3a8e480375ff9a9c);
    }
  }
}

function private function_eb5313797f153ae7(hitent, penetration) {}

function private function_2c609c4cbad28cb5(var_9ea9a8e279fdc278) {
  level endon(#"game_ended");

  if(!isDefined(var_9ea9a8e279fdc278)) {
    logstring("No starting struct");
    return;
  }

  var_87a7d2f7ace0dacf[var_9ea9a8e279fdc278.targetname] = var_9ea9a8e279fdc278;

  for(var_10ffed65d47596bd = var_9ea9a8e279fdc278.targetname; isDefined(var_87a7d2f7ace0dacf[var_10ffed65d47596bd].target); var_10ffed65d47596bd = var_b098b043ee8ee43d.targetname) {
    var_b098b043ee8ee43d = utility::getStruct(var_87a7d2f7ace0dacf[var_10ffed65d47596bd].target, "targetname");

    if(!isDefined(var_b098b043ee8ee43d)) {
      logstring("Invalid target to continue building moving platform track");
      return;
    }

    if(arraycontains(var_87a7d2f7ace0dacf, var_b098b043ee8ee43d)) {
      break;
    }

    var_87a7d2f7ace0dacf[var_b098b043ee8ee43d.targetname] = var_b098b043ee8ee43d;
  }

  return var_87a7d2f7ace0dacf;
}

function private function_3ac34acc20c27f5a() {
  if(!isDefined(self.var_7ff04cf960438230)) {
    self.var_7ff04cf960438230 = issubstr(self.script_parameters, "stop_here");
  }

  if(!isDefined(self.var_e9f2489693e12656)) {
    self.var_e9f2489693e12656 = issubstr(self.script_parameters, "activate_on_move_end");
  }
}

function private function_127f554b17124ed9(name, type) {
  a_structs = utility::getStructArray(name, type);
  var_a6dcc82d816f55bb = a_structs;

  foreach(struct in var_a6dcc82d816f55bb) {
    if(struct.script_noteworthy == "moving_platform") {
      a_structs = arrayremove(a_structs, struct);
      continue;
    }

    struct function_3ac34acc20c27f5a();
  }

  switch (a_structs.size) {
    case 0:
      return;
    case 1:
      return a_structs[0];
  }

  return a_structs[randomintrange(0, a_structs.size)];
}

function private function_310b6a9e79b584fb() {
  level endon(#"game_ended");
  utility::flag_wait("moving_platforms_initialized");

  if(self.var_52a6c3ea196c9357 === 1 && level.prematchperiodend > 0 && game_utility_mp::isfirstround()) {
    level waittill(#"match_start_real_countdown");
  }

  self notify(#"move_started");
  var_dcc20d8cba0de47d = self.script_translation_amount ?? (100, 0, 0);
  self.var_32fb357f1788ddd7 = 1;
  thread function_ce0e89c223b38ef5(self.script_soundalias);
  thread function_95710aa5c905e919();
  self.var_2257316b641a53c3 function_3ac34acc20c27f5a();

  if(self.var_2257316b641a53c3.var_e9f2489693e12656 == 0) {
    function_88916c49c51b12c3(self.var_2257316b641a53c3);
  }

  if(self.script_delay > 0) {
    wait self.script_delay;
  }

  function_a3b45b9cea6c9739(0);
  function_fc2c079e0dfce5cb();
  function_8f96975c524664da("move_started");

  while(self.var_32fb357f1788ddd7) {
    n_move_time = (3, 0, 0);
    var_96d56dbea021815c = undefined;

    if(self.var_1c5d1f639385aa8a && isDefined(self.var_2257316b641a53c3.target)) {
      var_96d56dbea021815c = self.var_2257316b641a53c3.target;
    } else if(self.var_1c5d1f639385aa8a == 0 && isDefined(self.var_2257316b641a53c3.targetname)) {
      var_dc869111caef831f = function_127f554b17124ed9(self.var_2257316b641a53c3.targetname, "target");
      var_96d56dbea021815c = var_dc869111caef831f.targetname;
    }

    var_6a080d2f4d4833b1 = undefined;

    if(isDefined(var_96d56dbea021815c)) {
      var_6a080d2f4d4833b1 = function_127f554b17124ed9(var_96d56dbea021815c, "targetname");
    }

    if(isDefined(var_6a080d2f4d4833b1) && self.var_7ff04cf960438230 != 1) {
      if(isDefined(var_6a080d2f4d4833b1.script_translation_amount)) {
        self.script_translation_amount = var_6a080d2f4d4833b1.script_translation_amount;
        var_dcc20d8cba0de47d = var_6a080d2f4d4833b1.script_translation_amount;
      }

      if(isDefined(var_6a080d2f4d4833b1.script_translation_time)) {
        n_move_time = var_6a080d2f4d4833b1.script_translation_time;
      } else if(isDefined(var_dcc20d8cba0de47d)) {
        n_move_time = (distance(var_6a080d2f4d4833b1.origin, self.origin) / var_dcc20d8cba0de47d[0], var_dcc20d8cba0de47d[1], var_dcc20d8cba0de47d[2]);

        if(n_move_time[0] < n_move_time[1] + n_move_time[2]) {
          logstring("<dev string:x24>" + var_6a080d2f4d4833b1.name + "<dev string:x2a>");

          var_ef38855c697f5a0 = n_move_time[0] * 0.5;
          n_move_time = (n_move_time[0], var_ef38855c697f5a0, var_ef38855c697f5a0);
        }
      }

      if(isDefined(var_6a080d2f4d4833b1.script_string)) {
        self notify(var_6a080d2f4d4833b1.script_string);
      }

      if(isDefined(var_6a080d2f4d4833b1.script_delay)) {
        if(var_6a080d2f4d4833b1.script_delay > 0) {
          wait var_6a080d2f4d4833b1.script_delay;
        }
      }

      if(isDefined(var_6a080d2f4d4833b1.script_start_state)) {
        function_8f96975c524664da(var_6a080d2f4d4833b1.script_start_state, var_6a080d2f4d4833b1);
      }

      if(var_6a080d2f4d4833b1.script_wait > 0) {
        wait var_6a080d2f4d4833b1.script_wait;
      }

      if(n_move_time[0] > 0) {
        if(self.var_506d5484904ee4b0 == 0) {
          if(self.var_4fe974536c5554f9 == 0) {
            self moveTo(var_6a080d2f4d4833b1.origin, n_move_time[0], n_move_time[1], n_move_time[2]);
          } else {
            thread utility::function_a2927c1bbf44f0c8(var_6a080d2f4d4833b1.origin, n_move_time[0], n_move_time[1], n_move_time[2]);
          }
        }

        if(self.var_be409590d085d881 == 0) {
          if(!self.var_fcf6651f5d103047) {
            if(isDefined(self.var_2257316b641a53c3.script_rotation_amount) && isDefined(var_6a080d2f4d4833b1.script_rotation_amount)) {
              self rotateby(self.var_2257316b641a53c3.script_rotation_amount - var_6a080d2f4d4833b1.script_rotation_amount, n_move_time[0], n_move_time[1], n_move_time[2]);
            } else if(isDefined(var_6a080d2f4d4833b1.angles)) {
              self rotateTo(var_6a080d2f4d4833b1.angles, n_move_time[0], n_move_time[1], n_move_time[2]);
            }
          }
        }

        wait n_move_time[0];

        if(var_6a080d2f4d4833b1.script_delay_post > 0) {
          wait var_6a080d2f4d4833b1.script_delay_post;
        }

        self notify(#"hash_3292de529f270916");
        function_5aa8703134dee560(var_6a080d2f4d4833b1.origin);
      }

      if(var_6a080d2f4d4833b1.var_e9f2489693e12656 == 0) {
        function_88916c49c51b12c3(var_6a080d2f4d4833b1);
      }

      self.var_7ff04cf960438230 = var_6a080d2f4d4833b1.var_7ff04cf960438230;
      self.var_2257316b641a53c3 = var_6a080d2f4d4833b1;
      continue;
    }

    self.var_7ff04cf960438230 = 0;

    switch (self.script_animation_type) {
      case #"hash_924bab4626a58894":
        self.var_32fb357f1788ddd7 = 0;
      case #"hash_6d4d432c60462639":
      case #"hash_cb20eda5e00181ef":
        self.var_1c5d1f639385aa8a = !self.var_1c5d1f639385aa8a;
        waitframe();
        break;
      case #"hash_5a5258bc356b0b1d":
        self.var_32fb357f1788ddd7 = 0;
      case #"hash_95a3137e230e34e8":
        function_11344aca26a33e11(0);

        if(isDefined(self.var_4d10215f783a3d91)) {
          function_5aa8703134dee560(self.var_4d10215f783a3d91.origin);

          if(isDefined(self.var_4d10215f783a3d91.script_rotation_amount)) {
            function_fc391854ab85ce9a(self.var_4d10215f783a3d91.script_rotation_amount);
          } else if(isDefined(self.var_4d10215f783a3d91.angles)) {
            function_fc391854ab85ce9a(self.var_4d10215f783a3d91.angles);
          }
        }

        self.var_2257316b641a53c3 = self.var_4d10215f783a3d91;
        waitframe();
        function_11344aca26a33e11(1);
        break;
      default:
        self.var_32fb357f1788ddd7 = 0;
        waitframe();
        break;
    }
  }

  if(self.var_2257316b641a53c3.var_e9f2489693e12656 == 1) {
    function_88916c49c51b12c3(self.var_2257316b641a53c3);
  }

  function_a3b45b9cea6c9739();
  waitframe();
  function_8f96975c524664da("move_ended");
  self notify(#"move_ended");
  thread function_95710aa5c905e919(1);
  function_ad1c0b3b61523b63(self.var_2257316b641a53c3.script_start_state);
}

function private function_4dda8794570e52a7(var_5990ce3727e634d1) {
  var_43dca437f86f233e = getEntArray(var_5990ce3727e634d1.target, #targetname);

  if(isDefined(var_5990ce3727e634d1.target2)) {
    var_5db43e5842ec611f = getEntArray(var_5990ce3727e634d1.target2, #targetname);
    var_43dca437f86f233e = arraycombine(var_43dca437f86f233e, var_5db43e5842ec611f);
  }

  var_52febfb12401d085 = var_43dca437f86f233e;

  foreach(struct in var_52febfb12401d085) {
    if(struct.script_noteworthy != "moving_platform") {
      var_43dca437f86f233e = arrayremove(var_43dca437f86f233e, struct);
    }
  }

  if(var_43dca437f86f233e.size > 0) {
    return var_43dca437f86f233e;
  }

  return [];
}

function private function_88916c49c51b12c3(var_f9af5886dd8b5910) {
  if(!isDefined(var_f9af5886dd8b5910)) {
    logstring("undefined struct");
    return;
  }

  if(!isDefined(var_f9af5886dd8b5910.var_43dca437f86f233e)) {
    var_f9af5886dd8b5910.var_43dca437f86f233e = function_4dda8794570e52a7(var_f9af5886dd8b5910);
  }

  foreach(e_mover in var_f9af5886dd8b5910.var_43dca437f86f233e) {
    function_5dc510628c277e22(e_mover);
  }
}

function private function_ce0e89c223b38ef5(var_c54aca63c2414d83) {
  level endon(#"game_ended");
  self endon(#"move_ended");
  self endon(#"death_or_disconnect");

  if(!isDefined(var_c54aca63c2414d83)) {
    return;
  }

  if(!soundexists(var_c54aca63c2414d83)) {
    return;
  }

  var_520303cc736f6f2d = lookupsoundlength(var_c54aca63c2414d83) / 1000;
  var_520303cc736f6f2d -= 1;

  while(true) {
    self playsoundonmovingent(var_c54aca63c2414d83);
    wait var_520303cc736f6f2d;
  }
}

function private function_11344aca26a33e11(var_c91f26ce3738add1 = 1) {
  var_960996f704772d98 = [];
  var_960996f704772d98 = arraycombine(self.var_cfee50379361341b, self.a_scriptables);
  var_960996f704772d98[var_960996f704772d98.size] = self;

  foreach(var_95d10ede58dacdce in var_960996f704772d98) {
    if(!var_95d10ede58dacdce.var_1824f43d89cb041d) {
      continue;
    }

    switch (var_95d10ede58dacdce.code_classname) {
      case #"hash_3872eb7d97592cac":
      case #"hash_6318af6067faf262":
        if(!var_c91f26ce3738add1) {
          var_95d10ede58dacdce hide();
          var_95d10ede58dacdce notsolid();
        } else if(var_c91f26ce3738add1) {
          var_95d10ede58dacdce show();

          if(self.var_6ba8f9601c0df935 != 1) {
            var_95d10ede58dacdce solid();
          }
        }

        break;
      case #"hash_d5db7a2cf51228e4":
        if(!var_c91f26ce3738add1) {
          var_95d10ede58dacdce hide();
        } else if(var_c91f26ce3738add1) {
          var_95d10ede58dacdce show();
        }

        break;
      default:
        break;
    }
  }
}

function private function_48533745b6d2ca09() {
  switch (self.script_animation_type) {
    case #"hash_e2c1aa5e565a538f":
      thread function_8a142ef80d25c294();
      break;
    case #"hash_7bbd660a0ef1a992":
      thread function_8a142ef80d25c294(1);
      break;
    case #"hash_96e0eede98a01485":
      thread function_8a142ef80d25c294(0, 1);
      break;
    case #"hash_dac7d62cc377c033":
    default:
      self rotatevelocity(self.script_rotation_amount, 999999);
      thread function_95710aa5c905e919();
      break;
  }
}

function private function_8a142ef80d25c294(var_9a5a21edcf49b613 = 0, var_fa076175b0704894 = 0) {
  level endon(#"game_ended");
  utility::flag_wait("moving_platforms_initialized");
  var_7ef15048590c2cd2 = 1;

  while(true) {
    if(self.script_wait > 0) {
      wait self.script_wait;
    }

    if(self.var_8293dcbfaa9d666e.var_fcf6651f5d103047 || self.var_8293dcbfaa9d666e.var_d78ee8402fdd6558) {
      var_27d80119963bf9b3 = angleclamp(self.angles);
      self function_3c97e081f6ee49ef(var_27d80119963bf9b3);
      self function_f137e973856d34d9(self.script_rotation_amount * var_7ef15048590c2cd2, self.script_rotation_speed[0], self.script_rotation_speed[1], self.script_rotation_speed[2]);
    } else {
      self rotateby(self.script_rotation_amount * var_7ef15048590c2cd2, self.script_rotation_speed[0], self.script_rotation_speed[1], self.script_rotation_speed[2]);
    }

    thread function_95710aa5c905e919();
    wait self.script_rotation_speed[0];
    self notify(#"move_ended");

    if(var_fa076175b0704894) {
      return;
    }

    if(var_9a5a21edcf49b613) {
      var_7ef15048590c2cd2 *= -1;
    }
  }
}

function private function_a19b17b205fa734f(var_fd3a9f9e9a2a06c2, trigger) {}

function private function_276dcf2c21b9a36b(var_fd3a9f9e9a2a06c2, trigger) {
  if(isPlayer(var_fd3a9f9e9a2a06c2) && isalive(var_fd3a9f9e9a2a06c2)) {
    var_fd3a9f9e9a2a06c2 function_a4a572d8d09b0f46();
  }
}

function private function_37b9d9bb44869f92() {
  level endon(#"game_ended");

  while(true) {
    foreach(e_player in level.players) {
      if(e_player istouching(self)) {
        if(isDefined(self.var_8293dcbfaa9d666e)) {
          if(self.var_8293dcbfaa9d666e function_a17fe131b16589bc() === 0) {
            function_5dc510628c277e22(self.var_8293dcbfaa9d666e);
          }
        }
      }
    }

    waitframe();
  }
}

function private function_6af9e780863f1a09() {
  level endon(#"game_ended");

  while(true) {
    self waittill(#"activate", e_instance);

    if(isDefined(e_instance.entity)) {
      if(!arraycontains(self.var_d82656ea8d40c73f, e_instance.entity)) {
        continue;
      }
    } else if(!arraycontains(self.var_d82656ea8d40c73f, e_instance)) {
      continue;
    }

    if(function_c7008eecc4f9fc68()) {
      foreach(var_36d64ceab63d67e in self.var_d82656ea8d40c73f) {
        var_36d64ceab63d67e setscriptablepartstate("arcwire_transmitter", "activate");
      }

      function_5dc510628c277e22(self);
      self waittill(#"move_ended");

      foreach(var_36d64ceab63d67e in self.var_d82656ea8d40c73f) {
        var_36d64ceab63d67e setscriptablepartstate("arcwire_transmitter", "standby");
      }
    }
  }
}

function private function_3f65d11dae09c696(var_8293dcbfaa9d666e) {
  utility::function_9fc28d50a2652cd7(self);
  self.var_23b325d4e5137590 = issubstr(self.script_parameters, "crush_on_notify");
  var_8293dcbfaa9d666e.var_2a8e42ed430f1185 = self;
  var_a24255d3bf12b5b3 = getEntArray(self.targetname, #script_noteworthy);

  foreach(var_7c8434f34acba029 in var_a24255d3bf12b5b3) {
    if(var_7c8434f34acba029.targetname == "crush_zone") {
      utility::function_9fc28d50a2652cd7(var_7c8434f34acba029);

      if(self.var_23b325d4e5137590) {
        var_d2209324ad1fc8d4 = self.script_notify_start ?? "move_started";
        var_82150c5600f4ef50 = self.script_notify_stop ?? "move_ended";
        var_7c8434f34acba029 thread crush_on_notify(var_8293dcbfaa9d666e, var_d2209324ad1fc8d4, var_82150c5600f4ef50);
        continue;
      }

      var_7c8434f34acba029 thread utility::function_6949f16f10cfdbee(self);
    }
  }
}

function private crush_on_notify(var_d524bbdd7eeebf9e, var_ab0a81ff190128a2, var_e1fbbd20ae152211) {
  level endon(#"game_ended");

  while(true) {
    var_d524bbdd7eeebf9e waittill(var_ab0a81ff190128a2);
    thread utility::function_6949f16f10cfdbee(var_d524bbdd7eeebf9e.var_2a8e42ed430f1185);
    var_d524bbdd7eeebf9e.var_2a8e42ed430f1185 thread utility::function_6949f16f10cfdbee(self);
    var_d524bbdd7eeebf9e waittill(var_e1fbbd20ae152211);
    thread utility::function_9074f7fdf422f8e5();
    var_d524bbdd7eeebf9e.var_2a8e42ed430f1185 thread utility::function_9074f7fdf422f8e5();
  }
}

function private function_a3b45b9cea6c9739(var_19f3679eca6c36ca = 1) {
  if(self.var_75024a4c962bff6 && var_19f3679eca6c36ca === 0) {
    return;
  }

  if(self.var_1c2692052bde8ec1 == 1) {
    if(var_19f3679eca6c36ca) {
      self dockmovingplatform(undefined);
    } else {
      self undockmovingplatform();
    }
  }

  foreach(var_638e726058526a61 in self.var_bef131da06a9a52e) {
    if(var_638e726058526a61.var_1c2692052bde8ec1 == 1) {
      if(var_19f3679eca6c36ca) {
        var_638e726058526a61 dockmovingplatform(undefined);
        continue;
      }

      var_638e726058526a61 undockmovingplatform();
    }
  }
}

function private function_95710aa5c905e919(var_c6ac3e4a2c12dcda = 0) {
  level endon(#"game_ended");
  self endon(#"move_ended");

  while(true) {
    var_f09ca8837ccbd220 = 0;

    if(self.var_9562e5ab1ca5041b) {
      updatenavobstaclebyent(self);
      var_f09ca8837ccbd220 = 1;
    }

    if(isDefined(self.var_cfee50379361341b)) {
      foreach(var_2d1d4c883906db28 in self.var_cfee50379361341b) {
        if(var_2d1d4c883906db28.var_9562e5ab1ca5041b) {
          updatenavobstaclebyent(var_2d1d4c883906db28);
          var_f09ca8837ccbd220 = 1;
          waitframe();
        }
      }
    }

    if(var_f09ca8837ccbd220 == 0 || var_c6ac3e4a2c12dcda) {
      return;
    }

    wait 0.25;
  }
}

function private function_905ce0ef40f861fe() {
  var_649bd7a692215a5 = getnodearray(self.targetname, #script_noteworthy);
  self.var_649bd7a692215a5 = var_649bd7a692215a5;

  if(self.var_649bd7a692215a5.size > 0) {
    self.var_37ab0d1f64aeef32 = 1;

    foreach(var_13014eb15fe5b5c in self.var_649bd7a692215a5) {
      if(var_13014eb15fe5b5c.script_label === "moving_platform_navlink") {
        var_13014eb15fe5b5c.var_838768d0a007b57e = getnode(var_13014eb15fe5b5c.target, #targetname);

        if(isDefined(self.var_4d10215f783a3d91.script_start_state) && isDefined(var_13014eb15fe5b5c.script_start_state)) {
          if(self.var_4d10215f783a3d91.script_start_state != var_13014eb15fe5b5c.script_start_state) {
            continue;
          }
        }

        function_81791428bfb178c3(var_13014eb15fe5b5c);
      }
    }
  }
}

function private function_ad1c0b3b61523b63(var_e05fb90ee8210c5 = undefined) {
  foreach(var_13014eb15fe5b5c in self.var_649bd7a692215a5) {
    if(!isDefined(var_13014eb15fe5b5c.script_start_state) || var_13014eb15fe5b5c.script_start_state === var_e05fb90ee8210c5) {
      function_81791428bfb178c3(var_13014eb15fe5b5c);
    }
  }
}

function private function_81791428bfb178c3(var_13014eb15fe5b5c) {
  createnavlink(var_13014eb15fe5b5c.target, var_13014eb15fe5b5c.origin, var_13014eb15fe5b5c.var_838768d0a007b57e.origin, var_13014eb15fe5b5c);
}

function private function_fc2c079e0dfce5cb() {
  foreach(var_13014eb15fe5b5c in self.var_649bd7a692215a5) {
    destroynavlink(var_13014eb15fe5b5c);
  }
}