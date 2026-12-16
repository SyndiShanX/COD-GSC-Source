/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_60a074124cbc61f1.gsc
**********************************************/

#namespace bounding_overwatch;

function getfunction(funcid) {
  switch (funcid) {
    case #"hash_dab0d83df51da4d":
      return &onuserinit;
    case #"hash_722d767fd6d40f56":
      return &onuserterminate;
    case #"hash_a05c4b59049a1b76":
      return &holdcurrentground;
    case #"hash_b7e113799080c8":
      return &requestadvanceontarget;
    case #"hash_713dc5b1c250d91c":
      return &coveringfire;
    case #"hash_a3836dc7307ecb50":
      return &coveringfirecleanup;
  }

  assertmsg("<dev string:x24>" + funcid);
}

function onuserinit(interactionid) {}

function onuserterminate(interactionid) {}

function requestadvanceontarget(statename, params) {
  self function_cedf61b0dfaffb1e();
}

function holdcurrentground(statename, params) {
  if(params[0]) {
    self.var_35542af41640c932 = 1;
    return;
  }

  self.var_35542af41640c932 = 0;
}

function coveringfire(statename, params) {
  self.maxfaceenemydistcache = self.maxfaceenemydist;
  self.maxfaceenemydist = 2048;
  self.balwayscoverexposed = 1;
  self.providecoveringfire = 1;
  self.bulletsinclip = weaponclipsize(self.weapon);
  self.shootstyleoverride = "full";
}

function coveringfirecleanup(statename, params) {
  self.maxfaceenemydist = self.maxfaceenemydistcache;
  self.maxfaceenemydistcache = undefined;
  self.balwayscoverexposed = 0;
  self.providecoveringfire = 0;
  self.shootstyleoverride = undefined;
}