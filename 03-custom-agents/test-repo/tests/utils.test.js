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

test("debounce uses latest arguments and preserves call context", async () => {
  const receiver = {
    values: [],
    collect(value) {
      this.values.push(value);
    },
  };

  const wrapped = debounce(receiver.collect, 15);
  wrapped.call(receiver, "one");
  wrapped.call(receiver, "two");

  await new Promise((resolve) => setTimeout(resolve, 35));
  assert.deepEqual(receiver.values, ["two"]);
});

test("debounce validates function input", () => {
  assert.throws(
    () => debounce("not-a-function", 10),
    (error) =>
      error?.code === "INVALID_FN" &&
      error?.message === "debounce requires a function as the first argument."
  );
});

test("debounce validates delay input", () => {
  assert.throws(
    () => debounce(() => {}, -1),
    (error) =>
      error?.code === "INVALID_DELAY" &&
      error?.message ===
        "debounce requires a non-negative finite delay in milliseconds."
  );
});
