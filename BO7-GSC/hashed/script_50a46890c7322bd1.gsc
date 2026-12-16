/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_50a46890c7322bd1.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using script_72d1ece3cbd0884a;
#using script_7c98336d01c2aba2;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\scriptable;
#using scripts\common\utility;
#using scripts\mp\loot\common_item;

#namespace namespace_25897a8ad33eca31;

function autoexec main() {
  function_3b4dfe5c886830b4();
}

function function_3b4dfe5c886830b4() {
  if(!common_item::items_isenabled()) {
    return;
  }

  utility::flag_wait("common_items_init");
  utility::add_fx("power_cores_trail", "vfx_sat_wc_power_cores_trail");
  scriptable::scriptable_addautousecallback(&function_b7553c6c20e4b836);
  scriptable::scriptable_addusedcallback(&function_b7553c6c20e4b836);
  common_item::function_84174b793b5fe9a7("currency", #"hash_81f5492dbb4688f", &function_b5b809a89d417a27);
  namespace_4bd17a2ee56036fa::function_5cfef02beb796343(#"power_shard");
  callback::add("ob_content_process_create_script", &function_fb9c96141102c14);

  function_4dc8e930cb1abcbf();
}

function private function_b7553c6c20e4b836(instance, part, state, player, bautouse, usestring) {
  if(instance.pickedup || instance.var_cfea6a18ae2b90c5) {
    return;
  }

  if(!isPlayer(player)) {
    return;
  }

  itembundle = common_item::function_33a2c00e46263d99(instance);

  if(!itembundle) {
    return;
  }

  subtype = getscriptbundlefieldvalue(itembundle, #"subtype");

  if(subtype != #"power_shard") {
    return;
  }

  thread function_86ac9f5353f199e5(instance, player);
  thread function_4bf8d82a114d3755(instance, itembundle, player);
}

function private function_86ac9f5353f199e5(instance, player) {
  level endon(#"game_ended");
  player endon(#"orb_cleanup");
  player waittill(#"death_or_disconnect");
  instance utility::function_7c10ea82c1e305b8(instance.type, #"visible");
  instance.var_cfea6a18ae2b90c5 = undefined;
}

function private function_4bf8d82a114d3755(instance, itembundle, player) {
  level endon(#"game_ended");
  player endon(#"death_or_disconnect");
  instance utility::function_7c10ea82c1e305b8(instance.type, #"hidden");
  var_24c60f2fbf27fa6e = getscriptbundlefieldvalue(itembundle, #"hash_de15cbc474ebec6b");
  vfxorigin = instance.origin + (0, 0, 30);
  player function_c853c299db2248eb(var_24c60f2fbf27fa6e, vfxorigin);
  instance.var_cfea6a18ae2b90c5 = 1;
  player waittill(#"hash_41a3e90dab05778d");

  if(!instance) {
    player notify(#"orb_cleanup");
    return;
  }

  instance.var_d4c462d596b35ef6 = 1;
  player common_item::function_2b5e2ff57d5f392(instance, 1, 0);
  player notify(#"orb_cleanup");
}

function private function_b5b809a89d417a27(params) {
  return params.itembundle.subtype != #"power_shard" || params.item.var_d4c462d596b35ef6;
}

function private function_ba77cf01e384eeba(var_4f739c0f29496f6b, startpoint, endpoint) {
  return length(endpoint - startpoint) / var_4f739c0f29496f6b.speed;
}

function private function_c853c299db2248eb(var_8d56f13c2e31779, spawnlocation) {
  self.var_265c06a84db4445c = undefined;
  playereye = function_b8ce326d80c0bf9c();
  var_4f739c0f29496f6b = {};
  var_4f739c0f29496f6b.var_fffb1ff963867bec = getdvarint(@ "hash_4b2610a947ebbeaa", var_8d56f13c2e31779.var_aa05592c4c3619c5 ?? 60);
  var_4f739c0f29496f6b.var_1095a32d5db55f42 = getdvarint(@ "hash_f9d98a8e0ceb9494", var_8d56f13c2e31779.var_b54577fffc8a412b ?? 25);
  var_4f739c0f29496f6b.speed = getdvarint(@ "hash_99ad7845ed2c601b", var_8d56f13c2e31779.var_2ceb3dabd68d65fe ?? 490);
  var_4f739c0f29496f6b.traveltime = function_ba77cf01e384eeba(var_4f739c0f29496f6b, spawnlocation, playereye);
  var_4f739c0f29496f6b.effectid = utility::getfx("power_cores_trail");
  var_4f739c0f29496f6b.var_acef864051de26a1 = 15;
  var_4f739c0f29496f6b.heightadjustment = (0, 0, -5);
  orb = utility::spawn_model("tag_origin", spawnlocation);
  orb.data = var_4f739c0f29496f6b;
  orb.owner = self;
  orb setentityowner(self);
  playfxontagforclients(var_4f739c0f29496f6b.effectid, orb, "tag_origin", self);
  orb thread function_77f0ca4fcc9bb247();
  orb thread function_231da219fd1a3ad0();
}

function private function_77f0ca4fcc9bb247() {
  level endon(#"game_ended");
  self.owner endon(#"orb_cleanup");
  self.owner waittill(#"death_or_disconnect");
  function_68eef5435d6d0d83();
}

function private function_b8ce326d80c0bf9c() {
  playereye = self getEye();

  if(self getcamerathirdperson()) {
    playereye = self getcamerathirdpersonorigin();
  }

  return playereye;
}

function private function_4da0953a584cb733(var_6b5d532a540878f1 = 0) {
  if(!var_6b5d532a540878f1 && randomint(100) > 50) {
    return randomfloatrange(-1 * self.data.var_fffb1ff963867bec, -1 * self.data.var_1095a32d5db55f42);
  }

  return randomfloatrange(self.data.var_1095a32d5db55f42, self.data.var_fffb1ff963867bec);
}

function private function_b22776f923325c72() {
  playereye = self.owner function_b8ce326d80c0bf9c();
  playerang = self.owner getplayerangles();
  forward = anglesToForward(playerang);
  endpoint = playereye + self.data.heightadjustment + self.data.var_acef864051de26a1 * forward;
  return endpoint;
}

function private function_231da219fd1a3ad0() {
  level endon(#"game_ended");
  self.owner endon(#"death_or_disconnect");
  startpoint = self.origin;
  var_98080bc9fc1bd783 = (function_4da0953a584cb733(), function_4da0953a584cb733(), function_4da0953a584cb733(1));
  endpoint = function_b22776f923325c72();
  time = self.data.traveltime;
  t = 0;
  move_start = gettime();

  while(true) {
    if(!self) {
      return;
    }

    if(!self.owner) {
      break;
    }

    endpoint = function_b22776f923325c72();
    midpoint = (startpoint + endpoint) / 2;
    var_e9f987f7a7520eb3 = (midpoint[0], midpoint[1], self.origin[2]);
    var_96e81673dd3580eb = var_e9f987f7a7520eb3 + var_98080bc9fc1bd783;
    t = (gettime() - move_start) / 1000 / time;

    if(t <= 1) {
      op1 = pow(1 - t, 2);
      op2 = 2 * (1 - t) * t;
      op3 = pow(t, 2);
      xdest = op1 * startpoint[0] + op2 * var_96e81673dd3580eb[0] + op3 * endpoint[0];
      ydest = op1 * startpoint[1] + op2 * var_96e81673dd3580eb[1] + op3 * endpoint[1];
      zdest = op1 * startpoint[2] + op2 * var_96e81673dd3580eb[2] + op3 * endpoint[2];
      self.origin = (xdest, ydest, zdest);
    } else {
      break;
    }

    waitframe();
  }

  var_4fce0eb9c5457e17 = getdvarint(@ "hash_bb5cde77526acda4", 0);

  if(!self.owner.var_265c06a84db4445c && !var_4fce0eb9c5457e17) {
    self.owner.var_265c06a84db4445c = 1;
    namespace_9d8e359c3b1041e5::playsoundtoplayersharedfunc(#"hash_d30ea14e52499726", self.owner);
  }

  self.owner notify(#"hash_41a3e90dab05778d");
  self.owner utility::waittill_any_timeout(0.25, "orb_cleanup");
  function_68eef5435d6d0d83();
}

function private function_68eef5435d6d0d83() {
  if(!self) {
    return;
  }

  self setentityowner(undefined);
  self delete();
}

function private function_4dc8e930cb1abcbf() {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x3a>", "<dev string:x40>", &function_e26a75d03cd06ef4);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x5b>", "<dev string:x62>", &function_6d8b12ea6ce0f0ce);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x7e>", "<dev string:x84>", &function_69596b58fff2ce9c);
  devgui::function_77df7fe7dd273e10();
}

function private function_e26a75d03cd06ef4() {
  thread function_6a6bff5bae050e9(%"hash_28808f4f0ea66027");
}

function private function_6d8b12ea6ce0f0ce() {
  thread function_6a6bff5bae050e9(%"hash_1656bfeb0714dfcf");
}

function private function_69596b58fff2ce9c() {
  thread function_6a6bff5bae050e9(%"hash_3f79dca51ae0f87f");
}

function private function_6a6bff5bae050e9(var_1d7b37336ef3a1a) {
  var_c8f7ff13751aa511 = undefined;

  foreach(player in level.players) {
    if(player ishost()) {
      var_c8f7ff13751aa511 = player;
    }
  }

  playerangles = var_c8f7ff13751aa511 getplayerangles();
  var_1456a5c4a368ab40 = function_1747c4a95957448f(var_c8f7ff13751aa511.origin, playerangles);

  if(!isDefined(var_1456a5c4a368ab40)) {
    var_60bbf5b22f4f6dfd = {
      #angles: playerangles, #origin: var_c8f7ff13751aa511.origin + (250, 250, 25)
    };
  } else {
    var_60bbf5b22f4f6dfd = {
      #angles: playerangles, #origin: var_1456a5c4a368ab40
    };
  }

  switch (var_1d7b37336ef3a1a) {
    case % "hash_28808f4f0ea66027":
      function_105a1767792e9463(var_60bbf5b22f4f6dfd);
      break;
    case % "hash_1656bfeb0714dfcf":
      function_147047e908f0c6e9(var_60bbf5b22f4f6dfd);
      break;
    case % "hash_3f79dca51ae0f87f":
      function_e0ce69a54b54f60b(var_60bbf5b22f4f6dfd);
      break;
    default:
      break;
  }
}

function private function_1747c4a95957448f(targetpoint, targetangles) {
  var_d946333816aa6583 = 22;
  var_ff79c0f122a821 = 36;
  var_17816a375a70253 = 0.5;
  var_6b9ce96bbf9f9af9 = cos(60);
  var_c2d24cfa3b9e1a10 = 16;
  var_35ad3b14b95baa7b = targetpoint;
  var_20dd47a443f5a68f = level;
  var_31ebf063d0ac2c41 = namespace_f4242316def354f7::function_eba1cac9e953fe77(var_d946333816aa6583, var_ff79c0f122a821, var_17816a375a70253, var_35ad3b14b95baa7b, targetangles, var_6b9ce96bbf9f9af9, var_c2d24cfa3b9e1a10);
  var_220a51ba4d74353d = namespace_f4242316def354f7::function_92290a260dcb23b();
  namespace_f4242316def354f7::findnearbyspawnpointguaranteed(targetpoint, 600, var_31ebf063d0ac2c41, var_220a51ba4d74353d, var_20dd47a443f5a68f);
  var_20dd47a443f5a68f waittill(#"hash_5c2ff3ac36ee1341", selected_position);
  return selected_position;
}

function function_fb9c96141102c14(sparams) {
  var_aa72fc23f7515d32 = utility::getStructArray("content_struct", "variantname");
  var_685d3c2a5f3d1368 = [];
  var_ff601fd7611ceda0 = [];
  var_c99d82eb2c1a99bc = [];

  foreach(struct in var_aa72fc23f7515d32) {
    if(!isDefined(struct.content_key)) {
      continue;
    }

    switch (struct.content_key) {
      case #"hash_3d2cadbf479a0a89":
        var_685d3c2a5f3d1368[var_685d3c2a5f3d1368.size] = struct;
        break;
      case #"hash_c5c7e76930ee4fad":
        var_ff601fd7611ceda0[var_ff601fd7611ceda0.size] = struct;
        break;
      case #"hash_d13a71f954d1ee55":
        var_c99d82eb2c1a99bc[var_c99d82eb2c1a99bc.size] = struct;
        break;
      default:
        break;
    }
  }

  if(isDefined(level.var_37ee95c5464d47be)) {
    var_685d3c2a5f3d1368 = [[level.var_37ee95c5464d47be]]("power_shard", var_685d3c2a5f3d1368, &function_e0ce69a54b54f60b);
    var_ff601fd7611ceda0 = [[level.var_37ee95c5464d47be]]("power_shard", var_ff601fd7611ceda0, &function_147047e908f0c6e9);
    var_c99d82eb2c1a99bc = [[level.var_37ee95c5464d47be]]("power_shard", var_c99d82eb2c1a99bc, &function_105a1767792e9463);
  }
}

function private function_105a1767792e9463(structspawn) {
  dropbundle = getscriptbundle(%"hash_28808f4f0ea66027");
  common_item::function_a87dc047f584d2c7(dropbundle, structspawn.origin, structspawn.angles, common_item::function_ea3b3088d82fd357(dropbundle), 1);
}

function private function_147047e908f0c6e9(structspawn) {
  dropbundle = getscriptbundle(%"hash_1656bfeb0714dfcf");
  common_item::function_a87dc047f584d2c7(dropbundle, structspawn.origin, structspawn.angles, common_item::function_ea3b3088d82fd357(dropbundle), 1);
}

function private function_e0ce69a54b54f60b(structspawn) {
  dropbundle = getscriptbundle(%"hash_3f79dca51ae0f87f");
  common_item::function_a87dc047f584d2c7(dropbundle, structspawn.origin, structspawn.angles, common_item::function_ea3b3088d82fd357(dropbundle), 1);
}