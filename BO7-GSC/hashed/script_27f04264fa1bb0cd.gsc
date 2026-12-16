/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_27f04264fa1bb0cd.gsc
**********************************************/

#using script_11083f13727030d8;
#using script_209f40b97ba0bbe7;
#using script_26449e17ccb5e71b;
#using script_380ce71bf263d28b;
#using script_5151aa1c43d055dc;
#using script_547ba35b29c2bc7f;
#using script_678806a161fee2b3;
#using script_764cab28b23ab290;
#using script_778531fe28c80026;
#using scripts\anim\dialogue;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\math;
#using scripts\common\scriptable;
#using scripts\common\scriptable_group;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\mp\loot\common_item;
#using scripts\mp\loot\common_item_ammo;

#namespace namespace_bf36a39c10a995db;

function private autoexec __init__system__() {
  system::register(#"hash_9d3ff2c6636edcdc", #"common_item_database", undefined, &init);
}

function init() {
  level endon(#"ztron_game_is_over");

  if(isDefined(level.ztron.itemdef)) {
    return;
  }

  if(!common_item::items_isenabled()) {
    return;
  }

  utility::flag_wait("common_items_init");
  level.ztron.itemdef = spawnStruct();
  level.ztron.itemdef.itemdata = [];
  level.ztron.itemdef.var_39d92a893cb894dd = [];
  level.ztron.itemdef.itemcallbacks = [];
  level.ztron.itemdef.spawneditems = [];
  level.ztron.itemdef.var_a6fb8def3d6b72e9 = 1;
  level.ztron.itemdef.uniqueid = 0;
  level thread function_8adc4846bf5c0c7d();
  var_e08c496c40abc85b = getscriptbundlenames(#"hash_10380aaf6202145");

  foreach(dataname in var_e08c496c40abc85b) {
    itemdata = getscriptbundle(dataname);

    if(isDefined(itemdata.itemspawnentry)) {
      level.ztron.itemdef.itemdata[itemdata.itemspawnentry] = itemdata;
      itemdata.var_fb5173a28bd7132d = getscriptbundle(itemdata.itemspawnentry);
    }

    if(itemdata.ref) {
      level.ztron.itemdef.var_39d92a893cb894dd[itemdata.ref] = itemdata;
    }
  }

  level.var_97db93a6b414090d = 1;
  level callback::add("scripted_item_used", &function_ce911f71cf00b85a);
  level callback::add("scripted_item_can_autouse", &function_2ceef8dac4e8ac3f);
  level callback::add(#"player_spawned", &onplayerspawned);
  level callback::add(#"player_disconnect", &onplayerdisconnect);
  common_item::function_84174b793b5fe9a7("generic", #"lootidfromitem", &function_4f0c0cd3a496e17a);
  scriptable::scriptable_adddamagedcallback(&function_b2fb825fb24a472f);
  level thread function_7d6c0168d1aa21f3();
  function_ec27cc3760663936();

  function_ac7ee3673d6e340d();
  thread function_fe7676e1e4514fdd();
  thread function_5f2503191e3b55ab();
}

function private function_4f0c0cd3a496e17a(item) {
  return false;
}

function function_ec27cc3760663936() {
  namespace_c6844df2197438db::function_4ac735395b173fe("ztron_pickup_default_despawn", "evt_ztron_pickup_default_despawn");
  namespace_c6844df2197438db::function_4ac735395b173fe("ztron_pickup_money_lp", "evt_ztron_pickup_money_lp", 1);
}

function function_513c39aa9a1e334c(itemtype) {
  switch (itemtype) {
    case #"weapon":
    case #"gem":
    case #"money":
      return;
    case #"chicken":
      return "ztron_pickup_chicken_despawn";
    default:
      return "ztron_pickup_default_despawn";
  }
}

function function_7d6c0168d1aa21f3() {
  level utility::flag_wait_all("ztron_system_start");
  level callback::remove(#"reload", &item_ammo::function_bfcdd6e7049ff664);
  level.ztron.var_c5f22b2665289fe = ["ztron_gem_blue", "ztron_gem_red", "ztron_gem_green", "ztron_gem_yellow", "ztron_gem_white"];
  level.ztron.var_3d47c37a446a0d92 = [];

  foreach(gem in level.ztron.var_c5f22b2665289fe) {
    level.ztron.var_3d47c37a446a0d92[gem] = function_71e133b37011bee6(gem);
  }

  level.ztron.var_7833ff35a7f394ec = function_71e133b37011bee6("ztron_gold_coin");

  foreach(itembundle in level.ztron.itemdef.itemdata) {
    category = itembundle.category;
    itemname = getscriptbundlefieldvalue(itembundle.itemspawnentry, #"ref");
    itembundle.name = itemname;
    itembundle.count = 0;
    itembundle.lasttime = 0;
    itembundle.lastround = 0;

    if(!isDefined(itembundle.cooldown)) {
      itembundle.cooldown = 0;
    }

    if(category == "" || category == "scripted") {
      itembundle.var_1def177995495b80 = 1;
      continue;
    }

    if(category == "treasure") {
      itembundle.var_1def177995495b80 = 2;
      continue;
    }

    if(category == "weapon") {
      itembundle.var_1def177995495b80 = 4;
      continue;
    }

    if(category == "special") {
      itembundle.var_1def177995495b80 = 8;
      continue;
    }

    assertmsg("<dev string:x24>");
  }

  level thread function_4357c89290efcc5f();
}

function function_4357c89290efcc5f() {
  level endon(#"ztron_game_is_over");

  while(true) {
    wait 1;

    if(namespace_609fd939f61b7ae1::function_4da200e9b8d58a3c() == 1) {
      if(utility::flag("ztron_round_over")) {
        continue;
      }
    } else if(namespace_609fd939f61b7ae1::function_4da200e9b8d58a3c() == 5) {
      if(!utility::flag("ztron_slayer_active")) {
        continue;
      }
    } else {
      continue;
    }

    foreach(item in level.ztron.itemdef.itemdata) {
      if(item.cooldown > 0) {
        item.cooldown -= 1;
      }
    }
  }
}

function function_5844a9c240f7dc8d(itemtype, var_e8f16b9dd5957931, func, note) {
  if(!isDefined(level.ztron.itemdef.itemcallbacks)) {
    return;
  }

  if(!isDefined(level.ztron.itemdef.itemcallbacks[itemtype])) {
    level.ztron.itemdef.itemcallbacks[itemtype] = [];
  }

  level.ztron.itemdef.itemcallbacks[itemtype][var_e8f16b9dd5957931] = func;

  if(isDefined(note)) {
    level.ztron.itemdef.itemcallbacks[itemtype]["note"] = note;
  }
}

function function_230d60331b07b7da(itemtype, var_e8f16b9dd5957931) {
  if(isDefined(level.ztron.itemdef.itemcallbacks[itemtype])) {
    return level.ztron.itemdef.itemcallbacks[itemtype][var_e8f16b9dd5957931];
  }
}

function function_af944a15bb37bdc9(bundlename, origin, offset = 0, spawnoptions = undefined, params = undefined, var_1b2f4c181924da43) {
  var_7c4d238796ccb176 = spawnStruct();
  var_7c4d238796ccb176.bundlename = bundlename;
  var_7c4d238796ccb176.origin = origin;
  var_7c4d238796ccb176.offset = offset;
  var_7c4d238796ccb176.spawnoptions = spawnoptions;
  var_7c4d238796ccb176.params = params;
  var_7c4d238796ccb176.var_1b2f4c181924da43 = var_1b2f4c181924da43;
  level.ztron.var_2a562830a4294dff[level.ztron.var_2a562830a4294dff.size] = var_7c4d238796ccb176;
}

function function_8adc4846bf5c0c7d() {
  self notify(#"hash_b030fff62d96687b");
  self endon(#"hash_b030fff62d96687b");
  level endon(#"ztron_game_is_over");

  if(!isDefined(level.ztron.var_2a562830a4294dff)) {
    level.ztron.var_2a562830a4294dff = [];
  }

  while(true) {
    waitframe();
    throttle = 5;
    dirty = 0;

    if(level.ztron.var_2a562830a4294dff.size > 0) {
      dirty = 1;

      for(i = 0; i < level.ztron.var_2a562830a4294dff.size; i++) {
        var_4505d9f9071a0077 = level.ztron.var_2a562830a4294dff[i];
        level.ztron.var_2a562830a4294dff[i] = undefined;
        item = spawnitem(var_4505d9f9071a0077.bundlename, var_4505d9f9071a0077.origin, var_4505d9f9071a0077.offset, var_4505d9f9071a0077.spawnoptions, var_4505d9f9071a0077.params);

        if(isDefined(var_4505d9f9071a0077.var_1b2f4c181924da43) && isDefined(item)) {
          level notify(var_4505d9f9071a0077.var_1b2f4c181924da43, {
            #entity: item
          });
        }

        throttle--;

        if(throttle <= 0) {
          break;
        }
      }
    }

    if(dirty) {
      level.ztron.var_2a562830a4294dff = function_5713d46873b29625(level.ztron.var_2a562830a4294dff);
    }
  }
}

function spawnitem(bundlename, origin, offset = 0, var_92c6a259d9d62b22 = undefined, var_c1fa5c1e922e62d6 = undefined) {
  profilestart();

  if(!isDefined(origin)) {
    profilestop();
    return;
  }

  if(offset > 0) {
    origin += (randomintrange(offset * -1, offset), randomintrange(offset * -1, offset), 0);
  }

  params = isDefined(var_c1fa5c1e922e62d6) ? structcopy(var_c1fa5c1e922e62d6) : spawnStruct();
  params = function_e40dc148ba189702(bundlename, params);

  if(params.var_ff5a71e9218aad85) {
    profilestop();
    return;
  }

  if(isDefined(params.var_6ad11e1ce5f9ee38)) {
    bundlename = params.var_6ad11e1ce5f9ee38;
  }

  spawnoptions = isDefined(var_92c6a259d9d62b22) ? structcopy(var_92c6a259d9d62b22) : common_item::function_bc5ff2958b71a708(origin);
  spawnoptions.var_18608bd8660b3a19 = 20;
  spawnoptions.overridelifetime = params.overridelifetime ?? undefined;
  spawnoptions.payload = params.payload ?? undefined;
  spawnoptions.var_8bb8a5f40b911466 = 1;
  spawnoptions.var_fd47e835523b473f = 1;
  spawnoptions.var_f35b5b18b029c493 = 0;

  if(!spawnoptions.var_8d4f327170228364) {
    spawnoptions.var_d72f168a0f299753 = 0;
    spawnoptions.var_d7522c8a0f500f6d = offset;
  }

  var_fb5173a28bd7132d = level.ztron.itemdef.itemdata[bundlename].var_fb5173a28bd7132d;
  linkedmodel = level.ztron.itemdef.itemdata[bundlename].linkedmodel;

  if(isDefined(linkedmodel)) {
    item = function_84bc48b0562d34c9(bundlename, var_fb5173a28bd7132d, linkedmodel, origin, params, spawnoptions);
  } else {
    item = common_item::function_61c2c0251e742ffd(bundlename, undefined, spawnoptions);
  }

  if(!isDefined(item)) {
    profilestop();
    return;
  }

  item.var_fb5173a28bd7132d = var_fb5173a28bd7132d;
  item.var_8593f17418a81b6e = bundlename;
  item.fromground = 1;
  item.disable_dragged = params.disable_dragged ?? !level.ztron.itemdef.itemdata[bundlename].var_f134d2709745a94d;

  if(isDefined(level.ztron.itemdef.itemdata[bundlename])) {
    if(!isDefined(level.ztron.itemdef.itemdata[bundlename].count)) {
      level.ztron.itemdef.itemdata[bundlename].count = 0;
    }

    level.ztron.itemdef.itemdata[bundlename].cooldown = level.ztron.var_293c4b94e80c822a * level.ztron.itemdef.itemdata[bundlename].cooldownduration;
    level.ztron.itemdef.itemdata[bundlename].count += 1;

    level.ztron.itemdef.itemdata[bundlename].var_da70ec7bd68f8687 = level.ztron.roundnumber;
    level.ztron.dev.var_9944015295c3734e++;
  } else {
    assertmsg("<dev string:x31>" + getxhashsourcename(bundlename));
  }

  type = getscriptbundlefieldvalue(bundlename, #"hash_19d96f2896a51b3");

  if(isDefined(level.ztron.itemdef.itemcallbacks[type]["note"])) {
    level notify(level.ztron.itemdef.itemcallbacks[type]["note"]);
  }

  level.ztron.itemdef.spawneditems[level.ztron.itemdef.spawneditems.size] = item;
  item thread function_c932de16a60e23c3();
  item.var_23cff82f60ba73e3 = function_513c39aa9a1e334c(type);

  if(isDefined(params.overridestate) && isDefined(item.type) && item isscriptableinstance() && item getscriptableparthasstate(item.type, params.overridestate)) {
    item setscriptablepartstate(item.type, params.overridestate);
  }

  var_2f3dcaf89d0aaf4c = params.playloopsound ?? 1;

  if(var_2f3dcaf89d0aaf4c && item isscriptableinstance() && item getscriptableparthasstate("loop_sound", "on")) {
    item setscriptablepartstate("loop_sound", "on");
  }

  lifetime = getscriptbundlefieldvalue(bundlename, #"lifetime") ?? 0;
  lifetime = params.overridelifetime ?? lifetime;

  if(lifetime > 0 && lifetime != 9999) {
    item thread function_6e31c5f4e9c2087a(lifetime);
  }

  var_8be5c44011deb95a = params.var_5325ac948384b241 ?? 1;

  if(var_8be5c44011deb95a) {
    var_7f897454143da7af = spawnoptions.var_8d4f327170228364 ? 0 : 0.5;
    item thread function_4057fcdcce3f0af6(var_7f897454143da7af);
  }

  item function_352c5b96756f19cf();

  if(isDefined(params.overrideangles) && !isDefined(item.linkedparent)) {
    item.angles = params.overrideangles;
  }

  if(params.shootable) {
    item function_28cb6f43232442f0();
  }

  spawnitemfunc = function_230d60331b07b7da(type, #"hash_1f119304435ec399");

  if(isDefined(spawnitemfunc)) {
    thread[[spawnitemfunc]](item, params);
  }

  namespace_9b1aa3bb57fcf203::debugmsg("<dev string:x49>" + getxhashsourcename(bundlename) + "<dev string:x59>" + origin + "<dev string:x5e>" + offset + "<dev string:x6c>" + lifetime);

  profilestop();
  return item;
}

function function_41854e96b8bf4a06(origin) {
  spawnoptions = common_item::function_65c7b093a7001815(origin);
  spawnoptions.var_8934e0ace9b7d996 = -180;
  spawnoptions.var_8958d2ace9e03584 = 180;
  spawnoptions.var_2321e933cbdf46d8 = 0;
  return spawnoptions;
}

function function_2626d0cc607fd5d8(itemlist, number, origin) {
  spawnoptions = function_41854e96b8bf4a06(origin);
  itemnames = common_item::function_e36125b8d87d8baf(itemlist, number);

  foreach(itemname in itemnames) {
    function_af944a15bb37bdc9(itemname, origin, 0, spawnoptions);
  }
}

function function_ab394596dd3619f2(bundlename, origin, numitems = 10, offset = 256, spawnoptions = undefined, params = undefined) {
  for(i = 0; i < numitems; i++) {
    function_af944a15bb37bdc9(bundlename, origin, offset, spawnoptions, params);
  }
}

function function_d3d82aa8c393b166(origin, numitems, offset = 256, spawnoptions = undefined, params = undefined, var_1b2f4c181924da43) {
  if(!isDefined(spawnoptions)) {
    spawnoptions = function_41854e96b8bf4a06(origin);
  }

  for(i = 0; i < numitems; i++) {
    function_af944a15bb37bdc9(level.ztron.var_7833ff35a7f394ec, origin, offset, spawnoptions, params);
  }
}

function function_e062f5021d53874e(origin, numitems, offset = 256, spawnoptions = undefined, params = undefined, var_1b2f4c181924da43) {
  if(!isDefined(spawnoptions)) {
    spawnoptions = function_41854e96b8bf4a06(origin);
  }

  itemnames = common_item::function_e36125b8d87d8baf(%"hash_6882c0fd2e272829", numitems);

  foreach(itemname in itemnames) {
    function_af944a15bb37bdc9(itemname, origin, offset, spawnoptions, params, var_1b2f4c181924da43);
  }
}

function function_d0a061baefd87906(origin, numitems, offset = 256, spawnoptions = undefined, params = undefined, var_1b2f4c181924da43) {
  if(!isDefined(params)) {
    params = spawnStruct();
  }

  if(!isDefined(params.launchforce)) {
    params.launchforce = (randomintrange(-10, 10), randomintrange(-10, 10), 100);
  }

  while(numitems) {
    itembundlename = level.ztron.var_3d47c37a446a0d92[utility::array_random(level.ztron.var_c5f22b2665289fe)];
    function_af944a15bb37bdc9(itembundlename, origin, offset, spawnoptions, params, var_1b2f4c181924da43);
    numitems--;
  }
}

function function_f3613b119900d057(type = "") {
  items = function_bc08820cbb09b093(type);

  if(isDefined(items)) {
    return items[0];
  }
}

function function_bc08820cbb09b093(type = "", number = 1) {
  if(type == "") {
    return common_item::function_e36125b8d87d8baf(%"hash_13af58a2d136ff8b", number);
  }

  if(type == #"weapon") {
    return common_item::function_e36125b8d87d8baf(%"itemspawnlist:ztron_item_weapon_spawnlist", number);
  }

  if(type == #"treasure") {
    return common_item::function_e36125b8d87d8baf(%"hash_6882c0fd2e272829", number);
  }

  if(type == #"egg") {
    return common_item::function_e36125b8d87d8baf(%"hash_627e1c98b2e8ad05", number);
  }

  if(type == #"golden_egg") {
    return common_item::function_e36125b8d87d8baf(%"hash_ee57ff307b404b", number);
  }
}

function function_44d7d2feb29ee403(name) {
  if(!isDefined(name)) {
    return;
  }

  foreach(item in level.ztron.itemdef.itemdata) {
    if(item.ref == name) {
      return item;
    }
  }
}

function function_8a02cd53a42c0649(itembundle) {
  if(!isDefined(itembundle)) {
    return;
  }

  if(isxhashasset(itembundle)) {
    itembundle = getscriptbundle(itembundle);
  }

  if(isDefined(itembundle.genericstring)) {
    return itembundle.genericstring;
  }

  var_f8d4a1d69c742914 = common_item::function_16e8c106491eeaca(itembundle);
  return getxhash(var_f8d4a1d69c742914);
}

function function_cae9dc396fa32b79(itembundlename) {
  itemdata = level.ztron.itemdef.itemdata[itembundlename];

  if(isDefined(itemdata)) {
    return itemdata.var_8b8dc2f3047eeb5c;
  }

  return 0;
}

function function_9924f41a0c1a4649(itembundlename) {
  itemdata = level.ztron.itemdef.itemdata[itembundlename];

  if(!isDefined(itemdata)) {
    assertmsg("<dev string:x7b>");
    return false;
  }

  if(itemdata.cooldownduration == 0) {
    return false;
  }

  return itemdata.cooldown > 0;
}

function function_87641838b6d07c(itembundlename, origin, type, var_fd012f67e870f7c5 = 0) {
  if(!isDefined(itembundlename)) {
    return false;
  }

  if(function_cae9dc396fa32b79(itembundlename) > level.ztron.roundnumber) {
    return false;
  }

  if(function_9924f41a0c1a4649(itembundlename) && !var_fd012f67e870f7c5) {
    return false;
  }

  if(isDefined(level.ztron.itemdef.itemcallbacks[type][#"canspawn"])) {
    params = spawnStruct();
    params.origin = origin;
    params.type = type;
    params.bundlename = itembundlename;

    if([[level.ztron.itemdef.itemcallbacks[type][#"canspawn"]]](params) == 0) {
      return false;
    }
  }

  return true;
}

function function_6dc56ae0eba06de1(itemdefname, forced = 0) {
  profilestart();

  if(!isDefined(level.ztron.var_ed1e78074e41d7dd)) {
    level.ztron.var_ed1e78074e41d7dd = [];
  }

  item = spawnStruct();
  item.itemdefname = itemdefname;
  item.forced = forced;
  level.ztron.var_ed1e78074e41d7dd[level.ztron.var_ed1e78074e41d7dd.size] = item;
  profilestop();
}

function function_998f2b10462afbf4(bundle) {
  bundlename = common_item::function_e044c3e813daec3a(bundle);
  return level.ztron.itemdef.itemdata[bundlename];
}

function function_2f7a695f25056625(item) {
  return isent(item) ? item.var_8593f17418a81b6e : common_item::function_33a2c00e46263d99(item);
}

function function_71e133b37011bee6(ref) {
  return level.ztron.itemdef.var_39d92a893cb894dd[ref].itemspawnentry;
}

function function_5f9b4e29dc93f4af(bundlename) {
  return level.ztron.itemdef.itemdata[bundlename];
}

function function_4b0636e7b2fc461f() {
  return level.ztron.itemdef.var_a6fb8def3d6b72e9;
}

function private function_84bc48b0562d34c9(bundlename, var_fb5173a28bd7132d, model, origin, params, spawnoptions) {
  if(!spawnoptions.var_23d3495c57d61bdf && isDefined(params.var_f87cdf3e2f326c56)) {
    origin += (0, 0, params.var_f87cdf3e2f326c56);
  }

  item = spawn("script_model", origin);

  if(isDefined(item)) {
    if(isDefined(params.scale)) {
      item setscale(params.scale);
      item.scale = params.scale;
    }

    item setModel(model);
    item.angles = (var_fb5173a28bd7132d.var_259a7b10279f7c55.x ?? 0, var_fb5173a28bd7132d.var_259a7b10279f7c55.y ?? 0, var_fb5173a28bd7132d.var_259a7b10279f7c55.z ?? 0);

    if(isDefined(var_fb5173a28bd7132d.dropsfx)) {
      playsoundatpos(item.origin, var_fb5173a28bd7132d.dropsfx);
    }
  }

  return item;
}

function private function_28cb6f43232442f0() {
  if(isent(self)) {
    self setCanDamage(1);
  }

  self.var_12ecf62ccc4f7b9e = 1;

  if(self getscriptableparthasstate("health", "shootable")) {
    self setscriptablepartstate("health", "shootable");
  }
}

function private function_b2fb825fb24a472f(einflictor, eattacker, instance, idamage, idflags, smeansofdeath, objweapon, vdir, vpoint, modelindex, partname) {
  if(!isPlayer(eattacker)) {
    return;
  }

  item = undefined;

  if(instance.var_12ecf62ccc4f7b9e) {
    item = instance;
  } else if(instance.entity.var_12ecf62ccc4f7b9e) {
    item = instance.entity;
  }

  if(item) {
    item thread function_5dce405b07e4f28c(eattacker);
  }
}

function private function_352c5b96756f19cf() {
  if(self.disable_dragged) {
    return;
  }

  weap_jetgun::function_50fafa4721732e7f(self);
}

function private function_59ff7bc8f83749c6() {
  self.disable_dragged = 1;
}

function private function_c932de16a60e23c3() {
  self waittill(#"death");
  level.ztron.itemdef.spawneditems = function_5713d46873b29625(level.ztron.itemdef.spawneditems);
}

function private function_ce911f71cf00b85a(params) {
  itemtype = params.bundle.genericstring;

  if(isDefined(itemtype)) {
    var_8f68bdf2157380d3 = function_230d60331b07b7da(itemtype, #"use");

    if(isDefined(var_8f68bdf2157380d3)) {
      thread[[var_8f68bdf2157380d3]](params);
    }
  }
}

function private onplayerspawned(params) {
  if(!isDefined(self.var_6f2c4e98502eac9b)) {
    self.var_6f2c4e98502eac9b = spawn("script_model", self.origin + (0, 0, 100));
    self.var_6f2c4e98502eac9b setModel("tag_origin");
    self.var_6f2c4e98502eac9b notsolid();
    self.var_6f2c4e98502eac9b linkTo(self);
    self.var_6f2c4e98502eac9b.var_324f47f53056948 = self;
  }
}

function private onplayerdisconnect(params) {
  if(isDefined(self.var_6f2c4e98502eac9b)) {
    self.var_6f2c4e98502eac9b delete();
    self.var_6f2c4e98502eac9b = undefined;
  }
}

function private function_2f427f1391ecb18b(player) {
  itemdata = level.ztron.itemdef.itemdata[self.var_8593f17418a81b6e];

  if(itemdata.score) {
    gems = itemdata.gems;

    if(isDefined(self.scale)) {
      gems *= self.scale;
    }

    itemtype = self.var_fb5173a28bd7132d.genericstring;
    player namespace_bb872699c4855b6e::function_150981da65fbf8d0(itemdata.score, gems, itemtype);

    if(itemdata.gems) {
      var_7940e00dcc006994 = 1;
      player thread namespace_5dacfe5e65973b06::function_9dbd11353321b474(undefined, var_7940e00dcc006994);
    }
  }

  if(itemdata.category != "treasure") {
    if(!isDefined(player.ztron.var_b995e42a01a691f9)) {
      player.ztron.var_b995e42a01a691f9 = 0;
    }

    player.ztron.var_b995e42a01a691f9 += 1;
    player stats::function_fe615555f60e88b9(player.ztron.var_b995e42a01a691f9);
  }
}

function private function_97ad3cdeaa446b75(player) {
  if(player.ztron.var_2360e803c32a15a7 == 0) {
    return;
  }

  itemdata = level.ztron.itemdef.itemdata[self.var_8593f17418a81b6e];

  if(itemdata.soundalias) {
    speaker = player.var_6f2c4e98502eac9b;
    itemtype = getscriptbundlefieldvalue(self.var_8593f17418a81b6e, #"hash_19d96f2896a51b3");

    if(isDefined(itemtype)) {
      var_8f68bdf2157380d3 = function_230d60331b07b7da(itemtype, #"hash_bf9815990d609ba5");

      if(isDefined(var_8f68bdf2157380d3)) {
        speaker = self[[var_8f68bdf2157380d3]](player);
      }
    }

    if(isDefined(speaker)) {
      speaker thread dialogue::say(itemdata.soundalias, 0, 0, 0);
    }
  }
}

function private function_2ceef8dac4e8ac3f(params) {
  itemtype = params.bundle.genericstring;

  if(isDefined(itemtype)) {
    var_8f68bdf2157380d3 = function_230d60331b07b7da(itemtype, #"hash_7e229a719d57bfe1");

    if(isDefined(var_8f68bdf2157380d3)) {
      return [[var_8f68bdf2157380d3]](params);
    }
  }

  return 1;
}

function private function_e40dc148ba189702(bundlename, params) {
  var_f3bd463519f09f1d = isDefined(bundlename);
  assert(var_f3bd463519f09f1d, "<dev string:x93>");

  if(!var_f3bd463519f09f1d) {
    params.var_ff5a71e9218aad85 = 1;
    return;
  }

  itemtype = getscriptbundlefieldvalue(bundlename, #"hash_19d96f2896a51b3");

  if(isDefined(itemtype)) {
    var_8f68bdf2157380d3 = function_230d60331b07b7da(itemtype, #"hash_3836c356bfe5bc30");

    if(isDefined(var_8f68bdf2157380d3)) {
      return [[var_8f68bdf2157380d3]](params);
    }
  }

  return params;
}

function private function_6e31c5f4e9c2087a(lifetime) {
  self endon(#"death");
  self.lifetime = lifetime;
  blinktime = 11;
  waittime = lifetime - blinktime;
  waittime = waittime >= 0 ? waittime : 0;
  wait waittime;
  function_f3a14f9ecec2787a("slow");
  blinktime -= 7;
  wait 7;
  function_f3a14f9ecec2787a("normal");
  blinktime -= 2.5;
  wait 2.5;
  function_f3a14f9ecec2787a("fast");
  wait blinktime;
  self notify(#"hash_f28639cbcf419bd4");

  if(isDefined(self.var_23cff82f60ba73e3)) {
    namespace_c6844df2197438db::function_877f67a87f79e14d(self.var_23cff82f60ba73e3, self.origin);
  }

  waitframe();
  thread function_80170eb99c373718(self);
}

function private function_f3a14f9ecec2787a(state) {
  statename = "blinkshow_" + state;

  if(self isscriptableinstance() && self getscriptableparthasstate("body_state", statename)) {
    self setscriptablepartstate("body_state", statename);
  }
}

function private function_c701cdf0cbd5d860(item) {
  return distancesquared(self.origin, item.origin) < squared(1000) && !item.inuse;
}

function function_56cfc1fd654af986() {
  if(!isDefined(self.ztron.var_d61bb89c87582033)) {
    return;
  }

  time = gettime();

  if(self.ztron.var_d61bb89c87582033 > time) {
    return;
  }

  if(!self.ztron.isboosting) {
    self.ztron.var_d61bb89c87582033 = time + 250;
  } else {
    self.ztron.var_d61bb89c87582033 = time;
  }

  if(level.ztron.itemdef.spawneditems) {
    self.ztron.var_60b8f0134c416ecf = utility::function_5fdf0884f9b2d470(level.ztron.itemdef.spawneditems, &function_c701cdf0cbd5d860);
    return;
  }

  self.ztron.var_60b8f0134c416ecf = [];
}

function function_b4d3dc5570de1aed(player, var_30724b89d0da81b3) {
  self endon(#"hash_ec5e261ce682ff95");

  if(isDefined(var_30724b89d0da81b3)) {
    self waittill(var_30724b89d0da81b3);
  }

  self.inuse = 1;
  target = self;
  var_9e1a89b22e702898 = 32;
  height = target.origin[2];

  while(isDefined(player) && isDefined(target)) {
    target.origin = (player.origin[0], player.origin[1], height);
    diff = abs(height - player.origin[2]);

    if(diff > var_9e1a89b22e702898 && height > player.origin[2]) {
      height -= var_9e1a89b22e702898;
    } else {
      break;
    }

    waitframe();
  }

  if(!isDefined(player) && isDefined(target)) {
    target.origin = utility::drop_to_ground(target.origin, 64);
    self.owner = undefined;
  }

  self notify(#"item_bombed");
  self.inuse = 0;

  if(isDefined(player)) {
    thread function_5dce405b07e4f28c(player);
  }
}

function function_5dce405b07e4f28c(player) {
  self notify(#"hash_d7e67cfec9da7b0b");
  self endon(#"hash_d7e67cfec9da7b0b");
  self endon(#"death");
  player endon(#"death");

  if(self.inuse || !isPlayer(player) || player.inlaststand) {
    return;
  }

  if(isent(self)) {
    assert(self.var_fb5173a28bd7132d);
    canusefunc = function_230d60331b07b7da(self.var_fb5173a28bd7132d.genericstring, #"hash_7e229a719d57bfe1");
    usefunc = function_230d60331b07b7da(self.var_fb5173a28bd7132d.genericstring, #"use");
    canuse = isDefined(canusefunc) ? self[[canusefunc]]() : 1;

    if(canuse && isDefined(usefunc)) {
      if(isDefined(self.var_fb5173a28bd7132d.pickupsfx)) {
        self playsoundonmovingent(self.var_fb5173a28bd7132d.pickupsfx);
      }

      params = spawnStruct();
      params.scriptable = self;
      params.player = player;
      params.bundle = self.var_fb5173a28bd7132d;
      player thread[[usefunc]](params);
      quantityused = 1;
    } else {
      quantityused = 0;
    }
  } else {
    quantityused = player common_item::function_2b5e2ff57d5f392(self, 1);
  }

  if(quantityused > 0) {
    self notify(#"picked_up");
    function_2f427f1391ecb18b(player);
    function_97ad3cdeaa446b75(player);
    thread namespace_e6385ecb35c7ab63::function_ecefd058fb2e88d0(player);

    if(!self.inuse) {
      thread function_80170eb99c373718(self);
    } else if(self.var_12ecf62ccc4f7b9e && self getscriptableparthasstate("health", "ignore_damage")) {
      self setscriptablepartstate("health", "ignore_damage");
    }

    return;
  }

  if(self.var_12ecf62ccc4f7b9e && self getscriptableparthasstate("health", "shootable")) {
    self setscriptablepartstate("health", "shootable");
  }
}

function function_d2dd7af394ebdbdd(itemref, var_f75a378d34a18294 = 0, var_30724b89d0da81b3) {
  profilestart();
  var_88547c4c73c3ec02 = function_71e133b37011bee6(itemref);

  if(!isDefined(var_88547c4c73c3ec02)) {
    profilestop();
    return;
  }

  pos = self.origin + (0, 0, 3000);
  item = spawnitem(var_88547c4c73c3ec02, pos, 0, undefined, {
    #var_5325ac948384b241: 0, #disable_dragged: 1
  });

  if(isDefined(item)) {
    item.owner = self;
    item.var_f75a378d34a18294 = var_f75a378d34a18294;

    if(self.inlaststand && !isDefined(var_30724b89d0da81b3)) {
      var_30724b89d0da81b3 = "self_respawned";
    }

    item thread function_b4d3dc5570de1aed(self, var_30724b89d0da81b3);
  }

  profilestop();
  return item;
}

function function_bdebc9f850639d13(itemref, location, var_f75a378d34a18294 = 0, params) {
  profilestart();
  var_88547c4c73c3ec02 = function_71e133b37011bee6(itemref);

  if(!isDefined(var_88547c4c73c3ec02)) {
    profilestop();
    return;
  }

  if(!isDefined(location)) {
    location = self.origin;
  }

  spawnoptions = common_item::function_65c7b093a7001815(location);
  item = spawnitem(var_88547c4c73c3ec02, location, 0, spawnoptions);
  item.owner = self;
  item.var_f75a378d34a18294 = var_f75a378d34a18294;
  item.params = params;

  if(!arraycontains(self.ztron.var_60b8f0134c416ecf, item)) {
    self.ztron.var_60b8f0134c416ecf[self.ztron.var_60b8f0134c416ecf.size] = item;
  }

  profilestop();
}

function function_4ccc2a210994178c() {
  if(!isDefined(self.ztron.var_60b8f0134c416ecf) || self.ztron.var_60b8f0134c416ecf.size == 0) {
    return;
  }

  playerx = self.origin[0];
  playery = self.origin[1];
  var_10f50841c4b80477 = self.origin[2];
  var_10f51a41c4b82c0d = 72;
  var_10f4fb41c4b7e7e0 = 25;

  if(isDefined(self.ztron.vehicle)) {
    var_10f51a41c4b82c0d = 70;
    var_10f4fb41c4b7e7e0 = 40;

    if(self.ztron.vehicle vehicle::ishelicopter()) {
      var_10f50841c4b80477 += level.ztron.var_8e96854cca0f779c ?? -80;
      var_10f51a41c4b82c0d = level.ztron.var_6e99d2677d1c2965 ?? 160;
    }
  }

  var_7e0339d9fad2d596 = var_10f50841c4b80477 + var_10f51a41c4b82c0d;
  var_c0f7496f2de8a3e = playerx - var_10f4fb41c4b7e7e0;
  playerright = playerx + var_10f4fb41c4b7e7e0;
  var_6991e7845812905e = playery - var_10f4fb41c4b7e7e0;
  var_c9702f0fbcc68860 = playery + var_10f4fb41c4b7e7e0;

  foreach(item in self.ztron.var_60b8f0134c416ecf) {
    bundlename = function_2f7a695f25056625(item);

    if(isDefined(self.ztron.vehicle) && !level.ztron.itemdef.itemdata[bundlename].var_9d69a047e6e29085) {
      continue;
    }

    if((self.ztron.var_2ef5d1deee23fc89 || self.ztron.var_c516f6d55a2165b4) && !level.ztron.itemdef.itemdata[bundlename].var_7033516b1ee46af0) {
      continue;
    }

    if(item.inuse) {
      continue;
    }

    if(isDefined(item.owner) && item.owner != self) {
      continue;
    }

    scale = item.scale ? item.scale : 1;
    var_9058c2f39ea24c07 = function_c35dc08d0caf06fa(scale);
    var_ed0289556be6538b = level.ztron.itemdef.itemdata[bundlename].width;
    var_45e8ae99ac742ba6 = level.ztron.itemdef.itemdata[bundlename].height;
    var_855f2442fef73e5e = level.ztron.itemdef.itemdata[bundlename].zoffset;
    var_45e8ae99ac742ba6 = (var_45e8ae99ac742ba6 > 0 ? var_45e8ae99ac742ba6 : 72) * var_9058c2f39ea24c07;
    var_3d81821b259eea1 = item.origin[2] + var_855f2442fef73e5e * scale;

    if(var_3d81821b259eea1 + var_45e8ae99ac742ba6 < var_10f50841c4b80477 || var_3d81821b259eea1 - var_45e8ae99ac742ba6 > var_7e0339d9fad2d596) {
      continue;
    }

    var_ed0289556be6538b = (var_ed0289556be6538b > 0 ? var_ed0289556be6538b : 42) * var_9058c2f39ea24c07;
    var_3d81621b259ea3b = item.origin[0];
    minx = var_3d81621b259ea3b - var_ed0289556be6538b;
    maxx = var_3d81621b259ea3b + var_ed0289556be6538b;

    if(maxx < var_c0f7496f2de8a3e || minx > playerright) {
      continue;
    }

    var_3d81521b259e808 = item.origin[1];
    miny = var_3d81521b259e808 - var_ed0289556be6538b;
    maxy = var_3d81521b259e808 + var_ed0289556be6538b;

    if(maxy < var_6991e7845812905e || miny > var_c9702f0fbcc68860) {
      continue;
    }

    item thread function_5dce405b07e4f28c(self);
  }
}

function private function_c35dc08d0caf06fa(scale) {
  if(scale > 1) {
    scale = clamp(scale * 0.25, 1, scale);
  }

  return scale;
}

function function_80170eb99c373718(item) {
  if(!isDefined(item)) {
    return;
  }

  level.ztron.itemdef.spawneditems = arrayremove(level.ztron.itemdef.spawneditems, item);
  item function_fc50a80f5784c3a6();

  if(isDefined(item.var_ab2694e44d39e483)) {
    scriptable_group::function_3359d6f82b103a4e("common_items", item);
  }

  item notify(#"hash_ec5e261ce682ff95");
  item notify(#"death");

  if(isent(item)) {
    item delete();
    return;
  }

  item freescriptable();
}

function function_25f69b2b896fd56() {
  foreach(item in level.ztron.itemdef.spawneditems) {
    if(!item.inuse) {
      thread function_80170eb99c373718(item);
    }
  }

  level.ztron.itemdef.spawneditems = [];
  level.ztron.var_cbceca19d7ef7c87 = 0;
}

function function_bae0ccef6b0adbca() {
  self endon(#"death");

  if(!isDefined(self.org)) {
    utility::scriptable_clearparententity();
    ent = spawn("script_model", self.origin);

    if(isDefined(ent)) {
      ent setModel("tag_origin");
      ent.angles = self.angles ?? (0, 0, 0);
      self.org = ent;
      ent.var_3877168847788bc3 = self;
      ent thread function_5a53e8abb40115ff();
      waitframe();

      if(isDefined(ent) && !isDefined(self.linkedparent)) {
        utility::scriptable_setparententity(ent);
      }
    }
  }
}

function function_fc50a80f5784c3a6() {
  if(isDefined(self.org)) {
    if(self.org == self.linkedparent) {
      utility::scriptable_clearparententity();
    }

    self.org delete();
    self.org = undefined;
  }
}

function function_455e0473ac09c74f() {
  level.ztron.itemdef.uniqueid++;
  return level.ztron.itemdef.uniqueid;
}

function function_863b1ea6b2c7cb07(var_1b2f4c181924da43) {
  level waittill(var_1b2f4c181924da43, item);
  self.item = item.entity;
  self notify(#"hash_a4627eaa86b9b0df");
}

function function_6607be6e510e8f54(var_8260f0f996dc9927 = self.var_8260f0f996dc9927) {
  foreach(point in var_8260f0f996dc9927) {
    type = point.script_noteworthy;
    ref = point.script_label;
    num = -1;
    radius = 0;

    if(isDefined(point.script_parameters)) {
      tokens = strtok(point.script_parameters, ";");
      num = isDefined(tokens[0]) ? int(tokens[0]) : 0;
      radius = isDefined(tokens[1]) ? int(tokens[1]) : 0;
      shootable = isDefined(tokens[2]) ? int(tokens[2]) == 1 : 0;
    }

    params = spawnStruct();
    params.overridelifetime = 9999;
    params.var_2f70725e88f5ad77 = 1;
    params.shootable = shootable;

    if(num > 1 || type == "list") {
      items = common_item::function_e36125b8d87d8baf(ref, num);

      foreach(item in items) {
        function_af944a15bb37bdc9(item, point.origin + (0, 0, 25), radius, undefined, params);
      }

      continue;
    }

    if(type == "item" && !isDefined(point.item)) {
      params.scale = point.var_44d31ed2976857d5 ?? 1;
      params.var_5325ac948384b241 = 0;
      params.overrideangles = point.angles;
      bundlename = function_71e133b37011bee6(ref);
      var_1b2f4c181924da43 = "lootItem-" + function_455e0473ac09c74f();
      point thread function_863b1ea6b2c7cb07(var_1b2f4c181924da43);
      function_af944a15bb37bdc9(bundlename, point.origin, 0, undefined, params, var_1b2f4c181924da43);
    }
  }
}

function private function_4057fcdcce3f0af6(var_7f897454143da7af) {
  self endon(#"death");

  if(var_7f897454143da7af > 0) {
    wait var_7f897454143da7af;
  }

  if(isent(self)) {
    deltayaw = randomfloatrange(2.5, 5.5);

    if(utility::cointoss()) {
      deltayaw *= -1;
    }

    while(isDefined(self) && !isDefined(self.linkedparent)) {
      if(isent(self)) {
        self rotateYaw(deltayaw, level.framedurationseconds);
      }

      waitframe();
    }

    return;
  }

  if(self isscriptableinstance() && self getscriptableparthasstate("rotation", "random_rotation")) {
    self setscriptablepartstate("rotation", "random_rotation");
  }
}

function private function_5a53e8abb40115ff() {
  self endon(#"death");
  self.var_3877168847788bc3 waittill(#"death");

  if(isDefined(self)) {
    self delete();
  }
}

function function_f580915d21ddba69(player, endpos = undefined, time = 2, var_799e25f3799eedfc = undefined) {
  self endon(#"hash_ec5e261ce682ff95");

  if(isDefined(self)) {
    function_59ff7bc8f83749c6();
    self.inuse = 1;
    target = self;

    if(!isent(self)) {
      function_fc50a80f5784c3a6();
      thread function_bae0ccef6b0adbca();
      target = self.org;
    }

    target notsolid();
    target function_b398682b38f521f5(1);
    function_f3a14f9ecec2787a("restore");

    if(isDefined(var_799e25f3799eedfc)) {
      [[var_799e25f3799eedfc]](self);
    }

    if(isDefined(level.ztron.var_f6a33d41e2af442c)) {
      endpos = self[[level.ztron.var_f6a33d41e2af442c]](player);
    }

    if(!isDefined(endpos)) {
      if(isDefined(player)) {
        x = 2000;
        y = 3000;
        z = 1000;

        if(level.ztron.var_8b805d05c346798f) {
          x = 0 - x;
          y = 0 - y;
        }

        if(player.sessionuimemberindex == 1) {
          y = 0 - y;
        } else if(player.sessionuimemberindex == 2) {
          x = 0 - x;
        } else if(player.sessionuimemberindex == 3) {
          y = 0 - y;
          x = 0 - x;
        }

        endpos = player.origin + (x, y, z);
      } else {
        endpos = self.origin + (0, 0, 3000);
      }
    }

    if(level.ztron.var_2e9bbb5f5a0cd240) {
      time = level.ztron.var_2e9bbb5f5a0cd240;
    }

    self.disable_dragged = 1;
    self notify(#"hash_2707519ad1e4d234");
    target moveTo(endpos, time);
    wait time;
    thread function_80170eb99c373718(self);
  }
}

function function_8b0c01e93664327d(var_4711ceec3193a1ef, var_5cb415ff1a6f5b0b, var_7dfa47235196c9ab, var_f246a7e60a4cf334 = 180) {
  var_7c4d5294acdb33b4 = utility::spawn_model("ztron_tag_origin_animate", var_4711ceec3193a1ef.origin);
  var_7c4d5294acdb33b4 enablelinkTo();
  var_7c4d5294acdb33b4 linktoignorerotation(var_4711ceec3193a1ef, var_5cb415ff1a6f5b0b, (0, 0, 0), (0, 0, 0));

  foreach(var_fefcf871b26e49b1 in var_7dfa47235196c9ab) {
    var_3624a588c04f6d48 = var_fefcf871b26e49b1.origin - var_7c4d5294acdb33b4.origin;
    var_fefcf871b26e49b1 linkTo(var_7c4d5294acdb33b4, "tag_origin_animate", var_3624a588c04f6d48, var_fefcf871b26e49b1.angles);
  }

  anim_rate = math::round_float(var_f246a7e60a4cf334 / 180, 2);
  var_7c4d5294acdb33b4 scriptmodelplayanim(%"sat_ztron_item_rotate_around_center_anim", "rotate", 0, anim_rate);
  return var_7c4d5294acdb33b4;
}

function function_19da353cdad58904(var_4711ceec3193a1ef, var_5cb415ff1a6f5b0b, var_fefcf871b26e49b1, var_f246a7e60a4cf334 = 180, var_59362a2fb4457b76 = (0, 0, 0), var_32e23024ec877195 = (0, 0, 0)) {
  var_7c4d5294acdb33b4 = utility::spawn_model("ztron_tag_origin_animate", var_4711ceec3193a1ef.origin);
  var_7c4d5294acdb33b4 enablelinkTo();
  var_7c4d5294acdb33b4 linktoignorerotation(var_4711ceec3193a1ef, var_5cb415ff1a6f5b0b, (0, 0, 0), (0, 0, 0));
  var_fefcf871b26e49b1 linkTo(var_7c4d5294acdb33b4, "tag_origin_animate", var_59362a2fb4457b76, var_32e23024ec877195);
  anim_rate = math::round_float(var_f246a7e60a4cf334 / 180, 2);
  var_7c4d5294acdb33b4 scriptmodelplayanim(%"sat_ztron_item_rotate_around_center_anim", "rotate", 0, anim_rate);
  return var_7c4d5294acdb33b4;
}

function function_21c3b4ab8aa7468d(var_801f80fa0af43838) {
  foreach(var_20ef0bac1d93be6c in var_801f80fa0af43838) {
    var_20ef0bac1d93be6c unlink();
  }
}

function function_39d7023e3666b11e(var_7c4d5294acdb33b4) {
  var_7c4d5294acdb33b4 scriptmodelclearanim();
  var_7c4d5294acdb33b4 unlink();
  var_7c4d5294acdb33b4 delete();
}

function function_4c047b50a640febf(spot) {
  waittillframeend();
  pos = spot + (0, 0, 30);
  spawnoptions = function_41854e96b8bf4a06(pos);
  var_146b3cf4c45b9232 = 1;
  function_ab394596dd3619f2(level.ztron.var_7833ff35a7f394ec, pos, var_146b3cf4c45b9232, 36, spawnoptions);

  if(!isDefined(level.ztron.slayer.var_4b1ee7ee853ae73f)) {
    level.ztron.slayer.var_4b1ee7ee853ae73f = 0;
  }

  level.ztron.slayer.var_4b1ee7ee853ae73f++;
}

function function_9e822e3538d2d889(params) {
  ref = params[0];
  var_88547c4c73c3ec02 = function_71e133b37011bee6(ref);

  if(!isDefined(var_88547c4c73c3ec02)) {
    return;
  }

  viewangles = level.players[0] getplayerangles();
  vieweye = level.players[0] getEye();
  playerforward = anglesToForward(viewangles);
  pos = vieweye + playerforward * 140;
  pos = namespace_52aba2f352ef9408::function_3fe38741460a4a49(pos) + (0, 0, 20);
  spawnoptions = common_item::function_bc5ff2958b71a708(pos);
  function_af944a15bb37bdc9(var_88547c4c73c3ec02, pos, 0, spawnoptions);
}

function private function_ac7ee3673d6e340d() {
  items = [];
  weapons = [];
  var_81530fd067551975 = [];
  var_5a58df37fdc7e547 = [];

  foreach(bundlename, data in level.ztron.itemdef.itemdata) {
    bundle = getscriptbundlefieldvalues(bundlename, [#"ref", #"hash_19d96f2896a51b3"]);
    type = data.category;

    switch (type) {
      case #"hash_27124c6c97ccffa1":
        weapons[weapons.size] = bundle;
        break;
      case #"hash_b51c5d96fa396084":
        var_81530fd067551975[var_81530fd067551975.size] = bundle;
        break;
      case #"hash_8c089e813083e510":
        var_5a58df37fdc7e547[var_5a58df37fdc7e547.size] = bundle;
        break;
      default:
        items[items.size] = bundle;
        break;
    }
  }

  assert(items.size < 50, "<dev string:xdd>");
  assert(weapons.size < 20, "<dev string:x104>");
  assert(var_81530fd067551975.size < 20, "<dev string:x12d>");
  assert(var_5a58df37fdc7e547.size < 50, "<dev string:x15c>");
}

function private function_2fcb8b85a799b075(items) {
  foreach(bundle in items) {
    if(isDefined(bundle.ref)) {
      tokenname = removesubstr(bundle.ref, "<dev string:x18a>");
      params = "<dev string:x191>" + bundle.ref;
      devgui::function_cd4e263c1f3018ae(tokenname, params, &function_9e822e3538d2d889);
    }
  }
}

function private function_fe7676e1e4514fdd() {
  level endon(#"ztron_game_is_over");
  level waittill(#"player_spawned", player);
  setdvarifuninitialized(@ "hash_dea0fbb77df32d60", 0);

  while(isDefined(player)) {
    if(getdvarint(@ "hash_dea0fbb77df32d60") == 0) {
      wait 1;
      continue;
    }

    pos = player.origin;
    var_10f51a41c4b82c0d = 72;
    var_10f4fb41c4b7e7e0 = 25;

    if(isDefined(player.ztron.vehicle)) {
      var_10f51a41c4b82c0d = 70;
      var_10f4fb41c4b7e7e0 = 40;

      if(player.ztron.vehicle vehicle::ishelicopter()) {
        pos += (0, 0, level.ztron.var_8e96854cca0f779c ?? -80);
        var_10f51a41c4b82c0d = level.ztron.var_6e99d2677d1c2965 ?? 160;
      }
    }

    cylinder(pos, pos + (0, 0, var_10f51a41c4b82c0d), var_10f4fb41c4b7e7e0, (0, 0, 255));

    if(getdvarint(@ "hash_dea0fbb77df32d60") > 1) {
      foreach(item in player.ztron.var_60b8f0134c416ecf) {
        scale = item.scale ? item.scale : 1;
        var_9058c2f39ea24c07 = function_c35dc08d0caf06fa(scale);
        bundlename = function_2f7a695f25056625(item);
        var_ed0289556be6538b = level.ztron.itemdef.itemdata[bundlename].width;
        var_ed0289556be6538b = (var_ed0289556be6538b > 0 ? var_ed0289556be6538b : 42) * var_9058c2f39ea24c07;
        var_45e8ae99ac742ba6 = level.ztron.itemdef.itemdata[bundlename].height;
        var_45e8ae99ac742ba6 = (var_45e8ae99ac742ba6 > 0 ? var_45e8ae99ac742ba6 : 72) * var_9058c2f39ea24c07;
        var_855f2442fef73e5e = level.ztron.itemdef.itemdata[bundlename].zoffset;
        orientedbox(item.origin + (0, 0, var_855f2442fef73e5e * scale), (var_ed0289556be6538b, var_ed0289556be6538b, var_45e8ae99ac742ba6), (0, 0, 0));
      }
    }

    waitframe();
  }
}

function private function_5f2503191e3b55ab() {
  level endon(#"ztron_game_is_over");
  level waittill(#"player_spawned", player);
  setdvarifuninitialized(@ "hash_406dd8020399fdcf", "<dev string:x1a3>");

  while(true) {
    cmd = getDvar(@ "hash_406dd8020399fdcf");

    if(cmd == "<dev string:x1a3>") {
      wait 1;
      continue;
    }

    params = [];
    params[0] = cmd;
    function_9e822e3538d2d889(params);
    setDvar(@ "hash_406dd8020399fdcf", "<dev string:x1a3>");
  }
}

# /