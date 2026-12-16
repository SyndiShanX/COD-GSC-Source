/**************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\queue.gsc
**************************************/

#using scripts\common\utility;

#namespace queue;

function function_a7a36bf76c580ef6(queue, ref, init_func, break_func, interrupt_func, finish_func, func_params, priority, duration, break_notify) {
  item = spawnStruct();
  item.ref = ref ?? "default";
  item.init_func = init_func;
  item.break_func = break_func;
  item.interrupt_func = interrupt_func;
  item.finish_func = finish_func;
  item.func_params = func_params;
  item.priority = priority ?? 0;
  item.duration = duration;
  item.break_notify = break_notify;
  function_8b2f4edf07bdea0c(queue, item);
}

function function_8b2f4edf07bdea0c(queue, item) {
  if(!isDefined(self.priority_queues)) {
    self.priority_queues = [];
  }

  if(!isDefined(self.priority_queues[queue])) {
    self.priority_queues[queue] = spawnStruct();
  }

  if(!isDefined(item.ref)) {
    item.ref = "default";
  }

  if(!isDefined(item.priority)) {
    item.priority = 0;
  }

  if(!isDefined(self.priority_queues[queue].items) || self.priority_queues[queue].items.size == 0) {
    self.priority_queues[queue].items = [];
    self.priority_queues[queue].items[0] = item;
    thread function_afb8b8f6b62576b4(queue);
    return;
  }

  index = self.priority_queues[queue].items.size;
  ref_updated = 0;

  foreach(idx, data in self.priority_queues[queue].items) {
    if(item.ref != "default" && item.ref == data.ref) {
      if(idx == 0) {
        assert("<dev string:x24>" + item.ref + "<dev string:x2e>" + queue + "<dev string:x39>");
        return;
      }

      self.priority_queues[queue].items[idx] = item;
      ref_updated = 1;
      break;
    }

    if(!isDefined(index) && item.priority > data.priority) {
      index = idx;
    }
  }

  if(!ref_updated && isDefined(index)) {
    arrayinsert(self.priority_queues[queue].items, item, index);

    if(index == 0) {
      thread function_abbb397c1b064cae(queue, self.priority_queues[queue].items[1]);
    }
  }
}

function function_90225ac6019fa99f(queue, ref) {
  if(isDefined(self.priority_queues[queue])) {
    for(i = self.priority_queues[queue].items.size - 1; i >= 0; i--) {
      if(self.priority_queues[queue].items[i].ref == ref) {
        self.priority_queues[queue].items[i] = undefined;

        if(isint(i)) {
          function_cdc669dbc8ea2101(self.priority_queues[queue].items);
        }

        if(i == 0) {
          self notify(queue + "_removed");
        }
      }
    }
  }
}

function function_40774248f641fbfc(queue) {
  if(isDefined(self.priority_queues[queue])) {
    if(self.priority_queues[queue].items.size > 0) {
      self notify(queue + "_removed");
    }

    self.priority_queues[queue] = undefined;
  }
}

function private function_afb8b8f6b62576b4(queue) {
  self endon(#"death");
  self endon(#"entitydeleted");

  while(isDefined(self.priority_queues[queue]) && self.priority_queues[queue].items.size > 0) {
    item = self.priority_queues[queue].items[0];
    item.start_time = gettime();

    if(isDefined(item.break_func) && self[[item.break_func]](item.func_params, item.start_time, 1)) {
      self.priority_queues[queue].items[0] = undefined;
      function_cdc669dbc8ea2101(self.priority_queues[queue].items);
      continue;
    }

    if(isDefined(item.init_func)) {
      self thread[[item.init_func]](item.func_params, item.start_time, [queue + "_removed", queue + "_interrupted", queue + "_done"]);
    }

    if(isDefined(item.break_func)) {
      childthread function_44d29a4d81c29198(queue, item);
    }

    ret = undefined;

    if(isDefined(item.duration)) {
      if(isDefined(item.break_notify)) {
        ret = utility::waittill_any_timeout(item.duration, item.break_notify, queue + "_break", queue + "_removed", queue + "_interrupted");
      } else {
        ret = utility::waittill_any_timeout(item.duration, queue + "_break", queue + "_removed", queue + "_interrupted");
      }
    } else {
      ret = utility::waittill_any_return(queue + "_break", queue + "_removed", queue + "_interrupted", item.break_notify);
    }

    if(ret == "timeout" || ret == queue + "_break" || ret == item.break_notify) {
      function_e9a1eb347bcd781c(queue, item);
      continue;
    }

    if(ret == queue + "_removed") {
      function_abbb397c1b064cae(queue, item);
    }
  }
}

function private function_44d29a4d81c29198(queue, item) {
  self endon(queue + "_done");
  self endon(queue + "_removed");
  self endon(queue + "_interrupted");

  while(!self[[item.break_func]](item.func_params, item.start_time)) {
    waitframe();
  }

  self notify(queue + "_break");
}

function private function_abbb397c1b064cae(queue, item) {
  if(isDefined(item.interrupt_func)) {
    self thread[[item.interrupt_func]](item.func_params, item.start_time);
  }

  self notify(queue + "_interrupted");
}

function private function_e9a1eb347bcd781c(queue, item) {
  if(isDefined(item.finish_func)) {
    self thread[[item.finish_func]](item.func_params, item.start_time);
  }

  self notify(queue + "_done");
  self.priority_queues[queue].items[0] = undefined;
  function_cdc669dbc8ea2101(self.priority_queues[queue].items);
}