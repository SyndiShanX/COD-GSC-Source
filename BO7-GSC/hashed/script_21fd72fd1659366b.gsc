/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_21fd72fd1659366b.gsc
**********************************************/

#using scripts\autotests\autotests;

#namespace namespace_77a7a114795997f2;

function function_24e542264ef175e8(value) {
  if(isstring(value)) {
    return ("\"" + value + "\"");
  }

  return string(value);
}

function function_ac73b98313f5b4d8(args) {
  var_994304e061f95754 = "{";
  first = 1;

  foreach(key, value in args) {
    if(!first) {
      var_994304e061f95754 += ",";
    }

    var_994304e061f95754 += "\"" + key + "\":" + function_24e542264ef175e8(value);
    first = 0;
  }

  return var_994304e061f95754 + "}";
}

function function_fd47029ccb40f5eb(test_name, var_190f6556612bf653) {
  var_4451d12c68762a22 = "";
  start_time = gettime();
  timeout_ms = var_190f6556612bf653 * 1000;

  while(var_4451d12c68762a22 != test_name) {
    while(getdvarint(@ "hash_5f4c2159a38c9afb") == 2) {
      wait 0.1;

      if(gettime() - start_time >= timeout_ms) {
        setDvar(@ "hash_5f4c2159a38c9afb", 1);
        setDvar(@ "hash_2162d2e2be4e6b27", "");
        return 8;
      }
    }

    response = strtok(getDvar(@ "hash_2162d2e2be4e6b27"), "|");

    if(!response || response.size < 2) {
      setDvar(@ "hash_2162d2e2be4e6b27", "");
      setDvar(@ "hash_5f4c2159a38c9afb", 2);
      continue;
    }

    var_4451d12c68762a22 = response[0];
    var_9fea73236d497bc8 = response[1];

    if(var_4451d12c68762a22 != test_name) {
      setDvar(@ "hash_2162d2e2be4e6b27", "");
      setDvar(@ "hash_5f4c2159a38c9afb", 2);
    }
  }

  return var_9fea73236d497bc8;
}

function function_f2eb460ffa6ebfc3(test_name, var_a9e1f3a4e3c80a02, var_190f6556612bf653, file, line) {
  if(!getdvarint(@ "hash_545c71bca6539094")) {
    setDvar(@ "hash_5f4c2159a38c9afb", 1);
    setDvar(@ "hash_2162d2e2be4e6b27", "");
    var_9fea73236d497bc8 = 5;
  } else {
    setDvar(@ "hash_5f4c2159a38c9afb", 2);
    var_9fea73236d497bc8 = int(function_fd47029ccb40f5eb(test_name, var_190f6556612bf653));
  }

  if(var_a9e1f3a4e3c80a02 == 11) {
    autotests::function_e496a326e5d58a25(test_name, var_9fea73236d497bc8, var_9fea73236d497bc8, var_9fea73236d497bc8, file, line);
  } else {
    var_277844de1875131e = var_9fea73236d497bc8 == var_a9e1f3a4e3c80a02;
    autotests::function_fa8a8f2a8961ec0b(test_name, var_277844de1875131e, var_9fea73236d497bc8, var_a9e1f3a4e3c80a02, file, line);
  }

  setDvar(@ "hash_2162d2e2be4e6b27", "");
}

function function_7f8af51956e115(var_d8b0482c7d5e6a90, args, test_name, var_a9e1f3a4e3c80a02, var_190f6556612bf653, file, line) {
  var_ab7d7b2aab9ece40 = function_ac73b98313f5b4d8(args);
  msg = "event|run_intent|name|" + test_name + "|intent|{\"intent\":\"" + var_d8b0482c7d5e6a90 + "\",\"args\":" + var_ab7d7b2aab9ece40 + "}";
  sendautotestmsg(msg);
  function_f2eb460ffa6ebfc3(test_name, var_a9e1f3a4e3c80a02, var_190f6556612bf653, file, line);
}