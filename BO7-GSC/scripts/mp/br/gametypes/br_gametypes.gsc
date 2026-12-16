/****************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\br\gametypes\br_gametypes.gsc
****************************************************/

#using scripts\common\callbacks;

#namespace br_gametypes;

function init() {
  level.brgametype = spawnStruct();
  level.brgametype.funcs = [];
  level.brgametype.disabledfeatures = [];
  level.brgametype.enabledfeatures = [];
  level.brgametype.data = [];
  function_13315e0ebd35a643();

  if(isDefined(level.var_dd10333ade220938)) {
    [[level.var_dd10333ade220938]]();
  }

  level callback::callback("brGametypeInit");
}

function function_13315e0ebd35a643() {
  level.br_circle_disabled = level.gametypebundle.var_e8b99847ddc496e7;

  if(getdvarint(@ "hash_d65846276aeae13", 0) == 1) {
    level.br_circle_disabled = 1;
  }

  if(level.br_circle_disabled) {
    disablefeature(#"circle");
  }
}

function disablefeature(featurename) {
  assert(!isstring(featurename));
  level.brgametype.disabledfeatures[featurename] = 1;
}

function isfeaturedisabled(featurename) {
  assert(!isstring(featurename));
  return !isDefined(level.brgametype) || level.brgametype.disabledfeatures[featurename];
}

function enablefeature(featurename) {
  assert(!isstring(featurename));
  level.brgametype.enabledfeatures[featurename] = 1;
}

function isfeatureenabled(featurename) {
  assert(!isstring(featurename));
  return istrue(level.brgametype.enabledfeatures[featurename]);
}