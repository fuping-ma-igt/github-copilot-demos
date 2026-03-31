import test from "node:test";
import assert from "node:assert/strict";
import { clamp, debounce } from "../src/utils.js";

test("clamp keeps value in range", () => {
  assert.equal(clamp(2, 0, 5), 2);
  assert.equal(clamp(-2, 0, 5), 0);
  assert.equal(clamp(9, 0, 5), 5);
});

test("debounce delays execution and keeps latest call", async () => {
  const calls = [];
  const wrapped = debounce((value) => calls.push(value), 20);

  wrapped("first");
  wrapped("second");

  await new Promise((resolve) => setTimeout(resolve, 40));
  assert.deepEqual(calls, ["second"]);
});

test("debounce preserves latest this context", async () => {
  const receiver = {
    calls: [],
    add(value) {
      this.calls.push(value);
    },
  };

  const wrapped = debounce(receiver.add, 20);
  wrapped.call(receiver, "kept");

  await new Promise((resolve) => setTimeout(resolve, 40));
  assert.deepEqual(receiver.calls, ["kept"]);
});

test("debounce validates inputs", () => {
  assert.throws(
    () => debounce(null, 10),
    (error) =>
      error &&
      error.code === "INVALID_FUNCTION" &&
      error.message === "Please provide a function to debounce."
  );

  assert.throws(
    () => debounce(() => {}, -1),
    (error) =>
      error &&
      error.code === "INVALID_DELAY" &&
      error.message ===
        "Please provide a non-negative finite delay in milliseconds."
  );
});
