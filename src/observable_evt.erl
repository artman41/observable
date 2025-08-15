-module(observable_evt).

-behaviour(gen_event).

-include("stacktrace.hrl").
-include("obs_evt_msg.hrl").

%%% gen_event callbacks
-export([
    add_handler/1,
    raise_event/1,
    start_link/0
]).
-export([
    init/1,
    handle_event/2,
    handle_call/2,
    handle_info/2,
    terminate/2
]).

-export_type([event_type/0]).

-callback handle_event(EventType :: observable_evt:event_type(), Timestamp :: integer(), Data :: map()) -> no_return().

-record(state, {
    callback_module :: module()
}).

add_handler(CallbackModule) ->
    gen_event:add_sup_handler(?MODULE, ?MODULE, [CallbackModule]).

raise_event(ObsEvtMsg = #obs_evt_msg{}) ->
    gen_event:notify(?MODULE, ObsEvtMsg).

start_link() ->
    gen_event:start_link({local, ?MODULE}, []).

init([CallbackModule]) ->
    {ok, #state{callback_module = CallbackModule}}.

handle_event(#obs_evt_msg{event_type = ET, timestamp_ms = TS, data = Data}, State = #state{callback_module = CallbackModule}) ->
    try
        CallbackModule:handle_event(ET, TS, Data)
    catch ?STACKTRACE(C,R,_)
        error_logger:error_msg("Callback Module ~p failed handle event of type ~p with error ~p~n", [CallbackModule, ET, {C,R}])
    end,
    {ok, State};
handle_event(_Event, State) ->
    {ok, State}.

handle_call(_Request, State) ->
    Reply = ok,
    {ok, Reply, State}.

handle_info(_Info, State) ->
    {ok, State}.

terminate(_Reason, _State) ->
    ok.