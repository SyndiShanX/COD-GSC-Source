/****************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai_devgui.gsc
****************************************/

#using scripts\common\ai;
#using scripts\common\devgui;
#using scripts\common\values;

#namespace ai_devgui;

function init_ai_devgui() {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x2d>", "<dev string:x36>", &function_1e1b3fb9acae7061);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x42>", "<dev string:x51>", &function_e2a6626d4064e97d);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x63>", "<dev string:x75>", &function_20e54edc2a0ad21d);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x8a>", "<dev string:xaf>", &function_6487b728b6717a29);
  devgui::function_77df7fe7dd273e10();
  devgui::function_9082edeb5db93280("<dev string:xd4>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:xe9>", "<dev string:x104>", &function_1223bd166ba7a0e6, 1);
  devgui::function_77df7fe7dd273e10();
}

function private function_1e1b3fb9acae7061() {
  all_ai = getaiarray();

  foreach(ai in all_ai) {
    if(isalive(ai) && !ai.magic_bullet_shield) {
      ai kill();
    }
  }
}

function private function_e2a6626d4064e97d() {
  all_ai = getaiarray();

  foreach(ai in all_ai) {
    if(isalive(ai)) {
      if(ai.magic_bullet_shield) {
        ai ai::stop_magic_bullet_shield();
      }

      ai val::nuke("<dev string:x11e>");
      ai val::nuke("<dev string:x12b>");
      ai kill();
    }
  }
}

function private function_20e54edc2a0ad21d() {
  ai_enabled = getdvarint(@ "ai_enabled");
  all_ai = getaiarray();

  if(ai_enabled == 0) {
    setsaveddvar(@ "ai_enabled", 1);

    foreach(ai in all_ai) {
      if(isDefined(ai) && isDefined(ai.animplaybackrateoriginal)) {
        ai.animplaybackratedefault = ai.animplaybackrateoriginal;
        ai.animplaybackrateoriginal = undefined;
        ai restartanim(ai getnormalizedanimtime());
      }
    }

    return;
  }

  setsaveddvar(@ "ai_enabled", 0);

  foreach(ai in all_ai) {
    if(isDefined(ai)) {
      if(!isDefined(ai.animplaybackrateoriginal)) {
        ai.animplaybackrateoriginal = ai.animplaybackratedefault;
      }

      ai.animplaybackratedefault = 1e-06;
      ai restartanim(ai getnormalizedanimtime());
    }
  }
}

function private function_6487b728b6717a29() {
  devgui::function_3f8a26ec96988e80("<dev string:x139>", @ "hash_f90ace673a710be7");
}

function private function_1223bd166ba7a0e6() {
  if(!areanynavvolumesloaded()) {
    iprintlnbold("<dev string:x15a>");
    return;
  }

  iprintlnbold("<dev string:x17f>");
  player = level.players[0];

  while(true) {
    waitframe();

    if(!isDefined(player)) {
      continue;
    }

    forward = anglesToForward(player getplayerangles());
    startpos = player.origin + (0, 0, 36) + forward * 64;
    endpos = player.origin + (0, 0, 36) + forward * 800;
    var_583871917af750df = getclosestpointonnavmesh3d(startpos);
    var_1492312a1d9fbdbc = getclosestpointonnavmesh3d(endpos);

    if(!isDefined(var_583871917af750df) || !isDefined(var_1492312a1d9fbdbc)) {
      continue;
    }

    sphere(var_583871917af750df, 8, (0, 1, 0));
    sphere(var_1492312a1d9fbdbc, 8, (0, 1, 0));
    var_ec4173c011235d96 = findpath3d(var_583871917af750df, var_1492312a1d9fbdbc);

    if(isDefined(var_ec4173c011235d96) && var_ec4173c011235d96.size > 0) {
      line(var_583871917af750df, var_ec4173c011235d96[0], (0, 0, 1), 1);

      for(i = 1; i < var_ec4173c011235d96.size; i++) {
        sphere(var_ec4173c011235d96[i - 1], 6, (1, 1, 0));
        line(var_ec4173c011235d96[i - 1], var_ec4173c011235d96[i], (0, 0, 1), 1);
      }
    }
  }
}

# /