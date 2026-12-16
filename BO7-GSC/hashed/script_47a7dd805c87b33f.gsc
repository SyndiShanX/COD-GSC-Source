/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_47a7dd805c87b33f.gsc
**********************************************/

#using script_32d93a194074fa6a;
#using script_5dfa1fb6b030bdcb;
#using scripts\common\utility;

#namespace ftue_utility;

function function_584aa5eac58c2427(wallsarray) {
  if(!isDefined(wallsarray)) {
    return;
  }

  spawnedwalls = [];

  foreach(wall in wallsarray) {
    var_b9ce38f035230c56 = [function_697ff1a2bf53ea4e(wall[0], wall[1], wall[2])];
    direction = anglestoleft(wall[2]);
    directionnormalized = vectorNormalize(direction) * (1, 1, 0);

    switch (wall[0]) {
      case #"hash_3ad7f4106022290a":
        var_495309e66f3f123b = directionnormalized * 192;
        break;
      case #"hash_671771ce3aeca79a":
        var_495309e66f3f123b = directionnormalized * 64;
        break;
      default:
        var_495309e66f3f123b = directionnormalized * 192;
        break;
    }

    for(i = 1; i < wall[3]; i++) {
      var_b9ce38f035230c56[var_b9ce38f035230c56.size] = function_697ff1a2bf53ea4e(wall[0], wall[1] + var_495309e66f3f123b * i, wall[2]);
    }

    spawnedwalls[spawnedwalls.size] = var_b9ce38f035230c56;
  }

  return spawnedwalls;
}

function function_697ff1a2bf53ea4e(scriptable, position, rotation) {
  return spawnscriptable(level.ftuedata.wallsinfo.scriptables[getxhash(scriptable)], position, rotation);
}

function function_661fc16bfca41cf0(wallsarray) {
  foreach(walls in wallsarray) {
    foreach(wall in walls) {
      function_8e53c7d15b63df23(wall);
    }
  }
}

function function_8e53c7d15b63df23(wall) {
  wall.origin = (0, 0, 0);
}

function function_86d7d8bbd737aec5() {
  if(!isDefined(level.ftuedata.levelassets)) {
    return;
  }

  foreach(asset in level.ftuedata.levelassets) {
    spawnscriptable(level.ftuedata.var_d4308de483257c45.scriptables[getxhash(asset[0])], asset[1], asset[2]);
  }
}

function function_ce08af4793216b52(var_c8cb9ed020b00fdb, placemarks, objectivetext) {
  if(placemarks) {
    foreach(enemybot in var_c8cb9ed020b00fdb) {
      level.ftuedata.enemybots[getxhash(enemybot)].botentity function_1a55154eae7e9042(objectivetext);
    }
  }

  var_b32fbabdb018804a = 0;

  while(var_b32fbabdb018804a < var_c8cb9ed020b00fdb.size) {
    foreach(enemybot in var_c8cb9ed020b00fdb) {
      if(isDefined(level.ftuedata.enemybots[getxhash(enemybot)].botentity) && level.ftuedata.enemybots[getxhash(enemybot)].botentity.health <= 0) {
        var_b32fbabdb018804a++;
        ftue_objectives::function_ed97408344737f10(level.ftuedata.enemybots[getxhash(enemybot)].botentity);
        level.ftuedata.enemybots[getxhash(enemybot)] notify(#"death_or_disconnect");
        level.ftuedata.enemybots[getxhash(enemybot)].botentity = undefined;
      }
    }

    waitframe();
  }
}

function function_1a55154eae7e9042(objectivetext) {
  objectivelabel = undefined;
  markeroffset = getdvarint(@ "hash_7e3a7d1b515ef19e", 77);

  if(isDefined(objectivetext)) {
    switch (objectivetext) {
      case #"hash_e810fefe7ef7f725":
        objectivelabel = &"ftue_mobile/shoot_test";
        break;
      case #"hash_f850836c8bee4d31":
        objectivelabel = &"ftue_mobile/shoot_ads_test";
        break;
    }
  }

  ftue_objectives::function_86cc57c1dfabee84(self, objectivelabel, "mgl_ui_icon_ping_tacmap_enemy", markeroffset);
}

function function_6addef97e5a67cc6(position, spawndelay, var_e1a14f9574a702d4) {
  if(!isDefined(level.ftuedata.marksinfo.var_7ae780ad4ab7db45)) {
    return;
  }

  if(isDefined(spawndelay)) {
    wait spawndelay;
  }

  level.ftuedata.var_6a7032dacc0bd099.var_7ae780ad4ab7db45.origin = position + (0, 0, level.ftuedata.var_6a7032dacc0bd099.var_51fa8037e09c45bc);

  if(isDefined(var_e1a14f9574a702d4)) {
    level thread function_71d242c211be3a5e(position, var_e1a14f9574a702d4);
  }
}

function private function_71d242c211be3a5e(position, var_e1a14f9574a702d4) {
  level endon(#"hash_6739e5ea3b57b995");

  while(true) {
    if(distance(level.player.origin, position) < var_e1a14f9574a702d4) {
      function_6addef97e5a67cc6((0, 0, 0));
    } else {
      function_6addef97e5a67cc6(position);
    }

    waitframe();
  }
}

function function_5a362eb348f0d871(triggerorigin, triggerradius, triggerheight, objectivetext, objectiveicon, objectivezoffset) {
  trigger = spawn("trigger_radius", triggerorigin, 0, triggerradius, triggerheight);
  trigger.radius = triggerradius;
  trigger.height = triggerheight;

  if(isDefined(objectivetext) && isDefined(objectiveicon) && isDefined(objectivezoffset)) {
    objectiveid = ftue_objectives::function_518a2916085fd4f8(triggerorigin, objectivetext, objectiveicon, objectivezoffset);
    trigger.objectiveid = objectiveid;
  }

  if(getdvarint(@ "hash_66535d0f1ce2e9ff", 0)) {
    trigger thread function_156fbf6d265b56be();
  }

  return trigger;
}

function private function_156fbf6d265b56be() {
  self endon(#"entitydeleted");

  while(getdvarint(@ "hash_66535d0f1ce2e9ff", 0)) {
    utility::draw_capsule(self.origin, self.radius, self.height, undefined, (1, 0, 0), 0, 1);
    waitframe();
  }
}

function function_9189cec49656cbd5(triggerentity) {
  ftue_objectives::function_ecadaaabe4a83e9b(triggerentity.objectiveid);
  triggerentity delete();
}

function function_640512d17b1bf931(originalstartpoint, originalstartangles) {
  if(isDefined(level.ftuedata.playerstartingposition)) {
    return [level.ftuedata.playerstartingposition, level.ftuedata.var_4dde55a6c96044a3];
  }

  return [originalstartpoint, originalstartangles];
}

function function_dd1f3cc0720fc167(abortcallback) {
  self endon(#"currentContextualTipCompleted");
  self endon(#"hash_90d4c3730ad489c0");
  self endon(#"disconnect");
  self waittill(#"currentContextualTipAborted", reason);

  if(isDefined(abortcallback)) {
    self[[abortcallback]]();
  }

  if(reason != "death") {
    ftue_tip::function_e1b6c8c6f8f3dc45(0, level.ftuedata.var_8e6073bcd0a30366);
  }
}

function function_2623dccd6b2677cc(player, waitingtime, optionalcallback) {
  player endon(#"currentContextualTipCompleted");
  player endon(#"currentContextualTipAborted");
  player endon(#"hash_90d4c3730ad489c0");

  overridetime = getdvarint(@ "hash_2fa12b4488f98d13", 0);

  if(overridetime != 0) {
    waitingtime = overridetime;
  }

  player thread function_dd1f3cc0720fc167(optionalcallback);
  wait waitingtime;
  player notify(#"currentContextualTipAborted");
}

function function_b342342ac1cbac2e(player) {
  player notify(#"hash_90d4c3730ad489c0");
}

function function_843d41bc87b22e7f(shader_name, start_alpha, player) {
  if(isDefined(player)) {
    overlay = newclienthudelem(player);
  } else {
    overlay = newhudelem();
  }

  overlay.x = 0;
  overlay.y = 0;
  overlay setshader(shader_name, 640, 480);
  overlay.alignx = "left";
  overlay.aligny = "top";
  overlay.sort = 1;
  overlay.horzalign = "fullscreen";
  overlay.vertalign = "fullscreen";
  overlay.alpha = start_alpha;
  overlay.foreground = 1;
  return overlay;
}

function spawncamera(pos, angles) {
  cameraent = spawn("script_model", pos);

  if(isDefined(angles)) {
    cameraent.angles = angles;
  }

  cameraent setModel("tag_origin");
  return cameraent;
}

function printtoscreen(message) {
  if(getdvarint(@ "hash_5bcd0aca8a94e5a7", 0) == 0) {
    return;
  }

  if(isDefined(message)) {
    starttime = gettime();

    while(gettime() - starttime <= 2000) {
      printtoscreen2d(10, 200, message, (1, 1, 1), 2);
      waitframe();
    }
  }
}

# /