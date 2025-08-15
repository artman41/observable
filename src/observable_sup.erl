-module(observable_sup).
-behaviour(supervisor).

-export([start_link/0]).
-export([init/1]).

start_link() ->
    supervisor:start_link({local, ?MODULE}, ?MODULE, []).

init([]) ->
    SupFlags = #{strategy => one_for_one, intensity => 10, period => 60},
    ChildSpecs = [
        #{id => observable_evt,
          start => {observable_evt, start_link, []},
          restart => permanent,
          shutdown => 5000,
          type => worker
        },
        #{
            id => observable_tick_srv,
            start => {observable_tick_srv, start_link, []},
            restart => permanent,
            shutdown => 5000,
            type => worker
        }
    ],
    {ok, {SupFlags, ChildSpecs}}.
