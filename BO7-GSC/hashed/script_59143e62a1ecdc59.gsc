/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_59143e62a1ecdc59.gsc
**********************************************/

#using script_169d47bdecd29782;
#using script_1ade2fa7cae9593d;
#using scripts\mp\agents\agent_utils.gsc;
#using scripts\mp\ammomods\ammo_mod.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\weapon;
#using scripts\mp\equipment;
#using scripts\mp\supers;

#namespace namespace_64a89dd78801462c;

function init() {
  level callback::add(#"hash_428f65b6d51787a9", &function_6a1dff7522b181b7);
  utility::registersharedfunc(#"skills", #"hash_1f0a435d01dc412b", &function_4ab02db1ecff548f);
  utility::registersharedfunc(#"skills", #"hash_7839ce6cac4cb514", &function_45a49fa10ba1c5c0);
  utility::registersharedfunc(#"skills", #"hash_785df5a84d4d0b95", &function_bf36e8bef03c3f29);
  utility::registersharedfunc(#"skills", #"hash_d1b0a8ba618e0ca8", &function_fd2abc8cbad7a194);
  utility::registersharedfunc(#"skills", #"hash_25bd8d06c6c72273", &function_2ff5f9d82052295f);
  utility::registersharedfunc(#"skills", #"hash_f6f9d82b37317d8c", &function_74adff8703084a80);
  utility::registersharedfunc(#"skills", #"hash_681432bc15a47888", &function_6da65aab0b45cfec);
  utility::registersharedfunc(#"skills", #"hash_a6980b8a3e3542b2", &function_f1797517b1c59066);
  utility::registersharedfunc(#"skills", #"getsuperpointsneeded", &function_cf6f2c63f66e5130);
  utility::registersharedfunc(#"skills", #"hash_cff4503d5032d9d2", &function_cd501488b483301e);
  utility::registersharedfunc(#"skills", #"hash_2ae7f8231121f66c", &function_eb8063e8d65960a8);
  utility::registersharedfunc(#"skills", #"hash_28be1e74b50af850", &function_6815cff7e2c84a4);
  utility::registersharedfunc(#"skills", #"hash_b5a7f9c7f63c374a", &function_219fb835c057409e);
  utility::registersharedfunc(#"skills", #"hash_2fd3deb81c953c81", &function_5fdf96bb61d3685d);
  utility::registersharedfunc(#"skills", #"hash_f097fe7d59e53293", &function_c002df3eb0e0b80f);
  utility::registersharedfunc(#"skills", #"hash_79530ea7319d30d6", &function_e248dde09eb60e6a);
}

function private function_6a1dff7522b181b7(params) {
  if(!params.player || !params.skillref || !params.skilllevel) {
    return;
  }

  waittillframeend();
  params.player function_ddd2baaccd197e94(params.skillref);
}

function private function_fd4ed25107f47900(skillref, skilllevel) {
  if(!skillref) {
    assertmsg("<dev string:x24>");
    return;
  }

  if(!isDefined(skilllevel)) {
    assertmsg("<dev string:x52>");
    return;
  }

  skillbundle = level.var_5ff959d4abc65644[skillref][skilllevel];

  if(!skillbundle) {
    assertmsg("<dev string:x82>" + getxhashsourcename(skillref));
    return;
  }

  return skillbundle;
}

function private function_4ab02db1ecff548f(skillref, skilllevel) {
  skillbundle = function_fd4ed25107f47900(skillref, skilllevel);

  if(!skillbundle) {
    assertmsg("<dev string:xb6>" + getxhashsourcename(skillref));
    return 0;
  }

  lootid = skillbundle.lootid;

  if(!isDefined(lootid)) {
    assertmsg("<dev string:xea>" + getxhashsourcename(skillref));
    return 0;
  }

  return lootid;
}

function private function_45a49fa10ba1c5c0(skillref, skilllevel) {
  skillbundle = function_fd4ed25107f47900(skillref, skilllevel);

  if(!skillbundle) {
    assertmsg("<dev string:x11a>" + getxhashsourcename(skillref));
    return;
  }

  skillcategory = skillbundle.skillcategory;

  if(!isxhash(skillbundle.skillcategory)) {
    skillcategory = tolower(skillcategory);
    skillcategory = getxhash(skillcategory);
  }

  return skillcategory;
}

function private function_bf36e8bef03c3f29(skillref, skilllevel) {
  skillbundle = function_fd4ed25107f47900(skillref, skilllevel);

  if(!skillbundle) {
    assertmsg("<dev string:x150>" + getxhashsourcename(skillref));
    return;
  }

  return loot::function_c09d31266119497d(skillbundle.rarity);
}

function private function_fd2abc8cbad7a194(weapon) {
  return level.var_7b319720bc04b783[weapon.basenamehash];
}

function private function_2ff5f9d82052295f() {
  superref = supers_mp::getcurrentsuperref(#"default");
  return level.var_df3fc2ed023c3c0d[superref];
}

function private function_74adff8703084a80() {
  superref = supers_mp::getcurrentsuperref(#"tactical");
  return level.var_df3fc2ed023c3c0d[superref];
}

function private function_6da65aab0b45cfec() {
  var_39c738dac988d353 = supers_mp::getcurrentsuperref(#"default") ?? [];
  var_ca2d8b6cdb364f = supers_mp::getcurrentsuperref(#"tactical") ?? [];
  return arraycombine(var_39c738dac988d353, var_ca2d8b6cdb364f);
}

function private function_c002df3eb0e0b80f(var_217231e4e27f898a) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  assert(var_217231e4e27f898a.duration > 0, "<dev string:x189>");
  val::set(var_217231e4e27f898a.id, "damage", 0);
  val::set(var_217231e4e27f898a.id, "damage_protection_omnvar", "ui_squadmate_show_damage_protection_" + self.sessionuimemberindex);

  if(var_217231e4e27f898a.scriptable_part && var_217231e4e27f898a.var_332214a1d7a1cdf5) {
    self setscriptablepartstate(var_217231e4e27f898a.scriptable_part, var_217231e4e27f898a.var_332214a1d7a1cdf5, 0);
  }

  if(var_217231e4e27f898a.var_9ac1e827a58377e3) {
    val::set(var_217231e4e27f898a.id, "damage_protection_pgb_post_fx", var_217231e4e27f898a.var_9ac1e827a58377e3);
  }

  wait var_217231e4e27f898a.duration;
  val::reset(var_217231e4e27f898a.id, "damage");
  val::reset(var_217231e4e27f898a.id, "damage_protection_omnvar");

  if(var_217231e4e27f898a.scriptable_part && var_217231e4e27f898a.var_15e4e2ed38ff71d1) {
    self setscriptablepartstate(var_217231e4e27f898a.scriptable_part, var_217231e4e27f898a.var_15e4e2ed38ff71d1, 0);
  }

  if(var_217231e4e27f898a.var_9ac1e827a58377e3) {
    val::reset(var_217231e4e27f898a.id, "damage_protection_pgb_post_fx");
  }
}

function private function_e248dde09eb60e6a(data) {
  player = data.player;

  if(data.cooldown && data.var_30d1e904fc7d78db && function_bfbb0fac6a373179(data)) {
    return;
  }

  if(!data.var_b121bc46582c97be || !isPlayer(self)) {
    ai_tier = namespace_56c17948148b183f::function_93ea8042dfa88681();

    if(!ai_tier || !arraycontains(data.var_3b55b60765b98d29, ai_tier)) {
      return;
    }
  }

  if(randomfloat(1) > data.probability) {
    return;
  }

  var_5e94b7b011663cfd = data.idamage > self.health;
  weapon = data.sweapon ?? data.objweapon;

  if(!weapon) {
    weapon = player getcurrentweapon();
  }

  var_41c8d742f46ed3fb = player ammo_mod::get_ammo_mod_name(weapon);
  var_58e7e0121c794d5c = getarraykeys(level.ammo_mods);
  var_58e7e0121c794d5c = arrayremove(var_58e7e0121c794d5c, "none");

  if(data.var_563eb10bd0071b7d && var_41c8d742f46ed3fb && var_58e7e0121c794d5c.size > 1) {
    var_58e7e0121c794d5c = arrayremove(var_58e7e0121c794d5c, var_41c8d742f46ed3fb);
  }

  if(data.var_37be93f6c213c614.size > 0) {
    struct = utility::random_weighted_struct(data.var_37be93f6c213c614);
    var_35a7e90f80366839 = struct.ammomod;
  }

  if(!var_35a7e90f80366839) {
    var_35a7e90f80366839 = utility::array_random(var_58e7e0121c794d5c);
  }

  player.var_88cc283ee5d29498 = 1;
  var_b1ece7ee0e8bf412 = weapon::buildweapon(level.laststandweapon);
  player ammo_mod::add_ammo_mod_to_weapon(var_b1ece7ee0e8bf412, var_35a7e90f80366839, 0);

  if(ai_tier == 3) {
    var_1a0a60539bea873f = ["fw_ammomod": #"fw_big_game", "deadwire": #"deadwire_big_game", "napalmburst": #"napalmburst_big_game", "shadowvortex": #"shadowvortex_big_game", "cryofreeze": #"cryofreeze_big_game", "brainrot": #"brainrot_big_game", "shatterblast": #"shatterblast_big_game", "lightray": #"lightray_big_game"];
    var_b1487eb1ce65e991 = var_1a0a60539bea873f[var_35a7e90f80366839];
    var_9b94c25b898a5660 = getxhash(var_35a7e90f80366839);
    var_40c64f99a08dd9de = player.zombie_augments[var_9b94c25b898a5660];
    var_d2c1edec5a9f0994 = level.zombie_augments[var_b1487eb1ce65e991].var_9f9a3afac6467400;
    player.zombie_augments[var_9b94c25b898a5660] = {
      #var_4c411197d5638fd4: var_b1487eb1ce65e991
    };
    level.zombie_augments[var_b1487eb1ce65e991].var_9f9a3afac6467400 = 1;
  }

  var_ad5d0f2a4afb15ff = level.perkbundles["specialty_elemental_pop"].var_9de0bd5324529537;
  var_cccb07d81333c1a1 = ammo_mod::function_8690b51476bd5e87(var_5e94b7b011663cfd, data.inflictor, player, data.idamage, data.idflags, "MOD_PISTOL_BULLET", var_b1ece7ee0e8bf412, data.vpoint, data.vdir, data.shitloc, data.timeoffset, data.modelindex, data.partname, data.objweapon, var_ad5d0f2a4afb15ff, weapon, data.var_b8f3721c1cf18fb7, data.var_b121bc46582c97be);

  if(data.cooldown && data.var_30d1e904fc7d78db && var_cccb07d81333c1a1) {
    if(!isDefined(player.var_76e0ffe10856577c)) {
      player.var_76e0ffe10856577c = [];
    }

    player.var_76e0ffe10856577c[data.var_30d1e904fc7d78db] = gettime();
  }

  if(var_b1487eb1ce65e991) {
    player.zombie_augments[var_9b94c25b898a5660] = var_40c64f99a08dd9de;
    level.zombie_augments[var_b1487eb1ce65e991].var_9f9a3afac6467400 = var_d2c1edec5a9f0994;
  }

  player ammo_mod::function_e6267ae500506234(var_b1ece7ee0e8bf412, 0);

  if(var_41c8d742f46ed3fb != "" && var_41c8d742f46ed3fb != "none") {
    if(!player ammo_mod::function_ba9b2ecd18bdbdd8(weapon, var_41c8d742f46ed3fb)) {
      player ammo_mod::add_ammo_mod_to_weapon(weapon, var_41c8d742f46ed3fb);
    }
  }

  return var_35a7e90f80366839;
}

function private function_bfbb0fac6a373179(data) {
  var_241a160eac6a925 = data.player.var_76e0ffe10856577c[data.var_30d1e904fc7d78db];

  if(!var_241a160eac6a925) {
    return false;
  }

  return gettime() - var_241a160eac6a925 < data.cooldown * 1000;
}

function private function_ddd2baaccd197e94(var_30d1e904fc7d78db) {
  if(self.var_76e0ffe10856577c[var_30d1e904fc7d78db]) {
    self.var_76e0ffe10856577c[var_30d1e904fc7d78db] = undefined;
  }
}

function function_6a7d11fd91f732df(slot, var_1078d7a3549450d5, var_27be419a6e61f096) {
  if(!var_1078d7a3549450d5 || !var_27be419a6e61f096 || var_1078d7a3549450d5 == var_27be419a6e61f096) {
    return;
  }

  if(supers_mp::issuperinuse(slot)) {
    return;
  }

  currentpoints = supers_mp::getcurrentsuperpoints(slot);
  newpointtotal = currentpoints / var_1078d7a3549450d5 * var_27be419a6e61f096;
  supers_mp::setsuperbasepoints(newpointtotal, undefined, slot);
}

function function_4b8f034991c3fe5d(skillref, skilllevel) {
  function_9380fc57c2a829d(skillref, skilllevel);
  function_6fad2a8b0930a12c(skillref, skilllevel);
  function_e1389f7630ec7788(skillref, skilllevel);
  function_36b8e52f94f491a1(skillref, skilllevel);
  function_859141ea84ce4e6a(skillref, skilllevel);
  function_6a019a7eeb535781(skillref, skilllevel);
}

function function_c399dada8a4f94b2(skillref) {
  if(self.var_40f8bfdccfee51bf) {
    foreach(var_72943aafce43b22e in getarraykeys(self.var_40f8bfdccfee51bf)) {
      self.var_40f8bfdccfee51bf[var_72943aafce43b22e][skillref] = undefined;

      if(self.var_40f8bfdccfee51bf[var_72943aafce43b22e].size == 0) {
        self.var_40f8bfdccfee51bf[var_72943aafce43b22e] = undefined;
      }
    }

    function_c35a3b1295699754(skillref);
  }

  if(self.var_40f8bfdccfee51bf.size == 0) {
    self.var_40f8bfdccfee51bf = undefined;
  }

  utility::delaythreadendon(level.framedurationseconds, "disconnect", &function_bf5ff675b6c367d3, 0);
}

function private function_27fd0af9fd93c540(var_72943aafce43b22e, skillref, value) {
  assert(var_72943aafce43b22e, "<dev string:x1b0>");
  assert(skillref, "<dev string:x1cc>");
  prevvalue = function_1210c3276b4ef680(var_72943aafce43b22e, skillref);

  if(value != prevvalue) {
    if(!isDefined(self.var_40f8bfdccfee51bf)) {
      self.var_40f8bfdccfee51bf = [];
    }

    if(!isDefined(self.var_40f8bfdccfee51bf[var_72943aafce43b22e])) {
      self.var_40f8bfdccfee51bf[var_72943aafce43b22e] = [];
    }

    self.var_40f8bfdccfee51bf[var_72943aafce43b22e][skillref] = value;
  }

  return prevvalue;
}

function private function_65556bd459a1a91c(var_72943aafce43b22e) {
  return self.var_40f8bfdccfee51bf ? self.var_40f8bfdccfee51bf[var_72943aafce43b22e] : undefined;
}

function private function_1210c3276b4ef680(var_72943aafce43b22e, skillref) {
  if(self.var_40f8bfdccfee51bf && self.var_40f8bfdccfee51bf[var_72943aafce43b22e]) {
    return self.var_40f8bfdccfee51bf[var_72943aafce43b22e][skillref];
  }
}

function private function_9380fc57c2a829d(skillref, skilllevel) {
  skillbundle = level.var_5ff959d4abc65644[skillref][skilllevel];
  function_27fd0af9fd93c540(#"hash_ffd1a1ccd059fcd4", skillref, skillbundle.var_8a7e931ef8403306);
}

function private function_859141ea84ce4e6a(skillref, skilllevel) {
  skillbundle = level.var_5ff959d4abc65644[skillref][skilllevel];
  function_27fd0af9fd93c540(#"points_needed", skillref, skillbundle.var_fd5d1a68b3e94d53);
}

function private function_6fad2a8b0930a12c(skillref, skilllevel) {
  skillbundle = level.var_5ff959d4abc65644[skillref][skilllevel];
  function_27fd0af9fd93c540(#"clip_ammo", skillref, skillbundle.var_b5897eb9041c5c6d);
}

function private function_e1389f7630ec7788(skillref, skilllevel) {
  skillbundle = level.var_5ff959d4abc65644[skillref][skilllevel];
  function_27fd0af9fd93c540(#"hash_fe095f357d0f1c28", skillref, skillbundle.var_d7b45ec30f3ee649);
}

function private function_36b8e52f94f491a1(skillref, skilllevel) {
  skillbundle = level.var_5ff959d4abc65644[skillref][skilllevel];
  function_601b362c69da0cbf(skillref, skillbundle.var_e42104ee9ff4294, 1);
  function_770ff107d609a9(skillref, skillbundle.var_384debb260d2cd06, 1);
}

function private function_6a019a7eeb535781(skillref, skilllevel) {
  skillbundle = level.var_5ff959d4abc65644[skillref][skilllevel];
  var_fa0181af0d6f5cf7 = skillbundle.var_2f6dcf180e151dd8;
  var_bbb9e31466247c8 = skillbundle.var_e9c95aa8826a1df;

  if(var_fa0181af0d6f5cf7 || var_bbb9e31466247c8) {
    function_27fd0af9fd93c540(#"hash_8f006cc684809500", skillref, var_fa0181af0d6f5cf7 ?? 1);
    function_27fd0af9fd93c540(#"hash_2c985273bf8ae8cf", skillref, var_bbb9e31466247c8 ?? 1);
    function_27fd0af9fd93c540(#"hash_e86730c29909fdb6", skillref, skillbundle.abilityref);

    if(!self.var_38986895a5efbd15) {
      zombie_utils::function_dfae6a5bd222c586(&function_43ab268c730b0234);
      agent_utils::function_bc89b9076dd93902(&function_43ab268c730b0234);
      assert(!callback::exists(#"hash_2346898712859996", &function_c2336a915f4039c0));
      callback::add(#"hash_2346898712859996", &function_c2336a915f4039c0);
      self.var_38986895a5efbd15 = 1;
    }
  }
}

function private function_c35a3b1295699754(skillref) {
  assert(self.var_40f8bfdccfee51bf, "<dev string:x1e6>");

  if(self.var_38986895a5efbd15) {
    var_e75b9985fcbae5ed = self.var_40f8bfdccfee51bf[#"hash_8f006cc684809500"];
    var_4dcc8659026b7d22 = self.var_40f8bfdccfee51bf[#"hash_2c985273bf8ae8cf"];

    if((!var_e75b9985fcbae5ed || var_e75b9985fcbae5ed.size == 0) && (!var_4dcc8659026b7d22 || var_4dcc8659026b7d22.size == 0)) {
      zombie_utils::function_10c0c35c21e3ed9d(&function_43ab268c730b0234);
      agent_utils::function_def5273cfe3c9109(&function_43ab268c730b0234);
      assert(callback::exists(#"hash_2346898712859996", &function_c2336a915f4039c0));
      callback::remove(#"hash_2346898712859996", &function_c2336a915f4039c0);
      self.var_38986895a5efbd15 = undefined;
    }
  }
}

function private function_43ab268c730b0234(params) {
  attacker = params.eattacker;

  if(!attacker || !attacker.var_40f8bfdccfee51bf) {
    return params.idamage;
  }

  return function_5b270bfc2728b42e(params, attacker, attacker.var_40f8bfdccfee51bf[#"hash_8f006cc684809500"]);
}

function private function_c2336a915f4039c0(params) {
  attacker = params.eattacker;

  if(!attacker || !attacker.var_40f8bfdccfee51bf) {
    return;
  }

  params.idamage = params.victim function_5b270bfc2728b42e(params, attacker, attacker.var_40f8bfdccfee51bf[#"hash_2c985273bf8ae8cf"]);
}

function private function_5b270bfc2728b42e(params, attacker, var_b2eea1b9a32706f7) {
  if(!var_b2eea1b9a32706f7) {
    return params.idamage;
  }

  weapon = params.sweapon ?? params.objweapon;

  if(!weapon) {
    return params.idamage;
  }

  var_e93a67c34276fb3f = supers_mp::getsuperrefforsuperweapon(weapon);

  if(!var_e93a67c34276fb3f) {
    return params.idamage;
  }

  var_47dee7629e8c5028 = attacker.var_40f8bfdccfee51bf[#"hash_e86730c29909fdb6"];

  if(!var_47dee7629e8c5028) {
    return params.idamage;
  }

  var_e89946f072a20d65 = getxhash(var_e93a67c34276fb3f);

  foreach(skillref in getarraykeys(var_b2eea1b9a32706f7)) {
    var_fbbdc1649b8370a9 = var_47dee7629e8c5028[skillref];

    if(var_e89946f072a20d65 == var_fbbdc1649b8370a9) {
      var_e4f16a5e1bf3498a = var_b2eea1b9a32706f7[skillref];
      return (params.idamage * var_e4f16a5e1bf3498a);
    }
  }

  return params.idamage;
}

function private function_f1797517b1c59066(superref, points) {
  var_82a7497bcb70d506 = function_65556bd459a1a91c(#"hash_ffd1a1ccd059fcd4");

  if(!var_82a7497bcb70d506) {
    return points;
  }

  var_d77b0c0449252ab6 = isxhash(superref) ? superref : getxhash(superref);

  foreach(skillref, var_1110daa6b567a1fb in var_82a7497bcb70d506) {
    if(var_1110daa6b567a1fb > 0) {
      var_5f7758fa25fcb3a3 = function_316056690688b6c7(skillref);

      if(var_5f7758fa25fcb3a3 == var_d77b0c0449252ab6) {
        points += points * var_1110daa6b567a1fb;
      }
    }
  }

  return points;
}

function private function_cf6f2c63f66e5130(superref) {
  return function_a2865af38597ad8b(superref, #"points_needed");
}

function private function_cd501488b483301e(superref) {
  return function_a2865af38597ad8b(superref, #"clip_ammo");
}

function private function_eb8063e8d65960a8(superref) {
  return function_a2865af38597ad8b(superref, #"hash_fe095f357d0f1c28");
}

function private function_a2865af38597ad8b(superref, field) {
  if(!superref) {
    return;
  }

  var_77e54b067da365cf = function_65556bd459a1a91c(field);

  if(!var_77e54b067da365cf) {
    return;
  }

  var_d77b0c0449252ab6 = isxhash(superref) ? superref : getxhash(superref);

  foreach(skillref, value in var_77e54b067da365cf) {
    var_5f7758fa25fcb3a3 = function_316056690688b6c7(skillref);

    if(var_5f7758fa25fcb3a3 == var_d77b0c0449252ab6) {
      return value;
    }
  }
}

function private function_b6c00c93ca4ce13a(var_72943aafce43b22e, skillref, slot, value, var_2f3a5b6401c9cc5c, var_27bb3647b99f3704) {
  prevvalue = function_27fd0af9fd93c540(var_72943aafce43b22e, skillref, value);

  if((value ?? 0) != (prevvalue ?? 0)) {
    function_bf5ff675b6c367d3(var_2f3a5b6401c9cc5c);
  }
}

function private function_5fdf96bb61d3685d(skillref, var_83da8fd4a6239c83, slot, var_ddf9c632d4775273) {
  field = slot == "primary" ? #"hash_9bb70f7f991a48a" : #"hash_7d73bf9bd1c973ea";
  function_b6c00c93ca4ce13a(field, skillref, slot, var_83da8fd4a6239c83, var_ddf9c632d4775273, 0);
}

function private function_601b362c69da0cbf(skillref, var_ae23c0ade44cbe7d, var_4e10d37cc8e4028a) {
  function_b6c00c93ca4ce13a(#"hash_ae78d3e4be74f738", skillref, "secondary", var_ae23c0ade44cbe7d, var_4e10d37cc8e4028a, 1);
}

function private function_770ff107d609a9(skillref, var_ff5dfcb3c876202a, var_4e10d37cc8e4028a) {
  function_b6c00c93ca4ce13a(#"hash_64e81ec7f6efd538", skillref, "secondary", var_ff5dfcb3c876202a, var_4e10d37cc8e4028a, 1);
}

function private function_bf5ff675b6c367d3(var_ddf9c632d4775273) {
  foreach(equipref in equipment_mp::function_46b102c55f314986()) {
    maxammo = equipment_mp::getequipmentmaxammo(equipref);
    currentammo = equipment_mp::getequipmentammo(equipref);
    newammo = var_ddf9c632d4775273 || currentammo > maxammo ? maxammo : currentammo;
    equipment_mp::setequipmentammo(equipref, newammo, maxammo);
    tableinfo = equipment_mp::getequipmenttableinfo(equipref);

    if(tableinfo.bundle.issuper) {
      if(newammo >= maxammo) {
        supers_mp::function_235acb90dc5ccdbe(#"tactical");
        continue;
      }

      supers_mp::superpointschanged(#"tactical");
    }
  }
}

function private function_6815cff7e2c84a4(equipmentref) {
  var_83da8fd4a6239c83 = 0;
  superref = function_e51b0662d0dd8f13(equipmentref);

  if(superref) {
    var_40f8bfdccfee51bf = function_65556bd459a1a91c(#"hash_ae78d3e4be74f738");

    if(var_40f8bfdccfee51bf) {
      foreach(skillref, bonus in var_40f8bfdccfee51bf) {
        superref = function_316056690688b6c7(skillref);

        if(superref == superref) {
          var_83da8fd4a6239c83 += bonus;
        }
      }
    }
  } else {
    slot = equipment_mp::findequipmentslot(equipmentref);

    if(slot) {
      var_98244f0fad94693a = slot == "primary" ? #"hash_9bb70f7f991a48a" : #"hash_7d73bf9bd1c973ea";
      var_40f8bfdccfee51bf = function_65556bd459a1a91c(var_98244f0fad94693a);

      if(var_40f8bfdccfee51bf) {
        foreach(bonus in var_40f8bfdccfee51bf) {
          var_83da8fd4a6239c83 += bonus ?? 0;
        }
      }
    }
  }

  return var_83da8fd4a6239c83;
}

function private function_219fb835c057409e(equipmentref) {
  superref = function_e51b0662d0dd8f13(equipmentref);

  if(superref) {
    var_40f8bfdccfee51bf = function_65556bd459a1a91c(#"hash_64e81ec7f6efd538");

    if(var_40f8bfdccfee51bf.size > 0) {
      return utility::array_max(var_40f8bfdccfee51bf);
    }
  }
}

function private function_e51b0662d0dd8f13(equipmentref) {
  tableinfo = equipment_mp::getequipmenttableinfo(equipmentref);
  superref = tableinfo.bundle.superref;

  if(superref) {
    superref = isxhash(superref) ? superref : getxhash(superref);
  }

  return superref;
}

function private function_316056690688b6c7(skillref) {
  return level.var_5ff959d4abc65644[skillref][0].abilityref;
}