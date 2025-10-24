## 🖥️ Server-Side Exports

### `AddAddiction`
**Purpose:** Add addiction points to a player from server-side scripts.

**Usage:**
```lua
exports['envi-addictions']:AddAddiction(source, addictionType, points)
```

**Parameters:**
- `source` (number): Player's server ID
- `addictionType` (string): Type of addiction (must exist in config)
- `points` (number): Amount of addiction points to add

**Returns:** `boolean` - Success status

**Example:**
```lua
-- Add 50 gambling addiction points to player
exports['envi-addictions']:AddAddiction(source, 'gambling', 50)
```

---

### `RemoveAddiction`
**Purpose:** Remove addiction points from a player.

**Usage:**
```lua
exports['envi-addictions']:RemoveAddiction(source, addictionType, points)
```

**Parameters:**
- `source` (number): Player's server ID
- `addictionType` (string): Type of addiction
- `points` (number): Amount of points to remove (-1 to remove all)

**Returns:** `boolean` - Success status

**Example:**
```lua
-- Remove 25 alcohol addiction points
exports['envi-addictions']:RemoveAddiction(source, 'alcohol', 25)

-- Remove all cocaine addiction points
exports['envi-addictions']:RemoveAddiction(source, 'cocaine', -1)
```

---

### `CureAddiction`
**Purpose:** Completely cure a specific addiction.

**Usage:**
```lua
exports['envi-addictions']:CureAddiction(source, addictionType)
```

**Parameters:**
- `source` (number): Player's server ID
- `addictionType` (string): Type of addiction to cure

**Returns:** `boolean` - Success status

**Example:**
```lua
-- Completely cure meth addiction
exports['envi-addictions']:CureAddiction(source, 'meth')
```

---

### `GiveMaxAddiction`
**Purpose:** Give maximum addiction level to a player.

**Usage:**
```lua
exports['envi-addictions']:GiveMaxAddiction(source, addictionType)
```

**Parameters:**
- `source` (number): Player's server ID
- `addictionType` (string): Type of addiction

**Returns:** `boolean` - Success status

**Example:**
```lua
-- Give maximum heroin addiction
exports['envi-addictions']:GiveMaxAddiction(source, 'heroin')
```

---

### `UsedItem`
**Purpose:** Trigger addiction effects when a player uses an item. - NOTE: IF YOU ARE USING OX_INVENTORY - YOU DO NOT NEED THIS!

**Usage:**
```lua
exports['envi-addictions']:UsedItem(source, itemName)
```

**Parameters:**
- `source` (number): Player's server ID
- `itemName` (string): Name of the item used

**Returns:** `void`

**Example:**
```lua
-- Trigger when player uses beer
exports['envi-addictions']:UsedItem(source, 'beer')
```

---

## 💻 Client-Side Exports

### `Breathalyze`
Purpose: Get the number of alcohol units consumed by the target within the Under The Influence Time.

Usage:
```lua
local units = exports['envi-addictions']:Breathalyze(targetServerId)
```

Parameters:
- `targetServerId` (number): Server ID of the player to test

Returns:
- `number` - count of alcohol items taken within `Config.UnderTheInfluenceTime` minutes

---

### `BloodTest`
Purpose: Get a table of addiction → count of items taken within the Under The Influence Time.

Usage:
```lua
local results = exports['envi-addictions']:BloodTest(targetServerId)
```

Parameters:
- `targetServerId` (number): Server ID of the player to test

Returns:
- `table` - `addictionType` → `number`

Example return:
```lua
{
  ['weed'] = 3,
  ['meth'] = 5,
  ['alcohol'] = 2,
}
```

Note:
- The "Under The Influence Timer" is controlled by `Config.UnderTheInfluenceTime` (minutes)

### `AddAddiction`
**Purpose:** Add addiction points from client-side scripts.

**Usage:**
```lua
exports['envi-addictions']:AddAddiction(addictionType, points)
```

**Parameters:**
- `addictionType` (string): Type of addiction
- `points` (number): Amount of addiction points to add

**Returns:** `boolean` - Success status

**Example:**
```lua
-- Add 30 gambling addiction points
exports['envi-addictions']:AddAddiction('gambling', 30)
```

---

### `GiveMaxAddiction`
**Purpose:** Give maximum addiction level from client.

**Usage:**
```lua
exports['envi-addictions']:GiveMaxAddiction(addictionType)
```

**Parameters:**
- `addictionType` (string): Type of addiction

**Returns:** `boolean` - Success status

**Example:**
```lua
-- Give maximum meth addiction
exports['envi-addictions']:GiveMaxAddiction('meth')
```

---

### `UpdatePlayerBlemishes`
**Purpose:** Update player's visual effects based on current addictions.

**Usage:**
```lua
exports['envi-addictions']:UpdatePlayerBlemishes()
```

**Parameters:** None

**Returns:** `void`

**Example:**
```lua
-- Update visual effects
exports['envi-addictions']:UpdatePlayerBlemishes()
```

---

### `ClearAllVisualEffects`
**Purpose:** Clear all addiction-related visual effects.

**Usage:**
```lua
exports['envi-addictions']:ClearAllVisualEffects()
```

**Parameters:** None

**Returns:** `void`

**Example:**
```lua
-- Clear all visual effects
exports['envi-addictions']:ClearAllVisualEffects()
```

---

## 🧪 Test Mode Settings

**Config.SelfTestMode** - Allows you to run Blood Tests / Stomach Pumping / Commit To Rehab on yourself for testing purposes

**Config.TestCommands**

**Note:** These commands are only available when `Config.TestCommands = true`


### Server Test Mode Commands

#### `/testaddiction`
Test addiction level calculations.
```
Usage: /testaddiction
```

#### `/giveaddiction`
Give addiction points to yourself.
```
Usage: /giveaddiction <addiction_type> <points>
Example: /giveaddiction alcohol 50
```

#### `/giveAllAddictions`
Give all available addictions to yourself.
```
Usage: /giveAllAddictions
```



### Client Test Mode Commands

#### `/addcraving`
Add craving points to a specific addiction.
```
Usage: /addcraving <addiction_type> [points]
Example: /addcraving meth 25
```

#### `/takeBloodFromSelf`  (when Config.SelfTestMode is true and on Authorised Job)
Take a blood sample from yourself.
```
Usage: /takeBloodFromSelf
```

#### `/addAddiction`
Test the AddAddiction export function.
```
Usage: /addiction <addiction_type> <points>
Example: /addiction gambling 100
```

#### `/removeAddiction`
Test the RemoveAddiction export function.
```
Usage: /removeAddiction <addiction_type> [points]
Example: /removeAddiction gambling 50
```

#### `/cureAddiction`
Test the CureAddiction export function.
```
Usage: /cureAddiction <addiction_type>
Example: /cureAddiction gambling
```

#### `/maxAddiction`
Test the GiveMaxAddiction export function.
```
Usage: /maxAddiction <addiction_type>
Example: /maxAddiction gambling
```

#### `/updateBlemishes`
Test the blemish system and update visual effects.
```
Usage: /updateBlemishes
```

#### `/clearBlemishes`
Clear all visual effects manually.
```
Usage: /clearBlemishes
```

#### `/toggleFocus`
Toggle NUI focus (bound to Left Alt by default).
```
Usage: /toggleFocus
Key Binding: LMENU (Left Alt)
```

#### Yoga Commands (if enabled in config)
Start yoga activity for time reduction in rehab.
```
Usage: /<yoga_command> (configured in Config.InvoluntaryRehab.timeReduction.Yoga.command)
Stop: /stopYoga (bound to X key)
```

---

## 📖 Usage Examples

### Adding Gambling Addiction After Casino Activity
```lua
-- Server-side in casino script
RegisterNetEvent('casino:playerGambled', function(amount)
    local src = source
    local addictionPoints = math.floor(amount / 1000) -- 1 point per $1000 gambled
    -- Add gambling addiction points
    exports['envi-addictions']:AddAddiction(src, 'gambling', addictionPoints)
end)
```

### Drug Taking Consequences
```lua

-- Server-side in drug script
RegisterNetEvent('drugs:tookDrugs', function(drugType)
    local src = source
    -- Add addiction risk
    if drugType == 'cocaine' or 'crack' then
        exports['envi-addictions']:AddAddiction(src, 'cocaine', 5)
    elseif drugType == 'meth' then
        exports['envi-addictions']:AddAddiction(src, 'meth', 8)
    end
end)
```

### Medical Treatment Script
```lua
-- Server-side medical script
RegisterNetEvent('medical:cureAddiction', function(targetId, addictionType)
    local src = source
    -- Check if player is authorized medical professional
    if IsAuthorizedMedic(src) then
        exports['envi-addictions']:CureAddiction(targetId, addictionType)
    end
end)
```

### Client-side Integration
```lua
-- Client-side in another script
RegisterNetEvent('myScript:triggerAddiction', function(addictionType, points)
    -- Trigger addiction from client side
    exports['envi-addictions']:AddAddiction(addictionType, points)
    -- Update visual effects
    exports['envi-addictions']:UpdatePlayerBlemishes()
end)
```