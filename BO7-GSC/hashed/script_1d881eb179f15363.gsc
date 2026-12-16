/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1d881eb179f15363.gsc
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
#using scripts\common\utility;

#namespace namespace_7ad9cbe2c0bff27c;

function private autoexec __init__system__() {
  system::register(#"hash_624a636cf3789bd1", [#"hash_df54e8756799f66b", #"activity_common"], &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  if(!getdvarint(@ "hash_b52008cdf9519943", 0)) {
    activity_common::registeractivitytype("BR_BLACK_MARKET_CONTRACTS", &activity_type_init);
  }
}

function activity_type_init() {
  activity_common::function_944074f3079c1d4e("BR_BLACK_MARKET_CONTRACTS", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("BR_BLACK_MARKET_CONTRACTS", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("BR_BLACK_MARKET_CONTRACTS", 2, &activity_ended);
  activity_common::function_944074f3079c1d4e("BR_BLACK_MARKET_CONTRACTS", 3, &function_d4acef179eb9f9b2);
  activity_common::function_2dd4f07fa5c3e911("PlayerLeave", &namespace_5c4d20478f7c27fb::function_d0dded8c467ac5dd, "BR_BLACK_MARKET_CONTRACTS");

  debug_init();
}

function activity_setup() {
  self endon(#"activity_ended");
  self endon(#"hash_feddefa325166496");
  self.var_332f929de1894b2b = namespace_9085ae059032a84f::function_9129cd8075c85c09(self);
  self.var_402b146c4404c7f0 = function_8f7d865c9c300d81();
  activity_instance_common::function_46135a69bddfec2c(self);
}

function activity_begin() {
  self endon(#"activity_ended");
  self endon(#"hash_feddefa325166496");
  self.contractscompleted = 0;

  if(self.varianttag == "black_market_contracts") {
    self.numcontracts = getdvarint(@ "hash_b550436bfd53a38a", self.var_332f929de1894b2b.numcontracts);
  } else {
    self.numcontracts = getdvarint(@ "hash_b550426bfd53a157", self.var_332f929de1894b2b.numcontracts);
  }

  if(self.var_332f929de1894b2b.var_d91897edd107c4be) {
    namespace_70c4296a886e21fb::function_ddf1721f0c3ff96d(self.var_f118922d6f1d1e00, self.objectiveindex, self.contractscompleted, self.numcontracts);
  } else {
    var_4672a32fbdbd1d35 = self.var_402b146c4404c7f0[self.var_ab952647bf460c19];
    namespace_70c4296a886e21fb::function_ddf1721f0c3ff96d(self.var_f118922d6f1d1e00, self.objectiveindex, self.contractscompleted, self.numcontracts, var_4672a32fbdbd1d35);
  }

  self.callbackparams = {
    #activity: self
  };
  level callback::add(#"hash_de2a1126daab1985", &function_e90e8fcdf6edc4b8, self.callbackparams);
}

function activity_ended() {
  self endon(#"hash_feddefa325166496");
  succeeded = activity_instance_common::function_6bb0be4a3940d6e3(self);

  if(succeeded) {
    level callback::callback(self.var_22a9c219c2481d20, {
      #activity: self, #team: self.team
    });
  }

  if(level callback::exists(#"hash_de2a1126daab1985", &function_e90e8fcdf6edc4b8, self.callbackparams)) {
    level callback::remove(#"hash_de2a1126daab1985", &function_e90e8fcdf6edc4b8, self.callbackparams);
  }
}

function function_d4acef179eb9f9b2() {
  activity = self;
  activity endon(#"hash_feddefa325166496");
}

function private function_8f7d865c9c300d81() {
  var_b177d6712677b1d3 = [];
  var_b177d6712677b1d3["recon"] = 1;
  var_b177d6712677b1d3["scavenger"] = 2;
  var_b177d6712677b1d3["assassination"] = 3;
  return var_b177d6712677b1d3;
}

function private function_9d639ae674358c55() {
  if(self.var_332f929de1894b2b.var_d91897edd107c4be) {
    var_9562e645b698873 = 0;

    foreach(tablet in level.var_24ce2fa3f4e798ce.var_df0d8fea00c79675) {
      if(tablet.associatedactivityinstance.varianttag != "black_market_recon") {
        var_9562e645b698873++;
      }
    }

    if(var_9562e645b698873 < self.var_332f929de1894b2b.numcontracts + 2) {
      return;
    }

    return level.var_24ce2fa3f4e798ce.var_df0d8fea00c79675[0].associatedactivityinstance.varianttag;
  }

  var_21ad79613fd6d505 = [];

  foreach(tablet in level.var_24ce2fa3f4e798ce.var_df0d8fea00c79675) {
    var_21ad79613fd6d505 = arraycombineunique(var_21ad79613fd6d505, [tablet.associatedactivityinstance.varianttag]);
  }

  var_21ad79613fd6d505 = arrayremove(var_21ad79613fd6d505, "black_market_recon");
  var_e747428d37b4d19f = arrayintersection(getarraykeys(self.var_402b146c4404c7f0), var_21ad79613fd6d505);

  if(var_e747428d37b4d19f.size == 0) {
    return;
  }

  return utility::array_random(var_e747428d37b4d19f);
}

function function_e90e8fcdf6edc4b8(params, additional_params) {
  activity = additional_params.activity;

  if(!activity_participation::function_e7fc1202ac164928(activity, self.var_ca369031b554da2f)) {
    return;
  }

  if(!isDefined(activity)) {
    return;
  }

  if(activity.completed) {
    return;
  }

  if(isDefined(activity.var_ab952647bf460c19)) {
    if(params.contract.varianttag != activity.var_ab952647bf460c19) {
      return;
    }
  }

  activity.contractscompleted++;
  activity namespace_70c4296a886e21fb::function_538557e757f948f0(activity.var_f118922d6f1d1e00, activity.contractscompleted);
  namespace_70c4296a886e21fb::function_89707e63629ff7e6(activity.team, activity.varianttag, string(activity.contractscompleted) + " / " + string(activity.numcontracts) + " contracts completed.");

  if(activity.contractscompleted >= activity.numcontracts) {
    activity.completed = 1;
    activity_instance_common::endactivity(activity, 1);
  }
}

function function_ffee4e1954901f64() {
  while(true) {
    if(self.contractscompleted >= self.numcontracts) {
      printtoscreen2d(50, 700, "<dev string:x24>" + self.var_ab952647bf460c19 + "<dev string:x2e>" + self.contractscompleted + "<dev string:x3a>" + self.numcontracts, (0, 1, 0), 2, 120);
      return;
    }

    printtoscreen2d(50, 700, "<dev string:x24>" + self.var_ab952647bf460c19 + "<dev string:x2e>" + self.contractscompleted + "<dev string:x3a>" + self.numcontracts, (1, 1, 1), 2, 22);
    wait 1;
  }
}

function debug_init() {
  devgui::function_9082edeb5db93280("<dev string:x3c>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x60>", "<dev string:x74>", &function_4b36b12fd91e4b89);
  devgui::function_77df7fe7dd273e10();
}

function function_4b36b12fd91e4b89() {
  var_657a3abce2509b48 = activity_participation::function_e8eabd79cc49540e(level.players[0], ["<dev string:x91>"]);

  if(var_657a3abce2509b48.size == 0) {
    return;
  }

  var_83ec7ec64f1b8a11 = level.activities.instances[getfirstarraykey(var_657a3abce2509b48)];
  var_83ec7ec64f1b8a11.contractscompleted++;
  var_83ec7ec64f1b8a11 namespace_70c4296a886e21fb::function_538557e757f948f0(var_83ec7ec64f1b8a11.var_f118922d6f1d1e00, var_83ec7ec64f1b8a11.contractscompleted);

  if(var_83ec7ec64f1b8a11.contractscompleted >= var_83ec7ec64f1b8a11.numcontracts) {
    var_83ec7ec64f1b8a11.contractscompleted = var_83ec7ec64f1b8a11.numcontracts;
    var_83ec7ec64f1b8a11.completed = 1;
    activity_instance_common::endactivity(var_83ec7ec64f1b8a11, 1);
  }
}

# /