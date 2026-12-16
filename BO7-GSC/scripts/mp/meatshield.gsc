/**************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\meatshield.gsc
**************************************/

#using script_194f8050b4a6d3a1;
#using script_2bf5529af94c9a0;
#using script_3c8ea7f78632414c;
#using script_5560f3066718e34c;
#using scripts\common\callbacks;
#using scripts\common\snapshot;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\weapon;
#using scripts\mp\battlechatter_mp;
#using scripts\mp\class;
#using scripts\mp\entityheadicons;
#using scripts\mp\gamelogic;
#using scripts\mp\hud_message;
#using scripts\mp\outofbounds;

#namespace meatshield;

function init() {
  level.meatshieldduration = getmatchrulesdata("commonOption", "meatShieldDuration") * 1000;
  level.meatshieldhealthscale = getmatchrulesdata("commonOption", "meatShieldHealthScale");
  level.meatshieldallowrelease = getmatchrulesdata("commonOption", "meatShieldAllowRelease") || getdvarint(@ "hash_78c7f180d6f5e7c4", 0) == 1;
  level.meatShieldAllowAirRelease = getmatchrulesdata("commonOption", "meatShieldAllowAirRelease") || getdvarint(@ "hash_6859431604dba0b2", 0) == 1;
  level.meatShieldDisableAutoAirRelease = getmatchrulesdata("commonOption", "meatShieldDisableAutoAirRelease") || getdvarint(@ "hash_635cea5d3e68185c", 0) == 1;
  level.meatshieldallowgiveup = getmatchrulesdata("commonOption", "meatShieldAllowGiveUp") || getdvarint(@ "hash_f656f5ce91f063d3", 0) == 1;
  level.meatshieldgiveupdelay = getmatchrulesdata("commonOption", "meatShieldGiveUpDelay");
  level.meatshieldgiveupspeed = getmatchrulesdata("commonOption", "meatShieldGiveUpSpeed");
  level.meatShieldOutlineVictimTeam = getmatchrulesdata("commonOption", "meatShieldOutlineVictimTeam");
  level.var_30443771afd8aeec = &function_90a9cd29f7f35d5a;
  level.var_c01db9496d27edfb = &function_7b409178ac9e2b21;
  setdvarifuninitialized(@ "hash_c345ae56660f18a9", 1);
  setdvarifuninitialized(@ "hash_933400a8bdb6c6c9", 0);

  thread function_56ddfe9d781201fa();

  callback::add(#"on_ping", &function_3d3511fdf8fede84);
}

function meatshield_initplayer() {
  player = self;
  player.meatshielddamagetaken = 0;
  player.var_1310e32a52f0801c = 0;
  player.var_8a43cc698bcca00d = 0;
  player.meatshielddamageblocked = 0;
  player.var_ae781cc91e749544 = max(1, player.maxhealth * (level.meatshieldhealthscale ?? 1));
  player.var_8e6b00d5e64c046e = [];
  player.var_e9919e50aebfb239 = [];
  thread function_29d75b2568cf0227();
  thread function_3c340a73450fda3a();
  player thread function_8fd32ae6a25decc2();
}

function function_29d75b2568cf0227() {
  self endon(#"disconnect");
  level endon(#"game_ended");
  player = self;

  while(true) {
    player waittill(#"meatshield_victim_start");
    function_eff490496de012b4();
    player thread function_a27ec35c5417a6a();
    player thread function_997fa737d556a945();
    player waittill(#"meatshield_victim_stop");
    function_a974324acbcc455c();
  }
}

function function_a27ec35c5417a6a() {
  self endon(#"meatshield_victim_stop");
  self endon(#"hash_61b26892048f0552");
  self endon(#"disconnect");
  level endon(#"game_ended");
  player = self;
  attacker = player getmeatshieldpartner();
  var_a98fa63b20ffa9a7 = (player.var_1310e32a52f0801c - player.var_8a43cc698bcca00d) * 0.001;
  var_cd3c16cf48d2d22f = player.var_ae781cc91e749544 / (var_a98fa63b20ffa9a7 + 1) / 20;
  var_365f14bad812d04c = player.var_ae781cc91e749544 / level.meatshieldgiveupspeed / 20;

  while(true) {
    isgivingup = istrue(player.var_cbe460eee3c10787);
    tickdamagemode = getdvarint(@ "hash_c345ae56660f18a9", 1);

    if(tickdamagemode != 0 || isgivingup) {
      if(player.var_8a43cc698bcca00d < gettime()) {
        damage = isgivingup ? var_365f14bad812d04c : var_cd3c16cf48d2d22f;
        function_1fd576a60f12c8da(attacker, damage, 0, 0);
      }
    }

    wait 0.05;
  }
}

function function_eff490496de012b4() {
  victim = self;
  victim.meatshielddamagetaken = 0;
  victim.var_1310e32a52f0801c = gettime() + level.meatshieldduration;
  victim.var_ae781cc91e749544 = max(1, victim.maxhealth * level.meatshieldhealthscale);
  victim.var_8a43cc698bcca00d = gettime();
  victim.var_8a43cc698bcca00d = min(victim.var_8a43cc698bcca00d, victim.var_1310e32a52f0801c);
  victim function_762ceecbf20a7b88(0);
  thread battlechatter_mp::trysaylocalsound(self, #"bc_combat_body_shield_react", 1);

  if(!victim utility::isusingremote()) {
    victim shellshock("meatshield_victim", 3);
  }

  victim notify(#"meatshield_victim_grabbed");
  victim setclientomnvar("ui_meat_shield_health", 1);
  gamelogic_mp::sethasdonecombat(victim, 1);
  victim thread function_cd6e209b266f19c();

  foreach(player in level.players) {
    if(victim.team == player.team) {
      player thread hud_message::showsplash("used_meatshield_victim", undefined, victim);
    }
  }

  victim function_242ded1f477206e6(1);
  victim thread function_dab648630e11b489();
  outofbounds::enableoobimmunity(victim);
}

function function_a974324acbcc455c() {
  player = self;
  player.meatshieldhealth = 0;
  player.var_8a43cc698bcca00d = 0;
  player.var_1310e32a52f0801c = 0;
  player.meatshielddamagetaken = 0;
  player function_762ceecbf20a7b88(1);
  player stopshellshock();
  player setclientomnvar("ui_meat_shield_health", 0);
  player function_242ded1f477206e6(0);
  player function_54ea3f3fa2c73a8a(0);

  if(isDefined(player.oobimmunity)) {
    outofbounds::disableoobimmunity(player);
  }
}

function function_762ceecbf20a7b88(enabled) {
  self allowprone(enabled);
  self allowcrouch(enabled);
  val::set("meatshield", "killstreaks", enabled);
}

function function_242ded1f477206e6(enabled) {
  if(isbot(self) || !level.meatshieldallowgiveup) {
    return;
  }

  commands = [["meatShieldGiveUpPressed", "+stancedown"], ["meatShieldGiveUpPressed", "+movedown"], ["meatShieldGiveUpPressed", "+prone"], ["meatShieldGiveUpPressed", "+stance"], ["meatShieldGiveUpPressed", "+togglecrouch"], ["meatShieldGiveUpReleased", "-stancedown"], ["meatShieldGiveUpReleased", "-movedown"], ["meatShieldGiveUpReleased", "-prone"], ["meatShieldGiveUpReleased", "-stance"], ["meatShieldGiveUpReleased", "-togglecrouch"]];

  foreach(command in commands) {
    if(enabled) {
      self notifyonplayercommand(command[0], command[1]);
      continue;
    }

    self notifyonplayercommandremove(command[0], command[1]);
  }
}

function function_dab648630e11b489() {
  self endon(#"disconnect");
  self endon(#"meatshield_victim_stop");
  level endon(#"game_ended");
  self.var_cbe460eee3c10787 = 0;
  wait level.meatshieldgiveupdelay;

  while(true) {
    self waittill(#"meatShieldGiveUpPressed");
    self.var_cbe460eee3c10787 = 1;
    self waittill(#"meatShieldGiveUpReleased");
    self.var_cbe460eee3c10787 = 0;
  }
}

function function_997fa737d556a945() {
  self endon(#"disconnect");
  self endon(#"meatshield_victim_stop");
  level endon(#"game_ended");

  if(!level.meatshieldallowgiveup) {
    return;
  }

  self function_54ea3f3fa2c73a8a(0);
  wait level.meatshieldgiveupdelay;
  self function_54ea3f3fa2c73a8a(1);
}

function function_222c414f9985817e(einflictor) {
  victim = self;

  if(!isDefined(einflictor)) {
    return false;
  }

  if(!einflictor.remotekillstreak) {
    return false;
  }

  if(einflictor.owner != victim) {
    return false;
  }

  return true;
}

function function_1fd576a60f12c8da(attacker, damage, issuicide, bulletdamage) {
  victim = self;
  victim.meatshielddamagetaken += damage;
  var_9bdf3d31ef8b116 = 0;

  if(victim.meatshielddamagetaken >= victim.var_ae781cc91e749544) {
    victim.meatshielddamagetaken = 0;

    if(issuicide) {
      victim stopmeatshield(12);
    } else {
      victim stopmeatshield(11);
    }
  } else if(victim.meatshielddamagetaken > 0) {
    var_a0ef5c0ed85b141 = victim.meatshielddamagetaken / victim.var_ae781cc91e749544;
    var_9bdf3d31ef8b116 = 1 - var_a0ef5c0ed85b141;
  }

  victim setclientomnvar("ui_meat_shield_health", var_9bdf3d31ef8b116);
  var_7c4c6f3687edd0f3 = victim getmeatshieldpartner();

  if(isDefined(var_7c4c6f3687edd0f3)) {
    var_7c4c6f3687edd0f3 setclientomnvar("ui_meat_shield_health", var_9bdf3d31ef8b116);

    if(bulletdamage) {
      if(!isDefined(var_7c4c6f3687edd0f3.meatshielddamageblocked)) {
        var_7c4c6f3687edd0f3.meatshielddamageblocked = 0;
      }

      newdamageblocked = var_7c4c6f3687edd0f3.meatshielddamageblocked + damage;

      if(int(newdamageblocked / 100) > int(var_7c4c6f3687edd0f3.meatshielddamageblocked / 100)) {
        var_7c4c6f3687edd0f3 thread points::doscoreevent(#"meat_shield_block");
      }

      var_7c4c6f3687edd0f3.meatshielddamageblocked = newdamageblocked;
    }
  }
}

function function_3c340a73450fda3a() {
  self endon(#"disconnect");
  level endon(#"game_ended");
  player = self;

  while(true) {
    player waittill(#"meatshield_attacker_start");
    function_17aabe6775030d7b();
    player waittill(#"hash_4697db5cc98768c4", end_state);
    function_a26990d521c708c1(end_state);
  }
}

function function_a7d16f424c62b261() {
  self endon(#"disconnect");
  self endon(#"hash_4697db5cc98768c4");
  level endon(#"game_ended");
  player = self;

  while(true) {
    enemies = teams::getenemyplayers(player.team, 1);

    if(enemies.size == 1 && player.var_6a1a9d1f0ece4501 == enemies[0]) {
      player function_d3b9062b19a5a613();
    }

    waitframe();
  }
}

function function_17aabe6775030d7b() {
  attacker = self;
  attacker function_1504fe8f55f64724();
  attacker val::set("meatshield", "killstreaks", 0);
  attacker.meatshielddamageblocked = 0;
  attacker.var_6a1a9d1f0ece4501 = attacker getmeatshieldpartner();
  attacker function_da68d58a27cc4413(1);
  attacker setclientomnvar("ui_meat_shield_health", 1);
  attacker function_e64aed648414c0e3();

  if(!isDefined(level.var_5fad8e5a9c0f5118)) {
    level.var_5fad8e5a9c0f5118 = 0;
  }

  level.var_5fad8e5a9c0f5118++;
  attacker.var_5fb71583e042b0bd = gettime();
  gamelogic_mp::sethasdonecombat(attacker, 1);
  attacker thread function_cd6e209b266f19c();
  attacker thread points::doscoreevent(#"meat_shield_start");

  if(level.meatshieldallowrelease) {
    attacker function_c75226e65cdb5d07(1);
    attacker function_7512e0b0f6708ce4(level.meatShieldAllowAirRelease);
    attacker function_9a8e875c0add0efb(!level.meatShieldDisableAutoAirRelease);
  }

  attacker thread hud_message::showsplash("used_meatshield_attacker", undefined, attacker);
  attacker thread function_d98d97e8282a2e35();

  if(isbrgamemode() && !gamelogic_mp::inprematch()) {
    attacker thread function_a7d16f424c62b261();
  }

  attacker thread function_995c5a99f24e0bec();
}

function function_a26990d521c708c1(end_state) {
  player = self;
  player function_53e956e7639bc10a();
  player val::set("meatshield", "killstreaks", 1);
  player.meatshielddamageblocked = 0;
  player function_da68d58a27cc4413(0);
  player setclientomnvar("ui_meat_shield_health", 0);
  player.end_state = end_state;
  player function_4c60393cae9dd54d();
  player.var_6a1a9d1f0ece4501 = undefined;
}

function function_ac4443348fd72c45() {
  var_6649eaffdfd8cb2c = weapon_utility::function_d2c8356dc369d9ce("sat_pi_timir_mp");

  foreach(weap in self.primaryweapons) {
    if(function_dba007d7ce101368(weap)) {
      if(weapon::isbackuppistol(weap)) {
        max_ammo = weaponmaxammo(weap);
        clipsize = weaponclipsize(weap);
        self setweaponammoclip(weap, clipsize);
        self setweaponammostock(weap, max_ammo);
        return;
      }

      if(self getweaponammostock(weap) > 0) {
        return;
      }

      if(var_6649eaffdfd8cb2c == weap) {
        startammo = weaponstartammo(weap);
        clipsize = weaponclipsize(weap);
        self setweaponammoclip(weap, clipsize);
        self setweaponammostock(weap, startammo - clipsize);
      }
    }
  }
}

function function_1504fe8f55f64724() {
  player = self;
  player function_ac4443348fd72c45();

  if(!player function_ffd4a8346a530948()) {
    player.switchweapon = player getcurrentweapon();
    var_6649eaffdfd8cb2c = weapon_utility::function_d2c8356dc369d9ce("sat_pi_timir_mp");
    player giveweapon(var_6649eaffdfd8cb2c);
    player.var_7b43fa401e246af5 = var_6649eaffdfd8cb2c;
  }

  if(!player function_b9f2d25082351152() && player function_4b34705f9545ab8b()) {
    var_6649eaffdfd8cb2c = weapon_utility::function_d2c8356dc369d9ce("sat_semtex_mp");
    player giveweapon(var_6649eaffdfd8cb2c, 0, 0, 0, 0, 1);
    player.var_9bd38cf80eb211b1 = var_6649eaffdfd8cb2c;
  }
}

function function_53e956e7639bc10a() {
  player = self;

  if(isDefined(player.var_7b43fa401e246af5)) {
    player takeweapon(player.var_7b43fa401e246af5);
    player.var_7b43fa401e246af5 = undefined;
    player inventory_utility::domonitoredweaponswitch(player.switchweapon);
    player.switchweapon = undefined;
  }

  if(isDefined(player.var_9bd38cf80eb211b1)) {
    player takeweapon(player.var_9bd38cf80eb211b1);
    player.var_9bd38cf80eb211b1 = undefined;
  }
}

function function_da68d58a27cc4413(show) {
  victim = self.var_6a1a9d1f0ece4501;

  if(!isDefined(victim)) {
    return;
  }

  victimteam = victim.team;
  var_885912bf9e3b1e64 = teams::getteamdata(victimteam, "players");

  foreach(trackedplayer in var_885912bf9e3b1e64) {
    if(isDefined(trackedplayer) && trackedplayer != victim) {
      self setplayercompassoriginstoclient(2, trackedplayer, show);
      entnum = trackedplayer getentitynumber();

      if(isDefined(entnum)) {
        self.var_e9919e50aebfb239[entnum] = show;

        if(!show) {
          self.var_bdafa8b75c3b0948[entnum] = gettime();
        }
      }

      if(show && level.meatShieldOutlineVictimTeam) {
        function_f5c86460b13eb89f(trackedplayer);
      }
    }
  }

  if(!show) {
    function_a245c98ce4b5d1d7();
  }
}

function function_f5c86460b13eb89f(victim, show) {
  if(isPlayer(victim)) {
    icon = victim entityheadicons::setheadicon_singleimage(self, "hud_icon_new_marked", 8, 1, 5000, 500, undefined, 1, 1);
    victim snapshot::function_c802f1ac50040a2c();
    self.var_8e6b00d5e64c046e[self.var_8e6b00d5e64c046e.size] = icon;
  }
}

function function_a245c98ce4b5d1d7() {
  foreach(icon in self.var_8e6b00d5e64c046e) {
    entityheadicons::setheadicon_deleteicon(icon);
  }

  self.var_8e6b00d5e64c046e = [];
}

function function_d98d97e8282a2e35() {
  self endon(#"disconnect");
  self endon(#"hash_4697db5cc98768c4");
  level waittill(#"game_ended");
  self stopmeatshield(8);
}

function function_995c5a99f24e0bec(var_882ab73e4de54b3e) {
  self endon(#"disconnect");
  self endon(#"hash_4697db5cc98768c4");
  self waittill(#"hash_10cb09392cc58136");
  var_882ab73e4de54b3e = self.var_6a1a9d1f0ece4501 getcorpseentity();

  if(!isDefined(var_882ab73e4de54b3e) || !isDefined(self)) {
    return;
  }

  fusetime = getdvarint(@ "hash_1f53a3229cd0ed39", 3000) / 1000;
  grenade = magicgrenademanual("sat_semtex_mp", (0, 0, 0), (0, 0, 0), fusetime, self);
  grenade linkTo(var_882ab73e4de54b3e, "tag_ik_target_right_character", (0, 0, 0), (0, 0, 0));
  grenade.var_2805eec786427e6a = 1;
  var_882ab73e4de54b3e thread function_dfb630780420556(grenade, fusetime);
  var_882ab73e4de54b3e thread function_3436e9891a7de127();
}

function function_cd6e209b266f19c() {
  self endon(#"disconnect");
  self endon(#"hash_4697db5cc98768c4");
  self endon(#"meatshield_victim_stop");

  while(true) {
    class::function_e441c383fc2c59c9();
    wait 1;
  }
}

function function_b5218f19fcb8e4d8() {
  if(self.var_20fb6d9e02a1d35) {
    return true;
  }

  if(!self ismeatshieldvictim()) {
    return true;
  }

  if(getdvarint(@ "hash_933400a8bdb6c6c9", 0) == 1) {
    return true;
  }

  return false;
}

function function_db06fbfec0ffa2eb() {
  if(self ismeatshieldattacker()) {
    self stopmeatshield(4);
  }
}

function function_90a9cd29f7f35d5a(enabled) {
  self function_3181733c19782bcc(enabled);
}

function function_7b409178ac9e2b21(enabled) {
  self function_134cd2c60d3a7edf(enabled);
}

function function_260649e43b07711d(fusetime, var_6d583f18a1129c1f) {
  wait fusetime;

  if(var_6d583f18a1129c1f) {
    var_6d583f18a1129c1f detonate();
  }

  self notify(#"hash_7c4c1b2094aa9251");
}

function function_dfb630780420556(var_6d583f18a1129c1f, fusetime) {
  level endon(#"game_ended");
  self endon(#"hash_7c4c1b2094aa9251");
  childthread function_260649e43b07711d(fusetime, var_6d583f18a1129c1f);
  self waittill(#"hash_90075ccbe6206a41", var_f70a336c0f3f06b0);
  var_6d583f18a1129c1f function_1422f0860a2af301(var_f70a336c0f3f06b0);
}

function function_3436e9891a7de127() {
  level endon(#"game_ended");
  self endon(#"hash_7c4c1b2094aa9251");
  self endon(#"hash_90075ccbe6206a41");

  if(!level.var_d9b64c8c2369f915) {
    return;
  }

  while(true) {
    contents = physics_createcontents(["physicscontents_trigger"]);
    var_ab3e1c6b6c053625 = trace::sphere_trace_get_all_results(self.origin, self.origin, 10, self, contents);
    has_debug = isDefined(var_ab3e1c6b6c053625[#"debugdata"]) + isDefined(var_ab3e1c6b6c053625[var_ab3e1c6b6c053625.size - 1]["type"]);

    for(i = 0; i < var_ab3e1c6b6c053625.size - has_debug; i++) {
      traceinfo = var_ab3e1c6b6c053625[i];

      switch (traceinfo["hittype"]) {
        case #"hash_c9ca635313f9bc38":
          var_22439a906d5c677d = traceinfo["entity"];

          if(issubstr(var_22439a906d5c677d.code_classname, "trigger")) {
            if(var_22439a906d5c677d.script_noteworthy === "portal_grenade_catcher") {
              var_22439a906d5c677d notify(#"portal", self);
              return;
            }
          }

          break;
        default:
          break;
      }
    }

    waitframe();
  }
}

function function_8fd32ae6a25decc2() {
  self endon(#"disconnect");
  level endon(#"game_ended");
  player = self;

  while(true) {
    player waittill(#"hash_ff19e97726b7041a", newmode);
    isattacker = player ismeatshieldattacker();

    if(newmode == 0) {} else if(newmode >= 1 && newmode <= 2) {
      if(isattacker) {
        self playsoundtoplayer(#"hash_d451ea9ae114f25d", self);
        player.var_babbda2aa733ed3f = 1;
      } else {
        self playsoundtoplayer(#"hash_8ae0bc9be9e5a54c", self);
      }
    } else if(newmode == 3) {
      if(isattacker) {
        player.var_babbda2aa733ed3f = 0;
      }
    } else if(newmode >= 4 && newmode <= 14) {
      if(isattacker) {
        self playsoundtoplayer(#"hash_ee46122c811799c6", self);
      } else {
        self playsoundtoplayer(#"hash_af2eb4ee552ab479", self);
      }
    }

    self.var_ef87ada27c70ec5d = newmode;
    callbackparams = {
      #newmode: newmode, #isattacker: isattacker, #player: self
    };
    callback::callback(#"hash_a4ace31d68ec84e2", callbackparams);
  }
}

function function_4c60393cae9dd54d() {
  self.var_5fb71583e042b0bd = (gettime() - self.var_5fb71583e042b0bd) / 1000;

  if(!isDefined(self.end_state)) {
    self.end_state = 0;
  }

  self dlog_recordplayerevent("dlog_event_meat_shield", ["damage_dealt", self.var_294c1dcc2be9c568, "total_time_spent", self.var_5fb71583e042b0bd, "eliminations", self.meat_shield_eliminations, "end_state", self.end_state]);

  if(self.var_babbda2aa733ed3f == 1) {
    if(!isDefined(level.var_8b935d1f6cdc1b6)) {
      level.var_8b935d1f6cdc1b6 = 0;
    }

    level.var_8b935d1f6cdc1b6++;
  }

  function_e64aed648414c0e3();
}

function function_e64aed648414c0e3() {
  self.var_294c1dcc2be9c568 = 0;
  self.var_5fb71583e042b0bd = 0;
  self.meat_shield_eliminations = 0;
  self.end_state = 0;
}

function function_3d3511fdf8fede84(params) {
  pingowner = params.player;
  pingindex = params.pingindex;

  if(isDefined(pingowner) && isDefined(pingindex)) {
    var_6675b0888e2dbc2 = pingowner function_689a4266a29aac13(pingindex);

    if(var_6675b0888e2dbc2 == function_1bf3a084cfe14025(16)) {
      attacker = pingowner getmeatshieldpartner();

      if(isDefined(attacker)) {
        attacker thread hud_message::showsplash("callforhelp_meatshield_attacker", undefined, pingowner);
      }

      foreach(player in level.players) {
        splashref = undefined;

        if(player == pingowner) {
          splashref = "callforhelp_meatshield_victim";
        } else if(player.team == pingowner.team) {
          splashref = "callforhelp_meatshield_team";
        }

        if(isDefined(splashref)) {
          player thread hud_message::showsplash(splashref, undefined, pingowner);
        }
      }
    }
  }
}

function function_56ddfe9d781201fa() {
  setdevdvarifuninitialized(@ "hash_752231be3b803e3d", -1);
  setdevdvarifuninitialized(@ "hash_ec059bc7573bd896", -1);
  setdevdvarifuninitialized(@ "hash_752705d2d75a78dd", -1);
  setdevdvarifuninitialized(@ "hash_678df4f4212353c0", -1);
  setdevdvarifuninitialized(@ "hash_7be3e689347d36c3", -1);
  setdevdvarifuninitialized(@ "hash_8330887aabaa5995", -1);
  setdevdvarifuninitialized(@ "hash_4647a1b5b41936ae", -1);
  var_28970dc560cc17f = [];

  while(true) {
    wait 1;
    attackerentnum = getdvarint(@ "hash_752231be3b803e3d", -1);
    victimentnum = getdvarint(@ "hash_ec059bc7573bd896", -1);
    var_d95f7f3440753b80 = getdvarint(@ "hash_752705d2d75a78dd", -1);
    var_c740b754a8976f65 = getdvarint(@ "hash_678df4f4212353c0", -1);
    var_26fc8a5eacc1a6de = getdvarint(@ "hash_7be3e689347d36c3", -1);
    var_f3e93c84993b493b = getdvarint(@ "hash_8330887aabaa5995", -1);
    var_d314624fca7bace0 = getdvarint(@ "hash_4647a1b5b41936ae", -1);

    if(var_d95f7f3440753b80 > 0) {
      splashref = undefined;

      switch (var_d95f7f3440753b80) {
        case 1:
          splashref = "<dev string:x24>";
          break;
        case 2:
          splashref = "<dev string:x3d>";
          break;
        case 3:
          splashref = "<dev string:x54>";
          break;
        case 4:
          splashref = "<dev string:x74>";
          break;
        case 5:
          splashref = "<dev string:x92>";
          break;
      }

      if(isDefined(splashref)) {
        foreach(player in level.players) {
          player thread hud_message::showsplash(splashref, undefined, player);
        }
      }

      setDvar(@ "hash_752705d2d75a78dd", -1);
    }

    if(var_c740b754a8976f65 >= 0) {
      var_eabbc615b6b760b3 = getentbynum(var_c740b754a8976f65);
      var_eabbc615b6b760b3 function_3181733c19782bcc(0);
      setDvar(@ "hash_678df4f4212353c0", -1);
    } else if(var_26fc8a5eacc1a6de >= 0) {
      var_eabbc615b6b760b3 = getentbynum(var_26fc8a5eacc1a6de);
      var_eabbc615b6b760b3 function_134cd2c60d3a7edf(0);
      setDvar(@ "hash_7be3e689347d36c3", -1);
    } else if(var_f3e93c84993b493b >= 0) {
      var_eabbc615b6b760b3 = getentbynum(var_f3e93c84993b493b);
      var_eabbc615b6b760b3 function_3181733c19782bcc(1);
      setDvar(@ "hash_8330887aabaa5995", -1);
    } else if(var_d314624fca7bace0 >= 0) {
      var_eabbc615b6b760b3 = getentbynum(var_d314624fca7bace0);
      var_eabbc615b6b760b3 function_134cd2c60d3a7edf(1);
      setDvar(@ "hash_4647a1b5b41936ae", -1);
    }

    if(attackerentnum == -2 || victimentnum == -2) {
      for(i = 0; i < var_28970dc560cc17f.size; i++) {
        victim = var_28970dc560cc17f[i].victim;
        attacker = var_28970dc560cc17f[i].attacker;

        if(!(isDefined(victim) && isDefined(attacker)) || !isPlayer(victim) || !isPlayer(attacker)) {
          continue;
        }

        if(victim ismeatshieldvictim() && attacker ismeatshieldattacker()) {
          victim stopmeatshield(14);
        }
      }

      attackerentnum = setDvar(@ "hash_752231be3b803e3d", -1);
      victimentnum = setDvar(@ "hash_ec059bc7573bd896", -1);
      var_28970dc560cc17f = [];
      continue;
    }

    if(attackerentnum == -1 || victimentnum == -1) {
      continue;
    }

    victiment = getentbynum(victimentnum);
    attackerent = getentbynum(attackerentnum);

    if(!(isDefined(victiment) && isDefined(attackerent)) || !isPlayer(victiment) || !isPlayer(attackerent)) {
      continue;
    }

    var_ceb7726f1afd544c = spawnStruct();
    var_ceb7726f1afd544c.attacker = attackerent;
    var_ceb7726f1afd544c.victim = victiment;
    var_28970dc560cc17f[var_28970dc560cc17f.size] = var_ceb7726f1afd544c;
    victiment startmeatshield(attackerent);
    attackerentnum = setDvar(@ "hash_752231be3b803e3d", -1);
    victimentnum = setDvar(@ "hash_ec059bc7573bd896", -1);
  }
}

# /