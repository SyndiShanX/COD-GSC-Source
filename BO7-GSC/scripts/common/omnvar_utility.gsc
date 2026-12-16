/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\omnvar_utility.gsc
*********************************************/

#using scripts\common\callbacks;

#namespace omnvar_utility;

function autoexec init() {
  callback::add(#"player_spawned", &onplayerspawned);
}

function setcachedgameomnvar(omnvar, value) {
  if(!(isDefined(omnvar) && isDefined(value))) {
    return;
  }

  if(!isDefined(level.cachedomnars)) {
    level.cachedomnars = [];
  }

  shouldset = level.cachedomnars[omnvar] != value;

  if(shouldset) {
    level.cachedomnars[omnvar] = value;
    setomnvar(omnvar, value);
  }
}

function setcachedclientomnvar(omnvar, value) {
  if(!(isDefined(self) && isDefined(omnvar) && isDefined(value))) {
    return;
  }

  if(!isDefined(self.cachedomnars)) {
    self.cachedomnars = [];
  }

  shouldset = self.cachedomnars[omnvar] != value;

  if(shouldset) {
    self.cachedomnars[omnvar] = value;
    self setclientomnvar(omnvar, value);
  }
}

function repackomnvar(bitoffset, bitwidth, prevpackedvalue, newvalue) {
  mask = function_9b84713d01dc0a13(bitwidth);
  assert(newvalue <= mask, "<dev string:x24>" + newvalue + "<dev string:x3e>" + bitwidth + "<dev string:x57>");
  var_4f8c437e3c881604 = (newvalue &mask) << bitoffset;
  invertedmask = ~(mask << bitoffset);
  cleanedbase = prevpackedvalue &invertedmask;
  repackedvalue = cleanedbase + var_4f8c437e3c881604;
  return repackedvalue;
}

function unpackvalue(bitoffset, bitwidth, packedvalue) {
  mask = function_9b84713d01dc0a13(bitwidth);
  var_4f8c437e3c881604 = packedvalue >> bitoffset &mask;
  return var_4f8c437e3c881604;
}

function private function_9b84713d01dc0a13(bitwidth) {
  return (1 << bitwidth) - 1;
}

function function_85d5f88af471ac4b(omnvarname, bitoffset, bitwidth, value) {
  self function_47457b9ec007482e(omnvarname, bitoffset, bitwidth, value);
}

function function_feb50abd0ba8a2e7(omnvarname, bitoffset, bitwidth) {
  return self function_11cbb31553d5872a(omnvarname, bitoffset, bitwidth);
}

function function_8b206c75cb7ad548(omnvarname, bitoffset, bitwidth, value) {
  function_a9a8165656e26139(omnvarname, bitoffset, bitwidth, value);
}

function function_764bc2ee92370f4c(omnvarname, bitoffset, bitwidth) {
  return function_c8dbeacc32ede645(omnvarname, bitoffset, bitwidth);
}

function function_848be99d5f69a20e(omnvarname, callback) {
  if(!isDefined(level.omnvarcallbacks)) {
    level.omnvarcallbacks = [];
  }

  if(!isDefined(level.omnvarcallbacks[omnvarname])) {
    level.omnvarcallbacks[omnvarname] = [];
  }

  level.omnvarcallbacks[omnvarname][level.omnvarcallbacks[omnvarname].size] = callback;
}

function function_58bd31d56367a73d(omnvarname, omnvarvalue) {
  self setclientomnvar(omnvarname, omnvarvalue);

  foreach(callback in level.omnvarcallbacks[omnvarname]) {
    self[[callback]](omnvarvalue);
  }
}

function function_8734497daff87527(omnvarname, omnvarvalue) {
  profilestart();

  if(isalive(self)) {
    self setclientomnvar(omnvarname, omnvarvalue);
  } else {
    if(!isDefined(self.var_acf8795cbe1c333c)) {
      self.var_acf8795cbe1c333c = [];
    }

    self.var_acf8795cbe1c333c[self.var_acf8795cbe1c333c.size] = {
      #omnvarvalue: omnvarvalue, #omnvarname: omnvarname
    };
  }

  profilestop();
}

function private onplayerspawned(params) {
  profilestart();

  if(!self.var_acf8795cbe1c333c.size) {
    profilestop();
    return;
  }

  foreach(info in self.var_acf8795cbe1c333c) {
    self setclientomnvar(info.omnvarname, info.omnvarvalue);
  }

  self.var_acf8795cbe1c333c = undefined;
  profilestop();
}