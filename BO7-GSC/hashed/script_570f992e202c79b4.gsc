/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_570f992e202c79b4.gsc
**********************************************/

#using scripts\common\linked_list;

#namespace namespace_4d597cbac7f48986;

function function_57d71970ad2eab25(cachesize) {
  assert(cachesize > 0, "<dev string:x24>");
  var_458c0d30de34938f = spawnStruct();
  var_458c0d30de34938f.cachesize = cachesize;
  var_458c0d30de34938f.var_dd8b1141a1e516d3 = linked_list::createstruct_linkedlist();
  var_458c0d30de34938f.datamap = [];
  var_458c0d30de34938f.var_f43722fe557294cf = 1;
  return var_458c0d30de34938f;
}

function function_f43722fe557294cf(var_8d3df9b53a3abd70) {
  return isstruct(var_8d3df9b53a3abd70) && var_8d3df9b53a3abd70.var_f43722fe557294cf == 1;
}

function addtocache(datakey, datacontents) {
  assert(function_f43722fe557294cf(self), "<dev string:x51>");
  var_458c0d30de34938f = self;

  if(isDefined(var_458c0d30de34938f.datamap[datakey])) {
    linkedlistnode = var_458c0d30de34938f.datamap[datakey];
    var_458c0d30de34938f.var_dd8b1141a1e516d3 linked_list::movenodetostart(linkedlistnode);
    return;
  }

  linkedlistnode = linked_list::function_9a198293a7d40cf5();
  linkedlistnode.contents = datacontents;
  linkedlistnode.datakey = datakey;
  var_458c0d30de34938f.datamap[datakey] = linkedlistnode;
  var_458c0d30de34938f.var_dd8b1141a1e516d3 linked_list::addnodestart(linkedlistnode);

  if(var_458c0d30de34938f function_4d16757981e669f4()) {
    function_251e8cb807aea1b9("<dev string:xa2>" + datakey + "<dev string:xcf>");
  }

  if(var_458c0d30de34938f.var_dd8b1141a1e516d3 linked_list::getsize() > var_458c0d30de34938f.cachesize) {
    var_eba42617ae8aba56 = var_458c0d30de34938f.var_dd8b1141a1e516d3 linked_list::getendnode();
    var_458c0d30de34938f removefromcache(var_eba42617ae8aba56.datakey);

    if(var_458c0d30de34938f function_4d16757981e669f4()) {
      function_251e8cb807aea1b9("<dev string:xd1>" + var_458c0d30de34938f.cachesize + "<dev string:xfb>" + datakey + "<dev string:x123>" + var_eba42617ae8aba56.datakey + "<dev string:x150>");
    }
  }
}

function removefromcache(datakey) {
  assert(function_f43722fe557294cf(self), "<dev string:x51>");
  var_458c0d30de34938f = self;

  if(isDefined(var_458c0d30de34938f.datamap[datakey])) {
    linkedlistnode = var_458c0d30de34938f.datamap[datakey];
    var_458c0d30de34938f.var_dd8b1141a1e516d3 linked_list::removenode(linkedlistnode);
    linkedlistnode.contents = undefined;
    var_458c0d30de34938f.datamap[datakey] = undefined;
  }
}

function function_5c0524b11019fac5(datakey) {
  assert(function_f43722fe557294cf(self), "<dev string:x51>");
  var_458c0d30de34938f = self;

  if(isDefined(var_458c0d30de34938f.datamap[datakey])) {
    linkedlistnode = var_458c0d30de34938f.datamap[datakey];
    var_458c0d30de34938f.var_dd8b1141a1e516d3 linked_list::movenodetostart(linkedlistnode);
    return linkedlistnode.contents;
  }
}

function function_641ea609de23cf1f() {}

function function_b76b98ba581008cd() {
  var_bb8eb3b4eb117c14 = function_57d71970ad2eab25();
  var_bb8eb3b4eb117c14 function_f06e1066c157cc84();
  return var_bb8eb3b4eb117c14;
}

function function_f06e1066c157cc84(var_4ad65b54acfaefa1) {
  assert(function_f43722fe557294cf(self), "<dev string:x51>");
  var_bb8eb3b4eb117c14 = self;
  var_bb8eb3b4eb117c14.var_d2af92eb129017e7 = 1;

  if(var_4ad65b54acfaefa1) {
    var_bb8eb3b4eb117c14.var_dd8b1141a1e516d3 linked_list::function_9c89bbdf0877adac(&function_4a6956680d941e07);
  }
}

function private function_4d16757981e669f4() {
  assert(function_f43722fe557294cf(self), "<dev string:x161>");
  var_458c0d30de34938f = self;
  return istrue(var_458c0d30de34938f.var_d2af92eb129017e7);
}

function private function_4a6956680d941e07(nodereference) {
  function_251e8cb807aea1b9("<dev string:x1bc>" + nodereference.datakey);
}

function private function_be995d408c090a9d() {
  return "<dev string:x1c7>";
}

function private function_251e8cb807aea1b9(var_ec97aea8c57cd6ca) {
  iprintln(function_be995d408c090a9d() + var_ec97aea8c57cd6ca);
}

# /