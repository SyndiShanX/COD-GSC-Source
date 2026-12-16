/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_109eecf951a8092b.gsc
**********************************************/

#using script_1847cd33f2e06647;
#using script_26449e17ccb5e71b;
#using script_27f04264fa1bb0cd;
#using script_318bf1750f5608d0;
#using script_31ee2a173f3499b7;
#using script_380ce71bf263d28b;
#using script_3f7d19e011d97209;
#using script_4478f81b31480314;
#using script_456cc4da5869140b;
#using script_5151aa1c43d055dc;
#using script_5441a11286579ddc;
#using script_6d87e612fb874e64;
#using script_7390fc30ef0c4bdc;
#using script_75994df35243cb2a;
#using script_764cab28b23ab290;
#using script_76f5f1eaf33e3f1b;
#using script_778531fe28c80026;
#using scripts\common\devgui;
#using scripts\common\utility;
#using scripts\mp\bots\bots;

#namespace namespace_af7c1b586821776b;

function function_48a2fb0a0a5c0451() {
  level endon(#"ztron_game_is_over");

  while(!isDefined(level.ztron.itemdef.itemdata) || level.ztron.itemdef.itemdata.size == 0) {
    wait 1;
  }

  level.ztron.dev.var_40361780fc8f1b5b = 15;
  namespace_adb04aeb7ba103ef::function_5805a592897cb161();

  if(getdvarint(@ "hash_964c354b854bfe35", 0) == 1) {
    function_fd32519ef573aa4f();
  }

  if(getdvarint(@ "hash_964c354b854bfe35", 0) == 2) {
    function_a192c327fc9c81ad();
  }

  if(getdvarint(@ "hash_91f7ddac1b597b1e", 0) == 1) {
    function_bf1d7710e857cb90();
  }

  if(getdvarint(@ "hash_f90acc2e461808b0", 0) == 1) {
    function_bc6af6ee394a0cd0();
  }

  if(getdvarint(@ "hash_cb7aeac255197494", 0) == 1) {
    function_7b7c416a44f981c2();
  }
}

function init() {
  function_768c0ef670cdf6aa();
  level thread function_48a2fb0a0a5c0451();
  level.ztron.dev = spawnStruct();
  level.ztron.dev.var_fd17659ef5557a41 = 0;
  level.ztron.dev.var_76d2e7c5f5a9d35f = 0;
  level.ztron.dev.itemSpawn = [];
  level.ztron.dev.var_9944015295c3734e = 0;
}

function function_47cbd5df551f1727() {
  level notify(#"trigger_papaback_intro");
}

function function_27008415855a59ae() {
  self notify(#"hash_70c59aeaa6daaffa");
  self endon(#"hash_70c59aeaa6daaffa");

  if(level.ztron.dev.var_9ac93c89e872a0cc) {
    level.ztron.dev.var_9ac93c89e872a0cc = 0;
    return;
  }

  level.ztron.dev.var_9ac93c89e872a0cc = 1;
  color = (0.6, 1, 0.6);

  while(true) {
    var_e73998aabc093e78 = namespace_52aba2f352ef9408::function_cdd411b0cc1f9d80();

    if(var_e73998aabc093e78.size <= 0) {
      waitframe();
      continue;
    }

    me = level.players[0];

    foreach(var_ffe9f5369589000c in var_e73998aabc093e78) {
      start = var_ffe9f5369589000c.origin;
      end = me.origin;
      line(start, end, color);
      sphere(start, 10, color);
    }

    waitframe();
  }
}

function function_c3db35e665239f40() {
  self notify(#"hash_ff073ca57c551e3d");
  self endon(#"hash_ff073ca57c551e3d");

  if(level.ztron.dev.var_dc2e868390e6bbfe) {
    level.ztron.dev.var_dc2e868390e6bbfe = 0;
    return;
  }

  level.ztron.dev.var_dc2e868390e6bbfe = 1;
  defaultcolor = (0, 0, 0);

  while(true) {
    if(level.players.size <= 1) {
      waitframe();
      continue;
    }

    me = level.players[0];

    for(i = 1; i < level.players.size; i++) {
      p = level.players[i];
      color = p.ztron.var_ed1525b77df75588;

      if(!isDefined(color)) {
        color = defaultcolor;
      }

      start = p.origin;
      end = me.origin;
      line(start, end, color);
      sphere(start, 10, color);
    }

    waitframe();
  }
}

function function_e6a50f35f3903b0e() {
  setDvar(@ "hash_1aafaa210ed87b63", !getdvarint(@ "hash_1aafaa210ed87b63"));
}

function function_768c0ef670cdf6aa() {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_cd4e263c1f3018ae("<dev string:x37>", "<dev string:x53>", &function_5c99c7381f0f13d2);
  devgui::function_cd4e263c1f3018ae("<dev string:x63>", "<dev string:x88>", &function_5c99c7381f0f13d2);
  devgui::function_cd4e263c1f3018ae("<dev string:x9b>", "<dev string:xc0>", &function_5c99c7381f0f13d2);
  devgui::function_cd4e263c1f3018ae("<dev string:xd3>", "<dev string:x107>", &function_5c99c7381f0f13d2);
  devgui::function_cd4e263c1f3018ae("<dev string:x11b>", "<dev string:x14d>", &function_5c99c7381f0f13d2);
  devgui::function_cd4e263c1f3018ae("<dev string:x15f>", "<dev string:x184>", &function_5c99c7381f0f13d2);
  devgui::function_cd4e263c1f3018ae("<dev string:x197>", "<dev string:x1c8>", &function_5c99c7381f0f13d2);
  devgui::function_cd4e263c1f3018ae("<dev string:x1d9>", "<dev string:x1e9>", &function_5c99c7381f0f13d2);
  devgui::function_cd4e263c1f3018ae("<dev string:x203>", "<dev string:x215>", &function_5c99c7381f0f13d2);
  devgui::function_77df7fe7dd273e10();
  devgui::function_9082edeb5db93280("<dev string:x231>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x245>", "<dev string:x24d>", &function_59cade681289fab);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x25f>", "<dev string:x26c>", &function_fd32519ef573aa4f);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x283>", "<dev string:x294>", &function_a192c327fc9c81ad);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x2ae>", "<dev string:x2ba>", &function_4a57e12466f34970);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x2d1>", "<dev string:x2e2>", &function_9fbabe6b0b858e9c);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x2fe>", "<dev string:x308>", &function_bfd488d68d6ff0f9);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x31d>", "<dev string:x32a>", &function_99482b53a0687926);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x340>", "<dev string:x349>", &function_70e5f7979eb48d52);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x35d>", "<dev string:x366>", &function_46082338b3534993);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x37a>", "<dev string:x385>", &function_47cbd5df551f1727);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x39b>", "<dev string:x3a9>", &function_27008415855a59ae);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x3c1>", "<dev string:x3cf>", &function_c3db35e665239f40);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x3e7>", "<dev string:x3f7>", &function_e6a50f35f3903b0e);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x409>", "<dev string:x41c>", &function_2b0f760cf5898563);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x433>", "<dev string:x452>", &function_7b7c416a44f981c2);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x46e>", "<dev string:x487>", &function_68235859f8c23985);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x49e>", "<dev string:x4c0>", &function_92b3e330e09dc5);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x4de>", "<dev string:x4ee>", &function_22de72a13196d580);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x502>", "<dev string:x516>", &function_edab9d8f6a8327fc);
  devgui::function_77df7fe7dd273e10();
  devgui::function_9082edeb5db93280("<dev string:x52e>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x54d>", "<dev string:x55f>", &function_bf1d7710e857cb90);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x574>", "<dev string:x588>", &function_76ebaa87b84005dd);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x5a9>", "<dev string:x5bf>", &function_7a0c4b6582716d55);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x5e2>", "<dev string:x5f6>", &function_1569c20c8b61aa40);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x617>", "<dev string:x62c>", &function_e7cd52edb863bedf);
  devgui::function_77df7fe7dd273e10();
  devgui::function_9082edeb5db93280("<dev string:x64e>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x65c>", "<dev string:x666>", &function_7e3fe1444542e1a4);
  devgui::function_77df7fe7dd273e10();
  devgui::function_9082edeb5db93280("<dev string:x676>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x689>", "<dev string:x691>", &function_49bc88f97323838b);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x69f>", "<dev string:x6a7>", &function_49bc87f973238158);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x6b5>", "<dev string:x6bd>", &function_49bc8ef9732390bd);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x6cb>", "<dev string:x6d7>", &function_9fd6829ba7fb8969);
  devgui::function_77df7fe7dd273e10();
  devgui::function_9082edeb5db93280("<dev string:x6e9>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x704>", "<dev string:x707>", &function_84c0a6466e397e1);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x71a>", "<dev string:x71d>", &function_a9fdb3662aee654);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x730>", "<dev string:x733>", &function_94979da61a0b5bff);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x746>", "<dev string:x749>", &function_93fca4ed48a1de2);
  devgui::function_77df7fe7dd273e10();
  devgui::function_9082edeb5db93280("<dev string:x75c>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x773>", "<dev string:x780>", &function_cab9aee8c8516f8d);
  devgui::function_77df7fe7dd273e10();
  devgui::function_9082edeb5db93280("<dev string:x793>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x7a3>", "<dev string:x7af>", &function_6b4eb4415f8922e2);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x7c5>", "<dev string:x7d0>", &superpower);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x7e6>", "<dev string:x7f2>", &function_6cb9e0624aca01ed);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x804>", "<dev string:x810>", &function_780501a07cd27d24);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x822>", "<dev string:x82d>", &function_55c3e451d9241bb8);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x83f>", "<dev string:x84b>", &function_57f943f2125d9cc6);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x85d>", "<dev string:x868>", &function_f06729a3c70ecef7);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x87a>", "<dev string:x888>", &function_1cd19fb7d527b721);
  devgui::function_77df7fe7dd273e10();
  devgui::function_9082edeb5db93280("<dev string:x89a>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x8af>", "<dev string:x8bb>", &function_d212532f9c41c27a);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x8cb>", "<dev string:x8da>", &function_2a5154feb2390e17);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x8ed>", "<dev string:x8fa>", &function_7d8ea2e82cb7b9be);
  devgui::function_77df7fe7dd273e10();
  devgui::function_9082edeb5db93280("<dev string:x90b>");
  devgui::add_devgui_command("<dev string:x917>", "<dev string:x92d>");
  devgui::function_77df7fe7dd273e10();

  if(getdvarint(@ "hash_a673ff22938fd83c", 0) == 1) {
    devgui::function_9082edeb5db93280("<dev string:x947>");
    devgui::function_502a7d5e4d9dfa5b("<dev string:x956>", "<dev string:x968>", &function_5aef66713f1c5bfb);
    devgui::function_502a7d5e4d9dfa5b("<dev string:x984>", "<dev string:x991>", &function_2146c1f6ae0f6217);
    devgui::function_502a7d5e4d9dfa5b("<dev string:x9a8>", "<dev string:x9b8>", &function_c69c45d42275c1ec);
    devgui::function_502a7d5e4d9dfa5b("<dev string:x9d2>", "<dev string:x9e7>", &function_483b79b8c67cac28);
    devgui::function_502a7d5e4d9dfa5b("<dev string:xa00>", "<dev string:xa14>", &function_e92c9717dd2bf007);
    devgui::function_77df7fe7dd273e10();
  }

  if(getdvarint(@ "hash_855920521a29a8de", 0) == 1) {
    devgui::function_9082edeb5db93280("<dev string:xa2d>");
    devgui::function_502a7d5e4d9dfa5b("<dev string:xa3b>", "<dev string:xa4f>", &function_93eb4bdb62d67fae);
    devgui::function_502a7d5e4d9dfa5b("<dev string:xa64>", "<dev string:xa71>", &function_4137d2ff5b2fa5b1);
    devgui::function_502a7d5e4d9dfa5b("<dev string:xa85>", "<dev string:xa94>", &function_ae499de127ed9fb7);
    devgui::function_502a7d5e4d9dfa5b("<dev string:xaa3>", "<dev string:xab0>", &function_1e23dbee7462a566);
    devgui::function_77df7fe7dd273e10();
  }
}

function function_99482b53a0687926() {
  level thread namespace_bf36a39c10a995db::function_d0a061baefd87906(level.players[0].origin + (0, 0, 100), 100, 128);
}

function function_5aef66713f1c5bfb() {
  if(!level.ztron.var_821569a51a0437ae) {
    return;
  }

  level.ztron.var_ce1978f284e95152 = 0;
  level.ztron.var_501b246c862a128e = 1;
  level notify(#"blitz_threshold_reached");
  namespace_9b1aa3bb57fcf203::debugmsg("DEV: Blitz threshold force-triggered");
}

function function_2146c1f6ae0f6217() {
  if(!level.ztron.var_821569a51a0437ae) {
    return;
  }

  var_991500b45c35f0a = namespace_e8cf454f51a4286b::function_973956bb5a6e60f7("silverback_arena");

  if(!isDefined(var_991500b45c35f0a)) {
    namespace_9b1aa3bb57fcf203::debugmsg("DEV: silverback_arena not found");
    return;
  }

  level.ztron.var_bdbf6cf2011e0b2d = var_991500b45c35f0a.id;
  level.ztron.var_ce1978f284e95152 = 0;
  level.ztron.var_501b246c862a128e = 1;
  level notify(#"blitz_threshold_reached");
  namespace_9b1aa3bb57fcf203::debugmsg("DEV: Skipping to boss arena (id " + var_991500b45c35f0a.id + ")");
}

function function_c69c45d42275c1ec() {
  if(!level.ztron.var_821569a51a0437ae || !isDefined(level.ztron.var_acd7346203660b39)) {
    return;
  }

  namespace_bf36a39c10a995db::function_af944a15bb37bdc9(level.ztron.var_acd7346203660b39, level.players[0].origin + (0, 0, 50), 0);
  namespace_9b1aa3bb57fcf203::debugmsg("DEV: Spawned timepiece at player");
}

function function_483b79b8c67cac28() {
  if(!level.ztron.var_821569a51a0437ae) {
    return;
  }

  if(!isDefined(level.ztron.slayer) || !isDefined(level.ztron.slayer.store) || !isDefined(level.ztron.slayer.store.items)) {
    return;
  }

  foreach(player in level.players) {
    player namespace_a9612201fa22447e::function_8fe5f14acd1bb71e();
  }

  var_70020fd371c08175 = [];

  for(tier = 1; tier <= 6; tier++) {
    var_90f9dbe595597f72 = level.ztron.slayer.store.items[tier];

    if(!isDefined(var_90f9dbe595597f72)) {
      continue;
    }

    foreach(item in var_90f9dbe595597f72) {
      if(!isDefined(item.itemref)) {
        continue;
      }

      if(namespace_423c46dff63ec005::function_428f895d3c248ec0(item.itemref)) {
        continue;
      }

      var_70020fd371c08175[var_70020fd371c08175.size] = item;
    }
  }

  if(var_70020fd371c08175.size == 0) {
    return;
  }

  choices = [];

  for(i = 0; i < 3 && var_70020fd371c08175.size > 0; i++) {
    pick = randomint(var_70020fd371c08175.size);
    choices[choices.size] = var_70020fd371c08175[pick];
    var_70020fd371c08175 = arrayremove(var_70020fd371c08175, var_70020fd371c08175[pick]);
  }

  foreach(player in level.players) {
    player namespace_a9612201fa22447e::function_f3f27f759044ef63(choices, 60);
    player thread function_fe77abecbe21bb10(choices);
  }

  namespace_9b1aa3bb57fcf203::debugmsg("DEV: Showing " + choices.size + " random roguelike picks (all tiers, excluded filtered)");
}

function function_fe77abecbe21bb10(choices) {
  self endon(#"disconnect");
  msg = utility::waittill_any_timeout(60, "ztron_fate_upgrade_item_chosen");

  if(msg == "ztron_fate_upgrade_item_chosen") {
    var_1563e1b98c59b69f = self.ztron.var_a29e0ac675549772;

    if(isDefined(var_1563e1b98c59b69f)) {
      namespace_ddd5a5669abed3a6::function_e444cf78bd758cb9(var_1563e1b98c59b69f);
      namespace_9b1aa3bb57fcf203::debugmsg("DEV: Awarded " + var_1563e1b98c59b69f.itemref + " to player");
    }
  }
}

function function_e92c9717dd2bf007() {
  if(!level.ztron.var_821569a51a0437ae) {
    return;
  }

  if(level.ztron.var_8e85d8616b745dd3) {
    foreach(p in level.players) {
      p namespace_a9612201fa22447e::function_ccc4f097446d1043();
    }

    level.ztron.var_8e85d8616b745dd3 = 0;
    namespace_9b1aa3bb57fcf203::debugmsg("DEV: Hiding time breakdown");
    return;
  }

  if(!isDefined(level.ztron.var_c6662bd024bb6e72)) {
    if(isDefined(level.ztron.var_2d51a400e1397bda)) {
      level.ztron.var_c6662bd024bb6e72 = gettime() - level.ztron.var_2d51a400e1397bda;
    } else {
      level.ztron.var_c6662bd024bb6e72 = 0;
    }
  }

  foreach(player in level.players) {
    player namespace_a9612201fa22447e::function_3579c3e1cfd9f4ba();
    player namespace_a9612201fa22447e::function_7716b71d0d232366();
  }

  namespace_9b1aa3bb57fcf203::debugmsg("DEV: Showing time breakdown");
  level.ztron.var_8e85d8616b745dd3 = 1;
}

function function_93eb4bdb62d67fae() {
  foreach(player in level.players) {
    player namespace_4f98d1d7dc3196d::function_f98b4c0914bb9044(1);
    namespace_9b1aa3bb57fcf203::debugmsg("DEV: Awarded 1 token (with toast), total: " + player.ztron.var_65e2da2977d085ff.tokens);
  }
}

function function_4137d2ff5b2fa5b1() {
  foreach(player in level.players) {
    player.ztron.var_65e2da2977d085ff.tokens += 5;
    player namespace_4f98d1d7dc3196d::function_c2b0649474e1e376();
    player namespace_a9612201fa22447e::function_e4c6bb291268e9d5();
    namespace_9b1aa3bb57fcf203::debugmsg("DEV: Added 5 tokens, total: " + player.ztron.var_65e2da2977d085ff.tokens);
  }
}

function function_ae499de127ed9fb7() {
  foreach(player in level.players) {
    player namespace_4f98d1d7dc3196d::function_fce15efedadce8f9();
    player namespace_a9612201fa22447e::function_e4c6bb291268e9d5();
    namespace_9b1aa3bb57fcf203::debugmsg("DEV: Reset all meta attributes and tokens");
  }
}

function function_1e23dbee7462a566() {
  foreach(player in level.players) {
    player namespace_4f98d1d7dc3196d::function_73a3e89c13fc9c2();
    player namespace_a9612201fa22447e::function_e4c6bb291268e9d5();
    namespace_9b1aa3bb57fcf203::debugmsg("DEV: Maxed all meta attributes");
  }
}

function function_bc6f847f30e30b6c() {
  self notify(#"hash_364506dddff48d5d");
  self endon(#"hash_364506dddff48d5d");
  arena = namespace_e8cf454f51a4286b::function_973956bb5a6e60f7("island");
  level thread namespace_e8cf454f51a4286b::function_69fe8a9947caddcd(arena.id, 1);
  level waittill(#"arena_initialized");
  level.ztron.var_655747f80ba601d9 = 1;
  var_bdb94bcd4b8c89bd = level.ztron.var_821569a51a0437ae ? 1 : 4;
  namespace_609fd939f61b7ae1::function_2da19957201c6090(arena.id * var_bdb94bcd4b8c89bd + var_bdb94bcd4b8c89bd + level.ztron.var_34443329fc6f108f * level.ztron.arenas.size * var_bdb94bcd4b8c89bd);

  while(!level utility::flag("ztron_round_spawning")) {
    wait 0.1;
  }

  level.ztron.var_655747f80ba601d9 = 1;
  level.ztron.var_51b2b203836e3a1d = 0;
  level.ztron.var_efb770b1e9386f4d = 0;
  level notify(#"hash_54d22cbc6baa8cf8");
  namespace_e8cf454f51a4286b::function_6fc50167bb958c08();
  namespace_52aba2f352ef9408::function_9fc51a12002e4f4f();
  namespace_52aba2f352ef9408::function_494e6b73ea596cc7(3);
  namespace_52aba2f352ef9408::function_d54d1c1fe00833d6();
  namespace_fc6a66b92e03bbb8::function_7a2117987200404f(3);
}

function dointro(name, extra) {
  self notify(#"hash_e41d676c826fadc2");
  self endon(#"hash_e41d676c826fadc2");
  arena = namespace_e8cf454f51a4286b::function_973956bb5a6e60f7(name);

  if(name == "silverback_arena" && extra == "1") {
    arena.var_9fc9518ce94ee645 = 1;
  }

  level thread namespace_e8cf454f51a4286b::function_69fe8a9947caddcd(arena.id, 1);
  level waittill(#"arena_initialized");
  level.ztron.var_655747f80ba601d9 = 1;
  var_bdb94bcd4b8c89bd = level.ztron.var_821569a51a0437ae ? 1 : 4;
  namespace_609fd939f61b7ae1::function_2da19957201c6090(arena.id * var_bdb94bcd4b8c89bd + var_bdb94bcd4b8c89bd + level.ztron.var_34443329fc6f108f * level.ztron.arenas.size * var_bdb94bcd4b8c89bd);
  namespace_e8cf454f51a4286b::function_f2e9dd5fcbd74bd(!level.ztron.var_8b805d05c346798f);

  while(!level utility::flag("ztron_round_spawning")) {
    wait 0.1;
  }

  level.ztron.var_655747f80ba601d9 = 1;
  level.ztron.var_51b2b203836e3a1d = 0;
  level.ztron.var_efb770b1e9386f4d = 0;
  level notify(#"hash_54d22cbc6baa8cf8");
  namespace_e8cf454f51a4286b::function_6fc50167bb958c08();
  namespace_52aba2f352ef9408::function_9fc51a12002e4f4f();
  namespace_52aba2f352ef9408::function_494e6b73ea596cc7(3);
  namespace_52aba2f352ef9408::function_d54d1c1fe00833d6();
  namespace_fc6a66b92e03bbb8::function_7a2117987200404f(3);
}

function function_5c99c7381f0f13d2(params) {
  level thread dointro(params[0], params[1]);
}

function function_d212532f9c41c27a() {
  foreach(player in level.players) {
    level.ztron.var_7d917d41d98ee58e.var_879009956d3c00cf[player.name] = namespace_4b0a1786c7f90781::function_a9049320e5338e7f(player);
  }
}

function function_2a5154feb2390e17() {
  foreach(player in level.players) {
    player thread namespace_4b0a1786c7f90781::function_970f8cd0a0744c21();
  }
}

function function_7d8ea2e82cb7b9be() {
  foreach(player in level.players) {
    player namespace_5dacfe5e65973b06::function_97e771493199a2dd(1);
  }
}

function function_6b4eb4415f8922e2() {
  foreach(player in level.players) {
    player namespace_5dacfe5e65973b06::function_ee455a0fc54e29fb();
  }
}

function superpower() {
  foreach(player in level.players) {
    player namespace_5dacfe5e65973b06::function_21f8005dcd5af7f9();
  }
}

function givesuper(superid) {
  foreach(player in level.players) {
    player namespace_5dacfe5e65973b06::function_64952a50eba73135(superid);
  }
}

function function_780501a07cd27d24() {
  givesuper("super_tesla_storm");
}

function function_6cb9e0624aca01ed() {
  givesuper("super_frost_blast");
}

function function_55c3e451d9241bb8() {
  givesuper("super_mary_paris");
}

function function_57f943f2125d9cc6() {
  givesuper("super_energy_mine");
}

function function_f06729a3c70ecef7() {
  givesuper("super_dark_flare");
}

function function_1cd19fb7d527b721() {
  givesuper("super_aether_shroud");
}

function function_bfd488d68d6ff0f9() {
  foreach(player in level.players) {
    player.ztron.score.var_256625ef0a71943a = 4294967295;
    player.ztron.score.var_9a4ccefbf8a9e0b1 = 4294467295;
  }
}

function function_46082338b3534993() {
  namespace_a9612201fa22447e::function_37aad40e39a9fdfe("hardcore_mode");
}

function function_70e5f7979eb48d52() {
  level utility::flag_set("ztron_all_players_dead");
}

function function_9fbabe6b0b858e9c() {
  level utility::flag_set("ztron_round_paused");
  namespace_9b1aa3bb57fcf203::function_7a494955e7b24aa3(500, 500, "ROUND PAUSED: ON", (1, 1, 0), 3, 1);
  level utility::flag_clear("ztron_round_spawning");
  wait 0.1;
  namespace_52aba2f352ef9408::function_9fc51a12002e4f4f();
  center = level.ztron.var_9b6f9b0f3846ad94.center.origin;
  r = 0;
  c = 0;
  spacing = 200;
  enemycount = level.ztron.var_e0307192a35a7cb7.size;
  var_836a54467177e894 = ceil(sqrt(enemycount));
  var_50b43c64afaa2d70 = int(var_836a54467177e894 / 2);
  idx = 0;

  for(r = var_50b43c64afaa2d70 * -1; r <= var_50b43c64afaa2d70; r++) {
    for(c = var_50b43c64afaa2d70 * -1; c <= var_50b43c64afaa2d70; c++) {
      if(idx >= enemycount) {
        break;
      }

      var_d91670033bbce75 = level.ztron.var_e0307192a35a7cb7[idx];

      if(var_d91670033bbce75.boss) {
        continue;
      }

      position = center + (r * spacing, c * spacing, 0);
      ai = namespace_652a29c8f9370278::function_acee91c445fafd29(var_d91670033bbce75, position, undefined, undefined, 1, 1);
      ai.ignoreall = 1;
      org = utility::spawn_model("tag_origin", position);
      org thread namespace_52aba2f352ef9408::function_f7544bfa701db406(ai);
      ai linkTo(org);
      ai thread namespace_9b1aa3bb57fcf203::function_cadec874ded26d36(var_d91670033bbce75.name, undefined, undefined, undefined, 9999);
      ai thread namespace_9b1aa3bb57fcf203::function_9f9ad9887fd5d1c5();
      ai.var_63c94fe1b2260b34 = 1;
      idx++;
    }

    if(idx >= enemycount) {
      break;
    }
  }
}

function function_4a57e12466f34970() {
  if(utility::flag("ztron_round_paused")) {
    level utility::flag_clear("ztron_round_paused");
    on = "false";
  } else {
    level utility::flag_set("ztron_round_paused");
    namespace_52aba2f352ef9408::function_9fc51a12002e4f4f();
    on = "true";
  }

  namespace_9b1aa3bb57fcf203::function_7a494955e7b24aa3(500, 500, "ROUND PAUSED: " + on, (1, 1, 0), 3, 1);
}

function function_61a8de4c804ac998() {
  if(!isDefined(level.ztron.var_a522076b1e316b4d)) {
    level.ztron.var_a522076b1e316b4d = [];
  }

  foreach(var_d91670033bbce75 in level.ztron.var_a522076b1e316b4d) {
    var_d91670033bbce75.count = 0;
  }
}

function function_e8706d29bfd056a0(enemyname) {
  if(namespace_609fd939f61b7ae1::function_4da200e9b8d58a3c() == 1) {
    if(!isDefined(level.ztron.var_a522076b1e316b4d[enemyname])) {
      level.ztron.var_a522076b1e316b4d[enemyname] = spawnStruct();
    }

    if(!isDefined(level.ztron.var_a522076b1e316b4d[enemyname].count)) {
      level.ztron.var_a522076b1e316b4d[enemyname].count = 0;
    }

    if(!isDefined(level.ztron.var_a522076b1e316b4d[enemyname].var_db835c39069996f7)) {
      level.ztron.var_a522076b1e316b4d[enemyname].var_db835c39069996f7 = 0;
    }

    level.ztron.var_a522076b1e316b4d[enemyname].count++;
    level.ztron.var_a522076b1e316b4d[enemyname].var_db835c39069996f7++;
    level.ztron.var_a522076b1e316b4d[enemyname].name = enemyname;
  }
}

function function_c00c98295e41f5b4(var_642a13d66958c018 = 0) {
  self notify(#"hash_9a07ebdfadc29f35");
  self endon(#"hash_9a07ebdfadc29f35");
  level endon(#"ztron_game_is_over", #"hash_51bf243a085210ba");

  while(true) {
    waitframe();

    if(!isDefined(level.ztron.var_a522076b1e316b4d)) {
      continue;
    }

    anchorx = 1400;
    anchory = 50;
    totalspawned = 0;

    foreach(key in getarraykeys(level.ztron.var_a522076b1e316b4d)) {
      totalspawned += var_642a13d66958c018 ? level.ztron.var_a522076b1e316b4d[key].var_db835c39069996f7 : level.ztron.var_a522076b1e316b4d[key].count;
    }

    if(!var_642a13d66958c018) {
      sorted = function_7243d45b5d82f431(level.ztron.var_a522076b1e316b4d, #count, 1);
    } else {
      sorted = function_7243d45b5d82f431(level.ztron.var_a522076b1e316b4d, #var_db835c39069996f7, 1);
    }

    currenty = anchory;
    currenty = function_2a85d656a1ace652(anchorx, currenty, (var_642a13d66958c018 ? "ALL-TIME " : "ROUND ") + "ENEMY STATS", 3);
    currenty = function_2a85d656a1ace652(anchorx, currenty, "PERCENTCOUNTNAME", 3);
    idx = 1;

    foreach(var_d91670033bbce75 in sorted) {
      percentage = 0;
      count = var_642a13d66958c018 ? var_d91670033bbce75.var_db835c39069996f7 : var_d91670033bbce75.count;

      if(totalspawned > 0) {
        percentage = count / totalspawned * 100;
        percentage = int(percentage * 10) / 10;
      }

      text = idx + ") " + percentage + "%" + count + " " + var_d91670033bbce75.name;
      currenty = function_2a85d656a1ace652(anchorx, currenty, text, 2);
      idx++;
    }
  }
}

function function_edab9d8f6a8327fc() {
  if(getdvarint(@ "hash_6d7af5a97a21e4ef", 0) >= 1) {
    setDvar(@ "hash_3946199aac3e4fab", 0);
    return;
  }

  setDvar(@ "hash_3946199aac3e4fab", 1);
}

function function_22de72a13196d580() {
  if(!isDefined(level.ztron.dev.var_920a377c7329feee)) {
    level.ztron.dev.var_920a377c7329feee = 0;
  }

  level.ztron.dev.var_920a377c7329feee = !level.ztron.dev.var_920a377c7329feee;
  level thread function_920a377c7329feee();
}

function function_920a377c7329feee() {
  if(!level.ztron.dev.var_920a377c7329feee) {
    level notify(#"hash_d264839d1625d6b8");
    return;
  }

  level thread function_56c844d68dbe3629();
}

function function_56c844d68dbe3629() {
  self notify(#"hash_da070886ed3fd56a");
  self endon(#"hash_da070886ed3fd56a");
  level endon(#"ztron_game_is_over", #"hash_d264839d1625d6b8");
  minute = 0;
  var_e0f05de925b1952a = 0;
  hour = 0;
  var_dbdb57f98acdd50c = 0;
  var_166b1f233a929b39 = [];
  var_16239db1898b8f9f = [];

  if(!isDefined(level.ztron.var_583f8d32fca61676)) {
    level.ztron.var_583f8d32fca61676 = [];
  }

  while(true) {
    waitframe();

    if(!isDefined(level.ztron.gamestarted)) {
      continue;
    }

    anchorx = 1400;
    anchory = 50;
    totaltime = 0;
    totaltime = level.ztron.dev.var_c9eec3bd4fb84fe3;
    var_c02734190df6741c = int(totaltime * 13.3);
    var_2a728f3d98171fc3 = int(utility::function_6f5d2e1f1ff70482(gettime() - level.ztron.gamestarted));
    currenty = anchory;
    currenty = function_2a85d656a1ace652(anchorx, currenty, "XP AWARD STATS", 3);
    currenty = function_2a85d656a1ace652(anchorx, currenty, "TOTAL GAME TIME: " + var_2a728f3d98171fc3);
    currenty = function_2a85d656a1ace652(anchorx, currenty, "ACTIVE XP GAME TIME: " + totaltime, undefined, level utility::flag("ztron_round_spawning") ? undefined : (1, 0, 0));
    var_8b4ad31227c8bfdf = [0, 0, 0, 0];
    idx = 0;

    foreach(player in level.players) {
      if(isbot(player)) {
        continue;
      }

      if(!isDefined(level.ztron.var_583f8d32fca61676[player.name])) {
        level.ztron.var_583f8d32fca61676[player.name] = 0;
      }

      if(isDefined(player.ztron.var_2a330d09d47a2e6c[level.ztron.roundnumber]) && namespace_609fd939f61b7ae1::function_4da200e9b8d58a3c() == 1) {
        var_f6a97c4e3bbfc7d6 = player.ztron.var_2a330d09d47a2e6c[level.ztron.roundnumber];
      } else {
        xp = player namespace_bb872699c4855b6e::function_9c413f7b3e5eebb8();
        var_8b4ad31227c8bfdf[idx] += xp.var_8b4ad31227c8bfdf;
        var_f6a97c4e3bbfc7d6 = var_8b4ad31227c8bfdf[idx];
      }

      text = " PLAYER[" + player.name + "] Current RoundXP: " + var_f6a97c4e3bbfc7d6;
      currenty = function_2a85d656a1ace652(anchorx, currenty, text, undefined, player.ztron.var_6b50a3bcc20da07 ? undefined : (1, 0.6, 0));

      if(isDefined(level.ztron.var_583f8d32fca61676[player.name])) {
        totalxp = level.ztron.var_583f8d32fca61676[player.name] + var_8b4ad31227c8bfdf[idx];
        text = " TOTAL: " + totalxp;
        var_dbdb57f98acdd50c = player namespace_bb872699c4855b6e::function_ec39c4ec5e5ffdca();
        text += " AVG XP/HOUR: " + int(var_dbdb57f98acdd50c);
        currenty = function_2a85d656a1ace652(anchorx, currenty, text);

        if(var_2a728f3d98171fc3 < 3600 && var_2a728f3d98171fc3 > 0) {
          var_917a463d32d95942 = totalxp / var_2a728f3d98171fc3 / 3600;
          text = " (PROJECTED AVG XP/HOUR: " + int(var_917a463d32d95942) + ")";
          currenty = function_2a85d656a1ace652(anchorx, currenty, text);
        }
      }

      idx++;
    }
  }
}

function function_92b3e330e09dc5() {
  if(!isDefined(level.ztron.dev.var_40f505561fb305f2)) {
    level.ztron.dev.var_40f505561fb305f2 = 0;
  }

  level.ztron.dev.var_40f505561fb305f2 = !level.ztron.dev.var_40f505561fb305f2;
  level.ztron.dev.var_737189a81cc87d18 = 0;
  level thread function_68235859f8c23985();
}

function function_68235859f8c23985() {
  if(level.ztron.dev.var_737189a81cc87d18) {
    level.ztron.dev.var_737189a81cc87d18 = 0;
    level notify(#"hash_51bf243a085210ba");
    return;
  }

  level.ztron.dev.var_737189a81cc87d18 = 1;
  level thread function_c00c98295e41f5b4(level.ztron.dev.var_40f505561fb305f2);
}

function function_87283d3e0f8eaa0b() {
  self notify(#"hash_830ce05228037f0e");
  self endon(#"hash_830ce05228037f0e");
  level endon(#"ztron_game_is_over", #"hash_5831312eb5839998");

  if(!isDefined(level.ztron.dev.var_7d786ddd19dcf4b3)) {
    level.ztron.dev.var_7d786ddd19dcf4b3 = 0;
  }

  if(!isDefined(level.ztron.dev.var_42c61cf725529c)) {
    level.ztron.dev.var_42c61cf725529c = 0;
  }

  while(true) {
    if(isDefined(level.ztron.var_9b6f9b0f3846ad94) && namespace_609fd939f61b7ae1::function_4da200e9b8d58a3c() == 1) {
      if(level.ztron.dev.var_42c61cf725529c != level.ztron.roundnumber) {
        level.ztron.dev.var_42c61cf725529c = level.ztron.roundnumber;
        level.ztron.dev.var_7d786ddd19dcf4b3 = 0;
      }

      var_4644e9154126f5d8 = namespace_52aba2f352ef9408::function_cdd411b0cc1f9d80().size;

      if(var_4644e9154126f5d8 > level.ztron.dev.var_7d786ddd19dcf4b3) {
        level.ztron.dev.var_7d786ddd19dcf4b3 = var_4644e9154126f5d8;
      }

      allents = getEntArray();
      entnum = isDefined(allents) ? allents.size : 0;

      if(isDefined(level.ztron.var_b275489e2025310b) && level.ztron.var_b275489e2025310b.size) {
        if(isDefined(level.ztron.var_b275489e2025310b[level.ztron.var_34443329fc6f108f])) {
          var_1f8d77358ed2688b = level.ztron.var_b275489e2025310b[level.ztron.var_34443329fc6f108f] - level.ztron.var_d9731bde61f065ba;
          timesec = var_1f8d77358ed2688b / 1000;
          namespace_9b1aa3bb57fcf203::function_7a494955e7b24aa3(1400, 560, "PapabackTime: " + timesec + " Game Laps: " + level.ztron.var_34443329fc6f108f, (1, 1, 0), level.framedurationseconds, 3);
        }
      }

      namespace_9b1aa3bb57fcf203::function_7a494955e7b24aa3(1400, 600, "Round Number: " + level.ztron.roundnumber, (1, 1, 0), level.framedurationseconds, 3);

      if(isDefined(level.ztron.var_9b6f9b0f3846ad94.var_f3d2bdcb7cafb15b)) {
        namespace_9b1aa3bb57fcf203::function_7a494955e7b24aa3(1400, 640, "Number Enemy: " + var_4644e9154126f5d8 + " High AI Watermark: " + level.ztron.dev.var_7d786ddd19dcf4b3 + "/(" + level.ztron.var_9b6f9b0f3846ad94.var_f3d2bdcb7cafb15b + ")GateDelay: " + level.ztron.waitdelay, (1, 1, 0), level.framedurationseconds, 3);
      }

      namespace_9b1aa3bb57fcf203::function_7a494955e7b24aa3(1400, 680, "Enemy Speed: " + level.ztron.var_5c005c1cbe763ef0, (1, 1, 0), level.framedurationseconds, 3);
      namespace_9b1aa3bb57fcf203::function_7a494955e7b24aa3(1400, 720, "Enemy Base Health: " + level.ztron.var_f1569c16a29ffcbf, (1, 1, 0), level.framedurationseconds, 3);
      namespace_9b1aa3bb57fcf203::function_7a494955e7b24aa3(1400, 760, "AntiKite Score: " + level.ztron.var_316dc0679575bf4d, level.ztron.var_316dc0679575bf4d >= 15 ? (1, 0, 0) : (1, 1, 0), level.framedurationseconds, 3);
      namespace_9b1aa3bb57fcf203::function_7a494955e7b24aa3(1400, 800, "Entity Count: " + entnum, (1, 1, 0), level.framedurationseconds, 3);
      namespace_9b1aa3bb57fcf203::function_7a494955e7b24aa3(1400, 840, "Gates Open: " + function_bf2900742ef6e3ea(), (1, 1, 0), level.framedurationseconds, 3);
      y = 880;

      if(!level.ztron.var_477ba2c6e6ba2820) {
        namespace_9b1aa3bb57fcf203::function_7a494955e7b24aa3(1400, 880, "MIN Kill Count: " + level.ztron.var_bf75d0efde65793 + "(" + level.ztron.var_efb770b1e9386f4d + ")", (1, 1, 0), level.framedurationseconds, 3);
        namespace_9b1aa3bb57fcf203::function_7a494955e7b24aa3(1400, 920, "MIN Round Time: (" + level.ztron.var_51b2b203836e3a1d + "/" + level.ztron.var_e839340c881d4d4d + ")", (1, 1, 0), level.framedurationseconds, 3);
        y = 1000;
      }

      foreach(player in level.players) {
        namespace_9b1aa3bb57fcf203::function_7a494955e7b24aa3(1400, y, player.name + " enemy count: " + player.ztron.load + (player.inlaststand ? " [LASTSTAND]" : " ") + (player.ignoreme ? " [IGNOREME]" : " ") + (player.ztron.var_5188b933c11a93c9 ? " [CAMPER]" : " "), (1, 1, 0), level.framedurationseconds, 3);
        y += 40;
      }
    }

    waitframe();
  }
}

function function_bf2900742ef6e3ea() {
  var_e648f45ad613cd19 = namespace_e8cf454f51a4286b::function_21c084afaad504ad();
  var_9cadfc7253035d4 = "";

  foreach(gate in var_e648f45ad613cd19) {
    var_9cadfc7253035d4 += namespace_e8cf454f51a4286b::function_3f9984ab3a243167(gate) + " ";
  }

  return var_9cadfc7253035d4;
}

function function_9483990e6e104710() {
  self notify(#"hash_7fc05fd2e0f4f77f");
  self endon(#"hash_7fc05fd2e0f4f77f");
  level endon(#"ztron_game_is_over", #"hash_b67d55d94d8bfa88");
  y = 50;

  while(true) {
    if(isDefined(level.ztron.var_9b6f9b0f3846ad94) && namespace_609fd939f61b7ae1::function_4da200e9b8d58a3c() == 1) {
      namespace_9b1aa3bb57fcf203::function_7a494955e7b24aa3(1400, y, "Round Number: " + level.ztron.roundnumber, (1, 1, 0), level.framedurationseconds, 3);
      namespace_9b1aa3bb57fcf203::function_7a494955e7b24aa3(1400, y + 40, "Round " + level.ztron.roundnumber + " enemy count: " + level.ztron.var_e07e459726c5c945[level.ztron.roundnumber], (1, 1, 0), level.framedurationseconds, 3);
    }

    waitframe();
  }
}

function function_2a85d656a1ace652(x, y, text, scale = 1, color = (1, 1, 1)) {
  namespace_9b1aa3bb57fcf203::function_7a494955e7b24aa3(x, y, text, color, level.framedurationseconds, scale);
  return y + 20 * scale;
}

function function_32b37391c828f198() {
  self notify(#"hash_db852df5a84dd318");
  self endon(#"hash_db852df5a84dd318");
  level endon(#"ztron_game_is_over", #"hash_a9aba5334d4c00a1");
  anchorx = 1400;
  anchory = 50;

  while(true) {
    waitframe();
    sorted = arraysort(level.ztron.itemdef.itemdata, undefined, &function_e337ed452f2d064e);
    currenty = anchory;
    currenty = function_2a85d656a1ace652(anchorx, currenty, "ITEM STATS", 3);
    currenty = function_2a85d656a1ace652(anchorx, currenty, "PERCENT\tCOUNT\tNAME\tMIN ROUND\tLAST ROUNDTCOOL DOWN", 3);
    idx = 1;
    total = 0;
    totalitems = 0;

    foreach(item in sorted) {
      if(!isDefined(item.var_1def177995495b80) || !(level.ztron.dev.var_40361780fc8f1b5b &item.var_1def177995495b80)) {
        continue;
      }

      total++;
      totalitems += item.count;
    }

    foreach(item in sorted) {
      if(!isDefined(item.var_1def177995495b80) || !(level.ztron.dev.var_40361780fc8f1b5b &item.var_1def177995495b80)) {
        continue;
      }

      percentage = 0;

      if(totalitems > 0) {
        percentage = item.count / totalitems * 100;
        percentage = int(percentage * 10) / 10;
      }

      text = idx + ")\t" + percentage + "%\t" + item.count + "\t" + item.ref + "\t" + item.var_8b8dc2f3047eeb5c + "\t" + item.var_da70ec7bd68f8687 + "\t(" + item.cooldown + ")";
      currenty = function_2a85d656a1ace652(anchorx, currenty, text, 2);
      idx++;
    }
  }
}

function function_2b0f760cf5898563() {
  if(level.ztron.dev.var_75a1122534a233e) {
    level.ztron.dev.var_75a1122534a233e = 0;
    level notify(#"hash_5831312eb5839998");
    return;
  }

  level.ztron.dev.var_75a1122534a233e = 1;
  level thread function_87283d3e0f8eaa0b();
}

function function_7b7c416a44f981c2() {
  if(level.ztron.dev.var_77f20cbf0b598425) {
    level.ztron.dev.var_77f20cbf0b598425 = 0;
    level notify(#"hash_b67d55d94d8bfa88");
    return;
  }

  level.ztron.dev.var_77f20cbf0b598425 = 1;
  level thread function_9483990e6e104710();
}

function function_e337ed452f2d064e(lhs, rhs) {
  var_3194e7327c148a72 = (lhs.count > rhs.count ? 2 : 0) + (lhs.minround < rhs.minround ? 1 : 0);
  var_711175336662bcc8 = (rhs.count > lhs.count ? 2 : 0) + (rhs.minround < lhs.minround ? 1 : 0);
  return var_3194e7327c148a72 > var_711175336662bcc8;
}

function function_bf1d7710e857cb90() {
  if(level.ztron.dev.var_76d2e7c5f5a9d35f) {
    level.ztron.dev.var_76d2e7c5f5a9d35f = 0;
    level notify(#"hash_a9aba5334d4c00a1");
    return;
  }

  level.ztron.dev.var_76d2e7c5f5a9d35f = 1;
  level.ztron.dev.var_40361780fc8f1b5b = 15;
  level thread function_32b37391c828f198();
}

function function_76ebaa87b84005dd() {
  InvalidOpCode(0x5e, 1, level.ztron.dev.var_40361780fc8f1b5b);
}

function function_7a0c4b6582716d55() {
  InvalidOpCode(0x5e, 2, level.ztron.dev.var_40361780fc8f1b5b);
}

function function_1569c20c8b61aa40() {
  InvalidOpCode(0x5e, 4, level.ztron.dev.var_40361780fc8f1b5b);
}

function function_e7cd52edb863bedf() {
  InvalidOpCode(0x5e, 8, level.ztron.dev.var_40361780fc8f1b5b);
}

function function_c7c80230c9a85() {
  self notify(#"hash_30c946eccd017c38");
  self endon(#"hash_30c946eccd017c38");
  level endon(#"ztron_game_is_over");
  self endon(#"hash_59b92a2b53992257");
  self endon(#"disconnect");

  while(true) {
    if(self.ztron.score.lives <= 3) {
      namespace_bb872699c4855b6e::function_1d7ca8001b3b1282(9);
    }

    if(self.ztron.score.bombs <= 1) {
      namespace_a6a7fe92789f4ad9::function_8cab6adef8e1bef2(9);
    }

    if(self.ztron.score.var_59f1f1595961cbe <= 1) {
      namespace_33e886a9a5b55137::function_992dffefa33a9534(9);
    }

    wait 1;
  }
}

function function_59cade681289fab(force = 0) {
  level endon(#"ztron_game_is_over");

  foreach(player in level.players) {
    if(force || !player.ztron.var_59cade681289fab) {
      player.ztron.var_59cade681289fab = 1;
      player thread function_c7c80230c9a85();
      continue;
    }

    player.ztron.var_59cade681289fab = undefined;
    player notify(#"hash_59b92a2b53992257");
  }
}

function function_bc6af6ee394a0cd0() {
  while(!isDefined(level.players) || level.players.size == 0) {
    wait 1;
  }

  level.ztron.var_59cade681289fab = 1;

  foreach(player in level.players) {
    player function_59cade681289fab(1);
  }
}

function function_9fd6829ba7fb8969() {
  if(level.players.size > 1) {
    valid = [];

    for(i = 1; i < level.players.size; i++) {
      if(isDefined(level.players[i])) {
        valid[valid.size] = level.players[i] getentitynumber();
      }
    }

    kick(valid[randomint(valid.size)]);
  }
}

function function_a192c327fc9c81ad() {
  self notify(#"hash_721e7c69426a6762");
  self endon(#"hash_721e7c69426a6762");
  setDvar(@ "hash_15753dcd4cbf487", 1);

  if(level.ztron.dev.var_fd17659ef5557a41) {
    namespace_9b1aa3bb57fcf203::debugmsg("<dev string:xabd>");
    level.ztron.dev.var_fd17659ef5557a41 = 0;
    level notify(#"hash_12d79bc0fed4ee5a");
  } else {
    namespace_9b1aa3bb57fcf203::debugmsg("<dev string:xad4>");
    level.ztron.dev.var_fd17659ef5557a41 = 1;
    level thread function_31efe2395a073871();
    level thread function_bc6af6ee394a0cd0();
  }

  setDvar(@ "bot_disableallai", 1);
}

function private function_6fafa7970dc99ff0() {
  self notify(#"hash_9d142cc8852276bb");
  self endon(#"hash_9d142cc8852276bb");

  while(level.ztron.dev.var_fd17659ef5557a41) {
    waitframe();

    if(!level.ztron || !level.ztron.var_8a9067aa4cd65369) {
      continue;
    }

    room = level.ztron.var_8a9067aa4cd65369;

    switch (room.type) {
      case #"hash_9cbfc152ded8c43":
        level function_707062c377f5e8fe(room);
        break;
      case #"hash_39f2e38de2fe6593":
        level function_8f86fdb70ba67ac6(room);
        break;
      default:
        break;
    }
  }
}

function private function_707062c377f5e8fe(room) {
  if(!isDefined(room.roomtrigger)) {
    return;
  }

  if(room.roomtrigger function_b0b72d20769d0233()) {
    level.ztron.dev.var_a10d64d38e39316e = 1;
  }

  if(!isDefined(level.ztron.dev.var_738ee1290aa3b222)) {
    level.ztron.dev.var_738ee1290aa3b222 = 0;
    level childthread function_aebc985a6e71b5f4();
  }

  level.ztron.dev.var_738ee1290aa3b222 += level.framedurationseconds;

  if(level.ztron.dev.var_738ee1290aa3b222 <= randomintrange(int(60), int(120))) {
    return;
  }

  level notify(#"hash_e937c19bfb7cb725");

  if(level.ztron.dev.var_a10d64d38e39316e) {
    playerindex = randomint(level.players.size);
    p = level.players[playerindex];

    if(isDefined(p)) {
      p namespace_52aba2f352ef9408::teleport_player(room.roomtrigger.origin, p.angles);
    }

    level.ztron.dev.var_738ee1290aa3b222 /= 2;
  }
}

function private function_aebc985a6e71b5f4() {
  self notify(#"hash_78553bcf998ae22f");
  self endon(#"hash_78553bcf998ae22f");
  level waittill(#"bonus_room_expired");
  level.ztron.dev.var_738ee1290aa3b222 = undefined;
  level.ztron.dev.var_a10d64d38e39316e = undefined;
}

function private function_8f86fdb70ba67ac6(room) {
  if(!isDefined(level.ztron.dev.var_5debe7840028c366)) {
    level.ztron.dev.var_5debe7840028c366 = 0;
    level childthread function_6f690421427ed2e8();
    wait 5;
    return;
  }

  level.ztron.dev.var_5debe7840028c366 += level.framedurationseconds;

  if(level.ztron.dev.var_5debe7840028c366 < 1) {
    return;
  }

  level.ztron.dev.var_5debe7840028c366 = 0;

  foreach(player in level.players) {
    if(isDefined(player.ztron.var_4e100954aa68ef98) && randomint(100) < 60) {
      player notify(#"ztron_racing_input_booster");
    }

    if(isDefined(player.ztron.var_d3035cf6583e04fb) && randomint(100) < 8) {
      level notify(#"hash_80159d2dceecdcaa", player);
    }
  }
}

function private function_6f690421427ed2e8() {
  self notify(#"hash_4627fdb738182b28");
  self endon(#"hash_4627fdb738182b28");
  level waittill(#"bonus_room_expired");
  level.ztron.dev.var_5debe7840028c366 = undefined;
}

function private function_cc56d9501f53e78d() {
  if(!level.ztron.var_9b6f9b0f3846ad94) {
    return;
  }

  switch (level.ztron.var_9b6f9b0f3846ad94.name) {
    case #"hash_f6a69f4bf9bd072":
      trigger = namespace_52aba2f352ef9408::function_95ca81ff822c3de4("ritual_shaft_trigger", #targetname);

      if(trigger && trigger function_b0b72d20769d0233() && trigger.isdisabled == 0) {
        trigger notify(#"trigger", level.players[0]);
      }

      wait 2;
      break;
    default:
      break;
  }
}

function function_31efe2395a073871() {
  self notify(#"hash_c1f199ee6ada2f39");
  self endon(#"hash_c1f199ee6ada2f39");

  level endon(#"hash_12d79bc0fed4ee5a", #"ztron_game_is_over");

  while(level.players.size == 0 || !level.ztron.var_f9695c78a52e9ef8) {
    wait 1;
  }

  wait 5;
  var_ace904e8b4bc3ff5 = 1;
  var_64d9ac86bedd4433 = 2;
  var_c1a0e3a07964238c = 26;
  var_92eb74a055fbcd12 = 15;
  level childthread function_6fafa7970dc99ff0();

  while(level.ztron.dev.var_fd17659ef5557a41) {
    waitframe();

    if(isDefined(level.ztron.slayer.var_41aef428e6e941da)) {
      wait 5;

      if(isDefined(level.ztron.slayer.var_41aef428e6e941da)) {
        level.players[0] setOrigin(level.ztron.slayer.var_41aef428e6e941da.origin, 1);
      }
    }

    if(level.ztron.var_9cb1ea9ce77759 || isDefined(level.ztron.var_3678ff7453f3c5cf)) {
      continue;
    }

    if(level.ztron.var_9b6f9b0f3846ad94.var_dfd675191ca19e5f.size > 0) {
      wait 8;

      if(level.ztron.var_9cb1ea9ce77759 || isDefined(level.ztron.var_3678ff7453f3c5cf)) {
        continue;
      }

      if(level.ztron.var_9b6f9b0f3846ad94.var_dfd675191ca19e5f.size > 0) {
        exit = level.ztron.var_9b6f9b0f3846ad94.var_dfd675191ca19e5f[randomint(level.ztron.var_9b6f9b0f3846ad94.var_dfd675191ca19e5f.size)];

        if(isDefined(exit)) {
          exit notify(#"trigger", level.players[0]);
        }
      }
    } else if(isDefined(level.ztron.var_9b6f9b0f3846ad94.var_aeb6275702bb090a)) {
      level notify(#"ztron_teleporter_taken");
    } else {
      function_cc56d9501f53e78d();
    }

    if(!(getdvarint(@ "hash_517fccfd38c46a0", 0) >= 1)) {
      if(level.players.size < 4 && !isDefined(level.ztron.var_8a9067aa4cd65369)) {
        if(randomint(100) < var_c1a0e3a07964238c) {
          var_1357f72a80825d67 = 4 - level.players.size;
          toadd = randomint(var_1357f72a80825d67) + 1;
          bots::spawn_bots(toadd, "<dev string:xaea>");
          wait 1;

          foreach(player in level.players) {
            if(isbot(player)) {
              player.ztron.var_3a0e59b5edb3607a = 1;

              if(level.ztron.var_59cade681289fab && !player.ztron.var_59cade681289fab) {
                player thread function_59cade681289fab(1);
              }
            }
          }

          if(level.currentclientmatchdataid >= 190) {
            level.currentclientmatchdataid = 10;
          }
        }
      }

      if(level.players.size > 1) {
        time = gettime();

        if(randomint(100) < var_92eb74a055fbcd12) {
          valid = [];

          for(i = 1; i < level.players.size; i++) {
            if(isDefined(level.players[i]) && time > level.players[i].birthtime + 15000) {
              valid[valid.size] = level.players[i] getentitynumber();
            }
          }

          if(valid.size != 0) {
            var_e7a586e546b18833 = randomint(valid.size) + 1;

            if(var_e7a586e546b18833 > 0) {
              namespace_9b1aa3bb57fcf203::debugmsg("<dev string:xaf1>" + var_e7a586e546b18833 + "<dev string:xafb>");

              for(i = 0; i < var_e7a586e546b18833; i++) {
                namespace_9b1aa3bb57fcf203::debugmsg("<dev string:xb01>" + valid[i]);
                kick(valid[i]);
              }
            }
          }
        }
      }
    }

    foreach(player in level.players) {
      if(player isufo()) {
        continue;
      }

      if(!isDefined(player.ztron.color)) {
        continue;
      }

      roll = randomint(100);

      if(roll <= 6) {
        player.ztron.var_5c7b8be5ec856295 = 1;
        namespace_9b1aa3bb57fcf203::debugmsg("<dev string:xb0f>" + player.ztron.color + "<dev string:xb18>" + player.ztron.score.bombs);
      }

      player thread function_4e0d4df061f0d52b();
    }

    wait randomfloatrange(var_ace904e8b4bc3ff5, var_64d9ac86bedd4433);

    while(level utility::flag("<dev string:xb39>")) {
      wait 0.25;
    }
  }

}

function function_fd32519ef573aa4f() {
  if(level.ztron.dev.var_fd17659ef5557a41) {
    namespace_9b1aa3bb57fcf203::debugmsg("<dev string:xb4c>");
    level.ztron.dev.var_fd17659ef5557a41 = 0;
    level notify(#"hash_12d79bc0fed4ee5a");
  } else {
    namespace_9b1aa3bb57fcf203::debugmsg("<dev string:xb5e>");
    level.ztron.dev.var_fd17659ef5557a41 = 1;
    level thread function_31efe2395a073871();
    level thread function_bc6af6ee394a0cd0();
  }

  setDvar(@ "bot_disableallai", 1);
}

function function_4e0d4df061f0d52b() {
  self notify(#"hash_da555b3f2586ff3");
  self endon(#"hash_da555b3f2586ff3");
  self endon(#"disconnect");
  level endon(#"hash_12d79bc0fed4ee5a", #"ztron_game_is_over");
  var_93028d20ed9c158a = 0;

  if(self isufo() || self isnoclip()) {
    self.ztron.var_29e08d3ddcf03140 = 0;
    wait 1;
    return;
  }

  if(randomint(100) > 50) {
    var_45c91b497d932ac9 = undefined;

    if(level.ztron.itemdef.spawneditems.size > 0) {
      var_45c91b497d932ac9 = level.ztron.itemdef.spawneditems[randomint(level.ztron.itemdef.spawneditems.size)];
    }

    if(isDefined(var_45c91b497d932ac9)) {
      function_5980f12381ac8e59(var_45c91b497d932ac9.origin);
    }

    return;
  }

  if(var_93028d20ed9c158a == 0) {}

  for(var_93028d20ed9c158a = randomint(7) + 1; var_93028d20ed9c158a; var_93028d20ed9c158a--) {
    if(self isufo() || self isnoclip()) {
      break;
    }

    self.ztron.var_29e08d3ddcf03140 = 1;

    if(self.ztron.var_40578ab5a6caa4dd) {
      self notify(#"hash_f8ba5c76ccda2ee");
    }

    angles = (0, randomint(360), 0);
    self setplayerangles(angles);
    wait 0.5;
  }
}

function function_5980f12381ac8e59(var_b0c94b03a722fc21) {
  self notify(#"hash_25c61df4cbb1b83");
  self endon(#"hash_25c61df4cbb1b83");
  self endon(#"disconnect");
  wait randomfloatrange(0.1, 1);

  if(self isufo() || self isnoclip()) {
    return;
  }

  level thread namespace_9b1aa3bb57fcf203::draw_circle(var_b0c94b03a722fc21 + (0, 0, 20), 30, self.ztron.var_ed1525b77df75588, 1, 1);
  level thread namespace_9b1aa3bb57fcf203::drawline(self.origin + (0, 0, 20), var_b0c94b03a722fc21 + (0, 0, 20), 1, self.ztron.var_ed1525b77df75588);
  yaw = namespace_52aba2f352ef9408::getyaw2d(var_b0c94b03a722fc21, self.origin);
  angles = (0, yaw, 0);
  self setplayerangles(angles);
  self.ztron.var_29e08d3ddcf03140 = 1;

  if(self.ztron.var_40578ab5a6caa4dd) {
    self notify(#"hash_f8ba5c76ccda2ee");
  }

  namespace_9b1aa3bb57fcf203::debugmsg("Bot is boosting at target origin:" + var_b0c94b03a722fc21 + ".Boosts Left:" + self.ztron.score.var_59f1f1595961cbe);
}

function private function_60996593320c0322(var_c7f34dfc716dbe14) {
  var_145a360d76775048 = var_c7f34dfc716dbe14 - 1;

  foreach(p in level.players) {
    if(p.sessionuimemberindex == var_145a360d76775048) {
      return p;
    }
  }
}

function private function_7e3fe1444542e1a4() {
  if(level.players.size < 4) {
    bots::spawn_bots(1, "allies");
  }
}

function private function_7ba509da0203a401(playerindex) {
  p = function_60996593320c0322(playerindex);

  if(p) {
    kick(p getentitynumber());
  }
}

function private function_49bc88f97323838b() {
  function_7ba509da0203a401(2);
}

function private function_49bc87f973238158() {
  function_7ba509da0203a401(3);
}

function private function_49bc8ef9732390bd() {
  function_7ba509da0203a401(4);
}

function private function_2b07fb83ff61cd78(var_c7f34dfc716dbe14) {
  p = function_60996593320c0322(var_c7f34dfc716dbe14);

  if(p) {
    p notify(#"ztron_racing_input_booster");
  }
}

function private function_84c0a6466e397e1() {
  function_2b07fb83ff61cd78(1);
}

function private function_a9fdb3662aee654() {
  function_2b07fb83ff61cd78(2);
}

function private function_94979da61a0b5bff() {
  function_2b07fb83ff61cd78(3);
}

function private function_93fca4ed48a1de2() {
  function_2b07fb83ff61cd78(4);
}

function private function_cab9aee8c8516f8d() {
  targetplayer = level.players[0];

  foreach(player in level.players) {
    if(player != targetplayer) {
      player thread namespace_52aba2f352ef9408::teleport_player(targetplayer.origin);
    }
  }
}