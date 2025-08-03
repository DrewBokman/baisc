local ReplicatedStorage = game:GetService('ReplicatedStorage')

local Knit = require(ReplicatedStorage.Source.Packages.Knit)

local function GenerateProfileTemplate()
    return {
            Settings = {
                Keybinds = {
                    
                }
            };
            
            Character = {
                
            };

            Misc = {
                FirstLoad = true,

                BanStatus = {
                    Banned = false;
                    BannedReason = "";
                    BanEnd = 0
                };

                AltAccounts = {

                }
            };

        }
end


return GenerateProfileTemplate
