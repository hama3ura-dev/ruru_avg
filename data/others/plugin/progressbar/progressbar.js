// Coredump Progressbar Plugin v2
// jQuery UI 不使用版

TYRANO.kag.stat.f.coredump_progressbar =
  TYRANO.kag.stat.f.coredump_progressbar || {};

(function () {
  function escapeAttr(value) {
    return String(value).replace(/"/g, "&quot;");
  }
  function getStore() {
    TYRANO.kag.stat.f.coredump_progressbar =
      TYRANO.kag.stat.f.coredump_progressbar || {};
    return TYRANO.kag.stat.f.coredump_progressbar;
  }

  function ensureData(name) {
    var store = getStore();
    if (!store[name]) {
      store[name] = {
        visible: true,
        max: 100,
        value: 0,
        layer: "0",
        x: 0,
        y: 0,
        width: 400,
        height: 24,
        time: 300,
        style: {},
      };
    }
    return store[name];
  }

  function isNotEmpty(value) {
    return value !== undefined && value !== null && String(value) !== "";
  }

  function normalizeColor(value) {
    if (!isNotEmpty(value)) return "";

    var color = String(value).trim();

    // TyranoBuilder Color型: 0xff0000 → #ff0000
    if (/^0x[0-9a-fA-F]{6}$/.test(color)) {
      return "#" + color.substring(2);
    }

    return color;
  }

  function clamp(value, min, max) {
    var num = Number(value);
    if (isNaN(num)) num = 0;
    return Math.max(min, Math.min(num, max));
  }

  function getProgressbarRoot(name) {
    return $('.progressbar-wrapper[data-progressbar-name="' + name + '"]');
  }

  function getProgressbarElements(name) {
    var $root = getProgressbarRoot(name);
    return {
      root: $root,
      track: $root.find(".progressbar-track"),
      fill: $root.find(".progressbar-fill"),
    };
  }

  function removeProgressbarDomOnly(name) {
    getProgressbarRoot(name).remove();
  }

  function removeAllProgressbarDom() {
    $(".progressbar-wrapper").remove();
  }

  function readStyleFromPm(pm) {
    return {
      barcolor: normalizeColor(pm.barcolor || ""),
      bgcolor: normalizeColor(pm.bgcolor || ""),
      bordercolor: normalizeColor(pm.bordercolor || ""),
      borderwidth: isNotEmpty(pm.borderwidth) ? Number(pm.borderwidth) : "",
      radius: isNotEmpty(pm.radius) ? Number(pm.radius) : "",
    };
  }

  function mergeStyle(oldStyle, newStyle) {
    oldStyle = oldStyle || {};
    newStyle = newStyle || {};

    return {
      barcolor: isNotEmpty(newStyle.barcolor)
        ? newStyle.barcolor
        : oldStyle.barcolor || "",
      bgcolor: isNotEmpty(newStyle.bgcolor)
        ? newStyle.bgcolor
        : oldStyle.bgcolor || "",
      bordercolor: isNotEmpty(newStyle.bordercolor)
        ? newStyle.bordercolor
        : oldStyle.bordercolor || "",
      borderwidth: isNotEmpty(newStyle.borderwidth)
        ? newStyle.borderwidth
        : oldStyle.borderwidth || "",
      radius: isNotEmpty(newStyle.radius)
        ? newStyle.radius
        : oldStyle.radius || "",
    };
  }

  function createProgressbarDom(name, data) {
    var layer = data.layer || "0";
    var x = Number(data.x) || 0;
    var y = Number(data.y) || 0;
    var width = Number(data.width) || 400;
    var height = Number(data.height) || 24;

    var targetLayer = $("#tyrano_base ." + layer + "_fore");
    var escapedName = escapeAttr(name);

    targetLayer.append(
      '<div class="progressbar-wrapper" data-progressbar-name="' +
        escapedName +
        '">' +
        '<div class="progressbar-track">' +
        '<div class="progressbar-fill"></div>' +
        "</div>" +
        "</div>",
    );

    var els = getProgressbarElements(name);

    els.root.css({
      position: "absolute",
      left: x + "px",
      top: y + "px",
      width: width + "px",
      height: height + "px",
      "z-index": 9999,
    });

    els.track.css({
      position: "relative",
      width: "100%",
      height: "100%",
      overflow: "hidden",
      "box-sizing": "border-box",
      "background-color": "#cccccc",
    });

    els.fill.css({
      height: "100%",
      width: "0%",
      "box-sizing": "border-box",
      "background-color": "#ff9999",
    });
  }

  function applyProgressbarStyle(name) {
    var data = ensureData(name);
    var style = data.style || {};
    var els = getProgressbarElements(name);

    if (els.root.length === 0) return;

    if (isNotEmpty(style.bgcolor)) {
      els.track.css("background-color", style.bgcolor);
    }

    if (isNotEmpty(style.barcolor)) {
      els.fill.css("background-color", style.barcolor);
    }

    if (isNotEmpty(style.bordercolor)) {
      els.track.css({
        "border-color": style.bordercolor,
        "border-style": "solid",
      });
    }

    if (isNotEmpty(style.borderwidth)) {
      els.track.css({
        "border-width": Number(style.borderwidth) + "px",
        "border-style": "solid",
      });
    }

    if (isNotEmpty(style.radius)) {
      els.track.css("border-radius", Number(style.radius) + "px");
      els.fill.css("border-radius", Number(style.radius) + "px");
    }
  }

  function updateProgressbarValue(name, value, time) {
    var data = ensureData(name);
    var els = getProgressbarElements(name);

    var max = Number(data.max) || 100;
    var current = clamp(value, 0, max);
    var percent = max <= 0 ? 0 : (current / max) * 100;

    var duration = isNotEmpty(time) ? Number(time) : Number(data.time) || 0;
    if (duration < 0 || isNaN(duration)) duration = 0;

    data.value = current;

    if (els.root.length === 0 || els.fill.length === 0) return;

    els.fill.css({
      transition: "width " + duration + "ms linear",
      width: percent + "%",
    });
  }

  function freeProgressbar(name, time, callback) {
    var els = getProgressbarElements(name);
    var duration = Number(time) || 0;

    function removeNow() {
      removeProgressbarDomOnly(name);
      delete getStore()[name];

      if (callback) callback();
    }

    if (els.root.length !== 0 && duration > 0) {
      els.root.fadeOut(duration, function () {
        removeNow();
      });
    } else {
      removeNow();
    }
  }

  function restoreAllProgressbar() {
    var store = getStore();

    removeAllProgressbarDom();

    Object.keys(store).forEach(function (name) {
      var data = store[name];
      if (!data || data.visible === false) return;

      createProgressbarDom(name, data);
      applyProgressbarStyle(name);

      // ロード直後はアニメなしで復元
      updateProgressbarValue(name, data.value, 0);
    });
  }

  TYRANO.kag.tag.start_progressbar = {
    pm: {
      name: "default",
      max: "100",
      value: "",
      layer: "0",
      x: "0",
      y: "0",
      width: "400",
      height: "24",
      time: "300",
      barcolor: "",
      bgcolor: "",
      bordercolor: "",
      borderwidth: "0",
      radius: "0",
    },

    start: function (pm) {
      var name = pm.name || "default";
      var data = ensureData(name);

      var max = Number(pm.max) || Number(data.max) || 100;
      var value = isNotEmpty(pm.value)
        ? Number(pm.value)
        : Number(data.value) || 0;
      var time = isNotEmpty(pm.time)
        ? Number(pm.time)
        : Number(data.time) || 300;

      data.visible = true;
      data.name = name;
      data.max = max;
      data.value = clamp(value, 0, max);
      data.layer = pm.layer || data.layer || "0";
      data.x = isNotEmpty(pm.x) ? Number(pm.x) : Number(data.x) || 0;
      data.y = isNotEmpty(pm.y) ? Number(pm.y) : Number(data.y) || 0;
      data.width = isNotEmpty(pm.width)
        ? Number(pm.width)
        : Number(data.width) || 400;
      data.height = isNotEmpty(pm.height)
        ? Number(pm.height)
        : Number(data.height) || 24;
      data.time = time;
      data.style = mergeStyle(data.style, readStyleFromPm(pm));

      removeProgressbarDomOnly(name);
      createProgressbarDom(name, data);
      applyProgressbarStyle(name);
      updateProgressbarValue(name, data.value, time);

      TYRANO.kag.ftag.startTag("layopt", {
        layer: data.layer,
        visible: "true",
      });
    },
  };

  TYRANO.kag.ftag.master_tag.start_progressbar =
    TYRANO.kag.tag.start_progressbar;
  TYRANO.kag.ftag.master_tag.start_progressbar.kag = TYRANO.kag;

  TYRANO.kag.tag.start_progressbar_builder = {
    pm: {
      name: "default",
      max: "100",
      value: "",
      layer: "0",
      x: "0",
      y: "0",
      width: "400",
      height: "24",
      time: "300",
      barcolor: "",
      bgcolor: "",
      bordercolor: "",
      borderwidth: "0",
      radius: "0",
    },

    start: function (pm) {
      var name = pm.name || "default";
      var data = ensureData(name);

      var max = Number(pm.max) || Number(data.max) || 100;
      var value = isNotEmpty(pm.value)
        ? Number(pm.value)
        : Number(data.value) || 0;
      var time = isNotEmpty(pm.time)
        ? Number(pm.time)
        : Number(data.time) || 300;

      data.visible = true;
      data.name = name;
      data.max = max;
      data.value = clamp(value, 0, max);
      data.layer = pm.layer || data.layer || "0";
      data.x = isNotEmpty(pm.x) ? Number(pm.x) : Number(data.x) || 0;
      data.y = isNotEmpty(pm.y) ? Number(pm.y) : Number(data.y) || 0;
      data.width = isNotEmpty(pm.width)
        ? Number(pm.width)
        : Number(data.width) || 400;
      data.height = isNotEmpty(pm.height)
        ? Number(pm.height)
        : Number(data.height) || 24;
      data.time = time;
      data.style = mergeStyle(data.style, readStyleFromPm(pm));

      removeProgressbarDomOnly(name);
      createProgressbarDom(name, data);
      applyProgressbarStyle(name);
      updateProgressbarValue(name, data.value, time);

      TYRANO.kag.ftag.startTag("layopt", {
        layer: data.layer,
        visible: "true",
      });
    },
  };

  TYRANO.kag.ftag.master_tag.start_progressbar_builder =
    TYRANO.kag.tag.start_progressbar_builder;
  TYRANO.kag.ftag.master_tag.start_progressbar_builder.kag = TYRANO.kag;

  TYRANO.kag.tag.value_progressbar = {
    pm: {
      name: "default",
      value: "0",
      time: "",
    },

    start: function (pm) {
      var name = pm.name || "default";
      updateProgressbarValue(name, pm.value, pm.time);
      TYRANO.kag.ftag.nextOrder();
    },
  };

  TYRANO.kag.ftag.master_tag.value_progressbar =
    TYRANO.kag.tag.value_progressbar;
  TYRANO.kag.ftag.master_tag.value_progressbar.kag = TYRANO.kag;

  TYRANO.kag.tag.value_progressbar_variable = {
    pm: {
      name: "default",
      value: "0",
      time: "",
    },

    start: function (pm) {
      var name = pm.name || "default";
      updateProgressbarValue(name, pm.value, pm.time);
      TYRANO.kag.ftag.nextOrder();
    },
  };

  TYRANO.kag.ftag.master_tag.value_progressbar_variable =
    TYRANO.kag.tag.value_progressbar_variable;
  TYRANO.kag.ftag.master_tag.value_progressbar_variable.kag = TYRANO.kag;

  TYRANO.kag.tag.barcolor_progressbar = {
    pm: {
      name: "default",
      barcolor: "",
    },

    start: function (pm) {
      var name = pm.name || "default";
      var data = ensureData(name);

      data.style = data.style || {};
      if (isNotEmpty(pm.barcolor)) {
        data.style.barcolor = normalizeColor(pm.barcolor);
      }

      applyProgressbarStyle(name);

      TYRANO.kag.ftag.nextOrder();
    },
  };

  TYRANO.kag.ftag.master_tag.barcolor_progressbar =
    TYRANO.kag.tag.barcolor_progressbar;
  TYRANO.kag.ftag.master_tag.barcolor_progressbar.kag = TYRANO.kag;

  TYRANO.kag.tag.free_progressbar = {
    pm: {
      name: "default",
      time: "300",
    },

    start: function (pm) {
      var name = pm.name || "default";

      freeProgressbar(name, pm.time, function () {
        TYRANO.kag.ftag.nextOrder();
      });
    },
  };

  TYRANO.kag.ftag.master_tag.free_progressbar = TYRANO.kag.tag.free_progressbar;
  TYRANO.kag.ftag.master_tag.free_progressbar.kag = TYRANO.kag;

  TYRANO.kag.tag.restore_progressbar = {
    pm: {},

    start: function () {
      restoreAllProgressbar();
      TYRANO.kag.ftag.nextOrder();
    },
  };

  TYRANO.kag.ftag.master_tag.restore_progressbar =
    TYRANO.kag.tag.restore_progressbar;
  TYRANO.kag.ftag.master_tag.restore_progressbar.kag = TYRANO.kag;
})();
