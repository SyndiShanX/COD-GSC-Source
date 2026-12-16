/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\equipment\ammo_box.gsc
*********************************************/

#using scripts\mp\killstreaks\juggernaut.gsc;
#using scripts\common\interactive;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\weapon;
#using scripts\mp\analyticslog;
#using scripts\mp\damage;
#using scripts\mp\emp_debuff;
#using scripts\mp\entityheadicons;
#using scripts\mp\equipment\support_box;
#using scripts\mp\hostmigration;
#using scripts\mp\movers;
#using scripts\mp\supers;
#using scripts\mp\utility\damage;
#using scripts\mp\utility\game_utility;
#using scripts\mp\utility\inventory_utility;
#using scripts\mp\utility\join_team_aggregator;
#using scripts\mp\utility\outline;
#using scripts\mp\utility\player;
#using scripts\mp\utility\player_utility;
#using scripts\mp\utility\points;
#using scripts\mp\utility\usability;
#using scripts\mp\utility\weapon;
#using scripts\mp\weapons;

#namespace ammo_box;

function ammobox_init() {
  level.allammoboxes = [];
  interactive::interactive_addusedcallback(&ammobox_usedcallback, "equip_ammo_box");
  join_team_aggregator::registeronplayerjointeamcallback(&ammobox_updateheadicononjointeam);
  level._effect["weapon_box_impact"] = loadfxasset("vfx_iw9_strk_smoke_signal_carepkg_landing_dust");
  level._effect["vfx_iw8_mp_perk_weapon_drop_destr"] = loadfxasset("vfx_iw8_mp_perk_weapon_drop_destr");
  level.ammoboxweapons = spawnStruct();
  level.ammoboxweapons.weapons = [];
  level.ammoboxweapons.probabilities = [];
  hasnvg = utility::function_2a082dafe6f4bd5b();
  ammobox_addrandomweapon("weapon_assault", hasnvg);
  ammobox_addrandomweapon("weapon_assault", hasnvg);
  ammobox_addrandomweapon("weapon_battle", hasnvg);
  ammobox_addrandomweapon("weapon_smg", hasnvg);
  ammobox_addrandomweapon("weapon_smg", hasnvg);
  ammobox_addrandomweapon("weapon_lmg", hasnvg);
  ammobox_addrandomweapon("weapon_lmg", hasnvg);
  ammobox_addrandomweapon("weapon_sniper", hasnvg);
  ammobox_addrandomweapon("weapon_dmr", hasnvg);
  ammobox_addrandomweapon("weapon_shotgun", hasnvg);
  ammobox_addrandomweapon("weapon_pistol", hasnvg);
  totalprobability = 0;

  foreach(probability in level.ammoboxweapons.probabilities) {
    totalprobability += probability;
  }

  level.ammoboxweapons.totalprobability = totalprobability;

  setdevdvarifuninitialized(@ "hash_dda56d67bc308c3e", 0);
  level thread function_85adfac28e31117c();
}

function ammobox_addrandomweapon(weapongroup, hasnvg) {
  randomweapon = weapon::getrandomweaponfromgroup(weapongroup);
  var_ba7d2b302d6ae466 = weapon::buildweapon(randomweapon, undefined, undefined, undefined, undefined, undefined, undefined, undefined, hasnvg);
  numattachments = randomintrange(2, 8);

  for(i = 0; i < numattachments; i++) {
    attachment = weapons::getrandomgraverobberattachment(var_ba7d2b302d6ae466);

    if(!isDefined(attachment)) {
      break;
    }

    newweaponobj = weapons::addattachmenttoweapon(var_ba7d2b302d6ae466, attachment);

    if(isDefined(newweaponobj)) {
      var_ba7d2b302d6ae466 = newweaponobj;
    }
  }

  if(isDefined(var_ba7d2b302d6ae466)) {
    ammobox_addboxweapon(var_ba7d2b302d6ae466, 10);
  }
}

function ammobox_updateheadicononjointeam(player) {
  foreach(ammobox in level.allammoboxes) {
    if(isDefined(ammobox)) {
      ammobox support_box::supportbox_updateheadicon(player);
    }
  }
}

function ammobox_addboxweapon(weaponobj, probability) {
  assert(isDefined(weaponobj));
  currentindex = level.ammoboxweapons.weapons.size;
  fullweaponname = getcompleteweaponname(weaponobj);
  var_55f787ddff5fc949 = "";
  attachmenttoks = strtok(fullweaponname, "+");
  var_55f787ddff5fc949 = attachmenttoks[0];

  for(i = 1; i < attachmenttoks.size; i++) {
    tok = attachmenttoks[i];
    varianttoks = strtok(tok, "|");
    var_55f787ddff5fc949 += "+" + varianttoks[0];
  }

  var_724a93f00fbce5bf = makeweaponfromstring(var_55f787ddff5fc949);
  level.ammoboxweapons.weapons[currentindex] = var_724a93f00fbce5bf;
  level.ammoboxweapons.probabilities[currentindex] = probability;
}

function ammobox_settled(grenade) {
  grenade thread ammobox_watchdisownedtimeout();
  self setscriptablepartstate("visibility", "show", 0);

  if(true) {
    thread weapons::outlineequipmentforowner(grenade);
  }

  grenade.issuper = 1;
  weapons::onequipmentplanted(grenade, "equip_ammo_box", &ammobox_destroy);
  level.allammoboxes[grenade getentitynumber()] = grenade;
  grenade emp_debuff::set_apply_emp_callback(&ammobox_empapplied);

  if(level.killstreak_emp_initialized) {
    grenade.ksempapplycallback = &ammobox_empapplied;
  }

  grenade ammobox_makedamageable();

  if(!game_utility::function_d3f8957534dc62af()) {
    grenade ammobox_addheadicon();
  }

  grenade thread ammobox_preloadweapons();
  grenade thread ammobox_makeusable();
}

function ammobox_destroy() {
  thread ammobox_delete(0, 0);
}

function ammobox_delete(deletiondelay, wasdestroyed) {
  self notify(#"death");
  self.isdestroyed = 1;
  self setCanDamage(0);

  if(isDefined(self.owner)) {
    self.owner weapons::removeequip(self);
  }

  ammobox_removeheadicon();
  ammobox_makeunusable();
  analyticslog::logevent_fieldupgradeexpired(self.owner, self.superid, self.usedcount, istrue(wasdestroyed));

  if(self isscriptable()) {
    self setscriptablepartstate("effects", "destroy", 0);
  } else if(utility::fxexists("vfx_iw8_mp_perk_weapon_drop_destr")) {
    effectid = utility::getfx("vfx_iw8_mp_perk_weapon_drop_destr");
    origin = self.origin;
    forward = anglesToForward(self.angles);
    up = anglestoup(self.angles);
    playFX(effectid, origin, forward, up);
  }

  self playSound("mp_equip_box_destroyed");
  wait deletiondelay;

  if(isDefined(self)) {
    self delete();
  }
}

function ammobox_preloadweapons() {
  preloadheight = 60;
  preloadradius = 256;
  preloadtrigger = spawn("trigger_radius", self.origin, 0, preloadradius, preloadheight);
  ammobox_internalpreloadweapons(preloadtrigger);
  preloadtrigger delete();
}

function ammobox_internalpreloadweapons(preloadtrigger) {
  self endon(#"death");

  while(true) {
    preloadtrigger waittill(#"trigger", player);

    if(!isPlayer(player)) {
      continue;
    }

    if(isDefined(self.playersused[player getentitynumber()])) {
      continue;
    }

    bufferedweapon = ammobox_getbufferedweapon(player);
    loadweapons = [bufferedweapon];
    ammobox_checkclearbufferedattachmentweapon(player);
    bufferedattachmentweapon = ammobox_getbufferedattachmentweapon(player);

    if(isDefined(bufferedattachmentweapon)) {
      loadweapons[loadweapons.size] = bufferedattachmentweapon;
    }

    player loadweaponsforplayer(loadweapons, 1);
  }
}

function ammobox_makeusable() {
  interactive::interactive_addusedcallbacktoentity("equip_ammo_box");
  self.usedcount = 0;
  self.playersused = [];
  usability::maketeamusable(self.team);
  self enablemissilehint(1);
  self setCursorHint("HINT_NOICON");
  self setHintString(&"equipment_hints/ammo_box_use");
  self setuserange(128);
  self setuseholdduration("duration_none");
  self sethinttag("tag_hint");
  thread ammobox_watchallplayeruse();
}

function ammobox_makeunusable() {
  self notify(#"supportbox_makeunusable");
  interactive::interactive_removeusedcallbackfromentity();
  self makeunusable();
  self.playersused = undefined;
}

function ammobox_watchallplayeruse() {
  self endon(#"death");
  self endon(#"supportbox_makeunusable");
  var_d94c20f799b7a19a = gettime();

  while(true) {
    ammobox_updateplayersused();

    if(gettime() >= var_d94c20f799b7a19a) {
      ammobox_updateplayerusevisibility();
      var_d94c20f799b7a19a = gettime() + 150;
    }

    waitframe();
  }
}

function ammobox_updateplayerusevisibility() {
  nearplayers = utility::playersnear(self.origin, 300);

  foreach(player in nearplayers) {
    if(isDefined(player)) {
      if(!ammobox_playercanuse(player)) {
        self disableplayeruse(player);
        continue;
      }

      self enableplayeruse(player);
    }
  }
}

function ammobox_updateplayersused() {
  foreach(player in self.playersused) {
    if(isDefined(player)) {
      entnum = player getentitynumber();

      if(!player::isreallyalive(player) && isDefined(self.playersused[entnum])) {
        self.playersused[entnum] = undefined;
        support_box::supportbox_updateheadicon(player);
      }
    }
  }
}

function ammobox_playercanuse(player) {
  if(!player::isreallyalive(player)) {
    return false;
  }

  if(!player val::get("crate_use")) {
    return false;
  }

  if(isDefined(self.playersused[player getentitynumber()])) {
    return false;
  }

  if(player_utility::playersareenemies(player, self.owner)) {
    return false;
  }

  return true;
}

function ammobox_onplayerholduse(player) {
  currentweapon = player.lastdroppableweaponobj;

  if(isDefined(player.minigunprevweaponobject)) {
    currentweapon = player.minigunprevweaponobject;
    player juggernaut::dropjuggernautweapon("used_ammo_box", player.miniprevweaponobject);
  }

  newweapon = ammobox_getbufferedweapon(player);
  ammobox_clearbufferedweapon(player);

  if(player.lastweaponobj.basename != "iw9_cyberemp_mp") {
    numprimaries = player.primaryweapons.size;

    if(!player hasweapon(level.defaultfist) || numprimaries > 1) {
      player inventory_utility::_takeweapon(currentweapon);
    }
  }

  player inventory_utility::_giveweapon(newweapon);
  player inventory_utility::_switchtoweaponimmediate(newweapon);

  if(player.lastweaponobj.basename == "iw9_cyberemp_mp") {
    previousweapon = player.lastdroppableweaponobj;
    player inventory_utility::_takeweapon(previousweapon);
  }

  player playlocalsound("iw9_support_box_use");
  weapon::fixupplayerweapons(player, newweapon);
  return true;
}

function ammobox_getbufferedplayerdata(player) {
  if(!isDefined(player.bufferedammoboxdata)) {
    var_af024d32daaa76f5 = spawnStruct();
    var_af024d32daaa76f5.buffered = undefined;
    var_af024d32daaa76f5.last = undefined;
    var_af024d32daaa76f5.attachment = undefined;
    var_af024d32daaa76f5.attachmentweapon = undefined;
    var_af024d32daaa76f5.attachmentsourceweapon = undefined;
    player.bufferedammoboxdata = var_af024d32daaa76f5;
  }

  return player.bufferedammoboxdata;
}

function ammobox_getbufferedweapon(player) {
  var_af024d32daaa76f5 = ammobox_getbufferedplayerdata(player);

  if(!isDefined(var_af024d32daaa76f5.buffered)) {
    maxattempts = 10;
    safetyvalve = 0;
    randomweapon = undefined;
    primaries = player inventory_utility::getcurrentprimaryweaponsminusalt();

    while(safetyvalve < maxattempts) {
      randomweapon = ammobox_getrandomweapon();

      if(ammobox_isvalidrandomweapon(randomweapon, var_af024d32daaa76f5.last, primaries)) {
        break;
      }

      safetyvalve++;
    }

    assert(safetyvalve < maxattempts, "<dev string:x24>" + maxattempts + "<dev string:x5c>");
    var_af024d32daaa76f5.buffered = randomweapon;
  }

  return var_af024d32daaa76f5.buffered;
}

function ammobox_getbufferedattachment(player) {
  var_af024d32daaa76f5 = ammobox_getbufferedplayerdata(player);

  if(!isDefined(var_af024d32daaa76f5.attachment)) {
    objweapon = player getcurrentprimaryweapon();

    if(!isDefined(objweapon)) {
      return;
    }

    if(!ammobox_canweaponuserandomattachments(objweapon)) {
      return;
    }

    if(!ammobox_canweaponacceptmoreattachments(objweapon)) {
      return;
    }

    randomattachment = weapons::getrandomgraverobberattachment(objweapon);

    if(!isDefined(randomattachment)) {
      return;
    }

    var_af024d32daaa76f5.attachment = randomattachment;
  }

  return var_af024d32daaa76f5.attachment;
}

function ammobox_getbufferedattachmentweapon(player) {
  ammobox_bufferedattachmentweapon(player);
  var_af024d32daaa76f5 = ammobox_getbufferedplayerdata(player);
  return var_af024d32daaa76f5.attachmentweapon;
}

function ammobox_getbufferedattachmentsourceweapon(player) {
  ammobox_bufferedattachmentweapon(player);
  var_af024d32daaa76f5 = ammobox_getbufferedplayerdata(player);
  return var_af024d32daaa76f5.attachmentsourceweapon;
}

function ammobox_bufferedattachmentweapon(player) {
  var_af024d32daaa76f5 = ammobox_getbufferedplayerdata(player);

  if(!isDefined(var_af024d32daaa76f5.attachmentweapon)) {
    bufferedattachment = ammobox_getbufferedattachment(player);

    if(!isDefined(bufferedattachment)) {
      return;
    }

    oldweapon = player getcurrentprimaryweapon();
    newweapon = weapons::addattachmenttoweapon(oldweapon, bufferedattachment);
    assert(isDefined(newweapon), oldweapon.basename + "<dev string:x64>" + bufferedattachment);

    if(isDefined(newweapon)) {
      var_af024d32daaa76f5.attachmentsourceweapon = oldweapon;
      var_af024d32daaa76f5.attachmentweapon = newweapon;
    }
  }
}

function ammobox_clearbufferedweapon(player) {
  var_af024d32daaa76f5 = ammobox_getbufferedplayerdata(player);
  var_af024d32daaa76f5.last = var_af024d32daaa76f5.buffered;
  var_af024d32daaa76f5.buffered = undefined;
}

function ammobox_clearbufferedattachmentweapon(player) {
  var_af024d32daaa76f5 = ammobox_getbufferedplayerdata(player);
  var_af024d32daaa76f5.attachment = undefined;
  var_af024d32daaa76f5.attachmentweapon = undefined;
  var_af024d32daaa76f5.attachmentsourceweapon = undefined;
}

function ammobox_checkclearbufferedattachmentweapon(player) {
  sourceweapon = ammobox_getbufferedattachmentsourceweapon(player);
  shouldclear = 0;

  if(!isDefined(sourceweapon)) {
    shouldclear = 1;
  } else {
    currentweapon = player getcurrentprimaryweapon();

    if(!isDefined(currentweapon)) {
      shouldclear = 1;
    } else {
      sourceweaponname = weapon::getweaponfullname(sourceweapon);
      currentweaponname = weapon::getweaponfullname(currentweapon);
      shouldclear = sourceweaponname != currentweaponname;
    }
  }

  if(shouldclear) {
    ammobox_clearbufferedattachmentweapon(player);
  }
}

function ammobox_isvalidrandomweapon(randomweapon, lastweapon, primaries) {
  if(randomweapon == lastweapon) {
    return false;
  }

  foreach(primary in primaries) {
    if(primary.basename == randomweapon.basename) {
      return false;
    }
  }

  return true;
}

function ammobox_getrandomweapon() {
  randomindex = randomint(level.ammoboxweapons.totalprobability);
  runningtotal = 0;
  selectedweapon = undefined;

  for(i = 0; i < level.ammoboxweapons.weapons.size; i++) {
    runningtotal += level.ammoboxweapons.probabilities[i];

    if(runningtotal > randomindex) {
      return level.ammoboxweapons.weapons[i];
    }
  }

  assert(isDefined(selectedweapon), "<dev string:xa3>");
}

function ammobox_onplayeruse(player) {
  objweapon = player getcurrentweapon();

  if(!ammobox_canweaponuserandomattachments(objweapon)) {
    if(utility::issharedfuncdefined(#"hud", #"showerrormessage")) {
      player[[utility::getsharedfunc(#"hud", #"showerrormessage")]](%"mp/weapon_drop_incompat");
    }

    return false;
  }

  if(!ammobox_canweaponacceptmoreattachments(objweapon)) {
    if(utility::issharedfuncdefined(#"hud", #"showerrormessage")) {
      player[[utility::getsharedfunc(#"hud", #"showerrormessage")]](%"mp/weapon_drop_too_many_attachments");
    }

    return false;
  }

  results = player ammobox_giverandomattachment(objweapon);

  if(!results) {
    if(utility::issharedfuncdefined(#"hud", #"showerrormessage")) {
      player[[utility::getsharedfunc(#"hud", #"showerrormessage")]](%"mp/weapon_drop_too_many_attachments");
    }

    return false;
  }

  return true;
}

function ammobox_canweaponuserandomattachments(objweapon) {
  if(!weapon::iscacprimaryorsecondary(objweapon) || weapon::issinglehitweapon(objweapon) || weapon::ismeleeonly(objweapon)) {
    return false;
  }

  return true;
}

function ammobox_canweaponacceptmoreattachments(objweapon) {
  attachments = getweaponattachments(objweapon);
  attachmentcount = 0;

  foreach(attachment in attachments) {
    if(!weapon::attachmentisselectable(objweapon, attachment)) {
      continue;
    }

    attachmentcount++;
  }

  return attachmentcount < 8;
}

function ammobox_giverandomattachment(objweapon) {
  if(!isDefined(objweapon)) {
    return false;
  }

  randomattachment = ammobox_getbufferedattachment(self);
  newweaponobj = ammobox_getbufferedattachmentweapon(self);

  if(isDefined(newweaponobj)) {
    ammobox_clearbufferedattachmentweapon(self);
    altweaponobj = undefined;
    switchtoalt = undefined;

    if(objweapon.isalternate) {
      altweaponobj = objweapon;
      objweapon = objweapon getnoaltweapon();
      switchtoalt = weapons::shouldweaponsavealtstate(objweapon);
    } else {
      altweaponobj = objweapon getaltweapon();
      switchtoalt = 0;
    }

    var_8af02df24ab529a4 = newweaponobj getaltweapon();
    mainstockammo = self getweaponammostock(objweapon);
    var_2b2a96cf5e0949e4 = self getweaponammoclip(objweapon, "left");
    var_5ff04e1c4febf1f5 = self getweaponammoclip(objweapon, "right");
    altammotype = self getammotype(altweaponobj);
    altstockammo = self getweaponammostock(altweaponobj);
    var_23ce0d9eafa8b81a = self getweaponammoclip(altweaponobj, "left");
    var_d791feef173fa7f3 = self getweaponammoclip(altweaponobj, "right");
    var_5d8cc93233d1451a = switchtoalt ? var_8af02df24ab529a4 : newweaponobj;
    inventory_utility::_takeweapon(objweapon);
    inventory_utility::_giveweapon(var_5d8cc93233d1451a, -1, 0, 0);
    inventory_utility::_switchtoweaponimmediate(var_5d8cc93233d1451a);
    weapon::fixupplayerweapons(self, var_5d8cc93233d1451a);
    self setweaponammostock(newweaponobj, mainstockammo);
    self setweaponammoclip(newweaponobj, var_2b2a96cf5e0949e4, "left");
    self setweaponammoclip(newweaponobj, var_5ff04e1c4febf1f5, "right");
    var_60d0ba0234acf87d = self getammotype(var_8af02df24ab529a4);

    if(altammotype == var_60d0ba0234acf87d) {
      self setweaponammostock(var_8af02df24ab529a4, altstockammo);
      self setweaponammoclip(var_8af02df24ab529a4, var_23ce0d9eafa8b81a, "left");
      self setweaponammoclip(var_8af02df24ab529a4, var_d791feef173fa7f3, "right");
    }

    wait 0.2;
    self playlocalsound("attachment_pickup");
    currentattachments = getweaponattachments(newweaponobj);
    attachmentindex = function_f02c63b99c9614c9(currentattachments, randomattachment);

    if(!isDefined(attachmentindex)) {
      assertmsg("<dev string:xf8>");
    } else {
      thread ammobox_showattachmentflyout(attachmentindex);
    }

    return true;
  }

  return false;
}

function ammobox_showattachmentflyout(attachmentindex) {
  self endon(#"disconnect");
  pickupindex = attachmentindex + 1;

  if(self.weaponpickupflyoutbit) {
    self.weaponpickupflyoutbit = undefined;
    pickupindex *= -1;
  } else {
    self.weaponpickupflyoutbit = 1;
  }

  self setclientomnvar("ui_weapon_pickup", pickupindex);
  utility::waittill_any_timeout(1, "death");
  self setclientomnvar("ui_weapon_pickup", 0);
}

function ammobox_makedamageable() {
  thread damage::monitordamage(300, "hitequip", &ammobox_handlefataldamage, &ammobox_handledamage);
}

function ammobox_handledamage(data) {
  if(data.meansofdeath == "MOD_IMPACT") {
    return 0;
  }

  isenemydamage = !isDefined(self.owner) || player_utility::playersareenemies(self.owner, data.attacker);
  hits = undefined;

  if(isexplosivedamagemod(data.meansofdeath)) {
    hits = ammobox_explosivedamagetohits(data, isenemydamage);
  } else if(utility::isbulletdamage(data.meansofdeath)) {
    hits = ammobox_bulletdamagetohits(data, isenemydamage);
  }

  if(isDefined(hits)) {
    return int(ceil(min(1, hits / 20) * self.maxhealth));
  }

  return data.damage;
}

function ammobox_handlefataldamage(data) {
  ammobox_givepointsfordeath(data.attacker);
  thread ammobox_destroy();
}

function ammobox_bulletdamagetohits(data, isenemydamage) {
  basehits = damage::isfmjdamage(data.objweapon, data.meansofdeath) && isenemydamage ? 2 : 0;

  if(data.damage > 150) {
    return (basehits + 10);
  }

  if(data.damage >= 80) {
    return (basehits + 5);
  }

  if(data.damage >= 30) {
    return (basehits + 2);
  }

  return basehits + 1;
}

function ammobox_explosivedamagetohits(data, isenemydamage) {
  if(data.damage > 200) {
    return 20;
  }

  if(data.damage > 70) {
    return 10;
  }

  if(data.damage > 30) {
    return 7;
  }

  return 2;
}

function ammobox_removeowneroutline() {
  if(isDefined(self.outlineid)) {
    outline::outlinedisable(self.outlineid, self);
  }
}

function ammobox_addheadicon() {
  self.headiconbox = entityheadicons::setheadicon_singleimage([], "hud_icon_fieldupgrade_weapon_drop", 20, 1, 1000, 100, undefined, 1);
  self.headiconfaction = entityheadicons::setheadicon_equipment(self);
  support_box::supportbox_updateheadiconallplayers();
}

function ammobox_removeheadicon() {
  if(isDefined(self.headiconbox)) {
    entityheadicons::setheadicon_deleteicon(self.headiconbox);
    self.headiconbox = undefined;
  }

  if(isDefined(self.headiconfaction)) {
    entityheadicons::setheadicon_deleteicon(self.headiconfaction);
    self.headiconfaction = undefined;
  }
}

function ammobox_givepointsfordeath(attacker) {
  if(!isDefined(self.owner) || player_utility::playersareenemies(self.owner, attacker)) {
    attacker thread points::doscoreevent(#"destroyed_equipment");
  }
}

function ammobox_givexpforuse(player) {
  if(isDefined(self.owner) && !player_utility::playersareenemies(self.owner, player)) {
    if(self.owner != player) {
      self.owner thread points::doscoreevent(#"weapon_drop_teammate_used");
    }
  }
}

function ammobox_onmovingplatformdeath(data) {
  ammobox_destroy();
}

function ammobox_handlemovingplatforms(stuckto) {
  data = spawnStruct();
  data.linkparent = stuckto;
  data.deathoverridecallback = &ammobox_onmovingplatformdeath;
  data.endonstring = "death";
  thread movers::handle_moving_platforms(data);
}

function ammobox_watchdisownedtimeout() {
  self endon(#"death");
  ammobox_watchdisownedtimeoutinternal();

  if(isDefined(self) && !self.isdestroyed) {
    thread ammobox_destroy();
  }
}

function ammobox_watchdisownedtimeoutinternal() {
  self.owner endon(#"disconnect");
  self.owner endon(#"joined_team");
  self.owner endon(#"joined_spectators");
  level endon(#"game_ended");
  hostmigration::waitlongdurationwithhostmigrationpause(60);
}

function ammobox_empapplied(data) {
  thread ammobox_destroy();
}

function ammobox_usedcallback(entity, player) {
  thread ammobox_tryuse(entity, player);
}

function ammobox_tryuse(entity, player) {
  if(player.isusingammobox) {
    return;
  }

  player.isusingammobox = 1;
  ammobox_tryuseinternal(entity, player);

  if(isDefined(player)) {
    player.isusingammobox = undefined;
  }
}

function ammobox_tryuseinternal(entity, player) {
  level endon(#"game_ended");
  player endon(#"death_or_disconnect");
  entity endon(#"death");
  starttime = gettime();
  usebuttonheld = 1;

  while(gettime() - starttime < 500) {
    if(!player useButtonPressed()) {
      usebuttonheld = 0;
      break;
    }

    waitframe();
  }

  if(player.isjuggernaut) {
    if(utility::issharedfuncdefined(#"hud", #"showerrormessage")) {
      player[[utility::getsharedfunc(#"hud", #"showerrormessage")]](%"killstreaks/jugg_cannot_be_used");
    }

    return;
  }

  if(!entity ammobox_playercanuse(player)) {
    return;
  }

  result = undefined;

  if(usebuttonheld) {
    result = entity ammobox_onplayerholduse(player);
  } else {
    result = entity ammobox_onplayeruse(player);
  }

  if(result) {
    if(isDefined(entity.owner)) {
      if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(entity.owner))) {
        if(isDefined(entity.owner.leaderboarddata["ammoBoxUsed"])) {
          entity.owner.leaderboarddata["ammoBoxUsed"] = entity.owner.leaderboarddata["ammoBoxUsed"] + 1;
        }

        if(isDefined(level.leaderboardfunc["ammoBoxUsed"])) {
          [[level.leaderboardfunc["ammoBoxUsed"]]](entity.owner, 1);
        }

        assert(isint(1) || isfloat(1), "<dev string:x122>");

        if(isDefined(entity.owner.pers["ammoBoxUsed"])) {
          entity.owner.pers["ammoBoxUsed"] = entity.owner.pers["ammoBoxUsed"] + 1;
        }
      }

      entity.owner supers_mp::combatrecordsupermisc("super_weapon_drop");
    }

    entity.usedcount++;
    entity.playersused[player getentitynumber()] = player;
    entity support_box::supportbox_updateheadicon(player);
    entity ammobox_givexpforuse(player);
  }
}

function function_85adfac28e31117c() {
  setdevdvar(@ "hash_dda56d67bc308c3e", 0);

  while(true) {
    if(getdvarint(@ "hash_dda56d67bc308c3e") != 0) {
      setdevdvar(@ "hash_dda56d67bc308c3e", 0);

      if(level.players.size < 1) {
        iprintlnbold("<dev string:x148>");
        continue;
      }

      firstplayer = level.players[0];
      objweapon = firstplayer getcurrentweapon();
      firstplayer ammobox_giverandomattachment(objweapon);
    }

    waitframe();
  }
}

# /