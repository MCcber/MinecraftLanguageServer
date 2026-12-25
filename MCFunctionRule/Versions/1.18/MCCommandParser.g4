parser grammar MCCommandParser;
options {
    language = CSharp;
    tokenVocab = MCCommandLexer;
}

commands
    : (advancementRadical | attributeRadical | executeRadical | bossbarRadical | clearRadical | cloneRadical | dataRadical | datapackRadical | debugRadical | defaultgamemodeRadical | difficultyRadical | effectRadical | meRadical | enchantRadical | experienceRadical | xpRadical | fillRadical | forceloadRadical | functionRadical | gamemodeRadical | gameruleRadical | giveRadical | helpRadical | itemRadical | kickRadical | killRadical | listRadical | locateRadical | locatebiomeRadical | lootRadical | msgRadical | tellRadical | wRadical | particleRadical | playsoundRadical | reloadRadical | recipeRadical | sayRadical | scheduleRadical | scoreboardRadical | seedRadical | setblockRadical | spawnpointRadical | setworldspawnRadical | spectateRadical | spreadplayersRadical | stopsoundRadical | summonRadical | tagRadical | teamRadical | teammsgRadical | tmRadical | teleportRadical | tpRadical | tellrawRadical | timeRadical | titleRadical | triggerRadical | weatherRadical | worldborderRadical | jfrRadical | banIpRadical | banlistRadical | banRadical | deopRadical | opRadical | pardonRadical | pardonIpRadical | perfRadical | saveAllRadical | saveOffRadical | saveOnRadical | setidletimeoutRadical | stopRadical | whitelistRadical | publishRadical) EOF
    ;

commandLine
    : (advancementRadical | attributeRadical | executeRadical | bossbarRadical | clearRadical | cloneRadical | dataRadical | datapackRadical | debugRadical | defaultgamemodeRadical | difficultyRadical | effectRadical | meRadical | enchantRadical | experienceRadical | xpRadical | fillRadical | forceloadRadical | functionRadical | gamemodeRadical | gameruleRadical | giveRadical | helpRadical | itemRadical | kickRadical | killRadical | listRadical | locateRadical | locatebiomeRadical | lootRadical | msgRadical | tellRadical | wRadical | particleRadical | playsoundRadical | reloadRadical | recipeRadical | sayRadical | scheduleRadical | scoreboardRadical | seedRadical | setblockRadical | spawnpointRadical | setworldspawnRadical | spectateRadical | spreadplayersRadical | stopsoundRadical | summonRadical | tagRadical | teamRadical | teammsgRadical | tmRadical | teleportRadical | tpRadical | tellrawRadical | timeRadical | titleRadical | triggerRadical | weatherRadical | worldborderRadical | jfrRadical | banIpRadical | banlistRadical | banRadical | deopRadical | opRadical | pardonRadical | pardonIpRadical | perfRadical | saveAllRadical | saveOffRadical | saveOnRadical | setidletimeoutRadical | stopRadical | whitelistRadical | publishRadical)
    ;

// Literal keyword rules generated from 1.18.json
advancement : AdvancementKey ;
grant : Grant ;
only : Only ;
from : From ;
until : Until ;
through : Through ;
everything : Everything ;
revoke : Revoke ;
attribute : AttributeKey ;
get : Get ;
keywordBase : Base ;
set : Set ;
modifier : Modifier ;
add : Add ;
multiply : Multiply ;
multiply_base : Multiply_Base ;
remove : Remove ;
value : Value ;
execute : ExecuteKey ;
run : Run ;
keywordIf : If ;
block : Block ;
score : Score ;
matches : Matches ;
blocks : Blocks ;
all : All ;
masked : Masked ;
entity : Entity ;
predicate : Predicate ;
data : DataKey ;
storage : Storage ;
unless : Unless ;
keywordAs : As ;
atLetter : AtLetter ;
store : Store ;
result : Result ;
bossbar : BossbarKey ;
max : Max ;
keywordInt : IntKey ;
keywordFloat : FloatKey ;
keywordShort : ShortKey ;
keywordLong : LongKey ;
keywordDouble : DoubleKey ;
keywordByte : ByteKey ;
success : Success ;
positioned : Positioned ;
rotated : Rotated ;
facing : Facing ;
align : Align ;
anchored : Anchored ;
keywordIn : In ;
list : ListKey ;
name : Name ;
color : Color ;
pink : Pink ;
blue : Blue ;
red : Red ;
green : Green ;
yellow : Yellow ;
purple : Purple ;
white : White ;
style : Style ;
progress : Progress ;
notched_6 : Notched6 ;
notched_10 : Notched10 ;
notched_12 : Notched12 ;
notched_20 : Notched20 ;
visible : Visible ;
players : Players ;
clear : ClearKey ;
clone : CloneKey ;
replace : Replace ;
force : Force ;
move : Move ;
normal : Normal ;
filtered : Filtered ;
merge : Merge ;
modify : Modify ;
insert : Insert ;
prepend : Prepend ;
append : Append ;
datapack : DatapackKey ;
enable : Enable ;
after : After ;
before : Before ;
last : Last ;
first : First ;
disable : Disable ;
available : Available ;
enabled : Enabled ;
debug : DebugKey ;
start : Start ;
stop : Stop ;
function : FunctionKey ;
defaultgamemode : DefaultgamemodeKey ;
survival : Survival ;
creative : Creative ;
adventure : Adventure ;
spectator : Spectator ;
difficulty : DifficultyKey ;
peaceful : Peaceful ;
easy : Easy ;
hard : Hard ;
effect : EffectKey ;
give : GiveKey ;
me : MeKey ;
enchant : EnchantKey ;
experience : ExperienceKey ;
points : Points ;
levels : Levels ;
query : Query ;
xp : XpKey ;
fill : FillKey ;
keep : Keep ;
outline : Outline ;
hollow : Hollow ;
destroy : Destroy ;
forceload : ForceloadKey ;
gamemode : GamemodeKey ;
gamerule : GameruleKey ;
announceAdvancements : AnnounceAdvancements ;
commandBlockOutput : CommandBlockOutput ;
disableElytraMovementCheck : DisableElytraMovementCheck ;
disableRaids : DisableRaids ;
doDaylightCycle : DoDaylightCycle ;
doEntityDrops : DoEntityDrops ;
doFireTick : DoFireTick ;
doImmediateRespawn : DoImmediateRespawn ;
doInsomnia : DoInsomnia ;
doLimitedCrafting : DoLimitedCrafting ;
doMobLoot : DoMobLoot ;
doMobSpawning : DoMobSpawning ;
doPatrolSpawning : DoPatrolSpawning ;
doTileDrops : DoTileDrops ;
doTraderSpawning : DoTraderSpawning ;
doWeatherCycle : DoWeatherCycle ;
drowningDamage : DrowningDamage ;
fallDamage : FallDamage ;
fireDamage : FireDamage ;
forgiveDeadPlayers : ForgiveDeadPlayers ;
freezeDamage : FreezeDamage ;
keepInventory : KeepInventory ;
logAdminCommands : LogAdminCommands ;
maxCommandChainLength : MaxCommandChainLength ;
maxEntityCramming : MaxEntityCramming ;
mobGriefing : MobGriefing ;
naturalRegeneration : NaturalRegeneration ;
playersSleepingPercentage : PlayersSleepingPercentage ;
randomTickSpeed : RandomTickSpeed ;
reducedDebugInfo : ReducedDebugInfo ;
sendCommandFeedback : SendCommandFeedback ;
showDeathMessages : ShowDeathMessages ;
spawnRadius : SpawnRadius ;
spectatorsGenerateChunks : SpectatorsGenerateChunks ;
universalAnger : UniversalAnger ;
help : HelpKey ;
item : ItemKey ;
with : With ;
kick : KickKey ;
kill : KillKey ;
uuids : Uuids ;
locate : LocateKey ;
pillager_outpost : PillagerOutpost ;
mineshaft : Mineshaft ;
mansion : Mansion ;
jungle_pyramid : JunglePyramid ;
desert_pyramid : DesertPyramid ;
igloo : Igloo ;
ruined_portal : RuinedPortal ;
shipwreck : Shipwreck ;
swamp_hut : SwampHut ;
stronghold : Stronghold ;
monument : Monument ;
ocean_ruin : OceanRuin ;
fortress : Fortress ;
endcity : Endcity ;
buried_treasure : BuriedTreasure ;
village : Village ;
nether_fossil : NetherFossil ;
bastion_remnant : BastionRemnant ;
locatebiome : LocatebiomeKey ;
loot : LootKey ;
fish : Fish ;
mainhand : Mainhand ;
offhand : Offhand ;
mine : Mine ;
spawn : Spawn ;
msg : MsgKey ;
tell : TellKey ;
w : WKey ;
particle : ParticleKey ;
playsound : PlaysoundKey ;
master : Master ;
music : Music ;
record : Record ;
weather : WeatherKey ;
hostile : Hostile ;
neutral : Neutral ;
player : Player ;
ambient : Ambient ;
voice : Voice ;
reload : ReloadKey ;
recipe : RecipeKey ;
take : Take ;
say : SayKey ;
schedule : ScheduleKey ;
scoreboard : ScoreboardKey ;
objectives : Objectives ;
displayName : DisplayName ;
rendertype : Rendertype ;
integer : Integer ;
hearts : Hearts ;
setdisplay : Setdisplay ;
reset : Reset ;
operation : Operation ;
seed : SeedKey ;
setblock : SetblockKey ;
spawnpoint : SpawnpointKey ;
setworldspawn : SetworldspawnKey ;
spectate : SpectateKey ;
spreadplayers : SpreadplayersKey ;
under : Under ;
stopsound : StopsoundKey ;
summon : SummonKey ;
tag : TagKey ;
team : TeamKey ;
empty : Empty ;
join : Join ;
leave : Leave ;
displayNameCamel : DisplayNameCamel ;
friendlyFire : FriendlyFire ;
seeFriendlyInvisibles : SeeFriendlyInvisibles ;
nametagVisibility : NametagVisibility ;
never : Never ;
hideForOtherTeams : HideForOtherTeams ;
hideForOwnTeam : HideForOwnTeam ;
always : Always ;
deathMessageVisibility : DeathMessageVisibility ;
collisionRule : CollisionRule ;
pushOwnTeam : PushOwnTeam ;
pushOtherTeams : PushOtherTeams ;
prefix : Prefix ;
suffix : Suffix ;
teammsg : TeammsgKey ;
tm : TmKey ;
teleport : TeleportKey ;
tp : TpKey ;
tellraw : TellrawKey ;
time : TimeKey ;
day : Day ;
noon : Noon ;
night : Night ;
midnight : Midnight ;
daytime : Daytime ;
gametime : Gametime ;
title : TitleKey ;
subtitle : Subtitle ;
actionbar : Actionbar ;
times : Times ;
trigger : TriggerKey ;
rain : Rain ;
thunder : Thunder ;
worldborder : WorldborderKey ;
center : Center ;
damage : DamageKey ;
amount : Amount ;
buffer : Buffer ;
warning : Warning ;
distance : Distance ;
jfr : JfrKey ;
banIp : BanIpKey ;
banlist : BanlistKey ;
ips : Ips ;
ban : BanKey ;
deop : DeopKey ;
op : OpKey ;
pardon : PardonKey ;
pardonIp : PardonIpKey ;
perf : PerfKey ;
saveAll : SaveAllKey ;
flush : Flush ;
saveOff : SaveOffKey ;
saveOn : SaveOnKey ;
setidletimeout : SetidletimeoutKey ;
whitelist : WhitelistKey ;
on : On ;
off : Off ;
publish : PublishKey ;

keywordValue
    : advancement
    | grant
    | only
    | from
    | until
    | through
    | everything
    | revoke
    | attribute
    | get
    | keywordBase
    | set
    | modifier
    | add
    | multiply
    | multiply_base
    | remove
    | value
    | execute
    | run
    | keywordIf
    | block
    | score
    | matches
    | blocks
    | all
    | masked
    | entity
    | predicate
    | data
    | storage
    | unless
    | keywordAs
    | atLetter
    | store
    | result
    | bossbar
    | max
    | keywordInt
    | keywordFloat
    | keywordShort
    | keywordLong
    | keywordDouble
    | keywordByte
    | success
    | positioned
    | rotated
    | facing
    | align
    | anchored
    | keywordIn
    | list
    | name
    | color
    | pink
    | blue
    | red
    | green
    | yellow
    | purple
    | white
    | style
    | progress
    | notched_6
    | notched_10
    | notched_12
    | notched_20
    | visible
    | players
    | clear
    | clone
    | replace
    | force
    | move
    | normal
    | filtered
    | merge
    | modify
    | insert
    | prepend
    | append
    | datapack
    | enable
    | after
    | before
    | last
    | first
    | disable
    | available
    | enabled
    | debug
    | start
    | stop
    | function
    | defaultgamemode
    | survival
    | creative
    | adventure
    | spectator
    | difficulty
    | peaceful
    | easy
    | hard
    | effect
    | give
    | me
    | enchant
    | experience
    | points
    | levels
    | query
    | xp
    | fill
    | keep
    | outline
    | hollow
    | destroy
    | forceload
    | gamemode
    | gamerule
    | announceAdvancements
    | commandBlockOutput
    | disableElytraMovementCheck
    | disableRaids
    | doDaylightCycle
    | doEntityDrops
    | doFireTick
    | doImmediateRespawn
    | doInsomnia
    | doLimitedCrafting
    | doMobLoot
    | doMobSpawning
    | doPatrolSpawning
    | doTileDrops
    | doTraderSpawning
    | doWeatherCycle
    | drowningDamage
    | fallDamage
    | fireDamage
    | forgiveDeadPlayers
    | freezeDamage
    | keepInventory
    | logAdminCommands
    | maxCommandChainLength
    | maxEntityCramming
    | mobGriefing
    | naturalRegeneration
    | playersSleepingPercentage
    | randomTickSpeed
    | reducedDebugInfo
    | sendCommandFeedback
    | showDeathMessages
    | spawnRadius
    | spectatorsGenerateChunks
    | universalAnger
    | help
    | item
    | with
    | kick
    | kill
    | uuids
    | locate
    | pillager_outpost
    | mineshaft
    | mansion
    | jungle_pyramid
    | desert_pyramid
    | igloo
    | ruined_portal
    | shipwreck
    | swamp_hut
    | stronghold
    | monument
    | ocean_ruin
    | fortress
    | endcity
    | buried_treasure
    | village
    | nether_fossil
    | bastion_remnant
    | locatebiome
    | loot
    | fish
    | mainhand
    | offhand
    | mine
    | spawn
    | msg
    | tell
    | w
    | particle
    | playsound
    | master
    | music
    | record
    | weather
    | hostile
    | neutral
    | player
    | ambient
    | voice
    | reload
    | recipe
    | take
    | say
    | schedule
    | scoreboard
    | objectives
    | displayName
    | rendertype
    | integer
    | hearts
    | setdisplay
    | reset
    | operation
    | seed
    | setblock
    | spawnpoint
    | setworldspawn
    | spectate
    | spreadplayers
    | under
    | stopsound
    | summon
    | tag
    | team
    | empty
    | join
    | leave
    | displayNameCamel
    | friendlyFire
    | seeFriendlyInvisibles
    | nametagVisibility
    | never
    | hideForOtherTeams
    | hideForOwnTeam
    | always
    | deathMessageVisibility
    | collisionRule
    | pushOwnTeam
    | pushOtherTeams
    | prefix
    | suffix
    | teammsg
    | tm
    | teleport
    | tp
    | tellraw
    | time
    | day
    | noon
    | night
    | midnight
    | daytime
    | gametime
    | title
    | subtitle
    | actionbar
    | times
    | trigger
    | rain
    | thunder
    | worldborder
    | center
    | damage
    | amount
    | buffer
    | warning
    | distance
    | jfr
    | banIp
    | banlist
    | ips
    | ban
    | deop
    | op
    | pardon
    | pardonIp
    | perf
    | saveAll
    | flush
    | saveOff
    | saveOn
    | setidletimeout
    | whitelist
    | on
    | off
    | publish
    ;

advancementKey : AdvancementKey ;
attributeKey : AttributeKey ;
executeKey : ExecuteKey ;
bossbarKey : BossbarKey ;
clearKey : ClearKey ;
cloneKey : CloneKey ;
dataKey : DataKey ;
datapackKey : DatapackKey ;
debugKey : DebugKey ;
defaultgamemodeKey : DefaultgamemodeKey ;
difficultyKey : DifficultyKey ;
effectKey : EffectKey ;
meKey : MeKey ;
enchantKey : EnchantKey ;
experienceKey : ExperienceKey ;
xpKey : XpKey ;
fillKey : FillKey ;
forceloadKey : ForceloadKey ;
functionKey : FunctionKey ;
gamemodeKey : GamemodeKey ;
gameruleKey : GameruleKey ;
giveKey : GiveKey ;
helpKey : HelpKey ;
itemKey : ItemKey ;
kickKey : KickKey ;
killKey : KillKey ;
listKey : ListKey ;
locateKey : LocateKey ;
locatebiomeKey : LocatebiomeKey ;
lootKey : LootKey ;
msgKey : MsgKey ;
tellKey : TellKey ;
wKey : WKey ;
particleKey : ParticleKey ;
playsoundKey : PlaysoundKey ;
reloadKey : ReloadKey ;
recipeKey : RecipeKey ;
sayKey : SayKey ;
scheduleKey : ScheduleKey ;
scoreboardKey : ScoreboardKey ;
seedKey : SeedKey ;
setblockKey : SetblockKey ;
spawnpointKey : SpawnpointKey ;
setworldspawnKey : SetworldspawnKey ;
spectateKey : SpectateKey ;
spreadplayersKey : SpreadplayersKey ;
stopsoundKey : StopsoundKey ;
summonKey : SummonKey ;
tagKey : TagKey ;
teamKey : TeamKey ;
teammsgKey : TeammsgKey ;
tmKey : TmKey ;
teleportKey : TeleportKey ;
tpKey : TpKey ;
tellrawKey : TellrawKey ;
timeKey : TimeKey ;
titleKey : TitleKey ;
triggerKey : TriggerKey ;
weatherKey : WeatherKey ;
worldborderKey : WorldborderKey ;
jfrKey : JfrKey ;
banIpKey : BanIpKey ;
banlistKey : BanlistKey ;
banKey : BanKey ;
deopKey : DeopKey ;
opKey : OpKey ;
pardonKey : PardonKey ;
pardonIpKey : PardonIpKey ;
perfKey : PerfKey ;
saveAllKey : SaveAllKey ;
saveOffKey : SaveOffKey ;
saveOnKey : SaveOnKey ;
setidletimeoutKey : SetidletimeoutKey ;
stopKey : Stop ;
whitelistKey : WhitelistKey ;
publishKey : PublishKey ;

wordValue : Identifier | ResourceLocation | keywordValue | BooleanValue | UUID | IpAddress ;
resourcePath : Identifier | ResourceLocation | keywordValue ;
resourceLocationValue : Sharp? (wordValue Colon resourcePath | resourcePath) ;
resourceIdValue : resourceLocationValue ;
quotedAtom : String | SingleQuotedString | ResourceLocation | Identifier | keywordValue | Int | FloatNumber | IpAddress ;
numberValue : Int | FloatNumber | TypedNumber | TimeValue ;
coordinateValue : Coordinate | Int | FloatNumber ;
rangeValue : (Int | FloatNumber) (DoubleDot (Int | FloatNumber)?)? | DoubleDot (Int | FloatNumber) ;
integerArgument : Int ;
intRangeArgument : Int (DoubleDot Int?)? | DoubleDot Int ;
floatRangeArgument : rangeValue ;
doubleArgument : Int | FloatNumber ;
floatArgument : Int | FloatNumber ;
timeArgument : Int | FloatNumber | TypedNumber | TimeValue | keywordValue ;
boolArgument : BooleanValue | keywordValue ;
uuidArgument : UUID ;
blockPosArgument : coordinateValue coordinateValue coordinateValue ;
columnPosArgument : coordinateValue coordinateValue ;
vec2Argument : coordinateValue coordinateValue ;
vec3Argument : coordinateValue coordinateValue coordinateValue ;
rotationArgument : coordinateValue coordinateValue ;
entityAnchorArgument : wordValue ;
heightmapArgument : wordValue ;
swizzleArgument : wordValue ;
templateMirrorArgument : wordValue ;
templateRotationArgument : wordValue | Int ;
swingAnimationArgument : wordValue ;
teamColorArgument : wordValue ;
gamemodeArgument : wordValue ;
teamArgument : wordValue ;
objectiveArgument : wordValue ;
objectiveCriteriaArgument : objectiveCriteriaAtom ((Dot | Colon) objectiveCriteriaAtom)* ;
objectiveCriteriaAtom : Identifier | ResourceLocation | keywordValue | Int | Star | BooleanValue ;
scoreboardSlotArgument : wordValue (Dot wordValue)* ;
operationArgument : Equal | AdditionEqual | SubtractionEqual | MultiplicationEqual | DivisionEqual | RemainderEqual | GreaterThanLessThan | LessThanOrEqualTo | GreaterThanOrEqualTo | LeftAngleBracket | RightAngleBracket ;
resourceLocationArgument : resourceIdValue ;
resourceArgument : resourceIdValue ;
resourceOrTagArgument : resourceIdValue ;
resourceSelectorArgument : resourceIdValue ;
functionArgument : resourceIdValue ;
dimensionArgument : resourceIdValue ;
lootTableArgument : resourceIdValue ;
lootModifierArgument : resourceIdValue ;
lootPredicateArgument : resourceIdValue ;
featureArgument : resourceIdValue ;
dialogArgument : resourceIdValue ;
contextFloatProviderArgument : resourceIdValue | numberValue | nbtCompound ;
contextIntProviderArgument : resourceIdValue | numberValue | nbtCompound ;
selectorArgument : AtChar selectorName selectorParameter? | wordValue ;
selectorName : Identifier | keywordValue ;
selectorParameter : SquareBrackets | LeftSquareBracket (selectorEntry (Comma selectorEntry)*)? RightSquareBracket ;
selectorEntry : selectorKey Equal selectorValue ;
selectorKey : wordValue ;
selectorValue : ExclamationMark? selectorValueAtom ;
selectorValueAtom : rangeValue | nbtCompound | resourceIdValue | String | SingleQuotedString | wordValue | Coordinate | Star ;
entityArgument : selectorArgument ;
gameProfileArgument : selectorArgument ;
scoreHolderArgument : Star | selectorArgument ;
particleArgument : resourceIdValue nbtCompound? ;
styleArgument : nbtCompound | String | SingleQuotedString | wordValue ;
hexColorArgument : ResourceLocation | Sharp (Identifier | Int | keywordValue)+ ;
quotedStringArgument : quotedAtom ((Dot | Colon) quotedAtom)* ;
wordArgument : wordValue ;
greedyStringArgument : .+ ;
messageArgument : .+ ;
componentArgument : .+ ;
sNbt : nbtCompound ;
nbtCompoundTagArgument : sNbt ;
nbtTagArgument : nbtValue ;
nbtCompound : LeftCurlyBracket (nbtPair (Comma nbtPair)* Comma?)? RightCurlyBracket | CurlyBrackets ;
nbtPair : nbtKey (Colon | Equal) nbtValue ;
nbtKey : Identifier | ResourceLocation | String | SingleQuotedString | keywordValue | BooleanValue | Int ;
nbtList : LeftSquareBracket listTypePrefix? (nbtValue (Comma nbtValue)* Comma?)? RightSquareBracket | SquareBrackets ;
listTypePrefix : (Identifier | keywordValue) Semicolon ;
nbtValue : nbtCompound | nbtList | String | SingleQuotedString | rangeValue | numberValue | BooleanValue | keywordValue | Identifier | ResourceLocation | Coordinate | UUID ;
nbtPath : nbtPathItem (Dot nbtPathItem)* ;
nbtPathItem : nbtPathKey (nbtCompound | nbtList | LeftSquareBracket Int? RightSquareBracket)? ;
nbtPathKey : Identifier | ResourceLocation | String | SingleQuotedString | keywordValue | Star | Int ;
nbtPathArgument : nbtPath ;
itemId : resourceLocationValue ;
itemComponentList : SquareBrackets | LeftSquareBracket (itemComponent (Comma itemComponent)* Comma?)? RightSquareBracket ;
itemComponent : ExclamationMark? itemComponentKey (Equal itemComponentValue)? ;
itemComponentKey : resourceLocationValue ;
itemComponentValue : nbtValue | itemComponentList ;
itemStackArgument : itemId itemComponentList? sNbt? ;
itemPredicateArgument : ExclamationMark? ((Star | itemId) itemComponentList? sNbt?) ;
blockId : resourceLocationValue ;
blockArgument : ExclamationMark? (Star | blockId blockStateList? sNbt?) ;
blockStateList : SquareBrackets | LeftSquareBracket (blockStateEntry (Comma blockStateEntry)* Comma?)? RightSquareBracket ;
blockStateEntry : blockStateKey Equal blockStateValue ;
blockStateKey : resourceLocationValue ;
blockStateValue : Identifier | ResourceLocation | keywordValue | numberValue | String | SingleQuotedString | BooleanValue ;
blockStateArgument : blockArgument ;
blockPredicateArgument : blockArgument ;
slotSourceArgument : slotRange (Comma slotRange)* ;
slotRange : Star | slotRangeAtom (Dot slotRangePart)* ;
slotRangeAtom : Identifier | ResourceLocation | keywordValue ;
slotRangePart : Identifier | ResourceLocation | keywordValue | Int | SlotRange | Star ;
itemSlotArgument : slotRange ;
angleArgument : coordinateValue ;
colorArgument : wordValue ;
entitySummonArgument : resourceIdValue ;
itemEnchantmentArgument : resourceIdValue ;
mobEffectArgument : resourceIdValue ;

// Command rules generated from 1.18.json
advancementRadical : advancementKey (grant entityArgument (only resourceLocationArgument (greedyStringArgument)? | from resourceLocationArgument | until resourceLocationArgument | through resourceLocationArgument | everything) | revoke entityArgument (only resourceLocationArgument (greedyStringArgument)? | from resourceLocationArgument | until resourceLocationArgument | through resourceLocationArgument | everything)) ;
attributeRadical : attributeKey entityArgument resourceLocationArgument (get (doubleArgument)? | keywordBase (set doubleArgument | get (doubleArgument)?) | modifier (add uuidArgument quotedStringArgument doubleArgument (add | multiply | multiply_base) | remove uuidArgument | value get uuidArgument (doubleArgument)?)) ;
executeRadical : executeKey executeOptions ;
bossbarRadical : bossbarKey (add resourceLocationArgument componentArgument | remove resourceLocationArgument | list | set resourceLocationArgument (name componentArgument | color (pink | blue | red | green | yellow | purple | white) | style (progress | notched_6 | notched_10 | notched_12 | notched_20) | value integerArgument | max integerArgument | visible boolArgument | players (entityArgument)?) | get resourceLocationArgument (value | max | visible | players)) ;
clearRadical : clearKey (entityArgument (itemPredicateArgument (integerArgument)?)?)? ;
cloneRadical : cloneKey blockPosArgument blockPosArgument blockPosArgument ((replace ((force | move | normal))? | masked ((force | move | normal))? | filtered blockPredicateArgument ((force | move | normal))?))? ;
dataRadical : dataKey (merge (entity entityArgument nbtCompoundTagArgument | block blockPosArgument nbtCompoundTagArgument | storage resourceLocationArgument nbtCompoundTagArgument) | get (entity entityArgument (nbtPathArgument (doubleArgument)?)? | block blockPosArgument (nbtPathArgument (doubleArgument)?)? | storage resourceLocationArgument (nbtPathArgument (doubleArgument)?)?) | remove (entity entityArgument nbtPathArgument | block blockPosArgument nbtPathArgument | storage resourceLocationArgument nbtPathArgument) | modify (entity entityArgument nbtPathArgument (insert integerArgument (from (entity entityArgument (nbtPathArgument)? | block blockPosArgument (nbtPathArgument)? | storage resourceLocationArgument (nbtPathArgument)?) | value nbtTagArgument) | prepend (from (entity entityArgument (nbtPathArgument)? | block blockPosArgument (nbtPathArgument)? | storage resourceLocationArgument (nbtPathArgument)?) | value nbtTagArgument) | append (from (entity entityArgument (nbtPathArgument)? | block blockPosArgument (nbtPathArgument)? | storage resourceLocationArgument (nbtPathArgument)?) | value nbtTagArgument) | set (from (entity entityArgument (nbtPathArgument)? | block blockPosArgument (nbtPathArgument)? | storage resourceLocationArgument (nbtPathArgument)?) | value nbtTagArgument) | merge (from (entity entityArgument (nbtPathArgument)? | block blockPosArgument (nbtPathArgument)? | storage resourceLocationArgument (nbtPathArgument)?) | value nbtTagArgument)) | block blockPosArgument nbtPathArgument (insert integerArgument (from (entity entityArgument (nbtPathArgument)? | block blockPosArgument (nbtPathArgument)? | storage resourceLocationArgument (nbtPathArgument)?) | value nbtTagArgument) | prepend (from (entity entityArgument (nbtPathArgument)? | block blockPosArgument (nbtPathArgument)? | storage resourceLocationArgument (nbtPathArgument)?) | value nbtTagArgument) | append (from (entity entityArgument (nbtPathArgument)? | block blockPosArgument (nbtPathArgument)? | storage resourceLocationArgument (nbtPathArgument)?) | value nbtTagArgument) | set (from (entity entityArgument (nbtPathArgument)? | block blockPosArgument (nbtPathArgument)? | storage resourceLocationArgument (nbtPathArgument)?) | value nbtTagArgument) | merge (from (entity entityArgument (nbtPathArgument)? | block blockPosArgument (nbtPathArgument)? | storage resourceLocationArgument (nbtPathArgument)?) | value nbtTagArgument)) | storage resourceLocationArgument nbtPathArgument (insert integerArgument (from (entity entityArgument (nbtPathArgument)? | block blockPosArgument (nbtPathArgument)? | storage resourceLocationArgument (nbtPathArgument)?) | value nbtTagArgument) | prepend (from (entity entityArgument (nbtPathArgument)? | block blockPosArgument (nbtPathArgument)? | storage resourceLocationArgument (nbtPathArgument)?) | value nbtTagArgument) | append (from (entity entityArgument (nbtPathArgument)? | block blockPosArgument (nbtPathArgument)? | storage resourceLocationArgument (nbtPathArgument)?) | value nbtTagArgument) | set (from (entity entityArgument (nbtPathArgument)? | block blockPosArgument (nbtPathArgument)? | storage resourceLocationArgument (nbtPathArgument)?) | value nbtTagArgument) | merge (from (entity entityArgument (nbtPathArgument)? | block blockPosArgument (nbtPathArgument)? | storage resourceLocationArgument (nbtPathArgument)?) | value nbtTagArgument)))) ;
datapackRadical : datapackKey (enable quotedStringArgument ((after quotedStringArgument | before quotedStringArgument | last | first))? | disable quotedStringArgument | list ((available | enabled))?) ;
debugRadical : debugKey (start | stop | function functionArgument) ;
defaultgamemodeRadical : defaultgamemodeKey (survival | creative | adventure | spectator) ;
difficultyRadical : difficultyKey ((peaceful | easy | normal | hard))? ;
effectRadical : effectKey (clear (entityArgument (mobEffectArgument)?)? | give entityArgument mobEffectArgument (integerArgument (integerArgument (boolArgument)?)?)?) ;
meRadical : meKey greedyStringArgument ;
enchantRadical : enchantKey entityArgument itemEnchantmentArgument (integerArgument)? ;
experienceRadical : experienceKey experienceBody ;
fillRadical : fillKey blockPosArgument blockPosArgument blockStateArgument ((replace (blockPredicateArgument)? | keep | outline | hollow | destroy))? ;
forceloadRadical : forceloadKey (add columnPosArgument (columnPosArgument)? | remove (columnPosArgument (columnPosArgument)? | all) | query (columnPosArgument)?) ;
functionRadical : functionKey functionArgument ;
gamemodeRadical : gamemodeKey (survival (entityArgument)? | creative (entityArgument)? | adventure (entityArgument)? | spectator (entityArgument)?) ;
gameruleRadical : gameruleKey (announceAdvancements (boolArgument)? | commandBlockOutput (boolArgument)? | disableElytraMovementCheck (boolArgument)? | disableRaids (boolArgument)? | doDaylightCycle (boolArgument)? | doEntityDrops (boolArgument)? | doFireTick (boolArgument)? | doImmediateRespawn (boolArgument)? | doInsomnia (boolArgument)? | doLimitedCrafting (boolArgument)? | doMobLoot (boolArgument)? | doMobSpawning (boolArgument)? | doPatrolSpawning (boolArgument)? | doTileDrops (boolArgument)? | doTraderSpawning (boolArgument)? | doWeatherCycle (boolArgument)? | drowningDamage (boolArgument)? | fallDamage (boolArgument)? | fireDamage (boolArgument)? | forgiveDeadPlayers (boolArgument)? | freezeDamage (boolArgument)? | keepInventory (boolArgument)? | logAdminCommands (boolArgument)? | maxCommandChainLength (integerArgument)? | maxEntityCramming (integerArgument)? | mobGriefing (boolArgument)? | naturalRegeneration (boolArgument)? | playersSleepingPercentage (integerArgument)? | randomTickSpeed (integerArgument)? | reducedDebugInfo (boolArgument)? | sendCommandFeedback (boolArgument)? | showDeathMessages (boolArgument)? | spawnRadius (integerArgument)? | spectatorsGenerateChunks (boolArgument)? | universalAnger (boolArgument)?) ;
giveRadical : giveKey entityArgument itemStackArgument (integerArgument)? ;
helpRadical : helpKey (greedyStringArgument)? ;
itemRadical : itemKey (replace (block blockPosArgument itemSlotArgument (with itemStackArgument (integerArgument)? | from (block blockPosArgument itemSlotArgument (resourceLocationArgument)? | entity entityArgument itemSlotArgument (resourceLocationArgument)?)) | entity entityArgument itemSlotArgument (with itemStackArgument (integerArgument)? | from (block blockPosArgument itemSlotArgument (resourceLocationArgument)? | entity entityArgument itemSlotArgument (resourceLocationArgument)?))) | modify (block blockPosArgument itemSlotArgument resourceLocationArgument | entity entityArgument itemSlotArgument resourceLocationArgument)) ;
kickRadical : kickKey entityArgument (messageArgument)? ;
killRadical : killKey (entityArgument)? ;
listRadical : listKey (uuids)? ;
locateRadical : locateKey (pillager_outpost | mineshaft | mansion | jungle_pyramid | desert_pyramid | igloo | ruined_portal | shipwreck | swamp_hut | stronghold | monument | ocean_ruin | fortress | endcity | buried_treasure | village | nether_fossil | bastion_remnant) ;
locatebiomeRadical : locatebiomeKey resourceLocationArgument ;
lootRadical : lootKey (replace (entity entityArgument itemSlotArgument (fish resourceLocationArgument blockPosArgument ((itemStackArgument | mainhand | offhand))? | loot resourceLocationArgument | kill entityArgument | mine blockPosArgument ((itemStackArgument | mainhand | offhand))? | integerArgument (fish resourceLocationArgument blockPosArgument ((itemStackArgument | mainhand | offhand))? | loot resourceLocationArgument | kill entityArgument | mine blockPosArgument ((itemStackArgument | mainhand | offhand))?)) | block blockPosArgument itemSlotArgument (fish resourceLocationArgument blockPosArgument ((itemStackArgument | mainhand | offhand))? | loot resourceLocationArgument | kill entityArgument | mine blockPosArgument ((itemStackArgument | mainhand | offhand))? | integerArgument (fish resourceLocationArgument blockPosArgument ((itemStackArgument | mainhand | offhand))? | loot resourceLocationArgument | kill entityArgument | mine blockPosArgument ((itemStackArgument | mainhand | offhand))?))) | insert blockPosArgument (fish resourceLocationArgument blockPosArgument ((itemStackArgument | mainhand | offhand))? | loot resourceLocationArgument | kill entityArgument | mine blockPosArgument ((itemStackArgument | mainhand | offhand))?) | give entityArgument (fish resourceLocationArgument blockPosArgument ((itemStackArgument | mainhand | offhand))? | loot resourceLocationArgument | kill entityArgument | mine blockPosArgument ((itemStackArgument | mainhand | offhand))?) | spawn vec3Argument (fish resourceLocationArgument blockPosArgument ((itemStackArgument | mainhand | offhand))? | loot resourceLocationArgument | kill entityArgument | mine blockPosArgument ((itemStackArgument | mainhand | offhand))?)) ;
msgRadical : msgKey msgBody ;
particleRadical : particleKey particleArgument (vec3Argument (vec3Argument floatArgument integerArgument ((force (entityArgument)? | normal (entityArgument)?))?)?)? ;
playsoundRadical : playsoundKey resourceLocationArgument (master entityArgument (vec3Argument (floatArgument (floatArgument (floatArgument)?)?)?)? | music entityArgument (vec3Argument (floatArgument (floatArgument (floatArgument)?)?)?)? | record entityArgument (vec3Argument (floatArgument (floatArgument (floatArgument)?)?)?)? | weather entityArgument (vec3Argument (floatArgument (floatArgument (floatArgument)?)?)?)? | block entityArgument (vec3Argument (floatArgument (floatArgument (floatArgument)?)?)?)? | hostile entityArgument (vec3Argument (floatArgument (floatArgument (floatArgument)?)?)?)? | neutral entityArgument (vec3Argument (floatArgument (floatArgument (floatArgument)?)?)?)? | player entityArgument (vec3Argument (floatArgument (floatArgument (floatArgument)?)?)?)? | ambient entityArgument (vec3Argument (floatArgument (floatArgument (floatArgument)?)?)?)? | voice entityArgument (vec3Argument (floatArgument (floatArgument (floatArgument)?)?)?)?) ;
reloadRadical : reloadKey ;
recipeRadical : recipeKey (give entityArgument (resourceLocationArgument | Star) | take entityArgument (resourceLocationArgument | Star)) ;
sayRadical : sayKey messageArgument ;
scheduleRadical : scheduleKey (function functionArgument timeArgument ((append | replace))? | clear greedyStringArgument) ;
scoreboardRadical : scoreboardKey (objectives (list | add wordArgument objectiveCriteriaArgument (componentArgument)? | modify objectiveArgument (displayName componentArgument | rendertype (integer | hearts)) | remove objectiveArgument | setdisplay scoreboardSlotArgument (objectiveArgument)?) | players (list (scoreHolderArgument)? | set scoreHolderArgument objectiveArgument integerArgument | get scoreHolderArgument objectiveArgument | add scoreHolderArgument objectiveArgument integerArgument | remove scoreHolderArgument objectiveArgument integerArgument | reset scoreHolderArgument (objectiveArgument)? | enable scoreHolderArgument objectiveArgument | operation scoreHolderArgument objectiveArgument operationArgument scoreHolderArgument objectiveArgument)) ;
seedRadical : seedKey ;
setblockRadical : setblockKey blockPosArgument blockStateArgument ((destroy | keep | replace))? ;
spawnpointRadical : spawnpointKey (entityArgument (blockPosArgument (angleArgument)?)?)? ;
setworldspawnRadical : setworldspawnKey (blockPosArgument (angleArgument)?)? ;
spectateRadical : spectateKey (entityArgument (entityArgument)?)? ;
spreadplayersRadical : spreadplayersKey vec2Argument floatArgument floatArgument (boolArgument entityArgument | under integerArgument boolArgument entityArgument) ;
stopsoundRadical : stopsoundKey entityArgument ((Star resourceLocationArgument | master (resourceLocationArgument)? | music (resourceLocationArgument)? | record (resourceLocationArgument)? | weather (resourceLocationArgument)? | block (resourceLocationArgument)? | hostile (resourceLocationArgument)? | neutral (resourceLocationArgument)? | player (resourceLocationArgument)? | ambient (resourceLocationArgument)? | voice (resourceLocationArgument)?))? ;
summonRadical : summonKey entitySummonArgument (vec3Argument (nbtCompoundTagArgument)?)? ;
tagRadical : tagKey entityArgument (add wordArgument | remove wordArgument | list) ;
teamRadical : teamKey (list (teamArgument)? | add wordArgument (componentArgument)? | remove teamArgument | empty teamArgument | join teamArgument (scoreHolderArgument)? | leave scoreHolderArgument | modify teamArgument (displayNameCamel componentArgument | color colorArgument | friendlyFire boolArgument | seeFriendlyInvisibles boolArgument | nametagVisibility (never | hideForOtherTeams | hideForOwnTeam | always) | deathMessageVisibility (never | hideForOtherTeams | hideForOwnTeam | always) | collisionRule (never | pushOwnTeam | pushOtherTeams | always) | prefix componentArgument | suffix componentArgument)) ;
teammsgRadical : teammsgKey teammsgBody ;
teleportRadical : teleportKey teleportBody ;
tellrawRadical : tellrawKey entityArgument componentArgument ;
timeRadical : timeKey (set (day | noon | night | midnight | timeArgument) | add timeArgument | query (daytime | gametime | day)) ;
titleRadical : titleKey entityArgument (clear | reset | title componentArgument | subtitle componentArgument | actionbar componentArgument | times integerArgument integerArgument integerArgument) ;
triggerRadical : triggerKey objectiveArgument ((add integerArgument | set integerArgument))? ;
weatherRadical : weatherKey (clear (integerArgument)? | rain (integerArgument)? | thunder (integerArgument)?) ;
worldborderRadical : worldborderKey (add doubleArgument (integerArgument)? | set doubleArgument (integerArgument)? | center vec2Argument | damage (amount floatArgument | buffer floatArgument) | get | warning (distance integerArgument | time integerArgument)) ;
jfrRadical : jfrKey (start | stop) ;
banIpRadical : banIpKey wordArgument (messageArgument)? ;
banlistRadical : banlistKey ((ips | players))? ;
banRadical : banKey gameProfileArgument (messageArgument)? ;
deopRadical : deopKey gameProfileArgument ;
opRadical : opKey gameProfileArgument ;
pardonRadical : pardonKey gameProfileArgument ;
pardonIpRadical : pardonIpKey wordArgument ;
perfRadical : perfKey (start | stop) ;
saveAllRadical : saveAllKey (flush)? ;
saveOffRadical : saveOffKey ;
saveOnRadical : saveOnKey ;
setidletimeoutRadical : setidletimeoutKey integerArgument ;
stopRadical : stopKey ;
whitelistRadical : whitelistKey (on | off | list | add gameProfileArgument | remove gameProfileArgument | reload) ;
publishRadical : publishKey (integerArgument)? ;
executeOptions : (run commandLine | keywordIf (block blockPosArgument blockPredicateArgument (executeOptions)? | score scoreHolderArgument objectiveArgument (Equal scoreHolderArgument objectiveArgument (executeOptions)? | LeftAngleBracket scoreHolderArgument objectiveArgument (executeOptions)? | LessThanOrEqualTo scoreHolderArgument objectiveArgument (executeOptions)? | RightAngleBracket scoreHolderArgument objectiveArgument (executeOptions)? | GreaterThanOrEqualTo scoreHolderArgument objectiveArgument (executeOptions)? | matches intRangeArgument (executeOptions)?) | blocks blockPosArgument blockPosArgument blockPosArgument (all (executeOptions)? | masked (executeOptions)?) | entity entityArgument (executeOptions)? | predicate resourceLocationArgument (executeOptions)? | data (entity entityArgument nbtPathArgument (executeOptions)? | block blockPosArgument nbtPathArgument (executeOptions)? | storage resourceLocationArgument nbtPathArgument (executeOptions)?)) | unless (block blockPosArgument blockPredicateArgument (executeOptions)? | score scoreHolderArgument objectiveArgument (Equal scoreHolderArgument objectiveArgument (executeOptions)? | LeftAngleBracket scoreHolderArgument objectiveArgument (executeOptions)? | LessThanOrEqualTo scoreHolderArgument objectiveArgument (executeOptions)? | RightAngleBracket scoreHolderArgument objectiveArgument (executeOptions)? | GreaterThanOrEqualTo scoreHolderArgument objectiveArgument (executeOptions)? | matches intRangeArgument (executeOptions)?) | blocks blockPosArgument blockPosArgument blockPosArgument (all (executeOptions)? | masked (executeOptions)?) | entity entityArgument (executeOptions)? | predicate resourceLocationArgument (executeOptions)? | data (entity entityArgument nbtPathArgument (executeOptions)? | block blockPosArgument nbtPathArgument (executeOptions)? | storage resourceLocationArgument nbtPathArgument (executeOptions)?)) | keywordAs entityArgument executeOptions | atLetter entityArgument executeOptions | store (result (score scoreHolderArgument objectiveArgument executeOptions | bossbar resourceLocationArgument (value executeOptions | max executeOptions) | entity entityArgument nbtPathArgument (keywordInt doubleArgument executeOptions | keywordFloat doubleArgument executeOptions | keywordShort doubleArgument executeOptions | keywordLong doubleArgument executeOptions | keywordDouble doubleArgument executeOptions | keywordByte doubleArgument executeOptions) | block blockPosArgument nbtPathArgument (keywordInt doubleArgument executeOptions | keywordFloat doubleArgument executeOptions | keywordShort doubleArgument executeOptions | keywordLong doubleArgument executeOptions | keywordDouble doubleArgument executeOptions | keywordByte doubleArgument executeOptions) | storage resourceLocationArgument nbtPathArgument (keywordInt doubleArgument executeOptions | keywordFloat doubleArgument executeOptions | keywordShort doubleArgument executeOptions | keywordLong doubleArgument executeOptions | keywordDouble doubleArgument executeOptions | keywordByte doubleArgument executeOptions)) | success (score scoreHolderArgument objectiveArgument executeOptions | bossbar resourceLocationArgument (value executeOptions | max executeOptions) | entity entityArgument nbtPathArgument (keywordInt doubleArgument executeOptions | keywordFloat doubleArgument executeOptions | keywordShort doubleArgument executeOptions | keywordLong doubleArgument executeOptions | keywordDouble doubleArgument executeOptions | keywordByte doubleArgument executeOptions) | block blockPosArgument nbtPathArgument (keywordInt doubleArgument executeOptions | keywordFloat doubleArgument executeOptions | keywordShort doubleArgument executeOptions | keywordLong doubleArgument executeOptions | keywordDouble doubleArgument executeOptions | keywordByte doubleArgument executeOptions) | storage resourceLocationArgument nbtPathArgument (keywordInt doubleArgument executeOptions | keywordFloat doubleArgument executeOptions | keywordShort doubleArgument executeOptions | keywordLong doubleArgument executeOptions | keywordDouble doubleArgument executeOptions | keywordByte doubleArgument executeOptions))) | positioned (vec3Argument executeOptions | keywordAs entityArgument executeOptions) | rotated (rotationArgument executeOptions | keywordAs entityArgument executeOptions) | facing (entity entityArgument entityAnchorArgument executeOptions | vec3Argument executeOptions) | align swizzleArgument executeOptions | anchored entityAnchorArgument executeOptions | keywordIn dimensionArgument executeOptions) ;
experienceBody : (add entityArgument integerArgument ((points | levels))? | set entityArgument integerArgument ((points | levels))? | query entityArgument (points | levels)) ;
msgBody : entityArgument messageArgument ;
teammsgBody : messageArgument ;
teleportBody : (vec3Argument | entityArgument | entityArgument (vec3Argument ((rotationArgument | facing (entity entityArgument (entityAnchorArgument)? | vec3Argument)))? | entityArgument)) ;
xpRadical : xpKey experienceBody ;
tellRadical : tellKey msgBody ;
wRadical : wKey msgBody ;
tmRadical : tmKey teammsgBody ;
tpRadical : tpKey teleportBody ;
