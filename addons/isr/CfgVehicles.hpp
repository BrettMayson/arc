class CfgVehicles {
    class Man;
    class CAManBase: Man {
        class ACE_SelfActions {
            class ACE_Equipment {
                class GVAR(watchFeed) {
                    displayName = CSTRING(Feed_Watch);
                    condition = QUOTE([_player] call FUNC(feed_canWatch));
                    insertChildren = QUOTE([_player] call FUNC(feed_children));
                    statement = "";
                };
            };
        };
    };
};
