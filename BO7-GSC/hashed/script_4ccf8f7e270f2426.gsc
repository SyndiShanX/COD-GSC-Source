/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4ccf8f7e270f2426.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using script_27623f7ac600060c;
#using script_3a9d7a7cfee99885;
#using script_3b3991e0b89ff57b;
#using script_5560f3066718e34c;
#using script_7af4b8f37e520205;
#using script_7bef99a2b184bfd5;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\scriptable;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\weapon;
#using scripts\mp\calloutmarkerping;
#using scripts\mp\equipment;
#using scripts\mp\loot\common_item;
#using scripts\mp\loot\common_item_weapon;

#namespace magicbox;

function function_bfabc0b272ff94ad(var_9f5077854db7dc66) {
  level thread function_69cfcd34685cc01f();

  utility::flag_init("magicbox_ready");
  level.var_13507d8e1dd3ee3d = currency::function_5449c12bd2faa7f3() ?? #"essence";
  level.var_afd75d0da8d05e42 = currency::function_3200fc9e588e2b6d() ?? 950;
  level.var_c94175b5e96b794c = [];
  level.var_3d89727cba6243b2 = [];
  level.var_1bbb5557537e2c0c = [];
  level.var_e0e84452fe117b5f = [];
  level.var_410b736ba41817c2 = 0;
  level.var_1c98168ff9213851 = 0;
  level.var_3c501ff44580327b = [];
  content_manager::function_3209da123476142f("magicbox", &function_749610c79e1d242c);
  content_manager::function_b22ad8ec92b40d3d("magicbox", &content_manager::function_5d04e50a29a2142c, &function_682f5d6d99881879, &function_905cbfe12b2fdf2);

  if(!level.gamemodebundle.var_c214fc63695cd685) {
    level thread function_5d586b1740b7aed5();
  } else {
    callback::add("ob_content_process_create_script", &function_5d586b1740b7aed5);
  }

  level thread setup_magicbox_weapons(var_9f5077854db7dc66);
  level thread function_5e749fcb0a45ae35();
  callback::add("on_round_end", &on_round_end);
  scriptable::scriptable_addnotifycallback("magicbox_closed", &function_ce3c2b4fbceb83c9);
  level callback::add(#"grenade_fire", &function_53c7d7c6d68a5fc7);
  utility::registersharedfunc(#"zombie", #"hash_d66633c1e4eea8f1", &show_magicbox);
  utility::registersharedfunc(#"zombie", #"hash_ba00127cec14a5b2", &hide_magicbox);
  utility::registersharedfunc(#"zombie", #"hash_9fe34a33a01b0171", &function_dc8a8977c012be38);
  utility::registersharedfunc(#"zombie", #"hash_65a745e533d4f086", &function_e5cb8dcb2a0d3e1);
}

function private function_53c7d7c6d68a5fc7(params) {
  params.grenade endon(#"death", #"explode");
  params.grenade waittill(#"missile_stuck", var_b85242acc18ff917, stuckpart, surfacetype, velocity, position, normal);

  if(isDefined(var_b85242acc18ff917.var_349a0723ed9ac19c)) {
    if(params.grenade.weapon_object.var_25b0062cbe4d9c99 == #"mini_sentry") {
      params.grenade thread function_17734e63c50d455f(var_b85242acc18ff917, position);
      return;
    } else {
      if(!isDefined(var_b85242acc18ff917.var_491d719dca7bae36)) {
        var_b85242acc18ff917.var_491d719dca7bae36 = [];
      }

      var_b85242acc18ff917.var_491d719dca7bae36 = function_5713d46873b29625(var_b85242acc18ff917.var_491d719dca7bae36);
      var_b85242acc18ff917.var_491d719dca7bae36[var_b85242acc18ff917.var_491d719dca7bae36.size] = params.grenade;
      grenade = params.grenade;
    }

    if(var_b85242acc18ff917.var_349a0723ed9ac19c.var_c73496e2485e061c) {
      var_b85242acc18ff917 thread function_2b28deb80b01a5c3();
      return;
    }

    if(var_b85242acc18ff917.interact.var_6365ea93403efebd) {
      if(var_b85242acc18ff917 tagexists("tag_hint")) {
        var_cd5845af0d9109a1 = var_b85242acc18ff917 gettagorigin("tag_hint")[2];

        if(position[2] >= var_cd5845af0d9109a1) {
          grenade thread function_70d12dbf879faf5d(var_b85242acc18ff917);
        }
      }
    }
  }
}

function private function_17734e63c50d455f(var_b85242acc18ff917, position) {
  while(!isDefined(self.turret)) {
    if(!isDefined(self)) {
      return;
    }

    waitframe();
  }

  grenade = self.turret;

  while(!isDefined(grenade.mineid)) {
    waitframe();
  }

  if(!isDefined(var_b85242acc18ff917.var_491d719dca7bae36)) {
    var_b85242acc18ff917.var_491d719dca7bae36 = [];
  }

  var_b85242acc18ff917.var_491d719dca7bae36 = function_5713d46873b29625(var_b85242acc18ff917.var_491d719dca7bae36);
  var_b85242acc18ff917.var_491d719dca7bae36[var_b85242acc18ff917.var_491d719dca7bae36.size] = grenade;

  if(var_b85242acc18ff917.var_349a0723ed9ac19c.var_c73496e2485e061c) {
    var_b85242acc18ff917 thread function_2b28deb80b01a5c3();
    return;
  }

  if(var_b85242acc18ff917.interact.var_6365ea93403efebd) {
    if(var_b85242acc18ff917 tagexists("tag_hint")) {
      var_cd5845af0d9109a1 = var_b85242acc18ff917 gettagorigin("tag_hint")[2];

      if(position[2] >= var_cd5845af0d9109a1) {
        grenade thread function_70d12dbf879faf5d(var_b85242acc18ff917);
      }
    }
  }
}

function private function_70d12dbf879faf5d(var_b85242acc18ff917) {
  self notify(#"hash_abb63f97ddd74883");
  self endon(#"hash_abb63f97ddd74883");
  self notify(#"hash_e3701ace4b44fe80");
  self notify(#"forcedeath");

  if(self.vehicletype == % "veh_mini_sentry") {
    utility::callsharedfunc(#"mini_sentry", #"destroy");

    if(isDefined(self) && isarray(var_b85242acc18ff917.var_491d719dca7bae36)) {
      var_b85242acc18ff917.var_491d719dca7bae36 = arrayremove(var_b85242acc18ff917.var_491d719dca7bae36, self);
    }
  }

  waitframe();

  if(isDefined(self)) {
    if(isDefined(self.var_b914fa7e22321b2a)) {
      self[[self.var_b914fa7e22321b2a]]();
    } else if(isDefined(self) && !self.exploding && !self.isdying) {
      self detonate();
    }
  }

  if(isarray(var_b85242acc18ff917.var_491d719dca7bae36)) {
    var_b85242acc18ff917.var_491d719dca7bae36 = function_5713d46873b29625(var_b85242acc18ff917.var_491d719dca7bae36);
  }
}

function private function_2b28deb80b01a5c3() {
  self endon(#"death");

  if(isarray(self.var_491d719dca7bae36)) {
    foreach(grenade in self.var_491d719dca7bae36) {
      if(isDefined(grenade)) {
        grenade thread function_70d12dbf879faf5d(self);
      }
    }
  }
}

function function_961d9e40f011adae() {
  var_cd16a2e74383ea61 = getactivemapinfobundle();
  var_c6bc87a61cb4cf91 = var_cd16a2e74383ea61.magicboxbundle ?? level.gametypebundle.magicboxbundle ?? level.gamemodebundle.magicboxbundle;
  assert(isDefined(var_c6bc87a61cb4cf91), "<dev string:x24>");
  var_438805ad2b4a9b14 = self.script_modelname ?? level.var_cfa81adfb2d8231c ?? var_c6bc87a61cb4cf91;

  if(isxhashasset(var_438805ad2b4a9b14)) {
    return var_438805ad2b4a9b14;
  }

  return "magicbox:" + var_438805ad2b4a9b14;
}

function function_f4142ab06209d880() {
  return getscriptbundle(function_961d9e40f011adae());
}

function function_72f7be2f9191b13d(var_a796abf65b0bc65b, var_adc2d5ceb162a3b1) {
  if(var_adc2d5ceb162a3b1 == "past") {
    return (var_a796abf65b0bc65b + "Past");
  } else if(var_adc2d5ceb162a3b1 == "future") {
    return (var_a796abf65b0bc65b + "Future");
  }

  return var_a796abf65b0bc65b;
}

function function_69cfcd34685cc01f() {
  utility::flag_wait("<dev string:x7c>");
  devgui::function_9082edeb5db93280("<dev string:x93>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:xa3>", "<dev string:xb9>", &function_6fe2408779419280, 1);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xce>", "<dev string:xea>", &function_88944c7ddcb7d501);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xf8>", "<dev string:x114>", &function_36a8596f743d5e8c);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x128>", "<dev string:x13c>", &function_b473f4691f56f89a);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x14f>", "<dev string:x161>", &function_c294b46f5a28ad4e);
  devgui::function_cd4e263c1f3018ae("<dev string:x172>", "<dev string:x18f>", &function_2398d096a9283156);
  devgui::function_cd4e263c1f3018ae("<dev string:x1a5>", "<dev string:x1c3>", &function_2398d096a9283156);
  devgui::function_cd4e263c1f3018ae("<dev string:x1da>", "<dev string:x1f8>", &function_2398d096a9283156);
  devgui::function_cd4e263c1f3018ae("<dev string:x210>", "<dev string:x23d>", &function_2398d096a9283156);
  devgui::function_cd4e263c1f3018ae("<dev string:x253>", "<dev string:x27a>", &function_e1c2e07b5aab60ea);
  devgui::function_cd4e263c1f3018ae("<dev string:x296>", "<dev string:x2bc>", &function_1a1a7df7e76e0a05);
  function_91a85f5f9f860ab6(level.var_54989577c4e434aa);
  function_91a85f5f9f860ab6(level.var_278a6b84a3269b8c);
  function_91a85f5f9f860ab6(level.var_b29a644f57572450);
  function_91a85f5f9f860ab6(level.var_8b6bf63f61fe01f9);
  function_91a85f5f9f860ab6(level.var_ae71d4cfe02b434e);
  function_91a85f5f9f860ab6(level.var_85de712d04e11e60);
  devgui::function_77df7fe7dd273e10();
}

function function_2398d096a9283156(params) {
  var_6cf84ad3f940f099 = int(params[0]);
  setDvar(@ "hash_5b9243049e98ac25", var_6cf84ad3f940f099);

  if(var_6cf84ad3f940f099 >= 0) {
    minutes = int(var_6cf84ad3f940f099 / 60);
    seconds = var_6cf84ad3f940f099 % 60;
    iprintlnbold("<dev string:x2cc>" + minutes + "<dev string:x2ec>" + seconds + "<dev string:x2ee>");
    return;
  }

  iprintlnbold("<dev string:x2f0>");
}

function function_91a85f5f9f860ab6(var_eb843f2d05a87d06) {
  if(!isDefined(var_eb843f2d05a87d06)) {
    return;
  }

  s_bundle = getscriptbundle(var_eb843f2d05a87d06);

  if(!isDefined(s_bundle)) {
    s_bundle = getscriptbundle(hashcat(%"itemspawnlist:", var_eb843f2d05a87d06));
  }

  if(isarray(s_bundle.itementries)) {
    foreach(var_fcda989fa30f1f51 in s_bundle.itementries) {
      if(!isDefined(var_fcda989fa30f1f51.itemspawnentry)) {
        println("<dev string:x316>" + getxhashsourcename(var_eb843f2d05a87d06) + "<dev string:x337>");
        continue;
      }

      if(!isDefined(var_fcda989fa30f1f51.weight) || var_fcda989fa30f1f51.weight == 0) {
        continue;
      }

      devgui::function_cd4e263c1f3018ae("<dev string:x381>" + common_item::clean_name(var_fcda989fa30f1f51.itemspawnentry), "<dev string:x392>" + common_item::clean_name(var_fcda989fa30f1f51.itemspawnentry), &function_e1c2e07b5aab60ea);
    }
  }

  if(isarray(s_bundle.itemlistentries)) {
    foreach(var_8fe1c40c3cabe229 in s_bundle.itemlistentries) {
      if(!isDefined(var_8fe1c40c3cabe229.itemspawnlist)) {
        println("<dev string:x316>" + getxhashsourcename(var_eb843f2d05a87d06) + "<dev string:x337>");
        continue;
      }

      if(!isDefined(var_8fe1c40c3cabe229.weight) || var_8fe1c40c3cabe229.weight == 0) {
        continue;
      }

      function_91a85f5f9f860ab6(var_8fe1c40c3cabe229.itemspawnlist);
    }
  }
}

function function_e1c2e07b5aab60ea(params) {
  if(params[0] == "<dev string:x3a9>") {
    setDvar(@ "hash_5bf38da5a2eda0c8", "<dev string:x3af>");
    iprintlnbold("<dev string:x3b0>");
    return;
  }

  setDvar(@ "hash_5bf38da5a2eda0c8", params[0]);
  iprintlnbold("<dev string:x3cb>" + params[0]);
}

function function_36a8596f743d5e8c() {
  level.var_5542fc8f8eafa0c0 = !level.var_5542fc8f8eafa0c0;

  if(level.var_5542fc8f8eafa0c0) {
    iprintlnbold("<dev string:x3de>");
    return;
  }

  if(level.var_70c5979783790e1b) {
    iprintlnbold("<dev string:x3f3>");
    return;
  }

  var_6356a5030ce91076 = getscriptbundlefieldvalue(function_961d9e40f011adae(), "<dev string:x416>");

  if(var_6356a5030ce91076) {
    if(!level.var_1c98168ff9213851) {
      iprintlnbold("<dev string:x431>" + function_f3335515689aea95() - level.var_410b736ba41817c2 + "<dev string:x44d>");
    } else {
      iprintlnbold("<dev string:x454>" + function_e3b0708d3db476e7() - level.var_410b736ba41817c2 + "<dev string:x44d>");
    }

    return;
  }

  foreach(var_349a0723ed9ac19c in level.var_1bbb5557537e2c0c) {
    if(!var_349a0723ed9ac19c.var_1c98168ff9213851) {
      iprintlnbold("<dev string:x431>" + function_f3335515689aea95() - var_349a0723ed9ac19c.var_410b736ba41817c2 + "<dev string:x44d>");
      continue;
    }

    iprintlnbold("<dev string:x454>" + function_e3b0708d3db476e7() - var_349a0723ed9ac19c.var_410b736ba41817c2 + "<dev string:x44d>");
  }
}

function function_b473f4691f56f89a() {
  var_554e438baadd7363 = !getdvarint(@ "hash_6965cd369482e004", 1);
  setDvar(@ "hash_6965cd369482e004", var_554e438baadd7363);

  if(var_554e438baadd7363) {
    iprintlnbold("<dev string:x47a>");
    return;
  }

  iprintlnbold("<dev string:x49a>");
}

function function_88944c7ddcb7d501() {
  level.var_70c5979783790e1b = 1;
}

function function_c294b46f5a28ad4e() {
  foreach(var_349a0723ed9ac19c in level.var_1bbb5557537e2c0c) {
    if(isDefined(var_349a0723ed9ac19c.mdl_magicbox) && var_349a0723ed9ac19c.var_f14b2b4820b635e7) {
      origin = var_349a0723ed9ac19c.mdl_magicbox.origin;
      forward = anglesToForward(var_349a0723ed9ac19c.mdl_magicbox.angles);
      right = anglestoright(var_349a0723ed9ac19c.mdl_magicbox.angles);
      var_d6256e22332206c6 = vectortoangles(right);
      var_dfcdb500ce642a84 = origin - 48 * right;

      foreach(player in level.players) {
        entnum = player getentitynumber();

        switch (entnum) {
          case 0:
            var_dfcdb500ce642a84 += 16 * right;
            break;
          case 1:
            var_dfcdb500ce642a84 += 16 * forward;
            break;
          case 2:
            var_dfcdb500ce642a84 -= 16 * right;
            break;
          case 3:
            var_dfcdb500ce642a84 -= 16 * forward;
            break;
          default:
            return;
        }

        player setOrigin(var_dfcdb500ce642a84);
        player setplayerangles(var_d6256e22332206c6);
      }

      break;
    }
  }
}

function private function_1a1a7df7e76e0a05(params) {
  function_c4a68c6c8799c00c();
}

function function_c4a68c6c8799c00c() {
  var_8c9794ab611348a4 = [];
  var_673696949f0af0eb = [];
  var_c5a3e65d44a91680 = 1000;
  round_number = 1;
  inc = 100 / var_c5a3e65d44a91680;
  round_number = 1;

  while(round_number < 40) {
    for(var_eb929f530a91ceb4 = 0; var_eb929f530a91ceb4 < var_c5a3e65d44a91680; var_eb929f530a91ceb4++) {
      var_9a8b871058967fa0 = spawnStruct();
      var_9a8b871058967fa0 function_a1eaa1dc0b25176b(undefined, round_number);

      if(isDefined(var_9a8b871058967fa0.var_182083fc5337ebe9)) {
        var_e883a56cd422913 = getxhashsourcename(var_9a8b871058967fa0.var_182083fc5337ebe9);

        if(!isDefined(var_8c9794ab611348a4[round_number])) {
          var_8c9794ab611348a4[round_number] = [];
        }

        if(!isDefined(var_673696949f0af0eb[round_number])) {
          var_673696949f0af0eb[round_number] = [];
        }

        if(!isDefined(var_8c9794ab611348a4[round_number][var_e883a56cd422913])) {
          var_8c9794ab611348a4[round_number][var_e883a56cd422913] = 0;
        }

        var_8c9794ab611348a4[round_number][var_e883a56cd422913] += inc;
        category = undefined;
        var_6dbea279a7db76a7 = strtok(var_e883a56cd422913, "<dev string:x4bc>");

        for(var_d3a7d92b4bf21df = 0; var_d3a7d92b4bf21df < var_6dbea279a7db76a7.size; var_d3a7d92b4bf21df++) {
          if(var_6dbea279a7db76a7[var_d3a7d92b4bf21df] == "<dev string:x4be>") {
            category = "<dev string:x4c9>";

            for(var_d3a7b92b4bf1d79 = var_d3a7d92b4bf21df + 1; var_d3a7b92b4bf1d79 < var_6dbea279a7db76a7.size; var_d3a7b92b4bf1d79++) {
              category += var_6dbea279a7db76a7[var_d3a7b92b4bf1d79] + "<dev string:x4d5>";
            }
          }
        }

        if(!isDefined(category)) {
          rarities = ["<dev string:x4d7>", "<dev string:x4dd>", "<dev string:x4e2>", "<dev string:x4e9>", "<dev string:x4f0>"];

          if(var_6dbea279a7db76a7.size > 1 && arraycontains(rarities, var_6dbea279a7db76a7[var_6dbea279a7db76a7.size - 1])) {
            category = var_6dbea279a7db76a7[var_6dbea279a7db76a7.size - 1];
          } else {
            for(var_d3a7d92b4bf21df = 0; var_d3a7d92b4bf21df < var_6dbea279a7db76a7.size; var_d3a7d92b4bf21df++) {
              if(var_6dbea279a7db76a7[var_d3a7d92b4bf21df] == "<dev string:x4f6>") {
                category = "<dev string:x4fd>";

                for(var_d3a7b92b4bf1d79 = var_d3a7d92b4bf21df + 1; var_d3a7b92b4bf1d79 < var_6dbea279a7db76a7.size; var_d3a7b92b4bf1d79++) {
                  category += var_6dbea279a7db76a7[var_d3a7b92b4bf1d79] + "<dev string:x4d5>";
                }
              }
            }
          }
        }

        for(var_d3a7d92b4bf21df = 0; var_d3a7d92b4bf21df < var_6dbea279a7db76a7.size; var_d3a7d92b4bf21df++) {
          if(var_6dbea279a7db76a7[var_d3a7d92b4bf21df] == "<dev string:x505>" && var_6dbea279a7db76a7[var_d3a7d92b4bf21df + 1] == "<dev string:x50c>") {
            var_1b8a2a086e4d0732 = var_6dbea279a7db76a7[var_d3a7d92b4bf21df + 2];

            if(var_1b8a2a086e4d0732 == "<dev string:x511>") {
              category = "<dev string:x513>";
              continue;
            }

            if(var_1b8a2a086e4d0732 == "<dev string:x525>") {
              category = "<dev string:x527>";
              continue;
            }

            if(var_1b8a2a086e4d0732 == "<dev string:x53a>") {
              category = "<dev string:x53c>";
              continue;
            }

            if(var_1b8a2a086e4d0732 == "<dev string:x54f>") {
              category = "<dev string:x551>";
              continue;
            }

            category = "<dev string:x562>";
          }
        }

        if(!isDefined(category)) {
          category = "<dev string:x574>";
        }

        if(!isDefined(var_673696949f0af0eb[round_number][category])) {
          var_673696949f0af0eb[round_number][category] = 0;
        }

        var_673696949f0af0eb[round_number][category] += inc;
      }
    }

    waitframe();
    round_number += 5;
  }

  var_96a2eb89edc45304 = [];
  var_a321a95482e90b4e = 0;

  foreach(round_number, var_cbcdbff96268c9a3 in var_673696949f0af0eb) {
    foreach(category, perc in var_cbcdbff96268c9a3) {
      if(!isDefined(var_96a2eb89edc45304[category])) {
        var_96a2eb89edc45304[category] = var_a321a95482e90b4e;
        var_a321a95482e90b4e++;
      }
    }
  }

  var_664dda53b3e8f906 = [];
  var_ae67b853e899c2bc = [];

  foreach(round_number, var_cbcdbff96268c9a3 in var_673696949f0af0eb) {
    var_4e0d5dd355923e8a = [];

    for(var_2024c7d4755c9216 = 0; var_2024c7d4755c9216 < var_a321a95482e90b4e; var_2024c7d4755c9216++) {
      var_4e0d5dd355923e8a[var_2024c7d4755c9216] = 0;
    }

    foreach(category, perc in var_cbcdbff96268c9a3) {
      var_4e0d5dd355923e8a[var_96a2eb89edc45304[category]] = perc;
    }

    var_afec73b6a54579e8 = string(round_number) + "<dev string:x57c>";
    var_3489c5b7073b0352 = string(round_number) + "<dev string:x57e>";

    foreach(count in var_4e0d5dd355923e8a) {
      var_afec73b6a54579e8 += string(count) + "<dev string:x57c>";
      var_3489c5b7073b0352 += string(count) + "<dev string:x583>";
    }

    var_664dda53b3e8f906[var_664dda53b3e8f906.size] = var_afec73b6a54579e8;
    var_ae67b853e899c2bc[var_ae67b853e899c2bc.size] = var_3489c5b7073b0352;
  }

  var_234761f7f3a3cf59 = "<dev string:x586>";
  var_9f36dff792492e3f = "<dev string:x594>";

  for(var_f02def2b081f7a38 = 0; var_f02def2b081f7a38 < var_96a2eb89edc45304.size; var_f02def2b081f7a38++) {
    category = function_f02c63b99c9614c9(var_96a2eb89edc45304, var_f02def2b081f7a38);
    var_234761f7f3a3cf59 += category + "<dev string:x57c>";
    var_9f36dff792492e3f += category + "<dev string:x5a4>";
  }

  filenum = openfile("<dev string:x5a6>", "<dev string:x5b9>");
  fprintln(filenum, var_234761f7f3a3cf59);

  foreach(var_74a8225e476cf38f in var_664dda53b3e8f906) {
    fprintln(filenum, var_74a8225e476cf38f);
  }

  closefile(filenum);
  logstring("<dev string:x5bf>" + var_c5a3e65d44a91680 + "<dev string:x5d3>");
  logstring(var_9f36dff792492e3f);

  foreach(var_74a8225e476cf38f in var_ae67b853e899c2bc) {
    logstring(var_74a8225e476cf38f);
  }

  logstring("<dev string:x607>");
  iprintlnbold("<dev string:x63d>");
}

function function_5d586b1740b7aed5(params) {
  level endon(#"game_ended");
  utility::flag_wait("scriptables_ready");
  level thread function_d81f48f88df7d05d();

  if(utility::flag_exist("zone_setup_finished")) {
    utility::flag_wait("zone_setup_finished");
  }

  var_62638af37653ded7 = utility::getStructArray("content_destination", "variantname");

  foreach(destination in var_62638af37653ded7) {
    function_49f4d3157c8ba98d(destination);
  }

  if(isDefined(level.var_2f699c8203773173)) {
    function_32d641e5e2d224a4();
  }

  var_80fa3110dde576c1 = utility::getStructArray("magicbox_spawn", "script_noteworthy");

  foreach(i, var_402f73d5fdefea1 in var_80fa3110dde576c1) {
    if(!arraycontains(level.var_1bbb5557537e2c0c, var_402f73d5fdefea1)) {
      var_93e4a0a8514ca47e = var_402f73d5fdefea1.targetname ?? "Magic Box Location " + i;

      if(!isDefined(level.var_e0e84452fe117b5f[var_93e4a0a8514ca47e])) {
        level.var_e0e84452fe117b5f[var_93e4a0a8514ca47e] = [];
      }

      level.var_e0e84452fe117b5f[var_93e4a0a8514ca47e][level.var_e0e84452fe117b5f[var_93e4a0a8514ca47e].size] = var_402f73d5fdefea1;
      level.var_1bbb5557537e2c0c[level.var_1bbb5557537e2c0c.size] = var_402f73d5fdefea1;
    }
  }

  if(level.var_1bbb5557537e2c0c.size || level.var_1144a33d375bb935) {
    var_b7e1590dfb926491 = function_f4142ab06209d880();
    var_cd16a2e74383ea61 = getactivemapinfobundle();
    var_673bddc38406ad31 = level.var_6a45d9ce4d5f5e82 ?? var_cd16a2e74383ea61.var_d11b33756104cc3d ?? var_b7e1590dfb926491.var_56dfb8e8df924697;
    assert(isDefined(var_673bddc38406ad31), "<dev string:x65a>" + function_961d9e40f011adae());
    level.var_8da4a65dbf286b46 = level.var_8da4a65dbf286b46 ?? getscriptbundle(var_673bddc38406ad31);
    totalweight = 0;

    foreach(var_c5fb7b9c0ca383b7 in level.var_8da4a65dbf286b46.weaponclassweights) {
      totalweight += var_c5fb7b9c0ca383b7.weight;
      level.var_3d89727cba6243b2[var_c5fb7b9c0ca383b7.weaponclass] = totalweight;
    }

    foreach(var_93e4a0a8514ca47e, var_1bbb5557537e2c0c in level.var_e0e84452fe117b5f) {
      foreach(var_402f73d5fdefea1 in var_1bbb5557537e2c0c) {
        if(var_402f73d5fdefea1 content_manager::function_e0f0562adcd2c071()) {
          var_402f73d5fdefea1.var_93e4a0a8514ca47e = var_93e4a0a8514ca47e;
          var_402f73d5fdefea1 function_ab59e6993557d5b6();
          continue;
        }

        foreach(destination, var_891494a3843052fe in level.var_e0e84452fe117b5f) {
          foreach(var_d850da0d5febbe7c in var_891494a3843052fe) {
            if(var_d850da0d5febbe7c == var_402f73d5fdefea1) {
              level.var_e0e84452fe117b5f[destination] = arrayremove(var_891494a3843052fe, var_d850da0d5febbe7c);
              level.var_1bbb5557537e2c0c = arrayremove(level.var_1bbb5557537e2c0c, var_d850da0d5febbe7c);
            }
          }
        }

        if(isDefined(var_402f73d5fdefea1.target2)) {
          a_clips = getEntArray(var_402f73d5fdefea1.target2, "targetname");

          foreach(clip in a_clips) {
            clip connectpaths();
            clip delete();
          }
        }
      }
    }

    waitframe();

    if(var_b7e1590dfb926491.var_e530993a5997e8fb) {
      return;
    }

    foreach(var_93e4a0a8514ca47e, var_1bbb5557537e2c0c in level.var_e0e84452fe117b5f) {
      if(utility::issharedfuncdefined(#"zombie", #"hash_ba1f273364ecd5ca")) {
        var_a393167b9808bf5b = utility::callsharedfunc(#"zombie", #"hash_ba1f273364ecd5ca", var_1bbb5557537e2c0c);
      }

      if(!isDefined(var_a393167b9808bf5b)) {
        var_1351807dd8cbe3e6 = [];

        if(level.gametypebundle.var_158a0bbfa7870e17) {
          utility::flag_wait_or_timeout("zone_setup_finished", 10);

          foreach(var_d850da0d5febbe7c in var_1bbb5557537e2c0c) {
            if(var_d850da0d5febbe7c.script_flag == "never_start") {
              continue;
            }

            if(utility::callsharedfunc(#"zombie", #"hash_bad01cbc996e3dba", var_d850da0d5febbe7c.origin)) {
              var_1351807dd8cbe3e6 = arraycombineunique(var_1351807dd8cbe3e6, [var_d850da0d5febbe7c]);
            }
          }
        }

        var_1be230eadbb84e94 = [];

        foreach(var_a393167b9808bf5b in var_1bbb5557537e2c0c) {
          if(var_a393167b9808bf5b.script_start) {
            var_1be230eadbb84e94 = arraycombineunique(var_1be230eadbb84e94, [var_a393167b9808bf5b]);
          }
        }

        if(var_1351807dd8cbe3e6.size > 0) {
          var_a393167b9808bf5b = utility::array_random(var_1351807dd8cbe3e6);
        } else if(var_1be230eadbb84e94.size > 0) {
          var_a393167b9808bf5b = utility::array_random(var_1be230eadbb84e94);
        } else {
          var_a393167b9808bf5b = utility::array_random(var_1bbb5557537e2c0c);
        }
      }

      assert(isDefined(var_a393167b9808bf5b), "<dev string:x686>");
      var_a393167b9808bf5b thread function_c872cf3a52cbc8b3(1);
      var_a393167b9808bf5b.var_f14b2b4820b635e7 = 1;

      if(isDefined(level.var_3a91404b9ff1b693)) {
        var_a393167b9808bf5b[[level.var_3a91404b9ff1b693]]();
      }
    }
  }

  utility::flag_set("magicbox_ready");
}

function private function_d81f48f88df7d05d() {
  level endon(#"game_ended");
  utility::flag_wait("common_items_init");
  common_item::function_9c9e4c71569f3ae8(&function_b190a58d96c55ce6);
}

function private function_5e749fcb0a45ae35() {
  level.var_8d848b3dc37f33a9 = [];
  var_b7e1590dfb926491 = function_f4142ab06209d880();

  if(!isDefined(var_b7e1590dfb926491.var_d989f475071a2625)) {
    return;
  }

  foreach(var_47f5684ee282bfa0 in var_b7e1590dfb926491.var_d989f475071a2625) {
    if(!isDefined(var_47f5684ee282bfa0.itementry)) {
      continue;
    }

    level.var_8d848b3dc37f33a9[var_47f5684ee282bfa0.itementry] = {
      #itemmax: var_47f5684ee282bfa0.itemmax, #spawneditems: []
    };
  }
}

function function_6c4ffb8218367c4b(var_827e6c420604dd2, n_count = 1) {
  if(!isDefined(level.var_8d848b3dc37f33a9[var_827e6c420604dd2])) {
    return;
  }

  level.var_8d848b3dc37f33a9[var_827e6c420604dd2].itemmax += n_count;
}

function function_239d5db0d6aabc4c(var_827e6c420604dd2) {
  if(!isDefined(level.var_8d848b3dc37f33a9[var_827e6c420604dd2])) {
    return false;
  }

  level.var_8d848b3dc37f33a9[var_827e6c420604dd2].spawneditems = function_5713d46873b29625(level.var_8d848b3dc37f33a9[var_827e6c420604dd2].spawneditems);
  var_e04e968d3586de35 = level.var_8d848b3dc37f33a9[var_827e6c420604dd2].spawneditems.size;
  var_627ce55983e08a7c = getscriptbundle(var_827e6c420604dd2);

  foreach(player in level.players) {
    if(isalive(player) && player function_a8d6931ced6667c5(var_627ce55983e08a7c)) {
      var_e04e968d3586de35++;
    }
  }

  return level.var_8d848b3dc37f33a9[var_827e6c420604dd2].itemmax <= var_e04e968d3586de35;
}

function function_104dda0cb2a785ee(var_1e6451e203b5ece3) {
  var_420357ec922c43fa = undefined;
  var_a0320f580d08982f = undefined;
  var_a86bcbe6852d23b1 = undefined;

  foreach(var_827e6c420604dd2, var_d18ad1f52988c863 in level.var_8d848b3dc37f33a9) {
    var_627ce55983e08a7c = getscriptbundle(var_827e6c420604dd2);

    if(var_627ce55983e08a7c.ref === var_1e6451e203b5ece3) {
      var_420357ec922c43fa = var_d18ad1f52988c863;
      var_a0320f580d08982f = var_827e6c420604dd2;
      var_a86bcbe6852d23b1 = var_627ce55983e08a7c;
      break;
    }
  }

  if(!var_420357ec922c43fa) {
    return false;
  }

  var_da7cae5e61c475bb = max(var_420357ec922c43fa.itemmax, 1);
  level.var_8d848b3dc37f33a9[var_a0320f580d08982f].spawneditems = function_5713d46873b29625(level.var_8d848b3dc37f33a9[var_a0320f580d08982f].spawneditems);
  var_e04e968d3586de35 = level.var_8d848b3dc37f33a9[var_a0320f580d08982f].spawneditems.size;

  foreach(player in level.players) {
    if(isalive(player) && player function_a8d6931ced6667c5(var_a86bcbe6852d23b1)) {
      var_e04e968d3586de35++;
    }
  }

  return var_da7cae5e61c475bb <= var_e04e968d3586de35;
}

function private function_b190a58d96c55ce6(params) {
  if(isDefined(params.item) && isDefined(params.itembundle)) {
    item_name = common_item::function_e044c3e813daec3a(params.itembundle);

    if(!isDefined(level.var_8d848b3dc37f33a9[item_name])) {
      if(!isDefined(params.spawnoptions.weapon)) {
        return;
      }

      item_name = item_weapon::function_3da93a43aae4473d(params.spawnoptions.weapon.basename, params.spawnoptions.rarity, params.spawnoptions.weapon.variantid);

      if(!(isDefined(item_name) && isDefined(level.var_8d848b3dc37f33a9[item_name]))) {
        return;
      }
    }

    level.var_8d848b3dc37f33a9[item_name].spawneditems[level.var_8d848b3dc37f33a9[item_name].spawneditems.size] = params.item;
  }
}

function setup_magicbox_weapons(var_9f5077854db7dc66) {
  if(isDefined(level.weaponmetadata)) {
    var_cd16a2e74383ea61 = getactivemapinfobundle();
    var_b7e1590dfb926491 = function_f4142ab06209d880();
    level.var_54989577c4e434aa = var_b7e1590dfb926491.weaponitemspawnlist ?? level.weaponmetadata["magicbox_settings"].weaponitemspawnlist;
    level.var_278a6b84a3269b8c = var_cd16a2e74383ea61.var_6498b8ae36b31bc0 ?? var_b7e1590dfb926491.var_7310c70fabf470f9 ?? level.weaponmetadata["magicbox_settings"].var_cdf3904616e50bf8;
    level.var_b29a644f57572450 = var_b7e1590dfb926491.var_10129d1574613abc;
    level.var_8b6bf63f61fe01f9 = var_b7e1590dfb926491.wonderweaponitemspawnlist ?? level.weaponmetadata["magicbox_settings"].wonderweaponitemspawnlist;
    level.var_ae71d4cfe02b434e = var_b7e1590dfb926491.miscitemspawnlist;
    level.var_85de712d04e11e60 = var_cd16a2e74383ea61.var_469602557e792d37 ?? var_b7e1590dfb926491.var_56dea7386526b2c5;
    function_99cb99fedb71b3b2();
    function_8e43becf2ff168b5();
  }

  utility::flag_set("setup_magicbox_weapons");
}

function function_99cb99fedb71b3b2() {
  var_b7e1590dfb926491 = function_f4142ab06209d880();

  if(isDefined(level.var_278a6b84a3269b8c)) {
    var_77994755fc6af2b9 = getscriptbundle(level.var_278a6b84a3269b8c);
  }

  if(isDefined(level.var_b29a644f57572450)) {
    var_c76ba395e678f4c9 = getscriptbundle(level.var_b29a644f57572450);
  }

  if(isDefined(level.var_8b6bf63f61fe01f9)) {
    var_d91f931cb51882ba = getscriptbundle(level.var_8b6bf63f61fe01f9);
  }

  if(isDefined(level.var_ae71d4cfe02b434e)) {
    var_57748a5a033c2d89 = getscriptbundle(level.var_ae71d4cfe02b434e);
  }

  if(isDefined(level.var_85de712d04e11e60)) {
    var_9ade968842806e95 = getscriptbundle(level.var_85de712d04e11e60);
  }

  if(isDefined(var_b7e1590dfb926491.var_a046db76735092e8)) {
    foreach(var_86f37deaf36aa86c in var_b7e1590dfb926491.var_a046db76735092e8) {
      if(isDefined(var_86f37deaf36aa86c.wonderweaponlist) && var_86f37deaf36aa86c.mapname == getxhash(level.mapname)) {
        level.var_8b6bf63f61fe01f9 = var_86f37deaf36aa86c.wonderweaponlist;
        var_d91f931cb51882ba = getscriptbundle(level.var_8b6bf63f61fe01f9);
        break;
      }
    }
  }

  if(isarray(var_77994755fc6af2b9.itementries)) {
    if(!isDefined(level.var_d369ca5ece90f60a)) {
      level.var_d369ca5ece90f60a = [];
    }

    foreach(var_fcda989fa30f1f51 in var_77994755fc6af2b9.itementries) {
      if(!isDefined(var_fcda989fa30f1f51.itemspawnentry)) {
        println("<dev string:x6ac>" + level.var_278a6b84a3269b8c + "<dev string:x337>");
        continue;
      }

      level.var_d369ca5ece90f60a = arraycombineunique(level.var_d369ca5ece90f60a, [var_fcda989fa30f1f51.itemspawnentry]);
    }
  }

  if(isarray(var_c76ba395e678f4c9.itementries)) {
    if(!isDefined(level.var_799d08d7b7ba522e)) {
      level.var_799d08d7b7ba522e = [];
    }

    foreach(var_fcda989fa30f1f51 in var_c76ba395e678f4c9.itementries) {
      if(!isDefined(var_fcda989fa30f1f51.itemspawnentry)) {
        println("<dev string:x6ac>" + level.var_b29a644f57572450 + "<dev string:x337>");
        continue;
      }

      level.var_799d08d7b7ba522e = arraycombineunique(level.var_799d08d7b7ba522e, [var_fcda989fa30f1f51.itemspawnentry]);
    }
  }

  if(isarray(var_d91f931cb51882ba.itementries)) {
    if(!isDefined(level.var_c5111f0d24e5789a)) {
      level.var_c5111f0d24e5789a = [];
    }

    foreach(var_fcda989fa30f1f51 in var_d91f931cb51882ba.itementries) {
      if(!isDefined(var_fcda989fa30f1f51.itemspawnentry)) {
        println("<dev string:x6ac>" + level.var_8b6bf63f61fe01f9 + "<dev string:x337>");
        continue;
      }

      level.var_c5111f0d24e5789a = arraycombineunique(level.var_c5111f0d24e5789a, [var_fcda989fa30f1f51.itemspawnentry]);
    }
  }

  if(isarray(var_57748a5a033c2d89.itementries)) {
    if(!isDefined(level.var_7b6a48d1d8229d18)) {
      level.var_7b6a48d1d8229d18 = [];
    }

    foreach(var_fcda989fa30f1f51 in var_57748a5a033c2d89.itementries) {
      if(!isDefined(var_fcda989fa30f1f51.itemspawnentry)) {
        println("<dev string:x6db>" + level.var_ae71d4cfe02b434e + "<dev string:x337>");
        continue;
      }

      level.var_7b6a48d1d8229d18 = arraycombineunique(level.var_7b6a48d1d8229d18, [var_fcda989fa30f1f51.itemspawnentry]);
    }
  }

  if(isarray(var_9ade968842806e95.itementries)) {
    if(!isDefined(level.var_d46bd3e7f2f3e08e)) {
      level.var_d46bd3e7f2f3e08e = [];
    }

    foreach(var_fcda989fa30f1f51 in var_9ade968842806e95.itementries) {
      if(!isDefined(var_fcda989fa30f1f51.itemspawnentry)) {
        println("<dev string:x6db>" + level.var_85de712d04e11e60 + "<dev string:x337>");
        continue;
      }

      level.var_d46bd3e7f2f3e08e = arraycombineunique(level.var_d46bd3e7f2f3e08e, [var_fcda989fa30f1f51.itemspawnentry]);
    }
  }
}

function function_8e43becf2ff168b5() {
  level.var_c94175b5e96b794c = [];
  function_46f699d4f5fd8dba(level.var_54989577c4e434aa);
  function_46f699d4f5fd8dba(level.var_278a6b84a3269b8c);
  function_46f699d4f5fd8dba(level.var_b29a644f57572450);
  function_46f699d4f5fd8dba(level.var_ae71d4cfe02b434e);

  if(!level.var_641b7c91f663ea4f) {
    function_46f699d4f5fd8dba(level.var_8b6bf63f61fe01f9);
  }

  if(!isDefined(level.var_c94175b5e96b794c) || level.var_c94175b5e96b794c.size == 0) {
    assertmsg("<dev string:x70b>");
  }

  foreach(var_757fdb560c65df00 in level.var_c94175b5e96b794c) {
    assert(isDefined(var_757fdb560c65df00), "<dev string:x72d>");
  }
}

function function_b787d845dbbfa18e() {
  function_8e43becf2ff168b5();
  var_d91f931cb51882ba = getscriptbundle(hashcat(%"itemspawnlist:", level.var_8b6bf63f61fe01f9));

  if(isarray(var_d91f931cb51882ba.itementries)) {
    level.var_c5111f0d24e5789a = [];

    foreach(var_fcda989fa30f1f51 in var_d91f931cb51882ba.itementries) {
      if(!isDefined(var_fcda989fa30f1f51.itemspawnentry)) {
        continue;
      }

      level.var_c5111f0d24e5789a = arraycombineunique(level.var_c5111f0d24e5789a, [var_fcda989fa30f1f51.itemspawnentry]);
    }
  }

  devgui::function_9082edeb5db93280("<dev string:x93>");
  function_91a85f5f9f860ab6(level.var_8b6bf63f61fe01f9);
  devgui::function_77df7fe7dd273e10();
}

function function_46f699d4f5fd8dba(var_eb843f2d05a87d06) {
  if(!isDefined(var_eb843f2d05a87d06)) {
    return;
  }

  s_bundle = getscriptbundle(var_eb843f2d05a87d06);

  if(!isDefined(s_bundle) && isstring(var_eb843f2d05a87d06)) {
    s_bundle = getscriptbundle(hashcat(%"itemspawnlist:", var_eb843f2d05a87d06));
  }

  if(isarray(s_bundle.itementries)) {
    foreach(var_fcda989fa30f1f51 in s_bundle.itementries) {
      if(!isDefined(var_fcda989fa30f1f51.itemspawnentry)) {
        println("<dev string:x316>" + var_eb843f2d05a87d06 + "<dev string:x337>");
        continue;
      }

      if(!isDefined(var_fcda989fa30f1f51.weight) || var_fcda989fa30f1f51.weight == 0) {
        continue;
      }

      var_e42faf2869bf56b9 = getscriptbundle(var_fcda989fa30f1f51.itemspawnentry);

      if(!isDefined(var_e42faf2869bf56b9.ref)) {
        continue;
      }

      item_name = getxhashasset(var_e42faf2869bf56b9.ref);

      if(getdvarint(@ "hash_fc74f94143cf660f", 1)) {
        level.var_c94175b5e96b794c[item_name] = var_e42faf2869bf56b9.worldmodel ?? "tag_origin";
        continue;
      }

      if(isDefined(var_e42faf2869bf56b9.worldmodel)) {
        level.var_c94175b5e96b794c[item_name] = var_e42faf2869bf56b9.worldmodel;
      }
    }
  }

  if(isarray(s_bundle.itemlistentries)) {
    foreach(var_8fe1c40c3cabe229 in s_bundle.itemlistentries) {
      if(!isDefined(var_8fe1c40c3cabe229.weight) || var_8fe1c40c3cabe229.weight == 0) {
        continue;
      }

      if(isDefined(var_8fe1c40c3cabe229.itemspawnlist)) {
        function_46f699d4f5fd8dba(var_8fe1c40c3cabe229.itemspawnlist);
      }
    }
  }
}

function function_49f4d3157c8ba98d(destination) {
  foreach(location in destination.locations) {
    var_ca27c2d35d7a1248 = location.instances["magicbox"];

    if(isDefined(var_ca27c2d35d7a1248)) {
      foreach(instance in var_ca27c2d35d7a1248.versions) {
        content_manager::function_67e4b7678fb21e11(instance);
      }
    }
  }
}

function function_32d641e5e2d224a4() {
  a_spawn_points = [];
  var_aa72fc23f7515d32 = utility::getStructArray("content_struct", "variantname");

  foreach(struct in var_aa72fc23f7515d32) {
    if(struct.content_key == "magicbox_spawn") {
      a_spawn_points = arraycombineunique(a_spawn_points, [struct]);
    }
  }

  var_612cc3eb25889394 = utility::getStructArray("magicbox_spawn", "script_noteworthy");

  foreach(var_402f73d5fdefea1 in var_612cc3eb25889394) {
    a_spawn_points = arraycombineunique(a_spawn_points, [var_402f73d5fdefea1]);
  }

  if(isDefined(level.var_37ee95c5464d47be)) {
    a_spawn_points = [[level.var_37ee95c5464d47be]]("magicbox", a_spawn_points);
  }

  foreach(spawn_point in a_spawn_points) {
    region = [[level.var_2f699c8203773173]](spawn_point.origin);

    if(isDefined(region)) {
      if(isstruct(region)) {
        var_e5a471e55e5d9920 = region.name;
      } else {
        var_e5a471e55e5d9920 = region;
      }

      if(!isDefined(level.var_e0e84452fe117b5f[var_e5a471e55e5d9920])) {
        level.var_e0e84452fe117b5f[var_e5a471e55e5d9920] = [];
      }

      level.var_e0e84452fe117b5f[var_e5a471e55e5d9920] = arraycombineunique(level.var_e0e84452fe117b5f[var_e5a471e55e5d9920], [spawn_point]);
      level.var_1bbb5557537e2c0c = arraycombineunique(level.var_1bbb5557537e2c0c, [spawn_point]);
    }
  }

  callback::callback("ob_mysteryboxes_create_script_done");
}

function private function_749610c79e1d242c(instance) {
  var_5020a2bdb0452018 = instance.var_1d6cddfc47031bff["magicbox_spawn"];

  if(!isarray(var_5020a2bdb0452018)) {
    return;
  }

  var_93e4a0a8514ca47e = instance.location.destination.targetname;
  level.var_1bbb5557537e2c0c = arraycombineunique(level.var_1bbb5557537e2c0c, var_5020a2bdb0452018);
  level.var_e0e84452fe117b5f[var_93e4a0a8514ca47e] = var_5020a2bdb0452018;
}

function function_ab59e6993557d5b6() {
  if(!arraycontains(level.var_1bbb5557537e2c0c, self)) {
    var_93e4a0a8514ca47e = self.targetname ?? "Magic Box Location " + level.var_1bbb5557537e2c0c.size;

    if(!isDefined(level.var_e0e84452fe117b5f[var_93e4a0a8514ca47e])) {
      level.var_e0e84452fe117b5f[var_93e4a0a8514ca47e] = [];
    }

    level.var_e0e84452fe117b5f[var_93e4a0a8514ca47e][level.var_e0e84452fe117b5f[var_93e4a0a8514ca47e].size] = self;
    level.var_1bbb5557537e2c0c[level.var_1bbb5557537e2c0c.size] = self;
  }

  s_bundle = function_f4142ab06209d880();

  if(getDvar(@ "hash_c54cb1665ac3afb6", "") != "") {
    self.var_16c78d02bcf00cbc = getDvar(@ "hash_c54cb1665ac3afb6");
  }

  if(!isDefined(self.mdl_magicbox)) {
    var_1406e51ed2e7fc94 = function_72f7be2f9191b13d("model", self.script_parameters);
    var_1479f07b528e4ff7 = getscriptbundlefieldvalue(function_961d9e40f011adae(), var_1406e51ed2e7fc94);

    if(isDefined(s_bundle.model) && !isDefined(self.var_16c78d02bcf00cbc)) {
      self.mdl_magicbox = content_manager::spawn_script_model(self, var_1479f07b528e4ff7, 1, 1);
    } else {
      self.mdl_magicbox = spawnscriptable(self.var_16c78d02bcf00cbc, self.origin, self.angles);
    }
  }

  self.mdl_magicbox setnodeploy(1);

  if(!isDefined(self.script_currency)) {
    self.script_currency = level.var_13507d8e1dd3ee3d;
  }

  if(!isDefined(self.radius)) {
    self.radius = 80;
  }

  if(!isDefined(self.script_cost)) {
    self.script_cost = level.var_afd75d0da8d05e42;
  }

  self.var_410b736ba41817c2 = 0;
  self.var_1c98168ff9213851 = 0;
  assert(isDefined(s_bundle.var_982ed114d477beb0) && isDefined(s_bundle.var_42ce210854a6b3b1), "<dev string:x765>");
  self.var_bcdca63e5691f715 = s_bundle.var_982ed114d477beb0;
  self.var_f57236aa9220f37e = s_bundle.var_42ce210854a6b3b1;
  self.var_af3e99e010c46605 = s_bundle.var_9a0a55bbe0b5f083;
  self.var_86a7a0016a5e7d3d = s_bundle.var_29067727e2acffa7;
  self.var_98e6484f88342f04 = s_bundle.objectiveicon;
  self.var_799bdecb01eaf2 = s_bundle.var_38acce84763092b6;
  self.var_3c2514205dd47251 = s_bundle.var_ffba0987b7a8a418;
  self.var_d9574a179687fbd5 = s_bundle.var_f6222b001103654;
  self.var_5388b359bbe47fbe = s_bundle.var_77d7cc7e1abf495d;

  if(!isDefined(self.mdl_magicbox.interact)) {
    self.mdl_magicbox.interact = interaction::register_interact(self.mdl_magicbox, self.radius, &function_dc8a8977c012be38, undefined, undefined, undefined, undefined, "HINT_BUTTON");
    self.mdl_magicbox.interact interaction::function_316e9b54139e4683(&function_c8c676b5313274);
    self.mdl_magicbox.interact setusefov(80);
  }

  if(self.mdl_magicbox.interact tagexists("tag_hint")) {
    self.mdl_magicbox.interact sethinttag("tag_hint");
  }

  self.icon = s_bundle.objectiveicon;
  self.mdl_magicbox.interact.var_349a0723ed9ac19c = self;
  self.mdl_magicbox thread function_18eef21819174f94();

  if(!self.mdl_magicbox callback::exists(#"on_ping", &function_13762399e2ab283f)) {
    self.mdl_magicbox callback::add(#"on_ping", &function_13762399e2ab283f);
  }

  hide_magicbox(1);
  utility::callsharedfunc(#"scriptable", #"hash_10d5e3bb8a551724", self.mdl_magicbox, "icon", 0);
  callback::callback(#"hash_ad40d2adc92426c");
}

function function_13762399e2ab283f(params) {
  thread calloutmarkerping::function_3c501da3379eca0a(params.player, params.pingindex, undefined, ["death", "delete_magicbox_pings"]);
}

function private function_18eef21819174f94() {
  self notify(#"hash_9c523ad313f07700");
  self endon(#"hash_9c523ad313f07700");
  var_3f8d9d22e4f9ac4c = self.origin;
  self waittill(#"death");
  logstring("====Magic Box Deleted at location " + var_3f8d9d22e4f9ac4c);
}

function hide_magicbox(b_immediate, var_c9120d51fd7baa41) {
  self notify(#"hash_ddfdafddc7c57f89");
  self endon(#"hash_ddfdafddc7c57f89");

  if(isDefined(self.var_7a56e95c47567b86)) {
    self.var_7a56e95c47567b86 delete();
  }

  if(isDefined(self.mdl_magicbox)) {
    self.mdl_magicbox endon(#"death");
    level endon(#"run_fire_sale");

    while(self.mdl_magicbox.interact.var_6365ea93403efebd) {
      waitframe();
    }

    self.mdl_magicbox.interact setusableenabled(0);
    self.var_9870f882980ab31b = undefined;

    if(b_immediate) {
      if(var_c9120d51fd7baa41) {
        self.mdl_magicbox setscriptablepartstate("audio_oneshots", "firesale_disappear");
      }

      self.mdl_magicbox setscriptablepartstate("base", "hide");
      var_686b393983312ad9 = self.mdl_magicbox utility::function_7c10ea82c1e305b8("model_and_collision", "hide");

      if(var_686b393983312ad9 && isent(self.mdl_magicbox)) {
        self.mdl_magicbox notsolid();
      }
    } else {
      var_4769670347177e3d = self.mdl_magicbox getscriptablepartstate("base");

      if(var_4769670347177e3d != "hide" && var_4769670347177e3d != "leaving") {
        self.mdl_magicbox setscriptablepartstate("base", "leaving");
      }
    }

    self.mdl_magicbox thread function_2b28deb80b01a5c3();

    if(isDefined(level.var_a681fe81093a1924)) {
      self.mdl_magicbox thread[[level.var_a681fe81093a1924]](0);
    } else {
      self.mdl_magicbox setscriptablepartstate("beam", "off");
    }

    self.mdl_magicbox utility::function_7c10ea82c1e305b8("plinth", "off");
    self.mdl_magicbox setscriptablepartstate("icon", "hidden");
    self.mdl_magicbox notify(#"delete_magicbox_pings");
  }
}

function show_magicbox(b_immediate, var_c9120d51fd7baa41) {
  self notify(#"hash_fab2c9093b579a97");
  self endon(#"hash_fab2c9093b579a97");

  if(isDefined(self.mdl_magicbox)) {
    self.var_9870f882980ab31b = 1;

    if(b_immediate) {
      self.mdl_magicbox setscriptablepartstate("base", "closed");
      self.mdl_magicbox.interact function_de48127d5b3b7e8c();
    } else {
      self.mdl_magicbox setscriptablepartstate("base", "arriving");
      self.mdl_magicbox.interact utility::delaythread(5, &function_de48127d5b3b7e8c);
    }

    if(isDefined(level.var_a681fe81093a1924)) {
      self.mdl_magicbox thread[[level.var_a681fe81093a1924]](1);
    } else {
      self.mdl_magicbox setscriptablepartstate("beam", "on");
    }

    self.mdl_magicbox utility::function_7c10ea82c1e305b8("plinth", "on");

    if(isent(self.mdl_magicbox)) {
      self.mdl_magicbox solid();
    }

    self.mdl_magicbox utility::function_7c10ea82c1e305b8("model_and_collision", "default");
    self.mdl_magicbox setscriptablepartstate("icon", "active");

    if(!isDefined(self.var_7a56e95c47567b86)) {
      self.var_7a56e95c47567b86 = utility::callsharedfunc(#"zombie", #"hash_896b88a46f6a4c15", "magicbox");
    }

    callback::callback(#"hash_1476c6ebca52a63f");
  }
}

function private function_c872cf3a52cbc8b3(b_immediate, var_c9120d51fd7baa41) {
  level endon(#"game_ended");
  self.mdl_magicbox utility::ent_flag_wait("minimap_floor_setup_complete");
  show_magicbox(b_immediate, var_c9120d51fd7baa41);
}

function function_de48127d5b3b7e8c() {
  if(!self.var_349a0723ed9ac19c utility::ent_flag("magicbox_weapon_roulette_active") && !self.var_349a0723ed9ac19c.var_9e211bca8759c579) {
    self setusableenabled(1);
  }
}

function private function_c8c676b5313274(usable, player) {
  if(isDefined(player) && isDefined(usable) && !player.interactions_disabled && !player.var_432159241a2f9367) {
    if(isDefined(usable.interact.var_349a0723ed9ac19c)) {
      magicbox = usable.interact.var_349a0723ed9ac19c;
      var_6cd1e2aa39de9797 = "";
      var_978e270442a0b4a8 = "";
      var_776a268784e089af = magicbox.var_799bdecb01eaf2;
      var_2fa19b99f8af8db = 1;
      buttoncallout = magicbox.var_5388b359bbe47fbe;
      cost = player function_e034b4cbe8f5aed6(magicbox.script_cost, magicbox);
      is_locked = 0;

      if(utility::issharedfuncdefined(#"zombie", #"hash_94c031f0ec7f54c7")) {
        [is_locked, var_9dbce52395364d1d, var_6f8481a51699cef] = utility::callsharedfunc(#"zombie", #"hash_94c031f0ec7f54c7", magicbox);
      }

      if(is_locked) {
        buttoncallout = var_9dbce52395364d1d;

        if(!player currency::function_a1686337d9f29f1f(magicbox.script_currency, cost)) {
          var_978e270442a0b4a8 = var_6f8481a51699cef;
          var_2fa19b99f8af8db = 0;
        }
      } else if(player currency::function_a1686337d9f29f1f(magicbox.script_currency, cost)) {
        var_6cd1e2aa39de9797 = magicbox.var_bcdca63e5691f715;
      } else {
        var_6cd1e2aa39de9797 = magicbox.var_f57236aa9220f37e;
        var_978e270442a0b4a8 = magicbox.var_d9574a179687fbd5;
        var_776a268784e089af = magicbox.var_3c2514205dd47251;
        var_2fa19b99f8af8db = 0;
      }

      return {
        #interactable: var_2fa19b99f8af8db, #var_d3e5c3e8160e26e1: cost, #var_776a268784e089af: magicbox.var_799bdecb01eaf2, #buttoncallout: buttoncallout, #icon: magicbox.var_98e6484f88342f04, #aux_text: var_978e270442a0b4a8, #description: magicbox.var_86a7a0016a5e7d3d, #title: magicbox.var_af3e99e010c46605, #params: [cost], #string: var_6cd1e2aa39de9797, #type: "HINT_BUTTON"};
    }
  }

  return {
    #string: &"", #type: "HINT_NOICON"};
}

function firesale_start() {
  level notify(#"hash_bc1b7ff017a8cd87");
  level endon(#"hash_bc1b7ff017a8cd87");

  if(isDefined(level.var_38c8e837d5227f73)) {
    self[[level.var_38c8e837d5227f73]]();
  }

  foreach(var_349a0723ed9ac19c in level.var_1bbb5557537e2c0c) {
    if(!isDefined(var_349a0723ed9ac19c.mdl_magicbox)) {
      continue;
    }

    if(isDefined(level.timetravel.timeline.name) && isDefined(var_349a0723ed9ac19c.script_parameters) && var_349a0723ed9ac19c.script_parameters != level.timetravel.timeline.name) {
      continue;
    }

    if(var_349a0723ed9ac19c.var_c5f5d57861834358) {
      continue;
    }

    if(isDefined(var_349a0723ed9ac19c.mdl_magicbox)) {
      var_349a0723ed9ac19c.mdl_magicbox setscriptablepartstate("firesale_audio", "activate");
    }

    if(!isDefined(var_349a0723ed9ac19c.var_efb81cce3516fda)) {
      var_349a0723ed9ac19c.var_efb81cce3516fda = var_349a0723ed9ac19c.script_cost;
      var_349a0723ed9ac19c.script_cost = currency::function_9d7a071b627c20d9() ?? 10;
    }

    if(!var_349a0723ed9ac19c.var_f14b2b4820b635e7 && !var_349a0723ed9ac19c.var_9870f882980ab31b) {
      var_349a0723ed9ac19c show_magicbox();
      continue;
    }

    if(utility::flag("magicbox_moving")) {
      if(var_349a0723ed9ac19c.var_f14b2b4820b635e7) {
        var_349a0723ed9ac19c.var_1c98168ff9213851--;
        level.var_1c98168ff9213851--;
      }

      if(isDefined(var_349a0723ed9ac19c.var_aaebed696583903c)) {
        var_349a0723ed9ac19c.var_aaebed696583903c delete();
      }

      var_349a0723ed9ac19c.mdl_magicbox function_433f50cee49f0757();
      var_349a0723ed9ac19c show_magicbox(1);
    }

    var_349a0723ed9ac19c.mdl_magicbox.interact function_de48127d5b3b7e8c();
  }

  utility::flag_clear("magicbox_moving");
  utility::flag_waitopen("powerup_fire_sale_active");

  foreach(var_349a0723ed9ac19c in level.var_1bbb5557537e2c0c) {
    var_349a0723ed9ac19c thread function_593e5d172cd1dd27();
  }
}

function function_6d085c8f7f79538d() {
  foreach(var_349a0723ed9ac19c in level.var_1bbb5557537e2c0c) {
    if(isDefined(var_349a0723ed9ac19c.mdl_magicbox)) {
      var_349a0723ed9ac19c.mdl_magicbox setscriptablepartstate("firesale_audio", "10_seconds_left");
    }
  }
}

function private function_593e5d172cd1dd27() {
  if(!self.var_f14b2b4820b635e7) {
    hide_magicbox(1, 1);
  }

  if(isDefined(self.var_efb81cce3516fda)) {
    self.script_cost = self.var_efb81cce3516fda;
    self.var_efb81cce3516fda = undefined;

    if(self.var_f14b2b4820b635e7) {
      if(isDefined(self.mdl_magicbox.interact)) {
        if(self.var_9e211bca8759c579) {
          self.mdl_magicbox.interact setusableenabled(0);
        } else {
          self.mdl_magicbox.interact function_de48127d5b3b7e8c();
        }
      }

      if(isDefined(level.var_3a91404b9ff1b693)) {
        self[[level.var_3a91404b9ff1b693]]();
      }
    }
  }
}

function function_fffa70799bd5381e() {
  if(!soundexists("dx_ob_joav_oban_oann_abox")) {
    return;
  }

  wait 2;
  var_6e65d36d160ec212 = getplayersinradius(self.var_aaebed696583903c.origin, 2500);

  foreach(player in var_6e65d36d160ec212) {
    self.var_aaebed696583903c playsoundtoplayer("dx_ob_joav_oban_oann_abox", player, self.var_aaebed696583903c);
  }
}

function function_193ed9e2a7303c24(var_6967abf8cd24a23f) {
  level.var_e28fc9c2ccfdfe06 = var_6967abf8cd24a23f;
}

function function_69dbb1d398532e24() {
  level endon(#"powerup_fire_sale_active");
  self endon(#"stop_moving");
  utility::flag_set("magicbox_moving");
  self.var_1c98168ff9213851++;
  level.var_1c98168ff9213851++;

  if(isDefined(self.mdl_magicbox.interact)) {
    self.mdl_magicbox.interact.var_6365ea93403efebd = undefined;
  }

  self.var_c73496e2485e061c = 1;
  level.var_70c5979783790e1b = undefined;

  if(isDefined(self.mdl_magicbox)) {
    self.mdl_magicbox utility::function_7c10ea82c1e305b8("audio_oneshots", level.var_e28fc9c2ccfdfe06 ?? "bunny_sound");
  }

  thread function_fffa70799bd5381e();

  if(!isDefined(level._effect["magic_box_bunny_fly_away_fx"])) {
    var_1d17203dd7783b1d = getscriptbundlefieldvalue(function_961d9e40f011adae(), "magicBoxJokerVFX");
    assert(isDefined(var_1d17203dd7783b1d), "<dev string:x79a>");
    level._effect["magic_box_bunny_fly_away_fx"] = loadfxasset(var_1d17203dd7783b1d);
  }

  waitframe();
  playFXOnTag(utility::getfx("magic_box_bunny_fly_away_fx"), self.var_aaebed696583903c, getscriptbundlefieldvalue(function_961d9e40f011adae(), "magicBoxJokerModelVFXTag") ?? "tag_origin");
  var_d6ace126b1edd698 = function_72f7be2f9191b13d("magicBoxJokerFlyAwayType", self.script_parameters);
  var_d36b7ae7f812c693 = getscriptbundlefieldvalue(function_961d9e40f011adae(), var_d6ace126b1edd698);

  if(var_d36b7ae7f812c693 == "FlyVertical") {
    wait 3;

    if(isDefined(self.mdl_magicbox)) {
      var_1ea0799cfac16dfd = self.mdl_magicbox.origin + anglestoup(self.mdl_magicbox.angles) * 500;
    } else {
      var_1ea0799cfac16dfd = self.origin + anglestoup(self.angles) * 500;
    }

    self.var_aaebed696583903c moveTo(var_1ea0799cfac16dfd, 4, 3);
    self.var_aaebed696583903c waittill(#"movedone");
  } else if(var_d36b7ae7f812c693 == "SpinningYaw") {
    wait 2;
    var_1ea0799cfac16dfd = self.var_e2fc5f6c80eed3d2;
    var_93e4c198656b5ba6 = 5;
    var_63e477e32545e2be = gettime();
    var_1e66e3dc6a65e71e = gettime() + var_93e4c198656b5ba6 * 1000;
    var_8c735ff7ce792152 = 0.5;

    while(gettime() < var_1e66e3dc6a65e71e) {
      var_4aecf4a42bd3345b = (gettime() - var_63e477e32545e2be) / 1000;

      if(var_4aecf4a42bd3345b > 4) {
        var_8c735ff7ce792152 = 0.25;
      } else if(var_4aecf4a42bd3345b > 3) {
        var_8c735ff7ce792152 = 0.4;
      } else if(var_4aecf4a42bd3345b > 2) {
        var_8c735ff7ce792152 = 0.55;
      } else if(var_4aecf4a42bd3345b > 1) {
        var_8c735ff7ce792152 = 0.75;
      } else {
        var_8c735ff7ce792152 = 1;
      }

      self.var_aaebed696583903c rotateYaw(360, var_8c735ff7ce792152);
      wait var_8c735ff7ce792152 - 0.05;
    }

    var_8c735ff7ce792152 = 0.25;
    self.var_aaebed696583903c rotateYaw(360, var_8c735ff7ce792152);
    self.var_aaebed696583903c moveTo(var_1ea0799cfac16dfd, var_8c735ff7ce792152);
    wait var_8c735ff7ce792152;
  } else {
    var_1ea0799cfac16dfd = self.var_aaebed696583903c.origin;
    wait 4;
  }

  if(!isDefined(level._effect["magic_box_bunny_disappear_fx"])) {
    var_13e3fae800bb834f = getscriptbundlefieldvalue(function_961d9e40f011adae(), "magicBoxJokerDisappearVFX");
    assert(isDefined(var_13e3fae800bb834f), "<dev string:x7da>");
    level._effect["magic_box_bunny_disappear_fx"] = loadfxasset(var_13e3fae800bb834f);
  }

  playFX(utility::getfx("magic_box_bunny_disappear_fx"), self.var_aaebed696583903c.origin);
  self.var_aaebed696583903c delete();
  hide_magicbox();

  while(isDefined(self.mdl_magicbox) && self.mdl_magicbox getscriptablepartstate("base", 1) == "leaving") {
    waitframe();
  }

  self notify(#"magicbox_left");
  self.var_f14b2b4820b635e7 = undefined;
  hide_magicbox(1);

  if(!getscriptbundlefieldvalue(function_961d9e40f011adae(), #"hash_5285d25fff0ac97f")) {
    var_79387de0bdfb519f = 0;

    if(isDefined(level.var_8734476d4fee1150)) {
      if(isDefined(level.var_e0e84452fe117b5f[self.var_93e4a0a8514ca47e])) {
        foreach(var_349a0723ed9ac19c in level.var_e0e84452fe117b5f[self.var_93e4a0a8514ca47e]) {
          if(var_349a0723ed9ac19c == level.var_8734476d4fee1150) {
            var_349a0723ed9ac19c show_magicbox();
            var_349a0723ed9ac19c.var_f14b2b4820b635e7 = 1;
            var_79387de0bdfb519f = 1;

            if(isDefined(level.var_3a91404b9ff1b693)) {
              var_349a0723ed9ac19c[[level.var_3a91404b9ff1b693]]();
            }

            level.var_8734476d4fee1150 = undefined;
            break;
          }
        }
      }

      if(!var_79387de0bdfb519f) {
        assertmsg("<dev string:x824>");
        level.var_8734476d4fee1150 = undefined;
      }
    }

    if(!var_79387de0bdfb519f && isDefined(level.var_e0e84452fe117b5f[self.var_93e4a0a8514ca47e])) {
      level.var_e0e84452fe117b5f[self.var_93e4a0a8514ca47e] = arrayrandomize(level.var_e0e84452fe117b5f[self.var_93e4a0a8514ca47e]);

      foreach(var_349a0723ed9ac19c in level.var_e0e84452fe117b5f[self.var_93e4a0a8514ca47e]) {
        if(var_349a0723ed9ac19c.mdl_magicbox != self.mdl_magicbox && (!isDefined(var_349a0723ed9ac19c.script_flag) || level utility::flag(var_349a0723ed9ac19c.script_flag))) {
          if(isDefined(level.timetravel.timeline)) {
            if(var_349a0723ed9ac19c.script_parameters != level.timetravel.timeline.name) {
              continue;
            }
          }

          var_349a0723ed9ac19c show_magicbox();
          var_349a0723ed9ac19c.var_f14b2b4820b635e7 = 1;
          var_79387de0bdfb519f = 1;

          if(isDefined(level.var_3a91404b9ff1b693)) {
            var_349a0723ed9ac19c[[level.var_3a91404b9ff1b693]]();
          }

          break;
        }
      }
    }

    if(!var_79387de0bdfb519f) {
      thread function_dd2026d5df39bc4d();
    }
  }

  self.var_c73496e2485e061c = undefined;
  utility::flag_clear("magicbox_moving");
}

function function_dd2026d5df39bc4d() {
  wait 60;
  show_magicbox();
  self.var_f14b2b4820b635e7 = 1;
}

function function_dc8a8977c012be38(player, var_8f4a56a1c5cf9691 = 0, var_7ebb207442edf8c0 = 0) {
  if(player.interactions_disabled) {
    return;
  }

  if(self.var_6365ea93403efebd) {
    return;
  }

  if(player.var_432159241a2f9367) {
    return;
  }

  if(!var_7ebb207442edf8c0 && !utility::flag("powerup_fire_sale_active") && !self.var_349a0723ed9ac19c.var_f14b2b4820b635e7) {
    return;
  }

  if(!var_8f4a56a1c5cf9691) {
    if(isDefined(player) && isDefined(self.var_349a0723ed9ac19c.script_currency) && isDefined(self.var_349a0723ed9ac19c.script_cost)) {
      cost = player function_e034b4cbe8f5aed6(self.var_349a0723ed9ac19c.script_cost, self.var_349a0723ed9ac19c);

      if(!player currency::attempt_purchase(self.var_349a0723ed9ac19c.script_currency, cost, undefined, undefined, #"magicbox")) {
        return;
      }
    }
  }

  if(utility::issharedfuncdefined(#"zombie", #"hash_94c031f0ec7f54c7")) {
    [is_locked, hint, string] = utility::callsharedfunc(#"zombie", #"hash_94c031f0ec7f54c7", self.var_349a0723ed9ac19c);

    if(is_locked) {
      if(utility::issharedfuncdefined(#"zombie", #"hash_d742108a4f8fc408")) {
        utility::callsharedfunc(#"zombie", #"hash_d742108a4f8fc408", self.var_349a0723ed9ac19c);
      }

      return;
    }
  }

  self.var_349a0723ed9ac19c.var_37f3a4cd8252c9f0 = player;
  params = spawnStruct();
  params.player = player;
  params.var_349a0723ed9ac19c = self.var_349a0723ed9ac19c;
  player callback::callback("magicbox_used", params);
  self.var_349a0723ed9ac19c.mdl_magicbox thread function_b64213ee0ff83883(var_7ebb207442edf8c0);
}

function function_b64213ee0ff83883(var_b674a7b202792f5a = 0) {
  self.interact.var_6365ea93403efebd = 1;

  if(!utility::flag("powerup_fire_sale_active")) {
    level.var_410b736ba41817c2++;
    self.interact.var_349a0723ed9ac19c.var_410b736ba41817c2++;
  }

  thread function_2b28deb80b01a5c3();
  self.interact.var_349a0723ed9ac19c thread function_ce9148d7dfdf60e9(undefined, var_b674a7b202792f5a);
}

function function_ce3c2b4fbceb83c9(instance, note, param, var_64ffacba090c91be) {
  self notify(#"magicbox_closed");
  self.var_349a0723ed9ac19c notify(#"magicbox_closed");
}

function function_433f50cee49f0757() {
  if(!isDefined(self)) {
    return;
  }

  self endon(#"death");
  self setscriptablepartstate("base", "closing");
  self.interact.var_349a0723ed9ac19c.var_4da360839b7baec4 = undefined;
  utility::waittill_any_timeout(5, "magicbox_closed");
  self.interact function_de48127d5b3b7e8c();
  self.interact.var_6365ea93403efebd = undefined;
}

function private function_e5cb8dcb2a0d3e1() {
  foreach(magicbox in level.var_1bbb5557537e2c0c) {
    if(!magicbox utility::ent_flag("magicbox_weapon_roulette_active")) {
      continue;
    }

    magicbox.mdl_magicbox notify(#"hash_65a745e533d4f086");
    magicbox function_d142455c86acfc14();
    magicbox function_610111e183dc2398();
  }
}

function private function_610111e183dc2398() {
  if(isPlayer(self.var_37f3a4cd8252c9f0)) {
    cost = self.var_37f3a4cd8252c9f0 function_e034b4cbe8f5aed6(self.script_cost, self);
    self.var_37f3a4cd8252c9f0 currency::add_currency_amount(self.script_currency, cost);
  }
}

function function_46d598b4a93b302c(var_4450ba6666aac19a) {
  var_b7e1590dfb926491 = function_f4142ab06209d880();
  var_3d4f64b275ed1379 = level.weaponmetadata[getxhashasset(var_4450ba6666aac19a)];

  if(var_3d4f64b275ed1379.var_3e8739d232e1b023) {
    return true;
  }

  return false;
}

function function_a1eaa1dc0b25176b(var_3fd9c86439f67e64, var_cd16a07dfe5b2aeb, var_4b076b5c2a1741db) {
  self.var_60bede96c27bf773 = [];
  var_937cb6239365a95e = 0;
  var_752fe757816cf4e9 = getarraykeys(level.var_c94175b5e96b794c);
  var_752fe757816cf4e9 = arrayrandomize(var_752fe757816cf4e9);

  foreach(var_2e08e94c9cb1747c in var_752fe757816cf4e9) {
    if(var_937cb6239365a95e >= getdvarint(@ "hash_2fd0e751c46c5e2c", 7)) {
      break;
    }

    if(level.var_20cf5eda0c956d52 && function_46d598b4a93b302c(var_2e08e94c9cb1747c)) {
      continue;
    }

    if(!arraycontains(self.var_60bede96c27bf773, var_2e08e94c9cb1747c)) {
      var_937cb6239365a95e++;
      self.var_60bede96c27bf773[self.var_60bede96c27bf773.size] = var_2e08e94c9cb1747c;
    }
  }

  self.var_60bede96c27bf773 = arrayrandomize(self.var_60bede96c27bf773);
  self.var_15753dbab545fb1d = [];
  self.var_c522add80c32ae2e = undefined;
  var_8e8b89c77b22b0de = [];
  var_eca62771fcdab5f3 = 0;
  var_bbf9e038dd1a8b94 = 0;
  var_f47990d83c7467ca = 0;
  var_ab234575f400af66 = 0;
  var_b13421f35066d980 = 0;
  var_a46601faa1014d3f = 0;
  var_2e66340bf05170e9 = 0;
  var_828a5eadf1f1c0d4 = 0;
  var_60af2fe72497e9fe = 0;
  n_roll = randomfloat(100);

  var_85a87fcb9ac7da01 = getdvarint(@ "hash_803f1e8bbe65ac37", -1);

  if(var_85a87fcb9ac7da01 != -1) {
    n_roll = var_85a87fcb9ac7da01;
  }

  if(!isDefined(var_cd16a07dfe5b2aeb) && isDefined(self.var_cd16a07dfe5b2aeb)) {
    var_cd16a07dfe5b2aeb = self.var_cd16a07dfe5b2aeb;
  }

  n_round = var_cd16a07dfe5b2aeb ?? namespace_9d8e359c3b1041e5::function_57de0ca2e80536a1(self.origin);
  var_6cf84ad3f940f099 = -1;

  if(utility::issharedfuncdefined(#"game", #"hash_9b0dc89d7217eab6")) {
    var_6cf84ad3f940f099 = utility::function_6f5d2e1f1ff70482([[utility::getsharedfunc(#"game", #"hash_9b0dc89d7217eab6")]]());
  }

  if(getdvarint(@ "hash_5b9243049e98ac25", -1) >= 0) {
    var_6cf84ad3f940f099 = getdvarint(@ "hash_5b9243049e98ac25", -1);
  }

  var_fc65e6b04e7f2b86 = 0;
  var_ed0698e5718fcac3 = 0;

  if(level.var_8da4a65dbf286b46.var_c45c0cb8475a9598 && var_6cf84ad3f940f099 >= 0) {
    foreach(var_8da4a65dbf286b46 in level.var_8da4a65dbf286b46.var_e706c54ff9d8cadc) {
      if(!isDefined(var_8da4a65dbf286b46.var_9fb59ac594b81145)) {
        var_8da4a65dbf286b46.var_9fb59ac594b81145 = 0;
      }

      if(!isDefined(var_8da4a65dbf286b46.var_1cdf082fd9d95f4b)) {
        var_8da4a65dbf286b46.var_1cdf082fd9d95f4b = 0;
      }

      if(var_6cf84ad3f940f099 >= var_8da4a65dbf286b46.var_9fb59ac594b81145 && var_6cf84ad3f940f099 <= var_8da4a65dbf286b46.var_1cdf082fd9d95f4b) {
        var_eca62771fcdab5f3 = 100 - (var_8da4a65dbf286b46.supportchance ?? 0);
        var_bbf9e038dd1a8b94 = var_eca62771fcdab5f3 - (var_8da4a65dbf286b46.var_d041dfbc74407cca ?? 0);
        var_f47990d83c7467ca = var_bbf9e038dd1a8b94 - (var_8da4a65dbf286b46.ultrachance ?? 0);
        var_ab234575f400af66 = var_f47990d83c7467ca - (var_8da4a65dbf286b46.miscchance ?? 0);
        var_b13421f35066d980 = var_ab234575f400af66 - (var_8da4a65dbf286b46.var_a25c417a19b1a275 ?? 0);
        var_a46601faa1014d3f = var_8da4a65dbf286b46.uncommonchance ?? 0;
        var_2e66340bf05170e9 = var_8da4a65dbf286b46.rarechance ?? 0;
        var_828a5eadf1f1c0d4 = var_8da4a65dbf286b46.epicchance ?? 0;
        var_60af2fe72497e9fe = var_8da4a65dbf286b46.legendarychance ?? 0;
        var_ed0698e5718fcac3 = 1;
        break;
      }
    }
  } else {
    foreach(var_8da4a65dbf286b46 in level.var_8da4a65dbf286b46.var_e706c54ff9d8cadc) {
      if(n_round >= var_8da4a65dbf286b46.minround && n_round <= var_8da4a65dbf286b46.maxround) {
        var_eca62771fcdab5f3 = 100 - (var_8da4a65dbf286b46.supportchance ?? 0);
        var_bbf9e038dd1a8b94 = var_eca62771fcdab5f3 - (var_8da4a65dbf286b46.var_d041dfbc74407cca ?? 0);
        var_f47990d83c7467ca = var_bbf9e038dd1a8b94 - (var_8da4a65dbf286b46.ultrachance ?? 0);
        var_ab234575f400af66 = var_f47990d83c7467ca - (var_8da4a65dbf286b46.miscchance ?? 0);
        var_b13421f35066d980 = var_ab234575f400af66 - (var_8da4a65dbf286b46.var_a25c417a19b1a275 ?? 0);
        var_a46601faa1014d3f = var_8da4a65dbf286b46.uncommonchance ?? 0;
        var_2e66340bf05170e9 = var_8da4a65dbf286b46.rarechance ?? 0;
        var_828a5eadf1f1c0d4 = var_8da4a65dbf286b46.epicchance ?? 0;
        var_60af2fe72497e9fe = var_8da4a65dbf286b46.legendarychance ?? 0;
        var_fc65e6b04e7f2b86 = 1;
        break;
      }
    }
  }

  assert(var_fc65e6b04e7f2b86 || var_ed0698e5718fcac3, "<dev string:x86b>" + n_round + "<dev string:x8ab>" + var_6cf84ad3f940f099 + "<dev string:x8da>");
  var_3aa7e1c5fceaf569 = 0;
  var_4c21ae42ea6db361 = 0;
  var_66cc1f7599eef34b = 0;
  self.var_402ae5c3e018c97f = undefined;
  self.var_c472ba9c1811f8cf = undefined;
  self.var_70598bcf767c22b6 = undefined;
  self.var_5875ea9ebe2e7c9d = undefined;
  self.var_2e2b82eaf9ffc45f = undefined;
  self.var_33270db3d4d4b6c3 = undefined;
  self.var_b6ab38b21959c7ec = undefined;
  var_cb3339676e766e86 = level.var_54989577c4e434aa;
  var_216ba60345f5cb9f = function_5836be0f9fbe426(self.var_37f3a4cd8252c9f0, var_3fd9c86439f67e64, var_4b076b5c2a1741db);

  if(isDefined(var_216ba60345f5cb9f)) {
    var_cb3339676e766e86 = var_216ba60345f5cb9f;

    if(var_cb3339676e766e86 == level.var_8b6bf63f61fe01f9 && level.var_20cf5eda0c956d52) {
      var_cb3339676e766e86 = level.weaponmetadata["magicbox_settings"].wonderweaponitemspawnlist ?? "zm_t10_items_magicbox_weapon_wonder_list";
      var_216ba60345f5cb9f = level.weaponmetadata["magicbox_settings"].wonderweaponitemspawnlist ?? "zm_t10_items_magicbox_weapon_wonder_list";
    }
  } else if(isDefined(level.var_278a6b84a3269b8c) && n_roll >= var_eca62771fcdab5f3) {
    var_cb3339676e766e86 = level.var_278a6b84a3269b8c;
  } else if(isDefined(level.var_b29a644f57572450) && n_roll >= var_bbf9e038dd1a8b94) {
    var_cb3339676e766e86 = level.var_b29a644f57572450;
  } else if(isDefined(level.var_8b6bf63f61fe01f9) && n_roll >= var_f47990d83c7467ca && !level.var_641b7c91f663ea4f) {
    var_cb3339676e766e86 = level.var_8b6bf63f61fe01f9;

    if(level.var_20cf5eda0c956d52) {
      var_cb3339676e766e86 = level.weaponmetadata["magicbox_settings"].wonderweaponitemspawnlist ?? "zm_t10_items_magicbox_weapon_wonder_list";
    }
  } else if(isDefined(level.var_ae71d4cfe02b434e) && n_roll >= var_ab234575f400af66) {
    var_cb3339676e766e86 = level.var_ae71d4cfe02b434e;
  } else if(isDefined(level.var_85de712d04e11e60) && n_roll >= var_b13421f35066d980) {
    var_cb3339676e766e86 = level.var_85de712d04e11e60;
  } else {
    var_cb3339676e766e86 = level.var_54989577c4e434aa;
  }

  var_19f322b37ecb64d5 = [];
  var_72b4d291ca70b354 = 0;

  while(!var_19f322b37ecb64d5.size && var_72b4d291ca70b354 < 10) {
    var_19f322b37ecb64d5 = common_item::function_e36125b8d87d8baf(var_cb3339676e766e86, 1);
    self.var_182083fc5337ebe9 = var_19f322b37ecb64d5[0];
    var_72b4d291ca70b354 += 1;
  }

  var_ed255444a88933ed = getDvar(@ "hash_5bf38da5a2eda0c8");

  if((isDefined(self.var_a28a6b70b096f4e5) || isDefined(level.var_a28a6b70b096f4e5)) && var_ed255444a88933ed == "") {
    var_ed255444a88933ed = self.var_a28a6b70b096f4e5 ?? level.var_a28a6b70b096f4e5;
  } else if(isDefined(self.var_aef038a20b4915b3) || isDefined(level.var_aef038a20b4915b3)) {
    var_ed255444a88933ed = self.var_aef038a20b4915b3 ?? level.var_aef038a20b4915b3;
  } else if(isDefined(self.var_1eb327601c5d083f) || isDefined(level.var_1eb327601c5d083f)) {
    var_ed255444a88933ed = self.var_1eb327601c5d083f ?? level.var_1eb327601c5d083f;
  } else if(isDefined(self.var_1d277c93fff5ec4d) || isDefined(level.var_1d277c93fff5ec4d)) {
    var_ed255444a88933ed = self.var_1d277c93fff5ec4d ?? level.var_1d277c93fff5ec4d;
  } else if(isDefined(self.var_3c704de0975a27cf) || isDefined(level.var_3c704de0975a27cf)) {
    var_ed255444a88933ed = self.var_3c704de0975a27cf ?? level.var_3c704de0975a27cf;
  } else if(isDefined(self.var_63e8ca608d91f693) || isDefined(level.var_63e8ca608d91f693)) {
    var_ed255444a88933ed = self.var_63e8ca608d91f693 ?? level.var_63e8ca608d91f693;
  }

  if(var_ed255444a88933ed) {
    logstring("====Magic Box Forced Item To Select: " + var_ed255444a88933ed);
    self.var_182083fc5337ebe9 = hashcat(%"itemspawnentry:", var_ed255444a88933ed);
  }

  if(!isDefined(self.var_182083fc5337ebe9)) {
    assertmsg("<dev string:x8e3>" + var_cb3339676e766e86);
  }

  var_9ff2f93ccbf71b93 = getscriptbundle(self.var_182083fc5337ebe9);

  for(var_72b4d291ca70b354 = 0;
    (isDefined(self.var_37f3a4cd8252c9f0) && !isDefined(var_216ba60345f5cb9f) && self.var_37f3a4cd8252c9f0 function_a8d6931ced6667c5(var_9ff2f93ccbf71b93) || function_239d5db0d6aabc4c(self.var_182083fc5337ebe9)) && var_72b4d291ca70b354 < 10; var_72b4d291ca70b354++) {
    if(isDefined(var_216ba60345f5cb9f)) {
      var_19f322b37ecb64d5 = common_item::function_e36125b8d87d8baf(var_216ba60345f5cb9f, 1);
    } else {
      var_19f322b37ecb64d5 = common_item::function_e36125b8d87d8baf(level.var_54989577c4e434aa, 1);
    }

    if(var_19f322b37ecb64d5.size) {
      self.var_182083fc5337ebe9 = var_19f322b37ecb64d5[0];
      var_9ff2f93ccbf71b93 = getscriptbundle(self.var_182083fc5337ebe9);
    }
  }

  if(!isDefined(self.var_182083fc5337ebe9)) {
    assertmsg("<dev string:x8e3>" + var_cb3339676e766e86);
    return;
  }

  if(!isDefined(var_9ff2f93ccbf71b93)) {
    assertmsg("<dev string:x90d>" + getxhashsourcename(self.var_182083fc5337ebe9) + "<dev string:x913>");
    return;
  }

  if(isDefined(self.var_1eb327601c5d083f) || isDefined(level.var_1eb327601c5d083f) || isDefined(level.var_d369ca5ece90f60a) && arraycontains(level.var_d369ca5ece90f60a, self.var_182083fc5337ebe9)) {
    self.var_402ae5c3e018c97f = 1;
    self.var_b6ab38b21959c7ec = "ultra";
    self.var_b6ab38b21959c7ec = function_c19ee905418ebc92(var_9ff2f93ccbf71b93);
  } else if(isDefined(self.var_63e8ca608d91f693) || isDefined(level.var_63e8ca608d91f693) || isDefined(level.var_799d08d7b7ba522e) && arraycontains(level.var_799d08d7b7ba522e, self.var_182083fc5337ebe9)) {
    self.var_33270db3d4d4b6c3 = 1;
    self.var_b6ab38b21959c7ec = "ultra";
    self.var_b6ab38b21959c7ec = function_c19ee905418ebc92(var_9ff2f93ccbf71b93);
  } else if(isDefined(self.var_aef038a20b4915b3) || isDefined(level.var_aef038a20b4915b3) || isDefined(level.var_c5111f0d24e5789a) && arraycontains(level.var_c5111f0d24e5789a, self.var_182083fc5337ebe9)) {
    self.var_70598bcf767c22b6 = 1;
    self.var_b6ab38b21959c7ec = "ultra";
    self.var_b6ab38b21959c7ec = function_c19ee905418ebc92(var_9ff2f93ccbf71b93);
  } else if(isDefined(self.var_1d277c93fff5ec4d) || isDefined(level.var_1d277c93fff5ec4d) || isDefined(level.var_7b6a48d1d8229d18) && arraycontains(level.var_7b6a48d1d8229d18, self.var_182083fc5337ebe9)) {
    var_3aa7e1c5fceaf569 = 1;
    self.var_5875ea9ebe2e7c9d = 1;
  } else if(isDefined(self.var_3c704de0975a27cf) || isDefined(level.var_3c704de0975a27cf) || level.var_d46bd3e7f2f3e08e.size && arraycontains(level.var_d46bd3e7f2f3e08e, self.var_182083fc5337ebe9)) {
    var_66cc1f7599eef34b = 1;
    self.var_c472ba9c1811f8cf = 1;
    self.var_b6ab38b21959c7ec = "ultra_red";
    self.var_b6ab38b21959c7ec = function_c19ee905418ebc92(var_9ff2f93ccbf71b93);
  } else {
    var_4c21ae42ea6db361 = 1;
  }

  var_ee4976e1489e8105 = var_b13421f35066d980 - var_60af2fe72497e9fe;
  var_32b80ebe4592661b = var_ee4976e1489e8105 - var_828a5eadf1f1c0d4;
  var_8b2d3a1b8db5adea = var_32b80ebe4592661b - var_2e66340bf05170e9;
  var_b6c58a438edafc90 = var_8b2d3a1b8db5adea - var_a46601faa1014d3f;

  if(var_3aa7e1c5fceaf569) {
    if(self.var_182083fc5337ebe9 == % "itemspawnentry:zm_t10_item_aether_tool") {
      if(level.gametypebundle.var_b12d13411c09d7a5) {
        self.var_b6ab38b21959c7ec = "";
      } else {
        var_9e0a775c29d435f9 = randomfloat(var_ab234575f400af66);

        if(utility::issharedfuncdefined(#"relics", #"hash_459bf078b969217d")) {
          self.var_b6ab38b21959c7ec = [[utility::getsharedfunc(#"relics", #"hash_459bf078b969217d")]](var_9e0a775c29d435f9, var_ab234575f400af66, var_60af2fe72497e9fe, var_828a5eadf1f1c0d4, var_2e66340bf05170e9, var_a46601faa1014d3f);
        } else if(var_9e0a775c29d435f9 >= var_ee4976e1489e8105) {
          self.var_b6ab38b21959c7ec = "orange";
        } else if(var_9e0a775c29d435f9 >= var_32b80ebe4592661b) {
          self.var_b6ab38b21959c7ec = "purple";
        } else if(var_9e0a775c29d435f9 >= var_8b2d3a1b8db5adea) {
          self.var_b6ab38b21959c7ec = "blue";
        } else {
          self.var_b6ab38b21959c7ec = "green";
        }

        if(isDefined(var_3fd9c86439f67e64)) {
          self.var_b6ab38b21959c7ec = var_3fd9c86439f67e64;
        }

        switch (self.var_b6ab38b21959c7ec) {
          case #"hash_8d39eb0f19bf9df3":
            self.var_182083fc5337ebe9 = % "hash_7a0163ba7eb3481";
            break;
          case #"hash_35bb3bd014c77f4b":
            self.var_182083fc5337ebe9 = hashcat(self.var_182083fc5337ebe9, "_4");
            break;
          case #"hash_598a30e44f53045f":
            self.var_182083fc5337ebe9 = hashcat(self.var_182083fc5337ebe9, "_3");
            break;
          case #"hash_778bb52ecd08072d":
            self.var_182083fc5337ebe9 = hashcat(self.var_182083fc5337ebe9, "_2");
            break;
        }

        self.var_2e2b82eaf9ffc45f = 1;
      }
    }

    return;
  }

  if(var_4c21ae42ea6db361) {
    if(level.gametypebundle.var_b12d13411c09d7a5) {
      self.var_b6ab38b21959c7ec = "";
      return;
    }

    if(n_roll >= var_ee4976e1489e8105) {
      self.var_b6ab38b21959c7ec = "orange";
    } else if(n_roll >= var_32b80ebe4592661b) {
      self.var_b6ab38b21959c7ec = "purple";
    } else if(n_roll >= var_8b2d3a1b8db5adea) {
      self.var_b6ab38b21959c7ec = "blue";
    } else {
      self.var_b6ab38b21959c7ec = "green";
    }

    if(isDefined(var_3fd9c86439f67e64)) {
      self.var_b6ab38b21959c7ec = var_3fd9c86439f67e64;
    }

    switch (self.var_b6ab38b21959c7ec) {
      case #"hash_35bb3bd014c77f4b":
        self.var_182083fc5337ebe9 = hashcat(self.var_182083fc5337ebe9, "_orange");
        break;
      case #"hash_598a30e44f53045f":
        self.var_182083fc5337ebe9 = hashcat(self.var_182083fc5337ebe9, "_purple");
        break;
      case #"hash_778bb52ecd08072d":
        self.var_182083fc5337ebe9 = hashcat(self.var_182083fc5337ebe9, "_blue");
        break;
      default:
        self.var_182083fc5337ebe9 = hashcat(self.var_182083fc5337ebe9, "_green");
        break;
    }
  }
}

function function_c19ee905418ebc92(var_9ff2f93ccbf71b93) {
  if(isDefined(var_9ff2f93ccbf71b93.raritydef)) {
    var_e4f13b03e6e60b7c = getscriptbundle(var_9ff2f93ccbf71b93.raritydef);

    if(isDefined(var_e4f13b03e6e60b7c.magicboxrarity)) {
      var_b6ab38b21959c7ec = var_e4f13b03e6e60b7c.magicboxrarity;
    }
  } else if(isDefined(var_9ff2f93ccbf71b93.rarity)) {
    switch (var_9ff2f93ccbf71b93.rarity) {
      case 0:
      default:
        var_b6ab38b21959c7ec = "none";
        break;
      case 1:
        var_b6ab38b21959c7ec = "uncommon";
        break;
      case 2:
        var_b6ab38b21959c7ec = "rare";
        break;
      case 3:
        var_b6ab38b21959c7ec = "epic";
        break;
      case 4:
        var_b6ab38b21959c7ec = "legendary";
        break;
      case 5:
        var_b6ab38b21959c7ec = "ultra_red";
        break;
      case 6:
        var_b6ab38b21959c7ec = "ultra";
        break;
    }
  }

  return var_b6ab38b21959c7ec ?? self.var_b6ab38b21959c7ec;
}

function function_5836be0f9fbe426(player, var_3fd9c86439f67e64, var_4b076b5c2a1741db) {
  if(isPlayer(player) && isDefined(level.var_cb8cece2b97f9dc)) {
    foreach(func in level.var_cb8cece2b97f9dc) {
      var_216ba60345f5cb9f = [[func]](player, var_3fd9c86439f67e64, var_4b076b5c2a1741db);

      if(isDefined(var_216ba60345f5cb9f)) {
        return var_216ba60345f5cb9f;
      }
    }
  }
}

function function_1b154b89e87377fa(var_d0766a526976dac4) {
  if(!isDefined(level.var_cb8cece2b97f9dc)) {
    level.var_cb8cece2b97f9dc = [];
  }

  level.var_cb8cece2b97f9dc = arraycombineunique(level.var_cb8cece2b97f9dc, [var_d0766a526976dac4]);
}

function function_cdf03392d756db87(var_d938a6e692d181ed) {
  if(!isDefined(level.var_8338fda95b87916d)) {
    level.var_8338fda95b87916d = [];
  }

  level.var_8338fda95b87916d = arraycombineunique(level.var_8338fda95b87916d, [var_d938a6e692d181ed]);
}

function function_b92e168de598ca0b(player, str_notify) {
  if(isPlayer(player) && isDefined(level.var_8338fda95b87916d)) {
    foreach(func in level.var_8338fda95b87916d) {
      var_3fd9c86439f67e64 = [[func]](player, str_notify);

      if(isDefined(var_3fd9c86439f67e64)) {
        return var_3fd9c86439f67e64;
      }
    }
  }
}

function private function_a8d6931ced6667c5(var_9ff2f93ccbf71b93) {
  var_c098fd0c87b0b02c = var_9ff2f93ccbf71b93.baseweapon;
  var_3df86f0b126863ab = arraycombineunique(self.primaryweapons, [self.var_cc1262e66dbb1c79]);

  if(isDefined(var_c098fd0c87b0b02c) && isDefined(var_3df86f0b126863ab)) {
    var_3df86f0b126863ab = function_5713d46873b29625(var_3df86f0b126863ab);

    foreach(weapon in var_3df86f0b126863ab) {
      if(weapon.basename == var_c098fd0c87b0b02c) {
        println(self.name + "<dev string:x931>" + var_c098fd0c87b0b02c + "<dev string:x93f>");
        return true;
      }
    }
  }

  var_1182c8e83c992f36 = var_9ff2f93ccbf71b93.ref;

  if(isDefined(self.streakdata.streaks) && isDefined(var_1182c8e83c992f36)) {
    foreach(var_2fa9bf23dc9edaaa in self.streakdata.streaks) {
      if(var_2fa9bf23dc9edaaa.streakname == var_1182c8e83c992f36 && var_2fa9bf23dc9edaaa.available > 0) {
        println(self.name + "<dev string:x931>" + var_1182c8e83c992f36 + "<dev string:x93f>");
        return true;
      }
    }
  }

  return false;
}

function function_2b18f72d8724f38e() {
  assert(isarray(level.var_3d89727cba6243b2) && level.var_3d89727cba6243b2.size, "<dev string:x954>");
  range = randomfloat(1);
  range *= 100;
  var_18a7d675cf5e66d1 = 0;
  var_9834eb8d90575937 = "pistol";

  foreach(var_94cb598dd1dd3995, var_a58b9f66285b1c55 in level.var_3d89727cba6243b2) {
    if(!isDefined(var_a58b9f66285b1c55)) {
      continue;
    }

    if(range >= var_18a7d675cf5e66d1 && range < var_a58b9f66285b1c55) {
      var_9834eb8d90575937 = var_94cb598dd1dd3995;
      break;
    }

    var_18a7d675cf5e66d1 = var_a58b9f66285b1c55;
  }

  return var_9834eb8d90575937;
}

function function_b579011beb3effa(player) {
  var_8321d1a1ff7070d7 = 5;

  if(isPlayer(player)) {
    if(utility::issharedfuncdefined(#"zombie", #"hash_fc6574ba8b7263fc")) {
      var_e26585dad1ade803 = player utility::callsharedfunc(#"zombie", #"hash_fc6574ba8b7263fc");

      if(var_e26585dad1ade803 > 0) {
        var_8321d1a1ff7070d7 = var_e26585dad1ade803;
      }
    }
  }

  return var_8321d1a1ff7070d7;
}

function function_ce9148d7dfdf60e9(var_3fd9c86439f67e64, var_b674a7b202792f5a, var_4b076b5c2a1741db = 0) {
  if(!isDefined(self.mdl_magicbox)) {
    function_d142455c86acfc14();
    return;
  }

  self.mdl_magicbox endon(#"death", #"hash_65a745e533d4f086");
  self.mdl_magicbox.interact setusableenabled(0);
  utility::ent_flag_set("magicbox_weapon_roulette_active");
  function_a1eaa1dc0b25176b(var_3fd9c86439f67e64, undefined, var_4b076b5c2a1741db);

  if(!isDefined(self.var_182083fc5337ebe9)) {
    function_d142455c86acfc14();
    return;
  }

  if(isarray(self.var_ea6ac752e9068235)) {
    foreach(var_b5a670031fe7115d in self.var_ea6ac752e9068235) {
      var_b5a670031fe7115d delete();
    }
  }

  self.var_ea6ac752e9068235 = [];

  if(getdvarint(@ "hash_15769349af1d0398", 0)) {
    foreach(var_2e08e94c9cb1747c in self.var_60bede96c27bf773) {
      if(getdvarint(@ "hash_fc74f94143cf660f", 1) && isDefined(level.weaponmetadata[var_2e08e94c9cb1747c].weapon)) {
        var_b5a670031fe7115d = function_2535619d314c1099(level.weaponmetadata[var_2e08e94c9cb1747c].weapon, self.mdl_magicbox.origin - (0, 0, 30), self.mdl_magicbox.angles);
      } else {
        var_a98a7370438b4bbc = level.var_c94175b5e96b794c[var_2e08e94c9cb1747c];
        var_b5a670031fe7115d = utility::spawn_model(var_a98a7370438b4bbc, self.mdl_magicbox.origin - (0, 0, 30), self.mdl_magicbox.angles);
      }

      self.var_ea6ac752e9068235[self.var_ea6ac752e9068235.size] = var_b5a670031fe7115d;
      level.var_3c501ff44580327b[level.var_3c501ff44580327b.size] = var_b5a670031fe7115d;
      var_b5a670031fe7115d val::set("magicbox", "hide", 2);

      if(self.var_ea6ac752e9068235.size >= getdvarint(@ "hash_8759e9b15d47e22f", 7) || level.var_3c501ff44580327b.size >= 20) {
        break;
      }

      waitframe();
    }
  }

  var_8321d1a1ff7070d7 = function_b579011beb3effa(self.var_37f3a4cd8252c9f0);
  var_b99279a1bddf9524 = function_52a879b4b54e329c(var_b674a7b202792f5a);
  var_95148097466d1460 = !self.var_402ae5c3e018c97f && !self.var_2e2b82eaf9ffc45f && !self.var_5875ea9ebe2e7c9d && !self.var_33270db3d4d4b6c3;

  if(!var_b99279a1bddf9524) {
    var_9ff2f93ccbf71b93 = getscriptbundle(self.var_182083fc5337ebe9);
    baseweaponname = var_9ff2f93ccbf71b93.baseweapon;

    if(!isDefined(var_9ff2f93ccbf71b93)) {
      assertmsg("<dev string:x90d>" + getxhashsourcename(self.var_182083fc5337ebe9) + "<dev string:x913>");
      function_d142455c86acfc14();
      return;
    }

    if(var_95148097466d1460) {
      var_6828becb300b1c44 = item_weapon::function_e3101668a21a4237(var_9ff2f93ccbf71b93);
      weaponobj = weapon::buildweapon(baseweaponname, var_6828becb300b1c44.attachments);
      var_6fd7a3ca641e77b1 = weaponobj;
    }
  }

  var_de26986d7ecdd895 = gettime() + utility::function_4b74c15943231980(var_8321d1a1ff7070d7);
  var_cc88d2711e37d56d = 0;
  var_a4b2e7cf8623bff = undefined;
  var_cc1a2354ace4eab3 = function_72f7be2f9191b13d("magicboxWeaponStartOffset", self.script_parameters);
  var_be0848b45dd204d0 = function_72f7be2f9191b13d("magicboxWeaponEndOffset", self.script_parameters);
  var_6cd26ca6ffe76f7 = (getscriptbundlefieldvalue(function_961d9e40f011adae(), var_cc1a2354ace4eab3).x ?? 0, getscriptbundlefieldvalue(function_961d9e40f011adae(), var_cc1a2354ace4eab3).y ?? 0, getscriptbundlefieldvalue(function_961d9e40f011adae(), var_cc1a2354ace4eab3).z ?? 0);
  axis = anglestoaxis(self.mdl_magicbox.angles);
  var_bdb63efefa0eb00c = axis["forward"] * var_6cd26ca6ffe76f7[0] + axis["right"] * var_6cd26ca6ffe76f7[1] + axis["up"] * var_6cd26ca6ffe76f7[2];
  var_6cd26ca6ffe76f7 = var_bdb63efefa0eb00c;
  var_af6a72e3c64a89e0 = (getscriptbundlefieldvalue(function_961d9e40f011adae(), var_be0848b45dd204d0).x ?? 0, getscriptbundlefieldvalue(function_961d9e40f011adae(), var_be0848b45dd204d0).y ?? 0, getscriptbundlefieldvalue(function_961d9e40f011adae(), var_be0848b45dd204d0).z ?? 0);
  var_1dcb8b9255e58707 = axis["forward"] * var_af6a72e3c64a89e0[0] + axis["right"] * var_af6a72e3c64a89e0[1] + axis["up"] * var_af6a72e3c64a89e0[2];
  var_af6a72e3c64a89e0 = var_1dcb8b9255e58707;
  var_b84da611d185462 = self.mdl_magicbox.origin + var_af6a72e3c64a89e0;
  self.var_e2fc5f6c80eed3d2 = self.mdl_magicbox.origin + var_6cd26ca6ffe76f7;
  self.var_b84da611d185462 = var_b84da611d185462;
  var_fcdf9753dee3cca1 = 1;

  if(isweapon(var_6fd7a3ca641e77b1) && isPlayer(self.var_37f3a4cd8252c9f0)) {
    var_6fd7a3ca641e77b1 = self.var_37f3a4cd8252c9f0 weapon_utility::function_82abd5dde633d1a3(var_6fd7a3ca641e77b1);
  }

  if(isPlayer(self.var_37f3a4cd8252c9f0)) {
    var_45e2a5990e58404e = self.var_37f3a4cd8252c9f0 weaponmetadata::function_c68204eff69ed046(baseweaponname);
  }

  if(isDefined(var_45e2a5990e58404e)) {
    var_6fd7a3ca641e77b1 = var_45e2a5990e58404e;
  }

  if(isDefined(self.var_aa671b7b1bcaf7e2)) {
    self.var_aa671b7b1bcaf7e2 delete();
  }

  if(var_b99279a1bddf9524) {
    self.var_a98a7370438b4bbc = getscriptbundlefieldvalue(function_961d9e40f011adae(), "magicboxjokermodel");
    self.var_aa671b7b1bcaf7e2 = utility::spawn_model(self.var_a98a7370438b4bbc, var_b84da611d185462, combineangles(self.mdl_magicbox.angles, (0, 180, 0)));
    thread function_3425cf4eea5c969d(self.var_aa671b7b1bcaf7e2, var_8321d1a1ff7070d7 + 1);
  } else if(var_95148097466d1460 && isDefined(var_6fd7a3ca641e77b1)) {
    self.var_aa671b7b1bcaf7e2 = function_2535619d314c1099(var_6fd7a3ca641e77b1, var_b84da611d185462, combineangles(self.mdl_magicbox.angles, (0, 180, 0)));
    a_players = getplayersinradius(self.mdl_magicbox.origin, 700);

    foreach(player in a_players) {
      player loadweaponsforplayer([var_6fd7a3ca641e77b1], 1);
    }
  } else if(isDefined(var_9ff2f93ccbf71b93.worldmodel)) {
    self.var_aa671b7b1bcaf7e2 = content_manager::spawn_script_model(self, var_9ff2f93ccbf71b93.worldmodel, undefined, undefined, var_b84da611d185462);
    self.var_aa671b7b1bcaf7e2.angles = combineangles(self.mdl_magicbox.angles, (0, 180, 0));
    thread function_3425cf4eea5c969d(self.var_aa671b7b1bcaf7e2, var_8321d1a1ff7070d7 + 1);
  }

  if(isDefined(self.var_aa671b7b1bcaf7e2)) {
    if(!getdvarint(@ "hash_e05ca0e43b13123a", 0)) {
      self.var_aa671b7b1bcaf7e2 val::set("magicbox", "hide", 2);
    }
  }

  self.mdl_magicbox utility::function_7c10ea82c1e305b8("base", "opening");

  if(self.var_b84da611d185462[2] > self.mdl_magicbox.origin[2] && self.var_b84da611d185462[2] - self.mdl_magicbox.origin[2] > 16) {
    wait 0.4;
  }

  if(self.var_c73496e2485e061c && var_b674a7b202792f5a) {
    self notify(#"stop_moving");
    self.var_c73496e2485e061c = undefined;

    if(isent(self.var_aaebed696583903c)) {
      self.var_aaebed696583903c.angles = combineangles(self.var_aaebed696583903c.angles, (0, 90, 0));
    }
  }

  var_91ede7bc3f76b886 = function_f4142ab06209d880().var_2628813231c4ee4a;
  var_d7ec9bd245ceb261 = function_f4142ab06209d880().var_8ebeb5ca5c56fcf3;

  while(true) {
    if(gettime() >= var_de26986d7ecdd895) {
      break;
    }

    self.var_2e08e94c9cb1747c = self.var_60bede96c27bf773[var_cc88d2711e37d56d];
    var_a98a7370438b4bbc = level.var_c94175b5e96b794c[self.var_2e08e94c9cb1747c];

    if(!isDefined(var_a4b2e7cf8623bff)) {
      var_a4b2e7cf8623bff = distance(self.var_e2fc5f6c80eed3d2, self.var_b84da611d185462) / var_8321d1a1ff7070d7 * 0.2 + 0.2;
    }

    if(getdvarint(@ "hash_fc74f94143cf660f", 1)) {
      if(isDefined(level.weaponmetadata[self.var_2e08e94c9cb1747c].weapon) && !var_d7ec9bd245ceb261) {
        var_7260285930173567 = level.weaponmetadata[self.var_2e08e94c9cb1747c].weapon;

        if(var_91ede7bc3f76b886) {
          var_59bc5153e61d5788 = function_220b7706d57846d9(randomintrange(1, 5));
        }
      } else {
        for(retries = 0; retries < 5; retries++) {
          n_round = utility::callsharedfunc(#"game", #"roundnumberdifficulty", self.mdl_magicbox.origin) ?? 1;

          foreach(var_8da4a65dbf286b46 in level.var_8da4a65dbf286b46.var_e706c54ff9d8cadc) {
            if(n_round >= var_8da4a65dbf286b46.minround && n_round <= var_8da4a65dbf286b46.maxround) {
              var_1b7fa257606784cd = var_8da4a65dbf286b46.supportchance ?? 0;
              var_accb0970f3090a78 = var_8da4a65dbf286b46.var_d041dfbc74407cca ?? 0;
              var_886ee5372abc2bc2 = var_8da4a65dbf286b46.ultrachance ?? 0;
              var_259d2a3a62876e74 = var_8da4a65dbf286b46.uncommonchance ?? 0;
              var_aff1043835768362 = var_8da4a65dbf286b46.rarechance ?? 0;
              var_212ba712a6701d05 = var_8da4a65dbf286b46.epicchance ?? 0;
              var_ae31be125a35ed53 = var_8da4a65dbf286b46.legendarychance ?? 0;
              break;
            }
          }

          if(!isDefined(var_1b7fa257606784cd)) {
            var_1b7fa257606784cd = 0;
          }

          if(!isDefined(var_accb0970f3090a78)) {
            var_accb0970f3090a78 = 0;
          }

          if(!isDefined(var_886ee5372abc2bc2)) {
            var_886ee5372abc2bc2 = 0;
          }

          if(!isDefined(var_259d2a3a62876e74)) {
            var_259d2a3a62876e74 = 0;
          }

          if(!isDefined(var_aff1043835768362)) {
            var_aff1043835768362 = 0;
          }

          if(!isDefined(var_212ba712a6701d05)) {
            var_212ba712a6701d05 = 0;
          }

          if(!isDefined(var_ae31be125a35ed53)) {
            var_ae31be125a35ed53 = 0;
          }

          if(isDefined(level.var_278a6b84a3269b8c) && utility::percent_chance(var_1b7fa257606784cd)) {
            var_534386bc6715e72f = level.var_278a6b84a3269b8c;
            var_687ff8dfe2fe8fd2 = 0;
          } else if(isDefined(level.var_b29a644f57572450) && utility::percent_chance(var_accb0970f3090a78)) {
            var_534386bc6715e72f = level.var_b29a644f57572450;
            var_687ff8dfe2fe8fd2 = 0;
          } else if(isDefined(level.var_8b6bf63f61fe01f9) && utility::percent_chance(var_886ee5372abc2bc2) && (!level.var_641b7c91f663ea4f || level.var_104dd1bc9d142921)) {
            var_534386bc6715e72f = level.var_8b6bf63f61fe01f9;

            if(level.var_20cf5eda0c956d52) {
              var_534386bc6715e72f = level.weaponmetadata["magicbox_settings"].wonderweaponitemspawnlist ?? "zm_t10_items_magicbox_weapon_wonder_list";
            }

            var_687ff8dfe2fe8fd2 = 0;
          } else {
            var_534386bc6715e72f = level.var_54989577c4e434aa;
            var_687ff8dfe2fe8fd2 = 1;
          }

          var_dde9f7339b675f = common_item::function_e36125b8d87d8baf(var_534386bc6715e72f, 1);

          if(self.var_14e66f219c904d50 != var_dde9f7339b675f[0]) {
            self.var_14e66f219c904d50 = var_dde9f7339b675f[0];
            break;
          }
        }

        if(isDefined(self.var_14e66f219c904d50)) {
          if(level.gametypebundle.var_b12d13411c09d7a5 || !var_687ff8dfe2fe8fd2) {
            var_a48d20e5c8ea9325 = "";
          } else if(utility::percent_chance(var_ae31be125a35ed53)) {
            var_a48d20e5c8ea9325 = "_orange";
          } else if(utility::percent_chance(var_212ba712a6701d05)) {
            var_a48d20e5c8ea9325 = "_purple";
          } else if(utility::percent_chance(var_aff1043835768362)) {
            var_a48d20e5c8ea9325 = "_blue";
          } else {
            var_a48d20e5c8ea9325 = "_green";
          }

          var_a068a0eec53ff5a6 = hashcat(self.var_14e66f219c904d50, var_a48d20e5c8ea9325);
          itembundle = getscriptbundle(var_a068a0eec53ff5a6);

          if(!isDefined(itembundle)) {
            itembundle = getscriptbundle(self.var_14e66f219c904d50);

            if(!isDefined(itembundle)) {
              wait 0.2;
              continue;
            }
          }

          if(isDefined(itembundle.baseweapon)) {
            var_7260285930173567 = item_weapon::function_477bf1207c6672a5(itembundle);
            var_8c073e2533917705 = 0;
          } else {
            var_7260285930173567 = itembundle.worldmodel;
            var_d38492f7a904ec67 = itembundle.scriptable;
            var_8c073e2533917705 = 1;
          }

          if(var_91ede7bc3f76b886) {
            var_59bc5153e61d5788 = function_220b7706d57846d9(itembundle.rarity);
          }
        }
      }

      if(isDefined(self.var_aaebed696583903c.var_720daaeaaf433f27)) {
        outline::outlinedisable(self.var_aaebed696583903c.var_720daaeaaf433f27, self.var_aaebed696583903c);
        self.var_aaebed696583903c.var_720daaeaaf433f27 = undefined;
      }

      var_e45619251daac78e = function_867f63c990ceb381(itembundle.ref);
      var_d1f47820ce3cbf47 = function_7f3e570ed34d0320(itembundle.ref);

      if(isDefined(self.var_aaebed696583903c)) {
        v_origin = self.var_aaebed696583903c.origin + var_d1f47820ce3cbf47;
        v_angles = combineangles(self.mdl_magicbox.angles, (0, 180, 0)) + var_e45619251daac78e;
        self.var_aaebed696583903c delete();
      } else {
        v_origin = self.var_e2fc5f6c80eed3d2 + var_d1f47820ce3cbf47;
        v_angles = combineangles(self.mdl_magicbox.angles, (0, 180, 0)) + var_e45619251daac78e;
      }

      if(!isDefined(var_7260285930173567)) {
        var_7260285930173567 = "none";
      }

      if(var_8c073e2533917705) {
        if(isDefined(var_d38492f7a904ec67)) {
          self.var_aaebed696583903c = utility::spawn_model("tag_origin", v_origin, v_angles);
          self.var_6f8a18b6d3694556 = spawnscriptable(var_d38492f7a904ec67, v_origin, v_angles);
          self.var_6f8a18b6d3694556 function_7653c765b6c7b815();
          self.var_6f8a18b6d3694556 utility::scriptable_setparententity(self.var_aaebed696583903c);
        } else {
          self.var_aaebed696583903c = utility::spawn_model(var_7260285930173567, v_origin, v_angles);
        }
      } else {
        self.var_aaebed696583903c = function_2535619d314c1099(var_7260285930173567, v_origin, v_angles);
      }

      if(isDefined(var_59bc5153e61d5788)) {
        self.var_aaebed696583903c.var_720daaeaaf433f27 = outline::outlineenableforall(self.var_aaebed696583903c, var_59bc5153e61d5788, "level_script");
      }

      vector_to_target = self.var_b84da611d185462 - v_origin;
      normal_vector = vectorNormalize(vector_to_target);
      move_vector = var_a4b2e7cf8623bff * normal_vector;
      move_to_point = v_origin + move_vector;
      self.var_aaebed696583903c moveTo(move_to_point, 0.2);
    } else if(isDefined(self.var_aaebed696583903c)) {
      v_origin = self.var_aaebed696583903c.origin;
      v_angles = self.var_aaebed696583903c.angles;
      self.var_aaebed696583903c setModel(var_a98a7370438b4bbc);
    } else {
      v_origin = self.var_e2fc5f6c80eed3d2;
      v_angles = combineangles(self.mdl_magicbox.angles, (0, 180, 0));
      self.var_aaebed696583903c = content_manager::spawn_script_model(self, var_a98a7370438b4bbc, undefined, undefined, v_origin);
      self.var_aaebed696583903c.angles = v_angles;
      vector_to_target = self.var_b84da611d185462 - self.var_aaebed696583903c.origin;
      normal_vector = vectorNormalize(vector_to_target);
      move_vector = var_a4b2e7cf8623bff * normal_vector;
      move_to_point = self.var_aaebed696583903c.origin + move_vector;
      self.var_aaebed696583903c moveTo(move_to_point, 0.2);
    }

    var_cc88d2711e37d56d = (var_cc88d2711e37d56d + 1) % self.var_60bede96c27bf773.size;
    wait 0.2;

    if(isDefined(self.var_6f8a18b6d3694556)) {
      self.var_6f8a18b6d3694556 freescriptable();
    }
  }

  self.var_aaebed696583903c notify(#"hash_b531fe0c6bb1cee1");
  self.var_aaebed696583903c.origin = self.var_b84da611d185462;

  foreach(var_b5a670031fe7115d in self.var_ea6ac752e9068235) {
    var_b5a670031fe7115d delete();
  }

  level.var_3c501ff44580327b = function_5713d46873b29625(level.var_3c501ff44580327b);
  self.var_ea6ac752e9068235 = undefined;

  if(utility::flag("powerup_fire_sale_active") && var_b99279a1bddf9524) {
    var_b99279a1bddf9524 = 0;

    if(!isDefined(baseweaponname)) {
      var_9ff2f93ccbf71b93 = getscriptbundle(self.var_182083fc5337ebe9);
      baseweaponname = var_9ff2f93ccbf71b93.baseweapon;
      var_6828becb300b1c44 = item_weapon::function_e3101668a21a4237(var_9ff2f93ccbf71b93);

      if(var_95148097466d1460) {
        if(isPlayer(self.var_37f3a4cd8252c9f0)) {
          var_45e2a5990e58404e = self.var_37f3a4cd8252c9f0 weaponmetadata::function_c68204eff69ed046(baseweaponname);
        }

        if(isDefined(var_45e2a5990e58404e)) {
          var_6fd7a3ca641e77b1 = var_45e2a5990e58404e;
        } else {
          var_6fd7a3ca641e77b1 = weapon::buildweapon(baseweaponname, var_6828becb300b1c44.attachments);
        }
      }
    }
  }

  level callback::callback("magicbox_weapon_roulette_ended", {
    #magicbox: self
  });

  if(var_b99279a1bddf9524) {
    self.var_a98a7370438b4bbc = getscriptbundlefieldvalue(function_961d9e40f011adae(), "magicboxjokermodel");
    var_98bed63d542dcd0a = (getscriptbundlefieldvalue(function_961d9e40f011adae(), "magicboxJokerOffset").x ?? 0, getscriptbundlefieldvalue(function_961d9e40f011adae(), "magicboxJokerOffset").y ?? 0, getscriptbundlefieldvalue(function_961d9e40f011adae(), "magicboxJokerOffset").z ?? 0);
    axis = anglestoaxis(self.var_aaebed696583903c.angles);
    var_d744f1c2566061e5 = axis["forward"] * var_98bed63d542dcd0a[0] + axis["right"] * var_98bed63d542dcd0a[1] + axis["up"] * var_98bed63d542dcd0a[2];
    var_98bed63d542dcd0a = var_d744f1c2566061e5;
    var_e70fb826a625c90f = (getscriptbundlefieldvalue(function_961d9e40f011adae(), "magicboxJokerOffsetAngles").x ?? 0, getscriptbundlefieldvalue(function_961d9e40f011adae(), "magicboxJokerOffsetAngles").y ?? 0, getscriptbundlefieldvalue(function_961d9e40f011adae(), "magicboxJokerOffsetAngles").z ?? 0);
    thread function_3425cf4eea5c969d(self.var_a98a7370438b4bbc);

    if(getdvarint(@ "hash_fc74f94143cf660f", 1)) {
      v_origin = self.var_aaebed696583903c.origin + var_98bed63d542dcd0a;
      v_angles = self.var_aaebed696583903c.angles;
      self.var_aaebed696583903c delete();
      self.var_aaebed696583903c = utility::spawn_model(self.var_a98a7370438b4bbc, v_origin, v_angles);
    } else {
      self.var_aaebed696583903c setModel(self.var_a98a7370438b4bbc);
    }

    level.var_b76d7e40e851276e = self.var_aaebed696583903c;
    params = spawnStruct();
    params.var_b76d7e40e851276e = self.var_aaebed696583903c;
    params.var_349a0723ed9ac19c = self;
    self.var_37f3a4cd8252c9f0 callback::callback("mrp_appeared", params);
    self.var_aaebed696583903c dontinterpolate();

    if(self.var_dc41a51effa51e7f) {
      self.var_aaebed696583903c.angles = combineangles(self.mdl_magicbox.angles, self.var_dc41a51effa51e7f);
    } else {
      self.var_aaebed696583903c.angles = combineangles(self.var_aaebed696583903c.angles, (0, -90, 0) + var_e70fb826a625c90f);
    }

    self.var_c73496e2485e061c = 1;
    level.var_410b736ba41817c2 = 0;
    self.var_410b736ba41817c2 = 0;
    level.var_70c5979783790e1b = undefined;

    if(isPlayer(self.var_37f3a4cd8252c9f0) && getdvarint(@ "hash_f11373f0685d1fa4", 1)) {
      function_610111e183dc2398();
    }

    function_2113ca9f2de90480("moved");
    utility::ent_flag_clear("magicbox_weapon_roulette_active");
    function_69dbb1d398532e24();
    return;
  }

  if(var_95148097466d1460) {
    if(!isDefined(var_6fd7a3ca641e77b1)) {
      var_9ff2f93ccbf71b93 = getscriptbundle(self.var_182083fc5337ebe9);
      baseweaponname = var_9ff2f93ccbf71b93.baseweapon;
      var_6828becb300b1c44 = item_weapon::function_e3101668a21a4237(var_9ff2f93ccbf71b93);
      var_6fd7a3ca641e77b1 = weapon::buildweapon(baseweaponname, var_6828becb300b1c44.attachments);

      if(isPlayer(self.var_37f3a4cd8252c9f0)) {
        var_45e2a5990e58404e = self.var_37f3a4cd8252c9f0 weaponmetadata::function_c68204eff69ed046(baseweaponname);
      }

      if(isDefined(var_45e2a5990e58404e)) {
        var_6fd7a3ca641e77b1 = var_45e2a5990e58404e;
      }
    }
  } else {
    v_origin = self.var_aaebed696583903c.origin;
    v_angles = self.var_aaebed696583903c.angles;
    self.var_aaebed696583903c delete();
    self.var_aaebed696583903c = content_manager::spawn_script_model(self, var_9ff2f93ccbf71b93.worldmodel, undefined, undefined, v_origin);
    self.var_aaebed696583903c.origin = v_origin;
    self.var_aaebed696583903c.angles = v_angles;

    if(self.var_1d277c93fff5ec4d) {
      self.var_b6ab38b21959c7ec = function_c19ee905418ebc92(var_9ff2f93ccbf71b93);
    }
  }

  if(self.var_dc41a51effa51e7f) {
    self.var_aaebed696583903c.angles = combineangles(self.mdl_magicbox.angles, self.var_dc41a51effa51e7f);
  } else if(isDefined(var_9ff2f93ccbf71b93.ref)) {
    angleoffset = function_867f63c990ceb381(var_9ff2f93ccbf71b93.ref);
    originoffset = function_7f3e570ed34d0320(var_9ff2f93ccbf71b93.ref);
    self.var_aaebed696583903c.angles = combineangles(self.var_aaebed696583903c.angles, angleoffset);
    self.var_aaebed696583903c.origin += originoffset;
  }

  if(self.var_37f3a4cd8252c9f0.var_d6157e607ef0ac64) {
    self.var_37f3a4cd8252c9f0 utility::waittill_any_timeout(5, "weapon_carousel_finished");
  }

  if(getdvarint(@ "hash_6965cd369482e004", 1)) {
    v_origin = self.var_aaebed696583903c.origin;
    v_angles = self.var_aaebed696583903c.angles;
    self.var_aaebed696583903c delete();
    self.var_aaebed696583903c = utility::spawn_model("tag_origin", v_origin, v_angles);
    spawnoptions = common_item::function_bc5ff2958b71a708(self.var_aaebed696583903c.origin, self.var_aaebed696583903c.angles);
    spawnoptions.var_f35b5b18b029c493 = 0;
    spawnoptions.weapon = var_6fd7a3ca641e77b1;

    if(isweapon(spawnoptions.weapon) && isPlayer(self.var_37f3a4cd8252c9f0)) {
      spawnoptions.weapon = self.var_37f3a4cd8252c9f0 weapon_utility::function_82abd5dde633d1a3(spawnoptions.weapon);
    }

    if(isPlayer(self.var_37f3a4cd8252c9f0)) {
      var_45e2a5990e58404e = self.var_37f3a4cd8252c9f0 weaponmetadata::function_c68204eff69ed046(baseweaponname);
    }

    if(isDefined(var_45e2a5990e58404e)) {
      spawnoptions.weapon = var_45e2a5990e58404e;
    }

    if(!getdvarint(@ "hash_a5e93f4b8f0b42a1", 1)) {
      spawnoptions.weapon = undefined;
    }

    item = common_item::function_61c2c0251e742ffd(var_9ff2f93ccbf71b93, undefined, spawnoptions);

    if(isPlayer(self.var_37f3a4cd8252c9f0) && isweapon(item.weaponobj)) {
      self.var_37f3a4cd8252c9f0 loadweaponsforplayer([item.weaponobj], 1);
    }

    if(!isDefined(item)) {
      assertmsg("<dev string:x9a6>" + (var_9ff2f93ccbf71b93.ref ?? "<dev string:x9b9>") + "<dev string:x9c3>");
      function_d142455c86acfc14();
      return;
    }

    item.disable = 1;
    item.loot_source = "magicbox";
    item utility::scriptable_clearparententity();
    item utility::scriptable_setparententity(self.var_aaebed696583903c);
    item utility::function_7c10ea82c1e305b8(item.type, #"mystery_box_interact");
    self.var_aaebed696583903c.item = item;
    item.disable = undefined;
  } else {
    self.var_aaebed696583903c show();
  }

  self.var_aaebed696583903c.var_349a0723ed9ac19c = self;
  self.var_aaebed696583903c.var_9ff2f93ccbf71b93 = var_9ff2f93ccbf71b93;
  self.var_aaebed696583903c.var_2e08e94c9cb1747c = var_9ff2f93ccbf71b93.baseweapon;

  if(!isDefined(self.var_aaebed696583903c.var_2e08e94c9cb1747c)) {
    self.var_aaebed696583903c.var_2e08e94c9cb1747c = var_9ff2f93ccbf71b93.fullweaponname ?? var_9ff2f93ccbf71b93.ref;
  }

  self.var_aaebed696583903c.var_402ae5c3e018c97f = self.var_402ae5c3e018c97f;
  self.var_aaebed696583903c.var_70598bcf767c22b6 = self.var_70598bcf767c22b6;
  self.var_aaebed696583903c.var_2e2b82eaf9ffc45f = self.var_2e2b82eaf9ffc45f;
  self.var_aaebed696583903c.var_5875ea9ebe2e7c9d = self.var_5875ea9ebe2e7c9d;
  self.var_aaebed696583903c.var_c472ba9c1811f8cf = self.var_c472ba9c1811f8cf;
  self.var_aaebed696583903c.var_b6ab38b21959c7ec = self.var_b6ab38b21959c7ec ?? "none";
  logstring("====Magic Box Rarity and Weapon: " + self.var_aaebed696583903c.var_b6ab38b21959c7ec + " " + self.var_aaebed696583903c.var_2e08e94c9cb1747c + " for " + (self.var_37f3a4cd8252c9f0.name ?? "<disconnected>"));

  if(self.var_37f3a4cd8252c9f0.var_d6157e607ef0ac64) {
    self.var_37f3a4cd8252c9f0 utility::waittill_any_timeout(5, "weapon_carousel_finished");
  }

  if(getdvarint(@ "hash_6965cd369482e004", 1)) {
    self.var_aaebed696583903c.interact = interaction::function_2558ae94964fd952(self.var_aaebed696583903c.item, &function_4494528bb919d011);
    self.var_aaebed696583903c.interact interaction::function_c20d98995f855f91();
    self.var_aaebed696583903c.interact interaction::function_3d5329c553924b3();
    self.var_aaebed696583903c notsolid();
  } else {
    var_abef44e348b635f9 = function_1ff518b6ccecd03b(self.var_aaebed696583903c.var_2e08e94c9cb1747c, var_9ff2f93ccbf71b93);
    var_229923b701573613 = function_53634ba9f6a38fa4(self.var_aaebed696583903c.var_b6ab38b21959c7ec);
    self.var_aaebed696583903c.var_a98a7370438b4bbc = var_9ff2f93ccbf71b93.worldmodel ?? "tag_origin";
    self.var_aaebed696583903c setModel(self.var_aaebed696583903c.var_a98a7370438b4bbc);
    var_59bc5153e61d5788 = function_220b7706d57846d9(self.var_aaebed696583903c.var_b6ab38b21959c7ec);
    self.var_aaebed696583903c.var_720daaeaaf433f27 = outline::outlineenableforall(self.var_aaebed696583903c, var_59bc5153e61d5788, "level_script");
    self.var_aaebed696583903c.interact = interaction::register_interact(self.var_aaebed696583903c.origin, 64, &function_f289ba80c654e2e1, undefined, undefined, undefined, undefined, "HINT_BUTTON");
    self.var_aaebed696583903c.interact interaction::function_316e9b54139e4683(&function_cda75531450aac03);
    self.var_aaebed696583903c.interact interaction::function_3d5329c553924b3();
    self.var_aaebed696583903c.interact setusefov(80);
    self.var_aaebed696583903c notsolid();
  }

  self.var_aaebed696583903c.cost = self.script_cost ?? 950;
  self.mdl_magicbox function_59fb358a01aea2b6(self.var_aaebed696583903c.var_b6ab38b21959c7ec);

  if(isPlayer(self.var_37f3a4cd8252c9f0)) {
    if(self.var_37f3a4cd8252c9f0.var_d6157e607ef0ac64) {
      self.var_37f3a4cd8252c9f0 utility::waittill_any_timeout(5, "weapon_carousel_finished");
    }

    if(getdvarint(@ "hash_6965cd369482e004", 1)) {
      foreach(player in level.players) {
        self.var_aaebed696583903c.interact disablescriptableplayeruse(player);
      }

      if(self.var_37f3a4cd8252c9f0.var_432159241a2f9367) {
        function_610111e183dc2398();
      } else if(level.var_8a032a823f2ea506) {
        foreach(player in level.players) {
          self.var_aaebed696583903c.interact thread function_f640f9d8e34585c7(0.2, player);
        }
      } else {
        self.var_aaebed696583903c.interact thread function_f640f9d8e34585c7(0.2, self.var_37f3a4cd8252c9f0);
      }
    } else if(level.var_8a032a823f2ea506) {
      self.var_aaebed696583903c.interact enableplayeruseforallplayers();
    } else {
      self.var_aaebed696583903c.interact disableplayeruseforallplayers();
      self.var_aaebed696583903c.interact enableplayeruse(self.var_37f3a4cd8252c9f0);
    }
  }

  itemid = common_item::items_getlootidfromref(var_9ff2f93ccbf71b93.ref);
  params = spawnStruct();
  params.itembundle = var_9ff2f93ccbf71b93;
  params.lootid = itemid;
  params.cost = self.cost ?? 950;
  params.currency = level.var_13507d8e1dd3ee3d;
  params.var_4e0aa9a7c35d4dce = self.var_aaebed696583903c.var_402ae5c3e018c97f;
  params.var_15823e486f78cb79 = self.var_aaebed696583903c.var_c472ba9c1811f8cf;
  self.var_37f3a4cd8252c9f0 callback::callback("magicbox_item_revealed", params);
  self.var_aaebed696583903c.interact.var_aaebed696583903c = self.var_aaebed696583903c;
  var_a617d0a2304ac099 = getscriptbundlefieldvalue(function_961d9e40f011adae(), "returnType");

  if(var_a617d0a2304ac099 == "StartPosition") {
    var_3cd94f5fc7055bf5 = self.var_e2fc5f6c80eed3d2;
  } else {
    var_3cd94f5fc7055bf5 = self.var_aaebed696583903c.origin;
  }

  self.var_aaebed696583903c moveTo(var_3cd94f5fc7055bf5, 12, 6);
  self.var_aaebed696583903c thread function_80fa7b4228afb948();
  str_notify = self.var_aaebed696583903c.interact function_a2ee2e57e51b2596();

  if(isDefined(self.var_aa671b7b1bcaf7e2)) {
    self.var_aa671b7b1bcaf7e2 utility::delaycall(1, &delete);
  }

  result = ["drop_magicbox_weapon": "dropped", "force_respin": "force_respin", "death": "picked_up", "picked_up_weapon": "picked_up", "timeout": "expired"][str_notify] ?? "";
  function_2113ca9f2de90480(result, itemid, var_9ff2f93ccbf71b93.ref);
  function_d142455c86acfc14(str_notify);
}

function private function_f640f9d8e34585c7(delay, var_4fa73f32f4513e1e) {
  level endon(#"game_ended");
  self endon(#"death");
  var_4fa73f32f4513e1e endon(#"death_or_disconnect");
  wait delay;

  if(self && var_4fa73f32f4513e1e) {
    self enablescriptableplayeruse(var_4fa73f32f4513e1e);
  }
}

function private function_2113ca9f2de90480(result, itemid, itemref) {
  if(!isPlayer(self.var_37f3a4cd8252c9f0)) {
    return;
  }

  self.var_37f3a4cd8252c9f0 dlog_recordplayerevent("dlog_event_magicbox_spin_done", ["match_time_ms", gettime() ?? 0, "magicbox_x", self.mdl_magicbox.origin[0] ?? 0, "magicbox_y", self.mdl_magicbox.origin[1] ?? 0, "magicbox_z", self.mdl_magicbox.origin[2] ?? 0, "result", result ?? "", "item_id", itemid ?? 0, "item_ref", itemref ?? ""]);
}

function function_d142455c86acfc14(str_notify) {
  if(isent(self.var_aaebed696583903c.interact)) {
    self.var_aaebed696583903c.interact delete();
  } else if(isDefined(self.var_aaebed696583903c.interact) && self.var_aaebed696583903c.interact isscriptableinstance()) {
    self.var_aaebed696583903c.interact notify(#"death");
    self.var_aaebed696583903c.interact freescriptable();
  }

  if(isent(self.var_aaebed696583903c)) {
    self.var_aaebed696583903c delete();
  }

  utility::ent_flag_clear("magicbox_weapon_roulette_active");

  if(str_notify == "force_respin") {
    if(isDefined(self.mdl_magicbox)) {
      self.mdl_magicbox setscriptablepartstate("base", "closing");
      self.mdl_magicbox.interact.var_349a0723ed9ac19c.var_4da360839b7baec4 = undefined;
    }

    var_3fd9c86439f67e64 = function_b92e168de598ca0b(self.var_37f3a4cd8252c9f0, str_notify);
    thread function_ce9148d7dfdf60e9(var_3fd9c86439f67e64, undefined, 1);
    return;
  }

  self.mdl_magicbox function_433f50cee49f0757();
}

function private function_3425cf4eea5c969d(var_b5a670031fe7115d, n_time = 5) {
  self notify(#"hash_cb65222dc09f023f");
  self endon(#"hash_cb65222dc09f023f");

  if(!isDefined(var_b5a670031fe7115d)) {
    return;
  }

  if(isent(var_b5a670031fe7115d)) {
    var_b5a670031fe7115d val::set("magicbox", "hide", 2);
  }

  a_players = getplayersinradius(self.mdl_magicbox.origin, 700);

  foreach(player in a_players) {
    if(isPlayer(player)) {
      if(isent(var_b5a670031fe7115d)) {
        player utility::player_prestream_assets("magicbox", "entity", var_b5a670031fe7115d, 700, n_time);
        continue;
      }

      player utility::player_prestream_assets("magicbox", "model", var_b5a670031fe7115d, 700, n_time);
    }
  }

  utility::waittill_any_timeout(n_time, "magicbox_left", "magicbox_closed");

  if(isent(var_b5a670031fe7115d)) {
    var_b5a670031fe7115d delete();
  }
}

function function_1ff518b6ccecd03b(var_2e08e94c9cb1747c, item) {
  var_abef44e348b635f9 = &"shared_hintstrings/default_weapon_wallbuy_name";

  if(self.var_402ae5c3e018c97f && isDefined(item.titlestring)) {
    var_abef44e348b635f9 = item.titlestring;
  } else if(isDefined(item.descstring)) {
    var_abef44e348b635f9 = item.descstring;
  } else {
    weapon = makeweapon(var_2e08e94c9cb1747c);
    var_abef44e348b635f9 = weapon.displayname;
  }

  return var_abef44e348b635f9;
}

function function_b489da2c03885df5(item) {
  if(isDefined(item.descstring)) {
    return item.descstring;
  }

  return &"";
}

function function_cda75531450aac03(usable, player) {
  var_abef44e348b635f9 = usable.var_aaebed696583903c function_1ff518b6ccecd03b(usable.var_aaebed696583903c.var_2e08e94c9cb1747c, usable.var_aaebed696583903c.var_9ff2f93ccbf71b93);
  var_229923b701573613 = usable.var_aaebed696583903c function_53634ba9f6a38fa4(usable.var_aaebed696583903c.var_b6ab38b21959c7ec);

  if(usable.var_aaebed696583903c.var_402ae5c3e018c97f) {
    var_ed466fad37317edc = function_b489da2c03885df5(usable.var_aaebed696583903c.var_9ff2f93ccbf71b93);
    var_f1307c22e2173d6a = &"shared_hintstrings/magicbox_buttoncallout_scorestreak";
  }

  if(equipment_mp::isequipmentlethal(usable.var_aaebed696583903c.var_9ff2f93ccbf71b93.ref) || equipment_mp::isequipmenttactical(usable.var_aaebed696583903c.var_9ff2f93ccbf71b93.ref)) {
    var_f1307c22e2173d6a = &"shared_hintstrings/magicbox_buttoncallout_equipment";
  }

  obj = {
    #icon: usable.var_aaebed696583903c.var_9ff2f93ccbf71b93.icon, #description: var_ed466fad37317edc ?? var_229923b701573613, #title: var_abef44e348b635f9, #buttoncallout: var_f1307c22e2173d6a ?? &"shared_hintstrings/magicbox_buttoncallout_weapon", #params: [var_abef44e348b635f9], #string: var_229923b701573613, #type: "HINT_BUTTON"};
  return obj;
}

function function_e034b4cbe8f5aed6(cost, var_349a0723ed9ac19c) {
  if(utility::flag("powerup_fire_sale_active") && !utility::ent_flag("powerup_fire_sale_active")) {
    cost = var_349a0723ed9ac19c.var_efb81cce3516fda ?? 950;
  }

  if(isDefined(self.perks["specialty_exfil_mystery_box_percent_reward"])) {
    cost = int(cost * level.perkbundles["specialty_exfil_mystery_box_percent_reward"].var_b3e0db53d1024142);
  }

  if(utility::issharedfuncdefined(#"zombie", #"hash_f24224b472aa905")) {
    var_7389273e5a3ba72a = utility::callsharedfunc(#"zombie", #"hash_f24224b472aa905", var_349a0723ed9ac19c);
    cost = var_7389273e5a3ba72a ?? cost;
  }

  return cost;
}

function function_d6cb29bad3ee9a9(player) {
  var_2967abb6e36c57ca = self;
  itembundle = var_2967abb6e36c57ca.var_aaebed696583903c.var_9ff2f93ccbf71b93;
  var_349a0723ed9ac19c = var_2967abb6e36c57ca.var_aaebed696583903c.var_349a0723ed9ac19c;
  var_2967abb6e36c57ca.var_f7d425332dfd14bc = function_535a73eae8edf8b7(player, var_2967abb6e36c57ca.var_aaebed696583903c, var_349a0723ed9ac19c);
  var_2967abb6e36c57ca.var_f7d425332dfd14bc.var_90cdc5dbcd319e5d = 1;
  var_6a9e98623b59cbaf = common_item::function_61c2c0251e742ffd(itembundle, undefined, var_2967abb6e36c57ca.var_f7d425332dfd14bc);

  if(isDefined(var_6a9e98623b59cbaf)) {
    var_6a9e98623b59cbaf.var_328ae4e0cf700246 = 1;
    var_6a9e98623b59cbaf.itembundle = itembundle;
    var_6a9e98623b59cbaf.var_402ae5c3e018c97f = var_2967abb6e36c57ca.var_aaebed696583903c.var_402ae5c3e018c97f;
    var_6a9e98623b59cbaf.var_c472ba9c1811f8cf = var_2967abb6e36c57ca.var_aaebed696583903c.var_c472ba9c1811f8cf;
    var_6a9e98623b59cbaf.cost = var_2967abb6e36c57ca.var_aaebed696583903c.cost;
    var_6a9e98623b59cbaf.var_349a0723ed9ac19c = var_349a0723ed9ac19c;
    var_6a9e98623b59cbaf thread common_item::items_scriptable_waitandcleanup(30);
    var_6a9e98623b59cbaf.interact = interaction::function_2558ae94964fd952(var_6a9e98623b59cbaf, &function_4494528bb919d011);
    params = {
      #itembundlename: var_349a0723ed9ac19c.var_182083fc5337ebe9, #var_6a9e98623b59cbaf: var_6a9e98623b59cbaf
    };
    level callback::callback(#"player_item_drop", params);
    var_2967abb6e36c57ca notify(#"drop_magicbox_weapon");
  }

  return var_6a9e98623b59cbaf;
}

function function_4494528bb919d011(player) {
  itembundle = self.itembundle ?? self.var_aaebed696583903c.var_9ff2f93ccbf71b93;

  if(itembundle.subtype == "aethertool") {
    if(player isswitchingweapon()) {
      return;
    }

    var_ea205d6c9da74974 = player item_weapon::function_fb81bd2fe070faa6(player getcurrentweapon());

    if(var_ea205d6c9da74974 >= itembundle.rarity) {
      return;
    }
  }

  var_6691fe43150a092f = 0;

  if(function_c2e50a32d8592f77(player, self.weaponobj)) {
    if(!isDefined(self.var_951c89546ec50477)) {
      self.var_951c89546ec50477 = 0;
    }

    self.var_951c89546ec50477++;
    self.var_951c89546ec50477 = int(clamp(self.var_951c89546ec50477, 0, level.var_eda995bb839c4aa));
    self.var_768b3618cd111c7e = 1;
    self.var_8ec85d3827383d6a = #"magicbox";
    var_6691fe43150a092f = 1;
  }

  self.pickup_source = #"magicbox";
  params = spawnStruct();
  params.objweapon = self.weaponobj;
  params.itembundle = itembundle;
  params.lootid = common_item::items_getlootidfromref(self.itembundle.ref ?? self.var_aaebed696583903c.var_9ff2f93ccbf71b93.ref);
  params.cost = self.cost ?? self.var_aaebed696583903c.cost ?? 950;
  params.currency = level.var_13507d8e1dd3ee3d;
  params.var_4e0aa9a7c35d4dce = self.var_402ae5c3e018c97f ?? self.var_aaebed696583903c.var_402ae5c3e018c97f;
  params.var_15823e486f78cb79 = self.var_c472ba9c1811f8cf ?? self.var_aaebed696583903c.var_c472ba9c1811f8cf;
  params.var_6691fe43150a092f = var_6691fe43150a092f;
  params.var_328ae4e0cf700246 = self.var_328ae4e0cf700246;

  if(isPlayer(player)) {
    var_45e2a5990e58404e = player weaponmetadata::function_c68204eff69ed046(self.weaponobj.basename);

    if(isDefined(var_45e2a5990e58404e)) {
      params.objweapon = var_45e2a5990e58404e;
    }

    if(player utility::callsharedfunc(#"gametype", #"hash_f9e2fd3c47c40374", self, params.lootid)) {
      return;
    }
  }

  player callback::callback("magicbox_purchase", params);
  self.var_f7d425332dfd14bc = function_535a73eae8edf8b7(player, self.var_aaebed696583903c, self.var_349a0723ed9ac19c);
  self notify(#"picked_up_weapon");
}

function function_f289ba80c654e2e1(player) {
  var_aaebed696583903c = self.var_aaebed696583903c;

  if(isPlayer(player) && isPlayer(var_aaebed696583903c.var_349a0723ed9ac19c.var_37f3a4cd8252c9f0)) {
    if(!var_aaebed696583903c.var_349a0723ed9ac19c.var_4da360839b7baec4 && player != var_aaebed696583903c.var_349a0723ed9ac19c.var_37f3a4cd8252c9f0) {
      return;
    }
  }

  if(player.var_432159241a2f9367) {
    return;
  }

  var_482e9999b75ed3d8 = istrue(player utility::callsharedfunc(#"zombie", #"hash_3930894d8d2f0ee6", "specialty_z_mod", #"z_mod_pack_mule"));
  fakeitem = spawnStruct();
  var_9ff2f93ccbf71b93 = var_aaebed696583903c.var_9ff2f93ccbf71b93;
  fakeitem.weaponobj = var_aaebed696583903c.weaponobj;
  fakeitem.var_6828becb300b1c44 = var_aaebed696583903c.var_6828becb300b1c44;

  if(!var_aaebed696583903c.var_402ae5c3e018c97f) {
    weaponobj = fakeitem.weaponobj;

    if(!isDefined(weaponobj)) {
      weaponobj = item_weapon::function_477bf1207c6672a5(var_9ff2f93ccbf71b93);
    }

    clipammo = weaponclipsize(weaponobj);
    stockammo = utility::get_max_stock_ammo(weaponobj, var_482e9999b75ed3d8);
    fakeitem.count = common_item::function_598dd39282efb544(clipammo);
    fakeitem.weaponstockammo = stockammo;
  } else {
    fakeitem.count = 1;
    fakeitem.var_9d84756796dfbd69 = 1;
  }

  var_4e68d5c61b67187f = function_535a73eae8edf8b7(player, var_aaebed696583903c);

  if(function_c2e50a32d8592f77(player, self.var_aaebed696583903c)) {
    if(!isDefined(fakeitem.var_951c89546ec50477)) {
      fakeitem.var_951c89546ec50477 = 0;
    }

    fakeitem.var_951c89546ec50477++;
    fakeitem.var_951c89546ec50477 = int(clamp(fakeitem.var_951c89546ec50477, 0, level.var_eda995bb839c4aa));
    fakeitem.var_768b3618cd111c7e = 1;
    fakeitem.var_8ec85d3827383d6a = #"magicbox";
  }

  fakeitem.loot_source = "magicbox";
  var_5d8cc93233d1451a = player common_item::function_3f39e7be347cf7e1(var_9ff2f93ccbf71b93, fakeitem, var_4e68d5c61b67187f);

  if(isarray(var_5d8cc93233d1451a) && isweapon(var_5d8cc93233d1451a[1])) {
    var_5d8cc93233d1451a = var_5d8cc93233d1451a[1];
  }

  params = spawnStruct();
  params.objweapon = var_5d8cc93233d1451a;
  params.itembundle = var_9ff2f93ccbf71b93;
  params.lootid = common_item::items_getlootidfromref(var_9ff2f93ccbf71b93.ref);
  params.cost = self.cost ?? 950;
  params.currency = level.var_13507d8e1dd3ee3d;
  params.var_4e0aa9a7c35d4dce = var_aaebed696583903c.var_402ae5c3e018c97f;
  params.var_15823e486f78cb79 = var_aaebed696583903c.var_c472ba9c1811f8cf;
  player callback::callback("magicbox_purchase", params);
  var_aaebed696583903c delete();

  if(isDefined(self)) {
    self delete();
  }
}

function function_535a73eae8edf8b7(player, var_aaebed696583903c, var_349a0723ed9ac19c) {
  var_349a0723ed9ac19c = var_349a0723ed9ac19c ?? var_aaebed696583903c.var_349a0723ed9ac19c;

  if(isDefined(var_349a0723ed9ac19c.origin) && isDefined(var_349a0723ed9ac19c.angles)) {
    if(!isDefined(var_349a0723ed9ac19c.var_ac80ecc1650b7cf2) || var_349a0723ed9ac19c.var_ac80ecc1650b7cf2 >= 12) {
      var_349a0723ed9ac19c.var_ac80ecc1650b7cf2 = 0;
    }

    if(isent(var_349a0723ed9ac19c.mdl_magicbox) && var_349a0723ed9ac19c.mdl_magicbox tagexists("tag_hint")) {
      startorigin = var_349a0723ed9ac19c.mdl_magicbox gettagorigin("tag_hint");
    } else {
      startorigin = var_349a0723ed9ac19c.origin;
    }

    forwardangles = var_349a0723ed9ac19c.angles + (0, 90, 0);
    forwarddirection = anglesToForward(forwardangles);
    endorigin = startorigin + forwarddirection * 120;
    trace_contents = trace::create_contents(0, 1, 1, 1, 1, 1, 1, 0, 1, 1, 0, 0, 1);
    trace_results = trace::ray_trace(startorigin, endorigin + forwarddirection * 18, [var_aaebed696583903c, var_349a0723ed9ac19c.mdl_magicbox], trace_contents);
    var_afa21d84ba1b232b = trace_results["position"] - forwarddirection * 18;

    if(ispointonnavmesh(var_afa21d84ba1b232b)) {
      endorigin = getclosestpointonnavmesh(var_afa21d84ba1b232b) ?? var_afa21d84ba1b232b;
    } else {
      endorigin = getclosestpointonnavmesh(player.origin) ?? player.origin;
    }

    if(utility::issharedfuncdefined(#"zombie", #"hash_bad01cbc996e3dba") && !utility::callsharedfunc(#"zombie", #"hash_bad01cbc996e3dba", endorigin)) {
      endorigin = player.origin;
    }

    var_4e68d5c61b67187f = common_item::function_b94327aa4c1b718b(endorigin, player);
    var_4e68d5c61b67187f.spawnpositionindex = var_349a0723ed9ac19c.var_ac80ecc1650b7cf2;
    var_4e68d5c61b67187f.var_44d5025c8cfbd48e = 12;
    var_4e68d5c61b67187f.var_2321e933cbdf46d8 = 20;
    var_4e68d5c61b67187f.var_34444f0dda11f0d5 = 20;
    var_349a0723ed9ac19c.var_ac80ecc1650b7cf2++;
  }

  return var_4e68d5c61b67187f;
}

function function_f3335515689aea95() {
  var_b7e1590dfb926491 = function_f4142ab06209d880();

  if(isDefined(var_b7e1590dfb926491.var_71fedfc7f7d51eb4)) {
    return (var_b7e1590dfb926491.var_71fedfc7f7d51eb4 + clamp(level.players.size, 1, 6));
  }

  return 5;
}

function function_e3b0708d3db476e7() {
  var_b7e1590dfb926491 = function_f4142ab06209d880();

  if(isDefined(var_b7e1590dfb926491.var_4784294c9b87b201)) {
    return var_b7e1590dfb926491.var_4784294c9b87b201;
  }

  return 5;
}

function function_80a5548590287002(var_410b736ba41817c2) {
  var_b7e1590dfb926491 = function_f4142ab06209d880();

  if(isDefined(var_b7e1590dfb926491) && isarray(var_b7e1590dfb926491.var_cfbdc7cea4fbeaf7)) {
    foreach(var_d7cba32dce497f81 in var_b7e1590dfb926491.var_cfbdc7cea4fbeaf7) {
      if(var_410b736ba41817c2 >= var_d7cba32dce497f81.minuses && var_410b736ba41817c2 <= var_d7cba32dce497f81.maxuses) {
        return utility::percent_chance(var_d7cba32dce497f81.percentchance);
      }
    }
  }

  if(var_410b736ba41817c2 <= function_e3b0708d3db476e7()) {
    return 0;
  }

  return utility::percent_chance(40);
}

function function_867f63c990ceb381(itemname) {
  var_95c09b8cca989a4 = getscriptbundlefieldvalue(function_961d9e40f011adae(), "itemAngleStruct");

  if(isDefined(var_95c09b8cca989a4)) {
    foreach(var_c5d69ecdd6138488 in var_95c09b8cca989a4) {
      if(itemname == var_c5d69ecdd6138488.itemname) {
        return (var_c5d69ecdd6138488.pitch, var_c5d69ecdd6138488.yaw, var_c5d69ecdd6138488.roll);
      }
    }
  }

  return (0, 0, 0);
}

function function_7f3e570ed34d0320(itemname) {
  var_1bd2ff4a488fe727 = getscriptbundlefieldvalue(function_961d9e40f011adae(), "itemOriginStruct");

  if(isDefined(var_1bd2ff4a488fe727)) {
    foreach(var_c5d69ecdd6138488 in var_1bd2ff4a488fe727) {
      if(itemname == var_c5d69ecdd6138488.itemname) {
        return (var_c5d69ecdd6138488.x, var_c5d69ecdd6138488.y, var_c5d69ecdd6138488.z);
      }
    }
  }

  return (0, 0, 0);
}

function function_867be05bade1bb6a() {
  var_6356a5030ce91076 = getscriptbundlefieldvalue(function_961d9e40f011adae(), "trackMagicBoxUsageGlobally");

  if(var_6356a5030ce91076) {
    return level.var_410b736ba41817c2;
  }

  return self.var_410b736ba41817c2;
}

function function_2f2c153d347d51cd() {
  var_6356a5030ce91076 = getscriptbundlefieldvalue(function_961d9e40f011adae(), "trackMagicBoxUsageGlobally");

  if(var_6356a5030ce91076) {
    return level.var_1c98168ff9213851;
  }

  return self.var_1c98168ff9213851;
}

function function_52a879b4b54e329c(var_b674a7b202792f5a = 0) {
  if(var_b674a7b202792f5a) {
    return 0;
  }

  if(isDefined(level.var_c7164a558fe3d921)) {
    var_e86c37b8c221e036 = [[level.var_c7164a558fe3d921]]();

    if(isDefined(var_e86c37b8c221e036)) {
      return var_e86c37b8c221e036;
    }
  }

  if(level.var_5542fc8f8eafa0c0) {
    iprintlnbold("<dev string:x9f8>");

    return 0;
  }

  if(level.var_70c5979783790e1b) {
    return 1;
  }

  if(utility::flag("powerup_fire_sale_active")) {
    return 0;
  }

  var_1c98168ff9213851 = function_2f2c153d347d51cd();
  var_410b736ba41817c2 = function_867be05bade1bb6a();

  if(!var_1c98168ff9213851) {
    if(var_410b736ba41817c2 >= function_f3335515689aea95()) {
      return 1;
    }
  } else if(var_410b736ba41817c2 < function_e3b0708d3db476e7()) {
    return 0;
  } else {
    return function_80a5548590287002(var_410b736ba41817c2);
  }

  return 0;
}

function function_a2ee2e57e51b2596() {
  str_notify = utility::waittill_any_timeout(12, "picked_up_weapon", "force_respin", "drop_magicbox_weapon", "death");
  return str_notify;
}

function function_80fa7b4228afb948() {
  self endon(#"death");
  wait 0.5;
  var_1b91cf930f8d9e93 = 2304;
  var_614dc16b090b7cf5 = self.var_349a0723ed9ac19c.var_37f3a4cd8252c9f0;

  while(isPlayer(var_614dc16b090b7cf5) && self.var_349a0723ed9ac19c.mdl_magicbox.interact.var_6365ea93403efebd) {
    if((var_614dc16b090b7cf5 ismeleeing() || var_614dc16b090b7cf5.var_23c08b8d00196b63) && distance2dsquared(var_614dc16b090b7cf5.origin, self.origin) < var_1b91cf930f8d9e93) {
      if(utility::within_fov(var_614dc16b090b7cf5.origin, var_614dc16b090b7cf5.angles, self.origin, cos(70))) {
        if(getdvarint(@ "hash_9ad1473010eec536", 1)) {
          if(!var_614dc16b090b7cf5.var_432159241a2f9367) {
            var_6a9e98623b59cbaf = self.item function_d6cb29bad3ee9a9(var_614dc16b090b7cf5);

            if(isDefined(var_6a9e98623b59cbaf)) {
              self.var_349a0723ed9ac19c.var_4da360839b7baec4 = 1;
              var_614dc16b090b7cf5 callback::callback(#"hash_1044cd83bc65db2a", self.var_349a0723ed9ac19c);

              foreach(player in level.players) {
                if(!player.var_432159241a2f9367) {
                  var_6a9e98623b59cbaf enablescriptableplayeruse(player);
                }
              }

              return;
            }
          }
        } else {
          self.var_349a0723ed9ac19c.var_4da360839b7baec4 = 1;
          var_614dc16b090b7cf5 callback::callback(#"hash_1044cd83bc65db2a", self.var_349a0723ed9ac19c);

          if(getdvarint(@ "hash_6965cd369482e004", 1)) {
            foreach(player in level.players) {
              if(!player.var_432159241a2f9367) {
                self.var_349a0723ed9ac19c.var_aaebed696583903c.interact enablescriptableplayeruse(player);
              }
            }
          } else {
            self.var_349a0723ed9ac19c.var_aaebed696583903c.interact enableplayeruseforallplayers();
          }

          self.var_349a0723ed9ac19c.mdl_magicbox setscriptablepartstate("audio_oneshots", "melee_share");

          if(!isDefined(level._effect["magic_box_shared_weapon_fx"])) {
            var_b35a47faa676317e = getscriptbundlefieldvalue(function_961d9e40f011adae(), "magicBoxSharedWeaponVFX");
            assert(isDefined(var_b35a47faa676317e), "<dev string:xa14>");
            level._effect["magic_box_shared_weapon_fx"] = loadfxasset(var_b35a47faa676317e);
          }

          var_5312650444a46cf7 = "j_gun";

          if(!self.var_349a0723ed9ac19c.var_aaebed696583903c tagexists(var_5312650444a46cf7)) {
            if(self.var_349a0723ed9ac19c.var_aaebed696583903c tagexists("tag_origin")) {
              var_5312650444a46cf7 = "tag_origin";
            } else if(self.var_349a0723ed9ac19c.var_aaebed696583903c tagexists("tag_accessory")) {
              var_5312650444a46cf7 = "tag_accessory";
            }
          }

          playFXOnTag(utility::getfx("magic_box_shared_weapon_fx"), self.var_349a0723ed9ac19c.var_aaebed696583903c, var_5312650444a46cf7);
          return;
        }
      }
    }

    waitframe();
  }
}

function on_round_end(params) {}

function function_59fb358a01aea2b6(var_aaf4abd69ed1ce9d = "none") {
  switch (var_aaf4abd69ed1ce9d) {
    case #"hash_883ff07272b4f9c":
    case #"hash_540f19f4cb02adc3":
      self setscriptablepartstate("base", "opened_uncommon");
      break;
    case #"hash_209fa8900070d83d":
    case #"hash_778bb52ecd08072d":
      self setscriptablepartstate("base", "opened_rare");
      break;
    case #"hash_598a30e44f53045f":
    case #"hash_95068103fe897bc8":
      self setscriptablepartstate("base", "opened_epic");
      break;
    case #"hash_35bb3bd014c77f4b":
    case #"hash_d6c98e710a88aa4a":
      self setscriptablepartstate("base", "opened_legendary");
      break;
    case #"hash_d6a6f27ab9e38e15":
      self setscriptablepartstate("base", "opened_ultra_red");
      break;
    case #"hash_22aea56c1711fd5":
    case #"hash_2ac407c1cd5943a9":
    case #"hash_2bb18549e1e51286":
    case #"hash_8d39eb0f19bf9df3":
      self setscriptablepartstate("base", "opened_ultra");
      break;
    case #"hash_1393412d7401c646":
    case #"hash_6c4c3516ab5ce943":
    case #"hash_db653a4972b3c13b":
    case #"hash_f9bb0e989176d455":
      self setscriptablepartstate("base", "opened_default");
      break;
  }
}

function function_53634ba9f6a38fa4(var_aaf4abd69ed1ce9d = "none", var_d48a65ed50c6f5b7 = 0) {
  switch (var_aaf4abd69ed1ce9d) {
    case #"hash_883ff07272b4f9c":
    case #"hash_540f19f4cb02adc3":
      if(var_d48a65ed50c6f5b7) {
        return &"shared_hintstrings/magicbox_grab_weapon_uncommon_shared";
      } else if(getdvarint(@ "hash_9674adda08a0bcc0", 0)) {
        return &"shared_hintstrings/magicbox_grab_weapon_uncommon";
      } else {
        return &"shared_hintstrings/magicbox_grab_weapon_uncommon_noparam";
      }

      break;
    case #"hash_209fa8900070d83d":
    case #"hash_778bb52ecd08072d":
      if(var_d48a65ed50c6f5b7) {
        return &"shared_hintstrings/magicbox_grab_weapon_rare_shared";
      } else if(getdvarint(@ "hash_9674adda08a0bcc0", 0)) {
        return &"shared_hintstrings/magicbox_grab_weapon_rare";
      } else {
        return &"shared_hintstrings/magicbox_grab_weapon_rare_noparam";
      }

      break;
    case #"hash_598a30e44f53045f":
    case #"hash_95068103fe897bc8":
      if(var_d48a65ed50c6f5b7) {
        return &"shared_hintstrings/magicbox_grab_weapon_epic_shared";
      } else if(getdvarint(@ "hash_9674adda08a0bcc0", 0)) {
        return &"shared_hintstrings/magicbox_grab_weapon_epic";
      } else {
        return &"shared_hintstrings/magicbox_grab_weapon_epic_noparam";
      }

      break;
    case #"hash_35bb3bd014c77f4b":
    case #"hash_d6c98e710a88aa4a":
      if(var_d48a65ed50c6f5b7) {
        return &"shared_hintstrings/magicbox_grab_weapon_legendary_shared";
      } else if(getdvarint(@ "hash_9674adda08a0bcc0", 0)) {
        return &"shared_hintstrings/magicbox_grab_weapon_legendary";
      } else {
        return &"shared_hintstrings/magicbox_grab_weapon_legendary_noparam";
      }

      break;
    case #"hash_22aea56c1711fd5":
    case #"hash_1393412d7401c646":
    case #"hash_2ac407c1cd5943a9":
    case #"hash_2bb18549e1e51286":
    case #"hash_6c4c3516ab5ce943":
    case #"hash_8d39eb0f19bf9df3":
    case #"hash_d6a6f27ab9e38e15":
    case #"hash_db653a4972b3c13b":
    case #"hash_f9bb0e989176d455":
      if(var_d48a65ed50c6f5b7) {
        return &"shared_hintstrings/magicbox_grab_weapon_shared";
      } else if(getdvarint(@ "hash_9674adda08a0bcc0", 0)) {
        return &"shared_hintstrings/magicbox_grab_weapon";
      } else {
        return &"shared_hintstrings/magicbox_grab_weapon_noparam";
      }

      break;
  }

  return 0;
}

function function_220b7706d57846d9(rarity = "none") {
  switch (rarity) {
    case 1:
    case #"hash_883ff07272b4f9c":
    case #"hash_540f19f4cb02adc3":
      return "outline_depth_green";
    case 2:
    case #"hash_209fa8900070d83d":
    case #"hash_778bb52ecd08072d":
      return "outline_depth_blue";
    case 3:
    case #"hash_598a30e44f53045f":
    case #"hash_95068103fe897bc8":
      return "outline_depth_purple";
    case 4:
    case #"hash_35bb3bd014c77f4b":
    case #"hash_d6c98e710a88aa4a":
      return "outline_depth_orange";
    case 5:
    case #"hash_d6a6f27ab9e38e15":
      return "outline_depth_red_ultra";
    case 6:
    case #"hash_22aea56c1711fd5":
    case #"hash_2ac407c1cd5943a9":
    case #"hash_2bb18549e1e51286":
    case #"hash_8d39eb0f19bf9df3":
      return "outline_depth_yellow";
    case 0:
    case #"hash_1393412d7401c646":
    case #"hash_6c4c3516ab5ce943":
    case #"hash_db653a4972b3c13b":
    case #"hash_f9bb0e989176d455":
    default:
      return "outline_depth_white";
  }
}

function function_6f00dd035f2d8f9a(var_94d1ab5da995e573, var_c510aed3e86e3f65) {
  level.var_641b7c91f663ea4f = var_94d1ab5da995e573;
  level.var_104dd1bc9d142921 = var_c510aed3e86e3f65;
  function_8e43becf2ff168b5();
}

function function_2e49cd8681e36211(var_94d1ab5da995e573) {
  level.var_20cf5eda0c956d52 = var_94d1ab5da995e573;
}

function function_c2e50a32d8592f77(player, weaponobj) {
  if(isDefined(level.var_194fcdaee93bf214) && player function_4d0f84f9db991a70(weaponobj)) {
    foreach(func in level.var_194fcdaee93bf214) {
      var_fa916ad9f60cfc8d = [[func]](player);

      if(isDefined(var_fa916ad9f60cfc8d)) {
        return var_fa916ad9f60cfc8d;
      }
    }
  }

  return 0;
}

function function_bc58312eca43bd81(var_f7df5f5a70948570) {
  if(!isDefined(level.var_194fcdaee93bf214)) {
    level.var_194fcdaee93bf214 = [];
  }

  level.var_194fcdaee93bf214 = arraycombineunique(level.var_194fcdaee93bf214, [var_f7df5f5a70948570]);
}

function function_4d0f84f9db991a70(weaponobj) {
  if(!(isDefined(weaponobj) && isDefined(level.var_b6377f00348c4d99[weaponobj.var_1616e6fbba9a722d]))) {
    return false;
  }

  var_db229ddedbf05a34 = utility::callsharedfunc(#"pack_a_punch", #"get_pap_level", weaponobj);

  if(var_db229ddedbf05a34 < level.var_eda995bb839c4aa) {
    return true;
  }

  return false;
}

function function_682f5d6d99881879(var_dbc63e0dd801ae66) {
  mdl_magicbox = var_dbc63e0dd801ae66.mdl_magicbox;

  if(var_dbc63e0dd801ae66.var_9870f882980ab31b) {
    var_dbc63e0dd801ae66.var_9870f882980ab31b = 0;
    mdl_magicbox.interact setusableenabled(0);
    var_dbc63e0dd801ae66.var_9e211bca8759c579 = 1;
  }
}

function function_905cbfe12b2fdf2(var_dbc63e0dd801ae66) {
  mdl_magicbox = var_dbc63e0dd801ae66.mdl_magicbox;

  if(var_dbc63e0dd801ae66.var_9e211bca8759c579) {
    var_dbc63e0dd801ae66.var_9870f882980ab31b = 1;
    mdl_magicbox.interact setusableenabled(1);
    var_dbc63e0dd801ae66.var_9e211bca8759c579 = undefined;
  }
}

function private function_6fe2408779419280() {
  var_344c87cda146b92c = (0, 0, 4);
  var_5fa3f6d1b0b826ae = 0.25;

  while(true) {
    foreach(var_349a0723ed9ac19c in level.var_1bbb5557537e2c0c) {
      if(!isDefined(var_349a0723ed9ac19c.mdl_magicbox)) {
        continue;
      }

      if(isDefined(var_349a0723ed9ac19c.var_93e4a0a8514ca47e) && !isDefined(var_349a0723ed9ac19c.s_destination)) {
        var_349a0723ed9ac19c.s_destination = utility::getStruct(var_349a0723ed9ac19c.var_93e4a0a8514ca47e, "<dev string:xa5c>");
      }

      var_d876b0c0fe4d6eba = "<dev string:xa67>";

      if(var_349a0723ed9ac19c.mdl_magicbox.interact tagexists("<dev string:xa72>")) {
        v_position = var_349a0723ed9ac19c.mdl_magicbox.interact gettagorigin("<dev string:xa72>");
        var_d876b0c0fe4d6eba = "<dev string:xa72>";
      } else {
        v_position = var_349a0723ed9ac19c.mdl_magicbox.interact.origin;
      }

      if(var_349a0723ed9ac19c.var_9870f882980ab31b) {
        sphere(v_position, var_349a0723ed9ac19c.mdl_magicbox.interact.var_cfb168905b4e59ca, (0, 1, 0));

        if(isDefined(var_349a0723ed9ac19c.s_destination)) {
          line(v_position, var_349a0723ed9ac19c.s_destination.origin, (0, 1, 0));
        }
      } else {
        sphere(v_position, var_349a0723ed9ac19c.mdl_magicbox.interact.var_cfb168905b4e59ca, (1, 0, 0));

        if(isDefined(var_349a0723ed9ac19c.s_destination)) {
          line(v_position, var_349a0723ed9ac19c.s_destination.origin, (1, 0, 0));
        }
      }

      if(isDefined(var_349a0723ed9ac19c.var_aaebed696583903c)) {
        sphere(var_349a0723ed9ac19c.var_aaebed696583903c.origin, 5, (0, 0, 1));
        line(var_349a0723ed9ac19c.origin, var_349a0723ed9ac19c.var_aaebed696583903c.origin, (0, 0, 1));

        if(isDefined(var_349a0723ed9ac19c.var_e2fc5f6c80eed3d2) && isDefined(var_349a0723ed9ac19c.var_b84da611d185462)) {
          sphere(var_349a0723ed9ac19c.var_e2fc5f6c80eed3d2, 2, (0.5, 0.5, 1));
          line(var_349a0723ed9ac19c.var_e2fc5f6c80eed3d2, var_349a0723ed9ac19c.var_b84da611d185462, (0.5, 0.5, 1));
          sphere(var_349a0723ed9ac19c.var_b84da611d185462, 2, (0.5, 0.5, 1));
        }
      }

      if(isDefined(var_349a0723ed9ac19c.var_b5a670031fe7115d)) {
        sphere(var_349a0723ed9ac19c.var_b5a670031fe7115d.origin, 5, (1, 1, 0));
        print3d(var_349a0723ed9ac19c.var_b5a670031fe7115d.origin, "<dev string:xa7b>", (1, 1, 0), 1, 0.1);
      }

      print3d(v_position, "<dev string:xa8b>" + var_349a0723ed9ac19c.script_currency, (0, 1, 0), 1, var_5fa3f6d1b0b826ae);
      print3d(v_position - var_344c87cda146b92c * 1, "<dev string:xa9b>" + (var_349a0723ed9ac19c.var_9870f882980ab31b ? "<dev string:xaa7>" : "<dev string:xaab>"), (0, 1, 0), 1, 0.25);
      print3d(v_position - var_344c87cda146b92c * 2, "<dev string:xaae>" + var_349a0723ed9ac19c.var_93e4a0a8514ca47e, (0, 1, 0), 1, 0.25);

      if(var_349a0723ed9ac19c.mdl_magicbox.interact.var_c3520c71cf883b16) {
        var_b7fb3f7044fdbed2 = "<dev string:xac3>";
        var_d876b0c0fe4d6eba = "<dev string:x3af>";
      } else {
        var_b7fb3f7044fdbed2 = "<dev string:xacb>";
        var_d876b0c0fe4d6eba = "<dev string:xad2>" + var_d876b0c0fe4d6eba + "<dev string:xad9>";
      }

      print3d(v_position - var_344c87cda146b92c * 3, "<dev string:xadb>" + var_b7fb3f7044fdbed2 + var_d876b0c0fe4d6eba, (0, 1, 0), 1, 0.25);
      print3d(v_position - var_344c87cda146b92c * 4, "<dev string:xaed>" + (var_349a0723ed9ac19c.targetname ?? "<dev string:x3af>"), (0, 1, 0), 1, 0.25);
      print3d(v_position - var_344c87cda146b92c * 5, "<dev string:xafa>" + (var_349a0723ed9ac19c.script_noteworthy ?? "<dev string:x3af>"), (0, 1, 0), 1, 0.25);
    }

    waitframe();
  }
}

# /