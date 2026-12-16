/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_37e6b1587adf7c3d.gsc
**********************************************/

#using script_400030cfadc03f31;
#using script_4f9ce8d249a99f4a;
#using scripts\mp\ob\systems\ob_laststand.gsc;
#using scripts\mp\loot\common_cache.gsc;
#using script_6e05fdc2c6f5fa06;
#using script_6e06c9de0f7c1b09;
#using script_96d3ed6f46e10f4;
#using scripts\common\ai\ai_spawn_director;
#using scripts\common\anim;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\mp\calloutmarkerping;
#using scripts\mp\flags;
#using scripts\mp\hud_message;
#using scripts\mp\loot\common_item;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\outofbounds;

#namespace namespace_6b322b49d0321852;

function init() {
  logstring("supply drops initialized, using dmz style");
  function_d4b7a5d372ff7f41();
  airdrop::initscriptedhelidropanims();

  if(level.var_bb86f77304f193c4.var_d9afaaa763fb247d) {
    thread function_b0bf2ab7510dfd72();
  }

  function_7f3ca8cb86b04037();

  thread function_38451560ba66ba26();
}

function function_b0bf2ab7510dfd72() {
  level endon(#"game_ended");
  flags::gameflagwait("prematch_done");
  waittime = getdvarint(@ "hash_967374de2ebe86ba", 1200);
  wait waittime;
  var_8a9b24951cf0b856 = getdvarint(@ "hash_8d8d0af96394bd55", 2);
  waittime = getdvarint(@ "hash_38e0238d743ba270", 1200);
  var_e0098575ab65abb = isnavmeshloaded("vehicle_large");
  var_6da16d41a0ec6e8b = isnavmeshloaded("zombie_large");
  navmeshlayer = var_e0098575ab65abb ? "vehicle_large" : var_6da16d41a0ec6e8b ? "zombie_large" : undefined;

  while(true) {
    foreach(player in level.players) {
      player thread hud_message::showsplash(#"hash_c96d451ada2be018", undefined, undefined, undefined, 1, undefined);
    }

    droppos = undefined;
    squads = function_972fbc2588da754d();

    if(squads.size > 1) {
      squads = arrayrandomize(squads);
      centerpos = (0, 0, 0);
      count = 0;

      foreach(squad in squads) {
        pos = function_59cf527830d85de6(squad);

        if(isDefined(pos)) {
          centerpos += pos;
          count++;

          if(getdvarint(@ "hash_efdb3aaed5f7f2f0", 1)) {
            line(pos, pos + (0, 0, 10000), (0, 0, 1), 1, 0, 1000);
          }
        }

        if(count >= var_8a9b24951cf0b856) {
          break;
        }
      }

      if(count > 1) {
        droppos = centerpos / count;

        if(getdvarint(@ "hash_efdb3aaed5f7f2f0", 1)) {
          line(droppos, droppos + (0, 0, 10000), (0, 1, 1), 1, 0, 1000);
        }
      }
    }

    if(!isDefined(droppos)) {
      players = arrayrandomize(level.players);

      foreach(player in players) {
        if(isvalidplayer(player)) {
          droppos = player.origin;
          mindropdist = getdvarint(@ "hash_277842074c7f2d21", 4000);
          var_c606616b1bed6e3c = getdvarint(@ "hash_a2206c8a966315f3", 3000);
          var_980b20725ddfad46 = 10;
          retries = 0;
          var_635c3f97dfddb6f3 = 400;

          while(retries < var_980b20725ddfad46) {
            var_c9ed19b4a94bcaa6 = droppos + vectorNormalize(utility::function_9e0df7b136ab833c()) * (randomint(var_c606616b1bed6e3c) + mindropdist);
            var_511d8be279646e03 = getclosestpointonnavmesh(var_c9ed19b4a94bcaa6, navmeshlayer);

            if(distance2d(var_c9ed19b4a94bcaa6, var_511d8be279646e03) <= var_635c3f97dfddb6f3) {
              break;
            }

            retries++;

            if(getdvarint(@ "hash_efdb3aaed5f7f2f0", 1)) {
              sphere(var_c9ed19b4a94bcaa6, 20, (1, 0, 0), 0, 1000);
            }
          }

          droppos = var_c9ed19b4a94bcaa6;
          break;
        }
      }
    }

    if(isDefined(droppos)) {
      droppos = getclosestpointonnavmesh(droppos, navmeshlayer);
      var_2526b634d2c7c4ed = {};
      var_2526b634d2c7c4ed.scriptkey = "random_supply_drop";
      thread function_989989bf968b8c87(droppos, undefined, 1, var_2526b634d2c7c4ed);
    }

    wait waittime;
  }
}

function private isvalidplayer(player) {
  return player::isreallyalive(player) && !player ob_laststand::function_e21c3192ded4d927();
}

function private function_59cf527830d85de6(squad) {
  pos = (0, 0, 0);
  count = 0;

  foreach(player in squad.players) {
    if(isvalidplayer(player) && isDefined(player.origin)) {
      pos += player.origin;
      count++;
    }
  }

  if(count > 0) {
    return (pos / count);
  }
}

function private function_972fbc2588da754d() {
  squads = [];

  foreach(teamname in level.teamswithplayers) {
    var_3075f96a37ec0e36 = level.squaddata[teamname];

    foreach(squad in var_3075f96a37ec0e36) {
      foreach(player in squad.players) {
        if(isvalidplayer(player)) {
          squads[squads.size] = squad;
          break;
        }
      }
    }
  }

  return squads;
}

function function_446ff087bbc41922(target, var_92a113d51788eb02) {
  var_fe6c45a2808025f = spawnStruct();
  var_fe6c45a2808025f.owner = self;
  var_fe6c45a2808025f.var_4ad71f4b8d1454b6 = var_fe6c45a2808025f.owner calloutmarkerping::function_920a63c06abdefe8(target getscriptableindex());

  if(target.var_d26c6dba74c8a179) {
    target.var_d26c6dba74c8a179[self getentitynumber()] = self;
    target.var_58cc57d664322d1d[self getentitynumber()] = var_fe6c45a2808025f.var_4ad71f4b8d1454b6;

    if(!isDefined(self.var_7c3b24113ae1820f)) {
      self.var_7c3b24113ae1820f = [];
    }

    self.var_7c3b24113ae1820f[var_fe6c45a2808025f.var_4ad71f4b8d1454b6] = target;
  }

  if(!var_92a113d51788eb02) {
    self calloutmarkerping_hide(var_fe6c45a2808025f.var_4ad71f4b8d1454b6);
    self calloutmarkerping_show(var_fe6c45a2808025f.var_4ad71f4b8d1454b6, self);
  }

  return var_fe6c45a2808025f;
}

function function_989989bf968b8c87(var_720008bfa3525b8c, var_8c74e77bf79366e6, var_c88193846bc4c9ce = 0, var_ebdee6c72f36a868, activity_instance, var_90f46749b6388acb, var_20a60ad976cde992 = 1, var_718790d0a84e6fe6) {
  level notify(#"hash_c63b0e6d65853182");

  var_ebdee6c72f36a868.var_20a60ad976cde992 = var_20a60ad976cde992;
  var_33895097644f6fd6 = function_95476b3a80751086(var_720008bfa3525b8c, var_8c74e77bf79366e6, var_c88193846bc4c9ce);
  plane = function_f44e4fdb42ea5fcf(var_33895097644f6fd6);
  calloutmarkerping::function_6052d1ed5729bcfc(plane);

  if(isDefined(activity_instance)) {
    activity_instance.var_78059c8980382916 = plane;
  }

  plane setscriptablepartstate("audio_loop", "on", 0);
  plane setscriptablepartstate("objective", "active_green", 0);
  plane setscriptablepartstate("contrails", "on", 0);
  travel_time = var_33895097644f6fd6.var_305a07aa4fc0caf7 / plane.var_33c252d5d0f2d65e;
  plane.travel_time = travel_time;
  plane moveTo(var_33895097644f6fd6.end_point, travel_time);
  plane thread function_1ad74e6445aa1e5c();

  foreach(player in var_90f46749b6388acb) {
    player function_446ff087bbc41922(plane, var_20a60ad976cde992);
  }

  if(var_33895097644f6fd6.var_147af6049fd6ec20.size == 0) {
    assertmsg("<dev string:x24>");
    return;
  }

  var_755edbbd84b48173 = var_c88193846bc4c9ce ? 1 : 3;

  if(var_33895097644f6fd6.var_147af6049fd6ec20.size < var_755edbbd84b48173) {
    var_755edbbd84b48173 = var_33895097644f6fd6.var_147af6049fd6ec20.size;
    assertmsg("<dev string:x88>");
  }

  var_60f55647663fa65d = arrayrandomize(var_33895097644f6fd6.var_147af6049fd6ec20);

  for(i = 0; i < var_755edbbd84b48173; i++) {
    var_60f55647663fa65d[i].var_18f12ebbf48cc30 = 1;
  }

  plane thread function_57f2b4bcacf480b7(var_33895097644f6fd6.var_147af6049fd6ec20, var_755edbbd84b48173, var_ebdee6c72f36a868, activity_instance, var_718790d0a84e6fe6);
}

function function_1ad74e6445aa1e5c() {
  level endon(#"game_ended");
  self endon(#"death");

  thread function_8af5d8ae26494eae();

  wait self.travel_time - 1;
  self setscriptablepartstate("audio_exit", "on", 0);
  wait 1;
  self setscriptablepartstate("audio_loop", "off", 0);

  if(isDefined(self.minimapid)) {
    objidpoolmanager::returnobjectiveid(self.minimapid);
  }

  if(isDefined(self.chassis)) {
    self.chassis delete();
  }

  self notify(#"hash_c06f0cbf51c2eaf");

  if(isDefined(self)) {
    self delete();
  }
}

function function_57f2b4bcacf480b7(var_35c9cce3da4bd6bc, drop_count, var_ebdee6c72f36a868, activity_instance, var_718790d0a84e6fe6) {
  level endon(#"game_ended");
  self endon(#"death");
  self.var_b175584f3ba614ab = drop_count;

  for(i = 0; i < var_35c9cce3da4bd6bc.size; i++) {
    while(distance2dsquared(self.origin, var_35c9cce3da4bd6bc[i].origin) > 10000) {
      waitframe();
    }

    if(var_35c9cce3da4bd6bc[i].var_18f12ebbf48cc30) {
      iprintlnbold("<dev string:xf3>" + i + "<dev string:x112>" + var_35c9cce3da4bd6bc[i].origin + "<dev string:x123>");

      thread function_8c77e13424abba61(var_35c9cce3da4bd6bc[i], var_ebdee6c72f36a868, activity_instance, var_718790d0a84e6fe6);
    }
  }

  calloutmarkerping::function_608710c894185549();
}

function private function_95476b3a80751086(var_5290e343e7cabade, var_5317be062b4be285, var_c88193846bc4c9ce) {
  var_deddfacd4cf3850d = isDefined(var_5317be062b4be285) ? function_63a2ef74ebcc6413(var_5317be062b4be285) : randomfloatrange(0, 360);
  var_7eb262fb973e45cf = namespace_cf9a4f547edbca10::function_8412c1d7c8896af1("supply_drop");
  r = 50000;
  var_b5e9cf94facaad49 = (r * cos(var_deddfacd4cf3850d), r * sin(var_deddfacd4cf3850d), 0);
  var_5290e343e7cabade = (var_5290e343e7cabade[0], var_5290e343e7cabade[1], var_7eb262fb973e45cf);
  start_point = var_b5e9cf94facaad49 + var_5290e343e7cabade;
  end_point = var_5290e343e7cabade - var_b5e9cf94facaad49;
  var_b2c06117d357650 = vectorNormalize(end_point - start_point);
  var_305a07aa4fc0caf7 = distance(end_point, start_point);
  var_69ae03f34b85ab3a = spawnStruct();
  var_69ae03f34b85ab3a.start_point = start_point;
  var_69ae03f34b85ab3a.end_point = end_point;
  var_69ae03f34b85ab3a.var_deddfacd4cf3850d = var_deddfacd4cf3850d;
  var_69ae03f34b85ab3a.orientation = vectortoangles(var_b2c06117d357650);
  var_69ae03f34b85ab3a.var_5290e343e7cabade = var_5290e343e7cabade;
  var_69ae03f34b85ab3a.var_305a07aa4fc0caf7 = var_305a07aa4fc0caf7;

  if(var_c88193846bc4c9ce) {
    var_674903a9ec146334 = spawnStruct();
    var_674903a9ec146334.origin = var_5290e343e7cabade + (0, 0, -50);
    var_674903a9ec146334.ground_pos = utility::groundpos(var_5290e343e7cabade);
    var_147af6049fd6ec20 = [var_674903a9ec146334];
  } else {
    var_147af6049fd6ec20 = function_68fb5d97f2af6e00(var_69ae03f34b85ab3a);
  }

  var_69ae03f34b85ab3a.var_147af6049fd6ec20 = var_147af6049fd6ec20;

  level thread function_5c35af8a184bcc5a(var_69ae03f34b85ab3a, r);

  return var_69ae03f34b85ab3a;
}

function private function_68fb5d97f2af6e00(var_69ae03f34b85ab3a) {
  var_147af6049fd6ec20 = [];
  var_4246c3240c4b96ac = max(10, 4);
  var_9b075df662b141d0 = var_69ae03f34b85ab3a.var_305a07aa4fc0caf7 / var_4246c3240c4b96ac;
  to_next_node = (var_9b075df662b141d0 * cos(var_69ae03f34b85ab3a.var_deddfacd4cf3850d), var_9b075df662b141d0 * sin(var_69ae03f34b85ab3a.var_deddfacd4cf3850d), 0);

  for(i = 0; i < var_4246c3240c4b96ac; i++) {
    pos = var_69ae03f34b85ab3a.start_point - to_next_node * (i + 1);

    if(i == var_4246c3240c4b96ac - 1) {
      break;
    }

    ground_pos = utility::groundpos(pos);
    var_766bb2277dedc159 = undefined;

    if(function_c9815a1ddf6edf42(pos, ground_pos)) {
      var_674903a9ec146334 = spawnStruct();
      var_674903a9ec146334.origin = pos + (0, 0, -50);
      var_674903a9ec146334.ground_pos = ground_pos;
      var_766bb2277dedc159 = 1;
      var_147af6049fd6ec20[var_147af6049fd6ec20.size] = var_674903a9ec146334;
    }

    level thread function_5118fbfd021caa8f(pos, ground_pos, var_766bb2277dedc159, i);
  }

  return var_147af6049fd6ec20;
}

function private function_c9815a1ddf6edf42(starttrace, ground_pos) {
  endtrace = starttrace - (0, 0, 30000);
  ignorelist = [];
  contents = trace::create_contents(0, 1, 1, 1, 0, 0, 1, 1, 1);
  trace = trace::ray_trace(starttrace, endtrace, ignorelist, contents);

  if(!isDefined(trace) || trace["hittype"] == "hittype_none") {
    return false;
  }

  return !outofbounds::ispointinoutofbounds(ground_pos);
}

function private function_f44e4fdb42ea5fcf(var_69ae03f34b85ab3a) {
  var_e9a8f1efaf95252 = "xcomp_veh_sat_mil_air_cargo_wc_supply_drop";
  plane = spawn("script_model", var_69ae03f34b85ab3a.start_point);
  plane.angles = var_69ae03f34b85ab3a.orientation;
  plane setModel(var_e9a8f1efaf95252);
  plane setCanDamage(0);
  plane.maxhealth = 100000;
  plane.health = plane.maxhealth;
  plane.var_33c252d5d0f2d65e = 5000;
  return plane;
}

function private function_2ae23272391c29a7() {
  self setscriptablepartstate("dmz_audio_explosion", "on");
  wait 1;
  self delete();
}

function function_d4b7a5d372ff7f41() {
  leveldata = airdrop::getleveldata("sat_ob_supply_drops");
  leveldata.capturestring = &"sat_ob_activities/activity_supply_drop_capture";

  if(getdvarint(@ "ob_codmas", 0) || getdvarint(@ "hash_cccd37bc48ebd5b1", 0)) {
    leveldata.basemodel = "sat_ava_storage_lootbox_01_fxanim_ob_supply_codmas";
  } else {
    leveldata.basemodel = "sat_ava_storage_lootbox_01_fxanim_ob_supply";
  }

  leveldata.mountmantlemodel = undefined;
  leveldata.supportsownercapture = 0;
  leveldata.headicon = undefined;
  leveldata.minimapicon = "ui_map_icon_jugg_drop";
  leveldata.usepriority = -1;
  leveldata.usefov = 180;
  leveldata.friendlyuseonly = 0;
  leveldata.ownerusetime = 2.5;
  leveldata.otherusetime = 2.5;
  leveldata.var_58f58ae1d854e3e4 = 1;
  leveldata.activatecallback = &function_fb6c3479f030388c;
  leveldata.capturecallback = &function_485a75456c8c1ba7;
  leveldata.destroycallback = &function_ac7efea98467d107;
  leveldata.destroyoncapture = 0;
  leveldata.isdropcrate = 1;
  leveldata.nevertimeout = 1;
  leveldata.objectid = "override_locks";
  namespace_cf9a4f547edbca10::function_e8d02650e81ea5b8("supply_drop", 12000);
}

function function_fb6c3479f030388c(isfirstactivation) {
  logstring("activate");
}

function function_485a75456c8c1ba7(player) {
  logstring("capture");
  self notify(#"hash_b17503eeedff58a8");
  calloutmarkerping::function_608710c894185549();

  if(isDefined(self.var_336fa3335fffac6a)) {
    self.var_336fa3335fffac6a setscriptablepartstate(#"smoke_signal", #"off", 0);
    self.var_336fa3335fffac6a freescriptable();
  }

  var_f7290724302e4f2 = self.var_ebdee6c72f36a868.var_7ea9cd2acef9a15a ?? 33;

  if(!self.var_ebdee6c72f36a868.var_53ffcf10b13ba246 && (utility::percent_chance(var_f7290724302e4f2) || getdvarint(@ "hash_c8b931b845f6f9df", 0))) {
    if(!utility::ispointinwater(self.origin)) {
      thread function_4b364c2364820a();
    } else {
      iprintlnbold("<dev string:x126>");
    }
  }

  if(isDefined(self.var_ebdee6c72f36a868.var_ef6f80c6b8c978b0)) {
    assert(isfunction(self.var_ebdee6c72f36a868.var_ef6f80c6b8c978b0), "<dev string:x14f>");
    self thread[[self.var_ebdee6c72f36a868.var_ef6f80c6b8c978b0]](player);
  }

  thread function_c415d6e581079b65(player);
}

function function_ac7efea98467d107(immediate) {
  logstring("destroy");
}

function private function_7fdc6b2704e00d78(item, bundle, spawnoptions) {
  if(bundle.subtype != "item_select") {
    return;
  }

  item.var_3d5f9175ae9c72f4 = 1;

  if(self.var_ebdee6c72f36a868.var_373694f1e81b1b15) {
    item function_7653c765b6c7b815();

    foreach(player in self.var_ebdee6c72f36a868.var_373694f1e81b1b15) {
      item enablescriptableplayeruse(player);
    }
  }
}

function function_c415d6e581079b65(player) {
  self notify(#"hash_b17503eeedff58a8");
  self notify(#"monitoraveragevelocityandupdate");
  airdrop::makecrateunusable();

  if(self.var_ebdee6c72f36a868.scriptkey) {
    var_6d008e54234e07b0 = function_4977dfa492fb9f8(self, player);
    var_f67995529827f79 = common_cache::function_525b81b5b46043f7(self.var_ebdee6c72f36a868.scriptkey, var_6d008e54234e07b0);
    var_2dd1a9b68c511144 = var_f67995529827f79.spawnlistname;
    var_b9f9a99edc14183d = var_f67995529827f79.spawncount;
  } else {
    var_2dd1a9b68c511144 = self.var_ebdee6c72f36a868.var_1c67e5c5413c223;
    var_b9f9a99edc14183d = self.var_ebdee6c72f36a868.var_930b0c0fc700f36a;
  }

  items = common_item::function_e36125b8d87d8baf(var_2dd1a9b68c511144, var_b9f9a99edc14183d);

  foreach(item in items) {
    common_cache::cache_additem(self, item, undefined, 0, player);
  }

  if(level.var_9afcf1fa7009bc81) {
    if(self getscriptableparthasstate(#"ob_supply_drop", #"fully_opening_unusable")) {
      self setscriptablepartstate(#"ob_supply_drop", #"fully_opening_unusable");
    }
  }

  wait 0.5;
  var_fe8bc670bd9cc44a = self getlinkedscriptableinstance();
  self.type = var_fe8bc670bd9cc44a.type;
  self.var_9441016ace29d51d = &function_7fdc6b2704e00d78;
  common_cache::function_871f547a119801cc(self, player);
  thread function_ef1b5c1ce4991a7c(180);
}

function private function_4977dfa492fb9f8(cache, player) {
  var_866803343a942a2b = undefined;

  if(utility::issharedfuncdefined(#"hash_ffee3e5d5e51da13", #"hash_b5deae02f491843f")) {
    var_866803343a942a2b = utility::callsharedfunc(#"hash_ffee3e5d5e51da13", #"hash_b5deae02f491843f", player, cache.origin);
  } else {
    var_866803343a942a2b = namespace_20068dc888f24d36::function_11635f111a5a5ae3(self.origin);
  }

  return var_866803343a942a2b;
}

function private function_8c77e13424abba61(var_e71a0fd780540551, var_ebdee6c72f36a868, activity_instance, var_718790d0a84e6fe6) {
  var_e7b18ae1138556ae = "sat_ob_supply_drops";

  if(var_ebdee6c72f36a868.var_e7b18ae1138556ae) {
    var_e7b18ae1138556ae = var_ebdee6c72f36a868.var_e7b18ae1138556ae;
  }

  crate = airdrop_crate(var_e71a0fd780540551.origin, var_e71a0fd780540551.ground_pos, (0, randomfloat(360), 0), var_e7b18ae1138556ae, var_718790d0a84e6fe6);
  crate.nevertimeout = 1;

  if(isDefined(var_ebdee6c72f36a868)) {
    crate.var_ebdee6c72f36a868 = var_ebdee6c72f36a868;
  }

  if(isDefined(activity_instance)) {
    crate.activity_instance = activity_instance;

    if(!isDefined(activity_instance.var_59af0b58285eafbc)) {
      activity_instance.var_59af0b58285eafbc = [];
    }

    activity_instance.var_59af0b58285eafbc[activity_instance.var_59af0b58285eafbc.size] = crate;
  }

  if(var_ebdee6c72f36a868.usetimeoverride) {
    crate.usetimeoverride = var_ebdee6c72f36a868.usetimeoverride;
  }

  if(isDefined(activity_instance)) {
    activity_instance notify(#"hash_40c27de397ac93e3", crate);
  }

  self.var_b175584f3ba614ab--;

  foreach(player in self.var_d26c6dba74c8a179) {
    player function_446ff087bbc41922(crate, var_ebdee6c72f36a868.var_20a60ad976cde992);
  }
}

function function_ef1b5c1ce4991a7c(var_9522501df385679d) {
  self notify(#"hash_4dfe0365bfdd6c68");
  self endon(#"hash_4dfe0365bfdd6c68");
  self endon(#"entitydeleted");
  wait var_9522501df385679d;
  deletiondelay = level.framedurationseconds;
  self physicslaunchserver((0, 0, 0), (0, 0, 0));
  airdrop::deletecrate(deletiondelay);
}

function private function_4b364c2364820a() {
  level endon(#"game_ended");

  if(isDefined(self)) {
    self.var_987667fbf7b04d39 = 1;
  }

  var_474acfbc358fe7f1 = spawnStruct();
  var_474acfbc358fe7f1.origin = self.origin;
  var_474acfbc358fe7f1.angles = self.angles;
  namespace_f30fb2b864275a6a::function_715467b4b7feb05a(var_474acfbc358fe7f1, 0, undefined, 1);
  requestid = ai_spawn_director::spawn_request(%"hash_798367700dbacfd8", self.origin, 500, 1, 1, 0, 0);

  if(self.activity_instance) {
    ai_spawn_director::function_1620300b3ffd30d6(requestid, self.activity_instance);
  }

  ai_spawn_director::function_a49c35b72d6b6fea(requestid, &function_a9ad18f3657bc746, [var_474acfbc358fe7f1]);
}

function function_a9ad18f3657bc746(request_id, user_data, data) {
  var_474acfbc358fe7f1 = user_data[0];
  namespace_f30fb2b864275a6a::function_ad1c37731b23fb82(var_474acfbc358fe7f1);
}

#using_animtree("script_model");

function function_7f3ca8cb86b04037() {
  level.scr_anim["care_package"]["ob_supply_drop_high"] = % t10_killstreak_mp_carepackage_ckpg_flyin_10500;
  level.scr_anim["care_package"]["ob_supply_drop_med"] = % t10_killstreak_mp_carepackage_ckpg_flyin_7500;
  level.scr_anim["care_package"]["ob_supply_drop_low"] = % t10_killstreak_mp_carepackage_ckpg_flyin_3000;
  level.scr_anim["care_package_chute"]["ob_supply_drop_high"] = % t10_killstreak_carepackage_parachute_flyin_10500;
  level.scr_anim["care_package_chute"]["ob_supply_drop_med"] = % t10_killstreak_mp_carepackage_parachute_flyin_7500;
  level.scr_anim["care_package_chute"]["ob_supply_drop_low"] = % t10_killstreak_mp_carepackage_parachute_flyin_3000;
}

function airdrop_crate(drop_pos, var_dfebbc263095c7d0, var_40bba9cb229b04e4, var_c3a6a3cbf96fcb4e, var_718790d0a84e6fe6) {
  var_5c169f24b21b4df8 = var_dfebbc263095c7d0 + (0, 0, 1000);
  crate = airdrop::createcrate(undefined, undefined, var_c3a6a3cbf96fcb4e, drop_pos, (0, 0, 0), var_dfebbc263095c7d0, undefined, 0, var_718790d0a84e6fe6);

  if(!isDefined(crate)) {
    return;
  }

  crate.var_336fa3335fffac6a = spawnscriptable(%"ob_supply_drop_smoke_signal", var_dfebbc263095c7d0, var_40bba9cb229b04e4);
  crate.var_336fa3335fffac6a setscriptablepartstate(#"smoke_signal", #"on", 0);
  crate.skipminimapicon = 1;
  crate.disallowheadiconid = 1;

  if(var_5c169f24b21b4df8[2] < drop_pos[2]) {
    var_6acc7b81b5df3dd9 = undefined;
    var_bd572806bee214a6 = distance(drop_pos, var_5c169f24b21b4df8);

    if(var_bd572806bee214a6 >= 10500) {
      var_6acc7b81b5df3dd9 = "ob_supply_drop_high";
    } else if(var_bd572806bee214a6 >= 7500) {
      var_6acc7b81b5df3dd9 = "ob_supply_drop_med";
    } else if(var_bd572806bee214a6 >= 3000) {
      var_6acc7b81b5df3dd9 = "ob_supply_drop_low";
    }

    if(isDefined(var_6acc7b81b5df3dd9)) {
      var_9cea7a6e42040b1d = 1000;
      var_a93248e0ef403f61 = rotatevector((-4, 0, 0), var_40bba9cb229b04e4);
      var_ce86dff462e628c7 = spawn("script_model", var_5c169f24b21b4df8 + (0, 0, var_9cea7a6e42040b1d) + var_a93248e0ef403f61);
      var_ce86dff462e628c7.angles = var_40bba9cb229b04e4;
      var_ce86dff462e628c7 setModel("tag_origin");
      var_357b4309a25f6f49 = spawn("script_model", var_5c169f24b21b4df8 + (0, 0, var_9cea7a6e42040b1d));
      var_357b4309a25f6f49.angles = var_40bba9cb229b04e4;
      var_357b4309a25f6f49 setModel("tag_origin");
      crate.animname = "care_package";
      crate.dropanim = level.scr_anim[crate.animname][var_6acc7b81b5df3dd9];
      crate.animlength = getanimlength(crate.dropanim);
      crate animation::setanimtree();
      chute = spawn("script_model", crate.origin);
      chute.angles = crate.angles;
      chute.animname = "care_package_chute";
      chute.dropanim = level.scr_anim[chute.animname][var_6acc7b81b5df3dd9];
      chute.animlength = getanimlength(chute.dropanim);
      chute setModel("sat_ava_decor_parachute_guild");
      chute animation::setanimtree();
      var_ce86dff462e628c7 thread animation::anim_single_solo(crate, var_6acc7b81b5df3dd9);
      var_357b4309a25f6f49 thread animation::anim_single_solo(chute, var_6acc7b81b5df3dd9);
      crate thread airdrop::watchbrc130aidropcrateanimend();
      chute thread airdrop::watchbrc130airdropchuteanimend(var_357b4309a25f6f49);
    } else {
      crate airdrop::cratephysicson();
    }
  } else {
    crate airdrop::cratephysicson();
  }

  return crate;
}

function function_38451560ba66ba26() {
  level endon(#"game_ended");

  while(true) {
    if(getdvarint(@ "hash_32811f60cf13efa7", 0)) {
      setDvar(@ "hash_32811f60cf13efa7", 0);
      pos = level.players[0].origin + vectorNormalize(anglesToForward(level.players[0].angles)) * 100;
      var_5317be062b4be285 = level.players[0].angles[1];
      var_2526b634d2c7c4ed = {};
      var_2526b634d2c7c4ed.scriptkey = "<dev string:x15e>";
      thread function_989989bf968b8c87(pos, var_5317be062b4be285, 1, var_2526b634d2c7c4ed, undefined, level.players);
    }

    if(getdvarint(@ "hash_45ee098a587f6f17", 0)) {
      setDvar(@ "hash_45ee098a587f6f17", 0);
      level notify(#"hash_c63b0e6d65853182");
    }

    wait 0.2;
  }
}

function function_5c35af8a184bcc5a(var_69ae03f34b85ab3a, var_8cca4e706a046067) {
  level endon(#"game_ended");
  level endon(#"hash_c63b0e6d65853182");

  while(true) {
    if(getdvarint(@ "hash_c2b45c3b00f0a452", 0)) {
      line(var_69ae03f34b85ab3a.start_point, var_69ae03f34b85ab3a.end_point, (1, 1, 1), 1, 0, level.frameduration);
      utility::draw_circle(var_69ae03f34b85ab3a.var_5290e343e7cabade, var_8cca4e706a046067, (1, 1, 1), 1, 0, level.frameduration);
    }

    waitframe();
  }
}

function function_8af5d8ae26494eae() {
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"hash_c06f0cbf51c2eaf");

  while(true) {
    if(getdvarint(@ "hash_94ca1791a58ba473", 0)) {
      setDvar(@ "hash_94ca1791a58ba473", 0);
      function_2ae23272391c29a7();
      break;
    }

    wait 1;
  }
}

function function_5118fbfd021caa8f(start_pos, ground_pos, var_766bb2277dedc159, var_10e63f7ad99aee27) {
  level endon(#"game_ended");
  level endon(#"hash_c63b0e6d65853182");
  var_2de83b91ebc99054 = var_766bb2277dedc159 ? (0, 1, 0) : (1, 0, 0);

  while(true) {
    if(getdvarint(@ "hash_f058514d0639fe92", 0)) {
      line(ground_pos, start_pos, var_2de83b91ebc99054, 1, 0, level.frameduration);
      sphere(ground_pos, 50, var_2de83b91ebc99054, 0, level.frameduration);
      print3d(ground_pos, "<dev string:x171>" + var_10e63f7ad99aee27 + "<dev string:x182>", var_2de83b91ebc99054, 1, 2, level.frameduration, 1);
    }

    waitframe();
  }
}

# /