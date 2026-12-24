# ADR-0002: Provider for app settings 
Status: Accepted
Date: 2026-12-16
Deciders: Gurparvesh Grewal

# Context
The Settings page needed isDark and a callback, so MyHomePage had to receive both just to pass them on, even though it doesn't use them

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
- Cost: The real cost is that the dependency is hidden: the constructor no longer shows that LedgrApp needs ThemeController, and if the provider is missing, you only find out at runtime. Your broken test proves this, so cite it.
- Follow up : when the app grows, we might need to change and have something more robust.

## How we will know it was wrong" is missing
When state changes need ordering or cancelling (like streaming AI answers), or when more than three controllers depend on each other, write an ADR for Bloc.