parser grammar MCCommandParser;
options {
    language = CSharp;
    tokenVocab = MCCommandLexer;
}

commands
    : (advancementRadical | attributeRadical | banRadical | banIpRadical | banlistRadical | bossbarRadical | clearRadical | cloneRadical | damageRadical | dataRadical | datapackRadical | debugRadical | defaultgamemodeRadical | deopRadical | dialogRadical | difficultyRadical | effectRadical | enchantRadical | executeRadical | experienceRadical | fetchprofileRadical | fillRadical | fillbiomeRadical | forceloadRadical | functionRadical | gamemodeRadical | gameruleRadical | giveRadical | helpRadical | itemRadical | jfrRadical | kickRadical | killRadical | listRadical | locateRadical | lootRadical | meRadical | msgRadical | opRadical | pardonRadical | pardonIpRadical | particleRadical | perfRadical | placeRadical | playsoundRadical | publishRadical | randomRadical | recipeRadical | reloadRadical | returnRadical | rideRadical | rotateRadical | saveAllRadical | saveOffRadical | saveOnRadical | sayRadical | scheduleRadical | scoreboardRadical | seedRadical | setblockRadical | setidletimeoutRadical | setworldspawnRadical | spawnpointRadical | spectateRadical | spreadplayersRadical | stopRadical | stopsoundRadical | summonRadical | tagRadical | teamRadical | teammsgRadical | teleportRadical | tellRadical | tellrawRadical | testRadical | tickRadical | timeRadical | titleRadical | tmRadical | tpRadical | transferRadical | triggerRadical | versionRadical | wRadical | waypointRadical | weatherRadical | whitelistRadical | worldborderRadical | xpRadical) EOF
    ;

commandLine
    : (advancementRadical | attributeRadical | banRadical | banIpRadical | banlistRadical | bossbarRadical | clearRadical | cloneRadical | damageRadical | dataRadical | datapackRadical | debugRadical | defaultgamemodeRadical | deopRadical | dialogRadical | difficultyRadical | effectRadical | enchantRadical | executeRadical | experienceRadical | fetchprofileRadical | fillRadical | fillbiomeRadical | forceloadRadical | functionRadical | gamemodeRadical | gameruleRadical | giveRadical | helpRadical | itemRadical | jfrRadical | kickRadical | killRadical | listRadical | locateRadical | lootRadical | meRadical | msgRadical | opRadical | pardonRadical | pardonIpRadical | particleRadical | perfRadical | placeRadical | playsoundRadical | publishRadical | randomRadical | recipeRadical | reloadRadical | returnRadical | rideRadical | rotateRadical | saveAllRadical | saveOffRadical | saveOnRadical | sayRadical | scheduleRadical | scoreboardRadical | seedRadical | setblockRadical | setidletimeoutRadical | setworldspawnRadical | spawnpointRadical | spectateRadical | spreadplayersRadical | stopRadical | stopsoundRadical | summonRadical | tagRadical | teamRadical | teammsgRadical | teleportRadical | tellRadical | tellrawRadical | testRadical | tickRadical | timeRadical | titleRadical | tmRadical | tpRadical | transferRadical | triggerRadical | versionRadical | wRadical | waypointRadical | weatherRadical | whitelistRadical | worldborderRadical | xpRadical)
    ;

// Literal keyword rules generated from 1.21.9.json
advancement : AdvancementKey ;
grant : Grant ;
everything : Everything ;
from : From ;
only : Only ;
through : Through ;
until : Until ;
revoke : Revoke ;
attribute : AttributeKey ;
keywordBase : Base ;
get : Get ;
reset : Reset ;
set : Set ;
modifier : Modifier ;
add : Add ;
add_multiplied_base : AddMultipliedBase ;
add_multiplied_total : AddMultipliedTotal ;
add_value : AddValue ;
remove : Remove ;
value : Value ;
ban : BanKey ;
banIp : BanIpKey ;
banlist : BanlistKey ;
ips : Ips ;
players : Players ;
bossbar : BossbarKey ;
max : Max ;
visible : Visible ;
list : ListKey ;
color : Color ;
blue : Blue ;
green : Green ;
pink : Pink ;
purple : Purple ;
red : Red ;
white : White ;
yellow : Yellow ;
name : Name ;
style : Style ;
notched_10 : Notched10 ;
notched_12 : Notched12 ;
notched_20 : Notched20 ;
notched_6 : Notched6 ;
progress : Progress ;
clear : ClearKey ;
clone : CloneKey ;
filtered : Filtered ;
force : Force ;
move : Move ;
normal : Normal ;
masked : Masked ;
replace : Replace ;
strict : Strict ;
to : To ;
damage : DamageKey ;
atLetter : AtLetter ;
by : By ;
data : DataKey ;
block : Block ;
entity : Entity ;
storage : Storage ;
merge : Merge ;
modify : Modify ;
append : Append ;
keywordString : StringKey ;
insert : Insert ;
prepend : Prepend ;
datapack : DatapackKey ;
create : Create ;
disable : Disable ;
enable : Enable ;
after : After ;
before : Before ;
first : First ;
last : Last ;
available : Available ;
enabled : Enabled ;
debug : DebugKey ;
function : FunctionKey ;
start : Start ;
stop : Stop ;
defaultgamemode : DefaultgamemodeKey ;
deop : DeopKey ;
dialog : DialogKey ;
show : Show ;
difficulty : DifficultyKey ;
easy : Easy ;
hard : Hard ;
peaceful : Peaceful ;
effect : EffectKey ;
give : GiveKey ;
infinite : Infinite ;
enchant : EnchantKey ;
execute : ExecuteKey ;
align : Align ;
anchored : Anchored ;
keywordAs : As ;
facing : Facing ;
keywordIf : If ;
biome : Biome ;
blocks : Blocks ;
all : All ;
dimension : Dimension ;
items : Items ;
loaded : Loaded ;
predicate : Predicate ;
score : Score ;
matches : Matches ;
keywordIn : In ;
on : On ;
attacker : Attacker ;
controller : Controller ;
leasher : Leasher ;
origin : Origin ;
owner : Owner ;
passengers : Passengers ;
target : Target ;
vehicle : Vehicle ;
positioned : Positioned ;
over : Over ;
rotated : Rotated ;
run : Run ;
store : Store ;
result : Result ;
keywordByte : ByteKey ;
keywordDouble : DoubleKey ;
keywordFloat : FloatKey ;
keywordInt : IntKey ;
keywordLong : LongKey ;
keywordShort : ShortKey ;
success : Success ;
summon : SummonKey ;
unless : Unless ;
experience : ExperienceKey ;
levels : Levels ;
points : Points ;
query : Query ;
fetchprofile : FetchprofileKey ;
id : Id ;
fill : FillKey ;
destroy : Destroy ;
hollow : Hollow ;
keep : Keep ;
outline : Outline ;
fillbiome : FillbiomeKey ;
forceload : ForceloadKey ;
with : With ;
gamemode : GamemodeKey ;
gamerule : GameruleKey ;
allowEnteringNetherUsingPortals : AllowEnteringNetherUsingPortals ;
allowFireTicksAwayFromPlayer : AllowFireTicksAwayFromPlayer ;
announceAdvancements : AnnounceAdvancements ;
blockExplosionDropDecay : BlockExplosionDropDecay ;
commandBlockOutput : CommandBlockOutput ;
commandBlocksEnabled : CommandBlocksEnabled ;
commandModificationBlockLimit : CommandModificationBlockLimit ;
disableElytraMovementCheck : DisableElytraMovementCheck ;
disablePlayerMovementCheck : DisablePlayerMovementCheck ;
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
doVinesSpread : DoVinesSpread ;
doWardenSpawning : DoWardenSpawning ;
doWeatherCycle : DoWeatherCycle ;
drowningDamage : DrowningDamage ;
enderPearlsVanishOnDeath : EnderPearlsVanishOnDeath ;
fallDamage : FallDamage ;
fireDamage : FireDamage ;
forgiveDeadPlayers : ForgiveDeadPlayers ;
freezeDamage : FreezeDamage ;
globalSoundEvents : GlobalSoundEvents ;
keepInventory : KeepInventory ;
lavaSourceConversion : LavaSourceConversion ;
locatorBar : LocatorBar ;
logAdminCommands : LogAdminCommands ;
maxCommandChainLength : MaxCommandChainLength ;
maxCommandForkCount : MaxCommandForkCount ;
maxEntityCramming : MaxEntityCramming ;
minecartMaxSpeed : MinecartMaxSpeed ;
mobExplosionDropDecay : MobExplosionDropDecay ;
mobGriefing : MobGriefing ;
naturalRegeneration : NaturalRegeneration ;
playersNetherPortalCreativeDelay : PlayersNetherPortalCreativeDelay ;
playersNetherPortalDefaultDelay : PlayersNetherPortalDefaultDelay ;
playersSleepingPercentage : PlayersSleepingPercentage ;
projectilesCanBreakBlocks : ProjectilesCanBreakBlocks ;
pvp : Pvp ;
randomTickSpeed : RandomTickSpeed ;
reducedDebugInfo : ReducedDebugInfo ;
sendCommandFeedback : SendCommandFeedback ;
showDeathMessages : ShowDeathMessages ;
snowAccumulationHeight : SnowAccumulationHeight ;
spawnMonsters : SpawnMonsters ;
spawnRadius : SpawnRadius ;
spawnerBlocksEnabled : SpawnerBlocksEnabled ;
spectatorsGenerateChunks : SpectatorsGenerateChunks ;
tntExplodes : TntExplodes ;
tntExplosionDropDecay : TntExplosionDropDecay ;
universalAnger : UniversalAnger ;
waterSourceConversion : WaterSourceConversion ;
help : HelpKey ;
item : ItemKey ;
jfr : JfrKey ;
kick : KickKey ;
kill : KillKey ;
uuids : Uuids ;
locate : LocateKey ;
poi : Poi ;
structure : Structure ;
loot : LootKey ;
fish : Fish ;
mainhand : Mainhand ;
offhand : Offhand ;
mine : Mine ;
spawn : Spawn ;
me : MeKey ;
msg : MsgKey ;
op : OpKey ;
pardon : PardonKey ;
pardonIp : PardonIpKey ;
particle : ParticleKey ;
perf : PerfKey ;
place : PlaceKey ;
feature : Feature ;
jigsaw : Jigsaw ;
template : Template ;
playsound : PlaysoundKey ;
ambient : Ambient ;
hostile : Hostile ;
master : Master ;
music : Music ;
neutral : Neutral ;
player : Player ;
record : Record ;
ui : Ui ;
voice : Voice ;
weather : WeatherKey ;
publish : PublishKey ;
random : RandomKey ;
roll : Roll ;
recipe : RecipeKey ;
take : Take ;
reload : ReloadKey ;
keywordReturn : ReturnKey ;
fail : Fail ;
ride : RideKey ;
dismount : Dismount ;
mount : Mount ;
rotate : RotateKey ;
saveAll : SaveAllKey ;
flush : Flush ;
saveOff : SaveOffKey ;
saveOn : SaveOnKey ;
say : SayKey ;
schedule : ScheduleKey ;
scoreboard : ScoreboardKey ;
objectives : Objectives ;
displayautoupdate : Displayautoupdate ;
displayName : DisplayName ;
numberformat : Numberformat ;
blank : Blank ;
keywordFixed : Fixed ;
styled : Styled ;
rendertype : Rendertype ;
hearts : Hearts ;
integer : Integer ;
setdisplay : Setdisplay ;
display : Display ;
operation : Operation ;
seed : SeedKey ;
setblock : SetblockKey ;
setidletimeout : SetidletimeoutKey ;
setworldspawn : SetworldspawnKey ;
spawnpoint : SpawnpointKey ;
spectate : SpectateKey ;
spreadplayers : SpreadplayersKey ;
under : Under ;
stopsound : StopsoundKey ;
tag : TagKey ;
team : TeamKey ;
empty : Empty ;
join : Join ;
leave : Leave ;
collisionRule : CollisionRule ;
always : Always ;
never : Never ;
pushOtherTeams : PushOtherTeams ;
pushOwnTeam : PushOwnTeam ;
deathMessageVisibility : DeathMessageVisibility ;
hideForOtherTeams : HideForOtherTeams ;
hideForOwnTeam : HideForOwnTeam ;
displayNameCamel : DisplayNameCamel ;
friendlyFire : FriendlyFire ;
nametagVisibility : NametagVisibility ;
prefix : Prefix ;
seeFriendlyInvisibles : SeeFriendlyInvisibles ;
suffix : Suffix ;
teammsg : TeammsgKey ;
teleport : TeleportKey ;
tell : TellKey ;
tellraw : TellrawKey ;
test : TestKey ;
clearall : Clearall ;
clearthat : Clearthat ;
clearthese : Clearthese ;
pos : Pos ;
resetclosest : Resetclosest ;
resetthat : Resetthat ;
resetthese : Resetthese ;
runclosest : Runclosest ;
runfailed : Runfailed ;
runmultiple : Runmultiple ;
runthat : Runthat ;
runthese : Runthese ;
verify : Verify ;
tick : TickKey ;
freeze : Freeze ;
rate : Rate ;
sprint : Sprint ;
step : Step ;
unfreeze : Unfreeze ;
time : TimeKey ;
day : Day ;
daytime : Daytime ;
gametime : Gametime ;
midnight : Midnight ;
night : Night ;
noon : Noon ;
title : TitleKey ;
actionbar : Actionbar ;
subtitle : Subtitle ;
times : Times ;
tm : TmKey ;
tp : TpKey ;
transfer : TransferKey ;
trigger : TriggerKey ;
version : VersionKey ;
w : WKey ;
waypoint : WaypointKey ;
hex : Hex ;
rain : Rain ;
thunder : Thunder ;
whitelist : WhitelistKey ;
off : Off ;
worldborder : WorldborderKey ;
center : Center ;
amount : Amount ;
buffer : Buffer ;
warning : Warning ;
distance : Distance ;
xp : XpKey ;

keywordValue
    : advancement
    | grant
    | everything
    | from
    | only
    | through
    | until
    | revoke
    | attribute
    | keywordBase
    | get
    | reset
    | set
    | modifier
    | add
    | add_multiplied_base
    | add_multiplied_total
    | add_value
    | remove
    | value
    | ban
    | banIp
    | banlist
    | ips
    | players
    | bossbar
    | max
    | visible
    | list
    | color
    | blue
    | green
    | pink
    | purple
    | red
    | white
    | yellow
    | name
    | style
    | notched_10
    | notched_12
    | notched_20
    | notched_6
    | progress
    | clear
    | clone
    | filtered
    | force
    | move
    | normal
    | masked
    | replace
    | strict
    | to
    | damage
    | atLetter
    | by
    | data
    | block
    | entity
    | storage
    | merge
    | modify
    | append
    | keywordString
    | insert
    | prepend
    | datapack
    | create
    | disable
    | enable
    | after
    | before
    | first
    | last
    | available
    | enabled
    | debug
    | function
    | start
    | stop
    | defaultgamemode
    | deop
    | dialog
    | show
    | difficulty
    | easy
    | hard
    | peaceful
    | effect
    | give
    | infinite
    | enchant
    | execute
    | align
    | anchored
    | keywordAs
    | facing
    | keywordIf
    | biome
    | blocks
    | all
    | dimension
    | items
    | loaded
    | predicate
    | score
    | matches
    | keywordIn
    | on
    | attacker
    | controller
    | leasher
    | origin
    | owner
    | passengers
    | target
    | vehicle
    | positioned
    | over
    | rotated
    | run
    | store
    | result
    | keywordByte
    | keywordDouble
    | keywordFloat
    | keywordInt
    | keywordLong
    | keywordShort
    | success
    | summon
    | unless
    | experience
    | levels
    | points
    | query
    | fetchprofile
    | id
    | fill
    | destroy
    | hollow
    | keep
    | outline
    | fillbiome
    | forceload
    | with
    | gamemode
    | gamerule
    | allowEnteringNetherUsingPortals
    | allowFireTicksAwayFromPlayer
    | announceAdvancements
    | blockExplosionDropDecay
    | commandBlockOutput
    | commandBlocksEnabled
    | commandModificationBlockLimit
    | disableElytraMovementCheck
    | disablePlayerMovementCheck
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
    | doVinesSpread
    | doWardenSpawning
    | doWeatherCycle
    | drowningDamage
    | enderPearlsVanishOnDeath
    | fallDamage
    | fireDamage
    | forgiveDeadPlayers
    | freezeDamage
    | globalSoundEvents
    | keepInventory
    | lavaSourceConversion
    | locatorBar
    | logAdminCommands
    | maxCommandChainLength
    | maxCommandForkCount
    | maxEntityCramming
    | minecartMaxSpeed
    | mobExplosionDropDecay
    | mobGriefing
    | naturalRegeneration
    | playersNetherPortalCreativeDelay
    | playersNetherPortalDefaultDelay
    | playersSleepingPercentage
    | projectilesCanBreakBlocks
    | pvp
    | randomTickSpeed
    | reducedDebugInfo
    | sendCommandFeedback
    | showDeathMessages
    | snowAccumulationHeight
    | spawnMonsters
    | spawnRadius
    | spawnerBlocksEnabled
    | spectatorsGenerateChunks
    | tntExplodes
    | tntExplosionDropDecay
    | universalAnger
    | waterSourceConversion
    | help
    | item
    | jfr
    | kick
    | kill
    | uuids
    | locate
    | poi
    | structure
    | loot
    | fish
    | mainhand
    | offhand
    | mine
    | spawn
    | me
    | msg
    | op
    | pardon
    | pardonIp
    | particle
    | perf
    | place
    | feature
    | jigsaw
    | template
    | playsound
    | ambient
    | hostile
    | master
    | music
    | neutral
    | player
    | record
    | ui
    | voice
    | weather
    | publish
    | random
    | roll
    | recipe
    | take
    | reload
    | keywordReturn
    | fail
    | ride
    | dismount
    | mount
    | rotate
    | saveAll
    | flush
    | saveOff
    | saveOn
    | say
    | schedule
    | scoreboard
    | objectives
    | displayautoupdate
    | displayName
    | numberformat
    | blank
    | keywordFixed
    | styled
    | rendertype
    | hearts
    | integer
    | setdisplay
    | display
    | operation
    | seed
    | setblock
    | setidletimeout
    | setworldspawn
    | spawnpoint
    | spectate
    | spreadplayers
    | under
    | stopsound
    | tag
    | team
    | empty
    | join
    | leave
    | collisionRule
    | always
    | never
    | pushOtherTeams
    | pushOwnTeam
    | deathMessageVisibility
    | hideForOtherTeams
    | hideForOwnTeam
    | displayNameCamel
    | friendlyFire
    | nametagVisibility
    | prefix
    | seeFriendlyInvisibles
    | suffix
    | teammsg
    | teleport
    | tell
    | tellraw
    | test
    | clearall
    | clearthat
    | clearthese
    | pos
    | resetclosest
    | resetthat
    | resetthese
    | runclosest
    | runfailed
    | runmultiple
    | runthat
    | runthese
    | verify
    | tick
    | freeze
    | rate
    | sprint
    | step
    | unfreeze
    | time
    | day
    | daytime
    | gametime
    | midnight
    | night
    | noon
    | title
    | actionbar
    | subtitle
    | times
    | tm
    | tp
    | transfer
    | trigger
    | version
    | w
    | waypoint
    | hex
    | rain
    | thunder
    | whitelist
    | off
    | worldborder
    | center
    | amount
    | buffer
    | warning
    | distance
    | xp
    ;

advancementKey : AdvancementKey ;
attributeKey : AttributeKey ;
banKey : BanKey ;
banIpKey : BanIpKey ;
banlistKey : BanlistKey ;
bossbarKey : BossbarKey ;
clearKey : ClearKey ;
cloneKey : CloneKey ;
damageKey : DamageKey ;
dataKey : DataKey ;
datapackKey : DatapackKey ;
debugKey : DebugKey ;
defaultgamemodeKey : DefaultgamemodeKey ;
deopKey : DeopKey ;
dialogKey : DialogKey ;
difficultyKey : DifficultyKey ;
effectKey : EffectKey ;
enchantKey : EnchantKey ;
executeKey : ExecuteKey ;
experienceKey : ExperienceKey ;
fetchprofileKey : FetchprofileKey ;
fillKey : FillKey ;
fillbiomeKey : FillbiomeKey ;
forceloadKey : ForceloadKey ;
functionKey : FunctionKey ;
gamemodeKey : GamemodeKey ;
gameruleKey : GameruleKey ;
giveKey : GiveKey ;
helpKey : HelpKey ;
itemKey : ItemKey ;
jfrKey : JfrKey ;
kickKey : KickKey ;
killKey : KillKey ;
listKey : ListKey ;
locateKey : LocateKey ;
lootKey : LootKey ;
meKey : MeKey ;
msgKey : MsgKey ;
opKey : OpKey ;
pardonKey : PardonKey ;
pardonIpKey : PardonIpKey ;
particleKey : ParticleKey ;
perfKey : PerfKey ;
placeKey : PlaceKey ;
playsoundKey : PlaysoundKey ;
publishKey : PublishKey ;
randomKey : RandomKey ;
recipeKey : RecipeKey ;
reloadKey : ReloadKey ;
returnKey : ReturnKey ;
rideKey : RideKey ;
rotateKey : RotateKey ;
saveAllKey : SaveAllKey ;
saveOffKey : SaveOffKey ;
saveOnKey : SaveOnKey ;
sayKey : SayKey ;
scheduleKey : ScheduleKey ;
scoreboardKey : ScoreboardKey ;
seedKey : SeedKey ;
setblockKey : SetblockKey ;
setidletimeoutKey : SetidletimeoutKey ;
setworldspawnKey : SetworldspawnKey ;
spawnpointKey : SpawnpointKey ;
spectateKey : SpectateKey ;
spreadplayersKey : SpreadplayersKey ;
stopKey : Stop ;
stopsoundKey : StopsoundKey ;
summonKey : SummonKey ;
tagKey : TagKey ;
teamKey : TeamKey ;
teammsgKey : TeammsgKey ;
teleportKey : TeleportKey ;
tellKey : TellKey ;
tellrawKey : TellrawKey ;
testKey : TestKey ;
tickKey : TickKey ;
timeKey : TimeKey ;
titleKey : TitleKey ;
tmKey : TmKey ;
tpKey : TpKey ;
transferKey : TransferKey ;
triggerKey : TriggerKey ;
versionKey : VersionKey ;
wKey : WKey ;
waypointKey : WaypointKey ;
weatherKey : WeatherKey ;
whitelistKey : WhitelistKey ;
worldborderKey : WorldborderKey ;
xpKey : XpKey ;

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
colorArgument : wordValue ;
itemSlotsArgument : slotSourceArgument ;
resourceKeyArgument : resourceIdValue ;
resourceOrTagKeyArgument : resourceIdValue ;

// Command rules generated from 1.21.9.json
advancementRadical : advancementKey (grant entityArgument (everything | from resourceKeyArgument | only resourceKeyArgument (greedyStringArgument)? | through resourceKeyArgument | until resourceKeyArgument) | revoke entityArgument (everything | from resourceKeyArgument | only resourceKeyArgument (greedyStringArgument)? | through resourceKeyArgument | until resourceKeyArgument)) ;
attributeRadical : attributeKey entityArgument resourceArgument (keywordBase (get (doubleArgument)? | reset | set doubleArgument) | get (doubleArgument)? | modifier (add resourceLocationArgument doubleArgument (add_multiplied_base | add_multiplied_total | add_value) | remove resourceLocationArgument | value get resourceLocationArgument (doubleArgument)?)) ;
banRadical : banKey gameProfileArgument (messageArgument)? ;
banIpRadical : banIpKey wordArgument (messageArgument)? ;
banlistRadical : banlistKey ((ips | players))? ;
bossbarRadical : bossbarKey (add resourceLocationArgument componentArgument | get resourceLocationArgument (max | players | value | visible) | list | remove resourceLocationArgument | set resourceLocationArgument (color (blue | green | pink | purple | red | white | yellow) | max integerArgument | name componentArgument | players (entityArgument)? | style (notched_10 | notched_12 | notched_20 | notched_6 | progress) | value integerArgument | visible boolArgument)) ;
clearRadical : clearKey (entityArgument (itemPredicateArgument (integerArgument)?)?)? ;
cloneRadical : cloneKey (blockPosArgument blockPosArgument (blockPosArgument ((filtered blockPredicateArgument ((force | move | normal))? | masked ((force | move | normal))? | replace ((force | move | normal))? | strict ((filtered blockPredicateArgument ((force | move | normal))? | masked ((force | move | normal))? | replace ((force | move | normal))?))?))? | to dimensionArgument blockPosArgument ((filtered blockPredicateArgument ((force | move | normal))? | masked ((force | move | normal))? | replace ((force | move | normal))? | strict ((filtered blockPredicateArgument ((force | move | normal))? | masked ((force | move | normal))? | replace ((force | move | normal))?))?))?) | from dimensionArgument blockPosArgument blockPosArgument (blockPosArgument ((filtered blockPredicateArgument ((force | move | normal))? | masked ((force | move | normal))? | replace ((force | move | normal))? | strict ((filtered blockPredicateArgument ((force | move | normal))? | masked ((force | move | normal))? | replace ((force | move | normal))?))?))? | to dimensionArgument blockPosArgument ((filtered blockPredicateArgument ((force | move | normal))? | masked ((force | move | normal))? | replace ((force | move | normal))? | strict ((filtered blockPredicateArgument ((force | move | normal))? | masked ((force | move | normal))? | replace ((force | move | normal))?))?))?)) ;
damageRadical : damageKey entityArgument floatArgument (resourceArgument ((atLetter vec3Argument | by entityArgument (from entityArgument)?))?)? ;
dataRadical : dataKey (get (block blockPosArgument (nbtPathArgument (doubleArgument)?)? | entity entityArgument (nbtPathArgument (doubleArgument)?)? | storage resourceLocationArgument (nbtPathArgument (doubleArgument)?)?) | merge (block blockPosArgument nbtCompoundTagArgument | entity entityArgument nbtCompoundTagArgument | storage resourceLocationArgument nbtCompoundTagArgument) | modify (block blockPosArgument nbtPathArgument (append (from (block blockPosArgument (nbtPathArgument)? | entity entityArgument (nbtPathArgument)? | storage resourceLocationArgument (nbtPathArgument)?) | keywordString (block blockPosArgument (nbtPathArgument (integerArgument (integerArgument)?)?)? | entity entityArgument (nbtPathArgument (integerArgument (integerArgument)?)?)? | storage resourceLocationArgument (nbtPathArgument (integerArgument (integerArgument)?)?)?) | value nbtTagArgument) | insert integerArgument (from (block blockPosArgument (nbtPathArgument)? | entity entityArgument (nbtPathArgument)? | storage resourceLocationArgument (nbtPathArgument)?) | keywordString (block blockPosArgument (nbtPathArgument (integerArgument (integerArgument)?)?)? | entity entityArgument (nbtPathArgument (integerArgument (integerArgument)?)?)? | storage resourceLocationArgument (nbtPathArgument (integerArgument (integerArgument)?)?)?) | value nbtTagArgument) | merge (from (block blockPosArgument (nbtPathArgument)? | entity entityArgument (nbtPathArgument)? | storage resourceLocationArgument (nbtPathArgument)?) | keywordString (block blockPosArgument (nbtPathArgument (integerArgument (integerArgument)?)?)? | entity entityArgument (nbtPathArgument (integerArgument (integerArgument)?)?)? | storage resourceLocationArgument (nbtPathArgument (integerArgument (integerArgument)?)?)?) | value nbtTagArgument) | prepend (from (block blockPosArgument (nbtPathArgument)? | entity entityArgument (nbtPathArgument)? | storage resourceLocationArgument (nbtPathArgument)?) | keywordString (block blockPosArgument (nbtPathArgument (integerArgument (integerArgument)?)?)? | entity entityArgument (nbtPathArgument (integerArgument (integerArgument)?)?)? | storage resourceLocationArgument (nbtPathArgument (integerArgument (integerArgument)?)?)?) | value nbtTagArgument) | set (from (block blockPosArgument (nbtPathArgument)? | entity entityArgument (nbtPathArgument)? | storage resourceLocationArgument (nbtPathArgument)?) | keywordString (block blockPosArgument (nbtPathArgument (integerArgument (integerArgument)?)?)? | entity entityArgument (nbtPathArgument (integerArgument (integerArgument)?)?)? | storage resourceLocationArgument (nbtPathArgument (integerArgument (integerArgument)?)?)?) | value nbtTagArgument)) | entity entityArgument nbtPathArgument (append (from (block blockPosArgument (nbtPathArgument)? | entity entityArgument (nbtPathArgument)? | storage resourceLocationArgument (nbtPathArgument)?) | keywordString (block blockPosArgument (nbtPathArgument (integerArgument (integerArgument)?)?)? | entity entityArgument (nbtPathArgument (integerArgument (integerArgument)?)?)? | storage resourceLocationArgument (nbtPathArgument (integerArgument (integerArgument)?)?)?) | value nbtTagArgument) | insert integerArgument (from (block blockPosArgument (nbtPathArgument)? | entity entityArgument (nbtPathArgument)? | storage resourceLocationArgument (nbtPathArgument)?) | keywordString (block blockPosArgument (nbtPathArgument (integerArgument (integerArgument)?)?)? | entity entityArgument (nbtPathArgument (integerArgument (integerArgument)?)?)? | storage resourceLocationArgument (nbtPathArgument (integerArgument (integerArgument)?)?)?) | value nbtTagArgument) | merge (from (block blockPosArgument (nbtPathArgument)? | entity entityArgument (nbtPathArgument)? | storage resourceLocationArgument (nbtPathArgument)?) | keywordString (block blockPosArgument (nbtPathArgument (integerArgument (integerArgument)?)?)? | entity entityArgument (nbtPathArgument (integerArgument (integerArgument)?)?)? | storage resourceLocationArgument (nbtPathArgument (integerArgument (integerArgument)?)?)?) | value nbtTagArgument) | prepend (from (block blockPosArgument (nbtPathArgument)? | entity entityArgument (nbtPathArgument)? | storage resourceLocationArgument (nbtPathArgument)?) | keywordString (block blockPosArgument (nbtPathArgument (integerArgument (integerArgument)?)?)? | entity entityArgument (nbtPathArgument (integerArgument (integerArgument)?)?)? | storage resourceLocationArgument (nbtPathArgument (integerArgument (integerArgument)?)?)?) | value nbtTagArgument) | set (from (block blockPosArgument (nbtPathArgument)? | entity entityArgument (nbtPathArgument)? | storage resourceLocationArgument (nbtPathArgument)?) | keywordString (block blockPosArgument (nbtPathArgument (integerArgument (integerArgument)?)?)? | entity entityArgument (nbtPathArgument (integerArgument (integerArgument)?)?)? | storage resourceLocationArgument (nbtPathArgument (integerArgument (integerArgument)?)?)?) | value nbtTagArgument)) | storage resourceLocationArgument nbtPathArgument (append (from (block blockPosArgument (nbtPathArgument)? | entity entityArgument (nbtPathArgument)? | storage resourceLocationArgument (nbtPathArgument)?) | keywordString (block blockPosArgument (nbtPathArgument (integerArgument (integerArgument)?)?)? | entity entityArgument (nbtPathArgument (integerArgument (integerArgument)?)?)? | storage resourceLocationArgument (nbtPathArgument (integerArgument (integerArgument)?)?)?) | value nbtTagArgument) | insert integerArgument (from (block blockPosArgument (nbtPathArgument)? | entity entityArgument (nbtPathArgument)? | storage resourceLocationArgument (nbtPathArgument)?) | keywordString (block blockPosArgument (nbtPathArgument (integerArgument (integerArgument)?)?)? | entity entityArgument (nbtPathArgument (integerArgument (integerArgument)?)?)? | storage resourceLocationArgument (nbtPathArgument (integerArgument (integerArgument)?)?)?) | value nbtTagArgument) | merge (from (block blockPosArgument (nbtPathArgument)? | entity entityArgument (nbtPathArgument)? | storage resourceLocationArgument (nbtPathArgument)?) | keywordString (block blockPosArgument (nbtPathArgument (integerArgument (integerArgument)?)?)? | entity entityArgument (nbtPathArgument (integerArgument (integerArgument)?)?)? | storage resourceLocationArgument (nbtPathArgument (integerArgument (integerArgument)?)?)?) | value nbtTagArgument) | prepend (from (block blockPosArgument (nbtPathArgument)? | entity entityArgument (nbtPathArgument)? | storage resourceLocationArgument (nbtPathArgument)?) | keywordString (block blockPosArgument (nbtPathArgument (integerArgument (integerArgument)?)?)? | entity entityArgument (nbtPathArgument (integerArgument (integerArgument)?)?)? | storage resourceLocationArgument (nbtPathArgument (integerArgument (integerArgument)?)?)?) | value nbtTagArgument) | set (from (block blockPosArgument (nbtPathArgument)? | entity entityArgument (nbtPathArgument)? | storage resourceLocationArgument (nbtPathArgument)?) | keywordString (block blockPosArgument (nbtPathArgument (integerArgument (integerArgument)?)?)? | entity entityArgument (nbtPathArgument (integerArgument (integerArgument)?)?)? | storage resourceLocationArgument (nbtPathArgument (integerArgument (integerArgument)?)?)?) | value nbtTagArgument))) | remove (block blockPosArgument nbtPathArgument | entity entityArgument nbtPathArgument | storage resourceLocationArgument nbtPathArgument)) ;
datapackRadical : datapackKey (create quotedStringArgument componentArgument | disable quotedStringArgument | enable quotedStringArgument ((after quotedStringArgument | before quotedStringArgument | first | last))? | list ((available | enabled))?) ;
debugRadical : debugKey (function functionArgument | start | stop) ;
defaultgamemodeRadical : defaultgamemodeKey gamemodeArgument ;
deopRadical : deopKey gameProfileArgument ;
dialogRadical : dialogKey (clear entityArgument | show entityArgument dialogArgument) ;
difficultyRadical : difficultyKey ((easy | hard | normal | peaceful))? ;
effectRadical : effectKey (clear (entityArgument (resourceArgument)?)? | give entityArgument resourceArgument ((infinite (integerArgument (boolArgument)?)? | integerArgument (integerArgument (boolArgument)?)?))?) ;
enchantRadical : enchantKey entityArgument resourceArgument (integerArgument)? ;
executeRadical : executeKey executeOptions ;
experienceRadical : experienceKey experienceBody ;
fetchprofileRadical : fetchprofileKey (id uuidArgument | name greedyStringArgument) ;
fillRadical : fillKey blockPosArgument blockPosArgument blockStateArgument ((destroy | hollow | keep | outline | replace (blockPredicateArgument ((destroy | hollow | outline | strict))?)? | strict))? ;
fillbiomeRadical : fillbiomeKey blockPosArgument blockPosArgument resourceArgument (replace resourceOrTagArgument)? ;
forceloadRadical : forceloadKey (add columnPosArgument (columnPosArgument)? | query (columnPosArgument)? | remove (all | columnPosArgument (columnPosArgument)?)) ;
functionRadical : functionKey functionArgument ((nbtCompoundTagArgument | with (block blockPosArgument (nbtPathArgument)? | entity entityArgument (nbtPathArgument)? | storage resourceLocationArgument (nbtPathArgument)?)))? ;
gamemodeRadical : gamemodeKey gamemodeArgument (entityArgument)? ;
gameruleRadical : gameruleKey (allowEnteringNetherUsingPortals (boolArgument)? | allowFireTicksAwayFromPlayer (boolArgument)? | announceAdvancements (boolArgument)? | blockExplosionDropDecay (boolArgument)? | commandBlockOutput (boolArgument)? | commandBlocksEnabled (boolArgument)? | commandModificationBlockLimit (integerArgument)? | disableElytraMovementCheck (boolArgument)? | disablePlayerMovementCheck (boolArgument)? | disableRaids (boolArgument)? | doDaylightCycle (boolArgument)? | doEntityDrops (boolArgument)? | doFireTick (boolArgument)? | doImmediateRespawn (boolArgument)? | doInsomnia (boolArgument)? | doLimitedCrafting (boolArgument)? | doMobLoot (boolArgument)? | doMobSpawning (boolArgument)? | doPatrolSpawning (boolArgument)? | doTileDrops (boolArgument)? | doTraderSpawning (boolArgument)? | doVinesSpread (boolArgument)? | doWardenSpawning (boolArgument)? | doWeatherCycle (boolArgument)? | drowningDamage (boolArgument)? | enderPearlsVanishOnDeath (boolArgument)? | fallDamage (boolArgument)? | fireDamage (boolArgument)? | forgiveDeadPlayers (boolArgument)? | freezeDamage (boolArgument)? | globalSoundEvents (boolArgument)? | keepInventory (boolArgument)? | lavaSourceConversion (boolArgument)? | locatorBar (boolArgument)? | logAdminCommands (boolArgument)? | maxCommandChainLength (integerArgument)? | maxCommandForkCount (integerArgument)? | maxEntityCramming (integerArgument)? | minecartMaxSpeed (integerArgument)? | mobExplosionDropDecay (boolArgument)? | mobGriefing (boolArgument)? | naturalRegeneration (boolArgument)? | playersNetherPortalCreativeDelay (integerArgument)? | playersNetherPortalDefaultDelay (integerArgument)? | playersSleepingPercentage (integerArgument)? | projectilesCanBreakBlocks (boolArgument)? | pvp (boolArgument)? | randomTickSpeed (integerArgument)? | reducedDebugInfo (boolArgument)? | sendCommandFeedback (boolArgument)? | showDeathMessages (boolArgument)? | snowAccumulationHeight (integerArgument)? | spawnMonsters (boolArgument)? | spawnRadius (integerArgument)? | spawnerBlocksEnabled (boolArgument)? | spectatorsGenerateChunks (boolArgument)? | tntExplodes (boolArgument)? | tntExplosionDropDecay (boolArgument)? | universalAnger (boolArgument)? | waterSourceConversion (boolArgument)?) ;
giveRadical : giveKey entityArgument itemStackArgument (integerArgument)? ;
helpRadical : helpKey (greedyStringArgument)? ;
itemRadical : itemKey (modify (block blockPosArgument itemSlotArgument lootModifierArgument | entity entityArgument itemSlotArgument lootModifierArgument) | replace (block blockPosArgument itemSlotArgument (from (block blockPosArgument itemSlotArgument (lootModifierArgument)? | entity entityArgument itemSlotArgument (lootModifierArgument)?) | with itemStackArgument (integerArgument)?) | entity entityArgument itemSlotArgument (from (block blockPosArgument itemSlotArgument (lootModifierArgument)? | entity entityArgument itemSlotArgument (lootModifierArgument)?) | with itemStackArgument (integerArgument)?))) ;
jfrRadical : jfrKey (start | stop) ;
kickRadical : kickKey entityArgument (messageArgument)? ;
killRadical : killKey (entityArgument)? ;
listRadical : listKey (uuids)? ;
locateRadical : locateKey (biome resourceOrTagArgument | poi resourceOrTagArgument | structure resourceOrTagKeyArgument) ;
lootRadical : lootKey (give entityArgument (fish lootTableArgument blockPosArgument ((mainhand | offhand | itemStackArgument))? | kill entityArgument | loot lootTableArgument | mine blockPosArgument ((mainhand | offhand | itemStackArgument))?) | insert blockPosArgument (fish lootTableArgument blockPosArgument ((mainhand | offhand | itemStackArgument))? | kill entityArgument | loot lootTableArgument | mine blockPosArgument ((mainhand | offhand | itemStackArgument))?) | replace (block blockPosArgument itemSlotArgument (integerArgument (fish lootTableArgument blockPosArgument ((mainhand | offhand | itemStackArgument))? | kill entityArgument | loot lootTableArgument | mine blockPosArgument ((mainhand | offhand | itemStackArgument))?) | fish lootTableArgument blockPosArgument ((mainhand | offhand | itemStackArgument))? | kill entityArgument | loot lootTableArgument | mine blockPosArgument ((mainhand | offhand | itemStackArgument))?) | entity entityArgument itemSlotArgument (integerArgument (fish lootTableArgument blockPosArgument ((mainhand | offhand | itemStackArgument))? | kill entityArgument | loot lootTableArgument | mine blockPosArgument ((mainhand | offhand | itemStackArgument))?) | fish lootTableArgument blockPosArgument ((mainhand | offhand | itemStackArgument))? | kill entityArgument | loot lootTableArgument | mine blockPosArgument ((mainhand | offhand | itemStackArgument))?)) | spawn vec3Argument (fish lootTableArgument blockPosArgument ((mainhand | offhand | itemStackArgument))? | kill entityArgument | loot lootTableArgument | mine blockPosArgument ((mainhand | offhand | itemStackArgument))?)) ;
meRadical : meKey messageArgument ;
msgRadical : msgKey msgBody ;
opRadical : opKey gameProfileArgument ;
pardonRadical : pardonKey gameProfileArgument ;
pardonIpRadical : pardonIpKey wordArgument ;
particleRadical : particleKey particleArgument (vec3Argument (vec3Argument floatArgument integerArgument ((force (entityArgument)? | normal (entityArgument)?))?)?)? ;
perfRadical : perfKey (start | stop) ;
placeRadical : placeKey (feature resourceKeyArgument (blockPosArgument)? | jigsaw resourceKeyArgument resourceLocationArgument integerArgument (blockPosArgument)? | structure resourceKeyArgument (blockPosArgument)? | template resourceLocationArgument (blockPosArgument (templateRotationArgument (templateMirrorArgument (floatArgument (integerArgument (strict)?)?)?)?)?)?) ;
playsoundRadical : playsoundKey resourceLocationArgument ((ambient (entityArgument (vec3Argument (floatArgument (floatArgument (floatArgument)?)?)?)?)? | block (entityArgument (vec3Argument (floatArgument (floatArgument (floatArgument)?)?)?)?)? | hostile (entityArgument (vec3Argument (floatArgument (floatArgument (floatArgument)?)?)?)?)? | master (entityArgument (vec3Argument (floatArgument (floatArgument (floatArgument)?)?)?)?)? | music (entityArgument (vec3Argument (floatArgument (floatArgument (floatArgument)?)?)?)?)? | neutral (entityArgument (vec3Argument (floatArgument (floatArgument (floatArgument)?)?)?)?)? | player (entityArgument (vec3Argument (floatArgument (floatArgument (floatArgument)?)?)?)?)? | record (entityArgument (vec3Argument (floatArgument (floatArgument (floatArgument)?)?)?)?)? | ui (entityArgument (vec3Argument (floatArgument (floatArgument (floatArgument)?)?)?)?)? | voice (entityArgument (vec3Argument (floatArgument (floatArgument (floatArgument)?)?)?)?)? | weather (entityArgument (vec3Argument (floatArgument (floatArgument (floatArgument)?)?)?)?)?))? ;
publishRadical : publishKey (boolArgument (gamemodeArgument (integerArgument)?)?)? ;
randomRadical : randomKey (reset (Star (integerArgument (boolArgument (boolArgument)?)?)? | resourceLocationArgument (integerArgument (boolArgument (boolArgument)?)?)?) | roll intRangeArgument (resourceLocationArgument)? | value intRangeArgument (resourceLocationArgument)?) ;
recipeRadical : recipeKey (give entityArgument (Star | resourceKeyArgument) | take entityArgument (Star | resourceKeyArgument)) ;
reloadRadical : reloadKey ;
returnRadical : returnKey (fail | run commandLine | integerArgument) ;
rideRadical : rideKey entityArgument (dismount | mount entityArgument) ;
rotateRadical : rotateKey entityArgument (facing (entity entityArgument (entityAnchorArgument)? | vec3Argument) | rotationArgument) ;
saveAllRadical : saveAllKey (flush)? ;
saveOffRadical : saveOffKey ;
saveOnRadical : saveOnKey ;
sayRadical : sayKey messageArgument ;
scheduleRadical : scheduleKey (clear greedyStringArgument | function functionArgument timeArgument ((append | replace))?) ;
scoreboardRadical : scoreboardKey (objectives (add wordArgument objectiveCriteriaArgument (componentArgument)? | list | modify objectiveArgument (displayautoupdate boolArgument | displayName componentArgument | numberformat ((blank | keywordFixed componentArgument | styled styleArgument))? | rendertype (hearts | integer)) | remove objectiveArgument | setdisplay scoreboardSlotArgument (objectiveArgument)?) | players (add scoreHolderArgument objectiveArgument integerArgument | display (name scoreHolderArgument objectiveArgument (componentArgument)? | numberformat scoreHolderArgument objectiveArgument ((blank | keywordFixed componentArgument | styled styleArgument))?) | enable scoreHolderArgument objectiveArgument | get scoreHolderArgument objectiveArgument | list (scoreHolderArgument)? | operation scoreHolderArgument objectiveArgument operationArgument scoreHolderArgument objectiveArgument | remove scoreHolderArgument objectiveArgument integerArgument | reset scoreHolderArgument (objectiveArgument)? | set scoreHolderArgument objectiveArgument integerArgument)) ;
seedRadical : seedKey ;
setblockRadical : setblockKey blockPosArgument blockStateArgument ((destroy | keep | replace | strict))? ;
setidletimeoutRadical : setidletimeoutKey integerArgument ;
setworldspawnRadical : setworldspawnKey (blockPosArgument (rotationArgument)?)? ;
spawnpointRadical : spawnpointKey (entityArgument (blockPosArgument (rotationArgument)?)?)? ;
spectateRadical : spectateKey (entityArgument (entityArgument)?)? ;
spreadplayersRadical : spreadplayersKey vec2Argument floatArgument floatArgument (boolArgument entityArgument | under integerArgument boolArgument entityArgument) ;
stopRadical : stopKey ;
stopsoundRadical : stopsoundKey entityArgument ((Star resourceLocationArgument | ambient (resourceLocationArgument)? | block (resourceLocationArgument)? | hostile (resourceLocationArgument)? | master (resourceLocationArgument)? | music (resourceLocationArgument)? | neutral (resourceLocationArgument)? | player (resourceLocationArgument)? | record (resourceLocationArgument)? | ui (resourceLocationArgument)? | voice (resourceLocationArgument)? | weather (resourceLocationArgument)?))? ;
summonRadical : summonKey resourceArgument (vec3Argument (nbtCompoundTagArgument)?)? ;
tagRadical : tagKey entityArgument (add wordArgument | list | remove wordArgument) ;
teamRadical : teamKey (add wordArgument (componentArgument)? | empty teamArgument | join teamArgument (scoreHolderArgument)? | leave scoreHolderArgument | list (teamArgument)? | modify teamArgument (collisionRule (always | never | pushOtherTeams | pushOwnTeam) | color colorArgument | deathMessageVisibility (always | hideForOtherTeams | hideForOwnTeam | never) | displayNameCamel componentArgument | friendlyFire boolArgument | nametagVisibility (always | hideForOtherTeams | hideForOwnTeam | never) | prefix componentArgument | seeFriendlyInvisibles boolArgument | suffix componentArgument) | remove teamArgument) ;
teammsgRadical : teammsgKey teammsgBody ;
teleportRadical : teleportKey teleportBody ;
tellrawRadical : tellrawKey entityArgument componentArgument ;
testRadical : testKey (clearall (integerArgument)? | clearthat | clearthese | create resourceLocationArgument (integerArgument (integerArgument integerArgument)?)? | locate resourceSelectorArgument | pos (wordArgument)? | resetclosest | resetthat | resetthese | run resourceSelectorArgument (integerArgument (boolArgument (integerArgument (integerArgument)?)?)?)? | runclosest (integerArgument (boolArgument)?)? | runfailed ((integerArgument (boolArgument (integerArgument (integerArgument)?)?)? | boolArgument (integerArgument (boolArgument (integerArgument (integerArgument)?)?)?)?))? | runmultiple resourceSelectorArgument (integerArgument)? | runthat (integerArgument (boolArgument)?)? | runthese (integerArgument (boolArgument)?)? | stop | verify resourceSelectorArgument) ;
tickRadical : tickKey (freeze | query | rate floatArgument | sprint (stop | timeArgument) | step ((stop | timeArgument))? | unfreeze) ;
timeRadical : timeKey (add timeArgument | query (day | daytime | gametime) | set (day | midnight | night | noon | timeArgument)) ;
titleRadical : titleKey entityArgument (actionbar componentArgument | clear | reset | subtitle componentArgument | times timeArgument timeArgument timeArgument | title componentArgument) ;
transferRadical : transferKey quotedStringArgument (integerArgument (entityArgument)?)? ;
triggerRadical : triggerKey objectiveArgument ((add integerArgument | set integerArgument))? ;
versionRadical : versionKey ;
waypointRadical : waypointKey (list | modify entityArgument (color (colorArgument | hex hexColorArgument | reset) | style (reset | set resourceLocationArgument))) ;
weatherRadical : weatherKey (clear (timeArgument)? | rain (timeArgument)? | thunder (timeArgument)?) ;
whitelistRadical : whitelistKey (add gameProfileArgument | list | off | on | reload | remove gameProfileArgument) ;
worldborderRadical : worldborderKey (add doubleArgument (integerArgument)? | center vec2Argument | damage (amount floatArgument | buffer floatArgument) | get | set doubleArgument (integerArgument)? | warning (distance integerArgument | time integerArgument)) ;
executeOptions : (align swizzleArgument executeOptions | anchored entityAnchorArgument executeOptions | keywordAs entityArgument executeOptions | atLetter entityArgument executeOptions | facing (entity entityArgument entityAnchorArgument executeOptions | vec3Argument executeOptions) | keywordIf (biome blockPosArgument resourceOrTagArgument (executeOptions)? | block blockPosArgument blockPredicateArgument (executeOptions)? | blocks blockPosArgument blockPosArgument blockPosArgument (all (executeOptions)? | masked (executeOptions)?) | data (block blockPosArgument nbtPathArgument (executeOptions)? | entity entityArgument nbtPathArgument (executeOptions)? | storage resourceLocationArgument nbtPathArgument (executeOptions)?) | dimension dimensionArgument (executeOptions)? | entity entityArgument (executeOptions)? | function functionArgument executeOptions | items (block blockPosArgument itemSlotsArgument itemPredicateArgument (executeOptions)? | entity entityArgument itemSlotsArgument itemPredicateArgument (executeOptions)?) | loaded blockPosArgument (executeOptions)? | predicate lootPredicateArgument (executeOptions)? | score scoreHolderArgument objectiveArgument (LeftAngleBracket scoreHolderArgument objectiveArgument (executeOptions)? | LessThanOrEqualTo scoreHolderArgument objectiveArgument (executeOptions)? | Equal scoreHolderArgument objectiveArgument (executeOptions)? | RightAngleBracket scoreHolderArgument objectiveArgument (executeOptions)? | GreaterThanOrEqualTo scoreHolderArgument objectiveArgument (executeOptions)? | matches intRangeArgument (executeOptions)?)) | keywordIn dimensionArgument executeOptions | on (attacker executeOptions | controller executeOptions | leasher executeOptions | origin executeOptions | owner executeOptions | passengers executeOptions | target executeOptions | vehicle executeOptions) | positioned (keywordAs entityArgument executeOptions | over heightmapArgument executeOptions | vec3Argument executeOptions) | rotated (keywordAs entityArgument executeOptions | rotationArgument executeOptions) | run commandLine | store (result (block blockPosArgument nbtPathArgument (keywordByte doubleArgument executeOptions | keywordDouble doubleArgument executeOptions | keywordFloat doubleArgument executeOptions | keywordInt doubleArgument executeOptions | keywordLong doubleArgument executeOptions | keywordShort doubleArgument executeOptions) | bossbar resourceLocationArgument (max executeOptions | value executeOptions) | entity entityArgument nbtPathArgument (keywordByte doubleArgument executeOptions | keywordDouble doubleArgument executeOptions | keywordFloat doubleArgument executeOptions | keywordInt doubleArgument executeOptions | keywordLong doubleArgument executeOptions | keywordShort doubleArgument executeOptions) | score scoreHolderArgument objectiveArgument executeOptions | storage resourceLocationArgument nbtPathArgument (keywordByte doubleArgument executeOptions | keywordDouble doubleArgument executeOptions | keywordFloat doubleArgument executeOptions | keywordInt doubleArgument executeOptions | keywordLong doubleArgument executeOptions | keywordShort doubleArgument executeOptions)) | success (block blockPosArgument nbtPathArgument (keywordByte doubleArgument executeOptions | keywordDouble doubleArgument executeOptions | keywordFloat doubleArgument executeOptions | keywordInt doubleArgument executeOptions | keywordLong doubleArgument executeOptions | keywordShort doubleArgument executeOptions) | bossbar resourceLocationArgument (max executeOptions | value executeOptions) | entity entityArgument nbtPathArgument (keywordByte doubleArgument executeOptions | keywordDouble doubleArgument executeOptions | keywordFloat doubleArgument executeOptions | keywordInt doubleArgument executeOptions | keywordLong doubleArgument executeOptions | keywordShort doubleArgument executeOptions) | score scoreHolderArgument objectiveArgument executeOptions | storage resourceLocationArgument nbtPathArgument (keywordByte doubleArgument executeOptions | keywordDouble doubleArgument executeOptions | keywordFloat doubleArgument executeOptions | keywordInt doubleArgument executeOptions | keywordLong doubleArgument executeOptions | keywordShort doubleArgument executeOptions))) | summon resourceArgument executeOptions | unless (biome blockPosArgument resourceOrTagArgument (executeOptions)? | block blockPosArgument blockPredicateArgument (executeOptions)? | blocks blockPosArgument blockPosArgument blockPosArgument (all (executeOptions)? | masked (executeOptions)?) | data (block blockPosArgument nbtPathArgument (executeOptions)? | entity entityArgument nbtPathArgument (executeOptions)? | storage resourceLocationArgument nbtPathArgument (executeOptions)?) | dimension dimensionArgument (executeOptions)? | entity entityArgument (executeOptions)? | function functionArgument executeOptions | items (block blockPosArgument itemSlotsArgument itemPredicateArgument (executeOptions)? | entity entityArgument itemSlotsArgument itemPredicateArgument (executeOptions)?) | loaded blockPosArgument (executeOptions)? | predicate lootPredicateArgument (executeOptions)? | score scoreHolderArgument objectiveArgument (LeftAngleBracket scoreHolderArgument objectiveArgument (executeOptions)? | LessThanOrEqualTo scoreHolderArgument objectiveArgument (executeOptions)? | Equal scoreHolderArgument objectiveArgument (executeOptions)? | RightAngleBracket scoreHolderArgument objectiveArgument (executeOptions)? | GreaterThanOrEqualTo scoreHolderArgument objectiveArgument (executeOptions)? | matches intRangeArgument (executeOptions)?))) ;
experienceBody : (add entityArgument integerArgument ((levels | points))? | query entityArgument (levels | points) | set entityArgument integerArgument ((levels | points))?) ;
msgBody : entityArgument messageArgument ;
teammsgBody : messageArgument ;
teleportBody : (entityArgument | vec3Argument | entityArgument (entityArgument | vec3Argument ((facing (entity entityArgument (entityAnchorArgument)? | vec3Argument) | rotationArgument))?)) ;
tellRadical : tellKey msgBody ;
tmRadical : tmKey teammsgBody ;
tpRadical : tpKey teleportBody ;
wRadical : wKey msgBody ;
xpRadical : xpKey experienceBody ;
