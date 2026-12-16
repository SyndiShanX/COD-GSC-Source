/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_55995dc4c370a495.gsc
**********************************************/

#using scripts\common\callbacks;
#using scripts\common\vehicle;
#using scripts\mp\gametypes\ob;

#namespace namespace_6a2c355885575e3a;

function private autoexec init() {
  callback::add("ob_content_process_create_script", &function_69405ecdee7dfab0);
  function_4a9c89d0ab70bd84();
}

function private function_4a9c89d0ab70bd84() {
  var_bb86f77304f193c4 = ob::function_8e85a31e9afefe86();

  if(isDefined(var_bb86f77304f193c4) && !var_bb86f77304f193c4.pvpsettings.enabled) {
    var_f8ecf0f18dfbe979 = getnoentvolumearray("pvp_region", #script_noteworthy);

    for(index = 0; index < var_f8ecf0f18dfbe979.size; index++) {
      var_f8ecf0f18dfbe979[index] delete();
    }

    var_46dc1d7969215ed4 = getnoentvolumearray("ob_pvp_gameplay_area", #script_noteworthy);

    for(index = 0; index < var_46dc1d7969215ed4.size; index++) {
      var_46dc1d7969215ed4[index] delete();
    }
  }
}

function private function_69405ecdee7dfab0(params) {
  function_80a519403dd485f2();
}

function private function_b6b62404f39cf819(var_3dd48f022b24e8eb) {
  return !getdvarint(hashcat(@ "hash_479a5af6053041cf", "#" + var_3dd48f022b24e8eb), 0);
}

function private function_24f5c1e10d08ecf8(targetname) {
  function_f7bda4bac3a2a942("targetname", targetname);
}

function private function_57ea8fa53b3c777f(script_vehicleref) {
  function_f7bda4bac3a2a942("script_vehicleref", script_vehicleref);
}

function private function_9827dfe2a52b9673(target) {
  function_f7bda4bac3a2a942("target", target);
}

function private function_c0275234e8eceacd(script_noteworthy) {
  function_f7bda4bac3a2a942("script_noteworthy", script_noteworthy);
}

function private function_7f8a311687ea3db8(variantname) {
  function_f7bda4bac3a2a942("variantname", variantname);
}

function private function_f7bda4bac3a2a942(type, typevalue) {
  waitframe();
  structs = level.struct_class_names[type][typevalue];

  if(!isarray(structs)) {
    return;
  }

  foreach(struct in structs) {
    if(isDefined(struct.targetname)) {
      level.struct_class_names["targetname"][struct.targetname] = [];
    }

    if(isDefined(struct.target)) {
      level.struct_class_names["target"][struct.target] = [];
    }

    if(isDefined(struct.script_noteworthy)) {
      level.struct_class_names["script_noteworthy"][struct.script_noteworthy] = [];
    }

    if(isDefined(struct.script_linkname)) {
      level.struct_class_names["script_linkname"][struct.script_linkname] = [];
    }

    if(isDefined(struct.variantname)) {
      level.struct_class_names["variantname"][struct.variantname] = [];
    }

    if(isDefined(struct.script_vehicleref)) {
      level.struct_class_names["script_vehicleref"][struct.script_vehicleref] = [];
    }
  }
}

function private function_fe0f0b805a74fa87() {
  var_2bcc8921095da905 = 30;
  var_20c65cade0926b3 = 0;

  for(index = var_20c65cade0926b3; index <= var_2bcc8921095da905; index++) {
    stringindex = string(index);

    if(isDefined(level.struct_class_names["script_noteworthy"][stringindex])) {
      level.struct_class_names["script_noteworthy"][stringindex] = [];
    }
  }
}

function private function_80a519403dd485f2() {
  function_c0275234e8eceacd("captivityRespawn_door");
  function_c0275234e8eceacd("captivitySpawnPoint");
  function_c0275234e8eceacd("cell_spawn");
  function_c0275234e8eceacd("prison_spawn");
  function_c0275234e8eceacd("smallHouse");
  function_c0275234e8eceacd("fight_spawn");
  function_24f5c1e10d08ecf8("front_side");
  function_24f5c1e10d08ecf8("gulag");
  function_fe0f0b805a74fa87();
  level.struct_class_names["script_noteworthy"]["400"] = [];
  level.struct_class_names["script_noteworthy"]["450"] = [];
  level.struct_class_names["script_noteworthy"]["450.00"] = [];
  level.struct_class_names["script_noteworthy"]["500"] = [];
  level.struct_class_names["script_noteworthy"]["550"] = [];
  level.struct_class_names["script_noteworthy"]["800"] = [];
  level.struct_class_names["script_noteworthy"]["1280"] = [];
  level.struct_class_names["script_noteworthy"]["Cover Crouch"] = [];
  level.struct_class_names["script_noteworthy"]["Cover Left"] = [];
  level.struct_class_names["script_noteworthy"]["Cover Right"] = [];
  level.struct_class_names["script_noteworthy"]["Cover Stand"] = [];
  level.struct_class_names["script_noteworthy"]["dense"] = [];
  level.struct_class_names["script_noteworthy"]["Exposed"] = [];
  level.struct_class_names["script_noteworthy"]["info_act"] = [];
}

function private function_14f079e71b1cb7df(params) {
  callback::remove("ob_wallbuys_create_script_done", &function_14f079e71b1cb7df);
}

function private function_eb280caac0acebff(params) {
  callback::remove("ob_perks_create_script_done", &function_eb280caac0acebff);
}

function private function_a3f8fc4fa0fbaf24(params) {
  callback::remove("ob_essence_create_script_done", &function_a3f8fc4fa0fbaf24);
}

function private function_fe8041d86006245c(params) {
  callback::remove("ob_mysteryboxes_create_script_done", &function_fe8041d86006245c);
}

function private function_acc8b40f83b6cfeb(params) {
  foreach(vehicleref in vehicle::function_75acd2d48a8f3605(0)) {
    function_24f5c1e10d08ecf8(vehicleref);
    function_57ea8fa53b3c777f(vehicleref);
  }

  callback::remove("ob_vehicles_create_script_done", &function_acc8b40f83b6cfeb);
}