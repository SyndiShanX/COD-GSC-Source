/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_66acd24d3acec483.gsc
**********************************************/

#using script_4f9ce8d249a99f4a;
#using scripts\common\callbacks;
#using scripts\common\dev;
#using scripts\common\utility;
#using scripts\mp\class;
#using scripts\mp\hud_util;

#namespace specialty_specialist_builder;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
  level callback::add(#"player_death", &onplayerkilled);
  level callback::add(#"player_laststand", &function_def1e1d24ede9b70);
}

function registerspecialty(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_specialist_builder", &function_6ce37c33262c0eae, &function_eff5d9a49fdbc5cd, []);
  }

  dev::devcommandwatcher(@ "hash_279a2db0049e1d72", &handledevcommand);
}

function function_6ce37c33262c0eae() {
  bundle = self.var_9842326056fd7207;

  if(!self.var_7ea49a40becc89fa) {
    perks = function_3e278e7a9ecce24(bundle);
    self.var_7ea49a40becc89fa = {
      #data: {
        #var_c64cb336c5684398: bundle.var_e90ebd23d057171c ?? 1, #var_e8d560f997696ac8: bundle.var_732921653b971ed4 ?? 1
      }, #perklist: perks, #var_53a9df015124c8bd: []
    };
    return;
  }

  if(self.var_7ea49a40becc89fa.var_53a9df015124c8bd) {
    foreach(perk in self.var_7ea49a40becc89fa.var_53a9df015124c8bd) {
      if(!isDefined(self.perks[perk])) {
        utility::callsharedfunc(#"perk", #"giveperk", perk);
      }
    }

    function_173a7a25c20d9891();
  }
}

function function_eff5d9a49fdbc5cd() {
  if(!self.gettingloadout || !player::isreallyalive(self)) {
    self.var_7ea49a40becc89fa = undefined;
  }
}

function onplayerkilled(deathdata) {
  attacker = deathdata.attacker;
  victim = deathdata.victim;

  if(attacker.var_7ea49a40becc89fa && attacker.team != victim.team) {
    attacker function_b401f1a1f25b7e76();
  }
}

function function_def1e1d24ede9b70(deathdata) {
  victim = deathdata.victim;

  if(victim.var_7ea49a40becc89fa) {
    victim function_671a1823900da4ac();
  }
}

function function_b401f1a1f25b7e76() {
  var_b644ab9da0e5c508 = self.var_7ea49a40becc89fa.data.var_e8d560f997696ac8;
  var_86845ebede09cb7b = arrayrandomize(self.var_7ea49a40becc89fa.perklist);

  for(i = 0; i < var_b644ab9da0e5c508; i++) {
    foreach(perk in var_86845ebede09cb7b) {
      if(!isDefined(self.perks[perk])) {
        utility::callsharedfunc(#"perk", #"giveperk", perk);
        self.var_7ea49a40becc89fa.var_53a9df015124c8bd[self.var_7ea49a40becc89fa.var_53a9df015124c8bd.size] = perk;
        break;
      }
    }
  }

  function_173a7a25c20d9891();
}

function function_671a1823900da4ac() {
  var_d60ba701b361e4de = self.var_7ea49a40becc89fa.data.var_c64cb336c5684398;

  for(i = 0; i < var_d60ba701b361e4de; i++) {
    if(self.var_7ea49a40becc89fa.var_53a9df015124c8bd) {
      if(self.var_7ea49a40becc89fa.var_53a9df015124c8bd.size <= 0) {
        break;
      }

      index = self.var_7ea49a40becc89fa.var_53a9df015124c8bd.size - 1;
      perk = self.var_7ea49a40becc89fa.var_53a9df015124c8bd[index];

      if(isDefined(self.perks[perk])) {
        utility::callsharedfunc(#"perk", #"removeperk", perk);
      } else {
        i--;
      }

      self.var_7ea49a40becc89fa.var_53a9df015124c8bd = arrayremove(self.var_7ea49a40becc89fa.var_53a9df015124c8bd, perk);
    }
  }

  function_173a7a25c20d9891();
}

function function_e7cc211e3c0135a2() {
  if(self.var_7ea49a40becc89fa.perklist) {
    foreach(perk in self.var_7ea49a40becc89fa.perklist) {
      if(!isDefined(self.perks[perk])) {
        return false;
      }
    }

    return true;
  }

  return false;
}

function function_7eed7b79095b6514() {
  count = 0;

  if(self.var_7ea49a40becc89fa.perklist) {
    foreach(perk in self.var_7ea49a40becc89fa.perklist) {
      if(isDefined(self.perks[perk])) {
        count++;
      }
    }
  }

  return count;
}

function function_3e278e7a9ecce24(bundle) {
  var_5fa650e4e8e2bf23 = getscriptbundle(bundle.var_c96d2a33b5c05ce7);
  assert(var_5fa650e4e8e2bf23, "<dev string:x24>");
  assert(var_5fa650e4e8e2bf23.perk_list.size > 0, "<dev string:x76>");
  var_323eaba7a9c6e678 = [];

  foreach(entry in var_5fa650e4e8e2bf23.perk_list) {
    var_323eaba7a9c6e678[var_323eaba7a9c6e678.size] = entry.ref;
  }

  return var_323eaba7a9c6e678;
}

function function_173a7a25c20d9891() {
  if(self.var_ac16dedf8ba45d3a) {
    foreach(callback in self.var_ac16dedf8ba45d3a) {
      self[[callback]]();
    }
  }

}

function getloadoutperks() {
  var_d729a2def84cf0f6 = [];
  defaultperks = class::function_c8d9816a5c9f1f97(self);

  if(isDefined(self.loadoutperks)) {
    foreach(perk in self.loadoutperks) {
      if(isDefined(level.cacperks[perk]) && !arraycontains(defaultperks, perk) && !arraycontains(var_d729a2def84cf0f6, perk)) {
        var_d729a2def84cf0f6[var_d729a2def84cf0f6.size] = perk;
      }
    }
  }

  return var_d729a2def84cf0f6;
}

function function_b4b24a5b2ff54ceb() {
  return self.var_7ea49a40becc89fa.var_53a9df015124c8bd;
}

function private handledevcommand(command, args) {
  switch (command) {
    case #"hash_847fdb37e5b1b2a4":
      if(args && args.size > 0) {
        toggleon = args[0] != "<dev string:xdc>";
        player = function_9970128b45efc7ef(args[1]);

        if(toggleon) {
          if(!player.var_5be1a1edb84b223d) {
            player function_511733006a8aed03();
          }
        } else if(player.var_5be1a1edb84b223d) {
          player function_d944ddb66c174a0a();
        }
      }

      break;
    case #"hash_4086320cdb78dbf8":
      player = function_9970128b45efc7ef(args[0]);
      player function_b401f1a1f25b7e76();
      break;
    case #"hash_a50a5d1dfdd601aa":
      player = function_9970128b45efc7ef(args[0]);
      player function_671a1823900da4ac();
      break;
  }
}

function function_511733006a8aed03() {
  self notify(#"hash_6527384ea7df482");
  self endon(#"hash_6527384ea7df482");

  if(isDefined(self.var_5be1a1edb84b223d)) {
    function_d944ddb66c174a0a();
  }

  fontscale = 1;
  var_15504c86f2903d23 = "<dev string:xf4>";
  var_293c0aec3b4834e2 = "<dev string:xf4>";
  xoffset = 150;
  yoffset = 25;
  height = int(level.fontheight * fontscale);
  elem = newclienthudelem(self);
  elem.x = 0;
  elem.y = 0;
  elem.alpha = 1;
  elem.height = height;
  elem.width = 0;
  elem.foreground = 1;
  elem.children = [];
  elem.elemtype = "<dev string:xfc>";
  elem.fontscale = fontscale;
  elem setdevtext("<dev string:x104>");
  elem hud_util::setparent(level.uiparent);
  elem hud_util::setpoint(var_15504c86f2903d23, var_293c0aec3b4834e2, xoffset, yoffset);
  self.var_5be1a1edb84b223d = elem;

  if(!isDefined(self.var_ac16dedf8ba45d3a)) {
    self.var_ac16dedf8ba45d3a = [];
  }

  self.var_ac16dedf8ba45d3a[self.var_ac16dedf8ba45d3a.size] = &function_5fc04a255bbf8854;
  function_5fc04a255bbf8854();
}

function function_5fc04a255bbf8854() {
  self notify(#"hash_8eb08e00f3e60712");
  self endon(#"hash_8eb08e00f3e60712");

  if(!isDefined(self.perks["<dev string:x10b>"])) {
    var_dfe41a0691346150 = "<dev string:x128>" + "<dev string:x10b>";
  } else {
    loadoutperks = function_e121a332a6bf802a(getloadoutperks());
    var_af6bc38331c414d = function_e121a332a6bf802a(utility::callsharedfunc(#"perk", #"hash_497188f48811df36"));
    var_2cda638646e809f = function_b4b24a5b2ff54ceb();
    var_37b5a9b147808ce3 = function_7eed7b79095b6514();
    var_45603fe4faf99a32 = self.var_7ea49a40becc89fa.perklist.size ?? 1;
    var_4a62b0f6788ba18e = var_37b5a9b147808ce3 / var_45603fe4faf99a32;
    var_5505b188ddaf0024 = [{
      #header: "<dev string:x13d>" + var_37b5a9b147808ce3 + "<dev string:x153>" + var_45603fe4faf99a32 + "<dev string:x157>" + round(var_4a62b0f6788ba18e * 100, 0.1) + "<dev string:x15b>"}, {
      #perks: var_2cda638646e809f, #header: "<dev string:x15f>"}];

    if(loadoutperks && loadoutperks.size > 0) {
      data = {
        #perks: loadoutperks, #header: "<dev string:x180>"};
      var_5505b188ddaf0024[var_5505b188ddaf0024.size] = data;
    }

    if(var_af6bc38331c414d && var_af6bc38331c414d.size > 0) {
      data = {
        #perks: var_af6bc38331c414d, #header: "<dev string:x196>"};
      var_5505b188ddaf0024[var_5505b188ddaf0024.size] = data;
    }

    var_dfe41a0691346150 = "<dev string:x104>";

    foreach(var_40a298247177a08a in var_5505b188ddaf0024) {
      var_dfe41a0691346150 += "<dev string:x1a9>" + var_40a298247177a08a.header;

      if(var_40a298247177a08a.perks) {
        foreach(perk in var_40a298247177a08a.perks) {
          bundle = level.perkbundles[perk];
          var_40ec3351f5fb43f2 = !arraycompare(var_40a298247177a08a.perks, var_2cda638646e809f) && arraycontains(var_2cda638646e809f, perk);
          var_dfe41a0691346150 += (var_40ec3351f5fb43f2 ? "<dev string:x1ac>" : "<dev string:x1a9>") + (bundle.name ? debugtranslatestring(bundle.name) : "<dev string:x1ba>") + "<dev string:x1c4>" + perk + "<dev string:x1c8>";
          var_dfe41a0691346150 += "<dev string:x1cb>";
        }
      }

      var_dfe41a0691346150 += "<dev string:x1cb>";
    }
  }

  self.var_5be1a1edb84b223d setdevtext(var_dfe41a0691346150);
}

function function_e121a332a6bf802a(perkarr) {
  var_cebb6d333575f1ad = self.var_7ea49a40becc89fa.perklist;
  var_7251d275fa3749fe = [];

  if(perkarr && var_cebb6d333575f1ad) {
    foreach(perk in perkarr) {
      if(arraycontains(var_cebb6d333575f1ad, perk)) {
        var_7251d275fa3749fe[var_7251d275fa3749fe.size] = perk;
      }
    }
  }

  return var_7251d275fa3749fe;
}

function function_d944ddb66c174a0a() {
  if(!isDefined(self.var_5be1a1edb84b223d)) {
    return;
  }

  self.var_5be1a1edb84b223d destroy();
  self.var_5be1a1edb84b223d = undefined;
}

function function_9970128b45efc7ef(playername) {
  if(playername) {
    var_7237854e3be197ca = devgetplayerbyname(playername);

    if(isDefined(var_7237854e3be197ca)) {
      return var_7237854e3be197ca;
    }
  }

  foreach(player in level.players) {
    if(player && !isbot(player) && !player isplayerheadless()) {
      return player;
    }
  }
}

function devgetplayerbyname(playername) {
  playername = tolower(playername);

  foreach(player in level.players) {
    shortname = strtok(playername, "<dev string:x1cd>")[0];

    if(tolower(shortname) == playername) {
      return player;
    }
  }
}

# /