/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1592976110071c28.gsc
**********************************************/

#using script_11083f13727030d8;
#using script_3c8ea7f78632414c;
#using scripts\mp\gametypes\prop_util.gsc;
#using script_7af4b8f37e520205;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\mp\challenges;
#using scripts\mp\damage;
#using scripts\mp\damagefeedback;
#using scripts\mp\flags;
#using scripts\mp\sentientpoolmanager;

#namespace namespace_404586677d964be2;

function function_8d1d8ac7a51591b4() {
  if(isai(self)) {
    return;
  }

  self notifyonplayercommand("lock", "+attack");
  self notifyonplayercommand("propAbility", "+smoke");
  self notifyonplayercommand("cloneProp", "+frag");
  self notifyonplayercommand("hide", "+melee");
  self notifyonplayercommand("hide", "+melee_zoom");
  self notifyonplayercommand("changeProp", "+weapnext");
  self notifyonplayercommand("changeProp", "+weapprev");
  self notifyonplayercommand("changeProp", "selectweapon1");
  self notifyonplayercommand("changeProp", "selectweapon2");
  self notifyonplayercommand("changeProp", "selectweapon3");
  self notifyonplayercommand("setToSlope", "+reload");
  self notifyonplayercommand("setToSlope", "+usereload");
}

function function_b359d5089f6b5dd0() {
  self endon(#"death", #"disconnect", #"hash_e79ffe6977c02c64");
  level endon(#"game_ended");

  if(isai(self)) {
    return;
  }

  self.lock = 0;
  self.var_2742dd3ad4b6d5af = 0;
  self.var_2b4824e3e07fb6f = 0;
  flags::gameflagwait("prematch_done");
  thread function_4533ee89a7d11452();
  thread function_a622f51878a42f65();
  self.var_99b88e6aafafb483 = 1;

  while(true) {
    msg = utility::waittill_any_return("lock", "changeProp", "setToSlope", "propAbility", "cloneProp", "hide");
    waittillframeend();

    switch (msg) {
      case #"hash_7dca1839ef64aba2":
        function_36ff9b8cb7c4a134();
        break;
      case #"hash_f88e9605817163e0":
        function_121ea789bc120f7b();
        break;
      case #"hash_a5226ba6c0ae58e1":
        if(!self usinggamepad() || self adsButtonPressed()) {
          function_898c1b1f9a08bb57();
        }

        break;
      case #"hash_8760003cdf21a60e":
        propAbility();
        break;
      case #"hash_7e1eeaa73d2c2c8b":
        function_b413c3ddfa4ad185();
        break;
      case #"hash_7ebb454a971d80d":
        function_6a8c5460d531b2de();
        break;
      default:
        break;
    }
  }
}

function function_22dfdf977055d577(enabled) {
  if(enabled != self.var_27beb331de1da5b3) {
    if(enabled && !self.var_27beb331de1da5b3) {
      self setclientomnvar(o "ui_prop_lock_state", 0);
    } else if(!enabled && self.var_27beb331de1da5b3) {
      self setclientomnvar(o "ui_prop_lock_state", 2);
    }

    self.var_27beb331de1da5b3 = enabled;
  }
}

function function_36ff9b8cb7c4a134() {
  if(self.var_27beb331de1da5b3) {
    if(self.lock) {
      function_59c89fe615b119af();
      return;
    }

    function_8e913fbde3030c24();
  }
}

function function_59c89fe615b119af() {
  self unlink();
  self.var_6fc86d0f4270088e unlink();

  if(self.var_2742dd3ad4b6d5af) {
    function_898c1b1f9a08bb57();
  }

  self.propent function_3badb99d4814aede(self);
  self.lock = 0;
  self setclientomnvar(o "ui_prop_lock_state", 0);
}

function function_8e913fbde3030c24() {
  if(!function_1fd4858920733c8b()) {
    return;
  }

  self.var_6fc86d0f4270088e.origin = self.origin;
  waitframe();
  self.propent unlink();
  self.propent.origin = self.var_6fc86d0f4270088e.origin;
  groundentity = self getgroundentity();

  if(isDefined(groundentity) && groundentity entisalivevehicle()) {
    self.var_6fc86d0f4270088e function_3badb99d4814aede(groundentity);
  }

  movingplatform = self getmovingplatformparent();

  if(movingplatform) {
    self.var_6fc86d0f4270088e function_3badb99d4814aede(movingplatform);
  }

  self playerlinkTo(self.var_6fc86d0f4270088e);
  self.propent function_3badb99d4814aede(self.var_6fc86d0f4270088e);

  if(self.var_2742dd3ad4b6d5af) {
    function_898c1b1f9a08bb57();
  }

  self.lock = 1;
  self setclientomnvar(o "ui_prop_lock_state", 1);
}

function function_1fd4858920733c8b() {
  if(!self.var_27beb331de1da5b3) {
    return false;
  }

  if(self isonascender()) {
    return false;
  }

  if(!self isonground()) {
    contentoverride = trace::create_contents(0, 1, 1, 0, 0, 1, 0, 0, 0, 0, 0, 0, 1);
    groundtraceend = self.origin - (0, 0, 1000);
    groundtrace = trace::ray_trace(self.origin, groundtraceend, undefined, contentoverride);
    groundfrac = groundtrace["fraction"];
    groundpos = groundtrace["position"];

    if(groundfrac == 1) {
      return false;
    }

    killtriggers = getEntArray("trigger_hurt", #classname);

    foreach(trigger in killtriggers) {
      if(ispointinvolume(groundpos, trigger)) {
        return false;
      }
    }

    foreach(trigger in level.outofboundstriggers) {
      if(ispointinvolume(groundpos, trigger)) {
        return false;
      }
    }
  }

  return true;
}

function function_9635b4d000bdec10() {
  groundnormal = self getgroundnormal();

  if(groundnormal[2] < 0.7) {
    return false;
  }

  if(!self isonground()) {
    return false;
  }

  return true;
}

function entisalivevehicle() {
  return isalive(self) && (vehicle::is_vehicle() || self.classname == "script_vehicle");
}

function function_4533ee89a7d11452() {
  self endon(#"death_or_disconnect", #"hash_e79ffe6977c02c64");
  level endon(#"game_ended");
  var_f1a7cf75cc62cc81 = 0;

  for(var_301d39779b552359 = 0; true; var_301d39779b552359 = ismoving) {
    waitframe();
    movement = self getnormalizedmovement();
    var_e59e24fbb46d7d5e = self jumpbuttonPressed();

    if(!isDefined(movement)) {
      continue;
    }

    ismoving = movement[0] != 0 || movement[1] != 0 || var_e59e24fbb46d7d5e;

    if(self.lock) {
      if(var_f1a7cf75cc62cc81 && !var_301d39779b552359 && ismoving) {
        function_59c89fe615b119af();
      }
    }

    var_f1a7cf75cc62cc81 = self.lock;
  }
}

function function_121ea789bc120f7b() {
  if(!function_6b4ad7c007d5a0bf()) {
    return;
  }

  namespace_e964d2e48ec59d1c::function_77b56b69ceda58cb(0);
  self notify(#"changed_prop");
  var_f6eb220e24e17d12 = namespace_e964d2e48ec59d1c::getnextprop(self);
  self.usedprops[self.var_c87757790d2ceabd] = var_f6eb220e24e17d12;
  self.var_c87757790d2ceabd++;

  if(self.var_c87757790d2ceabd >= 3) {
    self.var_c87757790d2ceabd = 0;
  }

  if(getdvarint(@ "hash_f8ba4be783de13d1", 0) != 0) {
    if(!isDefined(self.var_99b88e6aafafb483)) {
      self.var_99b88e6aafafb483 = 0;
    }

    var_f6d8945c9838d2c9 = level.propindex[self.var_99b88e6aafafb483];
    var_f6eb220e24e17d12 = level.proplist[var_f6d8945c9838d2c9[0]][var_f6d8945c9838d2c9[1]];
    self.var_99b88e6aafafb483++;

    if(self.var_99b88e6aafafb483 >= level.propindex.size) {
      self.var_99b88e6aafafb483 = 0;
    }
  }

  healthpercent = self.health / self.maxhealth;
  function_7a6feea14aa0f83e(var_f6eb220e24e17d12);

  if(namespace_e964d2e48ec59d1c::function_7bf828c229db70fb()) {
    self.health = max(int(healthpercent * self.maxhealth), 1);
  }

  if(!function_b6525aee0ca7d759()) {
    self.changesleft--;
    self setclientomnvar(o "ui_prop_changes_remaining", self.changesleft);
  }

  if(level.var_9dee2a48dec42938.var_7ea46841d19bff5a) {
    self.clonesleft = level.var_9dee2a48dec42938.clonesperprop;
    self setclientomnvar(o "ui_prop_clones_remaining", self.clonesleft);
  }
}

function function_74370aae7c7fe123() {
  if(self.modelname) {
    if(self.var_28c06b38aa64dc4f) {
      return (self.var_28c06b38aa64dc4f + "::" + self.modelname);
    }

    return self.modelname;
  }

  if(self.compositemodelname) {
    return self.compositemodelname;
  }

  assertmsg("<dev string:x24>");
}

function function_7a6feea14aa0f83e(propinfo) {
  if(self.var_2b4824e3e07fb6f) {
    function_6a8c5460d531b2de();
  }

  if(self.var_2742dd3ad4b6d5af) {
    function_898c1b1f9a08bb57();
  }

  if(self.lock) {
    function_59c89fe615b119af();
  }

  if(isDefined(self.prop)) {
    self.prop delete();
  }

  self.prop = spawn("script_model", self.origin);
  self.prop.targetname = "prop";
  self.prop setentityisprop(1, level.var_6888ad4cb966ea89 ?? 1);
  self.prop function_3badb99d4814aede(self.propent);
  self.prop.owner = self;
  self.prop.health = 99999;
  self.prop.maxhealth = 99999;
  self.prop solid();
  self.prop setCanDamage(1);
  self.prop thread namespace_e964d2e48ec59d1c::function_ab96eb7ce6578a04(&namespace_e964d2e48ec59d1c::damagewatch);
  self.prop show();
  utility::callsharedfunc(#"gametype", #"hash_1cf4167243c9f468");
  self.prop thread namespace_e964d2e48ec59d1c::function_1a8b6bd14e6d9188();
  self.prop setscale(propinfo.propscale);
  self.prop setModel(propinfo function_74370aae7c7fe123());
  self.prop utility::function_32b24db3127bff40("base", "enable");
  self function_b63e3c462f2e452b(namespace_e964d2e48ec59d1c::function_1ec4df8434d4bfbf(propinfo));
  self setmovespeedscale(namespace_e964d2e48ec59d1c::function_91a77abe66add399(propinfo));
  self.prop.xyzoffset = (propinfo.spawnoffsetx, propinfo.spawnoffsety, propinfo.spawnoffsetz);
  self.prop.anglesoffset = (propinfo.anglesoffsetx, propinfo.anglesoffsety, propinfo.anglesoffsetz);
  self.prop unlink();
  self.propent unlink();
  self.propent.origin = self.origin;
  self.prop.origin = self.propent.origin;
  self.propent.angles = (self.angles[0], self.propent.angles[1], self.angles[2]);
  self.prop.angles = self.propent.angles;

  if(self.isangleoffset) {
    self.prop.angles = self.angles;
    self.isangleoffset = 0;
  }

  namespace_e964d2e48ec59d1c::applyxyzoffset();
  namespace_e964d2e48ec59d1c::applyanglesoffset();
  self.prop function_3badb99d4814aede(self.propent);

  if(self.var_2742dd3ad4b6d5af && self.lock) {
    function_675c0cd078c6e71e();
  }

  self.propent function_3badb99d4814aede(self);
  namespace_e964d2e48ec59d1c::function_c6412bb9ac8de639(namespace_e964d2e48ec59d1c::getprophealth(propinfo));
  self setnormalhealth(1);
  self setpropentity(self.prop);
  self.prop function_efe38a5aece1fe83(1);

  if(level.var_9dee2a48dec42938.var_3849d902b2b1d595) {
    thread namespace_e964d2e48ec59d1c::function_6c11d155d255c50e();
  }

  if(outline::isoutlineenabled(self, self.var_ee2e9aee4d375a6)) {
    outline::outlinedisable(self.var_ee2e9aee4d375a6, self);
    self.var_ee2e9aee4d375a6 = undefined;
  }

  if(propinfo.propoutline) {
    self.var_ee2e9aee4d375a6 = outline::outlineenableforall(self.prop, propinfo.propoutline, "level_script", 1);
  }

  self setsolid(!propinfo.var_b6c4da25d4b6a4d2);
  self.prop.info = propinfo;
  namespace_e964d2e48ec59d1c::function_6cba282b4384d304();
}

function function_898c1b1f9a08bb57() {
  if(!getdvarint(@ "hash_d13563260c6c8b57", 0)) {
    if(!self.var_2742dd3ad4b6d5af) {
      if(!self.lock) {
        if(!function_1fd4858920733c8b()) {
          return;
        }

        function_8e913fbde3030c24();
      }

      if(!function_9635b4d000bdec10()) {
        return;
      }

      self.var_2742dd3ad4b6d5af = 1;
      linkparent = self.propent getlinkedparent() ?? self;
      self.propent unlink();
      function_675c0cd078c6e71e();
      self.propent function_3badb99d4814aede(linkparent);
      return;
    }

    self.var_2742dd3ad4b6d5af = 0;

    if(self.lock) {
      linkparent = self.propent getlinkedparent() ?? self;
      self.propent unlink();
      self.propent.angles = (self.angles[0], self.propent.angles[1], self.angles[2]);
      self.propent.origin = self.origin;
      self.propent function_3badb99d4814aede(linkparent);
    }
  }
}

function function_675c0cd078c6e71e() {
  function_c8ed74ec9b0a8913(self.prop);
  self.propent.origin += (0, 0, self function_769d9928e26be748());
}

function function_c8ed74ec9b0a8913(traceignore) {
  groundnormal = self getgroundnormal();

  if(!isDefined(groundnormal) || groundnormal == (0, 0, 0)) {
    return;
  }

  var_1182e381e917a5a = (0, self.propent.angles[1], 0);
  var_6479a1a041f0d9ac = anglesToForward(var_1182e381e917a5a);
  var_9fe846525c10100b = anglestoright(var_1182e381e917a5a);
  var_77f41ff49905126d = vectortoangles(groundnormal);
  pitch = angleclamp180(var_77f41ff49905126d[0] + 90);
  var_77f41ff49905126d = (0, var_77f41ff49905126d[1], 0);
  var_bf23302f2f0926f0 = anglesToForward(var_77f41ff49905126d);
  dot = vectordot(var_bf23302f2f0926f0, var_6479a1a041f0d9ac);
  dotright = vectordot(var_bf23302f2f0926f0, var_9fe846525c10100b);
  var_55d24c5acb570422 = dot * pitch;
  var_6e981a1c91bcf86f = dotright * pitch;
  self.propent.angles = (var_55d24c5acb570422, self.propent.angles[1], var_6e981a1c91bcf86f);
}

function function_700d838b3b9d9028() {
  if(utility::issharedfuncdefined(#"gametype", #"hash_db8eabfea7043529") && !utility::callsharedfunc(#"gametype", #"hash_db8eabfea7043529")) {
    return 0;
  }

  if(self.var_6fd01c932ee970a && self.var_6fd01c932ee970a + 500 > gettime()) {
    return 0;
  }

  return function_b4a700732ba757d4();
}

function propAbility() {
  if(!function_700d838b3b9d9028()) {
    return;
  }

  if(level.var_9dee2a48dec42938.isabilityflash && !level.var_9dee2a48dec42938.isabilityflashandstun) {
    function_dcddf7eaea480be1();
  } else {
    function_fc2eadb9c9607f7d();
  }

  function_b4876e452afa418e();
  self.var_6fd01c932ee970a = gettime();
}

function function_dcddf7eaea480be1() {
  thread function_2f8c3de5d2449239(level.var_9dee2a48dec42938.flashgrenade, level.var_9dee2a48dec42938.propflashgrenade);
}

function function_fc2eadb9c9607f7d() {
  thread function_2f8c3de5d2449239(level.var_9dee2a48dec42938.concussiongrenade, level.var_9dee2a48dec42938.propconcussiongrenade);
}

function function_2f8c3de5d2449239(var_8762cf76fd5b6075, var_b0bc58311cd27290) {
  level endon(#"game_ended", #"round_end");
  self endon(#"death_or_disconnect", #"hash_e79ffe6977c02c64");
  position = self.origin + (0, 0, 15);
  grenade = magicgrenademanual(var_b0bc58311cd27290, position, (0, 0, 0), 0, self);
  grenade.weapon_name = var_8762cf76fd5b6075;
  var_ca923a386f26d61a = getgrenadedamageradius(var_b0bc58311cd27290);
  self waittill(#"grenade_thrown");
  grenade radiusdamage(position, var_ca923a386f26d61a, 1, 1, self, "MOD_EXPLOSIVE", grenade.weapon_name);
}

function function_b4a700732ba757d4() {
  if(getdvarint(@ "hash_b40c7e188c9bd610", 0) != 0) {
    return true;
  }

  return self.abilityleft > 0;
}

function function_b4876e452afa418e() {
  if(getdvarint(@ "hash_b40c7e188c9bd610", 0) != 0) {
    return;
  }

  self.abilityleft -= 1;
  self setclientomnvar(o "ui_prop_ability_remaining", self.abilityleft);
}

function function_b413c3ddfa4ad185() {
  if(function_74dbffdc229213f2()) {
    thread cloneProp();
  }
}

function function_74dbffdc229213f2() {
  if(!isDefined(self.clonesleft)) {
    return false;
  }

  return self.clonesleft > 0;
}

function cloneProp() {
  if(!isDefined(self.propclones)) {
    self.propclones = [];
  }

  var_157a987ffaca8141 = spawn("script_model", self.prop.origin);
  var_157a987ffaca8141 setentityisprop(1, level.var_6888ad4cb966ea89 ?? 1);
  var_157a987ffaca8141.targetname = "propClone";
  var_157a987ffaca8141 setscale(self.prop.info.propscale);
  var_157a987ffaca8141 setModel(self.prop.info function_74370aae7c7fe123());
  var_157a987ffaca8141.angles = self.prop.angles;
  var_157a987ffaca8141.health = self.health;
  var_157a987ffaca8141.playerowner = self;
  var_157a987ffaca8141.propinfo = self.prop.info;
  var_157a987ffaca8141 utility::function_32b24db3127bff40("base", "enable");
  var_157a987ffaca8141 setCanDamage(1);
  var_157a987ffaca8141 thread damage::monitordamage(var_157a987ffaca8141.health, "hitequip", &function_174f1dae9de1d99f, &function_ada2b45bdbb66fbb);
  var_157a987ffaca8141 sentientpoolmanager::registersentient("Tactical_Static", self.team);
  var_157a987ffaca8141 utility::callsharedfunc(#"gametype", #"hash_c2d2d66fa9cdd850");
  challenges::function_37e945722d6497f3(self, "prop_hunt_use_clone");
  thread function_8c918a5692f46111(var_157a987ffaca8141);
  self.propclones[self.propclones.size] = var_157a987ffaca8141;
  self.clonesleft--;
  self setclientomnvar(o "ui_prop_clones_remaining", self.clonesleft);
}

function function_8c918a5692f46111(var_157a987ffaca8141) {
  level endon(#"game_ended");
  outlineid = outline::outlineenableforteam(var_157a987ffaca8141, self.team, "outline_depth_white", "level_script");
  utility::waittill_any_ents(self, "death_or_disconnect", var_157a987ffaca8141, "death_or_disconnect");
  outline::outlinedisable(outlineid, var_157a987ffaca8141);
}

function function_174f1dae9de1d99f(damagedata) {
  if(!isDefined(self.isdying)) {
    self.isdying = 1;
  }

  attacker = damagedata.attacker;

  if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(attacker))) {
    if(isDefined(attacker.leaderboarddata["prop_decoys_destroyed"])) {
      attacker.leaderboarddata["prop_decoys_destroyed"] = attacker.leaderboarddata["prop_decoys_destroyed"] + 1;
    }

    if(isDefined(level.leaderboardfunc["prop_decoys_destroyed"])) {
      [[level.leaderboardfunc["prop_decoys_destroyed"]]](attacker, 1);
    }

    assert(isint(1) || isfloat(1), "<dev string:x67>");

    if(isDefined(attacker.pers["prop_decoys_destroyed"])) {
      attacker.pers["prop_decoys_destroyed"] = attacker.pers["prop_decoys_destroyed"] + 1;
    }
  }

  attacker stats::setextrascore2(attacker.pers["prop_decoys_destroyed"], "prop_decoys_destroyed");
  attacker thread points::doscoreevent(#"hash_4981eb3b375d0d61");
  namespace_e964d2e48ec59d1c::function_873c1489cc31954(self.origin, self.propinfo);

  if(isDefined(self)) {
    self delete();
  }
}

function function_ada2b45bdbb66fbb(damagedata) {
  if(!isDefined(damagedata.attacker)) {
    return 0;
  }

  if(isPlayer(damagedata.attacker)) {
    if(self.isdying) {
      return 0;
    }

    damagedata.attacker thread damagefeedback::updatedamagefeedback("hitequip");
    self.lastattacker = damagedata.inflictor;
  }

  return damagedata.damage;
}

function function_6a8c5460d531b2de() {
  if(!self.var_2b4824e3e07fb6f) {
    self.outlineid = outline::outlineenableforplayer(self.prop, self, level.var_9dee2a48dec42938.var_ca1d3c54fc0b06fb, "level_script");
    self.var_2b4824e3e07fb6f = 1;
    return;
  }

  outline::outlinedisable(self.outlineid, self.prop);
  self.var_2b4824e3e07fb6f = 0;
}

function function_a622f51878a42f65() {
  self endon(#"death", #"disconnect", #"hash_e79ffe6977c02c64");
  level endon(#"game_ended");

  while(true) {
    if(self adsButtonPressed() && isDefined(self.propent)) {
      linkparent = self.propent getlinkedparent() ?? self;
      self.propent unlink();
      var_9c3e5f01815e7a47 = self.propent.angles[1];

      if(self usinggamepad()) {
        var_9c3e5f01815e7a47 += self getyawmove() * level.framedurationseconds * level.var_9dee2a48dec42938.proprotationspeed;
      } else {
        var_9c3e5f01815e7a47 += self function_c54fea69e24b693e() * level.var_9dee2a48dec42938.proprotationspeedkbm;
      }

      self.propent.angles = (self.propent.angles[0], var_9c3e5f01815e7a47, self.propent.angles[2]);
      self.propent.origin = linkparent.origin;

      if(self.var_2742dd3ad4b6d5af && self.lock) {
        function_675c0cd078c6e71e();
      }

      self.propent function_3badb99d4814aede(linkparent);
    }

    waitframe();
  }
}

function function_b6525aee0ca7d759() {
  if(getdvarint(@ "hash_f8ba4be783de13d1", 0) != 0) {
    return true;
  }

  if(getdvarint(@ "hash_59db1a275cca6db3", 0) != 0) {
    return true;
  }

  return false;
}

function function_6b4ad7c007d5a0bf() {
  return function_b6525aee0ca7d759() || self.changesleft > 0;
}

function function_3badb99d4814aede(otherent) {
  self linkTo(otherent);
  self function_7207895b28c71c79(1);
}