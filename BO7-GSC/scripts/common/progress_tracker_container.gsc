/*********************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\progress_tracker_container.gsc
*********************************************************/

#using scripts\common\progress_tracker;

#namespace progress_tracker_container;

function function_4854307e3a8d494b() {
  self.progresstrackers = [];
}

function function_ab32c21fadcfccfa() {
  return isDefined(self) && isDefined(self.progresstrackers);
}

function getprogresstracker(uniquename) {
  assert(function_ab32c21fadcfccfa(), "<dev string:x24>");
  assert(isDefined(self.progresstrackers[uniquename]), "<dev string:x65>");
  return self.progresstrackers[uniquename];
}

function addprogresstracker(uniquename, progresstracker) {
  if(!function_ab32c21fadcfccfa()) {
    function_4854307e3a8d494b();
  }

  assert(!isDefined(self.progresstrackers[uniquename]), "<dev string:xb2>");
  progresstracker progress_tracker::setuniquename(uniquename);
  self.progresstrackers[uniquename] = progresstracker;
}

function endprogresstracker(uniquename) {
  assert(function_ab32c21fadcfccfa(), "<dev string:x24>");
  assert(isDefined(self.progresstrackers[uniquename]), "<dev string:x65>");
  self.progresstrackers[uniquename] notify(#"hash_308138f33e37837e");
  self.progresstrackers[uniquename] = undefined;
}

function function_62443c6229d7e9ea(uniquename, incrementvalue) {
  assert(function_ab32c21fadcfccfa(), "<dev string:x24>");
  assert(isDefined(self.progresstrackers[uniquename]), "<dev string:x108>");
  self.progresstrackers[uniquename] progress_tracker::incrementcurrentprogress(incrementvalue);
}

function function_b1f5209537075d76(uniquename, decrementvalue) {
  assert(function_ab32c21fadcfccfa(), "<dev string:x24>");
  assert(isDefined(self.progresstrackers[uniquename]), "<dev string:x108>");
  self.progresstrackers[uniquename] progress_tracker::decrementcurrentprogress(decrementvalue);
}

function function_c47bfeecd65c7559(uniquename, progressvalue) {
  assert(function_ab32c21fadcfccfa(), "<dev string:x24>");
  assert(isDefined(self.progresstrackers[uniquename]), "<dev string:x108>");
  self.progresstrackers[uniquename] progress_tracker::setcurrentprogress(progressvalue);
}

function function_9b26069820498cb4(uniquename, finalvalue) {
  assert(function_ab32c21fadcfccfa(), "<dev string:x24>");
  assert(isDefined(self.progresstrackers[uniquename]), "<dev string:x108>");
  self.progresstrackers[uniquename] progress_tracker::setfinalvalue(finalvalue);
}