# LOFT Member Ecosystem Demo – deployment repository

Static deployment of the **LOFT Member Ecosystem Demo** (Member App & Portal, ERP Member Desk,
Consumer Store / POS) for The Loft I.T. Solutions.

This repository intentionally contains **only the built demo** (`index.html`). Source code lives in
the `loft-coop-erp` repository under `member-ecosystem-demo/`.

- Frontend-only UI/UX demo – no backend, database or real payments.
- Uses isolated demo data stored in the visitor's browser.
- Single self-contained `index.html` (hash routing), served by GitHub Pages.

## First deployment

1. Create an empty GitHub repository, e.g. `loft-member-ecosystem-demo`.
2. From this folder:
   ```powershell
   git remote add origin https://github.com/<your-user>/loft-member-ecosystem-demo.git
   git push -u origin main
   ```
3. On GitHub: **Settings → Pages → Deploy from a branch → main / (root)**.
4. Open `https://<your-user>.github.io/loft-member-ecosystem-demo/`.
5. Optional: set a custom domain/subdomain in the Pages settings.

## Updating the demo

Rebuild from the source project and publish the new single file:

```powershell
.\publish.ps1
git add index.html
git commit -m "Update demo build"
git push
```

## Notes

- `index.html` is generated – do not edit it by hand.
- `.nojekyll` disables Jekyll processing.
- The demo has no server-side component; all data is simulated in the browser.
