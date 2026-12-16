/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1db6039ab3e9e5ac.gsc
**********************************************/

#using scripts\common\devgui;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\weapon;
#using scripts\mp\utility\inventory_utility;

#namespace namespace_fc2681562de9e9ac;

function function_4c5431bad95a680b() {
  level.var_953912b81fc6bf6c = weapon::buildweapon("rex_ar_mike4_mp");
  function_47d3a0b6f193042d();
  thread function_dbc714f6d000324d();
}

function function_47d3a0b6f193042d() {
  devgui::add_devgui_command("<dev string:x24>", "<dev string:x4b>", 0);
  devgui::add_devgui_command("<dev string:xae>", "<dev string:xd8>", 1);
  devgui::add_devgui_command("<dev string:x13b>", "<dev string:x161>", 2);
  devgui::add_devgui_command("<dev string:x1c4>", "<dev string:x1ed>", 3);
  devgui::add_devgui_command("<dev string:x250>", "<dev string:x276>", 4);
}

function function_dbc714f6d000324d() {
  level endon(#"game_ended");

  while(true) {
    if(getdvarint(@ "hash_cf4b35b993af73ed", 0) != 0) {
      function_456f1730e211cd81();
    }

    waitframe();
  }
}

function function_456f1730e211cd81() {
  weapon = function_7a0540ae90c14b6f();
  archetype = function_d5870d7bd6f2c7da();

  if(weapon::getweaponname(weapon) == "rex_ar_mike4_mp") {
    attachments = function_ddb9a355227816de(weapon, archetype);
  }

  function_37618f81e6a7524b(attachments);
  setDvar(@ "hash_cf4b35b993af73ed", 0);

  iprintlnbold("<dev string:x2d9>" + archetype + "<dev string:x2e7>");
}

function function_5bcbf561c88d8341(archetype, apex) {
  switch (archetype) {
    case #"hash_a140edb8b517af03":
      if(apex) {
        receiver = undefined;
        frontpiece = undefined;
        backpiece = ["rex_stock_lgt_mike4", "rex_stockno_mike4", "rex_stock_tac_mike4"];
        magazine = undefined;
        reargrip = ["rex_pgrip_ske_mike4"];
        scope = ["rex_minireddot01", "rex_minireddot02", "rex_minireddot03", "rex_minireddot04", "rex_reflex01", "rex_reflex02", "rex_reflex04", "rex_holo01"];
        muzzle = ["rex_sil_lgt_a", "rex_breach_a", "rex_flash_a"];
        underbarrel = undefined;
        extra = ["rex_laserhip_lrg03", "rex_laserhip_lrg04", "rex_lasercant_lrg05"];
        modifier = ["rex_ammo_5x28_hp", "rex_ammo_5x28_fr", "rex_ammo_5x28_op"];
        trigger = ["rex_grip_vert", "rex_grip_vert_short"];
      } else {
        receiver = undefined;
        frontpiece = ["rex_bar_lgtsht_mike4", "rex_bar_lgt_mike4"];
        backpiece = ["rex_stock_lgt_mike4", "rex_stockno_mike4", "rex_stock_tac_mike4"];
        magazine = ["rex_xmag_mike4"];
        reargrip = ["rex_pgrip_ske_mike4"];
        scope = ["rex_minireddot01", "rex_minireddot02", "rex_minireddot03", "rex_minireddot04", "rex_reflex01", "rex_reflex02", "rex_reflex03", "rex_reflex04", "rex_holo01"];
        muzzle = ["rex_sil_lgt_a", "rex_breach_a", "rex_flash_a"];
        underbarrel = undefined;
        extra = ["rex_laserhip_lrg03", "rex_laserhip_lrg04", "rex_lasercant_lrg05"];
        modifier = ["rex_ammo_556n_fr", "rex_ammo_556n_hp", "rex_ammo_556n_hv", "rex_ammo_556n_op"];
        trigger = ["rex_grip_vert", "rex_grip_vert_short"];
      }

      break;
    case #"hash_b9f74b8e3b05037d":
      if(apex) {
        receiver = undefined;
        frontpiece = undefined;
        backpiece = ["rex_stock_lgt_mike4", "rex_stock_ass_mike4", "rex_stock_tac_mike4", "rex_stock_hvy_mike4"];
        magazine = undefined;
        reargrip = ["rex_pgrip_ske_mike4", "rex_pgrip_ass_mike4"];
        scope = ["rex_minireddot01", "rex_minireddot02", "rex_minireddot03", "rex_minireddot04", "rex_reflex01", "rex_reflex02", "rex_reflex04", "rex_holo01", "rex_holo02", "rex_holo03"];
        muzzle = ["rex_comp_vert_a", "rex_comp_hoz_a", "rex_comp_bal_a", "rex_sil_lgt_a", "rex_sil_tac_a"];
        underbarrel = undefined;
        extra = ["rex_laserads_lrg01", "rex_laserads_lrg02", "rex_lasercant_lrg05"];
        modifier = ["rex_ammo_5x28_hp", "rex_ammo_5x28_fr", "rex_ammo_5x28_op"];
        trigger = ["rex_grip_ang", "rex_grip_ang_short", "rex_grip_vert", "rex_grip_vert_short", "rex_grip_bipod01"];
      } else {
        receiver = undefined;
        frontpiece = ["rex_bar_hvysht_mike4", "rex_bar_lgt_mike4", "rex_bar_hvy_mike4"];
        backpiece = ["rex_stock_lgt_mike4", "rex_stock_ass_mike4", "rex_stock_tac_mike4", "rex_stock_hvy_mike4"];
        magazine = ["rex_xmag_mike4"];
        reargrip = ["rex_pgrip_ske_mike4", "rex_pgrip_ass_mike4"];
        scope = ["rex_minireddot01", "rex_minireddot02", "rex_minireddot03", "rex_minireddot04", "rex_reflex01", "rex_reflex02", "rex_reflex03", "rex_reflex04", "rex_holo01", "rex_holo02", "rex_holo03", "rex_holo04", "rex_fourx01", "rex_fourx02", "rex_fourx_hybcant01", "rex_fourx_hybflip01"];
        muzzle = ["rex_comp_vert_a", "rex_comp_hoz_a", "rex_comp_bal_a", "rex_sil_lgt_a", "rex_sil_tac_a"];
        underbarrel = undefined;
        extra = ["rex_laserads_lrg01", "rex_laserads_lrg02", "rex_laserhip_lrg03", "rex_lasercant_lrg05"];
        modifier = ["rex_ammo_556n_fr", "rex_ammo_556n_hp", "rex_ammo_556n_hv", "rex_ammo_556n_op"];
        trigger = ["rex_grip_ang", "rex_grip_ang_short", "rex_grip_vert", "rex_grip_vert_short", "rex_grip_bipod01", "rex_ub_gl_std"];
      }

      break;
    case #"hash_7da1ec39ef45a5b3":
      receiver = undefined;
      frontpiece = ["rex_bar_hvy_mike4", "rex_bar_lng_mike4"];
      backpiece = ["rex_stock_ass_mike4", "rex_stock_hvy_mike4"];
      magazine = undefined;
      reargrip = ["rex_pgrip_ass_mike4", "rex_pgrip_snp_mike4"];
      scope = undefined;
      muzzle = ["rex_comp_vert_a", "rex_comp_hoz_a", "rex_sil_hvy_a", "rex_sil_tac_a"];
      underbarrel = undefined;
      extra = ["rex_laserads_lrg01", "rex_laserads_lrg02"];
      modifier = ["rex_ammo_556n_ap", "rex_ammo_556n_hp", "rex_ammo_556n_op"];
      trigger = ["rex_grip_ang", "rex_grip_ang_short", "rex_grip_bipod01", "rex_bipod01"];
      break;
    case #"hash_3d5f49f17b95335c":
      if(apex) {
        receiver = undefined;
        frontpiece = undefined;
        backpiece = ["rex_stock_lgt_mike4", "rex_stock_ass_mike4", "rex_stock_tac_mike4", "rex_stockno_mike4"];
        magazine = undefined;
        reargrip = ["rex_pgrip_ske_mike4", "rex_pgrip_ass_mike4"];
        scope = ["rex_minireddot01", "rex_minireddot02", "rex_minireddot03", "rex_minireddot04", "rex_reflex01", "rex_reflex02", "rex_reflex04", "rex_holo01", "rex_holo02", "rex_holo03"];
        muzzle = undefined;
        underbarrel = undefined;
        extra = undefined;
        modifier = undefined;
        trigger = ["rex_grip_ang", "rex_grip_ang_short", "rex_grip_vert", "rex_grip_vert_short"];
      } else {
        receiver = undefined;
        frontpiece = ["rex_bar_hvysht_mike4", "rex_bar_lgt_mike4", "rex_bar_hvy_mike4", "rex_bar_lng_mike4"];
        backpiece = ["rex_stock_lgt_mike4", "rex_stock_ass_mike4", "rex_stock_tac_mike4", "rex_stock_hvy_mike4"];
        magazine = undefined;
        reargrip = ["rex_pgrip_ske_mike4", "rex_pgrip_ass_mike4", "rex_pgrip_snp_mike4"];
        scope = ["rex_minireddot01", "rex_minireddot02", "rex_minireddot03", "rex_minireddot04", "rex_reflex01", "rex_reflex02", "rex_reflex03", "rex_reflex04", "rex_holo01", "rex_holo02", "rex_holo03", "rex_holo04", "rex_fourx01", "rex_fourx02", "rex_fourx_hybcant01", "rex_fourx_hybflip01"];
        muzzle = undefined;
        underbarrel = undefined;
        extra = undefined;
        modifier = undefined;
        trigger = ["rex_grip_ang", "rex_grip_ang_short", "rex_grip_vert", "rex_grip_vert_short", "rex_grip_bipod01"];
      }

      break;
    case #"hash_ee5a421e18a58c0f":
      if(apex) {
        receiver = undefined;
        frontpiece = undefined;
        backpiece = ["rex_stock_lgt_mike4", "rex_stockno_mike4", "rex_stock_ass_mike4", "rex_stock_tac_mike4", "rex_stock_hvy_mike4"];
        magazine = undefined;
        reargrip = ["rex_pgrip_ske_mike4", "rex_pgrip_ass_mike4"];
        scope = ["rex_minireddot01", "rex_minireddot02", "rex_minireddot03", "rex_minireddot04", "rex_reflex01", "rex_reflex02", "rex_reflex04", "rex_holo01", "rex_holo02", "rex_holo03"];
        muzzle = ["rex_comp_vert_a", "rex_comp_hoz_a", "rex_comp_bal_a", "rex_sil_lgt_a", "rex_sil_tac_a", "rex_breach_a", "rex_flash_a"];
        underbarrel = undefined;
        extra = ["rex_laserads_lrg01", "rex_laserads_lrg02", "rex_laserhip_lrg03", "rex_laserhip_lrg04", "rex_lasercant_lrg05"];
        modifier = ["rex_ammo_5x28_hp", "rex_ammo_5x28_fr", "rex_ammo_5x28_op", "rex_ammo_5x28_ap"];
        trigger = ["rex_grip_ang", "rex_grip_ang_short", "rex_grip_vert", "rex_grip_vert_short"];
      } else {
        receiver = undefined;
        frontpiece = ["rex_bar_hvysht_mike4", "rex_bar_lgtsht_mike4", "rex_bar_lgt_mike4", "rex_bar_hvy_mike4"];
        backpiece = ["rex_stock_lgt_mike4", "rex_stock_ass_mike4", "rex_stock_tac_mike4", "rex_stock_hvy_mike4"];
        magazine = undefined;
        reargrip = ["rex_pgrip_ske_mike4", "rex_pgrip_ass_mike4"];
        scope = ["rex_minireddot01", "rex_minireddot02", "rex_minireddot03", "rex_minireddot04", "rex_reflex01", "rex_reflex02", "rex_reflex03", "rex_reflex04", "rex_holo01", "rex_holo02", "rex_holo03", "rex_holo04", "rex_fourx01", "rex_fourx02", "rex_fourx_hybcant01", "rex_fourx_hybflip01"];
        muzzle = ["rex_comp_vert_a", "rex_comp_hoz_a", "rex_comp_bal_a", "rex_sil_lgt_a", "rex_sil_tac_a", "rex_breach_a", "rex_flash_a"];
        underbarrel = undefined;
        extra = ["rex_laserads_lrg01", "rex_laserads_lrg02", "rex_laserhip_lrg03", "rex_laserhip_lrg04", "rex_lasercant_lrg05"];
        modifier = ["rex_ammo_556n_fr", "rex_ammo_556n_hp", "rex_ammo_556n_hv", "rex_ammo_556n_op", "rex_ammo_556n_ap"];
        trigger = ["rex_grip_ang", "rex_grip_ang_short", "rex_grip_vert", "rex_grip_vert_short", "rex_grip_bipod01", "rex_ub_gl_std"];
      }

      break;
  }

  var_4571f17aa6981675 = [receiver, frontpiece, backpiece, magazine, reargrip, scope, muzzle, underbarrel, extra, modifier, trigger];
  return var_4571f17aa6981675;
}

function function_2516351354870cf4(categoryarray, var_de76598efd76da58) {
  var_90521be3966c3e7b = [];

  for(i = 0; i < var_de76598efd76da58; i++) {
    category = utility::array_random(categoryarray);

    if(var_90521be3966c3e7b.size > 0) {
      var_f4bdba1ca719f170 = 0;

      foreach(array in var_90521be3966c3e7b) {
        if(array[0] == category[0]) {
          var_f4bdba1ca719f170 = 1;
          i--;
          break;
        }
      }

      if(var_f4bdba1ca719f170 == 0) {
        var_90521be3966c3e7b[var_90521be3966c3e7b.size] = category;
      }

      continue;
    }

    var_90521be3966c3e7b[var_90521be3966c3e7b.size] = category;
  }

  return var_90521be3966c3e7b;
}

function function_1b997f5d7a3bda28(attachmentarray) {
  attachment = utility::array_random(attachmentarray);
  return attachment;
}

function function_ddb9a355227816de(weapon, archetype) {
  apex = utility::cointoss();

  if(archetype == "stealth") {
    var_de76598efd76da58 = 4;
  } else if(archetype == "ammo") {
    if(apex) {
      var_de76598efd76da58 = 5;
    } else {
      var_de76598efd76da58 = 4;
    }
  } else if(archetype == "long") {
    if(apex) {
      apex = 0;
    }

    var_de76598efd76da58 = 4;
  } else {
    var_de76598efd76da58 = 5;
  }

  var_4571f17aa6981675 = function_5bcbf561c88d8341(archetype, apex);
  var_90521be3966c3e7b = function_2516351354870cf4(var_4571f17aa6981675, var_de76598efd76da58);
  attachments = [];

  if(apex) {
    attachments[attachments.size] = "rex_rec_mike4_pdw";
  }

  if(archetype == "ammo") {
    if(!apex) {
      magazine = ["rex_xmag_mike4", "rex_drum_mike4"];
      var_90521be3966c3e7b[var_90521be3966c3e7b.size] = magazine;
    }
  } else if(archetype == "long") {
    scope = ["rex_holo01", "rex_holo02", "rex_fourx01", "rex_fourx02", "rex_fourx_hybcant01", "rex_fourx_hybflip01", "rex_arscope01", "rex_arscope_vz01", "rex_arscope_rf01"];
    var_90521be3966c3e7b[var_90521be3966c3e7b.size] = scope;
  } else if(archetype == "stealth") {
    muzzle = ["rex_sil_hvy_a", "rex_sil_tac_a", "rex_sil_lgt_a"];
    var_90521be3966c3e7b[var_90521be3966c3e7b.size] = muzzle;
  }

  foreach(category in var_90521be3966c3e7b) {
    attachment = function_1b997f5d7a3bda28(category);
    attachments[attachments.size] = attachment;
  }

  var_b6d3e3e0a91fe1ac = function_29aa524cb12b07ce(weapon, attachments);
  return var_b6d3e3e0a91fe1ac;
}

function function_29aa524cb12b07ce(weapon, attachments) {
  slots = [];
  var_b6d3e3e0a91fe1ac = [];

  foreach(attachment in attachments) {
    slot = getattachmentslot(weapon, attachment);
    slots[slots.size] = slot;
  }

  foreach(attachment in attachments) {
    slotblocked = 0;
    var_b3f429cd7d865997 = 0;
    slotsblocked = getattachmentslotsblocked(weapon, attachment);

    if(slotsblocked.size > 0) {
      foreach(blockedslot in slotsblocked) {
        if(arraycontains(slots, blockedslot)) {
          slotblocked = 1;
          break;
        }
      }
    }

    if(slotblocked == 0) {
      attachmentsblocked = getattachmentsblocked(weapon, attachment);

      if(attachmentsblocked.size > 0) {
        foreach(blockedattachment in attachmentsblocked) {
          if(arraycontains(attachments, blockedattachment)) {
            var_b3f429cd7d865997 = 1;
            break;
          }
        }
      }
    }

    if(slotblocked == 0 && var_b3f429cd7d865997 == 0) {
      var_b6d3e3e0a91fe1ac[var_b6d3e3e0a91fe1ac.size] = attachment;
    }
  }

  return var_b6d3e3e0a91fe1ac;
}

function function_37618f81e6a7524b(attachments) {
  player = level.players[0];
  var_dc252b6d21fc7619 = getdvarint(@ "hash_995eeacf44b5f5c4", 0);

  if(var_dc252b6d21fc7619 == 0) {
    var_1d57891033f67332 = weapon::buildweapon("rex_ar_mike4_mp", attachments);
  } else {
    iprintlnbold("Failed to build weapon");
    return;
  }

  spawnpos = player function_7833342f583bc2fd();
  player inventory_utility::_giveweapon(var_1d57891033f67332);
  waitframe();
  spawnedweapon = player dropitem(var_1d57891033f67332);
  spawnedweapon.origin = spawnpos + (0, 0, 16);
}

function function_7833342f583bc2fd() {
  playerdirection = anglesToForward(self getplayerangles());
  var_84c652e9ef7a9580 = self getEye();
  var_1520f43c5cdb2c6d = var_84c652e9ef7a9580 + playerdirection * 5000;
  var_2b3f6b130f89caf2 = trace::ray_trace(var_84c652e9ef7a9580, var_1520f43c5cdb2c6d, self);
  aimpos = var_2b3f6b130f89caf2["position"];
  waitframe();
  xoffset = randomintrange(5, 25);

  if(utility::cointoss()) {
    xoffset *= -1;
  }

  yoffset = randomfloatrange(5, 20);

  if(utility::percent_chance(25)) {
    yoffset *= -1;
  }

  var_639794d3fec083a5 = aimpos + (xoffset, yoffset, 15);
  tracestart = var_639794d3fec083a5;
  ground = var_639794d3fec083a5 + (0, 0, -300);
  var_f234ed4ac3a5a0f4 = trace::ray_trace(tracestart, ground, self);
  return var_f234ed4ac3a5a0f4["position"];
}

function function_d5870d7bd6f2c7da() {
  archetype = getdvarint(@ "hash_fbdae313316d5bbf", 0);

  if(archetype == 0) {
    return "close";
  }

  if(archetype == 1) {
    return "balanced";
  }

  if(archetype == 2) {
    return "long";
  }

  if(archetype == 3) {
    return "stealth";
  }

  if(archetype == 4) {
    return "ammo";
  }
}

function function_7a0540ae90c14b6f() {
  weapon = getdvarint(@ "hash_995eeacf44b5f5c4", 0);

  if(weapon == 0) {
    return level.var_953912b81fc6bf6c;
  }
}