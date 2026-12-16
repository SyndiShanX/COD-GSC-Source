/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2f47ba4878416d53.gsc
**********************************************/

#using scripts\mp\interaction.gsc;
#using scripts\common\active_env\utility;
#using scripts\common\scriptable;
#using scripts\common\utility;

#namespace sliding_doors;

function autoexec function_4dc62e3a7e511dbc() {
  if(!isDefined(level.sharedfuncs[#"hash_c64b9e01025b34ef"][#"lock"])) {
    utility::registersharedfunc(#"hash_c64b9e01025b34ef", #"lock", &function_26b431be5853c306);
  }

  if(!isDefined(level.sharedfuncs[#"hash_c64b9e01025b34ef"][#"unlock"])) {
    utility::registersharedfunc(#"hash_c64b9e01025b34ef", #"unlock", &function_ecf3b63a71e432d);
  }

  if(!isDefined(level.sharedfuncs[#"hash_c64b9e01025b34ef"][#"force_open"])) {
    utility::registersharedfunc(#"hash_c64b9e01025b34ef", #"force_open", &function_b547c31876d8759a);
  }

  scriptable::scriptable_adddamagedcallback(&door_damage);
  utility::flag_wait("scriptables_ready");
  var_d45df6ca65893c35 = getnoentvolumearray("sliding_door", #script_noteworthy);
  level.var_d94fd043f14f11c9 = [];

  if(var_d45df6ca65893c35.size == 0) {
    return;
  }

  var_d5369bab24281dd8 = getentitylessscriptablearray("sliding_door_scriptable", #script_noteworthy);

  foreach(var_8f6ed79b9d5f1e58 in var_d45df6ca65893c35) {
    var_8f6ed79b9d5f1e58.var_1e0dba55ec4b19c0 = getentitylessscriptablearray(var_8f6ed79b9d5f1e58.target, #targetname);
    var_1e0dba55ec4b19c0 = [];

    if(var_8f6ed79b9d5f1e58.var_1e0dba55ec4b19c0.size > 0) {
      continue;
    }

    foreach(var_3742b492d9fbb6f7 in var_d5369bab24281dd8) {
      if(distancesquared(var_3742b492d9fbb6f7.origin, var_8f6ed79b9d5f1e58.origin) < squared(80)) {
        var_1e0dba55ec4b19c0[var_1e0dba55ec4b19c0.size] = var_3742b492d9fbb6f7;
      }

      var_3742b492d9fbb6f7.trigger = var_8f6ed79b9d5f1e58;
    }

    var_8f6ed79b9d5f1e58.var_1e0dba55ec4b19c0 = var_1e0dba55ec4b19c0;
  }

  foreach(var_8f6ed79b9d5f1e58 in var_d45df6ca65893c35) {
    if(isDefined(var_8f6ed79b9d5f1e58.targetname)) {
      if(!isDefined(level.var_d94fd043f14f11c9[var_8f6ed79b9d5f1e58.targetname])) {
        level.var_d94fd043f14f11c9[var_8f6ed79b9d5f1e58.targetname] = [];
      }

      level.var_d94fd043f14f11c9[var_8f6ed79b9d5f1e58.targetname][level.var_d94fd043f14f11c9[var_8f6ed79b9d5f1e58.targetname].size] = var_8f6ed79b9d5f1e58;
    }
  }

  if(getdvarint(@ "hash_46c249db6bf65fb7", 0)) {
    foreach(var_8f6ed79b9d5f1e58 in var_d45df6ca65893c35) {
      foreach(var_3742b492d9fbb6f7 in var_8f6ed79b9d5f1e58.var_1e0dba55ec4b19c0) {
        var_3742b492d9fbb6f7 setscriptablepartstate(#"door", #"opening");
      }
    }

    return;
  }

  var_1729009e7cfcada = level.mapname;
  var_434a34eafd761003 = [];

  if(var_1729009e7cfcada == "mp_sat_the_forge") {
    var_434a34eafd761003 = [(-1440, 508, 303), (241, 738, 367), (-508, -671, 367), (-185, -1049, 303), (803, 700, 367)];
  } else if(var_1729009e7cfcada == "mp_sat_cortex") {
    var_434a34eafd761003 = [(1520, 256, 111), (1088, -461, 47), (-704, -68, 175)];
  }

  scriptable::scriptable_addnotifycallback("damaged", &function_2bb9d86728b48873);
  scriptable::scriptable_addnotifycallback("open_start", &function_9405a66002601f2c);
  scriptable::scriptable_addnotifycallback("open_done", &function_9405a66002601f2c);
  scriptable::scriptable_addnotifycallback("close_start", &function_9405a66002601f2c);
  scriptable::scriptable_addnotifycallback("close_done", &function_9405a66002601f2c);

  foreach(var_8f6ed79b9d5f1e58 in var_d45df6ca65893c35) {
    foreach(var_a961e0a59428a798 in var_434a34eafd761003) {
      var_cc98f57c9b6b8e9d = var_8f6ed79b9d5f1e58.origin == var_a961e0a59428a798;

      if(var_cc98f57c9b6b8e9d) {
        var_8f6ed79b9d5f1e58.script_parameters = "force_open";

        foreach(var_3742b492d9fbb6f7 in var_8f6ed79b9d5f1e58.var_1e0dba55ec4b19c0) {
          var_3742b492d9fbb6f7 setscriptablepartstate(#"door", #"opening");
        }

        break;
      }
    }

    if(var_8f6ed79b9d5f1e58.script_parameters == "force_open") {
      continue;
    }

    foreach(var_3742b492d9fbb6f7 in var_8f6ed79b9d5f1e58.var_1e0dba55ec4b19c0) {
      var_3742b492d9fbb6f7.var_2a8e42ed430f1185 = getnoentvolumearray(var_3742b492d9fbb6f7.target, #targetname)[0];
      utility::function_9fc28d50a2652cd7(var_3742b492d9fbb6f7.var_2a8e42ed430f1185);
      var_3742b492d9fbb6f7.sliding_door = var_8f6ed79b9d5f1e58;
    }

    if(var_8f6ed79b9d5f1e58.script_parameters) {
      function_5f3c31c343ded7a(var_8f6ed79b9d5f1e58.targetname, var_8f6ed79b9d5f1e58.script_parameters);
    }

    if(getdvarint(@ "hash_bdfa80b372a84b1a", 0)) {
      var_97316acf7c1b3ab9 = spawn("trigger_box", var_8f6ed79b9d5f1e58.origin, 0, (55, 150, 55), (55, 150, 55));

      if(var_8f6ed79b9d5f1e58.var_1e0dba55ec4b19c0.size > 0) {
        var_97316acf7c1b3ab9.angles = var_8f6ed79b9d5f1e58.var_1e0dba55ec4b19c0[0].angles;
      }

      var_97316acf7c1b3ab9 thread function_22b0d22886a21f18(var_8f6ed79b9d5f1e58);
    }

    if(getdvarint(@ "hash_78c682fe0f4ae1c", 0)) {
      if(isDefined(var_97316acf7c1b3ab9)) {
        level thread function_42f67c10a8ad7edf(var_97316acf7c1b3ab9);
      }

      level thread function_42f67c10a8ad7edf(var_8f6ed79b9d5f1e58, (1, 0, 0));
    }

    var_8f6ed79b9d5f1e58 thread function_aa57e4f45391ec56(var_8f6ed79b9d5f1e58.var_1e0dba55ec4b19c0);
  }

  level.var_6f9b9c0f149a3e5b = [];
  var_6f9b9c0f149a3e5b = getentitylessscriptablearray("sliding_door_light", #script_noteworthy);

  foreach(sliding_door_light in var_6f9b9c0f149a3e5b) {
    if(level.var_d94fd043f14f11c9[sliding_door_light.targetname]) {
      if(!level.var_6f9b9c0f149a3e5b[sliding_door_light.targetname]) {
        level.var_6f9b9c0f149a3e5b[sliding_door_light.targetname] = [];
      }

      level.var_6f9b9c0f149a3e5b[sliding_door_light.targetname][level.var_6f9b9c0f149a3e5b[sliding_door_light.targetname].size] = sliding_door_light;
    }
  }

  utility::flag_set("sliding_doors_ready");
}

function private function_5f3c31c343ded7a(targetname, state) {
  switch (state) {
    case #"hash_7dca1839ef64aba2":
      function_26b431be5853c306(targetname);
      return;
    case #"hash_a09b9dbf8f88f4b5":
      function_ecf3b63a71e432d(targetname);
      return;
    case #"hash_43753b487c95ad4d":
      function_b547c31876d8759a(targetname);
      return;
    default:
      return;
  }
}

function private function_26b431be5853c306(targetname) {
  var_cfe2563b182f5891 = level.var_d94fd043f14f11c9[targetname];

  foreach(var_8f6ed79b9d5f1e58 in var_cfe2563b182f5891) {
    var_8f6ed79b9d5f1e58.is_locked = 1;
    function_45fa1c4fc76d14c7(var_8f6ed79b9d5f1e58);

    foreach(var_3742b492d9fbb6f7 in var_8f6ed79b9d5f1e58.var_1e0dba55ec4b19c0) {
      var_3742b492d9fbb6f7 setscriptablepartstate("door", "locked", 0);
      var_3742b492d9fbb6f7 interaction::function_303bcca6287d3d71(&function_d7d6328b415e1ed4);
    }
  }

  function_1dc078bb4c024e35(targetname, 0);
}

function private function_ecf3b63a71e432d(targetname) {
  var_cfe2563b182f5891 = level.var_d94fd043f14f11c9[targetname];

  foreach(var_8f6ed79b9d5f1e58 in var_cfe2563b182f5891) {
    var_8f6ed79b9d5f1e58.is_locked = 0;
    function_6435703353d1ef0d(var_8f6ed79b9d5f1e58);
  }

  function_1dc078bb4c024e35(targetname, 1);
}

function private function_b547c31876d8759a(targetname) {
  utility::flag_wait("sliding_doors_ready");
  function_ecf3b63a71e432d(targetname);
  var_cfe2563b182f5891 = level.var_d94fd043f14f11c9[targetname];

  foreach(var_8f6ed79b9d5f1e58 in var_cfe2563b182f5891) {
    var_8f6ed79b9d5f1e58 notify(#"hash_13d32ec7656b9bf6");
    var_1e0dba55ec4b19c0 = getentitylessscriptablearray(var_8f6ed79b9d5f1e58.target, #targetname);

    foreach(var_3742b492d9fbb6f7 in var_1e0dba55ec4b19c0) {
      var_3742b492d9fbb6f7 setscriptablepartstate("door", "opening");
      utility::function_3fcc72db54ef9ce(var_3742b492d9fbb6f7.var_2a8e42ed430f1185);
    }
  }

  function_1dc078bb4c024e35(targetname, 1);
}

function private function_1dc078bb4c024e35(targetname, var_7daae6e1975aa29b) {
  var_6f9b9c0f149a3e5b = level.var_6f9b9c0f149a3e5b[targetname];

  foreach(sliding_door_light in var_6f9b9c0f149a3e5b) {
    sliding_door_light setscriptablepartstate("base", var_7daae6e1975aa29b ? "unlocked" : "locked");
  }
}

function private function_d7d6328b415e1ed4(scriptable, player) {
  return false;
}

function private function_9405a66002601f2c(e_instance, var_fbe21110104b5926, var_acc7ae5f813fa77e, var_533710b0b76c405a) {
  var_8f6ed79b9d5f1e58 = e_instance.var_8f6ed79b9d5f1e58;

  if(!isDefined(var_8f6ed79b9d5f1e58)) {
    [var_8f6ed79b9d5f1e58] = getnoentvolumearray(e_instance.targetname, #target);
  }

  var_8f6ed79b9d5f1e58 notify(var_fbe21110104b5926);
}

function private function_22b0d22886a21f18(var_8f6ed79b9d5f1e58) {
  level endon(#"game_ended");

  while(true) {
    self waittill(#"trigger", e_ent);

    if(isPlayer(e_ent)) {
      var_8f6ed79b9d5f1e58 notify(#"trigger", e_ent);
    }
  }
}

function private door_damage(einflictor, eattacker, instance, idamage, idflags, smeansofdeath, objweapon, vdir, vpoint, modelindex, partname) {
  if(!instance || !instance.sliding_door) {
    return;
  }

  instance.sliding_door notify(#"trigger", eattacker);
}

function private function_42f67c10a8ad7edf(trigger, var_c9e35826ee79c05c) {
  if(!isDefined(var_c9e35826ee79c05c)) {
    var_c9e35826ee79c05c = undefined;
  }

  level endon(#"game_ended");

  while(true) {
    drawtrigger(trigger, var_c9e35826ee79c05c);
    waitframe();
  }
}

function private function_aa57e4f45391ec56(var_1e0dba55ec4b19c0) {
  level endon(#"game_ended");
  self endon(#"hash_13d32ec7656b9bf6");

  if(!isDefined(level.var_5ac924e35a6a476)) {
    level.var_5ac924e35a6a476 = getdvarfloat(@ "hash_cc46bbc4fd08ba03", 4);
  }

  var_8255db5d59759736 = getdvarint(@ "hash_a02b98503996cbea", 0) == 1;

  if(getmatchrulesdata("commonOption", "forceOpenAutomaticDoors") || var_8255db5d59759736) {
    foreach(var_3742b492d9fbb6f7 in var_1e0dba55ec4b19c0) {
      var_3742b492d9fbb6f7 setscriptablepartstate("door", "opening");
      utility::function_3fcc72db54ef9ce(var_3742b492d9fbb6f7.var_2a8e42ed430f1185);
    }

    return;
  }

  while(true) {
    self waittill(#"trigger", e_ent);

    if(level.var_9832249e364674b6 && !isPlayer(e_ent)) {
      continue;
    }

    if(self.is_locked) {
      continue;
    }

    foreach(var_3742b492d9fbb6f7 in var_1e0dba55ec4b19c0) {
      var_3742b492d9fbb6f7 setscriptablepartstate("door", "opening");
      utility::function_3fcc72db54ef9ce(var_3742b492d9fbb6f7.var_2a8e42ed430f1185);
    }

    self waittill(#"open_done");
    n_delay = level.var_5ac924e35a6a476;

    while(n_delay > 0) {
      var_5a1c0f3d18fe810f = utility::waittill_any_timeout(0.5, "trigger");

      if(var_5a1c0f3d18fe810f == "trigger") {
        n_delay = level.var_5ac924e35a6a476;
        continue;
      }

      n_delay -= 0.5;
    }

    foreach(var_3742b492d9fbb6f7 in var_1e0dba55ec4b19c0) {
      var_3742b492d9fbb6f7 setscriptablepartstate("door", "closing");
      utility::function_3fcc72db54ef9ce(var_3742b492d9fbb6f7.var_2a8e42ed430f1185);
    }
  }
}

function private function_2bb9d86728b48873(e_instance, var_fbe21110104b5926, var_acc7ae5f813fa77e, var_533710b0b76c405a) {
  [var_8f6ed79b9d5f1e58] = getnoentvolumearray(e_instance.targetname, #target);
  var_8f6ed79b9d5f1e58 notify(#"trigger", var_533710b0b76c405a);
  e_instance setscriptablepartstate("damage_listener", "idle");
}

function private function_45fa1c4fc76d14c7(var_8f6ed79b9d5f1e58) {
  if(!var_8f6ed79b9d5f1e58.var_6726103a0285a45b) {
    var_8f6ed79b9d5f1e58.var_6726103a0285a45b = createnavobstaclebybounds(var_8f6ed79b9d5f1e58.origin, var_8f6ed79b9d5f1e58 getboundshalfsize(), var_8f6ed79b9d5f1e58.angles);
  }
}

function private function_6435703353d1ef0d(var_8f6ed79b9d5f1e58) {
  if(var_8f6ed79b9d5f1e58.var_6726103a0285a45b) {
    destroynavobstacle(var_8f6ed79b9d5f1e58.var_6726103a0285a45b);
    var_8f6ed79b9d5f1e58.var_6726103a0285a45b = undefined;
  }
}