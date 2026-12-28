-module(roadrunner_telemetry_test_service).
-moduledoc false.

%% Test-only gRPC service with the raw codec: `Echo` answers its request,
%% or ends the call with `not_found` for an empty one, and `Crash` raises.

-behaviour(roadrunner_grpc_service).

-export([name/0, rpcs/0]).
-export([echo/2, crash/2]).

-spec name() -> binary().
name() -> ~"test.Echo".

-spec rpcs() -> #{binary() => roadrunner_grpc_service:rpc()}.
rpcs() ->
    #{
        ~"Echo" => #{function => echo, kind => unary, input => raw, output => raw},
        ~"Crash" => #{function => crash, kind => unary, input => raw, output => raw}
    }.

-spec echo(binary(), Stream) ->
    {reply, binary(), Stream} | {error, not_found, binary(), Stream}
when
    Stream :: roadrunner_grpc:stream().
echo(<<>>, Stream) -> {error, not_found, ~"nothing to echo", Stream};
echo(Request, Stream) -> {reply, <<Request/binary, Request/binary>>, Stream}.

-spec crash(binary(), roadrunner_grpc:stream()) -> no_return().
crash(_Request, _Stream) -> error(boom).
