/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\damage_effects.gsc
*********************************************/

#using script_526546c2a2b21d91;
#using scripts\common\callbacks;
#using scripts\common\math;
#using scripts\common\shellshock_utility;
#using scripts\common\swim_common;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\weapon;

#namespace damage_effects;

function init(var_9b255a0fe977d3fa, var_22d5905e922fbec, var_c7ed7c71efc37cd5, var_b1a25a9239f018ef) {
  if(!isDefined(level.var_df984a778b312c7f)) {
    level.var_df984a778b312c7f = 0.55;
  }

  if(!isDefined(level.var_b487d47112fa93d)) {
    level.var_b487d47112fa93d = 0.7;
  }

  level.damage_effects = spawnStruct();
  level.damage_effects.var_9b255a0fe977d3fa = var_9b255a0fe977d3fa;
  level.damage_effects.var_22d5905e922fbec = var_22d5905e922fbec;
  level.damage_effects.var_c7ed7c71efc37cd5 = var_c7ed7c71efc37cd5;
  level.damage_effects.var_b1a25a9239f018ef = var_b1a25a9239f018ef;
  level.damage_effects.var_71fb9e54a35000ee = getdvarint(@ "hash_816b3104c83b99ae", 1) == 1;
  utility::registersharedfunc(#"damage_effects", #"hash_7ff5e70e05a98fb0", &function_62abb01e22577bf9);
  callback::add("on_armor_break", &function_9c2d071fb39faae5);

  if(level.projectbundle.var_404374de902c8ca5) {
    function_f7189a431541745c();
  }

  if(level.gamemodebundle.var_e60b353ab6286751) {
    function_fc21ac568b697622();
  }

  if(!isDefined(level.var_6881a28ba2b60045)) {
    level.var_6881a28ba2b60045 = function_38fb86b5e4b7b3b1();
  }

  function_c80edccdcbe24517();
  function_301ebc09bfa72350();

  if(getdvarint(@ "hash_2c286b3bdd26f426")) {
    function_d8f038b4c9fbcdba();
  }
}

function function_d8f038b4c9fbcdba() {
  level.projectbundle.var_ef6418bd4fa8e55d = 1;
  level.projectbundle.var_464f31339c96f4ea = 1;
  level.projectbundle.var_8bb0c098c608ca9b = 1;
  level.projectbundle.var_a8c3b67e59666db9 = 1;
}

function function_fc7e72915acaa801() {
  if(!isPlayer(self)) {
    return;
  }

  if(!isDefined(self.damage)) {
    self.damage = spawnStruct();
  } else if(isDefined(self.damage.var_be8bd22166474a49)) {
    foreach(overlay in self.damage.var_be8bd22166474a49) {
      if(isDefined(overlay)) {
        overlay destroy();
      }
    }
  }

  self.damage.var_be8bd22166474a49 = [];
  self.damage.var_21b9ceae80e00583 = [];
  self.damage.altdirectionalbloodoverlay = 0;
  self.damage.lastdiretionalbloodtime = -999999;
  self.damage.var_1b128c1413b534a = -999999;
  self.damage.var_7765940a1ee100f = -999999;
  self.damage.var_e8850c713b49f0fd = -999999;
  self.damage.var_e370e6e42d37c44 = -999999;
  self.damage.lastdamagetime = -999999;
  self.damage.var_616c06b5ad3edaf1 = 0;
  self.damage.var_afe3644f2b88911 = 0;
  self.damage.var_3ed5e06d6d3a1175 = 0;
  self.damage.var_99e1bf56c7f1850f = 0;
  self.damage.var_3193bde100f1ac9d = -999999;
  self.damage.var_ecbd4831b1ecab4e = 1;

  if(isDefined(level.projectbundle) && level.projectbundle.var_404374de902c8ca5) {
    function_ddcb7b8e06658e55();
  }

  initdeathsdooroverlaypulse();
  function_ab65deebd45a1f3b();
  function_eae6e9153504e252();
  function_b4c30e05d90273d3();
  thread function_2d7c16d23b87e977();
  thread function_e3bd5dd021a50141();
}

function function_9c2d071fb39faae5(params) {
  if(level.gamemodebundle.var_1a1e0bab1c82c7d1 && isPlayer(self)) {
    self setclientomnvar(o "ui_armor_break", gettime());
  }
}

function onenterdeathsdoor(smeansofdeath) {
  self.damage.var_7765940a1ee100f = gettime();

  if(!isPlayer(self)) {
    return;
  }

  if(self.reduceddamageeffects) {
    return;
  }

  if(level.projectbundle.var_da5287e97e4886a) {
    if(!isbot(self) && !self.var_38620c16757519d1) {
      if(function_27dec7ae8fd0b67b(smeansofdeath)) {
        function_7114bea20f7966e4();
      } else {
        function_23d7fe1244c4a184();
        function_a8b1f372b14f6fe0();
      }
    }
  }

  if(self.deathsdoor) {
    return;
  }

  self.deathsdoor = 1;
  function_7bec040f73ca0296();

  if(level.healthregendisabled) {
    self painvisionon();
  }

  if(!isbot(self) && !self.var_38620c16757519d1) {
    if(!level.projectbundle.var_da5287e97e4886a) {
      if(!self.damage.var_3ed5e06d6d3a1175) {
        if(level.projectbundle.var_464f31339c96f4ea) {
          function_84db26d2e08b6253(2);
        }

        function_41af24893f875219();
        function_8f42d7460c42768();
      }
    } else {
      function_41af24893f875219();
    }
  }

  if(isDefined(level.damage_effects.var_c7ed7c71efc37cd5)) {
    self[[level.damage_effects.var_c7ed7c71efc37cd5]]();
  }

  level callback::callback(#"hash_31605b385a79a03e", {
    #player: self
  });

  if(level.gamemodebundle.var_e60b353ab6286751) {}

  self notify(#"hash_31605b385a79a03e");
}

function onexitdeathsdoor(healed) {
  if(healed) {
    self.painbreathloopsplayed = 0;
    self.hasdonepainbreathloopthislife = 0;
  }

  if(!self.deathsdoor) {
    return;
  }

  self.deathsdoor = 0;

  if(isPlayer(self) && !isbot(self)) {
    function_f36d2fcb0884ef11();
    function_12ead737e0eaa800();
    function_23d7fe1244c4a184();
  }

  if(level.healthregendisabled) {
    self painvisionoff();
  }

  if(isDefined(level.damage_effects.var_b1a25a9239f018ef)) {
    self[[level.damage_effects.var_b1a25a9239f018ef]](!healed);
  }

  self.damage.var_1b128c1413b534a = gettime();
  self notify(#"deaths_door_exit");
  utility::delaythreadendon(0.1, "sndStartDeathsDoorSFX", &function_3ebda8157e05cafe);
}

function function_ab7f2385c14d2139(healed) {
  if(!function_b1fbb5b747b5663a()) {
    return;
  }

  if(!isPlayer(self) || function_b921453be5b6a831()) {
    return;
  }

  function_e7a8119fe7715b09();
  function_3ccde4410e6b0443();

  if(isPlayer(self) && !isbot(self) && !self.damage.var_44a4710e972906b2) {
    function_374c3331659edb75();
  }
}

function function_a19591252686e9dd(healed) {
  if(!function_b1fbb5b747b5663a()) {
    return;
  }

  if(!function_b921453be5b6a831()) {
    return;
  }

  function_e7a8119fe7715b09(0);

  if(isPlayer(self) && !isbot(self)) {
    function_eae44f812199514d();
  }

  self.damage.var_e8850c713b49f0fd = gettime();
  function_4ba06b084708abfb();
}

function function_fc1da0746e9f5564(idamage, einflictor, eattacker, evictim, smeansofdeath, vpoint, lightarmordamage, objweapon, shitloc) {
  damageeffects(idamage, einflictor, eattacker, evictim, smeansofdeath, vpoint, lightarmordamage, objweapon, shitloc);
}

function playerdamageeffects(idamage, einflictor, eattacker, evictim, smeansofdeath, vpoint, lightarmordamage, objweapon, shitloc, vdir) {
  damageeffects(idamage, einflictor, eattacker, evictim, smeansofdeath, vpoint, lightarmordamage, objweapon, shitloc, vdir);
}

function falldamageeffects(falldamage, var_26513e86ba7265ea, var_26744886ba98c3a0, var_ed71587cca5f2fdb, var_ed4e4e7cca38d225) {
  if(falldamage == 0) {
    return;
  }

  if(self function_4bbc5b259f2dd62c() && getdvarfloat(@ "hash_6d2627647f7a6ac8", 1) == 1) {
    return;
  }

  falldamage = min(self.maxhealth, falldamage);
  factor = falldamage / self.maxhealth;
  factor = math::normalized_float_smooth_out(factor);

  if(isDefined(level.gamemodebundle.var_9dc5edc65bd633fe)) {
    var_72e8a6e0f6933539 = math::factor_value(0.8, 1, factor);
    var_501453b192a71436 = math::factor_value(1, 0.3, factor);
    pbgpostfxbundlestart(self, level.gamemodebundle.var_9dc5edc65bd633fe, var_501453b192a71436, var_72e8a6e0f6933539);
  }

  if(level.projectbundle.var_4c6526c76e411c75) {
    mag = math::factor_value(0.35, 0.61, factor);
    time = math::factor_value(0.32, 0.4, factor);
    self earthquakeforplayer(mag, time, self.origin, 5000);
  }

  if(self function_4bbc5b259f2dd62c() && level.projectbundle.var_dab1c2079efa9082) {
    return;
  }

  if(level.projectbundle.var_bec849b8d4def8da) {
    if(factor < 0.33) {
      if(level.projectbundle.var_7d9d6164fc942323 != "") {
        self playlocalsound(level.projectbundle.var_7d9d6164fc942323);
      }
    } else if(factor < 0.7) {
      if(level.projectbundle.var_b674130f2c20bad != "") {
        self playlocalsound(level.projectbundle.var_b674130f2c20bad);
      }
    } else if(level.projectbundle.var_6ef0fe0929468e5c != "") {
      self playlocalsound(level.projectbundle.var_6ef0fe0929468e5c);
    }
  }

  var_b2ba5d0eb410fee3 = getdvarfloat(@ "scr_falling_damage_min_shock_factor", 0.5);

  if(factor >= var_b2ba5d0eb410fee3) {
    var_9e2ac730317fd742 = getdvarfloat(@ "scr_falling_damage_max_shock_duration", level.projectbundle.var_fd842a18c1abd8be);
    var_7143686bce02003d = 1 - var_b2ba5d0eb410fee3;
    shockfactor = (factor - var_b2ba5d0eb410fee3) / var_7143686bce02003d;
    shockduration = shockfactor * var_9e2ac730317fd742;
    shellshock_utility::_shellshock(getxhashasset(tolower(level.projectbundle.falldamageshock)), #"damage", shockduration, 0, 0);
  }

  if(level.projectbundle.var_464f31339c96f4ea) {
    intensity = math::factor_value(5.51, 10.49, factor);
    intensity = int(round(intensity));

    if(intensity > 8) {
      function_215449d89c78ba2c();
    }

    function_9b917b5c0140143c(intensity);
    return;
  }

  var_eee13de19bf1ebaa = var_26513e86ba7265ea ?? 0.5;
  var_ef0447e19c184960 = var_26744886ba98c3a0 ?? 0.5;
  pulsealphamin = var_ed71587cca5f2fdb ?? 0.3;
  pulsealphamax = var_ed4e4e7cca38d225 ?? 0.7;
  pulsetime = math::factor_value(var_eee13de19bf1ebaa, var_ef0447e19c184960, factor);
  pulsealpha = math::factor_value(pulsealphamin, pulsealphamax, factor);
  function_26b66cf8cd25584f(pulsealpha, pulsetime);
}

function function_c0599ac395bb08c4() {
  fadetime = 3000;
  thread function_eccb5c90bcab510c(self, 0, getdvarint(@ "hash_d19a1653066cd960", fadetime));
}

function private function_eccb5c90bcab510c(player, var_98b6d38320fb65c2, fadetime = 0) {
  level endon(#"game_ended");
  player endon(#"disconnect");

  if(!isDefined(player.var_2a98d793d9ac5562)) {
    player.var_2a98d793d9ac5562 = [];
  }

  if(player.var_2a98d793d9ac5562[var_98b6d38320fb65c2]) {
    return;
  }

  function_c46403e02a1dcc7d(player, var_98b6d38320fb65c2, fadetime);
  player.var_2a98d793d9ac5562[var_98b6d38320fb65c2] = 1;
  waittime = level.framedurationseconds + fadetime / 1000;
  wait waittime;
  player.var_2a98d793d9ac5562[var_98b6d38320fb65c2] = undefined;
}

function function_414da3ff14df86f3() {
  thread function_eccb5c90bcab510c(self, 0, 0);
}

function function_215449d89c78ba2c() {
  self.var_dc0bd2510ceae040 = gettime();
}

function function_dc0bd2510ceae040() {
  if(isDefined(self.var_dc0bd2510ceae040) && gettime() - self.var_dc0bd2510ceae040 < 750) {
    return 1;
  }

  self.var_dc0bd2510ceae040 = undefined;
  return 0;
}

function function_a3869d6203259327() {
  showuidamageflash();
}

function damagescreenshake(idamage, smeansofdeath, lightarmordamage) {
  if(!function_6b7ab87854634b84()) {
    return;
  }

  if(smeansofdeath == "MOD_FALLING" || smeansofdeath == "MOD_BUMP") {
    return;
  }

  if(level.projectbundle.var_e533946d35317a32 && smeansofdeath == "MOD_FIRE") {
    return;
  }

  currenttime = gettime();
  var_a2c463c293a7b331 = function_cc37f85269bbae47(idamage, smeansofdeath, lightarmordamage, currenttime);
  var_2a8d7f90596909e3 = level.projectbundle.var_c8c3e8736187c0f8[var_a2c463c293a7b331].impulsemotion;
  self function_9c6091c690ea2ca3(var_2a8d7f90596909e3);
  self.damage.var_3193bde100f1ac9d = currenttime;
}

function function_cc37f85269bbae47(idamage, smeansofdeath, lightarmordamage, currenttime) {
  var_ce316e72d23d908b = currenttime - self.damage.var_3193bde100f1ac9d;

  if(var_ce316e72d23d908b < 750) {
    var_6ae5e19bdce77dae = math::normalize_value(0, 750, var_ce316e72d23d908b);
    var_7b1a0e38a1538ef7 = math::factor_value(0, -0.35, 1 - var_6ae5e19bdce77dae);
  } else {
    var_6ae5e19bdce77dae = math::normalize_value(0, 2000, var_ce316e72d23d908b - 750);
    var_7b1a0e38a1538ef7 = math::factor_value(0, 1 - self.damage.var_ecbd4831b1ecab4e, var_6ae5e19bdce77dae);
  }

  var_6e252af50aaf185d = math::normalize_value(level.projectbundle.var_32a30d5d7b98f5cf, level.projectbundle.var_3b0a2aefa4903f49, idamage);
  var_e3b5b76f84e06ef8 = math::factor_value(0.4, 1, var_6e252af50aaf185d);
  self.damage.var_ecbd4831b1ecab4e += var_7b1a0e38a1538ef7;
  self.damage.var_ecbd4831b1ecab4e = clamp(self.damage.var_ecbd4831b1ecab4e, 0, 1);
  var_a2c463c293a7b331 = round(var_e3b5b76f84e06ef8 * self.damage.var_ecbd4831b1ecab4e * level.projectbundle.var_c8c3e8736187c0f8.size);
  var_a2c463c293a7b331 = int(clamp(var_a2c463c293a7b331, 0, level.projectbundle.var_c8c3e8736187c0f8.size - 1));
  return var_a2c463c293a7b331;
}

function private function_c80edccdcbe24517() {
  if(!function_3c66110c15ef8b8e()) {
    return;
  }

  callback::add(#"hash_be5d6ef21120e023", &function_e7302a4eea4a864);
  callback::add(#"hash_da84f662d754013b", &function_e8e4555050c92d50);
}

function private function_eae6e9153504e252() {
  if(!function_3c66110c15ef8b8e()) {
    return;
  }

  self.damage.var_c5f311d6f6425e6c = gettime();
  self.damage.var_bfe50dcfa201091a = self.origin[2];
}

function private function_e7302a4eea4a864(params) {
  if(!isPlayer(self) || !isDefined(self.damage)) {
    return;
  }

  self.damage.var_c5f311d6f6425e6c = gettime();
  self.damage.var_bfe50dcfa201091a = self.origin[2];
}

function private function_e8e4555050c92d50(params) {
  if(!isPlayer(self) || !isDefined(self.damage) || !isDefined(self.damage.var_c5f311d6f6425e6c)) {
    return;
  }

  if(self ismantling()) {
    return;
  }

  var_303a9bfccda71d76 = gettime() - self.damage.var_c5f311d6f6425e6c;
  airdrop = self.damage.var_bfe50dcfa201091a - self.origin[2];

  if(airdrop < -20) {
    var_2a8d7f90596909e3 = undefined;
  } else if(airdrop < 30) {
    if(var_303a9bfccda71d76 < 100) {
      var_2a8d7f90596909e3 = undefined;
    } else if(var_303a9bfccda71d76 < 350) {
      var_2a8d7f90596909e3 = level.projectbundle.var_5a14a387c4e07330;
    } else {
      var_2a8d7f90596909e3 = level.projectbundle.var_d588a988dbda4f26;
    }
  } else if(airdrop < 100) {
    var_2a8d7f90596909e3 = level.projectbundle.var_d588a988dbda4f26;
  } else if(airdrop < 240) {
    var_2a8d7f90596909e3 = level.projectbundle.var_c4ab9f88cea0c66f;
  } else {
    var_2a8d7f90596909e3 = level.projectbundle.var_c603c20afa693f77;
  }

  if(isDefined(var_2a8d7f90596909e3)) {
    self function_9c6091c690ea2ca3(var_2a8d7f90596909e3);
  }
}

function private function_301ebc09bfa72350() {
  if(function_4c9f147158908a8f()) {
    level._effect["breath_exh_light"] = loadfxasset(level.gamemodebundle.var_fe6e8424eb62379c);
    level._effect["breath_exh_med"] = loadfxasset(level.gamemodebundle.var_2bb346ad62a69d1e);
    level._effect["breath_exh_heavy"] = loadfxasset(level.gamemodebundle.var_6c156499d6ee5be3);
  }
}

function function_b4c30e05d90273d3() {
  if(!function_4c9f147158908a8f()) {
    return;
  }

  if(!isPlayer(self) || !isalive(self)) {
    return;
  }

  if(!function_5b132c232b742ddf()) {
    return;
  }

  level.player thread function_dc3f62d4960cafd5();
}

function function_dc3f62d4960cafd5() {
  self notify(#"hash_c5089d26cc08297f");
  self endon(#"hash_c5089d26cc08297f");
  self endon(#"death_or_disconnect");

  while(true) {
    self waittill(#"hash_9b72adaf66d54eb7", type);

    if(getdvarint(@ "hash_fd7df1e6dbdef7e9", 0)) {
      iprintlnbold(type);
    }

    if(function_3c46ab06e9d59893()) {
      vfx = function_a71fee05a4db408(type);
      playfxontagforclients(level._effect[vfx], self, "tag_origin", self);
    }
  }
}

function private function_5b132c232b742ddf() {
  return level.var_b71007f65426e929;
}

function private function_a71fee05a4db408(type) {
  switch (type) {
    case #"hash_a18cdb0bc422300":
    case #"hash_215e95779a031af6":
    case #"hash_21c1085f9d6a42b0":
    case #"hash_2dfaba74cd8c70e1":
    case #"hash_2fe47f593863e8e1":
    case #"hash_56642fcca464d95d":
    case #"hash_7035900fc5513237":
    case #"hash_776fded5fd6cfefe":
    case #"hash_9d91d549829c1b85":
    case #"hash_a9afdbd997d301ac":
    case #"hash_af3d2cdae6d2f698":
    case #"hash_cba800daa64db4d9":
    case #"hash_e28e653e60a930da":
    case #"hash_e5d27197139370ae":
      return "breath_exh_heavy";
    case #"hash_924b8f06693095a":
    case #"hash_251d791d72234760":
    case #"hash_468996c7aaf95bfe":
    case #"hash_54f7003ab5530a27":
    case #"hash_6c49a6364c8f28f8":
    case #"hash_91863a69961b3e7a":
    case #"hash_93387a85ca6f106c":
    case #"hash_acc3008c2b3748f9":
    case #"hash_d62d1eb0179f70bb":
    case #"hash_ee71bdc2aeaff9dd":
    case #"hash_f7839cdd5c57ac44":
      return "breath_exh_light";
    default:
      return "breath_exh_med";
  }
}

function private function_3c46ab06e9d59893() {
  if(!isalive(self)) {
    return false;
  }

  if(!self.iscold) {
    return false;
  }

  if(self isswimunderwater()) {
    return false;
  }

  return true;
}

function function_64c247b6e0b566cd(postfxbundle = level.gamemodebundle.pbgpostfxbundle_pain) {
  pbgpostfx::setpain({
    #postfxbundlename: postfxbundle
  });
}

function function_ae27c589e09c3181(smeansofdeath) {
  switch (smeansofdeath ?? "") {
    case #"hash_3c20f39c73a1422b":
    case #"hash_571e46e17a3cf2e3":
    case #"hash_66cb246f3e55fbe2":
    case #"hash_a86d8c43482948a4":
    case #"hash_a911a1880d996edb":
    case #"hash_c22b13f81bed11f0":
      return true;
  }

  return false;
}

function function_1e948faff668cf2(smeansofdeath) {
  switch (smeansofdeath ?? "") {
    case #"hash_b15027ffbdc0ecb":
    case #"hash_b1078ff213fddba6":
    case #"hash_e5033ccbb2f0e988":
      return true;
  }

  return false;
}

function function_3919f2c3b31dabb6(smeansofdeath) {
  if(smeansofdeath == "MOD_FIRE") {
    return true;
  }

  return false;
}

function function_350d5615a4efa50b(smeansofdeath) {
  if(smeansofdeath == "MOD_DOWN") {
    return true;
  }

  return false;
}

function function_d17f520e615a9b42() {
  if(isdeathsdoor()) {
    return true;
  }

  if(isDefined(self.damage.var_1b128c1413b534a) && gettime() - self.damage.var_1b128c1413b534a < 2000) {
    return true;
  }

  return false;
}

function function_724e8a0b2df6c8fa() {
  if(function_b921453be5b6a831()) {
    return true;
  }

  if(isDefined(self.damage.var_e8850c713b49f0fd) && gettime() - self.damage.var_e8850c713b49f0fd < 2000) {
    return true;
  }

  return false;
}

function isdeathsdoor() {
  return self.deathsdoor;
}

function function_b921453be5b6a831() {
  return self.damage.var_616c06b5ad3edaf1;
}

function function_e7a8119fe7715b09(state = 1) {
  self.damage.var_616c06b5ad3edaf1 = state;
}

function function_b1fbb5b747b5663a() {
  if(getdvarint(@ "hash_f1f12de0770e7bb0", 0)) {
    return 0;
  }

  return level.projectbundle.var_e956d74d95c468e4;
}

function function_6b7ab87854634b84() {
  if(getdvarint(@ "hash_3ac128d2ac5b9ebf", 0)) {
    return 0;
  }

  if(level.projectbundle.var_993bb67134b2fe39 && level.projectbundle.var_c8c3e8736187c0f8.size == 0) {
    assertmsg("<dev string:x24>");
  }

  return level.projectbundle.var_993bb67134b2fe39;
}

function function_3c66110c15ef8b8e() {
  if(getdvarint(@ "hash_3ac128d2ac5b9ebf", 0)) {
    return 0;
  }

  return level.projectbundle.var_22c28eacca0721bd;
}

function function_4c9f147158908a8f() {
  if(getdvarint(@ "hash_51cbdc4d2d9ca2ca", 0)) {
    return 0;
  }

  return level.gamemodebundle.var_fa376b701d0ec353;
}

function function_9b7d46471e3fc1e6(damage) {
  if(damage > 0) {
    self.damage.lastdamagetime = gettime();
  }
}

function function_f7189a431541745c() {
  if(!level.gamemodebundle.var_385e12999dd56be5) {
    level._effect["blood_unarmored_front_med"] = loadfxasset("vfx_rex_core_player_1p_blood_forward");
    level._effect["blood_unarmored_back_med"] = loadfxasset("vfx_rex_core_player_1p_blood_back");
    level._effect["blood_unarmored_left_med"] = loadfxasset("vfx_rex_core_player_1p_blood_left");
    level._effect["blood_unarmored_right_med"] = loadfxasset("vfx_rex_core_player_1p_blood_right");
    level._effect["blood_armored_front_med"] = loadfxasset("vfx_rex_core_player_1p_armor_mid");
    level._effect["blood_armored_back_med"] = loadfxasset("vfx_rex_core_player_1p_armor_back");
    level._effect["blood_armored_left_med"] = loadfxasset("vfx_rex_core_player_1p_armor_left");
    level._effect["blood_armored_right_med"] = loadfxasset("vfx_rex_core_player_1p_armor_right");
    level._effect["blood_deathsdoor"] = loadfxasset("vfx_rex_core_player_1p_blood_deathsdoor_01");
    return;
  }

  if(level.gamemodebundle.var_5b2f193031e1cb3f) {
    var_875b51f0097e5b18 = getscriptbundle(level.gamemodebundle.var_5b2f193031e1cb3f);
    level._effect["blood_unarmored_front_med"] = loadfxasset(var_875b51f0097e5b18.blood_unarmored_front_med);
    level._effect["blood_unarmored_back_med"] = loadfxasset(var_875b51f0097e5b18.blood_unarmored_back_med);
    level._effect["blood_unarmored_left_med"] = loadfxasset(var_875b51f0097e5b18.blood_unarmored_left_med);
    level._effect["blood_unarmored_right_med"] = loadfxasset(var_875b51f0097e5b18.blood_unarmored_right_med);
    level._effect["blood_armored_front_med"] = loadfxasset(var_875b51f0097e5b18.blood_armored_front_med);
    level._effect["blood_armored_back_med"] = loadfxasset(var_875b51f0097e5b18.blood_armored_back_med);
    level._effect["blood_armored_left_med"] = loadfxasset(var_875b51f0097e5b18.blood_armored_left_med);
    level._effect["blood_armored_right_med"] = loadfxasset(var_875b51f0097e5b18.blood_armored_right_med);
    level._effect["blood_deathsdoor"] = loadfxasset(var_875b51f0097e5b18.blood_deathsdoor);
    level._effect["blood_killcam"] = loadfxasset(var_875b51f0097e5b18.blood_killcam);
    level._effect["blood_screen_back"] = loadfxasset(var_875b51f0097e5b18.blood_screen_back);
    level._effect["blood_screen_forward"] = loadfxasset(var_875b51f0097e5b18.blood_screen_forward);
    level._effect["blood_screen_left"] = loadfxasset(var_875b51f0097e5b18.blood_screen_left);
    level._effect["blood_screen_right"] = loadfxasset(var_875b51f0097e5b18.blood_screen_right);
    level._effect["blood_headshot"] = loadfxasset(var_875b51f0097e5b18.blood_headshot);
    level._effect["blood_back_ch"] = loadfxasset(var_875b51f0097e5b18.blood_back_ch);
    level._effect["blood_left_ch"] = loadfxasset(var_875b51f0097e5b18.blood_left_ch);
    level._effect["blood_mid_ch"] = loadfxasset(var_875b51f0097e5b18.blood_mid_ch);
    level._effect["blood_right_ch"] = loadfxasset(var_875b51f0097e5b18.blood_right_ch);
  }
}

function function_ddcb7b8e06658e55() {
  self.damage.var_36f37abd252184c6 = [];

  if(!level.gamemodebundle.var_385e12999dd56be5) {
    self.damage.var_36f37abd252184c6["blood_unarmored_front_med"] = -9999999;
    self.damage.var_36f37abd252184c6["blood_unarmored_back_med"] = -9999999;
    self.damage.var_36f37abd252184c6["blood_unarmored_left_med"] = -9999999;
    self.damage.var_36f37abd252184c6["blood_unarmored_right_med"] = -9999999;
    self.damage.var_36f37abd252184c6["blood_armored_front_med"] = -9999999;
    self.damage.var_36f37abd252184c6["blood_armored_back_med"] = -9999999;
    self.damage.var_36f37abd252184c6["blood_armored_left_med"] = -9999999;
    self.damage.var_36f37abd252184c6["blood_armored_right_med"] = -9999999;
  } else {
    self.damage.var_36f37abd252184c6["blood_unarmored_front_med"] = -9999999;
    self.damage.var_36f37abd252184c6["blood_unarmored_back_med"] = -9999999;
    self.damage.var_36f37abd252184c6["blood_unarmored_left_med"] = -9999999;
    self.damage.var_36f37abd252184c6["blood_unarmored_right_med"] = -9999999;
    self.damage.var_36f37abd252184c6["blood_deathsdoor"] = -9999999;
    self.damage.var_36f37abd252184c6["blood_armored_front_med"] = -9999999;
    self.damage.var_36f37abd252184c6["blood_armored_back_med"] = -9999999;
    self.damage.var_36f37abd252184c6["blood_armored_left_med"] = -9999999;
    self.damage.var_36f37abd252184c6["blood_armored_right_med"] = -9999999;
    self.damage.var_36f37abd252184c6["blood_killcam"] = -9999999;
    self.damage.var_36f37abd252184c6["blood_screen_back"] = -9999999;
    self.damage.var_36f37abd252184c6["blood_screen_forward"] = -9999999;
    self.damage.var_36f37abd252184c6["blood_screen_left"] = -9999999;
    self.damage.var_36f37abd252184c6["blood_screen_right"] = -9999999;
    self.damage.var_36f37abd252184c6["blood_headshot"] = -9999999;
    self.damage.var_36f37abd252184c6["blood_back_ch"] = -9999999;
    self.damage.var_36f37abd252184c6["blood_left_ch"] = -9999999;
    self.damage.var_36f37abd252184c6["blood_mid_ch"] = -9999999;
    self.damage.var_36f37abd252184c6["blood_right_ch"] = -9999999;
  }

  self.damage.var_5cca578d4e528b0b = -999999;
}

function function_1e8905858f17456b(vfxid, currenttime) {
  self.damage.var_36f37abd252184c6[vfxid] = currenttime;
}

function function_dbe4bdbb0a9c16d9() {
  self thread[[level.damage_effects.var_22d5905e922fbec]]();
}

function function_969f93d53616a231(vfxid) {
  if(!isDefined(self) || !isDefined(self.damage) || !isDefined(self.damage.var_36f37abd252184c6)) {
    assertmsg("<dev string:x93>" + vfxid + "<dev string:xb3>");
  }

  keys = getarraykeys(self.damage.var_36f37abd252184c6);

  if(!arraycontains(keys, vfxid)) {
    assertmsg("<dev string:x112>" + vfxid + "<dev string:x11b>");
  }
}

function function_1c301d9880ec1528() {
  if(isDefined(level.gamemodebundle.var_f32418127adb1042)) {
    str_submix = level.gamemodebundle.var_f32418127adb1042;
    n_fadetime = level.gamemodebundle.var_abec16e90b260d5b ?? float(-1);
    n_scale = level.gamemodebundle.var_aa505d67d375c298 ?? 1;
    self setsoundsubmix(str_submix, n_fadetime, n_scale);
  }
}

function function_e8cba6f10a4635e9() {
  if(isDefined(level.gamemodebundle.var_f32418127adb1042)) {
    str_submix = level.gamemodebundle.var_f32418127adb1042;
    n_fadetime = level.gamemodebundle.var_1fe339836deb2428 ?? float(-1);
    self clearsoundsubmix(str_submix, n_fadetime);
  }
}

function playerbreathingpainsound() {
  self endon(#"death_or_disconnect");
  self endon(#"deaths_door_exit");
  self endon(#"healed");
  self endon(#"joined_spectators");
  self endon(#"last_stand_exit");
  level endon(#"game_ended");

  if(!isDefined(self.painbreathloopsplayed)) {
    self.painbreathloopsplayed = 0;
  }

  if(level.gamemodebundle.var_9fca605755fb380a == #"hash_6b808ce6a5a4ce47") {
    if(function_4042d2fbe6237835(#"hash_6b808ce6a5a4ce47")) {
      level.gamemodebundle.var_9fca605755fb380a = undefined;
    } else {
      self enableplayerbreathsystem(0);
      self playlocalsound("plr_breath_pain_init");
    }
  }

  wait 0.5;

  while(true) {
    if(utility::isusingremote()) {
      waitframe();
      continue;
    }

    if(!val::get("health_regen") || level.healthregendisabled || level.var_6a872024f536a219 < 40) {
      self.painbreathloopsplayed++;

      if(self.painbreathloopsplayed > (self.hasdonepainbreathloopthislife ? 1 : 4)) {
        wait 1;
        self.hasdonepainbreathloopthislife = 1;
        onexitdeathsdoor(0);
        break;
      }
    }

    if(level.gamemodebundle.var_9fca605755fb380a == #"hash_6b808ce6a5a4ce47") {
      self playlocalsound("plr_breath_pain_ong_inh");
      wait math::round_float(2.55, 2);
      self playlocalsound("plr_breath_pain_ong_exh");
      wait math::round_float(2.55, 2);
      continue;
    }

    self playlocalsound("plr_breath_pain_ong_inh");
    wait 1.7;
    self playlocalsound("plr_breath_pain_ong_exh");
    wait 1.7;
  }
}

function updatefirsttimedamaged() {
  if((level.var_63d1c72ce3422d7a ?? function_15bf270501d22aaa()) > 2000) {
    assert(isDefined(level.var_9196ec5c24823331));

    if(!isDefined(self.lasttimedamaged)) {
      self.firsttimedamaged = gettime();
      return;
    }

    if(gettime() - self.lasttimedamaged > level.var_9196ec5c24823331) {
      self.firsttimedamaged = gettime();
    }
  }
}

function function_a9ae7b1d997859e9() {
  self.attackers = [];
  self.attackerdata = [];
}

function function_27ca464df86b9b02() {
  return function_15bf270501d22aaa() > 2000;
}

function removeoldattackersovertime() {
  self endon(#"damage");
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");

  if(!isDefined(self.attackers)) {
    return;
  }

  var_63d1c72ce3422d7a = function_15bf270501d22aaa();

  while(true) {
    time = gettime();

    foreach(guid, attacker in self.attackers) {
      if(isDefined(attacker) && time - self.attackerdata[guid].lasttimedamaged < var_63d1c72ce3422d7a) {
        continue;
      }

      self.attackers[guid] = undefined;
      self.attackerdata[guid] = undefined;
    }

    waitframe();
  }
}

function initdeathsdooroverlaypulse() {
  if(level.projectbundle.var_464f31339c96f4ea) {
    return;
  }

  if(!(isDefined(level.projectbundle) && isDefined(level.projectbundle.var_d5e8b3677ff3a87a))) {
    shader = "ui_player_pain_deathsdoor_pulse_overlay";
  } else {
    shader = level.projectbundle.var_d5e8b3677ff3a87a;
  }

  self.damage.deathsdooroverlaypulse = newclienthudelem(self);
  self.damage.deathsdooroverlaypulse.sort = 9;
  self.damage.deathsdooroverlaypulse.x = 0;
  self.damage.deathsdooroverlaypulse.y = 0;
  self.damage.deathsdooroverlaypulse.alignx = "left";
  self.damage.deathsdooroverlaypulse.aligny = "top";
  self.damage.deathsdooroverlaypulse.foreground = 0;
  self.damage.deathsdooroverlaypulse.lowresbackground = 1;
  self.damage.deathsdooroverlaypulse.horzalign = "fullscreen";
  self.damage.deathsdooroverlaypulse.vertalign = "fullscreen";
  self.damage.deathsdooroverlaypulse.alpha = 0;
  self.damage.deathsdooroverlaypulse.enablehudlighting = 0;
  self.damage.deathsdooroverlaypulse.scramblerdisabled = 1;
  self.damage.deathsdooroverlaypulse setshader(shader, 640, 480);
  self.damage.deathsdooroverlaypulse.masteralpha = 0;
  self.damage.var_be8bd22166474a49[self.damage.var_be8bd22166474a49.size] = self.damage.deathsdooroverlaypulse;
}

function function_ab65deebd45a1f3b() {
  if(level.projectbundle.var_9a1394c33dfd79f0) {
    return;
  }

  if(!(isDefined(level.projectbundle) && isDefined(level.projectbundle.var_ef7504f479065dd9))) {
    shader = "ui_player_pain_blood_overlay";
  } else {
    shader = level.projectbundle.var_ef7504f479065dd9;
  }

  self.damage.var_f75e894d2c972ee9 = newclienthudelem(self);
  self.damage.var_f75e894d2c972ee9.sort = 10;
  self.damage.var_f75e894d2c972ee9.x = 0;
  self.damage.var_f75e894d2c972ee9.y = 0;
  self.damage.var_f75e894d2c972ee9.alignx = "left";
  self.damage.var_f75e894d2c972ee9.aligny = "top";
  self.damage.var_f75e894d2c972ee9.foreground = 0;
  self.damage.var_f75e894d2c972ee9.lowresbackground = 1;
  self.damage.var_f75e894d2c972ee9.horzalign = "fullscreen";
  self.damage.var_f75e894d2c972ee9.vertalign = "fullscreen";
  self.damage.var_f75e894d2c972ee9.alpha = 0;
  self.damage.var_f75e894d2c972ee9.enablehudlighting = 0;
  self.damage.var_f75e894d2c972ee9.scramblerdisabled = 1;
  self.damage.var_f75e894d2c972ee9 setshader(shader, 640, 480);
  self.damage.var_21b9ceae80e00583 = arraycombine(self.damage.var_be8bd22166474a49, [self.damage.var_f75e894d2c972ee9]);
}

function private function_2d7c16d23b87e977() {
  self notify(#"hash_f55fe2f13765c61");
  self endon(#"hash_f55fe2f13765c61");
  overlays = self.damage.var_be8bd22166474a49;
  utility::waittill_any("death_or_disconnect", "ending_cinematic");

  foreach(overlay in overlays) {
    if(isDefined(overlay)) {
      overlay destroy();
    }
  }

  if(isDefined(self) && self isconnected()) {
    if(level.projectbundle.var_464f31339c96f4ea) {
      function_84db26d2e08b6253(0);
    }

    if(function_b1fbb5b747b5663a()) {
      function_bf638d276a175e4e();
    }

    if(level.projectbundle.var_da5287e97e4886a) {
      function_e9d5bd60f242763();
    }

    if(level.projectbundle.var_9a1394c33dfd79f0 || level.projectbundle.var_404374de902c8ca5) {
      if(self.damage.var_3ed5e06d6d3a1175) {
        self.damage.var_3ed5e06d6d3a1175 = 0;
      }

      function_414da3ff14df86f3();
    }

    function_39e2c9af4aaa0e8b();
  }
}

function private function_e3bd5dd021a50141() {
  self notify(#"hash_d4601ac6f2797545");
  self endon(#"hash_d4601ac6f2797545");
  overlays = self.damage.var_21b9ceae80e00583;
  utility::waittill_any("disconnect", "death_delay_finished", "spawned", "ending_cinematic");

  foreach(overlay in overlays) {
    if(isDefined(overlay)) {
      overlay destroy();
    }
  }

  if(isDefined(self) && self isconnected()) {
    if(level.projectbundle.var_464f31339c96f4ea) {
      function_84db26d2e08b6253(0);
    }

    if(function_b1fbb5b747b5663a()) {
      function_bf638d276a175e4e();
    }

    if(level.projectbundle.var_da5287e97e4886a) {
      function_e9d5bd60f242763();
    }

    if(level.projectbundle.var_9a1394c33dfd79f0 || level.projectbundle.var_404374de902c8ca5) {
      if(self.damage.var_3ed5e06d6d3a1175) {
        self.damage.var_3ed5e06d6d3a1175 = 0;
      }

      function_414da3ff14df86f3();
    }

    function_39e2c9af4aaa0e8b();
  }
}

function private function_6318913aa478d700(alphavalue) {
  if(getdvarint(@ "touch_enabled")) {
    return (alphavalue * 0.6);
  }

  if(isDefined(self.perks["specialty_reduce_death_door"])) {
    return (alphavalue * 0.5);
  }

  return alphavalue;
}

function private function_40f64353c6aec349() {
  if(!isDefined(self)) {
    return;
  }

  if(!isPlayer(self)) {
    return;
  }

  if(level.gamemodebundle.var_3f4afcb4c7c3085f && self getscriptablehaspart("deaths_door")) {
    self setscriptablepartstate("deaths_door", "loop_sound_on", 0);
  }
}

function private function_39e2c9af4aaa0e8b() {
  if(!isDefined(self)) {
    return;
  }

  if(!isPlayer(self)) {
    return;
  }

  if(level.gamemodebundle.var_3f4afcb4c7c3085f && self getscriptablehaspart("deaths_door")) {
    self setscriptablepartstate("deaths_door", "loop_sound_off", 0);
  }
}

function private function_7bec040f73ca0296() {
  if(self.deathsdoorsfx) {
    return;
  }

  if(self.var_38620c16757519d1) {
    return;
  }

  if(self.inlaststand && level.gamemodebundle.var_4d995a7e8f2fe6db) {
    return;
  }

  self notify(#"sndStartDeathsDoorSFX");
  self.deathsdoorsfx = 1;
  self.painbreathloopsplayed = 0;

  if(level.gamemodebundle.var_9fca605755fb380a != #"hash_6b808ce6a5a4ce47") {
    self enableplayerbreathsystem(0);
  }

  self setentitysoundcontext("deaths_door", "active", 0.1);
  function_1c301d9880ec1528();
  function_40f64353c6aec349();

  if(!level.gamemodebundle.var_faebbaa9bdf8fa64) {
    self notify(#"hash_8a4f2396a57e506e");
  }

  if(isDefined(level.gamemodebundle.var_9d44880cfd22ca3c) && soundexists(level.gamemodebundle.var_9d44880cfd22ca3c)) {
    playworldsound(self.origin, level.gamemodebundle.var_9d44880cfd22ca3c, self);
  }

  if(isDefined(level.gamemodebundle.var_ba8ee46a4a66aee2) && soundexists(level.gamemodebundle.var_ba8ee46a4a66aee2)) {
    self stoplocalsound(level.gamemodebundle.var_ba8ee46a4a66aee2);
  }

  if(!level.gamemodebundle.var_58f729c29cb07f02) {
    thread playerbreathingpainsound();
  }
}

function private function_3ebda8157e05cafe() {
  if(!self.deathsdoorsfx) {
    return;
  }

  if(self.var_38620c16757519d1) {
    return;
  }

  self.deathsdoorsfx = 0;
  self setentitysoundcontext("deaths_door", "", 0.1);

  if(level.gamemodebundle.var_9fca605755fb380a != #"hash_6b808ce6a5a4ce47") {
    self enableplayerbreathsystem(1);
  }

  function_e8cba6f10a4635e9();
  function_39e2c9af4aaa0e8b();

  if(self.inlaststand && level.gamemodebundle.var_4d995a7e8f2fe6db) {
    return;
  }

  if(isDefined(level.gamemodebundle.var_9d44880cfd22ca3c) && soundexists(level.gamemodebundle.var_9d44880cfd22ca3c)) {
    function_4009348bd72e9021(level.gamemodebundle.var_9d44880cfd22ca3c, self);
  }

  if(isDefined(level.gamemodebundle.var_ba8ee46a4a66aee2) && soundexists(level.gamemodebundle.var_ba8ee46a4a66aee2)) {
    self playlocalsound(level.gamemodebundle.var_ba8ee46a4a66aee2);
  }

  if(!level.gamemodebundle.var_58f729c29cb07f02) {
    if(level.gamemodebundle.var_9fca605755fb380a == #"hash_6b808ce6a5a4ce47") {
      utility::delaycallendon(2, "death_or_disconnect", &enableplayerbreathsystem, 1);
      return;
    }

    self playlocalsound([[utility::getsharedfunc(#"damage_effects", #"isfemale")]]() ? "Fem_breathing_better" : "breathing_better");
  }
}

function private function_3ccde4410e6b0443() {
  if(self.var_4ebc575d50fe5f68) {
    return;
  }

  self notify(#"hash_6ba6a268b7b2de5");
  self.var_4ebc575d50fe5f68 = 1;
}

function private function_4ba06b084708abfb() {
  if(!self.var_4ebc575d50fe5f68) {
    return;
  }

  self.var_4ebc575d50fe5f68 = 0;
}

function private function_374c3331659edb75() {
  self.damage.var_44a4710e972906b2 = 1;
  self notify(#"hash_8a4f2396a57e506e");
  thread function_72bfd44565ca0849();
}

function private function_41af24893f875219() {
  if(!function_bd6a25759794a78f()) {
    return;
  }

  if(level.projectbundle.var_464f31339c96f4ea) {
    thread function_c5ad022985636375();
    return;
  }

  thread function_eeabc3b1eb3bbef2();
}

function private function_8f42d7460c42768() {
  if(level.projectbundle.var_9a1394c33dfd79f0) {
    function_eb99657542aa3884();
    return;
  }

  function_e03186cc52ff7ea7();
}

function private function_e03186cc52ff7ea7() {
  if(!isDefined(self.damage.var_f75e894d2c972ee9)) {
    return;
  }

  self.damage.var_3ed5e06d6d3a1175 = 1;
  self.damage.var_f75e894d2c972ee9 fadeovertime(0.15);
  self.damage.var_f75e894d2c972ee9.alpha = function_6318913aa478d700(1);
  self.damage.var_f75e894d2c972ee9.var_4d0bb303932140d6 = 1;
}

function private function_eb99657542aa3884() {
  if(!isDefined(self.model) || self.model == "<dev string:x153>") {
    assertmsg("<dev string:x154>");
  }

  if(!utility::hastag(self.model, "<dev string:x1a0>")) {
    assertmsg("<dev string:x1ab>");
  }

  if(!self.damage.var_3ed5e06d6d3a1175) {
    playfxontagforclients(level._effect["blood_deathsdoor"], self, "tag_origin", self, 0);
    self.damage.var_3ed5e06d6d3a1175 = 1;
  }
}

function private function_a8b1f372b14f6fe0() {
  if(!level.projectbundle.var_464f31339c96f4ea) {
    assertmsg("<dev string:x200>");
  }

  if(!isDefined(self.model) || self.model == "<dev string:x153>") {
    assertmsg("<dev string:x154>");
  }

  if(!utility::hastag(self.model, "<dev string:x1a0>")) {
    assertmsg("<dev string:x1ab>");
  }

  if(!self.damage.var_3ed5e06d6d3a1175) {
    function_84db26d2e08b6253(2);
    function_64c247b6e0b566cd(level.gamemodebundle.pbgpostfxbundle_pain);
    playfxontagforclients(level._effect["blood_deathsdoor"], self, "tag_origin", self, 0);
    self.damage.var_3ed5e06d6d3a1175 = 1;
  }
}

function private function_27dec7ae8fd0b67b(smeansofdeath) {
  if(self.damage.var_3ed5e06d6d3a1175) {
    return false;
  }

  if(isDefined(smeansofdeath) && smeansofdeath == "MOD_FIRE") {
    return true;
  }

  return false;
}

function private function_7114bea20f7966e4() {
  if(!self.damage.var_99e1bf56c7f1850f) {
    if(!level.projectbundle.var_464f31339c96f4ea) {
      assertmsg("<dev string:x200>");
    }

    function_84db26d2e08b6253(3);
    function_64c247b6e0b566cd(level.gamemodebundle.var_bdb279c4cb9d71fa);
    self.damage.var_99e1bf56c7f1850f = 1;
  }
}

function private function_23d7fe1244c4a184() {
  if(self.damage.var_99e1bf56c7f1850f) {
    self.damage.var_99e1bf56c7f1850f = 0;
  }
}

function private function_e9d5bd60f242763() {
  if(self.damage.var_99e1bf56c7f1850f) {
    self.damage.var_99e1bf56c7f1850f = 0;
  }
}

function private function_bf638d276a175e4e() {
  self.damage.var_44a4710e972906b2 = 0;
  function_d422eb20e78cf6b7(0);
}

function private function_eae44f812199514d() {
  self.damage.var_44a4710e972906b2 = 0;
  function_d422eb20e78cf6b7(1);
}

function private function_f36d2fcb0884ef11() {
  if(!function_bd6a25759794a78f()) {
    return;
  }

  if(level.projectbundle.var_464f31339c96f4ea) {
    function_84db26d2e08b6253(1);
    return;
  }

  thread function_de45b6f982d43164(0, 3.5);
}

function private function_bd6a25759794a78f() {
  if(!level.projectbundle.var_ef6418bd4fa8e55d) {
    return false;
  }

  if(!level.projectbundle.var_464f31339c96f4ea && !isDefined(self.damage.deathsdooroverlaypulse)) {
    return false;
  }

  return true;
}

function private function_12ead737e0eaa800() {
  if(level.projectbundle.var_9a1394c33dfd79f0) {
    function_79fe0cdcfdc3adfc();
    return;
  }

  function_917a0582e2013c0f();
}

function private function_917a0582e2013c0f() {
  if(!isDefined(self.damage.var_f75e894d2c972ee9)) {
    return;
  }

  if(self.damage.var_3ed5e06d6d3a1175) {
    self.damage.var_3ed5e06d6d3a1175 = 0;
    self.damage.var_f75e894d2c972ee9 fadeovertime(2);
    self.damage.var_f75e894d2c972ee9.alpha = 0;
  }
}

function private function_79fe0cdcfdc3adfc() {
  fadetime = 3000;

  if(self.damage.var_3ed5e06d6d3a1175) {
    self.damage.var_3ed5e06d6d3a1175 = 0;
    thread function_eccb5c90bcab510c(self, 0, getdvarint(@ "hash_d19a1653066cd960", fadetime));
  }
}

function private function_62abb01e22577bf9(fadetime) {
  if(level.projectbundle.var_9a1394c33dfd79f0) {
    function_cbe9c60da6f5eafb();
    return;
  }

  function_a45134e5f0512242(fadetime);
}

function private function_a45134e5f0512242(fadetime) {
  if(!isDefined(self.damage.var_f75e894d2c972ee9)) {
    return;
  }

  if(self.damage.var_3ed5e06d6d3a1175) {
    self.damage.var_3ed5e06d6d3a1175 = 0;
    self.damage.var_f75e894d2c972ee9 fadeovertime(fadetime ?? 0.1);
    self.damage.var_f75e894d2c972ee9.alpha = 0;
  }
}

function private function_cbe9c60da6f5eafb() {
  fadetime = 3000;

  if(self.damage.var_3ed5e06d6d3a1175) {
    self.damage.var_3ed5e06d6d3a1175 = 0;
    thread function_eccb5c90bcab510c(self, 0, getdvarint(@ "hash_d19a1653066cd960", fadetime));
  }
}

function private applyshrapnelfx() {
  self endon(#"disconnect");
  self notify(#"applyshrapnelfx");
  self endon(#"applyshrapnelfx");
  self setclientomnvar(o "ui_shrapnel_overlay", 1);
  self playlocalsound("iw8_mp_perk_shrapnel");
  endednormally = applyshrapnelfxinternal();

  if(endednormally) {
    self setclientomnvar(o "ui_shrapnel_overlay", 2);
    return;
  }

  self setclientomnvar(o "ui_shrapnel_overlay", 3);
}

function private applyshrapnelfxinternal() {
  self endon(#"death");
  self endon(#"joined_team");
  self endon(#"joined_spectators");
  level endon(#"game_ended");
  value = utility::waittill_any_return("shrapnel_ended_early", "shrapnel_ended", "force_regeneration");
  return value == "shrapnel_ended";
}

function function_15bf270501d22aaa() {
  if(!isDefined(level.var_63d1c72ce3422d7a)) {
    level.var_63d1c72ce3422d7a = getdvarint(@ "scr_attacker_time_buffer_ms", 2000);
    level.var_9196ec5c24823331 = getdvarint(@ "hash_2fd03831cb8a51e6", 4000);
  }

  return level.var_63d1c72ce3422d7a;
}

function private damageeffects(idamage, einflictor, eattacker, evictim, smeansofdeath, vpoint, lightarmordamage, objweapon, shitloc, vdir) {
  self endon(#"death_or_disconnect");
  self notify(#"damageeffects");

  if(!function_4e2b9ecbbf8255c1()) {
    return;
  }

  if(!isDefined(idamage)) {
    idamage = 0;
  }

  if(!isDefined(lightarmordamage)) {
    lightarmordamage = 0;
  }

  function_9b7d46471e3fc1e6(idamage + lightarmordamage);

  if(allowdamageflash(idamage, eattacker, evictim, smeansofdeath, vpoint, lightarmordamage, objweapon, shitloc, vdir)) {
    showuidamageflash();
  }

  if(self.reduceddamageeffects) {
    return;
  }

  factor = damageratio(idamage + lightarmordamage);

  if(!isDefined(eattacker) && (smeansofdeath == "MOD_FALLING" || smeansofdeath == "MOD_BUMP")) {
    eattacker = self;
  }

  var_d5e4e442caeb2fdb = function_1fde954cb0f07eca(einflictor, eattacker, smeansofdeath);

  if(!isDefined(level.var_4885146d243ecfc4) || ![[level.var_4885146d243ecfc4]](idamage, eattacker, evictim, smeansofdeath, vpoint, lightarmordamage, objweapon, shitloc, vdir)) {
    childthread damagepainvision(vpoint, factor, smeansofdeath, idamage, objweapon);
  }

  childthread function_6af01dc794666cd3(factor, smeansofdeath, idamage, lightarmordamage, objweapon, shitloc);

  if(!isDefined(level.var_59c10bd85d1004bd) || ![[level.var_59c10bd85d1004bd]](idamage, eattacker, evictim, smeansofdeath, vpoint, lightarmordamage, objweapon, shitloc, vdir)) {
    headshot = 0;

    if(utility::issharedfuncdefined(#"damage", #"isheadshot")) {
      isspreadweapon = weapon::isspreadweapon(objweapon);
      headshot = 0;
      headshot = !isspreadweapon && utility::callsharedfunc(#"damage", #"isheadshot", shitloc, smeansofdeath, eattacker);
    }

    childthread damagebloodoverlaydirectional(var_d5e4e442caeb2fdb, factor, smeansofdeath, idamage, lightarmordamage, objweapon, shitloc, headshot);
  }

  damagescreenshake(idamage, smeansofdeath, lightarmordamage);

  if(level.gamemodebundle.var_e60b353ab6286751 && isPlayer(evictim) && isalive(evictim)) {
    evictim thread function_3c0c5097b14c612f(idamage, einflictor, eattacker, evictim, smeansofdeath, vpoint, lightarmordamage, objweapon, shitloc, vdir);
  }

  if(isDefined(self.callbacks[#"hash_8ddc58800f64693d"]) || isDefined(level.callbacks[#"hash_8ddc58800f64693d"])) {
    var_23e3622a1b7e3e6b = {
      #vdir: vdir, #factor: factor, #objweapon: objweapon, #lightarmordamage: lightarmordamage, #vpoint: vpoint, #smeansofdeath: smeansofdeath, #eattacker: eattacker, #idamage: idamage
    };
    callback::callback(#"hash_8ddc58800f64693d", var_23e3622a1b7e3e6b);
  }
}

function private function_4e2b9ecbbf8255c1() {
  if(!isPlayer(self) || isbot(self) || issimulationplayer(self)) {
    return false;
  }

  if(isingodmode(self)) {
    return false;
  }

  if(utility::isusingremote()) {
    if(isbrgamemode() && self.isincircle && level.damage_effects.var_71fb9e54a35000ee) {
      return true;
    }

    return false;
  }

  if(self function_acbf60ca18b9864b()) {
    return false;
  }

  if(getdvarfloat(@ "hash_c115acbac230d6f6", 1) == 0) {
    return false;
  }

  return true;
}

function private damagepainvision(vpoint, factor, smeansofdeath, idamage, objweapon) {
  self endon(#"damageeffects");
  self endon(#"death_or_disconnect");

  if(!shoulddopainvision(objweapon)) {
    return 0;
  }

  if(function_1e948faff668cf2(smeansofdeath)) {
    eventtype = "vsp_fall";
  } else if(function_3919f2c3b31dabb6(smeansofdeath)) {
    eventtype = "vsp_fire";
  } else if(function_ae27c589e09c3181(smeansofdeath)) {
    eventtype = "vsp_explosive";
  } else {
    eventtype = "vsp_bullet";
  }

  var_b631ed5e24732cbd = level.sharedfuncs[#"fullscreenfx"][#"senddamageevent"];

  if(isDefined(var_b631ed5e24732cbd)) {
    [[var_b631ed5e24732cbd]]({
      #eventtype: eventtype, #player: self
    });
  }
}

function private showuidamageflash() {
  self setclientomnvar(o "ui_damage_event", self.damageeventcount);
}

function private allowdamageflash(idamage, eattacker, evictim, smeansofdeath, vpoint, lightarmordamage, objweapon, shitloc, vdir) {
  if(isagent(evictim)) {
    return false;
  }

  if(isingodmode(evictim)) {
    return false;
  }

  if(idamage == 0) {
    return false;
  }

  if(level.var_4885146d243ecfc4 && [[level.var_4885146d243ecfc4]](idamage, eattacker, evictim, smeansofdeath, vpoint, lightarmordamage, objweapon, shitloc, vdir)) {
    return false;
  }

  return true;
}

function private shoulddopainvision(objweapon) {
  if(level.wpinprogress || self.var_4ca78b28997c5a78) {
    return false;
  }

  if(objweapon.basenamehash == % "dragonsbreath_mp") {
    return false;
  }

  if(self.disablepainvision) {
    return false;
  }

  return true;
}

function private function_a0bc2fddfac92421(fadetime) {
  if(level.wpinprogress) {
    return;
  }

  self[[utility::getsharedfunc(#"damage_effects", #"hash_f93ac0b4812ca397")]]("", fadetime);
}

function private function_6af01dc794666cd3(factor, smeansofdeath, idamage, lightarmordamage, objweapon, shitloc) {
  if(!function_709a1d9b59357d1a(factor, smeansofdeath, idamage, lightarmordamage, objweapon, shitloc)) {
    return;
  }

  var_3a3092c42e80407a = self getnormalhealth();

  if(isDefined(level.gamemodebundle.var_dd38d7fffa98cc4b)) {
    var_3a3092c42e80407a = math::normalize_value(0.3, 1, var_3a3092c42e80407a);
    var_72e8a6e0f6933539 = math::factor_value(1, 0.3, var_3a3092c42e80407a);
    var_501453b192a71436 = math::factor_value(0.9, 1.2, var_3a3092c42e80407a);
    pbgpostfxbundlestart(self, level.gamemodebundle.var_dd38d7fffa98cc4b, var_501453b192a71436, var_72e8a6e0f6933539);
  }

  if(isDefined(level.projectbundle.var_e533946d35317a32)) {
    self function_9c6091c690ea2ca3(level.projectbundle.var_e533946d35317a32);
  }

  if(level.projectbundle.var_e930d60e20634db1) {
    if(var_3a3092c42e80407a > 0.9) {
      if(level.projectbundle.var_56dee4882f92d3e2 != "") {
        self playlocalsound(level.projectbundle.var_56dee4882f92d3e2);
      }

      return;
    }

    if(var_3a3092c42e80407a > 0.66) {
      if(level.projectbundle.var_f0a585b72582c880 != "") {
        self playlocalsound(level.projectbundle.var_f0a585b72582c880);
      }

      return;
    }

    if(var_3a3092c42e80407a > 0.33) {
      if(level.projectbundle.var_edfdcad3582d02d5 != "") {
        self playlocalsound(level.projectbundle.var_edfdcad3582d02d5);
      }

      return;
    }

    if(level.projectbundle.var_bc1a13ea90accf8a != "") {
      self playlocalsound(level.projectbundle.var_bc1a13ea90accf8a);
    }
  }
}

function private function_709a1d9b59357d1a(factor, smeansofdeath, idamage, lightarmordamage, objweapon, shitloc) {
  if(!level.projectbundle.var_da5287e97e4886a) {
    return false;
  }

  if(smeansofdeath != "MOD_FIRE") {
    return false;
  }

  return true;
}

function function_b419947b64b7074(var_d5e4e442caeb2fdb, factor, smeansofdeath) {
  function_4b73a2247d198113(var_d5e4e442caeb2fdb, factor, smeansofdeath);
}

function private damagebloodoverlaydirectional(var_d5e4e442caeb2fdb, factor, smeansofdeath, idamage, lightarmordamage, objweapon, shitloc, headshot) {
  if(!function_6b2bb1a8da0087e4(factor, smeansofdeath, idamage, lightarmordamage, objweapon, shitloc)) {
    return;
  }

  self.damage.lastdiretionalbloodtime = gettime();

  if(level.projectbundle.var_404374de902c8ca5) {
    function_4b73a2247d198113(var_d5e4e442caeb2fdb, factor, smeansofdeath, idamage, lightarmordamage, objweapon, shitloc, headshot);
    return;
  }

  if(level.projectbundle.var_a8c3b67e59666db9) {
    function_f5d1f33d05ea74a(var_d5e4e442caeb2fdb, smeansofdeath);
  }
}

function private function_f5d1f33d05ea74a(side, smeansofdeath) {
  if(!isDefined(side)) {
    return;
  }

  var_eaf0920ac3556823 = undefined;

  if(function_ae27c589e09c3181(smeansofdeath)) {
    type = #"dirt";
  } else if(!self[[level.sharedfuncs[#"damage_effects"][#"hasarmor"]]]() && !self.damage.var_fbe723a36365e86c) {
    type = #"blood";

    if(self.damage.altdirectionalbloodoverlay) {
      var_eaf0920ac3556823 = #"alt";
      self.damage.altdirectionalbloodoverlay = 0;
    } else {
      self.damage.altdirectionalbloodoverlay = 1;
    }
  } else {
    type = #"armor";
  }

  if(!isDefined(level.var_6881a28ba2b60045)) {
    level.var_6881a28ba2b60045 = function_38fb86b5e4b7b3b1();
  }

  material = level.var_6881a28ba2b60045[type][side][var_eaf0920ac3556823 ?? #"default"];
  splashmaterial = level.var_6881a28ba2b60045[type][side][#"splash"];
  randomoffsets = {
    #scale: randomfloatrange(0, 1), #y: randomfloatrange(0, 1), #x: randomfloatrange(0, 1)
  };

  if(level.gamemodebundle.var_25eda649fb0ea825) {
    switch (side) {
      case #"front":
      case #"back":
        var_ba9c392f7e2e821e = 1;
        break;
    }
  }

  createscreeneffect(side, material, 0.15, 2, randomoffsets, 1, 1, 1, var_ba9c392f7e2e821e);
  createscreeneffect(side, splashmaterial, 0.15, 0.15, randomoffsets, 0, 1, 1, var_ba9c392f7e2e821e);
}

function function_38fb86b5e4b7b3b1() {
  bundle = level.gamemodebundle.var_6881a28ba2b60045;
  materials = [#"dirt": [#"back": [#"splash": bundle.var_6c568ac9d007f94f ?? % "fullscreen_dirt_bottom_splash", #"default": bundle.var_3342e94349f1c8df ?? % "fullscreen_dirt_bottom"], #"front": [#"splash": bundle.var_350f15e124588bbb ?? % "fullscreen_dirt_bottom_splash", #"default": bundle.var_37ccffa8e788af3 ?? % "fullscreen_dirt_bottom"], #"right": [#"splash": bundle.var_50862d47bfd49da4 ?? % "fullscreen_dirt_right_splash", #"default": bundle.var_70976148424f466e ?? % "fullscreen_dirt_right"], #"left": [#"splash": bundle.var_50dc31250549948d ?? % "fullscreen_dirt_left_splash", #"default": bundle.var_22618074e25b2295 ?? % "fullscreen_dirt_left"]], #"armor": [#"back": [#"splash": bundle.var_3fd2441820b66749 ?? % "fullscreen_armor_bottom_splash", #"default": bundle.var_bb71664d6c1aed99 ?? % "fullscreen_armor_bottom"], #"front": [#"splash": bundle.var_594865e3f3f7eb5 ?? % "fullscreen_armor_bottom_splash", #"default": bundle.var_63f22b0742fd869d ?? % "fullscreen_armor_bottom"], #"right": [#"splash": bundle.var_106c5412d3b9fc46 ?? % "fullscreen_armor_right_splash", #"default": bundle.var_689035f5caaeacb8 ?? % "fullscreen_armor_right"], #"left": [#"splash": bundle.var_9153197206bcfcd7 ?? % "fullscreen_armor_left_splash", #"default": bundle.var_3acd391c22a1c087 ?? % "fullscreen_armor_left"]], #"blood": [#"back": [#"splash": bundle.var_645f30692fa9caee ?? % "fullscreen_blood_bottom_splash", #"alt": bundle.var_29514cf7d489844 ?? % "fullscreen_blood_bottom_alt", #"default": bundle.blood_back ?? % "fullscreen_blood_bottom"], #"front": [#"splash": bundle.var_5ce53e5f5f153954 ?? % "fullscreen_blood_bottom_splash", #"alt": bundle.var_7e039a67282aa86e ?? % "fullscreen_blood_bottom_alt", #"default": bundle.blood_front ?? % "fullscreen_blood_bottom"], #"right": [#"splash": bundle.var_c7c60eb8f1fead1b ?? % "fullscreen_blood_right_splash", #"alt": bundle.var_90138b01bce9cc67 ?? % "fullscreen_blood_right_alt", #"default": bundle.blood_right ?? % "fullscreen_blood_right"], #"left": [#"splash": bundle.var_8d63dd3270816174 ?? % "fullscreen_blood_left_splash", #"alt": bundle.var_9f9d82b6aa0b360e ?? % "fullscreen_blood_left_alt", #"default": bundle.blood_left ?? % "fullscreen_blood_left"]]];
  return materials;
}

function private function_4b73a2247d198113(var_d5e4e442caeb2fdb, factor, smeansofdeath, idamage, lightarmordamage, objweapon, shitloc, isheadshot) {
  currenttime = gettime();

  if(!function_b1323c25bc2f561c(var_d5e4e442caeb2fdb, smeansofdeath, currenttime)) {
    return;
  }

  self.damage.var_5cca578d4e528b0b = currenttime;
  size = function_f9b6c0d93ab0d7a(factor);
  armor = function_4d404e58f208c30a();

  if(level.gamemodebundle.var_e60b353ab6286751 && isheadshot) {
    playfxontagforclients(level._effect["blood_headshot"], self, "tag_origin", self, 0);
    return;
  }

  switch (var_d5e4e442caeb2fdb) {
    case #"left":
      var_86f2551560c46265 = "blood" + armor + "left" + size;
      break;
    case #"right":
      var_86f2551560c46265 = "blood" + armor + "right" + size;
      break;
    case #"back":
      var_86f2551560c46265 = "blood" + armor + "back" + size;
      break;
    case #"front":
    default:
      var_86f2551560c46265 = "blood" + armor + "front" + size;
      break;
  }

  self thread[[level.damage_effects.var_9b255a0fe977d3fa]](var_86f2551560c46265, currenttime, 6);
}

function function_bd47027c4d3e9288(msg1, msg2, timer) {
  self endon(msg1);
  self endon(msg2);
  wait timer;
}

function private function_f9b6c0d93ab0d7a(factor) {
  return "_med";
}

function private function_4d404e58f208c30a() {
  if(self[[utility::getsharedfunc(#"damage_effects", #"hasarmor")]]()) {
    return "_armored_";
  }

  if(isDefined(self.var_3743638e74262366)) {
    return "_armored_";
  }

  return "_unarmored_";
}

function private function_1fde954cb0f07eca(einflictor, eattacker, smeansofdeath) {
  if(!isDefined(eattacker)) {
    return;
  }

  if(einflictor && function_ae27c589e09c3181(smeansofdeath)) {
    sourceorigin = einflictor.origin;
  } else {
    sourceorigin = eattacker.origin;
  }

  forwardvec = vectorNormalize(anglesToForward(self.angles));
  var_dc50e7fd3a1cc172 = vectorNormalize((sourceorigin[0], sourceorigin[1], 0) - (self.origin[0], self.origin[1], 0));
  fdot = vectordot(var_dc50e7fd3a1cc172, forwardvec);

  if(abs(fdot) > 0.819152) {
    if(fdot > 0) {
      return #"front";
    } else {
      return #"back";
    }

    return;
  }

  rightvec = vectorNormalize(anglestoright(self.angles));
  rdot = vectordot(var_dc50e7fd3a1cc172, rightvec);

  if(rdot > 0) {
    return #"right";
  }

  return #"left";
}

function private function_6b2bb1a8da0087e4(factor, smeansofdeath, idamage, lightarmordamage, objweapon, shitloc) {
  if(!isalive(self)) {
    return false;
  }

  if(idamage + lightarmordamage <= 7) {
    return false;
  }

  if(gettime() - self.damage.lastdiretionalbloodtime < 200) {
    return false;
  }

  if(level.var_ce11fa8b9f14341d ?? utility::iswegameplatform()) {
    return false;
  }

  if(swim_common::isplayerunderwater()) {
    return false;
  }

  if(function_1e948faff668cf2(smeansofdeath) || function_3919f2c3b31dabb6(smeansofdeath)) {
    return false;
  }

  if(objweapon.basenamehash == % "dragonsbreath_mp") {
    return false;
  }

  if(self.inlaststand) {
    return false;
  }

  if(shitloc == "shield") {
    return false;
  }

  var_cdf0984f97281ec4 = level.sharedfuncs[#"damage_effects"][#"hash_10afaf820ce5cf12"];

  if(isDefined(var_cdf0984f97281ec4) && [[var_cdf0984f97281ec4]]()) {
    return false;
  }

  return true;
}

function private function_b1323c25bc2f561c(var_d5e4e442caeb2fdb, smeansofdeath, currenttime) {
  if(currenttime == self.damage.var_5cca578d4e528b0b) {
    return false;
  }

  if(!isDefined(var_d5e4e442caeb2fdb)) {
    return false;
  }

  if(!utility::isbulletdamage(smeansofdeath)) {
    return false;
  }

  return true;
}

function createscreeneffect(side, shader, intime, outtime, randomoffsets, fadein, lowres, containsblood, var_ba9c392f7e2e821e) {
  hud = newclienthudelem(self);

  if(!isDefined(hud)) {
    return;
  }

  hud.sort = 13;
  hud.foreground = 0;
  hud.lowresbackground = lowres;
  hud.horzalign = "fullscreen";
  hud.vertalign = "fullscreen";
  hud.alpha = 0;
  hud.enablehudlighting = 1;
  hud.scramblerdisabled = 1;
  hud.var_4d0bb303932140d6 = containsblood;

  if(!var_ba9c392f7e2e821e) {
    finalscale = lerp(0.9, 1.25, randomoffsets.scale);
  }

  switch (side) {
    case #"left":
      hud.aligny = "top";
      hud.alignx = "left";
      x = -640;
      y = lerp(-30, 30, randomoffsets.y);
      finaly = y;
      finalx = lerp(-55, 0, randomoffsets.x);
      break;
    case #"right":
      hud.aligny = "top";
      hud.alignx = "right";
      x = 1280;
      y = lerp(-30, 30, randomoffsets.y);
      finaly = y;
      finalx = lerp(0, 55, randomoffsets.x) + 640;
      break;
    case #"front":
    case #"back":
    default:
      hud.aligny = "bottom";
      hud.alignx = "left";
      y = 960;
      x = lerp(-50, 50, randomoffsets.x);
      finaly = lerp(0, 50, randomoffsets.y);
      finaly += 10;
      finaly += 480;
      finalx = x;
      break;
  }

  hud.x = x;
  hud.y = y;

  if((level.issp ?? utility::issp()) && !getdvarint(@ "hash_72d13bbb13fe76e3")) {
    hud setshader(shader, 640, 640);
  } else {
    hud setshader(shader, 640, 480);
  }

  thread screeneffectcleanup(hud);
  thread animatescreeneffect(hud, intime, outtime, finalx, finaly, finalscale, fadein, var_ba9c392f7e2e821e);
}

function private screeneffectcleanup(hud) {
  if((level.issp ?? utility::issp()) && isDefined(self.damage.activescreeneffectoverlays) && !getdvarint(@ "hash_72d13bbb13fe76e3")) {
    self.damage.activescreeneffectoverlays[self.damage.activescreeneffectoverlays.size] = hud;
  }

  function_f705a0298cc56a54(hud);

  if((level.issp ?? utility::issp()) && isDefined(self.damage.activescreeneffectoverlays) && !getdvarint(@ "hash_72d13bbb13fe76e3")) {
    self.damage.activescreeneffectoverlays = arrayremove(self.damage.activescreeneffectoverlays, hud);
  }

  if(isDefined(hud)) {
    hud notify(#"hash_7830c7a7b62f12b7");
    hud destroy();
  }
}

function private function_f705a0298cc56a54(hud) {
  self endon(#"death_or_disconnect");
  hud waittill(#"hash_7830c7a7b62f12b7");
}

function private animatescreeneffect(hud, intime, outtime, x, y, scale, fadein, var_ba9c392f7e2e821e) {
  self endon(#"death_or_disconnect");
  hud endon(#"hash_7830c7a7b62f12b7");

  if(!var_ba9c392f7e2e821e) {
    hud scaleovertime(intime, int(640 * scale), int(480 * scale));
  }

  if(!fadein) {
    hud moveovertime(intime);
    hud.x = x;
    hud.y = y;
    intime = level.framedurationseconds;
    hud.alpha = function_6318913aa478d700(1);
    wait level.framedurationseconds;
  } else {
    hud.x = x;
    hud.y = y;
    wait level.framedurationseconds;
    hud fadeovertime(intime);
    hud.alpha = function_6318913aa478d700(1);
    wait intime + 0.1;
  }

  if(isDefined(hud)) {
    hud fadeovertime(outtime);
    hud.alpha = 0;
  }

  wait outtime + level.framedurationseconds;

  if(isDefined(hud)) {
    hud notify(#"hash_7830c7a7b62f12b7");
  }
}

function damageratio(idamage) {
  if(level.issp ?? utility::issp()) {
    return math::normalize_value(40, 160, idamage / self.damagemultiplier);
  }

  return math::normalize_value(10, 40, idamage);
}

function private function_b40bd6e3ca77cbbe() {
  return self.deathsdoor || self.damage.deathsdooroverlaypulse.masteralpha > 0;
}

function private function_c5ad022985636375() {
  self notify(#"hash_86d84fd66e110f6f");
  self endon(#"death_or_disconnect");
  self endon(#"hash_86d84fd66e110f6f");

  if(!isDefined(self.heartbeat)) {
    return;
  }

  if(getdvarint(@ "hash_3e196084edaeb3eb", 0)) {
    return;
  }

  self setclientomnvar(o "ui_deathdoor_pulse_intensity", 10);
  self setclientomnvar(o "ui_deathdoor_pulse", gettime());
  wait 0.1;

  while(function_d17f520e615a9b42()) {
    self.heartbeat waittill(#"heartbeat", intensity);

    if(self.damage.var_99e1bf56c7f1850f) {
      intensity = 11;
    }

    if(getdvarint(@ "hash_3e196084edaeb3eb", 0)) {
      return;
    }

    if(isDefined(intensity)) {
      if(!function_dc0bd2510ceae040()) {
        self setclientomnvar(o "ui_deathdoor_pulse_intensity", intensity);
        self setclientomnvar(o "ui_deathdoor_pulse", gettime());
      }
    }
  }
}

function private function_72bfd44565ca0849() {
  function_d422eb20e78cf6b7(2);
  self notify(#"hash_86d84fd66e110f6f");
  self endon(#"death_or_disconnect");
  self endon(#"hash_86d84fd66e110f6f");

  if(!isDefined(self.heartbeat)) {
    return;
  }

  if(getdvarint(@ "hash_3e196084edaeb3eb", 0)) {
    return;
  }

  function_ec1593cdc368a090(5);
  wait 0.1;

  while(function_724e8a0b2df6c8fa()) {
    intensity = undefined;
    self.heartbeat waittill(#"heartbeat", intensity);

    if(getdvarint(@ "hash_3e196084edaeb3eb", 0)) {
      return;
    }

    if(isDefined(intensity)) {
      self setclientomnvar(o "ui_lightdamage_pulse_intensity", 0);
      self setclientomnvar(o "ui_lightdamage_pulse", gettime());
    }
  }
}

function private function_eeabc3b1eb3bbef2() {
  if(level.projectbundle.var_464f31339c96f4ea) {
    return;
  }

  self notify(#"hash_21f195c6033862e");
  self endon(#"death_or_disconnect", #"hash_21f195c6033862e");
  thread function_de45b6f982d43164(1, 0.3);

  if(!isDefined(self.heartbeat.pulsetime)) {
    return;
  }

  starttime = gettime();
  regendelaytime = [[level.sharedfuncs[#"damage_effects"][#"hash_5be2154f8714fc82"]]]();
  var_f72688ec8da63797 = function_6318913aa478d700(1);

  while(function_b40bd6e3ca77cbbe()) {
    pulsefraction = self.heartbeat.pulsetime;
    pulsealphamax = lerp(0.15, 0.45, pulsefraction);
    pulsealphamin = lerp(0.05, 0.28, pulsefraction);

    if(regendelaytime > 0) {
      var_8d28550fc2629cea = math::normalize_value(0, regendelaytime, gettime() - starttime);
    } else {
      var_8d28550fc2629cea = 0;
    }

    if(self.damage.deathsdooroverlaypulse) {
      self.damage.deathsdooroverlaypulse fadeovertime(level.framedurationseconds);
      self.damage.deathsdooroverlaypulse.alpha = lerp(pulsealphamax, pulsealphamin, var_8d28550fc2629cea) * self.damage.deathsdooroverlaypulse.masteralpha * var_f72688ec8da63797;
    }

    waitframe();
  }
}

function private function_9b917b5c0140143c(intensity) {
  if(isdeathsdoor()) {
    type = 2;
  } else {
    type = 4;
  }

  function_84db26d2e08b6253(type);
  self setclientomnvar(o "ui_deathdoor_pulse_intensity", intensity);
  self setclientomnvar(o "ui_deathdoor_pulse", gettime());
}

function private function_ec1593cdc368a090(intensity) {
  if(function_b921453be5b6a831()) {
    type = 2;
  } else {
    type = 3;
  }

  function_d422eb20e78cf6b7(type);
  self setclientomnvar(o "ui_deathdoor_pulse_intensity", intensity);
  self setclientomnvar(o "ui_deathdoor_pulse", gettime());
}

function private function_26b66cf8cd25584f(startalpha, time) {
  if(!isPlayer(self)) {
    return;
  }

  if(self.deathsdoor) {
    return;
  }

  if(!isDefined(self.damage)) {
    return;
  }

  self notify(#"hash_6be478b70d8b4566");
  self endon(#"hash_6be478b70d8b4566");
  self endon(#"hash_21f195c6033862e");
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");
  starttime = time;

  while(time > 0) {
    if(!isDefined(self.damage.deathsdooroverlaypulse)) {
      return;
    }

    timefactor = math::normalize_value(0, starttime, time);
    pulsealpha = math::factor_value(0, startalpha, timefactor);
    pulsealpha = function_6318913aa478d700(pulsealpha);
    self.damage.deathsdooroverlaypulse fadeovertime(level.framedurationseconds);
    self.damage.deathsdooroverlaypulse.alpha = pulsealpha;
    wait level.framedurationseconds;
    time -= level.framedurationseconds;
  }
}

function private function_d422eb20e78cf6b7(type) {
  self setclientomnvar(o "ui_lightdamage_pulse_fade_type", type);
  self setclientomnvar(o "ui_lightdamage_pulse_fade", gettime());
}

function private function_84db26d2e08b6253(type) {
  self setclientomnvar(o "ui_deathdoor_pulse_fade_type", type);
  self setclientomnvar(o "ui_deathdoor_pulse_fade", gettime());
}

function private function_de45b6f982d43164(targetalpha, time) {
  self notify(#"hash_6bb538a92c7e4a16");

  if(!isDefined(self.damage.deathsdooroverlaypulse)) {
    return;
  }

  self endon(#"hash_6bb538a92c7e4a16", #"death_or_disconnect");
  timer = time;
  startalpha = self.damage.deathsdooroverlaypulse.masteralpha;

  if(isDefined(self.perks["specialty_reduce_death_door"])) {
    targetalpha *= 0.5;
  }

  while(timer > 0) {
    if(!isDefined(self.damage.deathsdooroverlaypulse)) {
      return;
    }

    normtime = math::normalize_value(0, time, timer);
    self.damage.deathsdooroverlaypulse.masteralpha = lerp(targetalpha, startalpha, normtime);
    timer -= level.framedurationseconds;
    waitframe();
  }

  if(isDefined(self.damage.deathsdooroverlaypulse)) {
    self.damage.deathsdooroverlaypulse.masteralpha = targetalpha;
  }
}

function private function_3c0c5097b14c612f(idamage, einflictor, eattacker, evictim, smeansofdeath, vpoint, lightarmordamage, objweapon, shitloc, vdir) {
  self notify(#"hash_5165dba89a8ef792");
  self endon(#"hash_5165dba89a8ef792");
  self endon(#"hash_e27c33ead38d4818");
  level endon(#"game_ended");
  isspreadweapon = weapon::isspreadweapon(objweapon);
  headshot = 0;

  if(utility::issharedfuncdefined(#"damage", #"isheadshot")) {
    headshot = !isspreadweapon && utility::callsharedfunc(#"damage", #"isheadshot", shitloc, smeansofdeath, eattacker);
  }

  meleedamage = 0;
  var_72c0538dd7565803 = 0;
  var_dee4147437e1848c = 0;

  if(smeansofdeath == "MOD_MELEE") {
    meleedamage = 1;
    var_2bc8aeb99b18f2f4 = removesubstr(objweapon.basename, "_mp");

    foreach(weaponentry in level.var_3ee3371f09a43391.var_7feff9b107bfeec4) {
      if(weaponentry.weapondata == var_2bc8aeb99b18f2f4) {
        var_72c0538dd7565803 = 1;
        break;
      }
    }

    foreach(weaponentry in level.var_3ee3371f09a43391.var_4271ec429c2c0e27) {
      if(weaponentry.weapondata == var_2bc8aeb99b18f2f4) {
        var_dee4147437e1848c = 1;
        break;
      }
    }

    if(var_72c0538dd7565803 == 0 && var_dee4147437e1848c == 0) {
      var_dee4147437e1848c = 1;
    }
  }

  var_6b237396e026108b = 10;
  var_e12aa1e9b393f526 = 200;

  if(headshot || meleedamage) {
    var_6b237396e026108b = 20;
    var_e12aa1e9b393f526 = 300;
  }

  explosivedamage = 0;
  var_6025072b8566aed0 = 1;

  if(smeansofdeath == "MOD_GRENADE_SPLASH" || smeansofdeath == "MOD_EXPLOSIVE" || smeansofdeath == "MOD_PROJECTILE_SPLASH") {
    explosivedamage = 1;
    var_6025072b8566aed0 = math::remap(idamage, 1, 150, 1, 2);
    var_6b237396e026108b = int(clamp(20 * var_6025072b8566aed0, 0, 50));
    var_e12aa1e9b393f526 = int(clamp(300 * var_6025072b8566aed0, 0, 1000));
  }

  self setclientomnvar("ui_hud_shake_intensity", var_6b237396e026108b);
  self setclientomnvar("ui_hud_shake_variation", 15);
  self setclientomnvar("ui_hud_shake_duration", var_e12aa1e9b393f526);
  self setclientomnvar("ui_hud_shake", 1);
  var_bbaeda4c36444f44 = math::remap(self.health, 0, self.maxhealth, 0, 1);

  if(self.health + idamage == 150) {
    self setclientomnvar(o "ui_hud_initial_damage_event", gettime());
  }

  foreach(effect in level.var_3ee3371f09a43391.var_f86ff3128a064ce8) {
    pbgpostfxbundlestart(self, effect.pbgpostfxbundle);
  }

  if(explosivedamage) {
    foreach(effect in level.var_3ee3371f09a43391.var_7f0495fbb28ebfac) {
      pbgpostfxbundlestart(self, effect.pbgpostfxbundle);
    }

    thread function_ad75892f11965b17(var_6025072b8566aed0, 1 * var_6025072b8566aed0);
  }

  if(var_dee4147437e1848c) {
    foreach(effect in level.var_3ee3371f09a43391.var_6e5811dc02328a13) {
      pbgpostfxbundlestart(self, effect.pbgpostfxbundle);
    }

    thread function_ad75892f11965b17(var_6025072b8566aed0, 1 * var_6025072b8566aed0);
  }

  if(var_72c0538dd7565803) {
    foreach(effect in level.var_3ee3371f09a43391.var_b0ac0c5f1af7aa18) {
      pbgpostfxbundlestart(self, effect.pbgpostfxbundle);
    }
  }

  if(var_bbaeda4c36444f44 <= 0.75 && var_bbaeda4c36444f44 > 0.5) {
    foreach(effect in level.var_3ee3371f09a43391.var_2fa3aec42bb899ea) {
      pbgpostfxbundlestart(self, effect.pbgpostfxbundle);
    }
  } else if(var_bbaeda4c36444f44 <= 0.5) {
    foreach(effect in level.var_3ee3371f09a43391.var_26c0dc68f30f6168) {
      pbgpostfxbundlestart(self, effect.pbgpostfxbundle);
    }
  }

  if(self.deathsdoor) {
    foreach(effect in level.var_3ee3371f09a43391.var_967d5385d73f650b) {
      pbgpostfxbundlestart(self, effect.pbgpostfxbundle);
    }

    thread function_471671be51a21692();
  }

  self setclientomnvar("ui_hud_shake", 0);
}

function function_7f61c7c682c86d02(healthperframe, var_f59a911b497039bd, var_295bb137e300b647) {
  self notify(#"hash_1bde3c1a13649eb6");
  self endon(#"hash_1bde3c1a13649eb6");
  self endon(#"death_or_disconnect");
  waitframe();
  var_e1d8102a27925adb = 0.05;
  var_5fc006a5e7de01d9 = self.maxhealth - self.health;
  var_8410194ddd3526f0 = var_5fc006a5e7de01d9 / healthperframe;
  var_eea4bf65e4b07817 = var_8410194ddd3526f0 * var_e1d8102a27925adb;
  timelinescale = 1;

  if(var_eea4bf65e4b07817 != 0) {
    timelinescale = 1 / var_eea4bf65e4b07817;
  }

  if(var_f59a911b497039bd && self.deathsdoor) {
    self setclientomnvar(o "ui_hud_healing_damage_event", gettime());

    foreach(effect in level.var_3ee3371f09a43391.var_967d5385d73f650b) {
      pbgpostfxbundleend(self, effect.pbgpostfxbundle, timelinescale);
    }
  }

  if(var_295bb137e300b647) {
    foreach(effect in level.var_3ee3371f09a43391.var_26c0dc68f30f6168) {
      pbgpostfxbundleend(self, effect.pbgpostfxbundle, timelinescale);
    }

    foreach(effect in level.var_3ee3371f09a43391.var_2fa3aec42bb899ea) {
      pbgpostfxbundleend(self, effect.pbgpostfxbundle, timelinescale);
    }

    foreach(effect in level.var_3ee3371f09a43391.var_a454a5bc89b4ee0e) {
      pbgpostfxbundlestart(self, effect.pbgpostfxbundle, timelinescale);
    }
  }
}

function function_772d325bd6c693c(vfx, currenttime, timeout) {
  self endon(#"disconnect");

  if(!isDefined(self.model) || self.model == "<dev string:x153>") {
    iprintlnbold("<dev string:x240>" + self getentitynumber() + "<dev string:x26d>");
    return;
  }

  if(!utility::hastag(self.model, "<dev string:x285>")) {
    iprintlnbold("<dev string:x28d>" + self.model + "<dev string:x2b9>");
    return;
  }

  function_969f93d53616a231(vfx);

  playfxontagforclients(level._effect[vfx], self, "tag_eye", self, 0);
  function_1e8905858f17456b(vfx, currenttime);
}

function function_bf2875d2fd55a5a() {
  currenttime = gettime();

  foreach(key, var_d6b6ff3cf4e90cf3 in self.damage.var_36f37abd252184c6) {
    if(currenttime - var_d6b6ff3cf4e90cf3 < 6000) {
      killfxontag(level._effect[key], self, "tag_eye");
    }
  }
}

function function_fc21ac568b697622() {
  var_1b7f76419cf45d17 = 0;

  if(getdvarint(@ "hash_1c4a81c37c3eb689", 0)) {
    var_1b7f76419cf45d17 = 1;
  }

  fxbundle = getscriptbundle(level.gamemodebundle.var_c777433e12b567c2);

  if(var_1b7f76419cf45d17) {
    fxbundle = getscriptbundle(level.gamemodebundle.var_2aa91944a3f8ebe8);
  }

  if(!isDefined(level.var_3ee3371f09a43391)) {
    level.var_3ee3371f09a43391 = spawnStruct();
  }

  level.var_3ee3371f09a43391.var_967d5385d73f650b = fxbundle.var_967d5385d73f650b;
  level.var_3ee3371f09a43391.var_6e5811dc02328a13 = fxbundle.var_38f3ed33130970a7;
  level.var_3ee3371f09a43391.var_7f0495fbb28ebfac = fxbundle.var_1ae1cb689661bc5e;
  level.var_3ee3371f09a43391.var_26c0dc68f30f6168 = fxbundle.var_26c0dc68f30f6168;
  level.var_3ee3371f09a43391.var_2fa3aec42bb899ea = fxbundle.var_2978a7f29fdb2f63;
  level.var_3ee3371f09a43391.var_b0ac0c5f1af7aa18 = fxbundle.var_fbfd5a8be462cb6a;
  level.var_3ee3371f09a43391.var_f86ff3128a064ce8 = fxbundle.var_f86ff3128a064ce8;
  level.var_3ee3371f09a43391.var_a454a5bc89b4ee0e = fxbundle.var_80f4188381d3fe26;
  level.var_3ee3371f09a43391.var_7feff9b107bfeec4 = fxbundle.var_7feff9b107bfeec4;
  level.var_3ee3371f09a43391.var_4271ec429c2c0e27 = fxbundle.var_4271ec429c2c0e27;
}

function function_ad75892f11965b17(var_60d77e5f0d1c4e17, duration) {
  self endon(#"death_or_disconnect");

  if(!isalive(self)) {
    return;
  }

  if(self.deathsdoor) {
    return;
  }

  InvalidOpCode(0x59, 64 * var_60d77e5f0d1c4e17, var_60d77e5f0d1c4e17, 64 * var_60d77e5f0d1c4e17, var_60d77e5f0d1c4e17);
}

function function_471671be51a21692() {
  self endon(#"death_or_disconnect");

  if(!isalive(self)) {
    return;
  }

  var_10b9179d7617bbeb = getdvarfloat(@ "hash_d26c7f479f9d3e44", 1);
  InvalidOpCode(0x59, 48, var_10b9179d7617bbeb, 48, var_10b9179d7617bbeb);
}

function enableburnfx(skip_sound, var_8891fdbf4e932468, var_fe824c0029e3947a, var_d2130c3ddb8b27e) {
  if(!isDefined(self.burnfxstates)) {
    self.burnfxstates = [];
  }

  if(!isDefined(var_8891fdbf4e932468)) {
    var_8891fdbf4e932468 = "active";
  }

  if(!isDefined(var_fe824c0029e3947a)) {
    var_fe824c0029e3947a = "burning";
  }

  if(!skip_sound) {
    thread enableburnsfx(var_d2130c3ddb8b27e);
  }

  self.burnfxstates[var_fe824c0029e3947a][getburnfxstatepriority(var_8891fdbf4e932468)] = var_8891fdbf4e932468;
  startburnfx();
}

function private getburnfxstatepriority(state) {
  switch (state) {
    case #"hash_9943bf0047670307":
      return 3;
    case #"hash_7173532436329889":
      return 2;
    case #"hash_bee8aefcdf5a9a8f":
      return 1;
    default:
      return 0;
  }
}

function private gethightestpriotiryactiveburnstate(burnfxstates, var_3a02e46e25a0a244 = "burning") {
  i = 3;
  higheststate = undefined;

  while(i >= 0) {
    if(isDefined(burnfxstates[var_3a02e46e25a0a244][i])) {
      higheststate = burnfxstates[var_3a02e46e25a0a244][i];
      break;
    }

    i--;
  }

  return higheststate;
}

function private enableburnsfx(var_d2130c3ddb8b27e) {
  self notify(#"hash_87c6e610b1744e28");
  self endon(#"death_or_disconnect");
  self endon(#"hash_87c6e610b1744e28");

  if(!isDefined(self.burnsfxenabled)) {
    self.burnsfxenabled = 0;
  }

  if(!isDefined(self.burnsfx)) {
    self.burnsfx = spawn("script_origin", self.origin);
    self.burnsfx.targetname = "enableBurnSFX";
    self.burnsfx linkTo(self);
    var_b0fb849d9510c30 = level.sharedfuncs[#"entity"][#"registerspawncount"];

    if(isDefined(var_b0fb849d9510c30)) {
      self.burnsfx[[var_b0fb849d9510c30]](1);
    }

    wait 0.05;
  }

  if(self.burnsfxenabled == 0) {
    if(isDefined(self.burnsfx)) {
      self.burnsfx playLoopSound(var_d2130c3ddb8b27e ?? "iw9_weap_molotov_fire_enemy_burn");
      self.burnsfxenabled = 1;
    }
  }
}

function enableburnfxfortime(duration, var_8891fdbf4e932468 = "active", var_d2130c3ddb8b27e, var_b82c2b3966aaeeaf) {
  stateendon = "endon_burnfxForTime_" + var_8891fdbf4e932468;
  self notify(stateendon);
  self endon(#"disconnect");
  self endon(#"clearburnfx");
  self endon(stateendon);
  thread enableburnfx(0, var_8891fdbf4e932468, undefined, var_d2130c3ddb8b27e);
  wait duration;
  thread disableburnfx(0, var_8891fdbf4e932468, undefined, var_b82c2b3966aaeeaf);
}

function disableburnfx(skip_sound, burningstate, burningpart, var_b82c2b3966aaeeaf) {
  if(!isDefined(self.burnfxstates)) {
    self.burnfxstates = [];
  }

  if(!isDefined(burningpart)) {
    burningpart = "burning";
  }

  if(isDefined(burningstate) && isDefined(self.burnfxstates[burningpart])) {
    self.burnfxstates[burningpart][getburnfxstatepriority(burningstate)] = undefined;
    self.burnfxstates[burningpart] = function_5713d46873b29625(self.burnfxstates[burningpart]);
  } else {
    self.burnfxstates[burningpart] = [];
  }

  if(self.burnfxstates[burningpart].size > 0) {
    startburnfx();
    return;
  }

  stopburnfx();

  if(!skip_sound) {
    thread disable_burnsfx(var_b82c2b3966aaeeaf);
  }
}

function private disable_burnsfx(var_b82c2b3966aaeeaf) {
  self notify(#"hash_87c6e610b1744e28");
  self endon(#"death_or_disconnect");
  self endon(#"hash_87c6e610b1744e28");
  wait 0.5;

  if(self.burnsfxenabled == 1) {
    if(self.burnsfx) {
      self.burnsfx playLoopSound(var_b82c2b3966aaeeaf ?? "iw9_weap_molotov_fire_enemy_burn_end");
      wait 0.15;
      function_6c89bd7953485b49();
    }
  }
}

function private startburnfx() {
  foreach(part, state in self.burnfxstates) {
    var_8891fdbf4e932468 = gethightestpriotiryactiveburnstate(self.burnfxstates, part);

    if(isDefined(var_8891fdbf4e932468)) {
      self setscriptablepartstate(part, var_8891fdbf4e932468);
      self.burnfxplaying = 1;
      function_ee2719d440d66a15(var_8891fdbf4e932468, part);
      enqueuecorpsetablefunc = level.sharedfuncs[#"damage"][#"enqueuecorpsetablefunc"];

      if(isDefined(enqueuecorpsetablefunc)) {
        if(!(isDefined(self.corpsetablefuncs) && isDefined(self.corpsetablefuncs["burning"]))) {
          [[enqueuecorpsetablefunc]]("burning", &burnfxcorpstablefunc);
        }
      }
    }
  }

  if(isDefined(self.callbacks[#"hash_edf8432901e795b"]) || isDefined(level.callbacks[#"hash_edf8432901e795b"])) {
    callback::callback(#"hash_edf8432901e795b");
  }
}

function clearburning(var_81ae716b920106d9) {
  if(isDefined(self.callbacks[#"hash_566efdfdef29a72"]) || isDefined(level.callbacks[#"hash_566efdfdef29a72"])) {
    callback::callback(#"hash_566efdfdef29a72");
  }

  clearburnfx(var_81ae716b920106d9);
  function_6c89bd7953485b49();
}

function private clearburnfx(var_81ae716b920106d9) {
  self notify(#"clearburnfx");
  function_fb0348f11d17d087();

  if(var_81ae716b920106d9) {
    dequeuecorpsetablefunc = level.sharedfuncs[#"damage"][#"dequeuecorpsetablefunc"];

    if(isDefined(dequeuecorpsetablefunc)) {
      self[[dequeuecorpsetablefunc]]("burning");
    }

    function_ee2719d440d66a15();
  }

  self.burnfxplaying = undefined;
  self.burnfxstates = undefined;
}

function burnfxcorpstablefunc(corpsetable) {
  if(isDefined(self) && isDefined(self.var_68d6335dc889b9a3)) {
    foreach(part, state in self.var_68d6335dc889b9a3) {
      if(isDefined(state)) {
        corpsetable setscriptablepartstate(part, state, 0);
      }
    }
  }
}

function function_ee2719d440d66a15(var_8891fdbf4e932468, burningpart) {
  if(isDefined(var_8891fdbf4e932468)) {
    if(var_8891fdbf4e932468 == "nuke_active" || var_8891fdbf4e932468 == "wp_active" || var_8891fdbf4e932468 == "active") {
      var_8891fdbf4e932468 = "flareUp";
    } else {
      switch (var_8891fdbf4e932468) {
        case #"hash_aff60910f2d22661":
          var_8891fdbf4e932468 = "al_to_ar_";
          break;
        case #"hash_e375a3f665d58036":
          var_8891fdbf4e932468 = "al_to_ll_";
          break;
        case #"hash_32f426f68ef33047":
        case #"hash_56dae623a0537cab":
        case #"hash_94143bf6c209d5b9":
          var_8891fdbf4e932468 = "to_ar_lr";
          break;
        case #"hash_79ca5b8a91fe4b3f":
        case #"hash_8b427f4805eb13fc":
        case #"hash_b81e7b23d386c21a":
          var_8891fdbf4e932468 = "to_ll_lr";
          break;
        case #"hash_384a0d26e7095bf9":
        case #"hash_4fa5087b17ea1b62":
        case #"hash_78a25902c839c2bc":
        case #"hash_a6405a3db3fbeda8":
        case #"hash_d00a40c1f19a1a07":
        case #"hash_d56c02428470d154":
          var_8891fdbf4e932468 = "flareUp";
          break;
      }
    }

    self.var_68d6335dc889b9a3[burningpart] = var_8891fdbf4e932468;
    return;
  }

  self.var_68d6335dc889b9a3 = undefined;
}

function private stopburnfx() {
  if(isDefined(self.burnfxplaying)) {
    function_fb0348f11d17d087();
    dequeuecorpsetablefunc = level.sharedfuncs[#"damage"][#"dequeuecorpsetablefunc"];

    if(isDefined(dequeuecorpsetablefunc)) {
      self[[dequeuecorpsetablefunc]]("burning");
    }

    function_ee2719d440d66a15();
    self.burnfxplaying = undefined;
  }

  if(isDefined(self.callbacks[#"hash_92ba82e85aebcd61"]) || isDefined(level.callbacks[#"hash_92ba82e85aebcd61"])) {
    callback::callback(#"hash_92ba82e85aebcd61");
  }
}

function private function_fb0348f11d17d087() {
  if(self isscriptable()) {
    if(isDefined(self.burnfxstates)) {
      foreach(part, state in self.burnfxstates) {
        if(self getscriptablehaspart(part) && self getscriptableparthasstate(part, "neutral")) {
          self setscriptablepartstate(part, "neutral");
        }
      }
    }
  }
}

function private function_6c89bd7953485b49() {
  if(self.burnsfxenabled == 1) {
    if(isDefined(self.burnsfx)) {
      self.burnsfx stoploopsound();
    }

    self.burnsfxenabled = 0;
  }

  if(isDefined(self.burnsfx)) {
    var_b0fb849d9510c30 = level.sharedfuncs[#"entity"][#"deregisterspawn"];

    if(isDefined(var_b0fb849d9510c30)) {
      self.burnsfx[[var_b0fb849d9510c30]]();
    }

    self.burnsfx delete();
  }
}