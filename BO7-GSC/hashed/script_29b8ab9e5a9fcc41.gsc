/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_29b8ab9e5a9fcc41.gsc
**********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_attractor_manager.gsc;
#using scripts\mp\zm\systems\zm_save.gsc;
#using script_16ea1b94f0f381b3;
#using scripts\common\ai\aitypes\shared\zombie\zombie_knockdown.gsc;
#using scripts\mp\crafting_table.gsc;
#using scripts\mp\interaction.gsc;
#using scripts\mp\zm\maps\zm_sat_hornet\zm_sat_hornet_ee_nya_cs.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using scripts\mp\magicbox.gsc;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\callbacks;
#using scripts\common\math;
#using scripts\common\powerups;
#using scripts\common\scriptable;
#using scripts\common\status_effects\effect_slow;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;

#namespace namespace_c7dc5e736cf05aff;

function private autoexec __init__system__() {
  system::register(#"hash_f59ecd4d6bba403", undefined, &function_7cf8dacb278a2665, &function_b6be002ded91274c);
}

function private function_7cf8dacb278a2665() {}

function private function_b6be002ded91274c() {
  if(!getdvarint(@ "hash_a7e7c6427056574b", 0) || !getdvarint(@ "hash_d751963f6977a5a6", 1)) {
    return;
  }

  namespace_57bf3437d139e1e::main();
  level utility::flag_wait("zm_quest_initialized");
  level.var_cbb4e23ce86f290a = zm_quest::get_quest(#"hash_7a4be9bbf8b8856b");
  zm_quest::register_quest_step(#"hash_7a4be9bbf8b8856b", #"hash_802ff2306181e72", &function_3dbaa57b4a76ac01, &function_8e725cc938453fe4);
  zm_quest::register_quest_step(#"hash_7a4be9bbf8b8856b", #"hash_5bcce0128295292c", &function_974da592735bde67, &function_e7864a7d2339dd80);
  zm_quest::register_quest_step(#"hash_7a4be9bbf8b8856b", #"hash_112a9e88f58f0877", &function_501bc9455b774d29, &function_68d408d384f0606a);
  level zm_save::function_1f44a48caae2acbf();
  level thread zm_quest::start_quest(#"hash_7a4be9bbf8b8856b");
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_29b8fd70b3aa500e", &function_90b535a4823e1a1d);
}

function private function_3dbaa57b4a76ac01(b_skipped, var_97787b06ac7d7c0f) {
  var_e8a37b4780ab2f23 = level zm_quest::function_73720cdf21c3cfd7(#"hash_7a4be9bbf8b8856b", #"hash_8ee069599e3e1294") ?? 0;
  var_27c330f86a0f22cf = level zm_quest::function_73720cdf21c3cfd7(#"hash_7a4be9bbf8b8856b", #"hash_c7d2ec9fd2c7b24c") ?? 0;
  var_834c6c66850820a = level zm_quest::function_73720cdf21c3cfd7(#"hash_7a4be9bbf8b8856b", #"hash_8f70828a48f4af8f") ?? 0;

  if(var_e8a37b4780ab2f23) {
    level utility::flag_set("nya_gunpowder");
  }

  if(var_27c330f86a0f22cf) {
    level utility::flag_set("nya_flint");
  }

  if(var_834c6c66850820a) {
    level utility::flag_set("nya_tinder");
  }

  function_e961ebf9515ac470(var_27c330f86a0f22cf, var_834c6c66850820a);

  if(!var_e8a37b4780ab2f23) {
    foreach(player in level.players) {
      player callback::add(#"reload_start", &function_94c3d3a16569d75d);
    }

    level callback::add(#"player_connect", &function_648159e6bf8e01a7);
  }

  level utility::flag_wait("crafted_maneki");
}

function private function_8e725cc938453fe4(b_skipped, var_97787b06ac7d7c0f) {}

function private function_974da592735bde67(b_skipped, var_97787b06ac7d7c0f) {
  if(var_97787b06ac7d7c0f) {
    return;
  }

  level utility::flag_wait_all("nya_gunpowder", "nya_flint", "nya_tinder");
}

function private function_e7864a7d2339dd80(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped) {
    level utility::flag_set("nya_gunpowder");
    level utility::flag_set("nya_flint");
    level utility::flag_set("nya_tinder");
  }

  if(!var_97787b06ac7d7c0f) {
    level utility::flag_set("nya_needs_crafting");
  }
}

function private function_501bc9455b774d29(b_skipped, var_97787b06ac7d7c0f) {
  if(!var_97787b06ac7d7c0f) {
    level utility::flag_wait("nya_crafted");
  }
}

function private function_68d408d384f0606a(b_skipped, var_97787b06ac7d7c0f) {
  level utility::flag_set("nya_crafted");
  level callback::add(#"hash_4cc399a485ab171d", &function_51a91bd3d2250bd1);
  scriptable::scriptable_adddamagedcallback(&function_6ee8e6657282ebba);
  magicbox::function_1b154b89e87377fa(&function_3e7041d36c745933);
  level callback::add("magicbox_used", &function_1bda5e49ccb9d72f);
  level.var_cbb4e23ce86f290a.var_f11ef9f21f5bf1da = 1500;
  level.var_cbb4e23ce86f290a.var_f70b3d500d243059 = 0;

  foreach(player in level.players) {
    player callback::add(#"player_item_drop", &function_5af739a871ca6bc2);
  }

  level callback::add(#"player_connect", &function_56d68fa18c72ec99);
}

function private function_56d68fa18c72ec99(sparams) {
  callback::add(#"player_item_drop", &function_5af739a871ca6bc2);
}

function private function_5af739a871ca6bc2(params) {
  item = params.item;

  if(!item) {
    return;
  }

  if(item.type && issubstr(item.type, "maneki")) {
    item setscriptablepartstate("zmloot_sat_offhand_maneki_neko", "dropped_glow");
  }
}

function private function_5f0e83d6823c2c3d() {
  level utility::flag_wait("scriptables_ready");
  var_e650eddce2199eae = utility::getStruct("ny_tdr_sp", "targetname");
  offset = 15 * anglesToForward(var_e650eddce2199eae.angles);

  if(var_e650eddce2199eae) {
    var_4b589be57dd590c4 = utility::spawn_model(%"misc_vm_matchbox_prop", var_e650eddce2199eae.origin, var_e650eddce2199eae.angles);
    function_5c15e9fd16c991b8("tinder", var_4b589be57dd590c4, offset);
  }

  var_5e671b420d3da0ab = utility::getStruct("ny_nug_sp", "targetname");
  offset = 15 * anglesToForward(var_5e671b420d3da0ab.angles);

  if(var_e650eddce2199eae) {
    var_13cd60b2b46d922d = utility::spawn_model(%"t10_rocks_coal_nugget_03", var_5e671b420d3da0ab.origin, var_5e671b420d3da0ab.angles);
    function_5c15e9fd16c991b8("flint", var_13cd60b2b46d922d, offset);
  }
}

function private function_e961ebf9515ac470(var_27c330f86a0f22cf, var_834c6c66850820a) {
  level utility::flag_wait("scriptables_ready");

  if(!var_834c6c66850820a) {
    var_e650eddce2199eae = utility::getStruct("ny_tdr_sp", "targetname");

    if(var_e650eddce2199eae) {
      offset = 15 * anglesToForward(var_e650eddce2199eae.angles);
      var_4b589be57dd590c4 = utility::spawn_model(%"misc_vm_matchbox_prop", var_e650eddce2199eae.origin, var_e650eddce2199eae.angles);
      function_5c15e9fd16c991b8("tinder", var_4b589be57dd590c4, offset);
    }
  }

  if(!var_27c330f86a0f22cf) {
    var_5e671b420d3da0ab = utility::getStruct("ny_nug_sp", "targetname");

    if(var_5e671b420d3da0ab) {
      offset = 15 * anglesToForward(var_5e671b420d3da0ab.angles);
      var_13cd60b2b46d922d = utility::spawn_model(%"t10_rocks_coal_nugget_03", var_5e671b420d3da0ab.origin, var_5e671b420d3da0ab.angles);
      function_5c15e9fd16c991b8("flint", var_13cd60b2b46d922d, offset);
    }
  }
}

function private function_5c15e9fd16c991b8(var_b603a7fc89cd1871, mdl, offset = (0, 0, 0)) {
  var_8713485142ad4620 = interaction::register_interact(mdl.origin + offset, 64, &function_de30fd62b6e122f7, undefined, undefined, undefined, 1);
  var_8713485142ad4620.var_b603a7fc89cd1871 = var_b603a7fc89cd1871;
  var_8713485142ad4620.mdl = mdl;
}

function private function_ae818069c6391217() {
  level endon(#"hash_a23825cfafca43bb");

  while(true) {
    level waittill(#"hash_5d12c982d0942ee5", spawn_loc);
    var_48a2f0cf8e57c54 = math::function_78a5b128a3e32460(spawn_loc, 75);
    var_48a2f0cf8e57c54 = getclosestpointonnavmesh(var_48a2f0cf8e57c54) + (0, 0, 5);
    midpoint = (var_48a2f0cf8e57c54 + spawn_loc) / 2 + (0, 0, 50);
    flint = utility::spawn_model(%"t10_rocks_coal_nugget_03", spawn_loc, undefined, undefined, 8);
    flint utility::function_8001268940441423(spawn_loc, var_48a2f0cf8e57c54, midpoint, 0.75);
    function_5c15e9fd16c991b8("flint", flint, (0, 0, 40));

    sphere(flint.origin, 25, (255, 255, 0), 0, 6000);

    wait 15;
    flint delete();
  }
}

function private function_648159e6bf8e01a7(params) {
  callback::add(#"reload_start", &function_94c3d3a16569d75d);
}

function private function_94c3d3a16569d75d(params) {
  player = params.player;

  if(!isalive(player)) {
    return;
  }

  var_2747e0528b1f176 = level.var_4997cc1b55c8102e.var_2747e0528b1f176;

  for(i = 0; i < var_2747e0528b1f176.size; i++) {
    trap = var_2747e0528b1f176[i];

    if(!trap.var_711e3c9a288e87ff) {
      continue;
    }

    var_86e98321458786e6 = trap.var_86e98321458786e6;

    for(j = 0; j < var_86e98321458786e6.size; j++) {
      Ghost = var_86e98321458786e6[j];

      if(distancesquared(player.origin, Ghost.origin) <= 5625) {
        ground_pos = (Ghost.origin[0], Ghost.origin[1], 780);
        ground_pos = getgroundposition(ground_pos, 1, 15);
        gunpowder = utility::spawn_model(%"sat_zm_chemistry_bench_white_powder", ground_pos);
        function_5c15e9fd16c991b8("gunpowder", gunpowder, (0, 0, 15));

        sphere(gunpowder.origin, 25, (255, 255, 0), 0, 6000);

        level callback::remove(#"player_connect", &function_648159e6bf8e01a7);

        foreach(player in level.players) {
          player callback::remove(#"reload_start", &function_94c3d3a16569d75d);
        }

        return;
      }
    }
  }
}

function private function_de30fd62b6e122f7(player) {
  var_b603a7fc89cd1871 = self.var_b603a7fc89cd1871;
  mdl = self.mdl;
  player playsoundtoplayer("uin_zm_common_pickup_item", player);
  level utility::flag_set("nya_" + var_b603a7fc89cd1871);

  switch (var_b603a7fc89cd1871) {
    case #"hash_e2bfc6678a54d480":
      level zm_quest::function_4eefe6de31f5ddab(#"hash_7a4be9bbf8b8856b", #"hash_8ee069599e3e1294", 1);
      break;
    case #"hash_6bcbdf4664a27f40":
      level zm_quest::function_4eefe6de31f5ddab(#"hash_7a4be9bbf8b8856b", #"hash_c7d2ec9fd2c7b24c", 1);
      break;
    case #"hash_eb02d9efa8ad92b":
      level zm_quest::function_4eefe6de31f5ddab(#"hash_7a4be9bbf8b8856b", #"hash_8f70828a48f4af8f", 1);
      break;
  }

  mdl delete();
  self delete();
}

function private function_c0b901347fe410dd(usable, player) {
  if(player.interactions_disabled) {
    return {
      #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOICON"};
  }

  if(!level utility::flag("nya_all_parts_collected")) {
    return {
      #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOICON"};
  }

  return {
    #var_26bbd300351fde34: 0, #string: &"hash_13f1ab4a9bad547b", #type: "HINT_BUTTON"};
}

function private function_51a91bd3d2250bd1(sparams) {
  grenade = sparams.grenade;
  player = grenade.owner;

  if(!isPlayer(player)) {
    return;
  }

  player thread function_96531df36832017c(grenade);
}

function private function_96531df36832017c(grenade) {
  level endon(#"game_ended");
  wait 0.7;
  var_98dbe7e6a7873b10 = grenade.origin ?? self.maneki_neko.origin;
  var_47ee2a16501bb3ca = grenade.angles ?? self.maneki_neko.origin;

  if(!isDefined(var_98dbe7e6a7873b10)) {
    return;
  }

  anchor = spawn("script_origin", var_98dbe7e6a7873b10 + (0, 0, 0));
  anchor.angles = var_47ee2a16501bb3ca;

  if(self.var_cc637c0775c35534.size >= 1) {
    nya_shield_end(self.var_cc637c0775c35534[0]);
  }

  data = function_b5aa354693adf730();
  shield = function_18cea392b9437c66(anchor, data);
  shield thread function_db39a4e15b09a712(data.lifetime);

  if(data.var_1956e86f35009d24 && data.var_2417fceafb5af915) {
    assert(data.var_1956e86f35009d24 >= data.var_2417fceafb5af915, "<dev string:x24>");
    var_e4ef945ff07e0fa7 = data.lifetime - data.var_1956e86f35009d24;
    var_7214160b86d92c98 = data.var_1956e86f35009d24 - data.var_2417fceafb5af915;
    shield thread function_ef399dc963f62399(var_e4ef945ff07e0fa7, var_7214160b86d92c98);
  }

  thread function_4b2fd668ad0da643(shield);
  shield thread function_29ac64e2b9d75eda();

  foreach(shield in self.var_cc637c0775c35534) {
    if(!shield.var_f044089a73ddebd8) {
      shield.var_f044089a73ddebd8 = 1;
      shield thread function_42601dec206714b0(anchor);
    }
  }
}

function private function_b5aa354693adf730() {
  return {
    #var_6708353a02eb3e88: 1, #var_bcc9d12e86a3096d: 1.015, #var_3f469df3353cc979: "mp_sat_ob_gemini_elevator_buzzer", #var_7466ff13ec4679d4: "sndevent_ob_bubble_shield_plr_exit", #var_c272397339d03bc2: "sndevent_ob_bubble_shield_plr_enter", #var_fd66655416004272: 1.39, #var_8d82e19b407e8a9d: 1, #var_2417fceafb5af915: 5, #var_1956e86f35009d24: 10, #var_6ed782b00e2247f: 0.25, #var_3080e759a26cd844: 0.7, #lifetime: 21, #health: 7000
  };
}

function private function_18cea392b9437c66(anchor, data) {
  var_2a49457ac2b1fe37 = [#"teamselect", self.team];
  shield = spawnscriptable(%"hash_592676ed2bfa88dd", (0, 0, 0), (0, 0, 0), anchor, var_2a49457ac2b1fe37);
  shield.connectedplayer = self;
  shield.var_3080e759a26cd844 = data.var_3080e759a26cd844;
  shield.var_6ed782b00e2247f = data.var_6ed782b00e2247f;
  shield.maxhealth = max(data.health, 1);
  shield.health = data.health;
  shield.radius = function_decb653c5689e4ca(%"sat_electronics_bubble_shield_02")[1];
  shield.var_c272397339d03bc2 = data.var_c272397339d03bc2;
  shield.var_7466ff13ec4679d4 = data.var_7466ff13ec4679d4;
  shield.var_3f469df3353cc979 = data.var_3f469df3353cc979;
  shield.var_cd361b3d06fd5f62 = data.var_bcc9d12e86a3096d ? shield.radius * data.var_bcc9d12e86a3096d : shield.radius;
  shield.var_6708353a02eb3e88 = data.var_6708353a02eb3e88;
  shield.var_8d82e19b407e8a9d = data.var_8d82e19b407e8a9d;
  shield.anchor = anchor;
  assert(data.var_8d82e19b407e8a9d > 0, "<dev string:x61>");
  shield.var_9812589bfcf2d959 = createnavbadplacebyshape(anchor.origin, anchor.angles, 8, data.var_8d82e19b407e8a9d * shield.radius, shield.radius, "team_two_hundred");

  if(data.var_fd66655416004272 > 0) {
    shield.var_cc208bbfff8ff140 = zombie_attractor_manager::add_attractor(shield, 1, shield.radius * data.var_fd66655416004272, 1, &function_5f499394d9855ee8, &function_530f8302be742521);
  }

  if(!isDefined(level.var_be38db58a3f49ac9)) {
    level.var_be38db58a3f49ac9 = [];
  }

  level.var_be38db58a3f49ac9[level.var_be38db58a3f49ac9.size] = shield;

  if(!isDefined(self.var_cc637c0775c35534)) {
    self.var_cc637c0775c35534 = [];
  }

  self.var_cc637c0775c35534[self.var_cc637c0775c35534.size] = shield;
  shield.var_e0fea5cb3722761c = shield;
  shield.var_f044089a73ddebd8 = 0;
  var_575c05e759c7104d = spawn("trigger_radius", shield.origin, 0, shield.radius, shield.radius);
  var_575c05e759c7104d.owner = shield;
  var_575c05e759c7104d.var_8ab0e58f0bcb46ff = 0;

  if(utility::issharedfuncdefined(#"game", #"makeenterexittrigger")) {
    [[utility::getsharedfunc(#"game", #"makeenterexittrigger")]](var_575c05e759c7104d, &function_e3aca3930b44a486, &function_cf757c298b9739d8);
  }

  var_575c05e759c7104d enablelinkTo();
  var_575c05e759c7104d linkTo(anchor);
  shield.var_575c05e759c7104d = var_575c05e759c7104d;
  anchor thread function_6be3681e1acff678(var_575c05e759c7104d);
  anchor thread function_efd6fdca0f32fe84(shield);
  potential_targets = getaiarrayinradius(anchor.origin, shield.radius);

  foreach(target in potential_targets) {
    if(isalive(target) && (!isDefined(target.aicategory) || target.aicategory == "normal") && !target zombie_knockdown::function_19d6107cb6bdff5c()) {
      target zombie_knockdown::function_6fc167d4a3590991(anchor.origin, 275, 30);
      target thread val::set_for_time(5, "nya_bbl_shld", "ignore_ai_collision", 1);
    }
  }

  return shield;
}

function private function_530f8302be742521(attractor, zombie) {
  return attractor.source.var_5512e79e2c1c0098 > 0;
}

function private function_5f499394d9855ee8(attractor, zombie) {
  shield = attractor.source;
  offset = vectornormalize2(zombie.origin - shield.origin);
  goalpoint = shield.origin + offset;
  return goalpoint;
}

function function_e3aca3930b44a486(player, trigger) {
  if(isPlayer(player)) {
    if(trigger.owner) {
      trigger.owner.var_5512e79e2c1c0098 = (trigger.owner.var_5512e79e2c1c0098 ?? 0) + 1;
    }

    if(!isDefined(player.var_655151ca5dfd0770)) {
      player.var_655151ca5dfd0770 = [];
    }

    player.var_655151ca5dfd0770[player.var_655151ca5dfd0770.size] = trigger.owner;
    player.var_b6f2224be9ed1a1b = 1;
    player.var_c57f806cdbe02917 = 1;
    player.var_a17db18dd0ef4f8b = trigger.origin;
    player.trigger = trigger;
    player thread function_1d149b4daa7b6277();
  }
}

function function_cf757c298b9739d8(player, trigger) {
  if(isPlayer(player) && player function_4deab75c94b141ca()) {
    if(trigger.owner.var_5512e79e2c1c0098) {
      trigger.owner.var_5512e79e2c1c0098 -= 1;
    }

    player.var_655151ca5dfd0770 = arrayremove(player.var_655151ca5dfd0770, trigger.owner);

    if(player.var_655151ca5dfd0770.size == 0) {
      player.var_b6f2224be9ed1a1b = undefined;
      player.var_c57f806cdbe02917 = undefined;
      player notify(#"nya_exit_shield");
    }
  }
}

function private function_6f3b7a976a1337e7(trigger) {
  if(!trigger.owner) {
    return;
  }

  playersinradius = getplayersinradius(trigger.owner.origin, trigger.owner.radius + 200, trigger.owner.radius + 200);

  foreach(player in playersinradius) {
    function_cf757c298b9739d8(player, trigger);

    if(arraycontains(trigger.owner.var_ac0fc14229cfc93b, player)) {
      player playsoundevent(trigger.owner.var_7466ff13ec4679d4);
      player clearsoundsubmix(trigger.owner.var_3f469df3353cc979);
    }
  }

  if(trigger) {
    trigger delete();
  }
}

function private function_6be3681e1acff678(trigger) {
  self waittill(#"death");
  function_6f3b7a976a1337e7(trigger);
}

function private function_efd6fdca0f32fe84(shield) {
  self endon(#"death");
  shield endon(#"hash_ab18f8939b3090f6");

  while(true) {
    var_4ec328e85d3f730d = getplayersinradius(shield.origin, shield.var_cd361b3d06fd5f62, shield.var_cd361b3d06fd5f62);

    if(!isDefined(shield.var_ac0fc14229cfc93b)) {
      shield.var_ac0fc14229cfc93b = [];
    }

    var_60f4e3672e19042a = [];

    foreach(player in var_4ec328e85d3f730d) {
      eyepos = player getEye();
      dist = distance(eyepos, shield.origin);

      if(dist <= shield.var_cd361b3d06fd5f62) {
        if(!isDefined(var_60f4e3672e19042a)) {
          var_60f4e3672e19042a = [];
        }

        var_60f4e3672e19042a[var_60f4e3672e19042a.size] = player;

        if(!arraycontains(shield.var_ac0fc14229cfc93b, player)) {
          if(shield.var_c272397339d03bc2) {
            player playsoundevent(shield.var_c272397339d03bc2);
          }

          if(shield.var_3f469df3353cc979) {
            player setsoundsubmix(shield.var_3f469df3353cc979);
          }

          if(!isDefined(shield.var_ac0fc14229cfc93b)) {
            shield.var_ac0fc14229cfc93b = [];
          }

          shield.var_ac0fc14229cfc93b[shield.var_ac0fc14229cfc93b.size] = player;
        }
      }
    }

    var_274582eab17a29d = arrayremove(shield.var_ac0fc14229cfc93b, var_60f4e3672e19042a);

    foreach(player in var_274582eab17a29d) {
      player playsoundevent(shield.var_7466ff13ec4679d4);
      player clearsoundsubmix(shield.var_3f469df3353cc979);
      shield.var_ac0fc14229cfc93b = arrayremove(shield.var_ac0fc14229cfc93b, player);
    }

    wait 0.3;
  }
}

function private function_29ac64e2b9d75eda() {
  self endon(#"hash_ab18f8939b3090f6");

  while(true) {
    ai_array = getaiarrayinradius(self.origin, self.radius);

    foreach(agent in ai_array) {
      if(agent.agentteam == "team_two_hundred") {
        agent effect_slow::slow("nya_shield", 0.55, 0.5, self.connectedplayer);
      }
    }

    wait 0.5;
  }
}

function function_6ee8e6657282ebba(einflictor, eattacker, instance, idamage, idflags, smeansofdeath, objweapon, vdir, vpoint, modelindex, partname) {
  if(!(isDefined(instance) && isDefined(instance.type)) || instance.type != % "hash_592676ed2bfa88dd") {
    return;
  }

  if(smeansofdeath == "MOD_MELEE") {
    if(!instance.var_6708353a02eb3e88 || !isagent(eattacker)) {
      return;
    }
  }

  if(!utility::playerwithindistance(eattacker, instance.origin, instance.radius)) {
    instance.health -= idamage;
  }

  healthpercent = instance.health / instance.maxhealth;

  if(instance.health <= 0) {
    instance notify(#"nya_shield_broken");
    return;
  }

  if(healthpercent <= instance.var_6ed782b00e2247f) {
    instance function_21ad722dcb713679("shield_heavy_damaged");
    return;
  }

  if(healthpercent <= instance.var_3080e759a26cd844) {
    instance function_21ad722dcb713679("shield_light_damaged");
  }
}

function private function_21ad722dcb713679(new_state) {
  currentstate = self getscriptablepartstate("shield_base");

  if(currentstate != new_state) {
    self setscriptablepartstate("shield_base", new_state);

    if(new_state == "shield_heavy_damaged") {
      self notify(#"hash_50806802e6d6c9d3");
    }
  }
}

function private function_db39a4e15b09a712(lifetime) {
  self endon(#"hash_ab18f8939b3090f6");
  self endon(#"hash_66f5b8599014f2e1");
  wait lifetime;
  self notify(#"nya_shield_end");
}

function private function_ef399dc963f62399(var_e4ef945ff07e0fa7, var_7214160b86d92c98) {
  self notify(#"hash_ccc4c3ee0b188566");
  self endon(#"hash_ccc4c3ee0b188566");
  self endon(#"hash_ab18f8939b3090f6", #"hash_50806802e6d6c9d3");
  wait var_e4ef945ff07e0fa7;
  function_21ad722dcb713679("shield_light_damaged");
  wait var_7214160b86d92c98;
  function_21ad722dcb713679("shield_heavy_damaged");
}

function private function_4b2fd668ad0da643(shield) {
  shield endon(#"death");
  shield endon(#"hash_66f5b8599014f2e1");
  result = shield utility::waittill_any_return("nya_shield_end", "nya_shield_broken", "game_ended");
  nya_shield_end(shield, 0, result);
}

function private function_42601dec206714b0(anchor) {
  self waittill(#"hash_ab18f8939b3090f6", end_reason);

  if(end_reason == "game_ended") {
    return;
  }

  wait 1;

  if(anchor) {
    anchor delete();
  }
}

function private nya_shield_end(shield, var_cdc765ea8454942 = 0, end_reason) {
  if(!var_cdc765ea8454942) {
    shield.var_e0fea5cb3722761c setscriptablepartstate("shield_base", "shield_destroyed");
  }

  shield notify(#"hash_ab18f8939b3090f6", end_reason);
  level notify(#"hash_bc7f638fd89c632f");

  if(shield.var_9812589bfcf2d959) {
    destroynavobstacle(shield.var_9812589bfcf2d959);
    shield.var_9812589bfcf2d959 = undefined;
  }

  if(shield.var_cc208bbfff8ff140) {
    zombie_attractor_manager::remove_attractor(shield.var_cc208bbfff8ff140);
  }

  level.var_be38db58a3f49ac9 = arrayremove(level.var_be38db58a3f49ac9, shield);

  if(shield.connectedplayer) {
    shield.connectedplayer.var_cc637c0775c35534 = arrayremove(shield.connectedplayer.var_cc637c0775c35534, shield);
  }

  potential_targets = getaiarrayinradius(shield.origin, shield.radius + 50);
  counter = 0;

  foreach(target in potential_targets) {
    if(isalive(target) && (!isDefined(target.aicategory) || target.aicategory == "normal")) {
      target.forceannihilate = 1;
      target kill();
      counter++;

      if(counter % 3 == 0) {
        waitframe();
      }
    }
  }

  if(!var_cdc765ea8454942) {
    wait 1;
  }

  shield.var_e0fea5cb3722761c freescriptable();
  shield.var_e0fea5cb3722761c = undefined;
}

function private function_4deab75c94b141ca() {
  return self.var_655151ca5dfd0770 && self.var_655151ca5dfd0770.size > 0;
}

function private function_1d149b4daa7b6277() {
  self notify(#"hash_bdb3c6efb461fcfb");
  self endon(#"hash_bdb3c6efb461fcfb");
  self endon(#"disconnect");
  self notify(#"hash_511081e0254ffbe6");
  self endon(#"hash_511081e0254ffbe6");
  root = powerups::function_8ee77fc699f9d8c3();
  self[[root.var_a53a6962d153065f]](2);
  utility::callsharedfunc(#"powerup_double_points", #"hash_14419fea4b7064d5");
  utility::waittill_any("nya_exit_shield", "death");
  self[[root.var_a53a6962d153065f]](1);
  utility::callsharedfunc(#"powerup_double_points", #"hash_19683ecd41c4e13b");
  self notify(#"hash_ac5614462d6f7a81");
}

function private function_1bda5e49ccb9d72f(params) {
  player = self;
  var_be85f46825694ebe = [];

  foreach(p in level.players) {
    if(isDefined(p.maneki_neko)) {
      var_be85f46825694ebe[var_be85f46825694ebe.size] = p.maneki_neko;
    }
  }

  if(var_be85f46825694ebe.size <= 0) {
    return;
  }

  var_12a73521aea9531a = function_507735afa749bd37(var_be85f46825694ebe, params.var_349a0723ed9ac19c);

  if(!isDefined(var_12a73521aea9531a)) {
    return;
  }

  if(randomfloat(100) < 10 && level.var_cbb4e23ce86f290a.var_f70b3d500d243059 < 2) {
    level.var_aef038a20b4915b3 = "zm_sat_item_weapon_ww_hornet";
    player.var_12b5f0920bfd3f5d = undefined;
    params.var_349a0723ed9ac19c thread function_372d3d741aee39b9();
  } else {
    player.var_12b5f0920bfd3f5d = 1;
  }

  var_12a73521aea9531a thread function_dbef79cc85b63511(params.var_349a0723ed9ac19c, player);
}

function private function_372d3d741aee39b9() {
  waitframe();
  level.var_aef038a20b4915b3 = undefined;
}

function private function_3e7041d36c745933(player, var_3fd9c86439f67e64, var_4b076b5c2a1741db) {
  if(!player.var_12b5f0920bfd3f5d) {
    return;
  }

  player.var_12b5f0920bfd3f5d = undefined;
  var_b0ec05f63787a549 = function_19c974b46e26316a();

  if(randomfloat(100) < var_b0ec05f63787a549) {
    return level.var_8b6bf63f61fe01f9;
  }
}

function private function_19c974b46e26316a() {
  n_round = zm_utility::get_round_number();
  var_b5fbf89727aa16a9 = undefined;
  var_99ffccd80610a30b = level.var_8da4a65dbf286b46.var_e706c54ff9d8cadc;

  for(i = 0; i < var_99ffccd80610a30b.size; i++) {
    if(n_round >= var_99ffccd80610a30b[i].minround && n_round <= var_99ffccd80610a30b[i].maxround) {
      var_b5fbf89727aa16a9 = i;
      break;
    }
  }

  if(!isDefined(var_b5fbf89727aa16a9)) {
    return false;
  }

  var_ae1e9b6a93acecff = var_b5fbf89727aa16a9 + 1;

  if(var_ae1e9b6a93acecff >= var_99ffccd80610a30b.size) {
    var_ae1e9b6a93acecff = var_b5fbf89727aa16a9;
  }

  return var_99ffccd80610a30b[var_ae1e9b6a93acecff].ultrachance ?? 0;
}

function private function_507735afa749bd37(var_d4a91dc209f1145d, var_349a0723ed9ac19c) {
  foreach(var_2f1b89214b2a9345 in var_d4a91dc209f1145d) {
    if(distance2dsquared(var_2f1b89214b2a9345.origin, var_349a0723ed9ac19c.origin) < 40000) {
      return var_2f1b89214b2a9345;
    }
  }
}

function private function_dbef79cc85b63511(var_349a0723ed9ac19c, player) {
  level endon(#"game_ended");

  if(level utility::flag("mq_step_8_complete") && !level utility::flag("mq_step_9_complete")) {
    return;
  }

  self.var_2bcafe8bb5fe1d06 = 1;
  var_bde78d153e185e1b = level.var_aef038a20b4915b3 == "zm_sat_item_weapon_ww_hornet";
  var_a9e4c48945837ef4 = var_349a0723ed9ac19c.origin + (0, 0, 58);
  self moveTo(var_a9e4c48945837ef4, 0.6);
  self rotateTo(var_349a0723ed9ac19c.angles + (0, 90, 0), 0.6);
  wait 0.6;

  if(isDefined(player.var_cc637c0775c35534[0])) {
    player.var_cc637c0775c35534[0] notify(#"hash_66f5b8599014f2e1");
  }

  wait 5;

  if(var_bde78d153e185e1b) {
    level.var_cbb4e23ce86f290a.var_f70b3d500d243059++;
  }

  self.var_2bcafe8bb5fe1d06 = undefined;

  if(isDefined(player.var_cc637c0775c35534[0])) {
    player nya_shield_end(player.var_cc637c0775c35534[0]);
  }

  if(self.var_c2316feef877d120.var_7c00f823b7c297d4) {
    destroynavobstacle(self.var_c2316feef877d120.var_7c00f823b7c297d4);
  }

  if(isDefined(self)) {
    self moveTo(var_349a0723ed9ac19c.origin, 0.6, 0.6, 0);
  }
}

function private function_90b535a4823e1a1d(params) {
  level utility::flag_set("crafted_maneki");
  level utility::flag_set("nya_crafted");
  level callback::add(#"hash_4cc399a485ab171d", &function_51a91bd3d2250bd1);

  foreach(player in level.players) {
    if(isalive(player)) {
      player crafting_table::function_6da43ede35295d5b("equip_attractor", "secondary");
    }
  }
}