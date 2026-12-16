# ADR-0002: Provider for app settings 
Status: Accepted
Date: 2026-12-16
Deciders: Gurparvesh Grewal

# Context
The app is now using Provider to get access to the set theme or to chmnage, as it now works as sticky note above the wall visible to everyone.

## What forces are at play? Constraints, requirements, what hurts today.
Initally the app was using prop drilling method to pass on the theme and isDark, from home page to ledgr widget, so that the unwanted enforcement for home widget as it has nothing to do with the theme.

## Options considered
- Option A: Use as it is, as the app is still very small
- Option B: Have a commong thing, accessible easily, available for every widget, so having provide at the top was best solution.

## Decision
We have chosen option B, as it an industry standard for such small apps.

## Consequences
- Good: now the theme is availabe throughout the app.
- Good: Changes in theme at one place - Theme controller.
- Cost: having one more package included in pubspec.yaml provider
- Follow up : when the app grows, we might need to change and have something more robust.
