/*************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\br\gametypes\br_public.gsc
*************************************************/

#using script_14d76aa023628152;
#using script_194f8050b4a6d3a1;
#using script_1ade2fa7cae9593d;
#using scripts\mp\br\gametypes\br.gsc;
#using script_32ef8d49c67aaef5;
#using script_49e4a4c208f44b76;
#using scripts\mp\br\gametypes\br_utility.gsc;
#using scripts\mp\br\gametypes\br_c130.gsc;
#using script_4ee44c794c53009e;
#using script_4f9ce8d249a99f4a;
#using scripts\mp\common\equipment\molotov.gsc;
#using scripts\mp\br\gametypes\br_infils_util.gsc;
#using script_6276e85e5a96fa38;
#using script_63a08d721a3267bc;
#using script_785265c2027066bf;
#using script_7cfc6b68c1e1dbb6;
#using script_df8c162c8d4de02;
#using scripts\common\script;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle;
#using scripts\common\vehicle_occupancy;
#using scripts\common\vehicle_spawn;
#using scripts\mp\armor;
#using scripts\mp\codcasterclientmatchdata;
#using scripts\mp\flags;
#using scripts\mp\hud_message;
#using scripts\mp\javelin;
#using scripts\mp\laststand;
#using scripts\mp\meatshield;
#using scripts\mp\operator;

#namespace br_public;

function iswaitingtoentergulag(player) {
  return istrue(player.entergulagwait);
}

function isloadinggulag(player) {
  return istrue(player.gulagloading);
}

function isrespawningfromtoken(player) {
  return istrue(player.respawningfromtoken);
}

function isplayeringulag() {
  return self.jailed || self.gulagarena;
}

function isplayerinorgoingtogulag() {
  return self.jailed || self.gulagarena || self.gulag;
}

function function_200f54779296445e() {
  return isDefined(self) && isDefined(self.arena) && self.arena.goagain;
}

function function_4bbd58f4f9043df3() {
  return istrue(self.wasingulag);
}

function isplayerwaitingresurgencerespawn() {
  return self.respawndelay > 0;
}

function iseligibleforteamrevive() {
  return self.br_iseliminated && !isalive(self) && (!self.gulag || self.var_6aebb152eede315c);
}

function isplayerdead(player) {
  return !player::isreallyalive(player);
}

function function_5a91d8c6c620f983(player) {
  return player.br_iseliminated;
}

function function_73870bd0a4e2894d() {
  if(isusingmatchrulesdata()) {
    return getmatchrulesdata("brData", "gondolaEnabled");
  }

  return 0;
}

function function_9dc52a7da56f6544() {
  if(isusingmatchrulesdata()) {
    return getmatchrulesdata("brData", "trainEnabled");
  }

  return getdvarint(@ "scr_wztrain_enable", 0) > 0;
}

function playeriszombie() {
  return istrue(self.iszombie);
}

function function_f15af281b8fa7b96() {
  return istrue(self.isghost);
}

function watchhealend() {
  self endon(#"hash_d6e8f8a845e8dfe1");
  self endon(#"death_or_disconnect");
  self endon(#"armor_plate_done");
  level endon(#"game_ended");
  childthread heal_removeonplayernotifies();
  childthread heal_removeondamage();
}

function heal_removeonplayernotifies() {
  self notifyonplayercommand("try_heal_cancel", "+weapnext");
  self notifyonplayercommand("try_heal_cancel", "+attack");
  self notifyonplayercommand("try_heal_cancel", "+breath_sprint");
  utility::waittill_any("death", "try_heal_cancel");
  healend();
}

function heal_removeondamage() {
  while(true) {
    self waittill(#"damage", idamage, eattacker, vdir, vpoint, smeansofdeath, smodelname, stagname, spartname, idflags, objweapon);

    if(isbrgamemode() && (smeansofdeath == "MOD_TRIGGER_HURT" || smeansofdeath == "MOD_UNKNOWN")) {
      continue;
    }

    healend();
  }
}

function healend() {
  self notifyonplayercommandremove("try_heal_cancel", "+weapnext");
  self notifyonplayercommandremove("try_heal_cancel", "+attack");
  self notifyonplayercommandremove("try_heal_cancel", "+breath_sprint");
  self notify(#"hash_d6e8f8a845e8dfe1");
}

function removeitemfrominventory(slot) {
  assert(isDefined(self.br_inventory_slots[slot]));
  self.br_inventory_slots[slot] = undefined;
}

function ishelmet(scriptablename) {
  return level.br_pickups.br_itemtype[scriptablename] == #"armor" && issubstr(scriptablename, "helmet");
}

function isarmor(scriptablename) {
  return ishelmet(scriptablename);
}

function isarmorplate(scriptablename) {
  return scriptablename == "brloot_armor_plate";
}

function function_d115f1547e28f0c6(scriptablename) {
  return issubstr(scriptablename, "brloot_plate_carrier") || level.br_pickups.br_itemtype[scriptablename] == #"plate_carrier";
}

function function_ae1ebddb02c177c0(scriptablename) {
  return issubstr(scriptablename, "brloot_voucher");
}

function function_f7d29d5dab587ae1(scriptablename) {
  if(!isDefined(scriptablename)) {
    return 1;
  }

  if(issubstr(scriptablename, "brloot_plate_carrier_2")) {
    return 2;
  }

  if(issubstr(scriptablename, "brloot_plate_carrier_3") || scriptablename == "brloot_plate_carrier_tempered" || scriptablename == "brloot_plate_carrier_high_capacity") {
    return 3;
  }

  return 1;
}

function function_3a7d2e84c32519a9(platesize) {
  if(!isDefined(platesize) || platesize <= 1) {
    return;
  }

  if(platesize == 2) {
    return "brloot_plate_carrier_2";
  }

  if(platesize == 3) {
    return "brloot_plate_carrier_3";
  }
}

function ishealitem(scriptablename) {
  return scriptablename == "brloot_health_bandages" || scriptablename == "brloot_health_firstaid" || scriptablename == "brloot_health_adrenaline";
}

function function_30e089bd6b8992f4(scriptablename) {
  return scriptablename == "brloot_offhand_heartbeatsensor" || scriptablename == "brloot_super_heartbeatsensor";
}

function isequipment(scriptablename) {
  return isarmorplate(scriptablename) || ishealitem(scriptablename) || level.br_pickups.br_itemtype[scriptablename] == #"lethal" || level.br_pickups.br_itemtype[scriptablename] == #"tactical";
}

function isequipmentlethal(scriptablename) {
  return level.br_pickups.br_itemtype[scriptablename] == #"lethal";
}

function isequipmenttactical(scriptablename) {
  return level.br_pickups.br_itemtype[scriptablename] == #"tactical";
}

function isammo(scriptablename) {
  return level.br_pickups.br_itemtype[scriptablename] == #"ammo";
}

function istoken(scriptablename) {
  return level.br_pickups.br_itemtype[scriptablename] == #"token";
}

function iskiosk(scriptablename) {
  return scriptablename == "br_plunder_box" || scriptablename == "br_plunder_box_high_tier" || scriptablename == "br_plunder_box_nocollision";
}

function isdeployablekiosk(scriptablename) {
  return scriptablename == "drone_deployable_kiosk";
}

function isweaponupgrade(scriptablename) {
  return scriptablename == "br_workbench";
}

function function_dea12ed962e61597(scriptablename) {
  return scriptablename == "br_plunder_box_stronghold";
}

function function_3b368f59d476261e(scriptablename) {
  return level.br_pickups.var_830776269adfad31[scriptablename];
}

function function_cf740b33c45bd157(scriptablename) {
  isequipment = isDefined(scriptablename) && isequipment(scriptablename);
  isarmor = isDefined(scriptablename) && isarmor(scriptablename);
  isammo = isDefined(scriptablename) && isammo(scriptablename);
  return isequipment || isarmor || isammo;
}

function playercanplaynotcriticalgesture() {
  if(self isswitchingweapon() || self isreloading() || self ismantling() || self isthrowinggrenade() || self israisingweapon() || self ismeleeing() || player::isplayerads() || self.insertingarmorplate) {
    return false;
  }

  curweap = self getcurrentweapon();

  if(isnullweapon(curweap)) {
    return false;
  }

  return true;
}

function hasrespawntoken() {
  return function_2d9074b461a9f5cb() ? self.hasrespawntoken && isDefined(self.var_ccf5a598b0d5582e) && self.var_ccf5a598b0d5582e > 0 : istrue(self.hasrespawntoken);
}

function function_2d9074b461a9f5cb() {
  return getdvarint(@ "hash_2015fbf6cf89f38c", 0) != 0;
}

function function_ec4d7cb61b4d915e() {
  player = self;

  if(!function_2d9074b461a9f5cb()) {
    return (player.hasrespawntoken ? 1 : 0);
  }

  if(!isDefined(player.var_ccf5a598b0d5582e)) {
    return 0;
  }

  return player.hasrespawntoken ? player.var_ccf5a598b0d5582e : 0;
}

function function_f8e966575e96628e() {
  player = self;

  if(!function_2d9074b461a9f5cb()) {
    return player.hasrespawntoken;
  }

  if(!isDefined(player.var_ccf5a598b0d5582e)) {
    return 0;
  }

  if(player.hasrespawntoken && player.var_ccf5a598b0d5582e >= getdvarint(@ "hash_70e23890d2ce185b", 1)) {
    return 1;
  }

  return 0;
}

function function_70c1f4b75530023f() {
  player = self;
  return istrue(player.var_70c1f4b75530023f);
}

function function_b648dc1bd1363daf() {
  return !level.br_pickups.var_1a2dcc64a08f0324 || level.br_pickups.var_7dc8a97db7af6e3 && isDefined(level.gulag) && level.gulag.shutdown;
}

function function_69153dc21f82c59a(player, scriptablename) {
  if(!(isDefined(player) && isDefined(scriptablename))) {
    return false;
  }

  var_b192feae5dc31484 = function_a62f204c9c901e6f(player);
  return var_b192feae5dc31484 == scriptablename;
}

function function_a62f204c9c901e6f(player) {
  if(!isDefined(player) || !player laststand::hasselfrevivetoken() || !isDefined(player.var_a7ea8e8db5509a19)) {
    return;
  }

  return player.var_a7ea8e8db5509a19.name;
}

function function_af655f4c315d1874(player) {
  if(!isDefined(player) || !player laststand::hasselfrevivetoken() || !isDefined(player.var_a7ea8e8db5509a19)) {
    return;
  }

  return player.var_a7ea8e8db5509a19.perk;
}

function function_d889bda49cd10c98(player) {
  if(!isDefined(player) || !player laststand::hasselfrevivetoken() || !isDefined(player.var_a7ea8e8db5509a19)) {
    return;
  }

  return player.var_a7ea8e8db5509a19.type;
}

function function_f448cf07ef04a61b(scriptablename) {
  if(!isDefined(scriptablename)) {
    return 0;
  }

  switch (scriptablename) {
    case #"hash_b3bbb437bf12b40a":
      return 1;
    default:
      return 0;
  }
}

function function_232a41fcb87530a7(scriptablename) {
  if(!isDefined(scriptablename)) {
    return;
  }

  switch (scriptablename) {
    case #"hash_b3bbb437bf12b40a":
      return "specialty_br_faster_revive";
    default:
      return;
  }
}

function hasplatepouch() {
  player = self;
  return istrue(player.hasplatepouch);
}

function hasspecialistbonus() {
  player = self;
  return istrue(player.hasbrspecialistbonus);
}

function hasaccesscard(specifictype) {
  player = self;

  if(!(isDefined(specifictype) && isDefined(player.accesscard))) {
    return isDefined(player.accesscard);
  }

  return specifictype == player.accesscard;
}

function haskey(lootid) {
  return namespace_b89e5a196c93a093::function_46da5d3784eb9b40(lootid);
}

function cleanac130struct(planestruct) {
  if(isDefined(planestruct.playerslot1)) {
    if(isDefined(planestruct.playerslot1.head)) {
      planestruct.playerslot1.head delete();
    }

    if(isDefined(planestruct.playerslot1.helmet)) {
      planestruct.playerslot1.helmet delete();
    }

    planestruct.playerslot1 delete();
  }

  if(isDefined(planestruct.playerslot2)) {
    if(isDefined(planestruct.playerslot2.head)) {
      planestruct.playerslot2.head delete();
    }

    planestruct.playerslot2 delete();
  }

  if(isDefined(planestruct.playerslot3)) {
    planestruct.playerslot3 delete();
  }

  if(isDefined(planestruct.playerslot4)) {
    planestruct.playerslot4 delete();
  }

  if(isDefined(planestruct.aidoorchief)) {
    planestruct.aidoorchief delete();
  }

  if(isDefined(planestruct.cameraent)) {
    planestruct.cameraent delete();
  }

  if(isDefined(planestruct.cameraentmoving)) {
    planestruct.cameraentmoving delete();
  }

  if(isDefined(planestruct.playerpositionents)) {
    foreach(ent in planestruct.playerpositionents) {
      ent delete();
    }
  }

  if(isDefined(planestruct.cloudcoverfx)) {
    planestruct.cloudcoverfx delete();
  }

  if(isDefined(planestruct.staticc130) && planestruct.staticc130.cleanme) {
    planestruct.staticc130 delete();
  }

  if(isDefined(planestruct.movingc130) && planestruct.movingc130.cleanme) {
    if(planestruct.movingc130.innards.cleanme) {
      planestruct.movingc130.innards delete();
    }

    planestruct.movingc130 delete();
  }
}

function function_c61dc6b780cede50() {
  player = self;
  player function_4bdf2fa26c2d815d();
}

function updatebrscoreboardstat(statname, value) {
  if(!isDefined(value)) {
    script::demoforcesre("<dev string:x24>" + statname);

    return;
  }

  player = self;
  assert(isPlayer(player));
  assert(isstring(statname));
  bitoffset = 0;
  bitwidth = 0;
  infoindex = 0;
  var_b4745ef5fcef3bc9 = 0;

  switch (statname) {
    case #"hash_30a2bd77d6fd595f":
      [bitoffset, bitwidth, infoindex] = [0, 8, 0];
      break;
    case #"hash_80e2211904012a81":
      [bitoffset, bitwidth, infoindex] = [0, 12, 0];
      break;
    case #"hash_b05aede94835bd45":
      [bitoffset, bitwidth, infoindex] = [0, 15, 0];
      break;
    case #"hash_6d7da638af8fecbb":
      [bitoffset, bitwidth, infoindex] = [0, 8, 1];
      break;
    case #"hash_67733e84369e4cb1":
      [bitoffset, bitwidth, infoindex] = [0, 8, 1];
      break;
    case #"hash_b0f342895fb227f9":
      [bitoffset, bitwidth, infoindex] = [8, 7, 1];
      break;
    case #"hash_16a3898de48ed541":
      [bitoffset, bitwidth, infoindex] = [0, 8, 2];
      break;
    case #"hash_ecd8ab7521415233":
      [bitoffset, bitwidth, infoindex] = [8, 4, 2];
      break;
    case #"hash_e806c669b1968751":
      [bitoffset, bitwidth, infoindex] = [12, 3, 2];
      break;
    case #"hash_7423dc1edc0a169a":
      [bitoffset, bitwidth, infoindex] = [15, 1, 2];
      break;
    case #"hash_b90a4e6c283d0c06":
      [bitoffset, bitwidth, infoindex] = [0, 16, 3];
      break;
    case #"hash_f43fd3867872aef3":
      [bitoffset, bitwidth, infoindex] = [0, 10, 4];
      break;
    case #"hash_837c8aaaaaa8c5ab":
      [bitoffset, bitwidth, infoindex] = [10, 6, 4];
      break;
    case #"hash_97c4881805a48fcc":
      [bitoffset, bitwidth, infoindex] = [0, 2, 5];
      break;
    case #"hash_9eaf5b602890d1cf":
      [bitoffset, bitwidth, infoindex] = [2, 5, 5];
      break;
    case #"hash_b2f1c851d3e528be":
      [bitoffset, bitwidth, infoindex] = [7, 3, 5];
      break;
    case #"hash_d51f323231c74144":
      [bitoffset, bitwidth, infoindex] = [10, 1, 5];
      break;
    case #"hash_6b7ae20b0a7395fe":
      [bitoffset, bitwidth, infoindex] = [11, 1, 5];
      break;
    case #"hash_1580ef2bedfde211":
    case #"hash_466dcff665608ca0":
    case #"hash_6f4e7e5330c0b130":
    case #"hash_985d10ac4d0e3bcc":
    case #"hash_a356e771faafb08c":
    case #"hash_a765c47eedad2989":
    case #"hash_f933905aabddd9c7":
      var_b4745ef5fcef3bc9 = 1;
      break;
    default:
      assertmsg("<dev string:x5e>" + statname + "<dev string:x74>");
      return;
  }

  if(getprojectname() == "REW" && value > 1 << bitwidth) {
    return;
  }

  assert(value < 1 << bitwidth || var_b4745ef5fcef3bc9, "<dev string:x8d>" + statname + "<dev string:x9e>" + value + "<dev string:xaa>");
  player packstatintoextrainfo(value, bitoffset, bitwidth, infoindex);
}

function packstatintoextrainfo(value, bitoffset, bitwidth, infoindex) {
  player = self;
  infovalues = [player.extrascore0, player.extrascore1, player.extrascore2, player.extrascore3, player.extrascore4, player.extrascore5];
  mask = (1 << bitwidth) - 1;
  var_4f8c437e3c881604 = (value &mask) << bitoffset;
  invertedmask = ~(mask << bitoffset);
  prevvalue = infovalues[infoindex];
  cleanedbase = prevvalue &invertedmask;
  repackedvalue = cleanedbase + var_4f8c437e3c881604;

  switch (infoindex) {
    case 0:
      player.extrascore0 = repackedvalue;
      break;
    case 1:
      player.extrascore1 = repackedvalue;
      break;
    case 2:
      player.extrascore2 = repackedvalue;
      break;
    case 3:
      player.extrascore3 = repackedvalue;
      break;
    case 4:
      player.extrascore4 = repackedvalue;
      break;
    case 5:
      player.extrascore5 = repackedvalue;
      break;
    default:
      break;
  }
}

function setplayerdownedextrainfo(value) {
  laststand::function_c26a7c4bf9ba9d98(self, "Downed icon set to " + value + " in br_public.gsc");

  if(value) {
    self.game_extrainfo |= 256;
    return;
  }

  self.game_extrainfo &= ~256;
}

function function_2b3eecf2f265dd02(value) {
  if(value) {
    self.game_extrainfo |= 1048576;
    return;
  }

  self.game_extrainfo &= ~1048576;
}

function function_47a09f1100546e96(value) {
  if(value) {
    self.game_extrainfo |= 2097152;
    return;
  }

  self.game_extrainfo &= ~2097152;
}

function setplayerbeingrevivedextrainfo(value) {
  if(value) {
    self.game_extrainfo |= 512;
    return;
  }

  self.game_extrainfo &= ~512;
}

function setplayerselfrevivingextrainfo(value) {
  if(value) {
    self.game_extrainfo |= 1024;
    return;
  }

  self.game_extrainfo &= ~1024;
}

function setplayermostwantedextrainfo(value) {
  if(value) {
    self.game_extrainfo |= 262144;
    return;
  }

  self.game_extrainfo &= ~262144;
}

function sethasrespawntokenextrainfo(value) {
  if(value) {
    self.game_extrainfo |= 524288;
    return;
  }

  self.game_extrainfo &= ~524288;
}

function incrementplayersdownedstat() {
  player = self;

  if(!isDefined(player.br_playersdowned)) {
    player.br_playersdowned = 0;
  }

  player.br_playersdowned++;
  player updatebrscoreboardstat("playersDowned", player.br_playersdowned);

  if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(player))) {
    if(isDefined(player.leaderboarddata["downs"])) {
      player.leaderboarddata["downs"] = player.leaderboarddata["downs"] + 1;
    }

    if(isDefined(level.leaderboardfunc["downs"])) {
      [[level.leaderboardfunc["downs"]]](player, 1);
    }

    assert(isint(1) || isfloat(1), "<dev string:xc9>");

    if(isDefined(player.pers["downs"])) {
      player.pers["downs"] = player.pers["downs"] + 1;
    }
  }

  player codcasterclientmatchdata::function_8ecc753b54a5740f(16, 1);
}

function function_99e432af35c80c99(value) {
  if(value) {
    self.game_extrainfo |= 4194304;
    return;
  }

  self.game_extrainfo &= ~4194304;
}

function function_4b66f0c3d7997b1a(value) {
  if(value) {
    self.game_extrainfo |= 8388608;
    return;
  }

  self.game_extrainfo &= ~8388608;
}

function function_99cb14b2b9be7b27(value) {
  if(value) {
    self.game_extrainfo |= 16777216;
    return;
  }

  self.game_extrainfo &= ~16777216;
}

function function_7813786b92d850ff(value) {
  if(value) {
    self.game_extrainfo |= 33554432;
    return;
  }

  self.game_extrainfo &= ~33554432;
}

function isplayerbrsquadleader() {
  player = self;

  if(player.isbrsquadleader != player.game_extrainfo & 16384) {
    assertmsg("<dev string:xef>");
  }

  return player.isbrsquadleader && player.game_extrainfo & 16384;
}

function brbroadcastplayercardsplash(splash, optionalnumber) {
  foreach(player in level.players) {
    if(!isPlayer(player)) {
      continue;
    }

    if(player isplayeringulag()) {
      continue;
    }

    player thread hud_message::showsplash(splash, optionalnumber, player);
  }
}

function brleaderdialogteamexcludeplayer(dialog, team, excludeplayer, var_e944a8561f21b5fc, allowdead, delay, var_144dbd587acfc8fd, prefixoverride, var_963f12470be1ae88) {
  assert(isPlayer(excludeplayer));

  foreach(teammate in level.teamdata[team]["players"]) {
    if(!isDefined(teammate)) {
      continue;
    }

    if(teammate != excludeplayer) {
      brleaderdialogplayer(dialog, teammate, var_e944a8561f21b5fc, allowdead, delay, var_144dbd587acfc8fd, prefixoverride, undefined, var_963f12470be1ae88);
    }
  }
}

function function_d37b11df5bdfb45b(dialog, team, squadindex, var_e944a8561f21b5fc, delay, var_144dbd587acfc8fd, prefixoverride, allowdead, var_963f12470be1ae88) {
  squadmates = teams::getsquadmates(team, squadindex);
  brleaderdialog(dialog, var_e944a8561f21b5fc, squadmates, allowdead, delay, var_144dbd587acfc8fd, prefixoverride, var_963f12470be1ae88);
}

function brleaderdialogteam(dialog, team, var_e944a8561f21b5fc, delay, var_144dbd587acfc8fd, prefixoverride, allowdead, var_963f12470be1ae88) {
  brleaderdialog(dialog, var_e944a8561f21b5fc, level.teamdata[team]["players"], allowdead, delay, var_144dbd587acfc8fd, prefixoverride, var_963f12470be1ae88);
}

function brleaderdialog(dialog, var_e944a8561f21b5fc, playersoverride, allowdead, delay, var_144dbd587acfc8fd, prefixoverride, var_963f12470be1ae88) {
  if(!isDefined(game["dialog"][dialog])) {
    println("<dev string:x132>" + dialog + "<dev string:x13a>");
    return;
  }

  players = playersoverride ?? level.players;
  soundname = function_98922162e13bc0aa(dialog, prefixoverride);

  foreach(player in players) {
    thread brleaderdialogplayer(dialog, player, var_e944a8561f21b5fc, allowdead, delay, var_144dbd587acfc8fd, prefixoverride, soundname, var_963f12470be1ae88);
  }
}

function modeplayerskipdialog(dialog, var_e944a8561f21b5fc = 1) {
  if(var_e944a8561f21b5fc && isplayeringulag()) {
    return true;
  }

  if(self.playinggulagbink) {
    return true;
  }

  if(isbrpracticemode()) {
    if(self.playingtutorialdialogue) {
      return true;
    }

    if(dialog == "deploy_squad_leader" || dialog == "prematch_enter") {
      return true;
    }

    if((dialog == "circle_closing" || dialog == "first_circle") && !level.playerumpedfromplane) {
      return true;
    }
  }

  issolos = level.maxteamsize == 1;

  if(issolos) {
    switch (dialog) {
      case #"hash_8c7e4eedbb3a6dd9":
        return true;
    }
  }

  return false;
}

function function_1fdd9360c6f92759() {
  return ["allies", "axis"];
}

function brgetoperatorteam(player) {
  if(isai(player)) {
    operatorteam = player.botoperatorteam;
  } else {
    operatorteam = player operator::function_1e32019139bf7206();
  }

  if(istutorial() || isbrpracticemode()) {
    operatorteam = "allies";
  }

  return operatorteam;
}

function brleaderdialogplayer(dialog, player, var_e944a8561f21b5fc, allowdead, delay, var_144dbd587acfc8fd, prefixoverride, soundname, var_963f12470be1ae88, var_7c7b3936996f9062) {
  player endon(#"disconnect");
  level endon(#"game_ended");

  if(isDefined(level.br_ending) && var_963f12470be1ae88) {
    return;
  }

  if(!isDefined(player)) {
    return;
  }

  if(player.isdisconnecting) {
    return;
  }

  if(!isDefined(allowdead)) {
    allowdead = getdvarint(@ "hash_a6587a24d2081693", 1);
  }

  if(!isalive(player) && !allowdead) {
    return;
  }

  if(player.extracted) {
    return;
  }

  if(isPlayer(player) && player issplitscreenplayer() && !player issplitscreenplayerprimary()) {
    return;
  }

  if(player modeplayerskipdialog(dialog, var_e944a8561f21b5fc)) {
    return;
  }

  if(istutorial() || isbrpracticemode()) {
    if(dialog == "mission_scav_accept" || dialog == "mission_obj_next_nptarget") {
      return;
    }
  }

  if(!isDefined(soundname)) {
    soundname = function_98922162e13bc0aa(dialog, prefixoverride);
  }

  if(isDefined(soundname)) {
    soundname = tolower(soundname);

    if(soundexists(soundname)) {
      soundlength = lookupsoundlength(soundname, 1) / 1000;

      if(delay >= level.framedurationseconds) {
        wait delay;
      }

      group = var_7c7b3936996f9062 ? var_7c7b3936996f9062.group : undefined;
      var_12f8f625cc719207 = var_7c7b3936996f9062 ? var_7c7b3936996f9062.var_12f8f625cc719207 : 0;
      player queuedialogforplayer(#"queue1", soundname, dialog, soundlength, group, var_12f8f625cc719207);
      return;
    }

    function_c8080a201232c345(soundname);
  }
}

function function_98922162e13bc0aa(dialog, prefixoverride) {
  if(!isDefined(level.var_4dbf349a7cabc44e)) {
    level.var_4dbf349a7cabc44e = [];
  }

  soundindex = dialog;

  if(isDefined(prefixoverride)) {
    soundindex += prefixoverride;
  }

  var_7237854e3be197ca = level.var_4dbf349a7cabc44e[soundindex];

  if(isDefined(var_7237854e3be197ca)) {
    return var_7237854e3be197ca;
  }

  if(!isDefined(prefixoverride)) {
    prefixoverride = game["dialog_prefix"][dialog];
  }

  prefix = string(prefixoverride ?? "dx_br_brdm_");
  soundname = prefix + game["dialog"][dialog];
  soundname = function_cf160870cf43013b(game["dialog"][dialog], prefix, soundname);

  if(isDefined(soundname)) {
    soundname = tolower(soundname);
  }

  level.var_4dbf349a7cabc44e[soundindex] = soundname;
  return soundname;
}

function private function_6fa0d4b79921f7bf(dialogalias, prefix, var_dedde72fd00bbda1) {
  var_46593b5eda38f377 = strtok(dialogalias, "_");
  updatedstring = "";

  for(i = 0; i < var_46593b5eda38f377.size; i++) {
    if(i != 0) {
      updatedstring += "_";
    }

    var_92dcf9b0ab0da824 = var_46593b5eda38f377[i];
    refname = function_762861273300a7f1(var_92dcf9b0ab0da824);

    if(refname == "") {
      refname = tablelookup("sound/tables/iw9/dialog/gamedef_ref_table.csv", 2, var_92dcf9b0ab0da824, 1);

      if(refname) {
        if(var_92dcf9b0ab0da824 == "gams") {
          var_6e209c6dcd5b7eb1 = "gmst";
        } else {
          var_6e209c6dcd5b7eb1 = tablelookup("sound/tables/s6/dialog/gamedef_ref_table.csv", 1, refname, 2);
        }

        switch (var_6e209c6dcd5b7eb1) {
          case #"hash_6dabe074177d7643":
            var_6e209c6dcd5b7eb1 = "grav";
            break;
          default:
            break;
        }

        updatedstring += var_6e209c6dcd5b7eb1;
        function_a90c6661be1987bd(var_92dcf9b0ab0da824, var_6e209c6dcd5b7eb1);
      } else {
        updatedstring += var_46593b5eda38f377[i];
      }

      continue;
    }

    updatedstring += refname;
  }

  updatedstring = prefix + updatedstring;
  level.var_f2906e227b434955[dialogalias][prefix][var_dedde72fd00bbda1] = updatedstring;
  return updatedstring;
}

function function_cf160870cf43013b(dialogalias, prefix, var_dedde72fd00bbda1) {
  soundname = var_dedde72fd00bbda1;

  if(!issubstr(dialogalias, "wzan")) {
    return soundname;
  }

  if(!isDefined(level.var_f2906e227b434955)) {
    level.var_f2906e227b434955 = [];
  }

  newalias = level.var_f2906e227b434955[dialogalias][prefix][var_dedde72fd00bbda1];

  if(!isDefined(newalias)) {
    newalias = function_6fa0d4b79921f7bf(dialogalias, prefix, var_dedde72fd00bbda1);
  }

  if(!soundexists(newalias)) {
    function_c8080a201232c345(var_dedde72fd00bbda1, newalias);
  } else {
    soundname = newalias;
  }

  return soundname;
}

function function_c8080a201232c345(var_dedde72fd00bbda1, updatedstring) {
  if(true) {
    return;
  }

  if(!isDefined(level.var_ffe15e6c64354ec1)) {
    level.var_ffe15e6c64354ec1 = [];
  }

  if(!arraycontains(level.var_ffe15e6c64354ec1, var_dedde72fd00bbda1)) {
    level.var_ffe15e6c64354ec1[level.var_ffe15e6c64354ec1.size] = var_dedde72fd00bbda1;

    if(isDefined(updatedstring)) {
      script::demoforcesre("SoundName for " + updatedstring + " was not found for the previous project " + var_dedde72fd00bbda1 + " alias. Make sure the new project line for this VO is added to the project files.");
      return;
    }

    script::demoforcesre("SoundName for " + var_dedde72fd00bbda1 + " was probably deleted and there was not an equivalent for the new project created for it.");
  }
}

function function_a90c6661be1987bd(var_f0d9f561cc17890f, var_829cf779a390174a) {
  if(!isDefined(level.var_40d7d1d1f2be8177)) {
    level.var_40d7d1d1f2be8177 = [];
  }

  level.var_40d7d1d1f2be8177[var_f0d9f561cc17890f] = var_829cf779a390174a;
}

function function_762861273300a7f1(var_f0d9f561cc17890f) {
  return level.var_40d7d1d1f2be8177[var_f0d9f561cc17890f] ?? "";
}

function function_379fb7b09f4ef13e() {
  return level.script == "mp_bm_tut";
}

function istutorial() {
  return level.script == "mp_br_tut" || level.script == "mp_lc_br_tut";
}

function isbrpracticemode() {
  if(!isDefined(level.isbrpracticemode)) {
    if(!isDefined(level.script)) {
      return 0;
    }

    level.isbrpracticemode = level.script == "mp_br_quarry";
  }

  return level.isbrpracticemode;
}

function isdmzbotpracticematch() {
  return level.script == "mp_br_money";
}

function isanytutorialorbotpracticematch() {
  return istutorial() || function_379fb7b09f4ef13e() || isbrpracticemode() || isdmzbotpracticematch();
}

function playerstreamhintdroptoground(streamorigin, startheight = br_infils_util::getinfilspawnoffset()) {
  var_1484e496629e39e9 = getdvarint(@ "hash_c103b956e0125687", 4500);

  if(var_1484e496629e39e9 >= 0) {
    var_f4feabcd5c9f80b8 = startheight - var_1484e496629e39e9;
    contents = trace::create_contents(0, 1, 1, 1, 0, 0, 1);
    streamorigin = utility::drop_to_ground(streamorigin, 0, -1 * var_f4feabcd5c9f80b8, undefined, contents);
  }

  return streamorigin;
}

function getdefaultstreamhinttimeoutms() {
  return getdvarint(@ "hash_aaffd5b201281ad4", 9000);
}

function playerclearstreamhintorigin() {
  self notify(#"hash_b70a0ed0949e821f");

  if(streamhint::function_bac26315148e18d3()) {
    self clearpredictedstreampos();
  }
}

function function_85f6a1f0ca78ff67() {
  self cancelmantle();

  if(self isskydiving()) {
    self skydive_interrupt();
  }

  if(self.inlaststand) {
    laststand::exit("last_stand_self_revive");
  }

  if(isDefined(self.burninginfo)) {
    molotov::molotov_clear_burning();
  }

  if(self isonascender()) {
    br_utility::function_a8021859c16f9008();
  }

  if(vehicle::is_in_vehicle()) {
    data = spawnStruct();
    data.allowairexit = 1;
    data.exittype = "INVOLUNTARY";
    thread vehicle_occupancy::exit(self.vehicle, undefined, self, data, 1);
  }

  if(isDefined(self.remoteuav)) {
    self.remoteuav remoteuav::remoteuav_leave();
  }

  if(isDefined(self.currentturret)) {
    manual_turret::manualturret_endplayeruse(self.currentturret);
  }

  if(isDefined(self.usingremote)) {
    vehicles = vehicle_getarray();

    foreach(vehicle in vehicles) {
      if(vehicle.owner == self) {
        if(isDefined(vehicle.helperdronetype)) {
          vehicle helper_drone::helperdrone_explode(1);
        }
      }
    }
  }

  javelin::javelin_forceclear();
}

function calchelicoptertrailpoint() {
  droppoint = self.origin - anglesToForward(self.angles) * 150;
  return droppoint;
}

function prematchmusic(team) {
  if(game_utility::getgametype() == "dmz") {
    return;
  }

  teamarray = teams::getteamdata(team, "players");

  if(isarray(teamarray) && teamarray.size == 0) {
    return;
  }

  setglobalsoundcontext("lobby_fade", "on", 3);

  if(!isDefined(level.skip_death_vo) && isbrgamemode()) {
    level.skip_death_vo = 1;
  }

  var_7ca343079e1bf1ea = 15.7;

  if(level.matchcountdowntime > var_7ca343079e1bf1ea) {
    waittime = level.matchcountdowntime - var_7ca343079e1bf1ea;
    wait waittime;
    br_lobby_outro = audio_utility::function_d4d265f3dcd0a13c("br_lobby_outro");
    audio_utility::function_bbf712dc44d33e6c(team, br_lobby_outro);
    audio_utility::function_5249e37b222313c8(team, "mp_br_lobby_fade", 8);
    wait level.matchcountdowntime;
    return;
  }

  println("<dev string:x162>" + level.matchcountdowntime);
}

function prematchdialog(team) {
  if(istutorial() || game_utility::getgametype() == "dmz") {
    return;
  }

  if(level.matchcountdowntime > 3) {
    waittime = level.matchcountdowntime - 4;
    wait waittime;
    brleaderdialogteam("prematch_end", team, undefined, undefined, undefined, level.brgametype.dialogprefix);
  }
}

function function_736f223adc68e677(timeinseconds) {
  if(!getdvarint(@ "hash_65f74244d3c0f108", 1)) {
    return;
  }

  var_dab0b62f6c8721e = getdvarint(@ "hash_501689ed1f1820d6", 2);
  players = level.players;
  restrictions = ["execution_attack", "execution_victim", "meatshield_attacker", "meatshield_victim"];

  foreach(player in players) {
    if(!isDefined(player)) {
      continue;
    }

    player val::set_array("prematch_plotarmor", restrictions, 0);
    player meatshield::function_db06fbfec0ffa2eb();
  }

  wait timeinseconds + var_dab0b62f6c8721e;

  foreach(player in players) {
    if(!isDefined(player)) {
      continue;
    }

    player val::set_array("prematch_plotarmor", restrictions, 1);
  }
}

function applyprematchplotarmor(countdowntime) {
  if(getdvarint(@ "hash_fe3afd6ead4aa523", 1) == 0) {
    return;
  }

  timeinseconds = 5;
  waittime = countdowntime - timeinseconds;

  if(waittime > 0) {
    wait waittime;
  }

  foreach(player in level.players) {
    player.plotarmor = 1;
  }

  level thread function_736f223adc68e677(timeinseconds);
}

function br_onvehicledeath() {
  player = self;
  player armor::damagearmor(150, 1);
}

function br_delaynojip() {
  level endon(#"game_ended");
  delayseconds = getdvarint(@ "hash_c1af35bdcbb75c06", 30);
  wait delayseconds;
  setnojipscore(1, 1);
  setnojiptime(1, 1);
  level.nojip = 1;
}

function raytraceoffset(origin, xoffset, yoffset, updist, downdist, contents, ignoreents) {
  result = trace::ray_trace(origin + (xoffset, yoffset, updist), origin + (xoffset, yoffset, downdist), ignoreents, contents);
  return result;
}

function function_b4d14b7b48e551af() {
  return level.br_level.var_7dd04763bfd623c1 ?? 10000;
}

function function_5d8b60a1b01b8249() {
  return level.br_level.var_cd92896f34e2d8ef ?? -2400;
}

function function_3f5764d569c51461(origin, radius) {
  if(!isDefined(level.cratedata.crates)) {
    return;
  }

  return function_c44b31a67523b336(level.cratedata.crates, origin, radius);
}

function function_62b8be45a981f059(origin, radius) {
  drones = [];

  if(isDefined(level.var_cbf6d7a94b0fdd62)) {
    radiussq = radius * radius;

    foreach(droneinstance in level.var_cbf6d7a94b0fdd62.var_dc2234786c8913dd) {
      distsq = distance2dsquared(origin, droneinstance.origin);

      if(distsq < radiussq) {
        drones[drones.size] = droneinstance;
      }
    }
  }

  return drones;
}

function function_62f089aee8895016(pos, updist, downdist, upvector, contents) {
  return droptogroundmultitrace(pos, updist, downdist, contents);
}

function droptogroundmultitrace(origin, updist, downdist, contentsoverride, ignoreents) {
  result = droptogroundmultitrace_internal(origin, updist, downdist, contentsoverride, ignoreents);
  return result["position"];
}

function function_3881e27a5abdb6ff(origin, updist, downdist, contentsoverride, ignoreents, var_69fd22f9e720e316) {
  return droptogroundmultitrace_internal(origin, updist, downdist, contentsoverride, ignoreents, var_69fd22f9e720e316);
}

function droptogroundmultitrace_internal(origin, updist, downdist, contentsoverride, ignoreents, var_69fd22f9e720e316) {
  var_e19d3f45bafc368f = function_5d8b60a1b01b8249();
  var_b5b42f7b65eecf19 = function_b4d14b7b48e551af();

  if(!isDefined(updist)) {
    updist = getdvarint(@ "hash_2a585c8e6dceac23", 5000);
  }

  if(!isDefined(downdist)) {
    var_d3e2e64845578711 = -18000 + var_e19d3f45bafc368f;
    downdist = getdvarint(@ "hash_31f5cb462b87b556", var_d3e2e64845578711);
  }

  low = getdvarint(@ "hash_8408f03a735c0934", var_e19d3f45bafc368f);
  high = getdvarint(@ "hash_fdc476e42fa40a6e", var_b5b42f7b65eecf19);
  contents = contentsoverride ?? trace::create_contents(0, 1, 1, 1, 0, 0, 1);

  if(!isDefined(ignoreents)) {
    ignoreents = [];
  }

  leveldata = vehicle_spawn::get_data();

  if(isDefined(leveldata.instancesbyref)) {
    ignoreents = arraycombine(ignoreents, leveldata.instancesbyref["little_bird"]);
    ignoreents = arraycombine(ignoreents, leveldata.instancesbyref["little_bird_mg"]);
    ignoreents = arraycombine(ignoreents, leveldata.instancesbyref["veh9_palfa"]);
  }

  crates = function_3f5764d569c51461(origin, 100);
  ignoreents = arraycombine(ignoreents, crates);
  var_af9c26b6415ac903 = var_69fd22f9e720e316 > 0;

  if(var_af9c26b6415ac903) {
    end = origin + (0, 0, downdist);
    result = trace::sphere_trace(origin, end, var_69fd22f9e720e316, ignoreents, contents);

    if(traceresultisValid(result, low)) {
      return result;
    }
  } else {
    result = raytraceoffset(origin, 0, 0, updist, downdist, contents, ignoreents);

    if(traceresultisValid(result, low)) {
      return result;
    }

    result = raytraceoffset(origin, 15, 0, updist, downdist, contents, ignoreents);

    if(traceresultisValid(result, low)) {
      return result;
    }

    result = raytraceoffset(origin, 0, 15, updist, downdist, contents, ignoreents);

    if(traceresultisValid(result, low)) {
      return result;
    }

    result = raytraceoffset(origin, -15, 0, updist, downdist, contents, ignoreents);

    if(traceresultisValid(result, low)) {
      return result;
    }

    result = raytraceoffset(origin, 0, -15, updist, downdist, contents, ignoreents);

    if(traceresultisValid(result, low)) {
      return result;
    }
  }

  result = [];
  result["position"] = (origin[0], origin[1], high);
  result["fraction"] = 0;
  return result;
}

function traceresultisValid(result, lowestz) {
  return result["fraction"] != 1 && result["position"][2] > lowestz;
}

function function_8d4a6d302a72d5ed() {
  if(!getdvarint(@ "hash_74ce45c3ef7d0741", 1)) {
    return;
  }

  if(self.triggertype == "proximity" && !self.usetime) {
    self.touchlist = [];
    self.touchlist["neutral"] = [];
    self.touchlist["none"] = [];
    self.assisttouchlist = undefined;
  }
}

function function_c6c1721a0ec2bf0(scriptablename) {
  if(isammo(scriptablename)) {
    lootid = loot::getlootidfromref(scriptablename);
  } else {
    lootid = loot::function_d3e3bcaea591a6a2(scriptablename);
  }

  if(isDefined(lootid)) {
    return namespace_b89e5a196c93a093::function_46da5d3784eb9b40(lootid);
  }

  return 0;
}

function function_72605517df8071a5(flag, bool) {
  currentvalue = self getclientomnvar("br_archived_flags");

  if(bool) {
    currentvalue |= flag;
  } else {
    currentvalue &= ~flag;
  }

  self setclientomnvar("br_archived_flags", currentvalue);
}

function function_bb22d91d6d217fe1(bool) {
  function_72605517df8071a5(1, bool);
}

function function_2a6e320ec6ac64d1(scriptablename) {
  if(!isDefined(scriptablename)) {
    return false;
  }

  return scriptablename == "brloot_offhand_binoculars" || scriptablename == "brloot_offhand_heartbeatsensor" || scriptablename == "brloot_offhand_geigercounter";
}

function function_a0236cbb3d65af8e() {
  squaddata = level.squaddata[self.team][self.sessionsquadid];
  squadleader = squaddata.squadleader;

  if(self != squadleader || squaddata.players.size == 1) {
    return false;
  }

  allhumanplayers = [];
  playerindex = 0;

  foreach(player in squaddata.players) {
    if(!isbot(player)) {
      allhumanplayers[allhumanplayers.size] = player;
    }

    if(player == squadleader) {
      playerindex = allhumanplayers.size;
    }
  }

  if(allhumanplayers.size <= 1) {
    return false;
  }

  br::setplayerbrsquadleader(0);
  newsquadleader = allhumanplayers[playerindex % allhumanplayers.size];
  squaddata.squadleader = newsquadleader;
  newsquadleader br::setplayerbrsquadleader(1);

  if(bots_util::function_deef484b5b3a3977()) {
    function_1ed30c5a51142384(self.team, self.sessionsquadid, newsquadleader);
  }

  function_6d76f568c284a375(squaddata, newsquadleader);
  return true;
}

function private function_6d76f568c284a375(squaddata, newsquadleader) {
  if(flags::gameflag("prematch_done")) {
    return;
  }

  foreach(player in squaddata.players) {
    player setclientomnvar("ui_squad_leader", newsquadleader);

    if(player::isreallyalive(player)) {
      if(newsquadleader == player) {
        player thread hud_message::showsplash("br_become_new_jump_leader");
        continue;
      }

      player thread hud_message::showsplash("br_jump_leader_changed", newsquadleader getentitynumber());
    }
  }
}

function function_63526e8677d58de8(var_8717efe7961f882c) {
  if(!isDefined(self) || !self.game_extrainfo & 16777216) {
    return false;
  }

  logstring("detachFromGroup: " + self.name + " shouldCallNotify: " + string(var_8717efe7961f882c) + ";\n");
  function_99cb14b2b9be7b27(0);

  if(var_8717efe7961f882c) {
    self notify(#"stop_push");
  }

  return true;
}

function function_2b77621af91326f6() {
  if(self.game_extrainfo & 16777216) {
    return false;
  }

  logstring("followJumpLeader: " + self.name + ";\n");
  function_99cb14b2b9be7b27(1);
  squadleader = squad_utility::getsquadleader(self.team, self.sessionsquadid);

  if(isDefined(squadleader)) {
    thread hud_message::showsplash("br_jump_leader_changed", squadleader getentitynumber());
  }

  return true;
}

function function_e6445d548e426852() {
  return istrue(self.game_extrainfo & 16777216);
}

function kickplayersatcircleedge(var_cfb22293cfac3833 = undefined) {
  level endon(#"game_ended");
  self endon(#"death");
  remainingdistance = distance2d(self.origin, self.pathstruct.endptui);
  remainingtime = remainingdistance / br_c130::getc130speed();

  if(isDefined(var_cfb22293cfac3833)) {
    earlytime = [[var_cfb22293cfac3833]]();
  } else {
    var_7ed32b47eb546016 = hashcat(@ "scr_", game_utility::getgametype(), "_kick_player_time_before_circle_edge");
    earlytime = getdvarfloat(var_7ed32b47eb546016, 1.1);
  }

  wait remainingtime - earlytime;
  br_c130::function_18bde48c632c3922(level.players, "c130");
}

function function_ab5e009b1898c081() {
  if(teams::squadasteamenabled()) {
    return level.maxsquadsize;
  }

  return level.maxteamsize;
}

function function_bb301e2885948354(team, squadindex) {
  if(teams::squadasteamenabled()) {
    return squad_utility::getsquadalivecount(team, squadindex);
  }

  return level.teamdata[team]["aliveCount"];
}

function function_ec36cf40e2b38aa6(team) {
  return getarraykeys(level.squaddata[team]);
}

function function_73ed6e27eb5e7544() {
  return isDefined(level.elite_ironclad.var_449fbce3a1386b34.state);
}

function function_3109598c9cf407f1() {
  foreach(player in level.players) {
    if(player.var_82a2163fbb84a684 > 0) {
      return true;
    }
  }

  return false;
}