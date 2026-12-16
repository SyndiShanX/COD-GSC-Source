/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3ee737e622a49ddb.gsc
**********************************************/

#using script_31b7946079cd804f;
#using script_467dfbfe670c1b03;
#using scripts\common\devgui;
#using scripts\common\scriptable;
#using scripts\common\system;
#using scripts\common\utility;

#namespace destructible;

function private autoexec __init__system__() {
  system::register(#"destructibles", undefined, &function_7cf8dacb278a2665, &function_b6be002ded91274c);
}

function function_7cf8dacb278a2665() {
  if(!function_8ed7ab3cd6ad7a0c()) {
    return;
  }

  level.destructibles = {
    #groups: [], #instances: [], #data: {}
  };
  namespace_d523d87f2dbbb310::init();
  namespace_e1b4cd4c36c42c38::init();
  scriptable::scriptable_addnotifycallback("destructible_register", &function_a69b4dc2071ef66a);
}

function private function_8ed7ab3cd6ad7a0c() {
  var_6fc961f720aab3b2 = getactivemapinfobundle();
  return var_6fc961f720aab3b2.var_c32976879a1599cd ?? 0;
}

function private function_a69b4dc2071ef66a(instance, note, param, var_64ffacba090c91be) {
  if(is_registered(instance)) {
    return;
  }

  instance.var_711ded5f47cb3781 = {
    #var_157122fd854d543d: [], #actions: []
  };

  if(!isDefined(level.destructibles.instances[instance.type])) {
    level.destructibles.instances[instance.type] = [];
  }

  level.destructibles.instances[instance.type][level.destructibles.instances[instance.type].size] = instance;
}

function private is_registered(instance) {
  return isDefined(level.destructibles.instances[instance.type]) && arraycontains(level.destructibles.instances[instance.type], instance);
}

function function_b6be002ded91274c() {
  if(!function_8ed7ab3cd6ad7a0c()) {
    return;
  }

  utility::flag_wait("scriptables_ready");
  level.destructibles.data = getactivemapinfobundle().destructibles;

  foreach(var_3535a79296e2661f in level.destructibles.data) {
    if(!isDefined(var_3535a79296e2661f.destructibles) || var_3535a79296e2661f.destructibles.size == 0) {
      assertmsg("<dev string:x24>");
      continue;
    }

    thread function_1f07fb9541786459(var_3535a79296e2661f);
  }

  utility::flag_set("destructibles_ready");

  function_3fb403c6a6712f17();
}

function private function_1f07fb9541786459(var_3535a79296e2661f) {
  instances = [];
  group = [];

  foreach(destructible in var_3535a79296e2661f.destructibles) {
    instances = arraycombine(instances, function_a6a7be5792dac66d(destructible.scriptable));
    group[group.size] = destructible.scriptable;
  }

  if(!isDefined(instances) || instances.size == 0) {
    return;
  }

  level.destructibles.groups[level.destructibles.groups.size] = group;
  var_1d889a48d1b26017 = utility::callsharedfunc(#"zombie", #"hash_2f99f14e1392a3ab") ?? randomint(10);
  instances = utility::function_40662075b6c8798c(instances, var_1d889a48d1b26017);
  var_36e50632ba7178c2 = int(floor(instances.size * var_3535a79296e2661f.spawnpercent / 100));
  params = {
    #events: var_3535a79296e2661f.events, #var_157122fd854d543d: var_3535a79296e2661f.var_157122fd854d543d
  };

  foreach(instance in instances) {
    instance hide();
  }

  if(isDefined(var_3535a79296e2661f.var_f98dec94bc83a384)) {
    level waittill(var_3535a79296e2661f.var_f98dec94bc83a384);
  }

  foreach(instance in instances) {
    if(var_36e50632ba7178c2 <= 0) {
      break;
    }

    instance function_57c6f67724f460ec(params);
    waitframe();
    instance spawn();
    var_36e50632ba7178c2--;
  }

  foreach(destructible in group) {
    utility::flag_set(destructible + "_destructible_ready");
  }
}

function function_919f39b38db04950(scriptable) {
  var_b6af40eef3f33fe2 = undefined;

  foreach(var_3535a79296e2661f in level.destructibles.data) {
    if(isDefined(var_3535a79296e2661f.destructibles)) {
      foreach(var_b7d1b7e9a31db8f6 in var_3535a79296e2661f.destructibles) {
        if(var_b7d1b7e9a31db8f6.scriptable == scriptable.type) {
          var_b6af40eef3f33fe2 = var_3535a79296e2661f;
          break;
        }
      }
    }
  }

  if(!var_b6af40eef3f33fe2) {
    return;
  }

  params = {
    #events: var_b6af40eef3f33fe2.events, #var_157122fd854d543d: var_b6af40eef3f33fe2.var_157122fd854d543d
  };
  scriptable function_57c6f67724f460ec(params);
}

function function_a6a7be5792dac66d(var_e7292e4932b2deea) {
  return level.destructibles.instances[var_e7292e4932b2deea];
}

function function_c28a5f35d1a84d43(var_e7292e4932b2deea) {
  instances = [];

  foreach(group in level.destructibles.groups) {
    if(arraycontains(group, var_e7292e4932b2deea)) {
      foreach(entry in group) {
        instances = arraycombine(instances, function_a6a7be5792dac66d(entry));
      }
    }
  }

  instances = arrayremoveduplicates(instances);
  return instances;
}

function private function_57c6f67724f460ec(params) {
  foreach(event in params.events) {
    var_7069f3bfe522bd8e = event.variant_object.eventid;

    foreach(entry in event.variant_object.actions) {
      var_cc3f73473d1c4ac0 = entry.variant_object.var_15b639a8d36ef305;
      action = namespace_d523d87f2dbbb310::function_ac2ba61b9f601475(var_cc3f73473d1c4ac0);
      action.params = entry.variant_object.params;
      function_12e4a9779677a8b8(var_7069f3bfe522bd8e, action);
    }

    foreach(entry in event.variant_object.var_157122fd854d543d) {
      var_d16f553f23eba27c = entry.variant_object.var_753e308c292c6b31;
      behavior = namespace_e1b4cd4c36c42c38::function_4ea6d5faaaf596a9(var_d16f553f23eba27c);
      behavior.params = entry.variant_object.params;
      function_b1685a64e37894dc(var_7069f3bfe522bd8e, behavior);
    }
  }

  set_enabled();
}

function function_12e4a9779677a8b8(var_7069f3bfe522bd8e, action) {
  if(!isDefined(self.var_711ded5f47cb3781.actions[var_7069f3bfe522bd8e])) {
    self.var_711ded5f47cb3781.actions[var_7069f3bfe522bd8e] = [];
  }

  self.var_711ded5f47cb3781.actions[var_7069f3bfe522bd8e][self.var_711ded5f47cb3781.actions[var_7069f3bfe522bd8e].size] = action;
  function_e196f9a62cb15c8c(var_7069f3bfe522bd8e);
}

function private function_e196f9a62cb15c8c(var_7069f3bfe522bd8e) {
  if(!isDefined(level.scriptable_notify_callback_funcs[var_7069f3bfe522bd8e])) {
    scriptable::scriptable_addnotifycallback(var_7069f3bfe522bd8e, &function_f3a8bc9f1e692e50);
  }
}

function private function_f3a8bc9f1e692e50(instance, var_7069f3bfe522bd8e, param, var_64ffacba090c91be) {
  instance function_26a4fa20f946c901(var_7069f3bfe522bd8e);

  if(isDefined(self.var_711ded5f47cb3781.var_d07ac647e538bd03)) {
    instance function_e08905ebd80755a(self.var_711ded5f47cb3781.var_d07ac647e538bd03);
  }

  instance thread function_b8adb91be8e4e98d(var_7069f3bfe522bd8e);
  instance.var_711ded5f47cb3781.var_d07ac647e538bd03 = var_7069f3bfe522bd8e;
}

function private function_26a4fa20f946c901(var_7069f3bfe522bd8e) {
  foreach(action in self.var_711ded5f47cb3781.actions[var_7069f3bfe522bd8e]) {
    self thread[[action.execute]](action.params);
  }
}

function private function_b1685a64e37894dc(var_7069f3bfe522bd8e, behavior) {
  if(!isDefined(self.var_711ded5f47cb3781.var_157122fd854d543d[var_7069f3bfe522bd8e])) {
    self.var_711ded5f47cb3781.var_157122fd854d543d[var_7069f3bfe522bd8e] = [];
  }

  self.var_711ded5f47cb3781.var_157122fd854d543d[var_7069f3bfe522bd8e][self.var_711ded5f47cb3781.var_157122fd854d543d[var_7069f3bfe522bd8e].size] = behavior;
  function_e196f9a62cb15c8c(var_7069f3bfe522bd8e);
}

function private function_b8adb91be8e4e98d(var_7069f3bfe522bd8e) {
  level endon(#"game_ended");
  self endon(var_7069f3bfe522bd8e + "_stop");

  foreach(behavior in self.var_711ded5f47cb3781.var_157122fd854d543d[var_7069f3bfe522bd8e]) {
    self childthread[[behavior.execute]](behavior.params);
  }
}

function private function_e08905ebd80755a(var_7069f3bfe522bd8e) {
  foreach(behavior in self.var_711ded5f47cb3781.var_157122fd854d543d[var_7069f3bfe522bd8e]) {
    self notify(var_7069f3bfe522bd8e + "_stop");

    if(isDefined(behavior.stop)) {
      self thread[[behavior.stop]]();
    }
  }
}

function function_cd514c3fde86c821(var_7069f3bfe522bd8e, action) {
  foreach(entry in self.var_711ded5f47cb3781.actions[var_7069f3bfe522bd8e]) {
    if(entry.execute == action.execute) {
      self.var_711ded5f47cb3781.actions[var_7069f3bfe522bd8e] = arrayremove(self.var_711ded5f47cb3781.actions[var_7069f3bfe522bd8e], entry);
    }
  }
}

function private set_enabled() {
  self.enabled = 1;
}

function private is_enabled() {
  return self.enabled;
}

function function_ab266a9164f6c8f6(b_hide = 1) {
  foreach(entry in level.destructibles.instances) {
    foreach(instance in entry) {
      if(!instance is_enabled()) {
        continue;
      }

      if(b_hide) {
        instance setscriptablepartstate("body", "hidden");
        continue;
      }

      instance function_6d2c05b17cf09cc9();
    }
  }
}

function function_21cb832e0190a7a0(var_e7292e4932b2deea) {
  utility::flag_wait(var_e7292e4932b2deea + "_destructible_ready");
}

function is_destroyed() {
  return self getscriptablepartstate("body") == "destruction" || self getscriptablepartstate("body") == "destroyed";
}

function function_31ba46fce3c9ee93() {
  return self getscriptablepartstate("body") == "hidden";
}

function destroy() {
  self setscriptablepartstate("body", "destruction");
}

function spawn() {
  self setscriptablepartstate("body", "spawn");
}

function hide() {
  self setscriptablepartstate("body", "hidden");
}

function function_6d2c05b17cf09cc9() {
  self setscriptablepartstate("body", "healthy");
}

function private function_3fb403c6a6712f17() {
  var_b2a7d725ad98a7f7 = level.destructibles.data;

  for(i = 0; i < var_b2a7d725ad98a7f7.size; i++) {
    var_3535a79296e2661f = var_b2a7d725ad98a7f7[i];
    name = isDefined(var_3535a79296e2661f.groupid) ? getxhashsourcename(var_3535a79296e2661f.groupid) : var_3535a79296e2661f.destructibles[0].scriptable;
    devgui::function_9082edeb5db93280("<dev string:x73>" + name + "<dev string:x88>");
    devgui::function_cd4e263c1f3018ae("<dev string:x8a>", "<dev string:x93>" + "<dev string:x9c>" + i, &function_5fd23496b9d5ea89, 0);
    devgui::function_cd4e263c1f3018ae("<dev string:x9e>", "<dev string:xb9>" + "<dev string:x9c>" + i + "<dev string:x9c>" + var_3535a79296e2661f.spawnpercent, &function_ec9b238e4c871e33, 0);
    devgui::function_cd4e263c1f3018ae("<dev string:xc8>", "<dev string:xb9>" + "<dev string:x9c>" + i + "<dev string:x9c>" + "<dev string:xdc>", &function_ec9b238e4c871e33, 0);
    devgui::function_cd4e263c1f3018ae("<dev string:xe0>", "<dev string:xb9>" + "<dev string:x9c>" + i + "<dev string:x9c>" + "<dev string:xf3>", &function_ec9b238e4c871e33, 0);
    devgui::function_cd4e263c1f3018ae("<dev string:xf6>", "<dev string:xb9>" + "<dev string:x9c>" + i + "<dev string:x9c>" + "<dev string:x109>", &function_ec9b238e4c871e33, 0);
    devgui::function_cd4e263c1f3018ae("<dev string:x10c>", "<dev string:xb9>" + "<dev string:x9c>" + i + "<dev string:x9c>" + "<dev string:x11f>", &function_ec9b238e4c871e33, 0);
    devgui::function_cd4e263c1f3018ae("<dev string:x122>", "<dev string:xb9>" + "<dev string:x9c>" + i + "<dev string:x9c>" + "<dev string:x134>", &function_ec9b238e4c871e33, 0);
    devgui::function_77df7fe7dd273e10();
  }
}

function private function_5fd23496b9d5ea89(params) {
  id = int(params[0]);
  var_3535a79296e2661f = level.destructibles.data[id];
  thread function_1f07fb9541786459(var_3535a79296e2661f);
}

function private function_ec9b238e4c871e33(params) {
  id = int(params[0]);
  var_2a675a93b055954f = int(params[1]);
  var_3535a79296e2661f = level.destructibles.data[id];
  var_3535a79296e2661f.spawnpercent = var_2a675a93b055954f;
}

# /