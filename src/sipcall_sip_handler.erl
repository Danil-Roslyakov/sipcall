-module(sipcall_sip_handler).
-export([nksip_callback/2]).

nksip_callback({request, Request}, _Meta) ->
    Method = nksip:request_method(Request),
    case Method of
        <<"INVITE">> ->
            {ok, From} = nksip_lib:parse_uri(nksip:request_from(Request)),
            UriBin = nksip_lib:uri_to_binary(From),
            UserId = extract_user_id(UriBin),
            ets:insert(caller_uris, {UserId, UriBin}),
            {reply, 603, #{}, <<>>};
        _ ->
            {noreply, <<>>}
    end;
nksip_callback(_Event, _Meta) ->
    {noreply, <<>>}.

extract_user_id(<<"sip:", Rest/binary>>) ->
    case binary:split(Rest, <<"@">>) of
        [User, _] -> binary_to_list(User);
        [User] -> binary_to_list(User)
    end;
extract_user_id(Bin) -> binary_to_list(Bin).