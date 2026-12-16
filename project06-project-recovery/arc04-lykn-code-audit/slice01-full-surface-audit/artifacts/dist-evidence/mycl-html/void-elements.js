const lyknIntrinsicTypeError0 = TypeError;
const VOIDELEMENTS = new Set(["area", "base", "br", "col", "embed", "hr", "img", "input", "link", "meta", "source", "track", "wbr"]);
export function isVoidElement(tag) {
  if (typeof tag !== "string") {
    throw new lyknIntrinsicTypeError0("isVoidElement: arg 'tag' expected string, got " + typeof tag);
  }
  const result__gensym0 = VOIDELEMENTS.has(tag);
  if (typeof result__gensym0 !== "boolean") {
    throw new lyknIntrinsicTypeError0("isVoidElement: return value expected boolean, got " + typeof result__gensym0);
  }
  return result__gensym0;
}
