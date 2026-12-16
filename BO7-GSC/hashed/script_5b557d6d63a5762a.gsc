/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5b557d6d63a5762a.gsc
**********************************************/

#using script_1637b912f50c85d2;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using scripts\mp\br\gametypes\br_assassination_quest.gsc;
#using script_3953cae29477fdd4;
#using script_400030cfadc03f31;
#using script_53d999e26576a580;
#using script_6e841597aa154b0f;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\utility;
#using scripts\mp\calloutmarkerping;
#using scripts\mp\flags;
#using scripts\mp\objidpoolmanager;

#namespace namespace_d1e925d07109ee96;

function init() {
  level endon(#"game_ended");
  var_75cc3518b631c785 = level.brgametype.var_8fd6d40106436cee;

  if(!var_75cc3518b631c785.var_af3ff2e8e62731a) {
    return;
  }

  level.var_32736e4d8d0785dc = {
    #var_87449c973343263: -999999, #var_fa06a5ae63b9b375: var_75cc3518b631c785.var_f2c27f31f3820b34 ?? "wz_sat_activity_bongo_hp_bounty", #var_315868abc72ccc5: getdvarint(@ "hash_4e1727d19f7ccb53", var_75cc3518b631c785.var_45c22b85a36b49a3 ?? 6), #var_83aca0bdea0bb510: getdvarint(@ "hash_70b993b49f0e465d", var_75cc3518b631c785.var_62ab43dd367b3f1f ?? 60000), #var_57f75b9cfb98a18: getdvarint(@ "hash_5805ca1a3bb298d3", var_75cc3518b631c785.var_d39efda2c5f32e39 ?? 15000), #var_d29bbda53546ae08: getdvarint(@ "hash_942ea2a028f6d0e0", var_75cc3518b631c785.var_6c8ce8cbb72eb7ea ?? 6000), #var_cc0e4315eede2fec: []
  };
  flags::function_2f3408423ccc9b2e("prematch_fade_done");

  if(!isDefined(level.activities.definitions["hop_vehicle_bounty"])) {
    namespace_9085ae059032a84f::function_74af1ab4059e3c06(level.var_32736e4d8d0785dc.var_fa06a5ae63b9b375, "hop_vehicle_bounty");
  }

  var_2886a12087a3a649 = getscriptbundle(hashcat(%"activitydefinition:", level.var_32736e4d8d0785dc.var_fa06a5ae63b9b375));
  level.var_32736e4d8d0785dc.var_254d4c01c9580d1d = namespace_9085ae059032a84f::function_9129cd8075c85c09(var_2886a12087a3a649);
  utility::registersharedfunc(#"player", #"hash_d3a2b48c997e5e3c", &function_25cba91b53f3426d);
  level.var_32736e4d8d0785dc.enabled = 1;
}

function function_25cba91b53f3426d() {
  if(!level.var_32736e4d8d0785dc.enabled) {
    return;
  }

  player = self;
  bounty = level.var_32736e4d8d0785dc;
  bounty.var_d29bbda53546ae08 = getdvarint(@ "hash_942ea2a028f6d0e0", bounty.var_d29bbda53546ae08);
  bounty.var_57f75b9cfb98a18 = getdvarint(@ "hash_5805ca1a3bb298d3", bounty.var_57f75b9cfb98a18);
  bounty.var_83aca0bdea0bb510 = getdvarint(@ "hash_70b993b49f0e465d", bounty.var_83aca0bdea0bb510);
  bounty.var_315868abc72ccc5 = getdvarint(@ "hash_4e1727d19f7ccb53", bounty.var_315868abc72ccc5);
  currenttime = gettime();
  var_49337f1e68f3fe4f = currenttime - bounty.var_87449c973343263;

  if(var_49337f1e68f3fe4f < bounty.var_d29bbda53546ae08) {
    return;
  }

  if(!isDefined(player.var_a158c297c424ab64)) {
    player.var_a158c297c424ab64 = 0;
  }

  if(currenttime < player.var_a158c297c424ab64) {
    return;
  }

  if(function_47619873e06d26e0(player.team)) {
    return;
  }

  function_10b67de62486ae56();

  if(bounty.var_cc0e4315eede2fec.size >= bounty.var_315868abc72ccc5) {
    return;
  }

  targetteam = br_assassination_quest::determinetargetteam(player, 0, undefined, bounty.var_254d4c01c9580d1d);

  if(!isDefined(targetteam)) {
    return;
  }

  function_2b963366f9a59df4(player, targetteam);
  return 1;
}

function private function_2b963366f9a59df4(var_74d1faa5967adeab, targetteam) {
  bounty = level.var_32736e4d8d0785dc;
  var_2d198e935b447c16 = activity_instance_common::function_9b387cb1af0d5b4b("hop_vehicle_bounty");

  if(!isDefined(var_2d198e935b447c16)) {
    println("<dev string:x24>");
    return;
  }

  var_2d198e935b447c16.var_ca369031b554da2f = var_74d1faa5967adeab;
  var_2d198e935b447c16.var_32736e4d8d0785dc = 1;
  var_2d198e935b447c16.var_579f14da7b65a8a2 = [];
  var_2d198e935b447c16.var_4df5a307e0b8a12 = [];
  var_2d198e935b447c16.var_f44da30922b216ca = 0;
  var_2d198e935b447c16 namespace_2acee5c054dc328c::function_6a015dc94c111927(var_74d1faa5967adeab.team, targetteam, &function_35ec3c40c2bafc9b, level);
  bounty.var_cc0e4315eede2fec[bounty.var_cc0e4315eede2fec.size] = var_2d198e935b447c16;
  bounty.var_87449c973343263 = gettime();
}

function private function_35ec3c40c2bafc9b(contract, success, endstate) {
  if(success) {
    namespace_5c4d20478f7c27fb::function_381d1d8f56715c32(contract.team, "activitiesCompleted");

    if(endstate == "Win" && getdvarint(@ "hash_ca7c0ac099f20e96", 1)) {
      utility::registersharedfunc(#"player", #"hash_7771d16073fdcc05", &function_9162be509ccc1d92);

      if(!utility::issharedfuncdefined(#"br_legendary_supply_drop", #"legendary_supply_oncrateuse")) {
        utility::registersharedfunc(#"br_legendary_supply_drop", #"legendary_supply_oncrateuse", &namespace_b07ae935f75c3c1d::function_4059aab25747f034);
      }

      function_9162be509ccc1d92(contract.var_ca369031b554da2f);
    }
  }

  if(contract.var_ca369031b554da2f) {
    bounty = level.var_32736e4d8d0785dc;

    if(bounty) {
      if(success && endstate == "Win") {
        contract.var_ca369031b554da2f.var_a158c297c424ab64 = gettime() + bounty.var_83aca0bdea0bb510;
      } else {
        contract.var_ca369031b554da2f.var_a158c297c424ab64 = gettime() + bounty.var_57f75b9cfb98a18;
      }
    }

    contract.var_ca369031b554da2f notify(#"hash_997e3037333c0a59");
  }

  if(level.var_32736e4d8d0785dc) {
    level.var_32736e4d8d0785dc.var_cc0e4315eede2fec = arrayremove(level.var_32736e4d8d0785dc.var_cc0e4315eede2fec, contract);
  }

  contract function_59fd972216991bd0();
}

function private function_10b67de62486ae56() {
  state = level.var_32736e4d8d0785dc;
  var_df91fed32cc5d43a = [];

  foreach(instance in state.var_cc0e4315eede2fec) {
    if(isDefined(instance)) {
      var_440345b9568b8886 = activity_instance_common::getactivitystate(instance);

      if(var_440345b9568b8886 != "Ended" && var_440345b9568b8886 != "Cleanup") {
        var_df91fed32cc5d43a[var_df91fed32cc5d43a.size] = instance;
      }
    }
  }

  state.var_cc0e4315eede2fec = var_df91fed32cc5d43a;
}

function private function_47619873e06d26e0(team) {
  foreach(instance in level.var_32736e4d8d0785dc.var_cc0e4315eede2fec) {
    if(isDefined(instance) && instance.team == team) {
      var_440345b9568b8886 = activity_instance_common::getactivitystate(instance);

      if(var_440345b9568b8886 != "Ended" && var_440345b9568b8886 != "Cleanup") {
        return true;
      }
    }
  }

  return false;
}

function private function_59fd972216991bd0() {
  if(level.var_24ce2fa3f4e798ce) {
    level.var_24ce2fa3f4e798ce.var_cc0e4315eede2fec = arrayremove(level.var_24ce2fa3f4e798ce.var_cc0e4315eede2fec, self);

    if(level.var_24ce2fa3f4e798ce.var_ec04bf3a584cbd90[self.team]) {
      level.var_24ce2fa3f4e798ce.var_ec04bf3a584cbd90[self.team] = undefined;
    }
  }
}

function function_9162be509ccc1d92(player) {
  playerorigin = player.origin;
  playerangles = player.angles;
  playerteam = player.team;

  if(isDefined(player)) {
    playerorigin = player.origin;
    playerangles = player.angles;
    playerteam = player.team;
  }

  forward = anglesToForward(playerangles);
  rotationangle = randomfloatrange(0, 360);
  offset = rotatepointaroundvector((0, 0, 1), forward, rotationangle) + (0, 200, 0);
  drop_point = isnavmeshloaded() ? getclosestpointonnavmesh(playerorigin + offset) : playerorigin + offset;
  crate = airdrop::dropcrate(undefined, playerteam, "legendary_supply_drop", drop_point + (0, 0, 4096), (0, randomfloat(360), 0), drop_point);
  crate.source = "vip_quest";
  crate.skipminimapicon = 1;
  id = objidpoolmanager::requestobjectiveid(1);

  if(id > -1) {
    crate setscriptablepartstate("objective_map", "hidden");
    fadestart = getdvarint(@ "hash_3f485fe18a08de25", 4921);
    fadeend = getdvarint(@ "hash_18160829d60f2e3c", 5906);
    objidpoolmanager::objective_add_objective(id, "current", crate.origin, "ui_map_icon_supply_drop_yellow");
    objective_addalltomask(id);
    objective_showtoplayersinmask(id);
    objective_setbackground(id, 1);
    objective_onentity(id, crate);
    objective_setzoffset(id, 75);
    objective_setdescription(id, &"mp_saw_manticore/wanted_crate_ping");
    function_ac9886e0e2860e18(id, fadestart, fadeend);
    function_44a344c68a68f28d(id, 1);
    crate.scriptedobjid = id;
    player calloutmarkerping::function_5d7b7302e94b97c2(crate.scriptedobjid);
    level.brgametype thread namespace_4aabd2c8a4353c13::function_220cf16950d590c7(crate);

    if(!level.br_circle_disabled) {
      crate thread namespace_4aabd2c8a4353c13::function_65fa856fb85f5bb8(drop_point);
    }
  }
}