/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_234514c84a4a2895.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace specialist_wz;

function autoexec preinit() {
  if(isbrgamemode()) {
    level callback::add(#"register_perk", &function_655cba009501c5fb);
    level.var_d846c03ec30479ec = "specialty_specialist";
  }
}

function function_655cba009501c5fb(params) {
  bundle = level.perkbundles["specialty_specialist"];

  if(!isDefined(bundle)) {
    return;
  }

  level.specialistperks = function_3e278e7a9ecce24(bundle);

  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_specialist", &setspecialist, &unsetspecialist, level.specialistperks);
  }
}

function function_3e278e7a9ecce24(bundle) {
  if(bundle.var_d0bdcf2e6c13b0f7) {
    return function_199c0fa5bc87a981(bundle);
  }

  assert(bundle.specialistperks.size > 0, "<dev string:x24>" + "<dev string:x38>");
  specialistperks = [];
  str_list = level.gametypebundle.perk_list ?? level.gamemodebundle.perk_list;
  assert(isDefined(str_list), "<dev string:x24>" + "<dev string:x71>");
  var_c741d5499c5302ce = getscriptbundle("perklist:" + str_list);
  assert(isDefined(var_c741d5499c5302ce) && isDefined(var_c741d5499c5302ce.perk_list) && var_c741d5499c5302ce.perk_list.size > 0, "<dev string:x24>" + "<dev string:xbc>" + str_list + "<dev string:xd0>");
  var_268bcb01a72d8698 = [];
  var_268bcb01a72d8698 = [];

  foreach(var_e21f9eb0a8bbe316 in var_c741d5499c5302ce.perk_list) {
    if(!var_e21f9eb0a8bbe316.bundle) {
      continue;
    }

    var_268bcb01a72d8698[var_e21f9eb0a8bbe316.bundle] = var_e21f9eb0a8bbe316.ref;
  }

  foreach(var_33d63e47413feb0f in bundle.specialistperks) {
    var_e79dfc710db51b3 = var_33d63e47413feb0f.bundle;

    if(!var_e79dfc710db51b3) {
      continue;
    }

    perkref = var_268bcb01a72d8698[var_e79dfc710db51b3];

    if(isDefined(perkref)) {
      specialistperks[specialistperks.size] = perkref;
      continue;
    }

    assertmsg("<dev string:x24>" + "<dev string:x10b>" + getxhashsourcename(var_e79dfc710db51b3) + "<dev string:x13f>");
  }

  return specialistperks;
}

function function_199c0fa5bc87a981(bundle) {
  var_5fa650e4e8e2bf23 = getscriptbundle(bundle.var_5fa650e4e8e2bf23);
  assert(var_5fa650e4e8e2bf23, "<dev string:x24>" + "<dev string:x141>");
  assert(var_5fa650e4e8e2bf23.perk_list.size > 0, "<dev string:x24>" + "<dev string:x38>");
  var_323eaba7a9c6e678 = [];

  foreach(entry in var_5fa650e4e8e2bf23.perk_list) {
    if(!arraycontains(var_323eaba7a9c6e678, entry.ref)) {
      var_323eaba7a9c6e678[var_323eaba7a9c6e678.size] = entry.ref;
    }
  }

  return var_323eaba7a9c6e678;
}

function setspecialist() {
  self.hasspecialist = 1;
}

function unsetspecialist() {
  self.hasspecialist = undefined;
}