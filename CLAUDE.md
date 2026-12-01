# CLAUDE.md

## Figma annotations are the spec

The designer writes build instructions as **Figma annotations**, pinned to the layers they apply to.
The whole file is annotated, so treat annotations as a primary source of requirements, on equal
footing with the visuals. They often describe behaviour a static frame can't show: how a ribbon
wraps an uploaded object, what flexes, what stays fixed, how edge cases resolve.

- **Source file:** `GeJCE6YteFCTxmCEdwVAg1` ("Banners 3.0 and thumbnails"). Thumbnail styles live on
  the `thumbnails` page, inside `new_iterations`. One frame per style (e.g. `glitched`, `premium`).
- **Category `note for claude`:** these are instructions addressed to you. Implement them.
  Other categories are for the design team. Read them for context, but they aren't orders.

### Before building or changing any style

1. Read **every** annotation on the frame and all its descendants, not only the top-level frame.
   `get_design_context` and screenshots do not show them. Use `use_figma` with a read-only script:

   ```js
   const page = figma.root.children.find(p => p.name === 'thumbnails');
   await figma.setCurrentPageAsync(page);
   const frame = await figma.getNodeByIdAsync('<frame id>');
   const cats = Object.fromEntries(
     (await figma.annotations.getAnnotationCategoriesAsync()).map(c => [c.id, c.label]));
   const out = [];
   for (const n of [frame, ...frame.findAll(() => true)])
     for (const a of n.annotations ?? [])
       out.push({ layer: n.name, id: n.id, category: cats[a.categoryId],
                  note: a.labelMarkdown ?? a.label, properties: a.properties });
   return out;
   ```

2. Tie each note to the layer it's pinned on. The layer is part of the instruction.
3. Also check comment threads (`get_comments`). Annotations are the spec, and comments are often
   follow-up feedback.
4. Re-read annotations whenever you go back to a frame. The designer adds and edits them over time.

### Resolving conflicts

- When an annotation describes behaviour, it beats what the static frame happens to show.
- If an annotation contradicts the visual, or two annotations contradict each other, ask. Don't
  quietly pick one.
- If you can't fully deliver an annotation (e.g. "realistic" wrapping for arbitrary uploads),
  say how close you got and what's left. Don't silently approximate.
- In your summary, list which annotations you implemented, so the designer can check them off.

## Git: everything goes to `main`

The owner wants a single branch. Commit and push directly to `main`; this is standing permission.
Don't create feature branches, session branches or pull requests unless asked. If the session
starts on another branch, move the work onto `main` (`git checkout main && git merge --ff-only <branch>`,
or cherry-pick), push `main`, and delete the stray remote branch.

## Project

See `README.md`. The whole app is `app/index.html` (vanilla, no build step). Background removal
runs in the browser via `app/vendor/bg-removal.js`. Fetch the model once with
`scripts/fetch-model.sh`. Run with `python3 -m http.server -d app 8000`.

The bar is high: the designer is exacting. Match Figma to the pixel, and check the output against
a Figma screenshot before calling a style done.
