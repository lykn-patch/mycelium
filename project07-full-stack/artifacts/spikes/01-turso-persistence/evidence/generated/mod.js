const lyknIntrinsicArrayIsArray0 = Array.isArray;
const lyknIntrinsicTypeError0 = TypeError;
import {connect} from "@tursodatabase/database";
function assertPerson(rows) {
  if (!lyknIntrinsicArrayIsArray0(rows)) {
    throw new lyknIntrinsicTypeError0("assertPerson: arg 'rows' expected array, got " + typeof rows);
  }
  if (!(rows.length === 1)) {
    throw new Error(`Expected exactly one saved person; got ${rows.length}`);
  }
  const person = rows[0];
  if (!((person.id === 1 && person.name === "Sofie") && person.answer === 42)) {
    throw new Error(`Unexpected saved person: ${JSON.stringify(person)}`);
  }
  const result__gensym0 = true;
  if (typeof result__gensym0 !== "boolean") {
    throw new lyknIntrinsicTypeError0("assertPerson: return value expected boolean, got " + typeof result__gensym0);
  }
  return result__gensym0;
}
async function queryPerson(db) {
  if (typeof db !== "object" || db === null) {
    throw new lyknIntrinsicTypeError0("queryPerson: arg 'db' expected object, got " + typeof db);
  }
  const result__gensym1 = await db.all("SELECT id, name, answer FROM lykn_smoke ORDER BY id");
  if (!lyknIntrinsicArrayIsArray0(result__gensym1)) {
    throw new lyknIntrinsicTypeError0("queryPerson: return value expected array, got " + typeof result__gensym1);
  }
  return result__gensym1;
}
async function createAndQuery(path) {
  if (typeof path !== "string") {
    throw new lyknIntrinsicTypeError0("createAndQuery: arg 'path' expected string, got " + typeof path);
  }
  let return_pending__gensym2 = false;
  let return_value__gensym3;
  const db = await connect(path);
  try {
    try {
      await db.exec("CREATE TABLE IF NOT EXISTS lykn_smoke (id INTEGER PRIMARY KEY, name TEXT NOT NULL, answer INTEGER NOT NULL)");
      await db.run("INSERT INTO lykn_smoke (id, name, answer) VALUES (?, ?, ?) ON CONFLICT (id) DO UPDATE SET name = excluded.name, answer = excluded.answer", 1, "Sofie", 42);
      const rows = await queryPerson(db);
      assertPerson(rows);
      console.log("PASS create, insert and query:", rows);
      {
        return_value__gensym3 = true;
        return_pending__gensym2 = true;
        return return_value__gensym3;
      }
    } finally {
      const saved_pending__gensym4 = return_pending__gensym2;
      const saved_value__gensym5 = return_value__gensym3;
      let cleanup_normal__gensym6 = false;
      return_pending__gensym2 = false;
      try {
        await db.close();
        cleanup_normal__gensym6 = true;
      } finally {
        if (cleanup_normal__gensym6) {
          return_pending__gensym2 = saved_pending__gensym4;
          return_value__gensym3 = saved_value__gensym5;
        }
      }
    }
  } finally {
    if (return_pending__gensym2) {
      if (typeof return_value__gensym3 !== "boolean") {
        throw new lyknIntrinsicTypeError0("createAndQuery: return value expected boolean, got " + typeof return_value__gensym3);
      }
    }
  }
}
async function reopenAndQuery(path) {
  if (typeof path !== "string") {
    throw new lyknIntrinsicTypeError0("reopenAndQuery: arg 'path' expected string, got " + typeof path);
  }
  let return_pending__gensym7 = false;
  let return_value__gensym8;
  const db = await connect(path, { readonly: true, fileMustExist: true });
  try {
    try {
      const rows = await queryPerson(db);
      assertPerson(rows);
      console.log("PASS reopen existing database read-only:", rows);
      {
        return_value__gensym8 = true;
        return_pending__gensym7 = true;
        return return_value__gensym8;
      }
    } finally {
      const saved_pending__gensym9 = return_pending__gensym7;
      const saved_value__gensym10 = return_value__gensym8;
      let cleanup_normal__gensym11 = false;
      return_pending__gensym7 = false;
      try {
        await db.close();
        cleanup_normal__gensym11 = true;
      } finally {
        if (cleanup_normal__gensym11) {
          return_pending__gensym7 = saved_pending__gensym9;
          return_value__gensym8 = saved_value__gensym10;
        }
      }
    }
  } finally {
    if (return_pending__gensym7) {
      if (typeof return_value__gensym8 !== "boolean") {
        throw new lyknIntrinsicTypeError0("reopenAndQuery: return value expected boolean, got " + typeof return_value__gensym8);
      }
    }
  }
}
const mode = Deno.args[0] ?? "smoke";
const path = Deno.args[1] ?? "target/turso-smoke.db";
if (!(mode === "smoke" || mode === "verify")) {
  throw new Error("Usage: mod.lykn [smoke|verify] [database-path]");
}
console.log("Runtime:", Deno.version);
console.log("Database:", path);
if (mode === "smoke") {
  await createAndQuery(path);
}
await reopenAndQuery(path);
console.log("PASS", mode);
