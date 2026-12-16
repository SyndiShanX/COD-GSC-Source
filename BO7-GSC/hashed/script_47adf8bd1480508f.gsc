/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_47adf8bd1480508f.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace namespace_f4fcad9821c97e01;

function autoexec register_init() {
  level.var_3eb8011b836083fd = &function_aef2def8f7046473;
}

function private function_aef2def8f7046473() {
  if(level.stattracking.trackmedals) {
    assert(isDefined(level.matchmakingmatch));
    var_c0dfee01127f621f = level.matchmakingmatch && !level.var_29b966035bd23252;

    if(getdvarint(@ "hash_23eb92996796872a", 0) > 0) {
      var_c0dfee01127f621f = 0;
    }

    if(getdvarint(@ "hash_365f7748df86baf8", 0) > 0) {
      var_c0dfee01127f621f = 1;
    }

    if(var_c0dfee01127f621f) {
      callback::add(#"medal_earned", &function_7d88485805caf42a);
    }
  }

  level.var_3eb8011b836083fd = undefined;
}

function private function_7d88485805caf42a(params) {
  medalref = params.ref;
  var_9a28881cd69ccb5f = level.var_9a28881cd69ccb5f;
  function_d490e7e1bc366ccc(var_9a28881cd69ccb5f, medalref);

  if(level.stattracking.var_6394c01057d24a26) {
    function_31de867947994800(var_9a28881cd69ccb5f, medalref);
  }
}

function private function_d490e7e1bc366ccc(var_6f9b00680ed002d8, medalref) {
  var_f3c55e9bea0be416 = level.stattracking.var_f3c55e9bea0be416;

  if(!isDefined(var_f3c55e9bea0be416)) {
    assertmsg("<dev string:x24>");
    return;
  }

  if(!self hasplayerdata()) {
    return;
  }

  medalcount = self getplayerdata(var_6f9b00680ed002d8, var_f3c55e9bea0be416, medalref);

  if(!isDefined(medalcount)) {
    return;
  }

  if(medalcount == 0) {
    level callback::callback(#"hash_6c71d319dc089c27", {
      #player: self, #event: #"hash_26b81ca74d58f961"});
  }

  medalcount++;
  self setplayerdata(var_6f9b00680ed002d8, var_f3c55e9bea0be416, medalref, medalcount);
}

function private function_31de867947994800(var_6f9b00680ed002d8, medalref) {
  var_79f09af54cddaee3 = level.stattracking.var_4fbc851a942d911a;

  if(!isDefined(var_79f09af54cddaee3)) {
    assertmsg("<dev string:x76>");
    return;
  }

  var_ee126dd0c5181179 = self getplayerdata(var_6f9b00680ed002d8, var_79f09af54cddaee3, medalref);

  if(isstring(var_ee126dd0c5181179)) {
    var_ee126dd0c5181179 = int(var_ee126dd0c5181179);
  }

  if(!isDefined(var_ee126dd0c5181179)) {
    return;
  }

  var_8fe69aace5682b98 = getsystemtime();

  if(var_8fe69aace5682b98 > var_ee126dd0c5181179) {
    self setplayerdata(var_6f9b00680ed002d8, var_79f09af54cddaee3, medalref, var_8fe69aace5682b98);
  }
}