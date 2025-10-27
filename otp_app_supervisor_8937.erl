-module(otp_app_supervisor_8937).
-behaviour(supervisor).

%% API
-export([start_link/0]).

%% Supervisor callbacks
-export([init/1]).

%% Helper macro for declaring children
-define(CHILD(I, Type), {I, {I, start_link, []}, permanent, 5000, Type, [I]}).

%% ===================================================================
%% API functions
%% ===================================================================
start_link() ->
    supervisor:start_link({local, ?MODULE}, ?MODULE, []).

%% ===================================================================
%% Supervisor callbacks
%% ===================================================================
init([]) ->
    % Define child processes
    ChildSpecs = [
        % Example worker
        ?CHILD(example_worker, worker),
        % Example supervisor (for a subtree)
        ?CHILD(example_sub_supervisor, supervisor)
    ],
    
    % Define supervision strategy
    SupFlags = #{
        strategy => one_for_one,
        intensity => 4,
        period => 30
    },
    
    {ok, {SupFlags, ChildSpecs}}.