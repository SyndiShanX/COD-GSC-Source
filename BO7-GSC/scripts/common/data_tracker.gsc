/*******************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\data_tracker.gsc
*******************************************/

#namespace data_tracker;

function createstruct_datatracker() {
  return function_61e074809fc2e201();
}

function function_201f17e24a1e13b9(var_846ead32453061b6) {
  if(!isstruct(var_846ead32453061b6)) {
    assertmsg("<dev string:x24>");
  }

  function_61e074809fc2e201(var_846ead32453061b6);
}

function adddataobject(dataobject) {
  if(!isDefined(dataobject.uniquename)) {
    assertmsg("<dev string:x64>");
    return;
  }

  self.dataobjects[dataobject.uniquename] = dataobject;
}

function adddata(datauniquename, datatype, value, callbackfunction) {
  if(isDefined(self.dataobjects[datauniquename])) {
    assertmsg("<dev string:xc4>" + datauniquename + "<dev string:xed>");
    return;
  }

  dataobject = function_37961450ba1e44a4(datauniquename, datatype, value, callbackfunction);
  adddataobject(dataobject);
}

function adddataint(datauniquename, value, callbackfunction) {
  if(!isint(value)) {
    assertmsg("<dev string:x119>" + datauniquename + "<dev string:x149>");
    return;
  }

  adddata(datauniquename, "Integer", value, callbackfunction);
}

function adddatafloat(datauniquename, value, callbackfunction) {
  if(!isfloat(value)) {
    assertmsg("<dev string:x17f>" + datauniquename + "<dev string:x1b1>");
    return;
  }

  adddata(datauniquename, "Float", value, callbackfunction);
}

function adddatastring(datauniquename, value, callbackfunction) {
  if(!isstring(value)) {
    assertmsg("<dev string:x1e4>" + datauniquename + "<dev string:x217>");
    return;
  }

  adddata(datauniquename, "String", value, callbackfunction);
}

function adddataprogresstracker(datauniquename, value, callbackfunction) {
  adddata(datauniquename, "ProgressTracker", value, callbackfunction);
}

function removedata(datauniquename) {
  self.dataobjects[datauniquename] = undefined;
}

function updatedata(dataobjectuniquename, updatedvalue) {
  dataobject = self.dataobjects[dataobjectuniquename];

  if(!isDefined(dataobject)) {
    assertmsg("<dev string:x24b>" + dataobjectuniquename + "<dev string:x277>");
    return;
  }

  dataobject.value = updatedvalue;
  function_d2b6731449926c27(dataobjectuniquename);
}

function function_d2b6731449926c27(dataobjectuniquename) {
  dataobject = self.dataobjects[dataobjectuniquename];

  if(!isDefined(dataobject)) {
    assertmsg("<dev string:x29e>" + dataobjectuniquename + "<dev string:x277>");
    return;
  }

  function_eb9cbd7f1422d65d(dataobjectuniquename);
}

function addcallback(callbackfunction, callonobject) {
  newcallback = function_880c0b7c3ac55d68(callbackfunction, callonobject);
  self.shareddatacallbacks[self.shareddatacallbacks.size] = newcallback;
}

function function_7a13b0495df1c3e(callbackfunction, dataobjectuniquename, callonobject) {
  dataobject = self.dataobjects[dataobjectuniquename];

  if(!isDefined(dataobject)) {
    assertmsg("<dev string:x2d8>" + dataobjectuniquename + "<dev string:x277>");
    return;
  }

  function_337916484954e107(dataobject, callbackfunction, callonobject);
}

function removecallback(callbackfunction) {
  for(callbackid = 0; callbackid < self.shareddatacallbacks.size; callbackid++) {
    if(self.shareddatacallbacks[callbackid].callbackfunction == callbackfunction) {
      self.shareddatacallbacks[callbackid] = undefined;
    }
  }

  self.shareddatacallbacks = function_5713d46873b29625(self.callbacks);
}

function function_b00d978433f1f79b(callbackfunction, dataobjectuniquename) {
  dataobject = self.dataobjects[dataobjectuniquename];

  if(!isDefined(dataobject)) {
    assertmsg("<dev string:x310>" + dataobjectuniquename + "<dev string:x277>");
    return;
  }

  for(callbackid = 0; callbackid < dataobject.callbacks.size; callbackid++) {
    if(dataobject.callbacks[callbackid].callbackfunction == callbackfunction) {
      dataobject.callbacks[callbackid] = undefined;
    }
  }

  dataobject.callbacks = function_5713d46873b29625(dataobject.callbacks);
}

function getdatavalue(dataobjectuniquename) {
  dataobject = self.dataobjects[dataobjectuniquename];

  if(!isDefined(dataobject)) {
    assertmsg("<dev string:x34b>" + dataobjectuniquename + "<dev string:x277>");
    return;
  }

  return dataobject.value;
}

function getdataobject(dataobjectuniquename) {
  dataobject = self.dataobjects[dataobjectuniquename];

  if(!isDefined(dataobject)) {
    assertmsg("<dev string:x34b>" + dataobjectuniquename + "<dev string:x277>");
    return;
  }

  return dataobject;
}

function function_72b9e57bfc6deb7a(dataobjectuniquename) {
  return isDefined(self.dataobjects[dataobjectuniquename]);
}

function function_eb9cbd7f1422d65d(dataobjectuniquename) {
  dataobject = self.dataobjects[dataobjectuniquename];

  if(!isDefined(dataobject)) {
    assertmsg("<dev string:x378>" + dataobjectuniquename + "<dev string:x277>");
    return;
  }

  foreach(callback in dataobject.callbacks) {
    if(isDefined(callback)) {
      callback.callon ?? level thread[[callback.callbackfunction]](self, dataobject);
    }
  }

  foreach(callback in self.shareddatacallbacks) {
    if(isDefined(callback)) {
      callback.callon ?? level thread[[callback.callbackfunction]](self, dataobject);
    }
  }
}

function function_83a7663cb3e8d879(dataobject) {
  return dataobject.uniquename;
}

function private function_61e074809fc2e201(datatrackerstruct = spawnStruct()) {
  datatrackerstruct.dataobjects = [];
  datatrackerstruct.shareddatacallbacks = [];
  return datatrackerstruct;
}

function private function_37961450ba1e44a4(uniquename, datatype, value, callbackfunction) {
  dataobject = spawnStruct();
  dataobject.uniquename = uniquename;
  dataobject.datatype = datatype;
  dataobject.value = value;
  dataobject.callbacks = [];

  if(isDefined(callbackfunction)) {
    function_337916484954e107(dataobject, callbackfunction);
  }

  return dataobject;
}

function private function_880c0b7c3ac55d68(callbackfunction, callonobject) {
  newcallback = spawnStruct();
  newcallback.callon = callonobject;
  newcallback.callbackfunction = callbackfunction;
  return newcallback;
}

function private function_337916484954e107(dataobject, callbackfunction, callonobject) {
  newcallback = function_880c0b7c3ac55d68(callbackfunction, callonobject);
  dataobject.callbacks[dataobject.callbacks.size] = newcallback;
}