/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1cee1a5a4bff028c.gsc
**********************************************/

#using scripts\mp\loot\common_inventory.gsc;
#using script_194f8050b4a6d3a1;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using scripts\mp\br\gametypes\br.gsc;
#using script_294e8d1ebcb1de03;
#using script_49e4a4c208f44b76;
#using scripts\mp\br\gametypes\br_circle.gsc;
#using script_6f0f2451a4e38c15;
#using scripts\mp\br\gametypes\br_circle_util.gsc;
#using script_a21e0b6e7d19063;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\activity_nexus\activity_participation;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\omnvar_utility;
#using scripts\common\scriptable;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\challenges;
#using scripts\mp\hud_message;
#using scripts\mp\loot\common_item;
#using scripts\mp\objidpoolmanager;

#namespace namespace_23a8ca390a5e1aa;

function private autoexec __init__system__() {
  system::register(#"hash_37316548b9a9cf33", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  activity_common::registeractivitytype("BR_ITEM_EXTRACTION", &activity_type_init);
}

function activity_type_init() {
  activity_common::function_944074f3079c1d4e("BR_ITEM_EXTRACTION", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("BR_ITEM_EXTRACTION", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("BR_ITEM_EXTRACTION", 2, &activity_ended);
  activity_common::function_944074f3079c1d4e("BR_ITEM_EXTRACTION", 3, &function_d4acef179eb9f9b2);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &player_joined_activity, "BR_ITEM_EXTRACTION");
  activity_common::function_2dd4f07fa5c3e911("PlayerLeave", &player_left_activity, "BR_ITEM_EXTRACTION");

  if(!isDefined(level.var_23a8ca390a5e1aa)) {
    level.var_23a8ca390a5e1aa = {};
  }

  if(!isDefined(level.var_23a8ca390a5e1aa.var_4af0992a19ca4ea3)) {
    level.var_23a8ca390a5e1aa.var_4af0992a19ca4ea3 = [];
  }

  level.var_23a8ca390a5e1aa.var_f8c35c185a5850fa = 0;
  namespace_8aff24d5f9f2964::init();
  function_279f264179b84cbd("wz_sat_activity_elite_ironclad_item_extraction", "BR_ITEM_EXTRACTION" + "_IRONCLAD_VARIANT", 1);
  namespace_222dda57a243d3e3::init();
  scriptable::scriptable_addusedcallback(&function_6a60a6d3a8f61c4b);
  level callback::add(#"player_item_pickup", &on_item_pickup);
  level callback::add(#"player_item_drop", &function_40d1ae0558dff795);
  level callback::add(#"hash_28245a6d2061f779", &function_5539d745896a3e95);
  init_dev_gui();
}

function private function_279f264179b84cbd(var_ae0304b47d4d08f, var_b45ebbc6d62bded9, var_9bca08d7b929df32) {
  namespace_9085ae059032a84f::function_74af1ab4059e3c06(var_ae0304b47d4d08f, var_b45ebbc6d62bded9);
  var_f9e4b4b0e9f9b7c9 = hashcat(%"activitydefinition:", var_ae0304b47d4d08f);
  var_cd6d759b2c772946 = getscriptbundle(var_f9e4b4b0e9f9b7c9);

  if(var_cd6d759b2c772946) {
    var_9328138adbe9807b = namespace_9085ae059032a84f::function_9129cd8075c85c09(var_cd6d759b2c772946);

    if(var_9328138adbe9807b) {
      foreach(config in var_9328138adbe9807b.var_846daec514d8428b.var_b59ac5ef3d4327ca) {
        var_e1b39de90a62f3a0 = {
          #var_5528f3a78ba13fd: config.var_fad3d4498c4629ea, #var_4100174862647f2d: config.var_573e625340496906, #var_16f3da4dcf95fe96: config.var_a9b788afade39d4f, #var_ddddc7e3cd43280a: config.var_3e005c33c41ff58, #var_9bca08d7b929df32: var_9bca08d7b929df32, #var_ead2956c8e9c5329: var_b45ebbc6d62bded9, #var_30fb0dee6ae5648: config.itemspawnentry
        };
        level.var_23a8ca390a5e1aa.var_4af0992a19ca4ea3[level.var_23a8ca390a5e1aa.var_4af0992a19ca4ea3.size] = var_e1b39de90a62f3a0;
      }
    }
  }
}

function activity_setup() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");

  if(!isDefined(activity_instance.var_332f929de1894b2b)) {
    activity_instance.var_332f929de1894b2b = namespace_9085ae059032a84f::function_9129cd8075c85c09(activity_instance);
  }

  activity_instance.analytics = {
    #start_time: gettime()
  };
  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  var_dd682273ab8c4a44 = activity_instance.playerparticipants[0];
  activity_instance.team = var_dd682273ab8c4a44.team;
  activity_instance.var_a182644c60e4bd8d = 0;

  foreach(item in level.var_23a8ca390a5e1aa.var_4af0992a19ca4ea3) {
    optional_params = {
      #var_4100174862647f2d: item.var_4100174862647f2d, #var_16f3da4dcf95fe96: item.var_16f3da4dcf95fe96
    };
    namespace_44f3cc5922e3a432::function_39c5432728e178d7(activity_instance, item.var_30fb0dee6ae5648, item.var_ddddc7e3cd43280a, optional_params);
  }

  thread function_650c08f48b281412();
}

function private function_650c08f48b281412() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");

  while(true) {
    foreach(site in level.var_b0df233e1945b2d5) {
      currentparticipants = self.playerparticipants;
      var_dfb98770582d70f0 = 0;

      foreach(player in currentparticipants) {
        if(function_ddc61045c1a24138(player, site.var_52b44a1dde5e0fc, activity_instance.var_332f929de1894b2b)) {
          var_dfb98770582d70f0 = 1;
          break;
        }
      }

      if(!var_dfb98770582d70f0) {
        function_4dc91baf7a990985(site, activity_instance.team);
      }
    }

    if(!function_de5175e57ae31c13(activity_instance.var_332f929de1894b2b)) {
      var_dd682273ab8c4a44 = activity_instance.playerparticipants[0];

      if(var_dd682273ab8c4a44) {
        foreach(id in level.var_23a8ca390a5e1aa.var_4af0992a19ca4ea3) {
          var_dd682273ab8c4a44 function_3f77cca03aad1c97(activity_instance.var_332f929de1894b2b, id.var_30fb0dee6ae5648, 0);
        }

        level.teamdata[var_dd682273ab8c4a44.team][activity_instance.varianttag] = undefined;
        function_67ff5226fe085ece(var_dd682273ab8c4a44.team);
        activity_instance_common::endactivity(activity_instance, activity_instance.var_a182644c60e4bd8d);
      }
    }

    wait 1;
  }
}

function private function_23304a4c0b216e94(var_4bd8abd0cbbdb9c7) {
  if(!isDefined(level.var_b0df233e1945b2d5)) {
    level.var_b0df233e1945b2d5 = [];
  }

  return level.var_b0df233e1945b2d5[var_4bd8abd0cbbdb9c7.var_30fb0dee6ae5648];
}

function private function_e72f9829b437b69a(team, var_4bd8abd0cbbdb9c7, var_16607f88a0f4c773) {
  activity_instance = self;
  variant_data = activity_instance.var_332f929de1894b2b;
  variant_tag = activity_instance.varianttag;
  var_2bd7dcd57461883 = function_23304a4c0b216e94(var_4bd8abd0cbbdb9c7);

  if(var_2bd7dcd57461883) {
    function_28c04d7ba3ac6285(var_2bd7dcd57461883, team);
    return var_2bd7dcd57461883;
  }

  var_273e7110f5838e2d = function_a87d35429879e73e();
  var_c00493a990fe968f = function_4eb8b071b23aa229(variant_data, var_16607f88a0f4c773, variant_data.var_81e3e56e59ecbd49.var_de478ebe8ee1a747, variant_data.var_81e3e56e59ecbd49.var_4bd03a412257a615);

  if(!var_c00493a990fe968f.var_7c413ef204efad76.size) {
    return;
  }

  var_2bd7dcd57461883 = function_53c5309991671ec9(var_c00493a990fe968f.var_7c413ef204efad76, var_16607f88a0f4c773, var_273e7110f5838e2d, variant_data);

  if(!isDefined(var_2bd7dcd57461883)) {
    return;
  }

  var_2bd7dcd57461883.var_38bd5898b3e30d3b = function_15f3abc96be8be8e(variant_data, var_4bd8abd0cbbdb9c7.var_30fb0dee6ae5648);
  var_2bd7dcd57461883 setscriptablepartstate(variant_data.var_846daec514d8428b.var_38d5f40723870464, var_2bd7dcd57461883.var_38bd5898b3e30d3b.var_8a9914f55b96fefc);
  var_2bd7dcd57461883.interact_hint_callback = &function_734106c4239b501c;
  var_2bd7dcd57461883.var_dc43d363f1de45af = &function_dc43d363f1de45af;
  var_2bd7dcd57461883.var_d0a84259190947be = &function_d0a84259190947be;
  var_2bd7dcd57461883.var_c2528ae64573b7a4 = &function_c2528ae64573b7a4;
  var_2bd7dcd57461883.var_106bc96555268bdf = &function_106bc96555268bdf;
  var_2bd7dcd57461883.var_7f332a185f67270d = variant_data;
  var_2bd7dcd57461883.var_40e83f8afde1b0e5 = variant_tag;
  var_2bd7dcd57461883.var_52b44a1dde5e0fc = var_4bd8abd0cbbdb9c7;
  function_28c04d7ba3ac6285(var_2bd7dcd57461883, team);
  level.var_b0df233e1945b2d5[var_4bd8abd0cbbdb9c7.var_30fb0dee6ae5648] = var_2bd7dcd57461883;
  return var_2bd7dcd57461883;
}

function private function_28c04d7ba3ac6285(var_2bd7dcd57461883, team) {
  if(!isDefined(var_2bd7dcd57461883.scriptedobjid)) {
    var_2bd7dcd57461883.scriptedobjid = objidpoolmanager::requestobjectiveid(1);
    objidpoolmanager::objective_add_objective(var_2bd7dcd57461883.scriptedobjid, "active", var_2bd7dcd57461883.origin, var_2bd7dcd57461883.var_38bd5898b3e30d3b.var_bf8548a205a71f4d, "icon_large");
    function_38b84cb3d4357dd7(var_2bd7dcd57461883.scriptedobjid);
    objective_setdescription(var_2bd7dcd57461883.scriptedobjid, var_2bd7dcd57461883.var_38bd5898b3e30d3b.var_87e946762e81546a);
    objective_setzoffset(var_2bd7dcd57461883.scriptedobjid, 200);
    objective_setplayintro(var_2bd7dcd57461883.scriptedobjid, 1);
    objidpoolmanager::function_7c18c3f099912ff7(var_2bd7dcd57461883.scriptedobjid, 1);
    objidpoolmanager::function_9d4895ed38151e46(var_2bd7dcd57461883.scriptedobjid, 1);
    objidpoolmanager::function_b1d5cb1069461e4f(var_2bd7dcd57461883.scriptedobjid, 1);
    function_d41df5f2abfdf2b4(var_2bd7dcd57461883, var_2bd7dcd57461883.var_38bd5898b3e30d3b.var_3ded336bba8610f4);
  }

  if(isDefined(level.var_23a8ca390a5e1aa.excludeteam)) {
    function_14dff8a9bef5bbc0(var_2bd7dcd57461883, level.var_23a8ca390a5e1aa.excludeteam);
  }

  function_14dff8a9bef5bbc0(var_2bd7dcd57461883, team);
}

function private function_d41df5f2abfdf2b4(site, var_b161e87fdc906fdf) {
  var_dc10495f590deded = (0, 0, 0);
  var_dc01b6bac8d24e0 = var_b161e87fdc906fdf;
  var_21f669501225774f = strtok(var_dc01b6bac8d24e0, " ");
  var_dc10495f590deded = (float(var_21f669501225774f[0]) * 255, float(var_21f669501225774f[1]) * 255, float(var_21f669501225774f[2]) * 255);
  objidpoolmanager::function_373aaf492aabde6f(site.scriptedobjid, int(var_dc10495f590deded[0]), int(var_dc10495f590deded[1]), int(var_dc10495f590deded[2]));
}

function private function_14dff8a9bef5bbc0(site, team) {
  players = teams::getfriendlyplayers(team);

  foreach(player in players) {
    objective_addclienttomask(site.scriptedobjid, player);
  }

  objective_showtoplayersinmask(site.scriptedobjid);
}

function private function_4dc91baf7a990985(site, team) {
  players = teams::getfriendlyplayers(team);

  foreach(player in players) {
    objective_removeclientfrommask(site.scriptedobjid, player);
  }

  objective_showtoplayersinmask(site.scriptedobjid);
}

function private function_67ff5226fe085ece(team) {
  foreach(site in level.var_b0df233e1945b2d5) {
    players = teams::getfriendlyplayers(team);

    foreach(player in players) {
      objective_removeclientfrommask(site.scriptedobjid, player);
    }

    objective_showtoplayersinmask(site.scriptedobjid);
  }
}

function private function_36a6e9243246f918() {
  if(level.var_b0df233e1945b2d5 && level.var_b0df233e1945b2d5[self.var_52b44a1dde5e0fc.var_30fb0dee6ae5648]) {
    site = level.var_b0df233e1945b2d5[self.var_52b44a1dde5e0fc.var_30fb0dee6ae5648];
    site setscriptablepartstate(site.type, "hidden");
    objective_delete(site.scriptedobjid);
    objidpoolmanager::returnobjectiveid(site.scriptedobjid);
    site.scriptedobjid = undefined;
    level.var_b0df233e1945b2d5[self.var_52b44a1dde5e0fc.var_30fb0dee6ae5648] = undefined;
  }
}

function private function_53c5309991671ec9(var_7c413ef204efad76, var_16607f88a0f4c773, var_273e7110f5838e2d, variant_data) {
  target_point = function_a6734d791939346b(var_16607f88a0f4c773, var_273e7110f5838e2d, variant_data.var_81e3e56e59ecbd49.var_25ee74a0b60823c8);
  var_2bd7dcd57461883 = function_9d17f49460bff68f(var_7c413ef204efad76, target_point);
  return var_2bd7dcd57461883;
}

function private function_2184073149c7e0cb(var_ecb9921629bc6efc) {
  result = [];

  foreach(str in var_ecb9921629bc6efc) {
    str = removesubstr(str, " ");
    str = function_1b44a8bef83e8e02(str, ")");
    str = function_41bec0232e24ee41(str, "(");
    components = strtok(str, ",");

    if(components.size == 3) {
      result[result.size] = (float(components[0]), float(components[1]), float(components[2]));
    }
  }

  return result;
}

function private function_eb17cfe149cb572c(position) {
  var_1658712739308067 = [(-29848, 3976, -300.212)];
  var_d125b1ea708b1ce5 = strtok(getDvar(@ "hash_74e287c148837506", ""), ";");
  var_d125b1ea708b1ce5 = function_2184073149c7e0cb(var_d125b1ea708b1ce5);

  if(var_d125b1ea708b1ce5 && var_d125b1ea708b1ce5.size > 0) {
    var_1658712739308067 = arraycombine(var_1658712739308067, var_d125b1ea708b1ce5);
  }

  var_117b29d22ff9660d = 40000;

  foreach(var_40c2621feaa50be5 in var_1658712739308067) {
    if(distancesquared(var_40c2621feaa50be5, position) <= var_117b29d22ff9660d) {
      return true;
    }
  }

  return false;
}

function private function_4eb8b071b23aa229(variant_data, var_16607f88a0f4c773, var_268810e4b839e944, var_38791a615ff95cea) {
  sites = getentitylessscriptablearray(variant_data.var_81e3e56e59ecbd49.targetname, #targetname);
  var_636b5b269a4210b = var_268810e4b839e944 * 0.1;

  while(var_268810e4b839e944 >= 0) {
    var_268810e4b839e944 = max(var_268810e4b839e944, 1);
    var_4fed0a604d766702 = var_268810e4b839e944 * var_268810e4b839e944;
    var_7c413ef204efad76 = [];

    foreach(site in sites) {
      if(function_eb17cfe149cb572c(site.origin)) {
        continue;
      }

      if(site getscriptablepartstate(variant_data.var_846daec514d8428b.var_38d5f40723870464) != "hidden") {
        continue;
      }

      if(!br_circle_util::ispointindangercircle(site.origin)) {
        continue;
      }

      if(!br_circle_util::function_3199bf5530fd0bc2(site.origin)) {
        continue;
      }

      if(isDefined(var_268810e4b839e944)) {
        var_9612e55d981ec3c6 = distance2dsquared(site.origin, var_16607f88a0f4c773);

        if(var_9612e55d981ec3c6 < var_4fed0a604d766702) {
          continue;
        }
      }

      if(isDefined(var_38791a615ff95cea) && getdvarint(@ "hash_11d3297f8023f42f", 0) == 0) {
        var_ad33ac744517d83b = br_circle_util::gettimetilldangerforpoint(site.origin);

        if(var_ad33ac744517d83b < var_38791a615ff95cea) {
          continue;
        }
      }

      var_7c413ef204efad76[var_7c413ef204efad76.size] = site;
    }

    if(var_7c413ef204efad76.size) {
      return {
        #var_268810e4b839e944: var_268810e4b839e944, #var_7c413ef204efad76: var_7c413ef204efad76
      };
    }

    var_268810e4b839e944 -= var_636b5b269a4210b;
  }

  return {
    #var_268810e4b839e944: 1, #var_7c413ef204efad76: var_7c413ef204efad76
  };
}

function private function_a87d35429879e73e() {
  var_4c7fc825ec2df838 = level.var_23a8ca390a5e1aa.excludeteam;

  if(!isDefined(var_4c7fc825ec2df838)) {
    return;
  }

  team_players = level.teamdata[var_4c7fc825ec2df838]["players"];

  if(!team_players.size) {
    return;
  }

  var_4e8464d1eee58e6c = (0, 0, 0);

  foreach(player in team_players) {
    var_4e8464d1eee58e6c += player.origin * (1, 1, 0);
  }

  return var_4e8464d1eee58e6c * 1 / team_players.size;
}

function private function_a6734d791939346b(var_16607f88a0f4c773, var_273e7110f5838e2d, var_4eac745d2bc8f2f3) {
  var_4767a91840deb0e9 = var_16607f88a0f4c773 * (1, 1, 0);

  if(!isDefined(var_273e7110f5838e2d)) {
    return var_4767a91840deb0e9;
  }

  direction = vectorNormalize(var_273e7110f5838e2d - var_4767a91840deb0e9);
  return var_273e7110f5838e2d + direction * var_4eac745d2bc8f2f3;
}

function private function_9d17f49460bff68f(sites, target_point) {
  var_4b22821b73373a65 = undefined;
  closest_dist = undefined;
  var_b76cce0f57f9d5d6 = target_point * (1, 1, 0);

  foreach(site in sites) {
    dist = distance2dsquared(site.origin * (1, 1, 0), var_b76cce0f57f9d5d6);

    if(!isDefined(closest_dist) || dist < closest_dist) {
      closest_dist = dist;
      var_4b22821b73373a65 = site;
    }
  }

  return var_4b22821b73373a65;
}

function on_item_pickup(params) {
  foreach(var_3b1f08d06802a15a in level.var_23a8ca390a5e1aa.var_4af0992a19ca4ea3) {
    itembundlename = params.itembundlename;

    if(getdvarint(@ "hash_331df572494d4516", 1) && itembundlename == var_3b1f08d06802a15a.var_30fb0dee6ae5648) {
      player = params.player;
      team = player.team;
      var_ead2956c8e9c5329 = var_3b1f08d06802a15a.var_ead2956c8e9c5329;

      if(!function_88ff8516e053646d(player, var_3b1f08d06802a15a.var_9bca08d7b929df32)) {
        if(!var_3b1f08d06802a15a.var_5528f3a78ba13fd || !level.var_23a8ca390a5e1aa.var_f8c35c185a5850fa) {
          if(!activity_participation::function_7d9e88b09010d55a(player, var_ead2956c8e9c5329)) {
            activity_instance = activity_instance_common::createactivityinstance("BR_ITEM_EXTRACTION", var_ead2956c8e9c5329);
            activity_participation::function_bc67362dace4370c(activity_instance, player);
            activity_instance function_e72f9829b437b69a(team, var_3b1f08d06802a15a, player.origin);
            level.teamdata[team][var_ead2956c8e9c5329] = activity_instance;
            var_d7bcff85b7ff5494 = function_15f3abc96be8be8e(activity_instance.var_332f929de1894b2b, itembundlename);
            namespace_8aff24d5f9f2964::function_86e69830b4062c31({
              #team: team, #var_22392512aa68e918: var_d7bcff85b7ff5494.var_56d6426f76f5e619, #scope: 3
            });
          } else {
            activity_instance = level.teamdata[team][var_ead2956c8e9c5329];
            activity_instance function_e72f9829b437b69a(team, var_3b1f08d06802a15a, player.origin);
          }

          player function_3f77cca03aad1c97(activity_instance.var_332f929de1894b2b, itembundlename, 1);
        }

        return;
      }

      extraction_site = function_23304a4c0b216e94(var_3b1f08d06802a15a);

      if(extraction_site) {
        extraction_site function_36a6e9243246f918();
      }

      return;
    }
  }
}

function function_40d1ae0558dff795(params) {
  player = self;
  team = player.team;

  foreach(var_3b1f08d06802a15a in level.var_23a8ca390a5e1aa.var_4af0992a19ca4ea3) {
    itembundlename = params.itembundlename;

    if(itembundlename == var_3b1f08d06802a15a.var_30fb0dee6ae5648) {
      var_ead2956c8e9c5329 = var_3b1f08d06802a15a.var_ead2956c8e9c5329;

      if(activity_participation::function_7d9e88b09010d55a(player, var_ead2956c8e9c5329)) {
        activity_instance = level.teamdata[team][var_ead2956c8e9c5329];
        player function_3f77cca03aad1c97(activity_instance.var_332f929de1894b2b, itembundlename, 0);
      }
    }
  }
}

function private function_6a60a6d3a8f61c4b(instance, part, state, player, bautouse, usestring) {
  if(instance.var_7f332a185f67270d) {
    var_d0dbd0832ef644de = instance.var_7f332a185f67270d;

    if(function_fa21ab17da1ac516(part, state, player, instance.var_52b44a1dde5e0fc, var_d0dbd0832ef644de, instance.var_38bd5898b3e30d3b.var_13b2ef0a6330e495)) {
      function_772d5be3382bbb50(instance, player);
    }

    if(function_fa21ab17da1ac516(part, state, player, instance.var_52b44a1dde5e0fc, var_d0dbd0832ef644de, instance.var_38bd5898b3e30d3b.var_8a9914f55b96fefc)) {
      function_e829a9c477738e15(instance, player);
    }
  }
}

function private function_772d5be3382bbb50(instance, player) {
  activity_instance = level.teamdata[player.team][instance.var_40e83f8afde1b0e5];
  assert(activity_instance, "<dev string:x24>");
  var_d0dbd0832ef644de = instance.var_7f332a185f67270d;
  var_e58a447d6c913557 = function_ddc61045c1a24138(player, instance.var_52b44a1dde5e0fc, var_d0dbd0832ef644de);
  player function_3f77cca03aad1c97(var_d0dbd0832ef644de, var_e58a447d6c913557.var_30fb0dee6ae5648, 2);
  player utility::callsharedfunc(#"item", #"hash_5dd38e63b8ac14a4", var_e58a447d6c913557.type);
  namespace_8aff24d5f9f2964::function_86e69830b4062c31({
    #team: instance.team, #var_22392512aa68e918: instance.var_38bd5898b3e30d3b.var_5329c18a0baffd08, #scope: 3
  });
  namespace_8aff24d5f9f2964::function_86e69830b4062c31({
    #var_22392512aa68e918: instance.var_38bd5898b3e30d3b.var_b853a5d7806cf84c, #scope: 1
  });

  if(instance.heli) {
    instance.heli notify(#"hash_b8b971aae4623101");
  }

  if(level.elite_ironclad.var_d87e380efda88326 && getdvarint(@ "hash_30b4430deb1884b0", 0)) {
    if(var_d0dbd0832ef644de.var_846daec514d8428b.var_da62884a6a2f7bb9) {
      player thread hud_message::showsplash(var_d0dbd0832ef644de.var_846daec514d8428b.var_da62884a6a2f7bb9, undefined, undefined, undefined, undefined, var_d0dbd0832ef644de.var_846daec514d8428b.splashlist);
    }

    player challenges::function_bf3b05129da76942();
  } else {
    if(var_d0dbd0832ef644de.var_846daec514d8428b.var_da62884a6a2f7bb9) {
      level thread br::teamsplashbr(var_d0dbd0832ef644de.var_846daec514d8428b.var_da62884a6a2f7bb9, undefined, activity_instance.team, undefined, var_d0dbd0832ef644de.var_846daec514d8428b.splashlist);
    }

    players = activity_instance.playerparticipants;

    foreach(var_bfc406e13364643f in players) {
      var_bfc406e13364643f challenges::function_bf3b05129da76942();
    }
  }

  activity_instance.var_a182644c60e4bd8d = 1;

  if(getdvarint(@ "hash_90dcd8e603e53b73", 1)) {
    function_eac55a8c71fc4829(activity_instance);
    level.var_23a8ca390a5e1aa.var_f8c35c185a5850fa = 1;
  }

  player dlog_recordplayerevent("dlog_event_br_elite_ironclad_extract", ["start_time", activity_instance.analytics.start_time ?? 0, "extract_time", gettime(), "extracted_element", var_e58a447d6c913557.var_30fb0dee6ae5648 ?? "unknown"]);

  if(level.var_23a8ca390a5e1aa.var_f8da97d5c4800447) {
    [[level.var_23a8ca390a5e1aa.var_f8da97d5c4800447]](level.var_23a8ca390a5e1aa.var_6422f22bc9fee1b4, player);
  }
}

function private function_eac55a8c71fc4829(activity_instance) {
  foreach(var_3b1f08d06802a15a in level.var_23a8ca390a5e1aa.var_4af0992a19ca4ea3) {
    foreach(player in level.players) {
      var_aa428fed24d02e9b = player utility::callsharedfunc(#"item", #"hash_d7e5d2a8b89b1a12", "super");
      var_1020c4415305bd08 = player utility::callsharedfunc(#"item", #"hash_d7e5d2a8b89b1a12", "killstreak");

      if(var_3b1f08d06802a15a.var_5528f3a78ba13fd && var_aa428fed24d02e9b.name == var_3b1f08d06802a15a.var_30fb0dee6ae5648) {
        player utility::callsharedfunc(#"item", #"hash_5dd38e63b8ac14a4", "super");
      }

      if(var_3b1f08d06802a15a.var_5528f3a78ba13fd && var_1020c4415305bd08.name == var_3b1f08d06802a15a.var_30fb0dee6ae5648) {
        player utility::callsharedfunc(#"item", #"hash_5dd38e63b8ac14a4", "killstreak");
      }
    }
  }
}

function private function_de5175e57ae31c13(var_d0dbd0832ef644de) {
  currentparticipants = self.playerparticipants;

  foreach(player in currentparticipants) {
    foreach(var_3b1f08d06802a15a in level.var_23a8ca390a5e1aa.var_4af0992a19ca4ea3) {
      if(function_ddc61045c1a24138(player, var_3b1f08d06802a15a, var_d0dbd0832ef644de)) {
        return true;
      }
    }
  }

  return false;
}

function private function_ddc61045c1a24138(player, var_4bd8abd0cbbdb9c7, var_d0dbd0832ef644de) {
  if(var_4bd8abd0cbbdb9c7.var_5528f3a78ba13fd && level.var_23a8ca390a5e1aa.var_f8c35c185a5850fa) {
    return 0;
  }

  var_aa428fed24d02e9b = player utility::callsharedfunc(#"item", #"hash_d7e5d2a8b89b1a12", "super");
  var_1020c4415305bd08 = player utility::callsharedfunc(#"item", #"hash_d7e5d2a8b89b1a12", "killstreak");

  if(var_aa428fed24d02e9b && (!isDefined(var_4bd8abd0cbbdb9c7) || var_aa428fed24d02e9b.name == var_4bd8abd0cbbdb9c7.var_30fb0dee6ae5648) && function_15f3abc96be8be8e(var_d0dbd0832ef644de, var_aa428fed24d02e9b.name)) {
    return {
      #type: "super", #var_30fb0dee6ae5648: var_aa428fed24d02e9b.name
    };
  }

  if(var_1020c4415305bd08 && (!isDefined(var_4bd8abd0cbbdb9c7) || var_1020c4415305bd08.name == var_4bd8abd0cbbdb9c7.var_30fb0dee6ae5648) && function_15f3abc96be8be8e(var_d0dbd0832ef644de, var_1020c4415305bd08.name)) {
    return {
      #type: "killstreak", #var_30fb0dee6ae5648: var_1020c4415305bd08.name
    };
  }
}

function private function_3f77cca03aad1c97(var_d0dbd0832ef644de, var_2f43168b814290d2, var_1103072097fe24c9) {
  player = self;

  if(!isPlayer(player)) {
    return;
  }

  omnvar_name = function_e992f516a53f5b44(var_d0dbd0832ef644de, var_2f43168b814290d2);

  if(!isDefined(omnvar_name) || omnvar_name == "") {
    return;
  }

  teammates = teams::getteamdata(player.team, "players");
  var_ed86bf0321a5d00a = 3;
  squad_index = 0;
  squad_index = int(player.sessionuimemberindex) &var_ed86bf0321a5d00a;

  foreach(player in teammates) {
    var_a77b48162cc41f04 = 3;
    assert(var_1103072097fe24c9 >= 0 && var_1103072097fe24c9 <= var_a77b48162cc41f04);
    assert(squad_index >= 0 && squad_index <= var_ed86bf0321a5d00a);
    player omnvar_utility::function_85d5f88af471ac4b(omnvar_name, 0, 2, int(var_1103072097fe24c9) &var_a77b48162cc41f04);
    player omnvar_utility::function_85d5f88af471ac4b(omnvar_name, 2, 2, squad_index);
  }
}

function private function_e992f516a53f5b44(var_d0dbd0832ef644de, var_2f43168b814290d2) {
  if(!isDefined(var_d0dbd0832ef644de.var_846daec514d8428b) || !isDefined(var_d0dbd0832ef644de.var_846daec514d8428b.var_b59ac5ef3d4327ca)) {
    return;
  }

  if(!isDefined(var_2f43168b814290d2)) {
    return;
  }

  foreach(config in var_d0dbd0832ef644de.var_846daec514d8428b.var_b59ac5ef3d4327ca) {
    if(var_2f43168b814290d2) {
      if(config.itemspawnentry == var_2f43168b814290d2) {
        return config.var_e2c6da573ff45a83;
      }
    }
  }
}

function private function_88ff8516e053646d(player, var_9bca08d7b929df32) {
  if(!isDefined(level.var_23a8ca390a5e1aa.excludeteam)) {
    return false;
  }

  if(var_9bca08d7b929df32 && player.team == level.var_23a8ca390a5e1aa.excludeteam && !getdvarint(@ "hash_e24eea867cf51d59", 0)) {
    return true;
  }

  return false;
}

function private function_fa21ab17da1ac516(part, state, player, var_4bd8abd0cbbdb9c7, var_d0dbd0832ef644de, var_e140650caaf84a52) {
  if(function_88ff8516e053646d(player, var_4bd8abd0cbbdb9c7.var_9bca08d7b929df32)) {
    return false;
  }

  if(!function_ffb62d66afa99768(part, state, var_d0dbd0832ef644de.var_846daec514d8428b.var_38d5f40723870464, var_e140650caaf84a52)) {
    return false;
  }

  if(!function_ddc61045c1a24138(player, var_4bd8abd0cbbdb9c7, var_d0dbd0832ef644de)) {
    return false;
  }

  return true;
}

function private function_ffb62d66afa99768(part, state, var_e152059b676c4718, var_e140650caaf84a52) {
  if(part != var_e152059b676c4718 || state != var_e140650caaf84a52) {
    return false;
  }

  return true;
}

function private function_e829a9c477738e15(instance, player) {
  var_d0dbd0832ef644de = instance.var_7f332a185f67270d;
  var_370c23b8ac4aeb33 = var_d0dbd0832ef644de.var_846daec514d8428b.var_b93327d6e72ffb79;
  instance setscriptablepartstate(instance.type, instance.var_38bd5898b3e30d3b.var_9b98ae1668a64ab9);
  instance.team = function_f02c63b99c9614c9(level.allteamnamelist, player.team);
  function_d41df5f2abfdf2b4(instance, instance.var_38bd5898b3e30d3b.var_9d51237c6c6eb4ea);
  heli = player namespace_222dda57a243d3e3::function_e5e8ddf0aca9ebe0(instance, var_370c23b8ac4aeb33);

  if(isDefined(heli)) {
    if(instance.var_dc43d363f1de45af) {
      instance[[instance.var_dc43d363f1de45af]](var_370c23b8ac4aeb33);
    }

    groundorg = getgroundposition(instance.origin, 1) + (0, 0, -9);
    thread function_8795995ce91a2674(groundorg, var_370c23b8ac4aeb33);

    if(var_d0dbd0832ef644de.var_846daec514d8428b.var_2ac94ac4723dbf2c) {
      level thread br::teamsplashbr(var_d0dbd0832ef644de.var_846daec514d8428b.var_2ac94ac4723dbf2c, player, player.team, undefined, var_d0dbd0832ef644de.var_846daec514d8428b.splashlist);
    }

    namespace_8aff24d5f9f2964::function_86e69830b4062c31({
      #var_22392512aa68e918: instance.var_38bd5898b3e30d3b.var_bb9704371b9f5c59, #scope: 1
    });
    return;
  }

  instance setscriptablepartstate(instance.type, instance.var_38bd5898b3e30d3b.var_8a9914f55b96fefc);
  function_d41df5f2abfdf2b4(instance, instance.var_38bd5898b3e30d3b.var_3ded336bba8610f4);
}

function private function_8795995ce91a2674(position, var_370c23b8ac4aeb33) {
  wait 1.5;
  fxent = spawn("script_model", position);
  fxent setModel("scr_smoke_grenade");
  fxent.angles = (0, 90, 90);
  fxent playSound("smoke_carepackage_expl_trans");
  fxent playLoopSound("smoke_carepackage_smoke_lp");
  fxent setscriptablepartstate("smoke", "on");
  wait 17 + (var_370c23b8ac4aeb33 ?? 0);
  fxent endon(#"death");
  fxent setscriptablepartstate("smoke", "dissipate");
  fxent playSound("smoke_canister_tail_dissipate");
  wait 1;
  fxent stoploopsound();
  wait 4.5;
  fxent delete();
}

function activity_ended(activity_succeeded) {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
  namespace_44f3cc5922e3a432::function_b4ee684c9767e80e(activity_instance);
}

function function_d4acef179eb9f9b2() {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
}

function player_joined_activity(var_8fb6571535ac1544) {}

function player_left_activity(var_8fb6571535ac1544) {}

function function_d0a84259190947be(type, var_e97d65fb61a95460) {
  self setscriptablepartstate(type, self.var_38bd5898b3e30d3b.var_9b98ae1668a64ab9);
}

function function_dc43d363f1de45af(var_370c23b8ac4aeb33) {
  var_2c5b444cdaef3ef0 = getanimlength(level.scr_anim["plunder_extract_heli"]["heli_in"]);
  total_time = (var_370c23b8ac4aeb33 ?? 0) + var_2c5b444cdaef3ef0;
  var_d27475997d21588a = gettime() + int(total_time * 1000);
  setomnvar("ui_br_reach_extraction_platform_timer", var_d27475997d21588a);
}

function function_c2528ae64573b7a4(type, var_e97d65fb61a95460) {
  self setscriptablepartstate(type, self.var_38bd5898b3e30d3b.var_13b2ef0a6330e495);
  setomnvar("ui_br_reach_extraction_platform_timer", 0);
}

function function_106bc96555268bdf(type, var_e97d65fb61a95460) {
  self setscriptablepartstate(type, self.var_38bd5898b3e30d3b.var_8a9914f55b96fefc);
  function_d41df5f2abfdf2b4(self, self.var_38bd5898b3e30d3b.var_3ded336bba8610f4);
}

function private function_734106c4239b501c(usable, player) {
  var_d0dbd0832ef644de = usable.var_7f332a185f67270d;
  var_e58a447d6c913557 = function_ddc61045c1a24138(player, usable.var_52b44a1dde5e0fc, var_d0dbd0832ef644de);

  if(!var_e58a447d6c913557) {
    return {
      #interactable: 0, #string: usable.var_38bd5898b3e30d3b.var_b29a4ed047077bff, #type: "HINT_NOBUTTON"};
  }

  if(function_88ff8516e053646d(player, usable.var_52b44a1dde5e0fc.var_9bca08d7b929df32)) {
    return {
      #interactable: 0, #string: usable.var_38bd5898b3e30d3b.var_f015da9a2794fc2e, #type: "HINT_NOBUTTON"};
  }

  state = usable getscriptablepartstate(usable.type);
  var_97e96fa9deea1150 = var_d0dbd0832ef644de.var_846daec514d8428b.var_38d5f40723870464;

  if(function_ffb62d66afa99768(usable.type, state, var_97e96fa9deea1150, usable.var_38bd5898b3e30d3b.var_8a9914f55b96fefc)) {
    return {
      #string: usable.var_38bd5898b3e30d3b.var_c4563dd23eddfbdb, #type: "HINT_BUTTON"};
  } else if(function_ffb62d66afa99768(usable.type, state, var_97e96fa9deea1150, usable.var_38bd5898b3e30d3b.var_13b2ef0a6330e495)) {
    return {
      #string: usable.var_38bd5898b3e30d3b.var_70758d6e1ae9c2e0, #type: "HINT_BUTTON"};
  }

  return {
    #interactable: 0, #string: &"", #type: "HINT_NODISPLAY"};
}

function private function_15f3abc96be8be8e(var_d0dbd0832ef644de, item_type) {
  foreach(config in var_d0dbd0832ef644de.var_846daec514d8428b.var_b59ac5ef3d4327ca) {
    if(config.itemspawnentry == item_type) {
      return config;
    }
  }
}

function private function_5539d745896a3e95(params) {
  player = self;
  spawn_options = common_item::function_b5f9898fe07a29f9(player);
  spawn_options.var_7a166247da860246 = [];

  foreach(var_3b1f08d06802a15a in level.var_23a8ca390a5e1aa.var_4af0992a19ca4ea3) {
    var_aa428fed24d02e9b = player utility::callsharedfunc(#"item", #"hash_d7e5d2a8b89b1a12", "super");
    var_1020c4415305bd08 = player utility::callsharedfunc(#"item", #"hash_d7e5d2a8b89b1a12", "killstreak");

    if(var_aa428fed24d02e9b.name == var_3b1f08d06802a15a.var_30fb0dee6ae5648) {
      player common_inventory::function_38ff1a66cd956902(spawn_options);
    }

    if(var_1020c4415305bd08.name == var_3b1f08d06802a15a.var_30fb0dee6ae5648) {
      player common_inventory::function_4b4cbbe1c5a19189(spawn_options);
    }
  }

  if(spawn_options.var_7a166247da860246.size) {
    foreach(item in spawn_options.var_7a166247da860246) {
      var_7e03606c14a6558a = common_item::function_61c2c0251e742ffd(item.itemname, 1, spawn_options);

      if(var_7e03606c14a6558a) {
        namespace_44f3cc5922e3a432::function_79a4606fc3858ae5(player, var_7e03606c14a6558a, item.itemname);
      }
    }
  }
}

function private init_dev_gui() {
  devgui::function_9082edeb5db93280("<dev string:x82>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x9f>", "<dev string:xc3>", &function_81e7ec8fb44e9653, 0, 1);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xe7>", "<dev string:x108>", &function_cb3eda9579cd6fd7, 0, 1);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x129>", "<dev string:x137>", &function_d1c54ff293befcf3, 0, 1);
  devgui::function_77df7fe7dd273e10();
}

function private function_d1c54ff293befcf3() {
  foreach(player in level.players) {
    player function_5539d745896a3e95({});
  }
}

function private function_81e7ec8fb44e9653() {
  function_e3b08b8a275d7e1b(undefined);
}

function private function_cb3eda9579cd6fd7() {
  var_5d5eef00a2918fa4 = br_circle::getrandompointinboundssafecircle(0.1, 0.9);
  ground_pos = getgroundposition(var_5d5eef00a2918fa4, 1);
  var_2bd7dcd57461883 = function_e3b08b8a275d7e1b(ground_pos);

  if(!var_2bd7dcd57461883) {
    print("<dev string:x145>");
  }
}

function private function_e3b08b8a275d7e1b(var_273e7110f5838e2d) {
  if(!isDefined(level.var_23a8ca390a5e1aa.var_1da04e0a2e92b1a7)) {
    level.var_23a8ca390a5e1aa.var_1da04e0a2e92b1a7 = [];
  }

  foreach(circle in level.var_23a8ca390a5e1aa.var_1da04e0a2e92b1a7) {
    circle delete();
  }

  level.var_23a8ca390a5e1aa.var_1da04e0a2e92b1a7 = [];
  var_dd682273ab8c4a44 = level.players[0];
  var_5d5eef00a2918fa4 = br_circle::getrandompointinboundssafecircle(0.1, 0.9);
  ground_pos = getgroundposition(var_5d5eef00a2918fa4, 1);
  var_dd682273ab8c4a44 setOrigin(ground_pos);
  var_16607f88a0f4c773 = var_dd682273ab8c4a44.origin;
  var_f9e4b4b0e9f9b7c9 = hashcat(%"activitydefinition:", "<dev string:x14e>");
  var_cd6d759b2c772946 = getscriptbundle(var_f9e4b4b0e9f9b7c9);
  var_9328138adbe9807b = namespace_9085ae059032a84f::function_9129cd8075c85c09(var_cd6d759b2c772946);
  sites = getentitylessscriptablearray(var_9328138adbe9807b.var_81e3e56e59ecbd49.targetname, #targetname);

  foreach(site in sites) {
    tmp = {};
    tmp game_utility::questcircle_create("<dev string:x17d>", site.origin, 750);
    tmp game_utility::questcircle_showtoall();
    level.var_23a8ca390a5e1aa.var_1da04e0a2e92b1a7[level.var_23a8ca390a5e1aa.var_1da04e0a2e92b1a7.size] = tmp.mapcircle;
  }

  var_c00493a990fe968f = function_4eb8b071b23aa229(var_9328138adbe9807b, var_16607f88a0f4c773, var_9328138adbe9807b.var_81e3e56e59ecbd49.var_de478ebe8ee1a747, var_9328138adbe9807b.var_81e3e56e59ecbd49.var_4bd03a412257a615);
  var_dd682273ab8c4a44 game_utility::questcircle_create("<dev string:x190>", var_dd682273ab8c4a44.origin, var_c00493a990fe968f.var_268810e4b839e944);
  var_dd682273ab8c4a44 game_utility::questcircle_showtoall();
  level.var_23a8ca390a5e1aa.var_1da04e0a2e92b1a7[level.var_23a8ca390a5e1aa.var_1da04e0a2e92b1a7.size] = var_dd682273ab8c4a44.mapcircle;

  if(!var_c00493a990fe968f.var_7c413ef204efad76.size) {
    return;
  }

  var_2bd7dcd57461883 = function_53c5309991671ec9(var_c00493a990fe968f.var_7c413ef204efad76, var_16607f88a0f4c773, var_273e7110f5838e2d, var_9328138adbe9807b);

  if(var_2bd7dcd57461883) {
    print("<dev string:x19b>" + var_2bd7dcd57461883.origin);
  }

  if(var_273e7110f5838e2d) {
    tmp = {};
    tmp game_utility::questcircle_create("<dev string:x1aa>", var_273e7110f5838e2d, var_9328138adbe9807b.var_81e3e56e59ecbd49.var_25ee74a0b60823c8);
    tmp game_utility::questcircle_showtoall();
    level.var_23a8ca390a5e1aa.var_1da04e0a2e92b1a7[level.var_23a8ca390a5e1aa.var_1da04e0a2e92b1a7.size] = tmp.mapcircle;
    target_point = function_a6734d791939346b(var_16607f88a0f4c773, var_273e7110f5838e2d, var_9328138adbe9807b.var_81e3e56e59ecbd49.var_25ee74a0b60823c8);
    var_75de127fb065535b = {};
    var_75de127fb065535b game_utility::questcircle_create("<dev string:x17d>", target_point, 750);
    var_75de127fb065535b game_utility::questcircle_showtoall();
    level.var_23a8ca390a5e1aa.var_1da04e0a2e92b1a7[level.var_23a8ca390a5e1aa.var_1da04e0a2e92b1a7.size] = var_75de127fb065535b.mapcircle;
  }

  foreach(site in var_c00493a990fe968f.var_7c413ef204efad76) {
    if(var_2bd7dcd57461883 && site == var_2bd7dcd57461883) {
      continue;
    }

    site game_utility::questcircle_create("<dev string:x190>", site.origin, 1500);
    site game_utility::questcircle_showtoall();
    level.var_23a8ca390a5e1aa.var_1da04e0a2e92b1a7[level.var_23a8ca390a5e1aa.var_1da04e0a2e92b1a7.size] = site.mapcircle;
  }

  if(var_2bd7dcd57461883) {
    var_2bd7dcd57461883 game_utility::questcircle_create("<dev string:x1bc>", var_2bd7dcd57461883.origin, 3000);
    var_2bd7dcd57461883 game_utility::questcircle_showtoall();
    level.var_23a8ca390a5e1aa.var_1da04e0a2e92b1a7[level.var_23a8ca390a5e1aa.var_1da04e0a2e92b1a7.size] = var_2bd7dcd57461883.mapcircle;
  }

  return var_2bd7dcd57461883;
}

# /