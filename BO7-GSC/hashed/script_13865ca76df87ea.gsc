/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_13865ca76df87ea.gsc
*********************************************/

#using script_4880fce3c83f33ef;
#using scripts\common\utility;
#using scripts\common\weapon;

#namespace namespace_de7b719e85d98dcc;

function genericblueprint_getweaponname(blueprintname, weaponkey) {
  var_5e58db3f1d89b126 = function_568f797e7642c672("genericblueprint", blueprintname);

  if(!isDefined(var_5e58db3f1d89b126)) {
    errortext = "<dev string:x24>" + getxhashsourcename(blueprintname) + "<dev string:x4a>";
    iprintln(errortext);

    return;
  }

  foreach(entry in var_5e58db3f1d89b126.weaponlist) {
    if(entry.key == weaponkey) {
      if(entry.weapon == "") {
        return;
      }

      return entry.weapon;
    }
  }

  errortext = "<dev string:x4c>" + getxhashsourcename(weaponkey) + "<dev string:x6c>" + getxhashsourcename(blueprintname) + "<dev string:x4a>";
  iprintln(errortext);
}

function function_6ebf762b1c13c233(blueprintname, weaponkey) {
  var_5e58db3f1d89b126 = function_568f797e7642c672("genericblueprint", blueprintname);

  if(!isDefined(var_5e58db3f1d89b126)) {
    errortext = "<dev string:x24>" + getxhashsourcename(blueprintname) + "<dev string:x4a>";
    iprintln(errortext);

    return;
  }

  foreach(entry in var_5e58db3f1d89b126.weaponlist) {
    if(entry.key == weaponkey) {
      if(entry.weaponblueprint == "") {
        return;
      }

      return entry.weaponblueprint;
    }
  }

  errortext = "<dev string:x4c>" + getxhashsourcename(weaponkey) + "<dev string:x6c>" + getxhashsourcename(blueprintname) + "<dev string:x4a>";
  iprintln(errortext);
}

function function_9756c22d39f3dee5(var_9ef7d13c3e8cc57d, vehiclekey, vehicleasset) {
  var_5e58db3f1d89b126 = function_568f797e7642c672("genericblueprint", var_9ef7d13c3e8cc57d);

  if(!isDefined(var_5e58db3f1d89b126)) {
    errortext = "<dev string:x24>" + getxhashsourcename(var_9ef7d13c3e8cc57d) + "<dev string:x4a>";
    iprintln(errortext);

    return;
  }

  foreach(entry in var_5e58db3f1d89b126.vehiclelist) {
    if(entry.key == vehiclekey && entry.vehicle == vehicleasset) {
      if(entry.vehicleblueprint == "") {
        return;
      }

      return entry.vehicleblueprint;
    }
  }

  errortext = "<dev string:x89>" + getxhashsourcename(vehiclekey) + "<dev string:x6c>" + getxhashsourcename(var_9ef7d13c3e8cc57d) + "<dev string:x4a>";
  iprintln(errortext);
}

function private genericblueprint_getassetlist(bundle, assettype) {
  switch (assettype) {
    case #"xmodel":
      return bundle.xmodellist;
    case #"vfx":
      return bundle.vfxlist;
    case #"string":
      return bundle.stringlist;
    case #"suit":
      return bundle.suitlist;
    case #"execution":
      return bundle.executionlist;
    default:

      errortext = "<dev string:xaa>";
      iprintln(errortext);

      return;
  }
}

function function_4854a08f7de8f427(blueprintname, assettype, key) {
  if(!blueprintname) {
    return;
  }

  var_5e58db3f1d89b126 = function_568f797e7642c672("genericblueprint", blueprintname);

  if(!isDefined(var_5e58db3f1d89b126)) {
    errortext = "<dev string:x24>" + getxhashsourcename(blueprintname) + "<dev string:x4a>";
    iprintln(errortext);

    return;
  }

  assetlist = genericblueprint_getassetlist(var_5e58db3f1d89b126, assettype);

  foreach(entry in assetlist) {
    if(entry.key == key) {
      if(entry.value == "") {
        return;
      }

      return entry.value;
    }
  }

  errortext = "<dev string:xcb>" + getxhashsourcename(assettype) + "<dev string:xeb>" + getxhashsourcename(key) + "<dev string:xfc>" + getxhashsourcename(blueprintname) + "<dev string:x4a>";
  iprintln(errortext);
}

function private function_b3905478f8de412f(weaponname, weaponblueprintname, attachmentname, attachmentblueprintname, var_c64b678191de3aeb) {
  var_2f27bd3a7f87ce27 = undefined;

  if(isDefined(weaponblueprintname)) {
    weaponblueprintnames = getweaponblueprintnames(weaponname);

    foreach(name, index in weaponblueprintnames) {
      if(name == weaponblueprintname) {
        var_2f27bd3a7f87ce27 = index;
        break;
      }
    }
  }

  if(var_c64b678191de3aeb) {
    return weapon::buildweapon(weaponname, undefined, undefined, undefined, var_2f27bd3a7f87ce27);
  }

  attachmentarray = [];
  var_72605096676c9381 = [];

  if(isDefined(attachmentname)) {
    attachmentarray = [attachmentname];
    var_72605096676c9381 = [0];
  }

  if(isDefined(attachmentname) && isDefined(attachmentblueprintname) && isDefined(weaponblueprintname)) {
    weaponblueprintattachmentnames = function_6a820129c91338cb(weaponname, weaponblueprintname);

    foreach(name, index in weaponblueprintattachmentnames) {
      if(name == attachmentname) {
        var_72605096676c9381 = [index];
        break;
      }
    }
  }

  defaultattachments = getweapondefaultattachments(weaponname);

  foreach(attachment in defaultattachments) {
    for(i = 0; i < attachmentarray.size; i++) {
      if(attachment == attachmentarray[i]) {
        break;
      }
    }

    if(i == attachmentarray.size) {
      attachmentarray[attachmentarray.size] = attachment;
      var_72605096676c9381[var_72605096676c9381.size] = 0;
    }
  }

  return makeweapon(weaponname, attachmentarray, undefined, undefined, var_2f27bd3a7f87ce27, var_72605096676c9381);
}

function function_9800c005d17e1d42(bundle, blueprintindex) {
  genericblueprintname = undefined;

  if(bundle.genericblueprintlist.blueprints.size > 0 && blueprintindex > 0) {
    genericblueprintname = bundle.genericblueprintlist.blueprints[blueprintindex - 1].genericblueprint;
  } else if(isDefined(bundle.genericblueprintlist.blueprint_default)) {
    genericblueprintname = bundle.genericblueprintlist.blueprint_default;
  }

  return genericblueprintname;
}

function genericblueprint_makeweapon(blueprintname, weaponkey) {
  if(isDefined(blueprintname) && isDefined(weaponkey)) {
    var_5e58db3f1d89b126 = function_568f797e7642c672("genericblueprint", blueprintname);
    weaponentry = undefined;

    foreach(weaponlistentry in var_5e58db3f1d89b126.weaponlist) {
      if(weaponlistentry.key == weaponkey) {
        weaponentry = weaponlistentry;
        break;
      }
    }

    if(!isDefined(weaponentry)) {
      utility::error("<dev string:x116>" + getxhashsourcename(blueprintname));

      return;
    }

    weaponname = weaponentry.weapon != "" ? weaponentry.weapon : undefined;
    weaponblueprintname = weaponentry.weaponblueprint != "" ? weaponentry.weaponblueprint : undefined;
    attachmentname = weaponentry.attachment != "" ? weaponentry.attachment : undefined;
    attachmentblueprintname = weaponentry.attachmentblueprint != "" ? weaponentry.attachmentblueprint : undefined;
    return function_b3905478f8de412f(weaponname, weaponblueprintname, attachmentname, attachmentblueprintname, weaponentry.var_c64b678191de3aeb);
  }

  if(!isDefined(blueprintname)) {
    utility::error("blueprintName not specified");
  }

  if(!isDefined(weaponkey)) {
    utility::error("weaponKey not specified");
  }

  return;
}

function function_59f0aef415632a71(grenade, weaponkey, bundle = grenade.bundle) {
  if(isDefined(grenade.weapon_object.variantid) && isDefined(bundle)) {
    blueprintname = function_9800c005d17e1d42(bundle, grenade.weapon_object.variantid);
    return genericblueprint_makeweapon(blueprintname, weaponkey);
  }
}

function function_e10d8bdee3cb8f64(genericblueprintname) {
  if(!isDefined(genericblueprintname)) {
    return;
  }

  genericblueprint = function_568f797e7642c672("genericblueprint", genericblueprintname);

  foreach(vfx in genericblueprint_getassetlist(genericblueprint, #"vfx")) {
    utility::add_fx(genericblueprintname + ":" + vfx.key, vfx.value);
  }
}

function function_2cc937b1eb09aabb(bundle) {
  defaultblueprintname = bundle.genericblueprintlist.blueprint_default;
  function_e10d8bdee3cb8f64(defaultblueprintname);

  if(isDefined(bundle.genericblueprintlist.blueprints)) {
    foreach(blueprint in bundle.genericblueprintlist.blueprints) {
      function_e10d8bdee3cb8f64(blueprint.genericblueprint);
    }
  }
}

function genericblueprint_playFX(bundle, blueprintindex, vfxkey, position) {
  genericblueprintname = function_9800c005d17e1d42(bundle, blueprintindex);
  playFX(utility::getfx(getxhashhexname(genericblueprintname) + ":" + vfxkey), position);
}

function function_5bf49f3d5bab75bc(bundle, blueprintindex) {
  genericblueprintname = function_9800c005d17e1d42(bundle, blueprintindex);
  blueprintdefindex = getgenericblueprintdefindex(genericblueprintname);
  return blueprintdefindex;
}

function function_ee125f945df9bdbc(var_9ef7d13c3e8cc57d, vehiclekey, vehicleasset) {
  vehicle = self;
  assert(isDefined(var_9ef7d13c3e8cc57d) && isDefined(vehiclekey) && isDefined(vehicleasset));
  vehicleblueprintasset = function_9756c22d39f3dee5(var_9ef7d13c3e8cc57d, vehiclekey, vehicleasset);

  if(!isDefined(vehicleblueprintasset)) {
    utility::error("<dev string:x148>" + getxhashsourcename(var_9ef7d13c3e8cc57d));

    return;
  }

  vehicle function_c8661270973a8e60(vehicleblueprintasset);
  vehicle namespace_258c393149f2e837::function_6f973aa5086dcf35();
}