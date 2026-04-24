export function escapeText(text) {
  if (typeof text !== "string") throw new TypeError("escape-text: arg 'text' expected string, got " + typeof text);

  const result__gensym0 = text.replace(/&/g, "&amp;").replace(/</g, "&lt;").replace(/>/g, "&gt;");
  if (typeof result__gensym0 !== "string") throw new TypeError("escape-text: return value expected string, got " + typeof result__gensym0);

  return result__gensym0;
}
export function escapeAttr(value) {
  if (typeof value !== "string") throw new TypeError("escape-attr: arg 'value' expected string, got " + typeof value);

  const result__gensym1 = value.replace(/&/g, "&amp;").replace(/</g, "&lt;").replace(/>/g, "&gt;").replace(/"/g, "&quot;").replace(/'/g, "&#39;");
  if (typeof result__gensym1 !== "string") throw new TypeError("escape-attr: return value expected string, got " + typeof result__gensym1);

  return result__gensym1;
}
