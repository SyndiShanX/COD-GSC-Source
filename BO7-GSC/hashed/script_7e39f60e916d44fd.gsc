/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7e39f60e916d44fd.gsc
**********************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_1e11556dad6c9df0;
#using script_53d999e26576a580;
#using scripts\mp\br\gametypes\br_circle_util.gsc;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\activity_nexus\activity_participation;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_f76e0a6e87a3263e;

function private autoexec __init__system__() {
  system::register(#"hash_8750de72a4a527a1", [#"hash_df54e8756799f66b", #"activity_common"], &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  activity_common::registeractivitytype("BR_BLACK_MARKET_CACHES", &activity_type_init);
}

function activity_type_init() {
  activity_common::function_944074f3079c1d4e("BR_BLACK_MARKET_CACHES", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("BR_BLACK_MARKET_CACHES", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("BR_BLACK_MARKET_CACHES", 2, &activity_ended);
  activity_common::function_944074f3079c1d4e("BR_BLACK_MARKET_CACHES", 3, &function_d4acef179eb9f9b2);
  activity_common::function_2dd4f07fa5c3e911("PlayerLeave", &namespace_5c4d20478f7c27fb::function_d0dded8c467ac5dd, "BR_BLACK_MARKET_CACHES");

  debug_init();
}

function activity_setup() {
  self endon(#"activity_ended");
  self endon(#"hash_feddefa325166496");
  self.var_332f929de1894b2b = namespace_9085ae059032a84f::function_9129cd8075c85c09(self);
  self.var_49571e198eba80d5 = function_61359d320c3ba96b();
  activity_instance_common::function_46135a69bddfec2c(self);
}

function activity_begin() {
  self endon(#"activity_ended");
  self endon(#"hash_feddefa325166496");
  self.var_fb665873f67ee6ae = 0;
  self.var_a036744e99b661b5 = function_9596a5aa0e3fbb7f(self.playerparticipants[0].origin, self.var_332f929de1894b2b);

  if(!isDefined(self.var_a036744e99b661b5)) {
    self.var_e31e2f92f674112e = 1;
    activity_instance_common::endactivity(self, 0);
    return;
  }

  self.var_a036744e99b661b5 = function_eab9c1ff0b0af8c0(self.var_a036744e99b661b5);

  if(!isDefined(self.var_a036744e99b661b5)) {
    self.var_e31e2f92f674112e = 1;
    activity_instance_common::endactivity(self, 0);
    return;
  }

  self.var_a72ac4dda42a6b4e = level.poi[self.var_a036744e99b661b5]["calloutIndex"];

  if(self.varianttag == "black_market_caches") {
    self.numcaches = getdvarint(@ "hash_d90630f1f41f6534", self.var_332f929de1894b2b.numcaches);
  } else {
    self.numcaches = getdvarint(@ "hash_d90633f1f41f6bcd", self.var_332f929de1894b2b.numcaches);
  }

  if(isDefined(self.var_a036744e99b661b5)) {
    namespace_70c4296a886e21fb::function_ddf1721f0c3ff96d(self.var_f118922d6f1d1e00, self.objectiveindex, self.var_fb665873f67ee6ae, self.numcaches, self.var_a72ac4dda42a6b4e);
  } else {
    namespace_70c4296a886e21fb::function_ddf1721f0c3ff96d(self.var_f118922d6f1d1e00, self.objectiveindex, self.var_fb665873f67ee6ae, self.numcaches);
  }

  self.callbackparams = {
    #activity: self
  };
  level callback::add(#"cache_opened", &function_4866044da4d91cd8, self.callbackparams);
}

function activity_ended() {
  self endon(#"hash_feddefa325166496");
  succeeded = activity_instance_common::function_6bb0be4a3940d6e3(self);

  if(succeeded) {
    level callback::callback(self.var_22a9c219c2481d20, {
      #activity: self, #team: self.team
    });
  }

  if(level callback::exists(#"cache_opened", &function_4866044da4d91cd8, self.callbackparams)) {
    level callback::remove(#"cache_opened", &function_4866044da4d91cd8, self.callbackparams);
  }
}

function function_d4acef179eb9f9b2() {
  activity = self;
  activity endon(#"hash_feddefa325166496");
}

function private function_61359d320c3ba96b() {
  var_a8b0b519824cb8a4 = [];
  var_a8b0b519824cb8a4["saw_island_town site_1"] = ["saw_island_town site_1", "saw_island_graveyard site_9", "saw_island_overlook site_10"];
  var_a8b0b519824cb8a4["saw_island_winery site_2"] = ["saw_island_winery site_2", "saw_island_pier site_6", "saw_island_bay site_7"];
  var_a8b0b519824cb8a4["saw_island_grotto site_3"] = ["saw_island_grotto site_3", "saw_island_smugglers_cove site_4", "saw_island_lighthouse site_5"];
  var_a8b0b519824cb8a4["saw_island_keep site_8"] = ["saw_island_keep site_8", "saw_island_gatehouse site_0", "saw_island_terraces site_11"];
  return var_a8b0b519824cb8a4;
}

function function_4866044da4d91cd8(params, additional_params) {
  player = params.player;
  poi = player.closestpoi;
  activity = additional_params.activity;

  if(!activity_participation::function_e7fc1202ac164928(activity, player)) {
    return;
  }

  printtoscreen2d(100, 620, poi, (1, 0, 1), 2, 120);

  if(!isDefined(activity)) {
    return;
  }

  if(getdvarint(@ "hash_64b68ea0b1734701", 0)) {
    return;
  }

  if(activity.completed) {
    return;
  }

  if(isDefined(activity.var_a036744e99b661b5)) {
    if(!arraycontains(activity.var_49571e198eba80d5[activity.var_a036744e99b661b5], poi)) {
      return;
    }
  }

  activity.var_fb665873f67ee6ae++;
  activity namespace_70c4296a886e21fb::function_538557e757f948f0(activity.var_f118922d6f1d1e00, activity.var_fb665873f67ee6ae);
  namespace_70c4296a886e21fb::function_89707e63629ff7e6(activity.team, activity.varianttag, string(activity.var_fb665873f67ee6ae) + " / " + string(activity.numcaches) + " caches looted in " + string(activity.var_a036744e99b661b5));

  if(activity.var_fb665873f67ee6ae >= activity.numcaches) {
    activity.completed = 1;
    activity_instance_common::endactivity(activity, 1);
  }
}

function function_9596a5aa0e3fbb7f(origin, paramstruct) {
  var_82f328043bfc2aa9 = [];
  var_a036744e99b661b5 = undefined;

  foreach(poi in level.poi) {
    if(!arraycontains(getarraykeys(poi), "calloutIndex")) {
      continue;
    }

    poiorigin = level.poi_origins[poi["name"]];
    dist = distance2d(poiorigin, origin);

    if(dist > paramstruct.poimaxdist) {
      continue;
    }

    if(!level.br_circle_disabled) {
      var_fe0c4908619f7ec1 = br_circle_util::function_472c93858e491e0a(poiorigin);
      var_c74854bee54101e2 = br_circle_util::function_b880c0f9998fdd69(var_fe0c4908619f7ec1);
      traveltime = dist / 190;
      var_c74854bee54101e2 -= traveltime;

      if(var_c74854bee54101e2 > paramstruct.var_540b35ff024488bc) {
        var_82f328043bfc2aa9[var_82f328043bfc2aa9.size] = poi;
      }
    }
  }

  var_a036744e99b661b5 = utility::array_random(var_82f328043bfc2aa9);

  if(isDefined(var_a036744e99b661b5)) {
    var_a036744e99b661b5 = var_a036744e99b661b5["name"];
  }

  return var_a036744e99b661b5;
}

function function_eab9c1ff0b0af8c0(poiname) {
  foreach(bucket in getarraykeys(self.var_49571e198eba80d5)) {
    if(arraycontains(self.var_49571e198eba80d5[bucket], poiname)) {
      return bucket;
    }
  }
}

function function_ffee4e1954901f64() {
  while(true) {
    if(self.var_fb665873f67ee6ae >= self.numcaches) {
      printtoscreen2d(50, 620, "<dev string:x24>" + self.var_a036744e99b661b5 + "<dev string:x36>" + self.var_fb665873f67ee6ae + "<dev string:x39>" + self.numcaches, (0, 1, 0), 2, 120);
      return;
    }

    printtoscreen2d(50, 620, "<dev string:x24>" + self.var_a036744e99b661b5 + "<dev string:x36>" + self.var_fb665873f67ee6ae + "<dev string:x39>" + self.numcaches, (1, 1, 1), 2, 22);
    wait 1;
  }
}

function debug_init() {
  devgui::function_9082edeb5db93280("<dev string:x3b>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x5c>", "<dev string:x69>", &function_956312d63f9084c9);
  devgui::function_77df7fe7dd273e10();
}

function function_956312d63f9084c9() {
  var_657a3abce2509b48 = activity_participation::function_e8eabd79cc49540e(level.players[0], ["<dev string:x8b>"]);

  if(var_657a3abce2509b48.size == 0) {
    return;
  }

  var_755a8570cb0ec451 = level.activities.instances[getfirstarraykey(var_657a3abce2509b48)];
  var_755a8570cb0ec451.var_fb665873f67ee6ae++;
  var_755a8570cb0ec451 namespace_70c4296a886e21fb::function_538557e757f948f0(var_755a8570cb0ec451.var_f118922d6f1d1e00, var_755a8570cb0ec451.var_fb665873f67ee6ae);

  if(var_755a8570cb0ec451.var_fb665873f67ee6ae >= var_755a8570cb0ec451.numcaches) {
    var_755a8570cb0ec451.var_fb665873f67ee6ae = var_755a8570cb0ec451.numcaches;
    var_755a8570cb0ec451.completed = 1;
    activity_instance_common::endactivity(var_755a8570cb0ec451, 1);
  }
}

# /