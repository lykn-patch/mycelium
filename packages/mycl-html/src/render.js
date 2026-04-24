import {escapeText, escapeAttr} from "./escape.js";
import {isVoidElement} from "./void-elements.js";
const TAGRE = /^[a-zA-Z][a-zA-Z0-9-]*$/;
const ATTRRE = /^[a-zA-Z][a-zA-Z0-9-]*$/;
function validateTag(tag) {
  if (typeof tag !== "string") throw new TypeError("validate-tag: arg 'tag' expected string, got " + typeof tag);

  if (!TAGRE.test(tag)) throw new Error(`invalid tag name: "${tag}"`);

}
function validateAttrName(name) {
  if (typeof name !== "string") throw new TypeError("validate-attr-name: arg 'name' expected string, got " + typeof name);

  if (!ATTRRE.test(name)) throw new Error(`invalid attribute name: "${name}"`);

}
function renderAttrs(attrs) {
  if (typeof attrs !== "object" || attrs === null) throw new TypeError("render-attrs: arg 'attrs' expected object, got " + typeof attrs);

  const parts = {value: []};
  for (const [name, value] of Object.entries(attrs)) {
    validateAttrName(name);
    if (value === true) parts.value = ((p) => {
      if (!Array.isArray(p)) throw new TypeError("anonymous: arg 'p' expected array, got " + typeof p);

      return [...p, ` ${name}`];
    })(parts.value);
     else if (value === false || value == null) undefined;
     else if (typeof value === "string" || typeof value === "number") parts.value = ((p) => {
      if (!Array.isArray(p)) throw new TypeError("anonymous: arg 'p' expected array, got " + typeof p);

      return [...p, ` ${name}="${escapeAttr(String(value))}"`];
    })(parts.value);
     else throw new Error(`invalid attribute value for "${name}": expected string, number, boolean, or null`);



  }
  const result = parts.value;
  const result__gensym0 = result.join("");
  if (typeof result__gensym0 !== "string") throw new TypeError("render-attrs: return value expected string, got " + typeof result__gensym0);

  return result__gensym0;
}
function renderNode(node) {
  if (node == null) return "";

  if (typeof node === "string") return escapeText(node);

  if (typeof node === "number") return escapeText(String(node));

  if (!Array.isArray(node)) throw new Error(`invalid node type: ${typeof node}`);

  if (node.length === 0) return "";

  if (typeof node[0] === "string") return renderElement(node);

  const mapped = node.map(renderNode);
  const result__gensym1 = mapped.join("");
  if (typeof result__gensym1 !== "string") throw new TypeError("render-node: return value expected string, got " + typeof result__gensym1);

  return result__gensym1;
}
function renderElement(el) {
  if (!Array.isArray(el)) throw new TypeError("render-element: arg 'el' expected array, got " + typeof el);

  const tag = el[0];
  validateTag(tag);
  const hasAttrs = ((el.length > 1 && !(el[1] == null)) && typeof el[1] === "object") && !Array.isArray(el[1]);
  const attrsStr = hasAttrs ? renderAttrs(el[1]) : "";
  const childrenStart = hasAttrs ? 2 : 1;
  const children = el.slice(childrenStart);
  if (isVoidElement(tag)) {
    if (children.length > 0) throw new Error(`void element \`${tag}\` cannot have children`);

    return `<${tag}${attrsStr}>`;
  }
  const mapped = children.map(renderNode);
  const renderedChildren = mapped.join("");
  const result__gensym2 = `<${tag}${attrsStr}>${renderedChildren}</${tag}>`;
  if (typeof result__gensym2 !== "string") throw new TypeError("render-element: return value expected string, got " + typeof result__gensym2);

  return result__gensym2;
}
export function html(hiccup) {
  const result__gensym3 = renderNode(hiccup);
  if (typeof result__gensym3 !== "string") throw new TypeError("html: return value expected string, got " + typeof result__gensym3);

  return result__gensym3;
}
