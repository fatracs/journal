# Product Requirements Document (PRD)

## Journal — iOS app

| Field | Value |
|--------|--------|
| **Document type** | PRD |
| **Product** | Journal (working title) |
| **Platform** | iOS (native) |
| **Status** | Draft — requirements agreed; implementation not started until explicitly approved |
| **Last updated** | 2026-04-04 |

---

## 1. Summary

The log does **not** grow as many separate “entries,” each with its own **date and time** line above a snippet of text. **Only the calendar date** is shown in the UI—**once per day** as **`M/D/YYYY`**—and **clock time is never shown** in the journal (no 10am/1pm labels, no per-paragraph timestamps). **Everything** you write **that day** belongs **under** that **single** date line: **new** typing always **continues below** what you already wrote **that same day**, not under a new time heading.

A native **iOS journal** that opens straight into writing (Notes-like immediacy). **Between** days, the **later** calendar date is **higher** on screen and **earlier** dates **lower** (e.g. **4/2** above **4/1**). **Within** a day, text reads in the **order you wrote it**, **top to bottom** (**earlier** in the day **higher**, **later** **lower**); reopening the app **the same evening** continues at the **bottom** of **today’s** block—**not** a new strip **above** the whole journal. The app **persists everything locally**, **auto-saves as you type**, and **restores** scroll/cursor and content after close and reopen.

### 1.1 What the user sees when they open the app

There is **no** sign-in screen, onboarding flow, or list of notes—only the **journal**. The main view is a **single, scrollable writing surface** (similar to Apple Notes): their saved text fills the screen, and they can **start typing right away** with focus and keyboard behavior that match iOS expectations. If they already have journal content, what they see matches **where they left off**—same words on screen, **scroll position** and **cursor or selection** restored when the system allows—so reopening feels continuous rather than like starting over. They do **not** need to tap Save: the app **writes to local storage automatically** while they type.

The journal is a **stack of days**, **most recent calendar day at the top** and **older days below** (scrolling down → **earlier** calendar dates). **Each day** shows **one** date line (**`M/D/YYYY`**) with **all** of that day’s writing **under** it. **Same calendar day, many opens:** new words **append at the bottom** of **today’s** body (after what you already wrote that day)—never a duplicate day header and never a new “today” block **stacked above** older content. When the **calendar** rolls forward (see §6), a **new** day appears **at the top** with an empty (or growing) body; prior days shift **down**.

### 1.2 Format and ordering (examples)

**Stakeholder example — how a screen might read**

The **square brackets** are **only** for this document—they are **not** part of the UI. In the app you see **your** words plus **`M/D/YYYY`** lines only (**no** “10am” / “1pm”, **no** bracket captions).

```text
4/2/2026
[this is what I entered at 10am but don't show the time]
[this is what I entered at 1pm but don't show the time]
[If right now is 4/2/2026 10pm, new typing continues here — at the bottom of 4/2’s body — not as a new day section on top of everything.]

4/1/2026
[this is what I entered at 10am but don't show the time]
[this is what I entered at 1pm but don't show the time]
```

**Rules reflected above:** (1) **Between days** — **4/2** is **above** **4/1** because April 2 is the **later** calendar day. (2) **Within 4/2** — earlier-in-the-day material is **higher**, later material **lower**; reopening at 10pm **resumes at the end** of 4/2’s text. (3) **No** per-fragment **clock** times in the UI.

**Second example (same rules, three days)**

Suppose today is **4/5/2026** and you have journaled across three days. On screen from **top** to **bottom**:

```text
4/5/2026
Coffee and a plan for the morning.
[written at lunch — no time shown]
Evening: finished the chapter I started at lunch.

4/4/2026
Only one short note today.

4/3/2026
Rain. Stayed in. Started a list for the weekend.
```

If you open the app again **still on 4/5** at night, **new** writing continues **after** “Evening: finished the chapter…” (at the **bottom** of **4/5**’s body), not as a new section **above** the whole journal. When the calendar becomes **4/6**, **`4/6/2026`** appears **at the top**; **4/5** and **4/4** remain **below**, unchanged in **day** order.

**Full journal example — entire scroll (one continuous document)**

This is how the **whole** journal might look if you started at the **top** of the scroll (**newest** calendar day) and read **down** through **every** day you’ve ever written in the app. There are **no** titles besides **`M/D/YYYY`** lines and **no** timestamps—only what you typed. Blank lines are optional spacing **you** chose.

```text
4/8/2026
Slept in. Coffee on the porch.
Afternoon: fixed the squeaky hinge.
Need to call the dentist tomorrow.

4/7/2026
Quarterly review at work — mostly listening.
Left early; groceries and early night.

4/6/2026
Quiet day. One line is enough sometimes.

4/5/2026
Coffee and a plan for the morning.
Lunch break walk — too windy.
Evening: finished the chapter I started at lunch.

4/4/2026
Only one short note today.

4/3/2026
Rain. Stayed in. Started a list for the weekend.

4/2/2026
First real day using this journal.
Came back later: still liking the simple layout.

4/1/2026
New month. Three goals written on paper — this app is for the messy part.

3/28/2026
Older week — short entry before I journaled more regularly.
```

**How to read this block:** **Top** = **latest** calendar date (**4/8**). **Scroll down** = **earlier** dates (**4/7**, **4/6**, … **3/28**). **Within** each date, lines are in the **order you wrote them** that day (**earlier** writing **higher**, **later** **lower**—e.g. on **4/8**, porch coffee before hinge fix before dentist note); the story reads **chronologically** even though **no clock times** appear. The **full** product is this **one** long surface (plus keyboard, safe areas, etc.)—not separate “files” per day in the UI.

---

## 2. Goals

1. **Frictionless capture** — User can start typing quickly after opening the app.
2. **Trust** — No loss of text; **automatic local saves** while typing (not only when quitting the app); reliable restore.
3. **Continuity** — After force-quit, background kill, or normal close, reopening shows the **same content and layout** as when they left (within OS limits).
4. **Long-term journal** — **`M/D/YYYY`** date lines; **no** visible **clock** times in the body; **within** each day, **chronological** top-to-bottom; **across** days, **newer** date **higher** on screen.
5. **On-device storage** — All journal data lives **only on the device**; the app does not send journal content elsewhere.

---

## 3. Non-goals (initial release)

- Android or web clients (unless later phase).
- Social sharing, public posts, or collaborative editing.
- Sign-in, user accounts, or authentication.

---

## 4. Personas & use cases

- **Primary user** — Journals daily or occasionally; wants one place to write; cares about privacy and not losing text.

**Use cases**

- Open app → keep writing **under today’s date**; a **new** day section appears only when the **calendar day** changes (see §6).
- No network required → content saved **locally** at all times.
- Type a **few words** (or pause briefly) → journal **auto-saves** to **on-device** storage without a manual **Save** action.
- Scroll back → **each** past day shows its **`M/D/YYYY`** line **above** **all** text for that day (**one** block per day).
- New calendar day → a **new** section (**date line** + body) at the **top**; **older** days **below** (**later** calendar date **higher** on screen).
- Same day, reopen app **many times** → still **one** section for that day; **new** text **appends at the bottom** of that day’s body (chronological), **never** a new day block **on top** of the whole journal.

---

## 5. Functional requirements

### 5.1 Platform

- **F-1** The product is delivered as a **native iOS application** (e.g. Swift / SwiftUI). The app **does not** require or offer **sign-in**, **user accounts**, or **authentication**.

### 5.2 Editor & “Notes-like” entry

- **F-2** The default experience is **directly focused on the journal surface** (minimal chrome before writing).
- **F-3** The user can **type immediately** after launch (appropriate focus and keyboard behavior).
- **F-4** The journal is made of **day sections** (one per **calendar day**). **Each** day section **must** display **exactly one** date line in **`M/D/YYYY`** form (e.g. **`4/2/2026`**) **immediately above** **all** body text for **that** day. The UI **must not** show **time-of-day** labels (e.g. 10am / 1pm) for pieces of that day’s writing—**only** the **date** line distinguishes days. The app **must not** insert **extra** date headers **within** the same calendar day because the user reopened the app; **one** date line **per** day **only**.
- **F-5** **New calendar day** (trigger §6): the app adds a **new** day section (**`M/D/YYYY`** line + body) **at the top** of the journal; **previous** days stay **below**, **newer** calendar dates **above** **older** ones. **Same calendar day:** **any** number of launches continues the **same** section; **new** typing is **appended at the bottom** of **that** day’s body (chronological order **within** the day: **earlier** in the day **toward the top** of that day’s body, **later** toward the **bottom**). The **caret** for “today” should land where **continuing** makes sense—by default **at the end** of **today’s** body so the user picks up **from the bottom**, not by opening a blank strip **above** prior days.

### 5.3 Persistence

- **F-6** **Auto-save (local):** The app **saves** the journal to **on-device** storage **automatically** as the user types—**no** primary reliance on a manual Save button. Saving should occur **soon after** meaningful input (e.g. within a **short debounce** after typing **a few words** or after a **brief pause**), so work is **not** lost if the app is interrupted. The app **also** persists on **backgrounding** and **termination** as appropriate to the iOS lifecycle. **All** of this storage is **local** only (see F-7).
- **F-7** Data is stored **only on device** (e.g. app sandbox / local file or database).
- **F-8** The journal is **fully usable without network**; persistence does **not** depend on connectivity or third-party services.
- **F-9** Default expectation: **no silent loss** of user text (implementation should use durable local writes appropriate for iOS lifecycle).

### 5.4 Restore & state parity

- **F-10** After the app is **closed and reopened**, the **journal text** matches what was saved when the app last persisted successfully.
- **F-11** **Scroll position** and **cursor/selection** (or equivalent caret position) are restored so the screen **looks and feels the same** as when the user left, **where technically feasible** on iOS (document any OS-imposed limits).

### 5.5 Journal structure & ordering

- **F-12** The journal is a **single scrollable surface** (or equivalent) that **grows over time** as a sequence of **day sections**, not a disposable single-session note. **No** day’s body is shown **without** its **`M/D/YYYY`** date line **above** it.
- **F-13** **Ordering between calendar days**: **Later** date **higher** on screen, **earlier** date **lower** (e.g. **4/2** **above** **4/1**).
- **F-14** **Ordering within a calendar day**: Body text is **chronological** reading **top → bottom** for that day (**earlier** writing **higher**, **later** writing **lower**). **Same-day** returns **append** at the **bottom** of **that** day’s body; **do not** create a **new** day section **on top** when it is still the **same** calendar day.

---

## 6. Open decisions / assumptions

| ID | Topic | Assumption for PRD | Confirm? |
|----|--------|-------------------|----------|
| **A-1** | Day order on screen | **Newer calendar day on top**, **older** days **below** (scroll down → earlier days) | Matches “Tuesday above Monday.” |
| **A-2** | One section per day | **Exactly one** **`M/D/YYYY`** line and **one** growing body **per calendar day**; **append** new text at the **bottom** of **today** when reopening the same day | **No** clock times in UI; **within-day** order is **chronological** top-to-bottom. |
| **A-3** | When a “new day” section appears | When the device’s **local calendar date** becomes a day the journal **does not** yet have a section for—typically on **first use** after midnight has passed in the **device’s current timezone** (same idea as §6 note: use a clear rule, e.g. `Calendar.current`, and document **timezone** / travel edge cases in implementation). |

---

## 7. Non-functional requirements

- **N-1** **Performance** — Typing remains responsive on large journals (reasonable scrolling/editing targets to be set during implementation).
- **N-2** **Privacy** — Journal content stays **on device** within the app sandbox.
- **N-3** **Accessibility** — Support Dynamic Type and VoiceOver baseline appropriate for a text-heavy app (specific WCAG mapping optional in v1).

---

## 8. Success metrics (suggested)

- Qualitative: user reports **no lost journal text** after normal use (understanding that **deleting the app** may remove local app data).
- Technical: successful **auto-save while typing** (debounced), **save on background**, and **restore** in test matrix (launch, background, terminate).

---

## 9. Out of scope for this document

Implementation tasks, UI mockups, and App Store listing copy are not part of this PRD; they follow after **explicit approval to start engineering**.

---

## 10. Revision history

| Version | Date | Notes |
|---------|------|--------|
| 0.1 | 2026-04-04 | Initial PRD from stakeholder requirements |
| 0.2 | 2026-04-04 | Clarified on-device-only storage |
| 0.3 | 2026-04-04 | PRD summary and persistence wording tightened |
| 0.4 | 2026-04-04 | No sign-in, accounts, or authentication (F-1 + non-goals) |
| 0.5 | 2026-04-04 | §1.1 open experience (what user sees on launch) |
| 0.6 | 2026-04-04 | Date/time above **every** entry; scroll clarity (F-4, F-5, F-12–F-13, §1.1, §4) |
| 0.7 | 2026-04-04 | **Auto-save** while typing; local persistence after a few words / short pause (F-6, §1.1, §2, §4, §8) |
| 0.8 | 2026-04-04 | **One date title per calendar day**; continuous body per day; no new section per open; **newer day on top** (F-4, F-5, F-12–F-13, §1, §4, §6) |
| 0.9 | 2026-04-04 | **`M/D/YYYY`** format; **no** shown times; **within-day** chronological (append bottom); **§1.2** examples + **F-14** |
| 0.10 | 2026-04-04 | **§1.2** full-journal scroll example (entire document top → bottom) |
| 0.11 | 2026-04-04 | **§1** clarification: not date+time per “entry”; **date once per day**; **no** shown times; new text **under** same day |
