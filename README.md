# PoiseCore

PoiseCore is an early Swift package for developers building personal wellbeing tools. It is the reusable code behind a prototype for Poise, a lifestyle app intended to help people organize their health records and better understand information they already have.

## What works today

- Codable models for a simple profile and walking activity, with a JSON round-trip test.
- Date-bounded activity totals and a basic adult BMI reference.
- Sample data for local development without personal health records.

The package has no third-party dependencies and does not handle storage, networking, accounts, HealthKit, or health-record import. Those are not part of this snapshot. It is not a medical device and does not diagnose conditions or recommend treatment. BMI is a limited adult screening reference; the app that calls this package must decide when it is appropriate to show it.

## Develop locally

Use Swift 5.9 or later. In the repo root run:

```sh
swift test
```

To try the library, import `PoiseCore` and call `PoiseInsights.body(for: .exampleProfile)` with the synthetic example.

A possible next step is to add typed, local-only record models and test them with synthetic fixtures. See [CONTRIBUTING.md](CONTRIBUTING.md) for how to suggest a change.
