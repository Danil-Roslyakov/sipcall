-module(sipcall_sup).
-behaviour(supervisor).
-export([start_link/0, init/1]).

start_link() ->
    supervisor:start_link({local, ?MODULE}, ?MODULE, []).

init([]) ->
    ets:new(caller_uris, [named_table, public, {keypos, 1}]),
    
    Dispatch = cowboy_router:compile([{'_', [
        {"/api/call/:userid", sipcall_http_handler, []},
        {"/api/callers", sipcall_http_handler, []}
    ]}]),
    {ok, _} = cowboy:start_clear(http_listener, [{port, 8080}], #{env => #{dispatch => Dispatch}}),
    
    {ok, {{one_for_one, 5, 10}, []}}.