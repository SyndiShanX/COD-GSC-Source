/***********************************************
 * Decompiled by Ate47 and Edited by SyndiShanX
 * Script: core_common\item_world.csc
***********************************************/

#using script_101d8280497ff416;
#using scripts\core_common\aat_shared;
#using scripts\core_common\activecamo_shared;
#using scripts\core_common\activecamo_shared_util;
#using scripts\core_common\callbacks_shared;
#using scripts\core_common\clientfield_shared;
#using scripts\core_common\flag_shared;
#using scripts\core_common\item_inventory;
#using scripts\core_common\item_inventory_util;
#using scripts\core_common\item_spawn_groups;
#using scripts\core_common\item_world_util;
#using scripts\core_common\system_shared;
#using scripts\core_common\util_shared;
#using scripts\killstreaks\killstreaks_shared;

#namespace item_world;

function private autoexec __init__system__() {
  system::register(#"item_world", &preinit, undefined, undefined, undefined);
}

function private preinit() {
  if(!item_world_util::use_item_spawns()) {
    return;
  }

  register_client_fields();
  level.showpickuphintmodel = [];
  level.var_89f832ca = [];
  level.var_62c91473 = [];
  level.var_ce95aace = [];
  level.var_7e2f5883 = [];
  level.var_19cf0be9 = [];
  level.pickupcount = [];
  level.var_d42ffee1 = [];
  level.var_418d51ad = array(#"ammo_small_caliber_item_t9", #"ammo_large_caliber_item_t9", #"ammo_ar_item_t9", #"ammo_sniper_item_t9", #"ammo_shotgun_item_t9", #"ammo_special_item_t9");
  level.var_69ee9282 = array(#"armor_item_large", #"armor_item_medium", #"armor_item_small", #"hash_2661e6734ef7668", #"armor_item_medium_t9", #"hash_101c48eb461af954", #"armor_item_lv3_t9_sr", #"armor_item_lv2_t9_sr", #"armor_item_lv1_t9_sr");
  level.var_6cb314b1 = array(#"sniperscope_wz_item", #"acog_plus_wz_item", #"reddot_wz_item", #"acog_wz_item", #"dualoptic_wz_item", #"holo_wz_item", #"reflex_wz_item", #"tritium_wz_item", #"suppressor_wz_item", #"extbarrel_wz_item", #"advmag_wz_item", #"extmag_wz_item", #"fastmag_wz_item", #"foregrip_wz_item", #"laser_sight_wz_item", #"pistol_grip_wz_item", #"stock_wz_item", #"hash_74efc2f0523a1b43", #"acog_t9_item_sr", #"hash_28efceaacc63752f", #"reflex_t9_item_sr", #"hash_af064392d860f1f", #"scope4x_t9_item_sr", #"hash_62fe2eebac0f72a4", #"hash_52158dff02a348c", #"hash_2cdf0a02b981e7ea", #"hash_628946b7b73932f2", #"hash_4675294c5c3e11d4", #"hash_3ff4acf337c05bc", #"hash_347f02dfc677355a", #"hash_19f62bc8c271d062", #"hash_57d51fc4b72dcd7b", #"hash_6d40b7ae79307bad", #"hash_7212c9ac06e56bab", #"hash_2107d3747677659d", #"hash_2551991b0ce4278e", #"extclip_t9_item_sr", #"hash_43a7c00ebad019fc", #"extclip2_t9_item_sr", #"hash_8337602f5a165af", #"mixclip_t9_item_sr", #"hash_7ec532c309e0eef7", #"mixclip2_t9_item_sr", #"hash_780b6e02fd11b515", #"hash_1e87409dae378d95", #"grip_t9_item_sr", #"grip2_t9_item_sr", #"hash_72c4fa7a2b91b0b3", #"handle_t9_item_sr", #"hash_5e8e59ff7a020c33", #"handle2_t9_item_sr", #"hash_2b8002d0d1dd882a", #"quickdraw_t9_item_sr", #"hash_776efcf8d78c80", #"quickdraw2_t9_item_sr", #"hash_12aaf0a984a5418b", #"stalker_t9_item_sr", #"hash_767e2b6d5150883b", #"stalker2_t9_item_sr", #"hash_6cd8671e4bd51c28", #"hash_57d83338a5296980", #"hash_59f84dd254fda616", #"hash_66b9864ca183b4ae", #"hash_3bf739cbe86888f0", #"tactical_t9_item_sr");
  level.var_3fd5d8f0 = array(#"frag_grenade_wz_item", #"frag_t9_item", #"frag_t9_item_sr", #"cluster_semtex_wz_item", #"semtex_t9_item", #"semtex_t9_item_sr", #"acid_bomb_wz_item", #"molotov_wz_item", #"molotov_t9_item", #"molotov_t9_item_sr", #"wraithfire_wz_item", #"hatchet_wz_item", #"hatchet_t9_item", #"hatchet_t9_item_sr", #"tomahawk_t8_wz_item", #"seeker_mine_wz_item", #"dart_wz_item", #"hawk_wz_item", #"ultimate_turret_wz_item", #"hash_49bb95f2912e68ad", #"hash_3c9430c4ac7d082e", #"hash_6a5294b915f32d32", #"hash_6cd8041bb6cd21b1", #"hash_6a07ccefe7f84985", #"hash_17f8849a56eba20f", #"satchel_charge_t9_item", #"satchel_charge_t9_item_sr", #"land_mine_t9_item", #"swat_grenade_wz_item", #"hash_676aa70930960427", #"concussion_wz_item", #"concussion_t9_item", #"smoke_grenade_wz_item", #"smoke_grenade_wz_item_spring_holiday", #"smoke_t9_item", #"emp_grenade_wz_item", #"spectre_grenade_wz_item", #"hash_5f67f7b32b01ae53", #"hash_725e305ff465e73d", #"concussion_t9_item_sr", #"cymbal_monkey_t9_item_sr", #"hash_76ebb51bb24696a1", #"hash_51f70aff8a2ad330", #"stimshot_t9_item_sr", #"snowball_item", #"snowball_item_sr", #"hash_2b5201a6ed00b120", #"grapple_t9_item_sr", #"hash_7c7d437280e992b", #"grapple_wz_item", #"hash_12fde8b0da04d262", #"barricade_wz_item", #"spiked_barrier_wz_item", #"trophy_system_wz_item", #"concertina_wire_wz_item", #"sensor_dart_wz_item", #"supply_pod_wz_item", #"trip_wire_wz_item", #"cymbal_monkey_wz_item", #"homunculus_wz_item", #"vision_pulse_wz_item", #"flare_gun_wz_item", #"wz_snowball", #"wz_waterballoon", #"hash_1ae9ade20084359f");
  level.var_9bc8c1bc = array(#"health_item_small", #"health_item_medium", #"health_item_large", #"health_item_squad", #"hash_20699a922abaf2e1");
  level.var_683c7e30 = array(#"perk_item_stimulant", #"perk_item_awareness", #"perk_item_deadsilence", #"perk_item_lightweight", #"perk_item_drifter", #"perk_item_engineer", #"perk_item_medic", #"perk_item_reinforced", #"perk_item_looter", #"perk_item_outlander", #"perk_item_paranoia", #"perk_item_ironlungs", #"perk_item_squadlink", #"perk_item_consumer", #"perk_item_brawler");
  level.var_e93e16b = array(#"annihilator_wz_item", #"warmachine_wz_item", #"flamethrower_wz_item", #"sniper_fastrechamber_t8_gold_item", #"sniper_powerbolt_t8_gold_item", #"sniper_powersemi_t8_gold_item", #"sniper_quickscope_t8_gold_item", #"tr_longburst_t8_gold_item", #"tr_midburst_t8_gold_item", #"tr_powersemi_t8_gold_item", #"ar_accurate_t8_gold_item", #"ar_damage_t8_gold_item", #"ar_fastfire_t8_gold_item", #"ar_modular_t8_gold_item", #"ar_stealth_t8_gold_item", #"lmg_heavy_t8_gold_item", #"lmg_spray_t8_gold_item", #"lmg_standard_t8_gold_item", #"smg_accurate_t8_gold_item", #"smg_capacity_t8_gold_item", #"smg_fastfire_t8_gold_item", #"smg_handling_t8_gold_item", #"smg_standard_t8_gold_item", #"shotgun_semiauto_t8_gold_item", #"shotgun_pump_t8_gold_item", #"pistol_burst_t8_gold_item", #"pistol_revolver_t8_gold_item", #"pistol_standard_t8_gold_item");
  level.var_b9917a92 = array(#"annihilator_wz_item", #"warmachine_wz_item", #"flamethrower_wz_item", #"ray_gun_t8_item", #"launcher_standard_t8_item", #"sniper_fastrechamber_t8_item", #"sniper_powerbolt_t8_item", #"sniper_powersemi_t8_item", #"sniper_quickscope_t8_item", #"tr_leveraction_t8_item", #"tr_longburst_t8_item", #"tr_midburst_t8_item", #"tr_powersemi_t8_item", #"ar_accurate_t8_item", #"ar_damage_t8_item", #"ar_fastfire_t8_item", #"ar_galil_t8_item", #"ar_mg1909_t8_item", #"ar_modular_t8_item", #"ar_stealth_t8_item", #"lmg_double_t8_item", #"lmg_heavy_t8_item", #"lmg_spray_t8_item", #"lmg_standard_t8_item", #"smg_accurate_t8_item", #"smg_capacity_t8_item", #"smg_drum_pistol_t8_item", #"smg_fastfire_t8_item", #"smg_handling_t8_item", #"smg_mp40_t8_item", #"smg_standard_t8_item", #"smg_thompson_t8_item", #"pistol_burst_t8_item", #"pistol_revolver_t8_item", #"pistol_standard_t8_item", #"pistol_topbreak_t8_item", #"shotgun_pump_t8_item", #"shotgun_semiauto_t8_item", #"shotgun_trenchgun_t8_item", #"melee_bowie_t8_item");
  level.var_be4583aa = spawnStruct();
  level.var_be4583aa.var_2e3efdda = &function_2e3efdda;
  level.var_be4583aa.var_9b71de90 = &function_9b71de90;
  level.var_d89ef54a = getgametypesetting(#"hash_2f0beae14bf17810");
  level.weaponbasemeleeheld = getweapon(#"bare_hands");
  callback::on_localclient_connect(&_on_localclient_connect);
  callback::on_localplayer_spawned(&_on_localplayer_spawned);
  level.var_45ca79e5 = &function_9160538;
  level.var_a6c75fcb = &function_9e4552fe;
  level.var_d342a3fd = [];

  if(!isDefined(level.item_spawn_stashes)) {
    level.item_spawn_stashes = [];
  }

  if(!isDefined(level.item_spawn_drops)) {
    level.item_spawn_drops = [];
  }

  if(!isDefined(level.var_624588d5)) {
    level.var_624588d5 = [];
  }

  level thread item_spawn_groups_util::init_spawn_system();
}

function private register_client_fields() {
  clientfield::register("world", "item_world_seed", 1, 31, "int", &function_4e9220ab, 1, 0);
  clientfield::register("world", "item_world_sanity_random", 1, 16, "int", &function_7e3cc2ff, 1, 0);
  clientfield::register("world", "item_world_disable", 1, 1, "int", &function_60386766, 0, 0);
  clientfield::register_clientuimodel("hudItems.pickupHintGold", #"hud_items", #"pickuphintgold", 1, 1, "int", undefined, 0, 0);
  clientfield::register("scriptmover", "item_world_attachments", 1, 1, "int", undefined, 0, 0);
  clientfield::register("toplayer", "disableItemPickup", 1, 1, "int", undefined, 0, 0);
  clientfield::register_clientuimodel("hudItems.multiItemPickup.status", #"hash_23febb0b8f867ca1", #"status", 1, 3, "int", &function_38ebb2a1, 0, 1);
}

function private function_38ebb2a1(localclientnum, oldval, newval, bnewent, binitialsnap, fieldname, bwastimejump) {
  clientdata = function_a7e98a1a(binitialsnap);

  if(!isDefined(clientdata) || !isstruct(clientdata)) {
    return;
  }

  if(bwastimejump == 2) {
    clientdata.var_ff9e7e43 = 1;

    if(function_a5c2a6b8(binitialsnap)) {
      clientdata.groupitems = [];

      if(is_true(level.tabbedmultiitempickup)) {
        setuimodelvalue(createuimodel(function_1df4c3b0(binitialsnap, #"hash_159966ba825013a2"), "canUseQuickInventory"), 0);
      }
    }

    return;
  }

  if(bwastimejump == 0) {
    clientdata.groupitems = [];
    player = function_27673a7(binitialsnap);

    if(isPlayer(player) && isalive(player)) {
      player function_9116bb0e(binitialsnap, 1);
    }
  }

  if(is_true(level.tabbedmultiitempickup) && fieldname == 2) {
    for(i = 0; i < clientdata.inventory.var_c212de25; i++) {
      if(clientdata.inventory.items[i].networkid != 32767) {
        if(clientdata.inventory.items[i].availableaction == 1 || clientdata.inventory.items[i].availableaction == 4 || clientdata.inventory.items[i].availableaction == 2 || clientdata.inventory.items[i].availableaction == 6) {
          setuimodelvalue(createuimodel(function_1df4c3b0(binitialsnap, #"hash_159966ba825013a2"), "canUseQuickInventory"), 1);
          break;
        }
      }
    }
  }
}

function function_9116bb0e(localclientnum, closed = 0) {
  assert(isPlayer(self));
  clientdata = function_a7e98a1a(localclientnum);
  var_6e2c91d0 = function_1df4c3b0(localclientnum, #"hash_23febb0b8f867ca1");
  var_cc67e8b = createuimodel(var_6e2c91d0, "count");

  if(isDefined(clientdata.groupitems) && !closed) {
    arrayremovevalue(clientdata.groupitems, undefined, 0);

    foreach(i, itemdef in clientdata.groupitems) {
      itemmodel = createuimodel(var_6e2c91d0, "item" + i);
      setuimodelvalue(createuimodel(itemmodel, "id"), itemdef.networkid);

      if(!isDefined(itemdef.itementry)) {
        setuimodelvalue(createuimodel(itemmodel, "inventoryFull"), 0);
        setuimodelvalue(createuimodel(itemmodel, "icon"), #"blacktransparent");
        setuimodelvalue(createuimodel(itemmodel, "rarity"), "none");
        setuimodelvalue(createuimodel(itemmodel, "name"), #"");
        setuimodelvalue(createuimodel(itemmodel, "claimsInventorySlot"), 0);
        setuimodelvalue(createuimodel(itemmodel, "stackCount"), 0);
        setuimodelvalue(createuimodel(itemmodel, "stashStackSize"), 0);
        setuimodelvalue(createuimodel(itemmodel, "armorTier"), 1);
        setuimodelvalue(createuimodel(itemmodel, "armor"), 0);
        setuimodelvalue(createuimodel(itemmodel, "armorMax"), 1);
        setuimodelvalue(createuimodel(itemmodel, "itemtype"), "none");
        setuimodelvalue(createuimodel(itemmodel, "specialItem"), 0);
        setuimodelvalue(createuimodel(itemmodel, "description"), #"");
        continue;
      }

      setuimodelvalue(createuimodel(itemmodel, "itemtype"), itemdef.itementry.itemtype);

      if(itemdef.itementry.itemtype === #"ammo") {
        canpickup = self function_c199bcc6(localclientnum, itemdef);
        setuimodelvalue(createuimodel(itemmodel, "inventoryFull"), !canpickup);
      } else if(itemdef.itementry.itemtype === #"armor_shard") {
        canpickup = self function_87e71bc0(localclientnum, itemdef.itementry);
        setuimodelvalue(createuimodel(itemmodel, "inventoryFull"), !canpickup);
      } else {
        setuimodelvalue(createuimodel(itemmodel, "inventoryFull"), 0);
      }

      description = isDefined(itemdef.itementry.description) ? itemdef.itementry.description : #"";

      if(description == #"" && isDefined(itemdef.itementry.weapon)) {
        itemindex = getitemindexfromref(itemdef.itementry.weapon.name);
        var_97dcd0a5 = getunlockableiteminfofromindex(itemindex);

        if(isDefined(var_97dcd0a5) && isDefined(var_97dcd0a5.description)) {
          description = var_97dcd0a5.description;
        }
      }

      setuimodelvalue(createuimodel(itemmodel, "description"), isDefined(description) ? description : #"");
      pickupicon = isDefined(itemdef.itementry.pickupicon) ? itemdef.itementry.pickupicon : itemdef.itementry.icon;
      stashicon = isDefined(itemdef.itementry.stashicon) ? itemdef.itementry.stashicon : pickupicon;
      setuimodelvalue(createuimodel(itemmodel, "icon"), isDefined(stashicon) ? stashicon : #"blacktransparent");
      setuimodelvalue(createuimodel(itemmodel, "rarity"), itemdef.itementry.rarity);
      setuimodelvalue(createuimodel(itemmodel, "name"), get_item_name(itemdef.itementry));
      claimsinventoryslot = item_inventory::is_inventory_item(localclientnum, itemdef.itementry) && !item_inventory::function_a303c8ef(localclientnum, itemdef.itementry);
      setuimodelvalue(createuimodel(itemmodel, "claimsInventorySlot"), claimsinventoryslot);
      setuimodelvalue(createuimodel(itemmodel, "stackCount"), 0);
      setuimodelvalue(createuimodel(itemmodel, "stashStackSize"), 0);

      if(itemdef.itementry.itemtype === #"armor") {
        setuimodelvalue(createuimodel(itemmodel, "armorTier"), itemdef.itementry.armortier);
        setuimodelvalue(createuimodel(itemmodel, "armor"), isDefined(isDefined(itemdef.amount) ? itemdef.amount : itemdef.itementry.amount) ? isDefined(itemdef.amount) ? itemdef.amount : itemdef.itementry.amount : 0);
        setuimodelvalue(createuimodel(itemmodel, "armorMax"), isDefined(itemdef.itementry.amount) ? itemdef.itementry.amount : 1);
      } else {
        setuimodelvalue(createuimodel(itemmodel, "armorTier"), 1);
        setuimodelvalue(createuimodel(itemmodel, "armor"), 0);
        setuimodelvalue(createuimodel(itemmodel, "armorMax"), 1);
      }

      if(is_true(itemdef.itementry.stackable) || itemdef.itementry.itemtype === #"ammo") {
        if((itemdef.itementry.itemtype === #"ammo" || isstruct(itemdef)) && !isDefined(itemdef.amount)) {
          setuimodelvalue(createuimodel(itemmodel, "stackCount"), isDefined(itemdef.itementry.amount) ? itemdef.itementry.amount : 1);
        } else {
          setuimodelvalue(createuimodel(itemmodel, "stackCount"), int(max(isDefined(itemdef.amount) ? itemdef.amount : 1, isDefined(itemdef.count) ? itemdef.count : 1)));
        }
      } else {
        setuimodelvalue(createuimodel(itemmodel, "stashStackSize"), isDefined(itemdef.count) ? itemdef.count : 1);
      }

      if(is_true(itemdef.var_41f13734)) {
        setuimodelvalue(createuimodel(itemmodel, "specialItem"), 1);
      }
    }

    currentcount = getuimodelvalue(var_cc67e8b);
    setuimodelvalue(var_cc67e8b, clientdata.groupitems.size);

    if(currentcount === clientdata.groupitems.size) {}

    var_aaa1adcb = createuimodel(var_6e2c91d0, "forceNotifyAmmoList");
    forcenotifyuimodel(var_aaa1adcb);
    return;
  }

  setuimodelvalue(var_cc67e8b, 0);
}

function function_a5c2a6b8(localclientnum) {
  return is_true(level.tabbedmultiitempickup) || !gamepadusedlast(localclientnum);
}

function private function_3d7c12a6(localclientnum, poolsize) {
  modellist = [];

  for(i = 1; i <= poolsize; i++) {
    model = spawn(localclientnum, (0, 0, -10000), "script_model");
    model function_e082e650(localclientnum, undefined, #"tag_origin", 1);
    model hide();
    model notsolid();
    modellist[i * -1] = model;
  }

  return modellist;
}

function private function_37175e73(var_fee74908) {
  level endon(#"game_ended");

  if(var_fee74908.size <= 0) {
    return;
  }

  level flag::wait_till_clear(#"hash_2d3b2a4d082ba5ee");
  level flag::wait_till(#"item_world_initialized");

  for(wordindex = 0; wordindex < var_fee74908.size; wordindex++) {
    for(bitindex = 0; bitindex < 32; bitindex++) {
      if(var_fee74908[wordindex] & 1 << bitindex) {
        itemindex = wordindex * 32 + bitindex;
        hide_item(-1, itemindex);
      }
    }
  }
}

function private function_952d97dc(localclientnum) {
  if(isDefined(level.var_d342a3fd[localclientnum])) {
    return;
  }

  data = spawnStruct();
  data.modellist = function_3d7c12a6(localclientnum, 125);
  data.var_d58b471d = 0;
  data.var_79b15dd1 = 0;
  data.var_ffc1c0e1 = [];
  data.var_baf65690 = [];
  level.var_d342a3fd[localclientnum] = data;

  if(!item_inventory::function_7d5553ac()) {
    item_inventory::inventory_init(localclientnum);
  }

  level.var_d9beffb9 = util::getnextobjid(localclientnum);
  objective_add(localclientnum, level.var_d9beffb9, "invisible", #"weapon_pickup");
  level.var_383edf80 = util::getnextobjid(localclientnum);
  objective_add(localclientnum, level.var_383edf80, "invisible", #"multi_item_pickup");
  huditemsmodel = function_1df4c3b0(localclientnum, #"hud_items");
  level.showpickuphintmodel[localclientnum] = createuimodel(huditemsmodel, "showPickupHint");
  level.var_89f832ca[localclientnum] = createuimodel(huditemsmodel, "pickupHintText");
  level.var_62c91473[localclientnum] = createuimodel(huditemsmodel, "pickupHintTextOverride");
  level.var_ce95aace[localclientnum] = createuimodel(huditemsmodel, "weapon3dHintState");
  level.var_7e2f5883[localclientnum] = createuimodel(huditemsmodel, "weapon3dForcedHintItem");
  level.var_19cf0be9[localclientnum] = createuimodel(huditemsmodel, "pickupHintImage");
  level.var_d42ffee1[localclientnum] = createuimodel(huditemsmodel, "cursorHintIcon");
  level.var_437da950[localclientnum] = createuimodel(huditemsmodel, "pickupRarity");
  level.var_d2215e8f[localclientnum] = createuimodel(huditemsmodel, "pickupType");
  level.pickupcount[localclientnum] = createuimodel(huditemsmodel, "pickupCount");
  callback::callback(#"clientdata_init", localclientnum);
}

function private function_cdd9b388() {
  self notify("<dev string:x38>");
  self endon("<dev string:x38>");
  self endon(#"shutdown");

  while(true) {
    waitframe(1);

    if(getdvarint(#"wz_item_world_items", 0)) {
      if(isDefined(self)) {
        origin = self.origin;
        var_f4b807cb = function_2e3efdda(origin, undefined, 128, 2000);

        foreach(item in var_f4b807cb) {
          hidden = item.hidetime < 0 ? "<dev string:x53>" : "<dev string:x4c>";
          print3d(item.origin, "<dev string:x57>" + item.networkid + hidden + "<dev string:x5d>" + item.itementry.name, (0, 0, 1), 1, 0.4);
        }
      }
    }
  }
}

function private function_3ee12d25(localclientnum, model) {
  if(!isDefined(model)) {
    return;
  }

  if(isDefined(model.var_2584a90d)) {
    model function_f6e99a8d(model.var_2584a90d);
  }

  model.var_2584a90d = undefined;
  function_2990e5f(localclientnum, model);
}

function function_2990e5f(localclientnum, model) {
  if(!isDefined(model)) {
    return;
  }

  if(isDefined(model.modelfx)) {
    foreach(fx in model.modelfx) {
      stopfx(localclientnum, fx);
    }

    model.modelfx = undefined;
  }
}

function private function_48b8fc19(localclientnum) {
  var_7d8899cd = function_d634ed59();

  for(index = 0; index < var_7d8899cd; index++) {
    point = function_b1702735(index);

    if(!isDefined(point) || !isDefined(point.itementry)) {
      break;
    }

    xmodel = function_78a9fd5f(point);

    if(isDefined(xmodel)) {
      forcestreamxmodel(xmodel, 1, 1);
    }

    if((index + 1) % 50 == 0) {
      waitframe(1);
    }
  }

  for(player = function_5c10bd79(localclientnum); !isDefined(player) || !isPlayer(player) || !isDefined(player.type) || player.type != #"player" || player ishidden() || player isinfreefall() || player function_9a0edd92(); player = function_5c10bd79(localclientnum)) {
    waitframe(1);
  }

  wait 15;

  for(index = 0; index < var_7d8899cd; index++) {
    point = function_b1702735(index);

    if(!isDefined(point) || !isDefined(point.itementry)) {
      break;
    }

    xmodel = function_78a9fd5f(point);

    if(isDefined(xmodel)) {
      stopforcestreamingxmodel(xmodel);
    }

    if((index + 1) % 50 == 0) {
      waitframe(1);
    }
  }
}

function private function_c17fe536(localclientnum, clientdata, networkid) {
  model = function_839d4c20(localclientnum, clientdata, networkid);

  if(!isDefined(model) && isDefined(networkid) && item_world_util::function_2c7fc531(networkid)) {
    model = function_b1702735(networkid);

    if(!item_world_util::function_83c20f83(model)) {
      model = undefined;
    }
  }

  if(!isDefined(model)) {
    return;
  }

  var_1ba7b9c8 = arraysortclosest(level.item_spawn_stashes, model.origin, 1, 0, 12);

  if(var_1ba7b9c8.size > 0) {
    return var_1ba7b9c8[0];
  }

  var_6594679a = arraysortclosest(level.var_624588d5, model.origin, 1, 0, 12);

  if(var_6594679a.size > 0) {
    return var_6594679a[0];
  }
}

function private function_839d4c20(localclientnum, clientdata, networkid) {
  if(!isDefined(networkid)) {
    return;
  }

  if(isDefined(clientdata.modellist[networkid])) {
    model = clientdata.modellist[networkid];
  } else if(isDefined(level.item_spawn_drops[networkid])) {
    model = level.item_spawn_drops[networkid];
  }

  return model;
}

function private function_61f5d33a(localclientnum, clientdata, networkid) {
  model = function_839d4c20(localclientnum, clientdata, networkid);

  if(!isDefined(model) && item_world_util::function_2c7fc531(networkid)) {
    model = function_b1702735(networkid);

    if(!item_world_util::function_83c20f83(model)) {
      model = undefined;
    }
  }

  return model;
}

function function_fcfd6064(localclientnum, itementry, clientdata, networkid) {
  if(isDefined(level.var_ba997)) {
    renderbundle = [[level.var_ba997]](localclientnum, itementry, clientdata, networkid);
    return renderbundle;
  }

  renderbundle = #"hash_312ceb838675b80";

  if(isDefined(itementry)) {
    switch (itementry.rarity) {
      case #"none":
        break;
      case #"resource":
        renderbundle = #"hash_312ceb838675b80";
        break;
      case #"uncommon":
        renderbundle = #"hash_70c807782a37573e";
        break;
      case #"rare":
        renderbundle = #"hash_5b08235c0b55a003";
        break;
      case #"epic":
        renderbundle = #"rob_sr_item_purple";
        break;
      case #"legendary":
        renderbundle = #"hash_64261dabb4df88cd";
        break;
      case #"ultra":
        renderbundle = #"rob_sr_item_gold";
        break;
      case #"loadout":
        renderbundle = #"hash_3088f081654a720e";
        break;
    }

    if(itementry.itemtype == #"resource") {
      renderbundle = #"hash_2f523d47697a9ce3";
    }

    if(is_true(itementry.wallbuyitem)) {
      renderbundle = #"hash_52f7937d76fafca0";
    }

    if(isDefined(itementry.var_599225da)) {
      renderbundle = itementry.var_599225da;
    }
  }

  if(isDefined(networkid) && isDefined(clientdata) && isDefined(clientdata.var_ffc1c0e1)) {
    if(isDefined(clientdata.var_ffc1c0e1[networkid]) && clientdata.var_ffc1c0e1[networkid].servertime > getservertime(localclientnum, 1)) {
      renderbundle = #"hash_3d6eb4b9bbc74fbd";
    }
  }

  return renderbundle;
}

function private function_78bf134c(localclientnum, clientdata, networkid, model, itementry) {
  if(!isDefined(model)) {
    return;
  }

  if(!isDefined(itementry)) {
    if(isDefined(model.var_bad13452)) {
      if(model.var_bad13452 == 2) {
        function_3ee12d25(localclientnum, model);
        return;
      }
    } else if(!isDefined(model.type)) {
      state = function_ffdbe8c2(model);

      if(state == 2) {
        function_3ee12d25(localclientnum, model);
        return;
      }
    }
  }

  renderbundle = function_fcfd6064(localclientnum, itementry, clientdata, networkid);

  if(isDefined(model.var_2584a90d) && model.var_2584a90d !== renderbundle) {
    model function_f6e99a8d(model.var_2584a90d);
  }

  if(isDefined(renderbundle)) {
    if(!model function_d2503806(renderbundle)) {
      model playrenderoverridebundle(renderbundle);
    }
  }

  model.var_2584a90d = renderbundle;

  if(isDefined(itementry)) {
    function_84964a9e(localclientnum, itementry, model, networkid);
  }
}

function function_84964a9e(localclientnum, itementry, model, networkid) {
  if(isDefined(itementry) && isDefined(itementry.worldfx) && itementry.worldfx.size > 0 && !isDefined(model.modelfx) && !model ishidden()) {
    if(isDefined(networkid) && item_world_util::function_da09de95(networkid)) {
      entnum = item_world_util::function_c094ccd3(networkid);

      if(isDefined(entnum)) {
        var_95b3bee0 = getentbynum(localclientnum, entnum);
      }
    }

    if(!isDefined(var_95b3bee0) || isDefined(var_95b3bee0)) {
      model.modelfx = [];

      if(!isDefined(itementry.fxpositionoffsetx) && !isDefined(itementry.fxpositionoffsetx) && !isDefined(itementry.fxpositionoffsetx)) {
        foreach(var_a6f47d78 in itementry.worldfx) {
          model.modelfx[model.modelfx.size] = util::playFXOnTag(localclientnum, var_a6f47d78.worldfx, model, "tag_origin");
        }

        return;
      }

      originoffset = (isDefined(itementry.modeloffsetx) ? itementry.modeloffsetx : 0, isDefined(itementry.modeloffsety) ? itementry.modeloffsety : 0, isDefined(itementry.modeloffsetz) ? itementry.modeloffsetz : 0);
      originoffset = rotatepoint(originoffset * -1, model.angles);
      originoffset += rotatepoint((isDefined(itementry.fxpositionoffsetx) ? itementry.fxpositionoffsetx : 0, isDefined(itementry.fxpositionoffsety) ? itementry.fxpositionoffsety : 0, isDefined(itementry.fxpositionoffsetz) ? itementry.fxpositionoffsetz : 0), model.angles);
      angles = combineangles(model.angles, (isDefined(itementry.fxangleoffsetx) ? itementry.fxangleoffsetx : 0, isDefined(itementry.fxangleoffsety) ? itementry.fxangleoffsety : 0, isDefined(itementry.fxangleoffsetz) ? itementry.fxangleoffsetz : 0));
      forward = anglesToForward(angles);
      up = anglestoup(angles);

      foreach(var_a6f47d78 in itementry.worldfx) {
        model.modelfx[model.modelfx.size] = playFX(localclientnum, var_a6f47d78.worldfx, model.origin + originoffset, forward, up);
      }
    }
  }
}

function private function_3bd99d2f(localclientnum, clientdata, vehicle, clear = 0) {
  if(!isDefined(vehicle)) {
    return;
  }

  if(clear) {
    function_3ee12d25(clientdata, vehicle);
    return;
  }

  renderbundle = #"hash_3d6eb4b9bbc74fbd";

  if(!vehicle function_d2503806(renderbundle)) {
    vehicle playrenderoverridebundle(renderbundle);
  }

  vehicle.var_2584a90d = renderbundle;
}

function function_7731d23c(clientdata) {
  model = isDefined(self.networkid) ? clientdata.modellist[self.networkid] : self;

  if(isDefined(self.type) && self.type === #"missile") {
    model = self;
  }

  if(!isDefined(model) && isentity(self)) {
    model = self;
  }

  return model;
}

function private function_e2c19e6b(localclientnum) {
  self endon(#"shutdown");
  clientdata = function_a7e98a1a(localclientnum);

  if(!isDefined(clientdata)) {
    return;
  }

  if(clientdata.var_d7bd75b5) {
    return;
  }

  clientdata.var_d7bd75b5 = 1;
  var_7c7fec2b = arraycopy(level.var_2b5a36e1);
  var_7b429234 = getarraykeys(var_7c7fec2b);
  servertime = getservertime(localclientnum);
  waitframe(1);
  var_f1ae160a = 0;

  for(index = 0; index < var_7b429234.size; index++) {
    var_f1ae160a++;
    var_b7d66c97 = var_7c7fec2b[var_7b429234[index]];

    if(var_f1ae160a % 20 == 0) {
      waitframe(1);
    }

    if(!isDefined(var_b7d66c97) || !isDefined(var_b7d66c97.hidetime)) {
      continue;
    }

    if(var_b7d66c97.hidetime > 0 && var_b7d66c97.hidetime < servertime) {
      continue;
    }

    model = clientdata.modellist[var_b7d66c97.networkid];

    if(!isDefined(model)) {
      continue;
    }

    timeoutlength = servertime - var_b7d66c97.var_f4522f8c;
    shouldhide = int(floor(timeoutlength / 400)) % 2 == 0;

    if(shouldhide) {
      model show();
      continue;
    }

    model hide();
  }

  clientdata.var_d7bd75b5 = 0;
}

function private _draw(localclientnum, draworigin) {
  self endon(#"shutdown");
  clientdata = function_a7e98a1a(localclientnum);

  if(!isDefined(clientdata)) {
    return;
  }

  var_5f6ea063 = is_true(self.var_5f6ea063);
  self.var_5f6ea063 = undefined;
  self.var_506495f9 = undefined;
  servertime = getservertime(localclientnum, 0);
  clientdata.var_79b15dd1 = servertime;
  clientdata.drawing = 1;
  var_6369afab = function_963d3f6e();

  if(isPlayer(self) && (self isinfreefall() || self function_9a0edd92())) {
    var_6369afab = 4050;
  }

  maxdist = getdvarfloat(#"hash_2cd1a08f81049564", var_6369afab);
  var_f4b807cb = function_abaeb170(draworigin, undefined, 125, maxdist, -1, 1, servertime);
  var_6665e24 = arraysortclosest(level.item_spawn_drops, draworigin, 125, 0, maxdist);
  var_13e4be37 = [];

  foreach(dynamicitem in var_6665e24) {
    if(isDefined(dynamicitem) && !item_world_util::function_83c20f83(dynamicitem)) {
      var_13e4be37[var_13e4be37.size] = dynamicitem;
    }
  }

  if(var_13e4be37.size > 0) {
    var_f4b807cb = arraycombine(var_f4b807cb, var_13e4be37, 1, 0);
    var_f4b807cb = arraysortclosest(var_f4b807cb, draworigin, 125, 0, maxdist);
  }

  waitframe(1);
  clientdata.var_89e328b4 = clientdata.modellist;
  clientdata.modellist = [];
  var_c29769e0 = [];
  index = 0;
  assert(clientdata.var_89e328b4.size == 125);

  for(index = 0; index < var_f4b807cb.size; index++) {
    item = var_f4b807cb[index];

    if(!isDefined(item)) {
      continue;
    }

    id = item.networkid;

    if(isDefined(clientdata.var_89e328b4[id])) {
      model = clientdata.var_89e328b4[id];
      clientdata.modellist[id] = model;
      clientdata.var_89e328b4[id] = undefined;
    } else {
      var_c29769e0[var_c29769e0.size] = item;
    }

    if((index + 1) % 20 == 0) {
      waitframe(1);
    }
  }

  waitframe(1);
  arrayremovevalue(clientdata.var_89e328b4, undefined, 0);
  waitframe(1);
  assert(clientdata.var_89e328b4.size + clientdata.modellist.size == 125);
  assert(clientdata.var_89e328b4.size >= var_c29769e0.size);

  for(index = 0; index < var_c29769e0.size && index < clientdata.var_89e328b4.size; index++) {
    item = var_c29769e0[index];
    model = clientdata.var_89e328b4[index];

    if(isentity(model)) {
      model unlink();

      if(!isDefined(item)) {
        model hide();
        function_2990e5f(localclientnum, model);
        function_3ee12d25(localclientnum, model);
        clientdata.modellist[index * -1 - 1] = model;
      } else {
        model.origin = item.origin;
        model.angles = item.angles;
        model function_e082e650(localclientnum, item, function_78a9fd5f(item), item.itementry.modelscale);
        model.id = item.id;
        model.networkid = item.networkid;
        shouldshow = item_world_util::function_da09de95(item.networkid) && item_world_util::can_pick_up(item, servertime);
        shouldshow |= item.networkid < function_8322cf16() && item_world_util::can_pick_up(function_b1702735(item.networkid), servertime);

        if(is_true(self.var_fc689684)) {
          shouldshow |= item.networkid < function_8322cf16();
        }

        shouldshow &= !(isDefined(item.type) && item.type === #"missile");

        if(shouldshow) {
          model show();
        } else {
          model hide();
          function_2990e5f(localclientnum, model);
        }

        originoffset = (isDefined(item.itementry.modeloffsetx) ? item.itementry.modeloffsetx : 0, isDefined(item.itementry.modeloffsety) ? item.itementry.modeloffsety : 0, isDefined(item.itementry.modeloffsetz) ? item.itementry.modeloffsetz : 0);
        model.origin += rotatepoint(originoffset, model.angles);

        if(item_world_util::function_da09de95(item.networkid)) {
          model linkTo(item);
        }

        clientdata.modellist[item.networkid] = model;
      }
    }

    if((index + 1) % 20 == 0) {
      waitframe(1);
    }
  }

  assert(clientdata.var_89e328b4.size - index + clientdata.modellist.size == 125);
  waitframe(1);

  while(index < clientdata.var_89e328b4.size) {
    model = clientdata.var_89e328b4[index];

    if(!isDefined(model)) {
      model = clientdata.var_89e328b4[index * -1];
    }

    if(isDefined(model)) {
      model hide();
      function_2990e5f(localclientnum, model);
      function_3ee12d25(localclientnum, model);
      clientdata.modellist[index * -1 - 1] = model;
    } else {
      assert(0);
    }

    if((index + 1) % 20 == 0) {
      waitframe(1);
    }

    index++;
  }

  assert(clientdata.modellist.size == 125);
  clientdata.var_89e328b4 = undefined;
  waitframe(1);
  assert(clientdata.modellist.size == 125);
  function_b032ccd(localclientnum, clientdata.modellist);

  if(getdvarint(#"hash_220f360a2cc8359a", 1)) {
    var_b8db3f93 = arraysortclosest(level.item_spawn_drops, draworigin, undefined, maxdist);

    foreach(index, item in var_b8db3f93) {
      function_3ee12d25(localclientnum, item);

      if((index + 1) % 20 == 0) {
        waitframe(1);
      }
    }

    waitframe(1);
    var_f945c1d4 = arraysortclosest(level.item_spawn_stashes, draworigin, undefined, maxdist);

    foreach(index, supplystash in var_f945c1d4) {
      function_3ee12d25(localclientnum, supplystash);

      if((index + 1) % 20 == 0) {
        waitframe(1);
      }
    }

    waitframe(1);
    var_8f6dbb2 = arraysortclosest(level.var_624588d5, draworigin, undefined, maxdist);

    foreach(index, deathstash in var_8f6dbb2) {
      function_3ee12d25(localclientnum, deathstash);

      if((index + 1) % 20 == 0) {
        waitframe(1);
      }
    }

    waitframe(1);
    var_6665e24 = arraysortclosest(level.item_spawn_drops, draworigin, 75, 0, maxdist);
    waitframe(1);
    var_ac2b6007 = arraysortclosest(level.item_spawn_stashes, draworigin, 75, 0, maxdist);
    waitframe(1);
    var_c36bd68a = arraysortclosest(level.var_624588d5, draworigin, 75, 0, maxdist);
    waitframe(1);
    var_f4b807cb = arraycombine(var_f4b807cb, var_6665e24, 1, 0);
    waitframe(1);
    var_f4b807cb = arraycombine(var_f4b807cb, var_ac2b6007, 1, 0);
    waitframe(1);
    var_f4b807cb = arraycombine(var_f4b807cb, var_c36bd68a, 1, 0);
    waitframe(1);
    var_f4b807cb = arraysortclosest(var_f4b807cb, draworigin, 125 + var_6665e24.size, 0, maxdist);
    waitframe(1);

    if(isDefined(self) && var_5f6ea063) {
      for(index = 0; index < var_f4b807cb.size; index++) {
        item = var_f4b807cb[index];

        if(!isDefined(item)) {
          continue;
        }

        model = item function_7731d23c(clientdata);
        function_3ee12d25(localclientnum, model);

        if((index + 1) % 20 == 0) {
          waitframe(1);
        }
      }
    }

    waitframe(1);

    for(index = int(min(75, var_f4b807cb.size)); index < 125 && index < var_f4b807cb.size; index++) {
      item = var_f4b807cb[index];

      if(!isDefined(item)) {
        continue;
      }

      model = item function_7731d23c(clientdata);
      function_3ee12d25(localclientnum, model);

      if((index + 1) % 20 == 0) {
        waitframe(1);
      }
    }

    waitframe(1);

    for(index = 0; index < 75 && index < var_f4b807cb.size; index++) {
      item = var_f4b807cb[index];

      if(!isDefined(item)) {
        continue;
      }

      model = item function_7731d23c(clientdata);
      function_78bf134c(localclientnum, clientdata, item.networkid, model, item.itementry);

      if((index + 1) % 20 == 0) {
        waitframe(1);
      }
    }
  }

  clientdata.var_844c8166 = draworigin;
  clientdata.var_f4b807cb = var_f4b807cb;
  clientdata.var_d58b471d = var_f4b807cb.size;
  clientdata.drawing = undefined;
}

function private function_78a9fd5f(point) {
  if(!isDefined(level.var_8c615e33)) {
    level.var_8c615e33 = [];
  }

  if(!isstruct(point) && isDefined(point.type == #"scriptmover") && isDefined(point.itementry.dropmodel) && point getentitynumber() < 1024) {
    return point.itementry.dropmodel;
  }

  if(!isDefined(level.var_8c615e33[point.itementry.name])) {
    if(isDefined(point.itementry.model) && point.itementry.model != "") {
      level.var_8c615e33[point.itementry.name] = point.itementry.model;
    } else if(isDefined(point.itementry.weapon) && point.itementry.weapon !== level.weaponnone) {
      level.var_8c615e33[point.itementry.name] = point.itementry.weapon.worldmodel;
    } else {
      level.var_8c615e33[point.itementry.name] = "tag_origin";
    }
  }

  return level.var_8c615e33[point.itementry.name];
}

function private function_8cf40a8c(localclientnum) {
  return getcamposbylocalclientnum(localclientnum);
}

function private function_9e4552fe(var_fee74908) {
  level thread function_37175e73(var_fee74908);
}

function private function_9160538(localclientnum, eventtype, eventdata, var_c5a66313, var_567004a8) {
  waitframe(1);
  level flag::wait_till(#"item_world_initialized");

  if(!isDefined(level.var_d342a3fd[localclientnum])) {
    return;
  }

  player = function_27673a7(localclientnum);
  isalive = isalive(player);

  switch (eventtype) {
    case 2:
      function_1b11e73c();
      networkid = eventdata;
      hide_item(localclientnum, networkid);
      function_b78a9820(localclientnum);
      item = function_b1702735(networkid);
      item_inventory::function_31868137(localclientnum, item);
      play_pickup_fx(localclientnum, item);
      break;
    case 3:
      networkid = eventdata;
      showitem = is_true(var_c5a66313);
      function_1b11e73c();
      waittillframeend();
      show_item(localclientnum, networkid, showitem);
      function_b78a9820(localclientnum);
      clientdata = function_a7e98a1a(localclientnum);
      model = function_61f5d33a(localclientnum, clientdata, networkid);

      if(isDefined(model)) {
        function_a4886b1e(localclientnum, networkid, model);
      }

      play_spawn_fx(localclientnum, networkid);
      break;
    case 4:
      itemid = eventdata;
      count = var_c5a66313;
      slotid = var_567004a8 ? var_567004a8 - 1 : undefined;

      if(!isalive) {
        return;
      }

      item_inventory::function_9c4460e0(localclientnum, itemid, count, slotid);
      function_b78a9820(localclientnum);
      break;
    case 11:
      networkid = eventdata;

      if(!isalive) {
        return;
      }

      item_inventory::consume_item(localclientnum, networkid);
      break;
    case 15:
      networkid = eventdata;

      if(!isalive) {
        return;
      }

      item_inventory::function_52e537be(localclientnum, networkid);
      break;
    case 5:
      networkid = eventdata;

      if(!isalive) {
        return;
      }

      item_inventory::function_c6ff0aa2(localclientnum, networkid);
      function_b78a9820(localclientnum);
      break;
    case 6:
      networkid = eventdata;

      if(!isalive) {
        return;
      }

      item_inventory::function_3bd1836f(localclientnum, networkid);
      function_b78a9820(localclientnum);
      break;
    case 12:
      var_c9293a27 = eventdata;
      var_8f194e5a = var_c5a66313;

      if(!isalive) {
        return;
      }

      item_inventory::function_26c87da8(localclientnum, var_c9293a27, var_8f194e5a);
      break;
    case 7:
      networkid = eventdata;

      if(!isalive) {
        return;
      }

      item_inventory::function_fa372100(localclientnum, networkid);
      break;
    case 8:
      networkid = eventdata;
      function_b78a9820(localclientnum);
      break;
    case 9:
      networkid = eventdata;
      count = var_c5a66313;

      if(!isalive) {
        return;
      }

      item_inventory::update_inventory_item(localclientnum, networkid, count);
      function_b78a9820(localclientnum);
      break;
    case 10:
      item_inventory::inventory_init(localclientnum);
      break;
    case 13:
      networkid = eventdata;
      var_2ccf7a1c = var_c5a66313;
      function_347698a5(localclientnum, networkid, var_2ccf7a1c);
      break;
    case 14:
      vehicleentnum = eventdata;
      var_2ccf7a1c = var_c5a66313;
      function_d2f95c1a(localclientnum, vehicleentnum, var_2ccf7a1c);
      break;
    default:
      assertmsg("<dev string:x62>" + eventtype);
      break;
  }
}

function private function_60386766(localclientnum, oldval, newval, bnewent, binitialsnap, fieldname, bwastimejump) {
  level flag::wait_till(#"item_world_initialized");

  foreach(supply_stash in level.item_spawn_stashes) {
    setdynentenabled(supply_stash, !bwastimejump);
  }
}

function private function_4e9220ab(localclientnum, oldval, newval, bnewent, binitialsnap, fieldname, bwastimejump) {
  if(bwastimejump) {
    level.var_ac56bfa4 = undefined;
    waitframe(1);

    if(isdemoplaying()) {
      function_8722e0f2(1);
    }

    if(!issplitscreenhost(fieldname)) {
      function_1b11e73c();
    }

    level flag::wait_till_clear(#"hash_2d3b2a4d082ba5ee");
    level flag::set(#"hash_2d3b2a4d082ba5ee");

    if(level flag::get(#"item_world_reset")) {
      return;
    }

    seed = bwastimejump;
    level.item_spawn_seed = seed;
    level flag::set(#"item_world_reset");
    level flag::clear(#"item_world_initialized");
    data = function_a7e98a1a(fieldname);

    if(!isDefined(data.inventory) && !item_inventory::function_7d5553ac()) {
      level item_inventory::inventory_init(fieldname);
    }

    clientdata = function_a7e98a1a(fieldname);

    if(isDefined(clientdata) && isDefined(clientdata.modellist)) {
      models = [];

      foreach(model in clientdata.modellist) {
        model notsolid();
        model hide();
        function_2990e5f(fieldname, model);
        function_3ee12d25(fieldname, model);
        models[models.size * -1 - 1] = model;
      }

      clientdata.modellist = models;
    }

    foreach(networkid, serverinfo in clientdata.var_ffc1c0e1) {
      clientdata.var_ffc1c0e1[networkid].servertime = 0;
    }

    foreach(vehicleentnum, serverinfo in clientdata.var_baf65690) {
      clientdata.var_baf65690[vehicleentnum].servertime = 0;
    }

    if(issplitscreenhost(fieldname)) {
      level item_spawn_group::setup(fieldname, seed);
    }

    level thread function_48b8fc19(fieldname);
    player = function_5c10bd79(fieldname);
    player.var_5f6ea063 = 1;
    level flag::set(#"item_world_initialized");
    level flag::clear(#"hash_2d3b2a4d082ba5ee");

    if(isdemoplaying()) {
      function_8722e0f2(0);
    }
  }
}

function private function_7e3cc2ff(localclientnum, oldval, newval, bnewent, binitialsnap, fieldname, bwastimejump) {
  level.var_ac56bfa4 = bwastimejump;
}

function private function_e2e7ee77(localclientnum) {
  self function_e1f6ddbf(localclientnum);
}

function private function_e1f6ddbf(localclientnum) {
  setting = function_ab88dbd2(localclientnum, #"warzoneprioritypickups");

  if(isDefined(setting)) {
    function_97fedb0d(localclientnum, 2, setting);
  }
}

function private _on_localclient_connect(localclientnum) {
  function_952d97dc(localclientnum);
  self function_e2e7ee77(localclientnum);
}

function private _on_localplayer_spawned(localclientnum) {
  self thread function_cdd9b388();

  function_952d97dc(localclientnum);

  if(self function_21c0fa55()) {
    self function_e2e7ee77(localclientnum);

    if(!is_true(getgametypesetting(#"hash_36c2645732ad1c3b")) || !item_inventory::function_7d5553ac()) {
      self thread _update_loop(localclientnum);
    }

    level callback::function_6231c19(&item_inventory::function_6231c19);
  }
}

function private _set_weapon(localclientnum, item) {
  if(isDefined(item) && isDefined(item.itementry.weapon) && !isDefined(item.itementry.model) && isDefined(item.itementry.weapon.worldmodel)) {
    weapon = item_inventory_util::function_2b83d3ff(item);
    camoweapon = activecamo::function_b259f3e0(weapon);
    renderoptionsweapon = undefined;
    var_fd90b0bb = undefined;

    if(isDefined(getgametypesetting(#"hash_54fe37a58b87c7a0")) ? getgametypesetting(#"hash_54fe37a58b87c7a0") : 0) {
      if(isDefined(item.weapon)) {
        weapon = item.weapon;
      }

      renderoptionsweapon = self getbuildkitweaponoptions(localclientnum, camoweapon);
      var_fd90b0bb = self function_1744e243(localclientnum, camoweapon);
    } else if(isentity(item)) {
      renderoptionsweapon = item function_ade49959();
      var_fd90b0bb = item function_8cbd254d();
    }

    if(isDefined(renderoptionsweapon) || isDefined(var_fd90b0bb)) {
      self useweaponmodel(level.weaponnone, "tag_origin");
      self useweaponmodel(weapon, undefined, renderoptionsweapon, var_fd90b0bb);
    } else {
      self useweaponmodel(weapon);
    }

    self useweaponhidetags(weapon);

    if(isDefined(renderoptionsweapon)) {
      self activecamo::function_6efb762c(localclientnum, camoweapon, renderoptionsweapon);
    }

    return 1;
  }

  self detachall();
  self useweaponmodel(level.weaponnone, "tag_origin");
  return 0;
}

function private function_e082e650(localclientnum, item, newmodel, scale) {
  if(newmodel === self.model) {
    if(!isDefined(item) && self.weapon == level.weaponnone) {
      return;
    }
  }

  function_2990e5f(localclientnum, item);
  function_3ee12d25(localclientnum, self);
  self setscale(scale);

  if(isDefined(newmodel) && (!self _set_weapon(localclientnum, item) || isDefined(item.itementry.model))) {
    self setModel(newmodel);
  }
}

function private function_96fa1c6d(localclientnum) {
  clientdata = function_a7e98a1a(localclientnum);

  if(is_true(clientdata.drawing)) {
    return false;
  }

  if(!isDefined(clientdata.var_844c8166)) {
    return true;
  }

  if(function_1cbf351b(localclientnum)) {
    return true;
  }

  servertime = getservertime(localclientnum);

  if(servertime < clientdata.var_79b15dd1) {
    return true;
  }

  var_605384fe = function_8cf40a8c(localclientnum);
  var_48f611aa = distancesquared(clientdata.var_844c8166, var_605384fe);

  if(var_48f611aa >= sqr(72)) {
    return true;
  }

  if(is_true(self.var_5f6ea063) || is_true(self.var_506495f9)) {
    return true;
  }

  return false;
}

function private function_c7e5c26(localclientnum) {
  clientdata = function_a7e98a1a(localclientnum);

  if(is_true(clientdata.var_a4ad122e)) {
    return false;
  }

  return true;
}

function private function_34418003(localclientnum, eyepos, angles) {
  clientdata = function_a7e98a1a(angles);

  if(is_true(clientdata.var_ff9e7e43)) {
    clientdata.var_ff9e7e43 = 0;
    return true;
  }

  return false;
}

function private function_5cbe24ea(&dest, &source, &order) {
  items = [];

  foreach(item in source) {
    if(!isDefined(item)) {
      continue;
    }

    itemname = item.itementry.name;

    if(!isDefined(items[itemname])) {
      items[itemname] = [];
    }

    size = items[itemname].size;
    items[itemname][size] = item;
  }

  foreach(itemname in order) {
    if(isDefined(items[itemname])) {
      foreach(item in items[itemname]) {
        dest[dest.size] = item;
      }
    }

    items[itemname] = undefined;
  }

  foreach(itemarray in items) {
    if(!isDefined(itemarray)) {
      continue;
    }

    foreach(item in itemarray) {
      if(!isDefined(item)) {
        continue;
      }

      dest[dest.size] = item;
    }
  }
}

function private function_43d3ebe1(&items) {
  assert(isPlayer(self));

  if(items.size <= 1) {
    return items;
  }

  arrayremovevalue(items, undefined, 0);
  sorted = [];
  itemtypes = [];
  stash = item_world_util::function_31f5aa51(items[0]);
  var_e30063d2 = isDefined(stash) && is_true(stash.lootlocker);

  if(var_e30063d2) {
    lootweapons = self item_inventory_util::get_loot_weapons();

    if(lootweapons.size > 0) {
      var_41f13734 = lootweapons[0];

      for(index = 0; index < items.size; index++) {
        item = items[index];

        if(!isDefined(items[index].itementry) || !isDefined(items[index].itementry.weapon)) {
          continue;
        }

        if(items[index].itementry.weapon.name == var_41f13734) {
          var_dd3170c7 = sorted.size;
          sorted[var_dd3170c7] = items[index];
          sorted[var_dd3170c7].var_41f13734 = 1;
          arrayremoveindex(items, index, 0);
          break;
        }
      }
    }
  }

  for(index = 0; index < items.size; index++) {
    if(!isDefined(items[index])) {
      continue;
    }

    itementry = items[index].itementry;

    if(!isDefined(itemtypes[itementry.itemtype])) {
      itemtypes[itementry.itemtype] = [];
    }

    size = itemtypes[itementry.itemtype].size;
    itemtypes[itementry.itemtype][size] = items[index];
  }

  waitframe(1);

  if(isDefined(itemtypes[#"dogtag"])) {
    foreach(entry in itemtypes[#"dogtag"]) {
      sorted[sorted.size] = entry;
    }
  }

  if(isDefined(itemtypes[#"quest"])) {
    foreach(entry in itemtypes[#"quest"]) {
      sorted[sorted.size] = entry;
    }
  }

  if(isDefined(itemtypes[#"cash"])) {
    foreach(entry in itemtypes[#"cash"]) {
      sorted[sorted.size] = entry;
    }
  }

  if(isDefined(itemtypes[#"armor"])) {
    function_5cbe24ea(sorted, itemtypes[#"armor"], level.var_69ee9282);
    waitframe(1);
  }

  if(isDefined(itemtypes[#"armor_shard"])) {
    foreach(entry in itemtypes[#"armor_shard"]) {
      sorted[sorted.size] = entry;
    }
  }

  if(isDefined(itemtypes[#"weapon"])) {
    var_610b8743 = [];

    foreach(item in itemtypes[#"weapon"]) {
      if(!isDefined(item)) {
        continue;
      }

      if(item.itementry.rarity == #"epic") {
        var_610b8743[var_610b8743.size] = item;
      }
    }

    if(isDefined(var_610b8743)) {
      function_5cbe24ea(sorted, var_610b8743, level.var_e93e16b);
      waitframe(1);
    }
  }

  if(isDefined(itemtypes[#"weapon"])) {
    weapons = [];

    foreach(item in itemtypes[#"weapon"]) {
      if(!isDefined(item)) {
        continue;
      }

      if(item.itementry.rarity != #"epic") {
        weapons[weapons.size] = item;
      }
    }

    if(isDefined(weapons)) {
      function_5cbe24ea(sorted, weapons, level.var_b9917a92);
      waitframe(1);
    }
  }

  if(isDefined(itemtypes[#"health"])) {
    function_5cbe24ea(sorted, itemtypes[#"health"], level.var_9bc8c1bc);
    waitframe(1);
  }

  if(isDefined(itemtypes[#"backpack"])) {
    foreach(entry in itemtypes[#"backpack"]) {
      sorted[sorted.size] = entry;
    }
  }

  if(isDefined(itemtypes[#"attachment"])) {
    function_5cbe24ea(sorted, itemtypes[#"attachment"], level.var_6cb314b1);
    waitframe(1);
  }

  if(isDefined(itemtypes[#"killstreak"])) {
    foreach(entry in itemtypes[#"killstreak"]) {
      sorted[sorted.size] = entry;
    }
  }

  if(isDefined(itemtypes[#"field_upgrade"])) {
    foreach(entry in itemtypes[#"field_upgrade"]) {
      sorted[sorted.size] = entry;
    }
  }

  if(isDefined(itemtypes[#"equipment"])) {
    function_5cbe24ea(sorted, itemtypes[#"equipment"], level.var_3fd5d8f0);
    waitframe(1);
  }

  if(isDefined(itemtypes[#"tactical"])) {
    foreach(entry in itemtypes[#"tactical"]) {
      sorted[sorted.size] = entry;
    }
  }

  if(isDefined(itemtypes[#"generic"])) {
    function_5cbe24ea(sorted, itemtypes[#"generic"], level.var_683c7e30);
    waitframe(1);
  }

  if(isDefined(itemtypes[#"perk_tier_1"])) {
    foreach(entry in itemtypes[#"perk_tier_1"]) {
      sorted[sorted.size] = entry;
    }
  }

  if(isDefined(itemtypes[#"perk_tier_2"])) {
    foreach(entry in itemtypes[#"perk_tier_2"]) {
      sorted[sorted.size] = entry;
    }
  }

  if(isDefined(itemtypes[#"perk_tier_3"])) {
    foreach(entry in itemtypes[#"perk_tier_3"]) {
      sorted[sorted.size] = entry;
    }
  }

  if(isDefined(itemtypes[#"scorestreak"])) {
    foreach(entry in itemtypes[#"scorestreak"]) {
      sorted[sorted.size] = entry;
    }
  }

  if(isDefined(itemtypes[#"survival_armor_shard"])) {
    foreach(entry in itemtypes[#"survival_armor_shard"]) {
      sorted[sorted.size] = entry;
    }
  }

  if(isDefined(itemtypes[#"ammo"])) {
    function_5cbe24ea(sorted, itemtypes[#"ammo"], level.var_418d51ad);
    waitframe(1);
  }

  if(isDefined(itemtypes[#"resource"])) {
    foreach(entry in itemtypes[#"resource"]) {
      sorted[sorted.size] = entry;
    }
  }

  if(isDefined(itemtypes[#"survival_essence"])) {
    foreach(entry in itemtypes[#"survival_essence"]) {
      sorted[sorted.size] = entry;
    }
  }

  if(isDefined(itemtypes[#"survival_armor_shard"])) {
    foreach(entry in itemtypes[#"survival_armor_shard"]) {
      sorted[sorted.size] = entry;
    }
  }

  if(isDefined(itemtypes[#"survival_ammo"])) {
    foreach(entry in itemtypes[#"survival_ammo"]) {
      sorted[sorted.size] = entry;
    }
  }

  if(isDefined(itemtypes[#"survival_perk"])) {
    foreach(entry in itemtypes[#"survival_perk"]) {
      sorted[sorted.size] = entry;
    }
  }

  if(isDefined(itemtypes[#"survival_scorestreak"])) {
    foreach(entry in itemtypes[#"survival_scorestreak"]) {
      sorted[sorted.size] = entry;
    }
  }

  return sorted;
}

function private function_b21002cb(localclientnum, objid, obj, objstate) {
  if(obj.type === "scriptmover" || obj.type === "missile") {
    objective_onentity(localclientnum, objid, obj, 0, 0, 0);
  } else {
    objective_clearentity(localclientnum, objid);
    objective_setposition(localclientnum, objid, obj.origin);
  }

  objective_setgamemodeflags(localclientnum, objid, objstate);
  objective_setstate(localclientnum, objid, "active");
}

function private function_c3f5f99b(localclientnum, objid, obj) {
  objective_setstate(localclientnum, objid, "invisible");
  objective_setgamemodeflags(localclientnum, objid, 0);

  if(isDefined(obj)) {
    if(obj.type === "scriptmover" || obj.type === "missile") {
      objective_onentity(localclientnum, objid, obj, 0, 0, 0);
      return;
    }

    objective_clearentity(localclientnum, objid);
    objective_setposition(localclientnum, objid, obj.origin);
  }
}

function private function_b0af857f(localclientnum) {
  self endon(#"death");
  self notify("3b1eaedef5a96b13");
  self endon("3b1eaedef5a96b13");
  clientdata = function_a7e98a1a(localclientnum);

  if(is_true(clientdata.var_a4ad122e)) {
    return;
  }

  clientdata.var_a4ad122e = 1;
  var_da43934d = self function_da43934d();

  if(var_da43934d) {
    if(!self inlaststand() && !clientfield::get_to_player("disableItemPickup")) {
      eyepos = getlocalclienteyepos(localclientnum);
      angles = getlocalclientangles(localclientnum);
      maxdist = undefined;
      var_512ddf16 = self clientfield::get_player_uimodel("hudItems.multiItemPickup.status") == 2;

      if(var_512ddf16) {
        maxdist = 128;
      } else {
        model = getuimodelvalue(createuimodel(function_1df4c3b0(localclientnum, #"hash_23febb0b8f867ca1"), "currentSelection"));

        if(isDefined(model)) {
          uimodel = createuimodel(model, "id");

          if(isDefined(uimodel)) {
            itemid = getuimodelvalue(uimodel);

            if(isDefined(itemid) && itemid != 32767) {
              setuimodelvalue(createuimodel(model, "id"), 32767);
            }
          }
        }
      }

      self.var_54d9f4a6 = 0;

      if(var_512ddf16) {
        self.var_9b882d22 = undefined;
        self.var_cdaade8c = undefined;
        model = getuimodelvalue(createuimodel(function_1df4c3b0(localclientnum, #"hash_23febb0b8f867ca1"), "currentSelection"));

        if(isDefined(model)) {
          uimodel = createuimodel(model, "id");

          if(isDefined(uimodel)) {
            itemid = getuimodelvalue(uimodel);

            if(isDefined(itemid) && itemid != 32767) {
              if(item_world_util::function_2c7fc531(itemid)) {
                self.var_9b882d22 = function_b1702735(itemid);
              } else if(item_world_util::function_da09de95(itemid)) {
                if(isDefined(level.item_spawn_drops[itemid])) {
                  self.var_9b882d22 = level.item_spawn_drops[itemid];
                }
              }

              if(isDefined(self.var_9b882d22)) {
                self.var_9b882d22.var_5d97fed1 = item_world_util::function_83c20f83(self.var_9b882d22);
              }
            }
          }
        }

        if(!isDefined(self.var_9b882d22)) {
          self.var_54d9f4a6 = 1;

          foreach(item in clientdata.groupitems) {
            if(self item_world_util::can_pick_up(item)) {
              self.var_9b882d22 = item;
              self.var_9b882d22.var_5d97fed1 = item_world_util::function_83c20f83(self.var_9b882d22);
              break;
            }
          }
        }
      }

      if(!var_512ddf16 || !isDefined(self.var_9b882d22)) {
        self.var_9b882d22 = function_94db1536(localclientnum, eyepos, angles, maxdist);

        if(isDefined(self.var_9b882d22)) {
          self.var_cdaade8c = self.var_9b882d22.origin;
        }
      }
    } else {
      self.var_9b882d22 = undefined;
    }

    waitframe(1);
    function_802915bc(localclientnum);
  }

  if(is_true(self.disableitempickup)) {
    self.var_9b882d22 = undefined;
  }

  clientdata.var_a4ad122e = 0;
}

function private function_802915bc(localclientnum) {
  if(!isDefined(level.var_62c91473) || !isDefined(level.var_62c91473[localclientnum])) {
    return;
  }

  eyepos = getlocalclienteyepos(localclientnum);

  if(isDefined(self.var_9b882d22) && self.var_9b882d22.var_5d97fed1) {
    var_1ba7b9c8 = arraysortclosest(level.var_624588d5, self.var_9b882d22.origin, 1, 0, 12);
    hinttext = #"wz/supply_stash";

    if(var_1ba7b9c8.size > 0) {
      isdeathstash = var_1ba7b9c8[0].stash_type === 2;
      hinttext = isdeathstash ? #"wz/death_stash" : #"wz/supply_drop";
    } else {
      var_1ba7b9c8 = arraysortclosest(level.item_spawn_stashes, self.var_9b882d22.origin, 1, 0, 12);

      if(var_1ba7b9c8.size > 0 && isDefined(var_1ba7b9c8[0].displayname)) {
        hinttext = var_1ba7b9c8[0].displayname;
      }
    }

    setuimodelvalue(level.var_62c91473[localclientnum], hinttext);
    return;
  }

  if(!isDefined(self.var_9b882d22) || distance2dsquared(self.var_9b882d22.origin, eyepos) > sqr(128)) {
    angles = getlocalclientangles(localclientnum);
    vehicle = item_world_util::function_6af455de(localclientnum, eyepos, angles);
    hintstring = item_world_util::function_c62ad9a7(vehicle);
    setuimodelvalue(level.var_62c91473[localclientnum], hintstring);
    return;
  }

  setuimodelvalue(level.var_62c91473[localclientnum], #"");
}

function private function_c46425e0(localclientnum) {
  if(isDefined(self)) {
    var_f4b807cb = function_2e3efdda(self.origin, undefined, 64, 256, -1, 0);

    if(!isDefined(var_f4b807cb) || !var_f4b807cb.size) {
      return;
    }

    nearbyweapons = [];
    var_d61d8afa = [];

    for(index = 0; index < var_f4b807cb.size; index++) {
      item = var_f4b807cb[index];

      if(!isDefined(item)) {
        continue;
      }

      if(isDefined(item.itementry)) {
        if(item.itementry.itemtype == #"weapon") {
          if(isDefined(item.weapon) && item.weapon != level.weaponnone && item.weapon !== item.itementry.weapon) {
            camoweapon = activecamo::function_b259f3e0(item.weapon);
            renderoptionsweapon = self getbuildkitweaponoptions(localclientnum, camoweapon);
            var_fd90b0bb = self function_1744e243(localclientnum, camoweapon);
            streamweapon = item.weapon;
            function_d780f794(localclientnum, streamweapon, renderoptionsweapon, var_fd90b0bb);
            nearbyweapons[streamweapon] = renderoptionsweapon;
          } else if(isDefined(item.itementry.weapon) && item.itementry.weapon != level.weaponnone) {
            camoweapon = activecamo::function_b259f3e0(item.itementry.weapon);
            renderoptionsweapon = self getbuildkitweaponoptions(localclientnum, camoweapon);
            var_fd90b0bb = self function_1744e243(localclientnum, camoweapon);
            streamweapon = item_inventory_util::function_2b83d3ff(item);
            function_d780f794(localclientnum, streamweapon, renderoptionsweapon, var_fd90b0bb);
            nearbyweapons[streamweapon] = renderoptionsweapon;
          }

          continue;
        }

        if(item.itementry.itemtype == #"attachment") {
          if(isDefined(item.itementry.attachments)) {
            foreach(attachment in item.itementry.attachments) {
              if(isDefined(attachment.attachment_type)) {
                var_d61d8afa[attachment.attachment_type] = attachment.attachment_type;
              }
            }
          }
        }
      }
    }

    currentweapon = self function_d2c2b168();

    if(isDefined(currentweapon) && currentweapon != level.weaponnone && currentweapon != level.weaponbasemeleeheld) {
      foreach(attachment in var_d61d8afa) {
        if(!weaponhasattachment(currentweapon, attachment)) {
          weaponoptions = self function_e10e6c37();
          streamweapon = getweapon(currentweapon.rootweapon.name, attachment);

          if(isDefined(streamweapon) && weaponhasattachment(streamweapon, attachment)) {
            function_d780f794(localclientnum, streamweapon, weaponoptions, 0);
          }
        }
      }

      if(nearbyweapons.size) {
        var_1bf1ce1 = getweaponattachments(currentweapon);

        if(isDefined(var_1bf1ce1) && var_1bf1ce1.size) {
          foreach(key, weaponoptions in nearbyweapons) {
            nearbyweapon = weapon(key);

            if(nearbyweapon.rootweapon != currentweapon.rootweapon) {
              foreach(attachment in var_1bf1ce1) {
                if(attachment !== "null" && !weaponhasattachment(nearbyweapon, attachment)) {
                  streamweapon = getweapon(nearbyweapon.name, attachment);

                  if(isDefined(streamweapon) && streamweapon != nearbyweapon && weaponhasattachment(streamweapon, attachment)) {
                    function_d780f794(localclientnum, streamweapon, weaponoptions, 0);
                  }
                }
              }
            }
          }
        }
      }
    }
  }
}

function private function_48ec057f(localclientnum) {
  clientdata = function_a7e98a1a(localclientnum);

  if(!isDefined(clientdata)) {
    return;
  }

  var_f1530a67 = getservertime(localclientnum, 1);
  var_bea3e246 = [];

  foreach(networkid, serverinfo in clientdata.var_ffc1c0e1) {
    model = function_61f5d33a(localclientnum, clientdata, networkid);

    if(isDefined(model)) {
      function_a4886b1e(localclientnum, networkid, model);
    }

    if(serverinfo.servertime >= var_f1530a67) {
      var_bea3e246[networkid] = serverinfo;
    }
  }

  clientdata.var_ffc1c0e1 = var_bea3e246;
  var_bf2d48f6 = [];

  foreach(vehicleentnum, serverinfo in clientdata.var_baf65690) {
    vehicle = getentbynum(localclientnum, vehicleentnum);

    if(isDefined(vehicle) && serverinfo.servertime >= var_f1530a67 && !isvehicleoccupied(localclientnum, vehicle)) {
      var_bf2d48f6[vehicleentnum] = serverinfo;
      function_3bd99d2f(localclientnum, clientdata, vehicle);
      continue;
    }

    function_3bd99d2f(localclientnum, clientdata, vehicle, 1);
  }

  clientdata.var_baf65690 = var_bf2d48f6;
}

function private _update_loop(localclientnum) {
  self endon(#"shutdown");
  self notify("3627dbfd2bfd53e6");
  self endon("3627dbfd2bfd53e6");
  waitframe(1);

  for(clientdata = function_a7e98a1a(localclientnum); !isDefined(clientdata); clientdata = function_a7e98a1a(localclientnum)) {
    waitframe(1);
  }

  clientdata.var_a4ad122e = 0;
  clientdata.var_d7bd75b5 = 0;
  function_1b11e73c();

  while(true) {
    if(!isDefined(self)) {
      return;
    }

    if(function_96fa1c6d(localclientnum)) {
      draworigin = function_8cf40a8c(localclientnum);
      self thread _draw(localclientnum, draworigin);
    }

    waitframe(1);
    function_48ec057f(localclientnum);
    function_c46425e0(localclientnum);
    waitframe(1);

    if(isalive(self)) {
      self thread function_e2c19e6b(localclientnum);

      if(function_c7e5c26(localclientnum)) {
        self thread function_b0af857f(localclientnum);
      }

      function_48ca0bbb(localclientnum);
    }

    waitframe(1);
  }
}

function private function_c199bcc6(localclientnum, item) {
  if(item_inventory::function_7d5553ac()) {
    return false;
  }

  return item_inventory::can_pickup_ammo(localclientnum, item);
}

function private function_87e71bc0(localclientnum, itementry) {
  if(isDefined(level.var_75f7e612)) {
    result = [[level.var_75f7e612]](localclientnum, itementry);
    assert(result === 1 || result === 0);
    return result;
  }

  if(item_inventory::function_7d5553ac()) {
    return 1;
  }

  return item_inventory::function_ad4c6116(localclientnum, itementry);
}

function private function_8c4dc71f(localclientnum, itementry) {
  if(isDefined(level.var_977ee0c2)) {
    result = [[level.var_977ee0c2]](localclientnum, itementry);
    assert(result === 1 || result === 0);
    return result;
  }

  return 0;
}

function private function_76eb0584(localclientnum, itementry) {
  if(isDefined(level.var_b637a0c0)) {
    result = [[level.var_b637a0c0]](localclientnum, itementry);
    assert(result === 1 || result === 0);
    return result;
  }

  if(item_inventory::function_7d5553ac()) {
    return 1;
  }

  return item_inventory::function_a243ddd6(localclientnum, itementry);
}

function private function_c76c61d6(localclientnum, itementry) {
  if(item_inventory::function_7d5553ac()) {
    return;
  }

  return item_inventory::function_78ed4455(localclientnum, itementry);
}

function private function_cc2f075(localclientnum) {
  if(item_inventory::function_7d5553ac()) {
    return;
  }

  return item_inventory::function_d768ea30(localclientnum);
}

function private function_3574b1fa(weaponname) {
  switch (weaponname) {
    case #"ww_ray_rifle_t9_upgraded":
    case #"ww_ray_rifle_t9":
    case #"ray_gun_upgraded":
    case #"ray_gun":
      return true;
  }

  return false;
}

function private player_base_health() {
  if(!self hasplayerrole()) {
    return 150;
  }

  basehealth = self getplayerspawnhealth();
  basehealth += isDefined(level.var_90bb9821) ? level.var_90bb9821 : 0;

  if(isDefined(self.var_ee9b8af0)) {
    basehealth = self.var_ee9b8af0;
  }

  return basehealth;
}

function private function_48ca0bbb(localclientnum) {
  var_da43934d = self function_da43934d();

  if(var_da43934d) {
    eyepos = getlocalclienteyepos(localclientnum);
    angles = getlocalclientangles(localclientnum);
    var_1f50aeea = self clientfield::get_player_uimodel("hudItems.pickupHintWeaponIndex");

    if(!var_1f50aeea && isDefined(self.var_9b882d22) && isDefined(self.var_9b882d22.itementry) && !isDefined(getplayervehicle(self))) {
      itementry = self.var_9b882d22.itementry;
      var_77055f15 = 0;
      var_fa3df96 = undefined;

      if(itementry.itemtype == #"ammo" && !function_c199bcc6(localclientnum, self.var_9b882d22)) {
        var_77055f15 = 64;
      } else if(function_8c4dc71f(localclientnum, itementry)) {
        var_77055f15 = 2;
      } else if(function_76eb0584(localclientnum, itementry)) {
        var_77055f15 = 1;

        if(itementry.itemtype == #"attachment") {
          var_77055f15 = 1;

          if(function_87e71bc0(localclientnum, itementry)) {
            var_77055f15 |= 32;
          }
        } else if(sessionmodeiszombiesgame() && (itementry.itemtype == #"scorestreak" || itementry.itemtype == #"survival_scorestreak")) {
          if(self function_22a3abde(localclientnum)) {
            var_77055f15 = 131072;
          }
        } else if(itementry.itemtype == #"weapon") {
          if(isDefined(level.var_69fa4969)) {
            if(![[level.var_69fa4969]](localclientnum, itementry)) {
              var_77055f15 = 8192;

              if(isDefined(itementry.weapon.name) && function_3574b1fa(itementry.weapon.name)) {
                var_77055f15 = 32768;
              }
            } else {
              var_a4250c2b = self function_cc2f075(localclientnum);

              if(isDefined(var_a4250c2b) && item_inventory_util::function_4bd83c04(self.var_9b882d22) && self item_inventory::has_attachments(localclientnum, var_a4250c2b) && !is_true(level.var_8c46cf7a)) {
                var_77055f15 |= 512;
              }

              if(sessionmodeiszombiesgame() && self function_22a3abde(localclientnum)) {
                var_77055f15 = 131072;
              }
            }
          }
        } else if(itementry.itemtype == #"armor") {
          if(!function_87e71bc0(localclientnum, itementry)) {
            var_77055f15 = 4;
          }
        } else if(sessionmodeiszombiesgame() && (itementry.itemtype === #"equipment" || itementry.itemtype === #"tactical")) {
          if(!function_87e71bc0(localclientnum, itementry)) {
            var_77055f15 = 4;
          }

          if(itementry.itemtype === #"tactical" && isDefined(level.var_75653eb2)) {
            if(![[level.var_75653eb2]](localclientnum, itementry)) {
              var_77055f15 = 131072;
            }
          }
        }
      } else if(itementry.itemtype == #"weapon") {
        var_77055f15 = 2;
        var_a4250c2b = self function_cc2f075(localclientnum);

        if(isDefined(var_a4250c2b) && item_inventory_util::function_4bd83c04(self.var_9b882d22) && self item_inventory::has_attachments(localclientnum, var_a4250c2b) && !is_true(level.var_8c46cf7a)) {
          var_77055f15 |= 512;
        }

        if(isDefined(level.var_69fa4969)) {
          if(![[level.var_69fa4969]](localclientnum, itementry)) {
            var_77055f15 = 8192;

            if(isDefined(itementry.weapon.name) && function_3574b1fa(itementry.weapon.name)) {
              var_77055f15 = 32768;
            }
          }
        }

        if(sessionmodeiszombiesgame() && self function_22a3abde(localclientnum)) {
          var_77055f15 = 131072;
        }
      } else if(itementry.itemtype == #"quest") {
        if(isarray(level.var_3a2ad19b) && isinarray(level.var_3a2ad19b, hash(itementry.name))) {
          basehealth = player_base_health();
          var_5255ad35 = 0;

          if(self hastalent(localclientnum, #"hash_afdcb7f440fc052") || self hastalent(localclientnum, #"hash_afdc67f440fb7d3") || self hastalent(localclientnum, #"hash_afdc57f440fb620")) {
            var_5255ad35 = 100;
          } else if(self hastalent(localclientnum, #"talent_juggernog") || self hastalent(localclientnum, #"hash_afdc97f440fbcec") || self hastalent(localclientnum, #"hash_afdcc7f440fc205")) {
            var_5255ad35 = 50;
          }

          basehealth += var_5255ad35;
          healthratio = renderhealthoverlayhealth(localclientnum, basehealth);

          if(healthratio == 1) {
            var_77055f15 = 524288;
          }
        } else if(itementry.name === #"item_zmquest_tungsten_mq_quest_part_catalyzed") {
          if(!is_true(codegetworlduimodelfield("ZMInventory.Quest3.1.stage"))) {
            var_77055f15 = 1048576;
          }
        } else if(itementry.name === #"item_zmquest_tungsten_mq_quest_part_refuel" && is_true(self.var_a74ce90c)) {
          var_77055f15 = 8192;
        } else if(itementry.name === #"mega_barrel_modkit_blazer_beam_item_t9" || itementry.name === #"mega_barrel_modkit_diffusion_beam_item_t9" || itementry.name === #"mega_barrel_modkit_micro_missile_item_t9") {
          if(isDefined(level.var_282dc0af)) {
            if(![[level.var_282dc0af]](localclientnum, itementry)) {
              var_77055f15 = 262144;
            }
          }
        } else if(itementry.name === #"axe_gun_energetic_shard_item_t9" || itementry.name === #"axe_gun_volatile_crystal_item_t9") {
          if(isDefined(level.var_6614c251)) {
            var_974deb37 = [[level.var_6614c251]](localclientnum, itementry);

            if(var_974deb37 !== 0) {
              var_77055f15 = var_974deb37;
            }
          }
        } else if(itementry.name === #"hash_5e770ca79b0e5aa4") {
          if(codegetuimodelclientfield(self, "ZMInventoryPersonal.Quest4.1.stage") > 0) {
            var_77055f15 = 4;
          }
        }
      } else if(itementry.itemtype == #"survival_upgrade_item") {
        var_a4250c2b = self item_inventory::function_d768ea30(localclientnum);

        if(isDefined(var_a4250c2b) && !self function_22a3abde(localclientnum)) {
          networkid = item_world_util::function_970b8d86(var_a4250c2b);
          weaponitem = item_inventory::function_15d578f4(localclientnum, networkid);
          paplv = self clientfield::get_player_uimodel("pap_current");
          aat_name = aat::get_string(self clientfield::get_to_player("aat_current"));
          dismembermenttype = self clientfield::get_player_uimodel("hud_items.gibDismembermentType");

          switch (itementry.name) {
            case #"aether_tool_item_sr":
              if(isDefined(weaponitem.itementry.rarity)) {
                if(weaponitem.itementry.rarity === #"legendary" || weaponitem.itementry.rarity === #"ultra") {
                  var_77055f15 = 131072;
                }
              }

              break;
            case #"bronze_chalice_item_sr":
              if(isint(paplv) && paplv >= 1) {
                var_77055f15 = 131072;
              }

              if(isDefined(level.var_3fd97ca3) && isDefined(weaponitem.itementry.name) && isinarray(level.var_3fd97ca3, hash(weaponitem.itementry.name))) {
                var_77055f15 = 131072;
              }

              break;
            case #"silver_chalice_item_sr":
              if(isint(paplv) && paplv >= 2) {
                var_77055f15 = 131072;
              }

              if(isDefined(level.var_3fd97ca3) && isDefined(weaponitem.itementry.name) && isinarray(level.var_3fd97ca3, hash(weaponitem.itementry.name))) {
                var_77055f15 = 131072;
              }

              break;
            case #"gold_chalice_item_sr":
              if(isint(paplv) && paplv >= 3) {
                var_77055f15 = 131072;
              }

              if(isDefined(level.var_3fd97ca3) && isDefined(weaponitem.itementry.name) && isinarray(level.var_3fd97ca3, hash(weaponitem.itementry.name))) {
                var_77055f15 = 131072;
              }

              break;
            case #"brainrot_item_sr":
              if(dismembermenttype != 0 && dismembermenttype != 6 && dismembermenttype != 8 && dismembermenttype != 16) {
                var_77055f15 = 65536;
              }

              if(aat_name === "zmui/zm_ammomod_brainrot") {
                var_77055f15 = 65536;
              }

              if(isDefined(weaponitem.itementry.rarity)) {
                if(weaponitem.itementry.rarity === #"ultra") {
                  var_77055f15 = 65536;
                }
              }

              break;
            case #"cryofreeze_item_sr":
              if(dismembermenttype != 0 && dismembermenttype != 1) {
                var_77055f15 = 65536;
              }

              if(aat_name === "zmui/zm_ammomod_cryofreeze") {
                var_77055f15 = 65536;
              }

              if(isDefined(weaponitem.itementry.rarity)) {
                if(weaponitem.itementry.rarity === #"ultra") {
                  var_77055f15 = 65536;
                }
              }

              break;
            case #"deadwire_item_sr":
              if(dismembermenttype != 0 && dismembermenttype != 4 && dismembermenttype != 14 && dismembermenttype != 15) {
                var_77055f15 = 65536;
              }

              if(aat_name === "zmui/zm_ammomod_deadwire") {
                var_77055f15 = 65536;
              }

              if(isDefined(weaponitem.itementry.rarity)) {
                if(weaponitem.itementry.rarity === #"ultra") {
                  var_77055f15 = 65536;
                }
              }

              break;
            case #"napalmburst_item_sr":
              if(dismembermenttype != 0 && dismembermenttype != 3 && dismembermenttype != 10 && dismembermenttype != 12) {
                var_77055f15 = 65536;
              }

              if(aat_name === "zmui/zm_ammomod_napalmburst") {
                var_77055f15 = 65536;
              }

              if(isDefined(weaponitem.itementry.rarity)) {
                if(weaponitem.itementry.rarity === #"ultra") {
                  var_77055f15 = 65536;
                }
              }

              break;
            case #"shatterblast_item_sr":
              if(dismembermenttype != 0 && dismembermenttype != 7 && dismembermenttype != 9) {
                var_77055f15 = 65536;
              }

              if(aat_name === "zmui/zm_ammomod_shatterblast") {
                var_77055f15 = 65536;
              }

              if(isDefined(weaponitem.itementry.rarity)) {
                if(weaponitem.itementry.rarity === #"ultra") {
                  var_77055f15 = 65536;
                }
              }

              break;
          }
        } else {
          var_77055f15 = 131072;
        }
      } else {
        var_fa3df96 = self function_c76c61d6(localclientnum, itementry);

        if(isDefined(var_fa3df96)) {
          var_77055f15 = 2;

          if(itementry.itemtype == #"armor") {
            if(!function_87e71bc0(localclientnum, itementry)) {
              var_77055f15 = 2048;
            }
          } else if(itementry.itemtype == #"attachment") {
            var_fa3df96 = undefined;

            if(function_87e71bc0(localclientnum, itementry)) {
              var_77055f15 |= 32;
            }
          }
        } else if(!function_87e71bc0(localclientnum, itementry)) {
          if(itementry.itemtype == #"resource" && item_world_util::function_41f06d9d(itementry)) {
            var_77055f15 = 128;
          } else {
            var_77055f15 = 4;
          }

          if(itementry.itemtype == #"scorestreak" || itementry.itemtype == #"health" || item_inventory_util::function_1507e6f0(itementry) || item_world_util::function_a57773a4(itementry)) {
            var_77055f15 |= 1024;
          }

          if(itementry.itemtype == #"survival_ammo") {
            var_77055f15 = 64;
          }

          if(itementry.itemtype == #"survival_armor_shard") {
            maxarmor = self function_a07288ec();

            if(maxarmor === 0) {
              var_77055f15 = 4096;
            } else {
              var_77055f15 = 2048;
            }
          }

          if(itementry.name === #"self_revive_sr_item") {
            var_77055f15 = 8192;
          }
        } else if(itementry.itemtype == #"scorestreak" || itementry.itemtype == #"health" || item_inventory_util::function_1507e6f0(itementry) || item_world_util::function_a57773a4(itementry)) {
          if(function_87e71bc0(localclientnum, itementry)) {
            var_77055f15 |= 256;
          }
        }
      }

      objstate = 0;

      if(isDefined(self.var_9b882d22.isfar) && self.var_9b882d22.isfar) {
        objstate = 1;
      }

      pickupicon = isDefined(itementry.pickupicon) ? itementry.pickupicon : is_true(level.var_abaea458[self.var_9b882d22.networkid]) ? #"" : itementry.icon;

      if(self.var_54d9f4a6) {
        var_77055f15 = 16;
      }

      setuimodelvalue(level.var_7e2f5883[localclientnum], isDefined(var_fa3df96) ? var_fa3df96 : -1);
      setuimodelvalue(level.var_ce95aace[localclientnum], var_77055f15);
      setuimodelvalue(level.var_437da950[localclientnum], isDefined(itementry.rarity) ? itementry.rarity : "");
      itemcount = isDefined(self.var_9b882d22.count) ? self.var_9b882d22.count : 1;

      if(itemcount > 1) {
        setuimodelvalue(level.pickupcount[localclientnum], " x" + itemcount);
      } else {
        setuimodelvalue(level.pickupcount[localclientnum], "");
      }

      var_13c39926 = #"";

      if(isDefined(itementry.itemtype)) {
        if(!ishash(itementry.itemtype)) {
          var_13c39926 = hash(itementry.itemtype);
        } else {
          var_13c39926 = itementry.itemtype;
        }
      }

      setuimodelvalue(level.var_d2215e8f[localclientnum], var_13c39926);

      if(getuimodelvalue(level.var_d42ffee1[localclientnum]) !== 10) {
        if(isDefined(level.var_19cf0be9[localclientnum]) && isDefined(getuimodelvalue(level.var_19cf0be9[localclientnum]))) {
          setuimodelvalue(level.var_19cf0be9[localclientnum], isDefined(pickupicon) ? pickupicon : #"blacktransparent");
        }
      }

      if(self.var_9b882d22.var_5d97fed1) {
        function_b21002cb(localclientnum, level.var_383edf80, self.var_9b882d22, objstate);
        function_c3f5f99b(localclientnum, level.var_d9beffb9);
      } else if(self item_world_util::can_pick_up(self.var_9b882d22)) {
        hintstring = self function_2fc74639();
        var_d1fce876 = #"";

        if(isDefined(itementry.hintstring)) {
          var_d1fce876 = itementry.hintstring;
        } else if(isDefined(itementry.weapon)) {
          var_d1fce876 = itementry.weapon.displayname;
        } else {
          var_d1fce876 = isDefined(itementry.hintstring) ? itementry.hintstring : #"";
        }

        if(var_d1fce876 == hintstring) {
          function_b21002cb(localclientnum, level.var_d9beffb9, self.var_9b882d22, objstate);
          function_c3f5f99b(localclientnum, level.var_383edf80);
        } else {
          if(!is_true(self.var_9b882d22.isclose)) {
            function_b21002cb(localclientnum, level.var_d9beffb9, self.var_9b882d22, objstate);
          } else {
            function_c3f5f99b(localclientnum, level.var_d9beffb9, self.var_9b882d22);
          }

          function_c3f5f99b(localclientnum, level.var_383edf80, self.var_9b882d22);
        }
      }
    } else {
      if(var_1f50aeea) {
        setuimodelvalue(level.var_ce95aace[localclientnum], 16384);
      }

      if(getuimodelvalue(level.var_d42ffee1[localclientnum]) !== 10) {
        setuimodelvalue(level.var_19cf0be9[localclientnum], #"blacktransparent");
      }

      function_c3f5f99b(localclientnum, level.var_d9beffb9);
      function_c3f5f99b(localclientnum, level.var_383edf80);
    }

    if(self function_34418003(localclientnum, eyepos, angles)) {
      self function_7c84312d(localclientnum, eyepos, angles);
    }
  }
}

function private function_22a3abde(localclientnum) {
  var_a4250c2b = self item_inventory::function_d768ea30(localclientnum);

  if(isDefined(var_a4250c2b)) {
    networkid = item_world_util::function_970b8d86(var_a4250c2b);
    weaponitem = item_inventory::function_15d578f4(localclientnum, networkid);

    if(isDefined(weaponitem.itementry.killstreak) && weaponitem.itementry.killstreak != "") {
      return true;
    }
  }

  return false;
}

function private function_94db1536(localclientnum, origin, angles, maxdist = undefined) {
  assert(isPlayer(self));
  clientdata = function_a7e98a1a(localclientnum);
  forward = vectorNormalize(anglesToForward(angles));

  if(!isDefined(maxdist)) {
    maxdist = util::function_16fb0a3b();
  }

  var_f4b807cb = function_2e3efdda(origin, forward, 128, maxdist, 0);
  var_4bd72bfe = function_ab88dbd2(localclientnum, #"warzoneprioritypickups");
  var_9b882d22 = item_world_util::function_6061a15(var_f4b807cb, maxdist, origin, angles, forward, var_4bd72bfe, 1);
  return var_9b882d22;
}

function private function_c5b6693a() {
  item = spawnStruct();
  item.amount = 0;
  item.count = 0;
  item.id = 32767;
  item.networkid = 32767;
  item.itementry = undefined;
  item.var_627c698b = undefined;
  return item;
}

function private function_7c84312d(localclientnum, origin, angles) {
  assert(isPlayer(self));
  clientdata = function_a7e98a1a(angles);

  while(is_true(clientdata.var_a4ad122e)) {
    waitframe(1);
  }

  if(!isPlayer(self)) {
    return;
  }

  if(isDefined(self.var_9b882d22)) {
    var_433d429 = 14;
    groupitems = function_2e3efdda(self.var_9b882d22.origin, undefined, 128, var_433d429, undefined, 1);
    groupitems = self function_43d3ebe1(groupitems);

    if(!isDefined(self)) {
      return;
    }

    arrayremovevalue(groupitems, undefined, 0);
    clientdata.groupitems = function_83e328e1(clientdata.groupitems, groupitems);
  } else {
    clientdata.groupitems = [];
  }

  self function_9116bb0e(angles);
}

function private function_83e328e1(var_78ddf4e2, newitems) {
  if(!isDefined(var_78ddf4e2)) {
    return newitems;
  }

  items = [];
  emptycount = 0;
  newcount = 0;
  var_21198c86 = [];

  foreach(newitem in newitems) {
    if(!isDefined(newitem)) {
      continue;
    }

    var_f613370d = newitem;

    if(isstruct(var_f613370d) && item_world_util::function_2c7fc531(var_f613370d.networkid)) {
      var_f613370d = function_b1702735(var_f613370d.networkid);
    }

    if(self item_world_util::can_pick_up(var_f613370d)) {
      var_21198c86[var_21198c86.size] = var_f613370d;
    }
  }

  foreach(var_319b917b in var_78ddf4e2) {
    var_f59eabca = var_319b917b;

    if(isstruct(var_f59eabca) && item_world_util::function_2c7fc531(var_f59eabca.networkid)) {
      var_f59eabca = function_b1702735(var_f59eabca.networkid);
    }

    if(!isDefined(var_f59eabca) || !self item_world_util::can_pick_up(var_f59eabca)) {
      emptycount++;
      items[items.size] = function_c5b6693a();
      continue;
    }

    foreach(newitem in var_21198c86) {
      if(newitem.networkid == var_f59eabca.networkid) {
        newcount++;
        items[items.size] = newitem;
      }
    }
  }

  if(var_21198c86.size == newcount && var_78ddf4e2.size == newcount + emptycount) {
    return items;
  }

  return newitems;
}

function private function_1b42632a(localclientnum, clientdata, var_2ccf7a1c) {
  var_f0a9e97d = undefined;
  var_e7349b30 = undefined;

  foreach(var_7d6cdf6f, serverinfo in clientdata.var_ffc1c0e1) {
    if(serverinfo.var_2ccf7a1c == var_2ccf7a1c) {
      var_f0a9e97d = var_7d6cdf6f;
      var_e7349b30 = serverinfo;
      break;
    }
  }

  if(isDefined(var_f0a9e97d)) {
    clientdata.var_ffc1c0e1[var_f0a9e97d] = undefined;
    model = function_61f5d33a(localclientnum, clientdata, var_f0a9e97d);

    if(isDefined(model)) {
      function_a4886b1e(localclientnum, var_f0a9e97d, model);
    }
  }

  var_cd3b74d6 = undefined;
  var_e7349b30 = undefined;

  foreach(vehicleentnum, serverinfo in clientdata.var_baf65690) {
    if(serverinfo.var_2ccf7a1c == var_2ccf7a1c) {
      var_cd3b74d6 = vehicleentnum;
      var_e7349b30 = serverinfo;
      break;
    }
  }

  if(isDefined(var_cd3b74d6)) {
    clientdata.var_baf65690[var_cd3b74d6] = undefined;
    vehicle = getentbynum(localclientnum, var_cd3b74d6);

    if(isDefined(vehicle)) {
      function_3bd99d2f(localclientnum, clientdata, vehicle, 1);
    }
  }
}

function function_347698a5(localclientnum, networkid, var_2ccf7a1c) {
  clientdata = function_a7e98a1a(localclientnum);
  function_1b42632a(localclientnum, clientdata, var_2ccf7a1c);
  endtime = getservertime(localclientnum, 1) + 60000;
  clientdata.var_ffc1c0e1[networkid] = {
    #servertime: endtime, #var_2ccf7a1c: var_2ccf7a1c
  };
  model = function_61f5d33a(localclientnum, clientdata, networkid);

  if(isDefined(model)) {
    function_a4886b1e(localclientnum, networkid, model);
  }
}

function function_d2f95c1a(localclientnum, vehicleentnum, var_2ccf7a1c) {
  clientdata = function_a7e98a1a(localclientnum);
  function_1b42632a(localclientnum, clientdata, var_2ccf7a1c);
  endtime = getservertime(localclientnum, 1) + 60000;
  clientdata.var_baf65690[vehicleentnum] = {
    #servertime: endtime, #var_2ccf7a1c: var_2ccf7a1c
  };
  vehicle = getentbynum(localclientnum, vehicleentnum);
  function_d223645e(localclientnum, vehicle);
}

function function_a7e98a1a(localclientnum) {
  return level.var_d342a3fd[localclientnum];
}

function function_963d3f6e() {
  return getgametypesetting(#"hash_47dd11084763c671");
}

function function_73436347(itemgroup, networkid) {
  assert(isarray(itemgroup));
  assert(isint(networkid));

  for(index = 0; index < itemgroup.size; index++) {
    item = itemgroup[index];

    if(isDefined(item) && item.networkid === networkid) {
      return index;
    }
  }

  return undefined;
}

function function_d223645e(localclientnum, vehicle) {
  assert(isDefined(vehicle));

  if(!isDefined(vehicle) || !isvehicleoccupied(localclientnum, vehicle)) {
    return;
  }

  clientdata = function_a7e98a1a(localclientnum);
  function_3bd99d2f(localclientnum, clientdata, vehicle);
}

function function_a4886b1e(localclientnum, networkid, model) {
  assert(isDefined(model));

  if(!isDefined(model)) {
    return;
  }

  draworigin = function_8cf40a8c(localclientnum);
  maxdist = getdvarfloat(#"hash_2cd1a08f81049564", function_963d3f6e());
  clientdata = function_a7e98a1a(localclientnum);

  if(is_true(model.var_5d97fed1) || item_world_util::function_83c20f83(model)) {
    stash = function_c17fe536(localclientnum, clientdata, networkid);
    function_78bf134c(localclientnum, clientdata, networkid, stash);
    return;
  }

  if(distancesquared(draworigin, model.origin) <= sqr(maxdist)) {
    itementry = undefined;

    if(isDefined(networkid)) {
      if(item_world_util::function_2c7fc531(networkid)) {
        itementry = function_b1702735(networkid).itementry;
      } else if(item_world_util::function_da09de95(networkid)) {
        if(isDefined(level.item_spawn_drops[networkid])) {
          itementry = level.item_spawn_drops[networkid].itementry;
        }
      }
    }

    function_78bf134c(localclientnum, clientdata, networkid, model, itementry);
  }
}

function play_spawn_fx(localclientnum, networkid) {
  if(!isDefined(networkid)) {
    return;
  }

  item = undefined;

  if(item_world_util::function_2c7fc531(networkid)) {
    item = function_b1702735(networkid);
  } else if(item_world_util::function_da09de95(networkid)) {
    if(isDefined(level.item_spawn_drops[networkid])) {
      item = level.item_spawn_drops[networkid];
    }
  }

  if(!isDefined(item) || !isDefined(item.itementry) || !isDefined(item.itementry.worldspawnfx)) {
    return;
  }

  itementry = item.itementry;
  originoffset = function_7571fda9(item);
  angles = function_118d052e(item);
  forward = anglesToForward(angles);
  up = anglestoup(angles);
  playFX(localclientnum, itementry.worldspawnfx, item.origin + originoffset, forward, up);
}

function play_pickup_fx(localclientnum, item) {
  if(!isDefined(item) || !isDefined(item.itementry) || !isDefined(item.itementry.var_37cd55af)) {
    return;
  }

  itementry = item.itementry;
  originoffset = function_7571fda9(item);
  angles = function_118d052e(item);
  forward = anglesToForward(angles);
  up = anglestoup(angles);
  playFX(localclientnum, itementry.var_37cd55af, item.origin + originoffset, forward, up);
}

function function_7571fda9(item) {
  if(!isDefined(item) || !isDefined(item.itementry)) {
    return (0, 0, 0);
  }

  itementry = item.itementry;
  originoffset = (isDefined(itementry.modeloffsetx) ? itementry.modeloffsetx : 0, isDefined(itementry.modeloffsety) ? itementry.modeloffsety : 0, isDefined(itementry.modeloffsetz) ? itementry.modeloffsetz : 0);
  originoffset = rotatepoint(originoffset * -1, item.angles);
  return originoffset;
}

function function_118d052e(item) {
  if(!isDefined(item)) {
    return (0, 0, 0);
  }

  itementry = item.itementry;

  if(!isDefined(item.itementry)) {
    return item.angles;
  }

  angles = combineangles(item.angles, (isDefined(itementry.fxangleoffsetx) ? itementry.fxangleoffsetx : 0, isDefined(itementry.fxangleoffsety) ? itementry.fxangleoffsety : 0, isDefined(itementry.fxangleoffsetz) ? itementry.fxangleoffsetz : 0));
  return angles;
}

function function_28b42f1c(localclientnum, networkid) {
  if(item_world_util::function_d9648161(networkid)) {
    if(item_world_util::function_2c7fc531(networkid)) {
      return networkid;
    } else if(item_world_util::function_da09de95(networkid)) {
      if(isDefined(level.item_spawn_drops[networkid])) {
        return level.item_spawn_drops[networkid].id;
      }
    } else if(!item_inventory::function_7d5553ac()) {
      return item_inventory::function_c48cd17f(localclientnum, networkid);
    }
  }

  return 32767;
}

function get_item_name(item) {
  if(isDefined(item.displayname)) {
    return item.displayname;
  }

  if(isDefined(item.weapon)) {
    if(item.weapon.displayname != #"") {
      return item.weapon.displayname;
    }
  }

  return isDefined(item.displayname) ? item.displayname : #"";
}

function function_6fe428b3(item) {
  if(isDefined(item.pickupicon)) {
    return item.pickupicon;
  }

  return isDefined(item.icon) ? item.icon : #"";
}

function function_c59d8d2b(item) {
  if(isDefined(item.var_e9898330) && item.var_e9898330 != "") {
    return item.var_e9898330;
  }

  if(isDefined(item.weapon.var_e9898330) && item.weapon.var_e9898330 != "") {
    return item.weapon.var_e9898330;
  }

  return undefined;
}

function function_2e3efdda(origin, dir, maxitems, maxdistance, dot, var_653b55e5 = 0) {
  var_f4b807cb = function_abaeb170(origin, dir, maxitems, maxdistance, dot, 1, -2147483647);
  var_6665e24 = arraysortclosest(level.item_spawn_drops, origin, maxitems, 0, maxdistance);
  var_f4b807cb = arraycombine(var_f4b807cb, var_6665e24, 1, 0);
  var_f4b807cb = arraysortclosest(var_f4b807cb, origin, maxitems, 0, maxdistance);

  if(var_653b55e5) {
    stashitems = [];

    for(index = 0; index < var_f4b807cb.size; index++) {
      if(item_world_util::function_83c20f83(var_f4b807cb[index])) {
        stashitems[stashitems.size] = var_f4b807cb[index];
      }
    }

    var_f4b807cb = stashitems;
  }

  return var_f4b807cb;
}

function hide_item(localclientnum, networkid) {
  if(item_world_util::function_2c7fc531(networkid)) {
    if(function_54ca5536(networkid, getservertime(0, 1)) == 0) {
      return;
    }
  }

  clientdata = function_a7e98a1a(localclientnum);

  if(isDefined(clientdata)) {
    if(isDefined(clientdata.modellist[networkid])) {
      clientdata.modellist[networkid] hide();
      clientdata.modellist[networkid * -1] = clientdata.modellist[networkid];
      function_2990e5f(localclientnum, clientdata.modellist[networkid]);
      arrayremoveindex(clientdata.modellist, networkid, 1);
      function_b032ccd(localclientnum, clientdata.modellist);
    }

    if(isDefined(clientdata.var_89e328b4) && isDefined(clientdata.var_89e328b4[networkid])) {
      clientdata.var_89e328b4[networkid] hide();
      clientdata.var_89e328b4[networkid * -1] = clientdata.var_89e328b4[networkid];
      function_2990e5f(localclientnum, clientdata.var_89e328b4[networkid]);
      arrayremoveindex(clientdata.var_89e328b4, networkid, 1);
      function_b032ccd(localclientnum, clientdata.modellist);
    }

    if(isarray(clientdata.groupitems)) {
      foreach(item in clientdata.groupitems) {
        if(isDefined(item) && item.networkid === networkid) {
          if(isstruct(item)) {
            item.hidetime = gettime();
          }

          break;
        }
      }
    }
  }
}

function show_item(localclientnum, networkid, showitem) {
  item = undefined;

  if(item_world_util::function_2c7fc531(networkid)) {
    function_54ca5536(networkid, showitem ? 0 : -1);
    player = function_5c10bd79(localclientnum);
    item = function_b1702735(networkid);
    var_6369afab = function_963d3f6e();

    if(!isDefined(item.origin)) {
      return;
    }

    if(isPlayer(player) && distance2dsquared(item.origin, player.origin) <= sqr(var_6369afab)) {
      player.var_506495f9 = 1;
    }
  } else {
    item = level.item_spawn_drops[networkid];
  }

  clientdata = function_a7e98a1a(localclientnum);

  if(isDefined(clientdata) && isDefined(item)) {
    if(isDefined(clientdata.modellist[networkid])) {
      clientdata.modellist[networkid] show();
      function_78bf134c(localclientnum, clientdata, networkid, clientdata.modellist[networkid], item.itementry);
      function_84964a9e(localclientnum, item.itementry, clientdata.modellist[networkid], networkid);
    }

    if(isDefined(clientdata.var_89e328b4) && isDefined(clientdata.var_89e328b4[networkid])) {
      clientdata.var_89e328b4[networkid] show();
      function_78bf134c(localclientnum, clientdata, networkid, clientdata.var_89e328b4[networkid], item.itementry);
      function_84964a9e(localclientnum, item.itementry, clientdata.var_89e328b4[networkid], networkid);
    }
  }
}

function function_b78a9820(localclientnum) {
  clientdata = function_a7e98a1a(localclientnum);

  if(isDefined(clientdata) && isstruct(clientdata)) {
    clientdata.var_ff9e7e43 = 1;
  }
}

function function_1b11e73c() {
  level flag::wait_till(#"item_world_initialized");
}

function function_9b71de90(localclientnum) {
  model = function_425ed700(localclientnum);

  if(isDefined(model) && isDefined(model.id)) {
    return model;
  }
}