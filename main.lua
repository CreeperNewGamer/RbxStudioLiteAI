local CoreGui = game:GetService("CoreGui")

local HttpService = game:GetService("HttpService")

local GEMINI_API_KEY = "AIzaSyDdSmtmzsXDUX_zDuZeRdR4oz9Sgyhl98g" 
local GEMINI_ENDPOINT = "https://generativelanguage.googleapis.com/v1beta/models/gemini-2.5-flash:generateContent?key=" .. GEMINI_API_KEY

local function requestGemini(prompt: string): string
    -- 1. Construct the Request Body
    local requestTable = {
        contents = {
            {
                parts = {
                    { text = prompt }
                }
            }
        }
    }

    local jsonBody = HttpService:JSONEncode(requestTable)

    -- 2. Execute the POST Request
    local success, response = pcall(function()
        return HttpService:PostAsync(
            GEMINI_ENDPOINT, 
            jsonBody, 
            Enum.HttpContentType.ApplicationJson
        )
    end)

    -- 3. Handle Response
    if success then
        local apiResponse
        local decodeSuccess, decodedData = pcall(function()
            return HttpService:JSONDecode(response)
        end)
        
        if decodeSuccess and decodedData and decodedData.candidates and decodedData.candidates[1] then
            -- Safely extract the generated text
            local generatedText = decodedData.candidates[1].content.parts[1].text
            return generatedText
        else
            return "Error: Could not parse API response or response was empty."
        end
    else
        return "API Request Failed: " .. tostring(response)
    end
end

local function popup(elementToDestroy, gui, name)
  local frame = Instance.new("CanvasGroup")
  frame.Parent = gui
end

local function main(gui)
  local mainPopup = popup(gui, gui, "Studio Lite AI")
end

if CoreGui then
  main(CoreGui)
else
  warn("CoreGui not there!")
end
