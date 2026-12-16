/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3f5f896d229a8de2.gsc
**********************************************/

#using script_41ca4cfec8297132;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\gametypes\ob;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\utility\player;
#using scripts\mp\utility\trigger;

#namespace namespace_89ee5cd54d80ca21;

function private autoexec __init__system__() {
  system::register(#"hash_d7a8b8f7593300b8", undefined, undefined, &post_main);
}

function function_e93869c5ce2936af() {}

function post_main() {
  level._effect["ob_capture_zone_ring_1"] = loadfxasset("vfx_sat_mp_ob_gem_cradle_memory_ring_1");
  level._effect["ob_capture_zone_ring_2"] = loadfxasset("vfx_sat_mp_ob_gem_cradle_memory_ring_2");
  level._effect["ob_capture_zone_ring_3"] = loadfxasset("vfx_sat_mp_ob_gem_cradle_memory_ring_3");
  level._effect["ob_capture_zone_ring_4"] = loadfxasset("vfx_sat_mp_ob_gem_cradle_memory_ring_4");
  level._effect["ob_capture_zone_ring_6"] = loadfxasset("vfx_sat_mp_ob_gem_cradle_memory_ring_6");
}

function function_40df18d63bc4331a(targetname, activity_instance, var_2688c698eb70c9f8 = "", max_time = 45, var_f6bab5f544af0e33 = 1.5, var_9367270aea1cf95d = 2, var_c2173d164811be01 = 2.5, var_1fc88d3eb99f3f23 = 0, var_550ccf9ec55bc775 = 1, var_6cc673577bcfb308) {
  capture_zone = utility::getStruct(targetname);
  capture_zone.id = targetname;
  capture_zone.activity_instance = activity_instance;
  capture_zone.var_a1a45ddbce7918a5 = getentitylessscriptablearray(targetname + "_chevron", #targetname);
  capture_zone.activity_instance = activity_instance;
  capture_zone.var_2688c698eb70c9f8 = var_2688c698eb70c9f8;
  capture_zone.max_time = max_time;
  capture_zone.var_f6bab5f544af0e33 = var_f6bab5f544af0e33;
  capture_zone.var_9367270aea1cf95d = var_9367270aea1cf95d;
  capture_zone.var_c2173d164811be01 = var_c2173d164811be01;
  capture_zone.var_1fc88d3eb99f3f23 = var_1fc88d3eb99f3f23;
  capture_zone.var_550ccf9ec55bc775 = var_550ccf9ec55bc775;
  capture_zone.var_6cc673577bcfb308 = var_6cc673577bcfb308;
  capture_zone.complete = 0;
  capture_zone.var_1930a93d55fb7646 = 0;

  if(!isDefined(capture_zone.activity_instance.var_cf92e3443a44a269)) {
    capture_zone.activity_instance.var_cf92e3443a44a269 = [];
  }

  capture_zone.activity_instance.var_cf92e3443a44a269[targetname] = capture_zone;
  return capture_zone;
}

function function_bafcb5a390b6ed72(capture_zone, var_258835623f5073b6 = 1) {
  capture_zone.trigger = getEnt(capture_zone.targetname + "_trigger", #targetname);
  capture_zone.obj_struct = utility::getStruct(capture_zone.targetname + "_obj_struct", "targetname");

  if(isDefined(capture_zone.obj_struct)) {
    position = capture_zone.obj_struct.origin;
  } else {
    position = capture_zone.origin;
  }

  capture_zone.obj_id = capture_zone.activity_instance ob_story_mission_utils::function_b9cb179f9577f32a(position, 72, undefined, "sat_ob_objectivemarker_location");
  function_2b8e3d3ae2a6414a(capture_zone.obj_id, 0);

  if(!var_258835623f5073b6) {
    objective_state(capture_zone.obj_id, "active");
  }

  capture_zone function_738a6efab435f6d9(var_258835623f5073b6);
  return capture_zone;
}

function function_7d67c057ae88b5a0(capture_zone, radius, var_543d6662ffd94553 = 0, var_2620f5269da136b3 = 16) {
  if(var_543d6662ffd94553) {
    capture_zone.var_55bcb1f81e429cb1 = 1;
    var_5ec3ba15b2917d51 = 360 / var_2620f5269da136b3;

    for(i = 0; i < var_2620f5269da136b3; i++) {
      var_738b5e1306edaa79 = anglesToForward((0, var_5ec3ba15b2917d51 * i, 0)) * radius;
      var_1b838ea3aaad9d30 = coordtransform(var_738b5e1306edaa79, capture_zone.origin, capture_zone.angles);
      var_755274a3ed85f55e = vectortoangles(var_1b838ea3aaad9d30 - capture_zone.origin);
      capture_zone.var_a1a45ddbce7918a5[i] = spawnscriptable("ob_sat_capture_zone_chevron", var_1b838ea3aaad9d30, var_755274a3ed85f55e);
    }
  }

  capture_zone.trigger = spawn("trigger_radius", capture_zone.origin, 0, radius, 90);
  capture_zone function_738a6efab435f6d9();
  return capture_zone;
}

function function_732739bf2b9ef79f(var_fe97645ffe102f4a, func) {
  self.callbacks[var_fe97645ffe102f4a] = func;
}

function private function_738a6efab435f6d9(var_258835623f5073b6 = 1) {
  capture_zone = self;

  if(isDefined(self.callbacks["CALLBACK_CAPTURE_ZONE_ACTIVATED"])) {
    thread[[self.callbacks["CALLBACK_CAPTURE_ZONE_ACTIVATED"]]](capture_zone);
  }

  capture_zone notify(#"hash_106c27ba876ec968");
  angles = capture_zone.angles ?? (0, 0, 0);

  switch (capture_zone.var_6cc673577bcfb308.var_8f04646f7f1bd1da) {
    case #"hash_b9a18181311c0791":
      var_8f04646f7f1bd1da = "ob_capture_zone_ring_1";
      break;
    case #"hash_6d4404422918560b":
      var_8f04646f7f1bd1da = "ob_capture_zone_ring_2";
      break;
    case #"hash_f6a38a837f36c75b":
      var_8f04646f7f1bd1da = "ob_capture_zone_ring_3";
      break;
    case #"hash_6ae773aedd055e9d":
      var_8f04646f7f1bd1da = "ob_capture_zone_ring_4";
      break;
    case #"hash_15a4573715c07d30":
      var_8f04646f7f1bd1da = "ob_capture_zone_ring_6";
      break;
    case #"hash_db653a4972b3c13b":
      var_8f04646f7f1bd1da = undefined;
      break;
    default:
      var_8f04646f7f1bd1da = "ob_capture_zone_ring_1";
      break;
  }

  if(isDefined(var_8f04646f7f1bd1da)) {
    capture_zone.var_c81bcc6798360dfd = spawnfx(utility::getfx(var_8f04646f7f1bd1da), capture_zone.origin, anglesToForward(angles));
    triggerfx(capture_zone.var_c81bcc6798360dfd);
  }

  capture_zone function_88497170828e1e94();
  capture_zone function_b5b76a59416495ed("inactive");
  capture_zone function_d5de61d92c0b0513(var_258835623f5073b6);
  capture_zone function_7c5ed66e72d4985b();
}

function function_88497170828e1e94() {
  capture_zone = self;

  capture_zone.trigger.var_acc492acd48c1aaa = 0;
  capture_zone.trigger.var_9ffd52e4cc0b58e5 = 0;
  capture_zone.trigger.var_b8018d01fccc3ef4 = 0;
  capture_zone.trigger.var_478087fb2bac01e9 = 0;
  trigger::makeenterexittrigger(capture_zone.trigger, &function_d3b361955b10cb10, &function_4b8f8eaedd86802e, undefined, undefined, &function_2841add19d6d2d17, capture_zone);
}

function private function_d5de61d92c0b0513(var_258835623f5073b6 = 1) {
  capture_zone = self;
  var_ae5c66723a9a7b74 = capture_zone.max_time / capture_zone.var_550ccf9ec55bc775;
  var_c7d7f0e01d1dd97e = 0;

  if(var_258835623f5073b6) {
    objidpoolmanager::objective_show_progress(capture_zone.obj_id, 1);
  }

  for(i = 1; i <= capture_zone.var_550ccf9ec55bc775; i++) {
    var_4422b06017030684 = 0;

    while(var_4422b06017030684 < var_ae5c66723a9a7b74) {
      if(capture_zone.trigger.var_acc492acd48c1aaa || var_4422b06017030684 > 0) {
        capture_zone function_2543de9891b59cff();
        var_4422b06017030684 += capture_zone.var_969e1e52fb67587b;
        var_4422b06017030684 = max(var_4422b06017030684, 0);
        var_c7d7f0e01d1dd97e += capture_zone.var_969e1e52fb67587b;
        var_c7d7f0e01d1dd97e = max(var_c7d7f0e01d1dd97e, (i - 1) * var_ae5c66723a9a7b74);
        var_62e46f7d044c1a4f = var_c7d7f0e01d1dd97e / capture_zone.max_time;
        var_62e46f7d044c1a4f = max(var_62e46f7d044c1a4f, 0);
        capture_zone.var_62e46f7d044c1a4f = var_62e46f7d044c1a4f;

        if(isDefined(capture_zone.obj_id) && var_62e46f7d044c1a4f <= 1) {
          objidpoolmanager::objective_set_progress(capture_zone.obj_id, var_62e46f7d044c1a4f);
        }
      }

      wait 1;
    }

    capture_zone function_eee50a3b05e8ed7();
    capture_zone function_4247046b1055163d(i);

    iprintlnbold(toupper(getsubstr(capture_zone.id, 4)) + "<dev string:x24>" + floor(var_62e46f7d044c1a4f * 100));

    if(capture_zone.var_6cc673577bcfb308.var_2c303adb6cfb3b2c) {
      var_1fd5930b21ccd9f8 = capture_zone utility::waittill_any_return("capture_zone_checkpoint_wave_paused", "capture_zone_checkpoint_complete");

      if(var_1fd5930b21ccd9f8 == "capture_zone_checkpoint_wave_paused") {
        iprintlnbold(toupper(getsubstr(capture_zone.id, 4)) + "<dev string:x3d>" + floor(var_62e46f7d044c1a4f * 100));

        capture_zone waittill(#"capture_zone_checkpoint_complete");

        iprintlnbold(toupper(getsubstr(capture_zone.id, 4)) + "<dev string:x54>" + floor(var_62e46f7d044c1a4f * 100));
      }
    }
  }

  iprintlnbold("<dev string:x6c>");
}

function function_f80cdeba3f957ab3() {}

function private function_b5b76a59416495ed(state) {
  if(!ob::nightmare()) {
    return;
  }

  foreach(chevron in self.var_a1a45ddbce7918a5) {
    chevron setscriptablepartstate("chevron", state);
  }
}

function function_cf6d2f8817ec0211() {}

function function_d3b361955b10cb10(ent, trigger, capture_zone) {
  capture_zone endon(#"hash_ec100d0d4d35130e");

  if(!utility::ent_flag("flag_capture_zone_begin")) {
    utility::ent_flag_set("flag_capture_zone_begin");
  }

  if(isPlayer(ent)) {
    trigger.var_b8018d01fccc3ef4 += 1;
    trigger.var_acc492acd48c1aaa = 1;

    if(isDefined(capture_zone.obj_id)) {
      objidpoolmanager::objective_pin_player(capture_zone.obj_id, ent);
    }

    if(isDefined(capture_zone.callbacks["CALLBACK_CAPTURE_ZONE_PLAYER_ENTER"])) {
      thread[[capture_zone.callbacks["CALLBACK_CAPTURE_ZONE_PLAYER_ENTER"]]](capture_zone, ent);
    }

    if(capture_zone.var_62e46f7d044c1a4f > 0.1) {
      ent.var_84b04a32e5935354 = 1;
    }

    return;
  }

  if(isai(ent)) {
    trigger.var_478087fb2bac01e9 += 1;
    trigger.var_9ffd52e4cc0b58e5 = 1;
  }
}

function function_4b8f8eaedd86802e(ent, trigger, capture_zone) {
  capture_zone endon(#"hash_ec100d0d4d35130e");

  if(isPlayer(ent)) {
    assert(trigger.var_b8018d01fccc3ef4 > 0, "<dev string:x84>");
    trigger.var_b8018d01fccc3ef4 = maxint(trigger.var_b8018d01fccc3ef4 - 1, 0);

    if(trigger.var_b8018d01fccc3ef4 == 0) {
      trigger.var_acc492acd48c1aaa = 0;
    }

    if(isDefined(capture_zone.obj_id)) {
      obj_id = capture_zone.obj_id;
      objidpoolmanager::objective_unpin_player(obj_id, ent);
    }

    if(isDefined(capture_zone.callbacks["CALLBACK_CAPTURE_ZONE_PLAYER_EXIT"])) {
      thread[[capture_zone.callbacks["CALLBACK_CAPTURE_ZONE_PLAYER_EXIT"]]](capture_zone, ent);
    }

    ent.var_84b04a32e5935354 = 1;
    return;
  }

  if(isai(ent)) {
    trigger.var_478087fb2bac01e9 = maxint(trigger.var_478087fb2bac01e9 - 1, 0);

    if(trigger.var_478087fb2bac01e9 == 0) {
      trigger.var_9ffd52e4cc0b58e5 = 0;
    }
  }
}

function function_2841add19d6d2d17(ent, trigger, payload) {
  if(getdvarint(@ "hash_a2a6638e18d4743") != 1) {
    return isai(ent);
  }
}

function function_1ac279ee14cc852b() {
  self endon(#"hash_a710561cde0b4dde");

  while(!self.complete) {
    drawtrigger(self.trigger, (1, 0, 1), 0, 1);
    waitframe();
  }
}

function function_dc31c7f7a5335303() {}

function private function_29304789bb435639(var_84d1c16f98d53ec4, var_68039f2806a8d16b) {
  capture_zone = self;

  switch (var_84d1c16f98d53ec4) {
    case 1:
      capture_zone.var_969e1e52fb67587b = 1;
      break;
    case 2:
      capture_zone.var_969e1e52fb67587b = capture_zone.var_f6bab5f544af0e33;
      break;
    case 3:
      capture_zone.var_969e1e52fb67587b = capture_zone.var_9367270aea1cf95d;
      break;
    case 4:
      capture_zone.var_969e1e52fb67587b = capture_zone.var_c2173d164811be01;
      break;
    default:
      capture_zone.var_969e1e52fb67587b = capture_zone.var_1fc88d3eb99f3f23 * -1;
      break;
  }
}

function function_7c5ed66e72d4985b() {
  capture_zone = self;
  capture_zone notify(#"hash_ec100d0d4d35130e");
  capture_zone.complete = 1;
  capture_zone function_b5b76a59416495ed("off");

  if(isDefined(capture_zone.trigger)) {
    capture_zone.trigger delete();
  }

  if(isDefined(capture_zone.var_c81bcc6798360dfd)) {
    capture_zone.var_c81bcc6798360dfd delete();
  }

  if(capture_zone.var_55bcb1f81e429cb1) {
    foreach(chevron in capture_zone.var_a1a45ddbce7918a5) {
      chevron freescriptable();
    }
  }

  if(isDefined(capture_zone.obj_id)) {
    capture_zone.activity_instance ob_story_mission_utils::function_356faab252b1720a(capture_zone.obj_id);
  }

  if(isDefined(capture_zone.callbacks["CALLBACK_CAPTURE_ZONE_COMPLETE"])) {
    thread[[capture_zone.callbacks["CALLBACK_CAPTURE_ZONE_COMPLETE"]]](capture_zone);
  }
}

function private function_4247046b1055163d(var_7970178342079bdb) {
  capture_zone = self;
  capture_zone.var_1930a93d55fb7646 = var_7970178342079bdb;

  if(isDefined(capture_zone.callbacks["CALLBACK_CAPTURE_ZONE_PROGRESS_CHECKPOINT_REACHED"])) {
    thread[[capture_zone.callbacks["CALLBACK_CAPTURE_ZONE_PROGRESS_CHECKPOINT_REACHED"]]](capture_zone, var_7970178342079bdb);
  }
}

function private function_2543de9891b59cff() {
  capture_zone = self;
  result = 0;
  var_82fde09fae5c48da = 0;

  foreach(ent in capture_zone.trigger.triggerenterents) {
    if(isPlayer(ent) && ent player::isreallyalive()) {
      if(ent.inlaststand) {
        ent.var_84b04a32e5935354 = 1;
        continue;
      }

      var_82fde09fae5c48da++;
      result = 1;
    }
  }

  function_29304789bb435639(var_82fde09fae5c48da);

  if(result) {
    capture_zone.var_8327890ff4f1a28 = 1;
    capture_zone function_b5b76a59416495ed("active");
    return;
  }

  capture_zone.var_8327890ff4f1a28 = 0;
  capture_zone function_b5b76a59416495ed("inactive");
}

function function_eee50a3b05e8ed7() {
  capture_zone = self;

  foreach(player in level.players) {
    if(!arraycontains(capture_zone.trigger.triggerenterents, player)) {
      player.var_84b04a32e5935354 = 1;
    }
  }
}