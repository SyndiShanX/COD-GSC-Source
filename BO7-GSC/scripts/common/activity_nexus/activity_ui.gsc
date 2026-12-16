/*********************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\activity_nexus\activity_ui.gsc
*********************************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using scripts\common\omnvar_utility;

#namespace namespace_87e88436420476a;

function function_14f2860d96cf2c0f(players) {
  if(!players) {
    players = self.playerparticipants;
  }

  foreach(player in players) {
    function_ebdfc6d4c5e71e5f(player);
  }
}

function private function_ebdfc6d4c5e71e5f(player) {
  var_7c698b8c97c7c92c = self.var_7c698b8c97c7c92c ?? [];

  foreach(var_becab4b3dbe49e57 in var_7c698b8c97c7c92c) {
    storedomnvarvalue = activity_instance_common::function_cbd9eccae7248167(self, var_becab4b3dbe49e57);
    player omnvar_utility::setcachedclientomnvar(var_becab4b3dbe49e57, storedomnvarvalue);
  }
}

function function_9b636510b59558bf(players) {
  if(!players) {
    players = self.playerparticipants;
  }

  foreach(player in players) {
    thread function_dc29190b90001ec1(player);
  }
}

function private function_dc29190b90001ec1(player) {
  var_7c698b8c97c7c92c = self.var_7c698b8c97c7c92c ?? [];

  foreach(var_becab4b3dbe49e57 in var_7c698b8c97c7c92c) {
    var_765c01d406239902 = activity_instance_common::function_36c2913457195db6(self, var_becab4b3dbe49e57);

    if(isDefined(var_765c01d406239902)) {
      player omnvar_utility::setcachedclientomnvar(var_becab4b3dbe49e57, var_765c01d406239902);
    }
  }
}