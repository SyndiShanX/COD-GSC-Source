/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2cd9c77ea5ec96b1.gsc
**********************************************/

#using script_194f8050b4a6d3a1;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_1e11556dad6c9df0;
#using script_53d999e26576a580;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\activity_nexus\activity_participation;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\system;

#namespace namespace_b2d85e10aa6f6cd6;

function private autoexec __init__system__() {
  system::register(#"hash_b2c419b0cc40c74d", [#"hash_df54e8756799f66b", #"activity_common"], &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  activity_common::registeractivitytype("BR_BLACK_MARKET_CASH", &activity_type_init);
}

function activity_type_init() {
  activity_common::function_944074f3079c1d4e("BR_BLACK_MARKET_CASH", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("BR_BLACK_MARKET_CASH", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("BR_BLACK_MARKET_CASH", 2, &activity_ended);
  activity_common::function_944074f3079c1d4e("BR_BLACK_MARKET_CASH", 3, &function_d4acef179eb9f9b2);
  activity_common::function_2dd4f07fa5c3e911("PlayerLeave", &namespace_5c4d20478f7c27fb::function_d0dded8c467ac5dd, "BR_BLACK_MARKET_CASH");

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
  self.var_d3665ecdd7dbdb9e = 0;

  if(self.varianttag == "black_market_cash") {
    self.totalcash = getdvarint(@ "hash_9b3b583ef8794804", self.var_332f929de1894b2b.totalcash);
  } else {
    self.totalcash = getdvarint(@ "hash_9b3b5b3ef8794e9d", self.var_332f929de1894b2b.totalcash);
  }

  namespace_70c4296a886e21fb::function_ddf1721f0c3ff96d(self.var_f118922d6f1d1e00, self.objectiveindex, self.var_d3665ecdd7dbdb9e, self.totalcash * 10);
  self.callbackparams = {
    #activity: self
  };
  level callback::add("currency_add", &function_95091275685ffd3f, self.callbackparams);
}

function activity_ended() {
  self endon(#"hash_feddefa325166496");
  succeeded = activity_instance_common::function_6bb0be4a3940d6e3(self);

  if(succeeded) {
    level callback::callback(self.var_22a9c219c2481d20, {
      #activity: self, #team: self.team
    });
  }

  if(level callback::exists("currency_add", &function_95091275685ffd3f, self.callbackparams)) {
    level callback::remove("currency_add", &function_95091275685ffd3f, self.callbackparams);
  }
}

function function_d4acef179eb9f9b2() {
  activity = self;
  activity endon(#"hash_feddefa325166496");
}

function function_95091275685ffd3f(params, additionalparams) {
  activity = additionalparams.activity;

  if(!activity_participation::function_e7fc1202ac164928(activity, self)) {
    return;
  }

  foreach(player in teams::getteamdata(activity.team, "players")) {
    if(params.originalowner == player) {
      return;
    }
  }

  activity.var_d3665ecdd7dbdb9e += params.amount;
  activity namespace_70c4296a886e21fb::function_538557e757f948f0(activity.var_f118922d6f1d1e00, activity.var_d3665ecdd7dbdb9e * 10);
  namespace_70c4296a886e21fb::function_89707e63629ff7e6(activity.team, activity.varianttag, string(activity.var_d3665ecdd7dbdb9e) + " / " + string(activity.totalcash) + " cash acquired.");

  if(activity.var_d3665ecdd7dbdb9e >= activity.totalcash) {
    activity.completed = 1;
    activity_instance_common::endactivity(activity, 1);
  }
}

function debug_init() {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x43>", "<dev string:x51>", &function_4ff54d62955774ae);
  devgui::function_77df7fe7dd273e10();
}

function function_4ff54d62955774ae() {
  var_657a3abce2509b48 = activity_participation::function_e8eabd79cc49540e(level.players[0], ["<dev string:x71>"]);

  if(var_657a3abce2509b48.size == 0) {
    return;
  }

  var_5630806034de7e30 = level.activities.instances[getfirstarraykey(var_657a3abce2509b48)];
  var_5630806034de7e30.var_d3665ecdd7dbdb9e += 100;
  var_5630806034de7e30 namespace_70c4296a886e21fb::function_538557e757f948f0(var_5630806034de7e30.var_f118922d6f1d1e00, var_5630806034de7e30.var_d3665ecdd7dbdb9e * 10);

  if(var_5630806034de7e30.var_d3665ecdd7dbdb9e >= var_5630806034de7e30.totalcash) {
    var_5630806034de7e30.var_d3665ecdd7dbdb9e = var_5630806034de7e30.totalcash;
    var_5630806034de7e30.completed = 1;
    activity_instance_common::endactivity(var_5630806034de7e30, 1);
  }
}

# /