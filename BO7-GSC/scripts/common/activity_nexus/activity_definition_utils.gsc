/***********************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\activity_nexus\activity_definition_utils.gsc
***********************************************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using scripts\common\activity_nexus\activity_ui.gsc;
#using scripts\common\activity_nexus\activity_player_common.gsc;
#using script_4e1f1a7ef824ddd5;
#using script_570f992e202c79b4;
#using scripts\common\spatial_zone_container.gsc;
#using script_77873e194e406c6d;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\activity_nexus\activity_participation;
#using scripts\common\create_script_utility;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_9085ae059032a84f;

function private autoexec __init__system__() {
  system::register(#"hash_75ef1c018bda9ead", #"activity_common", &function_1a71808721b05e55, undefined);
}

function private function_1a71808721b05e55() {
  if(level.activities.activitynexussettings.var_d8571361f6b82809) {
    level thread function_75c8b4b86793e887();
  }
}

function private function_75c8b4b86793e887() {
  while(true) {
    level waittill(#"hash_7e967560bc92fa01", var_facf97ba9e42d82d);

    if(var_facf97ba9e42d82d.var_b14be9c9b6c6ccbb != "<dev string:x24>") {
      continue;
    }

    if(!level.activities.var_d3b2bc276f3a2973 namespace_4d597cbac7f48986::function_5c0524b11019fac5(var_facf97ba9e42d82d.asset_name)) {
      continue;
    }

    namespace_634561435cfb3169::activitynexuslog("<dev string:x37>" + var_facf97ba9e42d82d.asset_name + "<dev string:x71>", @ "hash_72a413c7683cfc8d");
    level.activities.var_d3b2bc276f3a2973 namespace_4d597cbac7f48986::removefromcache(var_facf97ba9e42d82d.asset_name);
    level.activities.var_a4a513e0fe075256 namespace_4d597cbac7f48986::removefromcache(var_facf97ba9e42d82d.asset_name);
    activityvariantdefinition = {
      #associatedscriptbundlename: var_facf97ba9e42d82d.asset_name, #isactivitydefinition: 1
    };
    activitydefinitionscriptbundle = function_46ffa9802d35187a(var_facf97ba9e42d82d.asset_name, activityvariantdefinition);
    level.activities.var_ecd90a9fee3dfb36[var_facf97ba9e42d82d.asset_name] = activitydefinitionscriptbundle.customproperties;
  }
}

function function_39e63e1ba6bb0132() {
  function_6bd660c7f44c1f4d();
  function_8e61e0c482c0d59e();
}

function function_74af1ab4059e3c06(associatedscriptbundlename, activityvariant) {
  if(isDefined(level.activities.definitions[activityvariant])) {
    namespace_634561435cfb3169::activitynexuslog("<dev string:x9a>" + activityvariant + "<dev string:xa5>", @ "hash_72a413c7683cfc8d");

    return getactivitydefinition(activityvariant);
  }

  if(!isxhashasset(associatedscriptbundlename)) {
    var_9955f93e8f3e6b37 = strtok(associatedscriptbundlename, ":");

    if(var_9955f93e8f3e6b37.size == 1) {
      associatedscriptbundlename = "activitydefinition:" + associatedscriptbundlename;
    }

    associatedscriptbundlename = getxhashasset(associatedscriptbundlename);
  }

  activityvariantdefinition = {
    #associatedscriptbundlename: associatedscriptbundlename, #isactivitydefinition: 1
  };
  activitydefinitionscriptbundle = function_46ffa9802d35187a(associatedscriptbundlename, activityvariantdefinition);
  activitycategory = function_897014a17bf1cbdc(activitydefinitionscriptbundle);
  activitytype = function_39e5d416275f6445(activitydefinitionscriptbundle);

  if(!activity_common::isactivityenabled(activitycategory, activitytype, activityvariant)) {
    namespace_634561435cfb3169::activitynexuslog("<dev string:x9a>" + activitytype + "<dev string:xe6>" + activityvariant + "<dev string:xea>", @ "hash_72a413c7683cfc8d");

    return;
  }

  if(!isDefined(level.activities.definitions[activityvariant])) {
    if(!isDefined(level.activities.var_ecd90a9fee3dfb36[associatedscriptbundlename])) {
      level.activities.var_ecd90a9fee3dfb36[associatedscriptbundlename] = activitydefinitionscriptbundle.customproperties;
    }

    level.activities.definitions[activityvariant] = activityvariantdefinition;
    utility::flag_set("activity_nexus_definition_registered");

    namespace_634561435cfb3169::activitynexuslog("<dev string:x146>" + activityvariant + "<dev string:x159>", @ "hash_72a413c7683cfc8d");

    if(isDefined(level.activities.var_e19a335333e508fd)) {
      [[level.activities.var_e19a335333e508fd]](activityvariant, activityvariantdefinition);
    }
  }

  return getactivitydefinition(activityvariant);
}

function function_6bd660c7f44c1f4d(var_6a7a7b3aaf420352 = 1, var_be199bb9e036b40b = undefined) {
  foreach(var_29e064d5673991a8 in level.activities.var_520f9c52039bc4a1) {
    function_664cf0573acf7598(var_29e064d5673991a8.var_612e0b25b87384b9, var_6a7a7b3aaf420352, var_be199bb9e036b40b);
  }

  activity_common::function_fa76765b37c0370d();
}

function function_664cf0573acf7598(var_70b71038e3e18d26, var_6a7a7b3aaf420352 = 1, var_be199bb9e036b40b = undefined) {
  utility::production_map_assert(isfunction(var_70b71038e3e18d26), "The Create Script 'GetInfo' function passed in is either undefined or not a function.");
  var_bffb2dadef9b5a4d = [[var_70b71038e3e18d26]]();
  utility::production_map_assert(isfunction(var_bffb2dadef9b5a4d.metadatafunction), "The Create Script 'getActivityInstanceMetaData' function passed is undefined or invalid.");
  var_67fe8b19a4d54144 = [[var_bffb2dadef9b5a4d.metadatafunction]]();

  if(!isDefined(var_be199bb9e036b40b)) {
    var_be199bb9e036b40b = [];
  }

  if(var_6a7a7b3aaf420352 && isfunction(var_bffb2dadef9b5a4d.mainfunction)) {
    [[var_bffb2dadef9b5a4d.mainfunction]]();
  }

  activitynexussettings = level.activities.activitynexussettings;

  foreach(activityvariantname, variantmetadata in var_67fe8b19a4d54144) {
    var_1f17725d59f6006a = function_f02c63b99c9614c9(var_be199bb9e036b40b, activityvariantname);
    var_f316b60501957d74 = !isDefined(var_1f17725d59f6006a);

    if(var_f316b60501957d74 && !isDefined(level.activities.definitions[activityvariantname])) {
      function_894aafedf7770c7b(activityvariantname, var_67fe8b19a4d54144, var_bffb2dadef9b5a4d);

      if(!activitynexussettings.var_df9dd732e8ef4771) {
        struct = spawnStruct();
        [[var_bffb2dadef9b5a4d.var_934f068483ae4ddb]](activityvariantname, struct, activityvariantname);
      }

      continue;
    }

    if(isDefined(level.activities.definitions[activityvariantname])) {
      namespace_634561435cfb3169::activitynexuslog("<dev string:x9a>" + activityvariantname + "<dev string:xa5>", @ "hash_72a413c7683cfc8d");
      continue;
    }

    namespace_634561435cfb3169::activitynexuslog("<dev string:x9a>" + activityvariantname + "<dev string:x194>", @ "hash_72a413c7683cfc8d");
  }
}

function function_894aafedf7770c7b(activityvariantname, var_67fe8b19a4d54144, var_bffb2dadef9b5a4d) {
  scriptbundlename = function_608e492974320c76(activityvariantname, var_67fe8b19a4d54144, var_bffb2dadef9b5a4d);
  variantscriptstructinfo = activity_common::function_d54f02a6971bb9ab(activityvariantname);

  if(isDefined(scriptbundlename) && variantscriptstructinfo.variantstruct.var_2cfd453d1fc7102c != "1") {
    activitydefinition = function_74af1ab4059e3c06(scriptbundlename, activityvariantname);

    if(isDefined(activitydefinition)) {
      activitydefinition.var_fb5459d9e8df3630 = 1;
      activitydefinition.var_282249d8b7ee5bc5 = var_bffb2dadef9b5a4d.var_934f068483ae4ddb;
      activitydefinition.var_49b766acb5226cde = var_bffb2dadef9b5a4d.metadatafunction;
    }
  }
}

function function_608e492974320c76(activityvariantname, var_67fe8b19a4d54144, var_bffb2dadef9b5a4d) {
  activitydefinitionbundlename = undefined;
  var_6a1b5d581429fafd = var_67fe8b19a4d54144[activityvariantname];

  if(!isDefined(var_6a1b5d581429fafd)) {
    return function_ebeacac960b1bd3e(activityvariantname);
  }

  if(isDefined(var_6a1b5d581429fafd.scriptbundle) && var_6a1b5d581429fafd.scriptbundle != "") {
    activitydefinitionbundlename = var_6a1b5d581429fafd.scriptbundle;
  } else if(isDefined(var_6a1b5d581429fafd.parentvariant)) {
    return function_608e492974320c76(var_6a1b5d581429fafd.parentvariant, var_67fe8b19a4d54144, var_bffb2dadef9b5a4d);
  }

  if(!isDefined(activitydefinitionbundlename) && isDefined(var_bffb2dadef9b5a4d.scriptbundle) && var_bffb2dadef9b5a4d.scriptbundle != "") {
    activitydefinitionbundlename = var_bffb2dadef9b5a4d.scriptbundle;
  }

  var_9955f93e8f3e6b37 = strtok(activitydefinitionbundlename, ":");

  if(var_9955f93e8f3e6b37.size == 1) {
    activitydefinitionbundlename = "activitydefinition:" + activitydefinitionbundlename;
  }

  return activitydefinitionbundlename;
}

function function_2c1f6f3cc3322582(var_7605e6a744ed0ba0) {
  activityvariantstructs = level.activities.var_dd80223f1900e086;

  foreach(activityvariantstruct in activityvariantstructs) {
    if(isDefined(activityvariantstruct.variantstruct.activity_bundle) && activityvariantstruct.variantstruct.activity_bundle != "") {
      activityvariantname = activityvariantstruct.variantstruct.name;
      var_f316b60501957d74 = isDefined(function_f02c63b99c9614c9(var_7605e6a744ed0ba0, activityvariantname));

      if(var_f316b60501957d74) {
        function_d6e5b263d3ada8d5(activityvariantstruct);
      }
    }
  }
}

function function_8e61e0c482c0d59e(var_4ff2ea7f120f6246) {
  activity_common::function_fa76765b37c0370d();

  if(!isDefined(var_4ff2ea7f120f6246)) {
    var_4ff2ea7f120f6246 = [];
  }

  activityvariantstructs = level.activities.var_dd80223f1900e086;

  foreach(activityvariantstruct in activityvariantstructs) {
    if(isDefined(activityvariantstruct.variantstruct.activity_bundle) && activityvariantstruct.variantstruct.activity_bundle != "") {
      activityvariantname = activityvariantstruct.variantstruct.name;
      var_b92299b8f181b6b6 = isDefined(function_f02c63b99c9614c9(var_4ff2ea7f120f6246, activityvariantname));

      if(!var_b92299b8f181b6b6) {
        function_d6e5b263d3ada8d5(activityvariantstruct);
      }
    }
  }
}

function function_9937227c287fd481(activityinstance) {
  activitydefinition = function_837a0c8626c9b419(activityinstance);

  if(isDefined(activitydefinition.var_49b766acb5226cde)) {
    function_3c7069402fa2172e(activityinstance, activitydefinition.var_49b766acb5226cde);
  }

  function_ae58efce66efaf8d(activityinstance);
  activityvariantname = activityinstance.varianttag;
  function_46f5af01b35899df(activityvariantname, activityinstance);
}

function function_46f5af01b35899df(activityvariantname, spatialzonecontainer, specificzonename) {
  for(variantscriptstructinfo = activity_common::function_d54f02a6971bb9ab(activityvariantname); isDefined(variantscriptstructinfo); variantscriptstructinfo = undefined) {
    variantstruct = variantscriptstructinfo.variantstruct;

    if(isDefined(variantstruct.origin) && spatial_zone_container::function_3819f09eefb741e2(spatialzonecontainer, "Center_Spatial_Zone") == 0) {
      spatial_zone_container::function_847140d2863dfbf8(spatialzonecontainer, "Center_Spatial_Zone", variantstruct.origin);
    }

    linkedstructs = variantscriptstructinfo.linkedstructs;

    foreach(linkedstruct in linkedstructs) {
      var_e473840ecda32a60 = (linkedstruct.targetname === "activity_nexus_spatial_zone" || linkedstruct.activity_type_key === "activity_nexus_spatial_zone") && isstring(linkedstruct.script_noteworthy) && linkedstruct.script_noteworthy != "";

      if(var_e473840ecda32a60) {
        if(isDefined(specificzonename) && linkedstruct.script_noteworthy != specificzonename) {
          continue;
        }

        zoneinfostruct = function_85ef28a4069ec23f(spatialzonecontainer, linkedstruct.script_noteworthy);
        ignoreheight = zoneinfostruct.ignoreheightvalue == 1;
        spatial_zone_container::function_847140d2863dfbf8(spatialzonecontainer, linkedstruct.script_noteworthy, linkedstruct.origin, linkedstruct.radius, ignoreheight);

        if(activity_instance_common::isactivityinstance(spatialzonecontainer) && zoneinfostruct.var_35f4d21e238902eb == 1) {
          spatial_zone_container::function_3edbf3270263b31b(spatialzonecontainer, linkedstruct.script_noteworthy, &activity_instance_common::function_776ee11e7acc64a5, [spatialzonecontainer]);
        }
      }
    }

    parentactivityvariantname = variantstruct.parent;

    if(isstring(parentactivityvariantname)) {
      variantscriptstructinfo = activity_common::function_d54f02a6971bb9ab(parentactivityvariantname);
      continue;
    }
  }
}

function getactivitydefinition(varianttag) {
  activitydef = level.activities.definitions[varianttag];
  utility::production_map_assert(isDefined(activitydef), "The activity definition being retrieved is undefined. Activity Variant Tag:" + varianttag);
  return activitydef;
}

function function_326a5e04c9b438f5(activitytype) {
  activitydefinitionlist = [];
  utility::production_map_assert(isDefined(level.activities.types[activitytype]), "Activity type has not been registered yet.");

  foreach(activityvariantname, activitydefinition in level.activities.definitions) {
    if(function_39e5d416275f6445(activitydefinition) == activitytype) {
      activitydefinitionlist[activityvariantname] = activitydefinition;
    }
  }

  return activitydefinitionlist;
}

function function_d795f5e961e88824(activitytype) {
  var_f1809456dfd99830 = [];
  utility::production_map_assert(isDefined(level.activities.types[activitytype]), "Activity type has not been registered yet.");

  foreach(activityvariantname, activitydefinition in level.activities.definitions) {
    if(function_39e5d416275f6445(activitydefinition) == activitytype) {
      var_f1809456dfd99830[var_f1809456dfd99830.size] = activityvariantname;
    }
  }

  return var_f1809456dfd99830;
}

function function_837a0c8626c9b419(activityinstance = self) {
  utility::production_map_assert(activity_instance_common::isactivityinstance(activityinstance), "This function requires that an Activity Instance struct is either passed in as an argument or is 'self.' Neither are true in this case.");
  return getactivitydefinition(activityinstance.var_92d44ce3003a3b22 ?? activityinstance.varianttag);
}

function private function_39e5d416275f6445(var_e0bbf417e9178e6) {
  customproperties = function_9129cd8075c85c09(var_e0bbf417e9178e6);
  return customproperties.activitytype;
}

function function_897014a17bf1cbdc(var_e0bbf417e9178e6) {
  activitycustomproperties = function_7519b3cb84aa1601(var_e0bbf417e9178e6);

  if(isDefined(activitycustomproperties.activitytypegroup[0].variant_object.activitycategory)) {
    return activitycustomproperties.activitytypegroup[0].variant_object.activitycategory;
  }

  return "None";
}

function function_ac11e0fa8d55a478(var_e0bbf417e9178e6, abandontriggertype) {
  var_310e111620b410d7 = function_40742eaedfb92ecb(var_e0bbf417e9178e6);
  var_e8daac372dd15d10 = var_310e111620b410d7.var_fb4dd0352a7b7099.playerabandonsettings;
  var_241f820ed67e94be = var_310e111620b410d7.var_fb4dd0352a7b7099.playerabandontriggers;
  var_6178a1328dfaef88 = undefined;

  if(abandontriggertype == 0) {
    if(isDefined(var_e8daac372dd15d10.var_284b29f91b257f2d) && var_e8daac372dd15d10.var_284b29f91b257f2d.size > 0) {
      var_6178a1328dfaef88 = var_e8daac372dd15d10.var_284b29f91b257f2d;
    } else {
      var_6178a1328dfaef88 = var_241f820ed67e94be.var_5363846658bb4e31;
    }
  } else if(abandontriggertype == 1) {
    if(isDefined(var_e8daac372dd15d10.var_f1ed5c4b2cbcfb6d) && var_e8daac372dd15d10.var_f1ed5c4b2cbcfb6d.size > 0) {
      var_6178a1328dfaef88 = var_e8daac372dd15d10.var_f1ed5c4b2cbcfb6d;
    } else {
      var_6178a1328dfaef88 = var_241f820ed67e94be.var_b66328fcefdc5a0a;
    }
  } else if(abandontriggertype == 2) {
    var_6178a1328dfaef88 = var_241f820ed67e94be.var_75ecd3e9f8da3e2e;
  } else if(abandontriggertype == 3) {
    var_6178a1328dfaef88 = var_241f820ed67e94be.var_f393956a4ef608b5;
  }

  if(!isDefined(var_6178a1328dfaef88)) {
    utility::production_map_assert(0, "<dev string:x22f>" + abandontriggertype + "<dev string:x246>");
  }

  return var_6178a1328dfaef88;
}

function function_65a59cc724e4ec89(var_e0bbf417e9178e6, abandontriggertype) {
  var_6178a1328dfaef88 = function_ac11e0fa8d55a478(var_e0bbf417e9178e6, abandontriggertype);

  if(isarray(var_6178a1328dfaef88) && var_6178a1328dfaef88.size == 1) {
    return istrue(var_6178a1328dfaef88[0].variant_object.var_2aed9f2a24e6ec3e);
  }

  return istrue(var_6178a1328dfaef88.isenabled);
}

function function_868c1e057e9368da(var_e0bbf417e9178e6, abandontriggertype) {
  var_6178a1328dfaef88 = function_ac11e0fa8d55a478(var_e0bbf417e9178e6, abandontriggertype);

  if(isarray(var_6178a1328dfaef88) && var_6178a1328dfaef88.size == 1) {
    return istrue(var_6178a1328dfaef88[0].variant_object.var_a55cbf84d5f69650);
  }

  return var_6178a1328dfaef88.var_79b007c16dba1689 ?? 0;
}

function function_dcdc4984a7c518e9(var_e0bbf417e9178e6, abandontriggertype) {
  var_6178a1328dfaef88 = function_ac11e0fa8d55a478(var_e0bbf417e9178e6, abandontriggertype);

  if(isarray(var_6178a1328dfaef88) && var_6178a1328dfaef88.size == 1) {
    return istrue(var_6178a1328dfaef88[0].variant_object.var_ef8d9e5ff2915aa6);
  }

  return var_6178a1328dfaef88.broadcastenabled ?? 1;
}

function function_9129cd8075c85c09(var_e0bbf417e9178e6) {
  activitycustomproperties = function_7519b3cb84aa1601(var_e0bbf417e9178e6);

  if(isDefined(activitycustomproperties) && isDefined(activitycustomproperties.activitytypegroup) && activitycustomproperties.activitytypegroup.size > 0) {
    var_2fdf266ead510f82 = activitycustomproperties.activitytypegroup[0].variant_object.var_2fdf266ead510f82;

    if(isDefined(var_2fdf266ead510f82)) {
      return var_2fdf266ead510f82[0].variant_object;
    }
  }

  utility::production_map_assert(0, "<dev string:x266>");
}

function function_13b825099ff661e(activityinstance) {
  activityvariantdefinition = activityinstance function_837a0c8626c9b419();
  var_f2d9e7c8174d06a3 = function_d32fa66f2924c90d(activityvariantdefinition);

  if(isDefined(var_f2d9e7c8174d06a3)) {
    var_e2de1e5756b8675d = getscriptbundle(var_f2d9e7c8174d06a3);

    if(isDefined(var_e2de1e5756b8675d)) {
      activityinstance.var_641e35580847346e = function_43b5ed5a14a56573(#"hash_4411c2664941d558", var_f2d9e7c8174d06a3);

      if(isDefined(activityinstance.var_641e35580847346e)) {
        function_136ef61241bb5c46(activityinstance.var_641e35580847346e, self, {
          #players: []
        });
        self.var_f9892c97568a5184 = 1;
      }
    }
  }
}

function function_f63a19539743efa6(activityinstance, var_923bcd5ca69db028) {
  if(var_923bcd5ca69db028 && activityinstance) {
    function_136ef61241bb5c46(var_923bcd5ca69db028, self, {
      #players: []
    });
    activityinstance.var_f9892c97568a5184 = 1;
  }
}

function function_f23bdcfc447427ae(playerlist, var_29047ddb8e61612d, maxprogress, rewardamount = -1) {
  updateprogress(var_29047ddb8e61612d, self, maxprogress, {
    #players: playerlist
  });
  function_37c078e2f8ea7dc(rewardamount, self, {
    #players: playerlist
  });
}

function function_4978eb24baa84155(activityinstance, players) {
  function_136ef61241bb5c46(-1, activityinstance, {
    #players: players
  });
}

function function_798b996657602cd2(activityinstance, players) {
  if(isDefined(activityinstance.var_641e35580847346e)) {
    function_136ef61241bb5c46(activityinstance.var_641e35580847346e, activityinstance, {
      #players: players
    });
  }
}

function updatetimer(var_60b6fd3cb8075d10, activityinstance, var_acbaed5b6084ba8e) {
  if(!isDefined(var_60b6fd3cb8075d10)) {
    return;
  }

  if(!activity_instance_common::isactivityinstance(activityinstance)) {
    utility::production_map_assert(0, "updateTimerForPlayers: no valid activity instance specified");
    return;
  }

  var_8aed4c80d7354bc2 = 0;

  if(var_60b6fd3cb8075d10 != 0) {
    var_8aed4c80d7354bc2 = int(max(0, gettime() + var_60b6fd3cb8075d10 * 1000));
  }

  if(!isDefined(var_acbaed5b6084ba8e)) {
    var_acbaed5b6084ba8e = {};
  }

  var_acbaed5b6084ba8e.var_70ceaa17995f7807 = 0;
  var_acbaed5b6084ba8e.players = activityinstance function_9a67de09579cf0a2();
  function_1c90859b607a24a2("ui_activity_end_time", var_8aed4c80d7354bc2, activityinstance, var_acbaed5b6084ba8e);
}

function updateprogress(currentprogress, activityinstance, maxprogress, var_acbaed5b6084ba8e) {
  if(!isDefined(currentprogress) && !isDefined(maxprogress)) {
    return;
  }

  if(!activity_instance_common::isactivityinstance(activityinstance)) {
    utility::production_map_assert(0, "updateProgressForPlayers: no valid activity instance specified");
    return;
  }

  if(!isDefined(var_acbaed5b6084ba8e)) {
    var_acbaed5b6084ba8e = {};
  }

  if(!isDefined(var_acbaed5b6084ba8e.players)) {
    var_acbaed5b6084ba8e.players = activityinstance function_9a67de09579cf0a2();
  }

  if(isDefined(currentprogress)) {
    if(!isDefined(var_acbaed5b6084ba8e)) {
      var_acbaed5b6084ba8e = {};
    }

    var_acbaed5b6084ba8e.var_70ceaa17995f7807 = 0;
    function_1c90859b607a24a2("ui_activity_progress", currentprogress, activityinstance, var_acbaed5b6084ba8e);
  }

  if(isDefined(maxprogress)) {
    if(!isDefined(var_acbaed5b6084ba8e)) {
      var_acbaed5b6084ba8e = {};
    }

    var_acbaed5b6084ba8e.var_70ceaa17995f7807 = 0;
    function_1c90859b607a24a2("ui_activity_progress_max", maxprogress, activityinstance, var_acbaed5b6084ba8e);
  }
}

function function_a0a94881bc380bbf(stepindex, activityinstance, var_acbaed5b6084ba8e) {
  if(!isDefined(stepindex)) {
    utility::production_map_assert(0, "updateStepIndex : stepIndex is invalid!");
    return;
  }

  if(!activity_instance_common::isactivityinstance(activityinstance)) {
    utility::production_map_assert(0, "updateStepIndex: no valid activity instance specified");
    return;
  }

  if(!isDefined(var_acbaed5b6084ba8e)) {
    var_acbaed5b6084ba8e = {};
  }

  if(!isDefined(var_acbaed5b6084ba8e.players)) {
    var_acbaed5b6084ba8e.players = activityinstance function_9a67de09579cf0a2();
  }

  var_acbaed5b6084ba8e.var_70ceaa17995f7807 = 0;
  function_1c90859b607a24a2("ui_activity_step_index", stepindex ?? 0, activityinstance, var_acbaed5b6084ba8e);
  return 1;
}

function function_563df3652cd3d9c4(activityinstance) {
  if(!activity_instance_common::isactivityinstance(activityinstance)) {
    utility::production_map_assert(0, "updateStepIndex: no valid activity instance specified");
    return;
  }

  storedomnvarvalue = activity_instance_common::function_cbd9eccae7248167(activityinstance, "ui_activity_step_index");
  return storedomnvarvalue;
}

function function_16b3cfd89a1669f7(state, activityinstance, var_acbaed5b6084ba8e) {
  if(!isDefined(state)) {
    utility::production_map_assert(0, "updateActivityState : state is invalid!");
    return;
  }

  if(!activity_instance_common::isactivityinstance(activityinstance)) {
    utility::production_map_assert(0, "updateActivityState: no valid activity instance specified");
    return;
  }

  if(!isDefined(var_acbaed5b6084ba8e)) {
    var_acbaed5b6084ba8e = {};
  }

  if(!isDefined(var_acbaed5b6084ba8e.players)) {
    var_acbaed5b6084ba8e.players = activityinstance function_9a67de09579cf0a2();
  }

  var_acbaed5b6084ba8e.var_70ceaa17995f7807 = 0;
  function_1c90859b607a24a2("ui_activity_state", state ?? 0, activityinstance, var_acbaed5b6084ba8e);
  return 1;
}

function function_63ba9cba37249190(var_96e03e4694aca71c, activityinstance, var_acbaed5b6084ba8e) {
  if(!isDefined(var_96e03e4694aca71c)) {
    utility::production_map_assert(0, "UpdateActivityDescParam : descParam is invalid!");
    return;
  }

  if(!activity_instance_common::isactivityinstance(activityinstance)) {
    utility::production_map_assert(0, "UpdateActivityDescParam: no valid activity instance specified");
    return;
  }

  if(!isDefined(var_acbaed5b6084ba8e)) {
    var_acbaed5b6084ba8e = {};
  }

  if(!isDefined(var_acbaed5b6084ba8e.players)) {
    var_acbaed5b6084ba8e.players = activityinstance function_9a67de09579cf0a2();
  }

  var_acbaed5b6084ba8e.var_70ceaa17995f7807 = -1;
  function_1c90859b607a24a2("ui_activity_description_param", var_96e03e4694aca71c, activityinstance, var_acbaed5b6084ba8e);
  return 1;
}

function function_9a67de09579cf0a2() {
  activityinstance = self;

  if(!activity_instance_common::isactivityinstance(activityinstance)) {
    utility::production_map_assert(0, "getActivityFocusedPlayers: no valid activity instance specified");
    return;
  }

  players = activityinstance.playerparticipants;
  var_a40f96d515a0d5df = [];
  activityinstanceid = activityinstance.id;

  foreach(player in players) {
    var_71c9481d44c7260c = namespace_e55955ff7520be97::function_e811448130016c90(player);
    var_8edab14b17925e81 = var_71c9481d44c7260c.id;

    if(player.var_e0d9496db5b74827 == activityinstanceid || var_8edab14b17925e81 == activityinstanceid) {
      var_a40f96d515a0d5df[var_a40f96d515a0d5df.size] = player;
    }
  }

  return var_a40f96d515a0d5df;
}

function function_37c078e2f8ea7dc(rewardamount, activityinstance, var_acbaed5b6084ba8e) {
  if(!isDefined(rewardamount)) {
    return;
  }

  if(!activity_instance_common::isactivityinstance(activityinstance)) {
    utility::production_map_assert(0, "updateRewardForPlayers: no valid activity instance specified");
    return;
  }

  if(!isDefined(var_acbaed5b6084ba8e)) {
    var_acbaed5b6084ba8e = {};
  }

  var_acbaed5b6084ba8e.var_70ceaa17995f7807 = 0;
  var_acbaed5b6084ba8e.players = activityinstance function_9a67de09579cf0a2();
  function_1c90859b607a24a2("ui_activity_reward_amount", rewardamount, activityinstance, var_acbaed5b6084ba8e);
}

function private function_136ef61241bb5c46(index, activityinstance, var_acbaed5b6084ba8e) {
  if(!isDefined(index)) {
    return;
  }

  if(!activity_instance_common::isactivityinstance(activityinstance)) {
    utility::production_map_assert(0, "updateActivityIndexForPlayers: no valid activity instance specified");
    return;
  }

  if(!isDefined(var_acbaed5b6084ba8e)) {
    var_acbaed5b6084ba8e = {};
  }

  var_acbaed5b6084ba8e.var_70ceaa17995f7807 = -1;
  function_1c90859b607a24a2("ui_activity_index", index, activityinstance, var_acbaed5b6084ba8e);
}

function function_a0de4120bd59665(activityinstance) {
  return !activityinstance.var_f9892c97568a5184;
}

function function_f3faf60f17dfa84e(player) {
  var_e5001cec409fcb5c = namespace_e55955ff7520be97::function_4d91a4618b9a4e05(player, &function_a0de4120bd59665);
  var_10ae9c5b1a4aa3d1 = var_e5001cec409fcb5c.id;
  var_71c9481d44c7260c = namespace_e55955ff7520be97::function_e811448130016c90(player);
  var_8edab14b17925e81 = var_71c9481d44c7260c.id;

  if(var_10ae9c5b1a4aa3d1 === var_8edab14b17925e81) {
    var_10ae9c5b1a4aa3d1 = undefined;
  }

  if(player.var_e0d9496db5b74827 === var_8edab14b17925e81) {
    player.var_e0d9496db5b74827 = undefined;
  }

  if(player.var_e0d9496db5b74827 === var_10ae9c5b1a4aa3d1) {
    return;
  }

  if(isDefined(player.var_e0d9496db5b74827)) {
    var_45978d8f0c4e57ac = level.activities.instances[player.var_e0d9496db5b74827];
    var_45978d8f0c4e57ac namespace_87e88436420476a::function_9b636510b59558bf([player]);
    player.var_e0d9496db5b74827 = undefined;
    relevantinfostruct = spawnStruct();
    relevantinfostruct.playerlist = [player];
    activity_instance_common::announceactivitymoment(var_45978d8f0c4e57ac, "PlayerLoseFocusedOnActivity", relevantinfostruct);
  }

  if(isDefined(var_10ae9c5b1a4aa3d1)) {
    var_e5001cec409fcb5c namespace_87e88436420476a::function_14f2860d96cf2c0f([player]);
    player.var_e0d9496db5b74827 = var_10ae9c5b1a4aa3d1;
    relevantinfostruct = spawnStruct();
    relevantinfostruct.playerlist = [player];
    activity_instance_common::announceactivitymoment(var_e5001cec409fcb5c, "PlayerFocusedOnActivity", relevantinfostruct);
  }
}

function private function_1c90859b607a24a2(omnvar, value, activityinstance, var_acbaed5b6084ba8e) {
  if(!activity_instance_common::isactivityinstance(activityinstance)) {
    utility::production_map_assert(0, "setOmnvarForPlayers: no valid activity instance specified");
    return;
  }

  players = var_acbaed5b6084ba8e.players;

  if(!isDefined(players)) {
    players = activityinstance.playerparticipants;
  }

  var_70ceaa17995f7807 = var_acbaed5b6084ba8e.var_70ceaa17995f7807 ?? 0;
  namespace_e55955ff7520be97::function_674cca638cafcae3(players, activityinstance, omnvar, value, var_70ceaa17995f7807);
}

function getminplayercount(var_e0bbf417e9178e6) {
  var_310e111620b410d7 = function_40742eaedfb92ecb(var_e0bbf417e9178e6);

  if(!isDefined(var_310e111620b410d7.var_fb4dd0352a7b7099.playerjoinsettings.minplayercount)) {
    return 0;
  }

  return var_310e111620b410d7.var_fb4dd0352a7b7099.playerjoinsettings.minplayercount;
}

function getmaxplayercount(var_e0bbf417e9178e6) {
  var_310e111620b410d7 = function_40742eaedfb92ecb(var_e0bbf417e9178e6);

  if(!isDefined(var_310e111620b410d7.var_fb4dd0352a7b7099.playerjoinsettings.maxplayercount)) {
    utility::production_map_assert(0, "An activity with a maximum player count of 0 doesn't make sense. Check to see if the ScriptBundle was setup properly");
    return 0;
  }

  return var_310e111620b410d7.var_fb4dd0352a7b7099.playerjoinsettings.maxplayercount;
}

function function_4745f33d7aa0a13(var_e0bbf417e9178e6, fromstate, tostate) {
  var_94aa8ab04072fb77 = [];
  var_94aa8ab04072fb77 = function_621f97c4662893e(var_e0bbf417e9178e6, fromstate, tostate, var_94aa8ab04072fb77);
  return var_94aa8ab04072fb77;
}

function function_3fd7ab2fbc0fbc72(var_e0bbf417e9178e6) {
  var_310e111620b410d7 = function_40742eaedfb92ecb(var_e0bbf417e9178e6);
  return istrue(var_310e111620b410d7.var_fb4dd0352a7b7099.playerjoinsettings.var_32f3cd5d6b5c65ca);
}

function function_78fa68ce3733accd(var_e0bbf417e9178e6) {
  var_310e111620b410d7 = function_40742eaedfb92ecb(var_e0bbf417e9178e6);
  return istrue(var_310e111620b410d7.var_fb4dd0352a7b7099.playerjoinsettings.var_c781cf9442a118d5);
}

function function_a79b1feb5419d1ac(var_e0bbf417e9178e6) {
  var_310e111620b410d7 = function_40742eaedfb92ecb(var_e0bbf417e9178e6);
  return istrue(var_310e111620b410d7.var_fb4dd0352a7b7099.playerjoinsettings.var_98edc118b0c8a2e4);
}

function function_6e5624d15e574a2a(var_e0bbf417e9178e6) {
  var_310e111620b410d7 = function_40742eaedfb92ecb(var_e0bbf417e9178e6);
  activitycategory = function_897014a17bf1cbdc(var_e0bbf417e9178e6);

  if(activitycategory == "None") {
    return false;
  }

  return istrue(var_310e111620b410d7.var_fb4dd0352a7b7099.playerjoinsettings.var_a63bac43c15176f);
}

function function_a20ffdf4fe1e295(var_e0bbf417e9178e6) {
  var_310e111620b410d7 = function_40742eaedfb92ecb(var_e0bbf417e9178e6);
  var_d436933c01954baa = var_310e111620b410d7.var_b6b515a8f1cc711c[0].variant_object.var_a6cf6e2e0cc37ee5 ?? var_310e111620b410d7.var_34859f69d60856fc.var_a6cf6e2e0cc37ee5;
  return var_d436933c01954baa;
}

function function_2ec319b548dd67b9(var_e0bbf417e9178e6) {
  var_310e111620b410d7 = function_40742eaedfb92ecb(var_e0bbf417e9178e6);
  var_c70c4775e79b63db = "ActivityBegin";
  var_fd3f0c6992254e06 = var_310e111620b410d7.var_b6b515a8f1cc711c[0].variant_object.var_bd83beebb26f08d6;

  if(isDefined(var_fd3f0c6992254e06) && var_fd3f0c6992254e06.size > 0) {
    var_c70c4775e79b63db = var_fd3f0c6992254e06[0].variant_object.activitymoment;
  } else {
    var_c70c4775e79b63db = var_310e111620b410d7.var_34859f69d60856fc.var_bd83beebb26f08d6;
  }

  return var_c70c4775e79b63db;
}

function function_73d42e405d0be3bc(var_e0bbf417e9178e6) {
  var_310e111620b410d7 = function_40742eaedfb92ecb(var_e0bbf417e9178e6);
  var_e379888dc95d6cdc = "InstanceEnd";
  var_410aea93224f4921 = var_310e111620b410d7.var_b6b515a8f1cc711c[0].variant_object.var_5ba973ff6b5ff715;

  if(isDefined(var_410aea93224f4921) && var_410aea93224f4921.size > 0) {
    var_e379888dc95d6cdc = var_410aea93224f4921[0].variant_object.activitymoment;
  } else {
    var_e379888dc95d6cdc = var_310e111620b410d7.var_34859f69d60856fc.var_5ba973ff6b5ff715;
  }

  return var_e379888dc95d6cdc;
}

function function_b6096963d0181099(var_e0bbf417e9178e6) {
  var_310e111620b410d7 = function_40742eaedfb92ecb(var_e0bbf417e9178e6);
  var_d542216912fb199d = var_310e111620b410d7.var_b6b515a8f1cc711c[0].variant_object.stopspawningambientai;

  if(!isDefined(var_d542216912fb199d)) {
    var_d542216912fb199d = var_310e111620b410d7.var_34859f69d60856fc.var_ab92f6aad9f95732;
  }

  return istrue(var_d542216912fb199d);
}

function function_79a44503e178233f(var_e0bbf417e9178e6) {
  var_310e111620b410d7 = function_40742eaedfb92ecb(var_e0bbf417e9178e6);
  var_eebd7d4a1884335 = var_310e111620b410d7.var_b6b515a8f1cc711c[0].variant_object.var_4c7e877986bfcaf1;

  if(!isDefined(var_eebd7d4a1884335)) {
    var_eebd7d4a1884335 = var_310e111620b410d7.var_34859f69d60856fc.var_4c7e877986bfcaf1;
  }

  return istrue(var_eebd7d4a1884335);
}

function function_345d1a67cc09745c(var_e0bbf417e9178e6) {
  var_310e111620b410d7 = function_40742eaedfb92ecb(var_e0bbf417e9178e6);
  return istrue(var_310e111620b410d7.var_f8a2cf0dbfcabd63);
}

function function_147c9690b67bc543(var_e0bbf417e9178e6) {
  var_310e111620b410d7 = function_40742eaedfb92ecb(var_e0bbf417e9178e6);
  return var_310e111620b410d7.switchtoactivityloadout && isDefined(var_310e111620b410d7.activityloadout);
}

function function_52d1572302536f8d(var_e0bbf417e9178e6) {
  var_310e111620b410d7 = function_40742eaedfb92ecb(var_e0bbf417e9178e6);
  return var_310e111620b410d7.activityloadout;
}

function function_d32fa66f2924c90d(var_e0bbf417e9178e6) {
  var_310e111620b410d7 = function_40742eaedfb92ecb(var_e0bbf417e9178e6);
  return var_310e111620b410d7.var_7d57d9d2e6e66c3a;
}

function function_7f4baa8b732295a9(var_e0bbf417e9178e6) {
  var_310e111620b410d7 = function_40742eaedfb92ecb(var_e0bbf417e9178e6);
  return var_310e111620b410d7.var_4e346b4523fd5fb7;
}

function function_a79589ad364e3951(var_e0bbf417e9178e6) {
  var_310e111620b410d7 = function_40742eaedfb92ecb(var_e0bbf417e9178e6);
  return var_310e111620b410d7.var_aa9eae974909a0d2;
}

function function_d9f0456f4d684482(var_e0bbf417e9178e6) {
  var_310e111620b410d7 = function_40742eaedfb92ecb(var_e0bbf417e9178e6);
  return var_310e111620b410d7.spawndata;
}

function function_49729590f54b71b6(var_e0bbf417e9178e6) {
  var_310e111620b410d7 = function_40742eaedfb92ecb(var_e0bbf417e9178e6);

  if(var_310e111620b410d7.var_e379ec45c491c3b7 && var_310e111620b410d7.var_e379ec45c491c3b7.size) {
    return var_310e111620b410d7.var_e379ec45c491c3b7[0].variant_object.activitymoment;
  }
}

function function_4dbc827bb8b7e595(var_e0bbf417e9178e6) {
  var_8afda28105e1bec = [];
  scriptbundlename = function_edd604fe050e6cba(var_e0bbf417e9178e6);
  var_8afda28105e1bec = level.activities.var_a4a513e0fe075256 namespace_4d597cbac7f48986::function_5c0524b11019fac5(scriptbundlename);

  if(!isDefined(var_8afda28105e1bec)) {
    function_163c2b796194beb7(scriptbundlename, var_e0bbf417e9178e6);
    var_8afda28105e1bec = level.activities.var_a4a513e0fe075256 namespace_4d597cbac7f48986::function_5c0524b11019fac5(scriptbundlename);
  }

  return var_8afda28105e1bec;
}

function function_e9cffc15e34b2ea3(var_e0bbf417e9178e6) {
  customproperties = function_7519b3cb84aa1601(var_e0bbf417e9178e6);

  if(isDefined(customproperties.activitytypegroup) && customproperties.activitytypegroup.size > 0) {
    return customproperties.activitytypegroup[0].variant_object;
  }
}

function function_4e0655e047df12b8(radiantobjectidentifier) {
  utility::production_map_assert(isDefined(radiantobjectidentifier.name), "The name for this Radiant Object Struct is not defined");
  utility::production_map_assert(isDefined(radiantobjectidentifier.key), "The key for this Radiant Object Struct is not defined");
  struct = utility::getStruct(radiantobjectidentifier.name, radiantobjectidentifier.key);
  utility::production_map_assert(isDefined(struct), "The Radiant Object Struct with Key: " + radiantobjectidentifier.key + " and Name: " + radiantobjectidentifier.name + " was not found.");
  return struct;
}

function function_d3ef1a62652daf90(var_e0bbf417e9178e6, activityspatialzonename) {
  return function_85ef28a4069ec23f(var_e0bbf417e9178e6, activityspatialzonename);
}

function private function_6e645939f41233e7(triggeringent, trigger, params) {
  if(activity_common::getactivityfunction(function_42c6fdc9dfef0672(params), 10)) {
    relevantinfostruct = {
      #trigger: trigger, #triggeringent: triggeringent
    };
    result = activity_common::runactivityfunction(params, 10, relevantinfostruct);

    if(result) {
      return true;
    }
  }

  if(activity_common::function_f8e122bba9be6ceb(params.category, "NoEntTriggerFilter")) {
    relevantinfostruct = {
      #activityinstance: params, #player: triggeringent
    };
    result = activity_common::function_fc5e37706648886e(params.category, "NoEntTriggerFilter", relevantinfostruct);

    if(result) {
      return true;
    }
  }

  if(trigger.zonename == "Proximity_Join_Zone" && !activity_participation::function_5d733a45bcf51ef1(params)) {
    return true;
  }

  if(isPlayer(triggeringent)) {
    return false;
  }

  if(triggeringent.occupants || triggeringent.turretoccupants) {
    foreach(player in triggeringent.occupants) {
      if(isPlayer(player)) {
        return false;
      }
    }

    foreach(player in triggeringent.turretoccupants) {
      if(isPlayer(player)) {
        return false;
      }
    }
  }

  return true;
}

function function_77f316c8a973cf7a(spatialzonecontainer, spatialzonename, zoneinfostruct) {
  if(zoneinfostruct.usecustomdistance) {
    radius = function_c14df926dd2a7160(zoneinfostruct.var_b41d7a0bdbf73429);
    ignoreheight = function_91abc7bd913f3cf1(zoneinfostruct);
    spatial_zone_container::function_847140d2863dfbf8(spatialzonecontainer, spatialzonename, undefined, radius, ignoreheight);

    if(activity_instance_common::isactivityinstance(spatialzonecontainer)) {
      activityinstance = spatialzonecontainer;
      spatial_zone_container::function_3edbf3270263b31b(activityinstance, spatialzonename, &activity_instance_common::function_776ee11e7acc64a5, [activityinstance]);
    }

    return;
  }

  if(zoneinfostruct.var_e99b8e4a42e15499) {
    var_4fe9a68acf0b6c0e = {
      #zoneinfostruct: zoneinfostruct, #spatialzonename: spatialzonename
    };

    if(isstruct(spatialzonecontainer) && spatialzonecontainer.varianttag && spatialzonecontainer.type && isDefined(spatialzonecontainer.id) && (!zoneinfostruct.var_aaec74d81ea8d50c || !zoneinfostruct.var_aaec74d81ea8d50c[0] || zoneinfostruct.var_aaec74d81ea8d50c[0] != "InstanceBegin")) {
      activitymoment = zoneinfostruct.var_aaec74d81ea8d50c[0] ?? "ActivityBegin";

      if(!isDefined(spatialzonecontainer.var_4fe9a68acf0b6c0e)) {
        spatialzonecontainer.var_4fe9a68acf0b6c0e = [];
      }

      if(!isDefined(spatialzonecontainer.var_4fe9a68acf0b6c0e[activitymoment])) {
        spatialzonecontainer.var_4fe9a68acf0b6c0e[activitymoment] = [];
      }

      spatialzonecontainer.var_4fe9a68acf0b6c0e[activitymoment][spatialzonecontainer.var_4fe9a68acf0b6c0e[activitymoment].size] = var_4fe9a68acf0b6c0e;
      customproperties = function_9129cd8075c85c09(spatialzonecontainer);

      if(!activity_common::function_3dd1ab7de513044f(zoneinfostruct.var_aaec74d81ea8d50c[0] ?? "ActivityBegin", &function_c04adc0d1a7440aa, customproperties.activitytype)) {
        activity_common::function_2dd4f07fa5c3e911(zoneinfostruct.var_aaec74d81ea8d50c[0] ?? "ActivityBegin", &function_c04adc0d1a7440aa, customproperties.activitytype);
      }
    } else {
      spatialzonecontainer function_c04adc0d1a7440aa(undefined, var_4fe9a68acf0b6c0e);
    }

    return;
  }

  if(zoneinfostruct.var_5fe9da8703efd79d) {
    function_1063440938a288c4(spatialzonecontainer, spatialzonename);
    return;
  }

  if(zoneinfostruct.var_bd1d6827ce0e7426) {
    linkedspatialzonename = function_aa7e89b49cce728a(zoneinfostruct);

    if(isstring(linkedspatialzonename)) {
      var_54b108be81360468 = (zoneinfostruct.var_bb17488b0463057d ?? 100) / 100;
      spatial_zone_container::function_b14c4bcd92a0c6f2(spatialzonecontainer, spatialzonename, linkedspatialzonename, var_54b108be81360468);
    }
  }
}

function private function_c04adc0d1a7440aa(relevantinfostruct, var_4fe9a68acf0b6c0e) {
  spatialzonecontainer = self;

  if(!isDefined(var_4fe9a68acf0b6c0e)) {
    var_4fe9a68acf0b6c0e = spatialzonecontainer.var_4fe9a68acf0b6c0e[relevantinfostruct.activitymoment];
  }

  if(spatialzonecontainer.var_fb5f9611df3c6d67 && spatialzonecontainer.var_fb5f9611df3c6d67.size) {
    return;
  }

  foreach(data in var_4fe9a68acf0b6c0e) {
    spatialzonename = data.spatialzonename;
    zoneinfostruct = data.zoneinfostruct;
    noenttrigger = undefined;
    var_d27bb469e5bc94f2 = undefined;
    heightoffset = zoneinfostruct.heightoffset ?? 0;
    height = zoneinfostruct.height ?? 10000;
    zoneorigin = spatialzonecontainer.var_1103806baee402d5 + (0, 0, heightoffset);
    var_a323538f2792a4f1 = 528;

    if(zoneinfostruct.length && zoneinfostruct.width) {
      triggersize = (zoneinfostruct.length, zoneinfostruct.width, height);
      noenttrigger = spawn("noent_volume_trigger_box", zoneorigin, var_a323538f2792a4f1, triggersize, triggersize);
      noenttrigger.triggersize = triggersize;

      if(zoneinfostruct.lengthmod != 1 || zoneinfostruct.var_e59d14dd8a76f693 != 1 || zoneinfostruct.var_6a32ed12bfc6361e != 1 || zoneinfostruct.var_88c177ae806db2a3) {
        triggersize *= (zoneinfostruct.lengthmod, zoneinfostruct.var_6a32ed12bfc6361e, zoneinfostruct.var_e59d14dd8a76f693);
        var_d27bb469e5bc94f2 = spawn("noent_volume_trigger_box", zoneorigin, var_a323538f2792a4f1, triggersize, triggersize);
        var_d27bb469e5bc94f2.triggersize = triggersize;
      }
    } else if(zoneinfostruct.radius) {
      noenttrigger = spawn("noent_volume_trigger_radius", zoneorigin, var_a323538f2792a4f1, zoneinfostruct.radius, height);
      noenttrigger.radius = zoneinfostruct.radius;
      noenttrigger.height = height;

      if(zoneinfostruct.var_59cf7a8b014857cc != 1 || zoneinfostruct.var_e59d14dd8a76f693 != 1 || zoneinfostruct.var_88c177ae806db2a3) {
        var_59cf7a8b014857cc = zoneinfostruct.radius * zoneinfostruct.var_59cf7a8b014857cc;
        var_e59d14dd8a76f693 = height * zoneinfostruct.var_e59d14dd8a76f693;
        var_d27bb469e5bc94f2 = spawn("noent_volume_trigger_radius", zoneorigin, var_a323538f2792a4f1, var_59cf7a8b014857cc, var_e59d14dd8a76f693);
        var_d27bb469e5bc94f2.radius = var_59cf7a8b014857cc;
        var_d27bb469e5bc94f2.height = var_e59d14dd8a76f693;
      }
    }

    if(!noenttrigger) {
      if(spatialzonecontainer.var_4fe9a68acf0b6c0e && spatialzonecontainer.var_4fe9a68acf0b6c0e[relevantinfostruct.activitymoment]) {
        spatialzonecontainer.var_4fe9a68acf0b6c0e[relevantinfostruct.activitymoment] = undefined;
      }

      utility::production_map_assert(0, "No radius, length, width, or height specified for no ent trigger spawn for spatial zone: " + spatialzonename + ".");
      return;
    }

    noenttrigger.heightoffset = heightoffset;

    if(var_d27bb469e5bc94f2) {
      var_d27bb469e5bc94f2.heightoffset = heightoffset * (zoneinfostruct.var_e59d14dd8a76f693 ?? 1);
    }

    [entercallback, exitcallback] = spatial_zone_container::function_5f8d3afa30682284(spatialzonename);

    if(!spatial_zone_container::function_3819f09eefb741e2(spatialzonecontainer, spatialzonename)) {
      spatial_zone_container::addspatialzone(spatialzonecontainer, spatialzonename);
    }

    if(activity_instance_common::isactivityinstance(spatialzonecontainer) && !zoneinfostruct.var_9efe8b18da6688b6) {
      activityinstance = spatialzonecontainer;
      spatial_zone_container::function_3edbf3270263b31b(activityinstance, spatialzonename, &activity_instance_common::function_776ee11e7acc64a5, [activityinstance]);
    }

    noenttrigger.zonename = spatialzonename;

    if(var_d27bb469e5bc94f2) {
      var_d27bb469e5bc94f2.zonename = spatialzonename;
    }

    if(exitcallback && var_d27bb469e5bc94f2) {
      [[utility::getsharedfunc(#"game", #"makeenterexittrigger")]](noenttrigger, entercallback, undefined, undefined, undefined, &function_6e645939f41233e7, spatialzonecontainer);

      if(!isDefined(spatialzonecontainer.var_fb5f9611df3c6d67)) {
        spatialzonecontainer.var_fb5f9611df3c6d67 = [];
      }

      spatialzonecontainer.var_fb5f9611df3c6d67[spatialzonecontainer.var_fb5f9611df3c6d67.size] = noenttrigger;
      [[utility::getsharedfunc(#"game", #"makeenterexittrigger")]](var_d27bb469e5bc94f2, undefined, exitcallback, undefined, undefined, &function_6e645939f41233e7, spatialzonecontainer);

      if(!isDefined(spatialzonecontainer.var_fb5f9611df3c6d67)) {
        spatialzonecontainer.var_fb5f9611df3c6d67 = [];
      }

      spatialzonecontainer.var_fb5f9611df3c6d67[spatialzonecontainer.var_fb5f9611df3c6d67.size] = var_d27bb469e5bc94f2;

      var_d27bb469e5bc94f2.var_a98263abbf823b4a = 1;

      continue;
    }

    [[utility::getsharedfunc(#"game", #"makeenterexittrigger")]](noenttrigger, entercallback, exitcallback, undefined, undefined, &function_6e645939f41233e7, spatialzonecontainer);

    if(!isDefined(spatialzonecontainer.var_fb5f9611df3c6d67)) {
      spatialzonecontainer.var_fb5f9611df3c6d67 = [];
    }

    spatialzonecontainer.var_fb5f9611df3c6d67[spatialzonecontainer.var_fb5f9611df3c6d67.size] = noenttrigger;
  }

  if(spatialzonecontainer.var_4fe9a68acf0b6c0e && spatialzonecontainer.var_4fe9a68acf0b6c0e[relevantinfostruct.activitymoment]) {
    spatialzonecontainer.var_4fe9a68acf0b6c0e[relevantinfostruct.activitymoment] = undefined;
  }
}

function function_1063440938a288c4(spatialzonecontainer, spatialzonename) {
  if(isDefined(level.activities.nexusoverrides[12])) {
    activity_common::function_2ba08ba0c0544a1a(12, [spatialzonecontainer, spatialzonename]);
    return;
  }

  if(spatialzonename == "Hibernation_Zone") {
    activitynexussettings = level.activities.activitynexussettings;
    var_8b92d5b16b70587e = activitynexussettings.var_70508fd968ce1f70[0].variant_object;

    if(isDefined(var_8b92d5b16b70587e)) {
      function_77f316c8a973cf7a(spatialzonecontainer, "Hibernation_Zone", var_8b92d5b16b70587e);
    } else {
      var_ba6ca3689a2a7bd2 = 10000;
      spatial_zone_container::function_847140d2863dfbf8(spatialzonecontainer, "Hibernation_Zone", undefined, var_ba6ca3689a2a7bd2);
    }

    if(activity_instance_common::isactivityinstance(spatialzonecontainer)) {
      activityinstance = spatialzonecontainer;
      spatial_zone_container::function_3edbf3270263b31b(activityinstance, spatialzonename, &activity_instance_common::function_776ee11e7acc64a5, [activityinstance]);
    }

    return;
  }

  utility::production_map_assert(0, "'UseGameModeDefault' was selected to define the: " + spatialzonename + " zone but no Game Mode default or Nexus default has been specified for that zone.");
}

function function_6c3cc9191c5b0d36(var_e0bbf417e9178e6) {
  playerjointriggers = function_caadc60fcea307c5(var_e0bbf417e9178e6);
  var_ffe003e0e00b3795 = playerjointriggers.var_ffe003e0e00b3795;

  if(isDefined(var_ffe003e0e00b3795) && var_ffe003e0e00b3795.size == 1) {
    return true;
  }

  return istrue(playerjointriggers.var_548dde7885bac469.var_a077b43de86e44cd);
}

function function_9ba046b276151c3b(var_e0bbf417e9178e6) {
  if(function_6c3cc9191c5b0d36(var_e0bbf417e9178e6)) {
    playerjointriggers = function_caadc60fcea307c5(var_e0bbf417e9178e6);
    var_ffe003e0e00b3795 = playerjointriggers.var_ffe003e0e00b3795;

    if(isDefined(var_ffe003e0e00b3795) && var_ffe003e0e00b3795.size == 1) {
      return (var_ffe003e0e00b3795[0].variant_type == "Types_SpawnInteractScriptablesOnScriptStructs");
    }

    return true;
  }

  activitytype = function_42c6fdc9dfef0672(var_e0bbf417e9178e6);
  utility::production_map_assert(0, "<dev string:x2b0>" + activitytype);

  return false;
}

function function_8d582a1239b166de(var_e0bbf417e9178e6) {
  if(function_6c3cc9191c5b0d36(var_e0bbf417e9178e6)) {
    playerjointriggers = function_caadc60fcea307c5(var_e0bbf417e9178e6);
    var_ffe003e0e00b3795 = playerjointriggers.var_ffe003e0e00b3795;

    if(isDefined(var_ffe003e0e00b3795) && var_ffe003e0e00b3795.size == 1) {
      return var_ffe003e0e00b3795[0].variant_object.interactscriptable;
    }

    return playerjointriggers.var_548dde7885bac469.interactscriptable;
  }

  activitytype = function_42c6fdc9dfef0672(var_e0bbf417e9178e6);
  utility::production_map_assert(0, "<dev string:x2b0>" + activitytype);
}

function function_f35ffc5fdda1d8eb(var_e0bbf417e9178e6) {
  playerjointriggers = function_caadc60fcea307c5(var_e0bbf417e9178e6);
  var_a992a28c8f440e25 = playerjointriggers.var_a992a28c8f440e25;

  if(isDefined(var_a992a28c8f440e25)) {
    return istrue(var_a992a28c8f440e25.var_ec74a21f93061dc9);
  }

  return false;
}

function function_78afebeb162cfa68(var_e0bbf417e9178e6) {
  playerjointriggers = function_caadc60fcea307c5(var_e0bbf417e9178e6);
  joinsettings = playerjointriggers.proximityjoinsettings;

  if(isDefined(joinsettings) && joinsettings.size == 1) {
    return istrue(joinsettings[0].variant_object.proximityjoinenabled);
  }

  return istrue(playerjointriggers.var_d8054272153fa68.proximityjoinenabled);
}

function function_a771e0faeddcc15e(var_e0bbf417e9178e6) {
  if(function_78afebeb162cfa68(var_e0bbf417e9178e6)) {
    playerjointriggers = function_caadc60fcea307c5(var_e0bbf417e9178e6);
    joinsettings = playerjointriggers.proximityjoinsettings;

    if(isDefined(joinsettings) && joinsettings.size == 1) {
      var_f855dd5d22859a96 = joinsettings[0].variant_object.var_1038b25e1f99e93e;

      if(isDefined(var_f855dd5d22859a96) && var_f855dd5d22859a96.size == 1) {
        return var_f855dd5d22859a96[0].variant_object.activitymoment;
      }

      return;
    }

    var_88816fffaa0c907b = playerjointriggers.var_d8054272153fa68.var_5eb824f196400190;

    if(isDefined(var_88816fffaa0c907b) && var_88816fffaa0c907b != "None") {
      return var_88816fffaa0c907b;
    }
  }
}

function function_d946edd15270dfdf(var_e0bbf417e9178e6) {
  if(function_78afebeb162cfa68(var_e0bbf417e9178e6)) {
    playerjointriggers = function_caadc60fcea307c5(var_e0bbf417e9178e6);
    joinsettings = playerjointriggers.proximityjoinsettings;

    if(isDefined(joinsettings) && joinsettings.size == 1) {
      var_5b85539597ecd60e = joinsettings[0].variant_object.var_e46842d5e582d126;

      if(isDefined(var_5b85539597ecd60e) && var_5b85539597ecd60e.size == 1) {
        return var_5b85539597ecd60e[0].variant_object.activitymoment;
      }

      return;
    }

    var_6cda97e44c40db68 = playerjointriggers.var_d8054272153fa68.var_7a83b47b605323f1;

    if(isDefined(var_6cda97e44c40db68) && var_6cda97e44c40db68 != "None") {
      return var_6cda97e44c40db68;
    }
  }
}

function function_2130f1b5ae6ebcee(var_e0bbf417e9178e6) {
  playerfocussettings = function_3ab57b65d8d29d2d(var_e0bbf417e9178e6);

  if(!(isDefined(playerfocussettings) && isDefined(playerfocussettings.var_c01a5323cc5fc8c0))) {
    return 0;
  }

  return playerfocussettings.var_c01a5323cc5fc8c0;
}

function function_4bbcb4818269953d(var_e0bbf417e9178e6) {
  var_310e111620b410d7 = function_40742eaedfb92ecb(var_e0bbf417e9178e6);

  if(isDefined(var_310e111620b410d7.activitycenterobjectivemarker) && var_310e111620b410d7.activitycenterobjectivemarker.size == 1) {
    return isDefined(var_310e111620b410d7.activitycenterobjectivemarker[0].variant_object.var_f3260707d02e2cd0);
  }

  return istrue(var_310e111620b410d7.activitycenterobjectivemarkersettings.var_76f258c7b154c925);
}

function function_f9aac5b745dab95a(activityinstance) {
  if(!activityinstance || activityinstance.category != "Activity" && activityinstance.category != "Startup") {
    return false;
  }

  return level.gametypebundle && level.gametypebundle.activitynexussettings == % "hash_125e94968e8e0545";
}

function function_48c2921599efd7a7(var_e0bbf417e9178e6) {
  var_310e111620b410d7 = function_40742eaedfb92ecb(var_e0bbf417e9178e6);
  assert(function_4bbcb4818269953d(var_e0bbf417e9178e6), "<dev string:x321>");
  return var_310e111620b410d7.activitycenterobjectivemarker[0].variant_object.var_f3260707d02e2cd0 ?? var_310e111620b410d7.activitycenterobjectivemarkersettings.var_f3260707d02e2cd0;
}

function function_9461b89496773d9(var_e0bbf417e9178e6) {
  var_310e111620b410d7 = function_40742eaedfb92ecb(var_e0bbf417e9178e6);
  assert(function_4bbcb4818269953d(var_e0bbf417e9178e6), "<dev string:x38b>");
  objectivemarkertype = function_48c2921599efd7a7(var_e0bbf417e9178e6);
  var_9b66d095828bbce5 = undefined;

  if(objectivemarkertype == "Scriptable") {
    var_9b66d095828bbce5 = var_310e111620b410d7.activitycenterobjectivemarker[0].variant_object.objectivemarkerscriptable ?? var_310e111620b410d7.activitycenterobjectivemarkersettings.objectivemarkerscriptable;
  } else if(objectivemarkertype == "GSCScript") {
    var_9b66d095828bbce5 = var_310e111620b410d7.activitycenterobjectivemarker[0].variant_object.objectivemarkerscriptbundle ?? var_310e111620b410d7.activitycenterobjectivemarkersettings.objectivemarkerscriptbundle;
  } else {
    utility::production_map_assert(0, "Activity Objective Marker Asset Type: " + objectivemarkertype + " is unregonized.");
  }

  return var_9b66d095828bbce5;
}

function function_63b3e35daebe550e(var_e0bbf417e9178e6) {
  var_310e111620b410d7 = function_40742eaedfb92ecb(var_e0bbf417e9178e6);
  assert(function_4bbcb4818269953d(var_e0bbf417e9178e6), "<dev string:x38b>");
  return var_310e111620b410d7.activitycenterobjectivemarker[0].variant_object.var_4bdbfe745477ce09[0].variant_object.activitymoment ?? var_310e111620b410d7.activitycenterobjectivemarkersettings.var_4bdbfe745477ce09;
}

function function_48f55085337a366f(var_e0bbf417e9178e6) {
  var_310e111620b410d7 = function_40742eaedfb92ecb(var_e0bbf417e9178e6);
  assert(function_4bbcb4818269953d(var_e0bbf417e9178e6), "<dev string:x38b>");
  return var_310e111620b410d7.activitycenterobjectivemarker[0].variant_object.var_cfc799fec790bd22[0].variant_object.activitymoment ?? var_310e111620b410d7.activitycenterobjectivemarkersettings.var_cfc799fec790bd22;
}

function function_f5e99efc55cb0385(var_e0bbf417e9178e6) {
  assert(function_4bbcb4818269953d(var_e0bbf417e9178e6), "<dev string:x38b>");
  var_310e111620b410d7 = function_40742eaedfb92ecb(var_e0bbf417e9178e6);
  var_a521ee1c54530913 = var_310e111620b410d7.activitycenterobjectivemarker[0].variant_object.var_a521ee1c54530913 ?? var_310e111620b410d7.activitycenterobjectivemarkersettings.var_a521ee1c54530913;
  return istrue(var_a521ee1c54530913);
}

function function_ca3542bdf90eb3d(var_e0bbf417e9178e6) {
  assert(function_4bbcb4818269953d(var_e0bbf417e9178e6), "<dev string:x38b>");
  var_310e111620b410d7 = function_40742eaedfb92ecb(var_e0bbf417e9178e6);
  shouldpin = var_310e111620b410d7.activitycenterobjectivemarker[0].variant_object.shouldpin ?? var_310e111620b410d7.activitycenterobjectivemarkersettings.shouldpin;
  return istrue(shouldpin);
}

function function_91abc7bd913f3cf1(zoneinfostruct) {
  return istrue(zoneinfostruct.ignoreheightvalue);
}

function function_1fcf0e2dc0d1c7be(var_e0bbf417e9178e6) {
  var_310e111620b410d7 = function_40742eaedfb92ecb(var_e0bbf417e9178e6);
  return istrue(var_310e111620b410d7.var_390a857a39f72e01.var_7089b64c87d90b69.var_32d7cb032bbb2ffd);
}

function function_31ae56e3ed53afc0(var_e0bbf417e9178e6) {
  var_310e111620b410d7 = function_40742eaedfb92ecb(var_e0bbf417e9178e6);
  return istrue(var_310e111620b410d7.hibernationsettings.hibernationisenabled);
}

function function_fbd3d5a133e04d8a(var_e0bbf417e9178e6) {
  return function_e8a6ef17c276c981(var_e0bbf417e9178e6, "Awareness_Zone");
}

function function_65cbe62d5b3c2c15(var_e0bbf417e9178e6) {
  if(isDefined(var_e0bbf417e9178e6)) {
    var_310e111620b410d7 = function_40742eaedfb92ecb(var_e0bbf417e9178e6);

    if(isDefined(var_310e111620b410d7)) {
      return var_310e111620b410d7.activityrewardcaches;
    }
  }
}

function function_d117dfdfdf545089(var_e0bbf417e9178e6) {
  associatedscriptbundlename = function_edd604fe050e6cba(var_e0bbf417e9178e6);

  if(isDefined(associatedscriptbundlename)) {
    var_912abeb41a29e46 = getscriptbundle(associatedscriptbundlename);
    return var_912abeb41a29e46;
  }

  utility::production_map_assert(0, "This activity definition reference struct does not have a reference to a valid activity definition");
}

function function_fa4a668eb5639428(var_66a6ad52ba244acd, index) {
  if(!index) {
    return var_66a6ad52ba244acd;
  }

  return var_66a6ad52ba244acd + "_variant_index_" + index;
}

function function_55ff2d76b3964922(activityinstance, var_1522759968e978ca) {
  if(activityinstance.var_8339fb4f2d23dabf.zones) {
    return;
  }

  foreach(zonetype, zone in self.var_8339fb4f2d23dabf.zones) {
    if(!zone.spheres || var_1522759968e978ca && zonetype != var_1522759968e978ca) {
      continue;
    }

    foreach(var_19cb23ce68276751 in zone.spheres) {
      if(!var_19cb23ce68276751.radius) {
        continue;
      }

      return var_19cb23ce68276751.radius;
    }
  }
}

function private function_3c7069402fa2172e(activityinstance, var_49b766acb5226cde) {
  activitytype = activityinstance.type;
  varianttag = activityinstance.varianttag;
  var_6c54aa9d69b5458a = undefined;

  if(isDefined(var_49b766acb5226cde)) {
    var_e72507408e24565 = [[var_49b766acb5226cde]]();
    var_6c54aa9d69b5458a = var_e72507408e24565[varianttag];
  }

  if(!(isDefined(var_6c54aa9d69b5458a.scriptstructorigin) && isDefined(var_6c54aa9d69b5458a.scriptstructoriginoffset))) {
    utility::production_map_assert(0, "<dev string:x3f6>" + activitytype + "<dev string:x423>" + varianttag + "<dev string:x425>");
  }

  cscenterstruct = spawnStruct();
  cscenterstruct.origin = var_6c54aa9d69b5458a.scriptstructorigin;
  cscenterstruct.angles = (0, 0, 0);
  create_script_utility::translate_position_with_offset_data(var_6c54aa9d69b5458a.cf, cscenterstruct, var_6c54aa9d69b5458a.scriptstructoriginoffset, (0, 0, 0));
  spatial_zone_container::function_847140d2863dfbf8(activityinstance, "Center_Spatial_Zone", cscenterstruct.origin);

  if(isDefined(var_6c54aa9d69b5458a.var_f645acd3eb21a6bc)) {
    foreach(spatialzonename, var_5161fb8d609f347a in var_6c54aa9d69b5458a.var_f645acd3eb21a6bc) {
      function_f06ce6187b459f2d(activityinstance, spatialzonename, var_6c54aa9d69b5458a, var_5161fb8d609f347a);
    }
  }
}

function private function_f06ce6187b459f2d(activitydefinition, spatialzonename, instancemetadata, zonemetadata) {
  zoneinfostruct = function_d3ef1a62652daf90(activitydefinition, spatialzonename);
  var_e79c9341384f12de = !isDefined(zoneinfostruct) || zoneinfostruct.var_d10d8478f88f982;
  var_b77b55a17a7cdf8e = isDefined(zonemetadata);

  if(var_b77b55a17a7cdf8e && var_e79c9341384f12de) {
    function_87f141fddcfecb4(zonemetadata, instancemetadata.cf, instancemetadata.scriptstructoriginoffset);

    if(isDefined(zoneinfostruct) && zoneinfostruct.var_35f4d21e238902eb) {
      spatial_zone_container::function_5252f95edcf9e32c(activitydefinition, spatialzonename);
    } else {
      spatial_zone_container::addspatialzone(activitydefinition, spatialzonename);
    }

    for(sphereindex = 0; sphereindex < zonemetadata.locationorigin.size; sphereindex++) {
      origin = zonemetadata.locationorigin[sphereindex];
      radius = zonemetadata.locationradius[sphereindex];

      if(isDefined(zoneinfostruct)) {
        ignoreheight = function_91abc7bd913f3cf1(zoneinfostruct);
        spatial_zone_container::function_847140d2863dfbf8(activitydefinition, spatialzonename, origin, radius, ignoreheight);
        continue;
      }

      spatial_zone_container::function_847140d2863dfbf8(activitydefinition, spatialzonename, origin, radius);
    }
  }

  if(var_b77b55a17a7cdf8e && isDefined(zoneinfostruct) && !zoneinfostruct.var_d10d8478f88f982) {
    activitytype = function_42c6fdc9dfef0672(activitydefinition);
    utility::production_map_assert(0, "<dev string:x461>" + activitytype + "<dev string:x471>" + spatialzonename + "<dev string:x483>");
  }
}

function private function_87f141fddcfecb4(var_28fd8e4fdc33db4f, createscriptfile, centeroffset) {
  for(originindex = 0; originindex < var_28fd8e4fdc33db4f.locationorigin.size; originindex++) {
    center = spawnStruct();
    center.origin = var_28fd8e4fdc33db4f.locationorigin[originindex];
    center.angles = (0, 0, 0);
    create_script_utility::translate_position_with_offset_data(createscriptfile, center, centeroffset, (0, 0, 0));
    var_28fd8e4fdc33db4f.locationorigin[originindex] = center.origin;
  }
}

function private function_46ffa9802d35187a(scriptbundlename, var_e0bbf417e9178e6) {
  activitydefinitionbundle = level.activities.var_d3b2bc276f3a2973 namespace_4d597cbac7f48986::function_5c0524b11019fac5(scriptbundlename);

  if(!isDefined(activitydefinitionbundle)) {
    activitydefinitionbundle = getscriptbundle(scriptbundlename);

    if(isDefined(activitydefinitionbundle)) {
      function_41d2b3aaf78ce876(scriptbundlename, activitydefinitionbundle, var_e0bbf417e9178e6);
      level.activities.var_d3b2bc276f3a2973 namespace_4d597cbac7f48986::addtocache(scriptbundlename, activitydefinitionbundle);
    }
  }

  return activitydefinitionbundle;
}

function private function_edd604fe050e6cba(var_e0bbf417e9178e6) {
  associatedscriptbundlename = undefined;

  if(activity_instance_common::isactivityinstance(var_e0bbf417e9178e6)) {
    activitydefinition = function_837a0c8626c9b419(var_e0bbf417e9178e6);
    associatedscriptbundlename = activitydefinition.associatedscriptbundlename;
  } else if(function_5302a6396b276aff(var_e0bbf417e9178e6)) {
    activitydefinition = var_e0bbf417e9178e6;
    associatedscriptbundlename = activitydefinition.associatedscriptbundlename;
  }

  utility::production_map_assert(isDefined(associatedscriptbundlename), "This activity definition reference struct does not have a reference to a valid activity definition");
  return associatedscriptbundlename;
}

function private function_ae58efce66efaf8d(activityinstance) {
  if(function_e8a6ef17c276c981(activityinstance, "Awareness_Zone")) {
    zoneinfostruct = function_85ef28a4069ec23f(activityinstance, "Awareness_Zone");
    function_77f316c8a973cf7a(activityinstance, "Awareness_Zone", zoneinfostruct);
  }

  if(function_e8a6ef17c276c981(activityinstance, "Proximity_Join_Zone")) {
    zoneinfostruct = function_85ef28a4069ec23f(activityinstance, "Proximity_Join_Zone");
    function_77f316c8a973cf7a(activityinstance, "Proximity_Join_Zone", zoneinfostruct);
  }

  if(function_e8a6ef17c276c981(activityinstance, "Proximity_Abandon_Zone")) {
    zoneinfostruct = function_85ef28a4069ec23f(activityinstance, "Proximity_Abandon_Zone");
    function_77f316c8a973cf7a(activityinstance, "Proximity_Abandon_Zone", zoneinfostruct);
  }

  if(function_e8a6ef17c276c981(activityinstance, "Ambient_AI_Exclusion_Zone")) {
    zoneinfostruct = function_85ef28a4069ec23f(activityinstance, "Ambient_AI_Exclusion_Zone");
    function_77f316c8a973cf7a(activityinstance, "Ambient_AI_Exclusion_Zone", zoneinfostruct);
  }

  if(function_e8a6ef17c276c981(activityinstance, "Hibernation_Zone")) {
    zoneinfostruct = function_85ef28a4069ec23f(activityinstance, "Hibernation_Zone");
    function_77f316c8a973cf7a(activityinstance, "Hibernation_Zone", zoneinfostruct);
  }

  if(function_e8a6ef17c276c981(activityinstance, "Objective_Marker_Center_Zone")) {
    zoneinfostruct = function_85ef28a4069ec23f(activityinstance, "Objective_Marker_Center_Zone");
    function_77f316c8a973cf7a(activityinstance, "Objective_Marker_Center_Zone", zoneinfostruct);
  }
}

function private function_aa7e89b49cce728a(zoneinfostruct) {
  return zoneinfostruct.spatialzonename[0].variant_object.spatialzonename;
}

function private function_e8a6ef17c276c981(var_e0bbf417e9178e6, activityspatialzone) {
  zoneinfostruct = function_85ef28a4069ec23f(var_e0bbf417e9178e6, activityspatialzone);

  if(isDefined(zoneinfostruct)) {
    var_249ac670a9afbc2 = !isDefined(zoneinfostruct.var_69c0f72c44c30bba);
    return var_249ac670a9afbc2;
  }

  return 0;
}

function private function_85ef28a4069ec23f(var_e0bbf417e9178e6, activityspatialzone) {
  zoneinfostruct = undefined;

  if(activityspatialzone == "Awareness_Zone") {
    zoneinfostruct = function_f9b1943dc02c2bf5(var_e0bbf417e9178e6);
  } else if(activityspatialzone == "Proximity_Join_Zone") {
    zoneinfostruct = function_afc72bbd926571e5(var_e0bbf417e9178e6);
  } else if(activityspatialzone == "Ambient_AI_Exclusion_Zone") {
    zoneinfostruct = function_1f7304c35aba062a(var_e0bbf417e9178e6);
  } else if(activityspatialzone == "Hibernation_Zone") {
    zoneinfostruct = function_aed1655a59cf08b3(var_e0bbf417e9178e6);
  } else if(activityspatialzone == "Proximity_Abandon_Zone") {
    zoneinfostruct = function_5dd606cbfd46dd2d(var_e0bbf417e9178e6);
  } else if(activityspatialzone == "Objective_Marker_Center_Zone") {
    zoneinfostruct = function_5d42b2eea9ef5f88(var_e0bbf417e9178e6);
  }

  return zoneinfostruct;
}

function private function_3ab57b65d8d29d2d(var_e0bbf417e9178e6) {
  var_310e111620b410d7 = function_40742eaedfb92ecb(var_e0bbf417e9178e6);
  return var_310e111620b410d7.var_fb4dd0352a7b7099.playerfocussettings;
}

function private function_40742eaedfb92ecb(var_e0bbf417e9178e6) {
  if(activity_instance_common::isactivityinstance(var_e0bbf417e9178e6)) {
    activitydefinition = function_837a0c8626c9b419(var_e0bbf417e9178e6);
    associatedscriptbundle = function_46ffa9802d35187a(activitydefinition.associatedscriptbundlename, var_e0bbf417e9178e6);
    return associatedscriptbundle.var_310e111620b410d7;
  } else if(function_5302a6396b276aff(var_e0bbf417e9178e6)) {
    activitydefinition = var_e0bbf417e9178e6;
    associatedscriptbundle = function_46ffa9802d35187a(activitydefinition.associatedscriptbundlename, var_e0bbf417e9178e6);
    return associatedscriptbundle.var_310e111620b410d7;
  } else if(isDefined(var_e0bbf417e9178e6.var_310e111620b410d7)) {
    return var_e0bbf417e9178e6.var_310e111620b410d7;
  }

  utility::production_map_assert(0, "This activity definition reference struct does not have a reference to a valid activity definition");
}

function private function_7519b3cb84aa1601(var_e0bbf417e9178e6) {
  if(activity_instance_common::isactivityinstance(var_e0bbf417e9178e6)) {
    activitydefinition = function_837a0c8626c9b419(var_e0bbf417e9178e6);
    return level.activities.var_ecd90a9fee3dfb36[activitydefinition.associatedscriptbundlename];
  } else if(function_5302a6396b276aff(var_e0bbf417e9178e6)) {
    activitydefinition = var_e0bbf417e9178e6;
    return level.activities.var_ecd90a9fee3dfb36[activitydefinition.associatedscriptbundlename];
  } else if(isDefined(var_e0bbf417e9178e6.customproperties)) {
    return var_e0bbf417e9178e6.customproperties;
  }

  utility::production_map_assert(0, "This activity definition reference struct does not have a reference to a valid activity definition");
}

function private function_42c6fdc9dfef0672(var_e0bbf417e9178e6) {
  customproperties = function_9129cd8075c85c09(var_e0bbf417e9178e6);
  return customproperties.activitytype;
}

function private function_d6e5b263d3ada8d5(var_1a296ee5190c141c) {
  if(isDefined(level.activities.definitions[var_1a296ee5190c141c.variantstruct.name])) {
    namespace_634561435cfb3169::activitynexuslog("<dev string:x9a>" + var_1a296ee5190c141c.variantstruct.name + "<dev string:xa5>", @ "hash_72a413c7683cfc8d");

    return getactivitydefinition(var_1a296ee5190c141c.variantstruct.name);
  }

  activityvariantname = var_1a296ee5190c141c.variantstruct.name;
  bundlename = var_1a296ee5190c141c.variantstruct.activity_bundle;

  if(!isDefined(bundlename)) {
    bundlename = function_ebeacac960b1bd3e(activityvariantname);
  }

  if(isstring(bundlename) && bundlename != "") {
    activitydefinition = function_74af1ab4059e3c06(bundlename, activityvariantname);
    return activitydefinition;
  }

  utility::production_map_assert(0, "Did not find the associated Script Bundle for the Map Placed Activity: " + activityvariantname);
}

function private function_ebeacac960b1bd3e(activityvariantname) {
  var_3b9ee7f22be7d51d = undefined;

  for(variantscriptstructinfo = activity_common::function_d54f02a6971bb9ab(activityvariantname); !isDefined(var_3b9ee7f22be7d51d) && isDefined(variantscriptstructinfo); variantscriptstructinfo = undefined) {
    var_6a1b5d581429fafd = variantscriptstructinfo.variantstruct;

    if(isDefined(var_6a1b5d581429fafd.activity_bundle)) {
      var_3b9ee7f22be7d51d = var_6a1b5d581429fafd.activity_bundle;
      continue;
    }

    if(isstring(var_6a1b5d581429fafd.parent)) {
      variantscriptstructinfo = activity_common::function_d54f02a6971bb9ab(var_6a1b5d581429fafd.parent);
      continue;
    }
  }

  var_9955f93e8f3e6b37 = strtok(var_3b9ee7f22be7d51d, ":");

  if(var_9955f93e8f3e6b37.size == 1) {
    var_3b9ee7f22be7d51d = "activitydefinition:" + var_3b9ee7f22be7d51d;
  }

  return var_3b9ee7f22be7d51d;
}

function private function_c14df926dd2a7160(distancesettings) {
  if(!isDefined(distancesettings.customdistance)) {
    utility::production_map_assert(0, "A custom value for this distance setting was requested despite the distance being set to 0 or undefined.");
    return 0;
  }

  return distancesettings.customdistance;
}

function private function_213d5fa71f7ef9e6(var_e0bbf417e9178e6, startstate, endstate) {
  var_310e111620b410d7 = function_40742eaedfb92ecb(var_e0bbf417e9178e6);

  if(startstate == "Idle" && endstate == "Active") {
    return var_310e111620b410d7.var_390a857a39f72e01.var_ddf05e1d3b18dfa2;
  }

  if(startstate == "Ended" && endstate == "Cleanup") {
    return var_310e111620b410d7.var_390a857a39f72e01.var_d0fcfda134433e23;
  }
}

function private function_41d2b3aaf78ce876(scriptbundlename, scriptbundle, var_e0bbf417e9178e6) {
  var_cdf5d4e388e93647 = level.activities.var_a4a513e0fe075256 namespace_4d597cbac7f48986::function_5c0524b11019fac5(scriptbundlename);

  if(!isDefined(var_cdf5d4e388e93647)) {
    function_163c2b796194beb7(scriptbundlename, var_e0bbf417e9178e6, scriptbundle);
  }

  scriptbundle.var_310e111620b410d7.playerbroadcasts = undefined;
  scriptbundle.var_310e111620b410d7.customproperties = undefined;
}

function private function_163c2b796194beb7(scriptbundlename, var_e0bbf417e9178e6, var_e83ffdaa9562dbe3 = function_d117dfdfdf545089(var_e0bbf417e9178e6)) {
  activitycategory = function_897014a17bf1cbdc(var_e83ffdaa9562dbe3);
  var_e1c0d0b5ea1f2b13 = activity_common::function_7f6dd954bcc3f939();
  var_ad034c4c6b049bde = activity_common::function_7b714d2eb39b5e9(activitycategory);
  var_8afda28105e1bec = namespace_2aca03e533f9f843::function_2b7077459c53fdd3(var_e83ffdaa9562dbe3.var_310e111620b410d7.activityplayerbroadcasts);
  var_9b86fc481bac755 = namespace_2aca03e533f9f843::function_2b7077459c53fdd3(var_e83ffdaa9562dbe3.var_310e111620b410d7.playerbroadcasts);
  var_f504771295c70965 = {
    #var_8e8e3e6c78f88433: 0, #var_3e21aec4f4280788: [], #var_3184d3dd50546cc3: [], #var_8b90311fda82dea4: []
  };
  namespace_2aca03e533f9f843::function_5403291ba35ad13f(var_f504771295c70965, var_e1c0d0b5ea1f2b13);
  namespace_2aca03e533f9f843::function_5403291ba35ad13f(var_f504771295c70965, var_ad034c4c6b049bde);
  namespace_2aca03e533f9f843::function_5403291ba35ad13f(var_f504771295c70965, var_8afda28105e1bec);
  namespace_2aca03e533f9f843::function_5403291ba35ad13f(var_f504771295c70965, var_9b86fc481bac755);
  level.activities.var_a4a513e0fe075256 namespace_4d597cbac7f48986::addtocache(scriptbundlename, var_f504771295c70965);
}

function private function_f9b1943dc02c2bf5(var_e0bbf417e9178e6) {
  var_310e111620b410d7 = function_40742eaedfb92ecb(var_e0bbf417e9178e6);

  if(isDefined(var_310e111620b410d7.var_afb82823e7216cae) && var_310e111620b410d7.var_afb82823e7216cae.size > 0) {
    return var_310e111620b410d7.var_afb82823e7216cae[0].variant_object;
  }
}

function private function_afc72bbd926571e5(var_e0bbf417e9178e6) {
  if(function_78afebeb162cfa68(var_e0bbf417e9178e6)) {
    playerjointriggers = function_caadc60fcea307c5(var_e0bbf417e9178e6);
    joinsettings = playerjointriggers.proximityjoinsettings;

    if(isDefined(joinsettings) && joinsettings.size == 1) {
      if(isDefined(joinsettings[0].variant_object.var_bb2544ec4d4533fb) && joinsettings[0].variant_object.var_bb2544ec4d4533fb.size > 0) {
        return joinsettings[0].variant_object.var_bb2544ec4d4533fb[0].variant_object;
      }

      return;
    }

    var_bb2544ec4d4533fb = playerjointriggers.var_d8054272153fa68.var_bb2544ec4d4533fb;

    if(isDefined(var_bb2544ec4d4533fb) && var_bb2544ec4d4533fb.size > 0) {
      return var_bb2544ec4d4533fb[0].variant_object;
    }
  }
}

function private function_1f7304c35aba062a(var_e0bbf417e9178e6) {
  var_310e111620b410d7 = function_40742eaedfb92ecb(var_e0bbf417e9178e6);

  if(function_b6096963d0181099(var_e0bbf417e9178e6)) {
    var_bb9202e52801ef7d = var_310e111620b410d7.var_b6b515a8f1cc711c[0].variant_object.var_bf0099445a88df09 ?? var_310e111620b410d7.var_34859f69d60856fc.var_45eaa8fc412d7398;

    if(isarray(var_bb9202e52801ef7d) && var_bb9202e52801ef7d.size > 0) {
      return var_bb9202e52801ef7d[0].variant_object;
    }
  }
}

function private function_aed1655a59cf08b3(var_e0bbf417e9178e6) {
  var_310e111620b410d7 = function_40742eaedfb92ecb(var_e0bbf417e9178e6);

  if(isDefined(var_310e111620b410d7.hibernationsettings.var_1b70ca8d29ca863c) && var_310e111620b410d7.hibernationsettings.var_1b70ca8d29ca863c.size > 0) {
    return var_310e111620b410d7.hibernationsettings.var_1b70ca8d29ca863c[0].variant_object;
  }
}

function private function_5d42b2eea9ef5f88(var_e0bbf417e9178e6) {
  var_310e111620b410d7 = function_40742eaedfb92ecb(var_e0bbf417e9178e6);
  var_45c7ee998620b9b9 = var_310e111620b410d7.activitycenterobjectivemarkersettings.var_45c7ee998620b9b9;

  if(isDefined(var_45c7ee998620b9b9) && var_45c7ee998620b9b9.size > 0) {
    return var_45c7ee998620b9b9[0].variant_object;
  }
}

function private function_5dd606cbfd46dd2d(var_e0bbf417e9178e6) {
  var_310e111620b410d7 = function_40742eaedfb92ecb(var_e0bbf417e9178e6);
  var_5363846658bb4e31 = function_ac11e0fa8d55a478(var_e0bbf417e9178e6, 0);

  if(isarray(var_5363846658bb4e31) && isDefined(var_5363846658bb4e31[0].variant_object.var_a1d322feda017656[0].variant_object)) {
    return var_5363846658bb4e31[0].variant_object.var_a1d322feda017656[0].variant_object;
  }

  var_b6d4b39a3d555217 = var_310e111620b410d7.var_fb4dd0352a7b7099.playerabandontriggers.var_a1d322feda017656;

  if(isDefined(var_b6d4b39a3d555217) && var_b6d4b39a3d555217.size > 0) {
    return var_b6d4b39a3d555217[0].variant_object;
  }
}

function private function_caadc60fcea307c5(var_e0bbf417e9178e6) {
  var_310e111620b410d7 = function_40742eaedfb92ecb(var_e0bbf417e9178e6);
  return var_310e111620b410d7.var_fb4dd0352a7b7099.playerjoinsettings.playerjointriggers;
}

function private function_5302a6396b276aff(activitydefinition) {
  return istrue(activitydefinition.isactivitydefinition);
}

function private function_621f97c4662893e(var_e0bbf417e9178e6, fromstate, tostate, var_94aa8ab04072fb77) {
  var_94aa8ab04072fb77 = var_94aa8ab04072fb77 ?? [];
  var_310e111620b410d7 = function_40742eaedfb92ecb(var_e0bbf417e9178e6);
  var_390a857a39f72e01 = var_310e111620b410d7.var_390a857a39f72e01;

  if(isarray(var_390a857a39f72e01.var_84e9829da15875c3)) {
    foreach(var_291f3cb14de3a70d in var_390a857a39f72e01.var_84e9829da15875c3) {
      if(isarray(var_291f3cb14de3a70d.var_b3bc337a73344cae)) {
        if(var_291f3cb14de3a70d.fromstate != fromstate && var_291f3cb14de3a70d.fromstate != "Any" || var_291f3cb14de3a70d.tostate != tostate && var_291f3cb14de3a70d.tostate != "Any") {
          continue;
        }

        foreach(var_cbe4ff5cfa4b1ee9 in var_291f3cb14de3a70d.var_b3bc337a73344cae) {
          if(var_cbe4ff5cfa4b1ee9.variant_type == "Types_MustHavePlayersNearbyCondition") {
            var_1add81fc387f85de = {
              #uniquename: "Players Within Zone Blocker", #tostate: var_291f3cb14de3a70d.tostate, #fromstate: var_291f3cb14de3a70d.fromstate
            };
            var_1add81fc387f85de.zoneinfostruct = var_cbe4ff5cfa4b1ee9.variant_object.var_ea68aaeea2b91dc[0].variant_object;
            var_94aa8ab04072fb77[var_94aa8ab04072fb77.size] = var_1add81fc387f85de;
          }

          if(var_cbe4ff5cfa4b1ee9.variant_type == "Types_MustHavePlayersFarAwayCondition") {
            var_1add81fc387f85de = {
              #uniquename: "Players Outside Zone Blocker", #tostate: var_291f3cb14de3a70d.tostate, #fromstate: var_291f3cb14de3a70d.fromstate
            };
            var_1add81fc387f85de.zoneinfostruct = var_cbe4ff5cfa4b1ee9.variant_object.var_ea68aaeea2b91dc[0].variant_object;
            var_94aa8ab04072fb77[var_94aa8ab04072fb77.size] = var_1add81fc387f85de;
          }

          if(var_cbe4ff5cfa4b1ee9.variant_type == "Types_MustMeetMinimumPlayerCountCondition") {
            if(getminplayercount(var_e0bbf417e9178e6) > 0) {
              var_1add81fc387f85de = {
                #uniquename: "Minimum Player Participation Blocker", #tostate: var_291f3cb14de3a70d.tostate, #fromstate: var_291f3cb14de3a70d.fromstate
              };
              var_94aa8ab04072fb77[var_94aa8ab04072fb77.size] = var_1add81fc387f85de;
            }
          }

          if(var_cbe4ff5cfa4b1ee9.variant_type == "Types_MustWaitForSpecifiedTimeDelayCondition") {
            var_1add81fc387f85de = {
              #uniquename: "Time Delay Blocker", #tostate: var_291f3cb14de3a70d.tostate, #fromstate: var_291f3cb14de3a70d.fromstate
            };
            var_1add81fc387f85de.timedelay = var_cbe4ff5cfa4b1ee9.variant_object.timedelay;
            var_94aa8ab04072fb77[var_94aa8ab04072fb77.size] = var_1add81fc387f85de;
          }

          if(var_cbe4ff5cfa4b1ee9.variant_type == "Types_MustHaveVehicleCountCondition") {
            var_1add81fc387f85de = {
              #uniquename: "Vehicle Count Blocker", #tostate: var_291f3cb14de3a70d.tostate, #fromstate: var_291f3cb14de3a70d.fromstate
            };
            var_1add81fc387f85de.vehiclecount = var_cbe4ff5cfa4b1ee9.variant_object.vehiclecount;
            var_94aa8ab04072fb77[var_94aa8ab04072fb77.size] = var_1add81fc387f85de;
          }

          if(var_cbe4ff5cfa4b1ee9.variant_type == "Types_MustOutsidePlayerFov") {
            var_1add81fc387f85de = {
              #uniquename: "Player FOV Blocker", #tostate: var_291f3cb14de3a70d.tostate, #fromstate: var_291f3cb14de3a70d.fromstate
            };
            var_1add81fc387f85de.fov = var_cbe4ff5cfa4b1ee9.variant_object.fov;
            var_1add81fc387f85de.checkradius = var_cbe4ff5cfa4b1ee9.variant_object.checkradius;
            var_94aa8ab04072fb77[var_94aa8ab04072fb77.size] = var_1add81fc387f85de;
          }
        }
      }
    }
  }

  return var_94aa8ab04072fb77;
}