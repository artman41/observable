-ifndef(STACKTRACE_HRL).
-define(STACKTRACE_HRL, 1).

-ifdef(OTP_RELEASE).
-define(STACKTRACE(C, R, S), C:R:S ->).
-else.
-define(STACKTRACE(C, R, S), C:R -> S = erlang:get_stacktrace(),).
-endif.

-endif.