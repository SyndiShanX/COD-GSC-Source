/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3f883e880904e5df.gsc
**********************************************/

#using script_194f8050b4a6d3a1;
#using script_26633cc19c31f1db;
#using scripts\mp\br\gametypes\br_public.gsc;
#using script_3c8ea7f78632414c;
#using script_400030cfadc03f31;
#using script_4f9ce8d249a99f4a;
#using scripts\mp\loot\common_cache.gsc;
#using scripts\common\math;
#using scripts\common\script;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\calloutmarkerping;
#using scripts\mp\loot\common_item;

#namespace namespace_f00cbee467b4e1f3;

function private autoexec __init__system__() {
  system::register(#"hash_60ba902b1d647a74", #"hash_36a29236314b7c74", &pre_main, undefined);
}

function private pre_main() {
  if(!level.package_airdrop.enabled) {
    return;
  }

  utility::registersharedfunc(#"hash_9977cea9e8e46540", #"crate", &utility::always_true);
  utility::registersharedfunc(#"hash_c0543f4480543c68", #"crate", &createcrate);
  utility::registersharedfunc(#"hash_270838ed4fd5716e", #"crate", &function_a3e10cb868818fa8);

  utility::registersharedfunc(#"hash_957e5882bc1fa7c5", #"crate", &function_f7e29d453612651c);
  utility::registersharedfunc(#"hash_da0b3038771ec485", #"crate", &function_f455d7b04ff59498);

  namespace_9f3964457e09acb7::function_b4c731c3e4c3c17d("vfx_iw9_strk_carepackage_base_fx_fade");
  namespace_9f3964457e09acb7::function_b4c731c3e4c3c17d("vfx_iw9_strk_carepackage_base_fx_fade_wtr");
}

function private function_a3e10cb868818fa8(var_43afd42204b001ce) {
  level thread function_9345a32c67fbd8f5(var_43afd42204b001ce);

  level thread function_f8af30cb25ee91f5(var_43afd42204b001ce);
}

function private function_9345a32c67fbd8f5(var_43afd42204b001ce) {
  utility::flag_wait("airdrop_init_crate_data");
  leveldata = airdrop::getleveldata(var_43afd42204b001ce.var_80bfe8b1a7e67c58);
  var_9515ae8f5098529b = level.package_airdrop.var_7ddb05aec45027d8[var_43afd42204b001ce.var_80bfe8b1a7e67c58].packages[0].variant_object;
  leveldata.capturestring = var_9515ae8f5098529b.capturestring;
  leveldata.basemodel = var_9515ae8f5098529b.packagemodel;
  leveldata.mountmantlemodel = undefined;
  leveldata.headicon = undefined;
  leveldata.timeout = undefined;
  leveldata.supportsownercapture = undefined;
  leveldata.onecaptureperplayer = var_9515ae8f5098529b.var_6762343081e284fe ? 1 : var_9515ae8f5098529b.var_d3dffdadce47691a;
  leveldata.exclusiveuse = var_9515ae8f5098529b.exclusiveuse;
  leveldata.hasnointeraction = var_9515ae8f5098529b.hasnointeraction;
  leveldata.destroyoncapture = var_9515ae8f5098529b.var_6762343081e284fe;
  leveldata.var_58f58ae1d854e3e4 = 1;
  leveldata.isdropcrate = 1;
  leveldata.friendlyuseonly = var_9515ae8f5098529b.var_abc6bc2495fb4956 == "team";
  leveldata.activatecallback = &function_e7c01e2a0b36e1a3;
  leveldata.capturecallback = &function_c8139f6f2a1d509a;
  leveldata.destroycallback = &function_7ff995affecae1be;
  leveldata.capturevisualscallback = &function_6cd6a0d2b0e5de75;
}

function private function_e7c01e2a0b36e1a3(isfirstactivation) {
  crate = self;
  var_9515ae8f5098529b = level.package_airdrop.var_7ddb05aec45027d8[crate.var_43afd42204b001ce.var_80bfe8b1a7e67c58].packages[0].variant_object;

  if(isDefined(crate.var_f82dd71df52f14e2) && var_9515ae8f5098529b.var_c807b4cf63af6495) {
    crate.var_f82dd71df52f14e2 freescriptable();
    crate.var_f82dd71df52f14e2 = undefined;
  }

  if(isfirstactivation) {
    function_d66f1951c6625126(crate);
    utility::callsharedfunc(#"airdrop", #"registercrateforcleanup", crate);

    if(var_9515ae8f5098529b.var_54fc859286c6bbff) {
      nearbyloot = getlootscriptablearrayinradius(undefined, undefined, crate.origin, var_9515ae8f5098529b.var_72cc9351de30b080);

      foreach(lootitem in nearbyloot) {
        if(lootitem getscriptableisloot() && !lootitem scriptableislootcache()) {
          common_item::function_869d7676e359a627(lootitem);
        }
      }
    }
  }

  crate namespace_9f3964457e09acb7::function_e9dbf2aaef9f1c96(crate.var_43afd42204b001ce, #"hash_10aa0fcbbcad75fb", isfirstactivation);
}

function private function_c8139f6f2a1d509a(player) {
  crate = self;
  player namespace_9f3964457e09acb7::function_e9dbf2aaef9f1c96(crate.var_43afd42204b001ce, #"hash_5a3b90f35a2d22c9", crate);
  var_9515ae8f5098529b = level.package_airdrop.var_7ddb05aec45027d8[crate.var_43afd42204b001ce.var_80bfe8b1a7e67c58].packages[0].variant_object;

  if(var_9515ae8f5098529b.capturesound) {
    player playsoundtoplayer(var_9515ae8f5098529b.capturesound, player);
  }

  if(var_9515ae8f5098529b.var_c2397bf873d878e2) {
    xpreward = var_9515ae8f5098529b.var_20142244521fa24b;

    if(xpreward && var_9515ae8f5098529b.var_a507f358959be27b && level.br_circle.circleindex > 0) {
      circleindex = level.br_circle.circleindex;

      if(var_9515ae8f5098529b.var_2124e43e9c927466 > 0) {
        circleindex = int(min(circleindex, var_9515ae8f5098529b.var_2124e43e9c927466));
      }

      xpreward += var_9515ae8f5098529b.var_a507f358959be27b * circleindex;
    }

    player thread points::doscoreevent(var_9515ae8f5098529b.var_c2397bf873d878e2, undefined, xpreward);
  }

  crate function_52a1beb41b9ae73c();

  if(var_9515ae8f5098529b.var_6762343081e284fe) {
    crate destroycrate();
  }
}

function private function_7ff995affecae1be(immediate) {
  crate = self;
  crate namespace_9f3964457e09acb7::function_e9dbf2aaef9f1c96(crate.var_43afd42204b001ce, #"hash_9975d82eada04c6c", immediate);
  crate destroycrate();
}

function private destroycrate() {
  crate = self;

  if(!isDefined(crate) || crate.var_cdfee38a78fe4760) {
    return;
  }

  crate airdrop::makecrateunusable();
  crate.var_cdfee38a78fe4760 = 1;

  if(isDefined(crate.var_f82dd71df52f14e2)) {
    crate.var_f82dd71df52f14e2 freescriptable();
  }
}

function private function_6cd6a0d2b0e5de75(model) {
  if(!(isDefined(self) && isDefined(model))) {
    return;
  }

  calloutmarkerping::function_608710c894185549();
  angle = math::anglebetweenvectorsunit((0, 0, 1), anglestoup(self.angles));

  if(angle <= 100) {
    self setscriptablepartstate("capture_effect", self.inwater ? "water_fade" : "land_fade", 0);
    return;
  }

  var_2d5848019b2c5c8d = self.inwater ? "vfx_iw9_strk_carepackage_base_fx_fade_wtr" : "vfx_iw9_strk_carepackage_base_fx_fade";
  playFXOnTag(level.package_airdrop.loadedeffects[var_2d5848019b2c5c8d], model, "tag_origin");
  waitframe();

  if(self) {
    self delete();
  }
}

function private function_52a1beb41b9ae73c() {
  crate = self;

  if(crate.var_cdfee38a78fe4760) {
    return;
  }

  var_9515ae8f5098529b = level.package_airdrop.var_7ddb05aec45027d8[crate.var_43afd42204b001ce.var_80bfe8b1a7e67c58].packages[0].variant_object;
  var_4b7ad4b139889a6e = var_9515ae8f5098529b.var_788f3d2c979dee70;

  if(!isDefined(var_4b7ad4b139889a6e)) {
    return;
  }

  var_f67995529827f79 = common_cache::function_73fc13f2febd3a2(var_4b7ad4b139889a6e);

  if(isDefined(var_f67995529827f79.spawnlistname) && isDefined(var_f67995529827f79.spawncount)) {
    droporigin = self.origin;
    dropangles = self.angles;
    var_92c6a259d9d62b22 = common_item::function_65c7b093a7001815(droporigin, dropangles);
    var_92c6a259d9d62b22.ignoreents = [crate];
    common_item::function_38cde6a6acb68ea6(var_f67995529827f79.spawnlistname, var_f67995529827f79.spawncount, var_92c6a259d9d62b22);
  }
}

function private function_f8af30cb25ee91f5(var_43afd42204b001ce) {
  var_9515ae8f5098529b = level.package_airdrop.var_7ddb05aec45027d8[var_43afd42204b001ce.var_80bfe8b1a7e67c58].packages[0].variant_object;
  var_4b7ad4b139889a6e = var_9515ae8f5098529b.var_788f3d2c979dee70;

  if(!isDefined(var_4b7ad4b139889a6e)) {
    return;
  }

  utility::flag_wait("<dev string:x24>");
  var_f67995529827f79 = common_cache::function_73fc13f2febd3a2(var_4b7ad4b139889a6e);

  if(!(isDefined(var_f67995529827f79.spawnlistname) && isDefined(var_f67995529827f79.spawncount))) {
    script::demoforcesre("<dev string:x38>" + var_4b7ad4b139889a6e + "<dev string:x6a>" + var_43afd42204b001ce.var_80bfe8b1a7e67c58);
  }
}

function createcrate(var_43afd42204b001ce, position, destination, angles, initialvelocity, var_e9a9d186782e327b = 1) {
  level endon(#"game_ended");
  function_6c0278ad62f38136(var_43afd42204b001ce);
  var_9515ae8f5098529b = level.package_airdrop.var_7ddb05aec45027d8[var_43afd42204b001ce.var_80bfe8b1a7e67c58].packages[0].variant_object;
  var_ef8325c1086c2688 = level.package_airdrop.var_7ddb05aec45027d8[var_43afd42204b001ce.var_80bfe8b1a7e67c58].airdropbehavior[0].variant_object;
  var_9ae4b3950522d64e = level.package_airdrop.var_7ddb05aec45027d8[var_43afd42204b001ce.var_80bfe8b1a7e67c58];
  var_26b00cc61fbc49d6 = var_9515ae8f5098529b.var_abc6bc2495fb4956;
  var_47533c38c696f3e1 = var_9515ae8f5098529b.var_47533c38c696f3e1;
  var_9170f56c924e5e7a = !var_9515ae8f5098529b.useparachute || !var_e9a9d186782e327b;
  var_f1b1db4ae9e5ccbc = var_43afd42204b001ce.var_ec8f5831d8e9e300.var_f1b1db4ae9e5ccbc || var_ef8325c1086c2688.type == #"drone" || var_ef8325c1086c2688.type == #"hash_41393b2b66aa7726" || var_ef8325c1086c2688.type == #"hash_d03933715f9746cc" || var_ef8325c1086c2688.type == #"chopper";
  releaseoffset = var_43afd42204b001ce.var_ec8f5831d8e9e300.var_a04c79fab32daf76 ?? var_ef8325c1086c2688.var_a04c79fab32daf76;
  crate = airdrop::function_c9f138f3e91e2f7f(position, destination, angles ?? (0, 0, 0), var_9ae4b3950522d64e.var_80bfe8b1a7e67c58, var_43afd42204b001ce.team, var_9170f56c924e5e7a, var_e9a9d186782e327b, var_f1b1db4ae9e5ccbc, releaseoffset);

  if(!isDefined(crate)) {
    return;
  }

  if(var_43afd42204b001ce.player) {
    crate setotherent(var_43afd42204b001ce.player);
  }

  crate function_468070f454802d36(var_43afd42204b001ce);
  crate function_72b6b321929f8b90(var_43afd42204b001ce);

  foreach(set in var_9515ae8f5098529b.var_bd557d205d8f476a) {
    if(crate getscriptableparthasstate(set.part, set.state)) {
      crate setscriptablepartstate(set.part, set.state);
    }
  }

  crate.var_43afd42204b001ce = var_43afd42204b001ce;
  crate.usetimeoverride = var_9515ae8f5098529b.var_e378e8cc5a06a8e0;
  crate.friendlyuseonly = var_26b00cc61fbc49d6 == "team";
  crate.var_47533c38c696f3e1 = var_47533c38c696f3e1;
  crate.skipminimapicon = !(var_43afd42204b001ce.var_ec8f5831d8e9e300.skipminimapicon === 0);
  crate.var_506f162fae5199cc = var_43afd42204b001ce.var_ec8f5831d8e9e300.var_506f162fae5199cc;
  crate namespace_9f3964457e09acb7::function_e9dbf2aaef9f1c96(crate.var_43afd42204b001ce, #"hash_f35f0e2b6123474f", var_43afd42204b001ce);
  crate thread namespace_9f3964457e09acb7::function_4c121ea2c29854e8(var_43afd42204b001ce);

  if(var_ef8325c1086c2688.type == #"instant_drop") {
    crate thread function_340d642e069cfff3(destination);
  }

  if(var_e9a9d186782e327b && utility::issharedfuncdefined(#"redeploy_drone", #"hash_d49bf9dc6525ee12")) {
    crate thread[[utility::getsharedfunc(#"redeploy_drone", #"hash_d49bf9dc6525ee12")]]();
  }

  return crate;
}

function private function_d66f1951c6625126(crate) {
  var_80bfe8b1a7e67c58 = crate.var_43afd42204b001ce.var_80bfe8b1a7e67c58;

  if(!isDefined(level.package_airdrop.crates[var_80bfe8b1a7e67c58])) {
    level.package_airdrop.crates[var_80bfe8b1a7e67c58] = [];
  }

  level.package_airdrop.crates[var_80bfe8b1a7e67c58] = function_5713d46873b29625(level.package_airdrop.crates[var_80bfe8b1a7e67c58]);
  level.package_airdrop.crates[var_80bfe8b1a7e67c58][level.package_airdrop.crates[var_80bfe8b1a7e67c58].size] = crate;
}

function private function_6c0278ad62f38136(var_43afd42204b001ce) {
  var_9515ae8f5098529b = level.package_airdrop.var_7ddb05aec45027d8[var_43afd42204b001ce.var_80bfe8b1a7e67c58].packages[0].variant_object;

  if(var_9515ae8f5098529b.var_abc6bc2495fb4956 == "team" && var_43afd42204b001ce.team && var_9515ae8f5098529b.var_e46b95a026fd1532) {
    var_80bfe8b1a7e67c58 = var_43afd42204b001ce.var_80bfe8b1a7e67c58;

    if(!isDefined(level.package_airdrop.crates[var_80bfe8b1a7e67c58])) {
      level.package_airdrop.crates[var_80bfe8b1a7e67c58] = [];
    }

    crates = level.package_airdrop.crates[var_80bfe8b1a7e67c58];
    var_d820df93aca9882e = 0;

    for(i = crates.size - 1; i >= 0; i--) {
      var_ebe1c3fe89b6613c = crates[i];

      if(var_ebe1c3fe89b6613c.team == var_43afd42204b001ce.team) {
        var_d820df93aca9882e++;

        if(var_d820df93aca9882e >= var_9515ae8f5098529b.var_e46b95a026fd1532) {
          crates[i] = undefined;

          if(isint(i)) {
            function_cdc669dbc8ea2101(crates);
          }

          var_ebe1c3fe89b6613c airdrop::destroycrate();
        }
      }
    }
  }
}

function private function_340d642e069cfff3(destination) {
  self endon(#"death", #"collision");
  movingplatform = undefined;

  while(true) {
    if(!movingplatform) {
      movingplatformcheck = {
        #angles: (0, 0, 0), #origin: destination
      };
      movingplatforminfo = movingplatformcheck utility::function_7c45b71b8e0d3cff();
      movingplatform = movingplatforminfo.groundent;

      if(!movingplatform) {
        return;
      }

      movingplatformcheck = undefined;
      movingplatforminfo = undefined;
      var_edac6269d79aec69 = rotatevector(destination - movingplatform.origin, -1 * movingplatform.angles);
    }

    var_c45275327f14efbb = rotatevector(var_edac6269d79aec69, movingplatform.angles);
    self.origin = ((movingplatform.origin + var_c45275327f14efbb)[0], (movingplatform.origin + var_c45275327f14efbb)[1], self.origin[2]);
    waitframe();
  }
}

function private function_468070f454802d36(var_43afd42204b001ce) {
  var_9515ae8f5098529b = level.package_airdrop.var_7ddb05aec45027d8[var_43afd42204b001ce.var_80bfe8b1a7e67c58].packages[0].variant_object;

  if(!isDefined(var_9515ae8f5098529b.var_47b0cac39326a270)) {
    return;
  }

  self.var_f82dd71df52f14e2 = spawnscriptable(var_9515ae8f5098529b.var_47b0cac39326a270, self.destination);
}

function private function_72b6b321929f8b90(var_43afd42204b001ce) {
  if(!self getscriptablehaspart(#"objective")) {
    return;
  }

  self setscriptablepartstate(#"objective", #"active", 1);
  var_9515ae8f5098529b = level.package_airdrop.var_7ddb05aec45027d8[var_43afd42204b001ce.var_80bfe8b1a7e67c58].packages[0].variant_object;

  if(var_9515ae8f5098529b.pingonspawn) {
    thread function_b980bcbf4ce95ad3(var_43afd42204b001ce);
  }
}

function private function_b980bcbf4ce95ad3(var_43afd42204b001ce) {
  level endon(#"game_ended");
  self endon(#"death");
  waitframe();
  var_9515ae8f5098529b = level.package_airdrop.var_7ddb05aec45027d8[var_43afd42204b001ce.var_80bfe8b1a7e67c58].packages[0].variant_object;
  package = self;
  var_e721f1409fd57ca9 = undefined;

  switch (var_9515ae8f5098529b.pingonspawn) {
    case #"hash_87d1443ef2805760":
      if(isDefined(var_43afd42204b001ce.player)) {
        var_e721f1409fd57ca9 = [var_43afd42204b001ce.player];
      }

      break;
    case #"hash_33857c6e26098e6c":
      if(isDefined(var_43afd42204b001ce.team)) {
        var_e721f1409fd57ca9 = teams::getteamdata(var_43afd42204b001ce.team, "players");
      }

      break;
    case #"hash_c482c6c109150a4":
      var_e721f1409fd57ca9 = level.players;
      break;
  }

  foreach(player in var_e721f1409fd57ca9) {
    if(!player::isreallyalive(player) || player br_public::isplayerinorgoingtogulag()) {
      continue;
    }

    player calloutmarkerping::function_920a63c06abdefe8(package getscriptableindex());
  }
}

function function_f7e29d453612651c() {
  foreach(package in level.cratedata.crates) {
    if(!isDefined(package.var_43afd42204b001ce)) {
      continue;
    }

    package airdrop::destroycrate();
  }
}

function function_f455d7b04ff59498() {
  foreach(crate in level.cratedata.crates) {
    if(!isDefined(crate.var_43afd42204b001ce)) {
      continue;
    }

    namespace_9f3964457e09acb7::function_cbfae468752db826(crate.origin, crate.var_43afd42204b001ce.var_80bfe8b1a7e67c58, (0, 1, 1));
  }
}

# /