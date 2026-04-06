local hooked = false
local f = CreateFrame("Frame")
f:RegisterEvent("PLAYER_LOGIN")

f:SetScript("OnEvent", function()
    if hooked then return end
    hooked = true
    f:UnregisterEvent("PLAYER_LOGIN")

    SpellBookFrame:EnableMouseWheel(true)
    SpellBookFrame:HookScript("OnMouseWheel", function(self, delta)
        -- Only scroll on the General/Spells tab (tab 1), not Professions
        if SpellBookFrame.selectedSkillLine ~= 1 then return end

        if delta > 0 then
            SpellBookPrevPageButton:Click()
        else
            SpellBookNextPageButton:Click()
        end
    end)
end)