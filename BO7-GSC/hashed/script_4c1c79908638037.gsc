/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4c1c79908638037.gsc
*********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\intel.gsc;
#using script_49e4a4c208f44b76;
#using scripts\common\ae_utility;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\script;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\calloutmarkerping;
#using scripts\mp\challenges;
#using scripts\mp\hud_message;
#using scripts\mp\loot\common_item;

#namespace intel;

function private autoexec __init__system__() {
  system::register(#"zombie_intel", #"intel", &function_292028f7d50e12e2, &function_5e1870afd447ba37);
}

function function_292028f7d50e12e2() {
  if(!function_9667aa0d2bf114bb()) {
    return;
  }

  function_c1df74e26817e678(game_utility::getmapname());
  callback::add(#"player_connect", &function_1c077eb1ecd1777e);
  callback::add(#"player_disconnect", &on_disconnect);
  callback::add(#"player_spawned", &function_f556df84f573f3b5);
  utility::registersharedfunc(#"intel", #"collect_intel", &function_70a6635dea625389);
  utility::registersharedfunc(#"intel", #"hash_e95998f599062eec", &function_785e4b26cccb3955);
}

function function_5e1870afd447ba37() {
  if(!function_9667aa0d2bf114bb()) {
    return;
  }

  utility::flag_wait("scriptables_ready");
  waittillframeend();
  level thread function_d1d3d28380512d69();

  level thread function_508766ab9e98c74f();

  utility::registersharedfunc(#"intel", #"hash_76f07314b4b9a458", &function_3785d1a8cfde0196);
  utility::registersharedfunc(#"intel", #"hash_17eca9ecf2f99e4c", &function_45e54c5e25f5957a);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_f3b5cabd9ba10c27", &function_facdfefc1c0f0318);
}

function private function_3785d1a8cfde0196(var_655da25e7735931a) {
  return self getplayerdata(level.var_6f9b00680ed002d8, "zombieIntel", var_655da25e7735931a) || arraycontains(self.var_494c972f36b38d9e, getxhash(var_655da25e7735931a));
}

function private function_45e54c5e25f5957a(var_655da25e7735931a, value) {
  return self setplayerdata(level.var_6f9b00680ed002d8, "zombieIntel", var_655da25e7735931a, value);
}

function private function_2f537c7b0d64b082(s_intel) {
  if(!isDefined(s_intel.season) || s_intel.season <= level.var_1929d52bee550c97) {
    return true;
  }

  return false;
}

function private function_1c077eb1ecd1777e(params) {
  self.var_494c972f36b38d9e = [];
  self.var_1da75b5b0386a82 = [];

  if(!isDefined(self.var_cf7679a4425c10b3)) {
    self.var_cf7679a4425c10b3 = 0;
  }

  utility::callsharedfunc(#"intel", #"hash_fc1a7c219c214e16", params);
}

function private on_disconnect(params) {
  if(isarray(self.var_1da75b5b0386a82)) {
    foreach(var_3674021984a150ba in self.var_1da75b5b0386a82) {
      if(isDefined(var_3674021984a150ba)) {
        var_3674021984a150ba delete();
      }
    }
  }

  self.var_1da75b5b0386a82 = undefined;

  if(level.var_d269a296de42db6b) {
    foreach(var_6a51760efdd9cc26 in level.var_d269a296de42db6b) {
      if(isstruct(var_6a51760efdd9cc26)) {
        if(isarray(var_6a51760efdd9cc26.var_6a35211b3039b6be)) {
          foreach(mdl_intel in var_6a51760efdd9cc26.var_6a35211b3039b6be) {
            if(mdl_intel.owningplayer == self) {
              mdl_intel freescriptable();
            }
          }

          var_6a51760efdd9cc26.var_6a35211b3039b6be = function_5713d46873b29625(var_6a51760efdd9cc26.var_6a35211b3039b6be);
        }
      }
    }
  }

  if(level.var_bb461868542d6ed3) {
    level.var_bb461868542d6ed3 = function_5713d46873b29625(level.var_bb461868542d6ed3);
  }
}

function function_f556df84f573f3b5(params) {
  if(utility::flag("spawn_intel_at_start_complete") && !self.var_b11b148d61fd3147) {
    foreach(var_1cc6447fd69b0bbd in level.var_d269a296de42db6b) {
      if(isstruct(var_1cc6447fd69b0bbd)) {
        if(isDefined(var_1cc6447fd69b0bbd.var_7a0f0020cf8738fc)) {
          function_b5b0f2028390608c(var_1cc6447fd69b0bbd, undefined, undefined, undefined, undefined, var_1cc6447fd69b0bbd.v_landing);
        }
      }
    }
  }

  self.var_b11b148d61fd3147 = 1;
}

function function_6ba0f4cc512549dc(itembundlename, func) {
  level.var_14030c25357c4890[itembundlename] = func ?? &function_bbcaa0902ce64bf9;
}

function function_bbcaa0902ce64bf9(spawnoptions) {
  spawnoptions.var_c580c0e8b49f1fcc = 1;
  spawnoptions.var_fd47e835523b473f = 1;
  spawnoptions.var_8bb8a5f40b911466 = 1;
  spawnoptions.critical = 1;
  spawnoptions.var_4a4b419f66681601 = [self];
  return spawnoptions;
}

function function_d1d3d28380512d69() {
  if(utility::flag_exist("begin_round_logic")) {
    utility::flag_wait("begin_round_logic");
  }

  foreach(var_1cc6447fd69b0bbd in level.var_d269a296de42db6b) {
    if(!isDefined(var_1cc6447fd69b0bbd.var_6a35211b3039b6be)) {
      function_b5b0f2028390608c(var_1cc6447fd69b0bbd);
    }
  }

  utility::flag_set("spawn_intel_at_start_complete");
}

function function_26a590a81bb1e5af(player) {
  if(player.interactions_disabled) {
    return;
  }

  switch (self.s_intel.inteltype) {
    case #"audiolog":
      break;
    case #"document":
      break;
    case #"artifact":
      break;
  }

  if(!isDefined(var_7a0f0020cf8738fc)) {
    var_7a0f0020cf8738fc = self.s_intel.ref;
  }

  player thread function_70a6635dea625389(var_7a0f0020cf8738fc, self);
}

function private function_70a6635dea625389(var_7a0f0020cf8738fc, mdl_intel, var_33772b9667e1f2ab, var_a5152c5330adb9e3 = 0) {
  player = self;
  s_intel = mdl_intel.s_intel ?? level.var_b15dba0426867c77[getxhash(var_7a0f0020cf8738fc)];

  if(player function_fdcc9f225c17a22f(var_7a0f0020cf8738fc)) {
    if(mdl_intel.var_7c9b22441aa0927b) {
      level notify(#"hash_30343364f2f8a3ab", var_7a0f0020cf8738fc);
      player callback::callback(#"hash_4228c0dfe35c7523", {
        #s_intel: s_intel, #mdl_intel: mdl_intel, #var_7a0f0020cf8738fc: var_7a0f0020cf8738fc
      });

      if(!isDefined(mdl_intel.owningplayer) || mdl_intel.owningplayer == player) {
        mdl_intel disablescriptableplayeruse(player);
      }

      player function_6a62df1b25709a7a(s_intel, var_33772b9667e1f2ab ?? mdl_intel);

      if(isPlayer(player)) {
        player callback::callback(#"hash_875577910e58057b", {
          #mdl_intel: mdl_intel, #var_7a0f0020cf8738fc: var_7a0f0020cf8738fc
        });
      }

      if(isDefined(mdl_intel) && isDefined(player) && (!isDefined(mdl_intel.owningplayer) || mdl_intel.owningplayer == player)) {
        mdl_intel enablescriptableplayeruse(player);
      }

      return;
    }

    if(isDefined(mdl_intel) && mdl_intel isscriptableinstance() && !mdl_intel.var_95a19d89db760e0f) {
      mdl_intel function_708fc834ab7190d8(player);
    }

    return;
  }

  var_b77051a4f72b5b81 = getarraykeys(level.var_b15dba0426867c77);
  assert(arraycontains(var_b77051a4f72b5b81, getxhash(var_7a0f0020cf8738fc)), getxhashsourcename(var_7a0f0020cf8738fc) + "<dev string:x24>");

  if(isDefined(mdl_intel)) {
    mdl_intel disablescriptableplayeruse(player);
  }

  player function_7cbc58e95af2300c(var_7a0f0020cf8738fc);
  var_7a0f0020cf8738fc = getxhash(var_7a0f0020cf8738fc);
  player playRumbleOnEntity("damage_heavy");
  player.var_494c972f36b38d9e = arraycombineunique(player.var_494c972f36b38d9e, [var_7a0f0020cf8738fc]);
  level notify(#"intel_collected", var_7a0f0020cf8738fc);
  player notify(#"intel_collected", var_7a0f0020cf8738fc);
  player callback::callback(#"hash_476fcd5501956e2c", {
    #s_intel: s_intel, #mdl_intel: mdl_intel, #var_7a0f0020cf8738fc: var_7a0f0020cf8738fc
  });
  type_index = 0;

  switch (s_intel.inteltype) {
    case #"audiolog":
      type_index = 0;

      if(isDefined(mdl_intel)) {
        mdl_intel utility::function_7c10ea82c1e305b8(var_7a0f0020cf8738fc, "collected");
      }

      level notify(#"hash_30343364f2f8a3ab", var_7a0f0020cf8738fc);
      player callback::callback(#"hash_4228c0dfe35c7523", {
        #s_intel: s_intel, #mdl_intel: mdl_intel, #var_7a0f0020cf8738fc: var_7a0f0020cf8738fc
      });
      break;
    case #"document":
      type_index = 1;
      break;
    case #"artifact":
      type_index = 2;
      break;
  }

  player setclientomnvar("collected_intel_type", type_index);
  player thread hud_message::showsplash("zm_intel_splash");
  var_9a9ea5863769a026 = mdl_intel && mdl_intel isscriptableinstance() && !mdl_intel getscriptableisreserved();

  if(var_9a9ea5863769a026) {
    newitembundle = getscriptbundle(mdl_intel.s_intel.itemspawnentry);
    itemdata = common_item::function_a48ae6cbf7e8c2d5(mdl_intel);
    player common_item::function_2e0436a8625e3515(newitembundle, 1, itemdata);
  }

  currentprogress = player function_54b709e97f690761();
  totalprogress = level.var_34153452a8dfb6e2;

  iprintln("<dev string:x43>" + player getentitynumber() + "<dev string:x4b>" + getxhashsourcename(var_7a0f0020cf8738fc));

  level.var_5e8c1b99eb6194bb[var_7a0f0020cf8738fc][player.name] = 1;

  if(!var_a5152c5330adb9e3) {
    player function_6a62df1b25709a7a(s_intel, var_33772b9667e1f2ab ?? mdl_intel);

    if(isPlayer(player)) {
      player callback::callback(#"hash_875577910e58057b", {
        #mdl_intel: mdl_intel, #var_7a0f0020cf8738fc: var_7a0f0020cf8738fc
      });
    }
  }

  if(isPlayer(player)) {
    level.var_5e8c1b99eb6194bb[var_7a0f0020cf8738fc][player.name] = undefined;
  }

  if(isDefined(mdl_intel) && isDefined(player)) {
    if(mdl_intel.var_7c9b22441aa0927b) {
      mdl_intel enablescriptableplayeruse(player);
    } else if(var_9a9ea5863769a026) {
      waitframe();
      mdl_intel enablescriptableplayeruse(player);
    }
  }

  if(isDefined(mdl_intel) && !mdl_intel.var_95a19d89db760e0f) {
    if(mdl_intel.var_7a65426f252841e7 || function_1ba3132f2aafe8cc(var_7a0f0020cf8738fc)) {
      mdl_intel function_708fc834ab7190d8(player);
    }
  }
}

function function_708fc834ab7190d8(player) {
  waitframe();

  if(!isDefined(self)) {
    return;
  }

  if(isPlayer(player)) {
    self disablescriptableplayeruse(player);
  }

  calloutmarkerping::function_608710c894185549();
  self notify(#"death");

  if(self getscriptableisreserved()) {
    level.var_bb461868542d6ed3 = arrayremove(level.var_bb461868542d6ed3, self);
    self freescriptable();
    return;
  }

  utility::function_7c10ea82c1e305b8(self.type, "hidden");
}

function function_8bfd8f2f145dbf46(usable, player) {
  if(player.interactions_disabled) {
    return {
      #string: &"", #type: "HINT_NOICON"};
  }

  if(isDefined(usable.s_intel.ref) && player function_fdcc9f225c17a22f(usable.s_intel.ref) && !usable.var_7c9b22441aa0927b) {
    return {
      #string: &"", #type: "HINT_NOICON"};
  }

  if(isDefined(usable.s_intel.inteltype)) {
    switch (usable.s_intel.inteltype) {
      case #"audiolog":
        var_bb17ad0901a02c1e = "ui_icon_zm_ping_door_buy";
        var_92a971264c380be7 = &"zombie_intel/audiolog_use";
        var_9cab7f8c2a2ac8f5 = &"zombie_intel/play";
        break;
      case #"document":
        var_bb17ad0901a02c1e = "ui_icon_zm_ping_door_buy";
        var_92a971264c380be7 = &"zombie_intel/document_use";
        var_9cab7f8c2a2ac8f5 = &"zombie_intel/pick_up";
        break;
      case #"artifact":
        var_bb17ad0901a02c1e = "ui_icon_zm_ping_door_buy";
        var_92a971264c380be7 = &"zombie_intel/artifact_use";
        var_9cab7f8c2a2ac8f5 = &"zombie_intel/pick_up";
        break;
    }

    obj = {
      #icon: var_bb17ad0901a02c1e, #description: usable.s_intel.title, #title: var_92a971264c380be7, #buttoncallout: var_9cab7f8c2a2ac8f5, #string: var_9cab7f8c2a2ac8f5, #type: "HINT_BUTTON"};
    return obj;
  }

  return {
    #string: &"", #type: "HINT_NOICON"};
}

function function_b5b0f2028390608c(var_1cc6447fd69b0bbd, str_targetname, v_pos, v_ang, var_7a0f0020cf8738fc, v_landing, var_1da057ed47f25cec = 0) {
  if(!function_9667aa0d2bf114bb()) {
    return;
  }

  if(isDefined(str_targetname)) {
    var_1cc6447fd69b0bbd = utility::getStruct(str_targetname, "targetname");
  } else if(isDefined(v_pos) && isDefined(v_ang)) {
    var_d981cebbe5db0ec0 = level.gametypebundle.var_a71d509872cb6ef2;

    if(!isDefined(var_d981cebbe5db0ec0)) {
      var_d981cebbe5db0ec0 = "zombie_intel";
    }

    var_1cc6447fd69b0bbd = {
      #script_noteworthy: var_d981cebbe5db0ec0, #angles: v_ang, #origin: v_pos
    };
    level.var_d269a296de42db6b[level.var_d269a296de42db6b.size] = var_1cc6447fd69b0bbd;
  }

  if(!isDefined(var_1cc6447fd69b0bbd)) {
    return;
  }

  if(!isDefined(var_1cc6447fd69b0bbd.var_7a0f0020cf8738fc)) {
    var_1cc6447fd69b0bbd.var_7a0f0020cf8738fc = var_7a0f0020cf8738fc ?? var_1cc6447fd69b0bbd.script_string;
  }

  if(!function_5ae39d4fc4cb05d0(var_1cc6447fd69b0bbd.var_7a0f0020cf8738fc)) {
    return;
  }

  var_1cc6447fd69b0bbd.var_7dd7438ecf1ee987 = level.var_b15dba0426867c77[getxhash(var_1cc6447fd69b0bbd.var_7a0f0020cf8738fc)].inteltype;
  s_intel = level.var_b15dba0426867c77[getxhash(var_1cc6447fd69b0bbd.var_7a0f0020cf8738fc)];

  if(!isDefined(var_1cc6447fd69b0bbd.var_6a35211b3039b6be)) {
    var_1cc6447fd69b0bbd.var_6a35211b3039b6be = [];
  }

  var_af3dbcd37ee30a3 = [];

  if(isstruct(var_1cc6447fd69b0bbd)) {
    var_d5e0991d50120446 = [];

    foreach(player in level.players) {
      if(!player function_fdcc9f225c17a22f(var_1cc6447fd69b0bbd.var_7a0f0020cf8738fc) || var_1da057ed47f25cec) {
        if(isarray(var_1cc6447fd69b0bbd.var_6a35211b3039b6be)) {
          var_a9cce3f832f17ca8 = 0;

          foreach(mdl_intel in var_1cc6447fd69b0bbd.var_6a35211b3039b6be) {
            if(mdl_intel.var_7a65426f252841e7 && mdl_intel.owningplayer === player) {
              var_a9cce3f832f17ca8 = 1;
            }
          }

          if(!var_a9cce3f832f17ca8) {
            var_d5e0991d50120446[var_d5e0991d50120446.size] = player;
          }

          continue;
        }

        var_d5e0991d50120446[var_d5e0991d50120446.size] = player;
      }
    }

    if(!var_d5e0991d50120446.size) {
      return;
    }

    if(isDefined(v_landing)) {
      sphere(var_1cc6447fd69b0bbd.origin, 8, (1, 1, 1), undefined, 200);
      line(var_1cc6447fd69b0bbd.origin, v_landing, (1, 1, 1), 1, undefined, 200);
      sphere(v_landing, 8, (1, 1, 1), undefined, 200);
    }

    if(isDefined(s_intel.itemspawnentry)) {
      itembundle = getscriptbundle(s_intel.itemspawnentry);

      if(isDefined(v_landing)) {
        spawnoptions = common_item::function_f5dfaa3bbdf99a33(v_landing, var_1cc6447fd69b0bbd.origin, var_1cc6447fd69b0bbd.angles);
      } else {
        spawnoptions = common_item::function_bc5ff2958b71a708(var_1cc6447fd69b0bbd.origin, var_1cc6447fd69b0bbd.angles);
      }

      spawnoptions.var_fd47e835523b473f = 1;
      spawnoptions.var_c580c0e8b49f1fcc = 1;
      spawnoptions.critical = 1;
      spawnoptions.var_8bb8a5f40b911466 = 1;
      spawnoptions.var_4a4b419f66681601 = var_d5e0991d50120446;
      var_af3dbcd37ee30a3 = common_item::function_61c2c0251e742ffd(itembundle, undefined, spawnoptions);

      if(!isarray(var_af3dbcd37ee30a3)) {
        var_af3dbcd37ee30a3 = [var_af3dbcd37ee30a3];
      }

      var_1cc6447fd69b0bbd.var_6a35211b3039b6be = arraycombineunique(var_1cc6447fd69b0bbd.var_6a35211b3039b6be, var_af3dbcd37ee30a3);
      var_1cc6447fd69b0bbd.mdl_intel = var_1cc6447fd69b0bbd.var_6a35211b3039b6be[0];
    } else {
      assertmsg("<dev string:x57>" + var_1cc6447fd69b0bbd.var_7a0f0020cf8738fc);
    }

    if(isDefined(v_landing)) {
      var_1cc6447fd69b0bbd.v_landing = v_landing;
    }
  } else {
    var_1cc6447fd69b0bbd utility::function_7c10ea82c1e305b8(var_1cc6447fd69b0bbd.type, "visible");
    var_1cc6447fd69b0bbd.var_fd47e835523b473f = 1;
    var_1cc6447fd69b0bbd.critical = 1;
    var_1cc6447fd69b0bbd.var_8bb8a5f40b911466 = 1;
    var_1cc6447fd69b0bbd.var_95a19d89db760e0f = 1;
    var_af3dbcd37ee30a3 = [var_1cc6447fd69b0bbd];
    var_1cc6447fd69b0bbd.var_6a35211b3039b6be = arraycombineunique(var_1cc6447fd69b0bbd.var_6a35211b3039b6be, var_af3dbcd37ee30a3);
    var_1cc6447fd69b0bbd.mdl_intel = var_1cc6447fd69b0bbd.var_6a35211b3039b6be[0];
  }

  if(var_1cc6447fd69b0bbd.var_7dd7438ecf1ee987 == #"audiolog" && var_1da057ed47f25cec) {
    if(isarray(var_1cc6447fd69b0bbd.var_6a35211b3039b6be)) {
      foreach(mdl_intel in var_1cc6447fd69b0bbd.var_6a35211b3039b6be) {
        mdl_intel.var_7c9b22441aa0927b = 1;
      }
    } else {
      var_1cc6447fd69b0bbd.mdl_intel.var_7c9b22441aa0927b = 1;
    }
  }

  if(isarray(var_1cc6447fd69b0bbd.var_6a35211b3039b6be)) {
    level.var_bb461868542d6ed3 = arraycombineunique(level.var_bb461868542d6ed3, var_1cc6447fd69b0bbd.var_6a35211b3039b6be);

    foreach(mdl_intel in var_1cc6447fd69b0bbd.var_6a35211b3039b6be) {
      if(isDefined(mdl_intel)) {
        mdl_intel.s_intel = s_intel;
        mdl_intel function_e81cd96cc78f1aa5(0);
      }
    }
  }

  foreach(var_b0028c9393a5d98b in var_af3dbcd37ee30a3) {
    entnum = isDefined(var_b0028c9393a5d98b.owningplayer) ? var_b0028c9393a5d98b.owningplayer getentitynumber() : "none";
    logstring("====Intel Spawned: " + var_1cc6447fd69b0bbd.var_7a0f0020cf8738fc + " at " + var_1cc6447fd69b0bbd.origin + " at time " + gettime() + " for owning player " + entnum);
  }

  if(s_intel.inteltype == #"audiolog") {
    if(isarray(var_1cc6447fd69b0bbd.var_6a35211b3039b6be)) {
      foreach(mdl_intel in var_1cc6447fd69b0bbd.var_6a35211b3039b6be) {
        mdl_intel.var_95a19d89db760e0f = 1;
      }
    }
  }

  return var_1cc6447fd69b0bbd;
}

function function_e81cd96cc78f1aa5(var_286f5f1fb9b253e4 = 1) {
  self.disable_dragged = !var_286f5f1fb9b253e4;
}

function function_6a62df1b25709a7a(s_intel, var_33772b9667e1f2ab = self) {
  var_7a0f0020cf8738fc = s_intel.ref;
  self endon(#"hash_497eab2ef470d568");

  if(self issplitscreenplayer()) {
    foreach(other_player in level.players) {
      if(self === other_player) {
        continue;
      }

      if(self getothersplitscreenplayer() === other_player && level.var_5e8c1b99eb6194bb[var_7a0f0020cf8738fc][other_player.name]) {
        var_19b07e0e97e87ea4 = 1;
        break;
      }
    }
  }

  if(isarray(var_33772b9667e1f2ab.var_fbb0bf1ffd339091) && var_33772b9667e1f2ab.var_fbb0bf1ffd339091.size) {
    foreach(var_9370c106aae0d55b in var_33772b9667e1f2ab.var_fbb0bf1ffd339091) {
      var_33772b9667e1f2ab stopsounds();
    }

    var_33772b9667e1f2ab.var_fbb0bf1ffd339091 = [];
  }

  if(isDefined(var_33772b9667e1f2ab.origin) && (var_33772b9667e1f2ab utility::function_de1f80d93273abf5() && !var_33772b9667e1f2ab getscriptableparthasstate("audio", "on") || !var_33772b9667e1f2ab utility::function_de1f80d93273abf5())) {
    playsoundatpos(var_33772b9667e1f2ab.origin + (0, 0, 50), #"hash_b3c22ae8343ee2b5");
  }

  var_17dd6a7d50e51303 = var_33772b9667e1f2ab utility::function_7c10ea82c1e305b8("audio", "on");

  if(var_17dd6a7d50e51303) {
    wait 1;
  }

  if(isarray(s_intel.var_eda3378ac504bc39) && s_intel.var_eda3378ac504bc39.size) {
    foreach(var_5dbf98f197b02dc9 in s_intel.var_eda3378ac504bc39) {
      if(!isDefined(var_5dbf98f197b02dc9.alias)) {
        assertmsg("<dev string:x86>" + getxhashsourcename(s_intel.ref));
        continue;
      }

      if(!soundexists(var_5dbf98f197b02dc9.alias)) {
        assertmsg("<dev string:xa7>" + getxhashsourcename(var_5dbf98f197b02dc9.alias) + "<dev string:xb4>" + getxhashsourcename(s_intel.ref) + "<dev string:xb9>");
        continue;
      }

      if(!isPlayer(self)) {
        break;
      }

      var_17dd6a7d50e51303 = 1;

      if(isDefined(var_5dbf98f197b02dc9.delaybefore)) {
        wait var_5dbf98f197b02dc9.delaybefore;
      }

      if(!isPlayer(self)) {
        break;
      }

      if(!isDefined(self.var_1da75b5b0386a82[var_7a0f0020cf8738fc])) {
        self.var_1da75b5b0386a82[var_7a0f0020cf8738fc] = utility::spawn_tag_origin(var_33772b9667e1f2ab.origin, var_33772b9667e1f2ab.angles);
      }

      self.var_1da75b5b0386a82[var_7a0f0020cf8738fc].origin = var_33772b9667e1f2ab.origin;
      self.var_1da75b5b0386a82[var_7a0f0020cf8738fc].angles = var_33772b9667e1f2ab.angles;
      n_wait = utility::function_6f5d2e1f1ff70482(lookupsoundlength(var_5dbf98f197b02dc9.alias, 1));
      var_8b34ac0c8f69ecff = 0.5;

      if(isDefined(var_5dbf98f197b02dc9.waittimeoverride)) {
        n_wait = var_5dbf98f197b02dc9.waittimeoverride;
        var_8b34ac0c8f69ecff = 0;
      } else if(isDefined(var_5dbf98f197b02dc9.waittimenegative)) {
        n_wait -= var_5dbf98f197b02dc9.waittimenegative;
        var_8b34ac0c8f69ecff = 0;
      }

      namespace_9d8e359c3b1041e5::playsoundtoplayersharedfunc(var_5dbf98f197b02dc9.alias, self, self.var_1da75b5b0386a82[var_7a0f0020cf8738fc]);

      foreach(other_player in level.players) {
        if(other_player == self) {
          continue;
        }

        if(other_player getspectatingplayer() == self) {
          other_player namespace_9d8e359c3b1041e5::playsoundtoplayersharedfunc(var_5dbf98f197b02dc9.alias, other_player, self.var_1da75b5b0386a82[var_7a0f0020cf8738fc]);
        }
      }

      wait max(n_wait + var_8b34ac0c8f69ecff, 0);

      if(isDefined(var_5dbf98f197b02dc9.delayafter)) {
        wait var_5dbf98f197b02dc9.delayafter;
      }
    }

    if(isDefined(self.var_1da75b5b0386a82[var_7a0f0020cf8738fc])) {
      self.var_1da75b5b0386a82[var_7a0f0020cf8738fc] delete();
    }
  }

  if(isDefined(var_33772b9667e1f2ab)) {
    var_33772b9667e1f2ab utility::function_7c10ea82c1e305b8("audio", "off");
  }

  if(var_17dd6a7d50e51303) {
    waitframe();
  }
}

function function_5ac74c7d9763e7d7(var_7dd7438ecf1ee987) {
  if(isDefined(level.var_a2d1850dcd377888)) {
    var_7a0f0020cf8738fc = level.var_a2d1850dcd377888;
    level.var_a2d1850dcd377888 = undefined;
    return var_7a0f0020cf8738fc;
  }

  var_81aba5590d5d1644 = function_e5b0fcaefcd28f1e(var_7dd7438ecf1ee987);

  if(!isarray(var_81aba5590d5d1644) || !var_81aba5590d5d1644.size) {
    println("<dev string:xdd>" + getxhashsourcename(var_7dd7438ecf1ee987) + "<dev string:xfc>");
    return;
  }

  foreach(s_intel in var_81aba5590d5d1644) {
    if(!function_fdcc9f225c17a22f(s_intel.ref)) {
      return s_intel.ref;
    }
  }
}

function function_39bf7a56e562b1d4(var_7dd7438ecf1ee987) {
  var_81aba5590d5d1644 = function_e5b0fcaefcd28f1e(var_7dd7438ecf1ee987);

  foreach(s_intel in var_81aba5590d5d1644) {
    if(!function_fdcc9f225c17a22f(s_intel.ref)) {
      return false;
    }
  }

  return true;
}

function private function_45e5ea91f4e97980() {
  if(level.var_f3193f12264178cd.size > 0) {
    return level.var_f3193f12264178cd;
  }

  var_f3193f12264178cd = [];
  var_f3193f12264178cd[#"zmintel_t10_quartz_document_3"] = ae_utility::function_2d1565a236387b2(#"zm_intel_bitfield", #"zmintel_t10_quartz_document_3");
  var_f3193f12264178cd[#"zmintel_t10_quartz_document_4"] = ae_utility::function_2d1565a236387b2(#"zm_intel_bitfield", #"zmintel_t10_quartz_document_4");
  var_f3193f12264178cd[#"zmintel_t10_quartz_document_5"] = ae_utility::function_2d1565a236387b2(#"zm_intel_bitfield", #"zmintel_t10_quartz_document_5");
  var_f3193f12264178cd[#"zmintel_t10_quartz_document_6"] = ae_utility::function_2d1565a236387b2(#"zm_intel_bitfield", #"zmintel_t10_quartz_document_6");
  var_f3193f12264178cd[#"zmintel_t10_quartz_artifact_1"] = ae_utility::function_2d1565a236387b2(#"zm_intel_bitfield", #"zmintel_t10_quartz_artifact_1");
  var_f3193f12264178cd[#"zmintel_t10_quartz_audiolog_2"] = ae_utility::function_2d1565a236387b2(#"zm_intel_bitfield", #"zmintel_t10_quartz_audiolog_2");
  var_f3193f12264178cd[#"zmintel_t10_quartz_audiolog_5"] = ae_utility::function_2d1565a236387b2(#"zm_intel_bitfield", #"zmintel_t10_quartz_audiolog_5");
  var_f3193f12264178cd[#"zmintel_t10_quartz_audiolog_6"] = ae_utility::function_2d1565a236387b2(#"zm_intel_bitfield", #"zmintel_t10_quartz_audiolog_6");
  var_f3193f12264178cd[#"zmintel_t10_quartz_audiolog_9"] = ae_utility::function_2d1565a236387b2(#"zm_intel_bitfield", #"zmintel_t10_quartz_audiolog_9");
  var_f3193f12264178cd[#"zmintel_t10_quartz_audiolog_14"] = ae_utility::function_2d1565a236387b2(#"zm_intel_bitfield", #"zmintel_t10_quartz_audiolog_14");
  var_f3193f12264178cd[#"zmintel_t10_quartz_audiolog_15"] = ae_utility::function_2d1565a236387b2(#"zm_intel_bitfield", #"zmintel_t10_quartz_audiolog_15");
  var_f3193f12264178cd[#"zmintel_t10_quartz_document_1"] = ae_utility::function_2d1565a236387b2(#"zm_intel_bitfield", #"zmintel_t10_quartz_document_1");
  var_f3193f12264178cd[#"zmintel_t10_quartz_document_7"] = ae_utility::function_2d1565a236387b2(#"zm_intel_bitfield", #"zmintel_t10_quartz_document_7");
  var_f3193f12264178cd[#"zmintel_t10_quartz_document_10"] = ae_utility::function_2d1565a236387b2(#"zm_intel_bitfield", #"zmintel_t10_quartz_document_10");
  level.var_f3193f12264178cd = var_f3193f12264178cd;
  return var_f3193f12264178cd;
}

function function_785e4b26cccb3955(player, intel) {
  if(!challenges::challengesenabled()) {
    return;
  }

  if(!isPlayer(player)) {
    return;
  }

  if(getdvarint(@ "hash_eba284bc321f1afe", 1) == 0) {
    return;
  }

  var_7a0f0020cf8738fc = getxhash(intel.var_7a0f0020cf8738fc);
  var_34c2be1201c6ab0c = function_45e5ea91f4e97980();
  var_1535d65bb077d44a = challenges::function_a23641f33e985edb(0, var_34c2be1201c6ab0c[var_7a0f0020cf8738fc]);
  aeeventname = #"zm_intel_collect";
  aeeventid = ae_utility::function_8645a430dc4bffb9(aeeventname);
  gamemode = challenges::getchallengegamemode();
  gametype = challenges::function_9edd00e9e48c0821();

  if(intel.mdl_intel) {
    lootid = common_item::function_6d301ac91c3cd13d(intel.mdl_intel);
  }

  if(!isDefined(lootid) && isDefined(intel.s_intel.ref)) {
    lootid = common_item::items_getlootidfromref(intel.s_intel.ref);
  }

  if(!isDefined(lootid)) {
    script::demoforcesre("Failed to get intel '" + intel.var_7a0f0020cf8738fc + "' lootID for AE Event '" + aeeventname + "'. This is bad, it means players will lose this progression data!");
  }

  eventparams = [];
  eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"version")] = 1;
  eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"gamemode")] = gamemode;
  eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"gametype")] = gametype;
  eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"zm_intel_bitfield")] = var_1535d65bb077d44a;
  eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"loot_id")] = lootid;
  player function_2e45314624fdfdb8(aeeventid, eventparams);
}

function private function_508766ab9e98c74f() {
  devgui::function_9082edeb5db93280("<dev string:xfe>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x108>", "<dev string:x114>", &function_36123c5b7dbaacc6, 1);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x126>", "<dev string:x143>", &function_2b260f506e11eb53);

  foreach(var_c730435f74a17901, s_intel in level.var_b15dba0426867c77) {
    var_7a0f0020cf8738fc = getxhashsourcename(var_c730435f74a17901);
    devgui::function_cd4e263c1f3018ae("<dev string:x157>" + var_7a0f0020cf8738fc, "<dev string:x160>" + var_7a0f0020cf8738fc, &function_8c564463cc5a6982);
    devgui::function_cd4e263c1f3018ae("<dev string:x16f>" + var_7a0f0020cf8738fc, "<dev string:x178>" + var_7a0f0020cf8738fc, &function_d2c473df0dd4eda);
    devgui::function_cd4e263c1f3018ae("<dev string:x187>" + var_7a0f0020cf8738fc, "<dev string:x1a3>" + var_7a0f0020cf8738fc, &function_31e333b5f6ee4eab);
    devgui::function_cd4e263c1f3018ae("<dev string:x1b5>" + var_7a0f0020cf8738fc + "<dev string:x1ce>", "<dev string:x1db>" + var_7a0f0020cf8738fc + "<dev string:x1f4>", &function_192ead4142aa07e8);
    devgui::function_cd4e263c1f3018ae("<dev string:x1b5>" + var_7a0f0020cf8738fc + "<dev string:x200>", "<dev string:x1db>" + var_7a0f0020cf8738fc + "<dev string:x208>", &function_192ead4142aa07e8);
  }

  devgui::function_77df7fe7dd273e10();
}

function private function_2b260f506e11eb53() {
  foreach(var_c730435f74a17901, s_intel in level.var_b15dba0426867c77) {
    var_7a0f0020cf8738fc = getxhashsourcename(var_c730435f74a17901);

    foreach(player in level.players) {
      player thread function_70a6635dea625389(var_7a0f0020cf8738fc);
    }
  }
}

function private function_8c564463cc5a6982(params) {
  var_7a0f0020cf8738fc = params[0];

  foreach(var_1cc6447fd69b0bbd in level.var_d269a296de42db6b) {
    if(var_1cc6447fd69b0bbd.var_7a0f0020cf8738fc === var_7a0f0020cf8738fc && isDefined(var_1cc6447fd69b0bbd.mdl_intel)) {
      level.players[0] thread function_70a6635dea625389(var_7a0f0020cf8738fc, var_1cc6447fd69b0bbd.mdl_intel);
      return;
    }
  }

  level.players[0] thread function_70a6635dea625389(var_7a0f0020cf8738fc);
}

function private function_192ead4142aa07e8(params) {
  var_7a0f0020cf8738fc = params[0];
  player = level.players[0];
  v_start = player getEye();
  v_ground = player.origin + anglesToForward(player getplayerangles()) * 100;
  v_ground = getgroundposition(v_ground + (0, 0, 8), 32) + (0, 0, 0.5);

  if(params[1] == "<dev string:x210>") {
    function_b5b0f2028390608c(undefined, undefined, v_start, player.angles, var_7a0f0020cf8738fc, v_ground, 1);
    return;
  }

  function_b5b0f2028390608c(undefined, undefined, v_ground, player.angles, var_7a0f0020cf8738fc, undefined, 1);
}

function private function_d2c473df0dd4eda(params) {
  var_7a0f0020cf8738fc = params[0];

  foreach(var_1cc6447fd69b0bbd in level.var_d269a296de42db6b) {
    if(var_1cc6447fd69b0bbd.var_7a0f0020cf8738fc === var_7a0f0020cf8738fc && isDefined(var_1cc6447fd69b0bbd.mdl_intel)) {
      v_pos = getclosestpointonnavmesh(var_1cc6447fd69b0bbd.origin);

      if(isDefined(v_pos)) {
        level.players[0] setOrigin(v_pos);
        yaw = vectortoyaw(var_1cc6447fd69b0bbd.origin - v_pos);
        level.players[0] setplayerangles((0, yaw, 0));
        return;
      }

      level.players[0] setOrigin(var_1cc6447fd69b0bbd.origin);
      return;
    }
  }
}

function private function_31e333b5f6ee4eab(params) {
  level.var_a2d1850dcd377888 = params[0];
}

function private function_36123c5b7dbaacc6() {
  while(true) {
    foreach(var_6a51760efdd9cc26 in level.var_d269a296de42db6b) {
      print3d(var_6a51760efdd9cc26.origin, "<dev string:x21b>" + (var_6a51760efdd9cc26.var_7a0f0020cf8738fc ?? "<dev string:x229>"), (1, 1, 1), undefined, 0.25);

      if(isarray(var_6a51760efdd9cc26.var_6a35211b3039b6be)) {
        foreach(i, mdl_intel in var_6a51760efdd9cc26.var_6a35211b3039b6be) {
          if(isDefined(mdl_intel.owningplayer)) {
            v_pos = var_6a51760efdd9cc26.origin + (0, 0, -5 * (i + 1));
            entnum = mdl_intel.owningplayer getentitynumber();

            if(mdl_intel.owningplayer function_fdcc9f225c17a22f(var_6a51760efdd9cc26.var_7a0f0020cf8738fc)) {
              var_cf861766ba2efd44 = "<dev string:x233>" + mdl_intel.owningplayer.name + "<dev string:x24b>" + entnum + "<dev string:x256>";
            } else {
              var_cf861766ba2efd44 = "<dev string:x233>" + mdl_intel.owningplayer.name + "<dev string:x24b>" + entnum + "<dev string:x263>";
            }

            print3d(v_pos, var_cf861766ba2efd44, (1, 1, 1), undefined, 0.25);
          }
        }
      }

      sphere(var_6a51760efdd9cc26.origin, 25, (1, 1, 1));
      println("<dev string:x274>", var_6a51760efdd9cc26.var_7a0f0020cf8738fc, "<dev string:x28d>", var_6a51760efdd9cc26.origin);
    }

    waitframe();
  }
}

# /