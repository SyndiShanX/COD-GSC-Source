/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_32c2f4a699e57e1e.gsc
**********************************************/

#using script_2bf5529af94c9a0;
#using script_353e34c229ca1589;
#using script_4f9ce8d249a99f4a;
#using script_5560f3066718e34c;
#using scripts\mp\common\equipment\battlerage.gsc;
#using script_734dce84c468439b;
#using script_762e73cd6088bff;
#using script_df8c162c8d4de02;
#using scripts\common\callbacks;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\common\weapon;
#using scripts\mp\equipment;
#using scripts\mp\gameobjects;
#using scripts\mp\hud_message;
#using scripts\mp\weapons;

#namespace namespace_ed6452774893b1fe;

function function_40bdd0cd9fdc0b30() {
  level._effect["vfx_arc_pickup"] = loadfxasset("vfx_jup_modes_arc_pickup");
  function_971c593cd53d5ca0();
  function_88323e4d98ac494c();
  level callback::add(#"player_death", &function_6ddb03ec55c0daf);
  callback::add(#"player_spawned", &onplayerspawned);
  level.var_a44ba6c01eac941 = &function_86f96ac3a260d307;
  level._effect["arcade_force_field_on"] = loadfxasset("vfx_jup_modes_arc_shield_orb_01");
  level._effect["arcade_force_field_damaged"] = loadfxasset("vfx_jup_modes_arc_shield_orb_02");
  level._effect["arcade_force_field_break"] = loadfxasset("vfx_jup_modes_arc_shield_orb_break");
  audio_utility::snd_transient_load("jup_mode_shared_vortex");
  thread function_8937f899fd7b241a();
}

function function_7a343871e4c04bf4(params) {
  self waittill(#"loadout_class_selected");
  function_ce5f4df0a51f36e9();
}

function onplayerspawned(params) {
  if(self.var_6dbd23fe2dd5b33b) {
    thread battlerage::function_eeeeed58090ed956();
  } else if(self getscriptablepartstate("battleRageVfx") == "vfx_start") {
    battlerage::function_f73ea867311dfe58();
  }

  function_ce5f4df0a51f36e9();
}

function function_ce5f4df0a51f36e9() {
  if(!isDefined(self.perks["specialty_treadless_boots"])) {
    perk::giveperk("specialty_treadless_boots");
  }

  if(!isDefined(self.perks["specialty_assault_gloves"])) {
    perk::giveperk("specialty_assault_gloves");
  }
}

function function_6ddb03ec55c0daf(params) {
  if(utility::cointoss()) {
    function_40a121860bf4b992(params, 1);
  }
}

function function_dd0cefaaa4441543() {
  level waittill(#"prematch_started");

  if(isDefined(level.weaponmapdata)) {
    foreach(weapon in level.weaponmapdata) {
      if(issubstr(weapon.assetname, "none")) {
        continue;
      }

      if(issubstr(weapon.assetname, "compound")) {
        continue;
      }

      if(issubstr(weapon.assetname, "balpha27")) {
        continue;
      }

      if(issubstr(weapon.assetname, "kappa98")) {
        continue;
      }

      if(issubstr(weapon.assetname, "spapa12")) {
        continue;
      }

      if(issubstr(weapon.assetname, "me")) {
        continue;
      }

      if(issubstr(weapon.assetname, "la")) {
        continue;
      }

      if(issubstr(weapon.assetname, "goldengun")) {
        level.vortexweaponlist[weapon.assetname] = weapon;
      }

      if(issubstr(weapon.assetname, "raygun")) {
        level.vortexweaponlist[weapon.assetname] = weapon;
      }

      if(issubstr(weapon.assetname, "dg2")) {
        level.vortexweaponlist[weapon.assetname] = weapon;
      }

      if(issubstr(weapon.assetname, "iw")) {}
    }

    return;
  }

  assertmsg("<dev string:x24>");
}

function function_971c593cd53d5ca0() {
  level waittill(#"prematch_started");
  var_86f64d77b07a56ae = makeweapon("jup_jp23_me_pdango_arcade_mp", ["jup_me_pdango"], undefined, "jup_camo_17c", 0);
  var_74a980d2b9a15f72 = weapon::buildweapon("jup_jp35_sn_moscar", ["jup_moscar_rec", "jup_jp35_sn_moscar_stock", "jup_jp35_sn_moscar_pgrip", "jup_moscar_bipod", "jup_ammo_rail_std", "jup_moscar_scope", "jup_jp35_sn_moscar_bar_explode", "jup_jp35_sn_moscar_bolt_hvy"], "jup_camo_17c", "none");
  rocket_shotgun = weapon::buildweapon("jup_cp01_sh_aromeo410", ["jup_ammo_410g_vortex", "jup_cp01_sh_aromeo410_pgrip_tac"], "jup_camo_17c", "none");
  mini_gun = makeweapon("iw9_lm_dblmg_jup_mp", ["ammo_762n_vortex"], undefined, "jup_camo_17c", 0);
  weaponlist = [var_86f64d77b07a56ae, var_74a980d2b9a15f72, rocket_shotgun, mini_gun];

  foreach(weapon in weaponlist) {
    level.var_ff841c3a655891d1[weapon.basename] = weapon;
  }
}

function function_1df0af43405e047d() {
  if(isDefined(level.var_ff841c3a655891d1)) {
    weaponlist = level.var_ff841c3a655891d1;
  } else {
    assertmsg("<dev string:x24>");
  }

  key = utility::random_key(weaponlist);

  if(isDefined(weaponlist[key])) {
    return weaponlist[key];
  }

  return;
}

function getrandomspawnweapon_vortex() {
  if(isDefined(level.vortexweaponlist)) {
    weaponlist = level.vortexweaponlist;
  } else if(isDefined(level.weaponmapdata)) {
    weaponlist = level.weaponmapdata;
  } else {
    weaponlist = level.weaponlistbundle;
  }

  if(weaponlist.size > 0) {
    newweapon = "";

    for(loopcount = 0; true; loopcount++) {
      weapon = utility::array_random(weaponlist);
      var_7237854e3be197ca = weapon.rootname;

      if(isDefined(var_7237854e3be197ca)) {
        return var_7237854e3be197ca;
      }

      var_7237854e3be197ca = weapon.assetname;

      if(isDefined(var_7237854e3be197ca)) {
        return var_7237854e3be197ca;
      }

      if(!issubstr(weapon, "equip")) {
        rootname = weapon::getweaponrootname(weapon);
      } else {
        rootname = weapon;
      }

      if(loopcount > weaponlist.size) {
        level.selectedweapons[rootname] = 1;
        newweapon = weapon;

        for(i = 0; i < level.allweapons.size; i++) {
          if(level.allweapons[weapon] == newweapon) {
            break;
          }
        }

        break;
      }
    }

    return newweapon;
  }

  assertmsg("<dev string:x48>");
  return "none";
}

function weapon_trigger_think(weapon, loc) {
  level endon(#"game_ended");
  self endon(#"deleted");
  self endon(#"death");

  while(true) {
    waitframe();
    self waittill(#"trigger", player, droppeditem);

    if(isDefined(self.sfxloop)) {
      self.sfxloop stoploopsound();
    }

    player playsoundtoplayer("jup_arcade_weapon_pickup", player);
    player playsoundtoteam("jup_arcade_weapon_pickup_ally", player.team);
    player playsoundtoteam("jup_arcade_weapon_pickup_enemy", game_utility_mp::getotherteam(player.team)[0]);

    if(!player::isreallyalive(player)) {
      continue;
    }

    if(!gameobjects::proxtriggerlos(player)) {
      continue;
    }

    player function_31e0b6940a8d1b4b();
    player inventory_utility::_giveweapon(weapon, undefined, undefined, 0);
    player inventory_utility::_switchtoweapon(weapon);

    if(isDefined(loc)) {
      loc notify(#"hash_373f27f73fcc1942");
    }

    if(isDefined(self.sfxloop)) {
      self.sfxloop delete();
    }

    self makeunusable();
    self delete();
  }
}

function function_3b639844279045d3(item) {
  level endon(#"game_ended");
  self endon(#"deleted");
  trigger = spawn("trigger_radius", self.origin, 0, 32, 32);
  trigger enablelinkTo();
  trigger linkTo(self);
  self.trigger = trigger;
  trigger endon(#"death");

  while(true) {
    trigger waittill(#"trigger", player);

    if(isDefined(self.sfxloop)) {
      self.sfxloop stoploopsound();
    }

    player playsoundtoplayer("jup_arcade_powerup_pickup", player);
    player playsoundtoteam("jup_arcade_powerup_pickup_ally", player.team);
    player playsoundtoteam("jup_arcade_powerup_pickup_enemy", game_utility_mp::getotherteam(player.team)[0]);

    if(!player::isreallyalive(player)) {
      continue;
    }

    player thread apply_powerup(item);

    if(isDefined(self.sfxloop)) {
      self.sfxloop delete();
    }

    self makeunusable();
    self delete();
    break;
  }
}

function function_79fc1d6b1b55f4da(var_8094e96fb3468a75) {
  level endon(#"game_ended");
  self endon(#"deleted");
  self endon(#"death");
  start_time = gettime();
  current_time = 0;

  while(true) {
    waitframe();
    current_time = utility::function_6f5d2e1f1ff70482(gettime() - start_time);

    if(current_time >= 10) {
      if(isDefined(self.sfxloop)) {
        self.sfxloop stoploopsound();
        self.sfxloop delete();
      }

      self makeunusable();
      self delete();
    }
  }
}

function function_31e0b6940a8d1b4b() {
  objweapon = self getcurrentweapon();
  item = self dropitem(objweapon);

  if(!isDefined(item)) {
    return 0;
  }

  item itemweaponsetammo(objweapon.maxammo, 1);
  item sethintdisplayrange(96);
  item setuserange(96);
  item.owner = self;
  item.targetname = "dropped_weapon";
  item.objweapon = objweapon;
  item thread weapons::watchpickup(self);
  item thread weapons::deletepickupafterawhile();
}

function giveweapon_vortex(objweapon) {
  assert(isweapon(objweapon));
  var_fbf52781a23e4114 = objweapon getnoaltweapon();
  currentweapon = self getcurrentweapon();

  if(self hasweapon(objweapon)) {
    ammoinclip = self getweaponammoclip(objweapon);

    if(ammoinclip > 0) {
      self dropitem(objweapon);
      inventory_utility::_giveweapon(var_fbf52781a23e4114);
    } else if(!issubstr(currentweapon.basename, objweapon.basename)) {
      inventory_utility::_takeweapon(objweapon);
      inventory_utility::_giveweapon(var_fbf52781a23e4114);
    }

    var_bc2b88d7f86c136e = self getweaponammoclip(currentweapon) == 0;
    var_1f5413729b80918a = issubstr(currentweapon.basename, "iw9_me_fists_mp");

    if(var_1f5413729b80918a || var_bc2b88d7f86c136e) {
      inventory_utility::_switchtoweapon(var_fbf52781a23e4114);
    }

    self setweaponammoclip(var_fbf52781a23e4114, var_fbf52781a23e4114.maxammo);
    return;
  }
}

function function_2d6b9f279d8f1ff3(params, death_drop) {
  if(death_drop) {
    loc = params.victim;
  } else {
    loc = params.origin;
  }

  weaponoffset = (0, 0, 36);
  targetposworld = loc.origin + weaponoffset;
  targetposangles = (loc.angles[0], loc.angles[1], loc.angles[2]);
  var_5534ee0990246282 = (0, -5, 0);
  weapon_rootname = getrandomspawnweapon_vortex();

  if(isDefined(weapon_rootname)) {
    weapon = weapon_utility::function_d2c8356dc369d9ce(weapon_rootname);

    if(!isweapon(weapon)) {
      assertmsg("<dev string:x5c>");
      return;
    }
  } else {
    assertmsg("<dev string:x96>");
    return;
  }

  weapon_pickup = function_2535619d314c1099(weapon, targetposworld, targetposangles);
  var_cd42b2a7832a77a8 = weapon_pickup localtoworldcoords(var_5534ee0990246282);
  weapon_pickup.origin = var_cd42b2a7832a77a8;
  var_177018b3984d2e6a = (0, 0.5, 0);
  targetposworld = weapon_pickup localtoworldcoords(var_177018b3984d2e6a);
  var_c6ec37af26231409 = 0.2;
  weapon_pickup moveTo(targetposworld, var_c6ec37af26231409);
  weapon_pickup hudoutlineenable("outline_nodepth_green");
  weapon_pickup makeusable();
  weapon_pickup sethinttag("tag_origin");
  weapon_pickup setuseholdduration("duration_short");
  playsoundatpos(targetposworld, "jup_arcade_weapon_drop");
  weapon_pickup.sfxloop = spawn("script_model", targetposworld);
  weapon_pickup.sfxloop playLoopSound("jup_arcade_weapon_lp");
  weapon_pickup thread function_79fc1d6b1b55f4da();
  weapon_pickup thread weapon_trigger_think(weapon);
}

function function_e0408fd6218c6cf3(loc) {
  weaponoffset = (0, 0, 26);
  targetposworld = loc.origin + weaponoffset;
  targetposangles = loc.angles + (0, 0, 90);
  var_c6ec37af26231409 = 0.2;
  weapon = function_1df0af43405e047d();

  if(!isDefined(weapon)) {
    assertmsg("<dev string:xc5>");
    return;
  }

  weapon_pickup = function_2535619d314c1099(weapon, targetposworld, targetposangles);
  weapon_pickup moveTo(targetposworld, var_c6ec37af26231409);
  weapon_pickup makeusable();
  weapon_pickup sethinttag("tag_origin");
  weapon_pickup setuseholdduration("duration_short");
  weapon_pickup hudoutlineenable("outline_nodepth_green");
  weapon_pickup thread weapon_trigger_think(weapon, loc);
  playsoundatpos(targetposworld, "jup_arcade_weapon_drop");
  weapon_pickup.sfxloop = spawn("script_model", targetposworld);
  weapon_pickup.sfxloop playLoopSound("jup_arcade_weapon_lp");
  level.vortexfx = spawnfx(level._effect["vfx_arc_pickup"], loc.origin + (0, 0, 23));
  triggerfx(level.vortexfx);
  loc thread function_d5b55ae0cdd9a97d(loc);
}

function function_40a121860bf4b992(params, death_drop) {
  if(death_drop) {
    loc = params.victim;
  } else {
    loc = params.origin;
  }

  itemoffset = (0, 0, 36);
  targetposworld = loc.origin + itemoffset;
  var_5534ee0990246282 = (0, -5, 0);
  item = spawn("script_model", targetposworld);
  item setModel("military_dogtags_iw9_blue");
  var_cd42b2a7832a77a8 = item localtoworldcoords(var_5534ee0990246282);
  item.origin = var_cd42b2a7832a77a8;
  var_177018b3984d2e6a = (0, 0.5, 0);
  targetposworld = item localtoworldcoords(var_177018b3984d2e6a);
  var_c6ec37af26231409 = 0.2;
  item moveTo(targetposworld, var_c6ec37af26231409);
  item makeusable();
  item hudoutlineenable("outline_nodepth_green");
  playsoundatpos(targetposworld, "jup_arcade_powerup_drop");
  item.sfxloop = spawn("script_model", targetposworld);
  item.sfxloop playLoopSound("jup_arcade_powerup_lp");
  itemtype = function_cfbe3f182330d463();
  item thread function_3b639844279045d3(itemtype);
}

function function_cfbe3f182330d463() {
  powerup_list = ["unlimited_grenade", "unlimited_ammo", "aoe_drop_damage", "force_field"];
  key = utility::random_key(powerup_list);

  if(isDefined(powerup_list[key])) {
    return powerup_list[key];
  }
}

function apply_powerup(powerup_type) {
  switch (powerup_type) {
    case #"hash_ac736f279bf91dc5":
      thread function_fe8627470524e057();
      break;
    case #"hash_57ebf8ef67187ec7":
      thread function_3205e10540038ecd();
      break;
    case #"hash_4af08d383fb772cb":
      thread function_dc5bf808521e2031();
      break;
    case #"hash_2c9395bfba7d8880":
      thread function_78b66434c5530a5e();
      break;
    default:
      return;
  }
}

function function_fe8627470524e057() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");

  if(getdvarint(@ "unlimited_grenade_killswitch", 0) == 1) {
    return;
  }

  thread hud_message::showsplash("arcade_unlimited_frag");
  replace_equip = undefined;

  if(!equipment_mp::hasequipment("equip_frag")) {
    equipment_ref = equipment_mp::getcurrentequipment("primary");
    start_ammo = equipment_mp::getequipmentstartammo(equipment_ref);
    replace_equip = 1;
    equipment_mp::giveequipment("equip_frag", "primary");
  }

  equipment_mp::incrementequipmentslotammo("primary", 9999);
  wait 20;
  equipment_mp::decrementequipmentslotammo("primary");
  self playlocalsound("jup_arcade_powerup_expire");

  if(isDefined(replace_equip)) {
    equipment_mp::giveequipment(equipment_ref, "primary");
    equipment_mp::setequipmentammo(equipment_ref, start_ammo);
  }
}

function function_3205e10540038ecd() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");

  if(getdvarint(@ "unlimited_ammo_killswitch", 0) == 1) {
    return;
  }

  thread hud_message::showsplash("arcade_unlimited_ammo");
  thread weapon::infiniteammothread(0.5);
  wait 15;
  thread weapon::stopinfiniteammothread();
  self playlocalsound("jup_arcade_powerup_expire");
}

function function_dc5bf808521e2031() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");

  if(getdvarint(@ "force_field_killswitch", 0) == 1) {
    return;
  }

  thread hud_message::showsplash("arcade_force_field");
  self.force_field = 1;
  self.force_field_health = 300;
  shield = playFXOnTag(utility::getfx("arcade_force_field_on"), self, "j_mainroot");
  self setscriptablepartstate("conf_v_super_speed_fx", "super_speed_on");
  self waittill(#"hash_350d523776a874db");
  stopFXOnTag(utility::getfx("arcade_force_field_on"), self, "j_mainroot");
  shield_damaged = playFXOnTag(utility::getfx("arcade_force_field_damaged"), self, "j_mainroot");
  self waittill(#"hash_ea6c4b348069755b");
  stopFXOnTag(utility::getfx("arcade_force_field_damaged"), self, "j_mainroot");
  shield_break = playFXOnTag(utility::getfx("arcade_force_field_break"), self, "j_mainroot");
  self setscriptablepartstate("conf_v_super_speed_fx", "super_speed_off");
  self.force_field = 0;
}

function function_86f96ac3a260d307(einflictor, eattacker, victim, idamage, idflags, smeansofdeath, fdistance, objweapon, vpoint, vdir, shitloc, psoffsettime, modelindex, partname, var_2300d396e46c0fe7, var_cdd29ad5d1362c2) {
  if(victim.force_field) {
    victim.force_field_health -= idamage;

    if(victim.force_field_health <= 150) {
      victim notify(#"hash_350d523776a874db");
    }

    if(victim.force_field_health <= 0) {
      victim notify(#"hash_ea6c4b348069755b");
    }

    return true;
  }

  return false;
}

function function_78b66434c5530a5e() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"hash_189d8521fe134d8a");

  if(getdvarint(@ "hash_a608897998bad970", 0) == 1) {
    return;
  }

  thread hud_message::showsplash("arcade_aoe_drop_damage");
  self.herodrop = 0;
  thread function_3872622ffbb08366();
  thread function_494bd6d1f10118f6();

  while(true) {
    thread function_f7f5b7400d921739();
    self waittill(#"hash_76158f9795c6f611");

    if(!self.herodrop) {
      self.herodrop = 1;
      self radiusdamage(self.origin, 200, 300, 100, self, "MOD_CRUSH");
      thread function_76f8fb268357e2de();
    }

    waitframe();
  }
}

function function_494bd6d1f10118f6(var_8094e96fb3468a75) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"hash_189d8521fe134d8a");
  self.var_7bd7c1cdaac36207 = 0;
  start_time = gettime();
  current_time = 0;

  while(true) {
    waitframe();
    current_time = utility::function_6f5d2e1f1ff70482(gettime() - start_time);

    if(current_time >= 40) {
      self playlocalsound("jup_arcade_powerup_expire");
      self notify(#"hash_189d8521fe134d8a");
      return;
    }
  }
}

function function_3872622ffbb08366() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"hash_189d8521fe134d8a");
  var_e0c6ec148bd7e9f4 = 0;

  while(true) {
    if(self isdiving() || self isjumping()) {
      if(!var_e0c6ec148bd7e9f4) {
        var_e0c6ec148bd7e9f4 = 1;
      }

      if(self isonground() && var_e0c6ec148bd7e9f4) {
        self notify(#"hash_76158f9795c6f611");
        var_e0c6ec148bd7e9f4 = 0;

        while(self isdiving() || self isjumping()) {
          wait 0.1;
        }
      }
    } else if(self isparachuting() || self isinfreefall()) {
      var_e0c6ec148bd7e9f4 = 0;
    } else if(var_e0c6ec148bd7e9f4) {
      self notify(#"hash_76158f9795c6f611");
      var_e0c6ec148bd7e9f4 = 0;
    }

    waitframe();
  }
}

function function_76f8fb268357e2de() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"hash_189d8521fe134d8a");
  self setscriptablepartstate("heroDiveVfx", "impact", 0);
  wait 1;
  self setscriptablepartstate("heroDiveVfx", "off", 0);
  self.herodrop = 0;
}

function function_f7f5b7400d921739() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"hash_189d8521fe134d8a");
  self endon(#"hash_76158f9795c6f611");
  droploop = 0;
  var_6db36452433e1d8 = 0.5;
  delaycounter = var_6db36452433e1d8;
  var_41652c8314b5014d = getdvarint(@ "bg_falldamageminheight");

  if(!isDefined(var_41652c8314b5014d)) {
    var_41652c8314b5014d = 225;
  }

  while(true) {
    if(function_5b7a30f052ec8aea()) {
      delaycounter -= level.framedurationseconds;

      if(delaycounter <= 0) {
        delaycounter = 0;

        if(!droploop) {
          var_5af4a1560001bee = trace::ray_trace_passed(self.origin, self.origin - (0, 0, var_41652c8314b5014d), self);

          if(var_5af4a1560001bee) {
            droploop = 1;
            self setscriptablepartstate("heroDiveVfx", "falling", 0);
          }
        }
      }
    } else if(droploop && !self.herodrop) {
      droploop = 0;
      delaycounter = var_6db36452433e1d8;
      self setscriptablepartstate("heroDiveVfx", "off", 0);
    }

    waitframe();
  }
}

function function_5b7a30f052ec8aea() {
  if(self ismantling()) {
    return false;
  }

  if(self isonladder()) {
    return false;
  }

  if(vehicle::is_in_vehicle()) {
    return false;
  }

  if(!self isonground()) {
    if(self isparachuting()) {
      return false;
    }

    if(self isswimming()) {
      return false;
    }

    return true;
  }

  return false;
}

function function_d5b55ae0cdd9a97d(loc) {
  level endon(#"game_ended");
  self endon(#"game_ended");
  self waittill(#"hash_373f27f73fcc1942");
  wait 20;
  function_e0408fd6218c6cf3(loc);
}

function function_88323e4d98ac494c() {
  locs = utility::getStructArray("weapon_pickup", "targetname");
  assert(locs.size > 0, "<dev string:xed>");

  if(level.mapname == "mp_shoothouse2") {
    foreach(loc in locs) {
      if(loc.script_label == "pball") {
        function_e0408fd6218c6cf3(loc);
      }
    }

    return;
  }

  foreach(loc in locs) {
    if(loc.script_label == "1" || loc.script_label == "2" || loc.script_label == "3" || loc.script_label == "4" || loc.script_label == "5") {
      function_e0408fd6218c6cf3(loc);
    }
  }
}

function function_8937f899fd7b241a() {
  level waittill(#"game_ended");
  wait 3;
  audio_utility::snd_transient_unload("jup_mode_shared_vortex");
}