-module(observable_config).
-export([
    get_tick_rate/0,
    get_tick_handlers/0
]).

get_tick_rate() ->
    get_value(tick_rate, 1000).

get_tick_handlers() ->
    get_value(tick_handlers, [observable_th_alloc, observable_th_perf, observable_th_ports, observable_th_sockets, observable_th_tabs]).

%% Internal functions.

get_value(Key) ->
    application:get_env(observable, Key).

get_value(Key, Default) ->
    case get_value(Key) of
        {ok, Value} -> Value;
        undefined -> Default
    end.