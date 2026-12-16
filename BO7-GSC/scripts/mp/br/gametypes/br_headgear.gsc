/***************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\br\gametypes\br_headgear.gsc
***************************************************/

#using scripts\mp\br\gametypes\br_public.gsc;
#using scripts\common\utility;

#namespace br_headgear;

function autoexec headgear_init() {
  level.headgeardata = spawnStruct();
  level.headgeardata.gear = [];
  utility::registersharedfunc(#"headgear", #"registerheadgear", &registerheadgear);
  level notify(#"headgear_init");
}

function registerheadgear(headgeartype, headgeardata) {
  if(isDefined(level.headgeardata.gear[headgeartype])) {
    return;
  }

  level.headgeardata.gear[headgeartype] = headgeardata;
}

function function_8d2d82039f815a8f(headgeartype) {
  if(isDefined(headgeartype)) {
    return isDefined(level.headgeardata.gear[headgeartype]);
  }

  return false;
}

function initheadgear(headgeartype, player, headgearhealth, headgearref, headgearmaxhealth) {
  headgeardata = level.headgeardata.gear[headgeartype];

  if(isDefined(headgeardata)) {
    player[[headgeardata.var_7058909c0850f32f]](headgearhealth, headgearref, headgearmaxhealth);
  }
}

function function_1ddf1555ebd88518(player) {
  var_9faadee9feb3f324 = 0;

  foreach(headgeardata in level.headgeardata.gear) {
    var_9faadee9feb3f324 = [[headgeardata.var_e59404adc566edd0]](player);

    if(var_9faadee9feb3f324) {
      break;
    }
  }

  return var_9faadee9feb3f324;
}

function function_915d0e7eb3f5dcdd(player) {
  anyheadgear = 0;

  foreach(headgeardata in level.headgeardata.gear) {
    anyheadgear = [[headgeardata.var_d4127ffc4a33f741]](player);

    if(anyheadgear) {
      break;
    }
  }

  return anyheadgear;
}

function hasheadgear(headgeartype, player) {
  if(!isDefined(headgeartype)) {
    return 0;
  }

  headgeardata = level.headgeardata.gear[headgeartype];

  if(isDefined(headgeardata)) {
    return [[headgeardata.var_d4127ffc4a33f741]](player);
  }

  return 0;
}

function function_cfd0c5842bf60d66(headgeartype, player) {
  headgeardata = level.headgeardata.gear[headgeartype];

  if(isDefined(headgeardata)) {
    return [[headgeardata.var_e59404adc566edd0]](player);
  }

  return 0;
}

function function_f95a396894b1ddad(headgeartype) {
  headgeardata = level.headgeardata.gear[headgeartype];

  if(isDefined(headgeardata)) {
    return [[headgeardata.var_abc222b77737dfda]]();
  }

  return 0;
}

function function_6435617c4427123a(headgeartype, player) {
  headgeardata = level.headgeardata.gear[headgeartype];

  if(isDefined(headgeardata)) {
    return [[headgeardata.var_cbdf8c6be6174cc]](player);
  }
}

function function_d26be71b65916bb0(headgeartype, player) {
  headgeardata = level.headgeardata.gear[headgeartype];

  if(isDefined(headgeardata)) {
    return [[headgeardata.var_d8ed88d301c75991]](player);
  }

  return 0;
}

function function_dc1842f4eec31f5c(headgeartype, player, pickup) {
  headgeardata = level.headgeardata.gear[headgeartype];

  if(isDefined(headgeardata)) {
    return [[headgeardata.var_f8afa4b15f2dfd1a]](player, pickup);
  }

  return 0;
}

function function_21d05fe38e1e12b8(headgeartype, player) {
  headgeardata = level.headgeardata.gear[headgeartype];

  if(isDefined(headgeardata)) {
    player[[headgeardata.var_395e196a7eb5381e]]();
  }
}

function function_ba7af88505b7d878(headgeartype, player) {
  headgeardata = level.headgeardata.gear[headgeartype];

  if(isDefined(headgeardata)) {
    player[[headgeardata.var_4e4dc022e7622dde]]();
  }
}

function function_f3aef09f4c375a4c(player) {
  return istrue(self.var_e6e238756ba13f0c);
}

function headgearon(headgeartype, var_e209e5679628ca74) {
  var_a161a250030b847a = function_1edc04c11dd22225(headgeartype);

  if(!isDefined(self.var_f891e00a270eee13)) {
    self.var_f891e00a270eee13 = [];
  }

  if(!isDefined(self.var_f891e00a270eee13[headgeartype])) {
    self.var_f891e00a270eee13[headgeartype] = [];
  }

  self.var_f891e00a270eee13[headgeartype][var_e209e5679628ca74] = 1;

  if(!var_a161a250030b847a) {
    thread function_93bad7eb56019c33(headgeartype);
  }
}

function headgearoff(headgeartype, var_e209e5679628ca74) {
  if(!isDefined(self.var_f891e00a270eee13)) {
    self.var_f891e00a270eee13 = [];
  }

  if(!isDefined(self.var_f891e00a270eee13[headgeartype])) {
    self.var_f891e00a270eee13[headgeartype] = [];
  }

  self.var_f891e00a270eee13[headgeartype][var_e209e5679628ca74] = undefined;

  if(!function_1edc04c11dd22225(headgeartype)) {
    thread function_93bad7eb56019c33(headgeartype);
  }
}

function private function_1edc04c11dd22225(headgeartype) {
  var_baa508710e03d0b0 = self.var_f891e00a270eee13[headgeartype];
  return var_baa508710e03d0b0.size > 0;
}

function function_93bad7eb56019c33(headgeartype) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");

  if(self.var_e6e238756ba13f0c) {
    utility::waittill_notify_or_timeout("head_gear_swap_complete", 2);
    waitframe();
  }

  self notify(#"hash_57130d9bedd7e35");
  self endon(#"hash_57130d9bedd7e35");
  self.var_e6e238756ba13f0c = 1;
  waittillframeend();
  headgeardata = level.headgeardata.gear[headgeartype];
  function_13d44cc7f77cd45b();
  headgearequipped = istrue([[headgeardata.var_e59404adc566edd0]](self));

  if(!headgearequipped && function_1edc04c11dd22225(headgeartype)) {
    self setsoundsubmix("wz2_fly_gasmask");
    equipheadgear(headgeartype);

    switch (headgeartype) {
      case #"hash_4808e1f340e11163":
        var_19af5fb793f62d25 = 1;
        break;
      case #"hash_f86c09e41c83093":
        var_19af5fb793f62d25 = 2;
        break;
      case #"hash_8a1772f5f912c880":
        var_19af5fb793f62d25 = 3;
        break;
      default:
        var_19af5fb793f62d25 = 0;
        break;
    }
  } else if(headgearequipped && !function_1edc04c11dd22225(headgeartype)) {
    self clearsoundsubmix("wz2_fly_gasmask");
    removeheadgear(headgeartype);
    var_19af5fb793f62d25 = 0;
  }

  if(isDefined(var_19af5fb793f62d25)) {
    br_public::updatebrscoreboardstat("headGearType", var_19af5fb793f62d25);
  }

  self notify(#"head_gear_swap_complete");
  self.var_e6e238756ba13f0c = 0;
}

function private equipheadgear(headgeartype) {
  self endon(#"game_ended");
  self endon(#"death_or_disconnect");
  headgeardata = level.headgeardata.gear[headgeartype];

  if([[headgeardata.var_d8ed88d301c75991]](self) == 0) {
    return;
  }

  if(isDefined(headgeardata.var_c615929c785b38db)) {
    self[[headgeardata.var_c615929c785b38db]]();
  }

  self[[headgeardata.var_ef9b6239a74b7964]]();
}

function private removeheadgear(headgeartype) {
  self endon(#"game_ended");
  self endon(#"death_or_disconnect");
  headgeardata = level.headgeardata.gear[headgeartype];

  if(isDefined(headgeardata.var_27498b72660f8f41)) {
    self[[headgeardata.var_27498b72660f8f41]]();
  }

  self[[headgeardata.var_ce0f1a96b9992941]]();
}

function function_43e3a6d7dd5bc804(player, headgeartype, request) {
  headgeardata = level.headgeardata.gear[headgeartype];
  player[[headgeardata.var_ce0f1a96b9992941]]();
  player[[headgeardata.var_4e4dc022e7622dde]]();

  if(isDefined(self.headgearrequests)) {
    self.headgearrequests[request] = undefined;
  }
}

function breakheadgear(headgeartype) {
  headgeardata = level.headgeardata.gear[headgeartype];
  self[[headgeardata.breakfunc]]();

  if(![[headgeardata.var_e59404adc566edd0]](self)) {
    self.headgearrequests = undefined;
    self.headgeartype = undefined;
  }
}

function function_13d44cc7f77cd45b() {
  weapobj = makeweapon("iw8_ges_plyr_loot_pickup");

  if(self hasweapon(weapobj)) {
    if(self isgestureplaying("iw8_ges_pickup_br")) {
      self stopgestureviewmodel("iw8_ges_pickup_br", 0, 1);
    }

    self takeweapon(weapobj);
    waitframe();
  }
}