/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4f810f8a8598fa95.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\ai\aitypes\shared\zombie\zombie_knockdown.gsc;
#using script_2b51dca51198db31;
#using scripts\common\ai\aitypes\shared\zombie\zombie_emergence_spawning.gsc;
#using scripts\mp\agents\agent_utils.gsc;
#using scripts\mp\common\field_upgrades\field_upgrades.gsc;
#using scripts\mp\equipmentroundscaling.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using script_762e73cd6088bff;
#using script_7b1e082b2533e255;
#using scripts\asm\asm;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\status_effects\effect_slow;
#using scripts\common\status_effects\status_effects;
#using scripts\common\system;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle;
#using scripts\common\vehicle_tracking;
#using scripts\common\weapon;
#using scripts\mp\emp_debuff;
#using scripts\mp\supers;

#namespace namespace_da97700d0cf13002;

function private autoexec __init__system__() {
  system::register(#"frost_blast", undefined, undefined, &init);
}

function init() {
  superbundle = field_upgrades::function_1fcc83f10e7752e5("super_frost_blast");

  if(!isDefined(superbundle)) {
    return;
  }

  val::register("stone_cold_blizzard", 0, 0);
  level._effect["frost_blast_ice_limb"] = loadfxasset("vfx_jup_ob_gameplay_zm_weapons_aat_cryofreeze_lvl1_slow_limb");
  level._effect["frost_blast_aoe"] = loadfxasset("vfx_t10_gameplay_zm_weapons_fld_frost_blast");
  level._effect["frost_blast_cast"] = loadfxasset("vfx_t10_gameplay_zm_weapons_fld_frost_blast_augment_tornado");
  level._effect["frost_blast_ice_slick"] = loadfxasset("vfx_t10_gameplay_zm_weapons_fld_frost_blast_ice_slick");
  level._effect["flash_freeze_shatter_fx"] = loadfxasset("vfx_t10_gameplay_zm_weapons_frost_blast_explo");
  level._effect["frost_blast_base_decal"] = loadfxasset("vfx_t10_gameplay_zm_weapons_fld_frost_blast_base_tornado_decal");
  level._effect["frost_blast_cast_decal"] = loadfxasset("vfx_t10_gameplay_zm_weapons_fld_frost_blast_augment_tornado_decal");
  utility::flag_wait("supers_initialized");
  supers_mp::function_48aaa60b2ce7b8a1("super_frost_blast", &function_b19eabe54255fb62, &function_1c8c53a98d41472f, &function_31022cbbe545eab3, &function_637e85b58add66a3, undefined, &function_b19eabe54255fb62);
  zombie_utils::function_dfae6a5bd222c586(&function_17fdfda41f9aa95a);
  agent_utils::function_168d65b5587f8d40(&function_17fdfda41f9aa95a);
  callback::add(#"on_ai_killed", &on_ai_killed);
  level callback::add(#"player_death", &on_player_killed);

  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::add_devgui_command("<dev string:x3a>", "<dev string:x4b>");
  devgui::add_devgui_command("<dev string:x78>", "<dev string:x8c>");
  devgui::function_77df7fe7dd273e10();

  sweapon = undefined;

  if(isDefined(level.weaponmetadata[%"frost_blast"])) {
    if(!isDefined(level.weaponmetadata[%"frost_blast"].weaponobj)) {
      sweapon = makeweapon(level.weaponmetadata[%"frost_blast"].weapon);
      level.weaponmetadata[%"frost_blast"].weaponobj = sweapon;
    } else {
      sweapon = level.weaponmetadata[%"frost_blast"].weaponobj;
    }
  }

  if(utility::issharedfuncdefined(#"medal", #"register_on_kill_medal_callback", 0) && isDefined(sweapon)) {
    utility::callsharedfunc(#"medal", #"register_on_kill_medal_callback", sweapon.basename, &function_9c37dab83025b0c2);
  }

  level callback::add(#"on_ai_killed_medal", &function_f24ca47ec442468f);

  if(!isDefined(level.var_47624775817a9a98)) {
    content = ["physicscontents_edge", "physicscontents_glass", "physicscontents_water", "physicscontents_missileclip", "physicscontents_item", "physicscontents_vehicleclip", "physicscontents_itemclip", "physicscontents_clipshot", "physicscontents_characterproxy", "physicscontents_playerclip", "physicscontents_vehicle"];
    level.var_47624775817a9a98 = physics_createcontents(content);
  }

  supers_mp::function_19492daedcf2689a("super_frost_blast", &function_2fce8aef8488612);
}

function function_b19eabe54255fb62() {
  if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"frost_blast_high_capacity") && !isDefined(self.perks["specialty_overcharge_field_upgrade"])) {
    perk::giveperk("specialty_overcharge_field_upgrade");
  }

  if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"frost_blast_extension")) {
    base_duration = field_upgrades::function_5f728868b18ef0c0("super_frost_blast", #"hash_66e98430fa91d10e");

    if(!isDefined(base_duration)) {
      base_duration = 5;
    }

    self.var_87e9b1896b9a4e5f = base_duration;
    var_68ed3aee0ade8b7 = base_duration + base_duration * (level.zombie_augments[#"frost_blast_extension"].var_b424f687fedb562a ?? 0);
    self.super.staticdata.usetime = var_68ed3aee0ade8b7;
  }
}

function function_1c8c53a98d41472f() {
  if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"frost_blast_high_capacity") && isDefined(self.perks["specialty_overcharge_field_upgrade"])) {
    perk::removeperk("specialty_overcharge_field_upgrade");
  }

  if(isDefined(self.var_87e9b1896b9a4e5f)) {
    self.super.staticdata.usetime = self.var_87e9b1896b9a4e5f;
  }
}

function function_92e7cf6217614bbc() {
  if(!self isonground()) {
    v_ground = getgroundposition(self.origin, 32);
    var_2dc7498b24b43347 = distance(v_ground, self.origin);

    if(var_2dc7498b24b43347 > 128) {
      return false;
    }
  }

  return true;
}

function function_31022cbbe545eab3() {
  if(isDefined(level.var_926e98bf69477553["super_frost_blast"]) && function_92e7cf6217614bbc()) {
    var_85fcaceef0b646ea = level.var_926e98bf69477553["super_frost_blast"].offhandweapon;
    deploysuccess = field_upgrades::function_82a172dd661bf010(var_85fcaceef0b646ea, "super_frost_blast");

    if(deploysuccess) {
      currentweapon = self getcurrentweapon();

      if(!currentweapon.isdualwield) {
        utility::function_7c10ea82c1e305b8("wand_fx", "wand_on_fb");
      }

      thread function_80cf72a9dcab3a9b();
      return true;
    }
  }

  return false;
}

function function_637e85b58add66a3(fromdeath, attacker) {
  callback::callback("field_upgrade_ended", {
    #ref: "super_frost_blast"});
  utility::ent_flag_clear("field_upgrade_in_use");
  superbundle = field_upgrades::function_1fcc83f10e7752e5("super_frost_blast");

  if(superbundle.var_8b9eade13fbfb044) {
    assert(callback::exists(#"hash_c01295ba6fceedef", &function_eb438ae8936e6fa8));
    callback::remove(#"hash_c01295ba6fceedef", &function_eb438ae8936e6fa8);
  }

  return false;
}

function function_80cf72a9dcab3a9b() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  utility::ent_flag_set("field_upgrade_in_use");
  superbundle = field_upgrades::function_1fcc83f10e7752e5("super_frost_blast");

  if(superbundle.var_8b9eade13fbfb044) {
    assert(!callback::exists(#"hash_c01295ba6fceedef", &function_eb438ae8936e6fa8));
    callback::add(#"hash_c01295ba6fceedef", &function_eb438ae8936e6fa8);
  }

  thread function_d0a747fe71c60d71();
}

function private function_2efe99330f8338b7(var_b15f9bba00be2aa9) {
  utility::waittill_any("death_or_disconnect", "frost_blast_ended");

  foreach(player in level.players) {
    if(isDefined(var_b15f9bba00be2aa9.ownerid)) {
      player val::reset("stone_cold_" + var_b15f9bba00be2aa9.ownerid, "stone_cold_blizzard");
    }
  }

  if(isDefined(var_b15f9bba00be2aa9)) {
    stopFXOnTag(utility::getfx(var_b15f9bba00be2aa9.fxid), var_b15f9bba00be2aa9, "tag_origin");

    if(var_b15f9bba00be2aa9.scriptable) {
      var_b15f9bba00be2aa9.scriptable utility::function_7c10ea82c1e305b8("audio", "deactivate");
      waitframe();
      var_b15f9bba00be2aa9.scriptable freescriptable();
    }

    var_b15f9bba00be2aa9 utility::delaycallendon(15, "death", &delete);
  }
}

function private function_eb438ae8936e6fa8(params) {
  self endon(#"hash_d21b5aee68fb8947");
  function_fc1234ab744d5860();
  supers_mp::reducesuperusepercent(1);
}

function private function_2d214da98ffdf7c() {
  movingplatforminfo = utility::function_7c45b71b8e0d3cff();

  if(isDefined(movingplatforminfo.groundent) && isDefined(movingplatforminfo.localorigin) && isDefined(movingplatforminfo.localangles)) {
    if(isDefined(self.linkedparent)) {
      self.linkedparent linkTo(movingplatforminfo.groundent, "", movingplatforminfo.localorigin, movingplatforminfo.localangles);
      return;
    }

    self linkTo(movingplatforminfo.groundent, "", movingplatforminfo.localorigin, movingplatforminfo.localangles);
  }
}

function function_d0a747fe71c60d71() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"hash_d21b5aee68fb8947");
  var_853f2fa3d548d7ec = 1;

  if(self isonground()) {
    var_853f2fa3d548d7ec = 0;
  }

  radius = function_e06d39543cd12b37();
  damage_radius = function_4fd533cb73a53fc3();
  duration = function_2fce8aef8488612();
  var_58171bce90b0e67d = istrue(function_f017ccfa02112b98("frost_blast_affect_KFE"));
  var_8793ec8baa3cb11 = istrue(function_f017ccfa02112b98("frost_blast_continuous_damage_enabled"));
  var_9badfd9b34d86f93 = 0;
  var_1812d0dca73d1604 = 0;
  var_f3f0aa1ba1f6cee6 = function_f017ccfa02112b98("frost_blast_continuous_damage_wait_between_damage");
  var_303db862886066d4 = istrue(function_f017ccfa02112b98("frost_blast_stun_soldiers"));
  var_f18dd74586dcd20e = 1;
  self.var_1762add4ada15d9b = 1;
  var_eaf8932285c31683 = self.origin;

  if(function_f017ccfa02112b98("frost_blast_drop_to_ground")) {
    var_eaf8932285c31683 = utility::drop_to_ground(var_eaf8932285c31683, 10);
  }

  area = utility::spawn_tag_origin(var_eaf8932285c31683, anglesToForward(self.angles));
  var_b14d2bcfce20c2e4 = anglesToForward(self.angles);
  var_b14d2bcfce20c2e4 = vectorNormalize(var_b14d2bcfce20c2e4);
  var_834d2fe4fbff807 = level.zombie_augments[#"frost_blast_slick"].var_405ab2676b843879 ?? 0.33;
  var_834d2fe4fbff807 = 100 * var_834d2fe4fbff807;
  var_b6332731a26a97d7 = 1000 * (level.zombie_augments[#"frost_blast_flash_freeze"].var_b24811966bad406a ?? 2);
  var_c1a8540e9905d673 = level.zombie_augments[#"frost_blast_flash_freeze"].var_8072187504e7a6cf ?? 2;

  if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"frost_blast_slow_extend")) {
    area.var_54027cb306aa1704 = 1;
  }

  area.var_fb887bff143cf353 = duration * 1000;
  area.var_393ecb60eb119a92 = gettime();
  area.var_958108e2da8154e7 = [];
  area.owner = self;
  area.ownerid = self getentitynumber();
  area.var_65d13e511653e91 = 1;
  self.var_b6723fb23a5db927 = [];
  waitframe();
  thread function_9c692fc7cbe96cb0(area);
  thread function_2efe99330f8338b7(area);
  var_5d04a74c75361ce2 = gettime();
  var_55d43f2e0ac9ed81 = gettime();
  var_846064346496c129 = istrue(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"frost_blast_cast"));

  while(isDefined(area) && area.var_fb887bff143cf353 > 0) {
    if(getdvarint(@ "hash_f2c0c28cdc41146b", 0) == 1) {
      level thread utility::draw_circle(area.origin, damage_radius, (0, 0, 1), 1);
      level thread utility::draw_circle(area.origin, radius, (0, 1, 0), 1);
    }

    cur_time = gettime();
    delta_time = cur_time - area.var_393ecb60eb119a92;
    area.var_393ecb60eb119a92 = cur_time;
    area.var_fb887bff143cf353 -= delta_time;
    var_cadd794c0e343af2 = cur_time - var_55d43f2e0ac9ed81;
    var_6d1626d73fd4262f = cur_time - var_5d04a74c75361ce2;

    if(var_846064346496c129) {
      if(!var_853f2fa3d548d7ec) {
        groundpos = getgroundposition(area.origin, 32);
        area.origin = groundpos;
      }

      currentpos = area.origin;
      nextpos = area.origin + var_b14d2bcfce20c2e4;
      var_bf36dac3c73cefaa = getgroundposition(area.origin, 32);
      testpos = (var_bf36dac3c73cefaa[0], var_bf36dac3c73cefaa[1], var_bf36dac3c73cefaa[2] + 32);
      var_ab26527ca6237708 = getaiarray();
      ignoreents = arraycombine(level.players, var_ab26527ca6237708);
      traceresults = trace::sphere_trace(testpos, testpos, 16, ignoreents, level.var_47624775817a9a98, undefined, 1);

      if(traceresults["fraction"] < 1) {
        area.origin = area.origin;
      } else {
        var_5d04a74c75361ce2 = cur_time;
        area.origin += var_b14d2bcfce20c2e4 * 100 / delta_time;
      }
    }

    var_e882fc9221aebb17 = physics_querypoint(area.origin, radius, trace::create_character_contents(), undefined, "physicsquery_all");
    var_b9ad913364a932a4 = [];
    var_46166bd3ef23e211 = function_f017ccfa02112b98("frost_blast_players_damage");
    var_24ba9abd5e877317 = namespace_9d8e359c3b1041e5::getplayersinradiussharedfunc(area.origin, radius);

    if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"frost_blast_stone_cold_stronghold")) {
      foreach(player in level.players) {
        var_f701773818298fb4 = 1;

        if(utility::issharedfuncdefined(#"zm", #"hash_95f8b65e45fc2ef4")) {
          var_f701773818298fb4 = level[[utility::getsharedfunc(#"zm", #"hash_95f8b65e45fc2ef4")]](self, player);
        }

        if(var_f701773818298fb4 && arraycontains(var_24ba9abd5e877317, player) && isDefined(area.ownerid)) {
          player val::set("stone_cold_" + area.ownerid, "stone_cold_blizzard", 1);
          continue;
        }

        if(isDefined(area.ownerid)) {
          player val::reset("stone_cold_" + area.ownerid, "stone_cold_blizzard");
        }
      }
    }

    if(var_46166bd3ef23e211 > 0) {
      foreach(human in var_24ba9abd5e877317) {
        var_f701773818298fb4 = 1;

        if(utility::issharedfuncdefined(#"zm", #"hash_95f8b65e45fc2ef4")) {
          var_f701773818298fb4 = level[[utility::getsharedfunc(#"zm", #"hash_95f8b65e45fc2ef4")]](self, human);
        }

        if(!var_f701773818298fb4) {
          continue;
        }

        if(player_utility::playersareenemies(self, human) && !human vehicle::is_in_vehicle()) {
          var_b9ad913364a932a4[var_b9ad913364a932a4.size] = human;
        }
      }

      self.var_ae2a8a0fc33c56a9 = var_24ba9abd5e877317;
    }

    foreach(var_777f6f64f92fa683 in var_e882fc9221aebb17) {
      ai = var_777f6f64f92fa683["entity"];

      if(isalive(ai) && isagent(ai)) {
        var_f701773818298fb4 = 1;

        if(utility::issharedfuncdefined(#"zm", #"hash_8e5cbc74839b479b")) {
          var_f701773818298fb4 = level[[utility::getsharedfunc(#"zm", #"hash_8e5cbc74839b479b")]](self, ai);
        }

        if(!var_f701773818298fb4) {
          continue;
        }

        var_b9ad913364a932a4[var_b9ad913364a932a4.size] = ai;

        if(ai.aicategory == "boss") {
          ai.var_37ff1092e1ba0507 = var_777f6f64f92fa683["position"] + (0, 0, 48);
        }
      }
    }

    foreach(ai_data in area.var_958108e2da8154e7) {
      ai = ai_data.ai;

      if(!arraycontains(var_b9ad913364a932a4, ai)) {
        if(isDefined(ai)) {
          ai.var_b280dbc19e9eaa3b = undefined;
          ai function_f258cca0d4e54dbd(area.var_54027cb306aa1704, area.owner);
          ai function_22949439f6e193d0(0);
        }

        area.var_958108e2da8154e7 = arrayremove(area.var_958108e2da8154e7, ai_data);
      }
    }

    foreach(current_ai in var_b9ad913364a932a4) {
      if(!isalive(current_ai)) {
        continue;
      }

      if(current_ai.team == self.team) {
        continue;
      }

      if(current_ai.var_2902ca09e32bd7d8) {
        continue;
      }

      if(!isDefined(current_ai.var_b280dbc19e9eaa3b)) {
        current_ai.var_b280dbc19e9eaa3b = gettime();
      }

      if(!current_ai utility::ent_flag("frost_blast_active")) {
        callback::callback("field_upgrade_stats_track", {
          #stats: "enemies_frozen", #ref: "super_frost_blast", #player: self
        });
        sparams = spawnStruct();
        sparams.ammomod_name = "cryofreeze";
        sparams.sweapon = level.weaponmetadata[%"frost_blast"].weaponobj;
        sparams.victim = current_ai;
        callback::callback("special_ammomod_proc", sparams);
      }

      current_ai function_22949439f6e193d0(1, self);
      self.var_b6723fb23a5db927[current_ai getentitynumber()] = current_ai;

      if(var_9badfd9b34d86f93 || !isDefined(area.var_958108e2da8154e7[current_ai getentitynumber()])) {
        if(var_9badfd9b34d86f93 || var_f18dd74586dcd20e) {
          var_841aeedcd42ce67b = current_ai.var_37ff1092e1ba0507 ?? current_ai.origin;

          if(distancesquared(var_841aeedcd42ce67b, area.origin) <= damage_radius * damage_radius) {
            current_ai function_c9bfcd9cf8117587(self);

            if(!isalive(current_ai)) {
              waitframe();
              continue;
            }
          }
        }

        var_28513628e074195c = spawnStruct();
        var_28513628e074195c.ai = current_ai;
        var_28513628e074195c.var_6afda5a4f193c5b8 = cur_time;
        area.var_958108e2da8154e7[current_ai getentitynumber()] = var_28513628e074195c;
        var_9badfd9b34d86f93 = 0;
        var_1812d0dca73d1604 = gettime();
      }

      var_48d091772a51e243 = area.var_958108e2da8154e7[current_ai getentitynumber()];
      var_6fab6266b5f636c3 = current_ai function_3ab62d591579fc28();
      var_e5557a1483620915 = current_ai function_3dbf62d5e9ece13e();

      if(!var_6fab6266b5f636c3 && !var_e5557a1483620915) {
        var_6e8fd9afd952a448 = area.var_fb887bff143cf353 / 1000;

        if(var_846064346496c129) {
          if(var_6e8fd9afd952a448 < 5) {
            var_6e8fd9afd952a448 = 5;
          }
        }

        current_ai thread function_46d612b0b9fb9736(self, var_6e8fd9afd952a448);

        if(var_303db862886066d4) {
          current_ai function_c8c2d5747e017083(self, area.var_fb887bff143cf353);
        }

        waitframe();
      }

      if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"frost_blast_slick") && !current_ai zombie_knockdown::function_19d6107cb6bdff5c()) {
        if(var_cadd794c0e343af2 >= 1000) {
          if(utility::percent_chance(var_834d2fe4fbff807) && current_ai val::get("damage")) {
            current_ai thread function_4849df94677d07ee(self, area.origin);
          }
        }
      }

      if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"frost_blast_flash_freeze") && isDefined(current_ai.var_b280dbc19e9eaa3b)) {
        if(cur_time - current_ai.var_b280dbc19e9eaa3b >= var_b6332731a26a97d7) {
          if(!var_e5557a1483620915 && area.var_65d13e511653e91) {
            if(current_ai function_bb1c9191bb37f64f()) {
              current_ai function_f258cca0d4e54dbd(area.var_54027cb306aa1704, area.owner);
              current_ai freeze_ai(var_c1a8540e9905d673, self);
            }
          }
        }
      }
    }

    var_f18dd74586dcd20e = 0;

    if(var_cadd794c0e343af2 >= 1000) {
      var_55d43f2e0ac9ed81 = cur_time;
    }

    if(var_58171bce90b0e67d) {
      function_7e978679c55791d3(area, radius);
    }

    if(var_8793ec8baa3cb11 && isDefined(var_f3f0aa1ba1f6cee6)) {
      diff = gettime() - var_1812d0dca73d1604;

      if(diff > var_f3f0aa1ba1f6cee6) {
        var_9badfd9b34d86f93 = 1;
      }
    }

    waitframe();
  }

  function_fc1234ab744d5860(area.var_54027cb306aa1704, area.owner);
}

function private function_fc1234ab744d5860(var_54027cb306aa1704 = 0, owner) {
  self.var_1762add4ada15d9b = undefined;

  if(isarray(self.var_b6723fb23a5db927)) {
    foreach(ai in self.var_b6723fb23a5db927) {
      if(var_54027cb306aa1704) {
        ai function_6c24eed46f3de806(owner);
        continue;
      }

      ai function_22949439f6e193d0(0);
    }

    self.var_b6723fb23a5db927 = undefined;
  }

  function_5ad1ea03cb3898ad();
  self.var_ae2a8a0fc33c56a9 = undefined;
  self notify(#"frost_blast_ended");
}

function private function_e06d39543cd12b37() {
  radius = function_f017ccfa02112b98("frost_blast_base_radius");
  return radius;
}

function private function_4fd533cb73a53fc3() {
  radius = function_f017ccfa02112b98("frost_blast_base_damage_radius");
  return radius;
}

function private function_2fce8aef8488612(var_9dc2382f5c5742e) {
  duration = function_f017ccfa02112b98("frost_blast_duration");

  if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"frost_blast_extension")) {
    duration += duration * (level.zombie_augments[#"frost_blast_extension"].var_b424f687fedb562a ?? 0);
  }

  return duration;
}

function function_4849df94677d07ee(attacker, areaorigin) {
  self endon(#"death");
  randomwait = randomfloatrange(0.1, 0.2);
  wait randomwait;
  asm::function_d82cb83c9c260d49(1);
  playFX(utility::getfx("frost_blast_ice_slick"), self.origin);
  zombie_knockdown::function_6fc167d4a3590991(areaorigin);
  thread function_eeb8eb423c476885();
}

function private function_eeb8eb423c476885() {
  self endon(#"death");
  wait 0.2;

  if(function_3ab62d591579fc28()) {
    asm::function_d82cb83c9c260d49(0.5);
  }
}

function function_22949439f6e193d0(var_6fb860f7c9723d4e, e_attacker) {
  if(!isalive(self)) {
    return;
  }

  if(self.var_6ec00cb739aad7d6) {
    return;
  }

  if(var_6fb860f7c9723d4e) {
    self.var_e957ff879042cc5f = e_attacker;
    utility::ent_flag_set("frost_blast_active");
    self.var_80b7d705b7f8c90e = 1;
    utility::function_32b24db3127bff40("cryofreeze", "cryofreeze_on");
    return;
  }

  self.var_b280dbc19e9eaa3b = undefined;
  self.var_e957ff879042cc5f = undefined;
  utility::ent_flag_clear("frost_blast_active");
  self.var_80b7d705b7f8c90e = 0;
  utility::function_32b24db3127bff40("cryofreeze", "cryofreeze_shatter");
}

function function_9c692fc7cbe96cb0(area) {
  area show();
  area function_2d214da98ffdf7c();
  var_846064346496c129 = istrue(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"frost_blast_cast"));
  var_9ad0f1c71fe9ef1e = self isonground() || function_f017ccfa02112b98("frost_blast_drop_to_ground");

  if(var_9ad0f1c71fe9ef1e) {
    if(var_846064346496c129) {
      area.fxid = "frost_blast_cast_decal";
      playFXOnTag(utility::getfx("frost_blast_cast_decal"), area, "tag_origin");
    } else {
      area.fxid = "frost_blast_base_decal";
      playFXOnTag(utility::getfx("frost_blast_base_decal"), area, "tag_origin");
    }
  } else {
    area.fxid = "frost_blast_cast";
    playFXOnTag(utility::getfx("frost_blast_cast"), area, "tag_origin");
  }

  scriptable = spawnscriptable("super_frost_blast", area.origin);
  area.scriptable = scriptable;
  damage_radius = function_f017ccfa02112b98("frost_blast_base_radius");
  damage_amount = function_f017ccfa02112b98("frost_blast_base_damage_amount");
  self radiusdamage(self.origin, damage_radius, damage_amount, damage_amount, self, "MOD_EXPLOSIVE", undefined, 1);
  waitframe();
  scriptable scriptablesetparententity(area);
  area.scriptable utility::function_7c10ea82c1e305b8("audio", "on");
}

function function_c9bfcd9cf8117587(attacker) {
  var_dc86a115c6b6bd43 = function_f017ccfa02112b98("frost_blast_base_damage_percent");
  var_578d71b7c00fc4ba = function_f017ccfa02112b98("frost_blast_min_damage_amount") ?? 0;
  damage = 0;
  var_9d8e21d3683980ea = 0;

  if(damage == 0 && self.type == "human") {
    if(self.type == "human" || self.unittype == "soldier") {
      damage = function_f017ccfa02112b98("frost_blast_ai_soldier_damage");
    }
  } else {
    round_difficulty = namespace_9d8e359c3b1041e5::function_57de0ca2e80536a1(attacker.origin);
    zombie_base_health = namespace_9d8e359c3b1041e5::function_870440d8340968c0("zombie_base", round_difficulty);
    damage = int(zombie_base_health * var_dc86a115c6b6bd43);
    var_9d8e21d3683980ea = 1;
  }

  if(isPlayer(self)) {
    var_46166bd3ef23e211 = function_f017ccfa02112b98("frost_blast_players_damage");

    if(var_46166bd3ef23e211 > 0) {
      damage = var_46166bd3ef23e211;
    }
  }

  if(damage == 0 && isDefined(self.aicategory)) {
    var_38ef4250e4e2c082 = namespace_9d8e359c3b1041e5::function_57de0ca2e80536a1(self.origin);
    var_ab98a896c3190bf9 = function_f017ccfa02112b98("frost_blast_base_damage_amount");
    damage = namespace_35d7a88a59082733::function_4a6cf9bafc91e53(var_ab98a896c3190bf9, var_38ef4250e4e2c082, "frag_grenade", self.aicategory, self.maxhealth, self.var_a03f571fe06a52b8);
  }

  sweapon = "none";

  if(isDefined(level.weaponmetadata[%"frost_blast"])) {
    if(!isDefined(level.weaponmetadata[%"frost_blast"].weaponobj)) {
      sweapon = makeweapon(level.weaponmetadata[%"frost_blast"].weapon);
      level.weaponmetadata[%"frost_blast"].weaponobj = sweapon;
    } else {
      sweapon = level.weaponmetadata[%"frost_blast"].weaponobj;
    }
  }

  if(isagent(self) && damage >= self.health) {
    effect_slow::slow("frost_blast", 1, 1, attacker, &function_3d9014a4ca5e10d2, undefined, "cold");
    namespace_659599414270bd0a::function_80623a2279a4d888();
    val::set("insta_kill", "kill_on_damage", 1);
    val::set("zm_allow_give_super_point", "allow_give_super_point", 0);
  }

  if(self.aicategory == "boss") {
    shitloc = undefined;
  } else {
    shitloc = "none";
  }

  idflags = 65536 | (var_9d8e21d3683980ea ? 1073741824 : 0);

  if(damage < var_578d71b7c00fc4ba) {
    damage = var_578d71b7c00fc4ba;
  }

  self dodamage(damage, self.var_37ff1092e1ba0507 ?? self.origin, attacker, attacker, "MOD_ELEMENTAL_COLD", sweapon, shitloc, undefined, idflags);
  self.var_37ff1092e1ba0507 = undefined;
}

function function_46d612b0b9fb9736(attacker, duration) {
  level endon(#"game_ended");
  self endon(#"death");

  if(duration <= 0.1) {
    return;
  }

  if(self.aisettings.var_3dae55586fee0a61) {
    var_d2a68d6e8de14258 = function_f017ccfa02112b98("frost_blast_ai_slow_percentage");
    effect_slow::slow("frost_blast", var_d2a68d6e8de14258, duration, attacker, &function_3d9014a4ca5e10d2, undefined, "cold");
  }
}

function function_c8c2d5747e017083(attacker, var_835521bc7d4bae1f) {
  if(self.unittype == "soldier") {
    self notify(#"flashbang", self.origin, 1, undefined, attacker, attacker.team, var_835521bc7d4bae1f);
  }
}

function function_30c6fd60777f9b70(...) {
  if(!isDefined(self)) {
    return;
  }

  function_50ef24e9dc89351a(0);
}

function function_3d9014a4ca5e10d2(...) {
  if(!isDefined(self)) {
    return;
  }
}

function function_e9b2e8bbd8b58993(...) {
  if(!isDefined(self)) {
    return;
  }

  self.var_6ec00cb739aad7d6 = undefined;
  function_22949439f6e193d0(0);
}

function function_6c24eed46f3de806(owner) {
  self.var_6ec00cb739aad7d6 = 1;
  duration = level.zombie_augments[#"frost_blast_slow_extend"].var_1bb32565dc093187 ?? 5;
  var_d2a68d6e8de14258 = function_f017ccfa02112b98("frost_blast_ai_slow_percentage");
  effect_slow::slow("frost_blast", var_d2a68d6e8de14258, duration, owner, &function_e9b2e8bbd8b58993);
}

function function_f258cca0d4e54dbd(var_54027cb306aa1704 = 0, owner) {
  if(function_3ab62d591579fc28()) {
    if(var_54027cb306aa1704 && isPlayer(owner)) {
      function_6c24eed46f3de806(owner);
      return;
    }

    effect_slow::function_80a4bd13b5ba303a("frost_blast");
  }
}

function function_3ab62d591579fc28() {
  return status_effects::function_fa35fc2723e956eb("slow", "frost_blast");
}

function function_17fdfda41f9aa95a(params) {
  if(utility::ent_flag("frost_blast_active") && isDefined(params.eattacker)) {
    return function_b322f83f314bb49f(params.idamage, params.eattacker, params.smeansofdeath, params.shitloc, params.sweapon);
  }

  return -1;
}

function function_b322f83f314bb49f(idamage, eattacker, smeansofdeath, shitloc, sweapon) {
  idamage = (level.var_926e98bf69477553["super_frost_blast"].damagemultiplier ?? 1) * idamage;

  if(eattacker utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"frost_blast_frostbite")) {
    idamage = (level.zombie_augments[#"frost_blast_frostbite"].var_eebb288fa7349d34 ?? 1) * idamage;
  }

  if(self.var_7946adcd67e8e4c1) {
    self.killondamage = 1;

    if(self tagexists("j_spine4")) {
      var_bc50e8b33eaaf83b = self gettagorigin("j_spine4");
      playFX(utility::getfx("flash_freeze_shatter_fx"), var_bc50e8b33eaaf83b);
    } else {
      var_bc50e8b33eaaf83b = self getcentroid();
      playFX(utility::getfx("flash_freeze_shatter_fx"), var_bc50e8b33eaaf83b);
    }

    self hide();
    self.nocorpse = 1;
  }

  var_41ac48a691f52f36 = function_3dbf62d5e9ece13e() || function_3ab62d591579fc28();

  if(idamage >= self.health && var_41ac48a691f52f36) {
    utility::ent_flag_set("frost_killed");
  }

  return idamage;
}

function freeze_ai(duration = 1, attacker) {
  effect_slow::slow("frost_blast_frozen", 0.0001, duration, attacker, &function_30c6fd60777f9b70, undefined, "cold");
  function_50ef24e9dc89351a(1);
}

function function_bb1c9191bb37f64f() {
  if(self.aicategory === "normal") {
    return true;
  }

  return false;
}

function function_3dbf62d5e9ece13e() {
  return self.var_7946adcd67e8e4c1;
}

function function_50ef24e9dc89351a(b_value) {
  self.var_7946adcd67e8e4c1 = b_value;
}

function function_f017ccfa02112b98(var_92718a0fa1b5dcae) {
  return field_upgrades::function_5f728868b18ef0c0("super_frost_blast", var_92718a0fa1b5dcae);
}

function private function_9c37dab83025b0c2(victim, einflictor, smeansofdeath, sweapon) {
  if(utility::issharedfuncdefined(#"medal", #"track_rapid_kill", 0)) {
    utility::callsharedfunc(#"medal", #"track_rapid_kill", "frost_blast");
    victim.var_579f1be20f9ad06e = 1;
  }

  victim.var_14d3b0ff6745363c = 1;
  params = {
    #stats: "kills", #ref: "super_frost_blast", #field_upgrade: "frost_blast", #victim: victim, #player: self
  };
  callback::callback("on_field_upgrade_kill_track", params);

  if(isDefined(self.rapidkill_data)) {
    if(isDefined(self.rapidkill_data["frost_blast"]) && self.rapidkill_data["frost_blast"].rapidkill_count == 10) {
      namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(#"medal_flashfreeze");

      if(utility::issharedfuncdefined(#"sound", #"hash_4892dcefc1105c7c", 0)) {
        utility::callsharedfunc(#"sound", #"hash_4892dcefc1105c7c", self, #"bc_super_frost_blast_success");
      }
    }
  }
}

function private function_f24ca47ec442468f(params) {
  if(!params.victim.var_579f1be20f9ad06e) {
    if(params.victim effect_slow::function_e91f0595ade60e84(params.attacker, "frost_blast")) {
      if(utility::issharedfuncdefined(#"medal", #"track_rapid_kill", 0)) {
        params.attacker utility::callsharedfunc(#"medal", #"track_rapid_kill", "frost_blast");
      }

      if(isDefined(params.attacker.rapidkill_data)) {
        if(isDefined(params.attacker.rapidkill_data["frost_blast"]) && params.attacker.rapidkill_data["frost_blast"].rapidkill_count == 10) {
          params.attacker namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(#"medal_flashfreeze");
        }
      }

      params = {
        #stats: "kills", #ref: "super_frost_blast", #field_upgrade: "frost_blast", #victim: params.victim, #player: params.attacker
      };
      callback::callback("on_field_upgrade_kill_track", params);
    }
  }
}

function private function_7e978679c55791d3(area, radius) {
  if(!isDefined(self.var_25a8b41f195e39b7)) {
    self.var_25a8b41f195e39b7 = [];
  }

  var_8b55843332ef58bd = function_58ec2d2f2ecbcddb(area.origin, radius);

  foreach(var_551a793df8743ea in self.var_25a8b41f195e39b7) {
    if(!arraycontains(var_8b55843332ef58bd, var_551a793df8743ea)) {
      function_3fee72a4b93ced11(var_551a793df8743ea);
    }
  }

  foreach(var_551a793df8743ea in var_8b55843332ef58bd) {
    if(!arraycontains(self.var_25a8b41f195e39b7, var_551a793df8743ea)) {
      function_b501c90d8e35061b(var_551a793df8743ea);
    }
  }

  self.var_25a8b41f195e39b7 = var_8b55843332ef58bd;
}

function private function_58ec2d2f2ecbcddb(origin, radius) {
  killstreakarray = level.activekillstreaks;
  equipmentarray = [[level.getactiveequipmentarray]]();
  aiarray = getaiarrayinradius(self.origin, radius);
  turrets = getEntArray("misc_turret", #classname);
  mines = weapon::function_3aafcaf7ff6dea9e();
  var_39d723349679a97b = [];
  var_39d723349679a97b = arraycombineunique(var_39d723349679a97b, killstreakarray, equipmentarray, aiarray, turrets, mines);
  var_8b55843332ef58bd = function_da2764f3171e52a(origin, radius, var_39d723349679a97b, &function_711e9ef2bcc58118);
  vehiclearray = vehicle_tracking::function_5820a38c9873992e();
  var_f465cc52b4fad372 = function_da2764f3171e52a(origin, radius, vehiclearray, &function_83f7feb774d5b8d4);
  return arraycombineunique(var_8b55843332ef58bd, var_f465cc52b4fad372);
}

function private function_da2764f3171e52a(origin, radius, var_27248d6c6d72c7e9, var_e437a7ca58cd79b7) {
  radiussq = radius * radius;
  result = [];

  foreach(element in var_27248d6c6d72c7e9) {
    if([[var_e437a7ca58cd79b7]](self, element)) {
      continue;
    }

    dist = distancesquared(origin, element.origin);

    if(dist <= radiussq) {
      result[result.size] = element;
    }
  }

  return result;
}

function private function_711e9ef2bcc58118(player, elem) {
  return !player_utility::playersareenemies(player, elem);
}

function private function_83f7feb774d5b8d4(player, vehicle) {
  return vehicle::function_8957ae4cd340941c(vehicle, player);
}

function private function_5ad1ea03cb3898ad() {
  if(!isDefined(self.var_25a8b41f195e39b7)) {
    return;
  }

  foreach(var_551a793df8743ea in self.var_25a8b41f195e39b7) {
    function_3fee72a4b93ced11(var_551a793df8743ea);
  }

  self.var_25a8b41f195e39b7 = undefined;
}

function private function_3fee72a4b93ced11(var_551a793df8743ea) {
  if(function_c26a7a2aca79c7f(var_551a793df8743ea)) {
    return;
  }

  if(var_551a793df8743ea.streakname == "ground_drone_unit") {
    var_551a793df8743ea utility::callsharedfunc(#"ground_drone_unit", #"Unfreeze");
    return;
  }

  var_551a793df8743ea emp_debuff::remove_emp();
}

function private function_b501c90d8e35061b(var_551a793df8743ea) {
  if(function_c26a7a2aca79c7f(var_551a793df8743ea)) {
    return;
  }

  if(var_551a793df8743ea.streakname == "ground_drone_unit") {
    var_d2a68d6e8de14258 = function_f017ccfa02112b98("frost_blast_ai_slow_percentage");
    var_551a793df8743ea utility::callsharedfunc(#"ground_drone_unit", #"freeze", self, var_d2a68d6e8de14258);
    return;
  }

  if(!var_551a793df8743ea emp_debuff::is_empd()) {
    playerweapon = level.weaponmetadata[%"frost_blast"].weaponobj;
    data = damage_utility::packdamagedata(self, var_551a793df8743ea, 1, playerweapon, "MOD_EXPLOSIVE", self, self.origin);
    emp_debuff::apply_emp_struct(data);
  }
}

function private function_c26a7a2aca79c7f(var_551a793df8743ea) {
  return var_551a793df8743ea.streakname == "dawg";
}

function private function_e8795559e0442cde(attacker, var_41ac48a691f52f36) {
  if(utility::ent_flag("frost_blast_active") && isDefined(attacker)) {
    if(var_41ac48a691f52f36) {
      var_10f068e369a8b169 = function_f017ccfa02112b98("frost_blast_kill_score_event");

      if(var_10f068e369a8b169) {
        attacker namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(var_10f068e369a8b169);
      }

      var_4d636d17c868faa4 = function_f017ccfa02112b98("frost_blast_assist_score_event");

      if(var_4d636d17c868faa4) {
        if(self.var_e957ff879042cc5f != attacker) {
          self.var_e957ff879042cc5f namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(var_4d636d17c868faa4);
        }
      }
    }
  }
}

function private on_ai_killed(params) {
  var_41ac48a691f52f36 = function_3dbf62d5e9ece13e() || function_3ab62d591579fc28();
  function_e8795559e0442cde(params.eattacker, var_41ac48a691f52f36);
}

function private on_player_killed(params) {
  attacker = params.attacker;

  if(isDefined(attacker.var_ae2a8a0fc33c56a9) && arraycontains(attacker.var_ae2a8a0fc33c56a9, self)) {
    function_e8795559e0442cde(attacker, 1);
  }
}