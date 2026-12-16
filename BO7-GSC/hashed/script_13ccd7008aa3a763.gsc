/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_13ccd7008aa3a763.gsc
**********************************************/

#using scripts\common\scriptable;
#using scripts\common\utility;
#using scripts\mp\challenges;
#using scripts\mp\flags;
#using scripts\mp\gametypes\br_public;
#using scripts\mp\poi;
#using scripts\mp\utility\debug;
#using scripts\mp\utility\game_utility;
#using scripts\mp\utility\player;

#namespace namespace_1e7b806ec46ddb77;

function main() {
  if(getdvarint(@ "hash_fdd2344d2352c119", 0) == 0) {
    return;
  }

  init();
}

function init() {
  level.detonator_challenge = spawnStruct();
  scriptable::scriptable_addusedcallbackbypart("br_bomb_detonator", &function_42a8a43404a25f58);
  level thread initpostmain();
  level thread onplayerconnect();
  initdialog();
}

function initpostmain() {
  waittillframeend();
  flags::gameflaginit("detonators_spawned", 0);
  function_5608bc2dda252e9f();
  registerdvars();
  flags::gameflagwait("prematch_fade_done");
  function_dd6f789450f2bef8();
}

function initdialog() {
  if(game_utility::getgametype() == "dmz") {
    game["dialog"]["found_detonator"] = "bmbd_ovld_fond";
    game["dialog"]["near_detonator"] = "bmbd_ovld_near";
    return;
  }

  game["dialog"]["found_detonator"] = "bmbd_wzan_foun";
  game["dialog"]["near_detonator"] = "bmbd_wzan_near";
}

function registerdvars() {
  level.detonator_challenge.var_4acb023a32995698 = [];

  foreach(poiname, _ in level.detonator_challenge.var_ea15e8203b4fe797) {
    var_655ed0b73feb1e5a = hashcat(@ "hash_8cc03276a2993c6a", poiname);

    if(isdvardefined(var_655ed0b73feb1e5a)) {
      level.detonator_challenge.var_4acb023a32995698[poiname] = getdvarint(var_655ed0b73feb1e5a);
    }
  }

  level.detonator_challenge.var_97a0153692eba75f = getdvarint(@ "hash_48b16f2ada78cc12", 1);

  level.detonator_challenge.var_278f43ea266ed8eb = getdvarint(@ "hash_4c8b3119a2a2ce38", 0);
}

function onplayerconnect() {
  while(true) {
    level waittill(#"connected", player);
    player thread function_6d0dc0c6ad356407();
  }
}

function function_6d0dc0c6ad356407() {
  player = self;
  player endon(#"disconnect");
  flags::gameflagwait("detonators_spawned");
  function_63bb02bb5dc347b1();
  player thread function_281a1d4e57eb0bcd();
}

function function_6d2d0f28a032e434() {
  player = self;

  foreach(instance in level.detonator_challenge.var_63fb7f4fdbe146b2) {
    instance disablescriptableplayeruse(player);
  }
}

function function_63bb02bb5dc347b1() {
  player = self;

  foreach(instance in level.detonator_challenge.var_63fb7f4fdbe146b2) {
    instance enablescriptableplayeruse(player);
  }
}

function function_5608bc2dda252e9f() {
  while(!utility::flag_exist("create_script_initialized")) {
    waitframe();
  }

  utility::flag_wait("create_script_initialized");
  waitframe();
  detonators = utility::getStructArray("bomb_detonator_location", "targetname");
  level.detonator_challenge.var_ea15e8203b4fe797 = [];

  foreach(detonator in detonators) {
    function_606d2adda4a27ed1(detonator.origin, detonator.angles);
  }
}

function function_606d2adda4a27ed1(origin, angles) {
  var_c1b35f5b846c813a = poi::poi_findpoioriginisin(origin);

  if(!isDefined(var_c1b35f5b846c813a)) {
    return;
  }

  var_c1b35f5b846c813a = strtok(var_c1b35f5b846c813a, "_")[1];

  if(!isDefined(level.detonator_challenge.var_ea15e8203b4fe797[var_c1b35f5b846c813a])) {
    level.detonator_challenge.var_ea15e8203b4fe797[var_c1b35f5b846c813a] = [];
  }

  var_ef370ad8f3d4097e = spawnStruct();
  var_ef370ad8f3d4097e.origin = origin;
  var_ef370ad8f3d4097e.angles = angles;
  level.detonator_challenge.var_ea15e8203b4fe797[var_c1b35f5b846c813a][level.detonator_challenge.var_ea15e8203b4fe797[var_c1b35f5b846c813a].size] = var_ef370ad8f3d4097e;
}

function function_dd6f789450f2bef8() {
  level.detonator_challenge.var_63fb7f4fdbe146b2 = [];

  foreach(poiname, var_ea15e8203b4fe797 in level.detonator_challenge.var_ea15e8203b4fe797) {
    if(isDefined(level.detonator_challenge.var_4acb023a32995698[poiname])) {
      forcedindex = level.detonator_challenge.var_4acb023a32995698[poiname];
      function_44ed11119ace80b4(poiname, var_ea15e8203b4fe797[forcedindex]);
      continue;
    }

    var_ea15e8203b4fe797 = utility::array_randomize(var_ea15e8203b4fe797);
    var_4e728f6b6d8bf96 = int(min(level.detonator_challenge.var_97a0153692eba75f, var_ea15e8203b4fe797.size));

    for(i = 0; i < var_4e728f6b6d8bf96; i++) {
      function_44ed11119ace80b4(poiname, var_ea15e8203b4fe797[i]);
    }
  }

  flags::gameflagset("detonators_spawned");
}

function function_281a1d4e57eb0bcd() {
  player = self;
  level endon(#"game_ended");
  player endon(#"disconnect");
  voradius = getdvarint(@ "hash_f952180d2a24d4c9", 450);
  cooldowntime = getdvarint(@ "hash_58b55aeb05b4d7ae", 60);

  if(cooldowntime == 0) {
    return;
  }

  while(true) {
    var_12a3a67cd28f6eb6 = function_be8a545434902072(player, voradius);

    if(isDefined(var_12a3a67cd28f6eb6) && !arraycontains(var_12a3a67cd28f6eb6.var_99a19cd7b9c155ef, player)) {
      level thread br_public::brleaderdialogplayer("near_detonator", player, 1, 0, undefined, undefined, "dx_br_bds4_");
      wait cooldowntime;
      function_e4fa6083a75e665c(player, voradius);
      continue;
    }

    wait 1;
  }
}

function function_be8a545434902072(player, maxradius) {
  assert(isDefined(level.detonator_challenge));
  assert(isDefined(level.detonator_challenge.var_63fb7f4fdbe146b2));

  if(!player::isreallyalive(player)) {
    return;
  }

  maxradiussquared = maxradius * maxradius;

  foreach(detonator in level.detonator_challenge.var_63fb7f4fdbe146b2) {
    assert(isDefined(detonator) && isDefined(detonator.origin));

    if(distancesquared(detonator.origin, player.origin) <= maxradiussquared) {
      return detonator;
    }
  }
}

function function_e4fa6083a75e665c(player, voradius) {
  while(isDefined(function_be8a545434902072(player, voradius))) {
    wait 1;
  }
}

function function_44ed11119ace80b4(poiname, var_ef370ad8f3d4097e) {
  scriptable = spawn("script_model", var_ef370ad8f3d4097e.origin);
  scriptable.angles = var_ef370ad8f3d4097e.angles;
  scriptable setModel("offhand_2h_wm_briefcase_bomb_delta");
  scriptable hudoutlineenable("shimmer_default");
  level.detonator_challenge.var_63fb7f4fdbe146b2[poiname] = scriptable;
  scriptable.var_99a19cd7b9c155ef = [];

  if(level.detonator_challenge.var_278f43ea266ed8eb) {
    thread debug::drawsphere(var_ef370ad8f3d4097e.origin, 128, 10000, (0, 1, 0));
  }
}

function function_42a8a43404a25f58(instance, part, state, player, bautouse, usestring) {
  if(state == "on") {
    challenges::function_37e945722d6497f3(player, "find_bomb_detonator", 1);
    level thread br_public::brleaderdialogplayer("found_detonator", player, 1, 0, undefined, undefined, "dx_br_bds4_");
    instance disablescriptableplayeruse(player);
    instance.entity hudoutlinedisableforclient(player);
    instance.entity.var_99a19cd7b9c155ef[instance.entity.var_99a19cd7b9c155ef.size] = player;
  }
}