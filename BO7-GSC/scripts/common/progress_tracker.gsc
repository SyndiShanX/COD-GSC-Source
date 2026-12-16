/***********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\progress_tracker.gsc
***********************************************/

#namespace progress_tracker;

function createprogresstracker(startingprogressvalue, finalprogressvalue) {
  progresstracker = spawnStruct();
  progresstracker.progresscomplete = 0;
  progresstracker.callbacks = [];
  progresstracker.startingprogressvalue = startingprogressvalue;
  progresstracker.currentprogressvalue = startingprogressvalue;
  progresstracker.finalprogressvalue = finalprogressvalue;

  if(startingprogressvalue == finalprogressvalue) {
    assertmsg("<dev string:x24>");
  }

  return progresstracker;
}

function function_c0a249a1971ef0c5() {
  assert(isDefined(self.finalprogressvalue), "<dev string:x91>");
  return abs(self.finalprogressvalue - self.currentprogressvalue);
}

function setuniquename(uniquename) {
  self.uniquename = uniquename;
}

function getuniquename() {
  if(!isDefined(self.uniquename) || self.uniquename == "<dev string:xd5>") {
    assertmsg("<dev string:xd6>");
  }

  return self.uniquename;
}

function iscomplete() {
  return self.progresscomplete;
}

function function_b656fe7ed168cff4() {
  self.currentprogressvalue = self.finalprogressvalue;
  self.progresscomplete = 1;
  function_dd6634b62e39600d();
  self notify(#"hash_308138f33e37837e");
}

function addcallback(callonobject, callbackfunction) {
  newcallback = spawnStruct();
  newcallback.callon = callonobject;
  newcallback.callbackfunction = callbackfunction;
  self.callbacks[self.callbacks.size] = newcallback;
}

function function_dd6634b62e39600d() {
  var_5b82bcd1544b4d2a = 0;

  foreach(callback in self.callbacks) {
    if(isDefined(callback)) {
      callback.callon ?? level[[callback.callbackfunction]](self);
      continue;
    }

    var_5b82bcd1544b4d2a = 1;
  }

  if(var_5b82bcd1544b4d2a) {
    self.callbacks = function_5713d46873b29625(self.callbacks);
  }
}

function incrementcurrentprogress(incrementvalue) {
  if(iscomplete()) {
    return;
  }

  if(!isDefined(incrementvalue)) {
    incrementvalue = 1;
  }

  var_b13d6b8bdca3d6ad = self.currentprogressvalue + incrementvalue;
  function_cd85b94fa55140de(var_b13d6b8bdca3d6ad);
}

function decrementcurrentprogress(decrementvalue) {
  if(iscomplete()) {
    return;
  }

  if(!isDefined(decrementvalue)) {
    decrementvalue = 1;
  }

  decrementedprogress = self.currentprogressvalue - decrementvalue;
  decrementedprogress = max(decrementedprogress, 0);
  function_cd85b94fa55140de(decrementedprogress);
}

function setcurrentprogress(progressvalue) {
  if(progressvalue < self.currentprogressvalue) {
    decrementcurrentprogress(self.currentprogressvalue - progressvalue);
    return;
  }

  incrementcurrentprogress(progressvalue - self.currentprogressvalue);
}

function setfinalvalue(finalvalue) {
  if(iscomplete()) {
    return;
  }

  assert(isDefined(finalvalue), "<dev string:x10e>");
  self.finalprogressvalue = finalvalue;
  function_cd85b94fa55140de(self.currentprogressvalue);
}

function private function_cd85b94fa55140de(newprogressvalue) {
  self.progresscomplete = function_5f2dda1392947f9d(newprogressvalue);

  if(self.progresscomplete) {
    self.currentprogressvalue = self.finalprogressvalue;
  } else {
    self.currentprogressvalue = newprogressvalue;
  }

  function_dd6634b62e39600d();
}

function private function_5f2dda1392947f9d(newprogressvalue) {
  if(!isDefined(self.finalprogressvalue)) {
    return false;
  }

  var_4d57de1d255cf62b = self.startingprogressvalue < self.finalprogressvalue && newprogressvalue >= self.finalprogressvalue;
  var_57bbd27d8a3d5857 = self.startingprogressvalue > self.finalprogressvalue && newprogressvalue <= self.finalprogressvalue;
  var_8784c4e767af6071 = self.startingprogressvalue == self.finalprogressvalue || iscomplete();
  var_59f26251e5cc7e24 = isfloat(newprogressvalue) && abs(newprogressvalue - self.finalprogressvalue) <= 0.25;

  if(var_4d57de1d255cf62b || var_57bbd27d8a3d5857 || var_8784c4e767af6071 || var_59f26251e5cc7e24) {
    return true;
  }

  return false;
}