# Contributing to roadrunner_telemetry

How to report a bug, request a feature and submit your changes is in the
[contributing guide of arizona-framework](https://github.com/arizona-framework/.github/blob/main/CONTRIBUTING.md).
This page has what is special here.

## Setup

See `.tool-versions` for the required Erlang/OTP and rebar3 versions
(install via [mise](https://mise.jdx.dev/) or
[asdf](https://asdf-vm.com/)).

```bash
git clone https://github.com/arizona-framework/roadrunner_telemetry.git
cd roadrunner_telemetry
rebar3 compile
```

## Workflow

One command covers day-to-day development:

- **`rebar3 precommit`** -- run before every commit and before pushing.
  Checks the formatting, compiles, runs xref, hank and dialyzer, builds the
  docs, runs the Common Test suite with cover, and fails if line coverage drops below
  100 %. CI runs the same command.

See `rebar.config` for the full alias list.
CI also runs `rebar3 ct` on every OTP release the package supports.
