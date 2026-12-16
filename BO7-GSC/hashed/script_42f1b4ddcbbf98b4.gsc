/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_42f1b4ddcbbf98b4.gsc
**********************************************/

#using script_1284b3cfbb3c5dff;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using scripts\common\activity_nexus\activity_scriptables.gsc;
#using script_4fa7e9e11630166c;
#using scripts\ob\systems\region_difficulty_manager.gsc;
#using script_689f8728d45cb7e6;
#using scripts\common\spatial_zone_container.gsc;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_participation;
#using scripts\common\conditional_container;
#using scripts\common\create_script_utility;
#using scripts\common\utility;
#using scripts\mp\utility\squad_utility;
#using scripts\ob\activities\ob_activity_definition_utils;

#namespace namespace_1d3efb0653be7db7;

function setupinstance(relevantparameters) {
  activityinstance = relevantparameters[0];
  activityinstance endon(#"activity_ended");
  activityinstance endon(#"instance_destroyed");
  activityinstance namespace_10644456bd81b45c::function_2fdf4c6f6ce33a2a();
  activity_instance_common::setupinstance(relevantparameters);
  function_6225b7c3f4b75eab(activityinstance);

  if(function_7a8b3b6f9a260c04(activityinstance)) {
    activitytype = activityinstance.type;
    activityinstance namespace_b451b5202140ccde::function_724ff866fa7fb742(activitytype);
    return;
  }

  if(function_1da3cca018273183(activityinstance)) {
    if(isfunction(level.var_bc2eec43725b75d6)) {
      var_2ce0829b32e1fb9f = ob_activity_definition_utils::function_e92f5b64dd1e72f7(activityinstance);

      if(isDefined(var_2ce0829b32e1fb9f)) {
        var_a64305ba9e4c9692 = getscriptbundlefieldvalue(var_2ce0829b32e1fb9f, #"hash_c1fc108450330ed3");

        if(isDefined(var_a64305ba9e4c9692)) {
          conditional_container::addcondition(activityinstance.participationconditions, level.var_bc2eec43725b75d6, [var_a64305ba9e4c9692]);
        }
      }
    }

    return;
  }

  conditional_container::addcondition(activityinstance.participationconditions, &namespace_e1c8f2179967550d::function_a185cc42dd8b626c, []);
  conditional_container::addcondition(activityinstance.participationconditions, &namespace_e1c8f2179967550d::function_cfd7cf741d27af35, []);
  activityinstance namespace_9085ae059032a84f::function_13b825099ff661e(activityinstance);
}

function function_90a01c3afa80c539(relevantparameters) {
  activityinstance = relevantparameters[0];
  activityinstance namespace_10644456bd81b45c::function_4fe4605f81a69697();
}

function function_e4e72aef67109761(relevantparameters) {
  assert(relevantparameters.size > 0 && activity_instance_common::isactivityinstance(relevantparameters[0]), "<dev string:x24>");
  activityinstance = relevantparameters[0];
  additionalspawndatastruct = activityinstance.additionalspawndata;

  if(additionalspawndatastruct.var_3a386fbf6079bfa1) {
    activitytype = activityinstance.type;

    if(activitytype == "REV_OB_BIGBOUNTY") {
      var_60391df6942458c = [];
      player = additionalspawndatastruct.var_dc83f634db88cb1d;
      customproperties = namespace_9085ae059032a84f::function_9129cd8075c85c09(activityinstance);

      if(isDefined(player) && isDefined(customproperties) && isDefined(customproperties.var_29c56642dd170cdb)) {
        varianttag = activityinstance.varianttag;
        variantscriptstructs = utility::getStructArray(varianttag, "script_noteworthy");
        payload = [#"teamselect", player getentitynumber()];
        var_de8570e64356d64c = player squad_utility::getsquadmembers();

        foreach(scriptstruct in variantscriptstructs) {
          if(scriptstruct.targetname == "activity_nexus_instance_joiner") {
            joininteractscriptable = spawnscriptable(customproperties.var_29c56642dd170cdb, scriptstruct.origin, scriptstruct.angles, undefined, payload);
            var_60391df6942458c[var_60391df6942458c.size] = joininteractscriptable;
            joininteractscriptable function_7653c765b6c7b815();

            foreach(squadmember in var_de8570e64356d64c) {
              joininteractscriptable disablescriptableplayeruse(squadmember);
            }
          }
        }

        function_4b69edd0f27ad4b2(activityinstance, var_60391df6942458c);
        activity_scriptables::function_12e3c036c773688f(activityinstance, var_60391df6942458c, 1);
        return var_60391df6942458c;
      }
    }
  }

  var_60391df6942458c = function_8d8664732f760de8(relevantparameters);
  function_4b69edd0f27ad4b2(activityinstance, var_60391df6942458c);
  return var_60391df6942458c;
}

function private function_4b69edd0f27ad4b2(activityinstance, var_60391df6942458c) {
  if(!var_60391df6942458c || var_60391df6942458c.size <= 0) {
    return;
  }

  difficulty = ob_activity_definition_utils::function_a74c120ee76094a2(activityinstance);

  if(!isDefined(difficulty)) {
    return;
  }

  foreach(interactscriptable in var_60391df6942458c) {
    interactscriptable setscriptablepartstate("difficulty", "" + difficulty, 0);
  }
}

function function_9c6b2d04234d7b5e(activityinstance, markerscriptable) {
  if(!markerscriptable) {
    assertmsg("<dev string:x8c>");
    return;
  }

  difficulty = ob_activity_definition_utils::function_a74c120ee76094a2(activityinstance);

  if(!isDefined(difficulty)) {
    return;
  }

  function_63e771caf6df0970(markerscriptable, difficulty);
}

function function_63e771caf6df0970(markerscriptable, difficulty) {
  if(!markerscriptable) {
    assertmsg("<dev string:x8c>");
    return;
  }

  markerscriptable setscriptablepartstate("difficulty", "" + difficulty, 0);
}

function private function_8d8664732f760de8(relevantparameters) {
  var_60391df6942458c = activity_participation::function_3bd36f038dc2b339(relevantparameters);
  activityinstance = relevantparameters[0];

  if(var_60391df6942458c.size == 0) {
    activitydefinition = activityinstance namespace_9085ae059032a84f::function_837a0c8626c9b419();

    if(namespace_9085ae059032a84f::function_9ba046b276151c3b(activitydefinition)) {
      varianttag = activityinstance.varianttag;
      variantscriptstructs = utility::getStructArray(varianttag, "script_noteworthy");

      foreach(scriptstruct in variantscriptstructs) {
        if(scriptstruct.targetname == "activity_nexus_instance_joiner") {
          scriptableasset = namespace_9085ae059032a84f::function_8d582a1239b166de(activitydefinition);
          joininteractscriptable = spawnscriptable(scriptableasset, scriptstruct.origin, scriptstruct.angles);
          var_60391df6942458c[var_60391df6942458c.size] = joininteractscriptable;
        }
      }
    }
  }

  activity_scriptables::function_12e3c036c773688f(activityinstance, var_60391df6942458c, 1);
  return var_60391df6942458c;
}

function function_9b785461f2add50d(var_3a386fbf6079bfa1) {
  var_178524912bbc25f9 = {};
  var_178524912bbc25f9.var_3a386fbf6079bfa1 = var_3a386fbf6079bfa1 ?? 0;
  return var_178524912bbc25f9;
}

function function_52f258333f31e249(activityinstance, params) {
  assert(!isDefined(params) || params.size != 0, "<dev string:xa9>");
  return activityinstance.category == "Objective";
}

function function_478b6f79b166cdfb(activityinstance, params) {
  assert(!isDefined(params) || params.size != 0, "<dev string:xa9>");
  return activityinstance.category == "Activity";
}

function function_5ff0d79f44b7a152(activityinstance, params) {
  assert(!isDefined(params) || params.size != 0, "<dev string:xa9>");
  activity_type = params[0];
  return activityinstance.type != activity_type;
}

function function_501c3895c5272777(activityinstance, params) {
  assert(isarray(params), "<dev string:xa9>");
  return arraycontains(params, activityinstance.type);
}

function function_7a8b3b6f9a260c04(activityinstance, params) {
  assert(!isDefined(params) || params.size != 0, "<dev string:xa9>");
  return activityinstance.category == "Contract";
}

function function_1da3cca018273183(activityinstance, params) {
  assert(!isDefined(params) || params.size != 0, "<dev string:xa9>");
  return activityinstance.category == "Story";
}

function function_d7502f905023ca11(activityinstance, params) {
  assert(params.size == 2 && isDefined(params[0]), "<dev string:x14d>");
  var_366a13b083936e31 = params[0];
  min_distance = params[1];
  activityorigin = activity_instance_common::function_776ee11e7acc64a5(activityinstance);
  var_cf715aba2c935c26 = distance(var_366a13b083936e31, activityorigin);
  return var_cf715aba2c935c26 >= min_distance;
}

function function_9a2953f919367e15(activityinstance, params) {
  assert(params.size == 1 && isDefined(params[0]), "<dev string:x199>");
  point = params[0];
  region = region_difficulty_manager::function_f9fbb630598afdc7(point);
  activityorigin = activity_instance_common::function_776ee11e7acc64a5(activityinstance);
  var_e84f1e412814518f = region_difficulty_manager::function_f9fbb630598afdc7(activityorigin);
  return region.index == var_e84f1e412814518f.index;
}

function private function_6225b7c3f4b75eab(activityinstance) {
  activitydefinition = namespace_9085ae059032a84f::function_837a0c8626c9b419(activityinstance);

  if(isDefined(activitydefinition.var_49b766acb5226cde)) {
    function_f6d722d261db496b(activityinstance, activitydefinition.var_49b766acb5226cde);
  }
}

function private function_f6d722d261db496b(activityinstance, var_49b766acb5226cde) {
  activitytype = activityinstance.type;
  varianttag = activityinstance.varianttag;
  var_6c54aa9d69b5458a = undefined;

  if(isDefined(var_49b766acb5226cde)) {
    var_e72507408e24565 = [[var_49b766acb5226cde]]();
    var_6c54aa9d69b5458a = var_e72507408e24565[varianttag];
  }

  if(!(isDefined(var_6c54aa9d69b5458a.scriptstructorigin) && isDefined(var_6c54aa9d69b5458a.scriptstructoriginoffset))) {
    assertmsg("<dev string:x1c1>" + activitytype + "<dev string:x1ee>" + varianttag + "<dev string:x1f0>");
  }

  if(isDefined(var_6c54aa9d69b5458a.locationorigin)) {
    function_87f141fddcfecb4(var_6c54aa9d69b5458a, var_6c54aa9d69b5458a.cf, var_6c54aa9d69b5458a.scriptstructoriginoffset);

    for(sphereindex = 0; sphereindex < var_6c54aa9d69b5458a.locationorigin.size; sphereindex++) {
      origin = var_6c54aa9d69b5458a.locationorigin[sphereindex];
      radius = var_6c54aa9d69b5458a.locationradius[sphereindex];
      spatial_zone_container::function_847140d2863dfbf8(activityinstance, "OB_Spacer_Spatial_Zone", origin, radius);
    }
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