/*******************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\ob\activities\ob_activity_nexus.gsc
*******************************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_39d11000e476a42a;
#using script_42f1b4ddcbbf98b4;
#using script_689f8728d45cb7e6;
#using script_77873e194e406c6d;
#using script_7eab314a5c18ea10;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\callbacks;
#using scripts\common\conditional_container;
#using scripts\common\player_broadcasting;
#using scripts\common\system;
#using scripts\ob\activities\ob_activity_definition_utils;
#using scripts\ob\activities\ob_activity_starter;
#using scripts\ob\activities\ob_activity_voting;
#using scripts\ob\systems\ob_activity_manager;

#namespace ob_activity_nexus;

function private autoexec __init__system__() {
  system::register(#"ob_activity_nexus", undefined, &function_f4681074cda3255f, undefined);
}

function private function_f4681074cda3255f() {
  level thread function_5e83e215868f0a92();
}

function private function_d6358626d6fa3376(params) {
  activity_common::function_fa76765b37c0370d();

  foreach(var_29e064d5673991a8 in level.activities.var_520f9c52039bc4a1) {
    function_5170e8ecfb2e5fe7(undefined, var_29e064d5673991a8.var_612e0b25b87384b9);
  }
}

function function_5e83e215868f0a92() {
  activity_common::function_3abef4d1ee430ea4();
  namespace_f2569517845fc51::function_2828191605885a74();
  var_be6d32d0af4abdc8 = level.activities.playerfocusconditions;
  conditional_container::addcondition(var_be6d32d0af4abdc8, &namespace_e1c8f2179967550d::function_a185cc42dd8b626c, []);
  activity_common::function_9fd46b47e0d8481d(0, &function_def6ea68b76bec9a);
  activity_common::function_9fd46b47e0d8481d(1, &namespace_1d3efb0653be7db7::setupinstance);
  activity_common::function_9fd46b47e0d8481d(4, &namespace_1d3efb0653be7db7::function_90a01c3afa80c539);
  activity_common::function_9fd46b47e0d8481d(7, &ob_activity_starter::function_366c395db7231a5e);
  activity_common::function_9fd46b47e0d8481d(9, &namespace_e3929a09068f219a::function_38ec8c47588d4211);
  activity_common::function_9fd46b47e0d8481d(10, &namespace_e3929a09068f219a::function_d5422be66a10dac0);
  activity_common::function_9fd46b47e0d8481d(8, &namespace_1d3efb0653be7db7::function_e4e72aef67109761);
  activity_common::function_9fd46b47e0d8481d(11, &namespace_e1c8f2179967550d::function_28efaa36817be8e7);
  activity_common::function_9fd46b47e0d8481d(13, &function_80a08c0c839df13d);
  activity_common::function_9fd46b47e0d8481d(14, &namespace_e1c8f2179967550d::function_17b1aba9c6f1eb57);
  level.activities.defaultfunctions[7] = &namespace_e3929a09068f219a::function_91481a82c41f9021;
  level.activities.defaultfunctions[8] = &namespace_f2569517845fc51::function_8515664faece0dee;
  level callback::add("zip_teleport_player", &function_eb680b3e71db3e8b);
  level callback::add("register_activities", &function_d6358626d6fa3376);
  level.activities.var_48788c8c3f477931 = [];

  namespace_724b83f4a3ed518c::function_37bf94fc2e69d250();
}

function function_def6ea68b76bec9a(relevantparameters) {
  activitytype = relevantparameters[0];
  activitytypestruct = level.activities.types[activitytype];
  activitytypestruct.commonfunctions[5] = activity_common::function_c18ae2ea1e9c715a(5);
  activitytypestruct.commonfunctions[7] = activity_common::function_c18ae2ea1e9c715a(7);
  activitytypestruct.commonfunctions[8] = activity_common::function_c18ae2ea1e9c715a(8);
}

function function_5170e8ecfb2e5fe7(initfunction = undefined, var_12e5f6176e827fc7, var_be199bb9e036b40b) {
  assert(isfunction(var_12e5f6176e827fc7), "<dev string:x24>");
  var_bffb2dadef9b5a4d = [[var_12e5f6176e827fc7]]();
  assert(isfunction(var_bffb2dadef9b5a4d.metadatafunction), "<dev string:x7a>");

  if(!isDefined(var_be199bb9e036b40b)) {
    var_be199bb9e036b40b = [];
  }

  var_410832b7518f6ee = 0;
  var_4cafe1b275c2065 = spawnStruct();
  var_4cafe1b275c2065.var_2b81a57e0a625d34 = [];
  var_67fe8b19a4d54144 = [[var_bffb2dadef9b5a4d.metadatafunction]]();

  foreach(activityvariantname, var_6a1b5d581429fafd in var_67fe8b19a4d54144) {
    if(!(isDefined(var_6a1b5d581429fafd.locationorigin) && isDefined(var_6a1b5d581429fafd.locationradius))) {
      assertmsg("<dev string:xd3>" + activityvariantname + "<dev string:xfd>");
    }

    var_1f17725d59f6006a = function_f02c63b99c9614c9(var_be199bb9e036b40b, activityvariantname);
    var_f316b60501957d74 = !isDefined(var_1f17725d59f6006a);
    variantscriptstructinfo = activity_common::function_d54f02a6971bb9ab(activityvariantname);

    if(variantscriptstructinfo.variantstruct.var_2cfd453d1fc7102c == "1" || !activity_common::function_6600377543df075(activityvariantname)) {
      var_f316b60501957d74 = 0;
    }

    if(var_f316b60501957d74) {
      activitydefinitionbundle = function_4226758f80b35f6d(activityvariantname, var_67fe8b19a4d54144, var_bffb2dadef9b5a4d, var_4cafe1b275c2065);
      var_2d78e1bb4b4d8fff = function_b4aedd0ea5b35623(activitydefinitionbundle, activityvariantname);
      activitycategory = var_2d78e1bb4b4d8fff.activitycategory;
      activitytype = var_2d78e1bb4b4d8fff.activitytype;

      if(!activity_common::isactivityenabled(activitycategory, activitytype, activityvariantname)) {
        namespace_634561435cfb3169::activitynexuslog("<dev string:x118>" + activitytype + "<dev string:x123>" + activityvariantname + "<dev string:x127>", @ "hash_72a413c7683cfc8d");

        continue;
      }

      if(!namespace_f072bc6489450c19::function_a50b0d2185211831(activitycategory, activitytype) && !var_410832b7518f6ee) {
        var_410832b7518f6ee = function_aa915d741969067e(initfunction, var_12e5f6176e827fc7, activitycategory, activitytype);
      } else if(!var_410832b7518f6ee) {
        namespace_f072bc6489450c19::function_56a218667f3f96b7(activitycategory, activitytype, var_12e5f6176e827fc7);
        var_410832b7518f6ee = 1;
      }

      namespace_f072bc6489450c19::function_2c95c6046bda9988(var_2d78e1bb4b4d8fff);
      namespace_9085ae059032a84f::function_894aafedf7770c7b(activityvariantname, var_67fe8b19a4d54144, var_bffb2dadef9b5a4d);
      continue;
    }

    namespace_634561435cfb3169::activitynexuslog("<dev string:x183>" + activityvariantname + "<dev string:x196>", @ "hash_72a413c7683cfc8d");
  }
}

function private function_aa915d741969067e(initfunction = undefined, var_12e5f6176e827fc7, activitycategory, activitytype) {
  if(!isDefined(level.activities.types[activitytype]) && isfunction(initfunction)) {
    activity_common::registeractivitytype(activitytype, initfunction);
  }

  namespace_f072bc6489450c19::function_234d411b89b0bc06(activitycategory, activitytype, var_12e5f6176e827fc7, undefined, &function_715f55d2f6c1fb4e, undefined, undefined);
  return true;
}

function private function_4226758f80b35f6d(activityvariant, var_67fe8b19a4d54144, var_bffb2dadef9b5a4d, var_4cafe1b275c2065) {
  activitydefinitionbundlename = namespace_9085ae059032a84f::function_608e492974320c76(activityvariant, var_67fe8b19a4d54144, var_bffb2dadef9b5a4d);

  if(!isDefined(activitydefinitionbundlename)) {
    assertmsg("<dev string:x232>" + activityvariant + "<dev string:x25e>");
    return;
  }

  activitydefinitionbundle = undefined;

  if(isDefined(var_4cafe1b275c2065.var_2b81a57e0a625d34[activitydefinitionbundlename])) {
    activitydefinitionbundle = var_4cafe1b275c2065.var_2b81a57e0a625d34[activitydefinitionbundlename];
  } else {
    activitydefinitionbundle = getscriptbundle(activitydefinitionbundlename);
    var_4cafe1b275c2065.var_2b81a57e0a625d34[activitydefinitionbundlename] = activitydefinitionbundle;
    assert(isDefined(activitydefinitionbundle), "<dev string:x2a9>" + activitydefinitionbundlename + "<dev string:x2bc>" + activityvariant + "<dev string:x2d3>");
  }

  return activitydefinitionbundle;
}

function private function_b4aedd0ea5b35623(activitydefinitionbundle, activityvariantname) {
  activitycustomproperties = namespace_9085ae059032a84f::function_9129cd8075c85c09(activitydefinitionbundle);
  var_2d78e1bb4b4d8fff = spawnStruct();
  var_2d78e1bb4b4d8fff.activitycategory = namespace_9085ae059032a84f::function_897014a17bf1cbdc(activitydefinitionbundle);
  var_2d78e1bb4b4d8fff.activitytype = activitycustomproperties.activitytype;
  var_2d78e1bb4b4d8fff.var_4312b79c960726b6 = activityvariantname;
  var_2d78e1bb4b4d8fff.var_ec6d64d71dc7a62b = undefined;
  var_198a30d4bf7f5853 = namespace_9085ae059032a84f::function_e9cffc15e34b2ea3(activitydefinitionbundle);

  if(isDefined(var_198a30d4bf7f5853)) {
    var_2d78e1bb4b4d8fff.var_ec6d64d71dc7a62b = var_198a30d4bf7f5853.var_622af9ed9146813f;
  }

  var_2d78e1bb4b4d8fff.var_e43d97c215c8145e = ob_activity_definition_utils::function_ee700758cb24d61f(activityvariantname, activitydefinitionbundle);
  return var_2d78e1bb4b4d8fff;
}

function private function_715f55d2f6c1fb4e(var_49b766acb5226cde, params) {
  assert(isarray(params) && params.size >= 3 && params.size <= 4, "<dev string:x349>");
  activitytype = params[0];
  varianttag = params[1];
  var_a98d07f7a054ff29 = params[2];
  additionalspawndatastruct = params[3];
  activityinstance = activity_instance_common::createactivityinstance(activitytype, varianttag, undefined, additionalspawndatastruct);
  return activityinstance;
}

function private function_eb680b3e71db3e8b(position) {
  if(!(isDefined(position) && isDefined(position.origin))) {
    assertmsg("<dev string:x39b>");
    return;
  }

  var_1d1735dea2ceacd7 = position.origin;
  var_f8683fa368c9526b = 10000;
  var_c6a18ace1b9e88ad = 5;
  var_b83867c744e07a60 = 0;

  foreach(instance in level.activities.instances) {
    if(!isDefined(instance)) {
      continue;
    }

    var_5d7f8115d24e2b1f = activity_instance_common::function_776ee11e7acc64a5(instance);
    var_fd667b5b15d515f1 = distance2dsquared(var_1d1735dea2ceacd7, var_5d7f8115d24e2b1f);
    var_b1f10d401875f319 = var_f8683fa368c9526b * var_f8683fa368c9526b;

    if(var_fd667b5b15d515f1 <= var_b1f10d401875f319) {
      activity_instance_common::function_e80ace5c61b13188(instance, 0);
    }

    var_b83867c744e07a60++;

    if(var_b83867c744e07a60 >= var_c6a18ace1b9e88ad) {
      waitframe();
      var_b83867c744e07a60 = 0;
    }
  }
}

function private function_80a08c0c839df13d(relevantparameters) {
  assert(isarray(relevantparameters) && relevantparameters.size == 2, "<dev string:x413>");
  var_62dc0596d42b82c8 = relevantparameters[0];
  activityinstance = relevantparameters[1];

  if(player_broadcasting::function_674ee71664c02724(var_62dc0596d42b82c8)) {
    broadcastinstance = var_62dc0596d42b82c8;
    conditional_container::addcondition(var_62dc0596d42b82c8, &namespace_e1c8f2179967550d::function_40cd7a0b02ad86f7, [broadcastinstance, activityinstance]);
  }
}