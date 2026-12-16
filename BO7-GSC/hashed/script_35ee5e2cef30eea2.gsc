/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_35ee5e2cef30eea2.gsc
**********************************************/

#using script_32d93a194074fa6a;
#using scripts\mp\currency.gsc;
#using script_4f9ce8d249a99f4a;
#using scripts\mp\br\gametypes\br_circle_util.gsc;
#using scripts\common\progression_utility;
#using scripts\mp\flags;
#using scripts\mp\laststand;

#namespace ftue_player;

function function_41490cf7c642d2dd(position, angles) {
  assert(isDefined(position));
  self setOrigin(position);

  if(isDefined(angles)) {
    self setplayerangles(angles);
  }
}

function function_ab3a085c454fc0d7() {
  self endon(#"game_ended");
  self endon(#"hash_20868bf9a43a598e");

  while(true) {
    equippedweapon = self getcurrentweapon();

    if(self getweaponammoclip(equippedweapon) <= 10) {
      self setweaponammoclip(equippedweapon, 20);
    }

    wait 0.3;
  }
}

function function_f89d8d905f739aa7() {
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"disconnect");

  while(true) {
    equippedweapon = self getcurrentweapon();

    if(self getweaponammostock(equippedweapon) <= 30) {
      self setweaponammostock(equippedweapon, 60);
    }

    wait 1;
  }
}

function function_de7cca2ef9bc611c(player, ally) {
  return isDefined(player) && isDefined(ally) && isalliedsentient(player, ally) && (ally.jailed || ally.gulagarena);
}

function function_c9f54f30800af8b(player, var_c5aa610834ef6deb) {
  ascenders = getentitylessscriptablearray(undefined, undefined, player.origin, var_c5aa610834ef6deb, "ascender");
  return ascenders.size > 0;
}

function function_390fcdf70be5b88d(params) {
  assert(isDefined(params));
  assert(isDefined(params.var_51c1a72a47d19461));
  dist = params.var_51c1a72a47d19461;
  return function_c9f54f30800af8b(self, dist);
}

function function_b52c0e78a75611e(player, var_c5aa610834ef6deb) {
  return getentitylessscriptablearray(undefined, undefined, player.origin, var_c5aa610834ef6deb, "ascender");
}

function function_f70f4498bf4bcf36(player, ascenders) {
  if(ascenders.size > 0) {
    mindistance = distancesquared(ascenders[0].origin, player.origin);
    nearestzipline = ascenders[0];

    for(i = 0; i < ascenders.size; i++) {
      ziplinedistance = distancesquared(ascenders[i].origin, player.origin);

      if(ziplinedistance < mindistance) {
        mindistance = ziplinedistance;
        nearestzipline = ascenders[i];
      }
    }

    return nearestzipline;
  }
}

function ftue_player_usezipline(player) {
  return player.usingascender;
}

function function_22dc863a42b13911() {
  usezipline = ftue_player_usezipline(self);

  if(isDefined(usezipline)) {
    return usezipline;
  }

  return 0;
}

function function_db1b212d7b59aeef(positivecallback) {
  self endon(#"disconnect");
  assert(isDefined(self));

  while(true) {
    self waittill(#"luinotifyserver", message, value);

    if(message == "ftue_minimap_opened") {
      self[[positivecallback]]();
      break;
    }
  }
}

function function_fd9740795f948c11(player) {
  player.var_a25c6ed2c7bf87d6 = 1;
  ftue_tip::function_953a5a3682bc5957();
}

function function_bcc3cc5dff85283a(positivecallback) {
  function_1a93783a8512e617(positivecallback);
}

function function_1a93783a8512e617(positivecallback) {
  self endon(#"disconnect");
  assert(isDefined(self));

  while(true) {
    self waittill(#"luinotifyserver", message, value);

    if(message == "ftue_minimap_closed") {
      self[[positivecallback]]();
      break;
    }
  }
}

function function_629037216392e87c(tipref) {
  if(tipref == "gasMiniMapCloseTip") {
    self.var_4f2ce020a467a069 = 1;
  }
}

function function_ae0296f83b974598(positivecallback) {
  self endon(#"disconnect");
  assert(isDefined(self));

  while(true) {
    self waittill(#"luinotifyserver", message, value);

    if(message == "scoreboard_open") {
      self[[positivecallback]]();
      break;
    }
  }
}

function function_257c9575891b6d7d(positivecallback) {
  self endon(#"disconnect");
  assert(isDefined(self));

  while(true) {
    self waittill(#"luinotifyserver", message, value);

    if(message == "scoreboard_close") {
      self[[positivecallback]]();
      break;
    }
  }
}

function function_53c3ebdfa4a34ea4() {
  return self.br_infil_type == "c130" && flags::gameflag("br_ready_to_jump");
}

function function_9fa2f60745776946(params) {
  assert(isDefined(params));
  assert(isDefined(params.var_1def1d09a4bf1eb1));
  return function_53c3ebdfa4a34ea4() == params.var_1def1d09a4bf1eb1;
}

function function_bb514ddb0ca45380() {
  if(!self.var_600f77e1f23e65d5) {
    function_56be93c4c25490f();
  }
}

function function_56be93c4c25490f() {
  self endon(#"disconnect");
  assert(isDefined(self));

  while(!self.var_600f77e1f23e65d5) {
    waitframe();
  }
}

function function_eec6c7a1a3afa365(tipref) {
  self.var_600f77e1f23e65d5 = 1;
}

function function_a0f4359c3f80d594() {
  self endon(#"disconnect");
  self endon(#"currentContextualTipCompleted");
  self endon(#"currentContextualTipAborted");

  while(!self isparachutedeployed()) {
    waitframe();
  }
}

function function_6ff60c449cf17224() {
  return br_circle_util::function_3199bf5530fd0bc2(self.origin);
}

function function_3d0a8e295d333a2e() {
  return br_circle_util::ispointindangercircle(self.origin);
}

function function_b940805bdd38cde7() {
  var_43a4c89bed1f5e53 = function_6ff60c449cf17224();

  if(!isDefined(var_43a4c89bed1f5e53)) {
    return 0;
  }

  return var_43a4c89bed1f5e53;
}

function function_ffe170a3c300b2a1(params) {
  returnvalue = function_3d0a8e295d333a2e();

  if(isDefined(params) && isDefined(params.expectedvalue)) {
    return (returnvalue == params.expectedvalue);
  }

  return returnvalue;
}

function function_18271dbd0d9792bd(minheight, maxheight) {
  return self.origin[2] < minheight || self.origin[2] > maxheight;
}

function function_5bc28111ecf756e2(params) {
  assert(isDefined(params));
  assert(isDefined(params.var_36503055e0de9238));
  assert(isDefined(params.minheight));
  assert(isDefined(params.maxheight));

  if(function_18271dbd0d9792bd(params.minheight, params.maxheight)) {
    return false;
  }

  var_36503055e0de9238 = function_d535c191247aa7b8();

  if(isDefined(var_36503055e0de9238)) {
    return (var_36503055e0de9238 < params.var_36503055e0de9238);
  }

  return false;
}

function function_c33975ba2301e813(maxdistance, mindistance) {
  var_36503055e0de9238 = function_d535c191247aa7b8();

  if(isDefined(var_36503055e0de9238)) {
    return (var_36503055e0de9238 < maxdistance && var_36503055e0de9238 > mindistance);
  }

  return false;
}

function function_d535c191247aa7b8() {
  dangercircleent = level.br_circle.dangercircleent;

  if(isDefined(dangercircleent)) {
    dangercircleorigin = (dangercircleent.origin[0], dangercircleent.origin[1], 0);
    dangercircleradius = dangercircleent.origin[2];

    if(isDefined(dangercircleorigin) && isDefined(dangercircleradius)) {
      var_f0b8321b80008a3a = distance2d(self.origin, dangercircleorigin);
      return (dangercircleradius - var_f0b8321b80008a3a);
    }
  }
}

function function_27d751a752a41086(callback) {
  level endon(#"game_ended");
  self endon(#"disconnect");
  self waittill(#"last_stand_enter");
  self[[callback]]();
}

function function_124f4e33959ab7e(callback) {
  level endon(#"game_ended");
  self endon(#"disconnect");
  downed = undefined;

  while(!isDefined(downed)) {
    foreach(player in level.players) {
      if(isalliedsentient(self, player) && !player::isreallyalive(player)) {
        downed = player;
        break;
      }
    }

    waitframe();
  }

  [[callback]](downed);
}

function function_ce94da81b25685d7(var_54d6a86de9b2622f, initcallback) {
  thread function_d1a9546cc3bf20a2(var_54d6a86de9b2622f, initcallback);
}

function function_d1a9546cc3bf20a2(var_54d6a86de9b2622f, initcallback) {
  self endon(#"disconnect");
  level endon(#"game_ended");
  self endon(#"currentContextualTipCompleted");
  self endon(#"currentContextualTipAborted");
  assert(isDefined(self));
  assert(isDefined(var_54d6a86de9b2622f));

  if(isDefined(initcallback)) {
    self[[initcallback]]();
  }

  while(!self isskydiving()) {
    waitframe();
  }

  self[[var_54d6a86de9b2622f]]();
}

function function_4193f4eb7e2f082d(var_41705ea146ebcc5, anglediffgoal, var_54d6a86de9b2622f, initcallback) {
  thread function_dba6d772f7be1e34(var_41705ea146ebcc5, anglediffgoal, var_54d6a86de9b2622f, initcallback);
}

function function_dba6d772f7be1e34(var_41705ea146ebcc5, anglediffgoal, var_54d6a86de9b2622f, initcallback) {
  self endon(#"disconnect");
  level endon(#"game_ended");
  assert(isDefined(self));
  assert(isDefined(var_54d6a86de9b2622f));
  var_dc869ab4ef34d9fb = 0;
  init_pos = self.origin;
  init_angles = self getplayerangles();

  while(!self isparachutedeployed()) {
    waitframe();
  }

  if(isDefined(initcallback)) {
    self[[initcallback]]();
  }

  while(self isparachuting()) {
    diff_pos = distance((self.origin[0], self.origin[1], 0), (init_pos[0], init_pos[1], 0));
    diff_angles = distance(self getplayerangles(), init_angles);

    if(diff_angles >= anglediffgoal && diff_pos * 10 > var_41705ea146ebcc5) {
      var_dc869ab4ef34d9fb = 1;
      break;
    }

    waitframe();
  }

  self[[var_54d6a86de9b2622f]](var_dc869ab4ef34d9fb);
}

function function_85cabc92e34e7974() {
  function_e731c61bdbd45c77();
}

function function_e731c61bdbd45c77() {
  self endon(#"disconnect");
  level endon(#"game_ended");
  assert(isDefined(self));

  while(self isparachutedeployed()) {
    waitframe();
  }
}

function ftue_player_isplayershotbyenemy(var_89fb940077308f96, initcallback) {
  self endon(#"entitydeleted");
  level endon(#"game_ended");
  self endon(#"disconnect");

  while(true) {
    self waittill(#"damage", damage, attacker, direction_vec, point, type, modelname, tagname, partname, idflags, weapon);

    if(attacker != self && isDefined(var_89fb940077308f96)) {
      self[[var_89fb940077308f96]]();
      return;
    }
  }
}

function ftue_player_getrank() {
  xp = self getplayerdata("common", "mpProgression", "playerLevel", "xp");
  return progression_utility::getrankforxp(xp);
}

function function_10e127ef0cc3ed41() {
  if(self isspectatinganyone()) {
    return true;
  }

  return false;
}

function function_3567def35fa5e0e9(positivecallback) {
  thread function_cb26b5dc047785b4(positivecallback);
}

function function_cb26b5dc047785b4(positivecallback) {
  self endon(#"disconnect");
  assert(isDefined(self));

  while(true) {
    self waittill(#"luinotifyserver", message, value);

    if(message == "ftue_redeploy_button_clicked") {
      self[[positivecallback]]();
      break;
    }
  }
}

function function_67b4204431562d76(callback) {
  function_d9d7a8cda240edf(callback);
}

function function_d9d7a8cda240edf(callback) {
  self endon(#"death");
  self endon(#"disconnect");

  while(true) {
    self waittill(#"luinotifyserver", channel, class);

    if(channel == "ftue_show_revive_ally_button") {
      self[[callback]]();
      return;
    }
  }
}

function function_364f4b1bdc00e78b(teammate, callback) {
  function_9e89d14c45363d44(teammate, callback);
}

function function_9e89d14c45363d44(teammate, callback) {
  self endon(#"death");
  self endon(#"disconnect");

  while(!isDefined(teammate.inlaststand)) {
    waitframe();
  }

  originalstate = teammate.inlaststand;

  while(true) {
    if(!player::isreallyalive(teammate)) {
      self[[callback]](0);
      return;
    }

    currentvalue = teammate.inlaststand;

    if(originalstate != currentvalue) {
      self[[callback]](1);
      return;
    }

    waitframe();
  }
}

function function_b490bb99b9b11285(positivecallback) {
  thread function_78ca71f644680434(positivecallback);
}

function function_78ca71f644680434(positivecallback) {
  assert(isDefined(self));
  self endon(#"disconnect");

  while(true) {
    self waittill(#"hash_4c899cfd503a471b", message, value, optionalvalue);

    if(message == "calloutmarkerping_added") {
      self[[positivecallback]]();
      break;
    }
  }
}

function function_45230091db47a07() {
  return self.health > 0;
}

function function_7995e388b318188c() {
  return !function_45230091db47a07();
}

function function_d8744c35fcd8a01a(value) {
  if(value) {
    level.modifyplayerdamage = &function_eb84e87d10094e0e;
    return;
  }

  level.modifyplayerdamage = undefined;
}

function function_9f34f38b854e2185() {
  return self isonground();
}

function function_dab19a0da9ee57ba() {
  return laststand::hasselfrevivetoken();
}

function function_eb84e87d10094e0e(einflictor, victim, eattacker, idamage, smeansofdeath, objweapon, vpoint, vdir, shitloc, idflags, var_cdd29ad5d1362c2) {
  if(!isbot(victim) || victim.team == level.player.team) {
    idamage *= victim.health / 200;

    if(victim.health - idamage <= 0) {
      idamage = 0;
    }
  } else if(isbot(einflictor) && einflictor.team == level.player.team && smeansofdeath != "MOD_EXECUTION" && smeansofdeath != "MOD_MELEE_TAKEDOWN") {
    idamage = 0;
  }

  return idamage;
}

function function_f5ba1ec4aa40289a() {
  self endon(#"disconnect");

  while(!self ismantling()) {
    waitframe();
  }
}

function function_def393581f7b1f15() {
  return currency::get_currency_amount("cash") > 0;
}

function function_9d071da696dadadd() {
  var_79c7a029988a3f16 = !level.usegulag || level.gulag.shutdown;
  var_70c1f4b75530023f = self.var_70c1f4b75530023f;
  return !var_79c7a029988a3f16 && (var_70c1f4b75530023f || level.gulag.maxuses && self.gulaguses && (level.gulag.maxuses <= 0 || self.gulaguses < level.gulag.maxuses));
}