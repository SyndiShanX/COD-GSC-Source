/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_60f3b2e56c70ef11.gsc
**********************************************/

#using scripts\common\ae_utility;
#using scripts\mp\challenges;
#using scripts\mp\utility\loot;

#namespace challenges;

function tracksuper(superowner, superref) {
  assert(isDefined(superowner), "<dev string:x24>");
  var_713a8541453e2167 = undefined;

  if(function_7fd275785a2ffef7(superowner, superref)) {
    var_713a8541453e2167 = self.trackedsupers[superowner getentitynumber()];
  } else {
    var_713a8541453e2167 = {};
    var_713a8541453e2167.superrefs = [];
    var_713a8541453e2167.owner = superowner;
  }

  var_713a8541453e2167.superrefs[var_713a8541453e2167.superrefs.size] = superref;
  self.trackedsupers[superowner getentitynumber()] = var_713a8541453e2167;
}

function function_ead174660f144273(superowner, superref) {
  assert(isDefined(superowner), "<dev string:x5b>");

  if(!isDefined(self.trackedsupers)) {
    return;
  }

  var_713a8541453e2167 = self.trackedsupers[superowner getentitynumber()];

  if(!isDefined(var_713a8541453e2167)) {
    return;
  }

  var_dc57a7bae073c636 = function_f02c63b99c9614c9(var_713a8541453e2167.superrefs, superref);

  if(isDefined(var_dc57a7bae073c636)) {
    var_713a8541453e2167.superrefs[var_dc57a7bae073c636] = undefined;

    if(isint(var_dc57a7bae073c636)) {
      function_cdc669dbc8ea2101(var_713a8541453e2167.superrefs);
    }
  }

  if(var_713a8541453e2167.superrefs.size <= 0) {
    self.trackedsupers[superowner getentitynumber()] = undefined;
  }
}

function private function_7fd275785a2ffef7(superowner, superref) {
  assert(isDefined(superowner), "<dev string:x8f>");

  if(!isDefined(self.trackedsupers)) {
    return 0;
  }

  var_713a8541453e2167 = self.trackedsupers[superowner getentitynumber()];

  if(!isDefined(var_713a8541453e2167)) {
    return 0;
  }

  return arraycontains(var_713a8541453e2167.superrefs, superref);
}

function function_325e4020b7ae07dc() {
  if(isDefined(self) && isDefined(self.super.staticdata.ref) && self.super.isactive) {
    return loot::getlootidfromref(self.super.staticdata.ref);
  }

  return loot::getlootidfromref("none");
}

function function_dda82f6314e2674d(superowner, var_7e588509d65863c) {
  assert(isDefined(superowner), "<dev string:xd2>");

  if(!isDefined(self.trackedsupers)) {
    return var_7e588509d65863c;
  }

  var_5e419791e9b1c3db = self.trackedsupers[superowner getentitynumber()];

  if(!isDefined(var_5e419791e9b1c3db)) {
    return var_7e588509d65863c;
  }

  processedrefs = [];

  foreach(superref in var_5e419791e9b1c3db.superrefs) {
    if(arraycontains(processedrefs, superref)) {
      continue;
    }

    var_73e8352552addfb6 = function_a51f112509bff672(superref);

    if(var_73e8352552addfb6 <= 0) {
      continue;
    }

    var_7e588509d65863c = function_a23641f33e985edb(var_7e588509d65863c, var_73e8352552addfb6);
    processedrefs[processedrefs.size] = superref;
  }

  return var_7e588509d65863c;
}

function private function_a51f112509bff672(superref) {
  return ae_utility::function_2d1565a236387b2(#"supers_bitfield", level.superglobals.staticsuperdata[superref].var_4298b03a50e4e614) ?? 0;
}