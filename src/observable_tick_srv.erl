-module(observable_tick_srv).
-behaviour(gen_server).

-include("stacktrace.hrl").
-include("obs_evt_msg.hrl").

%% API.
-export([start_link/0]).

%% gen_server.
-export([init/1]).
-export([handle_call/3]).
-export([handle_cast/2]).
-export([handle_info/2]).
-export([terminate/2]).
-export([code_change/3]).

-callback event_type() -> atom().
-callback handle_tick() -> map().

-record(state, {
    tick_ref :: reference()
}).

%% API.

-spec start_link() -> {ok, pid()}.
start_link() ->
    gen_server:start_link({local, ?MODULE}, ?MODULE, [], []).

%% gen_server.

init([]) ->
    erlang:system_flag(scheduler_wall_time, true),
    {ok, #state{tick_ref = queue_tick()}}.

handle_call(_Request, _From, State) ->
    {reply, ignored, State}.

handle_cast(_Msg, State) ->
    {noreply, State}.

handle_info(tick, State) ->
    do_tick(),
    {noreply, State#state{tick_ref = queue_tick()}};
handle_info(_Info, State) ->
    {noreply, State}.

terminate(_Reason, _State) ->
    erlang:system_flag(scheduler_wall_time, false),
    ok.

code_change(_OldVsn, State, _Extra) ->
    {ok, State}.

%% Internal functions.

queue_tick() ->
    erlang:send_after(observable_config:get_tick_rate(), self(), tick).

do_tick() ->
    do_tick_(observable_config:get_tick_handlers()).

do_tick_([]) ->
    ok;
do_tick_([H | T]) ->
    try 
        observable_evt:raise_event(#obs_evt_msg{event_type = H:event_type(), timestamp_ms = erlang:system_time(millisecond), data = H:handle_tick()})
    catch ?STACKTRACE(C,R,S)
        error_logger:error_msg("Failed to perform tick on ~p with error ~p ~300p~n", [H, {C,R}, S])
    end,
    do_tick_(T).