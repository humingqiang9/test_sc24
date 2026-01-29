-module(gen_server_state_manager).
-behaviour(gen_server).

%% API
-export([
    start_link/0,
    get_state/0,
    set_state/1,
    update_state/1,
    reset_state/0,
    delete_state/0
]).

%% gen_server callbacks
-export([
    init/1,
    handle_call/3,
    handle_cast/2,
    handle_info/2,
    terminate/2,
    code_change/3
]).

-record(state, {
    data = #{} :: map()
}).

%%====================================================================
%% API functions
%%====================================================================

start_link() ->
    gen_server:start_link({local, ?MODULE}, ?MODULE, [], []).

get_state() ->
    gen_server:call(?MODULE, get_state).

set_state(NewState) ->
    gen_server:cast(?MODULE, {set_state, NewState}).

update_state(UpdateFn) when is_function(UpdateFn, 1) ->
    gen_server:cast(?MODULE, {update_state, UpdateFn}).

reset_state() ->
    gen_server:cast(?MODULE, reset_state).

delete_state() ->
    gen_server:cast(?MODULE, delete_state).

%%====================================================================
%% gen_server callbacks
%%====================================================================

init([]) ->
    {ok, #state{}}.

handle_call(get_state, _From, State) ->
    {reply, {ok, State#state.data}, State};

handle_call(_Request, _From, State) ->
    {reply, {error, unknown_request}, State}.

handle_cast({set_state, NewState}, _State) when is_map(NewState) ->
    {noreply, #state{data = NewState}};

handle_cast({update_state, UpdateFn}, State) when is_function(UpdateFn, 1) ->
    NewData = UpdateFn(State#state.data),
    {noreply, #state{data = NewData}};

handle_cast(reset_state, _State) ->
    {noreply, #state{data = #{}}};

handle_cast(delete_state, _State) ->
    {stop, normal, #state{data = #{}}};

handle_cast(_Msg, State) ->
    {noreply, State}.

handle_info(_Info, State) ->
    {noreply, State}.

terminate(_Reason, _State) ->
    ok.

code_change(_OldVsn, State, _Extra) ->
    {ok, State}.

%%====================================================================
%% Internal functions
%%====================================================================
