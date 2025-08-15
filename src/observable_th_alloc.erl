-module(observable_th_alloc).

-behaviour(observable_tick_srv).

%% API.
-export([
    event_type/0,
    handle_tick/0
]).

event_type() -> 
    alloc_info.

handle_tick() ->
    AlcuAllocs = erlang:system_info(alloc_util_allocators),
    #{
        allocator_sizes => try erlang:system_info({allocator_sizes, AlcuAllocs}) catch _:_ -> [] end
    }.