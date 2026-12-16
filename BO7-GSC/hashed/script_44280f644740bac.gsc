/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_44280f644740bac.gsc
*********************************************/

#using scripts\common\devgui;
#using scripts\common\utility;
#using scripts\mp\gamelogic;

#namespace namespace_ec33f26de741e14e;

function autoexec main() {
  thread commandwatcher(@ "hash_3a34d295ee2b537e");
}

function function_5a52677cbdd3e5e5(categoryname) {
  utility::registersharedfunc(getxhash(categoryname), #"hash_ed8804c722daecdb", &function_2edebc21eb304769);
  utility::registersharedfunc(getxhash(categoryname), #"hash_2a9f06e9d236cf89", &function_f07ceb2fdbb97f90);

  if(!isDefined(level.var_6ee9e53b11ece9ae)) {
    level.var_6ee9e53b11ece9ae = {};
  }

  if(!isDefined(level.var_6ee9e53b11ece9ae.categories)) {
    level.var_6ee9e53b11ece9ae.categories = [];
  }

  if(!isDefined(level.var_6ee9e53b11ece9ae.categories[categoryname])) {
    level.var_6ee9e53b11ece9ae.categories[categoryname] = {};
  }
}

function function_7fb3afaa98ee9eeb(categoryname) {
  return level.var_6ee9e53b11ece9ae.categories[categoryname];
}

function function_f07ceb2fdbb97f90(name, categoryname, function, help, devguipath, var_b054babccc6dec6) {
  if(!isDefined(var_c97c1fa76d5f85fe)) {
    var_c97c1fa76d5f85fe = "<dev string:x24>";
  }

  if(!isDefined(var_b054babccc6dec6)) {
    var_b054babccc6dec6 = [];
  }

  category = function_7fb3afaa98ee9eeb(categoryname);

  if(!isDefined(category.var_9be41309e0120f50)) {
    category.var_9be41309e0120f50 = [];
  }

  if(isDefined(category.var_9be41309e0120f50[name])) {
    var_4568c31ed9377ae5 = name + "<dev string:x25>" + function;
    var_b2ed34eca9719760 = name + "<dev string:x25>" + category.var_9be41309e0120f50[name].function;
    assertmsg("<dev string:x2e>" + var_4568c31ed9377ae5 + "<dev string:x58>" + var_b2ed34eca9719760);
    return;
  }

  category.var_9be41309e0120f50[name] = {
    #var_b054babccc6dec6: var_b054babccc6dec6, #help: help, #devguipath: devguipath, #function: function
  };
}

function function_67acbc0c7e614803(var_cfb6a50126bc4688, categoryname) {
  wait 0.5;
  devgui::function_9082edeb5db93280(var_cfb6a50126bc4688 + "<dev string:x5a>");
  category = function_7fb3afaa98ee9eeb(categoryname);

  foreach(name, var_b40e5b6b5e71529 in category.var_9be41309e0120f50) {
    var_f2c6f0b672077bf = getxhashsourcename(name);
    path = var_b40e5b6b5e71529.devguipath == "<dev string:x24>" ? "<dev string:x24>" : var_b40e5b6b5e71529.devguipath + "<dev string:x5e>";
    var_456fbe1bbdc26c8c = path + var_f2c6f0b672077bf;
    args = "<dev string:x24>";

    foreach(arg in var_b40e5b6b5e71529.var_b054babccc6dec6) {
      args = args + "<dev string:x60>" + arg;
    }

    devgui::add_devgui_command(var_456fbe1bbdc26c8c, "<dev string:x62>" + categoryname + "<dev string:x60>" + var_f2c6f0b672077bf + args);
  }

  devgui::function_77df7fe7dd273e10();
}

function private commandwatcher(dvarname) {
  level notify("<dev string:x6a>" + getxhashhexname(dvarname));
  level endon("<dev string:x6a>" + getxhashhexname(dvarname));
  setDvar(dvarname, "<dev string:x24>");

  while(true) {
    waitframe();
    dvarvalue = getDvar(dvarname);

    if(dvarvalue == "<dev string:x24>") {
      continue;
    }

    setDvar(dvarname, "<dev string:x24>");
    tokens = strtok(dvarvalue, "<dev string:x60>");

    if(!isDefined(tokens) || tokens.size < 1) {
      continue;
    }

    categoryname = tokens[0];
    level thread[[utility::getsharedfunc(categoryname, #"hash_ed8804c722daecdb")]](tokens);
  }
}

function private function_2edebc21eb304769(args) {
  if(args.size == 0) {
    return;
  }

  categoryname = args[0];
  category = function_7fb3afaa98ee9eeb(categoryname);
  var_57c4f542b1ad69cf = args[1];
  command = category.var_9be41309e0120f50[var_57c4f542b1ad69cf];

  if(!isDefined(command.function)) {
    assertmsg("<dev string:x7a>" + var_57c4f542b1ad69cf);
    return;
  }

  host = gamelogic_mp::gethostplayer();
  var_4f37d04daeecaefa = utility::array_slice(args, 2);
  [[command.function]](host, var_4f37d04daeecaefa);
}

# /