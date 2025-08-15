-module(observable_th_sockets).

-behaviour(observable_tick_srv).

%% API.
-export([
    event_type/0,
    handle_tick/0
]).

event_type() -> 
    socket_info.

handle_tick() ->
    #{
        ports => observer_backend:get_port_list()
    }.