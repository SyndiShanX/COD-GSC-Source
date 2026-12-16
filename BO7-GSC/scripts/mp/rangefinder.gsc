/**************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\rangefinder.gsc
**************************************/

#namespace rangefinder;

function runmprangefinder() {
  precachemodel("mw_scale_soldier");
  precachemodel("mw_test_soldier");
  precachemodel("mw_dist_soldier");
  wait 5;

  while(true) {
    if(getdvarint(@ "scr_rangefinder", 0) == 1) {
      node = createcamnode();
      thread addmodeltoplayer(node);

      while(getdvarint(@ "scr_rangefinder", 0) == 1) {
        wait 0.01;
      }

      node delete();
      level notify(#"hash_e07aeb94dfeb1888");
    }

    wait 0.01;
  }
}

function createcamnode() {
  cam = spawn("script_origin", level.players[0].origin);
  cam.targetname = "createCamNode";
  cam thread monitorplacement();
  cam thread managelink();
  return cam;
}

function monitorplacement() {
  level endon(#"game_ended");
  level endon(#"hash_e07aeb94dfeb1888");
  self.placementmode = "player";

  while(true) {
    if(getdvarint(@ "scr_rangefinder", 0) == 1) {
      if(level.players[0] useButtonPressed()) {
        self.placementmode = self.placementmode == "player" ? "stationary" : "player";
        level.players[0] notify(#"hash_2a34035bc5bc7854");

        while(level.players[0] useButtonPressed()) {
          waitframe();
        }
      }
    }

    wait 0.01;
  }
}

function managelink() {
  level endon(#"game_ended");
  level endon(#"hash_e07aeb94dfeb1888");
  thread softlink();

  while(true) {
    level.players[0] waittill(#"hash_2a34035bc5bc7854");

    if(self.placementmode == "player") {
      iprintlnbold("LINKED MODE");
      thread softlink();
    } else {
      iprintlnbold("STATIONARY MODE");
    }

    wait 0.01;
  }
}

function softlink() {
  level.players[0] endon(#"hash_2a34035bc5bc7854");
  level endon(#"hash_e07aeb94dfeb1888");

  while(true) {
    self.angles = (0, 90 + level.players[0].angles[1], 0);
    offset = anglesToForward(level.players[0].angles) * 40;
    self.origin = level.players[0].origin - offset;
    wait 0.01;
  }
}

function addmodeltoplayer(node) {
  rangefinder = spawn("script_model", node.origin);
  rangefinder.angles = node.angles;
  rangefinder setModel("mw_dist_soldier");
  rangefinder linkTo(node);
  rangefinder thread watchrangefinderend();
}

function watchrangefinderend() {
  level waittill(#"hash_e07aeb94dfeb1888");
  self delete();
}