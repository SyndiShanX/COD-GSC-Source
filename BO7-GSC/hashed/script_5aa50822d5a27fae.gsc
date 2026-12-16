/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5aa50822d5a27fae.gsc
**********************************************/

#using scripts\mp\zm\systems\zm_save.gsc;
#using scripts\mp\interaction.gsc;
#using scripts\mp\currency.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using scripts\mp\zm\maps\zm_sat_locust\zm_sat_locust_util.gsc;
#using scripts\mp\zm\systems\zm_vo.gsc;
#using scripts\mp\zm\maps\zm_sat_locust\zm_sat_locust_fergus.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\mp\ammomods\cryofreeze.gsc;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\ai\subclass_to_aitype_map;
#using scripts\common\callbacks;
#using scripts\common\debug;
#using scripts\common\devgui;
#using scripts\common\math;
#using scripts\common\scene;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\zm\systems\zm_powerups;

#namespace namespace_af40524476e775e4;

function private autoexec __init__system__() {
  system::register(#"locust_ee_viking_helmets", #"zm_quest", &pre_main, &post_main);
}

function private pre_main() {
  if(!getdvarint(@ "hash_427ebffc772911dd", 0) || isusingmatchrulesdata() && !getmatchrulesdata("zmData", "sideContentEnabled") || !getdvarint(@ "hash_687f619ee7ed4723", 1)) {
    return;
  }

  level.var_d7a51f7077d95b9d = {};
  zm_quest::register_quest_step(#"locust_ee_viking_helmets", #"hash_9a04796b4badfc6c", &function_7d6d613ab952c071, &function_60062348e78b78d6);
  zm_quest::register_quest_step(#"locust_ee_viking_helmets", #"hash_eabbf2a5d557394b", &function_7d6d613ab952c071, &function_60062348e78b78d6);
  zm_quest::register_quest_step(#"locust_ee_viking_helmets", #"hash_8bc86c90ba8b24e6", &function_401039ddb9f83f1, &function_83c8ab698e3c8b5e);
  zm_quest::register_quest_step(#"locust_ee_viking_helmets", #"hash_fc7784e7cbab98f0", &function_401009ddb9f7d58, &function_83c8aa698e3c892b);
  zm_quest::register_quest_step(#"locust_ee_viking_helmets", #"hash_c077c657dc228dbc", &function_401019ddb9f7f8b, &function_83c8a9698e3c86f8);
  zm_quest::register_quest_step(#"locust_ee_viking_helmets", #"hash_eabbf3a5d5573afe", &function_7d6d5e3ab952b9d8, &function_60062248e78b76a3);
  zm_quest::register_quest_step(#"locust_ee_viking_helmets", #"hash_6c7535e070b12000", &function_d83b7c9dbb71bb4c, &function_7820966986bcfeef);
  zm_quest::register_quest_step(#"locust_ee_viking_helmets", #"hash_cae50793bacd1cf2", &function_d83b7f9dbb71c1e5, &function_7820976986bd0122);
  zm_quest::register_quest_step(#"locust_ee_viking_helmets", #"hash_eabbf4a5d5573cb1", &function_7d6d5f3ab952bc0b, &function_60062148e78b7470);
  zm_quest::register_quest_step(#"locust_ee_viking_helmets", #"hash_97614a87dd1e534f", &function_e963d59dc8feaa07, &function_66f87d6979309cf4);
  zm_quest::register_quest_step(#"locust_ee_viking_helmets", #"hash_135604eccd97f7c4", &function_e963d69dc8feac3a, &function_66f880697930a38d);
  zm_quest::register_quest_step(#"locust_ee_viking_helmets", #"hash_a3fc4d1e6706df9e", &function_e963d79dc8feae6d, &function_66f87f697930a15a);
  zm_quest::register_quest_step(#"locust_ee_viking_helmets", #"hash_eabbf5a5d5573e64", &function_7d6d643ab952c70a, &function_60062848e78b83d5);
  zm_quest::register_quest_step(#"locust_ee_viking_helmets", #"hash_cc1e3c63eeebb950", &function_31f8869dfe36254a, &function_cc5da069c3749c2d);
  zm_quest::register_quest_step(#"locust_ee_viking_helmets", #"hash_2735a18ead53ba04", &function_31f8859dfe362317, &function_cc5d9d69c3749594);

  debug_init();
}

function private post_main() {
  if(!getdvarint(@ "hash_427ebffc772911dd", 0) || isusingmatchrulesdata() && !getmatchrulesdata("zmData", "sideContentEnabled") || !getdvarint(@ "hash_687f619ee7ed4723", 1)) {
    return;
  }

  if(isofflinetoolrun(31)) {
    return;
  }

  level._effect["vernon_fr_blast"] = loadfxasset("vfx_sat_levels_zm_locust_ee_snow_frost_splash");
  function_ea6f2dbd678d0eed();
  level callback::add("quest_item_used", &function_599cbcea46396590);
  level callback::add(#"player_disconnect", &function_1f1a358dd46c5feb);
  level callback::add(#"player_death", &function_1f1a358dd46c5feb);
  level callback::add(#"hash_8d9b0176c3befb4", &function_ef38fce87aeeecb0);
  scene::function_85b13b837056bc8b(&function_14ce682629ea8ba8);
  scene::function_53de0775d8452750(&function_275e0cba0fcffae);
  level callback::add(#"hash_f2c79b44bf002ece", &function_8fee08bed0cdbd0a);
  level callback::add(#"hash_95d2fe8a74e011f8", &function_c4ab2b9f58143912);
  zm_save::function_1f44a48caae2acbf();
  function_3d03bf3da3f0b656();
  utility::flag_wait("onStartGameTypeFinished");
  level thread zm_quest::start_quest(#"locust_ee_viking_helmets");
}

function private function_ea6f2dbd678d0eed() {
  var_9d1d5b76f1b2a443 = utility::getStructArray("vi_he_lo");

  foreach(loc in var_9d1d5b76f1b2a443) {
    loc.interact = utility::spawn_tag_origin(loc.origin, loc.angles);
    loc.interact show();
    loc.interact = interaction::register_interact(loc.interact, 60, &function_74493d55828a4008);
    loc.interact.tag = "0" + loc.script_noteworthy;
    namespace_e495dd30b8e3f508::function_295a36ef38f5acae(hashcat(#"hash_c32ac4093e90e6da", loc.script_noteworthy, "_collect"), loc);
  }
}

function private function_74493d55828a4008(player) {
  if(!player.var_128df18911097a9c || player.var_128df18911097a9c.tag != self.tag) {
    ref = hashcat(#"hash_976b52fe4177cc8e", self.tag, "_pickup");

    if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(ref)) {
      item = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(ref);
      item freescriptable();
      function_298ba86edbab58e4();
    }

    return;
  }

  function_298ba86edbab58e4(player);
}

function function_298ba86edbab58e4(player) {
  var_16fef05b030f508c = {
    #spawntype: #"hash_b3c6952b16ea6ed9", #spawnangles: self.angles, #spawnorigin: self.origin, #asset: hashcat(%"hash_247de291bcbb1b2", self.tag)
  };
  item = namespace_e495dd30b8e3f508::function_ad467a9e3a104c8e(var_16fef05b030f508c);
  item.var_6046ce48f6e165c2 = self;
  item setscriptablepartstate(#"fx", #"spawn");
  self setusableenabled(0);
  item function_7653c765b6c7b815();

  if(function_eec511e63621dbf3(self)) {
    if(!self.interact_hint_callback) {
      interaction::function_9dc19595e406d839(&function_f2de5dadf36acca0);
      interaction::function_316e9b54139e4683(&function_8663d8848cd3e4f5);
    }

    utility::delaycall(1, &setusableenabled, 1);
    self.helmet = item;
  } else {
    item utility::delaycall(1, &function_e203bba36cfb19d0);
  }

  ref = hashcat(#"hash_976b52fe4177cc8e", self.tag, "_pickup");

  if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(ref)) {
    namespace_e495dd30b8e3f508::function_222215ce3aef9da1(ref, item);
  } else {
    namespace_e495dd30b8e3f508::function_295a36ef38f5acae(ref, item);
  }

  if(player) {
    player function_58e4b5b8e3ef8b97();
  }
}

function private function_599cbcea46396590(params) {
  scriptable_name = params.bundle.scriptable;

  if(scriptable_name != % "zmloot_sat_locust_quest_vernon_01" && scriptable_name != % "zmloot_sat_locust_quest_vernon_02" && scriptable_name != % "zmloot_sat_locust_quest_vernon_03" && scriptable_name != % "zmloot_sat_locust_quest_vernon_04") {
    return;
  }

  namespace_e495dd30b8e3f508::function_63a23256772ea1b9(params.player);

  if(params.scriptable.var_6046ce48f6e165c2) {
    params.player function_388059f328ab68f(params.scriptable.var_6046ce48f6e165c2.tag);
    params.scriptable.var_6046ce48f6e165c2 setusableenabled(1);
    return;
  }

  params.player function_be049f87a535cb47(params.scriptable.tag);
}

function function_be049f87a535cb47(var_650c82f2e24ce0c) {
  if(self.var_128df18911097a9c) {
    function_bd7ff9fe4999395d();
  }

  switch (var_650c82f2e24ce0c) {
    case #"hash_f98495f6bce2af9a":
      function_6c77f81442c6c875();
      utility::flag_set("vernon_01_c");
      break;
    case #"hash_f98494f6bce2ae07":
      function_6c77f51442c6c1dc();
      utility::flag_set("vernon_02_b");
      break;
    case #"hash_f98493f6bce2ac74":
      function_6c77f61442c6c40f();
      utility::flag_set("vernon_03_c");
      break;
    case #"hash_f98492f6bce2aae1":
      function_6c77f31442c6bd76();
      utility::flag_set("vernon_04_b");
      break;
  }
}

function function_388059f328ab68f(var_650c82f2e24ce0c) {
  if(self.var_128df18911097a9c) {
    function_bd7ff9fe4999395d(1);
    var_6046ce48f6e165c2 = function_a246dcbfe1789959(self.var_128df18911097a9c);
    var_6046ce48f6e165c2.interact function_298ba86edbab58e4(self);
  }

  switch (var_650c82f2e24ce0c) {
    case #"hash_f98495f6bce2af9a":
      function_6c77f81442c6c875();
      break;
    case #"hash_f98494f6bce2ae07":
      function_6c77f51442c6c1dc();
      break;
    case #"hash_f98493f6bce2ac74":
      function_6c77f61442c6c40f();
      break;
    case #"hash_f98492f6bce2aae1":
      function_6c77f31442c6bd76();
      break;
  }
}

function function_bd7ff9fe4999395d(var_c7f8e8205f2e9b74 = 0) {
  var_650c82f2e24ce0c = hashcat(%"hash_247de291bcbb1b2", self.var_128df18911097a9c.tag);
  var_16fef05b030f508c = {
    #spawntype: #"hash_396d489cffb7196b", #spawningent: self, #asset: var_650c82f2e24ce0c
  };
  item = namespace_e495dd30b8e3f508::function_ad467a9e3a104c8e(var_16fef05b030f508c);
  item.tag = self.var_128df18911097a9c.tag;

  if(var_c7f8e8205f2e9b74) {
    item freescriptable();
  } else {
    ref = hashcat(#"hash_976b52fe4177cc8e", self.var_128df18911097a9c.tag, "_pickup");

    if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(ref)) {
      namespace_e495dd30b8e3f508::function_222215ce3aef9da1(ref, item);
    } else {
      namespace_e495dd30b8e3f508::function_295a36ef38f5acae(ref, item);
    }
  }

  if(item.tag == "02") {
    level callback::callback(#"hash_9e91383fd1158a63", {
      #player: self
    });
  }
}

function function_a246dcbfe1789959(helmet) {
  var_6046ce48f6e165c2 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(hashcat(#"hash_976b52fe4177cc8e", helmet.tag, "_collect"));
  return var_6046ce48f6e165c2;
}

function private function_1f1a358dd46c5feb(params) {
  if(self.var_128df18911097a9c) {
    var_6046ce48f6e165c2 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(hashcat(#"hash_976b52fe4177cc8e", self.var_128df18911097a9c.tag, "_collect"));
    var_6046ce48f6e165c2.interact function_298ba86edbab58e4();
  }
}

function private function_eec511e63621dbf3(loc) {
  if(loc.tag == "02") {
    return true;
  }

  return false;
}

function private function_14ce682629ea8ba8() {
  foreach(player in level.players) {
    if(player.var_128df18911097a9c) {
      player.var_128df18911097a9c hide();
    }
  }
}

function private function_275e0cba0fcffae() {
  foreach(player in level.players) {
    if(player.var_128df18911097a9c) {
      if(player getcamerathirdperson()) {
        player.var_128df18911097a9c showtoplayer(player);
        player.var_128df18911097a9c.third_person = 1;
        continue;
      }

      player.var_128df18911097a9c hidefromplayer(player);
      player.var_128df18911097a9c.third_person = 0;
    }
  }
}

function private function_8fee08bed0cdbd0a(params) {
  if(utility::flag("vernon_01_a")) {
    if(utility::flag("vernon_01_b")) {
      if(utility::flag("vernon_01_c")) {
        zm_quest::function_4eefe6de31f5ddab(#"locust_ee_viking_helmets", #"hash_aac59548b6ccf80e", 3);
      } else {
        zm_quest::function_4eefe6de31f5ddab(#"locust_ee_viking_helmets", #"hash_aac59548b6ccf80e", 2);
      }
    } else {
      zm_quest::function_4eefe6de31f5ddab(#"locust_ee_viking_helmets", #"hash_aac59548b6ccf80e", 1);
    }
  } else {
    zm_quest::function_4eefe6de31f5ddab(#"locust_ee_viking_helmets", #"hash_aac59548b6ccf80e", 0);

    if(level.var_d7a51f7077d95b9d.var_fbfa01e30646b637.var_1d48b68c57da2dbb) {
      zm_quest::function_4eefe6de31f5ddab(#"locust_ee_viking_helmets", #"hash_9deb637a5c80c4f0", level.var_d7a51f7077d95b9d.var_fbfa01e30646b637.var_1d48b68c57da2dbb);
    }

    if(level.var_d7a51f7077d95b9d.var_fbfa01e30646b637.var_8d4eb68c603f980e) {
      zm_quest::function_4eefe6de31f5ddab(#"locust_ee_viking_helmets", #"hash_4ef107b278c2e594", level.var_d7a51f7077d95b9d.var_fbfa01e30646b637.var_8d4eb68c603f980e);
    }
  }

  if(utility::flag("vernon_03_a")) {
    if(utility::flag("vernon_03_b")) {
      if(utility::flag("vernon_03_c")) {
        zm_quest::function_4eefe6de31f5ddab(#"locust_ee_viking_helmets", #"hash_307a9529c70b3ad4", 3);
      } else {
        zm_quest::function_4eefe6de31f5ddab(#"locust_ee_viking_helmets", #"hash_307a9529c70b3ad4", 2);
      }
    } else {
      zm_quest::function_4eefe6de31f5ddab(#"locust_ee_viking_helmets", #"hash_307a9529c70b3ad4", 1);
    }
  }

  if(utility::flag("vernon_04_a")) {
    if(utility::flag("vernon_04_b")) {
      zm_quest::function_4eefe6de31f5ddab(#"locust_ee_viking_helmets", #"hash_beb4f2d653b1a301", 2);
    } else {
      zm_quest::function_4eefe6de31f5ddab(#"locust_ee_viking_helmets", #"hash_beb4f2d653b1a301", 1);
    }

    return;
  }

  if(level.var_d7a51f7077d95b9d.var_fbf9fce30646ab38.var_d4dc09a343435f16) {
    zm_quest::function_4eefe6de31f5ddab(#"locust_ee_viking_helmets", #"hash_e2a81b309f8c6321", level.var_d7a51f7077d95b9d.var_fbf9fce30646ab38.var_d4dc09a343435f16);
  }

  if(level.var_d7a51f7077d95b9d.var_fbf9fce30646ab38.var_8896a97e58f6b846) {
    zm_quest::function_4eefe6de31f5ddab(#"locust_ee_viking_helmets", #"hash_6f02b5a1cc12a835", level.var_d7a51f7077d95b9d.var_fbf9fce30646ab38.var_8896a97e58f6b846);
  }
}

function private function_3d03bf3da3f0b656() {
  if(!zm_save::function_1dda3554974a999e()) {
    return;
  }

  var_efba4b4bd759c94 = zm_quest::function_73720cdf21c3cfd7(#"locust_ee_viking_helmets", #"hash_aac59548b6ccf80e");

  if(var_efba4b4bd759c94 > 0) {
    var_8cc9bea2b933ea92 = [#"hash_8bc86c90ba8b24e6", #"hash_fc7784e7cbab98f0", #"hash_c077c657dc228dbc"];

    for(i = 0; i < var_efba4b4bd759c94; i++) {
      step = var_8cc9bea2b933ea92[i];

      if(!zm_quest::function_81d3aa805b848ed8(#"locust_ee_viking_helmets", step)) {
        step = zm_quest::function_878e500f7d327f32(#"locust_ee_viking_helmets", step);
        zm_quest::function_e65609834444650c(step, 1);
      }
    }
  }

  var_b9bfc898a94dab46 = zm_quest::function_73720cdf21c3cfd7(#"locust_ee_viking_helmets", #"hash_307a9529c70b3ad4");

  if(var_b9bfc898a94dab46 > 0) {
    var_28adf40c17ba98b4 = [#"hash_97614a87dd1e534f", #"hash_135604eccd97f7c4", #"hash_a3fc4d1e6706df9e"];

    for(i = 0; i < var_b9bfc898a94dab46; i++) {
      step = var_28adf40c17ba98b4[i];

      if(!zm_quest::function_81d3aa805b848ed8(#"locust_ee_viking_helmets", step)) {
        step = zm_quest::function_878e500f7d327f32(#"locust_ee_viking_helmets", step);
        zm_quest::function_e65609834444650c(step, 1);
      }
    }
  }

  var_e259d8ba334c69eb = zm_quest::function_73720cdf21c3cfd7(#"locust_ee_viking_helmets", #"hash_beb4f2d653b1a301");

  if(var_e259d8ba334c69eb > 0) {
    var_4ec09878e99c1cf = [#"hash_cc1e3c63eeebb950", #"hash_2735a18ead53ba04"];

    for(i = 0; i < var_e259d8ba334c69eb; i++) {
      step = var_4ec09878e99c1cf[i];

      if(!zm_quest::function_81d3aa805b848ed8(#"locust_ee_viking_helmets", step)) {
        step = zm_quest::function_878e500f7d327f32(#"locust_ee_viking_helmets", step);
        zm_quest::function_e65609834444650c(step, 1);
      }
    }
  }
}

function private function_7d6d603ab952be3e(skipped, var_e4988207ae5366a6) {
  if(skipped || var_e4988207ae5366a6) {
    return;
  }
}

function private function_60062448e78b7b09(skipped, var_e4988207ae5366a6) {
  if(skipped || var_e4988207ae5366a6) {}
}

function private function_7d6d613ab952c071(skipped, var_e4988207ae5366a6) {
  if(skipped || var_e4988207ae5366a6) {
    return;
  }
}

function private function_60062348e78b78d6(skipped, var_e4988207ae5366a6) {
  if(skipped || var_e4988207ae5366a6) {
    utility::flag_set("vernon_01");
  }
}

function private function_6c77f81442c6c875() {
  function_58e4b5b8e3ef8b97();
  self.var_e38a51443e8fe60d = {
    #var_9800444961e2dff6: getdvarint(@ "hash_6aa32a9c67d36036", 80), #var_b715f87dfd5f250a: getdvarint(@ "hash_a1422ab7729db00a", 10), #var_6d2623f6214ace88: getdvarint(@ "hash_eda1a8cb419831e8", 10)
  };
  function_a661a390299f518b("01");

  if(!level.var_d7a51f7077d95b9d.var_85e2461d7a5882e2) {
    level.var_d7a51f7077d95b9d.var_85e2461d7a5882e2 = 1;
    thread zm_vo::function_8c1a12974bd11f01(#"hash_7c3368f78e5cb173");
  }
}

function private function_a661a390299f518b(var_d349f2494acd692c) {
  switch (var_d349f2494acd692c) {
    case #"hash_f98495f6bce2af9a":
      var_333505497a2b5a65 = "sat_zm_locust_helmet_painted_blue_01::sat_zm_locust_helmet_01_wearable";
      break;
    case #"hash_f98494f6bce2ae07":
      var_333505497a2b5a65 = "sat_zm_locust_helmet_01_wearable";
      break;
    case #"hash_f98493f6bce2ac74":
      var_333505497a2b5a65 = "sat_zm_locust_helmet_painted_yellow_01::sat_zm_locust_helmet_01_wearable";
      break;
    case #"hash_f98492f6bce2aae1":
      var_333505497a2b5a65 = "sat_zm_locust_helmet_painted_white_01::sat_zm_locust_helmet_01_wearable";
      break;
  }

  hat = utility::spawn_model(var_333505497a2b5a65);
  hat notsolid();
  hat linkTo(self, "j_head", (5, 0, 0), (180, 90, 90));
  hat function_7207895b28c71c79(1);
  hat.tag = var_d349f2494acd692c;
  self.var_128df18911097a9c = hat;

  if(self getcamerathirdperson()) {
    self.var_128df18911097a9c showtoplayer(self);
    self.var_128df18911097a9c.third_person = 1;
  } else {
    self.var_128df18911097a9c hidefromplayer(self);
    self.var_128df18911097a9c.third_person = 0;
  }

  thread function_2138597b31f236d3();
  callback::add(#"hash_2fc46531ebe36dde", &function_6f686ddc794ab259);
  callback::add(#"hash_7f9d491bb0ff6a88", &function_20abf99c5530f001);

  if(level.var_d7a51f7077d95b9d.var_5d49aa0407e613d2) {
    hat showtoplayer(self);
  }
}

function private function_2138597b31f236d3() {
  self notify(#"hash_32f41d10530d955a");
  self endon(#"hash_32f41d10530d955a");
  level endon(#"game_ended");
  self endon(#"disconnect", #"hash_984ba4f9111ecf73");

  while(true) {
    self waittill(#"toggle_third_person");

    if(self.var_f3255c562efdd19.active) {
      continue;
    }

    if(self.var_128df18911097a9c.third_person) {
      self.var_128df18911097a9c.third_person = 0;
      wait 0.5;
      self.var_128df18911097a9c hidefromplayer(self);
      continue;
    }

    if(self.var_f3255c562efdd19.var_759bf5ac564b7ae2) {
      self.var_f3255c562efdd19.var_759bf5ac564b7ae2 = 0;
      continue;
    }

    self.var_128df18911097a9c showtoplayer(self);
    self.var_128df18911097a9c.third_person = 1;
  }
}

function private function_58e4b5b8e3ef8b97() {
  self notify(#"hash_984ba4f9111ecf73");
  self.var_e38a51443e8fe60d = undefined;
  self.var_3144e59dcfe3d281 = undefined;
  self.var_a0d8a447e26145f9 = undefined;
  utility::ent_flag_clear("blizzard_immune");
  level callback::callback(#"hash_9e91383fd1158a63", {
    #player: self
  });
  callback::remove(#"hash_2fc46531ebe36dde", &function_6f686ddc794ab259);
  callback::remove(#"hash_7f9d491bb0ff6a88", &function_20abf99c5530f001);

  if(self.var_128df18911097a9c) {
    self.var_128df18911097a9c delete();
    self.var_128df18911097a9c = undefined;
  }
}

function private function_401039ddb9f83f1(skipped, var_e4988207ae5366a6) {
  var_67e341915a18fc22 = 0;

  if(zm_save::function_1dda3554974a999e()) {
    var_67e341915a18fc22 = 1;
    squad_size = 1;
  } else {
    utility::flag_wait("begin_round_logic");
    squad_size = level.players.size;
  }

  var_31ca24dc6a1c7a99 = math::lerp_fraction(1, 4, squad_size);
  var_339027190b10a79 = int(clamp(math::lerp(10, 20, var_31ca24dc6a1c7a99), 10, 20));
  var_d2ce12f1554a6d3c = int(clamp(math::lerp(4, 8, var_31ca24dc6a1c7a99), 4, 8));

  switch (squad_size) {
    case 1:
      var_339027190b10a79 = getdvarint(@ "hash_2967fc1cae8f9547", var_339027190b10a79);
      var_d2ce12f1554a6d3c = getdvarint(@ "hash_d3c529ed1f45240", var_d2ce12f1554a6d3c);
      break;
    case 2:
      var_339027190b10a79 = getdvarint(@ "hash_ddcf6bcf254b7130", var_339027190b10a79);
      var_d2ce12f1554a6d3c = getdvarint(@ "hash_82b432c228222431", var_d2ce12f1554a6d3c);
      break;
    case 3:
      var_339027190b10a79 = getdvarint(@ "hash_66679f9b005d54e4", var_339027190b10a79);
      var_d2ce12f1554a6d3c = getdvarint(@ "hash_6b01d261dc0a3ee7", var_d2ce12f1554a6d3c);
      break;
    case 4:
      var_339027190b10a79 = getdvarint(@ "hash_ab3e2715c4442a0b", var_339027190b10a79);
      var_d2ce12f1554a6d3c = getdvarint(@ "hash_ac327f7e4f1d880", var_d2ce12f1554a6d3c);
      break;
  }

  var_1d48b68c57da2dbb = (var_67e341915a18fc22 ? zm_quest::function_73720cdf21c3cfd7(#"locust_ee_viking_helmets", #"hash_9deb637a5c80c4f0") : 0) ?? 0;
  var_8d4eb68c603f980e = (var_67e341915a18fc22 ? zm_quest::function_73720cdf21c3cfd7(#"locust_ee_viking_helmets", #"hash_4ef107b278c2e594") : 0) ?? 0;
  level.var_d7a51f7077d95b9d.var_fbfa01e30646b637 = {
    #var_b4f76f78927e20a3: getdvarint(@ "hash_eea98fa1bfe7a5ab", var_d2ce12f1554a6d3c), #var_8d4eb68c603f980e: var_8d4eb68c603f980e, #var_39dc340afdcdc0d6: getdvarint(@ "hash_d6d798a898b8a544", var_339027190b10a79), #var_1d48b68c57da2dbb: var_1d48b68c57da2dbb
  };

  if(skipped || var_e4988207ae5366a6) {
    return;
  }

  level callback::add("fergus_general_catch_success", &function_1decc4dc1f55b836);
  level callback::add(#"hash_4063b53825f36952", &function_f63cacc2570b0126);
  utility::flag_wait("vernon_01_a");
}

function private function_83c8ab698e3c8b5e(skipped, var_e4988207ae5366a6) {
  if(skipped || var_e4988207ae5366a6) {
    utility::flag_set("vernon_01_a");
  }

  level callback::remove("fergus_general_catch_success", &function_1decc4dc1f55b836);
  level callback::remove(#"hash_4063b53825f36952", &function_f63cacc2570b0126);
}

function private function_1decc4dc1f55b836(params) {
  if(params.var_d95193c0a1bf4b84) {
    if(!isDefined(level.var_d7a51f7077d95b9d.var_fbfa01e30646b637.var_1d48b68c57da2dbb)) {
      level.var_d7a51f7077d95b9d.var_fbfa01e30646b637.var_1d48b68c57da2dbb = 0;
    }

    level.var_d7a51f7077d95b9d.var_fbfa01e30646b637.var_1d48b68c57da2dbb++;
  }

  function_a60894f334b1ee98();
}

function private function_f63cacc2570b0126(params) {
  if(params.zombie) {
    if(!isDefined(level.var_d7a51f7077d95b9d.var_fbfa01e30646b637.var_8d4eb68c603f980e)) {
      level.var_d7a51f7077d95b9d.var_fbfa01e30646b637.var_8d4eb68c603f980e = 0;
    }

    level.var_d7a51f7077d95b9d.var_fbfa01e30646b637.var_8d4eb68c603f980e++;
  }

  function_a60894f334b1ee98();
}

function private function_a60894f334b1ee98() {
  var_c03e99c283886738 = level.var_d7a51f7077d95b9d.var_fbfa01e30646b637.var_1d48b68c57da2dbb >= level.var_d7a51f7077d95b9d.var_fbfa01e30646b637.var_39dc340afdcdc0d6;
  var_51fc013e1dabd9e5 = level.var_d7a51f7077d95b9d.var_fbfa01e30646b637.var_8d4eb68c603f980e >= level.var_d7a51f7077d95b9d.var_fbfa01e30646b637.var_b4f76f78927e20a3;

  if(!var_c03e99c283886738 || !var_51fc013e1dabd9e5) {
    return;
  }

  utility::flag_set("vernon_01_a");
}

function private function_401009ddb9f7d58(skipped, var_e4988207ae5366a6) {
  if(skipped || var_e4988207ae5366a6) {
    return;
  }

  level callback::add("fergus_override_catch_item", &function_c15d2fc11ea5303);
  var_a6035bc832398943 = [];

  foreach(var_12d72740175e8cac in level.var_6eb19557a84e3314.var_b50675db2b05c5b4) {
    if(!var_12d72740175e8cac.var_cccf2c6d9841b04b) {
      var_12d72740175e8cac.var_cccf2c6d9841b04b = 1;
      var_a6035bc832398943[var_a6035bc832398943.size] = var_12d72740175e8cac;
    }
  }

  level.var_d7a51f7077d95b9d.var_fbfa01e30646b637.var_469a6ec42adce65 = var_a6035bc832398943;
  utility::flag_wait("vernon_01_b");
}

function private function_83c8aa698e3c892b(skipped, var_e4988207ae5366a6) {
  if(skipped || var_e4988207ae5366a6) {
    utility::flag_set("vernon_01_b");

    if(!namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_87fd9e622d15136e")) {
      var_6046ce48f6e165c2 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_e1ad32fff828300c");
      var_6046ce48f6e165c2.interact function_298ba86edbab58e4();
    }
  }

  level callback::remove("fergus_override_catch_item", &function_c15d2fc11ea5303);
}

function private function_c15d2fc11ea5303(params) {
  level thread function_3aa467151ade576a(params);

  foreach(var_12d72740175e8cac in level.var_d7a51f7077d95b9d.var_fbfa01e30646b637.var_469a6ec42adce65) {
    var_12d72740175e8cac.var_cccf2c6d9841b04b = 0;
  }

  level.var_d7a51f7077d95b9d.var_fbfa01e30646b637.var_469a6ec42adce65 = undefined;
  return true;
}

function private function_3aa467151ade576a(params) {
  boot = params.var_754976b2e08d514f namespace_e80b62c27f88cd32::function_2cedc06898c83328();
  var_30085f70fc117162 = {
    #angles: (0, 0, 0), #origin: boot.origin
  };
  ai_type = subclass_to_aitype_map::function_427ae77ce1056e01("zombie_base", ["stam_zm_sat_locust_olaf"]);
  params = {
    #var_30085f70fc117162: var_30085f70fc117162, #var_17701b6cda5a0d3a: ai_type
  };
  zm = namespace_e495dd30b8e3f508::function_16c90682b43cace7(params);

  if(!zm) {
    var_a6035bc832398943 = [];

    foreach(var_12d72740175e8cac in level.var_6eb19557a84e3314.var_b50675db2b05c5b4) {
      if(!var_12d72740175e8cac.var_cccf2c6d9841b04b) {
        var_12d72740175e8cac.var_cccf2c6d9841b04b = 1;
        var_a6035bc832398943[var_a6035bc832398943.size] = var_12d72740175e8cac;
      }
    }

    level.var_d7a51f7077d95b9d.var_fbfa01e30646b637.var_469a6ec42adce65 = var_a6035bc832398943;
    return 0;
  }

  hat = utility::spawn_model("sat_zm_locust_helmet_painted_blue_01::sat_zm_locust_helmet_01_wearable");
  hat notsolid();
  hat linkTo(zm, "j_head", (3, -1, 0), (180, 90, 90));
  hat function_7207895b28c71c79(1);
  zm.var_128df18911097a9c = hat;
  zm zombie_utils::function_dfae6a5bd222c586(&function_9338dec97eef5171);
  zm callback::add("on_zombie_ai_killed", &function_3d25347c885d7697);
}

function private function_9338dec97eef5171(params) {
  if(!isDefined(params.eattacker) || !isDefined(self)) {
    return 0;
  }

  if(self.var_128df18911097a9c && params.biscritical) {
    if(!namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_87fd9e622d15136e")) {
      var_16fef05b030f508c = {
        #spawntype: #"hash_c604389cbd8cab64", #fromangles: self.var_128df18911097a9c.angles, #fromorigin: self.var_128df18911097a9c.origin, #asset: % "zmloot_sat_locust_quest_vernon_01"};
      function_fb5401aec4ce336(var_16fef05b030f508c);
    }

    self.var_128df18911097a9c delete();
    self.var_128df18911097a9c = undefined;
    callback::remove("on_zombie_ai_killed", &function_3d25347c885d7697);
    return 0;
  }

  return params.idamage;
}

function private function_3d25347c885d7697(params) {
  if(self.var_128df18911097a9c) {
    self.var_128df18911097a9c delete();
    self.var_128df18911097a9c = undefined;
  }

  if(!namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_87fd9e622d15136e")) {
    var_16fef05b030f508c = {
      #spawntype: #"hash_396d489cffb7196b", #spawningent: self, #asset: % "zmloot_sat_locust_quest_vernon_01"};
    function_fb5401aec4ce336(var_16fef05b030f508c);
  }
}

function private function_fb5401aec4ce336(var_16fef05b030f508c) {
  item = namespace_e495dd30b8e3f508::function_ad467a9e3a104c8e(var_16fef05b030f508c);
  item.tag = "01";
  ref = #"hash_87fd9e622d15136e";

  if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(ref)) {
    namespace_e495dd30b8e3f508::function_222215ce3aef9da1(ref, item);
  } else {
    namespace_e495dd30b8e3f508::function_295a36ef38f5acae(ref, item);
  }

  utility::flag_set("vernon_01_b");
}

function private function_401019ddb9f7f8b(skipped, var_e4988207ae5366a6) {
  if(skipped || var_e4988207ae5366a6) {
    return;
  }

  utility::flag_wait("vernon_01_c");
}

function private function_83c8a9698e3c86f8(skipped, var_e4988207ae5366a6) {
  if(skipped || var_e4988207ae5366a6) {
    utility::flag_set("vernon_01_c");

    if(!namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_87fd9e622d15136e")) {
      var_6046ce48f6e165c2 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_e1ad32fff828300c");
      var_6046ce48f6e165c2.interact function_298ba86edbab58e4();
    }
  }
}

function private function_7d6d5e3ab952b9d8(skipped, var_e4988207ae5366a6) {
  if(skipped || var_e4988207ae5366a6) {
    return;
  }
}

function private function_60062248e78b76a3(skipped, var_e4988207ae5366a6) {
  if(skipped || var_e4988207ae5366a6) {
    utility::flag_set("vernon_02");
  }
}

function private function_6c77f51442c6c1dc() {
  function_58e4b5b8e3ef8b97();
  level callback::callback(#"hash_cce1f9ca7f216f81", {
    #player: self
  });
  function_a661a390299f518b("02");
}

function private function_87b11063ffa335fe(params) {
  if(params.player.var_128df18911097a9c) {
    params.player.var_128df18911097a9c hide();
  }
}

function private function_7a7785e338b24536(params) {
  if(params.player.var_128df18911097a9c) {
    params.player.var_128df18911097a9c show();

    if(!level.var_d7a51f7077d95b9d.var_5d49aa0407e613d2 && !params.player.var_128df18911097a9c.third_person) {
      params.player.var_128df18911097a9c hidefromplayer(params.player);
      params.player.var_f3255c562efdd19.var_759bf5ac564b7ae2 = 1;
    }
  }
}

function private function_8f197bb5b476bc66(params) {
  level thread function_67ed15677d49f127();
  params.player function_58e4b5b8e3ef8b97();
}

function private function_67ed15677d49f127() {
  level endon(#"game_ended");

  if(level.var_d7a51f7077d95b9d.var_fbfa02e30646b86a.var_e755a86d7a5be09a) {
    if(zm_utility::get_round_number() < 100) {
      var_91483095d3de551f = level.var_d7a51f7077d95b9d.var_fbfa02e30646b86a.var_57babbaeec3acb1;
    } else {
      var_91483095d3de551f = level.var_d7a51f7077d95b9d.var_fbfa02e30646b86a.var_aa565faacb77bc44;
    }

    if(level.var_6781718da4f78d1c.state === 2) {
      var_91483095d3de551f++;
    }

    for(i = var_91483095d3de551f; i > 0; i--) {
      level waittill(#"on_round_start");
    }
  }

  var_6046ce48f6e165c2 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_eb0541e10831f891");
  var_6046ce48f6e165c2.interact function_298ba86edbab58e4();
}

function private function_f2de5dadf36acca0(player) {
  if(!player currency::attempt_purchase("essence", function_b1c2aff21dc45b69(), 1)) {
    iprintlnbold("<dev string:x24>");

    return;
  }

  if(self.helmet) {
    namespace_e495dd30b8e3f508::function_63a23256772ea1b9(player);
    player function_388059f328ab68f(self.tag);
    self setusableenabled(1);
    self.helmet freescriptable();
    interaction::function_316e9b54139e4683();
    interaction::function_9dc19595e406d839(&function_74493d55828a4008);
  }
}

function private function_8663d8848cd3e4f5(interact, player) {
  if(isDefined(player) && player.interactions_disabled || interact.var_94d1ab5da995e573) {
    return {
      #string: &"", #type: "HINT_NOICON"};
  }

  hintstring_obj = {
    #interactable: 1, #aux_text: "", #var_d3e5c3e8160e26e1: function_b1c2aff21dc45b69(), #var_776a268784e089af: &"shared_hintstrings/cost_essence", #icon: "sat_ui_icon_zm_ping_vernon", #buttoncallout: &"shared_hintstrings/hint_buy", #description: &"zm_sat_locust/item_vernon_desc_02", #title: &"zm_sat_locust/item_vernon_title_02", #type: "HINT_BUTTON"};

  if(!player currency::function_a1686337d9f29f1f("essence", function_b1c2aff21dc45b69())) {
    hintstring_obj.aux_text = &"shared_hintstrings/not_enough_essence";
    hintstring_obj.interactable = 0;
  }

  return hintstring_obj;
}

function private function_b1c2aff21dc45b69() {
  return getdvarint(@ "hash_7904eea01ce891d0", 8000);
}

function private function_d83b7c9dbb71bb4c(skipped, var_e4988207ae5366a6) {
  level.var_d7a51f7077d95b9d.var_fbfa02e30646b86a = {
    #var_aa565faacb77bc44: getdvarint(@ "hash_c437e783bf3efa79", 2), #var_57babbaeec3acb1: getdvarint(@ "hash_ec9ed2ec0ef2514a", 1), #var_e755a86d7a5be09a: getdvarint(@ "hash_133375defb2e93c6", 1)
  };

  if(skipped || var_e4988207ae5366a6) {
    return;
  }

  utility::flag_wait("vernon_02_a");
}

function private function_7820966986bcfeef(skipped, var_e4988207ae5366a6) {
  if(skipped || var_e4988207ae5366a6) {
    utility::flag_set("vernon_02_a");
  }
}

function private function_c4ab2b9f58143912(params) {
  ref = #"hash_e88028b491abfd45";

  if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(ref)) {
    return true;
  }

  var_16fef05b030f508c = {
    #spawntype: #"hash_b3c6952b16ea6ed9", #spawnangles: params.angles, #spawnorigin: params.origin, #asset: % "zmloot_sat_locust_quest_vernon_02"};
  helmet = namespace_e495dd30b8e3f508::function_ad467a9e3a104c8e(var_16fef05b030f508c);

  if(!helmet) {
    return false;
  }

  helmet.tag = "02";

  if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(ref)) {
    namespace_e495dd30b8e3f508::function_222215ce3aef9da1(ref, helmet);
  } else {
    namespace_e495dd30b8e3f508::function_295a36ef38f5acae(ref, helmet);
  }

  helmet setscriptablepartstate(#"fx", #"spawn");
  utility::flag_set("vernon_02_a");
  return true;
}

function private function_d83b7f9dbb71c1e5(skipped, var_e4988207ae5366a6) {
  if(skipped || var_e4988207ae5366a6) {
    return;
  }

  utility::flag_wait("vernon_02_b");
}

function private function_7820976986bd0122(skipped, var_e4988207ae5366a6) {
  if(skipped || var_e4988207ae5366a6) {
    utility::flag_set("vernon_02_b");
    utility::flag_set("ee_wr_step_01");
    utility::flag_set("ee_wr_step_02");

    if(!namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_e88028b491abfd45")) {
      var_6046ce48f6e165c2 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_eb0541e10831f891");
      var_6046ce48f6e165c2.interact function_298ba86edbab58e4();
    }
  }

  level callback::add(#"hash_1775b5a01b4f4346", &function_87b11063ffa335fe);
  level callback::add(#"hash_4860b292b1e63c3e", &function_7a7785e338b24536);
  level callback::add(#"hash_47ee442f8d4a2047", &function_8f197bb5b476bc66);
}

function private function_7d6d5f3ab952bc0b(skipped, var_e4988207ae5366a6) {
  if(skipped || var_e4988207ae5366a6) {
    return;
  }
}

function private function_60062148e78b7470(skipped, var_e4988207ae5366a6) {
  if(skipped || var_e4988207ae5366a6) {
    utility::flag_set("vernon_03");
  }
}

function private function_6c77f61442c6c40f() {
  function_58e4b5b8e3ef8b97();
  function_a661a390299f518b("03");

  if(!level.var_d7a51f7077d95b9d.var_3e13120ced3f8600) {
    level.var_d7a51f7077d95b9d.var_3e13120ced3f8600 = 1;

    if(!zm_vo::function_630da3147425980f()) {
      utility::delaythread(1, &zm_vo::function_8c1a12974bd11f01, #"hash_fb5d46aba1c8ff8");
    }
  }
}

function private function_86034bc844c71641(params) {
  player = params.eattacker;

  if(!isPlayer(player) || player.var_128df18911097a9c.tag != "03" || player.var_a0d8a447e26145f9) {
    return false;
  }

  if(utility::percent_chance(level.var_d7a51f7077d95b9d.var_fbfa03e30646ba9d.var_7825252b68f99ad7)) {
    player thread function_3db0263fd9f5c8fa();

    iprintlnbold("<dev string:x37>");

    player playsoundtoplayer("evt_ee_viking_helmet_lucky_feedback", player, player);
    return true;
  }

  return false;
}

function private function_3db0263fd9f5c8fa() {
  self endon(#"disconnect");
  self endon(#"hash_984ba4f9111ecf73");
  self.var_a0d8a447e26145f9 = 1;

  if(level.var_d7a51f7077d95b9d.var_fbfa03e30646ba9d.var_8be67cccd423a69a > 0) {
    wait level.var_d7a51f7077d95b9d.var_fbfa03e30646ba9d.var_8be67cccd423a69a;
  }

  self.var_a0d8a447e26145f9 = undefined;
}

function private function_e963d59dc8feaa07(skipped, var_e4988207ae5366a6) {
  level.var_d7a51f7077d95b9d.var_fbfa03e30646ba9d = {
    #var_8be67cccd423a69a: getdvarint(@ "hash_c7b357d8bfa72978", 20), #var_7825252b68f99ad7: getdvarint(@ "hash_b90e83ee461a994d", 3), #var_21c4e52c41bea440: getdvarint(@ "hash_3908e3fa0ef3dfa3", 9)
  };

  if(skipped || var_e4988207ae5366a6) {
    return;
  }

  level callback::add(#"hash_97272c456c65bf4a", &function_1ba08fbd74825fa2);
  utility::flag_wait("vernon_03_a");
}

function private function_66f87d6979309cf4(skipped, var_e4988207ae5366a6) {
  if(skipped || var_e4988207ae5366a6) {
    utility::flag_set("vernon_03_a");
  }

  level callback::remove(#"hash_97272c456c65bf4a", &function_1ba08fbd74825fa2);
}

function private function_1ba08fbd74825fa2(params) {
  if(params.var_12aa272de5631c9a >= level.var_d7a51f7077d95b9d.var_fbfa03e30646ba9d.var_21c4e52c41bea440) {
    utility::flag_set("vernon_03_a");
  }
}

function private function_e963d69dc8feac3a(skipped, var_e4988207ae5366a6) {
  if(skipped || var_e4988207ae5366a6) {
    return;
  }

  level callback::add(#"hash_4fcf8b30a92d6571", &function_ebff6c6fc9ad42a8);
  utility::flag_wait("vernon_03_b");
}

function private function_66f880697930a38d(skipped, var_e4988207ae5366a6) {
  if(skipped || var_e4988207ae5366a6) {
    utility::flag_set("vernon_03_b");

    if(!namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_5df18773e7839070")) {
      var_6046ce48f6e165c2 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_c3d6aabfadb5e59e");
      var_6046ce48f6e165c2.interact function_298ba86edbab58e4();
    }
  }
}

function private function_ebff6c6fc9ad42a8(params) {
  ref = #"hash_5df18773e7839070";

  if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(ref)) {
    return true;
  }

  var_16fef05b030f508c = {
    #spawntype: #"hash_b3c6952b16ea6ed9", #spawnangles: params.spawn_pos.angles, #spawnorigin: params.spawn_pos.origin, #asset: % "zmloot_sat_locust_quest_vernon_03"};
  item = namespace_e495dd30b8e3f508::function_ad467a9e3a104c8e(var_16fef05b030f508c);
  item.tag = "03";

  if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(ref)) {
    namespace_e495dd30b8e3f508::function_222215ce3aef9da1(ref, item);
  } else {
    namespace_e495dd30b8e3f508::function_295a36ef38f5acae(ref, item);
  }

  utility::flag_set("vernon_03_b");
  return isDefined(item);
}

function private function_e963d79dc8feae6d(skipped, var_e4988207ae5366a6) {
  if(skipped || var_e4988207ae5366a6) {
    return;
  }

  utility::flag_wait("vernon_03_c");
}

function private function_66f87f697930a15a(skipped, var_e4988207ae5366a6) {
  if(skipped || var_e4988207ae5366a6) {
    utility::flag_set("vernon_03_c");
  }

  level callback::remove(#"hash_4fcf8b30a92d6571", &function_ebff6c6fc9ad42a8);
  zm_powerups::function_fb99058524336897(&function_86034bc844c71641);
}

function private function_7d6d643ab952c70a(skipped, var_e4988207ae5366a6) {
  if(skipped || var_e4988207ae5366a6) {
    return;
  }
}

function private function_60062848e78b83d5(skipped, var_e4988207ae5366a6) {
  if(skipped || var_e4988207ae5366a6) {
    utility::flag_set("vernon_04");
  }
}

function private function_6c77f31442c6bd76() {
  function_58e4b5b8e3ef8b97();
  utility::ent_flag_set("blizzard_immune");
  self.var_3144e59dcfe3d281 = {
    #var_44968445f2ed591f: 0
  };
  function_a661a390299f518b("04");
  thread function_728618c2754c5488();

  if(!isDefined(level.var_f3f3b4d926db02c7) || !arraycontains(level.var_f3f3b4d926db02c7, &function_6a05f5dd16eb522d)) {
    level zombie_utils::function_dfae6a5bd222c586(&function_6a05f5dd16eb522d);
  }

  if(!level.var_d7a51f7077d95b9d.var_b6460839f51a412b) {
    level.var_d7a51f7077d95b9d.var_b6460839f51a412b = 1;
    utility::delaythread(1, &zm_vo::function_8c1a12974bd11f01, #"hash_f9448c6df38380d");
  }
}

function private function_728618c2754c5488() {
  self notify(#"hash_93aa463b077bf969");
  self endon(#"hash_93aa463b077bf969");
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"hash_984ba4f9111ecf73");

  while(true) {
    if(self issprintsliding() && !self.var_3144e59dcfe3d281.var_44968445f2ed591f) {
      function_4f9fd70e7c2e5204();
      thread function_f110c068d30c81a8();
    }

    waitframe();
  }
}

function private function_f110c068d30c81a8() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"hash_984ba4f9111ecf73");
  self.var_3144e59dcfe3d281.var_44968445f2ed591f = 1;
  wait 5;

  if(self issprintsliding()) {
    while(self issprintsliding()) {
      waitframe();
    }
  }

  self.var_3144e59dcfe3d281.var_44968445f2ed591f = 0;
}

function function_4f9fd70e7c2e5204() {
  var_ef4f5ee03ea83a42 = self getvelocity();
  var_ef4f5ee03ea83a42 = vectorNormalize(var_ef4f5ee03ea83a42);
  blast_radius = getdvarint(@ "hash_4b9df4104b212bf6", 150);
  var_a80a0ed1a508bca = getdvarint(@ "hash_8ae12c65c5be47d", 150);
  v_origin = self gettagorigin("j_ankle_ri") + var_ef4f5ee03ea83a42 * var_a80a0ed1a508bca + (0, 0, 20);

  debug::sphere(v_origin, 5, (0, 1, 0), 2);
  debug::sphere(v_origin, blast_radius, (1, 1, 1), 2);

  playFX(utility::getfx("vernon_fr_blast"), v_origin, undefined, anglestoup(self.angles));
  self playSound("evt_ee_viking_helmet_frost_blast", undefined, self);
  a_ai = getaiarrayinradius(v_origin, blast_radius);
  var_6f5c0bece5deb66e = [];

  foreach(ai in a_ai) {
    if(ai.team == self.team || ai.team == "neutral") {
      continue;
    }

    var_6f5c0bece5deb66e[var_6f5c0bece5deb66e.size] = ai;
  }

  for(i = 0; i < var_6f5c0bece5deb66e.size; i++) {
    var_4ce3921a39b02032 = var_6f5c0bece5deb66e[i];

    if(!isalive(var_4ce3921a39b02032)) {
      continue;
    }

    if(var_4ce3921a39b02032 utility::ent_flag("cryofreeze_active") || var_4ce3921a39b02032 utility::ent_flag("frost_blast_active")) {
      continue;
    }

    var_4ce3921a39b02032 cryofreeze::function_78dcfeb8fef113fb(undefined, self, undefined, undefined, var_4ce3921a39b02032.origin, undefined, undefined, undefined, undefined, undefined);
  }
}

function private function_6a05f5dd16eb522d(params) {
  if(!isPlayer(params.eattacker)) {
    return params.idamage;
  }

  if(params.eattacker.var_128df18911097a9c.tag != "04") {
    return params.idamage;
  }

  if(!utility::isbulletdamage(params.smeansofdeath)) {
    return params.idamage;
  }

  multiplier = function_ab750be10475d8fe(params);

  if(!multiplier) {
    return params.idamage;
  }

  return function_b25817cae82671d3(params.idamage * multiplier);
}

function private function_ab750be10475d8fe(params) {
  if(!isDefined(self.subclass)) {
    return;
  }

  switch (self.subclass) {
    case #"hash_554bba6a6908c6dc":
    case #"hash_7e79cb73082c318c":
      return 1.2;
    case #"hash_3347cab8191a68d":
      return 1;
    default:
      return;
  }
}

function private function_a8c99173310a08d2(params) {
  return true;
}

function private function_31f8869dfe36254a(skipped, var_e4988207ae5366a6) {
  var_67e341915a18fc22 = 0;

  if(zm_save::function_1dda3554974a999e()) {
    var_67e341915a18fc22 = 1;
    squad_size = 1;
  } else {
    utility::flag_wait("begin_round_logic");
    squad_size = level.players.size;
  }

  squad_size = level.players.size;
  var_31ca24dc6a1c7a99 = math::lerp_fraction(1, 4, squad_size);
  var_6c4057d146fe754f = int(clamp(math::lerp(250, 500, var_31ca24dc6a1c7a99), 250, 500));
  var_83a589f822e95ad7 = int(clamp(math::lerp(50, 100, var_31ca24dc6a1c7a99), 50, 100));

  switch (squad_size) {
    case 1:
      var_6c4057d146fe754f = getdvarint(@ "hash_7e4fe3c0a933eb51", var_6c4057d146fe754f);
      var_83a589f822e95ad7 = getdvarint(@ "hash_cb2435c41e0ef69c", var_83a589f822e95ad7);
      break;
    case 2:
      var_6c4057d146fe754f = getdvarint(@ "hash_f186a0bb1c6dff6e", var_6c4057d146fe754f);
      var_83a589f822e95ad7 = getdvarint(@ "hash_67b87bcd21553135", var_83a589f822e95ad7);
      break;
    case 3:
      var_6c4057d146fe754f = getdvarint(@ "hash_f7f5641238d48a3a", var_6c4057d146fe754f);
      var_83a589f822e95ad7 = getdvarint(@ "hash_f9e99ee5d58182db", var_83a589f822e95ad7);
      break;
    case 4:
      var_6c4057d146fe754f = getdvarint(@ "hash_e8cc06bc86096669", var_6c4057d146fe754f);
      var_83a589f822e95ad7 = getdvarint(@ "hash_776587805886d594", var_83a589f822e95ad7);
      break;
  }

  var_d4dc09a343435f16 = (var_67e341915a18fc22 ? zm_quest::function_73720cdf21c3cfd7(#"locust_ee_viking_helmets", #"hash_e2a81b309f8c6321") : 0) ?? 0;
  var_8896a97e58f6b846 = (var_67e341915a18fc22 ? zm_quest::function_73720cdf21c3cfd7(#"locust_ee_viking_helmets", #"hash_6f02b5a1cc12a835") : 0) ?? 0;
  level.var_d7a51f7077d95b9d.var_fbf9fce30646ab38 = {
    #var_41b88e61aa8c6621: getdvarint(@ "hash_d5f9e947639e9587", var_83a589f822e95ad7), #var_8896a97e58f6b846: var_8896a97e58f6b846, #var_901b891b4d5878d1: getdvarint(@ "hash_92a79c60e2e7c27a", var_6c4057d146fe754f), #var_d4dc09a343435f16: var_d4dc09a343435f16
  };

  if(skipped || var_e4988207ae5366a6) {
    return;
  }

  level callback::add("on_zombie_ai_killed", &function_78286e39aaf190dd);
  utility::flag_wait("vernon_04_a");
}

function private function_cc5da069c3749c2d(skipped, var_e4988207ae5366a6) {
  if(skipped || var_e4988207ae5366a6) {
    utility::flag_set("vernon_04_a");

    if(!namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_7d847aed336df4df")) {
      var_6046ce48f6e165c2 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_5a7c9fa8248c4ebb");
      var_6046ce48f6e165c2.interact function_298ba86edbab58e4();
    }
  }

  level callback::remove("on_zombie_ai_killed", &function_78286e39aaf190dd);
}

function private function_78286e39aaf190dd(params) {
  player = params.einflictor.activator;

  if(!player) {
    player = isPlayer(params.eattacker) ? params.eattacker : params.einflictor;
  }

  var_6e4c233995436ae1 = params.einflictor.targetname == "trap_attacker";
  var_937e82f80a295cd1 = params.einflictor.classname == "worldspawn" && player.var_48fc1f163fceea29 && params.smeansofdeath == "MOD_ELEMENTAL_FIRE" || player.var_48fc1f163fceea29 && self.var_56bb046d7e4c8043;

  if(!(var_6e4c233995436ae1 || var_937e82f80a295cd1)) {
    return;
  }

  if(var_6e4c233995436ae1) {
    if(!isDefined(level.var_d7a51f7077d95b9d.var_fbf9fce30646ab38.var_d4dc09a343435f16)) {
      level.var_d7a51f7077d95b9d.var_fbf9fce30646ab38.var_d4dc09a343435f16 = 0;
    }

    level.var_d7a51f7077d95b9d.var_fbf9fce30646ab38.var_d4dc09a343435f16++;
  }

  if(var_937e82f80a295cd1) {
    if(self.subclass == "zombie_base_luna") {
      if(!isDefined(level.var_d7a51f7077d95b9d.var_fbf9fce30646ab38.var_8896a97e58f6b846)) {
        level.var_d7a51f7077d95b9d.var_fbf9fce30646ab38.var_8896a97e58f6b846 = 0;
      }

      level.var_d7a51f7077d95b9d.var_fbf9fce30646ab38.var_8896a97e58f6b846++;
    }
  }

  var_e63443f27def69e1 = level.var_d7a51f7077d95b9d.var_fbf9fce30646ab38.var_d4dc09a343435f16 >= level.var_d7a51f7077d95b9d.var_fbf9fce30646ab38.var_901b891b4d5878d1;
  var_8dcefabcbde88911 = level.var_d7a51f7077d95b9d.var_fbf9fce30646ab38.var_8896a97e58f6b846 >= level.var_d7a51f7077d95b9d.var_fbf9fce30646ab38.var_41b88e61aa8c6621;

  if(var_e63443f27def69e1 && var_8dcefabcbde88911) {
    function_9c22e768f943c372({
      #var_bfd3eeabc4d795f8: self
    });
    level callback::remove("on_zombie_ai_killed", &function_78286e39aaf190dd);
    utility::flag_set("vernon_04_a");
  }
}

function private function_31f8859dfe362317(skipped, var_e4988207ae5366a6) {
  if(skipped || var_e4988207ae5366a6) {
    return;
  }

  utility::flag_wait("vernon_04_b");
}

function private function_cc5d9d69c3749594(skipped, var_e4988207ae5366a6) {
  if(skipped || var_e4988207ae5366a6) {
    utility::flag_set("vernon_04_b");
  }
}

function private function_9c22e768f943c372(params) {
  var_16fef05b030f508c = {
    #spawntype: #"hash_396d489cffb7196b", #spawningent: params.var_bfd3eeabc4d795f8, #asset: % "zmloot_sat_locust_quest_vernon_04"};
  item = namespace_e495dd30b8e3f508::function_ad467a9e3a104c8e(var_16fef05b030f508c);
  item.tag = "04";
  ref = #"hash_7d847aed336df4df";

  if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(ref)) {
    namespace_e495dd30b8e3f508::function_222215ce3aef9da1(ref, item);
  } else {
    namespace_e495dd30b8e3f508::function_295a36ef38f5acae(ref, item);
  }

  return isDefined(item);
}

function private function_ef38fce87aeeecb0(params) {
  return isPlayer(params.player) && params.player utility::ent_flag("blizzard_immune");
}

function private function_6f686ddc794ab259(params) {
  self.var_128df18911097a9c hide();
}

function private function_20abf99c5530f001(params) {
  self.var_128df18911097a9c show();
}

function __debug() {}

function private debug_init() {
  devgui::function_9082edeb5db93280("<dev string:x5a>" + getxhashsourcename(#"locust_ee_viking_helmets") + "<dev string:x64>");
  devgui::function_cd4e263c1f3018ae("<dev string:x6e>", "<dev string:x82>", &function_6dac44b607e51397);
  devgui::function_cd4e263c1f3018ae("<dev string:xa3>", "<dev string:xb8>", &function_3d82bc69f7d1268f);
  devgui::function_cd4e263c1f3018ae("<dev string:xda>", "<dev string:xf0>", &function_6dac44b607e51397);
  devgui::function_cd4e263c1f3018ae("<dev string:x111>", "<dev string:x128>", &function_3d82bc69f7d1268f);
  devgui::function_cd4e263c1f3018ae("<dev string:x14a>", "<dev string:x15d>", &function_6dac44b607e51397);
  devgui::function_cd4e263c1f3018ae("<dev string:x17e>", "<dev string:x192>", &function_3d82bc69f7d1268f);
  devgui::function_cd4e263c1f3018ae("<dev string:x1b4>", "<dev string:x1c9>", &function_6dac44b607e51397);
  devgui::function_cd4e263c1f3018ae("<dev string:x1ea>", "<dev string:x200>", &function_3d82bc69f7d1268f);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x222>", "<dev string:x23b>", &function_4640f26141acff93);
  devgui::function_77df7fe7dd273e10();
}

function private function_6dac44b607e51397(params) {
  switch (params[0]) {
    case #"hash_f98495f6bce2af9a":
      level.player function_6c77f81442c6c875();
      break;
    case #"hash_f98494f6bce2ae07":
      level.player function_6c77f51442c6c1dc();
      break;
    case #"hash_f98493f6bce2ac74":
      level.player function_6c77f61442c6c40f();
      break;
    case #"hash_f98492f6bce2aae1":
      level.player function_6c77f31442c6bd76();
      break;
  }

  item_ref = hashcat(#"hash_976b52fe4177cc8e", params[0], "<dev string:x26b>");

  if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(item_ref)) {
    namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(item_ref) freescriptable();
  }
}

function private function_3d82bc69f7d1268f(params) {
  var_16fef05b030f508c = {
    #spawntype: #"hash_396d489cffb7196b", #spawningent: level.player, #asset: hashcat(%"hash_247de291bcbb1b2", params[0])
  };
  item = namespace_e495dd30b8e3f508::function_ad467a9e3a104c8e(var_16fef05b030f508c);
  item.tag = params[0];
  ref = hashcat(#"hash_976b52fe4177cc8e", params[0], "<dev string:x26b>");

  if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(ref)) {
    namespace_e495dd30b8e3f508::function_222215ce3aef9da1(ref, item);
    return;
  }

  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(ref, item);
}

function private function_4640f26141acff93() {
  if(!level.player.var_128df18911097a9c) {
    iprintlnbold("<dev string:x273>");
    return;
  }

  if(level.var_d7a51f7077d95b9d.var_5d49aa0407e613d2) {
    level.var_d7a51f7077d95b9d.var_5d49aa0407e613d2 = 0;
    level.player.var_128df18911097a9c hidefromplayer(level.player);
    return;
  }

  level.var_d7a51f7077d95b9d.var_5d49aa0407e613d2 = 1;
  level.player.var_128df18911097a9c showtoplayer(level.player);
}

# /