-module(observable_th_tabs).

-behaviour(observable_tick_srv).

%% API.
-export([
    event_type/0,
    handle_tick/0
]).

event_type() -> 
    tab_info.

handle_tick() ->
    #{
        ets => observer_backend:get_table_list(ets, []),
        mnesia => try observer_backend:get_table_list(mnesia, []) catch _:_ -> [] end
    }.