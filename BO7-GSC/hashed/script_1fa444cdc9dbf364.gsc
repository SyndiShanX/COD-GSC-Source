/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1fa444cdc9dbf364.gsc
**********************************************/

#using scripts\mp\agents\agent_utils.gsc;
#using scripts\common\math;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\mp\ai_mp_controller;
#using scripts\mp\equipment;
#using scripts\mp\utility\weapon;

#namespace agent_equipment;

function function_bcc76eaafcb0353f() {
  if(getdvarint(@ "hash_e1fca8f6ab32aacc", 1) == 0) {
    return;
  }

  claymorenodes = level.struct_class_names["script_noteworthy"]["boss_trapper_claymore"];
  var_2ef28b34540c9fa9 = level.struct_class_names["script_noteworthy"]["boss_trapper_at_mine"];
  var_102575289b471b26 = level.struct_class_names["script_noteworthy"]["boss_trapper_cluster"];
  var_5ffa78b7621e61ca = [claymorenodes, var_2ef28b34540c9fa9, var_102575289b471b26];
  equipstrings = ["claymore", "at_mine", "sound_veil"];

  for(i = 0; i < var_5ffa78b7621e61ca.size; i++) {
    if(!isDefined(var_5ffa78b7621e61ca[i])) {
      continue;
    }

    foreach(node in var_5ffa78b7621e61ca[i]) {
      deploystruct = spawnStruct();
      deploystruct.origin = node.origin;
      deploystruct.angles = node.angles;
      deploystruct.ref = "equip_" + equipstrings[i];
      thread function_75c0ba09c6e9ef85(deploystruct);
    }
  }
}

function function_f3b908ca82b18202(equipmentref) {
  eyeposition = self getvieworigin();
  cameraorientation = self getplayerangles();
  cameraforward = anglesToForward(cameraorientation);
  cameratraceend = eyeposition + cameraforward * 256;
  ignorearray = self;
  contentarray = trace::create_contents(1, 0, 0, 1, 0, 1, 0, 1, 1);
  deploytrace = trace::ray_trace(eyeposition, cameratraceend, ignorearray, contentarray, 0, 0, 1);

  if(deploytrace["hittype"] == "hittype_none") {
    return;
  }

  deploypos = deploytrace["position"];
  deployfwd = math::vector_project_onto_plane(vectorNormalize(self.origin - deploytrace["position"]), deploytrace["normal"]);
  deployup = deploytrace["normal"];
  deployright = vectorcross(deployfwd, deployup);
  deployorientation = axistoangles(deployfwd, deployright, deployup);
  deploystruct = spawnStruct();
  deploystruct.origin = deploypos;
  deploystruct.angles = deployorientation;
  deploystruct.ref = equipmentref;
  function_75c0ba09c6e9ef85(deploystruct);
}

function function_75c0ba09c6e9ef85(deploystruct, agentteam) {
  assert(isDefined(deploystruct.origin), "<dev string:x24>");
  assert(isDefined(deploystruct.angles), "<dev string:x24>");
  assert(isDefined(deploystruct.origin), "<dev string:x24>");
  weaponref = deploystruct.ref;
  isequip = issubstr(deploystruct.ref, "equip_");
  weaponobj = undefined;

  if(isequip) {
    tableinfo = equipment_mp::getequipmenttableinfo(deploystruct.ref);

    if(isDefined(tableinfo.objweapon)) {
      weaponref = tableinfo.objweapon.basename;
      weaponobj = tableinfo.objweapon;
    }
  } else {
    weaponobj = makeweapon(weaponref);
  }

  fakeowner = ai_mp_controller::function_3d6581dd2c928fbc(agent_utils::function_25b40f5accbca0dd("merc"));
  grenade = fakeowner weapon::_launchgrenade(weaponref, deploystruct.origin, (0, 0, 0), undefined, 0, undefined, 0);
  grenade.angles = deploystruct.angles;

  level thread utility::draw_angles(grenade.angles, grenade.origin, (1, 0, 0), 5000, 100);
}