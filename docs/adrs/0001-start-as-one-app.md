# ADR-0001: Start Ledgr as one Flutter app, split into packages later
Status: Accepted
Date: 2026-12-14
Deciders: Gurparvesh Singh Grewal

## Context
Ledgr is a new app with one screen and one developer. The long-term plan (see the project doc) is a modular codebase: separate packages for the design system, the AI contract, and each feature.

Setting that up on day 1 means a workspace, melos scripts, a package per feature, and dependency rules before there is any feature to protect. With one screen, those boundaries would be guesses. Guessed boundaries are usually wrong, and moving code between packages is more work than moving it between folders.

The code still needs a clear structure from the start, so that a later split is a move, not a rewrite.

### Options considered
- Monorepo with packages now. Boundaries are enforced from day 1, and it is the target architecture. But it adds setup, slows down every early change, and the boundaries would be guessed before any feature exists.
- One app with no structure. It is the fastest to start. But code mixes quickly, and a later split becomes a rewrite.
- One app with package-shaped folders. Use lib/src/app/, lib/src/features/<name>/ and lib/src/core/, and follow the package rules by convention: a feature never imports another feature's files. This is quick to start and cheap to split later. The cost is that the rules are only a convention, not enforced by a tool.

## Decision
We will start with option 3: one Flutter app whose folders mirror the future packages. Each folder under lib/src/features/ and lib/src/core/ will become a package when we split.

Until then we follow these rules by hand, and check them in code review:

- A feature never imports from another feature's folder.
- core/ never imports from features/.
- main.dart only starts the app. Wiring lives in lib/src/app

## Consequences
- Good: Day 1 is a working app in minutes, not hours of tooling.
- Good: Boundaries will come from real features, not guesses.
- Good: Splitting later means moving a folder and adding a pubspec.yaml. Imports change, but the logic does not.
- Cost we accept: the import rules depend on discipline and review until the split. One slip can create a hidden dependency we will have to untangle.
- Cost we accept: there is one pubspec.yaml, so every feature sees every dependency.
- Follow-up: when we split, write a new ADR that supersedes this one and add a CI check for the import rules.

## How we will know it was wrong

We split into packages when any one of these becomes true:

- The app has 3 or more features, or a second developer starts working in parallel.
- A review finds a feature importing another feature's files twice.
- Code needs to run outside the app (for example the AI contract on a server or in a second app), so it must be pure Dart on its own.
- flutter test takes more than 3 minutes and we need to test one area alone.