/***************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\max_heap.gsc
***************************************/

#namespace max_heap;

function push(ref_hash, element, priority) {
  assert(isDefined(ref_hash) && isDefined(element) && isDefined(priority));

  if(!isxhash(ref_hash)) {
    ref_hash = getxhash(ref_hash);
  }

  if(!isDefined(level.var_6c522f703e850850)) {
    level.var_6c522f703e850850 = [];
  }

  if(!isDefined(level.var_6c522f703e850850[ref_hash])) {
    var_427dba4daebcfcd4 = spawnStruct();
    var_427dba4daebcfcd4.heap = [];
    var_427dba4daebcfcd4.var_e9b69414ee60328a = 10000;
    level.var_6c522f703e850850[ref_hash] = var_427dba4daebcfcd4;
  }

  var_dbe5c1b81650c1d1 = 0;

  foreach(index, node in level.var_6c522f703e850850[ref_hash].heap) {
    if(node.element == element) {
      node.priority = priority;
      node.var_e9b69414ee60328a = level.var_6c522f703e850850[ref_hash].var_e9b69414ee60328a;
      heapify_up(ref_hash, index);
      var_dbe5c1b81650c1d1 = 1;
      break;
    }
  }

  if(!var_dbe5c1b81650c1d1) {
    node = spawnStruct();
    node.element = element;
    node.priority = priority;
    node.var_e9b69414ee60328a = level.var_6c522f703e850850[ref_hash].var_e9b69414ee60328a;

    if(!isDefined(level.var_6c522f703e850850[ref_hash].heap)) {
      level.var_6c522f703e850850[ref_hash].heap = [];
    }

    level.var_6c522f703e850850[ref_hash].heap[level.var_6c522f703e850850[ref_hash].heap.size] = node;
    heapify_up(ref_hash, level.var_6c522f703e850850[ref_hash].heap.size - 1);
  }

  level.var_6c522f703e850850[ref_hash].var_e9b69414ee60328a--;
}

function pop(ref_hash) {
  assert(isDefined(ref_hash));

  if(is_empty(ref_hash)) {
    assertmsg("<dev string:x24>" + ref_hash + "<dev string:x48>");
    return;
  }

  top_node = level.var_6c522f703e850850[ref_hash].heap[0];
  last_node = level.var_6c522f703e850850[ref_hash].heap[level.var_6c522f703e850850[ref_hash].heap.size - 1];
  level.var_6c522f703e850850[ref_hash].heap[0] = last_node;
  level.var_6c522f703e850850[ref_hash].heap[level.var_6c522f703e850850[ref_hash].heap.size - 1] = undefined;
  heapify_down(ref_hash, 0);
  return top_node.element;
}

function peek(ref_hash) {
  assert(isDefined(ref_hash));

  if(is_empty(ref_hash)) {
    assertmsg("<dev string:x24>" + ref_hash + "<dev string:x48>");
    return;
  }

  return level.var_6c522f703e850850[ref_hash].heap[0].element;
}

function is_empty(ref_hash) {
  assert(isDefined(ref_hash));

  if(isDefined(level.var_6c522f703e850850[ref_hash].heap)) {
    return (level.var_6c522f703e850850[ref_hash].heap.size == 0);
  }

  return true;
}

function private heapify_up(ref_hash, index) {
  assert(isDefined(ref_hash) && isDefined(index));

  if(index == 0) {
    return;
  }

  parent_index = int(index * 0.5);

  if(function_e4fcc5e1384c5582(level.var_6c522f703e850850[ref_hash].heap[index], level.var_6c522f703e850850[ref_hash].heap[parent_index])) {
    temp_node = level.var_6c522f703e850850[ref_hash].heap[index];
    level.var_6c522f703e850850[ref_hash].heap[index] = level.var_6c522f703e850850[ref_hash].heap[parent_index];
    level.var_6c522f703e850850[ref_hash].heap[parent_index] = temp_node;
    heapify_up(ref_hash, parent_index);
  }
}

function private heapify_down(ref_hash, index) {
  assert(isDefined(ref_hash) && isDefined(index));
  var_1783e9669e21e1eb = 2 * index + 1;
  var_ba0ebf4cda5a778a = 2 * index + 2;
  largest_index = index;

  if(var_1783e9669e21e1eb < level.var_6c522f703e850850[ref_hash].heap.size && function_e4fcc5e1384c5582(level.var_6c522f703e850850[ref_hash].heap[var_1783e9669e21e1eb], level.var_6c522f703e850850[ref_hash].heap[largest_index])) {
    largest_index = var_1783e9669e21e1eb;
  }

  if(var_ba0ebf4cda5a778a < level.var_6c522f703e850850[ref_hash].heap.size && function_e4fcc5e1384c5582(level.var_6c522f703e850850[ref_hash].heap[var_ba0ebf4cda5a778a], level.var_6c522f703e850850[ref_hash].heap[largest_index])) {
    largest_index = var_ba0ebf4cda5a778a;
  }

  if(largest_index != index) {
    temp_node = level.var_6c522f703e850850[ref_hash].heap[index];
    level.var_6c522f703e850850[ref_hash].heap[index] = level.var_6c522f703e850850[ref_hash].heap[largest_index];
    level.var_6c522f703e850850[ref_hash].heap[largest_index] = temp_node;
    heapify_down(ref_hash, largest_index);
  }
}

function private function_e4fcc5e1384c5582(var_acd6d9b9aabb9018, var_bdb08c45c77ca32e) {
  assert(isDefined(var_acd6d9b9aabb9018) && isDefined(var_bdb08c45c77ca32e));

  if(var_acd6d9b9aabb9018.priority != var_bdb08c45c77ca32e.priority) {
    return (var_acd6d9b9aabb9018.priority > var_bdb08c45c77ca32e.priority);
  }

  return var_acd6d9b9aabb9018.var_e9b69414ee60328a > var_bdb08c45c77ca32e.var_e9b69414ee60328a;
}