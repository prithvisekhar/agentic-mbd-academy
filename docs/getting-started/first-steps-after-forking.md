# First steps after forking

**When you fork, untick "Copy the `main` branch only"** so you also get the `solution` branch. Work on `main`; open `solution` only after your own attempt.

1. **Enable Actions** in your fork (Actions tab -> enable workflows). Forks disable them by default.
2. **Enable Pages**: Settings -> Pages -> Source: GitHub Actions.
3. **Set `site_url`** in `mkdocs.yml` to `https://<your-user>.github.io/<repo>/`.
4. **Check your licence and toolboxes**: run `common/setup/check_toolboxes.m` in MATLAB.
5. **Set up your agent** (agentic track only): follow `common/setup/README.md`.
6. **Keep your work in `learner/`** so you can sync upstream updates without conflicts.
7. **Sync your fork** from time to time (Sync fork button on GitHub).

!!! warning "Public vs private fork"
    Free MATLAB CI licensing applies to public repositories only. If your fork is private,
    run tests locally or add a batch licensing token.
