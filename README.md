# Flowboxer: a small flowchart page

Four files, the same idea as Timeboxer:

- `index.html`: the whole site (login page and flowchart editor)
- `flowboxer-local.html`: the same editor without login, for trying it out
- `setup.sql`: creates the database table
- `README.md`: this file

You write the boxes and the connections. The page places everything for you, left to right, and rearranges it whenever something changes. Your flows are stored in Supabase, so they are there on every computer you sign in on.

## Try it without an account

Open `flowboxer-local.html` by double-clicking it. There is no login and nothing to set up. Your flows are kept in that browser on that computer, and the status reads "Saved in this browser". To move them, use **Backup > Download backup (.json)** and **Backup > Restore from backup**; the same backup file also loads into the account version.

It is the same page as `index.html` with the two Supabase values left empty.

## Setup if you already run Timeboxer (about 5 minutes)

`index.html` already contains the project URL and publishable key from your Timeboxer page, so both tools share one Supabase project and one login.

1. In Supabase, open **SQL Editor**, paste the full contents of `setup.sql`, and click **Run**. This adds two tables, `flow_docs` for your flows and `flow_shares` for view-only links. It does not touch the Timeboxer table.
2. Create a new repository on GitHub, for example `flowboxer`, and upload `index.html`.
3. Go to **Settings > Pages**, choose **Deploy from a branch**, branch `main`, folder `/ (root)`, and save.
4. After a minute the site is live at `https://YOUR-USERNAME.github.io/flowboxer/`. Sign in with your Timeboxer username and password.

If you skip step 1, the page still opens but shows a yellow note and keeps your flows on that device only.

**If you set Flowboxer up before version 0.16:** run `setup.sql` once more in the SQL Editor to switch on sharing. Every statement in it is safe to repeat, and your flows are not touched. Until you do, everything else works and the **Share** menu tells you that this step is missing.

## Setup from scratch

Follow the Timeboxer README (create a Supabase project, switch off **Confirm email**, host on GitHub Pages), with two differences: run this folder's `setup.sql`, and paste your two values into `window.FLOWBOX_CONFIG` near the top of this `index.html`. Never put the secret key (`sb_secret_...`) in the file.

## Using it

| To do this | Do this |
| --- | --- |
| Write in a node | Select it and type. `Shift`+`Enter` starts a new line. Double-click also works. |
| Add a child (next step) | `Tab` |
| Join several nodes into one next step | Select them, then `Tab`. The new node is connected to all of them. |
| Add a sibling (alternative step) | `Enter` |
| Add a separate node | Double-click the page: the node appears right there. Or `Enter` with nothing selected. |
| Move a node | Press and hold it and drag. Everything under it comes along. Between its siblings it is reordered; a node without a parent stays where you drop it. |
| Put a node under another | Hold `Cmd` (`Ctrl` on Windows) while you drop it on that node. Its children come along. Without the key, a drag only moves or reorders and never changes the parent, whatever it passes over. |
| Connect two nodes that already exist | Point at a node: a small dot appears on its right edge. Drag the dot onto the other node. Or click the dot, then click the other node. `Alt`+drag from one node to the other does the same. Branches can join again and can loop back. |
| Insert a node into a connector | Click the connector, then `Enter` |
| Select several | Drag a box on the page. `Shift`+drag adds to what is already selected, and `Shift`+click adds one node. Connectors between selected nodes light up. |
| Select several connectors | `Shift`+click (or `Cmd`/`Ctrl`+click) connectors one after another, or drag a box over connectors only. Colour and thickness then apply to all of them, and `Delete` removes them together. Nodes can be added to the same selection with `Shift`+click. |
| Duplicate | `Ctrl`/`Cmd`+`D` copies what is selected: one node, or a whole branch with the connectors between its nodes. The copy lands next to the original and takes its look, notes, to-dos and figures along. |
| Copy and paste | `Ctrl`/`Cmd`+`C`, then `Ctrl`/`Cmd`+`V`. With one node selected the copy goes under that node; with nothing selected it lands where the pointer is; with the originals still selected it lands next to them. It also works from one flow to another. Pasted into another program you get the node texts as an indented list. |
| Colour, shape, bold, italic, text size, alignment | Select one or several nodes and use the bar at the top. The text size is a number you type (8 to 72). Text can sit left, centred or right. `Ctrl`/`Cmd`+`B` and `Ctrl`/`Cmd`+`I` also work. |
| Width of a box | Select the node and drag the small grip in its bottom right corner, or type a number in the **W** field (40 to 900). Text that does not fit goes onto the next line and the box grows taller. Empty the field to make the box as wide as its text again. |
| Colour and thickness of a connector | Click the connector and use the **Lines** controls: seven colours and a thickness you can type (0.5 to 10). Select several nodes to change all connectors between them at once. |
| Send a connector another way | Connectors go around nodes by themselves. To choose a different way, click the connector and drag the round handle in its middle up or down: it snaps to the nearest free path, and a loop can be pulled under the nodes instead of over them. **Auto path** undoes it. |
| Layout | **Layout** menu: **Sideways** (left to right), **Downwards** (top to bottom) or **Brainstorm** (a top node in the middle, branches out to both sides). Each flow remembers its own. In a brainstorm, drag a branch across the middle to move it to the other side. |
| Notes for a node | Select the node and write in the **Notes** card on the right. **Expand** makes it wide. The **Notes** button in the top bar hides the card. |
| To-do list for a node | In the Notes card, **+ Add a to-do**. `Enter` starts the next line, `Backspace` on an empty line removes it. The node shows a small tag such as 2/5, filled when all are done. |
| Figures for a node | Copy a picture or a screenshot, select the node and paste (`Ctrl`/`Cmd`+`V`). Dropping a file on the Notes card or **+ Add a figure** also works. Click a figure to see it large. |
| Remove | `Delete`. The neighbours are joined so the flow stays whole. `Shift`+`Delete` also removes everything that only hangs under the node. |
| Reorder | Drag the node up or down between its siblings. `Alt`+`Up` and `Alt`+`Down` do the same from the keyboard. |
| Move between nodes | Arrow keys |
| Undo, redo | `Ctrl`/`Cmd`+`Z`, `Ctrl`/`Cmd`+`Shift`+`Z` |
| Move the page, zoom | Hold `Space` and drag, or scroll. `Shift`+scroll moves left and right. The middle mouse button also drags the page. `Ctrl`/`Cmd`+scroll zooms, 10% for each notch of the wheel; the buttons bottom right zoom too. **Fit** shows everything. |
| Undo your own placing | **Tidy** (bottom right) puts every node back in automatic order. |
| More flows | The list on the left shows every flow. **+ Flow** makes one, a click opens one. Double-click a name in the list to rename that flow right there, or click the name at the top. Hide or show the list with the **Flows** button, or with the arrow in its corner. |
| Projects | **+ Project** makes a folder for flows. Drag a flow from the list onto a project to put it there, or onto **Unsorted** to take it out again. A click on a project folds it. Point at a project for its buttons: new flow in it, rename, remove. Removing a project keeps its flows; they go back to Unsorted. |
| Delete a flow | **Delete flow**, next to Export. It asks first. |
| Share a flow | **Share > Create a view-only link**. Anyone who has the link opens the flow on the website without an account. They can move around, zoom, read notes, to-dos and figures, and save a picture. They cannot change anything. The link shows the flow as it was when you made it; **Update it to the flow as it is now** refreshes it, **Stop sharing** switches it off. |
| Get it out | **Export**: picture (.png), vector picture (.svg), a text outline with notes and to-dos on the clipboard, or a **flow file (.json)** that holds the flow with its notes, to-dos and figures. |
| Open a flow file | **Open a flow file...** at the bottom of the list. If that flow is already there, it is opened as a copy. |

## Good to know

- **Line breaks.** A box without a width of its own is as wide as its text and breaks lines only where you press `Shift`+`Enter`. Give it a width and the text wraps by itself.
- **Children sit next to their own parent.** A short box keeps its children close; boxes of the same generation do not line up in one column.
- **Placing is automatic except for nodes without a parent.** Those stay where you drop them, and a node whose connector you delete stays where it was. Whenever two such trees would lie on top of each other, the smaller one steps aside to the nearest free place. **Tidy** puts everything back in automatic order.
- **Backups.** **Account > Download backup (.json)** saves all flows, with their figures, as one file. **Account > Restore from backup** loads it again.
- **Where projects are kept.** The names of your projects are one more row in the same `flow_docs` table (key `cfg:projects`), so they follow you to every computer with no extra setup. Each flow remembers which project it is in. Which projects are folded, and whether the list is hidden, is remembered per browser.
- **How sharing works.** A share is a copy of the flow, with its figures, stored in `flow_shares` under a random code of 24 letters and digits. The link is the page address plus `?share=` and that code. A visitor cannot read the table: the database gives out one share, and only to someone who passes its exact code. There is no password, so treat the link like the flow itself. Deleting a flow removes its link.
- **Where figures are kept.** A pasted picture is made at most 1500 points wide and stored apart from the flow, so flows stay quick to save. With an account each picture is its own row in the same `flow_docs` table (no extra setup), and it is fetched when you open that node's notes. Without an account it is kept in that browser's own database.
- **Two PCs at once.** The last save wins per flow. Reload the page when you switch PC.
- **Status indicator.** "Saved" means the data reached the database. "Not synced, kept on this device" means it did not; check your connection, whether `setup.sql` was run, and whether the Supabase project is paused.
- **Free-plan pausing.** Supabase pauses free projects after about a week without database activity. Using either tool keeps the shared project active.
