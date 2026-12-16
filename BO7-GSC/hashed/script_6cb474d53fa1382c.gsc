/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6cb474d53fa1382c.gsc
**********************************************/

#using script_169d47bdecd29782;
#using script_17ecb46df92fab1;
#using scripts\mp\interaction.gsc;
#using script_2ac9beb1e2a3768f;
#using script_33603468db56cdce;
#using script_4f9ce8d249a99f4a;
#using script_5ee6e4822826d120;
#using script_636bd827a012af12;
#using script_66878054d141dbc0;
#using scripts\common\ai;
#using scripts\common\hints;
#using scripts\common\scene;
#using scripts\common\scriptable;
#using scripts\common\throttle;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\damagefeedback;
#using scripts\mp\gameobjects;
#using scripts\mp\loot\common_item;
#using scripts\mp\loot\common_item_weapon;

#namespace namespace_e9f211e55bd34cf6;

function function_c58a10af89e58f3f(var_a2f7edd82bd14ea8, flag_name, var_81916649a7b1af22 = &"sat_ob_story_missions/interact_activate", radius = 64, displayrange = 128, displayfov = 360, usefov = 45) {
  button = utility::getStruct(var_a2f7edd82bd14ea8, "targetname");
  button.interact = interaction::register_interact(button.origin, radius, &function_e8c441e57a9e3e3d, var_81916649a7b1af22, undefined, undefined, undefined, "HINT_BUTTON");
  button.interact.flag_name = flag_name;
  button.interact.var_1883dbcec9f5c5cc = self;
  button.interact sethintdisplayrange(displayrange);
  button.interact sethintdisplayfov(displayfov);
  button.interact setusefov(usefov);

  if(isDefined(button.target)) {
    var_ed92d3edd3eded9 = utility::getStruct(button.target);

    if(isDefined(var_ed92d3edd3eded9) && isDefined(var_ed92d3edd3eded9.script_scenescriptbundle)) {
      button.interact.scene_struct = var_ed92d3edd3eded9;
    }
  }
}

function function_d0cffe518d66927f(ent, flag_name, var_81916649a7b1af22 = &"sat_ob_story_missions/interact_activate", radius = 64, displayrange = 128, displayfov = 360, usefov = 45) {
  ent.interact = interaction::register_interact(ent, radius, &function_e8c441e57a9e3e3d, var_81916649a7b1af22, undefined, undefined, undefined, "HINT_BUTTON");
  ent.interact.flag_name = flag_name;
  ent.interact sethintdisplayrange(displayrange);
  ent.interact sethintdisplayfov(displayfov);
  ent.interact setusefov(usefov);
}

function function_e8c441e57a9e3e3d(player) {
  if(self.in_use) {
    return;
  }

  self.in_use = 1;

  if(isDefined(self.var_1883dbcec9f5c5cc)) {
    self.var_1883dbcec9f5c5cc ob_story_mission_utils::function_356faab252b1720a(self.var_8029d4363972e15);
  }

  self makeunusable();
  level.var_6bec893c892ba40c = player;

  if(isDefined(self.scene_struct)) {
    function_b570488e88a69d60(player);
  }

  if(isDefined(self.flag_name)) {
    utility::flag_set(self.flag_name);
  }

  self.in_use = undefined;
}

function function_b570488e88a69d60(player) {
  player endon(#"death_or_disconnect");
  self.scene_struct thread scene::play(player);

  switch (self.scene_struct.script_scenescriptbundle) {
    case #"hash_4c94b0d0ee1eef00":
      delay = 0.9;
      break;
    case #"hash_d7d059c5445b24a0":
      delay = 1.2;
      break;
    default:
      delay = 1;
      break;
  }

  wait delay;
}

function function_666afe336bbc23e3(triggername, key = #targetname) {
  if(isDefined(triggername)) {
    triggers = getEntArray(triggername, key);

    if(isDefined(triggers)) {
      utility::array_thread(triggers, &function_845c4d518e09f661);
    }
  }
}

function function_7beb2eae4a2ffc52(structname, key = "targetname") {
  if(isDefined(structname)) {
    structs = utility::getStructArray(structname, key);

    if(isDefined(structs)) {
      utility::array_thread(structs, &function_845c4d518e09f661);
    }
  }
}

function function_845c4d518e09f661() {
  level endon(#"hash_866273063a45342c");

  if(isent(self)) {
    self endon(#"death");
    var_ed92d3edd3eded9 = utility::getStruct(self.target);
    var_ca810ee7fad76696 = 0;
  } else {
    var_ed92d3edd3eded9 = self;
    var_ca810ee7fad76696 = 1;
  }

  while(true) {
    if(isDefined(var_ed92d3edd3eded9)) {
      if(var_ca810ee7fad76696) {
        wait randomfloatrange(var_ed92d3edd3eded9.script_wait_min, var_ed92d3edd3eded9.script_wait_max);
      } else {
        self waittill(#"trigger");
      }

      if(isDefined(var_ed92d3edd3eded9.script_soundalias)) {
        playsoundatpos(var_ed92d3edd3eded9.origin, var_ed92d3edd3eded9.script_soundalias);
      }

      if(isDefined(var_ed92d3edd3eded9.script_fxid)) {
        utility::exploder(var_ed92d3edd3eded9.script_fxid);
      }

      if(isDefined(var_ed92d3edd3eded9.script_rumble)) {
        playrumbleonposition(var_ed92d3edd3eded9.script_rumble, var_ed92d3edd3eded9.origin);
      }

      if(isDefined(var_ed92d3edd3eded9.script_parameters)) {
        switch (var_ed92d3edd3eded9.script_parameters) {
          case #"hash_5971965ed985a26c":
            level thread function_18fee449c48ecd39(var_ed92d3edd3eded9.origin);
            break;
          case #"hash_c71b112fe04823d6":
            level thread function_df1651443c034889(var_ed92d3edd3eded9.origin);
            break;
          case #"hash_4bf33d595d8f4894":
            level thread function_f81852ae0f4c0835(var_ed92d3edd3eded9.origin);
            break;
          default:
            break;
        }
      }

      var_e67d2b409143afde = utility::getStructArray(var_ed92d3edd3eded9.target, "targetname");

      if(isDefined(var_e67d2b409143afde)) {
        foreach(struct in var_e67d2b409143afde) {
          if(struct.script_noteworthy == "do_damage") {
            if(isDefined(struct.radius)) {
              radius = struct.radius;
            } else {
              radius = 32;
            }

            struct thread trigger_damage(radius);
          }
        }
      }

      scriptables = getentitylessscriptablearray(var_ed92d3edd3eded9.target, #targetname);

      if(isDefined(scriptables)) {
        foreach(scriptable in scriptables) {
          scriptable thread function_6c497742d1e669ac();
        }
      }

      if(var_ed92d3edd3eded9.script_looping) {
        continue;
      }

      return;
    }
  }
}

function trigger_damage(radius) {
  radiusdamage(self.origin, radius, self.script_damage, self.script_damage / 2, undefined, undefined, undefined, 1, 0);
  function_df0d7efb44b35968(self.origin, radius, radius * 0.8, (20, 20, 20));
  waitframe();
  radiusdamage(self.origin, radius, self.script_damage, self.script_damage / 2, undefined, undefined, undefined, 1, 0);
  function_df0d7efb44b35968(self.origin, radius, radius * 0.8, (20, 20, 20));
}

function function_6c497742d1e669ac() {
  scriptable = self;
  level utility::flag_wait("scriptables_ready");

  if(isDefined(scriptable.script_delay)) {
    wait scriptable.script_delay;
  }

  if(isDefined(scriptable.script_state)) {
    tokens = strtok(scriptable.script_state, " ");

    if(isDefined(tokens[1])) {
      if(scriptable getscriptableparthasstate(tokens[0], tokens[1])) {
        scriptable setscriptablepartstate(tokens[0], tokens[1]);
      }
    }

    return;
  }

  if(scriptable getscriptableparthasstate("main", "destr")) {
    scriptable setscriptablepartstate("main", "destr");
  }
}

function function_498ff697c894f5f1(position, duration = 1, scalemax = 0.35, scalemid = 0.15, scalemin = 0.05, radiusmax = 800, radiusmid = 2500, radiusmin = 10000) {
  earthquakeadvanced(scalemax, scalemid, scalemin, duration, position, radiusmax, radiusmid, radiusmin);
}

function function_18fee449c48ecd39(origin) {
  shakeduration = 0.0375;
  var_39bbe706cd34d2ec = 0.0125;
  var_39deeb06cd5b2370 = 0.0075;
  var_39def506cd5b396e = 0.004;
  radiusscalemax = 10;
  radiusscalemid = 20;
  radiusscalemin = 30;
  function_498ff697c894f5f1(origin, shakeduration, var_39bbe706cd34d2ec, var_39deeb06cd5b2370, var_39def506cd5b396e, radiusscalemax, radiusscalemid, radiusscalemin);

  if(!level.var_49dba571eb2cc910) {
    snd::play("amb_evt_screen_shake_sml", origin);
    return;
  }

  if(level.var_49dba571eb2cc910) {
    snd::play("amb_evt_screen_shake_sml_cradled", origin);
  }
}

function function_df1651443c034889(origin) {
  shakeduration = 0.75;
  var_39bbe706cd34d2ec = 0.25;
  var_39deeb06cd5b2370 = 0.15;
  var_39def506cd5b396e = 0.08;
  radiusscalemax = 200;
  radiusscalemid = 400;
  radiusscalemin = 600;
  function_498ff697c894f5f1(origin, shakeduration, var_39bbe706cd34d2ec, var_39deeb06cd5b2370, var_39def506cd5b396e, radiusscalemax, radiusscalemid, radiusscalemin);

  if(!level.var_49dba571eb2cc910) {
    snd::play("amb_evt_screen_shake_sml", origin);
    return;
  }

  if(level.var_49dba571eb2cc910) {}
}

function function_f81852ae0f4c0835(origin) {
  shakeduration = 1.125;
  var_39bbe706cd34d2ec = 0.375;
  var_39deeb06cd5b2370 = 0.225;
  var_39def506cd5b396e = 0.12;
  radiusscalemax = 300;
  radiusscalemid = 600;
  radiusscalemin = 900;
  function_498ff697c894f5f1(origin, shakeduration, var_39bbe706cd34d2ec, var_39deeb06cd5b2370, var_39def506cd5b396e, radiusscalemax, radiusscalemid, radiusscalemin);

  if(!level.var_49dba571eb2cc910) {
    snd::play("amb_evt_screen_shake_lrg", origin);
    return;
  }

  if(level.var_49dba571eb2cc910) {
    snd::play("amb_evt_screen_shake_lrg_cradled", origin);
  }
}

function function_d2bb8bdd5246e2ca(ender) {
  level endon(ender);
  wait 6;

  while(true) {
    duration = randomfloatrange(0.1, 0.5);
    delay = randomfloatrange(4, 6);
    level thread namespace_a350a26c6d662a6a::function_9ac30cec520d32b6("light", duration, undefined, level.players, undefined, undefined, 1);
    wait delay + duration;
  }
}

function function_7b150d2dee852092(var_47ae2c72d5af89a5) {
  self endon(#"death_or_disconnect");
  self endon(#"last_stand_enter");
  self endon(#"hash_180ed222c486806b");
  player = self;
  scene_struct = utility::getStruct(var_47ae2c72d5af89a5);
  scene_struct scene::play(player, "enter");

  if(isalive(player)) {
    scene_struct thread scene::play(player, "idle");
  }
}

function function_d68eec31414afe2e(var_47ae2c72d5af89a5) {
  player = self;
  self notify(#"hash_180ed222c486806b");
  self endon(#"death_or_disconnect");
  self endon(#"last_stand_enter");
  scene_struct = utility::getStruct(var_47ae2c72d5af89a5);
  scene_struct scene::stop();

  if(player::isinlaststand(player)) {
    return;
  }

  scene_struct scene::play(player, "exit");

  if(isalive(player) && player getcurrentweapon() == level.weaponnone && player.lastnormalweaponobj) {
    player switchtoweapon(player.lastnormalweaponobj);
  }
}

function function_8f97ea6ececa5d() {
  level.var_eb1cb96d31019392 = function_d88668c78e363b87("hatch_door_a", "hatch_door_a_open_pos");
  level.var_eb1cb96d31019392 = function_d88668c78e363b87("hatch_door_b", "hatch_door_b_open_pos");
}

function function_d88668c78e363b87(var_615240502612f3d2, struct_targetname) {
  var_e1d41a6b8a29b6cb = getEnt(var_615240502612f3d2, "targetname");

  if(!isDefined(var_e1d41a6b8a29b6cb.original_origin)) {
    var_e1d41a6b8a29b6cb.original_origin = var_e1d41a6b8a29b6cb.origin;
  }

  init_pos = utility::getStruct(struct_targetname, "targetname");
  var_e1d41a6b8a29b6cb.origin = init_pos.origin;
  return var_e1d41a6b8a29b6cb;
}

function function_a99d13af2370eddb() {}

function function_74568e1a469e1eba(struct_targetname, var_b60496d5b429ae0f) {
  if(!isDefined(level.var_63e86bbd3cb81383)) {
    level.var_63e86bbd3cb81383 = throttle::throttle_initialize("loot_drop_script", 1, level.framedurationseconds);
  }

  var_4bafb039caff5240 = utility::getStructArray(struct_targetname, "targetname");

  if(var_4bafb039caff5240.size == 0) {
    return;
  }

  foreach(var_fe68cd50dcda7fdc in var_4bafb039caff5240) {
    var_eaa569a7b782818 = undefined;
    throttle::throttle_wait_in_queue(level.var_63e86bbd3cb81383, var_fe68cd50dcda7fdc);
    var_cbaf484f2135e080 = common_item::function_bc5ff2958b71a708(var_fe68cd50dcda7fdc.origin, var_fe68cd50dcda7fdc.angles - (0, 90, 0));
    var_cbaf484f2135e080.var_90cdc5dbcd319e5d = 1;
    var_cbaf484f2135e080.var_fd47e835523b473f = 1;
    var_cbaf484f2135e080.var_8d4f327170228364 = 1;
    var_cbaf484f2135e080.dropradiusscale = 0;
    var_cbaf484f2135e080.var_23d3495c57d61bdf = 1;
    var_5b97ae4b727ee516 = strtok(var_fe68cd50dcda7fdc.script_noteworthy, ",");

    if(isstartstr(var_5b97ae4b727ee516[0], "zm_") || isstartstr(var_5b97ae4b727ee516[0], "ob_")) {
      var_d241a1b4b17516e6 = undefined;
      var_add573b009e9c6de = var_5b97ae4b727ee516[0];

      if(isDefined(var_5b97ae4b727ee516[1])) {
        var_456230307237d211 = var_5b97ae4b727ee516[1];

        if(isDefined(var_5b97ae4b727ee516[2]) && utility::cointoss()) {
          var_456230307237d211 = var_5b97ae4b727ee516[2];
        }

        var_add573b009e9c6de = var_5b97ae4b727ee516[0] + "_" + var_456230307237d211;
      }

      var_d241a1b4b17516e6 = getscriptbundle("itemspawnentry:" + var_add573b009e9c6de);

      if(isDefined(var_d241a1b4b17516e6)) {
        var_eaa569a7b782818 = item_weapon::function_b960bc85ea91de14(var_d241a1b4b17516e6, var_cbaf484f2135e080);
      }
    } else {
      switch (var_5b97ae4b727ee516[0]) {
        case #"hash_98dcd2e7e7e3c632":
        case #"hash_fa18d2f6bd57925a":
          var_9cb62c92f7bfc852 = "ob_sat_items_weapons_ar_";
          break;
        case #"hash_589e620d9c37ef93":
        case #"hash_fa0ed9f6bd4f4e9a":
          var_9cb62c92f7bfc852 = "ob_sat_items_weapons_dm_";
          break;
        case #"hash_ba39cac9c099d4f1":
        case #"hash_fa27bdf6bd62aa3e":
          var_9cb62c92f7bfc852 = "ob_sat_items_weapons_la_";
          break;
        case #"hash_2f2d546c2247838f":
        case #"hash_bb3bd3f7cd7a8a5c":
        case #"hash_fa27b9f6bd62a3f2":
          var_9cb62c92f7bfc852 = "ob_sat_items_weapons_lm_";
          break;
        case #"hash_40a94c5d9e4e265b":
        case #"hash_fa24ddf6bd609e07":
          var_9cb62c92f7bfc852 = "ob_sat_items_weapons_me_";
          break;
        case #"hash_719417cb1de832b6":
        case #"hash_fa4dbdf6bd80bf52":
          var_9cb62c92f7bfc852 = "ob_sat_items_weapons_pi_";
          break;
        case #"hash_23209741b93850b5":
        case #"hash_fa50b4f6bd82efbe":
          var_9cb62c92f7bfc852 = "ob_sat_items_weapons_sh_";
          break;
        case #"hash_900cb96c552c5e8e":
        case #"hash_fa50b9f6bd82f79d":
          var_9cb62c92f7bfc852 = "ob_sat_items_weapons_sm_";
          break;
        case #"hash_6191aaef9f922f96":
        case #"hash_fa50b6f6bd82f2e4":
          var_9cb62c92f7bfc852 = "ob_sat_items_weapons_sn_";
          break;
        default:
          var_9cb62c92f7bfc852 = "ob_sat_items_weapons_";
          break;
      }

      var_456230307237d211 = "base";

      if(isDefined(var_5b97ae4b727ee516[1])) {
        var_456230307237d211 = var_5b97ae4b727ee516[1];

        if(isDefined(var_5b97ae4b727ee516[2]) && utility::cointoss()) {
          var_456230307237d211 = var_5b97ae4b727ee516[2];
        }
      }

      var_eaa569a7b782818 = common_item::function_38cde6a6acb68ea6(var_9cb62c92f7bfc852 + var_456230307237d211, 1, var_cbaf484f2135e080);
    }

    if(isDefined(var_eaa569a7b782818)) {
      thread function_f302452c38e46202(var_eaa569a7b782818, var_b60496d5b429ae0f);
    }

    waitframe();
  }
}

function function_958a0d193f39ddaa(struct_targetname, var_b60496d5b429ae0f) {
  if(!isDefined(level.var_63e86bbd3cb81383)) {
    level.var_63e86bbd3cb81383 = throttle::throttle_initialize("loot_drop_script", 1, level.framedurationseconds);
  }

  var_f93ee7c428171e9c = utility::getStructArray(struct_targetname, "targetname");

  if(var_f93ee7c428171e9c.size == 0) {
    return;
  }

  foreach(var_9de525f8e3d4c600 in var_f93ee7c428171e9c) {
    throttle::throttle_wait_in_queue(level.var_63e86bbd3cb81383, var_9de525f8e3d4c600);
    var_f15559ccbf3d6063 = common_item::function_bc5ff2958b71a708(var_9de525f8e3d4c600.origin, var_9de525f8e3d4c600.angles);
    var_f15559ccbf3d6063.var_90cdc5dbcd319e5d = 1;
    var_f15559ccbf3d6063.var_fd47e835523b473f = 1;

    if(isDefined(var_9de525f8e3d4c600.script_count) || isDefined(var_9de525f8e3d4c600.script_count_min) || isDefined(var_9de525f8e3d4c600.script_count_max)) {
      if(isDefined(var_9de525f8e3d4c600.script_count_max)) {
        var_412196a948eaf371 = 0;

        if(isDefined(var_9de525f8e3d4c600.script_count_min)) {
          var_412196a948eaf371 = var_9de525f8e3d4c600.script_count_min;
        }

        var_20cb062e6c21e1ee = randomintrange(var_412196a948eaf371, var_9de525f8e3d4c600.script_count_max + 1);
      } else if(isDefined(var_9de525f8e3d4c600.script_count) || isDefined(var_9de525f8e3d4c600.script_count_min)) {
        var_20cb062e6c21e1ee = var_9de525f8e3d4c600.script_count;
      }

      if(var_20cb062e6c21e1ee == 0) {
        waitframe();
        continue;
      } else if(var_20cb062e6c21e1ee > 1) {
        if(isDefined(var_9de525f8e3d4c600.radius)) {
          var_f15559ccbf3d6063.dropradiusscale = var_9de525f8e3d4c600.radius / 64;
        } else {
          var_f15559ccbf3d6063.dropradiusscale = 1;
        }
      } else {
        var_f15559ccbf3d6063.dropradiusscale = 0;
      }
    } else {
      var_f15559ccbf3d6063.var_8d4f327170228364 = 1;
      var_f15559ccbf3d6063.dropradiusscale = 0;
      var_f15559ccbf3d6063.var_23d3495c57d61bdf = 1;
      var_20cb062e6c21e1ee = 1;
    }

    var_30d00c3340111baf = var_9de525f8e3d4c600.script_noteworthy;

    if(isstartstr(var_30d00c3340111baf, "zm_") || isstartstr(var_30d00c3340111baf, "ob_")) {
      var_d2a1c791ad5ef59f = undefined;
      var_d2a1c791ad5ef59f = getscriptbundle("itemspawnentry:" + var_30d00c3340111baf);

      if(isDefined(var_d2a1c791ad5ef59f)) {
        var_374e06da9a87b6f7 = common_item::function_61c2c0251e742ffd(var_d2a1c791ad5ef59f, var_20cb062e6c21e1ee, var_f15559ccbf3d6063);
      }
    } else {
      switch (var_30d00c3340111baf) {
        case #"hash_339227cb650975db":
          var_3e6d6f5e056aed5f = "ob_sat_items_lethals";
          break;
        case #"hash_850999d7864fa3b4":
          var_3e6d6f5e056aed5f = "ob_sat_items_tacticals";
          break;
        case #"hash_293629fa55ab7dd3":
          var_3e6d6f5e056aed5f = "ob_sat_items_zm_lethals";
          break;
        case #"hash_4d1dbaaa0bfd6c7c":
          var_3e6d6f5e056aed5f = "ob_sat_items_zm_tacticals";
          break;
        case #"hash_ed740cdc7ab43d5":
          var_3e6d6f5e056aed5f = "ob_sat_items_field_upgrades";
          break;
        default:
          var_3e6d6f5e056aed5f = "ob_sat_items_equipment_sm";
          break;
      }

      var_374e06da9a87b6f7 = common_item::function_38cde6a6acb68ea6(var_3e6d6f5e056aed5f, 1, var_f15559ccbf3d6063);

      if(var_20cb062e6c21e1ee > 1) {
        var_d2a1c791ad5ef59f = undefined;
        var_d2a1c791ad5ef59f = common_item::function_6b8ff3d5f2688336(var_374e06da9a87b6f7[0]);

        if(isDefined(var_d2a1c791ad5ef59f)) {
          for(i = 0; i < var_20cb062e6c21e1ee - 1; i++) {
            var_61514cb8ab34b9a = common_item::function_61c2c0251e742ffd(var_d2a1c791ad5ef59f, var_20cb062e6c21e1ee, var_f15559ccbf3d6063);
            var_374e06da9a87b6f7[var_374e06da9a87b6f7.size] = var_61514cb8ab34b9a;
          }
        }
      }
    }

    if(isDefined(var_374e06da9a87b6f7)) {
      thread function_f302452c38e46202(var_374e06da9a87b6f7, var_b60496d5b429ae0f);
    }

    waitframe();
  }
}

function function_f302452c38e46202(item, var_b60496d5b429ae0f) {
  utility::waittill_any("activity_ended", "instance_destroyed");

  if(isDefined(var_b60496d5b429ae0f)) {
    level utility::flag_wait(var_b60496d5b429ae0f);
  }

  if(!isarray(item)) {
    var_f0110ccab3f4a8a6 = [item];
  } else {
    var_f0110ccab3f4a8a6 = item;
  }

  foreach(item in var_f0110ccab3f4a8a6) {
    if(isDefined(item)) {
      item.var_8bb8a5f40b911466 = 0;
      item.var_fd47e835523b473f = 0;
      item thread common_item::items_scriptable_waitandcleanup(90);
    }
  }
}

function function_e3164f9f3de54eaa() {
  var_3a53d7462e8d5d03 = getEntArray("door_trigger", "targetname");

  if(isDefined(var_3a53d7462e8d5d03)) {
    foreach(trigger in var_3a53d7462e8d5d03) {
      if(trigger.script_parameters == "force_locked_no_open") {
        trigger thread scriptable_door_utility::function_9e6f32944120e733();
        continue;
      }

      structs = utility::getStructArray(trigger.target, "targetname");

      foreach(struct in structs) {
        if(struct.script_noteworthy == "console_unlock") {
          thread function_411d679f67a63457(trigger, struct);
          break;
        }
      }
    }

    thread function_b561ec29665b6138();
  }
}

function function_411d679f67a63457(trigger, var_71fec70a73568c6b) {
  trigger endon(#"death");

  if(isDefined(var_71fec70a73568c6b.script_flag_wait)) {
    trigger thread scriptable_door_utility::function_9e6f32944120e733();
    level utility::flag_wait(var_71fec70a73568c6b.script_flag_wait);
  }

  prompt = gameobjects::createhintobject(var_71fec70a73568c6b.origin, "HINT_BUTTON", undefined, &"sat_ob_story_missions/interact_unlock");
  prompt waittill(#"trigger");

  if(isDefined(var_71fec70a73568c6b.script_flag_set)) {
    level utility::flag_set(var_71fec70a73568c6b.script_flag_set);
  }

  trigger scriptable_door_utility::simple_unlock_door();
  trigger notify(#"door_opened");
  prompt delete();
}

function function_610b0007a345a42a() {
  if(isDefined(self.script_noteworthy)) {
    doorlist = getentitylessscriptablearray(self.target, "<dev string:x24>", undefined, undefined, "<dev string:x2f>");

    if(doorlist.size > 0) {
      org = doorlist[0].origin + (0, 0, 110);
      out = self.script_noteworthy;

      while(true) {
        print3d(org, out, (0, 1, 0), 1, 0.5, 1, 1);
        waitframe();
      }
    }
  }
}

function function_b561ec29665b6138() {
  trigger = getEnt("Unlocked. Scripted open / close", "script_noteworthy");

  if(trigger) {
    trigger endon(#"death_or_disconnect");

    while(true) {
      wait randomfloatrange(0.1, 3.5);
      trigger scriptable_door_utility::function_ebbc2714ba8e6bd9("opening");
      wait randomfloatrange(0.1, 3);
      trigger scriptable_door_utility::function_ebbc2714ba8e6bd9("closing");
    }
  }
}

function function_3404036aa1432445(script_noteworthy, close = 0, var_906b3a060fa55014 = 1, var_c2430dc7e4227985 = 0) {
  level utility::flag_wait("scriptables_ready");
  trigs = getEntArray(script_noteworthy, "script_noteworthy");

  foreach(trig in trigs) {
    if(close) {
      trig scriptable_door_utility::function_ebbc2714ba8e6bd9("closing");

      if(var_c2430dc7e4227985) {
        wait 1;
        trig scriptable_door_utility::function_9e6f32944120e733();
      }

      continue;
    }

    if(var_906b3a060fa55014) {
      trig scriptable_door_utility::simple_unlock_door();
    }

    trig scriptable_door_utility::function_ebbc2714ba8e6bd9("opening");
  }
}

function function_a2b71454f5d5d920(var_a61491b0a32e905f, endvalue, duration) {
  starttime = gettime();
  endtime = starttime + duration;

  while(gettime() < endtime) {
    currenttime = gettime();
    t = (currenttime - starttime) / duration;
    currentvalue = var_a61491b0a32e905f + t * (endvalue - var_a61491b0a32e905f);
    wait 0.05;
  }

  currentvalue = endvalue;
}

function function_96910d9608e728ce(triggername, var_d271dc2d13288dc, var_c810450e0af7b948) {
  level utility::flag_wait("scriptables_ready");
  trigger = getEnt(triggername, var_d271dc2d13288dc);

  if(isDefined(trigger)) {
    doorlist = getentitylessscriptablearray(trigger.target, "targetname", undefined, undefined, "door");

    if(isDefined(doorlist)) {
      if(var_c810450e0af7b948) {
        foreach(door in doorlist) {
          door setscriptablepartstate("door", "hidden");
        }

        return;
      }

      foreach(door in doorlist) {
        door setscriptablepartstate("door", "static");
      }
    }
  }
}

function function_4f33c858a708f9d4(tname, var_e061405aa325b731, var_e084525aa34c267f, var_fa30b099bd568677, var_f54a7318f9fe2005, key = #targetname, ender, var_60c5bf219a4111d3, var_b9988984b5068f56) {
  var_ed98a05739ca895e = getEntArray(tname, key);

  if(isDefined(var_ed98a05739ca895e)) {
    utility::array_thread(var_ed98a05739ca895e, &function_d8bd3523dedb8644, ender, var_e061405aa325b731, var_e084525aa34c267f, var_fa30b099bd568677, var_f54a7318f9fe2005, var_60c5bf219a4111d3, var_b9988984b5068f56);
  }
}

function function_d8bd3523dedb8644(ender, var_e061405aa325b731, var_e084525aa34c267f, var_fa30b099bd568677, var_f54a7318f9fe2005, var_60c5bf219a4111d3 = 0, var_b9988984b5068f56 = 0) {
  if(self.inited) {
    return;
  }

  self.linked_ents = utility::get_linked_ents();

  if(isDefined(self.linked_ents)) {
    foreach(ent in self.linked_ents) {
      ent linkTo(self);
    }
  }

  if(isDefined(self.script_forceyaw)) {
    self.linker = utility::spawn_tag_origin();
    self.linker dontinterpolate();
    self linkTo(self.linker);
  }

  if(!var_b9988984b5068f56) {
    thread function_4a00cb4cc63a78ab();
    thread function_f119c2b09a306486(var_fa30b099bd568677, var_f54a7318f9fe2005);
  }

  if(!var_60c5bf219a4111d3) {
    thread function_949b9fc94f21fad2(var_e061405aa325b731, var_e084525aa34c267f);
  }

  self.inited = 1;

  if(isDefined(ender)) {
    level waittill(ender);
    self notify(#"hash_82a5a1cb6d89257");

    if(isDefined(self.linker)) {
      self unlink();
      self.linker delete();
    }

    if(isDefined(self.linked_ents)) {
      foreach(ent in self.linked_ents) {
        ent unlink();
        ent delete();
      }
    }

    self delete();
  }
}

function function_f119c2b09a306486(var_fa30b099bd568677 = 40, var_f54a7318f9fe2005 = 70) {
  self endon(#"death");
  self endon(#"hash_82a5a1cb6d89257");
  original_angles = self.angles;
  wait 0.05;

  if(isDefined(self.script_forceyaw)) {
    var_a2ee4b229de82f81 = (0, 360, 0);
    var_4dfec929b4a0bad4 = randomfloatrange(var_fa30b099bd568677, var_f54a7318f9fe2005) * 3;

    while(true) {
      self function_f137e973856d34d9((0, 360, 0), var_4dfec929b4a0bad4);
      wait var_4dfec929b4a0bad4;
      self unlink();
      self linkTo(self.linker);
    }

    return;
  }

  pitch = randomfloatrange(1, 5);
  yaw = 360;
  roll = randomfloatrange(1, 5);
  var_4dfec929b4a0bad4 = randomfloatrange(var_fa30b099bd568677, var_f54a7318f9fe2005) * 3;

  while(true) {
    self rotateby((pitch, yaw, roll), var_4dfec929b4a0bad4);
    wait var_4dfec929b4a0bad4;
  }
}

function function_4a00cb4cc63a78ab() {
  self endon(#"death");
  self endon(#"hash_82a5a1cb6d89257");
  var_fd2b79a21fb987dc = self.linker.origin;

  if(isDefined(self.script_forceyaw)) {
    var_df36ed6b4c08be5e = 10;
    var_df13ff6b4be29e3c = 20;
    var_afe9328cebccf4ba = 20;
    var_b00c1c8cebf30c10 = 40;
    var_c4f6d2940d2fa0a5 = randomfloatrange(var_afe9328cebccf4ba, var_b00c1c8cebf30c10);
    var_73730018a0c19fd1 = randomfloatrange(var_df36ed6b4c08be5e, var_df13ff6b4be29e3c) * 2;
    wait 0.05;
    var_d27ff46b8904dfde = self.linker.origin + anglestoup(self.linker.angles) * var_c4f6d2940d2fa0a5;

    while(true) {
      self.linker moveTo(var_d27ff46b8904dfde, var_73730018a0c19fd1, var_73730018a0c19fd1 * 0.25, var_73730018a0c19fd1 * 0.25);
      self.linker waittill(#"movedone");
      self.linker moveTo(var_fd2b79a21fb987dc, var_73730018a0c19fd1, var_73730018a0c19fd1 * 0.25, var_73730018a0c19fd1 * 0.25);
      self.linker waittill(#"movedone");
    }

    return;
  }

  var_df36ed6b4c08be5e = 10;
  var_df13ff6b4be29e3c = 20;
  var_afe9328cebccf4ba = 20;
  var_b00c1c8cebf30c10 = 40;
  var_c4f6d2940d2fa0a5 = randomfloatrange(var_afe9328cebccf4ba, var_b00c1c8cebf30c10);
  var_73730018a0c19fd1 = randomfloatrange(var_df36ed6b4c08be5e, var_df13ff6b4be29e3c);
  wait 0.05;

  while(true) {
    self movez(var_c4f6d2940d2fa0a5, var_73730018a0c19fd1, var_73730018a0c19fd1 * 0.25, var_73730018a0c19fd1 * 0.25);
    self waittill(#"movedone");
    self movez(var_c4f6d2940d2fa0a5 * -1, var_73730018a0c19fd1, var_73730018a0c19fd1 * 0.25, var_73730018a0c19fd1 * 0.25);
    self waittill(#"movedone");
  }
}

function function_949b9fc94f21fad2(var_e061405aa325b731, var_e084525aa34c267f) {
  self endon(#"death");
  self endon(#"hash_82a5a1cb6d89257");
  var_3f4c8bd526296e3 = [];
  var_3f4c8bd526296e3[var_3f4c8bd526296e3.size] = "vfx_sat_levels_mp_ob_libra_vistaroom_cradle_sphere_valve_leak_underwater_1";
  tags = [];
  tags[tags.size] = "j_piston_01";
  tags[tags.size] = "j_piston_02";
  tags[tags.size] = "j_piston_03";
  tags[tags.size] = "j_piston_04";
  tags[tags.size] = "j_piston_05";
  tags[tags.size] = "j_piston_06";
  tags[tags.size] = "j_piston_07";
  tags[tags.size] = "j_piston_08";
  var_4ad88dc152d0a649 = 3;
  var_4ab57fc152aa3fc7 = 12;
  var_4cf5749f34f1831b = 3;
  initial_delay = randomfloatrange(var_4ad88dc152d0a649, var_4ab57fc152aa3fc7);

  while(true) {
    tags = arrayrandomize(tags);
    var_7f3375288c5c43c8 = [];

    for(i = 0; i < var_4cf5749f34f1831b; i++) {
      thread function_ce6c8742be0bd294(initial_delay, tags[i], var_3f4c8bd526296e3, var_e061405aa325b731, var_e084525aa34c267f);
      var_7f3375288c5c43c8[var_7f3375288c5c43c8.size] = i + "_finished";
    }

    utility::waittill_all_in_array(var_7f3375288c5c43c8);
  }
}

function function_ce6c8742be0bd294(initial_delay, tagname, var_3f4c8bd526296e3, var_e061405aa325b731 = 2, var_e084525aa34c267f = 12) {
  self endon(#"death");
  self endon(#"hash_82a5a1cb6d89257");
  var_eb89b64390480479 = 7;
  wait initial_delay;

  while(true) {
    var_55cfda1bf0bc6632 = randomfloatrange(var_e061405aa325b731, var_e084525aa34c267f);
    playFXOnTag(utility::getfx(utility::array_random(var_3f4c8bd526296e3)), self, tagname);
    wait var_eb89b64390480479 + var_55cfda1bf0bc6632;
    self notify(tagname + "_finished");
  }
}

function function_d253e2f28e08ec19(ender) {
  level endon(ender);

  while(true) {
    utility::ent_flag_wait("flag_inside_hallucination");
    self playlocalsound("evt_libra_vista_water_enter");
    level.audio.var_8af083e7838b625c = "cradle_light_underwater";
    level.audio.var_e505b827fc3bc597 = "cradle_medium_underwater";
    level.audio.var_e06681f0753bde67 = "cradle_heavy_underwater";
    self setsoundsubmix("mp_sat_ob_libra_vista_chamber");
    level thread namespace_a350a26c6d662a6a::function_9ac30cec520d32b6("heavy", undefined, undefined, self, undefined, undefined, 1);
    playfxontagforclients(utility::getfx("vfx_sat_levels_mp_ob_libra_vistaroom_breath_bubbles"), self, "tag_eye", self);
    self.var_a9180fde543e0c80 thread scene::play(undefined, "rise", "scene_sat_cin_libra_stor_pack_hal");
    utility::function_adae3a467e19ce3("flag_inside_hallucination");
    self playlocalsound("evt_libra_vista_water_exit");
    level.audio.var_8af083e7838b625c = undefined;
    level.audio.var_e505b827fc3bc597 = undefined;
    level.audio.var_e06681f0753bde67 = undefined;
    self clearsoundsubmix("mp_sat_ob_libra_vista_chamber");
    self.var_a9180fde543e0c80 thread scene::play(undefined, "fall", "scene_sat_cin_libra_stor_pack_hal");
    var_f55661f3b76c5c75 = player::isinlaststand(self) && !isalive(self);

    if(!var_f55661f3b76c5c75) {
      level thread namespace_a350a26c6d662a6a::function_9ac30cec520d32b6("heavy", undefined, undefined, self, undefined, undefined, 1);
    }

    killfxontag(utility::getfx("vfx_sat_levels_mp_ob_libra_vistaroom_breath_bubbles"), self, "tag_eye");
  }
}

function function_2bc2cecd260a5613(var_1a0a94d3dd9506c6) {
  foreach(var_47ae2c72d5af89a5 in var_1a0a94d3dd9506c6) {
    scene_struct = utility::getStruct(var_47ae2c72d5af89a5);
    scene_struct thread scene::play(undefined, "init");
  }
}

function function_cabd5f53e8d27f19(var_1a0a94d3dd9506c6) {
  foreach(var_47ae2c72d5af89a5 in var_1a0a94d3dd9506c6) {
    scene_struct = utility::getStruct(var_47ae2c72d5af89a5);
    scene_struct scene::cleanup(1);
  }
}

function function_6d686326777f3856(var_1dde938a94c6b4e2, var_d9ba0ffb5a68774d) {
  level.var_c4412cade0277880 = 0;
  level utility::flag_wait("scriptables_ready");
  scriptable::scriptable_addnotifycallback("cradle_loader_dead", &function_7893403a6719637f);
  var_989c04ca8776c84 = utility::getStructArray(var_1dde938a94c6b4e2);

  if(isDefined(var_989c04ca8776c84)) {
    foreach(root in var_989c04ca8776c84) {
      root scene::add_spawn_function(&function_6a3467bf71407f16, "loader");
      root scene::add_spawn_function(&function_a785747ff1948c98, "canister_01");
      root scene::add_spawn_function(&function_a785747ff1948c98, "canister_02");
      root scene::add_spawn_function(&function_a785747ff1948c98, "canister_03");
      root scene::add_spawn_function(&function_a785747ff1948c98, "canister_04");
      root scene::add_spawn_function(&function_65fbfc964fabc2f, "glass");
      base = getscriptablearray(root.target, #targetname);
      root.var_2625efdafde82b32 = getEntArray(root.target, #targetname);

      if(isDefined(root.var_2625efdafde82b32)) {
        foreach(ent in root.var_2625efdafde82b32) {
          if(ent.script_noteworthy == "robotic_arm_light") {
            root.light = ent;
          }
        }
      }

      if(isDefined(base)) {
        if(isDefined(base[0])) {
          base[0].scene_root = root;

          if(isDefined(base[0].script_noteworthy)) {
            base[0].var_ae89131092956b24 = utility::getStruct(base[0].script_noteworthy + "_group_waypoint_org", "targetname");

            if(isDefined(base[0].var_ae89131092956b24)) {
              base[0] thread function_59f864dcd7a3c393();
            }
          } else if(base[0] getscriptablepartstate("main") != "healthy") {
            base[0] setscriptablepartstate("main", "healthy");
          }
        }
      }

      root utility::delaythread(randomfloatrange(0, 5), &scene::play, undefined, undefined, "scene_sat_cin_libra_packing_dispenser");
    }
  }

  if(isDefined(var_d9ba0ffb5a68774d)) {
    level waittill(var_d9ba0ffb5a68774d);
  }

  if(isDefined(var_989c04ca8776c84)) {
    foreach(root in var_989c04ca8776c84) {
      root thread scene::cleanup(1);
    }
  }
}

function function_c50fc0694e69ce63(einflictor, eattacker, instance, idamage, idflags, smeansofdeath, objweapon, vdir, vpoint, modelindex, partname) {
  if(!(isDefined(instance) && isDefined(instance.type)) || instance.type != "sat_machinery_cradle_loader_01_libra_server") {
    return;
  }

  if(smeansofdeath == "MOD_MELEE") {
    return;
  }

  if(isPlayer(eattacker)) {
    eattacker damagefeedback::updatehitmarker("standard", 0, 0, 1, "hitequip");
    return;
  }

  if(isPlayer(eattacker.owner)) {
    eattacker.owner damagefeedback::updatehitmarker("standard", 0, 0, 1, "hitequip");
  }
}

function function_59f864dcd7a3c393() {
  if(isDefined(self.var_ae89131092956b24)) {
    if(isDefined(self.var_ae89131092956b24.script_parameters)) {
      level utility::flag_wait(self.var_ae89131092956b24.script_parameters);

      if(self getscriptablepartstate("main") != "healthy") {
        self setscriptablepartstate("main", "healthy");
      }

      if(isDefined(self.var_ae89131092956b24)) {
        if(!isDefined(self.var_ae89131092956b24.var_a589c6dc8debe16a)) {
          if(!isDefined(self.var_ae89131092956b24.destroyed)) {
            var_4a1d9581626cb3f6 = self.script_noteworthy + "_group_waypoint_org";
            level.current_activity thread ob_story_mission_utils::function_56960723e6738b6c(undefined, var_4a1d9581626cb3f6, undefined, var_4a1d9581626cb3f6 + "_waypoint_org_done", undefined, undefined, 1, 1);
            level thread function_776ea74dd9e92d46(self.var_ae89131092956b24.script_flag_set, var_4a1d9581626cb3f6);
            self.var_ae89131092956b24.var_a589c6dc8debe16a = 1;
          }
        }
      }
    }
  }
}

function function_7893403a6719637f(instance, note, param, var_64ffacba090c91be) {
  if(isDefined(level.current_activity)) {
    level.current_activity ob_story_mission_utils::function_315d79883d962ba7(level.var_c4412cade0277880, level.var_6fae192d5fa4845d);
  }

  if(level utility::flag("flag_packing_robotic_arms_group_02_group_destroyed") && level utility::flag("flag_packing_robotic_arms_group_03_group_destroyed")) {
    level utility::flag_set("flag_all_robotic_packing_modules_destroyed");
  }

  if(isDefined(instance.entity)) {
    if(isPlayer(var_64ffacba090c91be)) {
      var_64ffacba090c91be damagefeedback::updatehitmarker("standard", 1, 0, 1, "hitequip");
    } else if(isPlayer(var_64ffacba090c91be.owner)) {
      var_64ffacba090c91be.owner damagefeedback::updatehitmarker("standard", 1, 0, 1, "hitequip");
    }

    instance.entity notify(#"hash_86ca7acc59c0ec5e");

    if(isDefined(instance.entity.scene_root)) {
      if(isDefined(instance.entity.scene_root.light)) {
        instance.entity.scene_root.light setlightintensity(0);
      }

      instance.entity.scene_root thread scene::pause();

      if(isDefined(instance.entity.var_ae89131092956b24)) {
        if(!isDefined(instance.entity.var_ae89131092956b24.destroyed)) {
          level.var_c4412cade0277880++;
          instance.entity.var_ae89131092956b24.destroyed = 1;
        }

        if(isDefined(instance.entity.var_ae89131092956b24.script_flag_set)) {
          level utility::flag_set(instance.entity.var_ae89131092956b24.script_flag_set);
        }

        if(isDefined(instance.entity.var_ae89131092956b24.var_a589c6dc8debe16a)) {
          level.current_activity ob_story_mission_utils::function_356faab252b1720a(instance.entity.var_ae89131092956b24.var_8029d4363972e15);
        }
      }
    }

    if(isDefined(instance.entity.script_noteworthy)) {
      var_ae8a55db6e6b142c = getscriptablearray(instance.entity.script_noteworthy, #script_noteworthy);

      if(isDefined(var_ae8a55db6e6b142c)) {
        foreach(base in var_ae8a55db6e6b142c) {
          if(base != instance.entity) {
            var_b663fc67159f514d = base getscriptablepartstate("main");

            if(var_b663fc67159f514d != "loader_dead") {
              base setscriptablepartstate("main", "loader_dead");
            }
          }
        }
      }
    }
  }
}

function function_6a3467bf71407f16() {
  self.health = 150;
  self setCanDamage(1);
  thread function_cc1bbbbeebb82041();
}

function function_cc1bbbbeebb82041() {
  self endon(#"entitydeleted");
  self waittill(#"death");

  if(isDefined(self.origin)) {}
}

function function_a785747ff1948c98() {
  self.health = 50;
  self setCanDamage(1);
  thread function_1d1b15ec0f1a5a07();
}

function function_1d1b15ec0f1a5a07() {
  self endon(#"entitydeleted");
  self waittill(#"death", attacker);

  if(isDefined(self.origin)) {
    self setModel(%"sat_storage_canister_cradle_01_destr_02");
    playFX(utility::getfx("vfx_sat_storage_canister_cradle_01_b"), self.origin, anglesToForward(self.angles));
    playrumbleonposition("grenade_rumble", self.origin);
    earthquake(0.4, 0.75, self.origin, 200);

    if(isDefined(attacker)) {
      attacker namespace_a350a26c6d662a6a::function_32f3f30e2c1ccdac(self.origin, 200, "medium", undefined, 200, 1);
    }
  }
}

function function_65fbfc964fabc2f() {
  self.health = 50;
  self setCanDamage(1);
  thread function_1386605caa761ec();
}

function function_1386605caa761ec() {
  self endon(#"entitydeleted");
  self waittill(#"death");

  if(isDefined(self.origin)) {
    self setModel(%"sat_machinery_cradle_loader_01_glass_destr");
    playFX(utility::getfx("vfx_sat_machinery_cradle_loader_01_glass"), self.origin, anglesToForward(self.angles));
  }
}

function function_d6294e91e307ff3a() {
  var_567703fd470c9f91 = [];
  var_567703fd470c9f91[var_567703fd470c9f91.size] = [(-48, 0, 16), (0, 0, 0), "Cover Stand"];
  var_567703fd470c9f91[var_567703fd470c9f91.size] = [(0, -48, 16), (0, 90, 0), "Cover Stand"];
  var_567703fd470c9f91[var_567703fd470c9f91.size] = [(48, 0, 16), (0, 180, 0), "Cover Stand"];
  var_567703fd470c9f91[var_567703fd470c9f91.size] = [(0, 48, 16), (0, 270, 0), "Cover Stand"];
  var_567703fd470c9f91[var_567703fd470c9f91.size] = [(-48, -18, 16), (0, 0, 0), "Cover Right"];
  var_567703fd470c9f91[var_567703fd470c9f91.size] = [(-18, -48, 16), (0, 90, 0), "Cover Right"];
  var_567703fd470c9f91[var_567703fd470c9f91.size] = [(48, -18, 16), (0, 180, 0), "Cover Right"];
  var_567703fd470c9f91[var_567703fd470c9f91.size] = [(-18, 48, 16), (0, 270, 0), "Cover Right"];
  var_567703fd470c9f91[var_567703fd470c9f91.size] = [(-48, 18, 16), (0, 0, 0), "Cover Left"];
  var_567703fd470c9f91[var_567703fd470c9f91.size] = [(18, -48, 16), (0, 90, 0), "Cover Left"];
  var_567703fd470c9f91[var_567703fd470c9f91.size] = [(48, 18, 16), (0, 180, 0), "Cover Left"];
  var_567703fd470c9f91[var_567703fd470c9f91.size] = [(18, 48, 16), (0, 270, 0), "Cover Left"];
  return var_567703fd470c9f91;
}

function function_2cf134e9431eceeb() {
  self.var_b2f8e5c576d3e25f = [];
  var_567703fd470c9f91 = function_d6294e91e307ff3a();

  foreach(data in var_567703fd470c9f91) {
    if(!isDefined(self.angles)) {
      self.angles = (0, 0, 0);
    }

    var_12ef0eb32b573cf1 = coordtransform(data[0], self.origin, self.angles);
    var_bf3e21e5d4373139 = self.angles + data[1];
    nd = spawncovernode(var_12ef0eb32b573cf1, var_bf3e21e5d4373139, data[2]);

    if(isDefined(nd)) {
      nd connectnode();
      self.var_b2f8e5c576d3e25f = arraycombineunique(self.var_b2f8e5c576d3e25f, [nd]);
    }
  }
}

function function_889f3afecd07ea9e() {
  if(isDefined(self.var_b2f8e5c576d3e25f)) {
    foreach(nd in self.var_b2f8e5c576d3e25f) {
      nd disconnectnode();

      if(nd isspawnedcovernode()) {
        despawncovernode(nd);
      }
    }
  }
}

function function_7c6f64dfa8ae940c() {
  ents = getEntArray("processing_ladder_ai_clip", "targetname");

  if(level.players.size <= 2) {
    foreach(ent in ents) {
      ent solid();
      ent disconnectPaths();
    }

    thread ob_story_mission_utils::function_958a0d193f39ddaa("2p_equip_processing");
    return;
  }

  foreach(ent in ents) {
    ent notsolid();
    ent connectpaths();
  }
}

function function_2fd559479db565bc(var_de1b40e960fbeba0, key) {
  level utility::flag_wait("<dev string:x34>");
  var_bc6fa27befd14d8f = getEntArray(var_de1b40e960fbeba0, key);

  foreach(FF in var_bc6fa27befd14d8f) {
    FF hide();
    FF notsolid();
    FF.var_7c4a63493e09272c = utility::function_e1bb0bf82dab729e();

    if(isDefined(FF.var_7c4a63493e09272c[0])) {
      FF.var_7c4a63493e09272c[0] setscriptablepartstate("<dev string:x46>", "<dev string:x4b>");
    }
  }
}

function function_7e4765db24e0ee73(state = "off", var_de1b40e960fbeba0, key = #targetname, var_6d5a5fa8bcc535ea) {
  level utility::flag_wait("scriptables_ready");

  if(!level.var_ad5a2bd25598da74) {
    scriptable::scriptable_addnotifycallback("force_field_death", &function_84cd530c034b3adb);
    level.var_ad5a2bd25598da74 = 1;
  }

  var_bc6fa27befd14d8f = getEntArray(var_de1b40e960fbeba0, key);

  foreach(FF in var_bc6fa27befd14d8f) {
    FF function_167016d5d5b8a44c();

    if(state == "off") {
      FF function_d2deadcab5418b58(1, var_6d5a5fa8bcc535ea);
      continue;
    }

    FF function_cbc719669d04d96();
  }
}

function function_167016d5d5b8a44c() {
  FF = self;
  FF hide(1);
  FF notsolid();

  if(FF.inited) {
    return;
  }

  FF.var_51d890fe4a0d83c9 = getscriptablearray(FF.target, #targetname);
  isdestroyed = 0;

  if(isDefined(FF.var_51d890fe4a0d83c9)) {
    foreach(scriptable in FF.var_51d890fe4a0d83c9) {
      if(scriptable.script_noteworthy == "power_supply") {
        FF.power_supply = scriptable;

        if(!isDefined(scriptable.FF)) {
          scriptable.FF = [];
        }

        isdestroyed = scriptable getscriptablepartstate("force_field_power_supply", 1) == "destroyed";
        scriptable.FF[scriptable.FF.size] = FF;
      }
    }
  }

  if(isDefined(FF.script_linkto)) {
    FF.var_7c4a63493e09272c = FF utility::function_e1bb0bf82dab729e();

    if(isDefined(FF.var_7c4a63493e09272c[0])) {
      FF.var_2e77759b696d866c = FF.var_7c4a63493e09272c[0];
    }
  }

  FF.targetents = getEntArray(FF.target, "targetname");

  if(isDefined(FF.targetents)) {
    foreach(ent in FF.targetents) {
      if(ent.script_noteworthy == "power_cable") {
        FF.power_cable = ent;

        if(!isDefined(FF.power_supply.power_cable)) {
          tokens = strtok(ent.model, "::");

          if(isDefined(tokens[1])) {
            ent.var_c2abe5517437b6d = tokens[1];
          }

          FF.power_supply.power_cable = ent;
        }
      }
    }
  }

  if(isdestroyed) {
    FF.inited = 1;
    FF function_d2deadcab5418b58();
    return;
  }

  FF.targetstructs = utility::getStructArray(FF.target, "targetname");

  if(isDefined(FF.targetstructs)) {
    foreach(struct in FF.targetstructs) {
      if(struct.script_noteworthy == "interact") {
        FF.interact_struct = struct;

        if(!isDefined(struct.FF)) {
          struct.FF = [];
        }

        struct.FF[struct.FF.size] = FF;

        if(!isDefined(struct.interact)) {
          struct.interact = interaction::register_interact(struct.origin, 32, &function_fb4826422bc54835, &"sat_ob_story_missions/interact_toggle", undefined, undefined, undefined, "HINT_BUTTON");
          struct.interact sethintdisplayrange(100);
        }

        if(!isDefined(struct.interact.FF)) {
          struct.interact.FF = [];
        }

        struct.interact.FF[struct.interact.FF.size] = FF;
        FF.interact = struct.interact;
      }
    }
  }

  FF.inited = 1;
}

function function_cbc719669d04d96() {
  FF = self;

  if(isDefined(FF.on)) {
    return;
  }

  if(isDefined(FF.var_51d890fe4a0d83c9)) {
    foreach(scriptable in FF.var_51d890fe4a0d83c9) {
      if(scriptable.script_noteworthy == "power_supply") {
        if(scriptable getscriptablepartstate("force_field_power_supply", 1) == "destroyed") {
          return;
        }
      }
    }
  }

  FF show();
  FF solid();

  if(isDefined(FF.power_supply.power_cable)) {
    FF.power_supply.power_cable function_4fdecaa2fa5ed383(1);
  }

  FF.var_2e77759b696d866c setscriptablepartstate("main", "startup");
  var_7e3993c4ec572b61 = getEnt(FF.script_parameters, #script_noteworthy);

  if(var_7e3993c4ec572b61) {
    FF.var_12aadf5d8bbfdafd = function_aafd9c2a00b86dba(var_7e3993c4ec572b61, "custom_default_on");
  } else {
    FF.var_12aadf5d8bbfdafd = function_aafd9c2a00b86dba(FF, "custom_default_on");
  }

  if(isDefined(FF.script_fxid)) {
    utility::exploder(FF.script_fxid);
  }

  if(!isDefined(FF.audio_loop)) {
    FF.audio_loop = snd::play("amb_force_field_lp", FF.origin);
    snd::play("amb_force_field_switch_on", FF.origin);
  }

  if(isDefined(FF.interact)) {
    snd::play("uin_force_field_switch_on", FF.interact.origin);
    FF.interact setHintString(&"sat_ob_story_missions/interact_toggle");
  }

  FF.on = 1;
}

function function_d2deadcab5418b58(var_51927a6c9c538486, var_6d5a5fa8bcc535ea = 0) {
  FF = self;

  if(isDefined(FF.power_supply.power_cable)) {
    FF.power_supply.power_cable function_4fdecaa2fa5ed383(0);
  }

  if(var_6d5a5fa8bcc535ea) {
    FF.power_supply setscriptablepartstate("force_field_power_supply", "off");
  }

  FF notsolid();
  FF hide(1);

  if(var_51927a6c9c538486) {
    FF.var_2e77759b696d866c setscriptablepartstate("main", "off");
  } else {
    FF.var_2e77759b696d866c setscriptablepartstate("main", "shut down");
  }

  if(isDefined(FF.var_12aadf5d8bbfdafd)) {
    destroynavobstacle(FF.var_12aadf5d8bbfdafd);
  }

  if(isDefined(FF.script_fxid)) {
    utility::stop_exploder(FF.script_fxid);
  }

  if(isDefined(FF.audio_loop)) {
    snd::stop(FF.audio_loop);
    FF.audio_loop = undefined;
    snd::play("amb_force_field_switch_off", FF.origin);
  }

  if(isDefined(FF.interact)) {
    snd::play("uin_force_field_switch_off", FF.interact.origin);
    FF.interact setHintString(&"sat_ob_story_missions/interact_toggle");
  }

  if(!var_51927a6c9c538486) {
    if(isDefined(FF.script_flag_set)) {
      level utility::flag_set(FF.script_flag_set);
    }
  }

  FF.on = undefined;
}

function function_90c440460dba0ba2(var_ab4b4c27b2c67244) {
  if(isDefined(var_ab4b4c27b2c67244)) {
    self function_78a8bbd6805e6296("custom_default_on", var_ab4b4c27b2c67244);
  }
}

function function_84cd530c034b3adb(instance, note, param, var_64ffacba090c91be) {
  if(isDefined(instance.entity.FF)) {
    foreach(FF in instance.entity.FF) {
      if(isDefined(FF.interact)) {
        FF.interact delete();
      }

      FF function_d2deadcab5418b58();
    }
  }
}

function function_4fdecaa2fa5ed383(var_e619071b03ea2479) {
  if(var_e619071b03ea2479) {
    variant = "on::";
    self setModel(variant + self.var_c2abe5517437b6d);
    return;
  }

  variant = "base::";
  self setModel(variant + self.var_c2abe5517437b6d);
}

function function_fb4826422bc54835(player) {
  self endon(#"death");

  if(isDefined(self.FF)) {
    foreach(FF in self.FF) {
      if(FF.on) {
        FF function_d2deadcab5418b58();
        continue;
      }

      FF function_cbc719669d04d96();
    }
  }
}

function function_3f67e65b5f916664() {
  level utility::flag_wait("scriptables_ready");
  scriptable::scriptable_addnotifycallback("cradle_canister_burst", &namespace_a350a26c6d662a6a::function_41fc6e53381a5ff4);
}

function function_afa9097075953144(var_16c19461cc7f0e41) {
  self endon(#"death");
  var_8a8e38178b359264 = [];
  var_8a8e38178b359264[var_8a8e38178b359264.size] = "damage";
  var_8a8e38178b359264[var_8a8e38178b359264.size] = "suppression";
  var_8a8e38178b359264[var_8a8e38178b359264.size] = "bulletwhizby";
  var_8a8e38178b359264[var_8a8e38178b359264.size] = "explosion";
  var_8a8e38178b359264[var_8a8e38178b359264.size] = "grenade danger";
  var_8a8e38178b359264[var_8a8e38178b359264.size] = "projectile_impact";
  var_8a8e38178b359264[var_8a8e38178b359264.size] = "gunshot_impact";
  var_8a8e38178b359264[var_8a8e38178b359264.size] = "proximity";
  var_8a8e38178b359264[var_8a8e38178b359264.size] = "silenced_shot_impact";
  var_8a8e38178b359264[var_8a8e38178b359264.size] = "decoy_grenade";

  foreach(event in var_8a8e38178b359264) {
    self addaieventlistener(event);
  }

  while(true) {
    self waittill(#"ai_events", events);

    foreach(event in events) {
      if(isDefined(event.type) && arraycontains(var_8a8e38178b359264, event.type)) {
        if(isPlayer(event.entity)) {
          self.var_87b6158bd19786b8 = 1;
          thread function_9325b08fd5fadcbe(var_16c19461cc7f0e41);
          return;
        }
      }
    }

    waitframe();
  }
}

function function_9325b08fd5fadcbe(var_16c19461cc7f0e41) {
  self notify(#"hash_25d6e5ffa53912c2");
  self endon(#"hash_25d6e5ffa53912c2");
  self endon(#"death");
  self leaveinteraction();
  self setgoalpos(self.origin, 0);
  wait randomfloatrange(2, 3.5);
  volume = getnoentvolumearray(var_16c19461cc7f0e41, #targetname)[0];

  if(isDefined(volume)) {
    thread namespace_56c17948148b183f::go_to_node();
  }
}

function function_8b236fd87f53b446() {
  if(self.var_87b6158bd19786b8) {
    return 1;
  }

  return 0;
}

function function_f6e6a22d6746d658() {
  self endon(#"death");
  tag = "tag_flash";
  tracedist = 3000;

  while(true) {
    self waittill(#"fire");
    linked_ents = self getlinkedchildren();

    if(isDefined(linked_ents[0])) {
      gun = linked_ents[0];
      data = gun function_7ca48b456a70eda7();
      start = gun gettagorigin(tag);
      end = start + anglesToForward(gun gettagangles(tag)) * tracedist;
      playFXOnTag(data.var_5f379ea55d1800d6, gun, tag);

      if(soundexists(data.var_7049eff624cd105a)) {
        playsoundatpos(start, data.var_7049eff624cd105a);
      }

      trace = trace::ray_trace(start, end, [self, gun], trace::create_default_contents(0), 1, 1, 1);

      if(isDefined(trace["position"] && trace["surfacetype"])) {
        if(issubstr(trace["surfacetype"], "metal")) {
          var_d8c7a0fac844e6b = utility::getfx("vfx_sat_core_impacts_impact_metal_nonpen_med");
        } else if(issubstr(trace["surfacetype"], "concrete")) {
          var_d8c7a0fac844e6b = utility::getfx("vfx_sat_core_impacts_impact_concrete_med");
        } else if(issubstr(trace["surfacetype"], "flesh")) {} else {
          var_d8c7a0fac844e6b = utility::getfx("vfx_sat_core_impacts_impact_concrete_med");
        }

        playFX(var_d8c7a0fac844e6b, trace["position"], trace["normal"]);
      }
    }
  }
}

function function_7ca48b456a70eda7() {
  if(isDefined(self.model)) {
    if(issubstr(self.model, "zebra")) {
      data = spawnStruct();
      data.var_5f379ea55d1800d6 = utility::getfx("vfx_sat_wc_igc_muz_sm_zebra");
      data.var_7049eff624cd105a = "wpn_sm_zebra_fire_npc";
      data.weapon = "sat_sm_zebra_mp";
      return data;
    }

    if(issubstr(self.model, "condor")) {
      data = spawnStruct();
      data.var_5f379ea55d1800d6 = utility::getfx("vfx_sat_wc_igc_muz_ar_condor");
      data.var_7049eff624cd105a = "wpn_dm_scotia_fire_npc";
      data.weapon = "sat_dm_scotia_mp";
      return data;
    }

    if(issubstr(self.model, "scotia")) {
      data = spawnStruct();
      data.var_5f379ea55d1800d6 = utility::getfx("vfx_sat_wc_igc_muz_dm_scotia");
      data.var_7049eff624cd105a = "wpn_dm_scotia_fire_npc";
      data.weapon = "sat_dm_scotia_mp";
      return data;
    }

    if(issubstr(self.model, "falcon")) {
      data = spawnStruct();
      data.var_5f379ea55d1800d6 = utility::getfx("vfx_sat_wc_igc_muz_ar_falcon");
      data.var_7049eff624cd105a = "wpn_ar_falcon_fire_npc";
      data.weapon = "sat_ar_falcon_mp";
      return data;
    }

    data = spawnStruct();
    data.var_5f379ea55d1800d6 = utility::getfx("vfx_sat_wc_igc_muz_ar_enemy");
    data.var_7049eff624cd105a = "wpn_ar_falcon_fire_npc";
    data.weapon = "sat_ar_falcon_mp";
    return data;
  }
}

function get_player_view_controller(model, tag, originoffset, turret = "player_view_turret") {
  origin = model gettagorigin(tag);
  player_view_controller = spawnturret("misc_turret", origin, turret);
  player_view_controller dontinterpolate();
  player_view_controller.angles = model gettagangles(tag);
  player_view_controller setModel(%"tag_turret_mech");
  player_view_controller linkTo(model, tag, (0, 0, 0), (0, 0, 0));
  player_view_controller setmode("manual");
  return player_view_controller;
}

function function_c8c6f25fb6f7f1d4(var_11b60b9e6c0d4f68, var_46f1327fcd04fb1e, var_82fc71dbcd0dd897, var_6675adce8f2e9c2f, var_8b0d62b08ce4be0b) {
  var_bf05c3168959c2db = utility::getStructArray(var_11b60b9e6c0d4f68);

  if(isDefined(var_bf05c3168959c2db)) {
    foreach(struct in var_bf05c3168959c2db) {
      struct scene::init();
      bot = struct scene::get_entity("Actor 1");

      if(isDefined(bot)) {
        bot.var_8b0d62b08ce4be0b = var_8b0d62b08ce4be0b;
        bot.scene_root = struct;
        bot.var_46f1327fcd04fb1e = var_46f1327fcd04fb1e;
        bot.var_82fc71dbcd0dd897 = var_82fc71dbcd0dd897;
        bot thread function_9c68cbb6f1149dff(var_6675adce8f2e9c2f);

        if(isDefined(bot.scene_root.target)) {
          bot.target = bot.scene_root.target;
          bot thread namespace_56c17948148b183f::go_to_node();
        }
      }
    }
  }
}

function function_9c68cbb6f1149dff(var_6675adce8f2e9c2f) {
  level.var_c0ee7b6e1e1f71c6[self.var_8b0d62b08ce4be0b][level.var_c0ee7b6e1e1f71c6[self.var_8b0d62b08ce4be0b].size] = self;
  self.team = "team_hundred_ninety";
  self.var_24954f14e27b448d = 0;
  self.ignoreme = 1;
  self.ignoreall = 1;
  self disableaimassist();
  utility::set_battlechatter(0);
  thread function_90c440460dba0ba2(0);
  thread function_87c9dc12f3244d2d(var_6675adce8f2e9c2f);
  level utility::flag_wait(self.var_46f1327fcd04fb1e);

  if(issubstr(self.scene_root.scenescriptbundle, "wall")) {
    if(utility::cointoss()) {
      shot = "exit_01";
    } else {
      shot = "exit_02";
    }
  } else {
    shot = "exit_0" + randomintrange(1, 4);
  }

  wait self.var_82fc71dbcd0dd897;
  self.scene_root thread scene::play(self, shot);
  wait 0.5;
  val::set("scene_shot", "damage", 0);
  self.ignoreme = 0;
  self.ignoreall = 0;
  self.var_24954f14e27b448d = 1;
  self enableaimassist();
  utility::set_battlechatter(1);
}

function function_87c9dc12f3244d2d(var_6675adce8f2e9c2f) {
  var_8b0d62b08ce4be0b = self.var_8b0d62b08ce4be0b;
  self waittill(#"death");
  level.var_c0ee7b6e1e1f71c6[var_8b0d62b08ce4be0b] = utility::array_removedead_or_dying(level.var_c0ee7b6e1e1f71c6[var_8b0d62b08ce4be0b]);

  if(level.var_c0ee7b6e1e1f71c6[var_8b0d62b08ce4be0b].size < 1) {
    level utility::flag_set(var_6675adce8f2e9c2f);
  }
}

function function_776ea74dd9e92d46(waitflag, var_c839cdf3f9a8875d, var_1288e7582a6bdb5 = undefined, ender) {
  if(ender) {
    level endon(ender);
  }

  level utility::flag_wait(waitflag);
  namespace_5e1dd1f448586556::function_cd3f41e5b2bc542d(var_c839cdf3f9a8875d, var_1288e7582a6bdb5);
}

function function_bf06941991e5f14(pos, var_f62384d0ede41cb, var_4c310eb5827b77dc) {
  if(isDefined(var_f62384d0ede41cb)) {
    playrumbleonposition(var_f62384d0ede41cb, pos);
  }

  if(var_4c310eb5827b77dc) {
    switch (var_4c310eb5827b77dc) {
      case #"hash_5971965ed985a26c":
        level thread function_18fee449c48ecd39(pos);
        break;
      case #"hash_c71b112fe04823d6":
        level thread function_df1651443c034889(pos);
        break;
      case #"hash_4bf33d595d8f4894":
        level thread function_f81852ae0f4c0835(pos);
        break;
      default:
        break;
    }
  }
}

function function_d8b65cd09b5a50bb(array, var_5eb8d9eaa9cf4c47, var_d0fee849997aeeb7 = 0) {
  assert(isDefined(array));

  while(array.size) {
    if(var_d0fee849997aeeb7) {
      function_4ec2db15072c88f3(array);
    }

    array = utility::array_removedead_or_dying(array);
    wait 0.1;
  }

  if(isDefined(var_5eb8d9eaa9cf4c47)) {
    utility::flag_set(var_5eb8d9eaa9cf4c47);
  }
}

function function_38d158f37b66d2b6(var_1f727fc6db558e07, offset = (0, 0, 0), delay, type = "turret", var_b608e101c59bdee0, var_b60496d5b429ae0f) {
  if(!isDefined(level.var_3d0e64bfc40b241b)) {
    function_190956a43f7f0633();
  }

  if(isDefined(delay)) {
    wait delay;
  }

  spawn_points = utility::getStructArray(var_1f727fc6db558e07, "targetname");
  count = spawn_points.size;
  self.var_81ee8ad5a3acae8 = spawn_points.size;
  level.var_8bca24f0ea6fc29f = [];

  for(index = 0; index < count; index++) {
    level.var_8bca24f0ea6fc29f[level.var_8bca24f0ea6fc29f.size] = function_7c91f56fa8065a89(type, offset, spawn_points[index], var_b608e101c59bdee0, var_b60496d5b429ae0f);
  }
}

function function_d2442860326599f1(movedistance = 500, var_6f8e1815c814e080 = 200, var_6f6b0e15c7ee82ca = 64, var_3416f07ffe6613e3 = 2, var_3a68c0422a84c874 = 2, var_7d8f0434357faafa = 2, var_c48a311adb63f5da = 0.75, var_7a09c045385eacee = 0.75, var_f1228992dbd300e1 = 2, var_4f9479db21cbaf60 = 2) {
  var_b608e101c59bdee0 = spawnStruct();
  var_b608e101c59bdee0.movedistance = movedistance;
  var_b608e101c59bdee0.var_6f8e1815c814e080 = var_6f8e1815c814e080;
  var_b608e101c59bdee0.var_6f6b0e15c7ee82ca = var_6f6b0e15c7ee82ca;
  var_b608e101c59bdee0.var_3416f07ffe6613e3 = var_3416f07ffe6613e3;
  var_b608e101c59bdee0.var_3a68c0422a84c874 = var_3a68c0422a84c874;
  var_b608e101c59bdee0.var_7d8f0434357faafa = var_7d8f0434357faafa;
  var_b608e101c59bdee0.var_c48a311adb63f5da = var_c48a311adb63f5da;
  var_b608e101c59bdee0.var_7a09c045385eacee = var_7a09c045385eacee;
  var_b608e101c59bdee0.var_f1228992dbd300e1 = var_f1228992dbd300e1;
  var_b608e101c59bdee0.var_4f9479db21cbaf60 = var_4f9479db21cbaf60;
  var_b608e101c59bdee0.memory = {
    #var_81bb986a1433bb6c: [], #var_2a5c0d88e54aec6b: []
  };
  return var_b608e101c59bdee0;
}

function function_190956a43f7f0633() {
  level.var_3d0e64bfc40b241b = throttle::throttle_initialize("ob_drone_move", 1, level.framedurationseconds ?? 0.1);
  namespace_afd630c962d60666::function_a04a87ce2edcdd82();
}

function function_7c91f56fa8065a89(type, offset, struct, var_b608e101c59bdee0 = function_d2442860326599f1(), var_b60496d5b429ae0f) {
  var_7f0f284a1230caaf = [struct.origin + offset];
  drone = namespace_afd630c962d60666::function_b6314e90da277a0b(type, level.players[0], var_7f0f284a1230caaf);
  drone.movedistance = var_b608e101c59bdee0.movedistance;
  drone.var_6f8e1815c814e080 = var_b608e101c59bdee0.var_6f8e1815c814e080;
  drone.var_6f6b0e15c7ee82ca = var_b608e101c59bdee0.var_6f6b0e15c7ee82ca;
  drone.var_3416f07ffe6613e3 = var_b608e101c59bdee0.var_3416f07ffe6613e3;
  drone.var_3a68c0422a84c874 = var_b608e101c59bdee0.var_3a68c0422a84c874;
  drone.var_7d8f0434357faafa = var_b608e101c59bdee0.var_7d8f0434357faafa;
  drone.var_c48a311adb63f5da = var_b608e101c59bdee0.var_c48a311adb63f5da;
  drone.var_7a09c045385eacee = var_b608e101c59bdee0.var_7a09c045385eacee;
  drone.var_f1228992dbd300e1 = var_b608e101c59bdee0.var_f1228992dbd300e1;
  drone.var_4f9479db21cbaf60 = var_b608e101c59bdee0.var_4f9479db21cbaf60;
  drone.memory = var_b608e101c59bdee0.memory;

  if(isDefined(var_b60496d5b429ae0f)) {
    drone thread function_de15b1fe5f750ea2(var_b60496d5b429ae0f);
  }

  drone thread namespace_afd630c962d60666::function_dbc3536438aea5e0();
  drone thread namespace_afd630c962d60666::function_ca8bc107d17150f6();
  return drone;
}

function function_de15b1fe5f750ea2(var_b60496d5b429ae0f) {
  drone = self;
  drone endon(#"main_drone_destroyed");
  drone endon(#"hash_84941674cca5e76d");
  drone endon(#"drone_cleaned_up");
  drone endon(#"death");
  level utility::flag_wait(var_b60496d5b429ae0f);
  drone delete();
}

function ai_nerf(var_c93772d0d8fd27c4 = 2, var_361a087ab08adc1c) {
  if(!isalive(self)) {
    return;
  }

  self endon(#"death");

  if(utility::ent_flag("ai_nerf")) {
    return;
  }

  utility::ent_flag_set("ai_nerf");

  if(isDefined(self.attackeraccuracy)) {
    self.attackeraccuracy *= var_c93772d0d8fd27c4;
  }

  self.baseaccuracy *= 0.5;
  ai::function_38dbe69f03da5207(int(self.health * 0.5) + 1);

  if(isDefined(self.armorhealth)) {
    self.armorhealth = int(self.armorhealth * 0.5) + 1;
  }

  self.ignoresuppression = 1;
  self setcoverstate("exposed");
  self.balwayscoverexposed = 1;
  self.defaultcoverselector = % "cover_exposed_nodes";
  self requestcoverfind(1, 1, %"cover_exposed_nodes");
}

function function_bd1845bf5896dd1b(var_190f59357d8260f7, variant, modelname) {
  if(isDefined(var_190f59357d8260f7)) {
    var_1c4ce36485486fa = variant + "::" + modelname;
    var_190f59357d8260f7 setModel(var_1c4ce36485486fa);
  }
}

function function_32b80bf22f39a811(targetname, var_b4d9de79d0d10d09, var_e2fd1130fc1f0cc1, var_70dd1fcd726b4a20, var_6254d57caf9b4017) {
  if(var_6254d57caf9b4017) {
    structs = utility::getStructArray(targetname);

    if(isDefined(structs)) {
      var_ad5f2230708242f8 = [];

      foreach(struct in structs) {
        var_1e548ec484f9695b = spawn("script_model", struct.origin);
        var_1e548ec484f9695b.angles = struct.angles;
        var_1e548ec484f9695b setModel(var_6254d57caf9b4017);
        var_1e548ec484f9695b dontinterpolate();
        var_ad5f2230708242f8[var_ad5f2230708242f8.size] = var_1e548ec484f9695b;
      }
    }
  } else {
    var_ad5f2230708242f8 = getEntArray(targetname, #targetname);
  }

  if(isDefined(var_ad5f2230708242f8)) {
    utility::array_thread(var_ad5f2230708242f8, &function_553c5df3ad8c45dc, var_b4d9de79d0d10d09, var_e2fd1130fc1f0cc1, var_70dd1fcd726b4a20);
  }
}

function function_553c5df3ad8c45dc(var_b4d9de79d0d10d09, var_e2fd1130fc1f0cc1, var_70dd1fcd726b4a20) {
  level endon(var_70dd1fcd726b4a20);
  self.var_f007e26d53ba7bef = snd::play("amb_emt_industrial_fan_lp_01", self);
  thread delete_on_flag(var_70dd1fcd726b4a20);

  while(true) {
    if(var_b4d9de79d0d10d09 == "pitch") {
      self rotatepitch(360, var_e2fd1130fc1f0cc1);
      self waittill(#"rotatedone");
      continue;
    }

    if(var_b4d9de79d0d10d09 == "yaw") {
      self rotateYaw(360, var_e2fd1130fc1f0cc1);
      self waittill(#"rotatedone");
      continue;
    }

    if(var_b4d9de79d0d10d09 == "roll") {
      self rotateroll(360, var_e2fd1130fc1f0cc1);
      self waittill(#"rotatedone");
    }
  }
}

function delete_on_flag(var_70dd1fcd726b4a20) {
  level utility::flag_wait(var_70dd1fcd726b4a20);

  if(isDefined(self)) {
    snd::stop(self.var_f007e26d53ba7bef);
    self.var_f007e26d53ba7bef = undefined;
    self delete();
  }
}

function function_32af1b5674a040bb(var_b441e339542b82c7, var_68b32a8bafee7061) {
  var_6990c1ad1dfb32ff = snd::play("amb_libra_generic_alarm", var_b441e339542b82c7);

  while(!utility::flag(var_68b32a8bafee7061)) {
    activateworldevent(var_b441e339542b82c7);
    wait 0.2;
    deactivateworldevent(var_b441e339542b82c7);
    wait 0.1;
    activateworldevent(var_b441e339542b82c7);
    wait 0.2;
    deactivateworldevent(var_b441e339542b82c7);
    wait 0.5;
  }

  snd::stop(var_6990c1ad1dfb32ff);
}

function function_4003e4e7ea24dd2b(variant, duration = -1) {
  foreach(player in level.players) {
    var_1c4ce36485486fa = variant + "::" + "sat_libra_electronics_server_console_standing_01b";
    player utility::player_prestream_assets("libra_util", "model", [var_1c4ce36485486fa], [200], duration);
  }
}

function function_9886d86be8c62744() {
  legs = getEntArray("armory_mech_legs", #targetname);
  clips = getEntArray("mech_torso_clip", #script_noteworthy);

  if(isDefined(legs)) {
    i = 0;

    foreach(base in legs) {
      base.torso = spawn("script_model", base gettagorigin("tag_turret_attach"));
      base.torso setModel(%"xcomp_veh_sat_mil_drone_biped_top_scriptable");
      base.torso linkTo(base, "tag_turret_attach", (0, 0, 0), (0, 0, 0));

      if(isDefined(clips)) {
        base.torso.clip = clips[i];
        base.torso.clip linkTo(base.torso, "tag_turret", (0, 0, 0), (0, 0, 0));
      }

      base.torso thread function_e7759fab925967d2();
      i++;
    }
  }
}

function function_e7759fab925967d2() {
  level utility::flag_wait("flag_boss_intro_regroup_countdown_finished");

  if(isDefined(self.clip)) {
    self.clip delete();
  }

  if(isDefined(self)) {
    self delete();
  }
}

function function_4761f7db1c5265f0() {
  current_weapons = self getweaponslistall();

  foreach(weapon in current_weapons) {
    if(weapon.basename == "sat_pi_timir_mp") {
      self takeweapon(weapon);
    }
  }
}

function function_4ec2db15072c88f3(ai) {
  if(isarray(ai)) {
    foreach(guy in ai) {
      if(guy function_bc48968f0f0957d3()) {
        guy namespace_56c17948148b183f::delete_ai();
      }
    }

    return;
  }

  if(ai function_bc48968f0f0957d3()) {
    ai namespace_56c17948148b183f::delete_ai();
  }
}

function function_bc48968f0f0957d3() {
  if(isalive(self)) {
    point = getclosestpointonnavmesh(self.origin);

    if(isDefined(point)) {
      if(distance2dsquared(self.origin, point) > 1024) {
        return 1;
      }
    }

    return 0;
  }
}

function function_cf3e18e44adf3387(var_c810450e0af7b948) {
  level thread function_b076a562af645b43(var_c810450e0af7b948);
  level thread function_da83ef43d3d9d5c(var_c810450e0af7b948);
}

function function_b076a562af645b43(var_c810450e0af7b948) {
  if(var_c810450e0af7b948) {}
}

function function_da83ef43d3d9d5c(var_c810450e0af7b948) {
  var_3308b3511c49728e = utility::getStructArray("escape_hull_tube_link_pos");

  if(isDefined(var_3308b3511c49728e)) {
    foreach(pos in var_3308b3511c49728e) {
      ents = getEntArray(pos.target, #targetname);

      if(isDefined(ents)) {
        if(var_c810450e0af7b948) {
          foreach(ent in ents) {
            ent hide(1);
          }

          continue;
        }

        foreach(ent in ents) {
          ent show();
        }
      }
    }
  }
}

function function_51599a610d3dc9af(category, waitflag) {
  level utility::flag_wait(waitflag);

  foreach(player in level.players) {
    player utility::function_3097ce0f6896559b(category);
  }
}

function function_b95c881081cc8c9(var_327272d11bf4d261, var_e7a71e059b187d2, var_2dc50d2d890769ef) {
  foreach(player in level.players) {
    hintstring = var_e7a71e059b187d2;

    if(player usinggamepad()) {
      hintstring = var_2dc50d2d890769ef;
    }

    player hints::function_877f39954b831832(var_327272d11bf4d261, hintstring, 5);
  }
}

function function_4634dc9b969d833b() {
  level thread function_d7d93537a638e68f(undefined, 1, 1, 1);
  level thread function_e13000c77dbe515("flag_escape_gauntlet_solo_door_burst");
}

function function_d7d93537a638e68f(flag_name, index = 1, var_cb34c97f4beb7f2f = 1, var_ad30c944bbd232d7 = 1, delay) {
  if(isDefined(flag_name)) {
    level utility::flag_wait(flag_name);
  }

  if(isDefined(delay)) {
    wait delay;
  }

  level thread ob_story_mission_utils::function_ecbb860d6714e9f3(index, var_cb34c97f4beb7f2f, var_ad30c944bbd232d7);
}

function function_e13000c77dbe515(flag_name) {
  level utility::flag_wait(flag_name);
  level thread ob_story_mission_utils::function_ecbb860d6714e9f3(0, 1, 1);
}

function function_bdfc59a4dde49eb0(origin) {
  level endon(#"hash_9f84d6fb0f86cfdf");

  while(true) {
    foreach(player in level.players) {
      player predictstreamposuntilcleared(origin);
    }

    waitframe();
  }
}

function cooling_pool_hurt_trigger() {
  if(level utility::flag("flag_cooling_pool_hurt_trigger_enabled")) {
    return;
  }

  trigger = getEnt("cooling_pool_hurt_trigger", "targetname");
  level endon(#"flag_boss_intro_regroup_countdown_finished");

  if(isDefined(trigger)) {
    level utility::flag_set("flag_cooling_pool_hurt_trigger_enabled");
    trigger endon(#"death");

    while(true) {
      trigger waittill(#"trigger", player);

      if(isalive(player) && &player::isinlaststand && player.sessionstate == "playing") {
        player kill();
      }
    }
  }
}