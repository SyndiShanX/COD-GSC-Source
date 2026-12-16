/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6d70e11f00efdb23.gsc
**********************************************/

#using script_27f04264fa1bb0cd;
#using script_5151aa1c43d055dc;
#using script_5560f3066718e34c;
#using script_678806a161fee2b3;
#using script_764cab28b23ab290;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_79797bf925a3b4e6;

function private autoexec __init__system__() {
  system::register(#"hash_b442a5ee2fa20d25", #"hash_9d3ff2c6636edcdc", undefined, &init);
}

function init() {
  namespace_bf36a39c10a995db::function_5844a9c240f7dc8d(#"sentry_turret", #"use", &function_db522184df06c464);
  namespace_bf36a39c10a995db::function_5844a9c240f7dc8d(#"sam_turret", #"use", &function_db522184df06c464);

  if(!isDefined(level.var_44cdf5fee6853ac5)) {
    level.var_44cdf5fee6853ac5 = [];
  }

  level.var_44cdf5fee6853ac5[level.var_44cdf5fee6853ac5.size] = "sat_ztron_sam_turret_missile";
  utility::add_fx("ztron_turret_impact", "vfx_sat_zm_turret_impact_ztron");
  namespace_c6844df2197438db::function_4ac735395b173fe("turret_impact_OS", "evt_ztron_pickup_sentry_land");
  namespace_c6844df2197438db::function_4ac735395b173fe("turret_takeoff_OS", "evt_ztron_pickup_sentry_takeoff");
}

function private function_db522184df06c464(params) {
  iprintlnbold("<dev string:x24>");

  var_dc24bc60bfda2ec9 = params.bundle.genericstring == #"sam_turret";
  owner = params.player;
  item = params.scriptable;
  spot = getgroundposition(owner.origin ?? item.origin, 1);
  turret = spawnturret("misc_turret", spot + (0, 0, 2000), "sat_ztron_sentry_turret");

  if(!isDefined(turret)) {
    return;
  }

  if(var_dc24bc60bfda2ec9) {
    turret function_756b981cfb5a5014(owner);
  } else {
    turret function_e6d570846f1e594(owner);
  }

  turret thread function_5fb341f3a6420c6d(owner);
  turret endon(#"death");
  turret thread namespace_52aba2f352ef9408::function_cde6c04630af91cf(spot, 0.5);
  turret waittill(#"movedone");
  namespace_c6844df2197438db::function_877f67a87f79e14d("turret_impact_OS", turret.origin);
  namespace_52aba2f352ef9408::function_7e8b8153f3f2566(spot, 128, 200, owner);
  var_9028e9c0b5d4c24 = utility::getfx("ztron_turret_impact");
  playFXOnTag(var_9028e9c0b5d4c24, turret, turret.var_aaaa96587482a6bf);
  playrumbleonposition("grenade_rumble", spot);

  if(isDefined(owner)) {
    owner playRumbleOnEntity("damage_heavy");

    if(var_dc24bc60bfda2ec9) {
      turret thread function_fafab36aefd91a2a();
    } else {
      turret thread function_b383f36733483baa();
    }

    if(owner.ztron.var_2588c7465d7536b2 & 256) {
      turret.damage_multiplier = 1.75;
    }

    itemdata = namespace_bf36a39c10a995db::function_998f2b10462afbf4(params.bundle);
    timeout = owner namespace_5dacfe5e65973b06::function_10777122eee28fa8(itemdata.duration);
    level utility::waittill_any_timeout(timeout, "ztron_exit_taken", "ztron_teleporter_taken", "ztron_game_is_over", "round_over");
  }

  namespace_c6844df2197438db::function_877f67a87f79e14d("turret_takeoff_OS", turret.origin);
  turret notify(#"all_done");
  turret thread namespace_52aba2f352ef9408::function_cde6c04630af91cf(turret.origin + (0, 0, 2200), 1);
  turret waittill(#"movedone");

  if(turret.targetentity) {
    turret.targetentity delete();
  }

  turret delete();
}

function private function_5fb341f3a6420c6d(owner) {
  owner endon(#"disconnect");
  wait 0.1;

  if(!isDefined(owner)) {
    return;
  }

  var_65770ce40ad6ff95 = utility::getfx("ztron_player_trail_" + owner.ztron.color);
  playFXOnTag(var_65770ce40ad6ff95, self, self.var_aaaa96587482a6bf);
}

function private function_e6d570846f1e594(owner) {
  self.angles = (0, 0, 0);
  self.health = 9999;
  self.maxhealth = 9999;
  self.ammocount = 9999;
  self.timeout = 9999;
  self.momentum = 0;
  self.heatlevel = 0;
  self.overheated = 0;
  self.cooldownwaittime = 0.1;
  self.sentrytype = "ai_sentry_turret";
  self.var_aaaa96587482a6bf = "tag_origin";
  self.owner = owner;
  self.owningteam = owner.team;
  self.team = owner.team;
  self setModel("ztron_sentry_turret");
  self setturretteam(self.owningteam);
  self setCanDamage(0);
  self makeunusable();
  self setnodeploy(1);
  self setdefaultdroppitch(0);
  self setautorotationdelay(0.5);
  self maketurretinoperable();
  self.leftarc = 180;
  self setleftarc(self.leftarc);
  self.rightarc = 180;
  self setrightarc(self.rightarc);
  self setbottomarc(180);
  self settoparc(180);
  self setconvergencetime(0.5, "pitch");
  self setconvergencetime(0.5, "yaw");
  self setconvergenceheightpercent(0.9);
  self setdefaultdroppitch(-89);
  self setturretmodechangewait(1);
  self.turreton = 1;
  self setmode("sentry");
}

function private function_b383f36733483baa() {
  level endon(#"ztron_game_is_over");
  self endon(#"death", #"all_done");

  while(self.health > 0) {
    distsq = undefined;

    if(isDefined(self.favoriteenemy)) {
      distsq = distancesquared(self.origin, self.favoriteenemy.origin);
    }

    if(!isDefined(distsq) || distsq > squared(200)) {
      lastenemy = self.favoriteenemy;

      if(isDefined(self.owner) && distancesquared(self.origin, self.owner.origin) < squared(700)) {
        self.favoriteenemy = self.owner namespace_52aba2f352ef9408::function_93f43b1536a8b155();
      } else {
        self.favoriteenemy = namespace_52aba2f352ef9408::function_93f43b1536a8b155();
      }
    }

    if(lastenemy != self.favoriteenemy) {
      self.var_ffde1a5e6b7cd833 = 0;
      self.var_977d6144ec8b6495 = 0;
    }

    if(!isDefined(self.favoriteenemy)) {
      wait 1;
    } else {
      function_2bfab5ef8fce97f8(self.favoriteenemy);
    }

    waitframe();
  }
}

function private function_2bfab5ef8fce97f8(target) {
  while(self.turreton && !self.stopfiring && isDefined(target)) {
    self settargetentity(target);
    self.momentum = 1.5;
    firetime = weaponfiretime("sat_ztron_sentry_turret");
    currenttime = 0;

    for(istargetalive = 1; self.turreton && !self.stopfiring && currenttime < 4 && istargetalive; istargetalive = isalive(target)) {
      numshots = randomintrange(20, 31);

      for(i = 0; i < numshots && !self.overheated; i++) {
        if(!self.turreton || self.stopfiring) {
          break;
        }

        target = self getturrettarget(1);

        if(!isDefined(target)) {
          break;
        }

        self shootturret("tag_flash", 6);
        wait firetime;
        currenttime += firetime;
      }

      if(!self.turreton || self.stopfiring) {
        break;
      }

      randwait = randomfloatrange(0.15, 0.35);
      wait randwait;
      currenttime += randwait;
    }

    self.momentum = 0;
    self cleartargetentity();
  }
}

function private function_756b981cfb5a5014(owner) {
  self setModel("ztron_sam_turret");
  self settoparc(360);
  self setbottomarc(360);
  self setleftarc(360);
  self setrightarc(360);
  self setconvergencetime(0.5, "pitch");
  self setconvergencetime(0.5, "yaw");
  self setconvergenceheightpercent(0.9);
  self maketurretinoperable();
  self.owner = owner;
  self.owningteam = owner.team;
  self setturretteam(owner.team);
  self.var_aaaa96587482a6bf = "tag_turret";
  self.targetentity = spawn("script_model", self.origin + anglesToForward(self.angles) * 1000);
  self settargetentity(self.targetentity);
  self setmode("manual");
}

function private function_fafab36aefd91a2a() {
  if(!isDefined(self.owner)) {
    return;
  }

  level endon(#"ztron_game_is_over");
  self endon(#"death", #"all_done");
  self.owner endon(#"death_or_disconnect");

  while(self.health > 0) {
    if(isDefined(self.owner)) {
      self.favoriteenemy = self.owner namespace_52aba2f352ef9408::function_93f43b1536a8b155();
    } else {
      self.favoriteenemy = namespace_52aba2f352ef9408::function_93f43b1536a8b155();
    }

    if(!isalive(self.favoriteenemy)) {
      wait 1;
    } else {
      function_a0a3a009ab7b5278(self.favoriteenemy);
    }

    waitframe();
  }
}

function private function_a0a3a009ab7b5278(target) {
  timer = 0;
  var_b35396448132331d = 2;
  self.targetentity.origin = (target.origin + self.origin) * 0.5 + (0, 0, 1000);

  while(timer < var_b35396448132331d) {
    if(!isDefined(target)) {
      return;
    }

    thread function_d95b2516db5ec018(target.origin);
    var_bc72f1d54141ed7b = randomfloatrange(0.4, 0.8);
    timer += var_bc72f1d54141ed7b;
    wait var_bc72f1d54141ed7b;
  }

  wait 4 - var_b35396448132331d;
}

function private function_d95b2516db5ec018(target_pos) {
  fakefireweapon = makeweapon("sat_ztron_sam_turret_missile");
  tag_name = "tag_fx_0" + randomintrange(1, 8);
  var_eb1f96c921ef5095 = self gettagorigin(tag_name);
  proj = weapon_utility::_magicbullet(fakefireweapon, var_eb1f96c921ef5095, self.targetentity.origin, self.owner);
  wait randomfloatrange(0.5, 0.8);

  if(isDefined(proj)) {
    proj.damage_multiplier = self.damage_multiplier;
    pos_offset = (randomintrange(-50, 50), randomintrange(-50, 50), -5);
    proj missile_settargetpos(target_pos + pos_offset);

    function_a582a1d6c21565e4(target_pos + pos_offset);
  }
}

function private function_a582a1d6c21565e4(target_pos) {
  if(getdvarint(@ "hash_d17072d0360d61cb", 0) == 0) {
    return;
  }

  sphere(target_pos, 20, (1, 0, 0), 0, 240);
}

# /