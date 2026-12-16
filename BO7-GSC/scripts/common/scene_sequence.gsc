/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\scene_sequence.gsc
*********************************************/

#using scripts\common\scene;
#using scripts\common\utility;

#namespace scene_sequence;

function function_81dc64d19f4ec5c9() {}

function scene_sequence_play(existingentities, sequencename, defaultscenename) {
  seqroot = self;

  var_60b1997e773d6932 = [];
  sequencebundle = getscriptbundle("sequencescriptbundle:" + sequencename);
  seqroot.scenesequence = spawnStruct();
  seqroot.scenesequence.sequencename = sequencename;
  seqroot.scenesequence.sequencebundle = sequencebundle;
  seqroot.existingentities = existingentities;
  seqroot.scenesequence.nodes = [];
  seqroot.scenesequence.scenestructs = [];
  seqroot.scenesequence.running = [];
  startnode = undefined;
  defaultshotnames = undefined;

  foreach(scenenode in sequencebundle.sequencenodes) {
    seqroot.scenesequence.nodes[scenenode.name] = scenenode;

    if(scenenode.var_901b3984e940f748 && !isDefined(startnode)) {
      startnode = scenenode;
    }

    if(!isDefined(scenenode.scene)) {
      if(isDefined(defaultscenename)) {
        scenenode.scene = defaultscenename;

        if(!isDefined(defaultshotnames)) {
          defaultscenebundle = getscriptbundle("scenescriptbundle:" + scenenode.scene);
          defaultshotnames = defaultscenebundle scene::function_837e044d37c5d180();
        }

        if(!isDefined(var_60b1997e773d6932[scenenode.scene]) && arraycontains(defaultshotnames, scenenode.shot)) {
          var_60b1997e773d6932[scenenode.scene] = scenenode.scene;
        }
      }

      continue;
    }

    if(isDefined(scenenode.scene) && !isDefined(var_60b1997e773d6932[scenenode.scene])) {
      var_60b1997e773d6932[scenenode.scene] = scenenode.scene;
    }
  }

  foreach(scenename in var_60b1997e773d6932) {
    existingstructindex = -1;

    if(isDefined(level.var_18c87c2c4c3b0a2d)) {
      for(i = 0; i < level.var_18c87c2c4c3b0a2d.size; i++) {
        if(level.var_18c87c2c4c3b0a2d[i] == scenename) {
          existingstructindex = i;
          break;
        }
      }
    }

    if(existingstructindex >= 0) {
      seqroot.scenesequence.scenestructs[scenename] = level.var_8b929db1c0421d07[existingstructindex];
      continue;
    }

    seqroot.scenesequence.scenestructs[scenename] = spawnStruct();
    seqroot.scenesequence.scenestructs[scenename].origin = seqroot.origin;
    seqroot.scenesequence.scenestructs[scenename].angles = seqroot.angles;
  }

  thread start_sequence(startnode);
}

function private start_sequence(startnode) {
  seqroot = self;
  seqroot thread function_9ff16bd01aab6805(startnode);
  seqroot waittill(#"hash_a267cb8743f6c173");
}

function private play_node(scenestruct, shot, scene, existingentities, earlyexitconditions) {
  foreach(conditionname in earlyexitconditions) {
    self endon(conditionname);
  }

  scene::play(existingentities, shot, scene);
  scenestruct notify("Complete" + shot);
}

function private function_9ff16bd01aab6805(currentnode) {
  seqroot = self;
  scenestruct = seqroot.scenesequence.scenestructs[currentnode.scene];
  seqroot.scenesequence.running[currentnode.scene + "-" + currentnode.shot] = scenestruct;
  var_4e7576f5b4b3ec2e = [];
  var_a4022ff6bad8a94c = [];
  var_6480f2ab48de6c07 = [];
  var_2aa5a6461aa0b8f9 = undefined;

  foreach(condition in currentnode.sequenceconnectors) {
    if(condition.nextsequencenodes.size > 0) {
      if(condition.outputcondition == "ConditionAndActive") {
        var_6480f2ab48de6c07[var_6480f2ab48de6c07.size] = condition;
        var_4e7576f5b4b3ec2e[var_4e7576f5b4b3ec2e.size] = condition;
        var_a4022ff6bad8a94c[var_a4022ff6bad8a94c.size] = condition.name;
        continue;
      }

      if(condition.outputcondition == "ConditionAndComplete") {
        var_6480f2ab48de6c07[var_6480f2ab48de6c07.size] = condition;
        continue;
      }

      var_2aa5a6461aa0b8f9 = condition;
    }
  }

  seqroot thread play_node(scenestruct, currentnode.shot, currentnode.scene, seqroot.existingentities, var_a4022ff6bad8a94c);

  foreach(condition in var_4e7576f5b4b3ec2e) {
    if(seqroot utility::ent_flag_exist(condition.name)) {
      seqroot thread finish_node(currentnode, condition);
      return;
    }
  }

  var_a4022ff6bad8a94c[var_a4022ff6bad8a94c.size] = "Complete" + currentnode.shot;
  completedconditionname = scenestruct utility::waittill_any_in_array_return(var_a4022ff6bad8a94c);

  if(completedconditionname == "Complete" + currentnode.shot) {
    if(!isDefined(var_2aa5a6461aa0b8f9) && var_6480f2ab48de6c07.size > 0) {
      var_3657fd963a1bfddf = [];

      foreach(condition in var_6480f2ab48de6c07) {
        var_3657fd963a1bfddf[var_3657fd963a1bfddf.size] = condition.name;
      }

      completedconditionname = scenestruct utility::waittill_any_in_array_return(var_3657fd963a1bfddf);
    }

    foreach(condition in var_6480f2ab48de6c07) {
      if(completedconditionname == condition.name || seqroot utility::ent_flag_exist(condition.name)) {
        seqroot thread finish_node(currentnode, condition);
        return;
      }
    }

    seqroot thread finish_node(currentnode, var_2aa5a6461aa0b8f9);
    return;
  }

  foreach(condition in var_4e7576f5b4b3ec2e) {
    if(completedconditionname == condition.name || seqroot utility::ent_flag_exist(condition.name)) {
      seqroot thread finish_node(currentnode, condition);
      return;
    }
  }
}

function private finish_node(currentnode, exitcondition) {
  seqroot = self;
  seqroot.scenesequence.running[currentnode.scene + "-" + currentnode.shot] = undefined;
  scenestruct = seqroot.scenesequence.scenestructs[currentnode.scene];
  scenestruct function_b47fdd827a56b468(currentnode.shot);

  if(isDefined(exitcondition)) {
    foreach(nextnodename in exitcondition.nextsequencenodes) {
      nextnode = seqroot.scenesequence.nodes[nextnodename.var_80096c6ee9b61a39];
      seqroot thread function_9ff16bd01aab6805(nextnode);
    }
  }

  waitframe();

  if(seqroot.scenesequence.running.size == 0) {
    seqroot notify(#"hash_a267cb8743f6c173");
  }
}

function function_db451eed38abdc9a(note) {
  seqroot = self;
  seqroot notify(note);

  if(isDefined(seqroot.scenesequence) && isDefined(seqroot.scenesequence.scenestructs)) {
    foreach(scenestruct in seqroot.scenesequence.scenestructs) {
      scenestruct notify(note);
    }
  }
}

function function_ce5a40bc9a076cf8(notifytarget, note, objectname, repeat) {
  seqroot = self;

  if(isDefined(seqroot.scenesequence) && isDefined(seqroot.scenesequence.scenestructs)) {
    foreach(scenestruct in seqroot.scenesequence.scenestructs) {
      scenestruct scene::function_26e9262444e640fb(notifytarget, note, objectname, repeat);
    }
  }
}

function function_c4633d0aaef8227b(conditionname) {
  if(isstring(conditionname)) {
    utility::ent_flag_set(conditionname);
  }
}

function function_1ed0f968979dc586(conditionname) {
  if(isstring(conditionname)) {
    utility::ent_flag_clear(conditionname, 1);
  }
}

function function_610ca1fbd65d21c8(scene, shotname, func, ...) {
  seqroot = self;
  scenestruct = undefined;

  if(isstruct(scene)) {
    foreach(st in seqroot.scenesequence.scenestructs) {
      if(st == scene) {
        scenestruct = scene;
        break;
      }
    }
  } else if(isstring(scene)) {
    if(isDefined(seqroot.scenesequence.scenestructs[scene])) {
      scenestruct = seqroot.scenesequence.scenestructs[scene];
    }
  }

  if(isDefined(scenestruct)) {
    if(!isDefined(scenestruct.callbacks)) {
      scenestruct.callbacks = [];
    }

    if(!isDefined(scenestruct.callbacks[shotname])) {
      scenestruct.callbacks[shotname] = [];
    }

    index = scenestruct.callbacks[shotname].size;
    scenestruct.callbacks[shotname][index] = spawnStruct();
    scenestruct.callbacks[shotname][index].func = func;
    scenestruct.callbacks[shotname][index].vararg = vararg;
    scenestruct.callbacks[shotname][index].varargcount = varargcount;
  }
}

function private function_b47fdd827a56b468(shotname) {
  scenestruct = self;

  if(isDefined(scenestruct.callbacks[shotname])) {
    foreach(callbackstruct in scenestruct.callbacks[shotname]) {
      if(isDefined(callbackstruct.func)) {
        self[[callbackstruct.func]](flat_args(callbackstruct.vararg, callbackstruct.varargcount));
      }
    }
  }
}