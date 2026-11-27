local _G = GLOBAL

AddGlobalClassPostConstruct("playerhistory", "PlayerHistory", function(self)
    local _UpdateHistoryFromClientTable = self.UpdateHistoryFromClientTable

    self.UpdateHistoryFromClientTable = function(self)
        local ClientObjs = _G.TheNet:GetClientTable()

        if ClientObjs ~= nil and #ClientObjs > 0 then
            local my_userid = _G.TheNet:GetUserID()
            local server_name = _G.TheNet:GetServerName()
            local is_client_hosted = _G.TheNet:GetServerIsClientHosted()

            local current_time = _G.os.time()

            for _, v in ipairs(ClientObjs) do
                if v.userid ~= my_userid and (is_client_hosted or v.performance == nil) then
                    if self.seen_players[v.userid] == nil then
                        self.seen_players[v.userid] = { userid = v.userid, netid = v.netid, time_played_with = 0 }
                    end

                    local stats = self.seen_players[v.userid]

                    if self.seen_players_updatetime[v.userid] ~= nil then
                        local dt = current_time - self.seen_players_updatetime[v.userid]
                        stats.time_played_with = stats.time_played_with + dt
                    end

                    stats.name           = v.name
                    stats.server_name    = server_name
                    stats.prefab         = v.prefab
                    stats.last_seen_date = current_time

                    -- Save the player's appearance.
                    local base, clothing = _G.GetSkinsDataFromClientTableData(v)

                    stats.base_skin = base
                    stats.body_skin = clothing.body or ""
                    stats.hand_skin = clothing.hand or ""
                    stats.legs_skin = clothing.legs or ""
                    stats.feet_skin = clothing.feet or ""

                    self.seen_players_updatetime[v.userid] = current_time
                    self.dirty = true
                end
            end

            -- Remove last update time for players who have left the world.
            for k, v in pairs(self.seen_players_updatetime) do
                if v ~= current_time then
                    self.seen_players_updatetime[k] = nil
                end
            end

            self:Save()
        end
    end
end)