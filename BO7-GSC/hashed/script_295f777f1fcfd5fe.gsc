/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_295f777f1fcfd5fe.gsc
**********************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_1e11556dad6c9df0;
#using script_53d999e26576a580;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\activity_nexus\activity_participation;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\system;

#namespace namespace_29a6ee527bfd2e4d;

function private autoexec __init__system__() {
  system::register(#"hash_3253b7d650a05c6a", [#"hash_df54e8756799f66b", #"activity_common"], &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  activity_common::registeractivitytype("BR_BLACK_MARKET_MARK_TARGETS", &activity_type_init);
}

function activity_type_init() {
  activity_common::function_944074f3079c1d4e("BR_BLACK_MARKET_MARK_TARGETS", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("BR_BLACK_MARKET_MARK_TARGETS", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("BR_BLACK_MARKET_MARK_TARGETS", 2, &activity_ended);
  activity_common::function_944074f3079c1d4e("BR_BLACK_MARKET_MARK_TARGETS", 3, &function_d4acef179eb9f9b2);
  activity_common::function_2dd4f07fa5c3e911("PlayerLeave", &namespace_5c4d20478f7c27fb::function_d0dded8c467ac5dd, "BR_BLACK_MARKET_MARK_TARGETS");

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
  self.var_618c8737d4896cc4 = [];

  if(self.varianttag == "black_market_mark_targets") {
    self.var_3c1de40d110aed08 = getdvarint(@ "hash_a7a5eb3ed55504f1", self.var_332f929de1894b2b.var_3c1de40d110aed08);
  } else {
    self.var_3c1de40d110aed08 = getdvarint(@ "hash_a7a5e83ed554fe58", self.var_332f929de1894b2b.var_3c1de40d110aed08);
  }

  namespace_70c4296a886e21fb::function_ddf1721f0c3ff96d(self.var_f118922d6f1d1e00, self.objectiveindex, self.var_618c8737d4896cc4.size, self.var_3c1de40d110aed08);
  self.callbackparams = {
    #activity: self
  };
  level callback::add(#"hash_2fe6e340a46bbf0f", &function_6a97be8a0429cae2, self.callbackparams);
}

function activity_ended() {
  self endon(#"hash_feddefa325166496");
  succeeded = activity_instance_common::function_6bb0be4a3940d6e3(self);

  if(succeeded) {
    level callback::callback(self.var_22a9c219c2481d20, {
      #activity: self, #team: self.team
    });
  }

  if(level callback::exists(#"hash_8727d50d5602d56a", &function_6a97be8a0429cae2, self.callbackparams)) {
    level callback::remove(#"hash_8727d50d5602d56a", &function_6a97be8a0429cae2, self.callbackparams);
  }
}

function function_d4acef179eb9f9b2() {
  activity = self;
  activity endon(#"hash_feddefa325166496");
}

function function_6a97be8a0429cae2(params, additional_params) {
  activity = additional_params.activity;

  if(!activity_participation::function_e7fc1202ac164928(activity, self)) {
    return;
  }

  if(!isDefined(activity)) {
    return;
  }

  if(activity.completed) {
    return;
  }

  if(arraycontains(activity.var_618c8737d4896cc4, params.target)) {
    return;
  }

  activity.var_618c8737d4896cc4[activity.var_618c8737d4896cc4.size] = params.target;
  activity namespace_70c4296a886e21fb::function_538557e757f948f0(activity.var_f118922d6f1d1e00, activity.var_618c8737d4896cc4.size);
  namespace_70c4296a886e21fb::function_89707e63629ff7e6(activity.team, activity.varianttag, string(activity.var_618c8737d4896cc4.size) + " / " + string(activity.var_3c1de40d110aed08) + " targets marked.");

  if(activity.var_618c8737d4896cc4.size >= activity.var_3c1de40d110aed08) {
    activity.completed = 1;
    activity_instance_common::endactivity(activity, 1);
  }
}

function debug_init() {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x4b>", "<dev string:x59>", &function_3f3155ebbd3e16e5);
  devgui::function_77df7fe7dd273e10();
}

function function_3f3155ebbd3e16e5() {
  var_657a3abce2509b48 = activity_participation::function_e8eabd79cc49540e(level.players[0], ["<dev string:x78>"]);

  if(var_657a3abce2509b48.size == 0) {
    return;
  }

  var_8afdccbad20bf3d3 = level.activities.instances[getfirstarraykey(var_657a3abce2509b48)];
  var_8afdccbad20bf3d3.var_618c8737d4896cc4[var_8afdccbad20bf3d3.var_618c8737d4896cc4.size] = 1;
  var_8afdccbad20bf3d3 namespace_70c4296a886e21fb::function_538557e757f948f0(var_8afdccbad20bf3d3.var_f118922d6f1d1e00, var_8afdccbad20bf3d3.var_618c8737d4896cc4.size);

  if(var_8afdccbad20bf3d3.var_618c8737d4896cc4.size >= var_8afdccbad20bf3d3.var_3c1de40d110aed08) {
    var_8afdccbad20bf3d3.completed = 1;
    activity_instance_common::endactivity(var_8afdccbad20bf3d3, 1);
  }
}

# /