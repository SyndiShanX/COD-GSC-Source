/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7d9001172983db36.gsc
**********************************************/

#using scripts\mp\ob\systems\region_difficulty_manager.gsc;
#using scripts\mp\ob\systems\ob_activity_manager.gsc;
#using scripts\common\spatial_zone_container.gsc;
#using scripts\common\conditional_container;
#using scripts\common\devgui;

#namespace namespace_4fdcb873b2959cd5;

function function_1a9153d6ec52eda4() {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_cd4e263c1f3018ae("<dev string:x33>", "<dev string:x4b>", &function_63b57400116fcf1e);
  devgui::function_cd4e263c1f3018ae("<dev string:x6a>", "<dev string:x83>", &function_63b57400116fcf1e);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xa3>", "<dev string:xb3>", &function_3f2e41ac25210d6a, 1);
  devgui::function_cd4e263c1f3018ae("<dev string:xc3>", "<dev string:xdf>" + "<dev string:xf1>", &function_1b08a546cf429908, 1);
  devgui::function_cd4e263c1f3018ae("<dev string:xfa>", "<dev string:xdf>" + "<dev string:x115>", &function_1b08a546cf429908, 1);
  devgui::function_cd4e263c1f3018ae("<dev string:x11e>", "<dev string:xdf>" + "<dev string:x13a>", &function_1b08a546cf429908, 1);
  devgui::function_cd4e263c1f3018ae("<dev string:x144>", "<dev string:xdf>" + "<dev string:x15c>", &function_1b08a546cf429908, 1);
  devgui::function_cd4e263c1f3018ae("<dev string:x163>", "<dev string:xdf>" + "<dev string:x17c>", &function_1b08a546cf429908, 1);
  devgui::function_cd4e263c1f3018ae("<dev string:x184>", "<dev string:xdf>" + "<dev string:x19b>", &function_1b08a546cf429908, 1);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1a1>", "<dev string:x1b4>", &function_aedcafb074f241b6);
  devgui::function_cd4e263c1f3018ae("<dev string:x1c3>", "<dev string:x1d7>" + "<dev string:xf1>", &function_63075ff0b2066eb4, 1);
  devgui::function_cd4e263c1f3018ae("<dev string:x1e1>", "<dev string:x1d7>" + "<dev string:x115>", &function_63075ff0b2066eb4, 1);
  devgui::function_cd4e263c1f3018ae("<dev string:x1f4>", "<dev string:x1d7>" + "<dev string:x13a>", &function_63075ff0b2066eb4, 1);
  devgui::function_cd4e263c1f3018ae("<dev string:x208>", "<dev string:x1d7>" + "<dev string:x15c>", &function_63075ff0b2066eb4, 1);
  devgui::function_cd4e263c1f3018ae("<dev string:x218>", "<dev string:x1d7>" + "<dev string:x17c>", &function_63075ff0b2066eb4, 1);
  devgui::function_cd4e263c1f3018ae("<dev string:x229>", "<dev string:x1d7>" + "<dev string:x19b>", &function_63075ff0b2066eb4, 1);
  devgui::function_cd4e263c1f3018ae("<dev string:x238>", "<dev string:x253>" + "<dev string:xf1>", &function_97dc56eb744618a7, 1);
  devgui::function_cd4e263c1f3018ae("<dev string:x264>", "<dev string:x253>" + "<dev string:x115>", &function_97dc56eb744618a7, 1);
  devgui::function_cd4e263c1f3018ae("<dev string:x27e>", "<dev string:x253>" + "<dev string:x13a>", &function_97dc56eb744618a7, 1);
  devgui::function_cd4e263c1f3018ae("<dev string:x299>", "<dev string:x253>" + "<dev string:x15c>", &function_97dc56eb744618a7, 1);
  devgui::function_cd4e263c1f3018ae("<dev string:x2b0>", "<dev string:x253>" + "<dev string:x17c>", &function_97dc56eb744618a7, 1);
  devgui::function_cd4e263c1f3018ae("<dev string:x2c8>", "<dev string:x253>" + "<dev string:x19b>", &function_97dc56eb744618a7, 1);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x2de>", "<dev string:x2fb>", &function_2f45c0eebdbed1b0);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x318>", "<dev string:x32a>", &function_9a4b2951d8d59842);
  devgui::add_devgui_command("<dev string:x33c>", "<dev string:x352>");
  devgui::add_devgui_command("<dev string:x360>", "<dev string:x379>");
  devgui::add_devgui_command("<dev string:x391>", "<dev string:x3aa>");
  devgui::add_devgui_command("<dev string:x3c2>", "<dev string:x3dc>");
  devgui::add_devgui_command("<dev string:x3f5>", "<dev string:x416>");
  devgui::add_devgui_command("<dev string:x42f>", "<dev string:x44f>");
  devgui::add_devgui_command("<dev string:x472>", "<dev string:x492>");
  devgui::add_devgui_command("<dev string:x4b5>", "<dev string:x4d6>");
  devgui::add_devgui_command("<dev string:x4fa>", "<dev string:x522>");
  devgui::add_devgui_command("<dev string:x546>", "<dev string:x56f>");
  devgui::add_devgui_command("<dev string:x598>", "<dev string:x5bb>" + 1800);
  devgui::add_devgui_command("<dev string:x5dd>", "<dev string:x5fa>");
  devgui::add_devgui_command("<dev string:x61d>", "<dev string:x63d>");
  devgui::add_devgui_command("<dev string:x663>", "<dev string:x683>");
  devgui::add_devgui_command("<dev string:x6a9>", "<dev string:x6c9>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x6ef>", "<dev string:x72f>", &function_aa9c07c628fc74f4);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x747>", "<dev string:x76f>", &function_d58694003c170a7);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x78f>", "<dev string:x7b7>", &function_39722b523a96331b);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x7ce>", "<dev string:x807>", &function_1bf7638121fec089);
  devgui::function_77df7fe7dd273e10();
  level.var_690cc31a674a33ec = spawnStruct();
  level.var_690cc31a674a33ec.var_825f02e39787eaa0 = 1;
  level thread function_6f5bea0071965729();
}

function function_b78159c6f025eb0b(var_a98d07f7a054ff29, ActivityTypeName) {
  assert(isstring(var_a98d07f7a054ff29));
  assert(isstring(ActivityTypeName));
  devgui::function_9082edeb5db93280("<dev string:x826>" + var_a98d07f7a054ff29 + "<dev string:x844>" + ActivityTypeName + "<dev string:x844>");
  devgui::function_cd4e263c1f3018ae("<dev string:x846>", "<dev string:x856>" + ActivityTypeName, &function_81eddd6d3014b872);
  devgui::function_cd4e263c1f3018ae("<dev string:x86e>", "<dev string:x87f>" + ActivityTypeName, &function_81eddd6d3014b872);
  devgui::function_cd4e263c1f3018ae("<dev string:x898>", "<dev string:x8af>" + var_a98d07f7a054ff29 + "<dev string:x8d0>" + ActivityTypeName, &function_a0675433a861e3ba);
  devgui::function_cd4e263c1f3018ae("<dev string:x8d2>", "<dev string:x8ee>" + var_a98d07f7a054ff29 + "<dev string:x8d0>" + ActivityTypeName, &function_c1c06df13d9a6bb3);
  regions = region_difficulty_manager::function_4f8f6054ecabf2dc();

  foreach(region in regions) {
    region_name = getxhashsourcename(region.name);
    devgui::function_cd4e263c1f3018ae("<dev string:x907>" + region_name, "<dev string:x8ee>" + var_a98d07f7a054ff29 + "<dev string:x8d0>" + ActivityTypeName + "<dev string:x8d0>" + region.index, &function_c1c06df13d9a6bb3);
  }

  devgui::function_77df7fe7dd273e10();
  devgui::function_9082edeb5db93280("<dev string:x927>");
  devgui::add_devgui_command(var_a98d07f7a054ff29 + "<dev string:x844>" + ActivityTypeName, "<dev string:x956>" + ActivityTypeName);
  devgui::function_77df7fe7dd273e10();
}

function private function_6f5bea0071965729() {
  waittillframeend();
  devgui::function_9082edeb5db93280("<dev string:x24>");
  regions = region_difficulty_manager::function_4f8f6054ecabf2dc();

  foreach(region in regions) {
    region_name = getxhashsourcename(region.name);
    devgui::function_cd4e263c1f3018ae("<dev string:x970>" + region_name + "<dev string:x981>", "<dev string:x98d>" + "<dev string:xf1>" + "<dev string:x8d0>" + region.index, &function_6c0010c8e3821d1e, 1);
    devgui::function_cd4e263c1f3018ae("<dev string:x970>" + region_name + "<dev string:x99e>", "<dev string:x98d>" + "<dev string:x115>" + "<dev string:x8d0>" + region.index, &function_6c0010c8e3821d1e, 1);
    devgui::function_cd4e263c1f3018ae("<dev string:x970>" + region_name + "<dev string:x9a9>", "<dev string:x98d>" + "<dev string:x13a>" + "<dev string:x8d0>" + region.index, &function_6c0010c8e3821d1e, 1);
    devgui::function_cd4e263c1f3018ae("<dev string:x970>" + region_name + "<dev string:x9b5>", "<dev string:x98d>" + "<dev string:x15c>" + "<dev string:x8d0>" + region.index, &function_6c0010c8e3821d1e, 1);
    devgui::function_cd4e263c1f3018ae("<dev string:x970>" + region_name + "<dev string:x9bd>", "<dev string:x98d>" + "<dev string:x17c>" + "<dev string:x8d0>" + region.index, &function_6c0010c8e3821d1e, 1);
    devgui::function_cd4e263c1f3018ae("<dev string:x970>" + region_name + "<dev string:x9c6>", "<dev string:x98d>" + "<dev string:x19b>" + "<dev string:x8d0>" + region.index, &function_6c0010c8e3821d1e, 1);

    for(tier = 1; tier <= 4; tier++) {
      devgui::add_devgui_command("<dev string:x9cd>" + region_name + "<dev string:x9f5>" + tier, "<dev string:x9ff>" + region.index + "<dev string:xa22>" + tier);
      devgui::add_devgui_command("<dev string:xa24>" + region_name + "<dev string:x9f5>" + tier, "<dev string:xa4c>" + region.index + "<dev string:xa22>" + tier);
    }
  }

  devgui::function_77df7fe7dd273e10();
}

function private function_9a4b2951d8d59842() {
  setDvar(@ "hash_f87b20273f0955f0", 2147483646);
  setDvar(@ "hash_d431c6b00b5d6b2a", 2147483646);
  namespace_f072bc6489450c19::function_991ecaeca9a0bd67();
}

function private function_63b57400116fcf1e(params) {
  switch (params[0]) {
    case #"hash_6caf06e2c9e6872e":
      namespace_f072bc6489450c19::function_103595523f2a56a(1);
      break;
    case #"hash_c1c88ef798270243":
      namespace_f072bc6489450c19::function_103595523f2a56a(0);
      break;
  }
}

function private function_81eddd6d3014b872(params) {
  var_b468325ec68aadf2 = hashcat(@ "hash_862d7d5538370d45", params[1]);
  value = getdvarint(var_b468325ec68aadf2, 1);

  switch (params[0]) {
    case #"hash_6caf06e2c9e6872e":
      setDvar(var_b468325ec68aadf2, 1);
      break;
    case #"hash_c1c88ef798270243":
      setDvar(var_b468325ec68aadf2, 0);
      break;
  }
}

function private function_c27166571e583391(params) {}

function private function_8591e9306ac8a72c(activityinstance, var_c233e7a3293d7096) {
  duration = int(ceil(level.var_690cc31a674a33ec.var_825f02e39787eaa0 / level.framedurationseconds));
  var_f4a7b67cdb2d36a5 = [[level.var_690cc31a674a33ec.var_4ba482657d6e1cd3]](@ "hash_176090f07a9fa6df", activityinstance.class, 1800);
  var_a1a6bb023f41f5f0 = (0.3, 0.3, 1);
  spatialzonespheres = spatial_zone_container::function_f7fc3e6c249a8256(activityinstance, "<dev string:xa7e>");

  for(index = 0; index < spatialzonespheres.size; index++) {
    SpatialZoneSphere = spatialzonespheres[index];
    origin = SpatialZoneSphere.origin;
    radius = SpatialZoneSphere.radius;
    var_e43d97c215c8145e = activityinstance.var_e43d97c215c8145e;

    if(!isDefined(var_e43d97c215c8145e) || var_e43d97c215c8145e == 0) {
      var_e43d97c215c8145e = "<dev string:xa95>";
    }

    print3d(origin + (0, 0, 70), "<dev string:xa9a>" + activityinstance.type + "<dev string:xaa0>" + activityinstance.name, (1, 1, 1), 1, 1, duration, 1);
    print3d(origin + (0, 0, 50), "<dev string:xaa3>" + activityinstance.region.index + "<dev string:xaad>", (1, 1, 1), 1, 1, duration, 1);
    print3d(origin + (0, 0, 30), "<dev string:xaaf>" + var_e43d97c215c8145e + "<dev string:xaad>", (1, 1, 1), 1, 1, duration, 1);
    print3d(origin + (0, 0, 10), "<dev string:xac2>" + radius, (1, 1, 1), 1, 1, duration, 1);

    if(!var_c233e7a3293d7096) {
      color = (0, 1, 0);
      var_c5d2e876d57a9edc = function_ff133320403c660e(activityinstance);

      if(!var_c5d2e876d57a9edc.result) {
        color = (1, 0, 0);
      }

      print3d(origin + (0, 0, -10), "<dev string:xaca>" + (var_c5d2e876d57a9edc.result ? "<dev string:xad6>" : var_c5d2e876d57a9edc.reason), color, 1, 1, duration, 1);

      if(isDefined(activityinstance.var_28d3c85e3d56566f)) {
        print3d(origin + (0, 0, -40), "<dev string:xadb>" + activityinstance.var_28d3c85e3d56566f + "<dev string:xaed>", color, 1, 1, duration, 1);
      }
    }

    color = (1, 0, 0);

    if(isDefined(var_c233e7a3293d7096)) {
      color = (0, 1, 0);
    }

    sphere(origin, 30, color, 0, duration);
    cylinder(origin, origin + (0, 0, 10), radius, color, 0, duration);
    var_3b73ec4f0bf4b981 = (1, 1, 1);

    if(spatialzonespheres.size > 1) {
      var_3b73ec4f0bf4b981 = var_a1a6bb023f41f5f0;
    }

    cylinder(origin, origin + (0, 0, 10), radius + var_f4a7b67cdb2d36a5, var_3b73ec4f0bf4b981, 0, duration);
  }

  for(index = 1; index < spatialzonespheres.size; index++) {
    var_abd0a558837ea55e = spatialzonespheres[index - 1];
    SpatialZoneSphere = spatialzonespheres[index];
    prevorigin = var_abd0a558837ea55e.origin;
    origin = SpatialZoneSphere.origin;
    line(prevorigin, origin, (0.8, 0.8, 1), 1, 0, duration);
  }
}

function private function_97dc56eb744618a7(params) {
  if(params.size > 0) {
    setDvar(hashcat(@ "hash_1f77ee2c5138ab84", "<dev string:xaf0>" + params[0]), 1);
  }
}

function private function_2f45c0eebdbed1b0() {
  var_4f59973c28f149d6 = [[level.var_690cc31a674a33ec.var_2ca79148edf22998]]("<dev string:x13a>", undefined, level.players[0].origin);

  if(isDefined(var_4f59973c28f149d6)) {
    [[level.var_690cc31a674a33ec.var_6af90d5c7779f340]](var_4f59973c28f149d6);
  }
}

function private function_a0675433a861e3ba(params) {
  var_4f59973c28f149d6 = [[level.var_690cc31a674a33ec.var_2ca79148edf22998]](params[0], params[1], level.players[0].origin);

  if(isDefined(var_4f59973c28f149d6)) {
    [[level.var_690cc31a674a33ec.var_6af90d5c7779f340]](var_4f59973c28f149d6);
  }
}

function private function_71735fce19e55b71(type, var_ad803af3edf36ba3, var_6588686ceaa3d5ec) {
  if(!isDefined(var_ad803af3edf36ba3)) {
    var_ad803af3edf36ba3 = 0;
  }

  while(true) {
    foreach(region, instancetypes in level.var_e607236b193eb0c1.activityinstances[type]) {
      if(isDefined(var_6588686ceaa3d5ec) && int(var_6588686ceaa3d5ec) != region) {
        continue;
      }

      foreach(var_dc972141621143fd, instances in instancetypes) {
        foreach(var_4312b79c960726b6, instance in instances) {
          var_c233e7a3293d7096 = undefined;

          if(isDefined(level.var_e607236b193eb0c1.var_559750d3b21f479f[type][region]) && isDefined(level.var_e607236b193eb0c1.var_559750d3b21f479f[type][region][var_dc972141621143fd][var_4312b79c960726b6])) {
            var_c233e7a3293d7096 = level.var_e607236b193eb0c1.var_559750d3b21f479f[type][region][var_dc972141621143fd][var_4312b79c960726b6];
          }

          if(var_ad803af3edf36ba3 && !isDefined(var_c233e7a3293d7096)) {
            continue;
          }

          function_8591e9306ac8a72c(instance, var_c233e7a3293d7096);
        }
      }
    }

    wait level.var_690cc31a674a33ec.var_825f02e39787eaa0;
  }
}

function private function_3f2e41ac25210d6a() {
  while(true) {
    var_3b110dcbbe67acfa = getdvarfloat(@ "hash_5b0a751f4964d0a0", 1);
    duration = int(ceil(level.var_690cc31a674a33ec.var_825f02e39787eaa0 / level.framedurationseconds));
    screenx = getdvarfloat(@ "hash_49e0b355f90380cf", 800);
    screeny = getdvarfloat(@ "hash_49e0b255f9037e9c", 200);
    var_99d3a70c141c90bd = 40 * var_3b110dcbbe67acfa;
    var_e2dcb71e1ab6584 = 35 * var_3b110dcbbe67acfa;
    color = (1, 1, 1);
    scale = 3 * var_3b110dcbbe67acfa;
    var_69c6d2ac15de93f3 = 2 * var_3b110dcbbe67acfa;
    printtoscreen2d(screenx, screeny, "<dev string:xaf3>", color, scale, duration);
    screeny += var_99d3a70c141c90bd;
    var_c2dc8b4f433a8983 = 0;

    foreach(activityinstances in level.var_e607236b193eb0c1.activityinstances) {
      foreach(var_90dd7087ae9e16ad in activityinstances) {
        if(var_90dd7087ae9e16ad.size > 0) {
          var_c2dc8b4f433a8983++;
        }
      }
    }

    printtoscreen2d(screenx, screeny, "<dev string:xb0f>" + var_c2dc8b4f433a8983, color, scale, duration);
    screeny += var_99d3a70c141c90bd;
    var_d82c3e249ef26050 = level.var_e607236b193eb0c1.activityinstances["<dev string:x15c>"].size;
    var_8076e13d36c9df7e = level.var_e607236b193eb0c1.activityinstances["<dev string:xf1>"].size;
    var_9562e645b698873 = level.var_e607236b193eb0c1.activityinstances["<dev string:x115>"].size;
    objectivecount = level.var_e607236b193eb0c1.activityinstances["<dev string:x13a>"].size;
    var_6982b637ab8393d2 = level.var_e607236b193eb0c1.activityinstances["<dev string:x17c>"].size;
    var_3e3c3dccc105e02a = level.var_e607236b193eb0c1.activityinstances["<dev string:x19b>"].size;
    types = [];
    instances = [];
    regions = region_difficulty_manager::function_4f8f6054ecabf2dc();
    var_d3bb36ae177d0ea8 = namespace_f072bc6489450c19::function_13745445d5f57d2a();

    foreach(class in var_d3bb36ae177d0ea8) {
      types[class] = [];
      instances[class] = 0;

      foreach(region in regions) {
        var_da8ab8eec6dcaddf = level.var_e607236b193eb0c1.activityinstances[class][region.index];

        if(!isDefined(var_da8ab8eec6dcaddf)) {
          continue;
        }

        foreach(activitytype, activityinstances in var_da8ab8eec6dcaddf) {
          types[class][activitytype] = 1;
          instances[class] += activityinstances.size;
        }
      }
    }

    text = "<dev string:xb1f>" + types["<dev string:x15c>"].size + "<dev string:xaad>";
    text += "<dev string:xb2e>" + types["<dev string:xf1>"].size + "<dev string:xaad>";
    text += "<dev string:xb39>" + types["<dev string:x115>"].size + "<dev string:xaad>";
    text += "<dev string:xb44>" + types["<dev string:x13a>"].size + "<dev string:xaad>";
    text += "<dev string:xb50>" + types["<dev string:x17c>"].size + "<dev string:xaad>";
    text += "<dev string:xb5a>" + types["<dev string:x19b>"].size + "<dev string:xaad>";
    printtoscreen2d(screenx, screeny, text, color, scale, duration);
    screeny += var_99d3a70c141c90bd;
    text = "<dev string:xb62>" + instances["<dev string:x15c>"] + "<dev string:xaad>";
    text += "<dev string:xb2e>" + instances["<dev string:xf1>"] + "<dev string:xaad>";
    text += "<dev string:xb39>" + instances["<dev string:x115>"] + "<dev string:xaad>";
    text += "<dev string:xb44>" + instances["<dev string:x13a>"] + "<dev string:xaad>";
    text += "<dev string:xb50>" + instances["<dev string:x17c>"] + "<dev string:xaad>";
    text += "<dev string:xb5a>" + instances["<dev string:x19b>"] + "<dev string:xaad>";
    printtoscreen2d(screenx, screeny, text, color, scale, duration);
    screeny += var_99d3a70c141c90bd;
    difficulties = ["<dev string:xb75>", "<dev string:xb85>", "<dev string:xb97>", "<dev string:xba7>", "<dev string:xbbd>", "<dev string:xbc9>"];
    var_c01e20158626cb33 = [];

    foreach(class in var_d3bb36ae177d0ea8) {
      var_ab639a14511123ca = [];

      foreach(difficulty in difficulties) {
        var_ab639a14511123ca[difficulty] = [[level.var_690cc31a674a33ec.var_951b233930b84b8b]](class, difficulty);
      }

      var_c01e20158626cb33[class] = var_ab639a14511123ca;
    }

    instances = [];
    var_52ad9fadcd05baa5 = [];

    foreach(class in var_d3bb36ae177d0ea8) {
      instances[class] = 0;
      var_52ad9fadcd05baa5[class] = [[level.var_690cc31a674a33ec.var_7616efc8d41fe063]](class);

      foreach(region in regions) {
        var_da8ab8eec6dcaddf = level.var_e607236b193eb0c1.var_559750d3b21f479f[class][region.index];

        if(!isDefined(var_da8ab8eec6dcaddf)) {
          continue;
        }

        foreach(activitytype, activityinstances in var_da8ab8eec6dcaddf) {
          instances[class] += activityinstances.size;
        }
      }
    }

    text = "<dev string:xbd5>" + instances["<dev string:x15c>"] + "<dev string:xbe6>" + var_52ad9fadcd05baa5["<dev string:x15c>"] + "<dev string:xaad>";
    text += "<dev string:xb2e>" + instances["<dev string:xf1>"] + "<dev string:xbe6>" + var_52ad9fadcd05baa5["<dev string:xf1>"] + "<dev string:xaad>";
    text += "<dev string:xbec>" + instances["<dev string:x115>"] + "<dev string:xbe6>" + var_52ad9fadcd05baa5["<dev string:x115>"] + "<dev string:xaad>";
    printtoscreen2d(screenx, screeny, text, color, scale, duration);
    screeny += var_99d3a70c141c90bd;
    text = "<dev string:xb44>" + instances["<dev string:x13a>"] + "<dev string:xbe6>" + var_52ad9fadcd05baa5["<dev string:x13a>"] + "<dev string:xaad>";
    text += "<dev string:xb50>" + instances["<dev string:x17c>"] + "<dev string:xbe6>" + var_52ad9fadcd05baa5["<dev string:x17c>"] + "<dev string:xaad>";
    text += "<dev string:xb5a>" + instances["<dev string:x19b>"] + "<dev string:xbe6>" + var_52ad9fadcd05baa5["<dev string:x19b>"] + "<dev string:xaad>";
    printtoscreen2d(screenx, screeny, text, color, scale, duration);
    screeny += var_99d3a70c141c90bd;
    text = "<dev string:xbfa>";
    printtoscreen2d(screenx, screeny, text, color, scale, duration);
    screeny += var_99d3a70c141c90bd;

    foreach(class in var_d3bb36ae177d0ea8) {
      text = "<dev string:xc0e>" + class + "<dev string:xc13>";
      printtoscreen2d(screenx, screeny, text, color, var_69c6d2ac15de93f3, duration);
      var_ab639a14511123ca = var_c01e20158626cb33[class];
      var_dec3a4bbc2d6d78c = [];
      var_dec3a4bbc2d6d78c["<dev string:xb75>"] = 0;
      var_dec3a4bbc2d6d78c["<dev string:xb85>"] = 0;
      var_dec3a4bbc2d6d78c["<dev string:xb97>"] = 0;
      var_dec3a4bbc2d6d78c["<dev string:xba7>"] = 0;
      var_dec3a4bbc2d6d78c["<dev string:xbbd>"] = 0;
      var_dec3a4bbc2d6d78c["<dev string:xbc9>"] = 0;

      foreach(region in regions) {
        regiondifficulty = region_difficulty_manager::function_d2213de17e7b3faf(region);

        if(!isDefined(var_dec3a4bbc2d6d78c[regiondifficulty])) {
          continue;
        }

        var_da8ab8eec6dcaddf = level.var_e607236b193eb0c1.var_559750d3b21f479f[class][region.index];

        foreach(activityinstances in var_da8ab8eec6dcaddf) {
          var_dec3a4bbc2d6d78c[regiondifficulty] += activityinstances.size;
        }
      }

      text = "<dev string:xc15>" + var_dec3a4bbc2d6d78c["<dev string:xb75>"] + "<dev string:xc1c>" + var_ab639a14511123ca["<dev string:xb75>"] + "<dev string:xc22>";
      text += "<dev string:xc26>" + var_dec3a4bbc2d6d78c["<dev string:xb85>"] + "<dev string:xc1c>" + var_ab639a14511123ca["<dev string:xb85>"] + "<dev string:xc22>";
      text += "<dev string:xc2e>" + var_dec3a4bbc2d6d78c["<dev string:xb97>"] + "<dev string:xc1c>" + var_ab639a14511123ca["<dev string:xb97>"] + "<dev string:xc22>";
      text += "<dev string:xc36>" + var_dec3a4bbc2d6d78c["<dev string:xba7>"] + "<dev string:xc1c>" + var_ab639a14511123ca["<dev string:xba7>"] + "<dev string:xc3b>";
      text += "<dev string:xc3e>" + var_dec3a4bbc2d6d78c["<dev string:xbbd>"] + "<dev string:xc1c>" + var_ab639a14511123ca["<dev string:xbbd>"] + "<dev string:xc3b>";
      text += "<dev string:xc3e>" + var_dec3a4bbc2d6d78c["<dev string:xbc9>"] + "<dev string:xc1c>" + var_ab639a14511123ca["<dev string:xbc9>"] + "<dev string:xc3b>";
      printtoscreen2d(screenx + 500, screeny, text, color, var_69c6d2ac15de93f3, duration);
      screeny += var_e2dcb71e1ab6584;
    }

    screeny += var_99d3a70c141c90bd / 2;
    printtoscreen2d(screenx, screeny, "<dev string:xc49>", color, scale, duration);
    screeny += var_99d3a70c141c90bd;

    foreach(region in regions) {
      var_fbc3706d929f5c30 = [];
      var_47056bb63a402f7d = [];

      foreach(class in var_d3bb36ae177d0ea8) {
        var_fbc3706d929f5c30[class] = 0;
        var_da8ab8eec6dcaddf = level.var_e607236b193eb0c1.var_559750d3b21f479f[class][region.index];

        if(!isDefined(var_da8ab8eec6dcaddf)) {
          continue;
        }

        foreach(activitytype, activityinstances in var_da8ab8eec6dcaddf) {
          var_fbc3706d929f5c30[class] += activityinstances.size;
        }

        var_47056bb63a402f7d[class] = [[level.var_690cc31a674a33ec.var_82fb757e69918800]](class, region.index);
      }

      text = "<dev string:xc0e>" + region.index;
      printtoscreen2d(screenx, screeny, text, color, var_69c6d2ac15de93f3, duration);
      text = "<dev string:xc57>" + var_fbc3706d929f5c30["<dev string:x15c>"] + "<dev string:xc1c>" + var_47056bb63a402f7d["<dev string:x15c>"] + "<dev string:xaad>";
      text += "<dev string:xb2e>" + var_fbc3706d929f5c30["<dev string:xf1>"] + "<dev string:xc1c>" + var_47056bb63a402f7d["<dev string:xf1>"] + "<dev string:xaad>";
      text += "<dev string:xb39>" + var_fbc3706d929f5c30["<dev string:x115>"] + "<dev string:xc1c>" + var_47056bb63a402f7d["<dev string:x115>"] + "<dev string:xaad>";
      printtoscreen2d(screenx + 500, screeny, text, color, var_69c6d2ac15de93f3, duration);
      text = "<dev string:xb44>" + var_fbc3706d929f5c30["<dev string:x13a>"] + "<dev string:xc1c>" + var_47056bb63a402f7d["<dev string:x13a>"] + "<dev string:xaad>";
      text += "<dev string:xb50>" + var_fbc3706d929f5c30["<dev string:x17c>"] + "<dev string:xc1c>" + var_47056bb63a402f7d["<dev string:x17c>"] + "<dev string:xaad>";
      text += "<dev string:xb5a>" + var_fbc3706d929f5c30["<dev string:x19b>"] + "<dev string:xc1c>" + var_47056bb63a402f7d["<dev string:x19b>"] + "<dev string:xaad>";
      printtoscreen2d(screenx + 1400, screeny, text, color, var_69c6d2ac15de93f3, duration);
      screeny += var_e2dcb71e1ab6584;
    }

    printtoscreen2d(screenx, screeny, "<dev string:xc5f>", color, scale, duration);
    screeny += var_99d3a70c141c90bd;
    instances = [];

    foreach(class in var_d3bb36ae177d0ea8) {
      foreach(region in regions) {
        var_da8ab8eec6dcaddf = level.var_e607236b193eb0c1.activityinstances[class][region.index];

        if(!isDefined(var_da8ab8eec6dcaddf)) {
          continue;
        }

        regiondifficulty = region_difficulty_manager::function_d2213de17e7b3faf(region);

        foreach(activitytype, activityinstances in var_da8ab8eec6dcaddf) {
          if(!isDefined(instances[activitytype])) {
            instances[activitytype] = [];
          }

          if(!instances[activitytype][regiondifficulty]) {
            firstkey = getfirstarraykey(activityinstances);
            activityinstance = activityinstances[firstkey];
            var_ba149d56564d95a2 = {
              #total: 0, #running: 0
            };
            var_818ba7046423598a = 0;

            switch (regiondifficulty) {
              case #"hash_7bb2cd766703d463":
                var_818ba7046423598a = activityinstance.var_622af9ed9146813f.var_82f0a81c6ed90196 ?? 0;
                break;
              case #"hash_af83e47edfa8900a":
                var_818ba7046423598a = activityinstance.var_622af9ed9146813f.var_a45684d4dd42dab7 ?? 0;
                break;
              case #"hash_5343b465e56ec9a4":
                var_818ba7046423598a = activityinstance.var_622af9ed9146813f.var_4ea88511f05a95a9 ?? 0;
                break;
              case #"hash_651f76c0ad6741ec":
                var_818ba7046423598a = activityinstance.var_622af9ed9146813f.var_19e7fc6c8d9b1706 ?? 0;
                break;
              case #"hash_c0250ffc2e87f2ff":
              case #"hash_c02510fc2e87f492":
                var_818ba7046423598a = 0;
                break;
              default:
                var_818ba7046423598a = 2147483647;
                break;
            }

            var_ba149d56564d95a2.var_d4c60267ea599353 = var_818ba7046423598a;
            var_ba149d56564d95a2.var_88c1322ea53298af = activityinstance.var_622af9ed9146813f.var_a378375361078de8 ?? 0;
            instances[activitytype][regiondifficulty] = var_ba149d56564d95a2;
          } else {
            var_ba149d56564d95a2 = instances[activitytype][regiondifficulty];
          }

          var_ba149d56564d95a2.total += activityinstances.size;
          var_ba149d56564d95a2.running += level.var_e607236b193eb0c1.var_559750d3b21f479f[class][region.index][activitytype].size ?? 0;
        }
      }
    }

    var_9cedca44aef6645 = [];
    var_9cedca44aef6645["<dev string:xb75>"] = "<dev string:xc8e>";
    var_9cedca44aef6645["<dev string:xb85>"] = "<dev string:xc94>";
    var_9cedca44aef6645["<dev string:xb97>"] = "<dev string:xc9b>";
    var_9cedca44aef6645["<dev string:xba7>"] = "<dev string:xca2>";
    var_9cedca44aef6645["<dev string:xbbd>"] = "<dev string:xca6>";
    var_9cedca44aef6645["<dev string:xbc9>"] = "<dev string:xca6>";

    foreach(activitytype, var_1b5090cce2037d34 in instances) {
      text = "<dev string:xc0e>" + activitytype + "<dev string:xc13>";
      printtoscreen2d(screenx, screeny, text, color, var_69c6d2ac15de93f3, duration);
      text = "<dev string:xcb0>";
      total = 0;
      var_31a31bbf90f5725f = 0;
      var_2590475dcdac2c9b = 0;

      foreach(regionname, var_167af8b29b3a7bc9 in var_9cedca44aef6645) {
        var_d73ae191c6805616 = var_1b5090cce2037d34[regionname];

        if(var_d73ae191c6805616) {
          text += var_167af8b29b3a7bc9 + "<dev string:xcb1>" + var_d73ae191c6805616.running + "<dev string:x844>" + var_d73ae191c6805616.var_d4c60267ea599353 + "<dev string:x844>" + var_d73ae191c6805616.total + "<dev string:xcb3>";
          total += var_d73ae191c6805616.total;
          var_31a31bbf90f5725f += var_d73ae191c6805616.running;
          var_2590475dcdac2c9b = var_d73ae191c6805616.var_88c1322ea53298af;
        }
      }

      text = "<dev string:xc57>" + var_31a31bbf90f5725f + "<dev string:x844>" + var_2590475dcdac2c9b + "<dev string:x844>" + total + "<dev string:xcb3>" + text;
      printtoscreen2d(screenx + 500, screeny, text, color, var_69c6d2ac15de93f3, duration);
      screeny += var_e2dcb71e1ab6584;
    }

    wait level.var_690cc31a674a33ec.var_825f02e39787eaa0;
  }
}

function private function_63075ff0b2066eb4(params) {
  function_71735fce19e55b71(params[0]);
}

function private function_1b08a546cf429908(params) {
  function_71735fce19e55b71(params[0], 1);
}

function private function_6c0010c8e3821d1e(params) {
  function_71735fce19e55b71(params[0], undefined, params[1]);
}

function private function_3429c06a250b6d6b(name) {
  if(devgui::function_d6e3d253db54504f(name)) {
    devgui::toggle_thread(name, undefined, undefined);
  }
}

function private function_aedcafb074f241b6() {
  function_3429c06a250b6d6b("<dev string:xcb6>");
  function_3429c06a250b6d6b("<dev string:xcbf>");
  function_3429c06a250b6d6b("<dev string:xcd0>");
}

function private function_bde1de5cb3a34b5(params) {
  level notify(#"hash_216af15c068f5116");
  level endon(#"hash_216af15c068f5116");
  var_a98d07f7a054ff29 = params[0];
  activitytype = params[1];

  if(params[2]) {
    var_6588686ceaa3d5ec = int(params[2]);
  }

  var_d7d0ed0249be9f01 = var_a98d07f7a054ff29 + "<dev string:xaf0>" + activitytype + "<dev string:xaf0>" + (var_6588686ceaa3d5ec ?? "<dev string:xce0>");

  if(level.var_690cc31a674a33ec.var_e792ba8e70c5dcc9 == var_d7d0ed0249be9f01) {
    level.var_690cc31a674a33ec.var_e792ba8e70c5dcc9 = undefined;
    return;
  }

  level.var_690cc31a674a33ec.var_e792ba8e70c5dcc9 = var_d7d0ed0249be9f01;
  regions = region_difficulty_manager::function_4f8f6054ecabf2dc();

  while(true) {
    foreach(region in regions) {
      if(isDefined(var_6588686ceaa3d5ec) && var_6588686ceaa3d5ec != region.index) {
        continue;
      }

      if(!isDefined(level.var_e607236b193eb0c1.activityinstances[var_a98d07f7a054ff29][region.index])) {
        continue;
      }

      instances = level.var_e607236b193eb0c1.activityinstances[var_a98d07f7a054ff29][region.index][activitytype];

      if(!isDefined(instances)) {
        continue;
      }

      foreach(var_4312b79c960726b6, instance in instances) {
        var_c233e7a3293d7096 = undefined;

        if(isDefined(level.var_e607236b193eb0c1.var_559750d3b21f479f[var_a98d07f7a054ff29][region.index]) && isDefined(level.var_e607236b193eb0c1.var_559750d3b21f479f[var_a98d07f7a054ff29][region.index][activitytype][var_4312b79c960726b6])) {
          var_c233e7a3293d7096 = level.var_e607236b193eb0c1.var_559750d3b21f479f[var_a98d07f7a054ff29][region.index][activitytype][var_4312b79c960726b6];
        }

        function_8591e9306ac8a72c(instance, var_c233e7a3293d7096);
      }
    }

    wait level.var_690cc31a674a33ec.var_825f02e39787eaa0;
  }
}

function private function_c1c06df13d9a6bb3(params) {
  level thread function_bde1de5cb3a34b5(params);
}

function private function_aa9c07c628fc74f4() {
  devgui::function_3f8a26ec96988e80("<dev string:xce4>", @ "hash_6a0e07eedeb242f8");
}

function private function_d58694003c170a7() {
  devgui::function_3f8a26ec96988e80("<dev string:xcff>", @ "hash_7ac6de63251d9ee7");
}

function private function_39722b523a96331b(params) {
  devgui::function_3f8a26ec96988e80("<dev string:xd21>", @ "hash_2d8c42c7641d527");
}

function private function_1bf7638121fec089(params) {
  devgui::function_3f8a26ec96988e80("<dev string:xd4a>", @ "hash_733e510cb68e45a1");
}

function private function_ff133320403c660e(var_657a3abce2509b48) {
  reason = undefined;

  do {
    var_a98d07f7a054ff29 = var_657a3abce2509b48.class;
    activitytype = var_657a3abce2509b48.type;
    var_e84f1e412814518f = var_657a3abce2509b48.region;
    var_e9ae32332b932ccd = level.var_e607236b193eb0c1.var_c766f06b2812bf7a;
    var_c58c06ca3f4db348 = {
      #activitycategory: var_a98d07f7a054ff29, #region: var_e84f1e412814518f
    };
    result = conditional_container::function_fc04dbbd557e99c1(var_e9ae32332b932ccd, var_c58c06ca3f4db348);

    if(!result.var_2060d7fd72693be3) {
      reason = result.var_59e679186bcfdb0f;
      break;
    }

    var_93dfdf8e6abcde58 = level.var_e607236b193eb0c1.var_d6a1cfbd96259eca;
    var_cce758510a6ac8d3 = {
      #activitycategory: var_a98d07f7a054ff29, #region: var_e84f1e412814518f, #activitytype: activitytype
    };
    result = conditional_container::function_fc04dbbd557e99c1(var_93dfdf8e6abcde58, var_cce758510a6ac8d3);

    if(!result.var_2060d7fd72693be3) {
      reason = result.var_59e679186bcfdb0f;
      break;
    }

    var_cfeca12531a2f64e = level.var_e607236b193eb0c1.var_f1f909264aebf6e3;
    result = conditional_container::function_fc04dbbd557e99c1(var_cfeca12531a2f64e, var_657a3abce2509b48);

    if(!result.var_2060d7fd72693be3) {
      reason = result.var_59e679186bcfdb0f;
      break;
    }
  }
  while(false);

  return {
    #reason: reason, #result: !isDefined(reason)
  };
}

# /