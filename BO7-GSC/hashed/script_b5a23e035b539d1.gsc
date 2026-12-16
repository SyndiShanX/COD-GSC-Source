/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_b5a23e035b539d1.gsc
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

#namespace namespace_a1ffebcc51fe544a;

function private autoexec __init__system__() {
  system::register(#"hash_47669b732d3050b7", [#"hash_df54e8756799f66b", #"activity_common"], &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  activity_common::registeractivitytype("BR_BLACK_MARKET_KILLS", &activity_type_init);
}

function activity_type_init() {
  activity_common::function_944074f3079c1d4e("BR_BLACK_MARKET_KILLS", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("BR_BLACK_MARKET_KILLS", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("BR_BLACK_MARKET_KILLS", 2, &activity_ended);
  activity_common::function_944074f3079c1d4e("BR_BLACK_MARKET_KILLS", 3, &function_d4acef179eb9f9b2);
  activity_common::function_2dd4f07fa5c3e911("PlayerLeave", &namespace_5c4d20478f7c27fb::function_d0dded8c467ac5dd, "BR_BLACK_MARKET_KILLS");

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
  self.kills = 0;

  switch (self.varianttag) {
    case #"hash_9f9d2db85caa3503":
      self.numkills = getdvarint(@ "hash_2fcbf0b061a60810", self.var_332f929de1894b2b.numkills);
      break;
    case #"hash_c749fb5a2d540296":
      self.numkills = getdvarint(@ "hash_2fcbf3b061a60ea9", self.var_332f929de1894b2b.numkills);
      break;
    case #"hash_4a55eca53bfe10f":
      self.numkills = getdvarint(@ "hash_9282d30e18d0a1e6", self.var_332f929de1894b2b.numkills);
      break;
    case #"hash_6bf7634831bfbc0b":
      self.numkills = getdvarint(@ "hash_7a9c39a0a304ad84", self.var_332f929de1894b2b.numkills);
      break;
    case #"hash_c556cf15a69cc3d1":
      self.numkills = getdvarint(@ "hash_7c816c9004a95296", self.var_332f929de1894b2b.numkills);
      break;
    case #"hash_938802bdda5ee16":
      self.numkills = getdvarint(@ "hash_c7d5dd850752d325", self.var_332f929de1894b2b.numkills);
      break;
    case #"hash_f998f916a5828c8e":
      self.numkills = getdvarint(@ "hash_62d4ce113e5081f5", self.var_332f929de1894b2b.numkills);
      break;
    default:
      self.numkills = self.var_332f929de1894b2b.numkills;
      break;
  }

  namespace_70c4296a886e21fb::function_ddf1721f0c3ff96d(self.var_f118922d6f1d1e00, self.objectiveindex, self.kills, self.var_332f929de1894b2b.numkills);
  self.callbackparams = {
    #activity: self
  };
  level callback::add(#"player_death", &on_player_death, self.callbackparams);
}

function activity_ended() {
  self endon(#"hash_feddefa325166496");
  succeeded = activity_instance_common::function_6bb0be4a3940d6e3(self);

  if(succeeded) {
    level callback::callback(self.var_22a9c219c2481d20, {
      #activity: self, #team: self.team
    });
  }

  if(level callback::exists(#"player_death", &on_player_death, self.callbackparams)) {
    level callback::remove(#"player_death", &on_player_death, self.callbackparams);
  }
}

function function_d4acef179eb9f9b2() {
  activity = self;
  activity endon(#"hash_feddefa325166496");
}

function on_player_death(params, additionalparams) {
  activity = additionalparams.activity;

  if(activity_participation::function_e7fc1202ac164928(activity, params.attacker)) {
    if(activity.completed) {
      return;
    }

    if(activity.varianttag == "black_market_kills_handcannon_t2" && params.objweapon.basename != "sat_ks_handcannon_wz") {
      return;
    }

    if(activity.varianttag == "black_market_kills_sniperdrone_t2" && params.objweapon.basename != "sat_sniper_drone_turret_wz" && params.objweapon.basename != "sat_sniper_drone_grenade_wz") {
      return;
    }

    if(activity.varianttag == "black_market_kills_melee_t2" && !(params.meansofdeath == "MOD_MELEE" || params.meansofdeath == "MOD_EXECUTION" || params.meansofdeath == "MOD_MELEE_TAKEDOWN" || params.meansofdeath == "MOD_MEATSHIELD" && self.var_ef87ada27c70ec5d == 9)) {
      return;
    }

    if(activity.varianttag == "black_market_kills_execution_t2" && !(params.meansofdeath == "MOD_EXECUTION" || params.meansofdeath == "MOD_MELEE_TAKEDOWN" || params.meansofdeath == "MOD_MEATSHIELD" && (self.var_ef87ada27c70ec5d == 0 || self.var_ef87ada27c70ec5d == 15))) {
      return;
    }

    if(activity.varianttag == "black_market_kills_explosive_t2" && !(params.meansofdeath == "MOD_GRENADE" || params.meansofdeath == "MOD_GRENADE_SPLASH" || params.meansofdeath == "MOD_PROJECTILE" || params.meansofdeath == "MOD_PROJECTILE_SPLASH" || params.meansofdeath == "MOD_EXPLOSIVE" || params.meansofdeath == "MOD_MEATSHIELD" && self.var_ef87ada27c70ec5d == 13)) {
      return;
    }

    activity.kills++;
    activity namespace_70c4296a886e21fb::function_538557e757f948f0(activity.var_f118922d6f1d1e00, activity.kills);
    namespace_70c4296a886e21fb::function_89707e63629ff7e6(activity.team, activity.varianttag, string(activity.kills) + " / " + string(activity.var_332f929de1894b2b.numkills) + " kills acquired.");

    if(activity.kills >= activity.var_332f929de1894b2b.numkills) {
      activity.completed = 1;
      activity_instance_common::endactivity(activity, 1);
    }
  }
}

function debug_init() {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x44>", "<dev string:x4d>", &function_e9dab2f816702373);
  devgui::function_77df7fe7dd273e10();
}

function function_e9dab2f816702373() {
  var_657a3abce2509b48 = activity_participation::function_e8eabd79cc49540e(level.players[0], ["<dev string:x69>"]);

  if(var_657a3abce2509b48.size == 0) {
    return;
  }

  var_520efb6861404c9f = level.activities.instances[getfirstarraykey(var_657a3abce2509b48)];
  var_520efb6861404c9f.kills++;
  var_520efb6861404c9f namespace_70c4296a886e21fb::function_538557e757f948f0(var_520efb6861404c9f.var_f118922d6f1d1e00, var_520efb6861404c9f.kills);

  if(var_520efb6861404c9f.kills >= var_520efb6861404c9f.var_332f929de1894b2b.numkills) {
    var_520efb6861404c9f.kills = var_520efb6861404c9f.var_332f929de1894b2b.numkills;
    var_520efb6861404c9f.completed = 1;
    activity_instance_common::endactivity(var_520efb6861404c9f, 1);
  }
}

# /