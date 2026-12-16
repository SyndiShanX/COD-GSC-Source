/********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\br_metal_detector.gsc
********************************************/

#using script_353e34c229ca1589;
#using script_50a639638e0e98f7;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\common\vehicle_occupancy;
#using scripts\mp\flags;
#using scripts\mp\loot\common_item;

#namespace br_metal_detector;

function init() {
  if(!getdvarint(@ "hash_4dd644182bf6c698", 1)) {
    return;
  }

  thread metalinit();
}

function metalinit() {
  level endon(#"game_ended");
  scriptbundle = game_utility_mp::function_cb7ed8e67866f9d0("metaldetectorrewards");
  triggers = getnoentvolumearray("metalalarm", #script_noteworthy);

  foreach(trigger in triggers) {
    trigger.detector = function_73eac604ff999e59(trigger.target);

    if(scriptbundle) {
      trigger.detector.dropstruct = function_abb69c0a47927d0f(trigger.detector.target);
      trigger.detector.rewarddata = scriptbundle;
    }
  }

  flags::function_2f3408423ccc9b2e("prematch_fade_done");
  wait 1;

  foreach(trigger in triggers) {
    if(isDefined(trigger.detector)) {
      trigger thread function_aec53d4c3cc29518();
    }
  }
}

function function_aec53d4c3cc29518() {
  level endon(#"game_ended");

  while(true) {
    self waittill(#"trigger", var_70028c1616e6ef89);
    dlog_recordevent("dlog_event_br_metal_detector", ["detector_x", self.origin[0], "detector_y", self.origin[1], "detector_z", self.origin[2]]);
    startalarm(var_70028c1616e6ef89);
  }
}

function function_73eac604ff999e59(targetname) {
  [ent] = getentitylessscriptablearray(targetname, #targetname);
  return ent;
}

function function_abb69c0a47927d0f(targetname) {
  struct = utility::getStruct(targetname);
  return struct;
}

function startalarm(var_70028c1616e6ef89) {
  level endon(#"game_ended");

  if(!isDefined(self.detector)) {
    return;
  }

  if(var_70028c1616e6ef89 vehicle::is_vehicle()) {
    var_70028c1616e6ef89 = vehicle_occupancy::get_driver(var_70028c1616e6ef89);
  }

  if(isPlayer(var_70028c1616e6ef89)) {
    var_70028c1616e6ef89 thread namespace_c43ccd41fe1b590b::ping(3000, 3000, 2000);

    if(self.detector.rewarddata) {
      var_edb960791061d05b = self.detector function_823b458d31144403(var_70028c1616e6ef89);
    }
  }

  if(var_edb960791061d05b) {
    self.detector setscriptablepartstate("root", "special", 1);
  } else {
    self.detector setscriptablepartstate("root", "on", 1);
  }

  wait 5;
  self.detector setscriptablepartstate("root", "off", 1);
}

function function_823b458d31144403(player) {
  if(!isDefined(self.var_e482e9944664434f)) {
    self.var_e482e9944664434f = [];
  }

  if(!isDefined(self.var_e482e9944664434f[player.name])) {
    self.var_e482e9944664434f[player.name] = 0;
  }

  self.var_e482e9944664434f[player.name] += 1;

  if(self.var_e482e9944664434f[player.name] == self.rewarddata.var_8db11a4c9838f427) {
    function_4eaad4eb2df5ffc2(player);
    return true;
  }

  return false;
}

function function_4eaad4eb2df5ffc2(player) {
  rewards = function_39b4eb86f68511df(player);

  foreach(rewardstruct in rewards) {
    var_91bae75dd082e3a5 = hashcat(%"itemspawnentry:", rewardstruct.reward);
    spawnoptions = common_item::function_65c7b093a7001815(self.dropstruct.origin, self.dropstruct.angles);
    common_item::function_61c2c0251e742ffd(var_91bae75dd082e3a5, rewardstruct.quantity, spawnoptions);
  }
}

function function_39b4eb86f68511df(player) {
  rewards = [];

  foreach(reward in self.rewarddata.rewardstruct) {
    if(reward.var_fc9a7d4e35cf48cc == "nothing" || player common_item::function_c4c43ebb7aa636dc(reward.var_fc9a7d4e35cf48cc)) {
      rewards[rewards.size] = {
        #quantity: reward.quantity, #reward: reward.var_4a6d0f8ee7ca8bb3
      };
    }
  }

  return rewards;
}