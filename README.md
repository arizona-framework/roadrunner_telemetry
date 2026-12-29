# roadrunner_telemetry

[`telemetry`](https://hex.pm/packages/telemetry) events for
[Roadrunner](https://github.com/arizona-framework/roadrunner).

Roadrunner hands its request, connection, WebSocket, and gRPC events to one event
handler, and drops them by default. `roadrunner_telemetry` is that handler: it
turns every event into a `telemetry` event, so `telemetry_metrics`, Prometheus
reporters, OpenTelemetry, LiveDashboard, and your own handlers can use them.

## Installation

It needs Roadrunner 0.18. Add it next to `roadrunner` in your
`rebar.config`:

```erlang
{deps, [
    roadrunner,
    roadrunner_telemetry
]}.
```

Make it Roadrunner's event handler in your `sys.config`:

```erlang
[{roadrunner, [{event_handler, roadrunner_telemetry}]}].
```

Using Elixir or Gleam? See the [Elixir](docs/elixir.md) and
[Gleam](docs/gleam.md) guides.

## Usage

Attach `telemetry` handlers as usual:

```erlang
telemetry:attach(log_requests, [roadrunner, request, stop],
    fun(_Event, #{duration := D}, #{method := M, path := P, status := S}, _) ->
        Us = erlang:convert_time_unit(D, native, microsecond),
        logger:info("~s ~s -> ~p (~p us)", [M, P, S, Us])
    end, undefined).
```

`path` is the path as the client sent it, without the query, as a query can hold
secrets, such as a token in a link. For development, Roadrunner's listener
option `log => #{query => true}` adds it to the events as `query`. In production,
log `roadrunner_req:qs/1` in your request handler, where you know what is in it.

Request events follow the `telemetry` span convention, with a shared
`telemetry_span_context`, so tools that pair start and stop events work out of
the box. Once your handlers are attached, `telemetry:persist/0` makes the event
lookup cheaper under load.

See the [module documentation](https://hexdocs.pm/roadrunner_telemetry) for every
event with its measurements and metadata.

## 🚧 Status

roadrunner_telemetry is in `0.x`. The core is functional and covered by tests,
but the API may change between minor versions. Pin an exact version
in your deps if you need stability across upgrades.

## Sponsors

roadrunner_telemetry is open source and maintained on personal time. If you or your company find it useful,
consider [sponsoring](https://github.com/sponsors/williamthome).

I also accept coffees ☕

[!["Buy Me A Coffee"](https://www.buymeacoffee.com/assets/img/custom_images/orange_img.png)](https://www.buymeacoffee.com/williamthome)

<a href="https://github.com/sponsors/williamthome">
  <img
    src="https://raw.githubusercontent.com/williamthome/williamthome/sponsorkit/sponsors.svg"
    alt="Sponsors"
  />
</a>

## Contributing

Contributions are welcome! Please see [CONTRIBUTING.md](https://github.com/arizona-framework/roadrunner_telemetry/blob/main/CONTRIBUTING.md) for development setup,
testing guidelines, and contribution workflow.

## License

Copyright (c) 2026 [William Fank Thomé](https://github.com/williamthome)

roadrunner_telemetry is open-source under the Apache 2.0 License on
[GitHub](https://github.com/arizona-framework/roadrunner_telemetry).

See [LICENSE.md](https://github.com/arizona-framework/roadrunner_telemetry/blob/main/LICENSE.md) for more information.
