/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_681a06cc8e9fcb34.gsc
**********************************************/

#using script_27623f7ac600060c;
#using script_2df2457595c5b24;
#using script_3a9d7a7cfee99885;
#using script_7bef99a2b184bfd5;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\scriptable;
#using scripts\common\utility;
#using scripts\mp\calloutmarkerping;
#using scripts\mp\weapons;

#namespace doorbuy;

function function_3a9ed49a80b0af77() {
  level thread function_c7481f89d0d92d5a();
  setdvarifuninitialized(@ "hash_56c1e5374b115ae9", 1);

  if(getdvarint(@ "hash_56c1e5374b115ae9", 0)) {
    level.var_a93ba697bc9fda85 = 1;
  }
}

function function_c7481f89d0d92d5a() {
  level.a_s_doorbuys = [];
  utility::flag_init("doorbuy_init_complete");
  content_manager::function_3209da123476142f("doorbuy", &function_6cae2389e0aee258);
  wait 0.1;
  var_959dbddcfff2592d = utility::getStructArray("content_destination", "variantname");
  var_166e5a6a813f9942 = getEntArray("zombie_door", #targetname);
  level.var_ef9f0679f84d804a = function_604184d72ddb0eb4(var_959dbddcfff2592d, var_166e5a6a813f9942);

  if(isDefined(var_959dbddcfff2592d) && var_959dbddcfff2592d.size > 0) {
    level thread function_57c21acc6c9ec2a5(var_959dbddcfff2592d[0]);
  }

  level thread function_8409796a370cd7d(var_166e5a6a813f9942);

  if(level.var_ef9f0679f84d804a == 0) {
    utility::flag_set("doorbuy_init_complete");
  }

  scriptable::scriptable_addnotifycallback("buy_debris_activated", &buy_debris_activated);

  level thread function_4fbcbb3b237c6a9a();
}

function buy_debris_activated(instance, note, param, var_64ffacba090c91be) {
  earthquake(0.3, 2, instance.origin, 300);
  playrumbleonposition("damage_light", instance.origin);
  function_41162e3b2e5b672c();
}

function private function_604184d72ddb0eb4(var_959dbddcfff2592d, var_4b7f729c39d8168b) {
  count = 0;

  if(isDefined(var_959dbddcfff2592d) && var_959dbddcfff2592d.size > 0) {
    destination = var_959dbddcfff2592d[0];

    foreach(location in destination.locations) {
      var_3178977087f30c14 = location.instances["doorbuy"];

      if(isDefined(var_3178977087f30c14)) {
        foreach(instance in var_3178977087f30c14.versions) {
          var_1e50e779efcca809 = instance.var_1d6cddfc47031bff["doorbuy_trigger"];

          if(isarray(var_1e50e779efcca809)) {
            count += var_1e50e779efcca809.size;
          }
        }
      }
    }
  }

  count += var_4b7f729c39d8168b.size;
  return count;
}

function function_ebd700ab45c45880() {
  if(!isDefined(level.a_s_doorbuys)) {
    return 0;
  }

  return level.a_s_doorbuys.size;
}

function function_57c21acc6c9ec2a5(destination) {
  foreach(location in destination.locations) {
    var_3178977087f30c14 = location.instances["doorbuy"];

    if(isDefined(var_3178977087f30c14)) {
      foreach(instance in var_3178977087f30c14.versions) {
        content_manager::function_67e4b7678fb21e11(instance);
      }
    }
  }
}

function function_8409796a370cd7d(var_166e5a6a813f9942) {
  foreach(t_doorbuy in var_166e5a6a813f9942) {
    t_doorbuy function_bebb07becf84eb7(var_166e5a6a813f9942);
    assert(isDefined(t_doorbuy.target) || isDefined(t_doorbuy.target2), "<dev string:x24>" + t_doorbuy.origin + "<dev string:x38>");
    instance = utility::getStruct(t_doorbuy.target ?? t_doorbuy.target2, "targetname");
    t_doorbuy function_2cc72e030c9278f1(instance, 1);
  }
}

function private function_6cae2389e0aee258(instance) {
  var_1e50e779efcca809 = instance.var_1d6cddfc47031bff["doorbuy_trigger"];

  if(isarray(var_1e50e779efcca809)) {
    foreach(var_aa59d33413a94755 in var_1e50e779efcca809) {
      var_aa59d33413a94755 function_2cc72e030c9278f1(instance);
      var_aa59d33413a94755 function_bebb07becf84eb7(var_1e50e779efcca809);
    }
  }
}

function function_bebb07becf84eb7(var_1e50e779efcca809) {
  if(!isDefined(self.var_fa7d41026092afd2)) {
    self.var_fa7d41026092afd2 = [];
  }

  foreach(var_2cdd33030caab723 in var_1e50e779efcca809) {
    if(self.target == var_2cdd33030caab723.target && self != var_2cdd33030caab723) {
      self.var_fa7d41026092afd2 = arraycombineunique(self.var_fa7d41026092afd2, [var_2cdd33030caab723]);
    }
  }
}

function function_2b67728ef24e3715(var_29e6ad15185d9fba) {
  if(!isarray(self.s_doorbuy.var_fa7d41026092afd2)) {
    return;
  } else if(isarray(self.s_doorbuy.var_fa7d41026092afd2) && self.s_doorbuy.var_fa7d41026092afd2.size == 0) {
    return;
  }

  foreach(var_63e8c1ea581de31e in self.s_doorbuy.var_fa7d41026092afd2) {
    if(isDefined(var_63e8c1ea581de31e.script_cost)) {
      var_63e8c1ea581de31e.script_cost -= var_29e6ad15185d9fba;
      var_63e8c1ea581de31e.var_6b6c1bfda2809bae = 1;
    }
  }
}

function private function_2cc72e030c9278f1(instance, var_2edab1067afe8daa) {
  a_doors = [];
  self.instance = instance;

  if(isDefined(self.script_flag_wait)) {
    thread function_47dd8b6065fa9d81(self.script_flag_wait);
  }

  if(isDefined(self.script_modelname)) {
    door = content_manager::spawn_script_model(self, self.script_modelname, 1);
    door.var_f1be77dc9d0b94af = self.script_timeout;
    door.var_3d27d4e5024f245e = self.script_soundalias;
    a_doors[a_doors.size] = door;

    if(isent(door)) {
      if(door isscriptable()) {
        assert(door getscriptablehaspart("<dev string:x51>"), "<dev string:x56>" + door.origin + "<dev string:x6d>");
        assert(door getscriptableparthasstate("<dev string:x51>", "<dev string:x8e>"), "<dev string:x56>" + door.origin + "<dev string:x95>");
        assert(door getscriptableparthasstate("<dev string:x51>", "<dev string:xc6>"), "<dev string:x56>" + door.origin + "<dev string:xce>");
        door setscriptablepartstate("base", "closed");
      } else if(isDefined(self.target2)) {
        var_e4a8ca52b7ce7441 = utility::getStruct(self.target2, "targetname");
        door.var_9e2546ba1240db54 = var_e4a8ca52b7ce7441.origin;
        door.var_c469cbb9729b47aa = var_e4a8ca52b7ce7441.angles;
      }
    }

    var_3ac3949fdb1ce0b2 = self;
    var_31fca1348e82e1a2 = door;
  } else {
    var_f2ac270b1ae4d1e6 = utility::getStructArray(self.target2, "targetname");
    a_doors = [];

    if(isarray(var_f2ac270b1ae4d1e6)) {
      foreach(var_828c983a968614fd in var_f2ac270b1ae4d1e6) {
        if(!isDefined(var_828c983a968614fd.door)) {
          var_828c983a968614fd.door = content_manager::spawn_script_model(instance, var_828c983a968614fd.script_modelname, 1, undefined, var_828c983a968614fd.origin);
          var_828c983a968614fd.door.angles = var_828c983a968614fd.angles;
          var_828c983a968614fd.door.target = var_828c983a968614fd.target;
          var_828c983a968614fd.door.script_delete = var_828c983a968614fd.script_delete;
          var_828c983a968614fd.door.var_f1be77dc9d0b94af = var_828c983a968614fd.script_timeout ?? self.script_timeout;
          var_828c983a968614fd.door.var_3d27d4e5024f245e = var_828c983a968614fd.script_soundalias ?? self.script_soundalias;
        }

        a_doors[a_doors.size] = var_828c983a968614fd.door;
      }
    }

    if(isDefined(self.target2)) {
      var_ce1153548bef4375 = getscriptablearray(self.target2, #targetname);
      a_doors = arraycombineunique(a_doors, var_ce1153548bef4375);
      var_acc3550c7b0f250a = getentitylessscriptablearray(self.target2, #targetname);
      a_doors = arraycombineunique(a_doors, var_acc3550c7b0f250a);
      var_96b9bafc58ce0301 = getEntArray(self.target2, #targetname);
      a_doors = arraycombineunique(a_doors, var_96b9bafc58ce0301);
    }

    foreach(door in a_doors) {
      if(isent(door)) {
        if(door isscriptable()) {
          assert(door getscriptablehaspart("<dev string:x51>"), "<dev string:x56>" + door.origin + "<dev string:x6d>");
          assert(door getscriptableparthasstate("<dev string:x51>", "<dev string:x8e>"), "<dev string:x56>" + door.origin + "<dev string:x95>");
          assert(door getscriptableparthasstate("<dev string:x51>", "<dev string:xc6>"), "<dev string:x56>" + door.origin + "<dev string:xce>");
          door setscriptablepartstate("base", "closed");

          if(door getscriptablehaspart("icon") && !level.gametypebundle.var_777fb0e05f9d144c) {
            utility::callsharedfunc(#"scriptable", #"hash_10d5e3bb8a551724", door, "icon");
          }
        } else if(isDefined(door.target)) {
          var_e4a8ca52b7ce7441 = utility::getStruct(door.target, "targetname");
          door.var_9e2546ba1240db54 = var_e4a8ca52b7ce7441.origin;
          door.var_c469cbb9729b47aa = var_e4a8ca52b7ce7441.angles;

          if(isDefined(var_e4a8ca52b7ce7441.target)) {
            door.var_1d5250246632b2e5 = getEnt(var_e4a8ca52b7ce7441.target, #targetname);

            if(isDefined(door.var_1d5250246632b2e5)) {
              door.var_1d5250246632b2e5 notsolid();
              door.var_1d5250246632b2e5 connectpaths();
            }
          }
        } else if(isDefined(door.target2)) {
          var_e4a8ca52b7ce7441 = utility::getStruct(door.target2, "targetname");
          door.var_9e2546ba1240db54 = var_e4a8ca52b7ce7441.origin;
          door.var_c469cbb9729b47aa = var_e4a8ca52b7ce7441.angles;
        }

        if(door.script_parameters == "bob") {
          door thread function_87a166fb93ffbeef();
        }

        if(!isDefined(door.var_f1be77dc9d0b94af)) {
          door.var_f1be77dc9d0b94af = door.script_timeout;
        }

        if(!isDefined(door.var_3d27d4e5024f245e)) {
          door.var_3d27d4e5024f245e = door.script_soundalias;
        }

        continue;
      }

      if(door isscriptableinstance()) {
        assert(door getscriptablehaspart("<dev string:x51>"), "<dev string:x56>" + door.origin + "<dev string:x6d>");
        assert(door getscriptableparthasstate("<dev string:x51>", "<dev string:x8e>"), "<dev string:x56>" + door.origin + "<dev string:x95>");
        assert(door getscriptableparthasstate("<dev string:x51>", "<dev string:xc6>"), "<dev string:x56>" + door.origin + "<dev string:xce>");
        door setscriptablepartstate("base", "closed");

        if(door getscriptablehaspart("icon") && !level.gametypebundle.var_777fb0e05f9d144c) {
          utility::callsharedfunc(#"scriptable", #"hash_10d5e3bb8a551724", door, "icon");
        }
      }
    }

    if(var_2edab1067afe8daa) {
      var_31fca1348e82e1a2 = self;
      var_2e72f687cec413bb = distance(self getpointinbounds(1, 1, 1), self getpointinbounds(-1, -1, -1));
      self.radius = var_2e72f687cec413bb;
    } else {
      var_31fca1348e82e1a2 = self.origin;
    }
  }

  if(level.gametypebundle.var_777fb0e05f9d144c) {
    utility::flag_set("doorbuy_init_complete");
    return;
  }

  if(!isDefined(self.radius)) {
    self.radius = 80;
  }

  if(!isDefined(self.script_cost)) {
    self.script_cost = 1000;
  }

  if(!isDefined(self.script_currency)) {
    self.script_currency = #"essence";
  }

  self.interact = interaction::register_interact(var_31fca1348e82e1a2, self.radius, &doorbuy_used, undefined, undefined, undefined, undefined, "HINT_BUTTON");
  self.interact interaction::function_316e9b54139e4683(&function_f636bd9519c020d7);
  self.interact sethintonobstruction("show");

  if(self.script_noteworthy == "barrier_unpurchaseable_trigger") {
    self.interact setCursorHint("HINT_NOBUTTON");
  }

  if(function_f9df5874c38b508a()) {
    self.interact sethintinoperable(1);
    self.interact setCursorHint("HINT_NOBUTTON");
  }

  level.a_s_doorbuys[level.a_s_doorbuys.size] = self;
  self.interact.var_2edab1067afe8daa = var_2edab1067afe8daa;

  if(isDefined(self.script_tag) && self.interact tagexists(self.script_tag)) {
    self.interact sethinttag(self.script_tag);
  } else if(self.interact tagexists("tag_hint")) {
    self.interact sethinttag("tag_hint");
  }

  self.interact.s_doorbuy = self;
  self.interact.doors = a_doors;
  minimap_icon = "cp_mp_doorbuy_minimap";

  if(function_f9df5874c38b508a()) {
    minimap_icon = "cp_mp_power_door_minimap";
  }

  foreach(door in a_doors) {
    if(!isDefined(door.var_fc824b622a52db8d)) {
      door.var_fc824b622a52db8d = [];
    }

    door.var_fc824b622a52db8d = arraycombineunique(door.var_fc824b622a52db8d, [self.interact]);

    if(door isscriptable()) {
      calloutmarkerping::function_6052d1ed5729bcfc(door);
      continue;
    }

    if(self.script_label == "doorbuy_zipline_doors") {
      continue;
    }

    if(!isDefined(door.var_954ab25ca7274839) && door.script_noteworthy != "no_minimap") {
      var_77bff0ba46608d04 = door.origin;
      var_6e17a9dbab1e6946 = door.angles;

      if(door.script_noteworthy == "override_minimap") {
        assert(isDefined(door.script_label), "<dev string:x101>" + (door.targetname ?? door.origin) + "<dev string:x142>");

        if(isDefined(door.script_label)) {
          var_4ee4bfa0a84fbc87 = utility::getStruct(door.script_label);
        }

        if(isDefined(var_4ee4bfa0a84fbc87)) {
          if(isDefined(var_4ee4bfa0a84fbc87.script_noteworthy)) {
            minimap_icon = var_4ee4bfa0a84fbc87.script_noteworthy;
          }

          var_77bff0ba46608d04 = var_4ee4bfa0a84fbc87.origin;
          var_6e17a9dbab1e6946 = var_4ee4bfa0a84fbc87.angles;

          if(!isDefined(var_6e17a9dbab1e6946)) {
            var_6e17a9dbab1e6946 = (0, 0, 0);
          }
        }
      }

      door.var_954ab25ca7274839 = spawnscriptable(minimap_icon, var_77bff0ba46608d04, var_6e17a9dbab1e6946);
      utility::callsharedfunc(#"scriptable", #"hash_10d5e3bb8a551724", door.var_954ab25ca7274839, "icon");
    }

    target = door.var_954ab25ca7274839 ?? door;
    calloutmarkerping::function_6052d1ed5729bcfc(target);
    door.s_doorbuy = self;

    if(!isDefined(door.var_6e3d63e00067b9b2)) {
      door.var_6e3d63e00067b9b2 = door.origin;
    }

    if(!isDefined(door.var_65eb18e0b657e598)) {
      door.var_65eb18e0b657e598 = door.angles;
    }
  }

  if(isvector(var_31fca1348e82e1a2) || var_2edab1067afe8daa) {
    self.interact.script_delete = 1;
    self.interact.var_c3520c71cf883b16 = 1;
  }

  thread function_e8f08707cbe08605();

  if(isDefined(level.var_787f52d8df79647f)) {
    self thread[[level.var_787f52d8df79647f]]();
  }

  if(level.var_ef9f0679f84d804a > 0) {
    level.var_ef9f0679f84d804a--;

    if(level.var_ef9f0679f84d804a == 0) {
      utility::flag_set("doorbuy_init_complete");
    }

    return;
  }

  assertmsg("<dev string:x17b>");
}

function private function_47dd8b6065fa9d81(var_46f1327fcd04fb1e) {
  level endon(#"game_ended");
  self endon(#"death");

  if(!var_46f1327fcd04fb1e) {
    return;
  }

  var_327f3bc8ff2be51f = strtok(var_46f1327fcd04fb1e, ", ");
  level utility::flag_wait_all_array(var_327f3bc8ff2be51f);
  level utility::flag_wait("doorbuy_init_complete");

  if(isDefined(self) && isDefined(self.interact)) {
    self.interact doorbuy_used();
  }
}

function private function_87a166fb93ffbeef() {
  level endon(#"game_ended");
  self endon(#"death");
  start_pos = self.origin;
  start_angles = self.angles;
  var_67e265f0bab19113 = randomfloat(3);
  move_offset = self.script_offset ?? (0, 0, 2);
  var_562085c3a13bb970 = self.script_angles ?? (0, 0, 0);
  move_time = abs(self.script_num ?? 1.5);
  wait var_67e265f0bab19113;

  while(true) {
    self moveTo(start_pos + move_offset, move_time);
    self rotateby(var_562085c3a13bb970, move_time);
    wait move_time;
    self moveTo(start_pos, move_time);
    self rotateby(var_562085c3a13bb970 * -1, move_time);
    wait move_time;
  }
}

function private function_60d768911aa50d8b() {
  if(self.script_noteworthy == "barrier_unpurchaseable_trigger") {
    return "HINT_NOBUTTON";
  }

  return "HINT_BUTTON";
}

function private function_fba1e29fd1ae8c28(player) {
  if(function_b5b0771f2a4adb31(self.script_noteworthy)) {
    return self[[level.var_fda9bcedc8298210[self.script_noteworthy]]](player);
  }

  hint_data = {};
  hint_data.type = function_60d768911aa50d8b();
  hint_data.buttoncallout = &"shared_hintstrings/hint_buy";
  hint_data.var_776a268784e089af = &"shared_hintstrings/cost_essence";
  hint_data.interactable = 1;
  var_b4dab724fa2a3943 = 0;
  var_c6d4f1e2f85e7b7d = 0;

  if(isPlayer(player) && isDefined(self.script_currency) && isDefined(self.script_cost)) {
    if(player currency::function_a1686337d9f29f1f(self.script_currency, int(self.script_cost / 2)) && !self.var_6b6c1bfda2809bae && level.var_a93ba697bc9fda85) {
      var_b4dab724fa2a3943 = 1;
      hint_data.var_8057007f1447410b = &"shared_hintstrings/hint_buy_half";
      hint_data.var_492f94db590aab17 = 1;
    }

    if(!player currency::function_a1686337d9f29f1f(self.script_currency, self.script_cost)) {
      if(player currency::function_a1686337d9f29f1f(self.script_currency, int(self.script_cost / 2)) && !self.var_6b6c1bfda2809bae && level.var_a93ba697bc9fda85) {
        var_c6d4f1e2f85e7b7d = 1;
      } else {
        hint_data.aux_text = &"shared_hintstrings/not_enough_essence";
        hint_data.var_776a268784e089af = &"shared_hintstrings/cost_essence_not_enough";
        hint_data.interactable = 0;
      }
    }
  }

  if(player.var_86a7511c974051e8) {
    player setclientomnvar("ui_zm_doorbuy_can_afford_only_half_buy", var_c6d4f1e2f85e7b7d);
    player setclientomnvar("ui_zm_doorbuy_is_doorbuy", var_b4dab724fa2a3943);

    if(!isbot(player)) {
      player allowreload(!var_b4dab724fa2a3943);
    }
  }

  if(isDefined(self.script_noteworthy)) {
    switch (self.script_noteworthy) {
      case #"hash_279cf0389419e022":
        hint_data.var_ca8523ea008acd97 = level.var_580dfaea382b5f7b ?? &"shared_hintstrings/doorbuy_barrier_lock_hint";
        hint_data.var_ca8523ea008acd97 = self.var_a0d364b16ee53ab6 ?? hint_data.var_ca8523ea008acd97;
        break;
      case #"hash_fe4be2d2f966a37d":
        if(isPlayer(player) && isDefined(self.script_currency) && isDefined(self.script_cost) && !player currency::function_a1686337d9f29f1f(self.script_currency, self.script_cost)) {
          hint_data.var_ca8523ea008acd97 = &"shared_hintstrings/doorbuy_barrier_hint_essence_not_enough";
        } else {
          hint_data.var_ca8523ea008acd97 = &"shared_hintstrings/doorbuy_barrier_hint_essence";
        }

        hint_data.title = &"shared_hintstrings/locked_barrier";
        hint_data.description = &"shared_hintstrings/unlock_barrier";
        break;
      case #"hash_12c639a20c74c99a":
        if(isPlayer(player) && isDefined(self.script_currency) && isDefined(self.script_cost) && !player currency::function_a1686337d9f29f1f(self.script_currency, self.script_cost)) {
          hint_data.var_ca8523ea008acd97 = &"shared_hintstrings/doorbuy_aether_charge_hint_essence_not_enough";
        } else {
          hint_data.var_ca8523ea008acd97 = &"shared_hintstrings/doorbuy_aether_charge_hint_essence";
        }

        hint_data.title = &"shared_hintstrings/doorbuy_aether_charge_hint_title";
        hint_data.description = &"shared_hintstrings/doorbuy_aether_charge_hint_description";
        break;
      case #"hash_8ca401dfbd7e139a":
        if(isPlayer(player) && isDefined(self.script_currency) && isDefined(self.script_cost) && !player currency::function_a1686337d9f29f1f(self.script_currency, self.script_cost)) {
          hint_data.var_ca8523ea008acd97 = &"shared_hintstrings/doorbuy_aether_gateway_hint_essence_not_enough";
        } else {
          hint_data.var_ca8523ea008acd97 = &"shared_hintstrings/doorbuy_aether_gateway_hint_essence";
        }

        hint_data.title = &"shared_hintstrings/doorbuy_aether_gateway_hint_title";
        hint_data.description = &"shared_hintstrings/unlock_aether_gate";
        break;
      default:
        if(isPlayer(player) && isDefined(self.script_currency) && isDefined(self.script_cost) && !player currency::function_a1686337d9f29f1f(self.script_currency, self.script_cost)) {
          hint_data.var_ca8523ea008acd97 = &"shared_hintstrings/doorbuy_hint_essence_not_enough";
        } else {
          hint_data.var_ca8523ea008acd97 = &"shared_hintstrings/doorbuy_hint_essence";
        }

        hint_data.title = &"shared_hintstrings/locked_barrier";
        hint_data.description = &"shared_hintstrings/unlock_barrier";
        break;
    }
  } else if(self.script_currency == #"essence") {
    if(isPlayer(player) && isDefined(self.script_currency) && isDefined(self.script_cost) && !player currency::function_a1686337d9f29f1f(self.script_currency, self.script_cost)) {
      hint_data.var_ca8523ea008acd97 = &"shared_hintstrings/doorbuy_hint_essence_not_enough";
    } else {
      hint_data.var_ca8523ea008acd97 = &"shared_hintstrings/doorbuy_hint_essence";
    }

    hint_data.title = &"shared_hintstrings/locked_door";
    hint_data.description = &"shared_hintstrings/unlock_door";
  } else {
    hint_data.var_ca8523ea008acd97 = &"shared_hintstrings/doorbuy_hint";
    hint_data.title = &"shared_hintstrings/locked_door";
    hint_data.description = &"shared_hintstrings/unlock_door";
  }

  return hint_data;
}

function private function_b5b0771f2a4adb31(script_noteworthy) {
  return isDefined(level.var_fda9bcedc8298210[script_noteworthy]);
}

function function_a6914bd930f71a9(script_noteworthy, function) {
  if(!isDefined(level.var_fda9bcedc8298210)) {
    level.var_fda9bcedc8298210 = [];
  }

  level.var_fda9bcedc8298210[script_noteworthy] = function;
}

function function_f636bd9519c020d7(interact, player) {
  if(interact.var_df00f5fbf4a6d195 || player.var_e3ece88b671c9b77) {
    return {
      #string: &"", #type: "HINT_NOBUTTON"};
  }

  if(interact.var_be02046fb805072f) {
    return [[interact.var_be02046fb805072f]]();
  }

  if(interact.s_doorbuy function_f9df5874c38b508a()) {
    return {
      #string: &"shared_hintstrings/doorbuy_power_hint", #type: "HINT_NOBUTTON"};
  }

  if(!player.var_86a7511c974051e8 && !interact.s_doorbuy.var_6b6c1bfda2809bae && level.var_a93ba697bc9fda85) {
    player function_3fca0dce0e38a7cd(interact);
  }

  hint_data = interact.s_doorbuy function_fba1e29fd1ae8c28(player);
  return {
    #interactable: hint_data.interactable, #var_d3e5c3e8160e26e1: interact.s_doorbuy.script_cost, #var_776a268784e089af: hint_data.var_776a268784e089af, #var_492f94db590aab17: hint_data.var_492f94db590aab17, #var_8057007f1447410b: hint_data.var_8057007f1447410b, #buttoncallout: hint_data.buttoncallout, #icon: "ui_icon_zm_ping_door_buy", #aux_text: hint_data.aux_text, #description: hint_data.description, #title: hint_data.title, #params: [interact.s_doorbuy.script_cost], #string: hint_data.var_ca8523ea008acd97, #type: hint_data.type
  };
}

function private function_e149dd6f849b963b() {
  self notify(#"hash_12648a03bd7fc40c");
  self endon(#"hash_12648a03bd7fc40c");
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self.var_86a7511c974051e8 = 0;
  self setclientomnvar("ui_zm_doorbuy_can_afford_only_half_buy", 0);
  self setclientomnvar("ui_zm_doorbuy_is_doorbuy", 0);

  if(!isbot(self)) {
    self notifyonplayercommandremove("try_partial_doorbuy_kbm", "+reload");
    self notifyonplayercommandremove("try_partial_doorbuy_gpad", "-usereload");
  }

  self notify(#"hash_afbf85aa367ae330");
  self notify(#"hash_3a71a44ce1688f54");
  self notify(#"hash_b6fb83d581ac6f13");
  wait 0.1;

  if(self && !isbot(self)) {
    self allowreload(1);
  }
}

function private function_bd5676abf02fb1ce(var_5931b19eb9371ebd) {
  if(isDefined(var_5931b19eb9371ebd) && isDefined(var_5931b19eb9371ebd.classname) && issubstr(var_5931b19eb9371ebd.classname, "trigger_use_touch")) {
    if(self istouching(var_5931b19eb9371ebd)) {
      return 1;
    } else {
      thread function_e149dd6f849b963b();
      return 0;
    }

    return;
  }

  if(isDefined(var_5931b19eb9371ebd) && distancesquared(self.origin, var_5931b19eb9371ebd.origin) <= squared(var_5931b19eb9371ebd.var_cfb168905b4e59ca + 16)) {
    return 1;
  }

  thread function_e149dd6f849b963b();
  return 0;
}

function private function_13385eb00ab5783(var_5931b19eb9371ebd) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"hash_afbf85aa367ae330");

  while(isDefined(var_5931b19eb9371ebd)) {
    wait 0.1;
  }

  thread function_e149dd6f849b963b();
}

function private function_6de9218d69c8ab7f(var_5931b19eb9371ebd) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"hash_3a71a44ce1688f54");

  while(function_bd5676abf02fb1ce(var_5931b19eb9371ebd)) {
    wait 0.1;
  }
}

function private function_72758843abb969b2(var_5931b19eb9371ebd) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"hash_b6fb83d581ac6f13");

  while(true) {
    notifies = ["try_partial_doorbuy_kbm", "try_partial_doorbuy_gpad"];
    event = utility::waittill_any_in_array_return(notifies);
    isvalidinput = 0;

    if(event == "try_partial_doorbuy_kbm" && !self usinggamepad()) {
      isvalidinput = 1;
    }

    if(event == "try_partial_doorbuy_gpad" && self usinggamepad()) {
      isvalidinput = 1;
    }

    if(isvalidinput && isDefined(var_5931b19eb9371ebd)) {
      var_5931b19eb9371ebd doorbuy_used(self, 1);
    }

    wait 0.2;
  }
}

function private function_3fca0dce0e38a7cd(var_5931b19eb9371ebd) {
  if(!function_bd5676abf02fb1ce(var_5931b19eb9371ebd)) {
    return;
  }

  self.var_86a7511c974051e8 = 1;
  thread function_13385eb00ab5783(var_5931b19eb9371ebd);
  thread function_6de9218d69c8ab7f(var_5931b19eb9371ebd);
  thread function_72758843abb969b2(var_5931b19eb9371ebd);

  if(!isbot(self)) {
    self notifyonplayercommand("try_partial_doorbuy_kbm", "+reload");
    self notifyonplayercommand("try_partial_doorbuy_gpad", "-usereload");
  }
}

function doorbuy_used(player, var_54f8d266ca684f81 = 0, var_a1ae419b85f5d368 = 0) {
  if(function_afd33abc58033464(self.script_noteworthy)) {
    can_use = self[[level.var_26f6f781a3927035[self.script_noteworthy]]](player, var_54f8d266ca684f81, var_a1ae419b85f5d368);

    if(!can_use) {
      return;
    }
  }

  if(self.s_doorbuy.script_noteworthy == "barrier_unpurchaseable_trigger" && !var_a1ae419b85f5d368) {
    return;
  }

  if(self.s_doorbuy function_f9df5874c38b508a()) {
    if(!utility::flag(self.s_doorbuy.script_power) && !level.var_1f0b531f139f7db0) {
      return;
    }
  }

  if(player.var_e3ece88b671c9b77 || self.var_df00f5fbf4a6d195) {
    return;
  }

  if(var_54f8d266ca684f81) {
    if(level.var_a93ba697bc9fda85 && player currency::function_a1686337d9f29f1f(self.s_doorbuy.script_currency, int(self.s_doorbuy.script_cost / 2)) && !self.s_doorbuy.var_6b6c1bfda2809bae) {
      var_87a61a281906b856 = player currency::get_currency_amount(self.s_doorbuy.script_currency);

      if(var_87a61a281906b856 > 0) {
        var_55ee15cc85b242c1 = int(self.s_doorbuy.script_cost / 2);
        self.s_doorbuy.script_cost -= var_55ee15cc85b242c1;
        self.s_doorbuy.var_6b6c1bfda2809bae = 1;
        self.s_doorbuy.var_82715ba80990f81e = player;
        thread function_2b67728ef24e3715(var_55ee15cc85b242c1);
        player currency::function_b5fe1e05c892a7f3(self.s_doorbuy.script_currency, var_55ee15cc85b242c1);

        if(!isDefined(player.var_dca93285457bf509)) {
          player.var_dca93285457bf509 = 0;
        }

        player.var_dca93285457bf509++;
        player namespace_c0b0d8882c98e10a::function_b814b25c8d99fd02();
        player playsoundtoplayer("ui_zm_core_door_purchase_partial", player);
        var_779c2c832b8369c1 = utility::getsharedfunc(#"doorbuy", #"hash_1388194a849c420b");

        if(isfunction(var_779c2c832b8369c1)) {
          self thread[[var_779c2c832b8369c1]](player, 1);
        }

        params = spawnStruct();
        params.cost = var_55ee15cc85b242c1;
        params.currency = self.s_doorbuy.script_currency;
        params.var_d7d2b4b8f48f6639 = self.s_doorbuy.origin;
        player callback::callback("doorbuy_contributed", params);
        player thread function_e149dd6f849b963b();
        return;
      }
    } else {
      player playsoundtoplayer("ui_zm_core_door_purchase_deny", player);
      return;
    }
  }

  if(isDefined(player) && isDefined(self.s_doorbuy.script_currency) && isDefined(self.s_doorbuy.script_cost)) {
    if(!player currency::attempt_purchase(self.s_doorbuy.script_currency, self.s_doorbuy.script_cost, 1, 1)) {
      player playsoundtoplayer("ui_zm_core_door_purchase_deny", player);
      return;
    }

    if(level.var_a93ba697bc9fda85) {
      player thread function_e149dd6f849b963b();
    }
  }

  if(isPlayer(player)) {
    if(!(self.s_doorbuy.var_6b6c1bfda2809bae && self.s_doorbuy.var_82715ba80990f81e == player)) {
      if(!isDefined(player.var_dca93285457bf509)) {
        player.var_dca93285457bf509 = 0;
      }

      player.var_dca93285457bf509++;
      player namespace_c0b0d8882c98e10a::function_b814b25c8d99fd02();
    }

    self.s_doorbuy.var_3afec3dad4f5df6 = player;
    var_779c2c832b8369c1 = utility::getsharedfunc(#"doorbuy", #"hash_1388194a849c420b");

    if(isfunction(var_779c2c832b8369c1)) {
      self thread[[var_779c2c832b8369c1]](player, 0);
    }

    params = spawnStruct();
    params.cost = self.s_doorbuy.script_cost;
    params.currency = self.s_doorbuy.script_currency;
    params.var_d7d2b4b8f48f6639 = self.s_doorbuy.origin;
    player callback::callback("doorbuy_bought", params);
  }

  if(isarray(self.doors)) {
    self.doors = function_5713d46873b29625(self.doors);
    var_42abc3295e7d20e6 = 0;
    var_be9c5f516b6a98cf = undefined;
    var_7ee89e7a568d840a = undefined;

    if(isDefined(player)) {
      foreach(door in self.doors) {
        if(door.script_noteworthy == "aether_bomb") {
          var_42abc3295e7d20e6++;

          if(!isDefined(var_be9c5f516b6a98cf) || distance2dsquared(player.origin, door.origin) < var_be9c5f516b6a98cf) {
            var_be9c5f516b6a98cf = distance2dsquared(player.origin, door.origin);
            var_7ee89e7a568d840a = door;
          }
        }
      }
    }

    foreach(door in self.doors) {
      if(door.script_noteworthy == "aether_bomb" && var_42abc3295e7d20e6 > 1 && door != var_7ee89e7a568d840a) {
        continue;
      }

      door thread function_f3160e450543b4f1();
    }
  }

  if(isDefined(self.s_doorbuy.script_flag_set)) {
    var_54196d8915743f8c = strtok(self.s_doorbuy.script_flag_set, ", ");

    foreach(flag in var_54196d8915743f8c) {
      if(!utility::flag(flag)) {
        utility::flag_set(flag);
      }
    }
  }

  level notify(#"door_opened", self);
  self.var_82e5b92a84918d29 = 1;

  if(isDefined(self.s_doorbuy.instance)) {
    var_1e50e779efcca809 = self.s_doorbuy.instance.var_1d6cddfc47031bff["doorbuy_trigger"];

    if(isarray(var_1e50e779efcca809)) {
      foreach(var_aa59d33413a94755 in var_1e50e779efcca809) {
        if(isDefined(var_aa59d33413a94755.interact) && var_aa59d33413a94755.interact != self && var_aa59d33413a94755.interact.var_c3520c71cf883b16) {
          var_aa59d33413a94755.interact delete();
        }
      }
    }
  }

  interacts = [self];

  if(self.var_fa7d41026092afd2.size > 0) {
    interacts = arraycombine(interacts, self.var_fa7d41026092afd2);
  }

  interaction::function_316e9b54139e4683();
  waitframe();

  foreach(interact in interacts) {
    if(interact.script_delete) {
      interact delete();
      continue;
    }

    interact makeunusable();
  }
}

function private function_afd33abc58033464(script_noteworthy) {
  return isDefined(level.var_26f6f781a3927035[script_noteworthy]);
}

function function_187e1dcefd0b97f6(script_noteworthy, function) {
  if(!isDefined(level.var_26f6f781a3927035)) {
    level.var_26f6f781a3927035 = [];
  }

  level.var_26f6f781a3927035[script_noteworthy] = function;
}

function function_f3160e450543b4f1() {
  level endon(#"game_ended");

  if(!isDefined(self)) {
    return;
  }

  if(self.var_c1c98a810b837560) {
    return;
  }

  self endon(#"death");

  if(isDefined(self.s_doorbuy.script_flag_set)) {
    var_54196d8915743f8c = strtok(self.s_doorbuy.script_flag_set, ", ");
  } else {
    var_54196d8915743f8c = [];
  }

  if(isDefined(self.script_label)) {
    switch (self.script_label) {
      case #"hash_c74793819e403f51":
        wait 2;
        break;
      case #"hash_636f553f8477a0b":
        self setModel("t10_zm_energy_barrier_05_green");
        break;
      default:
        break;
    }
  }

  var_1c4c6c3dbf51118d = 1;

  if(isDefined(self.targetname)) {
    var_1633aeb19852e197 = utility::getStructArray(self.targetname + "_mayh", "targetname");

    foreach(var_24d6d9cd2ddcc833 in var_1633aeb19852e197) {
      if(var_24d6d9cd2ddcc833.script_noteworthy == "door_mayh") {
        var_24d6d9cd2ddcc833 thread function_85021eb2917afa72();
        var_1c4c6c3dbf51118d = 0;
      }
    }
  }

  if(self.script_noteworthy == "aether_charge_doorbuy") {
    var_1c4c6c3dbf51118d = 0;
  }

  params = spawnStruct();
  params.door = self;
  params.var_2b2b71e36771153 = [];

  foreach(flag in var_54196d8915743f8c) {
    if(!utility::flag(flag)) {
      utility::flag_set(flag);
    }

    params.var_2b2b71e36771153[params.var_2b2b71e36771153.size] = flag;
  }

  level callback::callback("doorbuy_opened", params);
  level callback::callback("wall_destroyed", params);
  level.var_1ef53da1fb9bf43d = 1;
  self.var_c1c98a810b837560 = 1;
  self notify(#"hash_889bb279d4fa8cd0");

  if(var_1c4c6c3dbf51118d) {
    function_41162e3b2e5b672c();
  }

  if(isent(self)) {
    self connectpaths();
  }

  if(isDefined(self.var_954ab25ca7274839)) {
    self.var_954ab25ca7274839 calloutmarkerping::function_608710c894185549();
    self.var_954ab25ca7274839 freescriptable();
  }

  if(isarray(self.var_fc824b622a52db8d)) {
    foreach(interact in self.var_fc824b622a52db8d) {
      if(isDefined(interact)) {
        interact interaction::function_316e9b54139e4683();
        interact makeunusable();
      }
    }
  }

  if(self isscriptable() || !isent(self) && self isscriptableinstance()) {
    self setscriptablepartstate("base", "opening");

    if(self getscriptablehaspart("fx")) {
      self setscriptablepartstate("fx", "off");
    }

    if(self getscriptablehaspart("icon") && self getscriptableparthasstate("icon", "hide")) {
      utility::ent_flag_wait("minimap_floor_setup_complete");
      calloutmarkerping::function_608710c894185549();
      self setscriptablepartstate("icon", "hide");
    }

    if(self.script_delete) {
      thread delete_door(level.var_7cdfe561c60155c7);
    }
  } else if(self.script_noteworthy == "trig_rumble_mobile_barrier") {
    self delete();
  } else if(self.script_string == "garage_panel") {
    move_time = 0.5;
    var_ba9d65df923fabfe = 20;
    var_16f73ec8e797f5fb = [self];

    for(var_f0a4307e012c5906 = self; var_f0a4307e012c5906.target; var_f0a4307e012c5906 = var_2ad6fa4b187840ee) {
      var_2ad6fa4b187840ee = getEnt(var_f0a4307e012c5906.target, "targetname");
      var_16f73ec8e797f5fb[var_16f73ec8e797f5fb.size] = var_2ad6fa4b187840ee;
    }

    var_16f73ec8e797f5fb = arrayreverse(var_16f73ec8e797f5fb);

    foreach(var_5c79cec6ebeba190 in var_16f73ec8e797f5fb) {
      foreach(panel in var_16f73ec8e797f5fb) {
        if(panel != var_5c79cec6ebeba190) {
          panel moveTo(panel.origin + var_ba9d65df923fabfe * anglestoup(panel.angles), move_time);
        }
      }

      var_5c79cec6ebeba190 rotateroll(90, move_time);
      var_5c79cec6ebeba190 movez(var_ba9d65df923fabfe, move_time);

      if(var_5c79cec6ebeba190 != var_16f73ec8e797f5fb[var_16f73ec8e797f5fb.size - 1]) {
        wait move_time;
      }
    }
  } else {
    n_time = self.var_f1be77dc9d0b94af ?? 0;
    n_time = clamp(n_time, 0, 999);

    if(self.classname != "script_brushmodel") {
      if(isDefined(self.var_3d27d4e5024f245e)) {
        self playSound(self.var_3d27d4e5024f245e);
      }
    }

    if(self.classname != "trigger_multiple") {
      self notsolid();
    }

    if(n_time > 0) {
      self.var_9da50bdf870d4af8 = self.origin;
      self.var_c3e9a8dee767ec16 = self.angles;

      if(isDefined(self.var_9e2546ba1240db54)) {
        self moveTo(self.var_9e2546ba1240db54, n_time);

        if(isDefined(self.var_c469cbb9729b47aa)) {
          self rotateTo(self.var_c469cbb9729b47aa, n_time);
        }

        self waittill(#"movedone");

        if(isDefined(self.var_1d5250246632b2e5)) {
          self.var_1d5250246632b2e5 solid();
          self.var_1d5250246632b2e5 disconnectPaths();
        }

        self solid();
        self disconnectPaths();
      } else {
        self movez(-150, n_time);
        self waittill(#"movedone");
        self delete();
      }

      if(self.script_delete) {
        self delete();
      }
    } else if(self.s_doorbuy.var_870561c2bbbdb6b7 && !self.var_29b8bf859c59528f) {
      self hide();

      if(self.classname == "trigger_multiple") {
        self triggerdisable();
      }
    } else {
      self delete();
    }
  }

  if(self) {
    if(!isDefined(self.var_9e2546ba1240db54)) {
      self.var_9e2546ba1240db54 = self.origin;
    }

    if(!isDefined(self.var_c469cbb9729b47aa)) {
      self.var_c469cbb9729b47aa = self.angles;
    }
  }
}

function delete_door(n_wait) {
  level endon(#"game_ended");

  if(!isDefined(n_wait)) {
    n_wait = 0;
  }

  wait n_wait;

  if(!isent(self)) {
    self freescriptable();
    return;
  }

  self delete();
}

function function_ef4782942e2185a6() {
  var_59c4aaad9a034619 = [];

  foreach(doorbuy in level.a_s_doorbuys) {
    if(doorbuy function_f9df5874c38b508a()) {
      var_59c4aaad9a034619 = arraycombine(var_59c4aaad9a034619, doorbuy.interact.doors);
      var_59c4aaad9a034619 = function_5713d46873b29625(var_59c4aaad9a034619);
    }
  }

  return var_59c4aaad9a034619;
}

function function_f9df5874c38b508a() {
  var_203048bf8e79d87b = isDefined(self.script_power) && issubstr(self.script_power, "power");
  var_99265881bb5ed634 = isDefined(self.script_type) && (self.script_type == "power_open" || self.script_type == "power_transform");
  return var_203048bf8e79d87b || var_99265881bb5ed634;
}

function function_cf1348629c6352a3(func) {
  if(!isDefined(self.var_8a51b1366300646c)) {
    self.var_8a51b1366300646c = [];
  }

  self.var_8a51b1366300646c = arraycombineunique(self.var_8a51b1366300646c, [func]);
}

function function_f036c23977df35fc(var_b0e144194be51c26, var_9bf605f73c24cda5) {
  doors = function_ef4782942e2185a6();
  var_9fff375aea3cfc44 = !isDefined(var_9bf605f73c24cda5);

  foreach(door in doors) {
    var_a507e285448e8204 = door.script_int == var_9bf605f73c24cda5;

    if(!var_a507e285448e8204 && !var_9fff375aea3cfc44) {
      continue;
    }

    assert(isDefined(door.var_8a51b1366300646c), "<dev string:x1c2>");

    foreach(func in door.var_8a51b1366300646c) {
      door thread[[func]](var_b0e144194be51c26);
    }
  }
}

function private function_573923bfcbd19999(var_f539b6b50d2679cc) {
  if(var_f539b6b50d2679cc) {
    thread function_f3160e450543b4f1();
  }
}

function private function_82c21bfa22cb1bf5(var_f539b6b50d2679cc) {
  if(var_f539b6b50d2679cc) {
    foreach(interact in self.var_fc824b622a52db8d) {
      hint_data = interact function_fba1e29fd1ae8c28();
      interact interaction::function_af52852574b123e1(hint_data.var_ca8523ea008acd97, interact.script_cost);
      interact sethintinoperable(0);
      interact setCursorHint(hint_data.var_20bfce6f12aa6ba4);

      if(self.script_noteworthy != "no_minimap") {
        self.var_954ab25ca7274839 calloutmarkerping::function_608710c894185549();
        self.var_954ab25ca7274839 freescriptable();
        self.var_954ab25ca7274839 = spawnscriptable("cp_mp_doorbuy_minimap", self.origin, self.angles);
      }
    }
  }
}

function private function_e8f08707cbe08605() {
  var_5c961989955a899f = self.script_type;

  if(!isDefined(var_5c961989955a899f)) {
    if(function_f9df5874c38b508a()) {
      var_5c961989955a899f = "power_open";
    } else {
      return;
    }
  }

  switch (var_5c961989955a899f) {
    case #"hash_40cb59b986cd76c7":
      foreach(door in self.interact.doors) {
        door function_cf1348629c6352a3(&function_573923bfcbd19999);
      }

      break;
    case #"hash_8ad550d7a39a5a2d":
      foreach(door in self.interact.doors) {
        door function_cf1348629c6352a3(&function_82c21bfa22cb1bf5);
      }

      break;
  }
}

function function_c709b3a87635155e() {
  level.var_1f0b531f139f7db0 = 1;

  foreach(s_doorbuy in level.a_s_doorbuys) {
    if(isDefined(s_doorbuy.interact)) {
      s_doorbuy.interact thread doorbuy_used();
    }
  }

  level.var_1f0b531f139f7db0 = undefined;
}

function private function_85021eb2917afa72() {
  level endon(#"game_ended");

  if(isDefined(self.script_parameters) && isDefined(self.targetname)) {
    wait 2;
    function_41162e3b2e5b672c();
    spawnmayhem(self.targetname, self.script_parameters, self.origin, self.angles);
    wait 2;
    killmayhem(self.targetname);
  }
}

function function_41162e3b2e5b672c() {
  if(!isent(self)) {
    return;
  }

  var_913f116085eb2ee9 = self getlinkedchildren();

  if(isDefined(var_913f116085eb2ee9)) {
    foreach(ent in var_913f116085eb2ee9) {
      if(ent.classname == "grenade") {
        ent weapons::deleteexplosive();
      }
    }
  }
}

function private function_4fbcbb3b237c6a9a() {
  devgui::function_9082edeb5db93280("<dev string:x1f4>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x201>", "<dev string:x215>", &function_9057649876b078ca, 1);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x229>", "<dev string:x23b>", &function_c709b3a87635155e);
  devgui::function_77df7fe7dd273e10();
}

function private function_9057649876b078ca() {
  var_344c87cda146b92c = (0, 0, 4);
  var_5fa3f6d1b0b826ae = 0.25;

  while(true) {
    foreach(s_doorbuy in level.a_s_doorbuys) {
      if(!isDefined(s_doorbuy.interact)) {
        continue;
      }

      var_d876b0c0fe4d6eba = "<dev string:x24d>";

      if(isDefined(s_doorbuy.script_tag) && s_doorbuy.interact tagexists(s_doorbuy.script_tag)) {
        v_position = s_doorbuy.interact gettagorigin(s_doorbuy.script_tag);
        var_d876b0c0fe4d6eba = s_doorbuy.script_tag;
      } else if(s_doorbuy.interact tagexists("<dev string:x258>")) {
        v_position = s_doorbuy.interact gettagorigin("<dev string:x258>", 1);
        var_d876b0c0fe4d6eba = "<dev string:x258>";
      } else {
        v_position = s_doorbuy.interact.origin;
      }

      if(s_doorbuy.interact.var_2edab1067afe8daa) {
        level thread utility::draw_entity_bounds(s_doorbuy.interact, 0.05);
      } else {
        utility::draw_circle(v_position, s_doorbuy.interact.var_cfb168905b4e59ca, (0, 0, 1), 1, 0, 1);
      }

      print3d(v_position, "<dev string:x261>" + s_doorbuy.script_currency, (0, 1, 0), 1, var_5fa3f6d1b0b826ae);
      print3d(v_position - var_344c87cda146b92c, "<dev string:x271>" + s_doorbuy.script_cost, (0, 1, 0), 1, var_5fa3f6d1b0b826ae);
      var_48f00037492d88d8 = "<dev string:x278>";
      var_37e5fb4c5b9bae4b = "<dev string:x278>";

      if(isDefined(s_doorbuy.script_flag_set)) {
        var_54196d8915743f8c = strtok(s_doorbuy.script_flag_set, "<dev string:x279>");

        foreach(str_flag in var_54196d8915743f8c) {
          var_48f00037492d88d8 = var_48f00037492d88d8 + str_flag + "<dev string:x27c>";
        }

        if(isDefined(level.zone_manager) && isarray(level.zone_manager.defs)) {
          foreach(var_e7476cf4916b5a8 in level.zone_manager.defs) {
            if(isarray(var_e7476cf4916b5a8.var_c96b1c3cfbbd6aac)) {
              foreach(var_4cdafb4532dd9de4, var_80c365ca801455af in var_e7476cf4916b5a8.var_c96b1c3cfbbd6aac) {
                if(isarray(var_80c365ca801455af.flags)) {
                  foreach(str_flag in var_80c365ca801455af.flags) {
                    if(arraycontains(var_54196d8915743f8c, str_flag)) {
                      var_37e5fb4c5b9bae4b = var_37e5fb4c5b9bae4b + var_4cdafb4532dd9de4 + "<dev string:x27c>";
                      break;
                    }
                  }
                }
              }
            }
          }
        }
      }

      print3d(v_position - var_344c87cda146b92c * 2, "<dev string:x27e>" + var_48f00037492d88d8, (0, 1, 0), 1, 0.25);
      print3d(v_position - var_344c87cda146b92c * 3, "<dev string:x28b>" + var_37e5fb4c5b9bae4b, (0, 1, 0), 1, 0.25);
      print3d(v_position - var_344c87cda146b92c * 4, "<dev string:x29c>" + (s_doorbuy.script_power ?? "<dev string:x278>"), (0, 1, 0), 1, 0.25);

      if(s_doorbuy.interact.var_c3520c71cf883b16) {
        var_b7fb3f7044fdbed2 = "<dev string:x2a9>";
        var_d876b0c0fe4d6eba = "<dev string:x278>";
      } else {
        var_b7fb3f7044fdbed2 = "<dev string:x2b1>";
        var_d876b0c0fe4d6eba = "<dev string:x2b8>" + var_d876b0c0fe4d6eba + "<dev string:x2bf>";
      }

      print3d(v_position - var_344c87cda146b92c * 5, "<dev string:x2c1>" + var_b7fb3f7044fdbed2 + var_d876b0c0fe4d6eba, (0, 1, 0), 1, 0.25);

      if(isarray(s_doorbuy.interact.doors)) {
        s_doorbuy.interact.doors = function_5713d46873b29625(s_doorbuy.interact.doors);

        foreach(door in s_doorbuy.interact.doors) {
          line(v_position, door.origin, (0, 0, 1));
          sphere(door.origin, 10, (0, 0, 1));

          if(door isscriptable()) {
            print3d(door.origin, "<dev string:x2d3>", (0, 1, 0), 1, 0.25);
            continue;
          }

          print3d(door.origin, "<dev string:x2e9>", (0, 1, 0), 1, 0.25);
        }
      }
    }

    waitframe();
  }
}

# /