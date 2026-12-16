/*************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\utility\callback_group.gsc
*************************************************/

#namespace callback_group;

function callback_create() {
  group = spawnStruct();
  group.subscriptions = [];
  return group;
}

function callback_subscribe(callback, target) {
  assert(isDefined(callback), "<dev string:x24>");
  assert(isDefined(target), "<dev string:x3f>");

  foreach(sub in self.subscriptions) {
    if(sub.callback == callback) {
      if(sub.target == target) {
        if(sub.target == target) {
          assert("<dev string:x58>" + target + "<dev string:x61>");
        }
      }
    }
  }

  sub = spawnStruct();
  sub.target = target;
  sub.callback = callback;
  self.subscriptions = function_5713d46873b29625(self.subscriptions);
  self.subscriptions[self.subscriptions.size] = sub;
}

function callback_unsubscribe(callback, target) {
  assert(isDefined(callback), "<dev string:x24>");
  assert(isDefined(target), "<dev string:x3f>");

  foreach(index, sub in self.subscriptions) {
    if(sub.callback == callback) {
      if(sub.target == target) {
        self.subscriptions[index] = undefined;
        return;
      }
    }
  }

  assertmsg("<dev string:x58>" + target + "<dev string:x80>");
}

function callback_trigger(...) {
  foreach(index, sub in self.subscriptions) {
    if(!isDefined(sub.target)) {
      self.subscriptions[index] = undefined;
    }
  }

  subscriptions = self.subscriptions;

  foreach(sub in subscriptions) {
    sub.target[[sub.callback]](flat_args(vararg, varargcount));
  }
}

function callback_test() {
  function_188a2de20e957b7a();
  callback_test_parameters();
  function_9ee8e14e2e003228();
  function_c254853686fc7a2a();
}

function function_188a2de20e957b7a() {
  teststruct = spawnStruct();
  teststruct.num = 0;
  cba = callback_create();
  cba callback_subscribe(&function_5b05288b8f349765, teststruct);
  cba callback_trigger(1);
  assert(teststruct.num == 1, "<dev string:x9b>");
  cbb = callback_create();
  cbb callback_subscribe(&function_5b05288b8f349765, teststruct);
  cbb callback_trigger(1);
  assert(teststruct.num == 2, "<dev string:xc6>");
}

function callback_test_parameters() {
  teststruct = spawnStruct();
  teststruct.num = 0;
  cb = callback_create();
  cb callback_subscribe(&function_5b05288b8f349765, teststruct);
  cb callback_trigger(2);
  assert(teststruct.num == 2, "<dev string:xf1>");
}

function function_9ee8e14e2e003228() {
  teststruct = spawnStruct();
  teststruct.num = 0;
  cba = callback_create();
  cba callback_subscribe(&function_5b05288b8f349765, teststruct);
  cba callback_unsubscribe(&function_5b05288b8f349765, teststruct);
  cba callback_trigger(1);
  assert(teststruct.num == 0, "<dev string:x112>");
  var_3fed0f7831d4a2b6 = spawnStruct();
  var_3fed0f7831d4a2b6.num = 0;
  var_3fed0e7831d4a083 = spawnStruct();
  var_3fed0e7831d4a083.num = 0;
  var_3fed0d7831d49e50 = spawnStruct();
  var_3fed0d7831d49e50.num = 0;
  cbb = callback_create();
  cbb callback_subscribe(&function_5b05288b8f349765, var_3fed0f7831d4a2b6);
  cbb callback_subscribe(&function_5b05288b8f349765, var_3fed0e7831d4a083);
  cbb callback_unsubscribe(&function_5b05288b8f349765, var_3fed0f7831d4a2b6);
  cbb callback_subscribe(&function_5b05288b8f349765, var_3fed0d7831d49e50);
  cbb callback_trigger(1);
  assert(var_3fed0f7831d4a2b6.num == 0, "<dev string:x133>");
  assert(var_3fed0e7831d4a083.num == 1, "<dev string:x133>");
  assert(var_3fed0d7831d49e50.num == 1, "<dev string:x17c>");
}

function function_c254853686fc7a2a() {
  testent = spawn("<dev string:x1c5>", (0, 0, 0));
  level.var_bb6c2ddc1020d7b1 = 0;
  cb = callback_create();
  cb callback_subscribe(&function_2d7fcdafdd3c3d0e, testent);
  testent delete();
  cb callback_trigger(1);
  assert(level.var_bb6c2ddc1020d7b1 == 0, "<dev string:x1d3>");
  level.var_bb6c2ddc1020d7b1 = undefined;
}

function function_5b05288b8f349765(increment) {
  self.num += increment;
}

function function_2d7fcdafdd3c3d0e(increment) {
  level.var_bb6c2ddc1020d7b1 += increment;
}

# /