/*****************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ae_utility.gsc
*****************************************/

#namespace ae_utility;

function private function_1ed5797f0c5d2d2f() {
  if(isDefined(level.var_3065ba48bd1dbc8b)) {
    return;
  }

  if(game[#"levelcache"].var_3065ba48bd1dbc8b) {
    level.var_3065ba48bd1dbc8b = game[#"levelcache"].var_3065ba48bd1dbc8b;
    level.var_50a5e0fcbd8dd0cd = game[#"levelcache"].var_50a5e0fcbd8dd0cd;
    level.var_7fc60b1844c1bd02 = game[#"levelcache"].var_7fc60b1844c1bd02;
    level.var_3fa050bba2b354f3 = game[#"levelcache"].var_3fa050bba2b354f3;
    level.var_6711a0b7fbe2f709 = game[#"levelcache"].var_6711a0b7fbe2f709;
    level.var_f6fe8b5140cfc6c8 = game[#"levelcache"].var_f6fe8b5140cfc6c8;
    level.var_4e24a9bb3702a598 = game[#"levelcache"].var_4e24a9bb3702a598;
    level.var_d2392dd52d6cfe8a = game[#"levelcache"].var_d2392dd52d6cfe8a;
    return;
  }

  level.var_3065ba48bd1dbc8b = [];
  level.var_50a5e0fcbd8dd0cd = [];
  level.var_7fc60b1844c1bd02 = [];
  level.var_3fa050bba2b354f3 = [];
  level.var_6711a0b7fbe2f709 = [];
  level.var_f6fe8b5140cfc6c8 = [];
  level.var_4e24a9bb3702a598 = [];
  level.var_d2392dd52d6cfe8a = [];

  if(getdvarint(@ "hash_e6afce2cf5cf7515", 0) == 1) {
    return;
  }

  if(getdvarint(@ "hash_742caa13b3c2e685") == 1) {
    return;
  }

  projectscriptbundle = getprojectscriptbundle();
  var_f81b14df18e3047c = getscriptbundle(hashcat(%"hash_1fa266a862bf9762", projectscriptbundle.aeeventlist));
  var_cf8292de50088e35 = getscriptbundle(hashcat(%"hash_65c0e77ca29a053d", projectscriptbundle.var_260ed6883cd7e5d5));

  assetmissing = 0;

  if(!isDefined(var_f81b14df18e3047c)) {
    println("<dev string:x24>" + projectscriptbundle.aeeventlist);
    assetmissing = 1;
  }

  if(!isDefined(var_cf8292de50088e35)) {
    println("<dev string:x4e>" + projectscriptbundle.var_260ed6883cd7e5d5);
    assetmissing = 1;
  }

  if(assetmissing) {
    return;
  }

  eventlist = var_f81b14df18e3047c.eventlist;
  enumlist = var_cf8292de50088e35.enumlist;

  for(i = 0; i < eventlist.size; i++) {
    if(!isDefined(eventlist[i].event)) {
      println("<dev string:x77>" + i + "<dev string:xa4>");
      continue;
    }

    var_afe7faece24c4e0c = getscriptbundle(hashcat(%"hash_6dd4e4d4a6505f3a", eventlist[i].event));

    if(!isDefined(var_afe7faece24c4e0c)) {
      println("<dev string:xa6>" + projectscriptbundle.aeeventlist + "<dev string:xda>" + eventlist[i].event);
      continue;
    }

    if(var_afe7faece24c4e0c.source == "server") {
      level.var_3065ba48bd1dbc8b[var_afe7faece24c4e0c.sharedname] = string(var_afe7faece24c4e0c.id);
      level.var_50a5e0fcbd8dd0cd[var_afe7faece24c4e0c.sharedname] = [];
      eventkeys = var_afe7faece24c4e0c.keys;

      for(j = 0; j < eventkeys.size; j++) {
        if(eventkeys[j] && isDefined(eventkeys[j].key)) {
          var_6958348e4a9434b5 = getscriptbundle(hashcat(%"hash_683f777d2122709b", eventkeys[j].key));

          if(!isDefined(var_6958348e4a9434b5)) {
            continue;
          }

          var_5d9034986afa6b29 = var_6958348e4a9434b5.sharedname;
          level.var_50a5e0fcbd8dd0cd[var_afe7faece24c4e0c.sharedname][level.var_50a5e0fcbd8dd0cd[var_afe7faece24c4e0c.sharedname].size] = var_5d9034986afa6b29;

          if(var_6958348e4a9434b5.var_26f5fdf765e0a506 && !isDefined(level.var_3fa050bba2b354f3[var_5d9034986afa6b29])) {
            level.var_3fa050bba2b354f3[var_5d9034986afa6b29] = var_6958348e4a9434b5.id;
          }

          if(!isDefined(level.var_7fc60b1844c1bd02[var_5d9034986afa6b29])) {
            level.var_7fc60b1844c1bd02[var_5d9034986afa6b29] = var_6958348e4a9434b5.id;
          }

          if(isDefined(var_6958348e4a9434b5.bitfield) && var_6958348e4a9434b5.bitfield.size > 0) {
            level.var_6711a0b7fbe2f709[var_5d9034986afa6b29] = [];

            for(k = 0; k < var_6958348e4a9434b5.bitfield.size; k++) {
              bitname = var_6958348e4a9434b5.bitfield[k].sharedname;
              level.var_6711a0b7fbe2f709[var_5d9034986afa6b29][bitname] = var_6958348e4a9434b5.bitfield[k].bitindex;
            }
          }
        }
      }
    }
  }

  for(i = 0; i < enumlist.size; i++) {
    if(!isDefined(enumlist[i].enum)) {
      println("<dev string:xdd>" + i + "<dev string:xa4>");
      continue;
    }

    var_e539c5be360a79d7 = getscriptbundle(hashcat(%"hash_56154d39395feb69", enumlist[i].enum));

    if(!isDefined(var_e539c5be360a79d7)) {
      println("<dev string:x108>" + projectscriptbundle.var_260ed6883cd7e5d5 + "<dev string:xda>" + enumlist[i].enum);
      continue;
    }

    level.var_f6fe8b5140cfc6c8[var_e539c5be360a79d7.sharedname] = [];
    elements = var_e539c5be360a79d7.elements;

    for(j = 0; j < elements.size; j++) {
      element = elements[j];
      var_eab13db16a8462bc = element.sharedname;
      level.var_f6fe8b5140cfc6c8[var_e539c5be360a79d7.sharedname][var_eab13db16a8462bc] = element.id;
    }
  }

  if(!isDefined(game[#"levelcache"])) {
    game[#"levelcache"] = {};
  }

  game[#"levelcache"].var_3065ba48bd1dbc8b = level.var_3065ba48bd1dbc8b;
  game[#"levelcache"].var_50a5e0fcbd8dd0cd = level.var_50a5e0fcbd8dd0cd;
  game[#"levelcache"].var_7fc60b1844c1bd02 = level.var_7fc60b1844c1bd02;
  game[#"levelcache"].var_3fa050bba2b354f3 = level.var_3fa050bba2b354f3;
  game[#"levelcache"].var_6711a0b7fbe2f709 = level.var_6711a0b7fbe2f709;
  game[#"levelcache"].var_f6fe8b5140cfc6c8 = level.var_f6fe8b5140cfc6c8;
  game[#"levelcache"].var_4e24a9bb3702a598 = level.var_4e24a9bb3702a598;
  game[#"levelcache"].var_d2392dd52d6cfe8a = level.var_d2392dd52d6cfe8a;
}

function private function_553cd04c1d393940(keyname) {
  assert(isxhash(keyname));

  if(!isDefined(level.var_3065ba48bd1dbc8b)) {
    function_1ed5797f0c5d2d2f();
  }

  var_7237854e3be197ca = level.var_7fc60b1844c1bd02[keyname];

  if(isDefined(var_7237854e3be197ca)) {
    return var_7237854e3be197ca;
  }

  println("<dev string:x13b>" + getxhashsourcename(keyname));
}

function private function_ab91ea3a06e49191(eventname) {
  assert(isxhash(eventname));
  var_7237854e3be197ca = level.var_50a5e0fcbd8dd0cd[eventname];

  if(isDefined(var_7237854e3be197ca)) {
    return var_7237854e3be197ca;
  }

  println("<dev string:x15e>" + getxhashsourcename(eventname));
}

function function_4b9f0ca95497e0c8(eventname, keyname) {
  assert(isxhash(eventname));
  assert(isxhash(keyname));
  var_7237854e3be197ca = level.var_d2392dd52d6cfe8a[eventname][keyname];

  if(isDefined(var_7237854e3be197ca)) {
    return var_7237854e3be197ca;
  }

  if(!isDefined(level.var_d2392dd52d6cfe8a[eventname])) {
    level.var_d2392dd52d6cfe8a[eventname] = [];
  }

  var_410eef9d06f03c3f = function_ab91ea3a06e49191(eventname);
  level.var_d2392dd52d6cfe8a[eventname][keyname] = isDefined(var_410eef9d06f03c3f) && arraycontains(var_410eef9d06f03c3f, keyname);
  return level.var_d2392dd52d6cfe8a[eventname][keyname];
}

function function_8645a430dc4bffb9(eventname) {
  var_7237854e3be197ca = level.var_3065ba48bd1dbc8b[eventname];

  if(isDefined(var_7237854e3be197ca)) {
    return var_7237854e3be197ca;
  }

  if(!isDefined(level.var_3065ba48bd1dbc8b)) {
    function_1ed5797f0c5d2d2f();
  }

  var_7237854e3be197ca = level.var_3065ba48bd1dbc8b[eventname];

  if(isDefined(var_7237854e3be197ca)) {
    return var_7237854e3be197ca;
  }

  assert(isxhash(eventname));
  println("<dev string:x15e>" + getxhashsourcename(eventname));
}

function function_70b8bc68f3d8031e(eventname, keyname) {
  var_7237854e3be197ca = level.var_4e24a9bb3702a598[eventname][keyname];

  if(isDefined(var_7237854e3be197ca)) {
    return var_7237854e3be197ca;
  }

  if(!isDefined(level.var_3065ba48bd1dbc8b)) {
    function_1ed5797f0c5d2d2f();
  }

  var_7237854e3be197ca = level.var_4e24a9bb3702a598[eventname][keyname];

  if(isDefined(var_7237854e3be197ca)) {
    return var_7237854e3be197ca;
  }

  assert(isxhash(eventname));
  assert(isxhash(keyname));
  keyid = 65535;

  if(function_4b9f0ca95497e0c8(eventname, keyname)) {
    if(!isDefined(level.var_4e24a9bb3702a598[eventname])) {
      level.var_4e24a9bb3702a598[eventname] = [];
    }

    keyid = function_553cd04c1d393940(keyname) ?? keyid;
    level.var_4e24a9bb3702a598[eventname][keyname] = keyid;
  } else {
    assertmsg("<dev string:x183>" + getxhashsourcename(keyname) + "<dev string:x195>" + getxhashsourcename(eventname));
    println("<dev string:x183>" + getxhashsourcename(keyname) + "<dev string:x195>" + getxhashsourcename(eventname));
  }

  return keyid;
}

function function_85018ebf5b896513(keyname) {
  var_7237854e3be197ca = level.var_3fa050bba2b354f3[keyname];

  if(isDefined(var_7237854e3be197ca)) {
    return var_7237854e3be197ca;
  }

  if(!isDefined(level.var_3065ba48bd1dbc8b)) {
    function_1ed5797f0c5d2d2f();
  }

  var_7237854e3be197ca = level.var_3fa050bba2b354f3[keyname];

  if(isDefined(var_7237854e3be197ca)) {
    return var_7237854e3be197ca;
  }

  assert(isxhash(keyname));
  keyid = 65535;
  assertmsg("<dev string:x183>" + getxhashsourcename(keyname) + "<dev string:x1ad>");
  println("<dev string:x183>" + getxhashsourcename(keyname) + "<dev string:x1ad>");
  return keyid;
}

function function_2d1565a236387b2(keyname, bitname) {
  var_7237854e3be197ca = level.var_6711a0b7fbe2f709[keyname][bitname];

  if(isDefined(var_7237854e3be197ca)) {
    return var_7237854e3be197ca;
  }

  if(!isDefined(level.var_3065ba48bd1dbc8b)) {
    function_1ed5797f0c5d2d2f();
  }

  var_7237854e3be197ca = level.var_6711a0b7fbe2f709[keyname][bitname];

  if(isDefined(var_7237854e3be197ca)) {
    return var_7237854e3be197ca;
  }

  assert(isxhash(keyname));
  assert(isxhash(bitname));

  if(!isDefined(level.var_6711a0b7fbe2f709[keyname])) {
    println("<dev string:x183>" + getxhashsourcename(keyname) + "<dev string:x1cd>");
    return;
  }

  if(!isDefined(level.var_6711a0b7fbe2f709[keyname][bitname])) {
    println("<dev string:x1e0>" + getxhashsourcename(bitname) + "<dev string:x1f2>" + getxhashsourcename(keyname));
  }
}

function function_545a7a23289934e6(keyname, bitname) {
  if(isDefined(level.var_6711a0b7fbe2f709[keyname][bitname])) {
    return true;
  }

  if(!isDefined(level.var_3065ba48bd1dbc8b)) {
    function_1ed5797f0c5d2d2f();
  }

  return isDefined(level.var_6711a0b7fbe2f709[keyname][bitname]);
}

function function_a05c01f371158a1b(eventparams, eventname, keyname, value) {
  assert(isxhash(eventname));
  assert(isxhash(keyname));
  keyid = function_70b8bc68f3d8031e(eventname, keyname);

  if(isDefined(keyid)) {
    eventparams[keyid] = int(value);
  } else {
    println("<dev string:x208>" + getxhashsourcename(keyname) + "<dev string:x221>" + value + "<dev string:x224>" + getxhashsourcename(eventname));
  }

  return eventparams;
}

function function_14b0b5e8696534b6(var_c5d93394aa7c38a8, elementname) {
  assert(isxhash(var_c5d93394aa7c38a8));
  assert(isxhash(elementname));

  if(!isDefined(level.var_3065ba48bd1dbc8b)) {
    function_1ed5797f0c5d2d2f();
  }

  var_7237854e3be197ca = level.var_f6fe8b5140cfc6c8[var_c5d93394aa7c38a8][elementname];

  if(isDefined(var_7237854e3be197ca)) {
    return var_7237854e3be197ca;
  }

  if(!isDefined(level.var_f6fe8b5140cfc6c8[var_c5d93394aa7c38a8])) {
    println("<dev string:x233>" + getxhashsourcename(var_c5d93394aa7c38a8));
    return;
  }

  if(!isDefined(level.var_f6fe8b5140cfc6c8[var_c5d93394aa7c38a8][elementname])) {
    println("<dev string:x24e>" + getxhashsourcename(elementname) + "<dev string:x261>" + getxhashsourcename(var_c5d93394aa7c38a8));
  }
}

function function_357622cc2d8da787(stringref) {
  if(isxhash(stringref)) {
    var_55bf42a502a2faad = function_14b0b5e8696534b6(#"stringref", stringref);
  } else {
    var_55bf42a502a2faad = function_14b0b5e8696534b6(#"stringref", hashcat(#"hash_d13ae7e55732168f", stringref));
  }

  if(!isDefined(var_55bf42a502a2faad)) {
    println("<dev string:x27f>" + stringref + "<dev string:x29f>");
  }

  return var_55bf42a502a2faad;
}