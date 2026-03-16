-module(test_nif).
-export([platform/0, arch/0, echo/1]).
-on_load(init/0).

init() ->
    PrivDir = code:priv_dir(test_nif),
    erlang:load_nif(filename:join(PrivDir, "test_nif"), 0).

platform() ->
    erlang:nif_error(not_loaded).

arch() ->
    erlang:nif_error(not_loaded).

echo(_Term) ->
    erlang:nif_error(not_loaded).
