/******************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\br\gametypes\br_dev_phoenix.gsc
******************************************************/

#using scripts\mp\br\gametypes\br_gulag.gsc;
#using script_194f8050b4a6d3a1;
#using script_1ade2fa7cae9593d;
#using scripts\mp\br\gametypes\br_vip_quest.gsc;
#using scripts\mp\br\gametypes\br_assassination_quest.gsc;
#using scripts\mp\br\gametypes\br.gsc;
#using scripts\mp\br\gametypes\br_public.gsc;
#using script_2ca476d6cde2b048;
#using script_353e34c229ca1589;
#using scripts\mp\br\gametypes\br_pickups.gsc;
#using script_49e4a4c208f44b76;
#using scripts\mp\br\gametypes\br_utility.gsc;
#using script_4ee44c794c53009e;
#using script_56e2519a4d33f9a2;
#using scripts\mp\br\gametypes\br_circle.gsc;
#using scripts\mp\br\gametypes\br_quest_util.gsc;
#using scripts\mp\br\gametypes\br_spectate.gsc;
#using script_7b1e082b2533e255;
#using scripts\common\game_utility;
#using scripts\common\utility;
#using scripts\mp\gamelogic;
#using scripts\mp\gamescore;
#using scripts\mp\loot\common_item;
#using scripts\mp\parachute;
#using scripts\mp\playerlogic;
#using scripts\mp\team_assimilation;

#namespace br_dev_phoenix;

function init() {
  level.var_6786987c6b7d2cc5 = getdvarint(@ "scr_br_playtest_tool_phoenix", 0);
  level.var_5363d30f7db7284f = getdvarint(@ "hash_10d7b61bff0b17a3", 1);

  if(!getdvarint(@ "dlog_is_playtest", 0)) {
    return;
  }

  level thread function_6786987c6b7d2cc5();
  level thread function_5363d30f7db7284f();
}

function function_6786987c6b7d2cc5() {
  if(!level.var_6786987c6b7d2cc5) {
    return;
  }

  level endon(#"game_ended");
  wait 10;

  while(true) {
    playercommandname = "";
    var_2cfe5d889dd8bd00 = 0;

    while(true) {
      playercommandname = getDvar(@ "hash_8b0a93b6b93b8800");

      if(playercommandname != "") {
        setDvar(@ "hash_8b0a93b6b93b8800", "");
        var_2cfe5d889dd8bd00 = 1;
        break;
      }

      playercommandname = getDvar(@ "hash_dcbb0a9ee95ae26");

      if(playercommandname != "") {
        setDvar(@ "hash_dcbb0a9ee95ae26", "");
        var_2cfe5d889dd8bd00 = 2;
        break;
      }

      playercommandname = getDvar(@ "hash_5752f63f26ab4917");

      if(playercommandname != "") {
        setDvar(@ "hash_5752f63f26ab4917", "");
        var_2cfe5d889dd8bd00 = 3;
        break;
      }

      playercommandname = getDvar(@ "hash_a592a729d729c65a");

      if(playercommandname != "") {
        setDvar(@ "hash_a592a729d729c65a", "");
        var_2cfe5d889dd8bd00 = 4;
        break;
      }

      playercommandname = getDvar(@ "hash_bc15d9396473711b");

      if(playercommandname != "") {
        setDvar(@ "hash_bc15d9396473711b", "");
        var_2cfe5d889dd8bd00 = 5;
        break;
      }

      playercommandname = getDvar(@ "hash_5556ca8eeeed2341");

      if(playercommandname != "") {
        setDvar(@ "hash_5556ca8eeeed2341", "");
        var_2cfe5d889dd8bd00 = 6;
        break;
      }

      playercommandname = getDvar(@ "hash_b18ca3f4da7b911");

      if(playercommandname != "") {
        setDvar(@ "hash_b18ca3f4da7b911", "");
        var_2cfe5d889dd8bd00 = 7;
        break;
      }

      playercommandname = getDvar(@ "hash_668aada014b1731f");

      if(playercommandname != "") {
        setDvar(@ "hash_668aada014b1731f", "");
        var_2cfe5d889dd8bd00 = 8;
        break;
      }

      playercommandname = getDvar(@ "hash_fe237ca99386656b");

      if(playercommandname != "") {
        setDvar(@ "hash_fe237ca99386656b", "");
        var_2cfe5d889dd8bd00 = 9;
        break;
      }

      playercommandname = getDvar(@ "hash_9d6f9499c51c772d");

      if(playercommandname != "") {
        setDvar(@ "hash_9d6f9499c51c772d", "");
        var_2cfe5d889dd8bd00 = 10;
        break;
      }

      playercommandname = getDvar(@ "hash_9288256e26c9c90b");

      if(playercommandname != "") {
        setDvar(@ "hash_9288256e26c9c90b", "");
        var_2cfe5d889dd8bd00 = 11;
        break;
      }

      wait 0.5;
    }

    arguments = strtok(playercommandname, getDvar(@ "hash_c72daf352ff527f5", "^P^"));
    whitelist = tolower(getDvar(@ "scr_br_redeploy_playtester"));

    if(function_fbc59b746ba75d01(whitelist, arguments[0])) {
      foreach(player in level.players) {
        if(issubstr(tolower(player.name), tolower(arguments[0]))) {
          if(!isDefined(player.var_af699ab3fa68a2a5)) {
            player.var_af699ab3fa68a2a5 = 0;
          }

          player.var_af699ab3fa68a2a5++;

          switch (var_2cfe5d889dd8bd00) {
            case 1:
              player thread function_98c2e165c13fdded(arguments[1]);
              break;
            case 2:
              player function_48c7f8a4903ccdc7();
              break;
            case 3:
              player function_8f8c0d4f06b86517();
              break;
            case 4:
              player thread function_d7bc22958167cdf7();
              break;
            case 5:
              player thread phoenix_thirdperson();
              break;
            case 6:
              player thread function_efd93e620247840(arguments[1]);
              break;
            case 7:
              player thread phoenix_spectator();
              break;
            case 8:
              player function_52b04ca9882db97e(arguments[1], arguments[2]);
              break;
            case 9:
              player phoenix_spawnitem(arguments[1]);
              break;
            case 10:
              player function_f2dfe2e42e36522d();
              break;
            case 11:
              player function_26766fc312653351();
              break;
            default:
              break;
          }
        }
      }
    }
  }
}

function function_98c2e165c13fdded(var_b88ebdde385e90e4) {
  player = self;
  player endon(#"death_or_disconnect");
  level endon(#"game_ended");

  foreach(var_62907f979dd81398 in level.players) {
    if(tolower(var_62907f979dd81398.name) == tolower(var_b88ebdde385e90e4)) {
      var_b88ebdde385e90e4 = var_62907f979dd81398;
      break;
    }

    if(issubstr(tolower(var_62907f979dd81398.name), tolower(var_b88ebdde385e90e4))) {
      var_b88ebdde385e90e4 = var_62907f979dd81398;
      break;
    }
  }

  if(isstring(var_b88ebdde385e90e4) || var_b88ebdde385e90e4.var_473751b3f0fb23b5 || !level.br_prematchstarted) {
    return;
  }

  var_b88ebdde385e90e4.var_473751b3f0fb23b5 = 1;

  if(!isalive(var_b88ebdde385e90e4) && !var_b88ebdde385e90e4 br_public::isplayerinorgoingtogulag()) {
    teammate = var_b88ebdde385e90e4;
    teammates = level.teamdata[var_b88ebdde385e90e4.team]["players"];

    foreach(p in teammates) {
      if(p == var_b88ebdde385e90e4) {
        continue;
      }

      teammate = p;
    }

    if(isDefined(teammate)) {
      teammate = teammates[0];
      teammate br_pickups::addrespawntoken(1);
      var_b88ebdde385e90e4 thread br_gulag::playergulagautowin("phoenix", teammate, 1, 1);
      var_b88ebdde385e90e4 phoenix_printlog("phx_respawn");
      var_3d0739cb92e2c304 = "redeploy_self";

      if(player != var_b88ebdde385e90e4) {
        var_3d0739cb92e2c304 = "redeploy_other";
      }

      var_b88ebdde385e90e4 function_99eec1cdc4057d1c("redeploy", var_3d0739cb92e2c304, 1);
      player playlocalsound("ui_select_purchase_confirm");
    }
  } else {
    player playlocalsound("fly_pickup_deny");
    var_3d0739cb92e2c304 = "redeploy_self";

    if(player != var_b88ebdde385e90e4) {
      var_3d0739cb92e2c304 = "redeploy_other";
    }

    var_b88ebdde385e90e4 function_99eec1cdc4057d1c("redeploy", var_3d0739cb92e2c304, 0);
  }

  wait 3;
  var_b88ebdde385e90e4.var_473751b3f0fb23b5 = undefined;
}

function function_fbc59b746ba75d01(whitelist, var_5f1b20a210ec981f) {
  if(whitelist == "any") {
    return true;
  } else {
    var_25007f7844a6b748 = strtok(whitelist, " ");

    if(arraycontains(var_25007f7844a6b748, tolower(var_5f1b20a210ec981f))) {
      return true;
    }
  }

  playerdenied = level.players[0];

  foreach(player in level.players) {
    if(tolower(player.name) == tolower(var_5f1b20a210ec981f)) {
      playerdenied = player;
      break;
    }

    if(issubstr(tolower(player.name), tolower(var_5f1b20a210ec981f))) {
      playerdenied = player;
      break;
    }
  }

  playerdenied playlocalsound("fly_pickup_deny");
  playerdenied function_99eec1cdc4057d1c("access_denied", "access_denied", 0);
  return false;
}

function function_48c7f8a4903ccdc7() {
  player = self;

  if(!isDefined(player.gulaguses)) {
    player.gulaguses = 0;
  }

  player.gulaguses -= 1;
  player playlocalsound("ui_select_purchase_confirm");
  player phoenix_printlog("phx_add_gulag_try");
  player function_99eec1cdc4057d1c("add_gulag_use", "gulag_use_self", 1);
}

function function_8f8c0d4f06b86517() {
  player = self;
  params = [];
  params[params.size] = "clientID";
  params[params.size] = player.clientid;
  params[params.size] = "origin";
  params[params.size] = player.origin;
  params[params.size] = "session";
  params[params.size] = player.sessionstate;
  params[params.size] = "health";
  params[params.size] = player.health;
  params[params.size] = "armor";
  params[params.size] = player.armorhealth;
  params[params.size] = "currentWeapon";

  if(isDefined(player.currentweapon)) {
    params[params.size] = player.currentweapon.basename;
  } else {
    params[params.size] = "undefined";
  }

  gulaguses = -1;

  if(isDefined(player.gulaguses)) {
    gulaguses += player.gulaguses;
  }

  params[params.size] = "gulag_uses";
  params[params.size] = gulaguses;
  params[params.size] = "is_eliminated";
  params[params.size] = istrue(player.br_iseliminated);
  player playlocalsound("ui_select_purchase_confirm");
  player phoenix_printlog("phx_player_info", params);
  player function_99eec1cdc4057d1c("print_log", "log_self", 1);
}

function function_d7bc22958167cdf7() {
  player = self;
  player endon(#"death_or_disconnect");
  level endon(#"game_ended");

  if(player.var_754822a1f3c5ba1e) {
    return;
  }

  player.var_754822a1f3c5ba1e = 1;
  player.plotarmor = 1;
  player hudoutlineenableforclients(level.players, "outlinefill_depth_yellow");
  player phoenix_printlog("phx_afk");
  player function_99eec1cdc4057d1c("afk", "afk_self", 1);
  wait 10;
  player.var_754822a1f3c5ba1e = undefined;
  player.plotarmor = undefined;
  player hudoutlinedisableforclient(player);
}

function phoenix_thirdperson() {
  player = self;
  player endon(#"death_or_disconnect");
  level endon(#"game_ended");

  if(player.phoenixthirdperson) {
    player playlocalsound("fly_pickup_deny");
    return;
  }

  player.phoenixthirdperson = 1;
  player playlocalsound("ui_select_purchase_confirm");
  player phoenix_printlog("phx_third_person");
  player function_99eec1cdc4057d1c("third_person", "third_person_self", 1);
  positionone = player.origin + (90, 0, 50);
  positiontwo = player.origin + (0, 90, 50);
  positionthree = player.origin + (-90, 0, 50);
  positionfour = player.origin + (0, -90, 50);
  camera = spawn("script_model", positionone);
  camera setModel("tag_origin");
  camera.angles = (0, -180, 0);
  player cameralinkTo(camera, "tag_origin", 1, 1);
  wait 3;
  camera moveTo(positiontwo, 2.8, 0.1, 0.1);
  camera rotateTo((0, -90, 0), 2.8, 0.1, 0.1);
  wait 2.9;
  camera moveTo(positionthree, 2.8, 0.1, 0.1);
  camera rotateTo((0, 0, 0), 2.8, 0.1, 0.1);
  wait 2.9;
  camera moveTo(positionfour, 2.8, 0.1, 0.1);
  camera rotateTo((0, 90, 0), 2.8, 0.1, 0.1);
  wait 3.5;
  player cameraunlink();
  camera delete();
  player.phoenixthirdperson = undefined;
}

function function_efd93e620247840(var_38e2c746c80924e1) {
  player = self;
  player endon(#"death_or_disconnect");
  level endon(#"game_ended");

  if(player.phoenixteleporting) {
    player playlocalsound("fly_pickup_deny");
    return;
  }

  player.phoenixteleporting = 1;

  switch (var_38e2c746c80924e1) {
    case #"hash_beb0467de4253023":
    case #"hash_d6a050caa23f4f81":
    case #"hash_fa18b9f6bd576aff":
      player function_570a854b577dee33(var_38e2c746c80924e1);
      break;
    case #"hash_1a86166c17e05dc1":
    case #"hash_7ec20b2ed0c1c55b":
    case #"hash_b111a4547c7d9125":
      player function_b3be92693b8de650(var_38e2c746c80924e1);
      break;
    case #"hash_973d1db8b6644466":
    case #"hash_d22bc78737d8a069":
    case #"hash_d6b0aad9e5d85db2":
    case #"hash_f5ec2f86008e0bc0":
      player function_890574330fae3332(var_38e2c746c80924e1);
      break;
    case #"hash_87d1443ef2805760":
      player function_d7b5f77add23d015(var_38e2c746c80924e1);
      break;
    case #"hash_c518111e891b32a4":
      player function_e651688b0b72af9(var_38e2c746c80924e1);
      break;
    case #"hash_c574c6c109cbbf7":
      player function_d4ef6109d34ac74();
      break;
    default:
      player playlocalsound("fly_pickup_deny");
      break;
  }

  wait 3;
  player.phoenixteleporting = undefined;
}

function function_570a854b577dee33(var_38e2c746c80924e1) {
  player = self;
  params = [];
  params[params.size] = "teleport_type";
  params[params.size] = "Objective";
  params[params.size] = "teleport_target";
  params[params.size] = var_38e2c746c80924e1;
  params[params.size] = "success";

  switch (var_38e2c746c80924e1) {
    case #"hash_d6a050caa23f4f81":
      if(isDefined(level.br_armory_kiosk) && level.br_armory_kiosk.scriptables.size > 0) {
        playerorigin = function_c111a8465fa52332(level.br_armory_kiosk.scriptables, 100);
        player function_852452aebf0743d5(playerorigin);
        params[params.size] = 1;
        player playlocalsound("ui_select_purchase_confirm");
        player phoenix_printlog("phx_teleport", params);
        player function_99eec1cdc4057d1c("teleport", "buystation", 1);
      } else if(isDefined(level.var_4ace53e164079136.var_940cbeb74e784467) && level.var_4ace53e164079136.var_940cbeb74e784467.size > 0) {
        playerorigin = function_c111a8465fa52332(level.var_4ace53e164079136.var_940cbeb74e784467, 100);
        player function_852452aebf0743d5(playerorigin);
        params[params.size] = 1;
        player playlocalsound("ui_select_purchase_confirm");
        player phoenix_printlog("phx_teleport", params);
        player function_99eec1cdc4057d1c("teleport", "buystation", 1);
      } else {
        params[params.size] = 0;
        player playlocalsound("fly_pickup_deny");
        player phoenix_printlog("phx_teleport", params);
        player function_99eec1cdc4057d1c("teleport", "buystation", 0);
      }

      break;
    case #"hash_beb0467de4253023":
      if(isDefined(level.var_df22daa69acc2d5) && isDefined(level.var_df22daa69acc2d5.chosenfortresses) && level.var_df22daa69acc2d5.chosenfortresses.size > 0) {
        strongholdorigin = function_c111a8465fa52332(level.var_df22daa69acc2d5.chosenfortresses, 700);
        playerorigin = getclosestpointonnavmesh(strongholdorigin);
        player function_852452aebf0743d5(playerorigin);
        params[params.size] = 1;
        player playlocalsound("ui_select_purchase_confirm");
        player phoenix_printlog("phx_teleport", params);
        player function_99eec1cdc4057d1c("teleport", "stronghold", 1);
      } else {
        params[params.size] = 0;
        player playlocalsound("fly_pickup_deny");
        player phoenix_printlog("phx_teleport", params);
        player function_99eec1cdc4057d1c("teleport", "stronghold", 0);
      }

      break;
    case #"hash_fa18b9f6bd576aff":
      agents = function_3b71aa1bfab81002("activeWarzone");

      if(isDefined(agents) && agents.size > 0) {
        playerorigin = function_c111a8465fa52332(agents, 900);
        player function_852452aebf0743d5(playerorigin);
        params[params.size] = 1;
        player playlocalsound("ui_select_purchase_confirm");
        player phoenix_printlog("phx_teleport", params);
        player function_99eec1cdc4057d1c("teleport", "active_wz", 1);
      } else {
        params[params.size] = 0;
        player playlocalsound("fly_pickup_deny");
        player phoenix_printlog("phx_teleport", params);
        player function_99eec1cdc4057d1c("teleport", "active_wz", 0);
      }

      break;
    default:
      break;
  }
}

function function_c111a8465fa52332(var_30b3dc22aa725f31, extraheight) {
  if(level.br_circle_disabled) {
    object = utility::array_get_first_item(var_30b3dc22aa725f31);
    playerorigin = object.origin + (0, 0, extraheight);
    return playerorigin;
  }

  var_629b68b71e024697 = 1;
  playerorigin = utility::array_random(var_30b3dc22aa725f31).origin;
  attempts = 30;

  while(var_629b68b71e024697) {
    attempts--;

    if(attempts <= 0) {
      break;
    }

    playerorigin = utility::array_random(var_30b3dc22aa725f31).origin + (0, 0, extraheight);

    if(br_circle::ispointincurrentsafecircle(playerorigin)) {
      var_629b68b71e024697 = 0;
    }
  }

  return playerorigin;
}

function function_b3be92693b8de650(var_38e2c746c80924e1) {
  player = self;
  mappedvehiclename = function_d1b9ce828b615d25(var_38e2c746c80924e1);
  playerorigin = function_e1745b31e165e350(mappedvehiclename);
  params = [];
  params[params.size] = "teleport_type";
  params[params.size] = "Vehicle";
  params[params.size] = "teleport_target";
  params[params.size] = mappedvehiclename;
  params[params.size] = "success";

  if(isDefined(playerorigin)) {
    player function_852452aebf0743d5(playerorigin);
    params[params.size] = 1;
    player playlocalsound("ui_select_purchase_confirm");
    player phoenix_printlog("phx_teleport", params);
    player function_99eec1cdc4057d1c("teleport", var_38e2c746c80924e1, 1);
    return;
  }

  params[params.size] = 0;
  player playlocalsound("fly_pickup_deny");
  player phoenix_printlog("phx_teleport", params);
  player function_99eec1cdc4057d1c("teleport", var_38e2c746c80924e1, 0);
}

function function_e1745b31e165e350(var_38e2c746c80924e1) {
  playerorigin = undefined;

  if(isDefined(level.vehicle.instances)) {
    foreach(vehicleref, var_b62aa59a8dd1456a in level.vehicle.instances) {
      if(vehicleref == var_38e2c746c80924e1) {
        playerorigin = function_c111a8465fa52332(var_b62aa59a8dd1456a, 90);
        return playerorigin;
      }
    }
  }
}

function function_890574330fae3332(var_38e2c746c80924e1) {
  player = self;
  var_8560a162f4651858 = function_1dab678557e739db(var_38e2c746c80924e1);
  playerorigin = function_1643e6de4f0b38ba(var_8560a162f4651858);
  params = [];
  params[params.size] = "teleport_type";
  params[params.size] = "Contract";
  params[params.size] = "teleport_target";
  params[params.size] = var_8560a162f4651858;
  params[params.size] = "success";

  if(isDefined(playerorigin)) {
    player function_852452aebf0743d5(playerorigin);
    params[params.size] = 1;
    player playlocalsound("ui_select_purchase_confirm");
    player phoenix_printlog("phx_teleport", params);
    player function_99eec1cdc4057d1c("teleport", var_38e2c746c80924e1, 1);
    return;
  }

  params[params.size] = 0;
  player playlocalsound("fly_pickup_deny");
  player phoenix_printlog("phx_teleport", params);
  player function_99eec1cdc4057d1c("teleport", var_38e2c746c80924e1, 0);
}

function function_1643e6de4f0b38ba(var_38e2c746c80924e1) {
  if(isDefined(level.contractmanager.activetablets)) {
    foreach(tablet in level.contractmanager.activetablets) {
      if(tablet.type == var_38e2c746c80924e1) {
        navmeshpoint = getclosestpointonnavmesh(tablet.origin);

        if(!level.br_circle_disabled || br_circle::ispointincurrentsafecircle(navmeshpoint)) {
          return navmeshpoint;
        }
      }
    }
  }
}

function function_1dab678557e739db(var_38e2c746c80924e1) {
  switch (var_38e2c746c80924e1) {
    case #"hash_973d1db8b6644466":
      return "brloot_assassination_phone";
    case #"hash_d6b0aad9e5d85db2":
      return "brloot_elite_arrow_phone";
    case #"hash_f5ec2f86008e0bc0":
      return "brloot_vip_phone";
    case #"hash_d22bc78737d8a069":
      return "brloot_safecracker_phone";
    case #"hash_bf5597954aaed3d7":
      return "brloot_intel_phone";
    default:
      return "";
  }
}

function function_d1b9ce828b615d25(var_38e2c746c80924e1) {
  switch (var_38e2c746c80924e1) {
    case #"hash_1a86166c17e05dc1":
      return "veh9_sedan_hatchback_1985";
    case #"hash_7ec20b2ed0c1c55b":
      return "veh9_patrol_boat";
    case #"hash_b111a4547c7d9125":
      return "little_bird";
    case #"hash_c662d84c73daa0a8":
      return "veh9_techo_rebel_armor";
    case #"hash_1437f66e1532d8e9":
      return "veh9_apc_8x8";
    case #"hash_6322326c3d8587ce":
      return "veh9_utv";
    default:
      return "";
  }
}

function function_e651688b0b72af9(var_38e2c746c80924e1) {
  player = self;
}

function function_d4ef6109d34ac74() {
  player = self;
  c130height = parachute::getc130height();
  playerorigin = (player.origin[0], player.origin[1], c130height);
  params = [];
  params[params.size] = "teleport_type";
  params[params.size] = "Air";
  params[params.size] = "teleport_target";
  params[params.size] = "Center Map";
  params[params.size] = "success";

  if(isDefined(playerorigin)) {
    player function_852452aebf0743d5(playerorigin);
    params[params.size] = 1;
    falltime = 0;

    if(isDefined(level.parachutedeploydelay)) {
      falltime = level.parachutedeploydelay;
    }

    player thread parachute::startfreefall(falltime, 0, undefined, undefined, 1);
    player playlocalsound("ui_select_purchase_confirm");
    player phoenix_printlog("phx_teleport", params);
    player function_99eec1cdc4057d1c("teleport", "air", 1);
    return;
  }

  params[params.size] = 0;
  player playlocalsound("fly_pickup_deny");
  player phoenix_printlog("phx_teleport", params);
  player function_99eec1cdc4057d1c("teleport", "air", 0);
}

function function_d7b5f77add23d015(var_38e2c746c80924e1) {
  player = self;
  params = [];
  params[params.size] = "teleport_type";
  params[params.size] = "Player";
  params[params.size] = "teleport_target";
  params[params.size] = var_38e2c746c80924e1;
  params[params.size] = "success";
  playerfound = undefined;

  foreach(p in level.players) {
    if(tolower(p.name) == tolower(var_38e2c746c80924e1)) {
      playerfound = p;
      break;
    }

    if(issubstr(tolower(p.name), tolower(var_38e2c746c80924e1))) {
      playerfound = p;
      break;
    }
  }

  if(isDefined(playerfound)) {
    navmeshpoint = getclosestpointonnavmesh(playerfound.origin + (50, 50, 0));
    player function_852452aebf0743d5(navmeshpoint);
    params[params.size] = 1;
    player playlocalsound("ui_select_purchase_confirm");
    player phoenix_printlog("phx_teleport", params);
    player function_99eec1cdc4057d1c("teleport", var_38e2c746c80924e1, 1);
    return;
  }

  params[params.size] = 0;
  player playlocalsound("fly_pickup_deny");
  player phoenix_printlog("phx_teleport", params);
  player function_99eec1cdc4057d1c("teleport", var_38e2c746c80924e1, 0);
}

function function_852452aebf0743d5(location) {
  player = self;
  player setpredictedstreamloaddist(0);
  player streamhint::playerstreamhintlocation(location);
  player setOrigin(location, 1, 1);
}

function phoenix_spectator() {
  player = self;
  level endon(#"game_ended");
  player endon(#"disconnect");

  if(player.phoenixspectating || !level.br_prematchstarted) {
    player playlocalsound("fly_pickup_deny");
    return;
  }

  if(!isalive(player) && !player br_public::isplayerinorgoingtogulag()) {
    teammate = player;
    teammates = level.teamdata[player.team]["players"];

    foreach(p in teammates) {
      if(p == player) {
        continue;
      }

      teammate = p;
    }

    if(isDefined(teammate)) {
      teammate = teammates[0];
      teammate br_pickups::addrespawntoken(1);
      player thread br_gulag::playergulagautowin("phoenix", teammate, 1, 1);
      wait 8;

      if(!isDefined(player)) {
        return;
      }
    }
  }

  player.phoenixspectating = 1;
  player playlocalsound("ui_select_purchase_confirm");
  player phoenix_printlog("phx_spectator");
  player function_99eec1cdc4057d1c("spectator", "spectator_self", 1);

  if(isDefined(level.parachuterestoreweaponscb)) {
    player[[level.parachuterestoreweaponscb]]();
  }

  player player_utility::function_dbe5a52a6654a982(1);
  player player_utility::function_9d378d725bb4831e("br_dev_phoenix::phoenix_spectator()");
  player sethidenameplate(1);
  player setthreatbiasgroup();
  var_992bb763319f789b = player.origin;
  uavowner = player;
  uavtype = "directional_uav";
  var_2542a8496d302570 = 1;
  uavduration = 9999;
  streakinfo = killstreak_utility::createstreakinfo("directional_uav", player);
  streakinfo.skipequippedstreakcheck = 1;
  uav::uav_create(var_992bb763319f789b, uavowner, uavtype, streakinfo, var_2542a8496d302570, uavduration);
  var_54745f5d4457de70 = br_assassination_quest::function_8225394f018d1121();
  var_b2bda848c0b13a5f = br_vip_quest::function_8225394f018d1121();

  if(var_54745f5d4457de70) {
    quests = br_quest_util::getquestdata("assassination");
    instancebounty = undefined;

    if(isDefined(quests)) {
      foreach(instance in quests.instances) {
        if(instance.targetteam == player.team) {
          instancebounty = instance;
        }
      }
    }

    instancebounty br_assassination_quest::quest_onplayerdisconnect(player);
  }

  if(var_b2bda848c0b13a5f) {
    player thread br_vip_quest::function_70920ea0d73dd21c(0);
  }

  player.gulaguses = 50;
  player.plotarmor = 1;
  br_utility::markplayeraseliminated(player, "phoenix_spectator");
  player playerlogic::removefromlivescount();
  br::shutdowngulagforalivecount();
  [brbonusxp, var_245a2f5a93850587, var_33c0e792d2053e19] = player br::calculatebrbonusxp(150, player.team);

  if(brbonusxp > 0) {
    player br::givebrbonusxp(brbonusxp, undefined, "disconnect");
    player.matchbonus = var_245a2f5a93850587;
    player.placementbonus = var_33c0e792d2053e19;
    var_32dbca3143d9c4a5 = level.sharedfuncs[#"seasonalevents"][#"hash_8952a213e730d2de"];

    if(var_32dbca3143d9c4a5 && player[[var_32dbca3143d9c4a5]]()) {
      gamelogic_mp::function_a7f2ba55c82bfa95(player);
    }
  }

  player br::droponplayerdeath();
  player br::setplacementstats(150);
  gamelogic_mp::_setplayerteamrank(player, 150);
  br::updateclientmatchdata(player);
  level thread br::updateplayerandteamcountui();
  level notify(#"player_killed");
  player playerlogic::removeplayerondisconnect();
  player namespace_e4660467b9c59405::removefromparticipantsarray();
  player namespace_e4660467b9c59405::removefromcharactersarray();
  player player_utility::removefromdismembermentlist();

  if(isDefined(player.team)) {
    player playerlogic::removefromteamcount();

    if(arraycontains(level.teamdata[player.team]["alivePlayers"], player)) {
      playerlogic::removefromalivecount(1, "disconnect");
      teams::validatealivecount("disconnect", player.team, player);
    }
  }

  team_assimilation::function_aa6d43748d8cc8f4(player, "permanent");

  if(level.gameended) {
    player gamescore::removedisconnectedplayerfromplacement();
  }

  aliveplayers = teams::getteamdata(player.team, "alivePlayers");

  if(aliveplayers.size == 1) {
    thread br::onteameliminated(player.team);
    gamelogic_mp::default_ondeadevent(player.team);
  }
}

function function_52b04ca9882db97e(var_f3312996d37da505, var_3df065893600d281) {
  player = self;
  params = [];
  params[params.size] = "bug_text";
  params[params.size] = var_3df065893600d281;
  params[params.size] = "success";
  params[params.size] = 1;
  player playlocalsound("ui_select_purchase_confirm");
  player phoenix_printlog("phx_report_bug", params);
  player function_99eec1cdc4057d1c("report_bug", "report_bug", 1);
}

function phoenix_spawnitem(var_49e5f96516c95f22) {
  player = self;
  var_a2df0c82c76f136f = loot::getscriptablefromlootid(int(var_49e5f96516c95f22));

  if(!isDefined(var_a2df0c82c76f136f) || var_a2df0c82c76f136f == "") {
    player playlocalsound("fly_pickup_deny");
    return;
  }

  spawnpos = player.origin + anglesToForward(player.angles) * 80 + (0, 0, 12);
  spawnoptions = common_item::function_65c7b093a7001815(spawnpos);
  itembundle = common_item::function_80af1e9daffacc7d(var_a2df0c82c76f136f);
  itemcount = undefined;

  if(itembundle.subtype == "cash") {
    itemcount = 4 * common_item::function_ea3b3088d82fd357(itembundle, spawnoptions);
  }

  common_item::function_61c2c0251e742ffd(itembundle, itemcount, spawnoptions);
  player playlocalsound("ui_select_purchase_confirm");
  player phoenix_printlog("phx_spawn_item");
  player function_99eec1cdc4057d1c("spawn_item", var_a2df0c82c76f136f, 1);
}

function function_2625acdd7525078c(var_49e5f96516c95f22) {
  if(!tableexists("mp/phoenix_loot_spawns.csv")) {
    return "";
  }

  var_ad9cb6ed4c6a08ac = tablelookup("mp/phoenix_loot_spawns.csv", 0, var_49e5f96516c95f22, 1);
  var_9a9a6c52101f7a60 = tablelookup("mp/phoenix_loot_spawns.csv", 0, var_49e5f96516c95f22, 2);

  if(!(isDefined(var_ad9cb6ed4c6a08ac) && isDefined(var_9a9a6c52101f7a60))) {
    var_ad9cb6ed4c6a08ac = "";
    var_9a9a6c52101f7a60 = "";
  }

  return [var_9a9a6c52101f7a60, tolower(var_ad9cb6ed4c6a08ac)];
}

function phoenix_printlog(type, params) {
  if(getdvarint(@ "hash_88f35895cd0e137f", 1)) {
    stringtoprint = self.name;

    switch (type) {
      case #"hash_d10dfc9ce7eaf70c":
        stringtoprint += " respawned";
        break;
      case #"hash_1edd30af4e8b4f2":
        stringtoprint += " added gulag try";
        break;
      case #"hash_4f35658654dbef96":
        stringtoprint += " logged player info";
        break;
      case #"hash_5902810481a12a54":
        stringtoprint += " became AFK";
        break;
      case #"hash_a94de925f6ae81b7":
        stringtoprint += " toggled 3rd person";
        break;
      case #"hash_cde3b66436b549d3":
        stringtoprint += " teleported";
        break;
      case #"hash_d2f305d005b70205":
        stringtoprint += " became spectator";
        break;
      case #"hash_a4372a9927732a8b":
        stringtoprint += " reported bug";
        break;
      case #"hash_71869d25fdf5e767":
        stringtoprint += " spawned item";
        break;
      case #"hash_911afdff14f6cbc9":
        stringtoprint += " cleared debug text";
        break;
      case #"hash_f3926178936396e7":
        stringtoprint += " spectates #1 player";
        break;
      default:
        stringtoprint += " activated dev feature";
        break;
    }

    stringtoprint += " via Playtest Tool.";
    iprintln(stringtoprint);
  }

  if(!getdvarint(@ "hash_97d81bda0ebee89a", 0)) {
    return;
  }

  delim = "^Z^";
  str = "[PHOENIX] ";
  str += type + delim;
  str += "time" + delim;
  str += gettime() / 1000 + delim;
  str += "player_name" + delim;
  str += self.name + delim;
  str += "match_id" + delim;
  str += getonlinematchid();

  if(isDefined(params)) {
    if(params.size > 0) {
      str += delim;
    }

    idx = 0;

    while(idx + 1 < params.size) {
      key = params[idx];
      val = params[idx + 1];
      str += key + delim;

      if(!isDefined(val)) {
        str += "undefined";
      } else if(isstruct(val)) {
        str += "struct";
      } else if(isint(val) || isfloat(val) || isstring(val)) {
        str += val;
      } else if(isvector(val)) {
        str += "[" + val[0] + "," + val[1] + "," + val[2] + "]";
      } else {
        str += "\"PHOENIX_TYPE_ERROR\"";
      }

      if(idx + 2 < params.size) {
        str += delim;
      }

      idx += 2;
    }
  }

  logstring(str);
}

function function_f2dfe2e42e36522d() {
  player = self;
  player playlocalsound("ui_select_purchase_confirm");
  player phoenix_printlog("phx_clear_debug");
  player function_99eec1cdc4057d1c("clear_debug", "clear_debug", 1);
}

function function_26766fc312653351() {
  player = self;
  var_59c2e9d67c142fe0 = player function_58f492083bec4b36();

  if(!isDefined(var_59c2e9d67c142fe0) || player == var_59c2e9d67c142fe0) {
    player playlocalsound("fly_pickup_deny");
    player function_99eec1cdc4057d1c("spectate_top", "spectate_top", 0);
    return;
  }

  player playlocalsound("ui_select_purchase_confirm");
  player phoenix_printlog("phx_spectate");
  player function_99eec1cdc4057d1c("spectate_top", "spectate_top", 1);

  if(player getspectatingplayer() == var_59c2e9d67c142fe0) {
    return;
  }

  if(isalive(player)) {
    player kill();
  }

  br_spectate::assignspectatortospectateplayer(player, var_59c2e9d67c142fe0);
}

function function_58f492083bec4b36() {
  player = self;
  highestkills = 0;
  var_c2e68ceb38b7320a = player;

  foreach(p in level.players) {
    if(!isalive(p)) {
      continue;
    }

    if(p.kills >= highestkills) {
      highestkills = p.kills;
      var_c2e68ceb38b7320a = p;
    }
  }

  return var_c2e68ceb38b7320a;
}

function function_99eec1cdc4057d1c(var_bac8d56b4efdb00c, targetnamecommand, successcommand) {
  player = self;
  eventparams = [];
  eventparams[eventparams.size] = "game_time";
  currenttime = gettime() / (1000 ?? 0);
  eventparams[eventparams.size] = currenttime;
  eventparams[eventparams.size] = "num_player_used_command";
  var_c8c93a2112c51b90 = player.var_af699ab3fa68a2a5 ?? 1;
  eventparams[eventparams.size] = var_c8c93a2112c51b90;
  eventparams[eventparams.size] = "player_using_controller";
  var_eb281fc9c72e83aa = player usinggamepad() ?? 0;
  eventparams[eventparams.size] = var_eb281fc9c72e83aa;
  eventparams[eventparams.size] = "game_type";
  currentgametype = game_utility::getgametype() ?? "";
  eventparams[eventparams.size] = currentgametype;
  eventparams[eventparams.size] = "num_players_match";
  var_6a4ca50b8dd4f251 = int(level.players.size) ?? 0;
  eventparams[eventparams.size] = var_6a4ca50b8dd4f251;
  eventparams[eventparams.size] = "map_name";
  mapname = level.mapname ?? "";
  eventparams[eventparams.size] = mapname;
  eventparams[eventparams.size] = "playlist_id";
  playlistid = getplaylistid() ?? 0;
  eventparams[eventparams.size] = playlistid;
  eventparams[eventparams.size] = "playlist_name";
  var_26c7fe44e2669ceb = getplaylistname() ?? "";
  eventparams[eventparams.size] = var_26c7fe44e2669ceb;
  eventparams[eventparams.size] = "player_name_used";
  playername = "_" + (tolower(player.name) ?? "");
  eventparams[eventparams.size] = playername;
  eventparams[eventparams.size] = "player_name_used_on";
  var_fa4534ef038fd3e7 = "_" + (tolower(player.name) ?? "");
  eventparams[eventparams.size] = var_fa4534ef038fd3e7;
  eventparams[eventparams.size] = "command_type";
  eventparams[eventparams.size] = var_bac8d56b4efdb00c ?? "";
  eventparams[eventparams.size] = "target_name_command";
  eventparams[eventparams.size] = targetnamecommand ?? "";
  eventparams[eventparams.size] = "command_success";
  eventparams[eventparams.size] = successcommand ?? 0;
  player dlog_recordplayerevent("dlog_event_phoenix_dev", eventparams);
}

function function_5363d30f7db7284f() {
  if(!level.var_5363d30f7db7284f) {
    return;
  }

  level waittill(#"prematch_done");
  prematchduration = int(gettime() / 1000);
  matchstart = gettime();
  soloteams = 0;
  duoteams = 0;
  trioteams = 0;
  quadteams = 0;

  foreach(specificteam in level.teamdata) {
    if(isDefined(specificteam["teamCount"])) {
      switch (specificteam["teamCount"]) {
        case 1:
          soloteams++;
          break;
        case 2:
          duoteams++;
          break;
        case 3:
          trioteams++;
          break;
        case 4:
          quadteams++;
          break;
        default:
          break;
      }
    }
  }

  eventparams = [];
  eventparams[eventparams.size] = "sub_game_type";
  eventparams[eventparams.size] = game_utility::getgametype();
  playlist_id = 0;
  playlist_name = "";

  if(game_utility_mp::matchmakinggame()) {
    playlist_id = getplaylistid();
    playlist_name = getplaylistname();
  }

  eventparams[eventparams.size] = "playlist_id";
  eventparams[eventparams.size] = playlist_id;
  eventparams[eventparams.size] = "playlist_name";
  eventparams[eventparams.size] = playlist_name;
  eventparams[eventparams.size] = "prematch_duration";
  eventparams[eventparams.size] = prematchduration;
  eventparams[eventparams.size] = "num_players";
  eventparams[eventparams.size] = int(level.players.size);
  eventparams[eventparams.size] = "num_solo_teams";
  eventparams[eventparams.size] = soloteams;
  eventparams[eventparams.size] = "num_duo_teams";
  eventparams[eventparams.size] = duoteams;
  eventparams[eventparams.size] = "num_trio_teams";
  eventparams[eventparams.size] = trioteams;
  eventparams[eventparams.size] = "num_quad_teams";
  eventparams[eventparams.size] = quadteams;
  eventparams[eventparams.size] = "match_duration";
  eventparams[eventparams.size] = 0;
  dlog_recordevent("dlog_event_playtest_data", eventparams);
  level utility::waittill_any("game_ended", "game_cleanup");
  matchduration = int((gettime() - matchstart) / 1000);
  eventparams[eventparams.size - 1] = matchduration;
  dlog_recordevent("dlog_event_playtest_data", eventparams);
}