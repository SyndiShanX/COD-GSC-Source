/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_172c1bf5d6d22f2d.gsc
**********************************************/

#using script_14d76aa023628152;
#using scripts\mp\br\gametypes\br_accolades.gsc;
#using script_194f8050b4a6d3a1;
#using scripts\mp\scene.gsc;
#using scripts\mp\music_br.gsc;
#using script_4f9ce8d249a99f4a;
#using scripts\mp\winners_circle.gsc;
#using scripts\mp\emote.gsc;
#using scripts\mp\br\gametypes\br_spectate.gsc;
#using scripts\mp\br\gametypes\br_spawnrespawn.gsc;
#using scripts\common\callbacks;
#using scripts\common\omnvar_utility;
#using scripts\common\script;
#using scripts\common\utility;
#using scripts\common\weapon;
#using scripts\mp\deathicons;
#using scripts\mp\dev;
#using scripts\mp\operator;
#using scripts\mp\playerlogic;
#using scripts\mp\weapons;

#namespace namespace_f0c8473dcb6788ae;

function autoexec main() {
  if(level.gametypebundle.winnerscircletype != #"brwinnerscircle" || !getdvarint(@ "scr_br_winners_circle_enabled", 0)) {
    return;
  }

  var_d146abed3f5e91b3 = getEntArray("br_winners_circle_cam_ent", "targetname");

  if(var_d146abed3f5e91b3.size == 0) {
    var_d4417fcf7076b71d = [];
    location = (70000, -27000, -1000);
    cameraent = spawn("<dev string:x24>", location);
    cameraent setModel("<dev string:x31>");
    var_d4417fcf7076b71d[var_d4417fcf7076b71d.size] = spawn("<dev string:x41>", location + (296, 56, -30), 0, 0, 1, "<dev string:x52>");
    var_d4417fcf7076b71d[var_d4417fcf7076b71d.size] = spawn("<dev string:x41>", location + (296, -56, -30), 0, 0, 2, "<dev string:x52>");
    var_d4417fcf7076b71d[var_d4417fcf7076b71d.size] = spawn("<dev string:x41>", location + (296, -160, -30), 0, 0, 3, "<dev string:x52>");
    var_d4417fcf7076b71d[var_d4417fcf7076b71d.size] = spawn("<dev string:x41>", location + (296, 160, -30), 0, 0, 4, "<dev string:x52>");

    foreach(var_ca57793b3189659 in var_d4417fcf7076b71d) {
      var_ca57793b3189659.angles = (0, 180, 0);
    }

    var_d146abed3f5e91b3 = [cameraent];
  }

  if(var_d146abed3f5e91b3.size == 0) {
    return;
  }

  mapinfo = getactivemapinfobundle();
  defaultscenename = mapinfo.var_d7e0adfd0e07292f ?? "default";
  var_3f2c1303dc415cc7 = [];

  foreach(camera in var_d146abed3f5e91b3) {
    camera scriptmodelplayanim("wz_br_cer_exfil_s1_winners_circle_cam");
    scene = spawnStruct();
    scenename = camera.script_noteworthy ?? defaultscenename;

    if(isDefined(var_3f2c1303dc415cc7[scenename])) {
      script::demoforcesre("Winners circle scene with name '" + scenename + "' already exists!");
      continue;
    }

    scene.name = scenename;
    scene.camera = camera;
    var_3f2c1303dc415cc7[scenename] = scene;
  }

  if(var_3f2c1303dc415cc7.size == 1) {
    defaultscenename = scenename;
  }

  if(!isDefined(var_3f2c1303dc415cc7[defaultscenename])) {
    script::demoforcesre("Default winners circle scene '" + defaultscenename + "' was not found!");
    return;
  }

  level.brwinnerscircle = spawnStruct();
  var_4a1d57c16bdcd276 = getEntArray("script_character", "classname");

  foreach(var_ca57793b3189659 in var_4a1d57c16bdcd276) {
    var_ca57793b3189659 forcenetfieldhighlod(1);
  }

  callback::add(#"on_squad_eliminated", &onteameliminated);
  level.brwinnerscircle.var_f78dd935033102ca = &function_ca3ca4601a58169a;
  level.brwinnerscircle.var_8f6b2fdb2457dfd9 = &function_8f6b2fdb2457dfd9;
  level.brwinnerscircle.var_c99b468e213bf7ea = &function_f1986998d32ef926;
  level.brwinnerscircle.deactivate = &function_9caaecc48a685128;
  level.brwinnerscircle.deactivateimmediate = &function_4b5ee3c36ed12c2d;
  level.brwinnerscircle.var_41b10fd9fb1a88d3 = &function_22ba3a262694b6f1;
  level.brwinnerscircle.var_de4265ac3d27121c = &function_2229e2aff4a938f4;

  level.brwinnerscircle.var_39b5a2ab65a0aa6c = &function_1e08ed23bb00dc27;
  level.brwinnerscircle.var_4a1d57c16bdcd276 = var_4a1d57c16bdcd276;

  level.brwinnerscircle.var_3f2c1303dc415cc7 = var_3f2c1303dc415cc7;
  level.brwinnerscircle.var_5d282305af393444 = [];
  level.brwinnerscircle.var_8c72aa87b4135825 = [];
  level.brwinnerscircle.defaultscenename = defaultscenename;
  level.brwinnerscircle.var_daced9242e3dd6e6 = !squad_utility::function_1df8c3bebd512a8c();
  level.brwinnerscircle.hwconfig = mapinfo.var_ddd86338425ef131 ?? % "hw_jup_mp_wz2_cin_cer";

  if(level.gametypebundle.brwinnerscircle) {
    level.brwinnerscircle.var_db1fee36c62c0 = getscriptbundlefieldvalue(level.gametypebundle.brwinnerscircle, #"hash_fd35b8c48d46ae1b");
  }

  if(!isDefined(level.brwinnerscircle.var_db1fee36c62c0)) {
    level.brwinnerscircle.var_db1fee36c62c0 = "br_winners_circle_camera";
  }
}

function onteameliminated(params) {
  if(level.brwinnerscircle.var_daced9242e3dd6e6) {
    return;
  }

  level endon(#"game_ended");
  teamplayers = teams::getteamdata(params.team, "players");

  if(teamplayers.size == 0) {
    return;
  }

  function_add4d32966c18ab2(params.team, level.brwinnerscircle.defaultscenename);

  if(level.gameended) {
    return;
  }

  foreach(player in teamplayers) {
    if(!isDefined(player) || isalive(player)) {
      continue;
    }

    player thread function_43572ed84ab439c7();
  }
}

function function_43572ed84ab439c7() {
  level endon(#"game_ended");
  self endon(#"disconnect");

  if(!self.br_spectatorinitialized) {
    self waittill(#"br_spectatorInitialized");
  }

  function_fab4eaf372554994(self);

  while(true) {
    self waittill(#"luinotifyserver", channel, val);

    if(channel == "ui_ready_for_winners_circle") {
      if(!isalive(self) && !function_22ba3a262694b6f1(self)) {
        thread function_ca3ca4601a58169a();
        thread function_c0755dd570b2ecde();
        return;
      }
    }
  }
}

function function_c0755dd570b2ecde() {
  self notify(#"hash_a2fada6234b688b1");
  self endon(#"hash_a2fada6234b688b1");
  self endon(#"disconnect");
  self endon(#"hash_511e63a8ab8617ab");
  level endon(#"game_ended");

  while(true) {
    self waittill(#"luinotifyserver", message);

    if(message == "br_winners_circle_toggle") {
      if(function_22ba3a262694b6f1(self)) {
        thread function_9caaecc48a685128();
      } else {
        thread function_ca3ca4601a58169a();
      }
    }

    waitframe();
  }
}

function function_f1a120b8b6006adf() {
  self notify(#"hash_875d373305cfe9d9");
  self endon(#"hash_875d373305cfe9d9");
  self endon(#"disconnect");

  while(true) {
    self waittill(#"luinotifyserver", message);

    if(message == "br_winners_circle_toggle") {
      if(!isDefined(self.var_bf0ef69bc92de89c) || self.var_bf0ef69bc92de89c == level.brwinnerscircle.var_98a0a1962baa11dc) {
        thread function_ca3ca4601a58169a();
      } else {
        thread function_fc34073e1a01b360(level.brwinnerscircle.var_ff896ae033072a82);
      }
    }

    waitframe();
  }
}

function function_ca3ca4601a58169a(scenename) {
  self endon(#"disconnect");
  var_74e58b6c73fac88e = function_2c1d0f98c575125c(self, scenename);
  function_fc34073e1a01b360(var_74e58b6c73fac88e);
}

function function_8f6b2fdb2457dfd9() {
  if(!isDefined(level.brwinnerscircle.var_ff896ae033072a82)) {
    winningteam = "none";
  } else {
    winningteam = level.brwinnerscircle.var_ff896ae033072a82.team;
  }

  var_fc8269b1273c82c2 = getdvarfloat(@ "hash_69e7af0bb9afe525", 30);
  level.brwinnerscircle.var_3b9595474a3720fd = function_7b4c4655bcc50709(int(var_fc8269b1273c82c2 * 1000));

  foreach(player in level.players) {
    player setclientomnvar("post_game_state", 14);
    var_ff896ae033072a82 = function_1bccf6cd8b2c6318(player, winningteam);
    player thread function_fc34073e1a01b360(var_ff896ae033072a82);

    if(player.team != winningteam && winningteam != "none") {
      player thread function_f1a120b8b6006adf();
    }
  }

  deathicons::removealldeathicons();
  squadid = function_3c7290d895e5e564(winningteam);
  teamplayers = function_910227633bd7a563(winningteam, squadid);
  callback::callback(#"hash_9d92d48a58900ff6", {
    #teamplayers: teamplayers
  });
  endtime = gettime() + var_fc8269b1273c82c2 * 1000;

  while(gettime() < endtime) {
    if(level.players.size == 0) {
      waitframe();
      break;
    }

    wait 1;
  }

  level notify(#"hash_89d8e721c29173ee");
}

function function_1d2f70d591e967bc() {
  self endon(#"hash_a7c0ee412dcb35eb");
  self endon(#"disconnect");
  logstring("FADE TO BLACK DEBUG:br_winners_circle - respawnFadeToBlack fade in");

  if(!level.elite_ironclad.var_5da2ba023fb764f9) {
    br_spawnrespawn::function_1d2f70d591e967bc();
  }

  if(getdvarint(@ "hash_871bde235e6664fc", 1)) {
    wait getdvarfloat(@ "hash_e65c1ee89425b6b4", 5);
    logstring("FADE TO BLACK DEBUG:br_winners_circle - respawnFadeToBlack fade out");
    br_spawnrespawn::function_24b79e9319c6f02f();
  }
}

function function_fc34073e1a01b360(var_74e58b6c73fac88e) {
  self endon(#"disconnect");
  self endon(#"hash_f080fee7c1ea45a5");
  function_fc088fdf052b4014(var_74e58b6c73fac88e);
  function_9ec537116350ffed(var_74e58b6c73fac88e);
  clientnum = self getentitynumber();
  var_888b8b48dc27260a = int(getdvarfloat(@ "hash_69e7af0bb9afe525", 30) * 1000);
  level.brwinnerscircle.var_3b9595474a3720fd = function_7b4c4655bcc50709(var_888b8b48dc27260a);

  if(isDefined(level.brwinnerscircle.var_3b9595474a3720fd)) {
    for(var_c2efac89ff202ed6 = 0; var_c2efac89ff202ed6 < 20; var_c2efac89ff202ed6++) {
      var_b52b234c1d8049e8 = 1;

      for(i = 0; i < level.brwinnerscircle.var_3b9595474a3720fd.size; i++) {
        if(level.brwinnerscircle.var_3b9595474a3720fd[i] >= 0 && !function_d56db8b35cc9ce12(level.brwinnerscircle.var_3b9595474a3720fd[i])) {
          var_b52b234c1d8049e8 = 0;
          break;
        }
      }

      if(var_b52b234c1d8049e8) {
        break;
      }

      wait 0.1;
    }
  }

  scene::function_e96a757b2bdad619(clientnum, var_74e58b6c73fac88e.var_c355d4a46d74189d);
  self.var_deb431d783a2b824 = 1;
  self notify(#"hash_7cd77e66a41b805c");
  var_c932a87b4f427603 = istrue(self.brwinnerscircle);
  var_78304c52fa4435c8 = self.var_58edfd73ba4630d9 != var_74e58b6c73fac88e.var_c581ea9626140ec5.name;

  if(!var_c932a87b4f427603) {
    self setclientomnvar("ui_br_winners_circle_active", 1);
    self freezecontrols(1);
    music_br::function_3f8afb44656937d7(self);

    if(!isalive(self)) {
      self.var_50e971a93ad3692e = self.playertospectate;
      br_spectate::playerclearspectatekillchainsystem();
    }
  } else {
    thread function_1d2f70d591e967bc();
    self setclientomnvar("ui_br_winners_circle_viewing_scene", 0);
    wait 0.3;
    self setclientomnvar("ui_br_winners_circle_active", 0);
    waitframe();
    self setclientomnvar("ui_br_winners_circle_active", 1);
    function_e62f8c724ef1ab54(self.var_bf0ef69bc92de89c);
  }

  if(var_78304c52fa4435c8) {
    waitforstream = function_240c98eb9068e0a3(var_74e58b6c73fac88e.var_c581ea9626140ec5.camera.origin);
    thread function_1d2f70d591e967bc();

    if(waitforstream) {
      function_1046723ad5890ebc(5);
      function_ffdbfd1cde25df36();
    }
  }

  self notify(#"hash_a10a33407bf5e062");

  if(!var_c932a87b4f427603) {
    if(!isalive(self) || isDefined(level.brwinnerscircle.var_98a0a1962baa11dc)) {
      function_5ae433bddc962028(var_74e58b6c73fac88e.var_c581ea9626140ec5.camera);
    }

    function_b33be51db325db53(1);
  }

  key = function_7b2fbe1612db9720(var_74e58b6c73fac88e.team, var_74e58b6c73fac88e.squad);
  function_8a42585bd6e47e9f(key);
  self.var_58edfd73ba4630d9 = var_74e58b6c73fac88e.var_c581ea9626140ec5.name;

  if(var_78304c52fa4435c8) {
    self cameralinkTo(var_74e58b6c73fac88e.var_c581ea9626140ec5.camera, "j_prop_1", 0, 1);
    wait 0.3;
  }

  function_fab4eaf372554994(self);
  self notify(#"hash_a7c0ee412dcb35eb");
  br_spawnrespawn::function_24b79e9319c6f02f();
  self setclientomnvar("ui_br_winners_circle_viewing_scene", 1);

  if(!var_c932a87b4f427603) {
    self playlocalsound("uin_winnerscircle_enter");
    self setsoundsubmix("wz2_winners_circle", 0.5);
  }

  function_d26bac8a0b8e0232(var_74e58b6c73fac88e);
  self.var_deb431d783a2b824 = undefined;
}

function function_9caaecc48a685128() {
  self endon(#"disconnect");
  self endon(#"hash_f080fee7c1ea45a5");

  if(isDefined(level.brwinnerscircle.var_98a0a1962baa11dc)) {
    script::demoforcesre("Attempting to leave winners circle after game has ended!!");
    return;
  }

  music_br::function_f3392105d8ec1ad2(self);

  if(isalive(self)) {
    waitforstream = function_240c98eb9068e0a3(self.origin);
  }

  thread function_1d2f70d591e967bc();
  wait 0.3;
  self setclientomnvar("ui_br_winners_circle_active", 0);
  self setclientomnvar("ui_br_winners_circle_viewing_scene", 0);
  self clearsoundsubmix("wz2_winners_circle", 0.5);

  if(!isalive(self)) {
    logstring("FADE TO BLACK DEBUG:leaveTeamCircle - no fade out, not alive");
    function_ad4cc939ebb5d062();
  } else {
    if(waitforstream) {
      function_1046723ad5890ebc(5);
      function_ffdbfd1cde25df36();
    }

    self notify(#"hash_a7c0ee412dcb35eb");
    br_spawnrespawn::function_24b79e9319c6f02f();
  }

  function_b33be51db325db53(0);
  function_e62f8c724ef1ab54(self.var_bf0ef69bc92de89c);
  self.var_58edfd73ba4630d9 = undefined;
  self cameraunlink();
  self freezecontrols(0);
  self notify(#"hash_f080fee7c1ea45a5");
}

function function_4b5ee3c36ed12c2d() {
  self notify(#"hash_f080fee7c1ea45a5");

  if(self.var_deb431d783a2b824) {
    self clearpredictedstreampos();
  }

  self setclientomnvar("ui_br_winners_circle_viewing_scene", 0);
  self setclientomnvar("ui_br_winners_circle_active", 0);
  self clearsoundsubmix("wz2_winners_circle", 0.5);

  if(!isalive(self)) {
    function_ad4cc939ebb5d062();
  }

  function_b33be51db325db53(0);
  self.var_58edfd73ba4630d9 = undefined;

  if(isDefined(self.var_bf0ef69bc92de89c)) {
    function_e62f8c724ef1ab54(self.var_bf0ef69bc92de89c);
  }

  self cameraunlink();
  self freezecontrols(0);
  self.var_deb431d783a2b824 = undefined;
}

function function_cfe12cc8bfe5ee22(team, scenename, squadid) {
  var_74e58b6c73fac88e = spawnStruct();
  var_74e58b6c73fac88e.var_5b6d3d8924ce9881 = [];
  var_8ec497f12f07a5de = [];
  teammates = function_910227633bd7a563(team, squadid);

  for(i = 0; i < teammates.size; i++) {
    player = teammates[i];
    var_c355d4a46d74189d = spawnStruct();
    var_c355d4a46d74189d.clientnum = player getentitynumber();
    var_c355d4a46d74189d.characterindex = i + 1;
    var_c355d4a46d74189d.operatorref = player.var_601e02a7a3cf108f.var_a9c6c85962429e1c ?? player.operatorcustomization.operatorref;
    var_c355d4a46d74189d.skinref = player.var_601e02a7a3cf108f.var_716d2096928c8cab ?? player.operatorcustomization.skinref;
    var_c355d4a46d74189d.weaponname = player function_658cd866bbe100d6();
    var_8ec497f12f07a5de[var_8ec497f12f07a5de.size] = var_c355d4a46d74189d;
    assert(isxhashasset(var_c355d4a46d74189d.operatorref), "<dev string:x64>" + (var_c355d4a46d74189d.operatorref ?? "<dev string:x72>") + "<dev string:x81>" + var_c355d4a46d74189d.clientnum + "<dev string:x90>" + (player.name ?? "<dev string:x94>") + "<dev string:x95>");
    assert(isxhashasset(var_c355d4a46d74189d.skinref), "<dev string:xd8>" + (var_c355d4a46d74189d.operatorskin ?? "<dev string:xe7>") + "<dev string:x81>" + var_c355d4a46d74189d.clientnum + "<dev string:x90>" + (player.name ?? "<dev string:x94>") + "<dev string:x95>");
    var_5b6d3d8924ce9881 = spawnStruct();
    var_5b6d3d8924ce9881.var_c355d4a46d74189d = var_c355d4a46d74189d;
    var_5b6d3d8924ce9881.player = player;
    var_5b6d3d8924ce9881.accoladeref = player.var_4f97df463efd71b5 ?? "";
    var_5b6d3d8924ce9881.var_f60031aca22cc8dc = player.var_f60031aca22cc8dc ?? 0;
    var_74e58b6c73fac88e.var_5b6d3d8924ce9881[var_74e58b6c73fac88e.var_5b6d3d8924ce9881.size] = var_5b6d3d8924ce9881;
  }

  var_74e58b6c73fac88e.var_c355d4a46d74189d = var_8ec497f12f07a5de;
  var_74e58b6c73fac88e.team = team;
  var_74e58b6c73fac88e.squad = squadid;
  var_74e58b6c73fac88e.var_aeaf09ac5935ccb9 = function_ead824df9963a891(var_74e58b6c73fac88e);
  var_74e58b6c73fac88e.var_c581ea9626140ec5 = function_5c5e20b9a15e9545(scenename);
  return var_74e58b6c73fac88e;
}

function function_f1986998d32ef926(winningteam, scenename) {
  if(isDefined(level.brwinnerscircle.var_ff896ae033072a82)) {
    script::demoforcesre("Winners for winners circle have already been set! Overriding previous winners");
  }

  if(level.brwinnerscircle.var_daced9242e3dd6e6) {
    squadid = function_3c7290d895e5e564(winningteam);

    if(squadid == -1) {
      return;
    }
  }

  teamplayers = function_910227633bd7a563(winningteam, squadid);

  if(teamplayers.size == 0) {
    return;
  }

  foreach(player in teamplayers) {
    if(!isDefined(player.var_4f97df463efd71b5)) {
      br_accolades::function_8ffb08c901d9d792(teamplayers);
      break;
    }
  }

  var_98a0a1962baa11dc = function_7b2fbe1612db9720(winningteam, squadid);
  var_ff896ae033072a82 = function_cfe12cc8bfe5ee22(winningteam, scenename, squadid);
  level.brwinnerscircle.var_8c72aa87b4135825[var_98a0a1962baa11dc] = var_ff896ae033072a82;
  level.brwinnerscircle.var_98a0a1962baa11dc = var_98a0a1962baa11dc;
  level.brwinnerscircle.var_ff896ae033072a82 = var_ff896ae033072a82;
}

function function_240c98eb9068e0a3(streamorigin) {
  if(isbot(self) || self isplayerheadless()) {
    return false;
  }

  if(getdvarint(@ "hash_ae18305251d17205", 0)) {
    return false;
  }

  self predictstreamposuntilcleared(streamorigin);
  return true;
}

function function_1046723ad5890ebc(timeout) {
  self endon(#"hash_5386f3d4c1f51fe7");
  thread function_cdf2fd94c3132f97(timeout);

  while(!self ispredictedstreamposready()) {
    waitframe();
  }

  self notify(#"hash_5386f3d4c1f51fe7");
}

function function_cdf2fd94c3132f97(timelimit) {
  self endon(#"disconnect");
  self endon(#"hash_5386f3d4c1f51fe7");
  wait timelimit;
  self notify(#"hash_5386f3d4c1f51fe7");
}

function function_ffdbfd1cde25df36() {
  self clearpredictedstreampos();
  self notify(#"hash_5386f3d4c1f51fe7");
}

function function_ad4cc939ebb5d062() {
  player = self;
  var_8b05b9a35d90c710 = player.var_50e971a93ad3692e;
  player.var_50e971a93ad3692e = undefined;
  playertospectate = br_spectate::getbestspectatecandidate(player, var_8b05b9a35d90c710);

  if(isDefined(playertospectate)) {
    br_spectate::assignspectatortospectateplayer(player, playertospectate);
    return;
  }

  numeliminated = 0;

  foreach(player in level.players) {
    if(!isDefined(player)) {
      continue;
    }

    if(player.br_iseliminated) {
      numeliminated++;
    }
  }

  if(!level.gameended && level.players.size > 1 && numeliminated != level.players.size) {
    script::demoforcesre("Couldn't find spectate candidate to return to. numEliminated: " + numeliminated + ". Tot Players: " + level.players.size);
  }
}

function function_5ae433bddc962028(cam) {
  player = self;
  spawnpoint = spawnStruct();
  spawnpoint.origin = cam.origin;
  spawnpoint.angles = cam.angles;
  player playerlogic::spawnintermission(spawnpoint, undefined, 0);
  player player::updatesessionstate("dead");
}

function function_b33be51db325db53(var_41628100cd5f62e7) {
  if(var_41628100cd5f62e7 && !self.brwinnerscircle) {
    function_2b1e5f99b393daf7();
  } else if(!var_41628100cd5f62e7 && self.brwinnerscircle) {
    function_733a18206326a6bb();
  }

  self.brwinnerscircle = var_41628100cd5f62e7;
  level notify(#"update_circle_hide");
}

function function_2b1e5f99b393daf7() {
  self function_a565dafac620d68e(level.brwinnerscircle.hwconfig);
  self cameraset(level.brwinnerscircle.var_db1fee36c62c0);
}

function function_733a18206326a6bb() {
  self function_72cf2eee8e035013(level.brwinnerscircle.hwconfig);
  self cameradefault();
}

function function_22ba3a262694b6f1(player) {
  return player.brwinnerscircle || player.var_deb431d783a2b824;
}

function function_d26bac8a0b8e0232(var_74e58b6c73fac88e) {
  foreach(var_5b6d3d8924ce9881 in var_74e58b6c73fac88e.var_5b6d3d8924ce9881) {
    if(!isDefined(var_5b6d3d8924ce9881.player)) {
      continue;
    }

    var_5b6d3d8924ce9881.player notify(#"hash_32049ffad2db3d90");
    var_5b6d3d8924ce9881.player thread function_fbd68bef9d885c24(var_5b6d3d8924ce9881.var_c355d4a46d74189d.characterindex);
  }
}

function function_fbd68bef9d885c24(characterindex) {
  self endon(#"hash_f080fee7c1ea45a5");
  self endon(#"hash_32049ffad2db3d90");

  while(true) {
    self waittill(#"luinotifyserver", message, slotindex);

    if(message == "try_emote3p") {
      emoteref = emote::function_d97161a916a220af(slotindex);
      emoteindex = emote::function_205b1d52b38d3b0e(emoteref);
      var_621f63c15bf26dd5 = function_7b2fbe1612db9720(self.team, self.sessionsquadid);
      var_19049fe2ec011cf3 = function_180813f6bfec5143(var_621f63c15bf26dd5);
      thread emote::function_e517ecb74bbd6b77(var_19049fe2ec011cf3, characterindex, emoteindex);
      waitframe();
    }
  }
}

function function_d686da411642eb1b(var_621f63c15bf26dd5) {
  if(!isDefined(level.brwinnerscircle.var_5d282305af393444[var_621f63c15bf26dd5])) {
    return;
  }

  level.brwinnerscircle.var_5d282305af393444[var_621f63c15bf26dd5] = function_5713d46873b29625(level.brwinnerscircle.var_5d282305af393444[var_621f63c15bf26dd5]);

  if(level.brwinnerscircle.var_5d282305af393444[var_621f63c15bf26dd5].size == 0) {
    level.brwinnerscircle.var_5d282305af393444[var_621f63c15bf26dd5] = undefined;
  }
}

function function_8a42585bd6e47e9f(var_621f63c15bf26dd5) {
  if(!isDefined(level.brwinnerscircle.var_5d282305af393444[var_621f63c15bf26dd5])) {
    level.brwinnerscircle.var_5d282305af393444[var_621f63c15bf26dd5] = [];
  }

  level.brwinnerscircle.var_5d282305af393444[var_621f63c15bf26dd5][level.brwinnerscircle.var_5d282305af393444[var_621f63c15bf26dd5].size] = self;
  self.var_bf0ef69bc92de89c = var_621f63c15bf26dd5;
}

function function_e62f8c724ef1ab54(var_621f63c15bf26dd5) {
  if(!isDefined(self.var_bf0ef69bc92de89c)) {
    script::demoforcesre("Player could not be removed; player is not viewing any winners circle!");
    return;
  }

  if(!isDefined(level.brwinnerscircle.var_5d282305af393444[var_621f63c15bf26dd5])) {
    script::demoforcesre("Player could not be removed; not found viewing winners circle for given team!");
    return;
  }

  var_9d011b43dc235e4c = level.brwinnerscircle.var_5d282305af393444[var_621f63c15bf26dd5].size;
  level.brwinnerscircle.var_5d282305af393444[var_621f63c15bf26dd5] = arrayremove(level.brwinnerscircle.var_5d282305af393444[var_621f63c15bf26dd5], self);

  if(var_9d011b43dc235e4c == level.brwinnerscircle.var_5d282305af393444[var_621f63c15bf26dd5].size) {
    script::demoforcesre("Player could not be removed; not found viewing winners circle for given team!");
  }

  if(level.brwinnerscircle.var_5d282305af393444[var_621f63c15bf26dd5].size == 0) {
    level.brwinnerscircle.var_5d282305af393444[var_621f63c15bf26dd5] = undefined;
  }

  self.var_bf0ef69bc92de89c = undefined;
}

function function_180813f6bfec5143(var_621f63c15bf26dd5) {
  function_d686da411642eb1b(var_621f63c15bf26dd5);
  return level.brwinnerscircle.var_5d282305af393444[var_621f63c15bf26dd5];
}

function function_4ba17bb1d3f614a0(var_74e58b6c73fac88e, index) {
  foreach(var_c355d4a46d74189d in var_74e58b6c73fac88e.var_c355d4a46d74189d) {
    if(var_c355d4a46d74189d.characterindex == index) {
      return var_c355d4a46d74189d;
    }
  }

  script::demoforcesre("Scene does not contain client info for character index " + index);
}

function function_fc088fdf052b4014(var_74e58b6c73fac88e) {
  for(i = 0; i < var_74e58b6c73fac88e.var_5b6d3d8924ce9881.size; i++) {
    omnvarname = "ui_br_winners_circle_accolade_" + i + 1;

    if(!hasomnvar(omnvarname)) {
      break;
    }

    var_2d89eeca728d66f8 = level.var_3abb05bb58a5e16e[var_74e58b6c73fac88e.var_5b6d3d8924ce9881[i].accoladeref] ?? 0;
    self setclientomnvar(omnvarname, var_2d89eeca728d66f8);
  }
}

function function_9ec537116350ffed(var_74e58b6c73fac88e) {
  if(utility::issharedfuncdefined(#"br_winners_circle", #"hash_418a4c51fcf5f883")) {
    var_55a511158069c0c9 = utility::callsharedfunc(#"br_winners_circle", #"hash_418a4c51fcf5f883", var_74e58b6c73fac88e);
  } else {
    var_e0f81b2c765d7824 = 0;
    var_6f699fef11efec7c = function_91eb07229a3a91ef("objective_rating_gradetable", var_e0f81b2c765d7824);
    var_f1f5003ae55eb8ec = 0;
    var_81d806004f0cf436 = function_91eb07229a3a91ef("accuracy_gradetable", var_f1f5003ae55eb8ec);
    var_aeaf09ac5935ccb9 = int(clamp(var_74e58b6c73fac88e.var_aeaf09ac5935ccb9, 0, 3));
    contractscompleted = self.brmissionscompleted ?? 0;
    contractscompleted = int(clamp(contractscompleted, 0, 255));
    var_55a511158069c0c9 = 0;
    currentoffset = 0;
    var_55a511158069c0c9 = omnvar_utility::repackomnvar(currentoffset, 2, var_55a511158069c0c9, var_aeaf09ac5935ccb9);
    currentoffset += 2;
    var_55a511158069c0c9 = omnvar_utility::repackomnvar(currentoffset, 4, var_55a511158069c0c9, var_6f699fef11efec7c);
    currentoffset += 4;
    var_55a511158069c0c9 = omnvar_utility::repackomnvar(currentoffset, 4, var_55a511158069c0c9, var_81d806004f0cf436);
    currentoffset += 4;
    var_55a511158069c0c9 = omnvar_utility::repackomnvar(currentoffset, 8, var_55a511158069c0c9, contractscompleted);
    currentoffset += 8;
  }

  self setclientomnvar("ui_br_winners_circle_extra_data", var_55a511158069c0c9);
}

function function_91eb07229a3a91ef(var_e93e6c41e47018cb, var_116156ca8285cdfd) {
  var_89a0c249c646824b = getscriptbundle("gradetable:" + var_e93e6c41e47018cb);

  if(!isDefined(var_89a0c249c646824b)) {
    script::demoforcesre("Grade table '" + var_e93e6c41e47018cb + "' not found!");
    return 0;
  }

  var_116156ca8285cdfd = float(var_116156ca8285cdfd);
  var_ce3ea9777970b629 = undefined;
  var_7849f996bbfc820c = undefined;

  for(i = 0; i < var_89a0c249c646824b.var_33b3e8200e06fd7d.size; i++) {
    grade = var_89a0c249c646824b.var_33b3e8200e06fd7d[i];

    if(var_116156ca8285cdfd >= grade.var_2ead72286aa38384) {
      if(!isDefined(var_ce3ea9777970b629) || grade.var_2ead72286aa38384 > var_ce3ea9777970b629.var_2ead72286aa38384) {
        var_ce3ea9777970b629 = grade;
        var_7849f996bbfc820c = i;
      }
    }
  }

  if(!isDefined(var_7849f996bbfc820c)) {
    script::demoforcesre("Could not get a valid grade for value " + var_116156ca8285cdfd + " in grade table: " + var_e93e6c41e47018cb);
    return 0;
  }

  return var_7849f996bbfc820c;
}

function function_ead824df9963a891(var_74e58b6c73fac88e) {
  var_aeaf09ac5935ccb9 = [];
  var_99095f3ccf809b04 = -2147483647;

  foreach(index, var_5b6d3d8924ce9881 in var_74e58b6c73fac88e.var_5b6d3d8924ce9881) {
    if(var_5b6d3d8924ce9881.var_f60031aca22cc8dc == var_99095f3ccf809b04) {
      var_aeaf09ac5935ccb9[var_aeaf09ac5935ccb9.size] = index;
    }

    if(var_5b6d3d8924ce9881.var_f60031aca22cc8dc > var_99095f3ccf809b04) {
      var_aeaf09ac5935ccb9 = [index];
      var_99095f3ccf809b04 = var_5b6d3d8924ce9881.var_f60031aca22cc8dc;
    }
  }

  if(var_aeaf09ac5935ccb9.size == 0) {
    script::demoforcesre("Could not find a valid mvp index!");
    return 0;
  }

  var_7c986a92981169e4 = utility::array_random(var_aeaf09ac5935ccb9);
  return var_7c986a92981169e4;
}

function function_658cd866bbe100d6() {
  var_51fb46d6c62615e2 = self.lastnormalweaponobj ?? self.currentprimaryweapon;

  if(var_51fb46d6c62615e2.basename == level.laststandweapon) {
    var_51fb46d6c62615e2 = self.laststandoldweaponobj;
  }

  if(self.var_2584bf6454cbc727) {
    var_51fb46d6c62615e2 = self.var_2584bf6454cbc727;
  }

  if(!weapons::isnormallastweapon(var_51fb46d6c62615e2) || !winners_circle::function_43fef757978b336b(var_51fb46d6c62615e2)) {
    var_51fb46d6c62615e2 = getscriptbundlefieldvalue(level.gametypebundle.brwinnerscircle, #"hash_fc656c1427201777");

    if(!isDefined(var_51fb46d6c62615e2) || var_51fb46d6c62615e2.size == 0) {
      var_51fb46d6c62615e2 = "iw9_pi_golf17_mp";
    }

    var_51fb46d6c62615e2 = weapon::buildweapon(var_51fb46d6c62615e2);
  }

  return var_51fb46d6c62615e2;
}

function function_add4d32966c18ab2(team, scenename, squadid) {
  teamplayers = function_910227633bd7a563(team, squadid);

  if(teamplayers.size == 0) {
    return;
  }

  br_accolades::function_8ffb08c901d9d792(teamplayers);
  key = function_7b2fbe1612db9720(team, squadid);
  level.brwinnerscircle.var_8c72aa87b4135825[key] = function_cfe12cc8bfe5ee22(team, scenename, squadid);

  foreach(player in teamplayers) {
    player.var_4f97df463efd71b5 = undefined;
  }
}

function function_2229e2aff4a938f4(team, scenename, squadid) {
  key = function_7b2fbe1612db9720(team, squadid);

  if(key == level.brwinnerscircle.var_98a0a1962baa11dc) {
    return;
  }

  if(!isDefined(level.brwinnerscircle.var_8c72aa87b4135825[key])) {
    function_add4d32966c18ab2(team, scenename, squadid);
  }
}

function function_5c5e20b9a15e9545(scenename = level.brwinnerscircle.defaultscenename) {
  scene = level.brwinnerscircle.var_3f2c1303dc415cc7[scenename];

  if(!isDefined(scene)) {
    script::demoforcesre("Winners circle scene '" + scenename + "' does not exist! Using default instead.");
    return level.brwinnerscircle.var_3f2c1303dc415cc7[level.brwinnerscircle.defaultscenename];
  }

  return scene;
}

function function_910227633bd7a563(team, squadid) {
  if(level.brwinnerscircle.var_daced9242e3dd6e6) {
    assert(isDefined(squadid), "<dev string:xf2>");
    return teams::getsquadmates(team, squadid);
  }

  if(!teams::function_b00ab7e503f33379(team, "players")) {
    return [];
  }

  return teams::getteamdata(team, "players");
}

function function_7b2fbe1612db9720(team, squadid) {
  if(level.brwinnerscircle.var_daced9242e3dd6e6) {
    assert(isDefined(squadid), "<dev string:x11c>");
    return squadid;
  }

  return team;
}

function function_2c1d0f98c575125c(player, scenename) {
  key = function_7b2fbe1612db9720(player.team, player.sessionsquadid);
  var_74e58b6c73fac88e = level.brwinnerscircle.var_8c72aa87b4135825[key] ?? player function_cfe12cc8bfe5ee22(player.team, scenename, player.sessionsquadid);
  return var_74e58b6c73fac88e;
}

function function_3c7290d895e5e564(team) {
  if(!teams::function_b00ab7e503f33379(team, "players")) {
    return -1;
  }

  players = teams::getteamdata(team, "players");

  if(players.size == 0) {
    return -1;
  }

  if(utility::issharedfuncdefined(#"br_winners_circle", #"hash_fc621907a6ef6c9b")) {
    return utility::callsharedfunc(#"br_winners_circle", #"hash_fc621907a6ef6c9b", team);
  }

  return players[0].sessionsquadid;
}

function function_1bccf6cd8b2c6318(player, winningteam) {
  if(player.team == winningteam || winningteam == "none") {
    return function_2c1d0f98c575125c(player);
  }

  return level.brwinnerscircle.var_ff896ae033072a82;
}

function function_1e08ed23bb00dc27(var_e936dad3ea9857fb, scenename) {
  self endon(#"disconnect");
  skinrefs = operator::function_27f5412663e0a09();
  var_74e58b6c73fac88e = spawnStruct();
  var_74e58b6c73fac88e.var_5b6d3d8924ce9881 = [];
  var_8ec497f12f07a5de = [];

  for(i = 0; i < 4; i++) {
    var_c355d4a46d74189d = spawnStruct();
    var_c355d4a46d74189d.clientnum = self getentitynumber();
    var_c355d4a46d74189d.characterindex = i + 1;
    var_c355d4a46d74189d.skinref = function_c82104de716510cc(skinrefs, var_e936dad3ea9857fb);
    var_c355d4a46d74189d.operatorref = operator::function_30f20ce375c4ee40(var_c355d4a46d74189d.skinref);
    var_c355d4a46d74189d.weaponname = function_658cd866bbe100d6();
    var_8ec497f12f07a5de[var_8ec497f12f07a5de.size] = var_c355d4a46d74189d;
    var_5b6d3d8924ce9881 = spawnStruct();
    var_5b6d3d8924ce9881.var_c355d4a46d74189d = var_c355d4a46d74189d;
    var_5b6d3d8924ce9881.player = self;
    var_5b6d3d8924ce9881.accoladeref = self.var_4f97df463efd71b5 ?? "<dev string:x94>";
    var_5b6d3d8924ce9881.var_f60031aca22cc8dc = self.var_f60031aca22cc8dc ?? 0;
    var_74e58b6c73fac88e.var_5b6d3d8924ce9881[var_74e58b6c73fac88e.var_5b6d3d8924ce9881.size] = var_5b6d3d8924ce9881;
  }

  var_74e58b6c73fac88e.var_c355d4a46d74189d = var_8ec497f12f07a5de;
  var_74e58b6c73fac88e.team = self.team;
  var_74e58b6c73fac88e.squad = self.sessionsquadid;
  var_74e58b6c73fac88e.var_aeaf09ac5935ccb9 = function_ead824df9963a891(var_74e58b6c73fac88e);
  var_74e58b6c73fac88e.var_c581ea9626140ec5 = function_5c5e20b9a15e9545(scenename);
  function_fc34073e1a01b360(var_74e58b6c73fac88e);
  thread function_6c90c7d85653099a(var_74e58b6c73fac88e);
}

function function_c82104de716510cc(skinrefs, var_e936dad3ea9857fb) {
  skinref = var_e936dad3ea9857fb ?? utility::array_random(skinrefs);
  dev_mp::function_7620e0b2c7508d1e(self, skinref);
  waitframe();
  return skinref;
}

function function_6c90c7d85653099a(var_74e58b6c73fac88e) {
  self endon(#"disconnect");
  self endon(#"hash_f080fee7c1ea45a5");
  self endon(#"hash_7cd77e66a41b805c");

  while(true) {
    foreach(var_80b15d3ea9ce311c in level.brwinnerscircle.var_4a1d57c16bdcd276) {
      index = var_80b15d3ea9ce311c getclientcharacterindex();
      var_c355d4a46d74189d = function_4ba17bb1d3f614a0(var_74e58b6c73fac88e, index);
      skinref = var_c355d4a46d74189d.skinref;
      textheightoffset = 4 * (index - 1);
      pos = var_80b15d3ea9ce311c.origin + (0, 0, textheightoffset);
      var_b2966a3120c97bb3 = getxhashsourcename(skinref);
      print3d(pos, var_b2966a3120c97bb3, undefined, undefined, 0.2);
    }

    waitframe();
  }
}

function private function_7b4c4655bcc50709(timeoutms) {
  var_70abbcd8388a1f80 = getscriptbundle(level.gametypebundle.brwinnerscircle);

  if(!isDefined(var_70abbcd8388a1f80)) {
    return [];
  }

  var_add46cbbf96a99dc = [];
  var_add46cbbf96a99dc[0] = var_70abbcd8388a1f80.var_2469bbd1d4e532d;
  var_add46cbbf96a99dc[1] = var_70abbcd8388a1f80.var_24698bd1d4e4c94;
  var_add46cbbf96a99dc[2] = var_70abbcd8388a1f80.var_24699bd1d4e4ec7;
  var_add46cbbf96a99dc[3] = var_70abbcd8388a1f80.var_24696bd1d4e482e;
  indices = [];

  for(i = 0; i < var_add46cbbf96a99dc.size; i++) {
    if(!var_add46cbbf96a99dc[i]) {
      continue;
    }

    var_fd57da2e84bde403 = getscriptbundle(var_add46cbbf96a99dc[i]);

    if(!isDefined(var_fd57da2e84bde403)) {
      continue;
    }

    collection = var_fd57da2e84bde403.var_f4c776d49172271e;

    if(!collection) {
      continue;
    }

    indices[indices.size] = function_57b963e4635ebcf9(collection, timeoutms);
  }

  return indices;
}