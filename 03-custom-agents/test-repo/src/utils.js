export function clamp(value, min, max) {
  return Math.min(Math.max(value, min), max);
}

export function debounce(fn, delayMs) {
  if (typeof fn !== "function") {
    throw {
      code: "INVALID_FN",
      message: "debounce requires a function as the first argument.",
      details: { receivedType: typeof fn },
    };
  }

  if (!Number.isFinite(delayMs) || delayMs < 0) {
    throw {
      code: "INVALID_DELAY",
      message: "debounce requires a non-negative finite delay in milliseconds.",
      details: { receivedDelayMs: delayMs },
    };
  }

  let timer = null;

  // Delays execution until calls settle, using the latest args and calling context.
  return function debounced(...args) {
    const context = this;

    if (timer !== null) {
      clearTimeout(timer);
    }

    timer = setTimeout(() => {
      timer = null;
      fn.apply(context, args);
    }, delayMs);
  };
}
