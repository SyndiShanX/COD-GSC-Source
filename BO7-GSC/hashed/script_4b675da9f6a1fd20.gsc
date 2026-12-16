/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4b675da9f6a1fd20.gsc
**********************************************/

#using scripts\mp\operator;

#namespace sound;

function exploder_sound() {
  if(isDefined(self.script_delay)) {
    wait self.script_delay;
  }

  self playSound(level.scr_sound[self.script_sound]);
}

function playsoundonplayers(sound, team, excludelist) {
  assert(isDefined(level.players));

  if(level.splitscreen) {
    if(isDefined(level.players[0])) {
      level.players[0] playlocalsound(sound);
    }

    return;
  }

  if(isDefined(team)) {
    if(isDefined(excludelist)) {
      for(i = 0; i < level.players.size; i++) {
        player = level.players[i];

        if(player issplitscreenplayer() && !player issplitscreenplayerprimary()) {
          continue;
        }

        if(player.pers["team"] == team && !arraycontains(excludelist, player)) {
          player playlocalsound(sound);
        }
      }
    } else {
      for(i = 0; i < level.players.size; i++) {
        player = level.players[i];

        if(player issplitscreenplayer() && !player issplitscreenplayerprimary()) {
          continue;
        }

        if(player.pers["team"] == team) {
          player playlocalsound(sound);
        }
      }
    }

    return;
  }

  if(isDefined(excludelist)) {
    for(i = 0; i < level.players.size; i++) {
      if(level.players[i] issplitscreenplayer() && !level.players[i] issplitscreenplayerprimary()) {
        continue;
      }

      if(!arraycontains(excludelist, level.players[i])) {
        level.players[i] playlocalsound(sound);
      }
    }

    return;
  }

  for(i = 0; i < level.players.size; i++) {
    if(level.players[i] issplitscreenplayer() && !level.players[i] issplitscreenplayerprimary()) {
      continue;
    }

    level.players[i] playlocalsound(sound);
  }
}

function play_sound_on_entity(alias, var_e70fce3b333b2ca9) {
  play_sound_on_tag(alias);
}

function function_bfa390149cdde1ac(alias, tag, ends_on_death, var_e70fce3b333b2ca9, radio_dialog) {
  play_sound_on_tag(alias, tag);
}

function play_sound_on_tag(alias, tag) {
  if(isDefined(tag)) {
    playsoundatpos(self gettagorigin(tag), alias);
    return;
  }

  playsoundatpos(self.origin, alias);
}

function private function_3a605426d501e989(meansofdeath) {
  if(meansofdeath == "MOD_MELEE" || meansofdeath == "MOD_HEAD_SHOT") {
    return;
  }

  if(meansofdeath == "MOD_FALLING" || meansofdeath == "MOD_SUICIDE") {
    return "plr_death_explosion";
  }

  return "plr_death_generic";
}

function private function_d9907c79d50fbdf2(meansofdeath) {
  if(meansofdeath == "MOD_MELEE" || meansofdeath == "MOD_HEAD_SHOT") {
    return;
  }

  rand = randomintrange(1, 8);
  type = "generic";

  if(operator::isfemale()) {
    type = "female";
  }

  alias = type + "_death_american_" + rand;

  if(self.team == "axis") {
    alias = type + "_death_russian_" + rand;
  }

  return alias;
}

function private function_4e617c1427223227(objweapon, smeansofdeath, hitloc) {
  sound = undefined;

  if(smeansofdeath == "MOD_MELEE") {
    if(hitloc == "head" || hitloc == "helmet" || hitloc == "neck") {
      sound = function_a277dd14fb64ca78(objweapon);
    }

    if(!isDefined(sound) || sound == #"") {
      sound = function_4ed84667467c57e3(objweapon);
    }
  } else if(smeansofdeath == "MOD_HEAD_SHOT") {
    sound = function_e1898f4f5aa170a9(objweapon);
  }

  if(!isDefined(sound) || sound == #"") {
    sound = function_eb84b89809f9463b(objweapon);
  }

  return sound;
}

function private function_b19d53fffa8d92e6(objweapon, smeansofdeath, hitloc) {
  sound = undefined;

  if(smeansofdeath == "MOD_MELEE") {
    if(hitloc == "head" || hitloc == "helmet" || hitloc == "neck") {
      sound = function_12268831a318e36d(objweapon);
    }

    if(!isDefined(sound) || sound == #"") {
      sound = function_e409293ba920e252(objweapon);
    }
  } else if(smeansofdeath == "MOD_HEAD_SHOT") {
    sound = function_8e9b5ce04c2eac34(objweapon);
  }

  if(!isDefined(sound) || sound == #"") {
    sound = function_e98ff5328e142faa(objweapon);
  }

  return sound;
}

function private function_85e16cf0714ca0ae(objweapon, meansofdeath, hitloc) {
  var_758944741e690d5f = function_b19d53fffa8d92e6(objweapon, meansofdeath, hitloc);

  if(var_758944741e690d5f) {
    return var_758944741e690d5f;
  }

  return function_3a605426d501e989(meansofdeath);
}

function private function_38619d53aaff6df1(objweapon, meansofdeath, hitloc) {
  var_758944741e690d5f = function_4e617c1427223227(objweapon, meansofdeath, hitloc);

  if(var_758944741e690d5f) {
    return var_758944741e690d5f;
  }

  return function_d9907c79d50fbdf2();
}

function playdeathsound(objweapon, meansofdeath, hitloc) {
  var_a4be028d6ac4d009 = function_38619d53aaff6df1(objweapon, meansofdeath, hitloc);
  body = self.body ?? self;

  if(isPlayer(self)) {
    var_c25d428d80b4d182 = function_85e16cf0714ca0ae(objweapon, meansofdeath, hitloc);

    if(isDefined(var_a4be028d6ac4d009) && var_a4be028d6ac4d009 != #"" && isDefined(var_c25d428d80b4d182) && var_c25d428d80b4d182 != #"") {
      self playsoundtoplayer(var_c25d428d80b4d182, self, body);
      body playSound(var_a4be028d6ac4d009, self, body);
    }

    return;
  }

  if(isDefined(var_a4be028d6ac4d009) && var_a4be028d6ac4d009 != #"") {
    self playsoundatviewheight(var_a4be028d6ac4d009);
  }
}

function function_739ef269e7eed028(weapon) {
  if(!isDefined(self.var_e4545795c4039d26)) {
    self.var_e4545795c4039d26 = 0;
  }

  sounddelay = level.gamemodebundle.var_5f8b347141310b87 ?? 3000;
  time = gettime();

  if(self.var_e4545795c4039d26 + sounddelay > time) {
    return;
  }

  var_5c55083bc793a11f = function_85694e289861240b(weapon);

  if(var_5c55083bc793a11f != #"") {
    self playlocalsound(var_5c55083bc793a11f);
    self.var_e4545795c4039d26 = time;
  }

  var_aca6e51a5fab9b56 = function_58fd304c602bd772(weapon);

  if(var_aca6e51a5fab9b56 != #"") {
    self playSound(var_aca6e51a5fab9b56, self, self);
    self.var_e4545795c4039d26 = time;
  }
}

function function_3e57b25413dd8d22() {
  if(!isarray(level.var_4147d2b5c3392dcb)) {
    level.var_4147d2b5c3392dcb = [];
  }

  if(!isent(level.var_26178b3a7073263c)) {
    level.var_26178b3a7073263c = spawn("sound_transient_soundbanks", (0, 0, 0));
  }
}

function function_3fba8bceddd6017e(name) {
  function_3e57b25413dd8d22();
  assert(isent(level.var_26178b3a7073263c));
  assert(isarray(level.var_4147d2b5c3392dcb));
  assert(isstring(name), "<dev string:x24>");

  if(isDefined(level.var_4147d2b5c3392dcb[name])) {
    iprintlnbold("<dev string:x50>" + name + "<dev string:x74>");

    return;
  }

  level.var_26178b3a7073263c settransientsoundbank(name + ".all", 1);
  level.var_4147d2b5c3392dcb[name] = level.var_4147d2b5c3392dcb.size;
}

function function_635fbcbc53894f85(name) {
  function_3e57b25413dd8d22();
  assert(isent(level.var_26178b3a7073263c));
  assert(isarray(level.var_4147d2b5c3392dcb));
  assert(isstring(name), "<dev string:x24>");

  if(isDefined(level.var_4147d2b5c3392dcb[name])) {
    level.var_26178b3a7073263c settransientsoundbank(name + ".all", 0);
    level.var_4147d2b5c3392dcb[name] = undefined;
    return;
  }

  iprintlnbold("<dev string:x77>" + name + "<dev string:x8c>");
}