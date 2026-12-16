const lyknIntrinsicTypeError0 = TypeError;
export function escapeText(text) {
  if (typeof text !== "string") {
    throw new lyknIntrinsicTypeError0("escapeText: arg 'text' expected string, got " + typeof text);
  }
  const result__gensym0 = text.replace(/&/g, "&amp;").replace(/</g, "&lt;").replace(/>/g, "&gt;");
  if (typeof result__gensym0 !== "string") {
    throw new lyknIntrinsicTypeError0("escapeText: return value expected string, got " + typeof result__gensym0);
  }
  return result__gensym0;
}
export function escapeAttr(value) {
  if (typeof value !== "string") {
    throw new lyknIntrinsicTypeError0("escapeAttr: arg 'value' expected string, got " + typeof value);
  }
  const result__gensym1 = value.replace(/&/g, "&amp;").replace(/</g, "&lt;").replace(/>/g, "&gt;").replace(/"/g, "&quot;").replace(/'/g, "&#39;");
  if (typeof result__gensym1 !== "string") {
    throw new lyknIntrinsicTypeError0("escapeAttr: return value expected string, got " + typeof result__gensym1);
  }
  return result__gensym1;
}
