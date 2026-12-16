import {assert, assertEquals, assertNotEquals, assertStrictEquals, assertExists, assertThrows, assertRejects, assertMatch, assertStringIncludes, assertArrayIncludes, assertObjectMatch} from "jsr:@std/assert";
import {isVoidElement} from "@lykn/mycl-html/void-elements.js";
import {html} from "@lykn/mycl-html/render.js";
Deno.test("is-void-element: recognizes all 13 void elements", () => {
  assert(isVoidElement("area"));
  assert(isVoidElement("base"));
  assert(isVoidElement("br"));
  assert(isVoidElement("col"));
  assert(isVoidElement("embed"));
  assert(isVoidElement("hr"));
  assert(isVoidElement("img"));
  assert(isVoidElement("input"));
  assert(isVoidElement("link"));
  assert(isVoidElement("meta"));
  assert(isVoidElement("source"));
  assert(isVoidElement("track"));
  assert(isVoidElement("wbr"));
});
Deno.test("is-void-element: returns false for non-void elements", () => {
  assert(!isVoidElement("div"));
  assert(!isVoidElement("span"));
  assert(!isVoidElement("p"));
  assert(!isVoidElement("a"));
});
Deno.test("void element renders without closing tag", () => {
  assertEquals(html(["br"]), "<br>");
  assertEquals(html(["hr"]), "<hr>");
  assertEquals(html(["img"]), "<img>");
});
Deno.test("void element with attrs", () => assertEquals(html(["img", { src: "photo.jpg", alt: "A photo" }]), "<img src=\"photo.jpg\" alt=\"A photo\">"));
Deno.test("void element with children throws", () => {
  assertThrows(() => html(["br", "oops"]), Error);
  assertThrows(() => html(["hr", "nope"]), Error);
  assertThrows(() => html(["input", "bad"]), Error);
});
