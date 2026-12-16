/******************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\linked_list.gsc
******************************************/

#namespace linked_list;

function createstruct_linkedlist() {
  linkedlist = spawnStruct();
  linkedlist function_9908785e958dc8a6();
  return linkedlist;
}

function function_9908785e958dc8a6() {
  var_1c5feb02cc3efe03 = self;
  assert(isstruct(var_1c5feb02cc3efe03), "<dev string:x24>");
  assert(!islinkedlist(var_1c5feb02cc3efe03), "<dev string:x61>");
  var_1c5feb02cc3efe03.startnode = undefined;
  var_1c5feb02cc3efe03.endnode = undefined;
  var_1c5feb02cc3efe03.nodecount = 0;

  level.listid = level.listid ?? 0;
  var_1c5feb02cc3efe03.var_232df2e3f4018786 = level.listid;
  level.listid += 1;
}

function function_b7f0ddd6cba5ef53() {
  assert(islinkedlist(self), "<dev string:xad>");
  linkedlist = self;

  for(currentnode = linkedlist.startnode; isDefined(currentnode); currentnode = nextnode) {
    nextnode = currentnode.nextnode;
    currentnode.prevnode = undefined;
    currentnode.nextnode = undefined;
  }

  linkedlist.startnode = undefined;
  linkedlist.endnode = undefined;

  if(linkedlist function_4d16757981e669f4()) {
    function_b8044fdd64444e57("<dev string:x108>");
    linkedlist function_d4adc16795851750();
  }
}

function islinkedlist(possiblelinkedlist) {
  return isstruct(possiblelinkedlist) && isDefined(possiblelinkedlist.var_232df2e3f4018786);
}

function function_9a198293a7d40cf5() {
  node = spawnStruct();
  node.nextnode = undefined;
  node.prevnode = undefined;
  return node;
}

function addnode(newnode) {
  linkedlist = self;

  assert(islinkedlist(linkedlist), "<dev string:xad>");
  assert(!isDefined(newnode.var_456c8dcee90ec96));
  assert(!isDefined(newnode.prev));
  assert(!isDefined(newnode.next));
  newnode.var_456c8dcee90ec96 = linkedlist.var_232df2e3f4018786;

  if(linkedlist.nodecount == 0) {
    linkedlist.startnode = newnode;
    linkedlist.endnode = newnode;
  } else {
    linkedlist.endnode.nextnode = newnode;
    newnode.prevnode = linkedlist.endnode;
    linkedlist.endnode = newnode;
  }

  linkedlist.nodecount += 1;

  if(linkedlist function_4d16757981e669f4()) {
    function_b8044fdd64444e57("<dev string:x11e>");
    linkedlist function_d4adc16795851750();
  }

  return newnode;
}

function addnodestart(newnode) {
  linkedlist = self;

  assert(islinkedlist(linkedlist), "<dev string:xad>");
  assert(!isDefined(newnode.var_456c8dcee90ec96));
  assert(!isDefined(newnode.prev));
  assert(!isDefined(newnode.next));
  newnode.var_456c8dcee90ec96 = linkedlist.var_232df2e3f4018786;

  if(linkedlist.nodecount == 0) {
    linkedlist.startnode = newnode;
    linkedlist.endnode = newnode;
  } else {
    newnode.nextnode = linkedlist.startnode;
    linkedlist.startnode.prevnode = newnode;
    linkedlist.startnode = newnode;
  }

  linkedlist.nodecount += 1;

  if(linkedlist function_4d16757981e669f4()) {
    function_b8044fdd64444e57("<dev string:x129>");
    linkedlist function_d4adc16795851750();
  }

  return newnode;
}

function addnodeafter(newnode, afterthisnode) {
  linkedlist = self;

  assert(islinkedlist(linkedlist), "<dev string:xad>");
  assert(!isDefined(newnode.var_456c8dcee90ec96));
  assert(!isDefined(newnode.prev));
  assert(!isDefined(newnode.next));
  assert(isDefined(afterthisnode.var_456c8dcee90ec96));
  assert(afterthisnode.var_456c8dcee90ec96 == linkedlist.var_232df2e3f4018786);
  newnode.var_456c8dcee90ec96 = linkedlist.var_232df2e3f4018786;

  newnode.nextnode = afterthisnode.nextnode;
  newnode.prevnode = afterthisnode;
  afterthisnode.nextnode = newnode;

  if(isDefined(newnode.nextnode)) {
    newnode.nextnode.prevnode = newnode;
  }

  linkedlist.nodecount += 1;

  if(linkedlist function_4d16757981e669f4()) {
    function_b8044fdd64444e57("<dev string:x13a>");
    linkedlist function_d4adc16795851750();
  }

  return newnode;
}

function addnodebefore(newnode, beforethisnode) {
  linkedlist = self;

  assert(islinkedlist(linkedlist), "<dev string:xad>");
  assert(!isDefined(newnode.var_456c8dcee90ec96));
  assert(!isDefined(newnode.prev));
  assert(!isDefined(newnode.next));
  assert(isDefined(beforethisnode.var_456c8dcee90ec96));
  assert(beforethisnode.var_456c8dcee90ec96 == linkedlist.var_232df2e3f4018786);
  newnode.var_456c8dcee90ec96 = linkedlist.var_232df2e3f4018786;

  newnode.nextnode = beforethisnode;
  newnode.prevnode = beforethisnode.prevnode;

  if(isDefined(newnode.prevnode)) {
    newnode.prevnode.nextnode = newnode;
  }

  linkedlist.nodecount += 1;

  if(linkedlist function_4d16757981e669f4()) {
    function_b8044fdd64444e57("<dev string:x14b>");
    linkedlist function_d4adc16795851750();
  }

  return newnode;
}

function removenode(nodetoremove) {
  linkedlist = self;

  assert(islinkedlist(linkedlist), "<dev string:xad>");
  assert(isDefined(nodetoremove.var_456c8dcee90ec96));
  assert(nodetoremove.var_456c8dcee90ec96 == linkedlist.var_232df2e3f4018786);

  if(!isDefined(nodetoremove.prevnode)) {
    linkedlist.startnode = nodetoremove.nextnode;

    if(isDefined(linkedlist.startnode)) {
      linkedlist.startnode.prevnode = undefined;
    } else {
      linkedlist.endnode = undefined;
    }
  } else if(!isDefined(nodetoremove.nextnode)) {
    linkedlist.endnode = nodetoremove.prevnode;
    nodetoremove.prevnode.nextnode = undefined;
  } else {
    nodetoremove.prevnode.nextnode = nodetoremove.nextnode;
    nodetoremove.nextnode.prevnode = nodetoremove.prevnode;
  }

  nodetoremove.nextnode = undefined;
  nodetoremove.prevnode = undefined;

  nodetoremove.var_456c8dcee90ec96 = undefined;

  linkedlist.nodecount = max(linkedlist.nodecount - 1, 0);

  if(linkedlist function_4d16757981e669f4()) {
    function_b8044fdd64444e57("<dev string:x15d>");
    linkedlist function_d4adc16795851750();
  }
}

function removestartnode() {
  linkedlist = self;

  assert(islinkedlist(linkedlist), "<dev string:xad>");
  assert(isDefined(linkedlist.startnode.var_456c8dcee90ec96));
  assert(linkedlist.startnode.var_456c8dcee90ec96 == linkedlist.var_232df2e3f4018786);

  if(isDefined(linkedlist.startnode) && linkedlist.nodecount > 1) {
    linkedlist.startnode = linkedlist.startnode.nextnode;
    linkedlist.startnode.prevnode = undefined;
  } else {
    linkedlist.startnode = undefined;
    linkedlist.endnode = undefined;
  }

  linkedlist.nodecount = max(linkedlist.nodecount - 1, 0);

  if(linkedlist function_4d16757981e669f4()) {
    function_b8044fdd64444e57("<dev string:x15d>");
    linkedlist function_d4adc16795851750();
  }
}

function removeendnode() {
  linkedlist = self;

  assert(islinkedlist(linkedlist), "<dev string:xad>");
  assert(isDefined(linkedlist.endnode.var_456c8dcee90ec96));
  assert(linkedlist.endnode.var_456c8dcee90ec96 == linkedlist.var_232df2e3f4018786);

  if(isDefined(linkedlist.endnode) && linkedlist.nodecount > 1) {
    linkedlist.endnode = linkedlist.endnode.prevnode;
    linkedlist.endnode.nextnode = undefined;
  } else {
    linkedlist.startnode = undefined;
    linkedlist.endnode = undefined;
  }

  linkedlist.nodecount = max(linkedlist.nodecount - 1, 0);

  if(linkedlist function_4d16757981e669f4()) {
    function_b8044fdd64444e57("<dev string:x15d>");
    linkedlist function_d4adc16795851750();
  }
}

function movenodetostart(nodetomove) {
  linkedlist = self;

  assert(islinkedlist(linkedlist), "<dev string:xad>");
  assert(isDefined(nodetomove.var_456c8dcee90ec96));
  assert(nodetomove.var_456c8dcee90ec96 == linkedlist.var_232df2e3f4018786);

  if(linkedlist.startnode == nodetomove) {
    return;
  }

  linkedlist removenode(nodetomove);
  linkedlist addnodestart(nodetomove);

  if(linkedlist function_4d16757981e669f4()) {
    function_b8044fdd64444e57("<dev string:x16a>");
    linkedlist function_d4adc16795851750();
  }
}

function getsize() {
  linkedlist = self;
  assert(islinkedlist(linkedlist), "<dev string:xad>");
  return linkedlist.nodecount;
}

function getstartnode() {
  linkedlist = self;

  assert(islinkedlist(linkedlist), "<dev string:xad>");
  assert(isDefined(linkedlist.startnode.var_456c8dcee90ec96));
  assert(linkedlist.startnode.var_456c8dcee90ec96 == linkedlist.var_232df2e3f4018786);

  return linkedlist.startnode;
}

function getendnode() {
  linkedlist = self;

  assert(islinkedlist(linkedlist), "<dev string:xad>");
  assert(isDefined(linkedlist.endnode.var_456c8dcee90ec96));
  assert(linkedlist.endnode.var_456c8dcee90ec96 == linkedlist.var_232df2e3f4018786);

  return linkedlist.endnode;
}

function function_fa55b91e30114fe7() {
  assert(isDefined(self.var_456c8dcee90ec96));
  return self.nextnode;
}

function function_5ec5bf0e96ca6f2e() {
  while(getsize() > 0) {
    removeendnode();
  }
}

function function_8dc8c452d8c0d5bd() {}

function function_6bebcbe8164797b5(var_975ef523dfba96fb) {
  debuglinkedlist = createstruct_linkedlist();
  debuglinkedlist function_9c89bbdf0877adac(var_975ef523dfba96fb);
  return debuglinkedlist;
}

function function_9c89bbdf0877adac(var_975ef523dfba96fb) {
  assert(islinkedlist(self), "<dev string:xad>");
  debuglinkedlist = self;
  debuglinkedlist.var_d2af92eb129017e7 = 1;
  debuglinkedlist.var_975ef523dfba96fb = var_975ef523dfba96fb;
}

function printlinkedlist(var_975ef523dfba96fb) {
  assert(islinkedlist(self), "<dev string:xad>");
  linkedlist = self;
  nodecount = 1;
  nodereference = linkedlist.startnode;
  function_b8044fdd64444e57("<dev string:x18e>");

  function_b8044fdd64444e57("<dev string:x1ac>" + linkedlist.var_232df2e3f4018786);

  function_b8044fdd64444e57("<dev string:x1b6>" + linkedlist getsize());

  if(linkedlist.startnode) {
    function_b8044fdd64444e57("<dev string:x1c2>");
    [[var_975ef523dfba96fb]](linkedlist.startnode);
  } else {
    function_b8044fdd64444e57("<dev string:x1cf>");
  }

  if(linkedlist.endnode) {
    function_b8044fdd64444e57("<dev string:x1e6>");
    [[var_975ef523dfba96fb]](linkedlist.endnode);
  } else {
    function_b8044fdd64444e57("<dev string:x1f1>");
  }

  while(isDefined(nodereference)) {
    function_b8044fdd64444e57("<dev string:x206>" + nodecount + "<dev string:x219>");
    [[var_975ef523dfba96fb]](nodereference);
    nodereference = nodereference.nextnode;
    nodecount++;
  }

  function_b8044fdd64444e57("<dev string:x21c>");
}

function private function_d4adc16795851750() {
  assert(islinkedlist(self), "<dev string:xad>");
  debuglinkedlist = self;
  printlinkedlist(debuglinkedlist.var_975ef523dfba96fb);
}

function private function_4d16757981e669f4() {
  assert(islinkedlist(self), "<dev string:xad>");
  linkedlist = self;
  return istrue(linkedlist.var_d2af92eb129017e7);
}

function private function_4d100b31849123dd() {
  return "<dev string:x238>";
}

function private function_b8044fdd64444e57(var_ec97aea8c57cd6ca) {
  iprintln(function_4d100b31849123dd() + var_ec97aea8c57cd6ca);
}

# /