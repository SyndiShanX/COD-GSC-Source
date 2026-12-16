/********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\trigger_group.gsc
********************************************/

#using script_208a12cbcccbfa63;
#using scripts\common\system;
#using scripts\common\utility;

#namespace trigger_group;

function private autoexec function_7ccdb82a7dde8fc() {
  system::register(#"trigger_group", undefined, undefined, &function_7772abdca2d7c70b);
}

function private function_7772abdca2d7c70b() {
  println("<dev string:x24>" + "<dev string:x37>");
  structs = utility::getStructArray("trigger_group", "targetname");
  structs = arraycombine(structs, getEntArray("trigger_group", #targetname));
  println("<dev string:x24>" + structs.size + "<dev string:x53>");

  foreach(struct in structs) {
    triggers = utility::getStructArray(struct.trigger_group, "targetname");
    triggers = arraycombine(triggers, getEntArray(struct.trigger_group, #targetname));
    create(struct.name, triggers, struct.origin, struct.angles);
  }

  utility::flag_set("trigger_group_init");
}

function create(ref, triggers, origin, angles) {
  var_a374d74390be2f16 = !isxhash(ref) ? getxhash(ref) : ref;

  if(triggers.size < 2) {
    println("<dev string:x24>" + "<dev string:x69>" + var_a374d74390be2f16 + "<dev string:xa7>");
    return;
  }

  if(isDefined(level.var_b644d099faa3dc3[var_a374d74390be2f16])) {
    println("<dev string:x24>" + "<dev string:xa9>" + var_a374d74390be2f16 + "<dev string:xa7>");
    return;
  }

  trigger_group = {};
  trigger_group.origin = origin;
  trigger_group.angles = angles;
  trigger_group.var_a374d74390be2f16 = var_a374d74390be2f16;
  trigger_group.triggers = triggers;

  foreach(trigger in triggers) {
    trigger.trigger_group = trigger_group;
  }

  if(!isDefined(level.var_b644d099faa3dc3)) {
    level.var_b644d099faa3dc3 = [];
  }

  level.var_b644d099faa3dc3[var_a374d74390be2f16] = trigger_group;

  level thread function_39873110dbaf0e30();

  println("<dev string:x24>" + "<dev string:xc8>" + var_a374d74390be2f16 + "<dev string:xa7>");
  return trigger_group;
}

function get(ref) {
  var_a374d74390be2f16 = !isxhash(ref) ? getxhash(ref) : ref;
  return level.var_b644d099faa3dc3[var_a374d74390be2f16];
}

function function_b4a17f13b04007a6(trigger_group) {
  return trigger_group.triggers;
}

function function_1535dbac7898bb9(object) {
  return isDefined(object.var_a374d74390be2f16) && isDefined(get(object.var_a374d74390be2f16));
}

function is_touching(trigger_group, ent) {
  foreach(trigger in trigger_group.triggers) {
    if(ent istouching(trigger)) {
      return true;
    }
  }

  return false;
}

function function_6bc607e6928aa098(trigger_group, point) {
  foreach(trigger in trigger_group.triggers) {
    if(ispointinvolume(point, trigger)) {
      return true;
    }
  }

  return false;
}

function enable(trigger_group) {
  foreach(trigger in trigger_group.triggers) {
    trigger utility::trigger_on();
  }

  println("<dev string:x24>" + "<dev string:xe0>" + trigger_group.var_a374d74390be2f16 + "<dev string:xa7>");
}

function disable(trigger_group) {
  foreach(trigger in trigger_group.triggers) {
    trigger utility::trigger_off();
  }

  println("<dev string:x24>" + "<dev string:xf8>" + trigger_group.var_a374d74390be2f16 + "<dev string:xa7>");
}

function function_4c118923f00e41e6(trigger_group, origin) {
  foreach(trigger in trigger_group.triggers) {
    var_31ce0e5f4372e7b8 = trigger.origin - trigger_group.origin;
    trigger.origin = origin + var_31ce0e5f4372e7b8;
  }

  trigger_group.origin = origin;
}

function function_37f390027536269c(trigger_group, angles) {
  foreach(trigger in trigger_group.triggers) {
    var_53f9b12fa8ce1fd2 = combineanglesinverted(trigger_group.angles, trigger.angles);
    trigger.angles = combineangles(angles, var_53f9b12fa8ce1fd2);
    var_31ce0e5f4372e7b8 = rotatevectorinverted(trigger.origin - trigger_group.origin, trigger_group.angles);
    trigger.origin = trigger_group.origin + rotatevector(var_31ce0e5f4372e7b8, angles);
  }

  trigger_group.angles = angles;
}

function function_b130b2b8d424652d(trigger_group, var_86fa8788e3a28e9, var_2c2019fd5c25a147, filter_func, payload, var_333384ff46564ab3) {
  if(isDefined(trigger_group.var_76ce7c1553010c61)) {
    println("<dev string:x24>" + "<dev string:x111>" + trigger_group.var_a374d74390be2f16 + "<dev string:xa7>");
    return;
  }

  foreach(trigger in trigger_group.triggers) {
    trigger trigger::makeenterexittrigger(trigger, &function_c6949dbf9e6ef50d, &function_ea3f0ae966510d63, undefined, undefined, filter_func, payload, var_333384ff46564ab3);
  }

  var_76ce7c1553010c61 = {};
  var_76ce7c1553010c61.var_86fa8788e3a28e9 = var_86fa8788e3a28e9;
  var_76ce7c1553010c61.var_2c2019fd5c25a147 = var_2c2019fd5c25a147;
  var_76ce7c1553010c61.ents = [];
  trigger_group.var_76ce7c1553010c61 = var_76ce7c1553010c61;
}

function function_29686027a52afd93(trigger_group) {
  if(isDefined(trigger_group.var_76ce7c1553010c61)) {
    println("<dev string:x24>" + "<dev string:x14d>" + trigger_group.var_a374d74390be2f16 + "<dev string:xa7>");
    return;
  }

  foreach(trigger in trigger_group.triggers) {
    trigger thread trigger::function_29686027a52afd93(trigger, 1);
  }

  while(trigger_group.var_76ce7c1553010c61.ents.size > 0) {
    trigger_group waittill(#"hash_7bdb6fd6555909f8");
  }

  trigger_group.var_76ce7c1553010c61 = undefined;
}

function private function_c6949dbf9e6ef50d(ent, trigger, payload) {
  trigger_group = trigger.trigger_group;
  var_76ce7c1553010c61 = trigger_group.var_76ce7c1553010c61;
  entid = ent getentitynumber();

  if(var_76ce7c1553010c61.ents[entid]) {
    var_76ce7c1553010c61.ents[entid]++;
    return;
  }

  println("<dev string:x24>" + "<dev string:x185>" + trigger_group.var_a374d74390be2f16 + "<dev string:xa7>");
  var_76ce7c1553010c61.ents[entid] = 1;

  if(isDefined(var_76ce7c1553010c61.var_86fa8788e3a28e9)) {
    profilestart();
    [[var_76ce7c1553010c61.var_86fa8788e3a28e9]](ent, trigger, payload);
    profilestop();
  }

  trigger_group notify(#"hash_f4ea748655d8f66e");
}

function private function_ea3f0ae966510d63(ent, trigger, payload) {
  trigger_group = trigger.trigger_group;
  var_76ce7c1553010c61 = trigger_group.var_76ce7c1553010c61;
  entid = ent getentitynumber();
  var_76ce7c1553010c61.ents[entid]--;

  if(var_76ce7c1553010c61.ents[entid] > 0) {
    return;
  }

  println("<dev string:x24>" + "<dev string:x19d>" + trigger_group.var_a374d74390be2f16 + "<dev string:xa7>");
  var_76ce7c1553010c61.ents[entid] = undefined;

  if(isDefined(var_76ce7c1553010c61.var_2c2019fd5c25a147)) {
    profilestart();
    [[var_76ce7c1553010c61.var_2c2019fd5c25a147]](ent, trigger, payload);
    profilestop();
  }

  trigger_group notify(#"hash_7bdb6fd6555909f8");
}

function private function_39873110dbaf0e30() {
  self notify(#"hash_40027d5bd58c7721");
  self endon(#"hash_40027d5bd58c7721");
  level endon(#"game_ended");
  setdvarifuninitialized(@ "hash_f45033f07d01a9ef", 0);

  while(true) {
    waitframe();

    if(getdvarint(@ "hash_f45033f07d01a9ef", 0) == 0) {
      continue;
    }

    foreach(trigger_group in level.var_b644d099faa3dc3) {
      print3d(trigger_group.origin, trigger_group.var_a374d74390be2f16, (0.3, 0.3, 0.8), 1, 1, 1, 1);

      foreach(trigger in trigger_group.triggers) {
        if(isent(trigger)) {
          drawentitybounds(trigger, (0.6, 0.6, 0.8), 0, 1);
        } else if(isDefined(trigger.radius)) {
          up = anglestoup(trigger.angles);
          end = trigger.origin + up * trigger.height;
          cylinder(trigger.origin, end, trigger.radius, (0.6, 0.6, 0.8), 0, 1);
        } else {
          dimensions = trigger.size_min + trigger.size_max;
          orientedbox(trigger.origin, dimensions, trigger.angles, (0.6, 0.6, 0.8), 0, 1);
        }

        line(trigger_group.origin, trigger.origin, (0.3, 0.3, 0.8), 1, 0, 1);
      }
    }
  }
}

# /