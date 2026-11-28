# Repository Guidance

- Add CI dependencies to `./install-ci-deps.sh` and cache them. Keep cache inputs in sync with the installer and dependency files. Follow the shared structure and internal naming in `.github/workflows/ci.yml` so OpenWISP automation works across repositories.
- Use `./runtests` for Molecule tests and allow only reviewed scenario options.
- For CI configuration, dependency installation, or test entry point changes that do not change application behavior, run focused tests and QA locally. Open the PR after focused verification and require the relevant full suite in CI before declaring it complete.
