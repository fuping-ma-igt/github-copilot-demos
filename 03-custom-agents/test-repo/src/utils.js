export function clamp(value, min, max) {
  return Math.min(Math.max(value, min), max);
}

// Debounce runs the wrapped function once after no calls have happened for delayMs.
// The latest call wins, including latest arguments and calling context (`this`).
export function debounce(fn, delayMs) {
  if (typeof fn !== "function") {
    throw {
      code: "INVALID_FUNCTION",
      message: "Please provide a function to debounce.",
      details: { fnType: typeof fn },
    };
  }

  if (!Number.isFinite(delayMs) || delayMs < 0) {
    throw {
      code: "INVALID_DELAY",
      message: "Please provide a non-negative finite delay in milliseconds.",
      details: { delayMs },
    };
  }

  let timerId = null;
  let latestArgs = [];
  let latestContext;

  return function debounced(...args) {
    latestArgs = args;
    latestContext = this;

    if (timerId !== null) {
      clearTimeout(timerId);
    }

    timerId = setTimeout(() => {
      timerId = null;
      fn.apply(latestContext, latestArgs);
    }, delayMs);
  };
}
