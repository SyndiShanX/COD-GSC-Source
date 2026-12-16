/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2d723e2f5feb672b.gsc
**********************************************/

#using script_14d76aa023628152;
#using script_169d47bdecd29782;
#using script_16ea1b94f0f381b3;
#using script_208a12cbcccbfa63;
#using script_2b51dca51198db31;
#using script_3c8ea7f78632414c;
#using scripts\mp\common\field_upgrades\field_upgrades.gsc;
#using script_6276e85e5a96fa38;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using script_762e73cd6088bff;
#using scripts\common\ai;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\scene;
#using scripts\common\status_effects\effect_charm;
#using scripts\common\status_effects\effect_slow;
#using scripts\common\system;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle;
#using scripts\common\vehicle_occupancy;
#using scripts\mp\entityheadicons;
#using scripts\mp\loot\common_item;
#using scripts\mp\playerhealth;
#using scripts\mp\supers;

#namespace namespace_761214dee9ea9b64;

function private autoexec __init__system__() {
  system::register(#"toxic_growth", undefined, undefined, &init);
}

function init() {
  superbundle = field_upgrades::function_1fcc83f10e7752e5("super_toxic_growth");

  if(!isDefined(superbundle)) {
    return;
  }

  utility::flag_wait("supers_initialized");

  if(!isDefined(level.var_80ec21e17cb08bce)) {
    level.var_80ec21e17cb08bce = [];
  }

  supers_mp::function_48aaa60b2ce7b8a1("super_toxic_growth", &function_9f09cad4379a1344, &function_730a6bd4130d1d6f, &function_9ca009654f846b93, &function_543be607382d7fa3, undefined, &function_9f09cad4379a1344);
  utility::registersharedfunc(#"hash_9c7175ca99712a52", #"hash_5be81aa03d585570", &function_7dea3aa5813ff7cd);
  level._effect["toxic_growth_aoe_explode"] = loadfxasset("vfx_sat_zm_gp_toxic_growth_aoe_exp");
  level._effect["toxic_growth_launch"] = loadfxasset("vfx_sat_zm_gp_toxic_growth_vines_amb");
  level callback::add(#"on_ai_killed_medal", &on_killed_medal);
  level callback::add("scripted_item_used", &function_d557d6e71ba771b5);
  level callback::add(#"on_ai_killed", &function_8d5505819cc6e1c2);
  level callback::add("scripted_item_can_use", &function_76e0df8a973d88c7);
  level callback::add("scripted_item_can_autouse", &function_317b563828f85e00);
  scene::function_85b13b837056bc8b(&function_caae8949ac8b51e1);

  if(utility::issharedfuncdefined(#"medal", #"register_on_kill_medal_callback", 0)) {
    if(isDefined(level.var_926e98bf69477553["super_toxic_growth"])) {
      var_aa7919c06884da72 = level.var_926e98bf69477553["super_toxic_growth"].offhandweapon;
      utility::callsharedfunc(#"medal", #"register_on_kill_medal_callback", var_aa7919c06884da72, &function_46b4c3e05957a762);
    }
  }

  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::add_devgui_command("<dev string:x3a>", "<dev string:x4c>");
  devgui::add_devgui_command("<dev string:x7a>", "<dev string:x8f>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:xc1>", "<dev string:xde>", &function_81bd2847fbb94956, 1);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xf6>", "<dev string:x10f>", &function_8f96fc5e3f1a54c7);
  devgui::function_77df7fe7dd273e10();
}

function function_8f96fc5e3f1a54c7() {
  function_14172eaf8868741f();
}

function function_81bd2847fbb94956() {
  while(true) {
    foreach(var_23a4a32a6c858b91 in level.var_80ec21e17cb08bce) {
      print3d(var_23a4a32a6c858b91.origin, "<dev string:x128>" + (var_23a4a32a6c858b91.owner.name ?? "<dev string:x13d>"), (0, 0.75, 0), undefined, 0.25, undefined, 1);
      print3d(var_23a4a32a6c858b91.origin + (0, 0, -5), "<dev string:x13e>" + var_23a4a32a6c858b91.health, (0, 0.75, 0), undefined, 0.25, undefined, 1);

      if(isDefined(var_23a4a32a6c858b91.var_dcee11752ff222a4)) {
        sphere(var_23a4a32a6c858b91.var_dcee11752ff222a4.origin, 10, (0, 0.75, 0));
      }

      if(isDefined(var_23a4a32a6c858b91.var_2943ca440c2e5191)) {
        var_77be3669189a4fe3 = int((var_23a4a32a6c858b91.var_2943ca440c2e5191 - gettime()) * 0.001);
        print3d(var_23a4a32a6c858b91.origin + (0, 0, -10), "<dev string:x154>" + var_77be3669189a4fe3, (0, 0.75, 0), undefined, 0.25, undefined, 1);
      }

      if(isalive(var_23a4a32a6c858b91.var_d0f3f031717444b8) && isDefined(var_23a4a32a6c858b91.var_d0f3f031717444b8.var_afe5dff090911def)) {
        var_77be3669189a4fe3 = int((var_23a4a32a6c858b91.var_d0f3f031717444b8.var_afe5dff090911def - gettime()) * 0.001);
        print3d(var_23a4a32a6c858b91.origin + (0, 0, 80), "<dev string:x172>" + var_77be3669189a4fe3, (0, 0.75, 0), undefined, 0.25, undefined, 1);
      }
    }

    waitframe();
  }
}

function private function_caae8949ac8b51e1() {
  var_79b71dd6eb150719 = scene::function_5fe163f439457bd0();

  foreach(player in var_79b71dd6eb150719) {
    function_14172eaf8868741f(player);
  }
}

function function_9f09cad4379a1344() {
  if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"toxic_growth_extra_charge") && !isDefined(self.perks["specialty_overcharge_field_upgrade"])) {
    perk::giveperk("specialty_overcharge_field_upgrade");
  }
}

function function_730a6bd4130d1d6f() {
  if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"toxic_growth_extra_charge") && isDefined(self.perks["specialty_overcharge_field_upgrade"])) {
    perk::removeperk("specialty_overcharge_field_upgrade");
  }

  if(isDefined(self.var_87e9b1896b9a4e5f)) {
    self.super.staticdata.usetime = self.var_87e9b1896b9a4e5f;
  }
}

function function_6a297c56f744389a() {
  if(!self isonground()) {
    v_ground = getgroundposition(self.origin, 32);
    var_2dc7498b24b43347 = distance(v_ground, self.origin);

    if(var_2dc7498b24b43347 > 200) {
      return false;
    }
  }

  return true;
}

function function_9ca009654f846b93() {
  bundle = level.var_926e98bf69477553["super_toxic_growth"];

  if(isDefined(bundle) && function_6a297c56f744389a()) {
    var_aa7919c06884da72 = bundle.offhandweapon;
    deploysuccess = field_upgrades::function_82a172dd661bf010(var_aa7919c06884da72, "super_toxic_growth");

    if(deploysuccess) {
      utility::function_7c10ea82c1e305b8(#"wand_fx_toxic_growth", #"on");
      thread function_e837582d27efd8fb(var_aa7919c06884da72);

      if(bundle.var_8b9eade13fbfb044) {
        assert(!callback::exists(#"hash_c01295ba6fceedef", &cancel));
        callback::add(#"hash_c01295ba6fceedef", &cancel);
      }

      return true;
    }
  }

  return false;
}

function function_543be607382d7fa3(fromdeath, attacker) {
  return false;
}

function private cancel(params) {
  if(isarray(self.var_6cf1e7b5b0da21cb)) {
    foreach(toxic_growth in self.var_6cf1e7b5b0da21cb) {
      toxic_growth function_7dea3aa5813ff7cd(1);
    }

    self.var_6cf1e7b5b0da21cb = undefined;
  }
}

function function_e837582d27efd8fb(var_aa7919c06884da72) {
  if(!isPlayer(self) || !isalive(self)) {
    return;
  }

  if(!isDefined(self.var_80ec21e17cb08bce)) {
    self.var_80ec21e17cb08bce = [];
  }

  self.var_4df597be2980bf60 = 0;
  self.var_901b08308f13264a = 0;
  result = vehicle::is_in_vehicle();

  if(result) {
    seatid = vehicle_occupancy::function_338f50d73ebf6fe4(self.vehicle, self);
    data = vehicle_occupancy::function_759b1ac7685fb992(self.vehicle, self, seatid);

    if(isDefined(data.origin)) {
      location = data.origin;
      var_23a4a32a6c858b91 = function_21359ad0063177f9(location, self.angles, var_aa7919c06884da72);
    } else {
      location = self.vehicle.origin + (0, 0, 10);
      var_23a4a32a6c858b91 = function_21359ad0063177f9(location, self.angles, var_aa7919c06884da72);
    }
  } else {
    upvector = (0, 0, 1);
    forward = anglesToForward(self getplayerangles());
    var_aaeb5466ff9c9f8f = 20;
    var_7cb64e9619dc529f = 30;
    var_72ade1f0d2b935c8 = getdvarint(@ "hash_87e056e706f7847f", 275);

    if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"toxic_growth_crescent")) {
      origin = self gettagorigin("j_wrist_le", 1);

      if(!isDefined(origin)) {
        origin = self gettagorigin("tag_accessory_left");
      }

      var_1efb0219d589ac0e = origin + upvector * var_aaeb5466ff9c9f8f + forward * var_7cb64e9619dc529f;
      var_8eb93aaf975c2c0d = forward * var_72ade1f0d2b935c8 / 2 + self getvelocity();
      var_e25d6b069308d27 = function_21359ad0063177f9(origin, self.angles, var_aa7919c06884da72, var_1efb0219d589ac0e, var_8eb93aaf975c2c0d, "left");
      var_c33f230cf6ba23d8 = function_21359ad0063177f9(origin, self.angles, var_aa7919c06884da72, var_1efb0219d589ac0e, var_8eb93aaf975c2c0d, "right");
      var_23a4a32a6c858b91 = [var_e25d6b069308d27, var_c33f230cf6ba23d8];
      var_e25d6b069308d27.var_73df21921266bd70 = [var_c33f230cf6ba23d8];
      var_c33f230cf6ba23d8.var_73df21921266bd70 = [var_e25d6b069308d27];
      var_e25d6b069308d27.var_4339bf64a2d19e61 = 1;
      var_c33f230cf6ba23d8.var_4339bf64a2d19e61 = 1;
    } else {
      origin = self gettagorigin("j_wrist_le", 1);

      if(!isDefined(origin)) {
        origin = self gettagorigin("tag_accessory_left");
      }

      var_1efb0219d589ac0e = origin + upvector * var_aaeb5466ff9c9f8f + forward * var_7cb64e9619dc529f;
      var_8eb93aaf975c2c0d = forward * var_72ade1f0d2b935c8 + self getvelocity();
      var_23a4a32a6c858b91 = function_21359ad0063177f9(origin, self.angles, var_aa7919c06884da72, var_1efb0219d589ac0e, var_8eb93aaf975c2c0d);
    }
  }

  if(isarray(var_23a4a32a6c858b91)) {
    foreach(var_bdf8eb3514f41aa1 in var_23a4a32a6c858b91) {
      self.var_80ec21e17cb08bce[self.var_80ec21e17cb08bce.size] = var_bdf8eb3514f41aa1;
      level.var_80ec21e17cb08bce[level.var_80ec21e17cb08bce.size] = var_bdf8eb3514f41aa1;
    }
  } else {
    self.var_80ec21e17cb08bce[self.var_80ec21e17cb08bce.size] = var_23a4a32a6c858b91;
    level.var_80ec21e17cb08bce[level.var_80ec21e17cb08bce.size] = var_23a4a32a6c858b91;
  }

  var_69e8dcdd7cf844e9 = level.var_926e98bf69477553["super_toxic_growth"].var_4db822c0f530998a ?? 3;

  if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"toxic_growth_crescent")) {
    var_f6dab7dee3767b4e = var_69e8dcdd7cf844e9 * 2;
  } else {
    var_f6dab7dee3767b4e = var_69e8dcdd7cf844e9;
  }

  if(self.var_80ec21e17cb08bce.size > var_f6dab7dee3767b4e) {
    var_6e3ba9e72a6511c5 = self.var_80ec21e17cb08bce.size - var_f6dab7dee3767b4e;
    var_18f02c033420136f = [];

    for(i = 0; i < var_6e3ba9e72a6511c5; i++) {
      var_18f02c033420136f[var_18f02c033420136f.size] = self.var_80ec21e17cb08bce[i];
    }

    foreach(var_775cdc5566d72418 in var_18f02c033420136f) {
      var_775cdc5566d72418 thread function_7dea3aa5813ff7cd();
    }
  }
}

function private function_21359ad0063177f9(origin, angles, var_aa7919c06884da72, var_1efb0219d589ac0e, var_8eb93aaf975c2c0d, var_a847330c22697d85) {
  grenade = magicgrenademanual(var_aa7919c06884da72, origin, var_8eb93aaf975c2c0d, 99999, self);
  grenade.var_9eb0e951b21fa1ff = 1;
  grenade.var_b914fa7e22321b2a = &function_7b6e67dfdbc467a5;
  var_23a4a32a6c858b91 = utility::spawn_model(%"tag_origin", grenade.origin, grenade.angles);
  playFXOnTag(utility::getfx("toxic_growth_launch"), var_23a4a32a6c858b91, "tag_origin");
  var_23a4a32a6c858b91 linkTo(grenade, "tag_origin", (0, 0, 0), (0, 0, 0));
  var_23a4a32a6c858b91.var_dcee11752ff222a4 = grenade;
  grenade.var_23a4a32a6c858b91 = var_23a4a32a6c858b91;

  if(!isDefined(self.var_6cf1e7b5b0da21cb)) {
    self.var_6cf1e7b5b0da21cb = [];
  }

  self.var_6cf1e7b5b0da21cb[self.var_6cf1e7b5b0da21cb.size] = var_23a4a32a6c858b91;
  thread function_bdc8ef6f994e7b14(grenade, var_23a4a32a6c858b91, var_aa7919c06884da72, var_a847330c22697d85);
  return var_23a4a32a6c858b91;
}

function private function_7b6e67dfdbc467a5() {
  if(isDefined(self.var_23a4a32a6c858b91)) {
    self.var_23a4a32a6c858b91 thread function_7dea3aa5813ff7cd();
    return;
  }

  self delete();
}

function private function_bdc8ef6f994e7b14(grenade, var_23a4a32a6c858b91, var_aa7919c06884da72, var_a847330c22697d85) {
  n_start_time = gettime();
  msg = grenade utility::waittill_any_timeout(3, "missile_stuck");
  var_9414e2939faf3eec = gettime() - n_start_time;
  var_93ffd2f6efbaf7f5 = 1000;

  if(var_9414e2939faf3eec < var_93ffd2f6efbaf7f5) {
    wait utility::function_6f5d2e1f1ff70482(var_93ffd2f6efbaf7f5 - var_9414e2939faf3eec);
  }

  if(!(isDefined(self) && isDefined(grenade))) {
    if(isDefined(grenade)) {
      grenade delete();
    }

    return;
  }

  if(var_a847330c22697d85 == "left") {
    var_1797ef2d4e032c54 = grenade.origin + anglestoleft(grenade.angles) * getdvarint(@ "hash_4a6c0c6c7ef58210", 40);
    var_2823a782ac84421d = combineangles(grenade.angles, (0, getdvarint(@ "hash_81611fe107da5b62", 35), 0));
    grenade.angles = var_2823a782ac84421d;
    var_8b3d3e644b9204f = var_1797ef2d4e032c54;
  } else if(var_a847330c22697d85 == "right") {
    v_right = grenade.origin + anglestoright(grenade.angles) * getdvarint(@ "hash_4a6c0c6c7ef58210", 40);
    var_236cbef37f49e2be = combineangles(grenade.angles, (0, -1 * getdvarint(@ "hash_81611fe107da5b62", 35), 0));
    grenade.angles = var_236cbef37f49e2be;
    var_8b3d3e644b9204f = v_right;
  } else {
    var_8b3d3e644b9204f = grenade.origin;
  }

  if(!ispointonnavmesh(var_8b3d3e644b9204f, undefined, undefined, undefined, undefined, 1) || utility::issharedfuncdefined(#"zombie", #"hash_bad01cbc996e3dba") && !utility::callsharedfunc(#"zombie", #"hash_bad01cbc996e3dba", var_8b3d3e644b9204f)) {
    var_9203d05f9e8c274f = getrandomnavpoints(self.origin ?? var_8b3d3e644b9204f, 400, 25, undefined, 1);
    var_42a12bb791ae12d8 = [];

    foreach(var_212f700d4f3f26fe in var_9203d05f9e8c274f) {
      if(!ispointonnavmesh(var_212f700d4f3f26fe) || utility::issharedfuncdefined(#"zombie", #"hash_bad01cbc996e3dba") && !utility::callsharedfunc(#"zombie", #"hash_bad01cbc996e3dba", var_212f700d4f3f26fe)) {
        continue;
      }

      var_42a12bb791ae12d8[var_42a12bb791ae12d8.size] = {
        #origin: var_212f700d4f3f26fe
      };
    }

    var_42a12bb791ae12d8 = utility::get_array_of_closest(var_8b3d3e644b9204f, var_42a12bb791ae12d8);
    var_6b1405306af8590b = var_42a12bb791ae12d8[0].origin ?? self.origin ?? var_8b3d3e644b9204f;

    if(var_a847330c22697d85 == "left") {
      var_1797ef2d4e032c54 = var_6b1405306af8590b;
    } else if(var_a847330c22697d85 == "right") {
      v_right = var_6b1405306af8590b;
    } else {
      grenade.origin = var_6b1405306af8590b;
      var_23a4a32a6c858b91.origin = var_6b1405306af8590b;
    }
  }

  if(isDefined(var_a847330c22697d85)) {
    thread function_870437b389a5b0dc(2, utility::getfx("toxic_growth_launch"), var_23a4a32a6c858b91, "tag_origin");
    var_23a4a32a6c858b91 setModel(%"sat_zm_gp_toxic_growth_fxanim");
    var_23a4a32a6c858b91 utility::function_7c10ea82c1e305b8("base", "on");
    e_mover = utility::spawn_tag_origin(grenade.origin, grenade.angles);
    grenade linkTo(e_mover, "tag_origin", (0, 0, 0), (0, 0, 0));
    e_mover moveTo(var_1797ef2d4e032c54 ?? v_right, 1);
    e_mover rotateTo(var_2823a782ac84421d ?? var_236cbef37f49e2be, 1);
    e_mover waittill(#"movedone");
    e_mover delete();
  } else {
    thread function_870437b389a5b0dc(2, utility::getfx("toxic_growth_launch"), var_23a4a32a6c858b91, "tag_origin");
    var_23a4a32a6c858b91 setModel(%"sat_zm_gp_toxic_growth_fxanim");
    var_23a4a32a6c858b91 utility::function_7c10ea82c1e305b8("base", "on");
  }

  var_c2dc9586a6672e5 = level.var_926e98bf69477553["super_toxic_growth"];
  var_23a4a32a6c858b91.weapon = makeweapon(var_aa7919c06884da72);
  var_23a4a32a6c858b91.owner = self;
  var_23a4a32a6c858b91.trigger = spawn("noent_volume_trigger_box", var_23a4a32a6c858b91.origin, 0, (25, 45, 30), (25, 45, 30));
  var_23a4a32a6c858b91.trigger.angles = var_23a4a32a6c858b91.angles;
  var_23a4a32a6c858b91.trigger.var_23a4a32a6c858b91 = var_23a4a32a6c858b91;
  var_23a4a32a6c858b91.health = var_c2dc9586a6672e5.toxicgrowthhealth ?? 1000;

  if(var_c2dc9586a6672e5.var_9526fd5c44eee510 && var_c2dc9586a6672e5.headicon_enable) {
    var_23a4a32a6c858b91.superref = "super_toxic_growth";
    var_23a4a32a6c858b91.team = self.team;
    var_23a4a32a6c858b91.headiconid = entityheadicons::setheadicon_fieldupgrade(var_23a4a32a6c858b91, undefined, var_23a4a32a6c858b91.origin + (0, 0, 50));
  }

  if(utility::issharedfuncdefined(#"hash_9c7175ca99712a52", #"hash_cdd6f2adac6fa957")) {
    utility::callsharedfunc(#"hash_9c7175ca99712a52", #"hash_cdd6f2adac6fa957", var_23a4a32a6c858b91.origin);
  }

  if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"toxic_growth_green_thumb")) {
    var_23a4a32a6c858b91.health += int(var_23a4a32a6c858b91.health * (level.zombie_augments[#"toxic_growth_green_thumb"].var_e4406386dc8ec8ff ?? 1));
  }

  var_23a4a32a6c858b91.badplace = function_de25cf9c9df6efa4(grenade.origin ?? var_23a4a32a6c858b91.origin, 50);
  trigger::makeenterexittrigger(var_23a4a32a6c858b91.trigger, &function_224e0decf927e8db, &function_cb585d99b2abf74f);
  var_23a4a32a6c858b91 thread function_be5b9c95e05f27d9(var_c2dc9586a6672e5.var_ea637cbf53813f21);

  if(var_c2dc9586a6672e5.var_14bc203b507ca838) {
    var_23a4a32a6c858b91.var_e6766cf1f545da94 = var_c2dc9586a6672e5.var_e9fc3916b5af56ef ?? 50;
    var_23a4a32a6c858b91.var_569ce6448ff59264 = &function_b9601fd03dbe217d;
    var_23a4a32a6c858b91.var_ae0cf4bb9bbb2de5 = [];
    var_9dc00de0bc176b3c = squad_utility::getsquadmembers();

    foreach(squadmate in var_9dc00de0bc176b3c) {
      squadmate.var_d681f0e0f5023f4f = squadmate.var_d681f0e0f5023f4f ?? [];
      squadmate.var_d681f0e0f5023f4f[var_23a4a32a6c858b91 getentitynumber()] = var_23a4a32a6c858b91;
      var_23a4a32a6c858b91.var_ae0cf4bb9bbb2de5[var_23a4a32a6c858b91.var_ae0cf4bb9bbb2de5.size] = squadmate;
    }
  }
}

function private function_870437b389a5b0dc(delay, effectid, entity, tag) {
  level endon(#"game_ended");
  entity endon(#"death");
  wait delay;

  if(entity) {
    stopFXOnTag(effectid, entity, tag);
  }
}

function private function_be5b9c95e05f27d9(n_lifetime = 300) {
  self notify(#"hash_274b244b1ba1cdea");
  self endon(#"hash_274b244b1ba1cdea");
  self endon(#"death");
  self.var_2943ca440c2e5191 = gettime() + n_lifetime * 1000;
  wait n_lifetime;
  thread function_7dea3aa5813ff7cd();
}

function private function_b9601fd03dbe217d(damage) {
  if(self.health < damage) {
    thread function_7dea3aa5813ff7cd();
    return;
  }

  self.health -= damage;
}

function private function_14172eaf8868741f(player) {
  if(isPlayer(player)) {
    if(isarray(player.var_80ec21e17cb08bce)) {
      foreach(var_23a4a32a6c858b91 in player.var_80ec21e17cb08bce) {
        var_23a4a32a6c858b91 thread function_7dea3aa5813ff7cd();
      }
    }

    return;
  }

  foreach(var_23a4a32a6c858b91 in level.var_80ec21e17cb08bce) {
    var_23a4a32a6c858b91 thread function_7dea3aa5813ff7cd();
  }
}

function private function_7dea3aa5813ff7cd(var_b12a244882b3494 = 0) {
  if(self.var_5a033095d6202ea9) {
    return;
  }

  player = self.owner;
  self.var_5a033095d6202ea9 = 1;

  if(isDefined(player) && isarray(player.var_6cf1e7b5b0da21cb)) {
    player.var_6cf1e7b5b0da21cb = arrayremove(player.var_6cf1e7b5b0da21cb, self);
  }

  bundle = level.var_926e98bf69477553["super_toxic_growth"];

  if(bundle.var_8b9eade13fbfb044 && (!isDefined(player.var_6cf1e7b5b0da21cb) || player.var_6cf1e7b5b0da21cb.size == 0)) {
    assert(player callback::exists(#"hash_c01295ba6fceedef", &cancel));
    player callback::remove(#"hash_c01295ba6fceedef", &cancel);
  }

  if(!var_b12a244882b3494) {
    utility::function_7c10ea82c1e305b8("base", "off");
  }

  if(isDefined(self.var_ae0cf4bb9bbb2de5)) {
    foreach(squadmate in self.var_ae0cf4bb9bbb2de5) {
      if(isDefined(squadmate.var_d681f0e0f5023f4f) && isDefined(squadmate.var_d681f0e0f5023f4f[self getentitynumber()])) {
        squadmate.var_d681f0e0f5023f4f[self getentitynumber()] = undefined;
      }
    }
  }

  if(isDefined(self.badplace)) {
    destroynavobstacle(self.badplace);
  }

  if(isalive(self.var_d0f3f031717444b8)) {
    self.var_d0f3f031717444b8 thread function_9bf01d0834ca0a67(self);
  }

  if(!var_b12a244882b3494) {
    wait 1;
  }

  if(isarray(self.trigger.var_23a4a32a6c858b91.var_ba596b7dfc5c2597)) {
    foreach(ai in self.trigger.var_23a4a32a6c858b91.var_ba596b7dfc5c2597) {
      ai function_f4fd17bc34aaad58(self.trigger);
    }
  }

  if(isDefined(self.trigger)) {
    if(isarray(self.trigger.triggerenterents)) {
      foreach(ent in self.trigger.triggerenterents) {
        function_cb585d99b2abf74f(ent, self.trigger);
      }
    }

    self.trigger delete();
  }

  if(isDefined(self)) {
    if(isDefined(self.owner)) {
      self.owner callback::callback("field_upgrade_ended", {
        #ref: "super_toxic_growth"});
    }

    if(isDefined(self.var_dcee11752ff222a4)) {
      self.var_dcee11752ff222a4 delete();
    }

    self delete();
  }

  if(isDefined(player) && isDefined(player.var_80ec21e17cb08bce)) {
    player.var_80ec21e17cb08bce = function_5713d46873b29625(player.var_80ec21e17cb08bce);
  }

  level.var_80ec21e17cb08bce = function_5713d46873b29625(level.var_80ec21e17cb08bce);
}

function function_3579c8407b772f(var_23a4a32a6c858b91) {
  if(!isalive(self)) {
    return false;
  }

  if(!isagent(self)) {
    return false;
  }

  if(self.aicategory == "boss" && !self.var_e0207904c8bca4eb) {
    return false;
  }

  if(self.var_2b43e87f8273ae93) {
    return false;
  }

  if(self.var_2259f0a89be4759f) {
    return false;
  }

  if(!isDefined(var_23a4a32a6c858b91)) {
    return false;
  }

  if(var_23a4a32a6c858b91.var_5a033095d6202ea9) {
    return false;
  }

  if(self.var_282c85074c0691df) {
    return false;
  }

  if(isDefined(self.var_a016f917bf6a9137)) {
    return false;
  }

  if(self.team == var_23a4a32a6c858b91.owner.team) {
    return false;
  }

  return true;
}

function function_dfe8a0bbe8c4f2f0(var_23a4a32a6c858b91) {
  if(!level.var_926e98bf69477553["super_toxic_growth"].var_bd734b0a67eb71eb) {
    return false;
  }

  if(!isalive(self)) {
    return false;
  }

  if(!isDefined(var_23a4a32a6c858b91)) {
    return false;
  }

  if(var_23a4a32a6c858b91.var_5a033095d6202ea9) {
    return false;
  }

  if(self.var_2259f0a89be4759f) {
    return false;
  }

  if(self == var_23a4a32a6c858b91.owner || self.team == var_23a4a32a6c858b91.owner.team) {
    return false;
  }

  return true;
}

function private function_21b98f676d874b7a(trigger) {
  if(!function_3579c8407b772f(trigger.var_23a4a32a6c858b91)) {
    return;
  }

  self notify(#"toxic_growth_entered", trigger);
  self.var_2259f0a89be4759f = 1;
  self.var_595a3c94bf52f0ce = trigger.var_23a4a32a6c858b91;
  player = trigger.var_23a4a32a6c858b91.owner;
  utility::function_7c10ea82c1e305b8(#"toxic_growth_fx", #"on");

  if(function_7dceb390b3a588c0(player, trigger)) {
    trigger.var_23a4a32a6c858b91.var_4ae20f38c7bce776 = 1;
    trigger.var_23a4a32a6c858b91.var_d0f3f031717444b8 = self;
    var_dc58879cfee40e71 = level.zombie_augments[#"toxic_growth_cordyception"].var_f96ca3ae285c8ab0;
    self.var_afe5dff090911def = gettime() + var_dc58879cfee40e71 * 1000;
    effect_charm::charm(var_dc58879cfee40e71, player, &function_9bf01d0834ca0a67, "toxic");
    val::set("toxic_growth", "collide_with_ai_allies", 0);
    self disableaimassist();
    self function_fa32376aaa88a7a2(self.origin, 1000);
    enemiesarray = [self];
    level notify(#"hash_323ddea58a826636", player.team, enemiesarray, 1);
    var_1a1c333cb875e7e1 = namespace_9d8e359c3b1041e5::function_870440d8340968c0("zombie_base", zombie_utils::function_4bf8f8029470b1a());
    var_e4b17a51430e8fa5 = level.var_b7d9d7926154819d.var_10a4d370d1a7eda1["brainrot"].var_79ee00753258f705 ?? 0.5;
    var_afe71cbf6df8b2c9 = level.var_b7d9d7926154819d.var_10a4d370d1a7eda1["brainrot"].var_4f81d183aac26f25 ?? 2;
    var_172e08a154e4fddd = level.var_b7d9d7926154819d.var_10a4d370d1a7eda1["brainrot"].var_803c1fd06889eca5 ?? 2;
    var_29f2cb5ee0852502 = 0;

    if(isPlayer(player) && player utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"brainrot_more_damage")) {
      var_db8854d93beb49c7 = 1;
      var_29f2cb5ee0852502 = level.zombie_augments[#"brainrot_more_damage"].var_2ccdfad329f73c24 ?? 0.5;
      var_29f2cb5ee0852502 *= var_1a1c333cb875e7e1;
    }

    ai_tier = namespace_56c17948148b183f::function_feef09f91455fd5a();

    if(ai_tier == 1) {
      self.var_cab75db7e9e5b64c = var_1a1c333cb875e7e1 * var_e4b17a51430e8fa5;

      if(var_29f2cb5ee0852502 != 0) {
        self.var_cab75db7e9e5b64c += var_29f2cb5ee0852502;
      }
    } else if(ai_tier == 2) {
      self.var_cab75db7e9e5b64c = var_1a1c333cb875e7e1 * var_afe71cbf6df8b2c9;

      if(var_29f2cb5ee0852502 != 0) {
        self.var_cab75db7e9e5b64c += var_29f2cb5ee0852502;
      }
    } else if(ai_tier == 3) {
      self.var_cab75db7e9e5b64c = var_1a1c333cb875e7e1 * var_172e08a154e4fddd;

      if(var_29f2cb5ee0852502 != 0) {
        self.var_cab75db7e9e5b64c += var_29f2cb5ee0852502;
      }
    }

    self.var_282c85074c0691df = 1;
    self.ignore_enemy_count = 1;
    val::set("brainrot", "ignoreme", 1);
    self.var_6ca4658d0dbdfa45 = player;
    utility::function_7c10ea82c1e305b8(#"toxic_growth_fx", #"on_charmed");
    self.var_343e94251a521741 = utility::spawn_tag_origin(self.origin, self.angles);
    self.collide_with_ai = 0;
    self motionwarpcancel();
    self linkTo(self.var_343e94251a521741);
    thread function_5e78c91f49586729(trigger.var_23a4a32a6c858b91);
    thread function_d40ddbd0f20e7bbb();
    callback::remove(#"on_ai_killed", &function_5e2740f6837b1cc9);
    callback::add(#"on_ai_killed", &function_5e2740f6837b1cc9);
    callback::callback("on_turned", {});
  } else if(function_2e2fa19772b96696(player, trigger)) {
    thread function_f104dd2ed4964dbe(player, trigger);
  }

  if(!isDefined(trigger.var_23a4a32a6c858b91.var_d0f3f031717444b8) || self != trigger.var_23a4a32a6c858b91.var_d0f3f031717444b8) {
    var_f701773818298fb4 = 1;

    if(utility::issharedfuncdefined(#"zm", #"hash_8e5cbc74839b479b")) {
      var_f701773818298fb4 = level[[utility::getsharedfunc(#"zm", #"hash_8e5cbc74839b479b")]](player, self);
    }

    if(var_f701773818298fb4) {
      var_8f0939653663fe14 = player function_da5b4c9765df371d(self);
      effect_slow::slow("toxic_growth", var_8f0939653663fe14, 999, player, &function_3d9014a4ca5e10d2, 1, "toxic");

      if(trigger.var_23a4a32a6c858b91.var_ee7dc3d79eae1c50) {
        trigger.var_23a4a32a6c858b91.var_ba596b7dfc5c2597 = arraycombineunique(trigger.var_23a4a32a6c858b91.var_ba596b7dfc5c2597, [self]);
      }

      thread function_383cb48f2fc4e290(trigger);
    }
  }
}

function private function_f32da985dc1a6b21(trigger) {
  if(!function_dfe8a0bbe8c4f2f0(trigger.var_23a4a32a6c858b91)) {
    return;
  }

  player = trigger.var_23a4a32a6c858b91.owner;
  self notify(#"toxic_growth_entered", trigger);
  self.var_2259f0a89be4759f = 1;
  self.var_595a3c94bf52f0ce = trigger.var_23a4a32a6c858b91;
  var_8f0939653663fe14 = level.var_926e98bf69477553["super_toxic_growth"].var_ee77572c3cd03dd9 ?? 0.4;
  effect_slow::slow("toxic_growth", var_8f0939653663fe14, 999, player, &function_3d9014a4ca5e10d2, 1, "toxic");
  thread function_90b88f7152ca3fc5(trigger);
}

function private function_b10015b0cdf68ef3(trigger) {
  if(!isDefined(self)) {
    return;
  }

  if(self.var_2259f0a89be4759f) {
    self.var_2259f0a89be4759f = undefined;

    if(self.var_595a3c94bf52f0ce == trigger.var_23a4a32a6c858b91) {
      self.var_595a3c94bf52f0ce = undefined;
    }

    effect_slow::function_80a4bd13b5ba303a("toxic_growth");
    self notify("endon_toxic_growth_player_damage" + string(self getentitynumber()));
  }
}

function function_90b88f7152ca3fc5(trigger) {
  self notify(#"hash_ae93b0155e338ac7");
  self endon(#"hash_ae93b0155e338ac7");
  self endon("endon_toxic_growth_player_damage" + string(self getentitynumber()));
  self endon(#"disconnect");
  trigger endon(#"death");
  owner = trigger.var_23a4a32a6c858b91.owner;
  var_c8fd15f5db57829d = level.var_926e98bf69477553["super_toxic_growth"].var_552623c43b2e75a1 ?? 20;
  n_damage = var_c8fd15f5db57829d * 1;

  if(n_damage <= 0) {
    return;
  }

  while(isalive(self) && self.var_2259f0a89be4759f && isDefined(trigger)) {
    v_origin = self gettagorigin("j_spine4", 1) ?? self.origin;
    trigger.var_23a4a32a6c858b91.health = int(trigger.var_23a4a32a6c858b91.health - n_damage);

    if(isarray(trigger.var_23a4a32a6c858b91.var_73df21921266bd70)) {
      foreach(var_284c47bb174b2cdf in trigger.var_23a4a32a6c858b91.var_73df21921266bd70) {
        var_284c47bb174b2cdf.health = int(var_284c47bb174b2cdf.health - n_damage);
      }
    }

    self dodamage(n_damage, v_origin, owner, trigger.var_23a4a32a6c858b91, "MOD_ELEMENTAL_TOXIC", trigger.var_23a4a32a6c858b91.weapon, "torso_upper", undefined, 65536);
    wait 1;

    if(trigger.var_23a4a32a6c858b91.health <= 0) {
      if(isarray(trigger.var_23a4a32a6c858b91.var_73df21921266bd70)) {
        foreach(var_284c47bb174b2cdf in trigger.var_23a4a32a6c858b91.var_73df21921266bd70) {
          var_284c47bb174b2cdf thread function_7dea3aa5813ff7cd();
        }
      }

      trigger.var_23a4a32a6c858b91 thread function_7dea3aa5813ff7cd();
      break;
    }
  }
}

function function_dbbaa5de8a64ccbf(player, var_ff7c87f781d5e71d, v_origin, n_radius, var_7609c5fb50bbd3e9, var_23a4a32a6c858b91) {
  var_a7d1d717be62a064 = physics_querypoint(v_origin, n_radius, trace::create_character_contents(), undefined, "physicsquery_all");
  var_fffd3e32866e5bca = [];

  foreach(var_777f6f64f92fa683 in var_a7d1d717be62a064) {
    ai = var_777f6f64f92fa683["entity"];

    if(isalive(ai) && isagent(ai)) {
      if(utility::issharedfuncdefined(#"zm", #"hash_8e5cbc74839b479b")) {
        if(!level[[utility::getsharedfunc(#"zm", #"hash_8e5cbc74839b479b")]](player, ai)) {
          continue;
        }
      }

      var_fffd3e32866e5bca[var_fffd3e32866e5bca.size] = ai;

      if(ai.aicategory == "boss") {
        ai.var_18681c6877202d21 = var_777f6f64f92fa683["position"] + (0, 0, 48);
      }
    }
  }

  var_da0f07c1090c50d4 = level.zombie_augments[#"toxic_growth_pollination"].var_9887ffe89e32fd51;

  if(isDefined(var_da0f07c1090c50d4)) {
    var_9b6b45a8209e52b8 = level.gametypebundle.var_e039e3d3a8e46ee6 ?? "health_zombie_base";
    n_round = namespace_9d8e359c3b1041e5::function_57de0ca2e80536a1(v_origin);
    var_1a1c333cb875e7e1 = namespace_9d8e359c3b1041e5::function_bb9b98eb7368a15a(var_9b6b45a8209e52b8, n_round);
    n_damage = var_1a1c333cb875e7e1 * var_da0f07c1090c50d4;
    var_309d3d200b85f4ed = level.var_926e98bf69477553["super_toxic_growth"].var_75b56a537d60ba33 ?? 0;

    if(n_damage < var_309d3d200b85f4ed) {
      n_damage = var_309d3d200b85f4ed;
    }
  }

  playFX(utility::getfx("toxic_growth_aoe_explode"), v_origin);
  playsoundatpos(v_origin, #"hash_117d624f00d42bcb");
  var_8f0939653663fe14 = player function_da5b4c9765df371d();
  var_4880bcb9cb1cf632 = 0;

  foreach(ai in var_fffd3e32866e5bca) {
    if(isalive(ai)) {
      if(ai.aicategory != "boss" || ai.aicategory == "boss" && ai.var_e0207904c8bca4eb) {
        ai effect_slow::slow("toxic_growth", var_8f0939653663fe14, level.zombie_augments[#"toxic_growth_pollination"].var_5f533c68641ac468, player, &function_3d9014a4ca5e10d2, 1, "toxic");

        if(ai effect_slow::function_c1be3c9f2d0b92d2("toxic_growth")) {
          var_4880bcb9cb1cf632 += 1;
        }
      }

      ai dodamage(n_damage, ai.var_18681c6877202d21 ?? ai.origin, player, var_ff7c87f781d5e71d, "MOD_ELEMENTAL_TOXIC", var_23a4a32a6c858b91.weapon, "torso_upper", undefined, 65536);
      ai.var_18681c6877202d21 = undefined;
      waitframe();
    }
  }

  var_8a24917f6d586fa3 = damage_utility::function_cf1c753aefa70ea1(var_23a4a32a6c858b91.owner.team);
  var_455eb3cbb1036b1f = n_radius;

  foreach(ent in var_8a24917f6d586fa3) {
    if(distancesquared(ent.origin, v_origin) <= var_455eb3cbb1036b1f) {
      ent dodamage(n_damage, ent.origin, player, var_ff7c87f781d5e71d, "MOD_ELEMENTAL_TOXIC", var_23a4a32a6c858b91.weapon, undefined, undefined, 65536);
    }
  }
}

function function_383cb48f2fc4e290(trigger) {
  self notify(#"hash_45aec1a9065c604c");
  self endon(#"hash_45aec1a9065c604c");
  self endon("endon_toxic_growth_ai_damage" + string(self getentitynumber()));
  trigger endon(#"death");
  player = trigger.var_23a4a32a6c858b91.owner;

  while(isalive(self) && self.var_2259f0a89be4759f && isDefined(trigger) && !self.var_282c85074c0691df) {
    if(isDefined(self.aicategory)) {
      switch (self.aicategory) {
        case #"hash_84fcf5e68d7230b2":
        default:
          var_da0f07c1090c50d4 = level.var_926e98bf69477553["super_toxic_growth"].var_f01d09f5f7559773 ?? 0.2;
          break;
        case #"hash_8c089e813083e510":
          var_da0f07c1090c50d4 = level.var_926e98bf69477553["super_toxic_growth"].var_d3715f5aa5f3876b ?? 0.025;
          break;
        case #"hash_7b0e2f2ed84f34":
        case #"hash_4e47eb6c32f5b165":
          var_da0f07c1090c50d4 = level.var_926e98bf69477553["super_toxic_growth"].var_47e39451d772ad2b ?? 0.025;
          break;
        case #"hash_7e8a002ed096276c":
          var_da0f07c1090c50d4 = level.var_926e98bf69477553["super_toxic_growth"].var_f750ae180393e5f9 ?? 0;
          break;
      }
    } else {
      n_damage = 0.2 * self.maxhealth;
    }

    v_origin = self gettagorigin("j_spine4", 1) ?? self.origin;

    if(isDefined(var_da0f07c1090c50d4)) {
      var_9b6b45a8209e52b8 = level.gametypebundle.var_e039e3d3a8e46ee6 ?? "health_zombie_base";
      n_round = namespace_9d8e359c3b1041e5::function_57de0ca2e80536a1(v_origin);
      var_1a1c333cb875e7e1 = namespace_9d8e359c3b1041e5::function_bb9b98eb7368a15a(var_9b6b45a8209e52b8, n_round);
      n_damage = var_1a1c333cb875e7e1 * var_da0f07c1090c50d4;
    } else if(!isDefined(n_damage)) {
      n_damage = var_da0f07c1090c50d4 * self.maxhealth;
    }

    var_45a893561f8996fc = level.var_926e98bf69477553["super_toxic_growth"].var_2d5ecf2b9a7f8cf3 ?? 50;
    trigger.var_23a4a32a6c858b91.health = int(trigger.var_23a4a32a6c858b91.health - var_45a893561f8996fc);

    if(isarray(trigger.var_23a4a32a6c858b91.var_73df21921266bd70)) {
      foreach(var_284c47bb174b2cdf in trigger.var_23a4a32a6c858b91.var_73df21921266bd70) {
        var_284c47bb174b2cdf.health = int(var_284c47bb174b2cdf.health - var_45a893561f8996fc);
      }
    }

    var_309d3d200b85f4ed = level.var_926e98bf69477553["super_toxic_growth"].var_75b56a537d60ba33 ?? 0;

    if(n_damage < var_309d3d200b85f4ed) {
      n_damage = var_309d3d200b85f4ed;
    }

    self dodamage(n_damage, v_origin, player, trigger.var_23a4a32a6c858b91, "MOD_ELEMENTAL_TOXIC", trigger.var_23a4a32a6c858b91.weapon, "torso_upper", undefined, 65536);

    if(level.var_926e98bf69477553["super_toxic_growth"].var_84c0da5c787950be) {
      if(!isDefined(player.var_f7e769e8027b444) || gettime() - player.var_f7e769e8027b444 > 1000) {
        player.var_f7e769e8027b444 = gettime();
        player points::doscoreevent(#"super_toxic_growth_damage");
      }
    }

    if(!isalive(self)) {
      if(player utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"toxic_growth_pollination")) {
        thread function_dbbaa5de8a64ccbf(player, self, v_origin, level.zombie_augments[#"toxic_growth_pollination"].var_9bf45b0d66ee2586, level.zombie_augments[#"toxic_growth_pollination"].var_5f533c68641ac468, trigger.var_23a4a32a6c858b91);
      }
    }

    wait 1;

    if(trigger.var_23a4a32a6c858b91.health <= 0) {
      if(isarray(trigger.var_23a4a32a6c858b91.var_73df21921266bd70)) {
        foreach(var_284c47bb174b2cdf in trigger.var_23a4a32a6c858b91.var_73df21921266bd70) {
          var_284c47bb174b2cdf thread function_7dea3aa5813ff7cd();
        }
      }

      trigger.var_23a4a32a6c858b91 thread function_7dea3aa5813ff7cd();
      break;
    }
  }
}

function private function_3d9014a4ca5e10d2(...) {}

function function_7dceb390b3a588c0(player, trigger) {
  if(!player utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"toxic_growth_cordyception")) {
    return false;
  }

  if(utility::issharedfuncdefined(#"zm", #"hash_8e5cbc74839b479b")) {
    if(!level[[utility::getsharedfunc(#"zm", #"hash_8e5cbc74839b479b")]](player, self)) {
      return false;
    }
  }

  if(!isDefined(trigger.var_23a4a32a6c858b91)) {
    return false;
  }

  if(trigger.var_23a4a32a6c858b91.var_4ae20f38c7bce776) {
    return false;
  }

  if(isalive(trigger.var_23a4a32a6c858b91.var_d0f3f031717444b8)) {
    return false;
  }

  if(self.var_eb92c31552620100) {
    return false;
  }

  if(self.var_33d9fb83f023e633 || !val::get("allow_brot")) {
    return false;
  }

  if(self.magic_bullet_shield) {
    return false;
  }

  if(self.var_42bcd6b0342bca17) {
    return false;
  }

  if(!isDefined(self.aicategory) || self.aicategory != "normal" && self.aicategory != "special") {
    return false;
  }

  return true;
}

function function_2e2fa19772b96696(player, trigger) {
  if(!isDefined(trigger.var_23a4a32a6c858b91)) {
    return false;
  }

  if(!player utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"toxic_growth_zoochory")) {
    return false;
  }

  if(utility::issharedfuncdefined(#"zm", #"hash_8e5cbc74839b479b")) {
    if(!level[[utility::getsharedfunc(#"zm", #"hash_8e5cbc74839b479b")]](player, self)) {
      return false;
    }
  }

  if(trigger.var_23a4a32a6c858b91.var_ee7dc3d79eae1c50) {
    return false;
  }

  if(!isDefined(self.aicategory) || self.aicategory != "normal" && self.aicategory != "special") {
    return false;
  }

  return true;
}

function function_224e0decf927e8db(ent, trigger) {
  iprintlnbold("<dev string:x19d>" + ent getentitynumber() + "<dev string:x1a5>");

  if(isPlayer(ent)) {
    ent function_f32da985dc1a6b21(trigger);
    return;
  }

  ent function_21b98f676d874b7a(trigger);
}

function function_5e78c91f49586729(var_23a4a32a6c858b91) {
  self.var_343e94251a521741 endon(#"death");

  if(ai::function_4dfef669cb588e3f(self) || self.is_traversing) {
    self.var_343e94251a521741 moveTo(var_23a4a32a6c858b91.origin, 0.5);
    self.var_343e94251a521741 waittill(#"movedone");
  }
}

function private function_9bf01d0834ca0a67(var_23a4a32a6c858b91) {
  if(self.var_282c85074c0691df) {
    utility::function_7c10ea82c1e305b8(#"toxic_growth_fx", #"disable_charmed");
    var_b6ba854a6c7f64f0 = 1;

    if(isPlayer(self.var_6ca4658d0dbdfa45)) {
      var_6ca4658d0dbdfa45 = self.var_6ca4658d0dbdfa45;
      self.var_6ca4658d0dbdfa45 = undefined;
    }

    self enableaimassist();
    val::reset("brainrot", "ignoreme");
  } else {
    utility::function_7c10ea82c1e305b8(#"toxic_growth_fx", #"disable");
  }

  self.var_282c85074c0691df = undefined;
  self.ignore_enemy_count = undefined;
  self.var_afe5dff090911def = undefined;
  self.collide_with_ai = 1;
  val::reset("toxic_growth", "collide_with_ai_allies");

  if(isDefined(self.var_343e94251a521741)) {
    self.var_343e94251a521741 delete();
  }

  if(var_b6ba854a6c7f64f0 && !self.magic_bullet_shield) {
    self kill(self.origin, var_6ca4658d0dbdfa45, var_23a4a32a6c858b91, "MOD_ELEMENTAL_TOXIC", var_23a4a32a6c858b91.weapon);
  }
}

function private function_d40ddbd0f20e7bbb() {
  self endon(#"death");
  var_8c735ff7ce792152 = 0.5;

  while(isDefined(self.var_343e94251a521741)) {
    if(isDefined(self.enemy)) {
      function_2d131f47b7fa8f37(self, self.enemy, 25, var_8c735ff7ce792152);
    } else {
      var_a973697b8fe90e80 = utility::get_array_of_closest(self.origin, getplayersinradius(self.origin, 1000, undefined, undefined, undefined, self.team));
      function_2d131f47b7fa8f37(self, var_a973697b8fe90e80[0], 25, var_8c735ff7ce792152);
    }

    waitframe();
  }
}

function private function_2d131f47b7fa8f37(ai, target_ent, var_c9ad566fc9c92388, n_time) {
  if(isDefined(ai) && isDefined(ai.var_343e94251a521741) && isDefined(target_ent) && !utility::within_fov(ai getEye(), ai.angles, target_ent.origin, cos(var_c9ad566fc9c92388))) {
    vdir = target_ent.origin - ai.var_343e94251a521741.origin;
    yaw = vectortoyaw(vdir);
    var_9ec144b68b3408e3 = (ai.angles[0], yaw, 0);
    ai.var_343e94251a521741 rotateTo(var_9ec144b68b3408e3, n_time);
    wait n_time;
  }
}

function private function_5e2740f6837b1cc9(params) {
  if(isDefined(self.var_343e94251a521741)) {
    self.var_343e94251a521741 delete();
  }
}

function function_cb585d99b2abf74f(ent, trigger) {
  iprintlnbold("<dev string:x19d>" + ent getentitynumber() + "<dev string:x1bb>");

  if(isPlayer(ent)) {
    ent function_b10015b0cdf68ef3(trigger);
    return;
  }

  ent function_f4fd17bc34aaad58(trigger);
}

function function_de25cf9c9df6efa4(impactorigin, radius) {
  if(!bots_util::bot_bots_enabled_or_added() && !utility::level_supports_ai()) {
    return;
  }

  if(isDefined(level.var_3d90777bfb7fc504)) {
    badplace = function_30c25bea1909556f(impactorigin, (radius, radius, 125), (0, 0, 0), level.var_3d90777bfb7fc504);
  } else {
    badplace = createnavbadplacebybounds(impactorigin, (radius, radius, 125), (0, 0, 0));
  }

  return badplace;
}

function function_da5b4c9765df371d(ent) {
  if(ent.var_282c85074c0691df) {
    var_8f0939653663fe14 = 1;
  } else if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"toxic_growth_ankle_shredder")) {
    var_8f0939653663fe14 = level.zombie_augments[#"toxic_growth_ankle_shredder"].var_7475d140e9d040de ?? 0.4;
  } else {
    var_8f0939653663fe14 = 0.4;
  }

  return var_8f0939653663fe14;
}

function private function_f4fd17bc34aaad58(trigger) {
  if(!isDefined(self)) {
    return;
  }

  if(self.var_2259f0a89be4759f) {
    self.var_2259f0a89be4759f = undefined;

    if(self.var_595a3c94bf52f0ce == trigger.var_23a4a32a6c858b91) {
      self.var_595a3c94bf52f0ce = undefined;
    }

    if(isarray(trigger.var_23a4a32a6c858b91.var_ba596b7dfc5c2597) && arraycontains(trigger.var_23a4a32a6c858b91.var_ba596b7dfc5c2597, self)) {
      trigger.var_23a4a32a6c858b91.var_ba596b7dfc5c2597 = arrayremove(trigger.var_23a4a32a6c858b91.var_ba596b7dfc5c2597, self);
    }

    if(trigger.var_23a4a32a6c858b91.var_4339bf64a2d19e61) {
      var_e8c4dabd5b94718a = level.zombie_augments[#"toxic_growth_crescent"].var_ed7802d0e09e7b68 ?? 3;
      utility::delaythreadendon(var_e8c4dabd5b94718a, ["toxic_growth_entered", "death"], &effect_slow::function_80a4bd13b5ba303a, "toxic_growth");

      if(!self.var_282c85074c0691df) {
        utility::delaythreadendon(var_e8c4dabd5b94718a, ["toxic_growth_entered", "death"], &utility::function_7c10ea82c1e305b8, #"toxic_growth_fx", #"disable");
      }
    } else {
      if(!self.var_282c85074c0691df) {
        utility::function_7c10ea82c1e305b8(#"toxic_growth_fx", #"disable");
      }

      effect_slow::function_80a4bd13b5ba303a("toxic_growth");
    }

    self notify("endon_toxic_growth_ai_damage" + string(self getentitynumber()));
  }
}

function private function_f104dd2ed4964dbe(player, trigger) {
  var_23a4a32a6c858b91 = trigger.var_23a4a32a6c858b91;
  var_23a4a32a6c858b91.var_ee7dc3d79eae1c50 = 1;
  var_23a4a32a6c858b91.var_d0f3f031717444b8 = self;
  var_23a4a32a6c858b91.var_ba596b7dfc5c2597 = [];
  utility::callsharedfunc(#"zombie_utils", #"setmovespeed", "walk", "tg_zoo", 30);
  self.var_a016f917bf6a9137 = var_23a4a32a6c858b91;
  n_radius = level.zombie_augments[#"toxic_growth_zoochory"].var_fac2d1424da9ecbd ?? 50;
  var_1da31c9fedbb9f = level.zombie_augments[#"toxic_growth_zoochory"].var_2a15b67883e873dd ?? 0.2;
  var_8f0939653663fe14 = player function_da5b4c9765df371d(self);

  if(isDefined(var_23a4a32a6c858b91.var_dcee11752ff222a4)) {
    e_mover = utility::spawn_tag_origin(var_23a4a32a6c858b91.var_dcee11752ff222a4.origin, var_23a4a32a6c858b91.var_dcee11752ff222a4.angles);
    var_23a4a32a6c858b91.var_dcee11752ff222a4 linkTo(e_mover, "tag_origin", (0, 0, 0), (0, 0, 0));
  } else {
    var_23a4a32a6c858b91 thread function_7dea3aa5813ff7cd();
    return;
  }

  var_bf7b46f653ed2bd6 = 16;
  var_998630962d245881 = self.origin + (0, 0, var_bf7b46f653ed2bd6);
  n_timeout = gettime() + 4000;

  while(isalive(self) && distance(e_mover.origin, var_998630962d245881) > 8 && gettime() < n_timeout) {
    vector_to_target = var_998630962d245881 - e_mover.origin;
    normal_vector = vectorNormalize(vector_to_target);
    move_distance = 400 * level.framedurationseconds;
    move_vector = move_distance * normal_vector;
    move_to_point = e_mover.origin + move_vector;
    e_mover moveTo(move_to_point, level.framedurationseconds);
    e_mover rotateTo(self.angles, level.framedurationseconds);
    e_mover waittill(#"movedone");
  }

  e_mover delete();

  if(isalive(self)) {
    var_23a4a32a6c858b91.var_dcee11752ff222a4.origin = self.origin;
    var_23a4a32a6c858b91.var_dcee11752ff222a4.angles = self.angles;
    var_23a4a32a6c858b91 utility::function_32b24db3127bff40("base", "on");
    var_23a4a32a6c858b91.var_dcee11752ff222a4 linkTo(self, "tag_origin", (0, 0, var_bf7b46f653ed2bd6), (0, 0, 0));
  }

  while(isalive(self) && isDefined(var_23a4a32a6c858b91) && var_23a4a32a6c858b91.health > 0 && var_23a4a32a6c858b91.var_2943ca440c2e5191 > gettime()) {
    trigger.origin = var_23a4a32a6c858b91.origin;
    trigger.angles = var_23a4a32a6c858b91.angles;
    var_23a4a32a6c858b91.var_ba596b7dfc5c2597 = utility::array_removedead_or_dying(var_23a4a32a6c858b91.var_ba596b7dfc5c2597);
    waitframe();
  }

  if(isalive(self) && isDefined(var_1da31c9fedbb9f)) {
    var_9b6b45a8209e52b8 = level.gametypebundle.var_e039e3d3a8e46ee6 ?? "health_zombie_base";
    n_round = namespace_9d8e359c3b1041e5::function_57de0ca2e80536a1(self.origin);
    var_1a1c333cb875e7e1 = namespace_9d8e359c3b1041e5::function_bb9b98eb7368a15a(var_9b6b45a8209e52b8, n_round);
    n_damage = var_1a1c333cb875e7e1 * var_1da31c9fedbb9f;
    self dodamage(n_damage, self.origin, player, var_23a4a32a6c858b91, "MOD_ELEMENTAL_TOXIC", var_23a4a32a6c858b91.weapon, "torso_upper", undefined, 65536);
  }

  if(isDefined(var_23a4a32a6c858b91) && var_23a4a32a6c858b91.health > 0 && var_23a4a32a6c858b91.var_2943ca440c2e5191 > gettime()) {
    var_23a4a32a6c858b91.var_dcee11752ff222a4 unlink();
    e_mover = utility::spawn_tag_origin(var_23a4a32a6c858b91.var_dcee11752ff222a4.origin, var_23a4a32a6c858b91.var_dcee11752ff222a4.angles);
    var_23a4a32a6c858b91.var_dcee11752ff222a4 linkTo(e_mover, "tag_origin", (0, 0, 0), (0, 0, 0));
    e_mover moveTo(self.origin, 0.5);
    e_mover waittill(#"movedone");
    e_mover delete();

    if(isDefined(var_23a4a32a6c858b91)) {
      var_23a4a32a6c858b91.var_ee7dc3d79eae1c50 = undefined;
      var_23a4a32a6c858b91 show();
      var_23a4a32a6c858b91 utility::function_32b24db3127bff40("base", "on");
      trigger.origin = var_23a4a32a6c858b91.origin;
      trigger.angles = var_23a4a32a6c858b91.angles;
    }
  }

  if(isalive(self)) {
    self.var_2259f0a89be4759f = undefined;
    self.var_595a3c94bf52f0ce = undefined;
    utility::callsharedfunc(#"zombie_utils", #"setmovespeed", undefined, "tg_zoo", 30);

    if(var_23a4a32a6c858b91.var_4339bf64a2d19e61) {
      var_e8c4dabd5b94718a = level.zombie_augments[#"toxic_growth_crescent"].var_ed7802d0e09e7b68 ?? 3;
      utility::delaythreadendon(var_e8c4dabd5b94718a, ["toxic_growth_entered", "death"], &effect_slow::function_80a4bd13b5ba303a, "toxic_growth");

      if(!self.var_282c85074c0691df) {
        utility::delaythreadendon(var_e8c4dabd5b94718a, ["toxic_growth_entered", "death"], &utility::function_7c10ea82c1e305b8, #"toxic_growth_fx", #"disable");
      }
    } else {
      if(!self.var_282c85074c0691df) {
        utility::function_7c10ea82c1e305b8(#"toxic_growth_fx", #"disable");
      }

      effect_slow::function_80a4bd13b5ba303a("toxic_growth");
    }

    self notify("endon_toxic_growth_ai_damage" + string(self getentitynumber()));
  }
}

function private function_be100623c581e8af(count = 1, owningplayer) {
  if(utility::callsharedfunc(#"zombie", #"hash_bad01cbc996e3dba", self.origin)) {
    spawn_options = common_item::function_65c7b093a7001815(self.origin, self.angles);
    spawn_options.var_4a4b419f66681601 = level.players;
    spawn_options.var_c580c0e8b49f1fcc = 1;
    var_c8c6933d8dfdadb2 = level.zombie_augments[#"toxic_growth_plant_food"].var_cd8ddaf98102287f;

    if(isDefined(var_c8c6933d8dfdadb2)) {
      items = common_item::function_38cde6a6acb68ea6(var_c8c6933d8dfdadb2, count, spawn_options);

      if(items && owningplayer && utility::issharedfuncdefined(#"zm", #"hash_95f8b65e45fc2ef4")) {
        foreach(other_player in level.players) {
          if(other_player == owningplayer) {
            continue;
          }

          if(!level[[utility::getsharedfunc(#"zm", #"hash_95f8b65e45fc2ef4")]](other_player, owningplayer)) {
            if(isarray(items)) {
              foreach(item in items) {
                item function_b566257a3c6783e8(other_player);
              }

              continue;
            }

            items function_b566257a3c6783e8(other_player);
          }
        }
      }
    }
  }
}

function private function_b566257a3c6783e8(player) {
  if(isent(self)) {
    self hidefromplayer(player);
    return;
  }

  if(self isscriptableinstance()) {
    self function_d6a7b7ef13a57f38(player);
  }
}

function private function_d557d6e71ba771b5(params) {
  if(!isDefined(params.bundle.ref) || getxhash(params.bundle.ref) != #"zm_sat_item_toxic_growth_plant_food") {
    return;
  }

  var_2a7f7427cff52c34 = level.zombie_augments[#"toxic_growth_plant_food"].var_6bed59a8710b0169 ?? 50;
  utility::callsharedfunc(#"health", #"hash_291dc25cfb86af01", self, #"toxic_growth_plant_food", var_2a7f7427cff52c34, self.var_68e0e97561171104.var_bf1e0e4b5f8f0636);
  playerhealth::function_7d6457fb2e45f88c();
}

function private function_8d5505819cc6e1c2(params) {
  if(isPlayer(params.eattacker.var_6ca4658d0dbdfa45) && val::get("allow_give_point") && isDefined(self.kiastring)) {
    var_8930b281aa93a31b = hashcat(self.kiastring, "_tgrowth");
    player = params.eattacker.var_6ca4658d0dbdfa45;
    victim = self;
    player thread utility::callsharedfunc(#"player", #"doscoreevent", var_8930b281aa93a31b, undefined, undefined, undefined, victim);
  }

  if(!self.var_2259f0a89be4759f && !self.var_282c85074c0691df) {
    return;
  }

  player = params.eattacker;

  if(isPlayer(player) && player utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"toxic_growth_plant_food")) {
    var_4c331cb15673c026 = level.zombie_augments[#"toxic_growth_plant_food"].var_176056374fe91a9f ?? 10;

    if(utility::percent_chance(var_4c331cb15673c026)) {
      thread function_be100623c581e8af(undefined, player);
    }
  }

  if(isPlayer(player) && effect_slow::function_c1be3c9f2d0b92d2("toxic_growth") && self.var_595a3c94bf52f0ce.owner != player) {
    sparams = {
      #count: 1, #stats: "slow_assist", #ref: "super_toxic_growth", #field_upgrade: "toxic_growth", #player: self.var_595a3c94bf52f0ce.owner
    };
    self.var_595a3c94bf52f0ce.owner callback::callback("on_field_upgrade_kill_track", sparams);
  }
}

function private on_killed_medal(params) {
  if(isDefined(params.victim) && params.victim effect_slow::function_c1be3c9f2d0b92d2("toxic_growth")) {
    var_3859f269c2df7552 = params.victim function_3a4ac19ac8748ac2();

    foreach(var_1e4624a03ea41715 in var_3859f269c2df7552) {
      sparams = {
        #stats: "kills_while_slowed", #ref: "super_toxic_growth", #field_upgrade: "toxic_growth", #victim: params.victim, #player: var_1e4624a03ea41715
      };
      var_1e4624a03ea41715 callback::callback("on_field_upgrade_kill_track", sparams);
    }
  }
}

function private function_46b4c3e05957a762(victim, einflictor, smeansofdeath, sweapon) {
  if(utility::issharedfuncdefined(#"medal", #"track_rapid_kill", 0)) {
    utility::callsharedfunc(#"medal", #"track_rapid_kill", "toxic_growth", sweapon);
  }

  victim.var_14d3b0ff6745363c = 1;

  if(isDefined(self.rapidkill_data)) {
    if(isDefined(self.rapidkill_data["toxic_growth"]) && self.rapidkill_data["toxic_growth"].rapidkill_count == 10) {
      namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(#"medal_overgrowth");
      utility::callsharedfunc(#"sound", #"hash_4892dcefc1105c7c", self, #"bc_super_toxic_growth_success");
    }
  }
}

function private function_3a4ac19ac8748ac2() {
  var_3859f269c2df7552 = [];

  foreach(var_c6321cb8cd32b6a0 in self.status_effects["slow"]) {
    if(var_c6321cb8cd32b6a0.unique_id == "toxic_growth") {
      var_3859f269c2df7552[var_3859f269c2df7552.size] = var_c6321cb8cd32b6a0.var_1e4624a03ea41715;
    }
  }

  return var_3859f269c2df7552;
}

function private function_317b563828f85e00(params) {
  return function_76e0df8a973d88c7(params);
}

function private function_76e0df8a973d88c7(params) {
  if(params.bundle.ref == #"zm_sat_item_toxic_growth_plant_food" && utility::callsharedfunc(#"health", #"hash_bbb5964adc2eedfb")) {
    var_e835128c969f695 = utility::callsharedfunc(#"health", #"hash_5a1b27fe9a788ec4");

    if(var_e835128c969f695) {
      return false;
    }
  }

  return true;
}