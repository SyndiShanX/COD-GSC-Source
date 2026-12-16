/*************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\utility\vision_utility.gsc
*************************************************/

#namespace vision_utility;

function function_89d3efe42060754c(visionset, transitionduration) {
  assert(isDefined(visionset) || visionset == "<dev string:x24>", "<dev string:x25>");

  if(!isDefined(transitionduration)) {
    transitionduration = 0;
  }

  if(!isDefined(self.activevisionsetlist)) {
    self.activevisionsetlist = [];
  }

  if(!isDefined(self.activevisionsetlist[visionset])) {
    self.activevisionsetlist[visionset] = 1;
  } else {
    self.activevisionsetlist[visionset]++;
  }

  if(self.activevisionsetlist[visionset] == 1) {
    thread function_5a9a06a6f2231968(visionset, transitionduration);
  }
}

function function_6cb9d8e0202ee81(visionset, removeduration) {
  if(!isDefined(self.activevisionsetlist)) {
    return;
  }

  if(!isDefined(self.activevisionsetlist[visionset])) {
    return;
  }

  self.activevisionsetlist[visionset]--;

  if(self.activevisionsetlist[visionset] == 0) {
    var_8ea03e48c409079c = [];

    foreach(visionindex, visionsetcount in self.activevisionsetlist) {
      if(visionindex == visionset) {
        continue;
      }

      var_8ea03e48c409079c[visionindex] = visionsetcount;
    }

    self.activevisionsetlist = var_8ea03e48c409079c;
    thread function_ea4bc08a07ed926a(removeduration);
  }
}

function function_a2c4d6028bb5fee5() {
  thread function_5a9a06a6f2231968("", 0);

  if(isDefined(self.activevisionsetlist)) {
    self.activevisionsetlist = undefined;
  }
}

function function_8c803017baaad028(visionset) {
  if(!isDefined(self.activevisionsetlist[visionset])) {
    return false;
  }

  if(self.activevisionsetlist[visionset] > 0) {
    return true;
  }

  return false;
}

function private function_ea4bc08a07ed926a(removeduration) {
  self endon(#"disconnect");
  level endon(#"game_ended");
  dur = 0;

  if(isDefined(removeduration)) {
    dur = removeduration;
  }

  thread function_5a9a06a6f2231968("", dur);

  if(dur > 0) {
    wait dur;
    waitframe();
  }

  foreach(visionindex, visionsetcount in self.activevisionsetlist) {
    thread function_5a9a06a6f2231968(visionindex, dur);
    waitframe();
  }
}

function private function_5a9a06a6f2231968(visionset, transitionduration) {
  self endon(#"disconnect");
  level endon(#"game_ended");

  while(self.var_db3ef35c4e515b9b) {
    waitframe();
  }

  self.var_db3ef35c4e515b9b = 1;
  self visionsetnakedforplayer(visionset, transitionduration);

  if(transitionduration > 0) {
    wait transitionduration;
  }

  waitframe();
  self.var_db3ef35c4e515b9b = undefined;
}