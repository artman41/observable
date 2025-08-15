PROJECT = observable
PROJECT_DESCRIPTION = New project
PROJECT_VERSION = 0.1.0

SP = 4

ERLC_OPTS = +debug_info +warn_export_all +warn_shadow_vars

SHELL_OPTS = -eval 'application:ensure_all_started($(PROJECT)).'

include erlang.mk
