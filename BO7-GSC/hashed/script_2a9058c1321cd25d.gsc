/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2a9058c1321cd25d.gsc
**********************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using scripts\common\spatial_zone_container.gsc;
#using script_77873e194e406c6d;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\activity_nexus\activity_participation;
#using scripts\common\ai\ai_spawn_director;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_76de21d55cf80789;

function private autoexec __init__system__() {
  system::register(#"hash_a820d046ebe056be", undefined, &function_e381dff08069b4fe, undefined);
}

function private function_e381dff08069b4fe() {
  utility::registersharedfunc(#"ai_spawn_director", #"activityaiencounterinit", &activityaiencounterinit);
}

function activityaiencounterinit() {
  activity_common::function_2dd4f07fa5c3e911("ActivityBegin", &function_555eacddc857d64c);
  activity_common::function_2dd4f07fa5c3e911("InstanceBegin", &function_555eacddc857d64c);
  activity_common::function_2dd4f07fa5c3e911("ActivityEnd", &function_555eacddc857d64c);
  activity_common::function_2dd4f07fa5c3e911("InstanceEnd", &function_555eacddc857d64c);
}

function function_202051e510314502(requestid, fncallback, userdata) {
  activityinstance = self;
  assert(isDefined(activityinstance.var_9c4a0b2cae577c1b[requestid]), "<dev string:x24>" + requestid + "<dev string:x3b>");
  assert(isfunction(fncallback), "<dev string:x65>");
  activityinstance.var_9c4a0b2cae577c1b[requestid].readytospawncallback = fncallback;
  activityinstance.var_9c4a0b2cae577c1b[requestid].var_85be7bf6a264b223 = userdata;
}

function function_52d1342183200a8f(requestid, fncallback, userdata) {
  activityinstance = self;
  assert(isDefined(activityinstance.var_9c4a0b2cae577c1b[requestid]), "<dev string:x24>" + requestid + "<dev string:x3b>");
  assert(isfunction(fncallback), "<dev string:x65>");
  activityinstance.var_9c4a0b2cae577c1b[requestid].spawnedcallback = fncallback;
  activityinstance.var_9c4a0b2cae577c1b[requestid].spawnedcallbackuserdata = userdata;
}

function function_982c63ff00493a21(requestid, fncallback, userdata) {
  assert(isfunction(fncallback), "<dev string:x65>");
  ai_spawn_director::function_baa5d26d8804d5da(requestid, fncallback, userdata);
}

function function_16b0131751c4fb39(requestid, fncallback, userdata) {
  assert(isfunction(fncallback), "<dev string:x65>");
  ai_spawn_director::function_5c8b22954b3bfa37(requestid, fncallback, userdata);
}

function function_dcf6bdb6ee9d1ca0(requestid, fncallback, userdata) {
  assert(isfunction(fncallback), "<dev string:x65>");
  ai_spawn_director::function_c99d360d62c49a9c(requestid, fncallback, userdata);
}

function function_d33de057e760c97b(requestid, fncallback, userdata) {
  assert(isfunction(fncallback), "<dev string:x65>");
  ai_spawn_director::function_53289c032f506bb1(requestid, fncallback, userdata);
}

function function_6bf4ff2fbde584ee(requestid, fncallback, userdata) {
  assert(isfunction(fncallback), "<dev string:x65>");
  ai_spawn_director::function_5a08798970350207(requestid, fncallback, userdata);
}

function function_189110951b3533d1(requestid, fncallback, userdata) {
  activityinstance = self;
  assert(isDefined(activityinstance.var_9c4a0b2cae577c1b[requestid]), "<dev string:x24>" + requestid + "<dev string:x3b>");
  assert(isfunction(fncallback), "<dev string:x65>");
  activityinstance.var_9c4a0b2cae577c1b[requestid].shutdowncallback = fncallback;
  activityinstance.var_9c4a0b2cae577c1b[requestid].shutdowncallbackuserdata = userdata;
}

function function_edecd8fd32cc3ec5(requestid, fncallback, userdata) {
  assert(isfunction(fncallback), "<dev string:x65>");
  ai_spawn_director::function_b28d0dc6aeb87f0b(requestid, fncallback, userdata);
}

function function_a6fb1c80ed15c11b(requestid) {
  var_ca3f65fdba0a9ed2 = level.activities;

  foreach(activityinstance in var_ca3f65fdba0a9ed2.instances) {
    if(isarray(activityinstance.var_9c4a0b2cae577c1b) && isDefined(activityinstance.var_9c4a0b2cae577c1b[requestid])) {
      return activityinstance;
    }

    if(isarray(activityinstance.var_ec2a4274015323c4) && isDefined(activityinstance.var_ec2a4274015323c4[requestid])) {
      return activityinstance;
    }
  }
}

function function_eb8506829193f5eb(encounterbundlename, origin, radius, enabled, var_f5ffc1c5957eb0ed, spawntype, cleanuptype) {
  activityinstance = self;
  spawnimmediately = spawntype == 1;
  requestid = ai_spawn_director::spawn_request(encounterbundlename, origin, radius, enabled, spawnimmediately);

  if(!isDefined(requestid)) {
    assertmsg("<dev string:xb4>" + encounterbundlename + "<dev string:xd7>" + activityinstance.type + "<dev string:xff>" + activityinstance.varianttag);
    return;
  }

  function_d30bd6aa221b3d12(requestid, var_f5ffc1c5957eb0ed, spawntype, cleanuptype);
  return requestid;
}

function function_1b2bc46463c552b3(requestid, enabled, var_f5ffc1c5957eb0ed, spawntype, cleanuptype) {
  activityinstance = self;

  if(!isDefined(requestid)) {
    assertmsg("<dev string:x10a>" + activityinstance.type + "<dev string:xff>" + activityinstance.varianttag);
    return;
  }

  function_d30bd6aa221b3d12(requestid, var_f5ffc1c5957eb0ed, spawntype, cleanuptype);

  if(enabled) {
    function_48582991402cac50(requestid);
  }
}

function function_306a1676777f93e2(targetname) {
  return ai_spawn_director::function_80502e55e6a8229a(targetname);
}

function function_92b671064b0b1ce2(targetname, enabled, var_f5ffc1c5957eb0ed, spawntype, cleanuptype) {
  activityinstance = self;
  requestid = activityinstance function_306a1676777f93e2(targetname);

  if(!isDefined(requestid)) {
    assertmsg("<dev string:x14f>" + targetname + "<dev string:xd7>" + activityinstance.type + "<dev string:xff>" + activityinstance.varianttag);
    return;
  }

  activityinstance function_1b2bc46463c552b3(requestid, enabled, var_f5ffc1c5957eb0ed, spawntype, cleanuptype);
  return requestid;
}

function function_dd54dae45031dade(targetname, enabled, var_f5ffc1c5957eb0ed, spawntype, cleanuptype) {
  activityinstance = self;
  requestids = ai_spawn_director::function_4cc9aafe98c53c7f(targetname);

  if(!isDefined(requestids) || requestids.size == 0) {
    assertmsg("<dev string:x14f>" + targetname + "<dev string:xd7>" + activityinstance.type + "<dev string:xff>" + activityinstance.varianttag);
    return [];
  }

  foreach(requestid in requestids) {
    activityinstance function_1b2bc46463c552b3(requestid, enabled, var_f5ffc1c5957eb0ed, spawntype, cleanuptype);
  }

  return requestids;
}

function function_48582991402cac50(requestid, forcespawn = 0) {
  activityinstance = self;

  if(!(isDefined(requestid) && isDefined(activityinstance.var_9c4a0b2cae577c1b[requestid]))) {
    assertmsg("<dev string:x10a>" + activityinstance.type + "<dev string:xff>" + activityinstance.varianttag);
    return;
  }

  function_ef57f478f96b050c(requestid, 1, forcespawn);
}

function function_43917fc6522a277(requestid) {
  activityinstance = self;
  encounterrequest = activityinstance.var_9c4a0b2cae577c1b[requestid];
  assert(isDefined(encounterrequest), "<dev string:x24>" + requestid + "<dev string:x3b>");
  assert(encounterrequest.readytospawn == 1, "<dev string:x183>");
  function_fbe9bb47edbe2d7c(requestid);
}

function function_2574b40bde3bd456(var_84543df2efd3eb40) {
  activityinstance = self;
  var_9c4a0b2cae577c1b = activityinstance.var_9c4a0b2cae577c1b ?? [];

  foreach(requestid, encounterrequest in var_9c4a0b2cae577c1b) {
    function_21571e3b66711754(activityinstance, requestid, 0, var_84543df2efd3eb40);
  }
}

function function_46dadc3aca2ffac0(requestid, var_c60a13eba6baced) {
  activityinstance = self;
  assert(isDefined(activityinstance.var_9c4a0b2cae577c1b[requestid]), "<dev string:x24>" + requestid + "<dev string:x3b>");
  function_21571e3b66711754(activityinstance, requestid, 0, var_c60a13eba6baced);
}

function function_ef590f5a067bcaf5(cleanuptype) {
  activityinstance = self;
  var_9c4a0b2cae577c1b = activityinstance.var_9c4a0b2cae577c1b ?? [];

  foreach(requestid, encounterrequest in var_9c4a0b2cae577c1b) {
    if(!isDefined(cleanuptype) || cleanuptype == encounterrequest.cleanuptype) {
      var_8c0b9efa3145cbb4 = encounterrequest.cleanuptype == 2;
      function_21571e3b66711754(activityinstance, requestid, var_8c0b9efa3145cbb4);
    }
  }
}

function function_cb88eba0bb17a5e4() {
  activityinstance = self;
  var_9c4a0b2cae577c1b = activityinstance.var_9c4a0b2cae577c1b ?? [];

  foreach(requestid, encounterrequest in var_9c4a0b2cae577c1b) {
    var_8c0b9efa3145cbb4 = encounterrequest.cleanuptype == 2;
    function_21571e3b66711754(activityinstance, requestid, var_8c0b9efa3145cbb4);
  }
}

function function_1010ba035d94f9f1(requestid) {
  activityinstance = self;
  var_8c0b9efa3145cbb4 = activityinstance.var_9c4a0b2cae577c1b[requestid].cleanuptype == 2;
  function_21571e3b66711754(activityinstance, requestid, var_8c0b9efa3145cbb4);
}

function function_e9bac21ccee7cf24(requestid) {
  return isDefined(self.var_9c4a0b2cae577c1b[requestid]);
}

function function_1f7aca3631296bd1(activityinstance) {
  thread function_d6330d3f62fdb631(activityinstance);
}

function function_39a20a8349bc2670(activityinstance) {
  activityinstance notify(#"hash_51491ff04ff7016e");

  if(!function_4963294f0c81db42(activityinstance)) {
    var_a6cf6e2e0cc37ee5 = namespace_9085ae059032a84f::function_a20ffdf4fe1e295(activityinstance);
    activityinstance function_b048911d4c36d40f(1, var_a6cf6e2e0cc37ee5);
    function_6b277b1f57cd16b9(activityinstance, 1);
  }
}

function function_4963294f0c81db42(activityinstance) {
  return activityinstance.var_e67357faa85c7ff6 || !isDefined(activityinstance.var_e67357faa85c7ff6);
}

function function_79c1b913ce172ac5(activity_instance, var_ba00f865f65dd902, var_61ab9fb09f4d8663 = undefined, var_c4dca161a9a26082 = undefined, var_53a9527b68265005 = undefined, var_b93fff1c9f9537b8 = 0) {
  var_b07aab15d17a242d = getnoentvolumearray(var_ba00f865f65dd902, #targetname);

  if(var_b07aab15d17a242d.size == 0) {
    var_b07aab15d17a242d = getEntArray(var_ba00f865f65dd902, #targetname);
  }

  foreach(trigger in var_b07aab15d17a242d) {
    assert(isDefined(trigger.script_noteworthy), "<dev string:x1f5>");
    thread function_a17e48a0fc2a28fc(activity_instance, trigger, trigger.script_noteworthy, var_61ab9fb09f4d8663, var_c4dca161a9a26082, var_53a9527b68265005, var_b93fff1c9f9537b8);

    thread function_be06be8b47089278(trigger);
  }
}

function function_e9091e3a4b3537eb(activity_instance, var_7106dd0ebd51c151, var_7b7d960e0f92a721, var_90c65bcf0094571c, var_f08b3bc303ab362c = undefined) {
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  var_671b55344bb0546d = function_92b671064b0b1ce2(var_7106dd0ebd51c151, 1, 1, 1, 2);
  var_bc38f415a9ff335d = {
    #var_671b55344bb0546d: var_671b55344bb0546d, #var_90c65bcf0094571c: var_90c65bcf0094571c, #var_7b7d960e0f92a721: var_7b7d960e0f92a721, #agent_array: []
  };

  if(isDefined(var_671b55344bb0546d)) {
    activity_instance function_6bf4ff2fbde584ee(var_671b55344bb0546d, &function_ead560db726e1f2a, var_bc38f415a9ff335d);
    ai_spawn_director::function_71b3c575c1426546(var_671b55344bb0546d, &function_156e9fb95f9aeb9b, var_bc38f415a9ff335d);
    var_bc38f415a9ff335d waittill(#"hash_7364c9803d78f212");

    foreach(var_7a8af7e7f560d35e in var_f08b3bc303ab362c) {
      if(var_7a8af7e7f560d35e && isalive(var_7a8af7e7f560d35e)) {
        var_bc38f415a9ff335d.agent_array[var_bc38f415a9ff335d.agent_array.size] = var_7a8af7e7f560d35e;
      }
    }

    foreach(agent in var_bc38f415a9ff335d.agent_array) {
      if(agent && isalive(agent)) {
        childthread function_cf125c0068ad5cd(agent, var_bc38f415a9ff335d);
      }
    }
  } else {
    utility::flag_set(var_7b7d960e0f92a721);
  }

  return [var_671b55344bb0546d, var_bc38f415a9ff335d.agent_array];
}

function private function_cf125c0068ad5cd(agent, var_bc38f415a9ff335d) {
  agent waittill(#"death");

  if(!isDefined(agent)) {
    var_bc38f415a9ff335d.agent_array = function_5713d46873b29625(var_bc38f415a9ff335d.agent_array);
  } else {
    var_bc38f415a9ff335d.agent_array = arrayremove(var_bc38f415a9ff335d.agent_array, agent);
  }

  if(var_bc38f415a9ff335d.agent_array.size <= 0) {
    utility::flag_set(var_bc38f415a9ff335d.var_7b7d960e0f92a721);

    if(var_bc38f415a9ff335d.var_671b55344bb0546d) {
      ai_spawn_director::function_c0dbeea93ba5e2fe(var_bc38f415a9ff335d.var_671b55344bb0546d);
    }

    return;
  }

  if(var_bc38f415a9ff335d.agent_array.size <= var_bc38f415a9ff335d.var_90c65bcf0094571c) {
    foreach(var_6291397a1988549a in var_bc38f415a9ff335d.agent_array) {
      if(isai(var_6291397a1988549a)) {
        closest_player = function_47c86977a18df38b(level.players, var_6291397a1988549a.origin);

        if(!closest_player) {
          if(var_6291397a1988549a.favorite_enemy) {
            continue;
          }

          do {
            waitframe();
            closest_player = function_47c86977a18df38b(level.players, var_6291397a1988549a.origin);
          }
          while(!closest_player);
        }

        var_6291397a1988549a.goalradius = 1024;
        var_6291397a1988549a.favorite_enemy = closest_player;
        var_6291397a1988549a setgoalentity(closest_player);
      }
    }
  }
}

function private function_ead560db726e1f2a(requestid, var_bc38f415a9ff335d) {
  var_bc38f415a9ff335d notify(#"hash_7364c9803d78f212");
}

function private function_156e9fb95f9aeb9b(requestid, var_bc38f415a9ff335d, agent, data) {
  var_bc38f415a9ff335d.agent_array[var_bc38f415a9ff335d.agent_array.size] = agent;
}

function private function_a17e48a0fc2a28fc(activity_instance, trigger, encounter_name, var_61ab9fb09f4d8663, var_c4dca161a9a26082, var_53a9527b68265005, var_b93fff1c9f9537b8) {
  trigger endon(#"delete");

  do {
    trigger waittill(#"trigger", player);
  }
  while(!isPlayer(player));

  if(var_b93fff1c9f9537b8) {
    [var_671b55344bb0546d, agents] = function_e9091e3a4b3537eb(self, encounter_name, encounter_name + "_completed", 4);
  } else {
    var_671b55344bb0546d = function_92b671064b0b1ce2(encounter_name, 1, 1, 1, 2);
  }

  if(var_c4dca161a9a26082) {
    thread ai_spawn_director::function_71b3c575c1426546(var_671b55344bb0546d, var_c4dca161a9a26082);
  }

  if(var_53a9527b68265005) {
    thread ai_spawn_director::function_b28d0dc6aeb87f0b(var_671b55344bb0546d, var_53a9527b68265005);
  }

  if(var_61ab9fb09f4d8663) {
    [[var_61ab9fb09f4d8663]](activity_instance, encounter_name, player);
  }

  function_45b4998f4a9853ae(encounter_name);
}

function private function_45b4998f4a9853ae(encounter_name) {
  var_afad82b174da5696 = getnoentvolumearray(encounter_name, #script_noteworthy);

  foreach(trig in var_afad82b174da5696) {
    trig delete();
  }
}

function function_952687d67d74fdef(requestid, instance, agent, ai_data) {
  closest_player = function_47c86977a18df38b(level.players, agent.origin);

  if(closest_player) {
    agent getenemyinfo(closest_player);
    agent forcethreatupdate();
    agent function_fa32376aaa88a7a2(closest_player.origin, 1024);
  }
}

function private function_be06be8b47089278(trigger) {
  trigger endon(#"delete");

  while(true) {
    if(trigger) {
      drawtrigger(trigger, (1, 0, 0));
      print3d(trigger.origin, "<dev string:x244>" + trigger.script_noteworthy, (0, 1, 0), 1, 1, 1, 1);
    }

    waitframe();
  }
}

function private function_6b277b1f57cd16b9(activityinstance, var_e67357faa85c7ff6) {
  activityinstance.var_e67357faa85c7ff6 = istrue(var_e67357faa85c7ff6);

  if(namespace_634561435cfb3169::function_a940a26e08d4ac7e(@ "hash_ca2c42defef1a832")) {
    if(activityinstance.var_e67357faa85c7ff6) {
      namespace_634561435cfb3169::activitynexuslog("<dev string:x24c>", @ "hash_ca2c42defef1a832", activityinstance);
      return;
    }

    namespace_634561435cfb3169::activitynexuslog("<dev string:x29c>", @ "hash_ca2c42defef1a832", activityinstance);
  }
}

function private function_d6330d3f62fdb631(activityinstance) {
  activityinstance endon(#"hash_51491ff04ff7016e");
  activityinstance endon(#"instance_destroyed");
  activitynexussettings = level.activities.activitynexussettings;

  if(namespace_9085ae059032a84f::function_b6096963d0181099(activityinstance) && function_4963294f0c81db42(activityinstance)) {
    var_2d4d75095474bc50 = namespace_9085ae059032a84f::function_79a44503e178233f(activityinstance);
    activityinstance function_b048911d4c36d40f(0, 0, var_2d4d75095474bc50);
    function_6b277b1f57cd16b9(activityinstance, 0);
    centercanmove = activity_instance_common::function_188180ca913da025(activityinstance);

    while(centercanmove) {
      wait getdvarfloat(@ "hash_b1b13b4fc75d3cd7", activitynexussettings.var_af7244e149179e50);
      activityinstance function_b048911d4c36d40f(0, 0, var_2d4d75095474bc50);
    }
  }
}

function private function_e4f3a1cb33c801b0(requestid, activityinstance) {
  encounterrequest = activityinstance.var_9c4a0b2cae577c1b[requestid];

  if(isDefined(encounterrequest)) {
    encounterrequest.readytospawn = 1;

    if(encounterrequest.spawntype == 0) {
      activityinstance function_43917fc6522a277(requestid);
      function_e16537372da150da(activityinstance, requestid);
    } else if(encounterrequest.spawntype == 1) {
      activityinstance function_43917fc6522a277(requestid);
    }

    if(isfunction(encounterrequest.readytospawncallback)) {
      [[encounterrequest.readytospawncallback]](requestid, encounterrequest.var_85be7bf6a264b223);
    }
  }
}

function private function_d7f5f3c2e9ab3bf8(requestid, activityinstance, agent, var_be99c006f4b3839e) {
  encounterrequest = activityinstance.var_9c4a0b2cae577c1b[requestid];

  if(isDefined(encounterrequest)) {
    if(isfunction(encounterrequest.spawnedcallback)) {
      [[encounterrequest.spawnedcallback]](requestid, encounterrequest.spawnedcallbackuserdata, agent, var_be99c006f4b3839e);
    }

    if(encounterrequest.var_7ff390b4031bfae2 && isDefined(agent)) {
      activityinstance activity_participation::function_d041ee0ec570299d(agent);
    }
  }
}

function private function_555eacddc857d64c(relevantinfostruct) {
  activityinstance = self;
  activitymoment = relevantinfostruct.activitymoment;

  if(activitymoment == "ActivityBegin") {
    function_b129e23a50000025(activityinstance);
  }

  if(activitymoment == "ActivityEnd") {
    activityinstance function_ef590f5a067bcaf5(0);
  } else if(activitymoment == "InstanceEnd") {
    activityinstance function_ef590f5a067bcaf5();
  }

  function_ca7132fd482af62e(activityinstance, activitymoment);
}

function private function_ca7132fd482af62e(activityinstance, activitymoment) {
  if(namespace_9085ae059032a84f::function_b6096963d0181099(activityinstance)) {
    if(namespace_9085ae059032a84f::function_2ec319b548dd67b9(activityinstance) == activitymoment) {
      function_1f7aca3631296bd1(activityinstance);
      return;
    }

    if(namespace_9085ae059032a84f::function_73d42e405d0be3bc(activityinstance) == activitymoment || activitymoment == "InstanceEnd") {
      function_39a20a8349bc2670(activityinstance);
    }
  }
}

function private function_b129e23a50000025(activityinstance) {
  var_9c4a0b2cae577c1b = activityinstance.var_9c4a0b2cae577c1b ?? [];

  foreach(requestid, encounterrequest in var_9c4a0b2cae577c1b) {
    if(encounterrequest.spawntype == 0) {
      function_43917fc6522a277(requestid);
    }
  }
}

function private function_58f3fc2a74060068(requestid, activityinstance, data) {
  encounterrequest = activityinstance.var_9c4a0b2cae577c1b[requestid];

  if(isDefined(encounterrequest)) {
    if(isfunction(encounterrequest.shutdowncallback)) {
      [[encounterrequest.shutdowncallback]](requestid, encounterrequest.shutdowncallbackuserdata, data);
    }

    function_21571e3b66711754(activityinstance, requestid, 0);
  }
}

function private function_d30bd6aa221b3d12(requestid, var_f5ffc1c5957eb0ed, spawntype, cleanuptype) {
  activityinstance = self;
  ai_spawn_director::function_5ee28426adb3b64b(requestid, &function_e4f3a1cb33c801b0, activityinstance);
  ai_spawn_director::function_a49c35b72d6b6fea(requestid, &function_58f3fc2a74060068, activityinstance);
  ai_spawn_director::function_71b3c575c1426546(requestid, &function_d7f5f3c2e9ab3bf8, activityinstance);
  function_b1284e91745b3233(activityinstance, requestid, spawntype, cleanuptype, var_f5ffc1c5957eb0ed);
}

function private function_b1284e91745b3233(activityinstance, requestid, spawntype, cleanuptype, var_f5ffc1c5957eb0ed) {
  if(!isDefined(activityinstance.var_9c4a0b2cae577c1b)) {
    activityinstance.var_9c4a0b2cae577c1b = [];
  }

  if(!isDefined(activityinstance.var_9c4a0b2cae577c1b[requestid])) {
    activityinstance.var_9c4a0b2cae577c1b[requestid] = spawnStruct();
    activityinstance.var_9c4a0b2cae577c1b[requestid].spawntype = spawntype;
    activityinstance.var_9c4a0b2cae577c1b[requestid].cleanuptype = cleanuptype;
    activityinstance.var_9c4a0b2cae577c1b[requestid].var_7ff390b4031bfae2 = istrue(var_f5ffc1c5957eb0ed);
    activityinstance.var_9c4a0b2cae577c1b[requestid].readytospawn = 0;

    if(spawntype == 0) {
      activity_instance_common::function_c3911b0306ab7c81(activityinstance, undefined, "Active", "Waiting for AI Director spawn approval for encounter: " + requestid);
      activityinstance.var_9c4a0b2cae577c1b[requestid].var_9a413db82b180c81 = 1;
    }

    return;
  }

  assertmsg("<dev string:x2df>");
}

function private function_21571e3b66711754(activityinstance, requestid, var_8c0b9efa3145cbb4, var_c60a13eba6baced) {
  if(isDefined(activityinstance.var_9c4a0b2cae577c1b[requestid])) {
    function_e16537372da150da(activityinstance, requestid);

    if(var_8c0b9efa3145cbb4) {
      function_b43716082f77e5e5(requestid);
    } else {
      ai_spawn_director::function_c0dbeea93ba5e2fe(requestid, 0, var_c60a13eba6baced);
    }

    activityinstance.var_9c4a0b2cae577c1b[requestid] = undefined;
  }
}

function private function_e16537372da150da(activityinstance, requestid) {
  encounterrequest = activityinstance.var_9c4a0b2cae577c1b[requestid];

  if(isDefined(encounterrequest)) {
    if(encounterrequest.spawntype == 0 && encounterrequest.var_9a413db82b180c81) {
      activity_instance_common::function_32302285cf865c56(activityinstance, undefined, "Active", "AI Director spawn approval for encounter: " + requestid + " was granted");
      encounterrequest.var_9a413db82b180c81 = 0;
    }
  }
}

function private function_b048911d4c36d40f(removeonly, removedelay, var_2d4d75095474bc50) {
  if(spatial_zone_container::function_3819f09eefb741e2(self, "Ambient_AI_Exclusion_Zone")) {
    var_42fe5c16400a39f4 = spatial_zone_container::function_f7fc3e6c249a8256(self, "Ambient_AI_Exclusion_Zone");

    for(var_9accb85ea4605178 = 0; var_9accb85ea4605178 < var_42fe5c16400a39f4.size; var_9accb85ea4605178++) {
      var_af97402b6c3c086d = var_42fe5c16400a39f4[var_9accb85ea4605178];
      center = spatial_zone_container::function_2676e037929f0833(var_af97402b6c3c086d);
      radius = spatial_zone_container::function_231d9e91d8ef7b5f(var_af97402b6c3c086d);
      uniquename = string(self.id) + " : " + string(var_9accb85ea4605178);
      function_71799ce2c69ce5a9(uniquename + self.type, removedelay);

      if(!removeonly) {
        function_1c4c7ef874191be2(uniquename + self.type, center, radius, var_2d4d75095474bc50);
      }
    }
  }
}