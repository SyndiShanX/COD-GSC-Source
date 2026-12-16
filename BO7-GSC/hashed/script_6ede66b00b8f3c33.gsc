/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6ede66b00b8f3c33.gsc
**********************************************/

#using scripts\mp\zm\systems\zm_livingworld.gsc;
#using scripts\mp\common\equipment\grappling_hook.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_stun.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_dismemberment.gsc;
#using scripts\mp\common\weapons\ww_shared.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\callbacks;
#using scripts\common\metabone;
#using scripts\common\system;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\equipment;
#using scripts\mp\loot\common_item;
#using scripts\mp\weapons;

#namespace namespace_fd21d0a2a83a332;

function private autoexec __init__system__() {
  system::register(#"hash_2e2c8091235ab23f", #"grappling_hook", undefined, &post_main);
}

function private post_main() {
  level thread init();
}

function private init() {
  level endon(#"game_ended");
  utility::flag_wait("equipment_initialized");
  common_item::function_84174b793b5fe9a7("tactical", #"hash_9e49dfaa7c147654", &function_e294b0a684dbadf2);
  callback::add(#"hash_db23ebf23acc8885", &function_4c2d79c84db07f32);
  callback::add(#"equipment_use", &function_99b96c8d67053c9c);
  callback::add("on_grapple_pulling_end", &on_grapple_pulling_end);
  callback::add("on_grapple_pulling_start", &on_grapple_pulling_start);
  callback::add(#"hash_a37055ba835716e3", &function_5279393aafd8bd3e);
  callback::add(#"hash_6391eced0d5aa525", &function_99e722e8f727f28d);
  callback::add(#"hash_c4b3f6231bd9326d", &function_233588fa71e62c8e);
  thread utility::callsharedfunc(#"analytics", #"hash_eb9d0dae8f38111f", {
    #var_e7d8089975495767: 1, #equipref: "equip_grappling_hook_upgraded"});
  equipment_mp::function_a48e87b7ec89821e("equip_grappling_hook_upgraded", "onFired", &grappling_hook::function_a92bfec42428dd70);
  equipment_mp::function_a48e87b7ec89821e("equip_grappling_hook_upgraded", "onGive", &grappling_hook::function_7a5b1311066d3641);
  equipment_mp::function_a48e87b7ec89821e("equip_grappling_hook_upgraded", "onTake", &grappling_hook::function_df33581394706eaf);
  equipment_mp::function_a48e87b7ec89821e("equip_grappling_hook_upgraded", "onDestroyedByTrophy", &grappling_hook::function_7188af2d1400239a);
  level._effect["vfx_sat_equip_grappling_hook_imp_green"] = loadfxasset("vfx_sat_equip_grappling_hook_imp_green");
  level._effect["vfx_sat_equip_grappling_hook_imp_red"] = loadfxasset("vfx_sat_equip_grappling_hook_imp_red");
  waitframe();
  weapons::function_735029c75b75fc4a("grappling_hook");
  weapons::registerusedcallback("grappling_hook", &function_a1fe625060f3617d);
}

function private function_a1fe625060f3617d(grenade) {
  self.var_28ca5417ad619b79 = grenade;
  self.var_48226905b14156f5 = undefined;
  grenade thread function_b5a15a71090a27f0(self);
}

function private function_b5a15a71090a27f0(player) {
  self endon(#"death");
  self waittill(#"missile_stuck", var_90ec0886f9ccf215, part_name, var_b4aecda982428c96, velocity, position, normal);

  if(!isPlayer(player) || player.var_28ca5417ad619b79 != self) {
    return;
  }

  player.var_48226905b14156f5 = {
    #normal: normal, #position: position
  };
}

function private function_233588fa71e62c8e(params) {
  item_ref = params.ref;

  if(!isDefined(item_ref)) {
    return;
  }

  if(item_ref != "equip_grappling_hook" && item_ref != "equip_grappling_hook_upgraded") {
    return;
  }

  var_ce20e516dc44ca97 = item_ref == "equip_grappling_hook_upgraded";
  self.var_1c02451065a994b2 = item_ref;
  self.var_79594805ae36acb4 = var_ce20e516dc44ca97 ? &"ZM_SAT_SCARAB/GRAPPLING_HOOK_TUTORIAL_MESSAGE_VOID_TALON" : &"ZM_SAT_SCARAB/GRAPPLING_HOOK_TUTORIAL_MESSAGE_VOID_CLAW";
  self.var_83103a2afee46f87 = var_ce20e516dc44ca97 ? "zm_grappling_hook_upgraded_tutorial_message_has_displayed" : "zm_grappling_hook_tutorial_message_has_displayed";
  thread function_362ec3e7e7bcf192();
}

function private function_362ec3e7e7bcf192() {
  self endon(#"death_or_disconnect");

  if(!(isDefined(self.var_79594805ae36acb4) && isDefined(self.var_83103a2afee46f87))) {
    return;
  }

  utility::waittill_any_timeout(0.75, "weapon_raise_code", "death_or_disconnect");

  if(equipment_mp::getcurrentequipment("secondary") != self.var_1c02451065a994b2) {
    return;
  }

  if(!utility::ent_flag(self.var_83103a2afee46f87)) {
    utility::ent_flag_set(self.var_83103a2afee46f87);
    thread ww_shared::show_hud_tutorial_message(self.var_79594805ae36acb4);
  }

  self.var_1c02451065a994b2 = undefined;
  self.var_79594805ae36acb4 = undefined;
  self.var_83103a2afee46f87 = undefined;
}

function private function_e294b0a684dbadf2(itembundle, item, autouse, allowswap) {
  currentequipment = equipment_mp::getcurrentequipment("secondary");

  if(currentequipment == "equip_grappling_hook" || currentequipment == "equip_grappling_hook_upgraded") {
    return false;
  }

  if(self.var_7a1bba3b82189d4c) {
    return false;
  }

  return true;
}

function private function_4c2d79c84db07f32(params) {
  var_3f7afde4091f440 = params.entity;
  var_2854b8eb37b8a008 = params.scriptable;
  hit_position = params.position;

  if(getdvarint(@ "hash_3373905f10e6a061", 0)) {
    if(var_3f7afde4091f440) {
      entity_num = var_3f7afde4091f440 getentitynumber();
      iprintln("<dev string:x24>" + self getentitynumber() + "<dev string:x2c>" + entity_num);
    } else if(var_2854b8eb37b8a008) {
      var_a9f68714997a078a = var_2854b8eb37b8a008 getscriptableindex();
      iprintln("<dev string:x24>" + self getentitynumber() + "<dev string:x43>" + var_a9f68714997a078a);
    }
  }

  if(isagent(var_3f7afde4091f440) && isalive(var_3f7afde4091f440) && !var_3f7afde4091f440.var_990324c31d3215c5) {
    if(var_3f7afde4091f440.team != self.team) {
      zombie = var_3f7afde4091f440;

      if(zombie.aicategory == "normal") {
        var_bc906f345af9e563 = zombie tagexists("j_spine4") ? zombie gettagorigin("j_spine4") : zombie getcentroid();

        if(!isDefined(hit_position)) {
          hit_position = var_bc906f345af9e563;
        }

        var_fa427e6e02bd624b = self tagexists("j_wrist_le") ? self gettagorigin("j_wrist_le") : self getEye();
        direction = vectorNormalize(var_fa427e6e02bd624b - hit_position);

        if(!function_e1a654e500af6545(zombie, hit_position, var_bc906f345af9e563, direction, params.speed)) {
          function_f71e0282600c77fa(zombie, var_bc906f345af9e563, direction, params.speed);
        }

        return;
      }

      if(zombie.aicategory == "special") {
        function_95cd598cc8ac06a5(zombie);
      }
    }
  }
}

function private on_grapple_pulling_start(params) {
  utility::function_32b24db3127bff40("grappling_hook_speed_cam", "on");
  pos = self.var_48226905b14156f5.position;

  if(pos) {
    var_24dc036a2bd9a4e0 = equipment_mp::getcurrentequipment("secondary");
    var_d8c7a0fac844e6b = var_24dc036a2bd9a4e0 == "equip_grappling_hook_upgraded" ? "vfx_sat_equip_grappling_hook_imp_red" : "vfx_sat_equip_grappling_hook_imp_green";
    var_72e199fbe872a35a = self.var_48226905b14156f5.normal;
    self.var_57be4549b222aef = playFX(utility::getfx(var_d8c7a0fac844e6b), pos, undefined, var_72e199fbe872a35a, undefined, undefined, 1);
  }

  self.var_48226905b14156f5 = undefined;
  self.var_28ca5417ad619b79 = undefined;
  thread function_c637efd20dd61aa6();
}

function private on_grapple_pulling_end(params) {
  if(!isPlayer(self) || !isalive(self)) {
    return;
  }

  utility::function_32b24db3127bff40("grappling_hook_speed_cam", "off");
  forward = vectorNormalize(anglesToForward(self.angles));
  forward *= 32;
  var_bb110c4c72b68249 = self.origin + forward;
  zombie_utils::function_607ff821e430d594(var_bb110c4c72b68249, 64, 3);

  if(self.var_76dcb76a75ec03d3) {
    self.var_76dcb76a75ec03d3 callback::callback("force_ride_loom", {
      #player: self
    });
  }

  thread function_c1fbff5a01d93691();
}

function private function_5279393aafd8bd3e(params) {
  var_95334d6a5cbafeef = self getgrappletargetentity();

  if(var_95334d6a5cbafeef) {
    if(var_95334d6a5cbafeef.aicategory == "elite") {
      self.var_76dcb76a75ec03d3 = var_95334d6a5cbafeef;
    }
  }
}

function private function_99e722e8f727f28d(params) {
  if(isPlayer(self) && self function_41360f0bcfc012aa()) {
    self cancelgrapple();
  }
}

function private function_c637efd20dd61aa6() {
  self endon(#"death_or_disconnect");
  var_4a123fc4121d22a2 = self.var_57be4549b222aef;
  waitframe();

  while(self function_41360f0bcfc012aa()) {
    zombie_utils::function_607ff821e430d594(self.origin, 64, 3);
    wait 0.2;
  }

  if(isDefined(var_4a123fc4121d22a2)) {
    function_10392a0d3005a35c(var_4a123fc4121d22a2);
  }
}

function private function_c1fbff5a01d93691() {
  self endon(#"disconnect");
  wait 1;
  self.var_76dcb76a75ec03d3 = undefined;
}

function private function_f71e0282600c77fa(zombie, var_bc906f345af9e563, direction, speed) {
  zombie val::set("grappling_hook", "allow_give_point", 0);
  zombie utility::callsharedfunc(#"zombie", #"hash_6c2d9080e508d382");
  var_d8ebde79346cd454 = level.equipment.table["equip_grappling_hook"].weaponname;
  var_2c2fc384cdbf08b4 = makeweapon(var_d8ebde79346cd454);
  namespace_2304945b2f8bccb::function_a5bc5e898e260f92(zombie);

  if(zombie namespace_61dff66555a7651d::function_4c732b58646bcdb8()) {
    zombie namespace_61dff66555a7651d::function_317b7e2ce1f441ed(1, 31);
  }

  var_b2766e3c6d6d74d = speed ? 0.3 * speed : 256;
  var_5d2904e8a560252d = direction * var_b2766e3c6d6d74d;
  function_df0d7efb44b35968(var_bc906f345af9e563, 32, 32, var_5d2904e8a560252d);

  if(getdvarint(@ "hash_3373905f10e6a061", 0)) {
    line(var_bc906f345af9e563, var_bc906f345af9e563 + var_5d2904e8a560252d, (0, 0, 1), 1, 0, 100);
    sphere(var_bc906f345af9e563, 32, (0, 0, 1), 1, 100);
  }

  if(zombie.var_75df36ef28a0d2cc && zombie utility::ent_flag("scene_active")) {
    zombie val::nuke("damage");
    zombie val::nuke("death");
    zombie dodamage(zombie.health, zombie.origin);
  } else {
    zombie kill(zombie.origin, self, self, "MOD_UNKNOWN", var_2c2fc384cdbf08b4);
  }

  corpse = zombie getcorpseentity();

  if(isDefined(corpse)) {
    var_12bed86b076c8833 = clamp(direction[0] * 9000, -12000, 12000);
    var_12bed76b076c8600 = clamp(direction[1] * 9000, -12000, 12000);
    var_12beda6b076c8c99 = clamp((direction[2] + 150) * 1500, 0, 4000);
    var_54c070c1df7b46a8 = (var_12bed86b076c8833, var_12bed76b076c8600, var_12beda6b076c8c99);
    corpse startragdollfromimpact("torso_upper", var_54c070c1df7b46a8);
    corpse playSound(#"hash_b1b7457eef342d59");
  }
}

function private function_e1a654e500af6545(zombie, hit_position, var_bc906f345af9e563, direction, speed) {
  var_2d19df60a9a657db = vectorNormalize(var_bc906f345af9e563 - hit_position);
  var_b821210149628c2f = zombie metabone::function_2d9c443204521c97(hit_position, var_2d19df60a9a657db);

  if(!var_b821210149628c2f) {
    var_e13ffe5f9000f688 = trace::create_contents(1);
    trace_results = trace::ray_trace_detail(hit_position, var_bc906f345af9e563, self, var_e13ffe5f9000f688);
    part_name = trace_results["partName"];
    var_5beaff634c597287 = trace_results["hitLocation"];

    if(part_name) {
      var_b821210149628c2f = zombie metabone::function_927e17286f4e0a54(part_name, var_2d19df60a9a657db);
    }

    if(!var_b821210149628c2f && var_5beaff634c597287) {
      var_b821210149628c2f = zombie metabone::function_ddf2fd7b79c9d5b5(var_5beaff634c597287, var_2d19df60a9a657db);
    }

    if(getdvarint(@ "hash_3373905f10e6a061", 0)) {
      line(hit_position, var_bc906f345af9e563, (1, 1, 0), 1, 0, 100);
    }
  }

  if(zombie metabone::function_30716bbed991d974(var_b821210149628c2f)) {
    var_a7c1c72857b037c1 = var_b821210149628c2f;

    if(getdvarint(@ "hash_3373905f10e6a061", 0)) {
      debugstar(hit_position, (1, 0, 0), 100, var_a7c1c72857b037c1, 0.25);
    }
  } else {
    var_d906f3558dfa031f = zombie metabone::function_30d906ccb9fe2142("Types_Armor");

    if(var_d906f3558dfa031f.size > 0) {
      var_a7c1c72857b037c1 = utility::array_random(var_d906f3558dfa031f);

      if(getdvarint(@ "hash_3373905f10e6a061", 0)) {
        debugstar(hit_position, (1, 1, 0), 100, var_a7c1c72857b037c1, 0.25);
      }
    }
  }

  if(var_a7c1c72857b037c1) {
    zombie metabone::destroy_metabone(var_a7c1c72857b037c1, self, self, direction);
    var_b2766e3c6d6d74d = speed ? 0.3 * speed : 256;
    var_5d2904e8a560252d = direction * var_b2766e3c6d6d74d;
    function_df0d7efb44b35968(hit_position, 16, 16, var_5d2904e8a560252d);
    playsoundatpos(hit_position, #"hash_71bd127720dd9c11");

    if(getdvarint(@ "hash_3373905f10e6a061", 0)) {
      line(hit_position, hit_position + var_5d2904e8a560252d, (0, 0, 1), 1, 0, 100);
      sphere(hit_position, 16, (0, 0, 1), 1, 100);
    }

    var_94f6a9f0d935ee3f = zombie.maxhealth * 0.51;

    if(var_94f6a9f0d935ee3f < zombie.health) {
      zombie dodamage(var_94f6a9f0d935ee3f, self.origin, self, self, "MOD_IMPACT", "<explicitweaponnone>", undefined, undefined, 65536);
      return true;
    }
  }

  return false;
}

function private function_95cd598cc8ac06a5(zombie) {
  current_time = gettime();

  if(!zombie.var_5d3c11257b83dc0d || current_time >= zombie.var_5d3c11257b83dc0d + 10000) {
    zombie.var_5d3c11257b83dc0d = gettime();
    zombie zombie_stun::stun_ai(1);
  }

  var_94f6a9f0d935ee3f = zombie.maxhealth * 0.02;
  zombie dodamage(var_94f6a9f0d935ee3f, self.origin, self, self, "MOD_IMPACT", "<explicitweaponnone>", undefined, undefined, 65536);
  zombie playSound(#"hash_716326c0eba2fd81");
}

function private function_99b96c8d67053c9c(params) {
  if(params.ref != "equip_grappling_hook") {
    return;
  }

  if(isPlayer(params.player)) {
    if(params.player.var_2255f63da40f3f78) {
      params.player.var_2255f63da40f3f78 callback::callback("stop_riding", {
        #player: params.player
      });
    }

    params.player thread function_16f8ef0747e5a78b();
  }
}

function private function_16f8ef0747e5a78b() {
  self endon(#"death_or_disconnect");
  self endon(#"hash_e8e0ec51826dda72");
  val::set("zm_grapple_cooldown", "offhand_secondary_weapons", 0);
  var_afe8d3e3bd3b1bcc = getdvarfloat(@ "hash_eafa968e6a0785af", 0.5);
  wait var_afe8d3e3bd3b1bcc;
  val::reset("zm_grapple_cooldown", "offhand_secondary_weapons");
}