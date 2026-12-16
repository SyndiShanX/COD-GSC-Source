/********************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\gametypes\skirmish_activities.gsc
********************************************************/

#using script_1d85ddde02666e81;
#using script_1ecac15e80f0648b;
#using script_2231df0146ba39c;
#using script_2c8ce58377654932;
#using script_463bd284119a8f5;
#using scripts\mp\gametypes\skirmish_util.gsc;
#using scripts\common\omnvar_utility;
#using scripts\mp\gameobjects;
#using scripts\mp\objidpoolmanager;

#namespace skirmish_activities;

function init() {
  level.var_94b3331bc1ac839e = level.gametypebundle.var_d332fecedd2c38e7;
  level.var_d732a85aef475673 = level.gametypebundle.var_2e0cd9fbd0c94da8;
  level.var_e71a267be9a42310 = level.gametypebundle.var_b59a192d4d800971;
  level.var_fd5a14340d3320e9 = getmatchrulesdata("skirmishData", "activityRadius");
  level.var_21b2de6092398c0 = 1;
  namespace_b657d0f19fdfbb9e::init();
  namespace_494f7b8cc7ba6ea7::init();

  if(level.var_94b3331bc1ac839e) {
    function_1bac7fe61a86d77d();
  }

  if(level.var_d732a85aef475673) {
    function_e256757d4feb3ee2();
  }

  if(level.var_e71a267be9a42310) {
    function_f629a725ffeea47f();
  }
}

function private function_5733a2efa35ef4a4(target, zone, cooldowntime) {
  activitytype = #"dom";
  activityname = hashcat(#"objective_", target);
  activity = spawnStruct();
  activity.activitytype = activitytype;
  activity.activityname = activityname;
  activity.var_45e622ba19d5ec65 = zone;
  activity.var_14de5c0af315cc23 = cooldowntime;
  namespace_b657d0f19fdfbb9e::function_def6ea68b76bec9a(activity, &namespace_7ea6f131e1a9874d::function_460ac0da13315aaf, &namespace_7ea6f131e1a9874d::function_11f45fc99e57dd8d, &namespace_7ea6f131e1a9874d::function_eb532914fbf1526, &namespace_7ea6f131e1a9874d::function_142303de94f5115e, &namespace_7ea6f131e1a9874d::function_370bffd438e5e93f, &namespace_7ea6f131e1a9874d::function_e74f0a1cc4269070, {
    #location: namespace_7ea6f131e1a9874d::function_1f7103ac976709bd(target), #name: activityname, #type: activitytype, #target: target
  });
}

function private function_1bac7fe61a86d77d() {
  namespace_7ea6f131e1a9874d::init();
  var_c1516988ad5d14e5 = strtok(level.var_85b177faa9935b2a.var_f6e197390d7588a1.var_b245829613dc71b4, ",");

  foreach(zone in var_c1516988ad5d14e5) {
    function_5733a2efa35ef4a4(tolower(zone), zone, 50);
  }
}

function private function_c4644c35169fc31e(target, zone, cooldowntime) {
  activitytype = #"destroy";
  activityname = hashcat(#"objective_", target);
  activity = spawnStruct();
  activity.activitytype = activitytype;
  activity.activityname = activityname;
  activity.var_45e622ba19d5ec65 = zone;
  activity.var_14de5c0af315cc23 = cooldowntime;
  namespace_b657d0f19fdfbb9e::function_def6ea68b76bec9a(activity, &namespace_82400fd1434a9037::function_490dab97a41fe7cd, &namespace_82400fd1434a9037::function_8eda243066326f13, &namespace_82400fd1434a9037::function_543bbb68b440e8, &namespace_82400fd1434a9037::function_4d18e56e1d06000c, &namespace_82400fd1434a9037::function_791bf29d7b2a4b69, &namespace_82400fd1434a9037::function_822ba1d4f38047b2, {
    #location: namespace_82400fd1434a9037::function_fc926704edf1c433(target), #name: activityname, #type: activitytype, #target: target
  });
}

function private function_f629a725ffeea47f() {
  namespace_82400fd1434a9037::init();
  var_f6e197390d7588a1 = level.var_85b177faa9935b2a.var_f6e197390d7588a1;
  var_ac98151a05bac7a9 = var_f6e197390d7588a1.var_699d6504877fc92e;
  var_684e34adf320a7df = strtok(var_ac98151a05bac7a9, ",");

  foreach(zone in var_684e34adf320a7df) {
    function_c4644c35169fc31e(tolower(zone), zone, 50);
  }
}

function private function_1f368cc3ddf10edd(target, zone, cooldowntime) {
  activitytype = #"secure";
  activityname = hashcat(#"objective_", target);
  activity = spawnStruct();
  activity.activitytype = activitytype;
  activity.activityname = activityname;
  activity.var_45e622ba19d5ec65 = zone;
  activity.var_14de5c0af315cc23 = cooldowntime;
  namespace_b657d0f19fdfbb9e::function_def6ea68b76bec9a(activity, &namespace_e965e5c30872dcae::function_4be998cd802fd4ec, &namespace_e965e5c30872dcae::function_dc45388a42fe7e, &namespace_e965e5c30872dcae::function_72fb79e8e2124f3, &namespace_e965e5c30872dcae::function_614baa9a0614b119, &namespace_e965e5c30872dcae::function_c9a15a0921a98c34, &namespace_e965e5c30872dcae::function_ab4e0b1bb14ffc51, {
    #location: namespace_e965e5c30872dcae::function_ab80adb41ddd9fc0(target), #name: activityname, #type: activitytype, #target: target
  });
}

function private function_e256757d4feb3ee2() {
  namespace_e965e5c30872dcae::init();
  var_f6e197390d7588a1 = level.var_85b177faa9935b2a.var_f6e197390d7588a1;
  var_df58514de0b4da38 = var_f6e197390d7588a1.var_2a3fbe801b0f7369;
  var_ebf1724b8329621e = strtok(var_df58514de0b4da38, ",");

  foreach(zone in var_ebf1724b8329621e) {
    function_1f368cc3ddf10edd("secure_" + tolower(zone), zone, 50);
  }
}

function function_ab382591cebc98b5(time, targetzone, var_f1ab8fa9b426e75b, playintro) {
  level endon(#"game_ended");

  if(!(isDefined(self) && isDefined(targetzone))) {
    return;
  }

  var_dfe89d34e1ff6972 = "_siege";

  if(self.activitytype == #"destroy") {
    var_dfe89d34e1ff6972 = "_destroy";
  } else if(self.activitytype == #"secure") {
    var_dfe89d34e1ff6972 = "_secure";
  }

  setomnvar("ui_objective_" + targetzone, 0);
  var_a39a0fc44190c2eb = 0;
  omnvar_utility::function_8b206c75cb7ad548("ui_objective_" + targetzone, var_a39a0fc44190c2eb, 14, self.objidnum);
  var_a39a0fc44190c2eb += 14;
  omnvar_utility::function_8b206c75cb7ad548("ui_objective_" + targetzone, var_a39a0fc44190c2eb, 1, var_f1ab8fa9b426e75b);
  var_a39a0fc44190c2eb += 1;
  omnvar_utility::function_8b206c75cb7ad548("ui_objective_" + targetzone, var_a39a0fc44190c2eb, 2, function_54c6566e8feaaba8(var_dfe89d34e1ff6972));
  gameobjects::setobjectivestatusicons("waypoint_locked" + var_dfe89d34e1ff6972);
  objective_setplayintro(self.objidnum, playintro);
  objidpoolmanager::function_a9c7f671147b1e21(self.objidnum, level.var_1552790994371de7);
  origin = self.trigger.origin ?? self.origin;
  var_5bd2fa07aad9409d = function_3dd719204d305955(self.activitytype);
  skirmish_util::function_f0219df3de59b8fc(var_5bd2fa07aad9409d, origin, 2000);
  var_84cb828962fb6769 = namespace_b657d0f19fdfbb9e::function_25bc283988806076() < level.var_85b177faa9935b2a.var_c031fd8f048e31b9;

  if(level.var_8f31e0730d6d5aec != 0 || var_84cb828962fb6769) {
    gameobjects::allowuse("none");
    setomnvar("ui_skrTimer", gettime() + int(level.var_8f31e0730d6d5aec * 1000));
    objective_lock(self.objidnum, 1);
    wait time;
  } else {
    waitframe();
  }

  objective_lock(self.objidnum, 0);
  gameobjects::allowuse("any");
}

function private function_54c6566e8feaaba8(var_dfe89d34e1ff6972) {
  switch (var_dfe89d34e1ff6972) {
    case #"hash_e0c8e7af9e0c7b71":
      return 0;
    case #"hash_966a26dd2a14ad50":
      return 1;
    case #"hash_e8d2b3e58df21bd3":
      return 2;
    default:
      break;
  }
}

function private function_3dd719204d305955(activitytype) {
  switch (activitytype) {
    case #"dom":
      return "obj_siege_available";
    case #"secure":
      return "obj_transmit_available";
    case #"destroy":
      return "obj_sabotage_available";
    default:
      break;
  }
}