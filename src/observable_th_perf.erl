-module(observable_th_perf).

-behaviour(observable_tick_srv).

%% API.
-export([
    event_type/0,
    handle_tick/0
]).

event_type() -> 
    perf_info.

handle_tick() ->
    #{
        scheduler_wall_time => erlang:statistics(scheduler_wall_time),
        io => erlang:statistics(io),
        memory => try erlang:memory() catch _:_ -> [] end
    }.