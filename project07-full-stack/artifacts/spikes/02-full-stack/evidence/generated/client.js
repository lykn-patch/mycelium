const lyknIntrinsicTypeError0 = TypeError;
const form = document.querySelector("#note-form");
const input = document.querySelector("#title");
const list = document.querySelector("#notes");
const status = document.querySelector("#status");
const count = document.querySelector("#count");
const notes = { value: [] };
function showError(error) {
  return status.textContent = `Request failed: ${error.message}`;
}
function requireOk(response) {
  if (typeof response !== "object" || response === null) {
    throw new lyknIntrinsicTypeError0("requireOk: arg 'response' expected object, got " + typeof response);
  }
  if (!response.ok) {
    throw new Error("Request failed");
  }
  const result__gensym0 = response;
  if (typeof result__gensym0 !== "object" || result__gensym0 === null) {
    throw new lyknIntrinsicTypeError0("requireOk: return value expected object, got " + typeof result__gensym0);
  }
  return result__gensym0;
}
function render() {
  list.replaceChildren();
  for (const note of notes.value) {
    const item = document.createElement("li");
    item.textContent = note.title;
    list.append(item);
  }
  const current = notes.value;
  return count.textContent = `${current.length} notes`;
}
async function refresh() {
  const response = await fetch("/api/notes");
  requireOk(response);
  notes.value = await response.json();
  return render();
}
function requestRefresh() {
  const pending = refresh();
  return pending.catch(showError);
}
async function submitNote(event) {
  if (typeof event !== "object" || event === null) {
    throw new lyknIntrinsicTypeError0("submitNote: arg 'event' expected object, got " + typeof event);
  }
  let return_pending__gensym1 = false;
  let return_value__gensym2;
  event.preventDefault();
  status.textContent = "Saving…";
  try {
    try {
      const response = await fetch("/api/notes", { method: "POST", headers: new Headers([["content-type", "application/json"]]), body: JSON.stringify({ title: input.value }) });
      requireOk(response);
      await refresh();
      input.value = "";
      status.textContent = "Saved";
      {
        return_value__gensym2 = true;
        return_pending__gensym1 = true;
        return return_value__gensym2;
      }
    } catch (error) {
      showError(error);
      {
        return_value__gensym2 = false;
        return_pending__gensym1 = true;
        return return_value__gensym2;
      }
    }
  } finally {
    if (return_pending__gensym1) {
      if (typeof return_value__gensym2 !== "boolean") {
        throw new lyknIntrinsicTypeError0("submitNote: return value expected boolean, got " + typeof return_value__gensym2);
      }
    }
  }
}
form.addEventListener("submit", submitNote);
const events = new EventSource("/events");
events.addEventListener("note", requestRefresh);
window.addEventListener("pagehide", () => events.close(), { once: true });
requestRefresh();
