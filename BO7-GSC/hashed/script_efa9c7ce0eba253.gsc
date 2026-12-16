/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_efa9c7ce0eba253.gsc
*********************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_1e11556dad6c9df0;
#using script_53d999e26576a580;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\activity_nexus\activity_participation;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\system;

#namespace namespace_9eda279697eec838;

function private autoexec __init__system__() {
  system::register(#"hash_b11aaa87aa2ed815", [#"hash_df54e8756799f66b", #"activity_common"], &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  activity_common::registeractivitytype("BR_BLACK_MARKET_KILLSTREAKS", &activity_type_init);
}

function activity_type_init() {
  activity_common::function_944074f3079c1d4e("BR_BLACK_MARKET_KILLSTREAKS", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("BR_BLACK_MARKET_KILLSTREAKS", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("BR_BLACK_MARKET_KILLSTREAKS", 2, &activity_ended);
  activity_common::function_944074f3079c1d4e("BR_BLACK_MARKET_KILLSTREAKS", 3, &function_d4acef179eb9f9b2);
  activity_common::function_2dd4f07fa5c3e911("PlayerLeave", &namespace_5c4d20478f7c27fb::function_d0dded8c467ac5dd, "BR_BLACK_MARKET_KILLSTREAKS");

  debug_init();
}

function activity_setup() {
  self endon(#"activity_ended");
  self endon(#"hash_feddefa325166496");
  self.var_332f929de1894b2b = namespace_9085ae059032a84f::function_9129cd8075c85c09(self);
  activity_instance_common::function_46135a69bddfec2c(self);
}

function activity_begin() {
  self endon(#"activity_ended");
  self endon(#"hash_feddefa325166496");
  self.var_ff07033f3df7e524 = 0;

  if(self.varianttag == "black_market_killstreaks") {
    self.var_5a090801dcf79f15 = getdvarint(@ "hash_9ca127d137468ba6", self.var_332f929de1894b2b.var_5a090801dcf79f15);
  } else {
    self.var_5a090801dcf79f15 = getdvarint(@ "hash_9ca126d137468973", self.var_332f929de1894b2b.var_5a090801dcf79f15);
  }

  namespace_70c4296a886e21fb::function_ddf1721f0c3ff96d(self.var_f118922d6f1d1e00, self.objectiveindex, self.var_ff07033f3df7e524, self.var_5a090801dcf79f15);
  self.callbackparams = {
    #activity: self
  };
  level callback::add(#"hash_dddba5a09a399291", &function_ff4866dd53769f06, self.callbackparams);
}

function activity_ended() {
  self endon(#"hash_feddefa325166496");
  succeeded = activity_instance_common::function_6bb0be4a3940d6e3(self);

  if(succeeded) {
    level callback::callback(self.var_22a9c219c2481d20, {
      #activity: self, #team: self.team
    });
  }

  if(level callback::exists(#"hash_dddba5a09a399291", &function_ff4866dd53769f06, self.callbackparams)) {
    level callback::remove(#"hash_dddba5a09a399291", &function_ff4866dd53769f06, self.callbackparams);
  }
}

function function_d4acef179eb9f9b2() {
  activity = self;
  activity endon(#"hash_feddefa325166496");
}

function function_ff4866dd53769f06(params, additional_params) {
  activity = additional_params.activity;

  if(!activity_participation::function_e7fc1202ac164928(activity, params.streakinfo.owner)) {
    return;
  }

  if(!isDefined(activity)) {
    return;
  }

  if(activity.completed) {
    return;
  }

  if(params.streakinfo.usedbefore) {
    return;
  }

  if(isDefined(params.streakinfo.var_245b79f81d8bea18)) {
    foreach(team in params.streakinfo.var_245b79f81d8bea18) {
      if(params.streakinfo.owner.team == team) {
        return;
      }
    }
  }

  activity.var_ff07033f3df7e524++;
  activity namespace_70c4296a886e21fb::function_538557e757f948f0(activity.var_f118922d6f1d1e00, activity.var_ff07033f3df7e524);
  namespace_70c4296a886e21fb::function_89707e63629ff7e6(activity.team, activity.varianttag, string(activity.var_ff07033f3df7e524) + " / " + string(activity.var_5a090801dcf79f15) + " killstreaks used.");

  if(activity.var_ff07033f3df7e524 >= activity.var_5a090801dcf79f15) {
    activity.completed = 1;
    activity_instance_common::endactivity(activity, 1);
  }
}

function debug_init() {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x4a>", "<dev string:x5e>", &function_b2c96f9aba99cef8);
  devgui::function_77df7fe7dd273e10();
}

function function_b2c96f9aba99cef8() {
  var_657a3abce2509b48 = activity_participation::function_e8eabd79cc49540e(level.players[0], ["<dev string:x80>"]);

  if(var_657a3abce2509b48.size == 0) {
    return;
  }

  var_6a378f7aabc9955 = level.activities.instances[getfirstarraykey(var_657a3abce2509b48)];
  var_6a378f7aabc9955.var_ff07033f3df7e524++;
  var_6a378f7aabc9955 namespace_70c4296a886e21fb::function_538557e757f948f0(var_6a378f7aabc9955.var_f118922d6f1d1e00, var_6a378f7aabc9955.var_ff07033f3df7e524);

  if(var_6a378f7aabc9955.var_ff07033f3df7e524 >= var_6a378f7aabc9955.var_5a090801dcf79f15) {
    var_6a378f7aabc9955.var_ff07033f3df7e524 = var_6a378f7aabc9955.var_5a090801dcf79f15;
    var_6a378f7aabc9955.completed = 1;
    activity_instance_common::endactivity(var_6a378f7aabc9955, 1);
  }
}

# /