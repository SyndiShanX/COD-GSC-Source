/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_45b128a6ccd3aca6.gsc
**********************************************/

#using script_194f8050b4a6d3a1;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_1e11556dad6c9df0;
#using scripts\mp\interaction.gsc;
#using script_53d999e26576a580;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\activity_nexus\activity_participation;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\system;

#namespace namespace_d2448e8df22b73d5;

function private autoexec __init__system__() {
  system::register(#"hash_70290072bd609b4c", [#"hash_df54e8756799f66b", #"activity_common"], &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  activity_common::registeractivitytype("BR_BLACK_MARKET_COLLECT", &activity_type_init);
}

function activity_type_init() {
  activity_common::function_944074f3079c1d4e("BR_BLACK_MARKET_COLLECT", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("BR_BLACK_MARKET_COLLECT", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("BR_BLACK_MARKET_COLLECT", 2, &activity_ended);
  activity_common::function_944074f3079c1d4e("BR_BLACK_MARKET_COLLECT", 3, &function_d4acef179eb9f9b2);
  activity_common::function_2dd4f07fa5c3e911("PlayerLeave", &namespace_5c4d20478f7c27fb::function_d0dded8c467ac5dd, "BR_BLACK_MARKET_COLLECT");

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
  namespace_70c4296a886e21fb::function_ddf1721f0c3ff96d(self.var_f118922d6f1d1e00, self.objectiveindex, 0, 1);
  player = teams::getteamdata(self.team, "players")[0];
  var_927cac1bbe6eb0a2 = (self.var_332f929de1894b2b.var_67e9977636a04d7a, self.var_332f929de1894b2b.interactposy, self.var_332f929de1894b2b.var_67e9957636a04914);
  var_7361159f767cce20 = (self.var_332f929de1894b2b.var_88164be0522ed2d, self.var_332f929de1894b2b.var_88163be0522eafa, self.var_332f929de1894b2b.var_88162be0522e8c7);
  payload = [#"teamselect", player getentitynumber()];
  self.var_d3eedd9270a00f66 = spawnscriptable(self.var_332f929de1894b2b.var_d06c858ac180081f, var_927cac1bbe6eb0a2, var_7361159f767cce20, undefined, payload);
  self.var_d3eedd9270a00f66 setscriptablepartstate(self.var_332f929de1894b2b.var_d06c858ac180081f, "enabled");
  interaction::function_2558ae94964fd952(self.var_d3eedd9270a00f66, &function_5c0e5eb85d1f4798, undefined, undefined, &function_251d6067a9791c2e);
}

function activity_ended() {
  self endon(#"hash_feddefa325166496");
  succeeded = activity_instance_common::function_6bb0be4a3940d6e3(self);

  if(succeeded) {
    level callback::callback(self.var_22a9c219c2481d20, {
      #activity: self, #team: self.team
    });
  }

  self.var_d3eedd9270a00f66 freescriptable();
}

function function_d4acef179eb9f9b2() {
  activity = self;
  activity endon(#"hash_feddefa325166496");
}

function function_5c0e5eb85d1f4798(player) {
  var_657a3abce2509b48 = activity_participation::function_e8eabd79cc49540e(player, ["BR_BLACK_MARKET_COLLECT"]);

  if(var_657a3abce2509b48.size == 0) {
    return;
  }

  var_11e96a3502faa7d = level.activities.instances[getfirstarraykey(var_657a3abce2509b48)];

  if(var_11e96a3502faa7d.completed) {
    return;
  }

  var_11e96a3502faa7d namespace_70c4296a886e21fb::function_538557e757f948f0(var_11e96a3502faa7d.var_f118922d6f1d1e00, 1);
  var_11e96a3502faa7d.completed = 1;
  activity_instance_common::endactivity(var_11e96a3502faa7d, 1);
}

function function_251d6067a9791c2e(interact, player) {
  return {
    #string: &"MP_SAW_SM_ISLAND/SHADOWLINK_HIT_LIST_COLLECT_INTERACT", #type: "HINT_BUTTON"};
}

function debug_init() {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x46>", "<dev string:x53>", &function_8749506cf7047794);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x6e>", "<dev string:x82>", &function_2925c2df90f15aeb);
  devgui::function_77df7fe7dd273e10();
}

function function_8749506cf7047794() {
  var_657a3abce2509b48 = activity_participation::function_e8eabd79cc49540e(level.players[0], ["<dev string:xa9>"]);

  if(var_657a3abce2509b48.size == 0) {
    return;
  }

  var_11e96a3502faa7d = level.activities.instances[getfirstarraykey(var_657a3abce2509b48)];
  var_11e96a3502faa7d namespace_70c4296a886e21fb::function_538557e757f948f0(var_11e96a3502faa7d.var_f118922d6f1d1e00, 1);
  var_11e96a3502faa7d.completed = 1;
  activity_instance_common::endactivity(var_11e96a3502faa7d, 1);
}

function function_2925c2df90f15aeb() {
  sphere(level.var_ab06be8f65123f71.var_d3eedd9270a00f66.origin, 25, (0, 0, 1), 0, 600);
}

# /