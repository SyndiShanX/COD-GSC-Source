/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_39271b342241076.gsc
*********************************************/

#using script_194f8050b4a6d3a1;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using scripts\mp\br\gametypes\br_contract_manager.gsc;
#using script_1e11556dad6c9df0;
#using scripts\mp\interaction.gsc;
#using scripts\mp\currency.gsc;
#using script_53d999e26576a580;
#using scripts\mp\br\gametypes\br_circle_util.gsc;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\activity_nexus\activity_participation;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\poi;

#namespace namespace_c2dda4c92d198b81;

function private autoexec __init__system__() {
  system::register(#"hash_1c99b525935b8884", [#"hash_df54e8756799f66b", #"activity_common"], &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  activity_common::registeractivitytype("BR_BLACK_MARKET_DEPOSIT", &activity_type_init);
}

function activity_type_init() {
  activity_common::function_944074f3079c1d4e("BR_BLACK_MARKET_DEPOSIT", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("BR_BLACK_MARKET_DEPOSIT", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("BR_BLACK_MARKET_DEPOSIT", 2, &activity_ended);
  activity_common::function_944074f3079c1d4e("BR_BLACK_MARKET_DEPOSIT", 3, &function_d4acef179eb9f9b2);
  activity_common::function_2dd4f07fa5c3e911("PlayerLeave", &namespace_5c4d20478f7c27fb::function_d0dded8c467ac5dd, "BR_BLACK_MARKET_DEPOSIT");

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
  self.var_a6fd3d73f64bba70 = 0;

  if(self.varianttag == "black_market_deposit") {
    self.totalcash = getdvarint(@ "hash_55c7bf8e8be3ae1d", self.var_332f929de1894b2b.totalcash);
  } else {
    self.totalcash = getdvarint(@ "hash_55c7bc8e8be3a784", self.var_332f929de1894b2b.totalcash);
  }

  self.var_1456a5c4a368ab40 = function_9df7c275a5add39(self.playerparticipants[0].origin, self.var_332f929de1894b2b);

  if(!isDefined(self.var_1456a5c4a368ab40)) {
    self.var_e31e2f92f674112e = 1;
    activity_instance_common::endactivity(self, 0);
    return;
  }

  var_a036744e99b661b5 = function_59fa963e5daaf84c(self.var_1456a5c4a368ab40);
  self.var_a72ac4dda42a6b4e = level.poi[var_a036744e99b661b5]["calloutIndex"];
  namespace_70c4296a886e21fb::function_ddf1721f0c3ff96d(self.var_f118922d6f1d1e00, self.objectiveindex, self.var_a6fd3d73f64bba70, self.totalcash * 10, self.var_a72ac4dda42a6b4e);
  player = teams::getteamdata(self.team, "players")[0];
  var_8bb8d558a77977c2 = (self.var_1456a5c4a368ab40[0], self.var_1456a5c4a368ab40[1], self.var_1456a5c4a368ab40[2]);
  payload = [#"teamselect", player getentitynumber()];
  self.var_1ec041e1a3246386 = spawnscriptable("black_market_deposit_interact", var_8bb8d558a77977c2, undefined, undefined, payload);
  self.var_1ec041e1a3246386 setscriptablepartstate("black_market_deposit_interact", "enabled");
  interaction::function_2558ae94964fd952(self.var_1ec041e1a3246386, &function_c78a931a745c9478, undefined, undefined, &function_f0ae539fec6bed4e);
  br_contract_manager::createquestobjicon("ui_map_icon_top_earners_piggy", "active", self.var_1456a5c4a368ab40 - (0, 0, 50));
  objective_setpinned(self.objectiveiconid, 1);
  objective_setlabel(self.objectiveiconid, &"MP_BR_INGAME/BLACK_MARKET_DEPOSIT_ICON_DESC");

  foreach(player in level.players) {
    if(self.team == player.team) {
      br_contract_manager::showquestobjicontoplayer(player);
      continue;
    }

    br_contract_manager::hidequestobjiconfromplayer(player);
  }
}

function activity_ended() {
  self endon(#"hash_feddefa325166496");

  if(br_contract_manager::checkforactiveobjicon()) {
    br_contract_manager::deletequestobjicon();
  }

  if(isDefined(self.var_1ec041e1a3246386)) {
    self.var_1ec041e1a3246386 freescriptable();
  }

  succeeded = activity_instance_common::function_6bb0be4a3940d6e3(self);

  if(succeeded) {
    level callback::callback(self.var_22a9c219c2481d20, {
      #activity: self, #team: self.team
    });
  }
}

function function_d4acef179eb9f9b2() {
  activity = self;
  activity endon(#"hash_feddefa325166496");
}

function function_9df7c275a5add39(origin, paramstruct) {
  validlocations = [];

  foreach(location in [(-4968, 2308, 1272), (-1293, -2207, 215), (-116, -5189, 116), (6796, 1339, 1021), (-1133, 3529, 1386), (3359, 1504, 1205), (-11531, -548, 136), (-6140, -4456, 1440), (-2433, 8395, 128), (12002, -3604, 514), (13766, 2552, 204), (4856, -5860, 140), (8608, 5272, 624)]) {
    dist = distance2d(location, origin);

    if(dist > paramstruct.var_6084535604b075cd) {
      continue;
    }

    if(!level.br_circle_disabled) {
      var_38d96d7578ce6c6a = br_circle_util::function_472c93858e491e0a(location);
      var_16588246e974e557 = br_circle_util::function_b880c0f9998fdd69(var_38d96d7578ce6c6a);
      traveltime = dist / 190;
      var_16588246e974e557 -= traveltime;

      if(var_16588246e974e557 > paramstruct.var_540b35ff024488bc) {
        validlocations[validlocations.size] = location;
      }
    }
  }

  var_1456a5c4a368ab40 = utility::array_random(validlocations);
  return var_1456a5c4a368ab40;
}

function function_59fa963e5daaf84c(origin) {
  if(!isDefined(origin) || !level.var_b163a327fa27cf1f) {
    return;
  }

  if(poi::poi_issystemactive()) {
    pois = function_628bac9faa9d1e86(level.var_b163a327fa27cf1f, origin);

    foreach(poi in pois) {
      poiname = poi.name;

      if(arraycontains(getarraykeys(level.var_74e93adf71e0b98f), poiname)) {
        return poiname;
      }
    }
  }
}

function function_c78a931a745c9478(player) {
  var_657a3abce2509b48 = activity_participation::function_e8eabd79cc49540e(player, ["BR_BLACK_MARKET_DEPOSIT"]);

  if(var_657a3abce2509b48.size == 0) {
    return;
  }

  var_fa049a6c391de9d = level.activities.instances[getfirstarraykey(var_657a3abce2509b48)];

  if(var_fa049a6c391de9d.completed) {
    return;
  }

  var_e44073ae6fec9ecf = var_fa049a6c391de9d.totalcash - var_fa049a6c391de9d.var_a6fd3d73f64bba70;
  var_1bb7cff31ecd36bc = player currency::get_currency_amount("cash");

  if(var_1bb7cff31ecd36bc == 0) {
    return;
  }

  var_eaaca203c2ef2914 = min(var_1bb7cff31ecd36bc, var_e44073ae6fec9ecf);
  var_fa049a6c391de9d.var_a6fd3d73f64bba70 += var_eaaca203c2ef2914;
  player playgestureviewmodel("iw8_ges_plyr_cash_handoff");
  player currency::function_b5fe1e05c892a7f3("cash", var_eaaca203c2ef2914);
  var_fa049a6c391de9d namespace_70c4296a886e21fb::function_538557e757f948f0(var_fa049a6c391de9d.var_f118922d6f1d1e00, var_fa049a6c391de9d.var_a6fd3d73f64bba70 * 10);
  namespace_70c4296a886e21fb::function_89707e63629ff7e6(var_fa049a6c391de9d.team, var_fa049a6c391de9d.varianttag, string(var_fa049a6c391de9d.var_a6fd3d73f64bba70) + " / " + string(var_fa049a6c391de9d.totalcash) + " cash deposited.");

  if(var_fa049a6c391de9d.var_a6fd3d73f64bba70 >= var_fa049a6c391de9d.totalcash) {
    var_fa049a6c391de9d.completed = 1;
    var_fa049a6c391de9d.var_1ec041e1a3246386 freescriptable();
    activity_instance_common::endactivity(var_fa049a6c391de9d, 1);
  }
}

function function_f0ae539fec6bed4e(interact, player) {
  return {
    #string: &"MP_SAW_SM_ISLAND/SHADOWLINK_HIT_LIST_DEPOSIT_INTERACT", #type: "HINT_BUTTON"};
}

function debug_init() {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x46>", "<dev string:x54>", &function_9138acd65d8b1c5c);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x74>", "<dev string:x88>", &function_2925c2df90f15aeb);
  devgui::function_77df7fe7dd273e10();
}

function function_9138acd65d8b1c5c() {
  var_657a3abce2509b48 = activity_participation::function_e8eabd79cc49540e(level.players[0], ["<dev string:xaf>"]);

  if(var_657a3abce2509b48.size == 0) {
    return;
  }

  var_fa049a6c391de9d = level.activities.instances[getfirstarraykey(var_657a3abce2509b48)];
  var_fa049a6c391de9d.var_a6fd3d73f64bba70 += 100;
  var_fa049a6c391de9d namespace_70c4296a886e21fb::function_538557e757f948f0(var_fa049a6c391de9d.var_f118922d6f1d1e00, var_fa049a6c391de9d.var_a6fd3d73f64bba70 * 10);

  if(var_fa049a6c391de9d.var_a6fd3d73f64bba70 >= var_fa049a6c391de9d.totalcash) {
    var_fa049a6c391de9d.var_a6fd3d73f64bba70 = var_fa049a6c391de9d.totalcash;
    var_fa049a6c391de9d.completed = 1;
    activity_instance_common::endactivity(var_fa049a6c391de9d, 1);
  }
}

function function_2925c2df90f15aeb() {
  sphere(level.var_ab06be8f65123f71.var_1ec041e1a3246386.origin, 25, (0, 0, 1), 0, 600);
}

# /