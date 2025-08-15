-module(observable_evt_h_printer).

-behaviour(observable_evt).

%%% observable_evt callbacks
-export([handle_event/3]).

%%% observable_evt callbacks
-spec handle_event(EventType :: observable_evt:event_type(), Timestamp :: integer(), Data :: map()) -> no_return().
handle_event(EventType, Timestamp, Data) ->
    io:format("[~b] ~p -> ~p~n", [Timestamp, EventType, Data]).

