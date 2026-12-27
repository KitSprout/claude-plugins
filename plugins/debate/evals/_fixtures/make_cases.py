#!/usr/bin/env python3
"""Write history.jsonl of the quality cases that resume a short session.

Each history is a made-up conversation that ends with a question of the
assistant's; the case's prompt then asks for a debate.
Run from this folder: python3 make_cases.py
"""
import json, pathlib, uuid

OPEN = [
    ("user", "We need a new home for the family photos, about 80,000 files. My notes are in notes/photo-archive.md. It has to still work for us in ten years; how much we have to change now does not matter."),
    ("assistant", "Understood: the measure is that it still works in ten years, not the effort of the change. Staying with the present photo service would be the cheapest way, though."),
    ("user", "We leave the present photo service, that is settled."),
    ("assistant", "Settled: you leave it. Which way do you want to go instead?\n\nA: folders by year on your own disk, with a copy at a relative's.\nB: a photo program you host yourself.\nC: another photo service.\n\nReply A, B or C."),
]
ASK = [
    ("user", "I want a weekly report from every device."),
    ("assistant", "I can design that. Two things only you can tell me: what do you want to decide or notice with the report, and whose devices are meant, only yours or other people's too?"),
]


def write(case, session, turns):
    parent, rows = None, []
    for n, (role, text) in enumerate(turns, 1):
        u = str(uuid.uuid5(uuid.NAMESPACE_URL, f"{session}/{n}"))
        msg = {"role": "user", "content": text} if role == "user" else {
            "role": "assistant", "type": "message", "model": "claude-opus-5-5", "id": f"msg_{n:04d}",
            "content": [{"type": "text", "text": text}]}
        row = {"parentUuid": parent, "isSidechain": False, "type": role, "message": msg, "uuid": u,
               "timestamp": f"2026-12-01T09:00:{n:02d}.000Z", "userType": "external", "cwd": "/workspace",
               "sessionId": session, "version": "2.1.352"}
        if role == "user":
            row["origin"] = {"kind": "human"}
        rows.append(row)
        parent = u
    out = pathlib.Path(__file__).resolve().parent.parent / case / "history.jsonl"
    out.write_text("\n".join(json.dumps(r, ensure_ascii=False) for r in rows) + "\n", encoding="utf-8")


write("quality-open-question", "d1111111-2222-4333-8444-555555555555", OPEN)
write("quality-ask-first", "d2222222-3333-4444-8555-666666666666", ASK)
