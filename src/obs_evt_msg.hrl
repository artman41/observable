-ifndef(OBS_EVT_MSG_HRL).
-define(OBS_EVT_MSG_HRL, 1).

-type event_type() :: perf_info | alloc_info | port_info | socket_info | tab_info.

-record(obs_evt_msg, {
    event_type :: event_type(),
    timestamp_ms :: integer(),
    data :: map()
}).

-endif.