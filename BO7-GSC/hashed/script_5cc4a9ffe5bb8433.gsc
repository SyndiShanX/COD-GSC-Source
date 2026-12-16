/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5cc4a9ffe5bb8433.gsc
**********************************************/

#using scripts\common\devgui;

#namespace namespace_29caf8aabe5dc574;

function function_33034e8d7d0b1fef() {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::add_devgui_command("<dev string:x44>", "<dev string:x50>");
  devgui::add_devgui_command("<dev string:x64>", "<dev string:x6f>");
  devgui::add_devgui_command("<dev string:x83>", "<dev string:x99>");
  devgui::add_devgui_command("<dev string:xad>", "<dev string:xc2>");
  devgui::add_devgui_command("<dev string:xe0>", "<dev string:xeb>");
  devgui::function_77df7fe7dd273e10();
  level thread function_17cb1d4aa27675ff();
}

function function_17cb1d4aa27675ff() {
  level endon(#"game_ended");
  var_f646066634df681c = (0.43, 0.63, 0.84);
  var_fc1daa11e95ee14 = [];
  var_fc1daa11e95ee14["<dev string:xf9>"] = (0.71, 0.43, 0.83);
  var_fc1daa11e95ee14["<dev string:x102>"] = (0.81, 0.63, 0.25);
  var_fc1daa11e95ee14["<dev string:x10b>"] = (1, 1, 1);
  setdvarifuninitialized(@ "hash_f146b9c2cd2cb32d", "<dev string:x117>");

  while(true) {
    var_3b73b9804bfbfff2 = getdvarint(@ "hash_7b45fac23ee0616e", 0);
    var_f96be6c8a5cbb664 = getDvar(@ "hash_f146b9c2cd2cb32d");

    if(var_3b73b9804bfbfff2 > 0) {
      posx = getdvarint(@ "hash_766610262af4d734", 2050);
      posy = getdvarint(@ "hash_766611262af4d967", 50);
      linespacing = 20;
      scale = 1.4;
      var_4d44f1616544beba = 0.8;
      printtoscreen2d(posx, posy, "<dev string:x11c>", var_f646066634df681c, scale);
      posy += linespacing;
      printtoscreen2d(posx, posy, "<dev string:x134>", var_f646066634df681c, scale);
      posy += linespacing;
      var_ebc7a908c778aece = function_7bcc0dcd4d7ee24f();

      foreach(resourcetype, count in level.var_b447b86d9f2c6586.var_4d31ff9ee6ed3974) {
        var_9ba55644dfb96131 = level.var_b447b86d9f2c6586.var_134b19f98368bff0[resourcetype];
        text = resourcetype + "<dev string:x144>" + count + "<dev string:x14c>" + var_9ba55644dfb96131;

        if(resourcetype == "<dev string:x10b>") {
          var_ebc7a908c778aece = function_7bcc0dcd4d7ee24f();
          text += "<dev string:x154>" + var_ebc7a908c778aece;
        } else if(resourcetype == "<dev string:x102>") {
          text += "<dev string:x154>" + level.maxvehiclecount - level.vehiclecount;
        }

        if(count >= var_9ba55644dfb96131 * var_4d44f1616544beba) {
          printtoscreen2d(posx, posy, text, (1, 0, 0), scale);
        } else {
          printtoscreen2d(posx, posy, text, var_fc1daa11e95ee14[resourcetype], scale);
        }

        posy += linespacing;
      }

      printtoscreen2d(posx, posy, "<dev string:x15b>", var_f646066634df681c, scale);
      posy += linespacing;
      var_2c8295f0b1c8c4f9 = [];

      foreach(activityinstance in level.activities.instances) {
        if(isDefined(activityinstance.var_41964d9110b1cf5)) {
          foreach(resourcetype, resources in activityinstance.var_41964d9110b1cf5) {
            if(resourcetype == "<dev string:x10b>") {
              continue;
            }

            if(!isDefined(var_2c8295f0b1c8c4f9[resourcetype])) {
              var_2c8295f0b1c8c4f9[resourcetype] = 0;
            }

            var_2c8295f0b1c8c4f9[resourcetype] += resources.size;
          }
        }
      }

      foreach(resourcetype, count in var_2c8295f0b1c8c4f9) {
        var_9ba55644dfb96131 = level.var_b447b86d9f2c6586.var_134b19f98368bff0[resourcetype];
        text = resourcetype + "<dev string:x16f>" + count + "<dev string:x14c>" + var_9ba55644dfb96131;

        if(count >= var_9ba55644dfb96131 * var_4d44f1616544beba) {
          printtoscreen2d(posx, posy, text, (1, 0, 0), scale);
        } else {
          printtoscreen2d(posx, posy, text, var_fc1daa11e95ee14[resourcetype], scale);
        }

        posy += linespacing;
      }

      if(isDefined(level.var_b447b86d9f2c6586.counts["<dev string:x177>"])) {
        printtoscreen2d(posx, posy, "<dev string:x17f>", var_f646066634df681c, scale);
      }

      posy += linespacing;

      foreach(resourcetype, count in level.var_b447b86d9f2c6586.counts["<dev string:x177>"]) {
        if(count == 0) {
          continue;
        }

        text = resourcetype + "<dev string:x16f>" + count;
        printtoscreen2d(posx, posy, text, var_fc1daa11e95ee14[resourcetype], scale);
        posy += linespacing;
      }

      if(istrue(level.var_b447b86d9f2c6586.var_3d97375b4a8008e8)) {
        printtoscreen2d(posx, posy, "<dev string:x192>", (0.8, 0.8, 0), scale);
        posy += linespacing;

        foreach(resourcetype, activities in level.var_b447b86d9f2c6586.var_586b30d2c3c0f071) {
          if(resourcetype == "<dev string:x10b>") {
            continue;
          }

          text = resourcetype;
          printtoscreen2d(posx, posy, text, var_fc1daa11e95ee14[resourcetype], scale);
          posy += linespacing;

          foreach(var_416ff904fb92f911, resources in activities) {
            if(resources.size == 0) {
              continue;
            }

            text = var_416ff904fb92f911 + "<dev string:x1a1>" + resources.size;
            printtoscreen2d(posx, posy, text, (1, 1, 1), scale);
            posy += linespacing;
          }
        }
      }

      if(var_3b73b9804bfbfff2 == 2) {
        printtoscreen2d(posx, posy, "<dev string:x1a4>", var_f646066634df681c, scale);
        posy += linespacing;

        foreach(activityinstance in level.activities.instances) {
          if(isDefined(activityinstance.var_41964d9110b1cf5)) {
            if(var_f96be6c8a5cbb664 != "<dev string:x117>" && var_f96be6c8a5cbb664 != activityinstance.type) {
              continue;
            }

            text = activityinstance.varianttag;
            printtoscreen2d(posx, posy, text, (1, 1, 1), scale);
            posy += linespacing;

            foreach(resourcetype, resources in activityinstance.var_41964d9110b1cf5) {
              if(resources.size == 0) {
                continue;
              }

              color = var_fc1daa11e95ee14[resourcetype];

              if(resources.size > activityinstance.var_d3254054df6fc17a[resourcetype]) {
                color = (1, 0, 0);
              }

              text = resourcetype + "<dev string:x1c8>" + resources.size + "<dev string:x1ca>" + activityinstance.var_d3254054df6fc17a[resourcetype];
              printtoscreen2d(posx, posy, text, color, scale);
              posy += linespacing;
            }
          }
        }
      }

      printtoscreen2d(posx, posy, "<dev string:x1ce>", var_f646066634df681c, scale);
      posy += linespacing;

      foreach(var_d45d5efc00227a42, var_4f50669f7df58997 in level.var_b447b86d9f2c6586.counts) {
        text = var_d45d5efc00227a42;
        printtoscreen2d(posx, posy, text, (1, 1, 1), scale);
        posy += linespacing;

        foreach(resourcetype, count in var_4f50669f7df58997) {
          if(count == 0) {
            continue;
          }

          text = resourcetype + "<dev string:x144>" + count;
          printtoscreen2d(posx, posy, text, var_fc1daa11e95ee14[resourcetype], scale);
          posy += linespacing;
        }
      }
    }

    waitframe();
  }
}

# /