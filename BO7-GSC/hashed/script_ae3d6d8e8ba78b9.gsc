/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_ae3d6d8e8ba78b9.gsc
*********************************************/

#using script_14d76aa023628152;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_22bf2244ec619ed7;
#using scripts\mp\interaction.gsc;
#using scripts\mp\br\gametypes\br.gsc;
#using script_3c8ea7f78632414c;
#using script_49e4a4c208f44b76;
#using script_53d999e26576a580;
#using script_74e6f1aa7cbd0a56;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\activity_nexus\activity_participation;
#using scripts\common\callbacks;
#using scripts\common\trace;
#using scripts\mp\challenges;
#using scripts\mp\loot\common_item;
#using scripts\mp\playerachievements;

#namespace namespace_d140b0f877922129;

function autoexec main() {
  level callback::add(#"player_connect", &onplayerconnect);
  level callback::add(#"hash_22fdd0c3eb081084", &function_34d520dd8ca5ec48);
  level callback::add(#"hash_6b9fd6ddd4fa7f08", &function_548bbecd22ddc165);
  level callback::add(#"hash_fd40124149a96c8f", &function_2703191ba78e0b92);
  level.var_d847a874ce516a1b = [];
  var_4faec2cc0d3877f9 = getscriptbundle(%"hash_1069a7c9a3fd6ada");

  foreach(entry in var_4faec2cc0d3877f9.entries) {
    if(!entry) {
      continue;
    }

    var_5edf7f9a0daa2950 = getscriptbundle(entry.mission);

    if(!var_5edf7f9a0daa2950) {
      continue;
    }

    var_762f07c1139a028d = var_5edf7f9a0daa2950.missionid;
    var_ddc73a41d6ba1538 = {};
    var_ddc73a41d6ba1538.challengeid = var_5edf7f9a0daa2950.challengeid;
    var_ddc73a41d6ba1538.var_faf20f8ea4a5d35d = var_5edf7f9a0daa2950.var_faf20f8ea4a5d35d;
    var_ddc73a41d6ba1538.var_7c09add8925e28a9 = var_5edf7f9a0daa2950.var_7c09add8925e28a9 ?? 1;
    var_ddc73a41d6ba1538.var_166f98c8f8ce7dfd = var_5edf7f9a0daa2950.var_166f98c8f8ce7dfd;
    var_ddc73a41d6ba1538.var_4040793c081236d4 = var_5edf7f9a0daa2950.var_4040793c081236d4;
    level.var_d847a874ce516a1b[var_762f07c1139a028d] = var_ddc73a41d6ba1538;
  }

  level.var_9decd68b8f2a544 = [];
  level.var_9decd68b8f2a544["REV_BONGO_MASON_ONE"] = 67887;
  level.var_9decd68b8f2a544["REV_BONGO_MASON_TWO"] = 67889;
  level.var_9decd68b8f2a544["REV_BONGO_MASON_THREE"] = 67890;
  level.var_9decd68b8f2a544["REV_BONGO_KAGAN_ONE"] = 67891;
  level.var_9decd68b8f2a544["BONGO_OPERATOR_MISSION_5"] = 67893;
  level.var_9decd68b8f2a544["REV_BONGO_KAGAN_THREE"] = 67894;
  level.var_9decd68b8f2a544["REV_BONGO_DEMPSEY_ONE"] = 67895;
  level.var_9decd68b8f2a544["REV_BONGO_DEMPSEY_TWO"] = 67897;
  level.var_9decd68b8f2a544["REV_BONGO_DEMPSEY_THREE"] = 67898;
  level.var_2f6d1260b07fc638 = [];
  level.var_2f6d1260b07fc638["wz_consumable_mission_mason01_dossier"] = "REV_BONGO_MASON_ONE";
  level.var_2f6d1260b07fc638["wz_consumable_mission_mason02_cradledevice"] = "REV_BONGO_MASON_TWO";
  level.var_2f6d1260b07fc638["wz_consumable_mission_mason03_shirt"] = "REV_BONGO_MASON_THREE";
  level.var_2f6d1260b07fc638["wz_consumable_mission_kagan01_harddrive"] = "REV_BONGO_KAGAN_ONE";
  level.var_2f6d1260b07fc638["saw_consumable_operator_mission_6_pda_device"] = "REV_BONGO_KAGAN_THREE";
  level.var_2f6d1260b07fc638["saw_consumable_operator_mission_7_boxing_gloves"] = "REV_BONGO_DEMPSEY_ONE";
  level.var_2f6d1260b07fc638["saw_consumable_operator_mission_8_dog_tag"] = "REV_BONGO_DEMPSEY_TWO";
  level.var_2f6d1260b07fc638["saw_consumable_operator_mission_9_aether_canister"] = "REV_BONGO_DEMPSEY_THREE";
  level.var_fe4c1d0dd605d9fb = [];
  level.var_fe4c1d0dd605d9fb["REV_BONGO_MASON_ONE"] = @ "hash_2954e0eb5cc32480";
  level.var_fe4c1d0dd605d9fb["REV_BONGO_MASON_TWO"] = @ "hash_a871329b52b82733";
  level.var_fe4c1d0dd605d9fb["REV_BONGO_KAGAN_ONE"] = @ "hash_c42d00bc33cbbb8";
  level.var_fe4c1d0dd605d9fb["REV_BONGO_DEMPSEY_ONE"] = @ "hash_42c85396e11c81cc";
  level.var_fe4c1d0dd605d9fb["REV_BONGO_DEMPSEY_THREE"] = @ "hash_687b7e35100af22e";
}

function private function_2703191ba78e0b92(params) {
  activityinstance = params.activityinstance;

  if(!activityinstance) {
    assertmsg("<dev string:x24>");
    return;
  }

  if(!params.var_3511d5d55cc8dbe2) {
    assertmsg("<dev string:x6d>");
    return;
  }

  if(params.var_3511d5d55cc8dbe2 > 0) {
    var_332f929de1894b2b = activityinstance.var_332f929de1894b2b ?? namespace_9085ae059032a84f::function_9129cd8075c85c09(activityinstance);

    if(var_332f929de1894b2b.var_2f2fe5be232beeea) {
      foreach(player in activityinstance.playerparticipants) {
        player thread points::doscoreevent(var_332f929de1894b2b.var_2f2fe5be232beeea, undefined, undefined, undefined, undefined, undefined, undefined, undefined, undefined, undefined, {
          #var_ef32324b503188b8: 1
        });
      }
    }

    var_57a17fefec21ec92 = activityinstance.type == "BONGO_OPERATOR_MISSION_5" || activityinstance.type == "REV_BONGO_DEMPSEY_TWO";

    if(!var_57a17fefec21ec92) {
      relevantinfostruct = {
        #var_3511d5d55cc8dbe2: params.var_3511d5d55cc8dbe2, #playerlist: activityinstance.playerparticipants
      };
      activity_instance_common::function_5e2f9c673ccd965f(activityinstance, "operator_mission_step_advanced", relevantinfostruct);
    }
  }

  namespace_91370be5565ac2ee::function_a0a94881bc380bbf(params.var_3511d5d55cc8dbe2, activityinstance);

  if(level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9[activityinstance.type].targetrank) {
    activityinstance endon(#"activity_ended");
    activityinstance endon(#"instance_destroyed");
    wait 5;
    function_cabb96b963d2979f(activityinstance.type);
  }
}

function function_2d3a0d2ebec9534b(activityinstance, var_b87f5afff0ca5df = #"visible") {
  foreach(scriptable in activityinstance.var_acb59894ad5809e8) {
    if(scriptable getscriptablehaspart(#"base")) {
      scriptable setscriptablepartstate(#"base", var_b87f5afff0ca5df);
    }

    if(scriptable getscriptablehaspart(#"stationary_note")) {
      scriptable setscriptablepartstate(#"stationary_note", #"visible");
    }

    foreach(player in activityinstance.playerparticipants) {
      scriptable enablescriptableplayeruse(player);

      if(scriptable scriptablemaskallowed()) {
        scriptable function_6113853a877d5460(player);
      }
    }
  }

  if(level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9[activityinstance.type].targetrank) {
    function_223119575938554f(activityinstance);
  }

  namespace_91370be5565ac2ee::function_f9de8532e304341e(activityinstance);

  if(isDefined(activityinstance.var_eca68b38f58ebdae)) {
    activityinstance thread function_b56f5ba32e94016e();
  }
}

function function_8e5d45280dbbe155(scriptable, var_dda3f03bc6da330d) {
  interaction::function_2558ae94964fd952(scriptable, var_dda3f03bc6da330d);
  scriptable function_7653c765b6c7b815();

  foreach(player in level.players) {
    if(scriptable scriptablemaskallowed()) {
      scriptable function_d6a7b7ef13a57f38(player);
    }
  }
}

function function_de9d97f0a76f559c(activityinstance, scriptable) {
  if(scriptable getscriptablehaspart(#"base")) {
    scriptable setscriptablepartstate(#"base", #"visible");
  }

  if(scriptable getscriptablehaspart(#"stationary_note")) {
    scriptable setscriptablepartstate(#"stationary_note", #"visible");
  }

  foreach(player in activityinstance.playerparticipants) {
    scriptable enablescriptableplayeruse(player);

    if(scriptable scriptablemaskallowed()) {
      scriptable function_6113853a877d5460(player);
    }
  }
}

function function_6d65f2901017f45b(activityinstance, scriptable) {
  foreach(var_5f02c97fead5e121 in activityinstance.playerparticipants) {
    scriptable disablescriptableplayeruse(var_5f02c97fead5e121);

    if(scriptable scriptablemaskallowed()) {
      scriptable function_d6a7b7ef13a57f38(var_5f02c97fead5e121);
    }
  }
}

function function_a6c30643d0d1bdec(activityid) {
  if(!activityid) {
    assertmsg("<dev string:xb4>");
    return;
  }

  activity_common::function_944074f3079c1d4e(activityid, 4, &function_f20596b3e8fc701);
}

function private function_f20596b3e8fc701() {
  player = self.playerparticipants[0];

  if(!player) {
    return;
  }

  squadleader = squad_utility::getsquadleader(player.team, player.sessionsquadid) ?? player;
  return squadleader.origin;
}

function function_f80325596346f8e3(activityinstance) {
  if(!activityinstance) {
    assertmsg("<dev string:xef>");
    return;
  }

  activityinstance.var_d7902a99156f281e = &function_d7902a99156f281e;
}

function onsquadeliminated(var_9d6f2fd48d665990) {
  function_cabb96b963d2979f(var_9d6f2fd48d665990);
}

function private function_d7902a99156f281e(player) {
  return self.var_a66e1b8908960d07 ? 1 : 0;
}

function function_da716dafcf40f8d2(activityinstance) {
  foreach(scriptable in activityinstance.var_acb59894ad5809e8) {
    foreach(player in activityinstance.playerparticipants) {
      scriptable disablescriptableplayeruse(player);

      if(scriptable scriptablemaskallowed()) {
        scriptable function_d6a7b7ef13a57f38(player);
      }
    }
  }

  namespace_91370be5565ac2ee::function_3b2c7f51f615befd(activityinstance);

  if(!isDefined(activityinstance.var_eca68b38f58ebdae)) {
    return;
  }

  if(!level.var_d847a874ce516a1b[activityinstance.type].var_5edf7f9a0daa2950.var_faf20f8ea4a5d35d) {
    return;
  }

  activityinstance.var_eca68b38f58ebdae namespace_97c12caa4d416ca0::function_96204007f35d9ae5(level.var_d847a874ce516a1b[activityinstance.type].var_5edf7f9a0daa2950.var_faf20f8ea4a5d35d, 1);
  activityinstance.var_eca68b38f58ebdae.var_d4c84561f42b4612 = 0;
}

function function_7af74d49b1f930e9(activityinstance) {
  if(!isDefined(activityinstance.var_eca68b38f58ebdae)) {
    return;
  }

  activityinstance.var_eca68b38f58ebdae.var_d4c84561f42b4612 = 0;
}

function private function_b56f5ba32e94016e() {
  activityinstance = self;
  activityinstance endon(#"activity_ended");
  activityinstance endon(#"instance_destroyed");

  while(isDefined(activityinstance.var_eca68b38f58ebdae)) {
    activityinstance.var_eca68b38f58ebdae waittill(#"disconnect");
    var_117c871a72c6c2e9 = undefined;

    foreach(player in activityinstance.playerparticipants) {
      if(isDefined(player) && player != activityinstance.var_eca68b38f58ebdae) {
        var_117c871a72c6c2e9 = player;
        break;
      }
    }

    if(!var_117c871a72c6c2e9) {
      return;
    }

    if(!level.var_d847a874ce516a1b[activityinstance.type].var_5edf7f9a0daa2950.var_faf20f8ea4a5d35d) {
      return;
    }

    var_117c871a72c6c2e9 namespace_97c12caa4d416ca0::function_502f56c11e1dc2aa(level.var_d847a874ce516a1b[activityinstance.type].var_5edf7f9a0daa2950.var_faf20f8ea4a5d35d, 1, 1);
    var_117c871a72c6c2e9.var_d4c84561f42b4612 = 1;
    activityinstance.var_eca68b38f58ebdae = var_117c871a72c6c2e9;
  }
}

function private function_17300d4444efcf3(activityinstance) {
  if(!isDefined(level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9[activityinstance.type].targetrank)) {
    return 1;
  }

  if(!activityinstance.var_497f1ac7ba2c41fb) {
    function_223119575938554f(activityinstance);
  }

  return activityinstance.var_497f1ac7ba2c41fb;
}

function function_6c41fb1074085195(player, var_9d6f2fd48d665990, var_884d157485f94e50) {
  if(!function_47de17c601c7222c(player, var_9d6f2fd48d665990)) {
    return;
  }

  player playsoundtoplayer("uin_wz2_bounty_threat_down", player);
  activityinstance = activity_instance_common::function_9b387cb1af0d5b4b(var_884d157485f94e50);
  activityinstance.var_eca68b38f58ebdae = player;
  player.var_d4c84561f42b4612 = 1;
  activity_participation::function_bc67362dace4370c(activityinstance, player);
  activity_instance_common::function_46135a69bddfec2c(activityinstance);
}

function onplayerkilled(activityinstance, victim) {
  if(!activity_participation::function_e7fc1202ac164928(activityinstance, victim)) {
    return;
  }

  if(namespace_5c4d20478f7c27fb::function_79f1eba39959ffed(activityinstance, [ &namespace_5c4d20478f7c27fb::filtercondition_iseliminated])) {
    return;
  }

  if(isDefined(activityinstance.var_eca68b38f58ebdae)) {
    activityinstance.var_eca68b38f58ebdae.var_d4c84561f42b4612 = 0;
    activityinstance.var_eca68b38f58ebdae namespace_97c12caa4d416ca0::function_b6b94b71f52f7da9();
  }

  activity_instance_common::endactivity(activityinstance, 0);
}

function private onplayerconnect(params) {
  if(self.var_d6843a95944bd57e) {
    return;
  }

  foreach(challengeid in [67887, 67889, 67890, 67891, 67893, 67894, 67895, 67897, 67898]) {
    playerachievements::getstate(self, challengeid);
  }
}

function private function_34d520dd8ca5ec48(params) {
  if(!isPlayer(self)) {
    return;
  }

  if(self.var_d6843a95944bd57e[params.achievementid]) {
    return;
  }

  if(!arraycontains([67887, 67889, 67890, 67891, 67893, 67894, 67895, 67897, 67898], params.achievementid)) {
    return;
  }

  if(!isDefined(self.var_d6843a95944bd57e)) {
    self.var_d6843a95944bd57e = [];
  }

  self.var_d6843a95944bd57e[params.achievementid] = playerachievements::function_ce48098d17912e1f(self, params.achievementid, "progress", 0);
}

function function_a6777c1e450f38eb(var_9d6f2fd48d665990) {
  var_1384637964ef9c21 = activity_participation::function_e8eabd79cc49540e(self);

  foreach(instanceid, info in var_1384637964ef9c21) {
    activityinstance = level.activities.instances[instanceid];

    if(!activityinstance) {
      continue;
    }

    if(activityinstance.category != "Mission") {
      continue;
    }

    if(activityinstance.type != var_9d6f2fd48d665990) {
      continue;
    }

    return activityinstance;
  }
}

function function_cabb96b963d2979f(var_9d6f2fd48d665990) {
  activeplayers = br::function_aa0fbbd622092c4e();

  foreach(player in activeplayers) {
    activityinstance = player function_a6777c1e450f38eb(var_9d6f2fd48d665990);

    if(!activityinstance) {
      continue;
    }

    if(activityinstance.successfullycompleted) {
      continue;
    }

    if(!function_17300d4444efcf3(activityinstance)) {
      continue;
    }

    if(![[level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9[activityinstance.type].var_ac3cabe46a40321]](player, activityinstance)) {
      continue;
    }

    activity_instance_common::endactivity(activityinstance, 1);
  }
}

function private function_223119575938554f(activityinstance) {
  if(!activityinstance) {
    return;
  }

  if(!isDefined(level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9[activityinstance.type].targetrank)) {
    return;
  }

  player = activityinstance.playerparticipants[0];

  if(!player) {
    return;
  }

  var_c08edc4698b874a3 = challenges::function_9cfa1e7b6e5d8ce7();

  if(var_c08edc4698b874a3 <= level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9[activityinstance.type].targetrank) {
    activityinstance.var_497f1ac7ba2c41fb = 1;
  }
}

function function_b626e878bcce66c0(winner, var_9d6f2fd48d665990) {
  foreach(player in level.players) {
    activityinstance = player function_a6777c1e450f38eb(var_9d6f2fd48d665990);

    if(!activityinstance) {
      continue;
    }

    if(![[level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9[var_9d6f2fd48d665990].var_ac3cabe46a40321]](player, activityinstance)) {
      activity_instance_common::endactivity(activityinstance, 0);
      continue;
    }

    if(winner == player.team) {
      activity_instance_common::endactivity(activityinstance, 1);
      continue;
    }

    activity_instance_common::endactivity(activityinstance, 0);
  }
}

function function_6e1e1660a317f12a(player) {
  var_1384637964ef9c21 = activity_participation::function_e8eabd79cc49540e(player);

  foreach(instanceid, info in var_1384637964ef9c21) {
    instance = level.activities.instances[instanceid];

    if(instance.category == "Mission") {
      return true;
    }
  }

  return false;
}

function function_2adf147ec2235815(player, var_9d6f2fd48d665990) {
  if(!player.var_d6843a95944bd57e[level.var_9decd68b8f2a544[var_9d6f2fd48d665990]]) {
    return false;
  }

  squadmembers = player squad_utility::getsquadmembers();

  foreach(squadmember in squadmembers) {
    if(!squadmember.var_d6843a95944bd57e[level.var_9decd68b8f2a544[var_9d6f2fd48d665990]]) {
      return false;
    }
  }

  return true;
}

function private function_548bbecd22ddc165(params) {
  if(params.bundle.tags.size > 0 && params.bundle.tags[0].tag == #"hash_8187f06be7f0294f") {
    if(function_6e1e1660a317f12a(params.player)) {
      return false;
    }

    challengeref = function_93df5fc61bd9f840(params.bundle.ref);

    if(function_2adf147ec2235815(params.player, challengeref)) {
      return false;
    }
  }

  return true;
}

function function_47de17c601c7222c(player, var_9d6f2fd48d665990) {
  if(function_6e1e1660a317f12a(player)) {
    return false;
  }

  if(function_2adf147ec2235815(player, var_9d6f2fd48d665990)) {
    return false;
  }

  return true;
}

function function_6926d8f89a57b5f5(position, var_9d6f2fd48d665990) {
  itembundle = level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9[var_9d6f2fd48d665990].var_166f98c8f8ce7dfd;

  if(!itembundle) {
    assertmsg("<dev string:x131>" + var_9d6f2fd48d665990 + "<dev string:x183>");
    return;
  }

  spawnoptions = common_item::function_bc5ff2958b71a708(position);
  scriptable = common_item::function_61c2c0251e742ffd(itembundle, 1, spawnoptions);
  level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9[var_9d6f2fd48d665990].var_3e59c5268003950a[level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9[var_9d6f2fd48d665990].var_3e59c5268003950a.size] = scriptable;
  return scriptable;
}

function function_68a6c21034d12407(cache, var_9d6f2fd48d665990, var_dda3f03bc6da330d) {
  if(cache.type != level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9[var_9d6f2fd48d665990].var_5a661ee1da961f0b && cache.cratetype != level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9[var_9d6f2fd48d665990].var_5a661ee1da961f0b) {
    return;
  }

  if(function_2adf147ec2235815(self, var_9d6f2fd48d665990)) {
    return;
  }

  var_d2ae4e4425e761f4 = level.var_d847a874ce516a1b[var_9d6f2fd48d665990].var_7c09add8925e28a9;
  var_ffda126d236614bc = level.var_fe4c1d0dd605d9fb[var_9d6f2fd48d665990];

  if(isDefined(var_ffda126d236614bc)) {
    var_d2ae4e4425e761f4 = getdvarfloat(var_ffda126d236614bc, var_d2ae4e4425e761f4);
  }

  if(!var_d2ae4e4425e761f4) {
    assertmsg("<dev string:x19f>" + var_9d6f2fd48d665990 + "<dev string:x1f8>");
    return;
  }

  var_f4ae39d843f53383 = randomfloatrange(0, 1) <= var_d2ae4e4425e761f4;

  if(!var_f4ae39d843f53383) {
    return;
  }

  itembundle = level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9[var_9d6f2fd48d665990].var_166f98c8f8ce7dfd;

  if(!itembundle) {
    assertmsg("<dev string:x131>" + var_9d6f2fd48d665990 + "<dev string:x183>");
    return;
  }

  spawnoptions = common_item::function_b5f9898fe07a29f9(cache);
  scriptable = common_item::function_61c2c0251e742ffd(itembundle, 1, spawnoptions);
  level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9[var_9d6f2fd48d665990].var_3e59c5268003950a[level.var_24ce2fa3f4e798ce.var_4faec2cc0d3877f9[var_9d6f2fd48d665990].var_3e59c5268003950a.size] = scriptable;
  return scriptable;
}

function function_93df5fc61bd9f840(bundleref) {
  return level.var_2f6d1260b07fc638[bundleref];
}

function function_ccbc489c228fd653(scriptables, var_47200b1d86978fe6 = "active_uav_tower_radius", padding = 100) {
  activity_instance = self;
  scriptablecount = scriptables.size;

  if(scriptablecount == 0) {
    return;
  }

  var_b446d9d7f975c773 = (0, 0, 0);

  for(i = 0; i < scriptablecount; i++) {
    var_b446d9d7f975c773 += scriptables[i].origin;
  }

  centroid = var_b446d9d7f975c773 / scriptablecount;
  maxdist = 0;

  for(i = 0; i < scriptablecount; i++) {
    dist = distance2dsquared(centroid, scriptables[i].origin);

    if(dist > maxdist) {
      maxdist = dist;
    }
  }

  radius = sqrt(maxdist) + padding;
  activity_instance game_utility::questcircle_create(var_47200b1d86978fe6, centroid, radius);

  foreach(player in activity_instance.playerparticipants) {
    activity_instance game_utility::questcircle_showtoplayer(player);
  }
}

function function_81dad986b18aa89(var_8dc1e280c03c37f1, var_9d6f2fd48d665990) {
  if(!isDefined(var_8dc1e280c03c37f1)) {
    var_8dc1e280c03c37f1 = level.players;
  }

  foreach(player in var_8dc1e280c03c37f1) {
    activityinstance = player function_a6777c1e450f38eb(var_9d6f2fd48d665990);

    if(!activityinstance) {
      continue;
    }

    activity_instance_common::endactivity(activityinstance, 1);
    return;
  }
}

function function_49bfdfbd9ca98114(var_8dc1e280c03c37f1, var_9d6f2fd48d665990, var_cec004b61cf561ad) {
  if(!isDefined(var_cec004b61cf561ad)) {
    var_cec004b61cf561ad = 1;
  }

  if(!isDefined(var_8dc1e280c03c37f1)) {
    var_8dc1e280c03c37f1 = level.players;
  }

  if(!var_8dc1e280c03c37f1) {
    return;
  }

  castcontents = trace::create_contents(0, 1, 1, 0, 1, 0);

  foreach(player in var_8dc1e280c03c37f1) {
    if(!player.origin || !isPlayer(player)) {
      continue;
    }

    eyeposition = player getEye();
    playerforward = anglesToForward(player getplayerangles());
    castend = eyeposition + playerforward * 600;
    castresult = trace::ray_trace(eyeposition, castend, player, castcontents);

    if(!isDefined(castresult)) {
      continue;
    }

    if(castresult.size != 0) {
      castend = castresult["<dev string:x212>"] + playerforward * 0.1;
    }

    for(i = 0; i < var_cec004b61cf561ad; i++) {
      if(i > 0) {
        position = castend + (randomintrange(5, 25), randomintrange(5, 25), randomintrange(5, 25));
      } else {
        position = castend;
      }

      function_6926d8f89a57b5f5(position, var_9d6f2fd48d665990);
    }
  }
}

# /