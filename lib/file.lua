local cloneref = cloneref or function(instance)
	return instance
end

local Players = cloneref(game:GetService("Players"))
local UserInputService = cloneref(game:GetService("UserInputService"))
local TweenService = cloneref(game:GetService("TweenService"))
local TextService = cloneref(game:GetService("TextService"))
local RunService = cloneref(game:GetService("RunService"))
local AssetService = cloneref(game:GetService("AssetService"))
local CoreGui = cloneref(game:GetService("CoreGui"))
local HttpService = cloneref(game:GetService("HttpService"))

local Library = {}
Library.__index = Library

local Window = {}
Window.__index = Window

local Tab = {}
Tab.__index = Tab

local Section = {}
Section.__index = Section

local Toggle = {}
Toggle.__index = Toggle

local Dropdown = {}
Dropdown.__index = Dropdown

local Button = {}
Button.__index = Button

local Input = {}
Input.__index = Input

local Progress = {}
Progress.__index = Progress

local Slider = {}
Slider.__index = Slider

local Picker = {}
Picker.__index = Picker

local KeyBind = {}
KeyBind.__index = KeyBind

local ColorPicker = {}
ColorPicker.__index = ColorPicker

local Orbit = {}
Orbit.__index = Orbit

local Logo = {}
Logo.__index = Logo

local Cursor = {}
Cursor.__index = Cursor

local SkinChanger = {}
SkinChanger.__index = SkinChanger

local BodySelector = {}
BodySelector.__index = BodySelector

local Comment = {}
Comment.__index = Comment

local UpdateLog = {}
UpdateLog.__index = UpdateLog

local Lock = {}
Lock.__index = Lock

local Notification = {}
Notification.__index = Notification

local Esp = {}
Esp.__index = Esp

local Theme = {
	Background = Color3.fromRGB(0, 0, 0),
	BackgroundTransparency = 0.15,
	Shadow = Color3.fromRGB(0, 0, 0),
	Text = Color3.fromRGB(255, 255, 255),
	Muted = Color3.fromRGB(150, 150, 150),
	Highlight = Color3.fromRGB(255, 255, 255),
	Danger = Color3.fromRGB(255, 70, 70),
	FitScreen = Vector2.new(1280, 720),
	FitWindow = Vector2.new(600, 400),
	FitMargin = 0.94,
	FitFloor = 0.8,
	FitMax = 3,
	FitDelay = 0.1,
	FitTime = 0.2,
	TabGroupGap = 8,
	TabGroupInset = 12,
	TabGroupHeight = 24,
	Corner = 14,
	ShadowTransparency = 0.2,
	ShadowBlur = 28,
	SidebarWidth = 170,
	SidebarPadding = 10,
	SidebarTop = 60,
	TitleText = "ayonlib",
	TitleIcon = 26,
	TitleGap = 8,
	LogoFile = "ayonlib_logo.png",
	TitleFont = Font.new("rbxasset://fonts/families/BuilderSans.json", Enum.FontWeight.Bold),
	TitleSize = 22,
	TitleFade = 0.6,
	StreamKey = Enum.KeyCode.F6,
	ToggleKey = Enum.KeyCode.RightShift,
	KeyFile = "ayonlib_key.txt",
	MobileSize = 46,
	InfoWidth = 180,
	InfoRow = 18,
	CarouselArrow = 16,
	CarouselButton = 26,
	CarouselDots = 14,
	CarouselTime = 0.35,
	ImageHeight = 120,
	VideoHeight = 118,
	InviteHeight = 132,
	InviteBanner = 56,
	InviteIcon = 48,
	InviteRefresh = 120,
	CommentPadding = 5,
	CommentGap = 4,
	CommentTextSize = 12,
	CommentDim = 0.15,
	LogMark = 16,
	LogMarkSize = 10,
	LogLine = 13,
	LogGap = 4,
	LogTitleGap = 10,
	LogTextSize = 12,
	LogTitleSize = 13,
	LockText = "Locked",
	LockFade = 0.95,
	LockViewFade = 0.82,
	LockIcon = 13,
	LockGap = 6,
	LockPadding = Vector2.new(10, 5),
	LockBadge = 0.12,
	LockTextSize = 12,
	LockTall = 50,
	LockDelay = 0.5,
	NoteLayer = 60,
	NoteWidth = 300,
	NoteMargin = 20,
	NotePadding = 13,
	NoteGap = 8,
	NoteIcon = 18,
	NoteTextSize = 13,
	NoteTransparency = 0.1,
	NoteShadow = 0.6,
	NoteShadowBlur = 16,
	NoteSlide = 0.5,
	NoteTime = 5,
	NoteLimit = 5,
	KeyWidth = 380,
	KeyMargin = 28,
	KeyHeader = 66,
	KeyRow = 38,
	KeyIcon = 16,
	KeyIconGap = 8,
	KeyBox = 0.9,
	KeyFont = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.SemiBold),
	KeyGap = 10,
	KeyPadding = 12,
	KeyTextSize = 13,
	KeyHover = 0.8,
	KeyIdle = 0.2,
	KeyHint = 0.35,
	KeyDelay = 2.2,
	DashHero = 68,
	DashAvatar = 46,
	DashTile = 52,
	DashValueSize = 15,
	DashLabelSize = 11,
	DashLabelDim = 0.5,
	DashChart = 64,
	DashSwitch = Vector2.new(84, 24),
	DashBars = 30,
	DockTime = 0.4,
	CursorSize = 26,
	CursorTip = Vector2.new(2, 2),
	CursorLayer = 1000,
	CursorScaleMin = 50,
	CursorScaleMax = 200,
	CursorScaleStep = 5,
	CursorScaleDefault = 60,
	TabFont = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Medium),
	TabTextSize = 14,
	IconSize = 18,
	AccentA = Color3.fromRGB(215, 30, 40),
	AccentB = Color3.fromRGB(140, 12, 22),
	AccentSpeed = 0.35,
	TabHeight = 34,
	TabGap = 4,
	TabCorner = 8,
	TabIdle = 0.55,
	HighlightTransparency = 0.955,
	TabHighlight = 0.98,
	TabShift = 4,
	TabStretch = 0.14,
	TabSettle = 0.3,
	PageSlide = 0.45,
	OpenTime = 0.5,
	Panel = Color3.fromRGB(7, 7, 7),
	PanelTransparency = 0.1,
	PanelShadowTransparency = 0.2,
	PanelShadowBlur = 28,
	HeaderHeight = 52,
	HeaderPadding = 10,
	HeaderShadowTransparency = 0.35,
	HeaderShadowBlur = 18,
	ButtonSize = 28,
	ButtonGap = 2,
	GroupPadding = 3,
	GroupGap = -4,
	ButtonIcon = 18,
	ButtonCorner = 8,
	ButtonIdle = 0.4,
	ButtonColorIn = 0.9,
	ButtonColorOut = 0.6,
	ButtonHover = 0.94,
	DangerHover = 0.82,
	SearchHeight = 34,
	SearchMaxWidth = 260,
	SearchIcon = 16,
	SearchCorner = 9,
	SearchIdle = 0.982,
	SearchFocus = 0.935,
	SearchTextSize = 14,
	SearchPlaceholder = "Search...",
	SuggestionHeight = 30,
	SuggestionMax = 6,
	SuggestionEmpty = "No results",
	Dropdown = Color3.fromRGB(12, 12, 12),
	DropdownShadowTransparency = 0.3,
	ContentPadding = 10,
	ColumnGap = 10,
	SectionGap = 10,
	SectionPadding = 10,
	SectionCorner = 10,
	SectionTransparency = 0.986,
	SectionTitleHeight = 18,
	SectionIcon = 18,
	SectionIconGap = 8,
	SectionTitleSize = 12,
	SectionTitleTransparency = 0.4,
	RowGap = 6,
	RowTextSize = 14,
	RowIdle = 0.45,
	RowHover = 0.25,
	RowIcon = 18,
	RowIconGap = 10,
	RowHeight = 32,
	RowActive = 0.1,
	RowTitleDim = 0.12,
	SwitchWidth = 38,
	SwitchHeight = 20,
	SwitchInset = 3,
	SwitchStroke = 0.88,
	FillTime = 0.4,
	KnobIdle = 0.86,
	FillActive = 0.3,
	DropdownValueScale = 0.44,
	DropdownValueGap = 8,
	DropdownValueSize = 13,
	DropdownValueTransparency = 0.55,
	DropdownArrow = 14,
	DropdownTime = 0.25,
	DropdownEmpty = "None",
	DropdownMany = "%d options",
	OptionsWidth = 160,
	OptionsGap = 14,
	OptionsPadding = 6,
	OptionsCorner = 10,
	OptionsTransparency = 0.04,
	OptionsShadowBlur = 16,
	OptionHeight = 26,
	OptionMax = 6,
	OptionTextX = 8,
	OptionTextSize = 13,
	OptionCheck = 12,
	OptionIcon = 14,
	OptionIdle = 0.6,
	OptionHover = 0.3,
	ButtonArrow = 14,
	ButtonPush = 3,
	ButtonFlash = 0.7,
	InputWidth = 84,
	InputScale = 0.5,
	InputTextSize = 13,
	InputTextIdle = 0.3,
	InputPlaceholder = "Type...",
	ProgressHeight = 38,
	ProgressTextHeight = 26,
	ProgressBarTop = 27,
	ProgressBarHeight = 8,
	ProgressTrack = 0.94,
	ProgressTime = 0.5,
	SliderKnob = 14,
	SliderKnobActive = 16,
	SliderKnobIdle = 0.2,
	SliderValueWidth = 28,
	SliderDragTime = 0.12,
	SliderTime = 0.3,
	FoundTime = 1.2,
	CharacterFov = 20,
	CharacterBlock = Color3.fromRGB(70, 70, 70),
	CharacterLight = Color3.fromRGB(190, 190, 190),
	ShellScale = 1.04,
	OrbitSpeed = 0.01,
	OrbitPitch = 1.4,
	OrbitZoomStep = 1.15,
	OrbitZoomMin = 0.6,
	OrbitZoomMax = 3,
	OrbitPan = 3,
	OrbitSmooth = 18,
	OrbitClick = 4,
	SkinHeight = 120,
	SkinFill = 0.9,
	SkinModel = 4,
	SkinRow = 30,
	SkinArrow = 18,
	SkinArrowArea = 34,
	SkinArrowIdle = 0.5,
	SkinArrowPush = 4,
	SkinSlide = 14,
	SkinTime = 0.25,
	SkinWeaponSize = 15,
	SkinNameSize = 13,
	SkinWeaponFade = 0.05,
	SkinNameFade = 0.35,
	SkinEmpty = "None",
	SkinFailed = "No preview",
	BodyHeight = 180,
	BodyFill = 0.94,
	BodySelected = 0.3,
	BodyHover = 0.75,
	BodyMany = "%d parts",
	BodyEmpty = "None",
	EspHeight = 200,
	EspFill = 0.6,
	EspLine = 2,
	EspBoxFill = 0.75,
	EspBar = 3,
	EspGap = 4,
	EspHealth = 0.75,
	EspName = "Player",
	EspNameHeight = 14,
	EspNameSize = 12,
	EspXray = 0.5,
	SwatchSize = 18,
	SwatchDot = 12,
	PickerHeight = 96,
	PickerHue = 10,
	PickerGap = 8,
	PickerCursor = 10,
	KeyHeight = 20,
	KeyPadding = 7,
	KeyListening = "•••",
	KeyEmpty = "None",
	InviteCooldown = 2.5,
	ToastText = "Copied!",
	KnobOn = Color3.fromRGB(255, 255, 255),
	KnobOff = Color3.fromRGB(255, 255, 255),
	KnobSlider = Color3.fromRGB(255, 255, 255),
	Liquid = 0,
	Discord = "https://discord.gg/5XREza7HQY",
	KeyLink = "https://discord.gg/ryeHuJTGvU",
}

local Paths = {
	Next = "M8.59 16.58L13.17 12L8.59 7.41L10 6L16 12L10 18L8.59 16.58Z",
	Arrow = "M7.41 8.58L12 13.17L16.59 8.58L18 10L12 16L6 10L7.41 8.58Z",
	Lock = "M18 8L17 8L17 6C17 3.24 14.76 1 12 1C9.24 1 7 3.24 7 6L7 8L6 8C4.9 8 4 8.9 4 10L4 20C4 21.1 4.9 22 6 22L18 22C19.1 22 20 21.1 20 20L20 10C20 8.9 19.1 8 18 8ZM12 17C10.9 17 10 16.1 10 15C10 13.9 10.9 13 12 13C13.1 13 14 13.9 14 15C14 16.1 13.1 17 12 17ZM15.1 8L8.9 8L8.9 6C8.9 4.29 10.29 2.9 12 2.9C13.71 2.9 15.1 4.29 15.1 6L15.1 8Z",
	Key = "M12.65 10C11.83 7.67 9.61 6 7 6C3.69 6 1 8.69 1 12C1 15.31 3.69 18 7 18C9.61 18 11.83 16.33 12.65 14L17 14L17 18L21 18L21 14L23 14L23 10L12.65 10ZM7 14C5.9 14 5 13.1 5 12C5 10.9 5.9 10 7 10C8.1 10 9 10.9 9 12C9 13.1 8.1 14 7 14Z",
	Cart = "M7 18C5.9 18 5.01 18.9 5.01 20C5.01 21.1 5.9 22 7 22C8.1 22 9 21.1 9 20C9 18.9 8.1 18 7 18ZM1 2L1 4L3 4L6.6 11.59L5.25 14.04C5.09 14.32 5 14.65 5 15C5 16.1 5.9 17 7 17L19 17L19 15L7.42 15C7.28 15 7.17 14.89 7.17 14.75L7.2 14.63L8.1 13L15.55 13C16.3 13 16.96 12.59 17.3 11.97L20.88 5.48C20.96 5.34 21 5.17 21 5C21 4.45 20.55 4 20 4L5.21 4L4.27 2L1 2ZM17 18C15.9 18 15.01 18.9 15.01 20C15.01 21.1 15.9 22 17 22C18.1 22 19 21.1 19 20C19 18.9 18.1 18 17 18Z",
	Translate = "M12.87 15.07L10.33 12.56L10.36 12.53C12.1 10.59 13.34 8.36 14.07 6L17 6L17 4L10 4L10 2L8 2L8 4L1 4L1 5.99L12.17 5.99C11.5 7.92 10.44 9.75 9 11.35C8.07 10.32 7.3 9.19 6.69 8L4.69 8C5.42 9.63 6.42 11.17 7.67 12.56L2.58 17.58L4 19L9 14L12.11 17.11L12.87 15.07ZM18.5 10L16.5 10L12 22L14 22L15.12 19L19.87 19L21 22L23 22L18.5 10ZM15.88 17L17.5 12.67L19.12 17L15.88 17Z",
	Send = "M2.01 21L23 12L2.01 3L2 10L17 12L2 14Z",
	Check = "M21 7L9 19L3.5 13.5L4.91 12.09L9 16.17L19.59 5.59L21 7Z",
	Search = "M9.5 3C13.09 3 16 5.91 16 9.5C16 11.11 15.41 12.59 14.44 13.73L14.71 14L15.5 14L20.5 19L19 20.5L14 15.5L14 14.71L13.73 14.44C12.59 15.41 11.11 16 9.5 16C5.91 16 3 13.09 3 9.5C3 5.91 5.91 3 9.5 3M9.5 5C7 5 5 7 5 9.5C5 12 7 14 9.5 14C12 14 14 12 14 9.5C14 7 12 5 9.5 5Z",
	Discord = "M20.317 4.37C18.761 3.656 17.119 3.146 15.432 2.855C15.4 2.849 15.369 2.864 15.353 2.892C15.142 3.267 14.909 3.756 14.745 4.141C12.9 3.865 11.065 3.865 9.258 4.141C9.095 3.748 8.852 3.267 8.641 2.892C8.625 2.864 8.593 2.85 8.562 2.855C6.875 3.146 5.233 3.655 3.677 4.37C3.664 4.375 3.652 4.385 3.645 4.397C0.533 9.046 -0.319 13.58 0.099 18.058C0.102 18.08 0.113 18.1 0.13 18.114C2.183 19.622 4.172 20.537 6.123 21.143C6.154 21.153 6.188 21.142 6.208 21.116C6.669 20.485 7.081 19.82 7.433 19.122C7.443 19.102 7.444 19.08 7.436 19.059C7.428 19.039 7.412 19.023 7.392 19.016C6.739 18.768 6.118 18.466 5.52 18.124C5.498 18.11 5.483 18.087 5.482 18.062C5.48 18.036 5.492 18.011 5.512 17.996C5.638 17.902 5.764 17.804 5.884 17.704C5.906 17.686 5.936 17.682 5.962 17.694C9.889 19.487 14.142 19.487 18.023 17.694C18.049 17.682 18.079 17.685 18.101 17.703C18.222 17.802 18.347 17.902 18.474 17.996C18.495 18.011 18.506 18.036 18.505 18.061C18.504 18.087 18.49 18.11 18.468 18.123C17.869 18.473 17.243 18.771 16.595 19.015C16.574 19.023 16.558 19.039 16.55 19.059C16.543 19.079 16.544 19.102 16.554 19.122C16.914 19.82 17.326 20.484 17.779 21.115C17.798 21.141 17.832 21.153 17.863 21.143C19.824 20.537 21.813 19.621 23.865 18.114C23.883 18.101 23.895 18.081 23.897 18.059C24.397 12.882 23.059 8.385 20.348 4.398C20.342 4.385 20.33 4.375 20.317 4.37ZM8.02 15.331C6.837 15.331 5.863 14.245 5.863 12.912C5.863 11.579 6.819 10.493 8.02 10.493C9.231 10.493 10.196 11.589 10.177 12.912C10.177 14.246 9.221 15.331 8.02 15.331ZM15.995 15.331C14.812 15.331 13.838 14.245 13.838 12.912C13.838 11.579 14.793 10.493 15.995 10.493C17.206 10.493 18.171 11.589 18.152 12.912C18.152 14.246 17.206 15.331 15.995 15.331Z",
	Added = "M10 4L14 4L14 10L20 10L20 14L14 14L14 20L10 20L10 14L4 14L4 10L10 10L10 4Z",
	Removed = "M4 10L20 10L20 14L4 14L4 10Z",
	Improved = "M12 3L20 11L17.2 13.8L14 10.6L14 21L10 21L10 10.6L6.8 13.8L4 11L12 3Z",
	Play = "M8 5.14L19 12L8 18.86Z",
	Minimize = "M20 14L4 14L4 10L20 10",
	Close = "M19 6.41L17.59 5L12 10.59L6.41 5L5 6.41L10.59 12L5 17.59L6.41 19L12 13.41L17.59 19L19 17.59L13.41 12L19 6.41Z",
}

local IconSet
local IconCache = {}
local IconFit = 1
local Gradients = setmetatable({}, { __mode = "k" })
local GradientLoop

local Paint = setmetatable({}, {
	__index = function(self, token)
		local paint = { Token = token }
		rawset(self, token, paint)
		return paint
	end,
})

local Painted = { List = {}, Accents = {}, Limit = 1500 }

function Painted.Color(entry)
	local accent = Painted.Accents[entry.Object]
	entry.Object[entry.Property] = accent and accent.Enabled and Color3.new(1, 1, 1) or Theme[entry.Token]
end

function Painted.Purge()
	local list = {}
	for _, entry in Painted.List do
		if entry.Object:IsDescendantOf(game) then
			table.insert(list, entry)
		end
	end
	Painted.List = list
	Painted.Limit = #list * 2 + 500
	for object in Painted.Accents do
		if not object:IsDescendantOf(game) then
			Painted.Accents[object] = nil
		end
	end
end

function Painted.Add(object, property, token)
	local entry = { Object = object, Property = property, Token = token, Radius = property == "CornerRadius" }
	if entry.Radius then
		object[property] = UDim.new(0, Theme[token])
	elseif typeof(Theme[token]) == "Color3" then
		Painted.Color(entry)
	else
		object[property] = Theme[token]
	end
	table.insert(Painted.List, entry)
	if #Painted.List > Painted.Limit then
		task.defer(Painted.Purge)
		Painted.Limit += 500
	end
end

local Language = {
	Current = "English",
	List = { "English", "Português" },
	File = "ayonlib_language.txt",
	Bound = setmetatable({}, { __mode = "k" }),
	Codes = { English = "EN", ["Português"] = "PT" },
	Phrases = {},
	Origins = {},
	Names = {},
	Changed = Instance.new("BindableEvent"),
}

Language.Prefixes = {
	{ "enable ", "Ativar %s" },
	{ "disable ", "Desativar %s" },
	{ "show ", "Mostrar %s" },
	{ "hide ", "Ocultar %s" },
	{ "toggle ", "Alternar %s" },
	{ "select ", "Selecionar %s" },
	{ "choose ", "Escolher %s" },
	{ "change ", "Alterar %s" },
	{ "copy ", "Copiar %s" },
	{ "save ", "Salvar %s" },
	{ "load ", "Carregar %s" },
	{ "delete ", "Excluir %s" },
	{ "remove ", "Remover %s" },
	{ "add ", "Adicionar %s" },
	{ "create ", "Criar %s" },
	{ "reset ", "Redefinir %s" },
	{ "refresh ", "Atualizar %s" },
	{ "update ", "Atualizar %s" },
	{ "open ", "Abrir %s" },
	{ "close ", "Fechar %s" },
	{ "start ", "Iniciar %s" },
	{ "stop ", "Parar %s" },
	{ "buy ", "Comprar %s" },
	{ "sell ", "Vender %s" },
	{ "collect ", "Coletar %s" },
	{ "claim ", "Resgatar %s" },
	{ "redeem ", "Resgatar %s" },
	{ "unlock ", "Desbloquear %s" },
	{ "equip ", "Equipar %s" },
	{ "kill ", "Matar %s" },
	{ "bring ", "Trazer %s" },
	{ "get ", "Obter %s" },
	{ "give ", "Dar %s" },
	{ "join ", "Entrar em %s" },
	{ "use ", "Usar %s" },
	{ "ignore ", "Ignorar %s" },
	{ "teleport to ", "Teleportar para %s" },
	{ "tp to ", "Teleportar para %s" },
	{ "go to ", "Ir para %s" },
	{ "farm ", "Coletar %s" },
	{ "no ", "Sem %s" },
	{ "anti ", "Anti %s" },
	{ "max ", "Máximo de %s" },
	{ "maximum ", "Máximo de %s" },
	{ "min ", "Mínimo de %s" },
	{ "minimum ", "Mínimo de %s" },
	{ "auto ", "%s", "Automátic" },
	{ "automatic ", "%s", "Automátic" },
	{ "added ", "Adiciona %s" },
	{ "removed ", "Remove %s" },
	{ "improved ", "Melhora %s" },
	{ "fixed ", "Corrige %s" },
	{ "infinite ", "%s", "Infinit" },
	{ "custom ", "%s", "Personalizad" },
	{ "fast ", "%s", "Rápid" },
	{ "new ", "%s", "Nov" },
}

Language.Suffixes = {
	{ " speed", "Velocidade de %s" },
	{ " color", "Cor de %s" },
	{ " colour", "Cor de %s" },
	{ " size", "Tamanho de %s" },
	{ " esp", "Visão de %s" },
	{ " check", "Verificar %s" },
	{ " distance", "Distância de %s" },
	{ " radius", "Raio de %s" },
	{ " range", "Alcance de %s" },
	{ " settings", "Configurações de %s" },
	{ " options", "Opções de %s" },
	{ " mode", "Modo %s" },
	{ " key", "Tecla de %s" },
	{ " keybind", "Tecla de %s" },
	{ " name", "Nome de %s" },
	{ " type", "Tipo de %s" },
	{ " time", "Tempo de %s" },
	{ " delay", "Atraso de %s" },
	{ " amount", "Quantidade de %s" },
	{ " transparency", "Transparência de %s" },
	{ " opacity", "Opacidade de %s" },
	{ " thickness", "Espessura de %s" },
	{ " height", "Altura de %s" },
	{ " width", "Largura de %s" },
	{ " multiplier", "Multiplicador de %s" },
	{ " position", "Posição de %s" },
	{ " style", "Estilo de %s" },
	{ " list", "Lista de %s" },
	{ " farm", "Coleta de %s" },
	{ " teleport", "Teleporte de %s" },
	{ " enabled", "%s", "Ativad" },
	{ " disabled", "%s", "Desativad" },
	{ " loaded", "%s", "Carregad" },
	{ " saved", "%s", "Salv" },
	{ " copied", "%s", "Copiad" },
	{ " unlocked", "%s", "Desbloquead" },
}

Language.Breaks = {
	{ "\n", "\n" },
	{ ". ", ". " },
	{ "! ", "! " },
	{ "? ", "? " },
	{ ": ", ": " },
	{ " | ", " | " },
	{ " - ", " - " },
	{ " > ", " > " },
	{ " / ", " / " },
	{ ", ", ", ", true },
	{ " & ", " e ", true },
	{ " and ", " e ", true },
	{ " or ", " ou ", true },
	{ "/", "/", true },
}

function Language:Add(source, text, replace)
	if source:sub(-1) == "." and source:sub(-3) ~= "..." and text:sub(-1) == "." then
		source, text = source:sub(1, -2), text:sub(1, -2)
	end
	self.Phrases[source:lower()] = text
	local back = self.Fold(text)
	if replace or not self.Origins[back] then
		self.Origins[back] = source
	end
	if #source > 1 and source == source:upper() then
		self.Names[source] = text
	end
end

function Language.Upper(text)
	return (text:upper():gsub("\195([\160-\182\184-\190])", function(byte)
		return "\195" .. string.char(byte:byte() - 32)
	end))
end

function Language.Lower(text)
	return (text:lower():gsub("\195([\128-\150\152-\158])", function(byte)
		return "\195" .. string.char(byte:byte() + 32)
	end))
end

function Language.Fold(text)
	local ok, plain = pcall(utf8.nfdnormalize, text)
	return ((ok and plain or text):gsub("[\204\205][\128-\191]", ""):lower())
end

function Language.Initial(text, change)
	local length = text:byte() == 195 and 2 or 1
	return change(text:sub(1, length)) .. text:sub(length + 1)
end

function Language:_Agree(noun, stem)
	return noun .. " " .. self.Initial(self:_Inflect(noun, stem .. "o"), self.Upper)
end

function Language:_Phrase(text)
	if self.Names[text] then
		return self.Names[text]
	end
	local phrase = self.Phrases[text:lower()]
	if not phrase or phrase == "" then
		return nil
	end
	if #text > 1 and text == text:upper() then
		return self.Upper(phrase)
	end
	if text:find("^%l") then
		return phrase == self.Upper(phrase) and phrase or self.Initial(phrase, self.Lower)
	end
	return text:find("^%u") and self.Initial(phrase, self.Upper) or phrase
end

function Language:_Break(text, rule)
	local pieces = text:split(rule[1])
	if #pieces < 2 then
		return nil
	end
	local known = false
	for i, piece in pieces do
		local found = self:_Find(piece)
		if found then
			pieces[i] = found
			known = true
		elseif rule[3] and piece:find("%a") then
			return nil
		end
	end
	return known and table.concat(pieces, rule[2]) or nil
end

function Language:_Compose(text, rest, rule)
	if not rest:find("%S") then
		return nil
	end
	local verb = rest:match("^(%S+)%s")
	if rule[3] == "Automátic" and verb and self.Verbs[verb:lower()] and not self:_Named(rest) then
		local action = self:_Find(rest)
		return action and action .. (rest:find("%s%l") and " automaticamente" or " Automaticamente")
	end
	local found = self:_Find(rest)
	if not found then
		local _, spaces = rest:gsub("%s+", "")
		if spaces > 1 or rest:find("^%l") then
			return nil
		end
		found = rest
	end
	if rule[3] then
		found = self:_Agree(found, rule[3])
	else
		found = rule[2]:gsub("%%s", function()
			return found
		end)
	end
	return text == text:upper() and self.Upper(found) or found
end

function Language:_Find(text)
	if not text:find("%a") or text:find("://", 1, true) then
		return nil
	end
	local left, body, right = text:match("^(%s*)(.-)(%s*)$")
	if left ~= "" or right ~= "" then
		local found = self:_Find(body)
		return found and left .. found .. right
	end

	local phrase = self:_Phrase(text)
	if phrase then
		return phrase
	end
	local plain = text:match("^(.*[^%.])%.$")
	phrase = plain and self:_Phrase(plain)
	if phrase then
		return phrase .. "."
	end
	if text:find("<[%a/][^<>]*>") then
		local known = false
		local result = (">" .. text .. "<"):gsub(">([^<>]+)<", function(piece)
			local found = self:_Find(piece)
			known = known or found ~= nil
			return ">" .. (found or piece) .. "<"
		end)
		return known and result:sub(2, -2) or nil
	end
	for _, rule in self.Breaks do
		local found = text:find(rule[1], 1, true) and self:_Break(text, rule)
		if found then
			return found
		end
	end

	local head, open, inner, close = text:match("^(.-)(%s*[%(%[])(.-)([%)%]])$")
	if head then
		local first, second = self:_Find(head), self:_Find(inner)
		return (first or second) and (first or head) .. open .. (second or inner) .. close or nil
	end
	local start, ending = text:match("^(.-)(%s*[:;,%.!%?]+)$")
	if start then
		local found = self:_Find(start)
		return found and found .. ending
	end
	local number, unit = text:match("^([%+%-]?[%d%.,]+%%?%s+)(.+)$")
	if number then
		local found = self:_Find(unit)
		return found and number .. found
	end
	local label, value = text:match("^(.-)(%s+[%+%-]?[%d%.,]+%%?)$")
	if label then
		local found = self:_Find(label)
		return found and found .. value
	end

	local sentence = not text:lower():find("^auto %a+ %a") and not text:lower():find("^automatic %a+ %a") and self:_Sentence(text)
	if sentence then
		return sentence
	end
	local key = text:lower()
	for _, rule in self.Prefixes do
		if key:sub(1, #rule[1]) == rule[1] then
			return self:_Compose(text, text:sub(#rule[1] + 1), rule)
		end
	end
	for _, rule in self.Suffixes do
		if key:sub(-#rule[1]) == rule[1] then
			return self:_Compose(text, text:sub(1, -#rule[1] - 1), rule)
		end
	end
	return nil
end

function Language:_Restore(text)
	if not text:find("%a") or text:find("://", 1, true) or self.Phrases[text:lower()] then
		return nil
	end
	local left, body, right = text:match("^(%s*)(.-)(%s*)$")
	if left ~= "" or right ~= "" then
		local found = self:_Restore(body)
		return found and left .. found .. right
	end

	local english = true
	for word in text:lower():gmatch("[%a\128-\255]+") do
		english = english and (self.Phrases[word] or self.Verbs[word] or self.Adjectives[word]) ~= nil
	end
	if english then
		return nil
	end
	local plain = self.Fold(text)
	local found = self.Origins[plain] or not text:find("[%.!%?:;,%d%(%)%[%]<>/|&\n]") and self:_Origin(plain)
	if found then
		if #text > 1 and text == self.Upper(text) then
			return found:upper()
		elseif not text:find("%u") then
			return found == found:upper() and found or found:lower()
		end

		local title = true
		for word in text:gmatch("%S+") do
			title = title and (word ~= self.Lower(word) or self.Small[self.Lower(word)] == true)
		end
		if title then
			found = found:gsub("%S+", function(word)
				return self.Small[word] and word or self.Initial(word, self.Upper)
			end)
		end
		return self.Initial(found, self.Upper)
	end
	if text:find("<[%a/][^<>]*>") then
		local known = false
		local result = (">" .. text .. "<"):gsub(">([^<>]+)<", function(piece)
			local restored = self:_Restore(piece)
			known = known or restored ~= nil
			return ">" .. (restored or piece) .. "<"
		end)
		return known and result:sub(2, -2) or nil
	end
	for _, rule in self.Breaks do
		if text:find(rule[2], 1, true) then
			local pieces, known, whole = text:split(rule[2]), false, true
			for i, piece in pieces do
				local restored = self:_Restore(piece)
				known = known or restored ~= nil
				whole = whole and (restored ~= nil or not piece:find("%a") or self.Phrases[piece:lower()] ~= nil)
				pieces[i] = restored or piece
			end
			if known and (whole or not rule[3]) then
				return table.concat(pieces, rule[1])
			end
		end
	end
	for _, pattern in { "^(.-)(%s*[%(%[].-[%)%]])$", "^(.-)(%s*[:;,%.!%?]+)$", "^(.-)(%s+[%+%-]?[%d%.,]+%%?)$" } do
		local start, ending = text:match(pattern)
		if start and start ~= "" then
			local inner = ending:match("^%s*[%(%[](.-)[%)%]]$")
			local second = inner and self:_Restore(inner)
			local first = self:_Restore(start)
			if second then
				ending = ending:gsub("([%(%[]).-([%)%]])$", function(open, close)
					return open .. second .. close
				end)
			end
			return (first or second) and (first or start) .. ending or nil
		end
	end
	local number, unit = text:match("^([%+%-]?[%d%.,]+%%?%s+)(.+)$")
	local restored = number and self:_Restore(unit)
	return restored and number .. restored or nil
end

function Language:_Origin(text)
	local found = self.Origins[text] or self.Idioms[text]
	if found then
		return found
	end
	local action = text:match("^(.+) automaticamente$")
	action = action and self:_Origin(action)
	if action then
		return "Auto " .. action
	end
	local first, rest = text:match("^(%S+)%s+(.+)$")
	if not first then
		return nil
	end
	for _, rule in self.Reversed do
		local inner = text:match(rule[1])
		inner = inner and (self:_Origin(inner) or not inner:find("%s") and inner)
		if inner then
			return (rule[2]:gsub("%%s", function()
				return inner
			end))
		end
	end
	for _, rule in self.Openings do
		local opening = self.Fold(rule[2])
		if text:sub(1, #opening) == opening then
			local inner = self:_Origin(text:sub(#opening + 1))
			return inner and self.Initial(rule[1], self.Upper) .. inner:lower()
		end
	end
	local article = self.Determiners[first]
	if article then
		local noun = self:_Origin(rest)
		return noun and article .. " " .. noun:lower()
	end

	local lead, last = text:match("^(.+)%s+(%S+)$")
	local adjective, noun = self.Qualities[last], self:_Origin(lead)
	if adjective and noun and not (self.Actions[first] and lead:find("%s")) then
		return adjective .. " " .. noun
	end
	adjective, noun = self.Qualities[first], self:_Origin(rest)
	if adjective and noun then
		return adjective .. " " .. noun
	end
	for at, stop in text:gmatch("() d[eoa]s? ()") do
		local head, owner = self:_Origin(text:sub(1, at - 1)), self:_Origin(text:sub(stop))
		if head and owner and not (self.Actions[first] and text:sub(1, at - 1):find("%s")) then
			return owner .. " " .. head
		end
	end
	for _, join in self.Bridges do
		local at, stop = text:find(join[1], 1, true)
		if at then
			local before, after = self:_Origin(text:sub(1, at - 1)), self:_Origin(text:sub(stop + 1))
			if before and after then
				return before .. join[2] .. after:lower()
			end
		end
	end
	local verb = self.Actions[first]
	local object = verb and self:_Origin(rest)
	return object and verb .. " " .. object:lower() or nil
end

function Language:Translate(text)
	if self.Current == "English" then
		return self:_Restore(text) or text
	end
	return self:_Find(text) or text
end

function Language:_Show(object, entry)
	entry.Shown = entry.Literal and entry.Source or self:Translate(entry.Source)
	if object[entry.Property] ~= entry.Shown then
		object[entry.Property] = entry.Shown
	end
end

function Language:Bind(object, property)
	local entry = { Property = property, Source = object[property] }
	self.Bound[object] = entry
	object:GetPropertyChangedSignal(property):Connect(function()
		if object[property] ~= entry.Shown then
			entry.Source = object[property]
			self:_Show(object, entry)
		end
	end)
	self:_Show(object, entry)
end

function Language:Write(object, text, literal)
	local entry = self.Bound[object]
	entry.Source = text
	entry.Literal = literal
	self:_Show(object, entry)
end

function Language:Source(object)
	local entry = self.Bound[object]
	return entry and entry.Source or object.Text
end

function Language:Locate(text, query)
	local first = self.Fold(text):find(query, 1, true)
	local second = self.Fold(self:Translate(text)):find(query, 1, true)
	return first and second and math.min(first, second) or first or second
end

function Language:Refresh()
	for object, entry in self.Bound do
		self:_Show(object, entry)
	end
	self.Changed:Fire()
end

function Language:Set(name)
	assert(table.find(self.List, name), "Unknown language")
	if name == self.Current then
		return
	end
	self.Current = name
	self:Refresh()
	if typeof(writefile) == "function" then
		pcall(writefile, self.File, name)
	end
end

function Language:Load()
	local ok, name = pcall(function()
		return isfile(self.File) and readfile(self.File)
	end)
	if ok and table.find(self.List, name) then
		self.Current = name
		return
	end

	local found, locale = pcall(function()
		return game:GetService("LocalizationService").RobloxLocaleId
	end)
	if found and locale:lower():sub(1, 2) == "pt" then
		self.Current = "Português"
	end
end

Language.Adjectives = {}
Language.Feminine = {}
Language.Masculine = {}
Language.Verbs = {}
Language.Thirds = {}
Language.Gerunds = {}
Language.Nouns = {}
Language.Unclear = {}
Language.Small = {}
Language.Before = {}
Language.Beings = {}

Language.Articles = {
	{ "the ", "o", "a", "os", "as" },
	{ "a ", "um", "uma", "uns", "umas" },
	{ "an ", "um", "uma", "uns", "umas" },
	{ "your ", "seu", "sua", "seus", "suas" },
	{ "their ", "seu", "sua", "seus", "suas" },
	{ "his ", "seu", "sua", "seus", "suas" },
	{ "this ", "este", "esta", "estes", "estas" },
	{ "these ", "este", "esta", "estes", "estas" },
	{ "that ", "esse", "essa", "esses", "essas" },
	{ "all the ", "todo o", "toda a", "todos os", "todas as" },
	{ "all ", "todo o", "toda a", "todos os", "todas as" },
	{ "every ", "cada", "cada", "cada", "cada" },
	{ "each ", "cada", "cada", "cada", "cada" },
	{ "other ", "outro", "outra", "outros", "outras" },
	{ "any ", "qualquer", "qualquer", "quaisquer", "quaisquer" },
	{ "some ", "algum", "alguma", "alguns", "algumas" },
	{ "many ", "muito", "muita", "muitos", "muitas" },
	{ "more ", "mais", "mais", "mais", "mais" },
}

Language.Joins = {
	{ " when ", "quando" },
	{ " while ", "enquanto" },
	{ " if ", "se" },
	{ " before ", "antes de" },
	{ " after ", "depois de" },
	{ " without ", "sem" },
	{ " because ", "porque" },
	{ " but ", "mas" },
	{ " that ", "que" },
	{ " through ", "através de" },
	{ " around ", "ao redor de" },
	{ " behind ", "atrás de" },
	{ " near ", "perto de" },
	{ " inside ", "dentro de" },
	{ " under ", "embaixo de" },
	{ " between ", "entre" },
	{ " with ", "com" },
	{ " from ", "de" },
	{ " into ", "em" },
	{ " for ", "para" },
	{ " to ", "para" },
	{ " on ", "em" },
	{ " in ", "em" },
	{ " at ", "em" },
	{ " by ", "por" },
	{ " of ", "de" },
}

Language.Openings = {
	{ "lets you ", "Permite " },
	{ "let you ", "Permite " },
	{ "allows you to ", "Permite " },
	{ "allow you to ", "Permite " },
	{ "helps you ", "Ajuda a " },
	{ "click to ", "Clique para " },
	{ "press to ", "Pressione para " },
	{ "hold to ", "Segure para " },
	{ "used to ", "Usado para " },
	{ "you can ", "Você pode " },
	{ "how to ", "Como " },
	{ "don't ", "Não " },
	{ "do not ", "Não " },
}

Language.Contractions = {
	{ "de", "d" },
	{ "em", "n" },
	{ "por", "pel" },
}

function Language:_Gender(noun)
	local first = self.Lower(noun:match("^%S+"))
	local plural = first:sub(-1) == "s" and #first > 3 and first ~= "mais"
	if plural and (self.Feminine[first:sub(1, -2)] or self.Masculine[first:sub(1, -2)]) then
		first = first:sub(1, -2)
	elseif first:sub(-4) == "ões" then
		first = first:sub(1, -5) .. "ão"
	elseif plural then
		first = first:sub(1, -2)
	end
	local feminine = self.Feminine[first] or not self.Masculine[first]
		and (first:sub(-1) == "a" or first:sub(-3) == "ade" or first:sub(-3) == "gem" or first:find("[çs]ão$") or first:find("xão$"))
	return feminine and true or false, plural
end

function Language:_Inflect(noun, adjective)
	local feminine, plural = self:_Gender(noun)
	local word = self.Lower(adjective)
	if word:find("%s") then
		return adjective
	end
	if feminine then
		word = word == "bom" and "boa" or word:find("dor$") and word .. "a" or word:gsub("o$", "a")
	end
	if plural then
		if word:find("vel$") then
			word = word:gsub("vel$", "veis")
		elseif word:find("[aiu]l$") then
			word = word:gsub("l$", "is")
		elseif word:find("m$") then
			word = word:gsub("m$", "ns")
		elseif word:find("[rz]$") then
			word ..= "es"
		elseif not word:find("s$") then
			word ..= "s"
		end
	end
	return word
end

function Language:_Noun(text)
	local key = text:lower()
	for _, rule in self.Articles do
		if key:sub(1, #rule[1]) == rule[1] then
			local noun = self:_Noun(text:sub(#rule[1] + 1))
			if not noun then
				return nil
			end
			local feminine, plural = self:_Gender(noun)
			return rule[(plural and 4 or 2) + (feminine and 1 or 0)] .. " " .. self.Initial(noun, self.Lower)
		end
	end
	local phrase = self.Nouns[key] or self.Phrases[key]
	if phrase then
		return phrase
	end
	local first, rest = text:match("^(%S+)%s+(.+)$")
	if not first then
		return nil
	end
	local lead, last = text:match("^(.+)%s+(%S+)$")
	local head = self.Nouns[last:lower()] or self.Phrases[last:lower()]
	if head and lead:find("%s") and self.Phrases[lead:lower()] and not self.Adjectives[last:lower()] then
		return head .. " de " .. self.Phrases[lead:lower()]
	end
	if self.Adjectives[first:lower()] then
		local noun = self:_Noun(rest)
		local article = noun and noun:match("^%l+ ")
		if not noun or article then
			return nil
		end
		local word = self:_Inflect(noun, self.Phrases[first:lower()])
		return self.Before[first:lower()] and word .. " " .. noun or noun .. " " .. word
	end
	local base = self:_Noun(lead)
	if not head or not base then
		return nil
	end
	if self.Adjectives[last:lower()] then
		return base .. " " .. self:_Inflect(base, head)
	end
	return head .. " de " .. base
end

function Language:_Clause(text, infinitive)
	text = text:gsub("^(%a)top(s?) (.- from %a+ing)", function(first, last, rest)
		return (first == "S" and "P" or "p") .. "revent" .. last .. " " .. rest
	end)
	text = text:gsub("^([Tt])urn(s?) (o[nf]f?) ", function(first, last, way)
		local verb = way == "on" and "enable" or "disable"
		return (first == "T" and self.Initial(verb, self.Upper) or verb) .. last .. " "
	end):gsub("^([Pp])ick(s?) up ", function(first, last)
		return (first == "P" and "C" or "c") .. "ollect" .. last .. " "
	end)
	local key = text:lower()
	local fixed = self.Clauses[key]
	if fixed then
		return fixed
	end
	local rest, late = key:match("^automatically%s+(.+)$"), key:match("^(.+)%s+automatically$")
	if rest or late then
		local found = self:_Clause(text:sub(rest and -#rest or 1, rest and -1 or #late), infinitive)
		return found and found .. " automaticamente"
	end
	for _, rule in self.Openings do
		if key:sub(1, #rule[1]) == rule[1] then
			local found = self:_Clause(text:sub(#rule[1] + 1), true)
			return found and rule[2] .. found
		end
	end
	for _, rule in self.Joins do
		local at, stop = key:find(rule[1], 1, true)
		if at then
			local first = self:_Clause(text:sub(1, at - 1), infinitive)
			local second = first and self:_Clause(text:sub(stop + 1), rule[2]:find("de$") ~= nil or rule[2] == "para" or rule[2] == "sem")
			if second then
				return self:_Contract(first .. " " .. rule[2] .. " " .. self.Initial(second, self.Lower))
			end
		end
	end
	local pronoun, action = key:match("^(you)%s+(.+)$")
	if not pronoun then
		pronoun, action = key:match("^(it)%s+(.+)$")
	end
	if pronoun then
		local verb, object = action:match("^(%S+)%s*(.*)$")
		local entry = self.Verbs[verb] or self.Thirds[verb]
		local found = entry and (object == "" and "" or self:_Object(object))
		return found and (pronoun == "you" and "você " or "") .. entry[2] .. (found == "" and "" or " " .. found) or nil
	end
	local verb, object = text:match("^(%S+)%s*(.*)$")
	local base, third = self.Verbs[verb:lower()], self.Thirds[verb:lower()]
	local entry = base or third
	if not entry and self.Gerunds[verb:lower()] then
		entry, base = self.Gerunds[verb:lower()], true
	end
	if entry then
		local noun = base and self:_Named(text) and self:_Noun(text)
		if noun then
			return noun
		end
		local word = (infinitive or base) and entry[1] or entry[2]
		if object == "" then
			return word
		end
		local found = self:_Object(object)
		if found then
			return word .. " " .. found
		end
	end
	return self:_Noun(text)
end

function Language:_Named(text)
	local verb, object = text:lower():match("^(%S+)%s+(.+)$")
	return verb ~= nil and self.Unclear[verb] == true and not self.Beings[object]
end

function Language:_Object(text)
	local found = self.Clauses[text:lower()] or self:_Noun(text)
	return found and self.Initial(found, self.Lower)
end

function Language:_Contract(text)
	for _, rule in self.Contractions do
		text = (" " .. text):gsub(" " .. rule[1] .. " ([oa]s?) ", " " .. rule[2] .. "%1 "):sub(2)
	end
	return (text:gsub(" ao redor do? ([oa]s?) ", " ao redor d%1 "))
end

function Language:_Sentence(text)
	local found = self:_Clause(text)
	if not found then
		return nil
	end
	found = self:_Contract(found)
	if #text > 1 and text == text:upper() then
		return self.Upper(found)
	end
	local title = text:find("%s") and true or false
	for word in text:gmatch("%a[%w'%-]*") do
		title = title and (word:find("^%u") ~= nil or self.Small[word] == true)
	end
	found = found:gsub("%S+", function(word)
		if word == self.Upper(word) and #word > 1 then
			return word
		end
		return title and not self.Small[word] and self.Initial(word, self.Upper) or self.Lower(word)
	end)
	return self.Initial(found, text:find("^%u") and self.Upper or self.Lower)
end

for word in ([[
red green blue yellow orange purple pink white black gray grey brown cyan golden dark light solid flat visible invisible hidden
common uncommon rare epic legendary mythic mythical divine secret easy normal hard low medium high small large big fast slow instant smooth
automatic manual silent safe dangerous aggressive passive infinite unlimited strong weak long short wide good bad near single available unavailable
custom random active inactive enabled disabled locked unlocked selected equipped loaded saved copied updated completed finished
private public universal local global permanent temporary dead alive invalid valid wrong correct empty busy lucky online offline connected disconnected
new old advanced basic experimental free full animated filled daily weekly critical magic total maximum minimum max min auto closest nearest
]]):gmatch("%a+") do
	Language.Adjectives[word] = true
end

for word in ("cor vez mão parte noite chave luz equipe morte torre nave árvore classe nuvem fase base rede moto razão flor munição latência cabeça face arma lista posição pele mochila habilidade força situação"):gmatch("%S+") do
	Language.Feminine[word] = true
end

for word in ("mapa dia problema sistema clima tema programa planeta pirata telefone cinema fantasma diagrama caixote coração personagem"):gmatch("%S+") do
	Language.Masculine[word] = true
end

for entry in ([[
show mostrar mostra|display mostrar mostra|hide ocultar oculta|enable ativar ativa|disable desativar desativa|toggle alternar alterna|activate ativar ativa
make deixar deixa|fall cair cai|kick expulsar expulsa|ban banir bane|give dar dá|get obter obtém|collect coletar coleta|gather coletar coleta|farm coletar coleta|buy comprar compra|sell vender vende
kill matar mata|attack atacar ataca|hit acertar acerta|shoot atirar atira|fire atirar atira|aim mirar mira|target mirar mira|lock travar trava
follow seguir segue|teleport teleportar teleporta|move mover move|walk andar anda|run correr corre|jump pular pula|fly voar voa|swim nadar nada|climb escalar escala
open abrir abre|close fechar fecha|start iniciar inicia|stop parar para|pause pausar pausa|reset redefinir redefine|restart reiniciar reinicia|reload recarregar recarrega
save salvar salva|load carregar carrega|delete excluir exclui|remove remover remove|add adicionar adiciona|create criar cria|copy copiar copia|paste colar cola
change alterar altera|set definir define|choose escolher escolhe|select selecionar seleciona|pick escolher escolhe|use usar usa|equip equipar equipa|unlock desbloquear desbloqueia
increase aumentar aumenta|boost aumentar aumenta|decrease diminuir diminui|reduce reduzir reduz|improve melhorar melhora|upgrade melhorar melhora|adjust ajustar ajusta|control controlar controla
draw desenhar desenha|highlight destacar destaca|mark marcar marca|find encontrar encontra|search pesquisar pesquisa|see ver vê|view ver vê|look olhar olha|track rastrear rastreia
prevent impedir impede|avoid evitar evita|block bloquear bloqueia|ignore ignorar ignora|skip pular pula|bypass contornar contorna|protect proteger protege|keep manter mantém
open abrir abre|claim resgatar resgata|redeem resgatar resgata|complete concluir conclui|finish concluir conclui|win vencer vence|play jogar joga|join entrar entra|leave sair sai
heal curar cura|respawn renascer renasce|spawn gerar gera|freeze congelar congela|throw arremessar arremessa|fling arremessar arremessa|spin girar gira|catch pegar pega|grab pegar pega|drop soltar solta
check verificar verifica|update atualizar atualiza|refresh atualizar atualiza|send enviar envia|press pressionar pressiona|click clicar clica|hold segurar segura|type digitar digita
explain explicar explica|need precisar precisa|want querer quer|turn virar vira|touch tocar toca|break quebrar quebra|build construir constrói|place colocar coloca|mine minerar minera|fish pescar pesca
]]):gmatch("[^|\n]+") do
	local word, base, third = entry:match("^(%S+) (%S+) (%S+)")
	local verb = { base, third }
	Language.Verbs[word] = verb
	Language.Thirds[word .. "s"] = verb
	Language.Gerunds[word .. "ing"] = verb
	Language.Gerunds[word:gsub("e$", "") .. "ing"] = verb
	Language.Gerunds[word .. word:sub(-1) .. "ing"] = verb
	Language.Thirds[word .. "es"] = verb
	Language.Thirds[word:gsub("y$", "ies")] = verb
end

for entry in ("attack Ataque|target Alvo|update Atualização|jump Pulo|search Pesquisa|farm Coleta|kill Abate|heal Cura|upgrade Melhoria|block Bloqueio|aim Mira|collect Coleta|run Corrida|walk Caminhada|fly Voo|swim Nado|spin Giro|lock Trava|display Tela|view Visão|track Pista|dodge Esquiva|reload Recarga|auto Automático|select Seleção|save Salvamento|trade Troca|shoot Tiro|fire Tiro|mark Marca|drop Item Solto|drops Itens Soltos|throw Arremesso|teleport Teleporte|press Toque|control Controle"):gmatch("[^|]+") do
	local word, noun = entry:match("^(%S+) (.+)$")
	Language.Nouns[word] = noun
end

for word in ("target aim hit fire spawn view control mark track place search boost jump fish mine run walk fly swim lock block spin display attack reload upgrade kick drop"):gmatch("%S+") do
	Language.Unclear[word] = true
end

for word in ("best better new good bad next first last"):gmatch("%S+") do
	Language.Before[word] = true
	Language.Adjectives[word] = true
end
Language.Adjectives.nearby = true

for word in ("boss bosses enemy enemies player players mob mobs npc npcs monster monsters all everyone target targets everything"):gmatch("%S+") do
	Language.Beings[word] = true
end

for word in ("to of the a an and or in on at for with from by de do da dos das em no na nos nas e ou o os as um uma para por pelo pela pelos pelas com sem até ao aos que quando"):gmatch("%S+") do
	Language.Small[word] = true
end

Language.Determiners = {
	o = "the", a = "the", os = "the", as = "the", seu = "your", sua = "your", seus = "your", suas = "your",
	um = "a", uma = "a", este = "this", esta = "this", todos = "all", todas = "all", cada = "each",
}

Language.Bridges = {
	{ " quando ", " when " }, { " enquanto ", " while " }, { " se ", " if " }, { " sem ", " without " }, { " com ", " with " },
	{ " para o ", " to the " }, { " para a ", " to the " }, { " para ", " to " }, { " no ", " in the " }, { " na ", " in the " }, { " em ", " in " },
	{ " atraves de ", " through " }, { " atraves das ", " through the " }, { " atraves dos ", " through the " }, { " e ", " and " },
}

Language.Reversed = {}
for i, list in { Language.Prefixes, Language.Suffixes } do
	for _, rule in list do
		local word = Language.Initial(rule[1]:gsub("^ ", ""):gsub(" $", ""), Language.Upper)
		local pattern = rule[3] and "^(.+) " .. Language.Fold(rule[3]) .. "[oa]s?$" or "^" .. Language.Fold(rule[2]):gsub(" de %%s$", " d[eoa]s? %%s"):gsub("%%s", "(.+)") .. "$"

		if word ~= "Anti" and word ~= "Removed" then
			table.insert(Language.Reversed, { pattern, i == 1 and word .. " %s" or "%s " .. word })
		end
	end
end

Language.Actions = {}
Language.Idioms = {}
Language.Qualities = {}

Language.Clauses = {
	["you"] = "você",
	["it"] = "isso",
	["them"] = "eles",
	["how fast"] = "a velocidade",
	["faster"] = "mais rápido",
	["slower"] = "mais devagar",
	["higher"] = "mais alto",
	["again"] = "de novo",
	["invisible"] = "invisível",
	["in the air"] = "no ar",
	["mid-air"] = "no ar",
	["the air"] = "o ar",
	["you invisible"] = "você invisível",
	["you faster"] = "você mais rápido",
	["run faster"] = "correr mais rápido",
	["walk faster"] = "andar mais rápido",
	["jump higher"] = "pular mais alto",
	["move faster"] = "andar mais rápido",
	["your screen"] = "sua tela",
	["nothing"] = "nada",
	["everything"] = "tudo",
	["anything"] = "qualquer coisa",
	["anywhere"] = "qualquer lugar",
	["range"] = "alcance",
	["enabled"] = "ativado",
	["disabled"] = "desativado",
}

for source, text in ([[
Language|Idioma
Settings|Configurações
Setting|Configuração
Search...|Pesquisar...
Search|Pesquisar
No results|Nenhum resultado
None|Nenhum
Type...|Digite...
Type here...|Digite aqui...
No preview|Sem prévia
Copied!|Copiado!
Copied|Copiado
Player|Jogador
Players|Jogadores
Tab|Aba
Tabs|Abas
options|opções
Option|Opção
parts|partes
Part|Parte
Theme|Tema
Themes|Temas
Default|Padrão
Sky|Céu
Time of Day|Hora do Dia
Dawn|Amanhecer
Day|Dia
Sunset|Pôr do Sol
Night|Noite
Background|Fundo
Blur|Desfoque
Brightness|Luminosidade
Opacity|Opacidade
Effects|Efeitos
Effect|Efeito
Animated|Animado
Animation|Animação
Animations|Animações
Speed|Velocidade
Particles|Partículas
Intensity|Intensidade
Reduce Motion|Reduzir Movimento
Interface|Janela
Transparency|Transparência
Restore Defaults|Restaurar Padrões
Restore|Restaurar
Mascot|Mascote
Size|Tamanho
Mouse|Cursor
Custom Mouse|Cursor Personalizado
Mouse Size|Tamanho do Cursor
Stream|Transmissão
Stream Mode|Modo Transmissão
Streamer Mode|Modo Transmissão
Toggle|Alternar
Toggles|Alternadores
Button|Botão
Buttons|Botões
Input|Entrada
Inputs|Entradas
Progress|Progresso
Progress Bar|Barra de Progresso
Comment|Comentário
Comments|Comentários
Slider|Controle Deslizante
Sliders|Controles Deslizantes
Dropdown|Lista Suspensa
Dropdowns|Listas Suspensas
Section|Seção
Body|Corpo
Skin Changer|Trocador de Aparência
Skin|Aparência
Skins|Aparências
Weapon|Arma
Weapons|Armas
ESP|Visão
Box|Caixa
Boxes|Caixas
Skeleton|Esqueleto
Health|Vida
Health Bar|Barra de Vida
Name|Nome
Names|Nomes
Tracer|Linha
Tracers|Linhas
Chams|Silhueta
Outline|Contorno
Outlines|Contornos
Full|Completo
Filled|Preenchido
Fill|Preenchimento
Left|Esquerda
Right|Direita
Top|Em Cima
Below|Embaixo
Bottom|Embaixo
Center|Centro
Middle|Meio
Color|Cor
Colors|Cores
X-Ray|Raio-X
Head|Cabeça
Chest|Peito
Torso|Tronco
Upper Torso|Tronco Superior
Lower Torso|Tronco Inferior
Stomach|Barriga
Neck|Pescoço
Arms|Braços
Legs|Pernas
Hands|Mãos
Feet|Pés
Left Arm|Braço Esquerdo
Right Arm|Braço Direito
Left Leg|Perna Esquerda
Right Leg|Perna Direita
Combat|Combate
Visual|Visual
Visuals|Visuais
Movement|Movimento
Misc|Diversos
Miscellaneous|Diversos
Main|Principal
Notify|Notificar
Sections|Seções
Component|Componente
Components|Componentes
Previews|Prévias
This is a notification.|Isto é uma notificação.
Key pressed.|Tecla pressionada.
Right Shift|Shift Direito
Left Shift|Shift Esquerdo
Right Control|Ctrl Direito
Left Control|Ctrl Esquerdo
Right Alt|Alt Direito
Left Alt|Alt Esquerdo
Caps Lock|Caps Lock
Page Up|Page Up
Page Down|Page Down
Home|Início
Dashboard|Painel
Good morning|Bom dia
Good afternoon|Boa tarde
Good evening|Boa noite
Active Functions|Funções Ativas
Nothing is on yet.|Nada ligado ainda.
General|Geral
World|Mundo
Local Player|Jogador Local
Character|Personagem
Teleport|Teleporte
Teleports|Teleportes
Farm|Coleta
Auto Farm|Coleta Automática
Autofarm|Coleta Automática
Shop|Loja
Store|Loja
Inventory|Inventário
Quests|Missões
Quest|Missão
Events|Eventos
Event|Evento
Credits|Créditos
Info|Informações
Information|Informação
About|Sobre
Help|Ajuda
Config|Configuração
Configs|Configurações
Configuration|Configuração
Keybind|Tecla de Atalho
Keybinds|Teclas de Atalho
Hotkey|Tecla de Atalho
Key|Tecla
Keys|Teclas
Target|Alvo
Targets|Alvos
Target Part|Parte do Alvo
Aim Part|Parte da Mira
Aim|Mira
Aimbot|Mira Automática
Aim Assist|Assistência de Mira
Silent Aim|Mira Silenciosa
Aim Lock|Trava de Mira
Lock On|Travar no Alvo
Smoothness|Suavidade
Smoothing|Suavização
Prediction|Predição
Accuracy|Precisão
Hit Chance|Chance de Acerto
Hitbox|Área de Acerto
Hitboxes|Áreas de Acerto
Hitbox Expander|Expansor de Acerto
Hitbox Size|Tamanho do Acerto
Field of View|Campo de Visão
FOV|Campo de Visão
FOV Circle|Círculo de Visão
Show FOV|Mostrar Campo de Visão
FOV Size|Tamanho da Visão
FOV Radius|Raio da Visão
Triggerbot|Gatilho Automático
Trigger Bot|Gatilho Automático
Auto Shoot|Tiro Automático
Auto Fire|Tiro Automático
Auto Reload|Recarga Automática
Auto Clicker|Clique Automático
Auto Click|Clique Automático
Auto Attack|Ataque Automático
Auto Parry|Defesa Automática
Auto Block|Bloqueio Automático
Auto Collect|Coleta Automática
Auto Sell|Venda Automática
Auto Buy|Compra Automática
Auto Quest|Missão Automática
Auto Equip|Equipar Automático
Auto Heal|Cura Automática
Auto Jump|Pulo Automático
Auto Sprint|Corrida Automática
Auto Rebirth|Renascimento Automático
Auto Upgrade|Melhoria Automática
Auto Open|Abertura Automática
Auto Hatch|Chocagem Automática
Auto Win|Vitória Automática
Auto Join|Entrada Automática
Auto Save|Salvamento Automático
Auto Load|Carregamento Automático
Auto Execute|Execução Automática
Kill Aura|Aura de Morte
Reach|Alcance
Recoil|Recuo
No Recoil|Sem Recuo
No Spread|Sem Dispersão
Spread|Dispersão
Rapid Fire|Tiro Rápido
Fire Rate|Cadência de Tiro
Infinite Ammo|Munição Infinita
Ammo|Munição
Reload|Recarregar
Instant Reload|Recarga Instantânea
Damage|Dano
Damage Multiplier|Multiplicador de Dano
Multiplier|Multiplicador
One Hit|Um Golpe
Team|Equipe
Teams|Equipes
Team Check|Verificar Equipe
Team Color|Cor da Equipe
Team Colors|Cores da Equipe
Wall Check|Verificar Parede
Visible Check|Verificar Visibilidade
Visibility Check|Verificar Visibilidade
Alive Check|Verificar Vivos
Friend Check|Verificar Amigos
Friends|Amigos
Friend|Amigo
Enemy|Inimigo
Enemies|Inimigos
Ally|Aliado
Allies|Aliados
Everyone|Todos
All|Todos
All Players|Todos os Jogadores
Nearest|Mais Próximo
Closest|Mais Próximo
Closest Player|Jogador Mais Próximo
Nearest Player|Jogador Mais Próximo
Random|Aleatório
Custom|Personalizado
NPC|Personagem do Jogo
NPCs|Personagens do Jogo
Boss|Chefe
Bosses|Chefes
Mob|Monstro
Mobs|Monstros
Monster|Monstro
Monsters|Monstros
Preview|Prévia
Distance|Distância
Max Distance|Distância Máxima
Maximum Distance|Distância Máxima
Range|Alcance
Radius|Raio
Thickness|Espessura
Text Size|Tamanho do Texto
Text Color|Cor do Texto
Text|Texto
Font|Fonte
Glow|Brilho
Highlight|Destaque
Highlights|Destaques
Wallhack|Visão na Parede
Crosshair|Mira na Tela
Radar|Radar
Items|Itens
Item|Item
Item ESP|Visão de Itens
Player ESP|Visão de Jogadores
Chests|Baús
Chest ESP|Visão de Baús
Loot|Saque
Coin|Moeda
Coins|Moedas
Money|Dinheiro
Cash|Dinheiro
Gems|Gemas
Gem|Gema
Gold|Ouro
Silver|Prata
Bronze|Bronze
Diamond|Diamante
Diamonds|Diamantes
Tokens|Fichas
Points|Pontos
Level|Nível
Levels|Níveis
XP|Experiência
Experience|Experiência
Fullbright|Brilho Total
Full Bright|Brilho Total
No Fog|Sem Neblina
Fog|Neblina
Shadows|Sombras
Shadow|Sombra
Lighting|Iluminação
Light|Claro
Dark|Escuro
Ambient|Ambiente
Weather|Clima
Time|Tempo
Camera|Câmera
Third Person|Terceira Pessoa
First Person|Primeira Pessoa
Free Cam|Câmera Livre
Freecam|Câmera Livre
Zoom|Aproximação
Max Zoom|Aproximação Máxima
Walk Speed|Velocidade de Caminhada
WalkSpeed|Velocidade de Caminhada
Run Speed|Velocidade de Corrida
Speed Boost|Velocidade Extra
Speed Hack|Super Velocidade
Speed Multiplier|Multiplicador de Velocidade
Jump Power|Força do Pulo
JumpPower|Força do Pulo
Jump Height|Altura do Pulo
Jump|Pulo
High Jump|Pulo Alto
Double Jump|Pulo Duplo
Infinite Jump|Pulo Infinito
Fly|Voar
Flight|Voo
Fly Speed|Velocidade de Voo
Noclip|Atravessar Paredes
No Clip|Atravessar Paredes
Gravity|Gravidade
Low Gravity|Baixa Gravidade
Sprint|Correr
Dash|Investida
Infinite Dash|Investida Infinita
Infinite Stamina|Vigor Infinito
Stamina|Vigor
Swim|Nadar
Climb|Escalar
Spider|Aranha
Spin|Girar
Spin Bot|Giro Automático
Spinbot|Giro Automático
Bunny Hop|Pulo Contínuo
Anti Aim|Anti-Mira
Anti AFK|Antiausência
Anti-AFK|Antiausência
Anti Kick|Anti-Expulsão
Anti Ban|Anti-Banimento
Anti Void|Anti-Vazio
Anti Fling|Anti-Arremesso
Anti Ragdoll|Antiqueda
Anti Stun|Anti-Atordoamento
Anti Lag|Antitravamento
God Mode|Modo Invencível
Godmode|Modo Invencível
Invisible|Invisível
Invisibility|Invisibilidade
Infinite Health|Vida Infinita
Infinite Money|Dinheiro Infinito
Infinite Energy|Energia Infinita
Infinite Mana|Mana Infinita
Energy|Energia
Mana|Mana
Shield|Escudo
Armor|Armadura
Heal|Curar
Respawn|Renascer
Reset|Redefinir
Reset Character|Reiniciar Personagem
Kill|Matar
Kill All|Matar Todos
Kills|Abates
Deaths|Mortes
Bring|Trazer
Bring All|Trazer Todos
Fling|Arremessar
Freeze|Congelar
Spectate|Assistir
Follow|Seguir
Follow Player|Seguir Jogador
Select Player|Selecionar Jogador
Teleport to Player|Teleportar até o Jogador
Click Teleport|Teleporte por Clique
Save Position|Salvar Posição
Load Position|Carregar Posição
Position|Posição
Location|Local
Locations|Locais
Island|Ilha
Islands|Ilhas
Spawn|Ponto de Renascimento
Spawn Point|Ponto de Renascimento
Map|Mapa
Maps|Mapas
Zone|Zona
Area|Área
Waypoint|Ponto de Referência
Waypoints|Pontos de Referência
Server|Servidor
Servers|Servidores
Server Hop|Trocar de Servidor
Rejoin|Reentrar
Rejoin Server|Reentrar no Servidor
Join Server|Entrar no Servidor
Leave|Sair
Game|Jogo
Games|Jogos
Script|Código
Scripts|Códigos
Execute|Executar
Run|Executar
Start|Iniciar
Stop|Parar
Pause|Pausar
Resume|Continuar
Play|Jogar
Loop|Repetir
Enable|Ativar
Enabled|Ativado
Disable|Desativar
Disabled|Desativado
Active|Ativo
Inactive|Inativo
On|Ligado
Off|Desligado
Yes|Sim
No|Não
OK|OK
Cancel|Cancelar
Confirm|Confirmar
Apply|Aplicar
Save|Salvar
Save Config|Salvar Configuração
Load|Carregar
Load Config|Carregar Configuração
Delete|Excluir
Delete Config|Excluir Configuração
Config Name|Nome da Configuração
Create|Criar
Edit|Editar
Add|Adicionar
Add Progress|Adicionar Progresso
Remove|Remover
Clear|Limpar
Copy|Copiar
Paste|Colar
Copy Link|Copiar Link
Refresh|Atualizar
Update|Atualizar
Updates|Atualizações
Updated|Atualizado
Version|Versão
Download|Baixar
Open|Abrir
Close|Fechar
Minimize|Minimizar
Show|Mostrar
Hide|Ocultar
Hide UI|Ocultar Interface
Toggle UI|Mostrar ou Ocultar Interface
Unload|Descarregar
Destroy|Destruir
Destroy UI|Remover Interface
Exit|Sair
Back|Voltar
Next|Próximo
Previous|Anterior
First|Primeiro
Last|Último
New|Novo
Old|Antigo
Select|Selecionar
Select All|Selecionar Todos
Selected|Selecionado
Choose|Escolher
Change|Alterar
Use|Usar
Equip|Equipar
Equipped|Equipado
Unequip|Desequipar
Unlock|Desbloquear
Unlock All|Desbloquear Tudo
Unlocked|Desbloqueado
Lock|Travar
Locked|Bloqueado
Buy|Comprar
Sell|Vender
Sell All|Vender Tudo
Collect|Coletar
Collect All|Coletar Tudo
Claim|Resgatar
Claim All|Resgatar Tudo
Redeem|Resgatar
Redeem Code|Resgatar Código
Code|Código
Codes|Códigos
Upgrade|Melhorar
Upgrades|Melhorias
Craft|Fabricar
Trade|Trocar
Give|Dar
Get|Obter
Drop|Soltar
Pick Up|Pegar
Throw|Arremessar
Attack|Atacar
Attack Speed|Velocidade de Ataque
Defense|Defesa
Strength|Força
Power|Poder
Luck|Sorte
Skill|Habilidade
Skills|Habilidades
Ability|Habilidade
Abilities|Habilidades
Cooldown|Tempo de Recarga
No Cooldown|Sem Tempo de Recarga
Delay|Atraso
Duration|Duração
Interval|Intervalo
Amount|Quantidade
Count|Contagem
Number|Número
Value|Valor
Maximum|Máximo
Minimum|Mínimo
Max|Máximo
Min|Mínimo
Width|Largura
Height|Altura
Length|Comprimento
Scale|Escala
Offset|Deslocamento
Rotation|Rotação
Angle|Ângulo
Direction|Direção
Volume|Volume
Sound|Som
Sounds|Sons
Music|Música
Mute|Silenciar
Mode|Modo
Modes|Modos
Type|Tipo
Types|Tipos
Method|Método
Style|Estilo
Priority|Prioridade
Quality|Qualidade
Performance|Desempenho
FPS|FPS
FPS Boost|Mais Desempenho
Boost FPS|Melhorar Desempenho
FPS Counter|Contador de Quadros
Unlock FPS|Liberar Quadros
Ping|Latência
Status|Situação
Loading|Carregando
Loading...|Carregando...
Loaded|Carregado
Waiting|Aguardando
Waiting...|Aguardando...
Ready|Pronto
Done|Concluído
Complete|Concluído
Completed|Concluído
Finished|Finalizado
Success|Sucesso
Successful|Concluído
Saved|Salvo
Failed|Falhou
Error|Erro
Warning|Aviso
Notice|Aviso
Alert|Alerta
Notification|Notificação
Notifications|Notificações
Show Notifications|Mostrar Notificações
Message|Mensagem
Messages|Mensagens
Chat|Bate-papo
Send|Enviar
Spam|Envio em Massa
Chat Spam|Envio em Massa no Bate-papo
Admin|Administrador
Owner|Dono
Moderator|Moderador
User|Usuário
Users|Usuários
Username|Nome de Usuário
Password|Senha
Enter Key|Digite a Chave
Get Key|Obter Chave
Check Key|Verificar Chave
Invalid Key|Chave Inválida
Valid Key|Chave Válida
Discord|Discord
Join Discord|Entrar no Discord
Website|Site
Support|Suporte
Developer|Desenvolvedor
Developers|Desenvolvedores
Made by|Feito por
Thanks|Obrigado
Welcome|Bem-vindo
Description|Descrição
Title|Título
Content|Conteúdo
Image|Imagem
Icon|Ícone
List|Lista
Whitelist|Lista Branca
Blacklist|Lista Negra
Filter|Filtro
Filters|Filtros
Sort|Ordenar
Actions|Ações
Action|Ação
Features|Funções
Feature|Função
Functions|Funções
Tools|Ferramentas
Tool|Ferramenta
Advanced|Avançado
Basic|Básico
Extra|Extra
Extras|Extras
Other|Outro
Others|Outros
Experimental|Experimental
Beta|Em Teste
Premium|Premium
Free|Grátis
Vehicle|Veículo
Vehicles|Veículos
Vehicle Speed|Velocidade do Veículo
Car|Carro
Cars|Carros
Car Speed|Velocidade do Carro
Boat|Barco
Pet|Mascote
Pets|Mascotes
Egg|Ovo
Eggs|Ovos
Fruit|Fruta
Fruits|Frutas
Fish|Peixe
Fishing|Pesca
Auto Fish|Pesca Automática
Mining|Mineração
Auto Mine|Mineração Automática
Tree|Árvore
Trees|Árvores
Wood|Madeira
Stone|Pedra
Iron|Ferro
Food|Comida
Water|Água
Fire|Fogo
Ice|Gelo
Earth|Terra
Wind|Vento
Door|Porta
Doors|Portas
Wall|Parede
Walls|Paredes
Race|Corrida
Rank|Classificação
Rebirth|Renascimento
Rebirths|Renascimentos
Prestige|Prestígio
Round|Rodada
Win|Vencer
Wins|Vitórias
Murderer|Assassino
Sheriff|Xerife
Innocent|Inocente
Innocents|Inocentes
Killer|Assassino
Survivor|Sobrevivente
Survivors|Sobreviventes
Police|Polícia
Criminal|Criminoso
Prisoner|Prisioneiro
Rifle|Fuzil
Pistol|Pistola
Shotgun|Escopeta
Sniper|Fuzil de Precisão
Sword|Espada
Swords|Espadas
Knife|Faca
Knives|Facas
Bow|Arco
Gun|Arma
Guns|Armas
Grenade|Granada
Gun Mods|Modificações de Arma
Classic|Clássico
Star|Estrela
Red|Vermelho
Green|Verde
Blue|Azul
Yellow|Amarelo
Orange|Laranja
Purple|Roxo
Pink|Rosa
White|Branco
Black|Preto
Gray|Cinza
Grey|Cinza
Brown|Marrom
Cyan|Ciano
Rainbow|Arco-íris
Rainbow Mode|Modo Arco-íris
Common|Comum
Uncommon|Incomum
Rare|Raro
Epic|Épico
Legendary|Lendário
Mythic|Mítico
Mythical|Mítico
Divine|Divino
Secret|Secreto
Easy|Fácil
Normal|Normal
Hard|Difícil
Low|Baixo
Medium|Médio
High|Alto
Ultra|Ultra
Small|Pequeno
Large|Grande
Big|Grande
Fast|Rápido
Slow|Lento
Instant|Instantâneo
Smooth|Suave
Always|Sempre
Never|Nunca
Hold|Segurar
Press|Pressionar
Click|Clique
Double Click|Clique Duplo
Keyboard|Teclado
Controller|Controle
Mobile|Celular
Second|Segundo
seconds|segundos
Minute|Minuto
minutes|minutos
Hour|Hora
hours|horas
days|dias
studs|unidades
meters|metros
Use comments to explain what a feature does before the user enables it.|Use comentários para explicar o que uma função faz antes de o usuário ativá-la.
Makes your character run faster.|Faz seu personagem correr mais rápido.
Use the Speed slider to choose how fast.|Use o controle Velocidade para escolher o quanto.
Lets you jump again while you are in the air.|Permite pular de novo enquanto você está no ar.
Lets you walk through walls.|Permite atravessar paredes.
Lets you fly around the map.|Permite voar pelo mapa.
Shows players through walls.|Mostra os jogadores através das paredes.
Are you sure?|Tem certeza?
This cannot be undone.|Isso não pode ser desfeito.
Settings saved.|Configurações salvas.
Config saved.|Configuração salva.
Config loaded.|Configuração carregada.
Script loaded.|Código carregado.
Script loaded successfully.|Código carregado com sucesso.
Player not found.|Jogador não encontrado.
Not supported.|Não compatível.
Coming soon|Em breve
Type your key in the box first.|Digite sua chave no campo primeiro.
This key is not valid. Check it and try again.|Esta chave não é válida. Confira e tente de novo.
Key accepted! Welcome to ayonlib.|Chave aceita! Boas-vindas ao ayonlib.
You can buy your key on our Discord. I copied the link for you.|Você pode comprar sua chave no nosso Discord. Já copiei o link para você.
You can get your key on our Discord. I copied the link for you.|Você pode pegar sua chave no nosso Discord. Já copiei o link para você.
Join our Discord|Entre no nosso Discord
Checking...|Verificando...
Enter your key...|Digite sua chave...
Open / Close|Abrir / Fechar
Equips the rod, casts, shakes and reels.|Equipa a vara, arremessa, balança e puxa o peixe.
Finishes both minigames after the Instant Delay.|Termina os dois minijogos depois do Atraso Instantâneo.
Keeps the best bait you own equipped.|Mantém equipada a melhor isca que você tem.
Choose baits to use only those.|Escolha iscas para usar só elas.
Stand close to the water with cages in your bag.|Fique perto da água com gaiolas na mochila.
With rarities chosen, keeps mutated, Shiny, Sparkling and Alpha fish.|Com raridades escolhidas, guarda os peixes mutados, Shiny, Sparkling e Alpha.
Protects the fish chosen below from being sold.|Impede que os peixes escolhidos abaixo sejam vendidos.
Rolls until the chosen result appears.|Gira até sair o resultado escolhido.
The finished fish is favourited.|O peixe pronto vai para os favoritos.
Picks the relic that can give the chosen enchants and stops when one lands.|Escolhe a relíquia que pode dar os encantamentos escolhidos e para quando sair um deles.
Goes to each chosen puzzle, catches or picks up what it asks for, solves it and comes back.|Vai até cada enigma escolhido, pesca ou pega o que ele pede, resolve e volta.
Solves the six layers of Olympus, fishes and sells for each layer's rod and buys the Olympian Godbreaker.|Resolve as seis camadas do Olimpo, pesca e vende para comprar a vara de cada camada e compra a Olympian Godbreaker.
Needs level 981 and about 129M C$ in all; while only level or coins are missing it fishes in the Carrot Garden.|Precisa do nível 981 e de cerca de 129M C$ no total; enquanto faltar só nível ou moedas, pesca no Carrot Garden.
Starts the trial and reports the finish after the chosen time.|Inicia o desafio e informa a chegada depois do tempo escolhido.
Drives through the checkpoints while you sit in the boat.|Passa pelos checkpoints enquanto você está sentado no barco.
Plays your moves while a chess match is open.|Faz as suas jogadas enquanto uma partida de xadrez está aberta.
Checks every reward every two minutes.|Verifica todas as recompensas a cada dois minutos.
Plays Santa's questline: talks, repairs, fishes, sells and buys what it asks for with Peppermints.|Faz as missões do Papai Noel: conversa, conserta, pesca, vende e compra o que for pedido com Peppermints.
Also opens spare presents, today's calendar gift and the Ornament Rush.|Também abre os presentes que sobram, o presente do dia no calendário e o Ornament Rush.
With only the Ornament Rush left to do, Auto Christmas changes servers until it finds one.|Quando só falta o Ornament Rush, o Natal Automático troca de servidor até encontrar um.
Picks up loaded items.|Pega os itens carregados no mapa.
Crystals and fragments can cost C$: type their name in Only Collect to take them.|Cristais e fragmentos podem custar C$: digite o nome deles em Only Collect para pegar.
Without this only items in reach are collected.|Sem isso, só os itens ao alcance são coletados.
Pays Jack Marrow 250 C$ per map, or 700 C$ for three or more.|Paga ao Jack Marrow 250 C$ por mapa, ou 700 C$ por três ou mais.
WASD to move, Space to go up and Left Ctrl to go down.|WASD para se mover, Espaço para subir e Ctrl Esquerdo para descer.
Hold W while driving.|Segure W enquanto dirige.
Stops the idle kick.|Impede que você seja expulso por ficar parado.
Shows the radar tags without owning the item.|Mostra as marcas do radar sem precisar ter o item.
Limits the frames per second to save CPU, GPU and battery.|Limita os quadros por segundo para poupar CPU, GPU e bateria.
Runs the hub again after a server change.|Executa o hub de novo depois de trocar de servidor.
Your options are saved and loaded by themselves.|Suas opções são salvas e carregadas sozinhas.
Turns the aim key on.|Ativa a tecla de mira.
Only aims at what a bullet can reach.|Só mira no que uma bala consegue atingir.
Shots go to the selected part without moving your camera.|Os tiros vão para a parte selecionada sem mover sua câmera.
Also shoots through walls that the weapon in your hand can go through.|Também atira através das paredes que a arma na sua mão consegue atravessar.
Shoots by itself when your crosshair is on an enemy.|Atira sozinho quando sua mira está em um inimigo.
Flashbangs no longer blind or deafen you.|As granadas de luz não cegam nem ensurdecem mais você.
Your aim stays still while you shoot.|Sua mira fica parada enquanto você atira.
The spread stays the same.|A dispersão continua a mesma.
Hold the jump key to keep jumping.|Segure a tecla de pulo para continuar pulando.
Gains speed in the air during the bunny hop.|Ganha velocidade no ar durante o bunny hop.
Others see you spinning.|Os outros veem você girando.
Your camera and your walk stay the same.|Sua câmera e seu jeito de andar continuam iguais.
Shows your body from behind, holding the weapon you have equipped.|Mostra seu corpo por trás, segurando a arma que você equipou.
Shows only enemies.|Mostra só os inimigos.
Resets your character every 10 minutes|Reinicia seu personagem a cada 10 minutos
English|Inglês
Chest Finder|Localizador de Baús
HP|Vida
Timer|Temporizador
Circle|Círculo
Line|Linha
Lines|Linhas
Point|Ponto
Bar|Barra
Counter|Contador
Finder|Localizador
Boost|Aumento
Changer|Trocador
Viewer|Visualizador
Manager|Gerenciador
Menu|Menu
Page|Página
Window|Janela
Screen|Tela
Panel|Painel
Label|Rótulo
Bot|Robô
Bots|Robôs
Object|Objeto
Objects|Objetos
Bullet|Bala
Bullets|Balas
Shot|Tiro
Shots|Tiros
Hit|Acerto
Hits|Acertos
Death|Morte
Spot|Ponto
Place|Lugar
Places|Lugares
Base|Base
Tower|Torre
Towers|Torres
House|Casa
Castle|Castelo
City|Cidade
Village|Vila
Dungeon|Masmorra
Dungeons|Masmorras
Raid|Invasão
Raids|Invasões
Wave|Onda
Waves|Ondas
Battle|Batalha
War|Guerra
Duel|Duelo
Match|Partida
Lobby|Saguão
Arena|Arena
Portal|Portal
Dragon|Dragão
Ghost|Fantasma
Zombie|Zumbi
Zombies|Zumbis
Pirate|Pirata
Pirates|Piratas
Animal|Animal
Animals|Animais
Dog|Cachorro
Cat|Gato
Horse|Cavalo
Seed|Semente
Seeds|Sementes
Plant|Planta
Plants|Plantas
Flower|Flor
Flowers|Flores
Garden|Jardim
Gun Skin|Aparência da Arma
Material|Material
Materials|Materiais
Resource|Recurso
Resources|Recursos
Reward|Recompensa
Rewards|Recompensas
Prize|Prêmio
Gift|Presente
Gifts|Presentes
Crate|Caixote
Crates|Caixotes
Case|Caixa
Cases|Caixas
Ticket|Bilhete
Tickets|Bilhetes
Daily|Diário
Weekly|Semanal
Spins|Giros
Crystal|Cristal
Crystals|Cristais
Ore|Minério
Ores|Minérios
Pickaxe|Picareta
Axe|Machado
Rod|Vara
Fishing Rod|Vara de Pesca
Backpack|Mochila
Bag|Bolsa
Storage|Depósito
Hat|Chapéu
Hats|Chapéus
Clothes|Roupas
Shirt|Camisa
Pants|Calça
Trail|Rastro
Trails|Rastros
Wing|Asa
Wings|Asas
Aura|Aura
Auras|Auras
Emote|Gesto
Emotes|Gestos
Dance|Dança
Badge|Medalha
Badges|Medalhas
Achievement|Conquista
Achievements|Conquistas
Stats|Estatísticas
Statistics|Estatísticas
Leaderboard|Classificação
Score|Pontuação
Kill Streak|Sequência de Abates
Class|Classe
Classes|Classes
Role|Função
Guild|Guilda
Clan|Clã
Party|Grupo
Group|Grupo
Leader|Líder
Member|Membro
Members|Membros
Guest|Visitante
Staff|Equipe de Administração
Staff Detector|Detector de Administradores
Detector|Detector
Detection|Detecção
Bypass|Contornar
Protection|Proteção
Safe Mode|Modo Seguro
Safe Zone|Zona Segura
Walk|Andar
Movement Speed|Velocidade de Movimento
Velocity|Velocidade
Force|Força
Physics|Física
Collision|Colisão
Collisions|Colisões
Platform|Plataforma
Ground|Chão
Floor|Chão
Roof|Telhado
Sun|Sol
Moon|Lua
Rain|Chuva
Snow|Neve
Cloud|Nuvem
Clouds|Nuvens
Grass|Grama
Texture|Textura
Textures|Texturas
Remove Textures|Remover Texturas
Graphics|Gráficos
Render|Renderização
Resolution|Resolução
Saturation|Saturação
Contrast|Contraste
Exposure|Exposição
View|Visão
Viewmodel|Modelo da Arma
Model|Modelo
Models|Modelos
Bone|Osso
Bones|Ossos
Corner|Canto
Corners|Cantos
Corner Box|Caixa de Cantos
Arrow|Seta
Arrows|Setas
Offscreen Arrows|Setas Fora da Tela
Dot|Ponto
Dots|Pontos
Marker|Marcador
Hitmarker|Marcador de Acerto
Hit Marker|Marcador de Acerto
Hit Sound|Som de Acerto
Hitsound|Som de Acerto
Head Dot|Ponto na Cabeça
Gap|Espaço
Space|Espaço
Padding|Margem
Alpha|Transparência
Hue|Matiz
Gradient|Degradê
Solid|Sólido
Flat|Liso
Visible|Visível
Hidden|Oculto
Sticky Aim|Mira Grudada
Aim Key|Tecla da Mira
Aim Speed|Velocidade da Mira
Humanize|Humanizar
Recoil Control|Controle de Recuo
Control|Controle
Controls|Controles
Wallbang|Tiro Através da Parede
Penetration|Penetração
Critical|Crítico
Crit Chance|Chance de Crítico
Chance|Chance
Bonus|Bônus
Combo|Combo
Punch|Soco
Kick|Chute
Block|Bloquear
Dodge|Esquivar
Parry|Defender
Stun|Atordoamento
Knockback|Empurrão
Weapon Speed|Velocidade da Arma
Magnet|Ímã
Item Magnet|Ímã de Itens
Trap|Armadilha
Traps|Armadilhas
Generator|Gerador
Generators|Geradores
Button Color|Cor do Botão
Accent Color|Cor de Destaque
Accent|Destaque
Menu Key|Tecla do Menu
Menu Keybind|Tecla do Menu
Profile|Perfil
Profiles|Perfis
File|Arquivo
Files|Arquivos
Folder|Pasta
Link|Link
Invite|Convite
Invite Link|Link de Convite
Changelog|Novidades
News|Novidades
Update Log|Novidades
FAQ|Perguntas Frequentes
Question|Pergunta
Answer|Resposta
Report|Denunciar
Feedback|Opinião
Bug|Erro
Bugs|Erros
Universal|Universal
Local|Local
Global|Global
Private|Privado
Public|Público
Private Server|Servidor Privado
Session|Sessão
Executor|Executor
Console|Console
Output|Saída
Debug|Depuração
Developer Mode|Modo Desenvolvedor
Test|Teste
Example|Exemplo
Examples|Exemplos
Tutorial|Tutorial
Guide|Guia
Rules|Regras
Attention|Atenção
Important|Importante
Tip|Dica
Tips|Dicas
Note|Nota
Reminder|Lembrete
Today|Hoje
Yesterday|Ontem
Tomorrow|Amanhã
Now|Agora
Later|Depois
Before|Antes
After|Depois
Date|Data
Week|Semana
Month|Mês
Year|Ano
Frequency|Frequência
Rate|Taxa
Percent|Porcentagem
Percentage|Porcentagem
Total|Total
Limit|Limite
Threshold|Limite
Price|Preço
Cost|Custo
Sale|Promoção
Discount|Desconto
Permanent|Permanente
Temporary|Temporário
Available|Disponível
Unavailable|Indisponível
Online|Conectado
Offline|Desconectado
Connected|Conectado
Disconnected|Desconectado
Connecting...|Conectando...
Connection|Conexão
Executing|Executando
Running|Executando
Stopped|Parado
Paused|Pausado
Started|Iniciado
Enter|Entrar
Join|Entrar
Invite Friends|Convidar Amigos
Accept|Aceitar
Decline|Recusar
Deny|Negar
Allow|Permitir
Continue|Continuar
Skip|Pular
Retry|Tentar de Novo
Try Again|Tentar de Novo
Submit|Enviar
Finish|Concluir
Undo|Desfazer
Redo|Refazer
Rename|Renomear
Duplicate|Duplicar
Import|Importar
Export|Exportar
Reload UI|Recarregar Interface
Panic|Pânico
Panic Key|Tecla de Pânico
Ignore|Ignorar
Automatic|Automático
Auto|Automático
Manual|Manual
Silent|Silencioso
Safe|Seguro
Dangerous|Perigoso
Legit|Discreto
Rage|Agressivo
Aggressive|Agressivo
Passive|Passivo
Infinite|Infinito
Unlimited|Ilimitado
Strong|Forte
Weak|Fraco
Long|Longo
Short|Curto
Wide|Largo
Best|Melhor
Better|Melhor
Nearby|Próximo
Good|Bom
Bad|Ruim
Near|Perto
Far|Longe
Same|Mesmo
Single|Único
Multiple|Múltiplos
Multi|Múltiplo
Front|Frente
Behind|Atrás
Up|Cima
Down|Baixo
Forward|Frente
Backward|Trás
Inside|Dentro
Outside|Fora
Horizontal|Horizontal
Vertical|Vertical
Teleport Tool|Ferramenta de Teleporte
Humanoid|Humanoide
Dead|Morto
Alive|Vivo
Damaged|Danificado
Invalid|Inválido
Valid|Válido
Wrong|Errado
Correct|Correto
Empty|Vazio
Busy|Ocupado
Lucky|Sortudo
Golden|Dourado
Dark Mode|Modo Escuro
Light Mode|Modo Claro
Head Size|Tamanho da Cabeça
Arm|Braço
Leg|Perna
Hand|Mão
Foot|Pé
Face|Rosto
Eye|Olho
Eyes|Olhos
Hair|Cabelo
Heart|Coração
Spell|Feitiço
Spells|Feitiços
Magic|Magia
Potion|Poção
Potions|Poções
Ship|Navio
Plane|Avião
Bike|Moto
Nitro|Nitro
Fuel|Combustível
Engine|Motor
Wheel|Roda
Wheels|Rodas
Track|Pista
Checkpoint|Ponto de Controle
Checkpoints|Pontos de Controle
Stage|Fase
Stages|Fases
Finish Line|Linha de Chegada
Auto Finish|Conclusão Automática
Obby|Percurso
Tycoon|Império
Simulator|Simulador
Key System|Sistema de Chave
System|Sistema
Please wait...|Aguarde...
Please wait|Aguarde
Something went wrong.|Algo deu errado.
Invalid key.|Chave inválida.
Key accepted.|Chave aceita.
Link copied.|Link copiado.
Feature not available.|Função não disponível.
Not found|Não encontrado
Not available|Não disponível
Press any key|Pressione qualquer tecla
Press a key...|Pressione uma tecla...
No target|Sem alvo
No key|Sem tecla
Thank you|Obrigado
Thanks for using|Obrigado por usar
Welcome back|Bem-vindo de volta
Hello|Olá
Hi|Oi
Good luck|Boa sorte
Have fun|Divirta-se
Coming soon...|Em breve...
Work in progress|Em desenvolvimento
Under maintenance|Em manutenção
Maintenance|Manutenção
]]):gmatch("([^|\n]+)|([^\n]+)") do
	Language:Add(source, text)
end
do
	local words = {}
	for word in Language.Verbs do
		table.insert(words, word)
	end
	table.sort(words)
	for _, word in words do
		for _, form in Language.Verbs[word] do
			form = Language.Fold(form)
			Language.Actions[form] = Language.Actions[form] or Language.Initial(word, Language.Upper)
		end
	end
	words = {}
	for word in Language.Clauses do
		table.insert(words, word)
	end
	table.sort(words)
	for _, word in words do
		local form = Language.Fold(Language.Clauses[word])
		if word ~= "how fast" then
			Language.Idioms[form] = Language.Idioms[form] or word
		end
	end
	words = {}
	for word in Language.Adjectives do
		table.insert(words, word)
	end
	table.sort(words)
	for _, word in words do
		local quality = Language.Phrases[word]
		if quality and not quality:find("%s") then
			for _, noun in { "o", "a", "os", "as" } do
				local form = Language.Fold(Language:_Inflect(({ o = "mapa", a = "casa", os = "mapas", as = "casas" })[noun], quality))
				Language.Qualities[form] = Language.Qualities[form] or Language.Initial(word, Language.Upper)
			end
		end
	end
end
for source, text in {
	["Copied! Paste it in your browser."] = "Copiado! Cole no seu navegador.",
	["Couldn't load this server."] = "Não deu para carregar o servidor.",
	["Video"] = "Vídeo",
	["Videos"] = "Vídeos",
	["Images"] = "Imagens",
} do
	Language:Add(source, text)
end
Language:Load()

local GetIdentity = getthreadidentity or getidentity or get_thread_identity
local SetIdentity = setthreadidentity or setidentity or set_thread_identity
local Identity = GetIdentity and SetIdentity and GetIdentity()

local function Guard()
	if Identity and GetIdentity() ~= Identity then
		SetIdentity(Identity)
	end
end

local function Create(class, props, children)
	Guard()
	local inst = Instance.new(class)
	for k, v in props or {} do
		if k ~= "Parent" and k ~= "Literal" then
			if type(v) == "table" and v.Token then
				Painted.Add(inst, k, v.Token)
			else
				inst[k] = v
			end
		end
	end
	if class == "TextBox" then
		Language:Bind(inst, "PlaceholderText")
	elseif class == "TextLabel" and not props.Literal or class == "TextButton" and inst.Text ~= "" then
		Language:Bind(inst, "Text")
	end
	for _, child in children or {} do
		child.Parent = inst
	end
	if props and props.Parent then
		inst.Parent = props.Parent
	end
	return inst
end

local function Tween(inst, time, props, style, direction)
	Guard()
	local tween = TweenService:Create(inst, TweenInfo.new(time, style or Enum.EasingStyle.Quint, direction or Enum.EasingDirection.Out), props)
	tween:Play()
	return tween
end

local function GetGuiParent()
	if typeof(gethui) == "function" then
		local ok, hui = pcall(gethui)
		if ok and typeof(hui) == "Instance" then
			return hui
		end
	end
	local ok = pcall(function()
		return CoreGui:GetChildren()
	end)
	if ok then
		return CoreGui
	end
	return Players.LocalPlayer:WaitForChild("PlayerGui")
end

local function GetIconSet()
	if IconSet ~= nil then
		return IconSet
	end
	IconSet = false
	pcall(function()
		local module = cloneref(game:GetService("CorePackages")).Packages._Index.FoundationImages.FoundationImages.Images
		local set = require(module)
		if typeof(set) == "table" then
			IconSet = set
		end
	end)
	return IconSet
end

local Icons = {
	aimbot = 105042592569050,
	apple = 127703048356762,
	armor = 116635851343778,
	bag = 94036082279015,
	battery = 118609339178746,
	bell = 116034658430004,
	boat = 137427937597252,
	bomb = 97870019482435,
	camera = 115233967300670,
	car = 75976099426717,
	carrot = 96050565439341,
	chat = 85079489385369,
	chip = 93518687340448,
	clock = 139002778641503,
	cloud = 119036619168996,
	coins = 85732322523644,
	combat = 102931803592534,
	crown = 118012365678165,
	cursor = 101799697831460,
	dash = 71874966020143,
	download = 104797024749180,
	esp = 133387161697400,
	eyeclosed = 74032088466795,
	farm = 72616588563353,
	file = 85498942740515,
	filter = 92990109182587,
	fire = 109681711494191,
	fish = 83310419652164,
	flag = 107418099329692,
	flower = 104356539982765,
	fly = 130215788985792,
	folder = 99047980666779,
	gamepad = 78409561208446,
	gem = 132857352829775,
	ghost = 125290923467714,
	gift = 103680723368601,
	grid = 95550016750549,
	hammer = 80552451851478,
	harvest = 86849741527345,
	heal = 113310627240632,
	health = 116709133024421,
	home = 73014172059074,
	image = 100055203314825,
	jump = 99470270815441,
	key = 129235135952177,
	keyboard = 98776246431505,
	layers = 73531803907934,
	lock = 119842863671128,
	loop = 129122215594136,
	loot = 80990284757532,
	magnet = 103604837009814,
	mail = 80280774986908,
	map = 97236543869987,
	mask = 82494683575136,
	medal = 108984403704188,
	mic = 114669040225492,
	mine = 106245058023892,
	moon = 128144455313668,
	mountain = 95134293667547,
	mouse = 72355604520507,
	mushroom = 133753361648077,
	music = 108139962499055,
	mute = 123478012929479,
	pause = 132402566528687,
	pet = 133295919256515,
	phone = 87329255701890,
	plane = 84140262994352,
	play = 84976996597452,
	player = 88929223402341,
	potion = 124337762187399,
	radar = 74492543147771,
	respawn = 109978182292867,
	rocket = 135937383708121,
	save = 76247459325632,
	screen = 102253624837503,
	settings = 84080596791504,
	shield = 120328717247686,
	shop = 129802244433062,
	skull = 115047375626603,
	sliders = 88972188722979,
	snow = 85328406886038,
	sound = 138241790765607,
	speed = 78556479039032,
	star = 98450354642729,
	stats = 71389695642210,
	sun = 94033534986477,
	team = 116328284288060,
	teleport = 90284609421950,
	terminal = 132246871573237,
	train = 127654081154811,
	trash = 115886653272022,
	tree = 130360771939956,
	trophy = 88879442665255,
	unlock = 82934983755812,
	upload = 98626697982231,
	video = 93823774289986,
	water = 97955537062810,
	waypoint = 118235203039647,
	world = 74546972142286,
	wrench = 94069379601431,
}

local function ResolveIcon(icon)
	if typeof(icon) == "number" then
		return { Image = "rbxassetid://" .. icon }
	end
	if typeof(icon) == "table" and typeof(icon.Image) == "string" then
		return icon
	end
	if typeof(icon) ~= "string" or icon == "" then
		return nil
	end
	if icon:find("^rbxasset") or icon:find("^https?://") then
		return { Image = icon }
	end
	local id = Icons[(icon:lower():gsub("[%s_%-]", ""))]
	if id then
		return { Image = "rbxassetid://" .. id }
	end
	local set = GetIconSet()
	local data = set and rawget(set, icon)
	if typeof(data) == "table" and typeof(data.Image) == "string" then
		return data
	end
	return nil
end

local function PathEdges(path, scale)
	local edges = {}
	local startX, startY, x, y

	local function line(x0, y0, x1, y1)
		if y0 ~= y1 then
			edges[#edges + 1] = { x0 * scale, y0 * scale, x1 * scale, y1 * scale }
		end
	end

	local function close()
		if startX and (x ~= startX or y ~= startY) then
			line(x, y, startX, startY)
		end
		x, y = startX, startY
	end

	for command, args in path:gmatch("([MLCZ])([^MLCZ]*)") do
		local n = {}
		for value in args:gmatch("[-%d%.]+") do
			n[#n + 1] = tonumber(value)
		end
		if command == "M" then
			close()
			startX, startY, x, y = n[1], n[2], n[1], n[2]
		elseif command == "L" then
			line(x, y, n[1], n[2])
			x, y = n[1], n[2]
		elseif command == "C" then
			local px, py = x, y
			for step = 1, 10 do
				local t = step / 10
				local m = 1 - t
				local qx = m * m * m * x + 3 * m * m * t * n[1] + 3 * m * t * t * n[3] + t * t * t * n[5]
				local qy = m * m * m * y + 3 * m * m * t * n[2] + 3 * m * t * t * n[4] + t * t * t * n[6]
				line(px, py, qx, qy)
				px, py = qx, qy
			end
			x, y = n[5], n[6]
		else
			close()
		end
	end
	close()
	return edges
end

local function CoverPath(path, width, height, scale)
	local edges = PathEdges(path, scale)
	local cover = table.create(width * height, 0)
	local samples = 8
	local crossings = {}
	for row = 0, height - 1 do
		for sample = 0, samples - 1 do
			local y = row + (sample + 0.5) / samples
			table.clear(crossings)
			for _, edge in edges do
				local y0, y1 = edge[2], edge[4]
				if (y0 <= y and y < y1) or (y1 <= y and y < y0) then
					crossings[#crossings + 1] = edge[1] + (y - y0) * (edge[3] - edge[1]) / (y1 - y0)
				end
			end
			table.sort(crossings)
			for i = 1, #crossings - 1, 2 do
				local a = math.max(crossings[i], 0)
				local b = math.min(crossings[i + 1], width)
				if b > a then
					for px = math.floor(a), math.min(math.ceil(b) - 1, width - 1) do
						local overlap = math.min(b, px + 1) - math.max(a, px)
						if overlap > 0 then
							local index = row * width + px + 1
							cover[index] += overlap / samples
						end
					end
				end
			end
		end
	end
	return cover
end

local function CoverPixels(cover)
	local pixels = buffer.create(#cover * 4)
	for i = 1, #cover do
		local offset = (i - 1) * 4
		buffer.writeu8(pixels, offset, 255)
		buffer.writeu8(pixels, offset + 1, 255)
		buffer.writeu8(pixels, offset + 2, 255)
		buffer.writeu8(pixels, offset + 3, math.floor(math.clamp(cover[i], 0, 1) * 255 + 0.5))
	end
	return pixels
end

local function RasterizePath(path, size)
	return CoverPixels(CoverPath(path, size, size, size / 24))
end

local function SharpIcon(kind, name, size, render, ratio)
	local pixels = math.max(1, math.round(size * IconFit))
	local key = kind .. name .. size .. "_" .. pixels
	local cached = IconCache[key]
	if cached == nil then
		local ok, image = pcall(function()
			local editable = AssetService:CreateEditableImage({ Size = Vector2.new(pixels, math.round(pixels * (ratio or 1))) })
			editable:WritePixelsBuffer(Vector2.zero, editable.Size, render(pixels))
			return editable
		end)
		cached = ok and {
			Image = image,
			Content = Content.fromObject(image),
			Renew = function()
				return SharpIcon(kind, name, size, render, ratio)
			end,
		} or false
		IconCache[key] = cached
	end
	return cached and cached.Content or nil
end

local function PathIcon(name, size)
	local path = Paths[name]
	return path and SharpIcon("Path", name, size, function(pixels)
		return RasterizePath(path, pixels)
	end)
end

local function RenewIcons(root)
	local entries = {}
	for _, entry in IconCache do
		if entry then
			entries[entry.Image] = entry
		end
	end
	for _, label in root:GetDescendants() do
		local entry = label:IsA("ImageLabel") and label.ImageContent.SourceType == Enum.ContentSourceType.Object and entries[label.ImageContent.Object]
		if entry then
			label.ImageContent = entry.Renew() or label.ImageContent
		end
	end
end

local function CopyText(text)
	local copy = setclipboard or toclipboard
	if typeof(copy) ~= "function" then
		return false
	end
	return (pcall(copy, text))
end

local function IsPointer(input)
	return input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch
end

local function Decimals(number)
	for places = 0, 5 do
		local scaled = number * 10 ^ places
		if math.abs(scaled - math.floor(scaled + 0.5)) < 1e-6 then
			return places
		end
	end
	return 6
end

local function IsMove(input)
	return input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch
end

local function Contains(object, point)
	local corner, size = object.AbsolutePosition, object.AbsoluteSize
	return point.X >= corner.X and point.X <= corner.X + size.X and point.Y >= corner.Y and point.Y <= corner.Y + size.Y
end

local function Offset(frame)
	return Vector2.new(frame.Position.X.Offset, frame.Position.Y.Offset)
end

local function ClampPosition(position, size, bounds)
	return Vector2.new(
		math.clamp(position.X, 0, math.max(0, bounds.X - size.X)),
		math.clamp(position.Y, 0, math.max(0, bounds.Y - size.Y))
	)
end

local function ClampSize(size, minSize, maxSize, position, bounds)
	local maxW = math.max(minSize.X, math.min(maxSize.X, bounds.X - position.X))
	local maxH = math.max(minSize.Y, math.min(maxSize.Y, bounds.Y - position.Y))
	local width = math.floor(math.clamp(size.X, minSize.X, maxW) / 2) * 2
	return Vector2.new(math.max(width, minSize.X), math.clamp(size.Y, minSize.Y, maxH))
end

local function GroupWidth(count)
	return Theme.GroupPadding * 2 + Theme.ButtonSize * count + Theme.ButtonGap * (count - 1)
end

local function ActionsWidth()
	return GroupWidth(1) + Theme.GroupGap + GroupWidth(2)
end

local function AccentColor(x, phase)
	return Theme.AccentA:Lerp(Theme.AccentB, (math.sin((x - phase) * math.pi * 2) + 1) / 2)
end

local function AccentSequence(phase)
	local points = {}
	for i = 0, 10 do
		local x = i / 10
		points[i + 1] = ColorSequenceKeypoint.new(x, AccentColor(x, phase))
	end
	return ColorSequence.new(points)
end

local function StartGradientLoop()
	if GradientLoop then
		return
	end
	GradientLoop = RunService.RenderStepped:Connect(function()
		local sequence = AccentSequence(os.clock() * Theme.AccentSpeed % 1)
		for gradient in Gradients do
			if gradient.Parent and gradient.Enabled then
				gradient.Color = sequence
			end
		end
	end)
end

local function Accent(parent, enabled)
	local gradient = Create("UIGradient", {
		Color = AccentSequence(0),
		Enabled = enabled,
		Parent = parent,
	})
	Gradients[gradient] = true
	Painted.Accents[parent] = gradient
	local function repaint()
		for _, property in { "TextColor3", "ImageColor3", "BackgroundColor3" } do
			local class = property == "TextColor3" and "Text" or property == "ImageColor3" and "Image" or "Frame"
			if parent.ClassName:find(class) then
				parent[property] = gradient.Enabled and Color3.new(1, 1, 1) or property == "BackgroundColor3" and Theme.Highlight or Theme.Text
			end
		end
	end
	gradient:GetPropertyChangedSignal("Enabled"):Connect(repaint)
	repaint()
	StartGradientLoop()
	return gradient
end

local function ShadowStrip(parent, props, casterPosition, casterSize, blur)
	local clip = Create("Frame", {
		Name = props.Name,
		BackgroundTransparency = 1,
		ClipsDescendants = true,
		Position = props.Position,
		Size = props.Size,
		ZIndex = props.ZIndex,
		Parent = parent,
	})
	local shadow = Create("UIShadow", {
		Color = Paint.Shadow,
		Transparency = 1,
		BlurRadius = UDim.new(0, blur),
	})
	Create("Frame", {
		Name = "Caster",
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Position = casterPosition,
		Size = casterSize,
		ZIndex = props.ZIndex,
		Parent = clip,
	}, {
		shadow,
	})
	return clip, shadow
end

local BodyTop, BodyBottom, BodyFront = 2.26, -3, 0.65

local BodyBlocks = {
	Head = { Vector3.new(0, 1.58, 0), Vector3.new(1.24, 1.36, 1.27) },
	UpperTorso = { Vector3.new(0, 0.25, 0), Vector3.new(2, 1.5, 1) },
	LowerTorso = { Vector3.new(0, -0.75, 0), Vector3.new(2, 0.5, 1) },
	LeftUpperArm = { Vector3.new(-1.5, 0.51, 0), Vector3.new(1, 0.98, 1) },
	LeftLowerArm = { Vector3.new(-1.5, -0.36, 0), Vector3.new(1, 0.78, 1) },
	LeftHand = { Vector3.new(-1.5, -0.88, 0), Vector3.new(1, 0.25, 1) },
	RightUpperArm = { Vector3.new(1.5, 0.51, 0), Vector3.new(1, 0.98, 1) },
	RightLowerArm = { Vector3.new(1.5, -0.36, 0), Vector3.new(1, 0.78, 1) },
	RightHand = { Vector3.new(1.5, -0.88, 0), Vector3.new(1, 0.25, 1) },
	LeftUpperLeg = { Vector3.new(-0.5, -1.41, 0), Vector3.new(1, 0.82, 1) },
	LeftLowerLeg = { Vector3.new(-0.5, -2.29, 0), Vector3.new(1, 0.93, 1) },
	LeftFoot = { Vector3.new(-0.5, -2.87, 0), Vector3.new(1, 0.25, 1) },
	RightUpperLeg = { Vector3.new(0.5, -1.41, 0), Vector3.new(1, 0.82, 1) },
	RightLowerLeg = { Vector3.new(0.5, -2.29, 0), Vector3.new(1, 0.93, 1) },
	RightFoot = { Vector3.new(0.5, -2.87, 0), Vector3.new(1, 0.25, 1) },
}

local BodyRegions = {
	{ Name = "Head", Parts = { "Head" } },
	{ Name = "Chest", Parts = { "UpperTorso", "Torso" } },
	{ Name = "Stomach", Parts = { "LowerTorso" } },
	{ Name = "Left Arm", Parts = { "LeftUpperArm", "LeftLowerArm", "LeftHand", "Left Arm" } },
	{ Name = "Right Arm", Parts = { "RightUpperArm", "RightLowerArm", "RightHand", "Right Arm" } },
	{ Name = "Left Leg", Parts = { "LeftUpperLeg", "LeftLowerLeg", "LeftFoot", "Left Leg" } },
	{ Name = "Right Leg", Parts = { "RightUpperLeg", "RightLowerLeg", "RightFoot", "Right Leg" } },
}

local BodyParts = {}
for _, region in BodyRegions do
	for _, name in region.Parts do
		BodyParts[name] = true
	end
end

local BodyBones = {
	{ Vector3.new(0, 1.58, 0), Vector3.new(0, 0.85, 0) },
	{ Vector3.new(0, 0.85, 0), Vector3.new(0, -0.85, 0) },
	{ Vector3.new(0, 0.85, 0), Vector3.new(-1.5, 0.75, 0) },
	{ Vector3.new(-1.5, 0.75, 0), Vector3.new(-1.5, 0.05, 0) },
	{ Vector3.new(-1.5, 0.05, 0), Vector3.new(-1.5, -0.88, 0) },
	{ Vector3.new(0, 0.85, 0), Vector3.new(1.5, 0.75, 0) },
	{ Vector3.new(1.5, 0.75, 0), Vector3.new(1.5, 0.05, 0) },
	{ Vector3.new(1.5, 0.05, 0), Vector3.new(1.5, -0.88, 0) },
	{ Vector3.new(0, -0.85, 0), Vector3.new(-0.5, -1.05, 0) },
	{ Vector3.new(-0.5, -1.05, 0), Vector3.new(-0.5, -1.85, 0) },
	{ Vector3.new(-0.5, -1.85, 0), Vector3.new(-0.5, -2.87, 0) },
	{ Vector3.new(0, -0.85, 0), Vector3.new(0.5, -1.05, 0) },
	{ Vector3.new(0.5, -1.05, 0), Vector3.new(0.5, -1.85, 0) },
	{ Vector3.new(0.5, -1.85, 0), Vector3.new(0.5, -2.87, 0) },
}

local BodyCorners = {}
for _, block in BodyBlocks do
	for x = -1, 1, 2 do
		for y = -1, 1, 2 do
			for z = -1, 1, 2 do
				table.insert(BodyCorners, block[1] + block[2] * Vector3.new(x, y, z) / 2)
			end
		end
	end
end

local EspOrder = { "Box", "Skeleton", "Health", "Name", "Tracer", "Chams" }

local EspModes = {
	Box = { "Outline", "Full" },
	Health = { "Left", "Right", "Top", "Below" },
	Tracer = { "Below", "Top" },
	Chams = { "Color", "X-Ray" },
}

local EspColors = {
	Box = Color3.fromRGB(255, 255, 255),
	Skeleton = Color3.fromRGB(255, 255, 255),
	Health = Color3.fromRGB(80, 220, 100),
	Name = Color3.fromRGB(255, 255, 255),
	Tracer = Color3.fromRGB(255, 255, 255),
	Chams = Color3.fromRGB(205, 28, 38),
}

local Character
local CharacterLoading = false

local function BlockCharacter()
	local model = Instance.new("Model")
	for name, block in BodyBlocks do
		Create("Part", {
			Name = name,
			Anchored = true,
			CFrame = CFrame.new(block[1]),
			Size = block[2],
			Color = Theme.CharacterBlock,
			Material = Enum.Material.SmoothPlastic,
			Parent = model,
		})
	end
	return model
end

local function AvatarModel()
	local player = Players.LocalPlayer
	local ok, model = pcall(function()
		local description = Players:GetHumanoidDescriptionFromUserId(player.UserId)
		return Players:CreateHumanoidModelFromDescription(description, Enum.HumanoidRigType.R15)
	end)
	if ok and model then
		return model
	end
	local character = assert(player.Character, "No character")
	local archivable = character.Archivable
	character.Archivable = true
	model = character:Clone()
	character.Archivable = archivable
	return model
end

local function RestPose(model, root)
	local links = {}
	for _, joint in model:GetDescendants() do
		if joint:IsA("JointInstance") and joint.Part0 and joint.Part1 then
			table.insert(links, { joint.Part0, joint.Part1, joint.C0 * joint.C1:Inverse() })
		elseif joint:IsA("WeldConstraint") and joint.Part0 and joint.Part1 then
			table.insert(links, { joint.Part0, joint.Part1, joint.Part0.CFrame:ToObjectSpace(joint.Part1.CFrame) })
		elseif joint:IsA("AnimationConstraint") and joint.Attachment0 and joint.Attachment1 then

			local from, to = joint.Attachment0, joint.Attachment1
			table.insert(links, { from.Parent, to.Parent, from.CFrame * to.CFrame:Inverse() })
		end
	end
	local placed = { [root] = true }
	root.CFrame = CFrame.identity
	local moved = true
	while moved do
		moved = false
		for _, link in links do
			local from, to, offset = link[1], link[2], link[3]
			if placed[from] and not placed[to] then
				to.CFrame = from.CFrame * offset
				placed[to], moved = true, true
			elseif placed[to] and not placed[from] then
				from.CFrame = to.CFrame * offset:Inverse()
				placed[from], moved = true, true
			end
		end
	end
end

local function PlayerCharacter()
	local model = AvatarModel()
	local root = assert(model:FindFirstChild("HumanoidRootPart"), "No root part")
	RestPose(model, root)
	model.Name = "Character"
	model.PrimaryPart = root
	for _, child in model:GetDescendants() do
		if child:IsA("LuaSourceContainer") or child:IsA("ForceField") or child:IsA("Sound") then
			child:Destroy()
		elseif child:IsA("BasePart") then
			child.Anchored = true
		end
	end
	root.Transparency = 1

	local top, bottom = -math.huge, math.huge
	for _, part in model:GetChildren() do
		if part:IsA("BasePart") and BodyParts[part.Name] then
			top = math.max(top, part.Position.Y + part.Size.Y / 2)
			bottom = math.min(bottom, part.Position.Y - part.Size.Y / 2)
		end
	end
	assert(top > bottom, "No body parts")
	model:ScaleTo(model:GetScale() * (BodyTop - BodyBottom) / (top - bottom))
	model:PivotTo(model:GetPivot() + Vector3.new(0, BodyBottom - (bottom * (BodyTop - BodyBottom) / (top - bottom)), 0))
	return model
end

local function GetCharacter()
	while CharacterLoading do
		task.wait()
	end
	if not Character then
		CharacterLoading = true
		local ok, model = pcall(PlayerCharacter)
		Character = ok and model or BlockCharacter()
		CharacterLoading = false
	end
	return Character:Clone()
end

local function DownloadImage(url)
	local extension = url:match("%.(%a%a%a%a?)$") or url:match("%.(%a%a%a%a?)%?") or "png"
	local file = "ayonlib_" .. url:gsub("%W", "_"):sub(-90) .. "." .. extension
	if not isfile(file) then
		writefile(file, game:HttpGet(url))
	end
	return getcustomasset(file)
end

local function ModelBounds(model)
	local low, high = Vector3.one * math.huge, Vector3.one * -math.huge
	local function add(visible)
		for _, part in model:GetDescendants() do
			if part:IsA("BasePart") and (part.Transparency < 1 or not visible) then
				local cframe, half = part.CFrame, part.Size / 2
				local reach = cframe.RightVector:Abs() * half.X + cframe.UpVector:Abs() * half.Y + cframe.LookVector:Abs() * half.Z
				low, high = low:Min(cframe.Position - reach), high:Max(cframe.Position + reach)
			end
		end
	end
	add(true)
	if low.X > high.X then
		add(false)
	end
	return (low + high) / 2, high - low
end

local function FitModel(source, rotation)
	if typeof(source) == "function" then
		source = source()
	end
	if typeof(source) == "number" or typeof(source) == "string" and tonumber(source) then
		source = "rbxassetid://" .. source
	end
	if typeof(source) == "string" then
		source = game:GetObjects(source)[1]
	end
	assert(typeof(source) == "Instance", "Expected a skin model")

	local model = Instance.new("Model")
	source:Clone().Parent = model
	for _, object in model:GetDescendants() do
		if object:IsA("LuaSourceContainer") or object:IsA("Sound") then
			object:Destroy()
		elseif object:IsA("BasePart") then
			object.Anchored = true
		end
	end
	assert(model:FindFirstChildWhichIsA("BasePart", true), "Expected parts in the skin model")

	local function turn(cframe)
		model:PivotTo(cframe * CFrame.new(-ModelBounds(model)) * model:GetPivot())
		local center, size = ModelBounds(model)
		model:PivotTo(CFrame.new(-center) * model:GetPivot())
		return size
	end
	local size = turn(rotation or CFrame.identity)
	if not rotation and size.Z > size.X then
		turn(CFrame.Angles(0, math.pi / 2, 0))
	end
	model:ScaleTo(model:GetScale() * Theme.SkinModel / math.max(size.X, size.Y, size.Z))
	return model, turn(CFrame.identity)
end

local function FitDistance(size, view, tangent)
	local aspect = view.X / math.max(1, view.Y)
	return math.max(size.Y, size.X / math.max(0.1, aspect)) / 2 / (tangent * Theme.SkinFill) + size.Z / 2
end

local function RayBlock(origin, direction, block)
	local low, high = block[1] - block[2] / 2, block[1] + block[2] / 2
	local near, far = 0, math.huge
	for _, axis in { "X", "Y", "Z" } do
		local from, along = origin[axis], direction[axis]
		if math.abs(along) < 1e-6 then
			if from < low[axis] or from > high[axis] then
				return nil
			end
		else
			local a, b = (low[axis] - from) / along, (high[axis] - from) / along
			near = math.max(near, math.min(a, b))
			far = math.min(far, math.max(a, b))
		end
	end
	return near <= far and near or nil
end

local function CreateShell(part, parent)
	local shell = part:Clone()
	for _, child in shell:GetChildren() do
		if not child:IsA("SpecialMesh") then
			child:Destroy()
		end
	end
	if shell:IsA("MeshPart") then
		shell.TextureID = ""
	end
	shell.Size *= Theme.ShellScale
	shell.Material = Enum.Material.SmoothPlastic
	shell.Transparency = 1
	shell.Parent = parent
	return shell
end

local function ClipLine(from, to, size)
	local delta = to - from
	local first, last = 0, 1
	for _, axis in { "X", "Y" } do
		if math.abs(delta[axis]) < 1e-6 then
			if from[axis] < 0 or from[axis] > size[axis] then
				return nil
			end
		else
			local a, b = -from[axis] / delta[axis], (size[axis] - from[axis]) / delta[axis]
			first = math.max(first, math.min(a, b))
			last = math.min(last, math.max(a, b))
		end
	end
	if first >= last then
		return nil
	end
	return from + delta * first, from + delta * last
end

local function SetLine(line, from, to, size)
	from, to = ClipLine(from, to, size)
	line.Visible = from ~= nil
	if not from then
		return
	end
	local delta = to - from
	line.Position = UDim2.fromOffset(math.round((from.X + to.X) / 2), math.round((from.Y + to.Y) / 2))
	line.Size = UDim2.fromOffset(math.ceil(delta.Magnitude) + 1, Theme.EspLine)
	line.Rotation = math.deg(math.atan2(delta.Y, delta.X))
end

local function BindArea(window, area, changed)
	local pointer

	local function update(input)
		local size = area.AbsoluteSize
		if size.X > 0 and size.Y > 0 then
			local at = Vector2.new(input.Position.X, input.Position.Y) - area.AbsolutePosition
			changed(math.clamp(at.X / size.X, 0, 1), math.clamp(at.Y / size.Y, 0, 1))
		end
	end

	window:_Connect(area.InputBegan, function(input)
		if IsPointer(input) and not pointer then
			pointer = input
			update(input)
		end
	end)
	window:_Connect(UserInputService.InputChanged, function(input)
		if not pointer or not IsMove(input) then
			return
		end
		if pointer.UserInputType ~= Enum.UserInputType.Touch or input == pointer then
			update(input)
		end
	end)
	window:_Connect(UserInputService.InputEnded, function(input)
		if pointer and (input == pointer or input.UserInputType == pointer.UserInputType and input.UserInputType == Enum.UserInputType.MouseButton1) then
			pointer = nil
		end
	end)
	window:_Connect(UserInputService.WindowFocusReleased, function()
		pointer = nil
	end)
end

local CursorShape = {
	Vector2.new(3.4, 3.4),
	Vector2.new(9.6, 21.4),
	Vector2.new(12.9, 13.3),
	Vector2.new(21, 10),
}

local function CursorDistance(x, y)
	local distance, inside = math.huge, false
	for i, from in CursorShape do
		local to = CursorShape[i % #CursorShape + 1]
		local lineX, lineY = to.X - from.X, to.Y - from.Y
		local offsetX, offsetY = x - from.X, y - from.Y
		local along = math.clamp((offsetX * lineX + offsetY * lineY) / (lineX * lineX + lineY * lineY), 0, 1)
		distance = math.min(distance, math.sqrt((offsetX - lineX * along) ^ 2 + (offsetY - lineY * along) ^ 2))
		if (from.Y > y) ~= (to.Y > y) and x < from.X + offsetY / lineY * lineX then
			inside = not inside
		end
	end
	return inside and -distance or distance
end

local function DrawCursor()
	local size = Theme.CursorSize * 2
	local pixels = buffer.create(size * size * 4)
	for i = 0, size * size - 1 do
		local distance = CursorDistance((i % size + 0.5) / 2, (i // size + 0.5) / 2)
		local shade = math.round(16 + 239 * math.clamp(0.5 - (distance - 1.9) * 2, 0, 1))
		local alpha = math.round(255 * math.clamp(0.5 - (distance - 3.1) * 2, 0, 1))
		buffer.writeu32(pixels, i * 4, shade * 0x010101 + alpha * 0x1000000)
	end
	local canvas = AssetService:CreateEditableImage({ Size = Vector2.new(size, size) })
	canvas:WritePixelsBuffer(Vector2.zero, canvas.Size, pixels)
	return canvas
end

local function Covers(object, point)
	return object.Visible and Contains(object, point)
end

function Cursor.new(library)
	local ok, canvas = pcall(DrawCursor)
	if not ok or not canvas then
		return nil
	end

	local cursor = setmetatable({}, Cursor)
	cursor.Library = library
	cursor.Canvas = canvas
	cursor.Enabled = true
	cursor.Image = Create("ImageLabel", {
		Name = "Mouse",
		BackgroundTransparency = 1,
		ImageContent = Content.fromObject(canvas),
		Size = UDim2.fromOffset(Theme.CursorSize, Theme.CursorSize),
		Visible = false,
		ZIndex = Theme.CursorLayer,
		Parent = library.Gui,
	}, {
		Create("UIGradient", { Color = AccentSequence(0) }),
	})
	cursor:SetSize(Theme.CursorScaleDefault)
	cursor.Connection = RunService.RenderStepped:Connect(function()
		cursor:_Step()
	end)
	return cursor
end

function Cursor:_Over(point)
	if not self.Enabled
		or self.Library.StreamMode
		or not UserInputService.MouseEnabled
		or UserInputService:GetLastInputType() == Enum.UserInputType.Touch
		or UserInputService.MouseBehavior ~= Enum.MouseBehavior.Default
	then
		return false
	end
	local mouse = point
	for _, window in self.Library.Windows do
		if window.Concealed or window.Closing then
			continue
		end
		point = mouse + window:_Origin()
		if window.Frame.Visible then
			if Covers(window.Frame, point) then
				return true
			end
			for object in window.Blockers do
				if Covers(object, point) then
					return true
				end
			end
		end
	end
	return false
end

function Cursor:_Step()
	local point = UserInputService:GetMouseLocation()
	local over = self:_Over(point)
	self:_Capture(over)
	self.Image.Visible = over
	self.Image.Position = UDim2.fromOffset(math.round(point.X - self.Tip.X), math.round(point.Y - self.Tip.Y))
end

function Cursor:SetSize(percent)
	self.Percent = percent
	local scale = math.clamp(percent, Theme.CursorScaleMin, Theme.CursorScaleMax) / 100 * self.Library.Fit
	local size = math.round(Theme.CursorSize * scale)
	self.Tip = Theme.CursorTip * scale
	self.Image.Size = UDim2.fromOffset(size, size)
end

function Cursor:_Capture(state)
	if state then
		if not self.Captured then
			self.Captured = true
			self.Restore = UserInputService.MouseIconEnabled
		end
		UserInputService.MouseIconEnabled = false
	elseif self.Captured then
		self.Captured = false
		UserInputService.MouseIconEnabled = self.Restore
	end
end

function Cursor:Destroy()
	self.Connection:Disconnect()
	self:_Capture(false)
	self.Image:Destroy()
	self.Canvas:Destroy()
end

function Library.new()
	local self = setmetatable({}, Library)
	self.Windows = {}
	self.StreamMode = false
	local saved = Library._SavedKey()
	self.SavedKey = saved ~= nil
	self.ToggleKey = saved or Theme.ToggleKey
	self.KeyChanged = Instance.new("BindableEvent")
	self.StreamCallbacks = {}
	self.Notes = {}
	self.Gui = Create("ScreenGui", {
		Name = "ayonlib",
		ResetOnSpawn = false,
		IgnoreGuiInset = true,
		ZIndexBehavior = Enum.ZIndexBehavior.Global,
		DisplayOrder = 2147483647,
	})
	if typeof(syn) == "table" and typeof(syn.protect_gui) == "function" then
		pcall(syn.protect_gui, self.Gui)
	end
	self.Gui.Parent = GetGuiParent()
	self.Gui.Destroying:Connect(function()
		self:Destroy()
	end)
	self:_Measure()
	self.Cursor = Cursor.new(self)
	self.Connections = {}
	self:_BuildInfo()
	self:_BuildMobile()
	self.Gui:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
		self.FitToken = (self.FitToken or 0) + 1
		local token = self.FitToken
		task.delay(Theme.FitDelay, function()
			if token == self.FitToken and self.Gui.Parent then
				self:_Refit()
			end
		end)
	end)
	self.StreamInput = UserInputService.InputBegan:Connect(function(input)
		if input.KeyCode == Theme.StreamKey then
			self:SetStreamMode(not self.StreamMode)
		elseif self.ToggleKey and KeyBind.Read(input) == self.ToggleKey and not UserInputService:GetFocusedTextBox() then
			self:_ToggleVisible()
		end
	end)
	return self
end

function Library._SavedKey()
	local ok, key = pcall(function()
		return isfile(Theme.KeyFile) and KeyBind.Resolve(readfile(Theme.KeyFile))
	end)
	return ok and key or nil
end

function Library:SetToggleKey(key)
	self.ToggleKey = KeyBind.Resolve(key)
	self.SavedKey = true
	if typeof(writefile) == "function" then
		pcall(writefile, Theme.KeyFile, self.ToggleKey and self.ToggleKey.Name or "")
	end
	self.KeyChanged:Fire()
end

function Library:Bounds()
	local size = self.Gui.AbsoluteSize
	if size.X > 0 and size.Y > 0 then
		return size
	end
	local camera = workspace.CurrentCamera
	return camera and camera.ViewportSize or Vector2.new(1920, 1080)
end

function Library:_Measure()
	local view = self:Bounds()
	local room = view * Theme.FitMargin / Theme.FitWindow
	local screen = view / Theme.FitScreen
	local floor = math.min(Theme.FitFloor, room.X, room.Y)
	self.View = view
	self.Fit = math.clamp(math.round(math.max(math.min(screen.X, screen.Y), floor) * 100) / 100, 0.1, Theme.FitMax)
	IconFit = self.Fit
end

function Library:_Refit()
	local view, fit = self.View, self.Fit
	self:_Measure()
	if view == self.View then
		return
	end
	for _, window in self.Windows do
		window:_Refit(view, fit)
	end
	if self.Cursor then
		self.Cursor:SetSize(self.Cursor.Percent)
	end
	self.Info.UIScale.Scale = self.Fit
	self.Mobile.UIScale.Scale = self.Fit
	for _, note in self.Notes do
		note.Scale.Scale = self.Fit
		note:_Measure()
	end
	self:_StackNotes()
	if fit ~= self.Fit then
		RenewIcons(self.Gui)
	end
end

function Library:CreateWindow(options)
	options = options or {}
	if options.ToggleKey and not self.SavedKey then
		self.ToggleKey = KeyBind.Resolve(options.ToggleKey)
	end
	if options.MobileButton ~= nil then
		self:SetMobileButton(options.MobileButton)
	end
	if options.FunctionsInfo ~= nil then
		self:SetFunctionsInfo(options.FunctionsInfo)
	end

	local minSize = options.MinSize or Vector2.new(500, 320)
	local maxSize = options.MaxSize or Vector2.new(950, 700)
	local size = options.Size or Vector2.new(600, 400)
	local view = self:Bounds()
	size = ClampSize(size, minSize, maxSize, Vector2.zero, view * Theme.FitMargin / self.Fit)
	local window = setmetatable({}, Window)
	window.Library = self
	window.MinSize = minSize
	window.MaxSize = maxSize
	window.Connections = {}
	window.Tabs = {}
	window.SearchItems = {}
	window.Blockers = {}
	window.Hovers = {}
	window.Locks = {}
	window.Opening = true
	window.OpenEnd = os.clock() + Theme.OpenTime

	window.Frame = Create("Frame", {
		Name = "Window",
		AnchorPoint = Vector2.new(0.5, 0.5),
		BackgroundColor3 = Paint.Background,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Position = UDim2.fromOffset(math.floor(view.X / 2), math.floor(view.Y / 2)),
		Size = UDim2.fromOffset(size.X, size.Y),
		ZIndex = 2,
		Active = true,
		Parent = self.Gui,
	}, {
		Create("UICorner", { CornerRadius = UDim.new(0, Theme.Corner) }),
		Create("UIShadow", {
			Color = Paint.Shadow,
			Transparency = 1,
			BlurRadius = UDim.new(0, Theme.ShadowBlur),
		}),
		Create("UIScale", { Scale = 0.88 * self.Fit }),
	})

	window.Shadow = window.Frame.UIShadow
	window.Scale = window.Frame.UIScale

	window.Sidebar = Create("Frame", {
		Name = "Sidebar",
		BackgroundTransparency = 1,
		Size = UDim2.new(0, Theme.SidebarWidth, 1, 0),
		ZIndex = 3,
		Parent = window.Frame,
	})

	window.Logo = Logo.new(window, options.Title or Theme.TitleText, options)

	window.Highlight = Create("Frame", {
		Name = "Highlight",
		BackgroundColor3 = Paint.Highlight,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Position = UDim2.fromOffset(Theme.SidebarPadding, 0),
		Size = UDim2.new(1, -Theme.SidebarPadding * 2, 0, Theme.TabHeight),
		ZIndex = 3,
		Parent = window.Sidebar,
	}, {
		Create("UICorner", { CornerRadius = Paint.TabCorner }),
	})

	window.TabList = Create("Frame", {
		Name = "Tabs",
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(Theme.SidebarPadding, Theme.SidebarTop),
		Size = UDim2.new(1, -Theme.SidebarPadding * 2, 1, -Theme.SidebarTop - Theme.SidebarPadding),
		ZIndex = 4,
		Parent = window.Sidebar,
	})
	window:_InitSections()

	window.Panel = Create("Frame", {
		Name = "Panel",
		BackgroundTransparency = 1,
		ClipsDescendants = true,
		Position = UDim2.fromOffset(Theme.SidebarWidth, 0),
		Size = UDim2.new(1, -Theme.SidebarWidth, 1, 0),
		ZIndex = 3,
		Parent = window.Frame,
	})

	window.PanelFill = Create("Frame", {
		Name = "Fill",
		BackgroundColor3 = Paint.Panel,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Position = UDim2.fromOffset(-Theme.Corner, 0),
		Size = UDim2.new(1, Theme.Corner, 1, 0),
		ZIndex = 3,
		Parent = window.Panel,
	}, {
		Create("UICorner", { CornerRadius = UDim.new(0, Theme.Corner) }),
	})

	window.PanelShadowClip, window.PanelShadow = ShadowStrip(window.Frame, {
		Name = "PanelShadow",
		Size = UDim2.new(0, Theme.SidebarWidth, 1, 0),
		ZIndex = 2,
	}, UDim2.fromOffset(Theme.SidebarWidth, -Theme.PanelShadowBlur * 4), UDim2.new(0, Theme.PanelShadowBlur * 8, 1, Theme.PanelShadowBlur * 8), Theme.PanelShadowBlur)

	window.HeaderShadowClip, window.HeaderShadow = ShadowStrip(window.Panel, {
		Name = "HeaderShadow",
		Position = UDim2.fromOffset(0, Theme.HeaderHeight),
		Size = UDim2.new(1, 0, 1, -Theme.HeaderHeight),
		ZIndex = 3,
	}, UDim2.fromOffset(-Theme.HeaderShadowBlur * 4, -Theme.HeaderShadowBlur * 8), UDim2.new(1, Theme.HeaderShadowBlur * 8, 0, Theme.HeaderShadowBlur * 8), Theme.HeaderShadowBlur)

	window.Content = Create("Frame", {
		Name = "Content",
		BackgroundTransparency = 1,
		ClipsDescendants = true,
		Position = UDim2.fromOffset(0, Theme.HeaderHeight),
		Size = UDim2.new(1, 0, 1, -Theme.HeaderHeight),
		ZIndex = 3,
		Parent = window.Panel,
	})

	window.ResizeHandle = Create("TextButton", {
		Name = "Resize",
		AnchorPoint = Vector2.new(1, 1),
		BackgroundTransparency = 1,
		Position = UDim2.fromScale(1, 1),
		Size = UDim2.fromOffset(16, 16),
		Text = "",
		AutoButtonColor = false,
		ZIndex = 10,
		Parent = window.Frame,
	})

	window:_BuildHeader()
	window:_BindDrag()
	window:_BindResize()
	window:_Connect(Language.Changed.Event, function()
		window:_RefreshLocks(Theme.LockDelay)
	end)
	window:_Open()
	if options.Dashboard ~= false then
		window:_BuildDashboard()
	end

	table.insert(self.Windows, window)
	return window
end

local LogoData = "iVBORw0KGgoAAAANSUhEUgAAAIAAAACACAYAAADDPmHLAAAkfElEQVR42u19aZBc1ZXmd+57uVdJJSEhhDACAVoACYRAxmBTJRYDFjJgXGXLGINZtIyjw2N3dEfMH8vVMRPT3THTdNsTZsdgu9uMyibc2Nh4GyltbLANBrSAJBbtpSqVas/t5Xv3nPnx8lVlZb3calOW0I3IKOll5sv77j3n3LN85xzg9PhQDzoVHkIAIkCO3fTFmHQc+yxrVhO8TELEBoRSZ1+yeSu1tehThQDMU+Ehtjc2GojHHePY8c/N0vJUn3ZgEEHyKFzyKF6KUj5BIKPeEwAiQEQZ6H732S4BfovmZkVtbfo0AdTAaIrHtYjQwaWNGx2tdUbEEYiBkptdtax0WDiQSSc2zwF+s7Xt9BFQI+K/2SC0cffK267OJPv/mNYOE5GajJ8iAAGlrLqG+RfP+nPbfsEWRWjl6bx+atqTcLO7OalUcmPIpWh2ZbbPCwV/S13HqO8Ti+goVDgz2HOfe/RsV6clwEkcWwDVCnDiqnvPOtH7wT4RXa9dTqXJkTbgEJFySB0674wrl+LVhzO5RZTTEuBknP2NjQoABhJHv1ivqF5DnEncfBCgMsK6jujcrsTb6wiQ7Wg0Th8BJ0l6NcXjWjY8FrAd64E0awD+Z79UuMGlrudbD5pZ0tnMJoDQhPhpHeCkKH/NzYoA6XnlJzeGiZammRmAkoLNlAo2u9jxjwIzkgAQyBgUDSW6sefyOy4jgLei2ThNAFM92toEAJJWajOEQQQeZbsXcC9K/KUifgLx+T8JdARKJdN9DwFAc/NpJXCKTT/X/Oq//DMX9SeO77KFA1L0ecbuCaCiR4OICSIh1T1rzpLFDa8+1eN5I09LgCkYnvk1aPXdHyUVFBE9vMvis/l+Ql8qIDS/QwEAiGwRXa/UGZn+gy3unKanMkjTj/tdTpOb/jZ2YP+f9yrRC2wIuwqglHnMQoIgn0OghA0w8vs6QoZhK3pj4frfXYlWktMSYEq43+W0zmM774gpLMgKa/c5pMwGis+RUEgIlXqQAABGUhwOiqzsen7txwkQaZ5+yuC0I4CmeJwBQsZOb3KYBUQVm3rl7YDqTEgFsAHAyiY2uXrpaStgUsdWNBsEcN8Vt68yWa5JigYBxkSdZVLmjBxNNmQkWItm/nT3lZ/7SAvatGCLOk0AkzQ8a2sg2bcxBFIQ6EqdPFLBxldLRAQ3PlAHimWSXffkK6inlcDJUv4+3jz3YGf7PmZucPL8/n66fjHuLYYJkCImIJV+34sPvH/+BSsvoZe+nc3dW05LgElQ/tq7e9bHoBpsEU3wNICRG0rF1Db4G4pS4WeKvK/SzBwDXdB5dN8tAGQ6mYTTSgKgeas68Oa33jCFl2dYNACjJDtTFf6gSvxFRQwIEdH1yjQspX553r7f3SKAIoBPS4CJ2vzmZoMAObHn6aYQsDzn9zd8D/pi8XxUaOlVeo8RlEnGIDtCrG8YWHnHMgJ4uiiD02KSbTn7KmGlNyvJgT4qsdMmwywoPnQUyuxP9T8IANsxPZTBmj8CPL9/70c/d15/95F3HOYQ5zTwGjuiJAAQlNF53oUrF9NL3x6YDvGBmqdSz6xK9Z24LwYVZrjKX41tPgigrIiOEc3rOLT3rnzF9TQBjEPxWxOPa2n+WiSjrfuSRUAfUqHW7ocTmAj2HLI+CMgyI5NNbxQR2h6vfbCIqm3ubzQASMfuXbfVgRZawpp8QB+VKO9+hJAf2imHCQWKA02GP0NGijWbkI92r/j0R1sBlhoHi9Q0AQz7/a1NDljyD1R/kIfkQrijLLVRvE4oFe/HiPugBBGM8iISOAAgYQ1sOm0FjFv5A/esvG2FEt2YcMW/AZ9NL8f9MioMLAWbKT4EU9xPKL6kNzSMBDtg7XwmcVXzWYQ2LW5KwWkCqEr858yowdTgQ2GQARf0UUZYA/6hXVTwdyS5oCj/l0IUuhPQIk6dovqBZPfd7rM01ewxQLXJ/Z7f/wuz9h87uA/Cc2yI0PTxXHKIlHJI7Vl0/T0r8PhGp1bNwZqUAJ75dKynqyWmaE7WVf6mE3pJpVlzBFja9cqPbiRAalUZrEkCaIrHtWwRlbZTGyxmKKKJkiyTep+RqEEIIEhamc0A0IbaRIvUHAG4yZ6QrudvuzYouCLFmqXQ71/FZlRjLqKML6HwPqXNUVIJ1gLNN/etXHdhC1CTYJGam5DHKSkrscl0F5WpxGYXC/2Sj51fLuaDSlS8Ipvug0UgEdFRouBAavCBfMX2tBJY0vRr5ROr7zxnoLtzjyMcZTe2SsVwvKW4VMaxKFLhZ0oQAATgIEgxqaOLFl29hH79v1O1BhapKYr0/P7J/t4vxUjFRERT3uYXsqFvCD/3GfEJ+VIp67Hwu2UsRsmbg2C0aBH395QlrGNEC9qP7rwDNQgWUbUkipricS23/E3Ise0vDyV7FshqKdhAKSXPC2mjvC+3sr+VQIrgEQHBZoaVTW0ECLUWH6gZAuCc8nfi0L6bI0QXZobw/jU6KhfiRlJYlMi1Xcs/taq1xpJJa2iB3WTPwWxqs8i0rbdQjFp0CFApK7EBGEY3nyaAEcof+MTKO5YR8w2D4gjl+f1rg5HHdcAZCdawtd0iq9bPceMDtaGA1wQBeOZRMtn7QIQQAKDLbdZ44vnlfAMyQUSUZ62Qhjh1pBraEx3r3WeuDWWQTj735/z+q++e8X73/r3EfJbtqk9UyYSlhHlWTWJ4MdueqiCYYsBk96/oMCnDUWrnopVfXYm2Fq4Fc/CkSwDPLDra335XHdRZWRFduPlUltvEd9NGeuxklBLPgAhEpECNlxJuoQoNDt80shQzBwXLO3c93eTO8eQrgyefAOJxFhHKONmNWdF5Wy95WydDoA7K24r8KP7I7RPfjZSCewZBZIByfgbyIQIa8R0q8CsOE5nk3V1G/G7+v4nACoK0k9wEQGohPnBSCWArmo1WQLovW7vahKxOiYf394vIS96SVprzUxQwwiFSQob5pjKMd8OkIENeguIVhqSIRCitpYw0Cd1kUue23stuP68W4gO1oATKQCqxKegy0zicJJUfpyIidcqgUDjSGjRD36lTBmgIcDIZvzsMFmFA10GFBzJ99+UrwB86JXC4yGPzWZ3dR/dq0TMms8hj3lZIAEQg1XXBRy46N53sm9vRe3yfzRySKVgTAThIpITUgQuu+OjFaDu5xSZPGvV5RR57BrrvjhLN0DK6yOPkrIjomDKgDPPfKf5sJvrafx4WMn5RpwzKNz9l8jhOZZl1FHTesd271tJJjg+cPALIFXm0nMyDGWGASMk4xVNF2AAhIy3szIg1POG9HzOjjzAAFlGVmHuV1xcpTgVaRNLZ1ObcWvCHigC2odEkQI6//OMbwqCladYMN6O25IKXU7Go7GdE1ykFIeP/zXnzhbfFzTGgefP+27a0YHdEKVUoBfwqCxWrIViVZ1A0iLmxZ/nty09mscmTQgBNaGIASGRTm0kEKk/5K5qvn6eji5R2BKHIxrGAFCkKB6OP5LxxajsaDYqvcSLB8JNhMiA+gYhKPZBSMM9hqeNzLxEdIWX0W70nNT4w5UqgB/roXLnuwmTfiV1Z4aC4M6H8haoU+OF9gLzFz/twwfc4RKQ0qQ8uXPy5i+mlr2bzU/wHP/bFMzs639/HzDPZM/pzDnvJ3agsACX/t6lgPjSKECRARCA6Mffs8xc3vPwfvScjmXTKJYBn9qST/fdHlAoJckUeZRzn6jAAIw89MioziCPKQDAQfJpe+qq1DY0GuXsmgmaj/pUfHDfI/HGdMgCIhvhzcEn9Q0ZLrGIigwCyhXWM1JzBE53NOYk05ceAmlruB12PuCM3/W3MdpwvJUtU+B4LMRQDcjIgCmQmhVN19TO/l38M5Y9IaMZjFiBcBIQqkyB+s8ywsumNskVUE+L6lCaA7Wg0BED7obduj4IWWDw1oA/yTD9lvnDGa/952C03N9zqhdCmtwDq7Hd+/mcGvRpzI9FTsBlkpESzCVzRtfWWa09G/sCUEoBbW5+QctKbHGFRU6SBiEBpAGEz9igAavadW6MSEYSD4ceCpIgnGZSSZ0GwCSCRTbrFJk9VCeAVeTy+fO0Vhsi1SRmZ7DkZC+yZfhGlVBby5vzP/eL3kuN4H+LUALBg9sLnE+COIJHhGg4TNY/RYWVXL3SLTdrs3H581Z3z3WKTU7cvU/ZDHtcl0wMbQu7vahnjQhbzFYjPcrMAITIQCUQeo1biYooWAbINjSb98enBgAr8IKYMCIQJldYWL95wQsr7Kex6UrHevq7Nnnl6ShGAa9606YFV6+c42m5xU73dqF9h4FR8NlMK4v2FGy0+UTvXihMxiYwEuLtu1hlb8zm9lH+iLjzjqbSIDcDwgsKFv+8XB8wPVedvL/m4NHKxSq3caqPBTttCf9ZaJqs2BNYgPmWQsSkhAI/r+gbaPx8jmuUU1PeXAj72Fjx/If1i++Ib/h0xdJ0yEFCB5xpebevx0s6KK4utLICau+tne1gZv6lTBhHEkQJcwEjSkxFIgGFvIfm8Kwh4aYMQDpMyeu2sddjKfuVwJv2Jwz3WV/D6fO1JpKnYmynpHNqEuJbmrca+1/91Q0AYiiqr3QtgiBSA8sUgRhMIjLQw14fCT1SqYLniN86RUPhRyaRu1RClqjADxXeuw5ATG3hPgHNYJNyRzbze7eh/WHd85wvDn91xaimBHtd17H6iMQwsT4ub7FmpfKPiorTc0HVkAGTE5+3+1VsCqBaU7/XblBO/C85d9ssU5L0wKYVxVv0U1+HkEOAIUGcKwieszFPXtL955brjO1/YimZjq3vcEOCGyk+ZI8DjuqSV2qxcfuZqnTtjccSICAwiCocij1ajWHm9AOmlb1thI/h0lAy4vqExWwAcAFEIyiSB2WdZTnsm3RpK6b8XgLai2WhBm24BtCcYW92EWJn2BCDYolrQpntWfmahCK9NsBZMDd6fg6SMJPjQguiinwlA1XjZtueUwdis2d9PCicJZEqJDSkSGGIFaBOkOu1s1/vZzGP7U8m/G0xmL1vTufOb1wy83QMAObOPBFvUa6tWBQDg2Orm8w9d/cnZngI9bXWAnN+fB5I998VAkV4Rh4jMUgs5IY0fRDhmmMoyzGfp9cdT29BorkHcqfT7rWjlrWg25vy57ci7F1z7Qp3Q+kF2NOA/9/w5k1BWSFQQZNrMOJK1XrEc865bT7x+zPvMNjSaXThTvulmQ+V6DbUKXgeDCH09x540oF4A8G+uAl353GuGAFzTL67l6q9F3j3+6n02D4M+qLj4rZggihUDF0DINf0ycyMzvzts3sXH4regWDD6qGUl1kseXqHIb2sCSCDBlNbdltYHBxx+4tDxq5/aiMftfRdeGDr63nt6DeCMIEZSkG88F3zvJ9+/yLQzVyWtxP1R1p+wIBER+dY3iSYVLDJp4sXjuvYlN9yl7fSP+rWtCWSMCJMWrCblGcpeXJTEp+gDFRjVuTfd9G9x6pRpWsp4/qL3X77LO2PHSsTYIrTv+9e+FmBemRHWQjCQNz8RiAJ0kMjsdxz0aOd/iaj/29cR2t2CV9MjV5vQserORfMuWd6++9X4XWHWD6a0DirIfC08fyapsCMCi7WOGKaK1NV9bP6OX//JVaTb9LSSAF5P3UQ2vTkIliHXZ4GrzMvZH1XoTfy9aPmfH6Vqu3+UEFAfjD2CIn7/avwXa1rJObik8XEzaz+SEu3efHj+OkhkBEDmoWzm5VTGfvjWnt3P52+4rPty/dvv7m8OaH2d5djLunqOruj6XXuHiJwdIBWMiYBF4ECQhOMlxUhQQIlkehOAP7VNNwnggT46lt+6PDHY+4blOryo3ETKAUDKAUME4Ihbnm3X4n/6r5ejZXzpVx6j913dPLuz48g+CJ/huO5hRQDCROh0socTtv7RjZ07vg4Ae1bc8nGVzV5pa3uFaL1ERBaGgAVhALYILGGYIDiupyI/C4poGM4gCiBFxkDD3HOWzPtLW8dkgUUmRQJ4yl8ynXgoTMqwRDvlfqsSc6+CXp8cJqUcI/gktbTobWg0x6NAeeFZerWt54MLr3suqJ2v9LJNBOgAqf4+puei0XmPzY/SvHdmzPzHLDtreLBvdQSEIAAWgS0CG8wOwOxiH8iG5E65kRZRPiCKRZwZimZk+ru+AOBfJksZNCee+0GEuCON9zbsO7h3vS0MARmT7dUQQEyQmQD3za+b+x/l/P7V+jFiofonksnujUFlnlBG4ESAqNtiZxayPb+GY54ZFSAogrRoJASOm0dGyJU4UjIS9Fq28J0QqbRoOLb1oGzd+m9oaZkUHUBNPPe7fv9D7YdaYqTmeM2dqnSejIUEdEwZMMj80Yw327rK+f0rHV54dt7un78lhopHgIaMnV6ayaYbZ7JeHxI6M+HYOsG2kxHW7r6TmfN3GOWevcQEyWKxI8Cyo9947NbJAotMOAE0Ia5lyxaVcTIbsjm//0QoJRVU7VIWRKLR+scq9ftXQdQKEJjByBMKFHbz/cGDrLUNERAZOR+BUQmBF+iwkoM0DrmLFeCYRBRUFGARJ8u81n2mttqWAB7XHW/70zUByKqkaC7n+ZMKmZTKcH+UDNJQfzx790uvbanQ718VUQN07qUrXkgIHwqSMnIhZwNVZDNJjkJMAgGiAXEUQCa5rwDINAGTBGavnU30O3qbrcw/wsnefvzytRdNRjLphN7Mo89BK7HJdA9BFp9wr3/a9shYe2H4deR1jLjGAEwiigYCj0IETRMMqBiKD7Q9nA4Fgs9GXRwrD1smo1PCxSdYrABkRA8MOs5AEMqIkDIT2uEe2+7qsKzuw1nrv++37K+/l07+3eFBa2EkWvc/Mo51WVR4fiIxcG+egl17ZuAWbFGtaOUTlzUvONF/aC8LR3lI4RmO7pcrsDgGM5EDICWK2pecu2oJxb+TnIxijMOm7dpFA4kTu71kUsqzzkZCviifsEUBOkoKHbb950Fb/olIf91Q6q9p7fxujhn5/UEbgZauv3R439+zbM09dir5lAkECBCQOrpkxoVLaccPkhNpEpoTJya3q1aAB9PH76kjFesV7VDOd17YxaPazS+tDwjHlKksZX6f4t9JuGlnE28uUS4+cNbOtg/eveCaX9QJ3ZkQ7QjE9CfWYaIwQSQQ02ZBwrFnhdXMV67reLnJ73cOffKB2f0f7Ple0Mqs1RA47i24geic9uzRTwP44USahGqixIgL+tgStLLW/WnRoBJ4f8HEFWJyodWSra+f8dSw339yxlwcJwAUDcQeFSIwRJWaqwASAnGC9Rvdtjx8JJPZwqhruq7j5S4B1DY0mlvRbLj+CuDgVXddkj184Lsx7axNObbmXLo8AbCFkcxamwDCdkxcMilNjHh0fdVHlty0zskmXhhgm1UFCR8TYPvrejIMS6mfLfngj+umomWrAITGLcbeQ798yxC5OCPM5M9IOgCVCBJm7kundoSNhtsa239/ON/DmB8z2bns+gcCVvpfwbrOds3JAieRSJgMiYYbrlqw55d/9Y6kGlEC3SKPSSexWYSnDM8mEAIRoqHQI+6V5klH0bjJpK1OyAg9GSEFH7CIwM37MwLAzAOW9UrWyX61s6G7c9vCheHXVq0KbEejsQ2N5mtYFViDuLNj6fX/HMyknmTt1Nki7FcjkQAdIlIpO7nBvfI21YQE8Cix69LblvYmTuzIijYxBXAmySV7Mqm9S2768nI8vtFRBeWAJ2N4lU06Ll03ry/RtZdFz/Qqm3hmXpYFvY6zWxz7e892Jb71LA5mit0v86m/X/beO/GdpFkxQYpIEwggBkBEqnfBGYsWz3j9hycmQhk0x88ROdBHqu+BCFHAYhf0IRVSWLUgkOGMW+GIMpU2g0/S4xvtbWg0ZRKBE97wegHSrrbOdxd9/MdRxv397GghMgxATKierAr8zzMu+Ph3l88ZVMvaD81/ZuZnj7/bs/usgMXLM2x/RNt6hSjaJyIz9r//p49BM7HrMlQlOJW0iNOg1KyegfbPA/g/E6EM0ji50A3vX3N//Z72t/eR6LNsGeYGFKRV58fzfUtB5lGDSNHMagAQRSCDVPIjs+Ytjr7xQocr/tum5Oh5HauMVbhNdy79w+pkJvFKih0X7UIgLciQogMMijHkHAIYio4KIzyD1JmAIB8VYzPDEvHFOviYTTpEynBI7Vh61deumIhik+MiAE+BOXhR071kW8/0sa0VyCjX2cMvrOtXkbN48QdxZirTTCnjiaUf/GEDTuLYc/7V8aDIdUk30dVQAAJEYAGcHKjdyPkEHBGdA67ktRggysUMfJ+/0P/BEK5TporEZlw/f/evto0XLGKOT/zHmYiQdqyNAeFcIcXSTpxiJl0ldXfyrilLRGab4d+mF3/ifEsrI2TwlKZWW1oZIRPOCY1faMe6zqspwQAyIpIHaAJ74V8339B3oyttVUMAK4FKpBObAWwbb3yAxi7+Xco7vOymj6bTg69Y7AjGafpV06rFrbCBDAkZRRBmVekbleoihZ9jCGsgXG7+E9jCRgiASSpz5uwFy2a/8fzB8ZiE41YCM5nUxhBAlptPPy4CqKbkIgHEgkgxL2OJ75W8Vuo7fiK51PwJE9OlvLC4iECcKKlI3+DxewH8g6eIT5kE8JS/wUvXzTs6eHyvFp7BE+hYGsvaSJkNoRLXSxFCMcKhSXCoVWUCg5RW6sCyhTcvo3irNdb4x5g41gN9nMgMfCFKaqZGfrLnRPF6xQRMOeWZUPCivFep637fLfxsmd+a6qEssI4C5x08Gl+LXLRyyjyBTYhradxiph3roYxbYldVurFSQlDLGAhDihZ0rqQB/FhYWMrMszpE4+gi9qXuKyPmyiKSdrKbc3vCU0IAHujjcMcfbggDy9JDvvBSrbRGl1yXgvf9WrxLSXtAfKt35xNZYYo5SpSPR0EidymdfCQGoFwVwdJtxmhUifoKW5IBRkI0lDhNx1asvXSsxSbHIAFyfv9scqjIY2HW/Gjq9jVnRhR7oBGLMZoIRgNEinMlFVzzX1YpIgVoxGZIkYRvyuseMLpuAMoYd/4kPLIXQjHSHQE+0WFSRiLZ9xAwtmKTqjrud5s7dV5yxwVgfUtCtOT39fVrrTf63zJKuZIKeMaPH8qVlqUCRUGKaPaFcoDKWAbiS+jlnnvki0rModxz5ZGMkWQN23HWS+O9DWNpRlUVAXhwpMF095djlFfksYwpVKk6WC1OoJzHUUrct9wpLmWcV+X+Xw70IhhP/sOwKWyDdYxo7sH2A2MqNlkNXNt14d+2IfrOzrf2kvA5thsKrd3mjlNsj56k5gs6QsrQpF5bsv+V1TkAnky4BPAo68DevbdHic7JYuo6e0oNNVuugpOmas5GSjQbkCvbl9x0bbXNqMzKCcAt8phxrE0BYZn83h7Dq2iAiGgaUEEeV2kR4imSCiRgE1AJtxnVy9XEByqan5difWTZLSuTqZ7XMqzJ3ZIKfap+otKnkvYQTXluLQGHiUiTsbNuZv3dYjuSBRAgqklaIBFiZbAhqn4w2fcihOc4AqH8KNkYAhKSV4E8/xphyP0nCm54/MyGuUvmvPXiUQ+4MiESYKjIY2ZwQwikMm6k0xyas48qX0ybpVLqbUG1bRcHZyoOhB45d8evd00nneC9Rdf+0NTO3/SLo0XI9HU5S4k18VMoC8rpg4auEUOcGaRiPYMD9wD4xyY0qtYKnENUAccSAdJ/1T1nHD2+dx8zz9YF+14sj78YsVfCBG6yJwjK6F4w/9zFM1+9uM/FwV1c4yfBdgXEuXPJrZf0pbvfsIRV/uOW7i5aXJEglA1OcYhIOWS8e8nqmy9FW6s9LCDGIQE82NGJnsOfj0HN7oXWqkhaM1VguxKKgx1GPqjomDLNrJFf5LFNTwPm5y2Aat37i53vnHf19hjjhqSwplzV0VLJMZU4mEsk1qiMMM8gddGhN35/80Lgp5Wkx5fV4r0ijxknsyHj4v2Lt3UpY5tX4gPIWwwjI6JnRqIVF3msleGlpkXM0KPKbUpZefeTMutWiliUGx5A0klVHB9QpcV/s0EAjux49LogZEV6qLPn2CZdubNHdIwMsFK/m7f7V29NdLLn5BNAXAOghXOueDFNfCAIZcCnPmIl4Z9q1lpAZkJYiPnGriU3L3FzM0snk5Z8M2dOSCKb3pQrY1mWoibigBa4yZ4xwy3y2DSF1bMnyCcg29Bo0KsPp0Mq+ExUjb3YZPVrLTpCFOjNJh90j/DtYyMAt7QqdPuyTy1kdta5fv8pKvLopnsdOnfu5T+ttshj7UgBN0VtdujMZ1LCaVcHqCZtQcZKFG58gLN3yzX315erPK5KKH8KABLWwL0xqAgjv9JHOVinoDpv94iQLEeVgaAReIZefTi9PdfcaboRgJtMCmP2O88fhFIvupXHC9vQlFqjUlDa4pEIAlEWoqOg+Yc699+JMmCRYlkotAZxLY33hrPavi/FnPusnypTWNLdP7Pf3+gfGRDO+YKMlHCmrn72M/mcNB1Hc86DUh+MPKJdxLDy33i/eKFfWLkQN1GIJchpAnCTSRM6tYmodDKpKm76QQ60H/pUFDg/C63hVrAGRhVDKG7ujaZlKUHDAnIrfBMp8+fzd/x0/1bAmIgEyJMnBdzw7DmXbY5nITsipJT46AL+8lR85Tb5fG54jYf2w0gKiyFydfuym1Z72UwVE4BnPqTt1GYt7HuECEpi18vGxX0Pf4hb5DEQzRV5bMZ0H25lkRYdNkNPhFyTUKQCZ2gxrED+pgtK1lTUQYAGUomNeQp9eQLwQB/Hlt50KZjXJFyCNapRTart85d7WI6QUhlg14LLN24r1txp+imDrgI7t+Gc55LgXtPNnJJSJ3kpRpEKvKq5/xsJ1rDZ/mzHpevmufWFRnOyGk2xrtnQbyUfihAZ5II+qvMfV+EjyDvrOEwGgkb4SWpr0Seji+ZkmYRb0WzMeP2HJ0wV2BpTBgiiJ7JTehHwCjHEqSM1I5np/ULe0V6cAHLKn9N72e0NjrbXJ9kt8jhRtn4Jm0AUyEyI9J01Y96EFXmstVEfqn/cgrD4ONMmx8xxi01mbPtBadxi+q2p8lH+0JPo+2yM1Nys68Oe9JA2ieg6MmAaRttEFnmsldGS60y6YM+v/ipQL8fIgMhUdCaFSjNzEHLx/iPxG/yKTRYQQJxFhNJOZqPFDJVv9leKdkSFnx1J+sqCSCQYe9xVWE690ZQrNhkJhh81Ka9tVjnAopTRpMtEkBTAJEBGZzb5KYN5oWk32nZg8U3XWpn+l3M572q8yZQo/30dIWU4il6+9OBfPvENSEVAhuk2vHIIsuKL0d19e/dA5BxHKsdUVoG5GXW8EoAAqewZDWdefNbOFz/Ir6U09OMeXaSsxKZcjRemMppnuZSIUmec932GIEAK4UDkMYFMO79/NcrgNjQatOMHyaAKfi9GbmfSSkzrYhtfIdKZBKKjRKGBwb778728QwTgRduSSz5/tmbnjgRrSK7Qw1hNk3IP4IEYglBGCnK0LnjmTzBN/f6VHwOuV3NmrP7plLAFFyMgleRB+PlXKvHJeMpgkhlZtr8kqzZE8+MDavh8Ao7aR+6pI1XHEAc+1UpKAT6KZdmWJiLhmDIQUOb3573dltg2Tf3+lUsBNz4wb/dL74syXqojg/zM7HLHQDlsgQ8DqixYR0AfOdC799PIiw8oL9omzVuCWSd7f8rN9VBViJiilCfln8dICWejkVlP53PIqTw872bUDD8Cyo8PVOc7KVxfKkt8gCOMlJMZUWxSedG2g29s/2QIWJxxQR8Tfg6PJgbhOjIISv3yI++8+K6rmLSe8gRAaGMB6Pxztvw2LfJOuc6kMub1HfXLRlK0kPAnjiy7fqUXH1DDzZ2s/yJusuckiuDhW3OuznLUmLoij7ViELjFJtc4ETP0ZHio2GTxnsMTRRpescmBVGqjqwweJ0UAH1l662Il+sakFHb2rDQeXakBO5R5y2HX77/nvBvv/o3XXv5DQgBD4rc+Nuvfk8IDKq8zKZVU8Ur9v1w25DBYhMVpkaubZ69B3FEAkMz0fzlCFBBAi2/sSUrEpv16AAiKp4wL4AZ+EFSBp+jxjfap4vevdHji96xdP+00DPPHdUrBBYtICcvfPwW9dNr7SOwAAeRAnCho1vvHO1pcJXDFF2OWttcn2MlNQFggzLmXa6u6r/xr+S/OvZ9/Lf87MvSXGRCtIJQUHlwQnfkDV/mLa3zIhud3mRWY8aglENcnJFpGrTGPWu+R6w4u/A6P2CsecY0gYrHWKce6n4hA71/Y+LWQnf2XQXGg8ir9jaVvn5/2Kj6OnwZlok/wvWUHX7l3PJ09p/vYAqh/IOId567+UwNodUL00B5IFeteSeHNkUeBIEwGVCh6Jx1YetsVBDojQywkPPlFnomlTgIqY9a9tWjXc8c9L9mHkQC8rKuDyz+zyLSzFybIZhI1BXugpE4UZSPGEZweH+7x/wGhqGDi90SPMQAAAABJRU5ErkJggg=="
local LogoImage

local function BrandImage()
	if LogoImage ~= nil then
		return LogoImage
	end
	LogoImage = false
	pcall(function()
		local alphabet = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
		local values = {}
		for i = 1, 64 do
			values[alphabet:byte(i)] = i - 1
		end
		local clean = LogoData:gsub("=", "")
		local bytes = buffer.create(#clean * 6 // 8)
		local bits, count, at = 0, 0, 0
		for i = 1, #clean do
			bits = bits * 64 + values[clean:byte(i)]
			count += 6
			if count >= 8 then
				count -= 8
				buffer.writeu8(bytes, at, bits // 2 ^ count)
				bits %= 2 ^ count
				at += 1
			end
		end
		writefile(Theme.LogoFile, buffer.tostring(bytes))
		LogoImage = getcustomasset(Theme.LogoFile)
	end)
	return LogoImage
end

function Logo.new(window, text, options)
	options = options or {}
	assert(options.TitleColor == nil or typeof(options.TitleColor) == "Color3", "TitleColor must be a Color3")
	local logo = setmetatable({}, Logo)
	logo.Labels = {}
	logo.Shown = false
	logo.Color = options.TitleColor
	if options.TitleIcon ~= false then
		local icon = options.TitleIcon and ResolveIcon(options.TitleIcon)
		logo.Icon = icon and icon.Image or not options.TitleIcon and BrandImage() or nil
	end
	logo.Frame = Create("Frame", {
		Name = "Title",
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(Theme.SidebarPadding, 0),
		Size = UDim2.new(1, -Theme.SidebarPadding * 2, 0, Theme.HeaderHeight),
		ZIndex = 4,
		Parent = window.Sidebar,
	})

	task.spawn(function()
		logo:_Build(text)
	end)
	return logo
end

function Logo:_Measure(text, size)
	local params = Instance.new("GetTextBoundsParams")
	params.Text = text
	params.Font = Theme.TitleFont
	params.Size = size
	params.Width = math.huge
	return TextService:GetTextBoundsAsync(params).X
end

function Logo:_Build(text)
	local limit = Theme.SidebarWidth - Theme.SidebarPadding * 2
	local iconWidth = self.Icon and Theme.TitleIcon + (text ~= "" and Theme.TitleGap or 0) or 0
	local size, width = Theme.TitleSize, 0
	while text ~= "" do
		width = math.ceil(self:_Measure(text, size))
		if width + iconWidth <= limit or size <= 8 then
			break
		end
		size -= 1
	end
	if not self.Frame.Parent then
		return
	end

	width = math.min(width, limit - iconWidth)
	local left = math.floor((limit - iconWidth - width) / 2)
	if self.Icon then
		table.insert(self.Labels, Create("ImageLabel", {
			Name = "Icon",
			BackgroundTransparency = 1,
			Image = self.Icon,
			ImageTransparency = 1,
			Position = UDim2.fromOffset(left, math.floor((Theme.HeaderHeight - Theme.TitleIcon) / 2)),
			ScaleType = Enum.ScaleType.Fit,
			Size = UDim2.fromOffset(Theme.TitleIcon, Theme.TitleIcon),
			ZIndex = 5,
			Parent = self.Frame,
		}))
	end
	if text ~= "" then
		self.Label = Create("TextLabel", {
			Name = "Text",
			BackgroundTransparency = 1,
			Position = UDim2.fromOffset(left + iconWidth, 0),
			Size = UDim2.new(0, width, 1, 0),
			FontFace = Theme.TitleFont,
			Text = text,
			Literal = true,
			TextColor3 = self.Color or Paint.Text,
			TextSize = size,
			TextTransparency = 1,
			TextTruncate = Enum.TextTruncate.AtEnd,
			TextXAlignment = Enum.TextXAlignment.Left,
			ZIndex = 5,
			Parent = self.Frame,
		})
		table.insert(self.Labels, self.Label)
	end
	if self.Shown then
		self:Show()
	end
end

function Logo:SetColor(color)
	assert(typeof(color) == "Color3", "Expected a Color3")
	self.Color = color
	if self.Label then
		self.Label.TextColor3 = color
	end
end

function Logo:Show()
	self.Shown = true
	for _, label in self.Labels do
		Tween(label, Theme.TitleFade, { [label:IsA("ImageLabel") and "ImageTransparency" or "TextTransparency"] = 0 })
	end
end

function Window:SetTitleColor(color)
	self.Logo:SetColor(color)
end

function Window:_Connect(signal, fn)
	local conn = signal:Connect(fn)
	table.insert(self.Connections, conn)
	return conn
end

function Window:_OnLeave(object, callback)
	self:_Connect(object.MouseEnter, function()
		local hover = self.Hovers[object] or {}
		hover[callback] = true
		self.Hovers[object] = hover
	end)
	self:_Connect(object.MouseLeave, function()
		self.Hovers[object] = nil
		callback()
	end)
end

function Window:_Unhover()
	local hovers = self.Hovers
	self.Hovers = {}
	for _, hover in hovers do
		for callback in hover do
			callback()
		end
	end
end

function Window:_Block(object)
	self:_Connect(object.MouseEnter, function()
		self.Blockers[object] = true
	end)
	self:_OnLeave(object, function()
		self.Blockers[object] = nil
	end)
end

local function DrawGlyph(name, size)
	local pixels = buffer.create(size * size * 4)
	local function ink(x, y)
		if name == "Minimize" then
			return math.max(0, math.abs(x) - 5.5) ^ 2 + y * y <= 3.61
		elseif name == "Close" then
			local u, v = math.abs(x), math.abs(y)
			local t = math.min(4.8, (u + v) / 2)
			return (u - t) ^ 2 + (v - t) ^ 2 <= 3.1
		elseif name == "Search" then
			local t = math.clamp((x + y) / 2, 3, 7.7)
			return math.abs(math.sqrt(x * x + y * y) - 4.5) <= 1.32 or (x - t) ^ 2 + (y - t) ^ 2 <= 2.1
		end
		return false
	end
	local span, shift = name == "Search" and 16 or 18, name == "Search" and 6.4 or 9
	for i = 0, size * size - 1 do
		local hits = 0
		for sample = 0, 63 do
			local x = (i % size + (sample % 8 + 0.5) / 8) * span / size - shift
			local y = (i // size + (sample // 8 + 0.5) / 8) * span / size - shift
			if ink(x, y) then
				hits += 1
			end
		end
		buffer.writeu32(pixels, i * 4, 0xFFFFFF + math.round(hits * 255 / 64) * 0x1000000)
	end
	return pixels
end

local function HeaderIcon(name, size)
	if name ~= "Discord" then
		local content = SharpIcon("Header", name, name == "Search" and 16 or 18, function(pixels)
			return DrawGlyph(name, pixels)
		end)
		if content then
			return content
		end
	end
	return PathIcon(name, size) or Content.none
end

function Window:_HeaderButton(parent, name, icon, order, style)
	local button = Create("TextButton", {
		Name = name,
		BackgroundTransparency = 1,
		Size = UDim2.fromOffset(Theme.ButtonSize, Theme.ButtonSize),
		LayoutOrder = order,
		Text = "",
		AutoButtonColor = false,
		ZIndex = 6,
		Parent = parent,
	})

	local back = Create("Frame", {
		Name = "Back", Visible = false,
		AnchorPoint = Vector2.new(0.5, 0.5),
		BackgroundColor3 = style == "Danger" and Paint.Danger or Paint.Highlight,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromScale(1, 1),
		ZIndex = 6,
		Parent = button,
	}, {
		Create("UICorner", { CornerRadius = Paint.ButtonCorner }),
		Create("UIScale", { Scale = 0.7 }),
	})

	local center = (Theme.ButtonSize - Theme.ButtonIcon) / 2
	local image = Create("ImageLabel", {
		Name = "Icon",
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(center, center + 4),
		Size = UDim2.fromOffset(Theme.ButtonIcon, Theme.ButtonIcon),
		ImageContent = HeaderIcon(icon, Theme.ButtonIcon),
		ImageColor3 = Paint.Text,
		ImageTransparency = 1,
		ZIndex = 7,
		Parent = button,
	})

	local color = Create("ImageLabel", {
		Name = "Color",
		BackgroundTransparency = 1,
		Size = UDim2.fromScale(1, 1),
		ImageContent = image.ImageContent,
		ImageColor3 = Paint.Text,
		ImageTransparency = 1,
		ZIndex = 8,
		Parent = image,
	})
	Accent(color, true)
	local rest = UDim2.fromOffset(center, center)
	local entry = { Button = button, Icon = image, Color = color, Back = back, Scale = back.UIScale, Rest = rest, Idle = Theme.ButtonIdle, Hovered = false }

	local function hoverIn()
		entry.Hovered = true
		Tween(back, 0.2, { BackgroundTransparency = style == "Danger" and Theme.DangerHover or Theme.ButtonHover })
		Tween(entry.Scale, 0.3, { Scale = 1 }, Enum.EasingStyle.Back)
		Tween(image, Theme.ButtonColorIn, { ImageTransparency = 1 }, Enum.EasingStyle.Sine)
		Tween(color, Theme.ButtonColorIn, { ImageTransparency = 0 }, Enum.EasingStyle.Sine)
	end

	local function hoverOut()
		entry.Hovered = false
		Tween(back, 0.25, { BackgroundTransparency = 1 })
		Tween(entry.Scale, 0.25, { Scale = 0.7 })
		Tween(image, Theme.ButtonColorOut, { ImageTransparency = entry.Idle, Position = rest }, Enum.EasingStyle.Sine)
		Tween(color, Theme.ButtonColorOut, { ImageTransparency = 1 }, Enum.EasingStyle.Sine)
	end

	self:_Connect(button.MouseEnter, hoverIn)
	self:_OnLeave(button, hoverOut)
	self:_Connect(button.MouseButton1Down, function()
		Tween(entry.Scale, 0.1, { Scale = 0.85 })
	end)
	self:_Connect(button.MouseButton1Up, function()
		Tween(entry.Scale, 0.25, { Scale = entry.Hovered and 1 or 0.7 }, Enum.EasingStyle.Back)
	end)
	self:_Block(button)

	return entry
end

local function GetRequest()
	local candidates = {
		function() return request end,
		function() return http_request end,
		function() return syn.request end,
		function() return http.request end,
		function() return fluxus.request end,
	}
	for _, candidate in candidates do
		local ok, fn = pcall(candidate)
		if ok and typeof(fn) == "function" then
			return fn
		end
	end
	return nil
end

local function SendInvite(send, port, code)
	local ok, response = pcall(send, {
		Url = "http://127.0.0.1:" .. port .. "/rpc?v=1",
		Method = "POST",
		Headers = {
			["Content-Type"] = "application/json",
			Origin = "https://discord.com",
		},
		Body = HttpService:JSONEncode({
			cmd = "INVITE_BROWSER",
			nonce = HttpService:GenerateGUID(false),
			args = { code = code },
		}),
	})
	if not ok or typeof(response) ~= "table" or tonumber(response.StatusCode) ~= 200 then
		return false
	end
	local decoded, body = pcall(HttpService.JSONDecode, HttpService, response.Body)
	return decoded and typeof(body) == "table" and body.cmd == "INVITE_BROWSER" and body.evt ~= "ERROR"
end

local function OpenDiscordInvite(url)
	local code = url:match("([%w%-]+)/?$")
	local send = GetRequest()
	if code and send then
		for port = 6463, 6472 do
			if SendInvite(send, port, code) then
				return true
			end
		end
	end
	return false
end

function Window:_BuildHeader()
	self.Header = Create("Frame", {
		Name = "Header",
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, Theme.HeaderHeight),
		ZIndex = 5,
		Parent = self.Panel,
	})

	self.Actions = Create("Frame", {
		Name = "Actions",
		AnchorPoint = Vector2.new(1, 0.5),
		BackgroundTransparency = 1,
		Position = UDim2.new(1, -Theme.HeaderPadding, 0.5, 0),
		Size = UDim2.fromOffset(ActionsWidth(), Theme.SearchHeight),
		ZIndex = 5,
		Parent = self.Header,
	}, {
		Create("UIListLayout", {
			FillDirection = Enum.FillDirection.Horizontal,
			HorizontalAlignment = Enum.HorizontalAlignment.Right,
			VerticalAlignment = Enum.VerticalAlignment.Center,
			Padding = UDim.new(0, Theme.GroupGap),
			SortOrder = Enum.SortOrder.LayoutOrder,
		}),
	})

	local function group(name, order, count)
		return Create("Frame", {
			Name = name,
			BackgroundColor3 = Paint.Highlight,
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Size = UDim2.fromOffset(GroupWidth(count), Theme.SearchHeight),
			LayoutOrder = order,
			ZIndex = 5,
			Parent = self.Actions,
		}, {
			Create("UICorner", { CornerRadius = Paint.SearchCorner }),
			Create("UIListLayout", {
				FillDirection = Enum.FillDirection.Horizontal,
				HorizontalAlignment = Enum.HorizontalAlignment.Center,
				VerticalAlignment = Enum.VerticalAlignment.Center,
				Padding = UDim.new(0, Theme.ButtonGap),
				SortOrder = Enum.SortOrder.LayoutOrder,
			}),
		})
	end

	local links = group("Links", 1, 1)
	local controls = group("Controls", 2, 2)
	self.Groups = { links, controls }

	self.Buttons = {
		self:_HeaderButton(links, "Discord", "Discord", 1, "Accent"),
		self:_HeaderButton(controls, "Minimize", "Minimize", 1),
		self:_HeaderButton(controls, "Close", "Close", 2, "Danger"),
	}

	local discord, minimize, close = table.unpack(self.Buttons)

	self:_Connect(discord.Button.MouseButton1Click, function()
		self:_Copied(discord, self:_Invite())
	end)
	self:_Connect(minimize.Button.MouseButton1Click, function()
		self:ToggleMinimize()
	end)
	self:_Connect(close.Button.MouseButton1Click, function()
		self:Close()
	end)

	self:_BuildSearch()
end

function Window:_BuildSearch()
	local width = -(Theme.HeaderPadding * 2 + ActionsWidth() + 12)

	self.Search = Create("Frame", {
		Name = "Search",
		AnchorPoint = Vector2.new(0, 0.5),
		BackgroundColor3 = Paint.Highlight,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Position = UDim2.new(0, Theme.HeaderPadding, 0.5, 0),
		Size = UDim2.new(1, width, 0, Theme.SearchHeight),
		ZIndex = 6,
		Parent = self.Header,
	}, {
		Create("UICorner", { CornerRadius = Paint.SearchCorner }),
		Create("UISizeConstraint", { MaxSize = Vector2.new(Theme.SearchMaxWidth, math.huge) }),
	})

	self.SearchIcon = Create("ImageLabel", {
		Name = "Icon",
		AnchorPoint = Vector2.new(0, 0.5),
		BackgroundTransparency = 1,
		Position = UDim2.new(0, 10, 0.5, 0),
		Size = UDim2.fromOffset(Theme.SearchIcon, Theme.SearchIcon),
		ImageContent = HeaderIcon("Search", Theme.SearchIcon),
		ImageColor3 = Paint.Text,
		ImageTransparency = 1,
		ZIndex = 7,
		Parent = self.Search,
	})
	self.SearchGradient = Accent(self.SearchIcon, false)

	local field = Create("Frame", {
		Name = "Field",
		BackgroundTransparency = 1,
		ClipsDescendants = true,
		Position = UDim2.fromOffset(32, 0),
		Size = UDim2.new(1, -42, 1, 0),
		ZIndex = 7,
		Parent = self.Search,
	})

	self.SearchBox = Create("TextBox", {
		Name = "Input",
		BackgroundTransparency = 1,
		Size = UDim2.fromScale(1, 1),
		ClearTextOnFocus = false,
		FontFace = Theme.TabFont,
		PlaceholderText = Theme.SearchPlaceholder,
		PlaceholderColor3 = Paint.Muted,
		Text = "",
		TextColor3 = Paint.Text,
		TextTransparency = 1,
		TextSize = Theme.SearchTextSize,
		TextXAlignment = Enum.TextXAlignment.Left,
		ZIndex = 7,
		Parent = field,
	})

	self.SuggestShadow = Create("Frame", {
		Name = "SuggestShadow",
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(Theme.HeaderPadding, (Theme.HeaderHeight + Theme.SearchHeight) / 2 + 6),
		Size = UDim2.new(1, width, 0, 0),
		Visible = false,
		ZIndex = 39,
		Parent = self.Panel,
	}, {
		Create("UICorner", { CornerRadius = UDim.new(0, 10) }),
		Create("UISizeConstraint", { MaxSize = Vector2.new(Theme.SearchMaxWidth, math.huge) }),
		Create("UIShadow", {
			Color = Paint.Shadow,
			Transparency = 1,
			BlurRadius = UDim.new(0, 16),
		}),
	})

	self.Suggest = Create("CanvasGroup", {
		Name = "Suggestions",
		BackgroundColor3 = Paint.Dropdown,
		BorderSizePixel = 0,
		GroupTransparency = 1,
		Position = self.SuggestShadow.Position,
		Size = self.SuggestShadow.Size,
		Visible = false,
		ZIndex = 40,
		Parent = self.Panel,
	}, {
		Create("UICorner", { CornerRadius = UDim.new(0, 10) }),
		Create("UISizeConstraint", { MaxSize = Vector2.new(Theme.SearchMaxWidth, math.huge) }),
	})

	self.SuggestList = Create("Frame", {
		Name = "List",
		BackgroundTransparency = 1,
		Size = UDim2.fromScale(1, 1),
		ZIndex = 41,
		Parent = self.Suggest,
	}, {
		Create("UIListLayout", {
			Padding = UDim.new(0, 2),
			SortOrder = Enum.SortOrder.LayoutOrder,
		}),
		Create("UIPadding", {
			PaddingTop = UDim.new(0, 4),
			PaddingBottom = UDim.new(0, 4),
			PaddingLeft = UDim.new(0, 4),
			PaddingRight = UDim.new(0, 4),
		}),
	})

	self:_Block(self.Search)
	self:_Block(self.Suggest)

	self:_Connect(self.Search.InputBegan, function(input)
		if IsPointer(input) and not self.SearchBox:IsFocused() then
			self.SearchBox:CaptureFocus()
		end
	end)

	self:_Connect(self.SearchBox:GetPropertyChangedSignal("Text"), function()
		self:_FitSearchText()
		if self.SearchBox:IsFocused() or self.SuggestOpen then
			self:_RefreshSuggestions()
		end
	end)

	self:_Connect(field:GetPropertyChangedSignal("AbsoluteSize"), function()
		self:_FitSearchText()
	end)

	self:_Connect(self.SearchBox.Focused, function()
		Tween(self.Search, 0.2, { BackgroundTransparency = Theme.SearchFocus })
		Tween(self.SearchIcon, 0.2, { ImageTransparency = 0 })
		self.SearchGradient.Enabled = true
		self:_RefreshSuggestions()
	end)

	self:_Connect(self.SearchBox.FocusLost, function(enterPressed)
		Tween(self.Search, 0.25, { BackgroundTransparency = Theme.SearchIdle })
		Tween(self.SearchIcon, 0.25, { ImageTransparency = Theme.ButtonIdle })
		self.SearchGradient.Enabled = false
		if enterPressed and self.Results and self.Results[1] then
			self:_Choose(self.Results[1])
			return
		end
		task.delay(0.15, function()
			if not self.SearchBox:IsFocused() then
				self:_CloseSuggestions()
			end
		end)
	end)
end

function Window:_FitSearchText()
	local box = self.SearchBox
	local overflow = box.Text ~= "" and box.TextBounds.X > box.AbsoluteSize.X
	box.TextXAlignment = overflow and Enum.TextXAlignment.Right or Enum.TextXAlignment.Left
end

function Window:_AddSearchItem(item)
	table.insert(self.SearchItems, item)
end

function Window:_Matches(query)
	query = Language.Fold(query):gsub("^%s+", ""):gsub("%s+$", "")
	local first, others = {}, {}
	for _, item in self.SearchItems do
		if query == "" then
			if not item.Component then
				table.insert(first, item)
			end
		else
			local at = Language:Locate(item.Title, query)
			if at == 1 then
				table.insert(first, item)
			elseif at then
				table.insert(others, item)
			end
		end
	end
	table.move(others, 1, #others, #first + 1, first)

	local results = {}
	for i = 1, math.min(#first, Theme.SuggestionMax) do
		results[i] = first[i]
	end
	return results
end

function Window:_SuggestionRow(item, order)
	local row = Create("TextButton", {
		Name = item.Title,
		BackgroundColor3 = Paint.Highlight,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Size = UDim2.new(1, 0, 0, Theme.SuggestionHeight),
		LayoutOrder = order,
		Text = "",
		AutoButtonColor = false,
		ZIndex = 42,
		Parent = self.SuggestList,
	}, {
		Create("UICorner", { CornerRadius = UDim.new(0, 7) }),
	})

	local holder = Create("Frame", {
		Name = "Holder",
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(-6, 0),
		Size = UDim2.fromScale(1, 1),
		ZIndex = 42,
		Parent = row,
	})

	local textX = 10
	if item.Icon then
		Create("ImageLabel", {
			Name = "Icon",
			AnchorPoint = Vector2.new(0, 0.5),
			BackgroundTransparency = 1,
			Position = UDim2.new(0, 10, 0.5, 0),
			Size = UDim2.fromOffset(14, 14),
			ScaleType = Enum.ScaleType.Fit,
			Image = item.Icon.Image,
			ImageRectOffset = item.Icon.ImageRectOffset or Vector2.zero,
			ImageRectSize = item.Icon.ImageRectSize or Vector2.zero,
			ImageColor3 = Paint.Text,
			ImageTransparency = 0.3,
			ZIndex = 43,
			Parent = holder,
		})
		textX = 32
	end

	local title = Create("TextLabel", {
		Name = "Title",
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(textX, 0),
		Size = UDim2.new(1, -textX - 76, 1, 0),
		FontFace = Theme.TabFont,
		Text = item.Title,
		TextColor3 = Paint.Text,
		TextTransparency = 0.15,
		TextSize = 13,
		TextTruncate = Enum.TextTruncate.AtEnd,
		TextXAlignment = Enum.TextXAlignment.Left,
		ZIndex = 43,
		Parent = holder,
	})
	local gradient = Accent(title, false)

	Create("TextLabel", {
		Name = "Kind",
		AnchorPoint = Vector2.new(1, 0),
		BackgroundTransparency = 1,
		Position = UDim2.new(1, -10, 0, 0),
		Size = UDim2.new(0, 60, 1, 0),
		FontFace = Theme.TabFont,
		Text = item.Kind or "",
		TextColor3 = Paint.Muted,
		TextSize = 11,
		TextTruncate = Enum.TextTruncate.AtEnd,
		TextXAlignment = Enum.TextXAlignment.Right,
		ZIndex = 43,
		Parent = holder,
	})

	row.MouseEnter:Connect(function()
		gradient.Enabled = true
		Tween(row, 0.15, { BackgroundTransparency = Theme.HighlightTransparency })
		Tween(title, 0.15, { TextTransparency = 0 })
	end)
	row.MouseLeave:Connect(function()
		gradient.Enabled = false
		Tween(row, 0.2, { BackgroundTransparency = 1 })
		Tween(title, 0.2, { TextTransparency = 0.15 })
	end)
	row.MouseButton1Click:Connect(function()
		self:_Choose(item)
	end)

	task.delay((order - 1) * 0.025, function()
		if holder.Parent then
			Tween(holder, 0.3, { Position = UDim2.new() })
		end
	end)

	return row
end

function Window:_RefreshSuggestions()
	if self.Minimized or self.Closing then
		return
	end
	for _, child in self.SuggestList:GetChildren() do
		if child:IsA("GuiObject") then
			child:Destroy()
		end
	end

	self.Results = self:_Matches(self.SearchBox.Text)
	local count = #self.Results
	if count == 0 then
		Create("TextLabel", {
			Name = "Empty",
			BackgroundTransparency = 1,
			Size = UDim2.new(1, 0, 0, Theme.SuggestionHeight),
			FontFace = Theme.TabFont,
			Text = Theme.SuggestionEmpty,
			TextColor3 = Paint.Muted,
			TextSize = 12,
			ZIndex = 42,
			Parent = self.SuggestList,
		})
	else
		for i, item in self.Results do
			self:_SuggestionRow(item, i)
		end
	end

	self.SuggestOpen = true
	local rows = math.max(count, 1)
	local height = rows * Theme.SuggestionHeight + (rows - 1) * 2 + 8
	local target = UDim2.new(self.Suggest.Size.X.Scale, self.Suggest.Size.X.Offset, 0, height)

	self.SuggestToken = (self.SuggestToken or 0) + 1
	if not self.Suggest.Visible then
		self.Suggest.Visible = true
		self.SuggestShadow.Visible = true
		self.Suggest.Size = UDim2.new(target.X.Scale, target.X.Offset, 0, math.floor(height * 0.6))
		self.SuggestShadow.Size = self.Suggest.Size
		self.Suggest.GroupTransparency = 1
	end
	Tween(self.Suggest, 0.3, { Size = target, GroupTransparency = 0 })
	Tween(self.SuggestShadow, 0.3, { Size = target })
	Tween(self.SuggestShadow.UIShadow, 0.3, { Transparency = Theme.DropdownShadowTransparency })
end

function Window:_CloseSuggestions()
	self.SuggestOpen = false
	if not self.Suggest.Visible then
		return
	end
	self.SuggestToken = (self.SuggestToken or 0) + 1
	local token = self.SuggestToken
	local collapsed = UDim2.new(self.Suggest.Size.X.Scale, self.Suggest.Size.X.Offset, 0, math.floor(self.Suggest.Size.Y.Offset * 0.6))
	Tween(self.Suggest, 0.2, { GroupTransparency = 1, Size = collapsed })
	Tween(self.SuggestShadow, 0.2, { Size = collapsed })
	Tween(self.SuggestShadow.UIShadow, 0.2, { Transparency = 1 }).Completed:Connect(function()
		if self.SuggestToken == token then
			self.Suggest.Visible = false
			self.SuggestShadow.Visible = false
		end
	end)
end

function Window:_Choose(item)
	self:_CloseSuggestions()
	self.SearchBox:ReleaseFocus()
	self.SearchBox.Text = ""
	if typeof(item.Action) == "function" then
		task.spawn(item.Action)
	end
end

function Window:_Copied(entry, ok)
	Tween(entry.Scale, 0.08, { Scale = 0.8 }).Completed:Connect(function()
		Tween(entry.Scale, 0.35, { Scale = entry.Hovered and 1 or 0.7 }, Enum.EasingStyle.Back)
	end)
end

function Window:_Open()
	local info = TweenInfo.new(Theme.OpenTime, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
	TweenService:Create(self.Frame, info, { BackgroundTransparency = Theme.BackgroundTransparency }):Play()
	TweenService:Create(self.Shadow, info, { Transparency = Theme.ShadowTransparency }):Play()
	task.delay(Theme.OpenTime * 0.25, function()
		if not self.Panel.Parent then
			return
		end
		Tween(self.PanelFill, 0.5, { BackgroundTransparency = Theme.PanelTransparency })
		Tween(self.PanelShadow, 0.5, { Transparency = Theme.PanelShadowTransparency })
		Tween(self.HeaderShadow, 0.5, { Transparency = Theme.HeaderShadowTransparency })
	end)
	task.delay(Theme.OpenTime * 0.35, function()
		self.Logo:Show()
	end)
	task.delay(Theme.OpenTime * 0.45, function()
		if not self.Header.Parent then
			return
		end
		Tween(self.Search, 0.4, { BackgroundTransparency = Theme.SearchIdle })

		Tween(self.SearchIcon, 0.4, { ImageTransparency = Theme.ButtonIdle })
		Tween(self.SearchBox, 0.4, { TextTransparency = 0 })
		for i, entry in self.Buttons do
			task.delay(i * 0.05, function()
				if entry.Button.Parent then
					Tween(entry.Icon, 0.4, { ImageTransparency = entry.Idle, Position = entry.Rest })
				end
			end)
		end
	end)
	local scale = TweenService:Create(self.Scale, TweenInfo.new(Theme.OpenTime, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = self.Library.Fit })
	scale.Completed:Connect(function()
		if not self.Frame.Parent then
			return
		end
		local topLeft = self.Frame.AbsolutePosition - self.Library.Gui.AbsolutePosition
		self.Frame.AnchorPoint = Vector2.zero
		self.Frame.Position = UDim2.fromOffset(math.floor(topLeft.X), math.floor(topLeft.Y))
		self.Opening = false
		if self.Scale.Scale ~= self.Library.Fit then
			self:_Refit(self.Library.View, self.Library.Fit)
		end
	end)
	scale:Play()
end

function Window:_Refit(view, fit)
	if self.Closing then
		return
	end
	local library, frame = self.Library, self.Frame
	if self.Opening then
		frame.Position = UDim2.fromOffset(math.floor(library.View.X / 2), math.floor(library.View.Y / 2))
		return
	end
	self:_CloseDropdown()
	local size = Vector2.new(frame.Size.X.Offset, frame.Size.Y.Offset)
	local middle = (Offset(frame) + size * fit / 2) / view * library.View
	if self.MinSize and not self.Minimized and not self.Animating then
		size = ClampSize(size, self.MinSize, self.MaxSize, Vector2.zero, library.View / library.Fit)
		frame.Size = UDim2.fromOffset(size.X, size.Y)
	end
	local extent = size * library.Fit
	local position = ClampPosition(middle - extent / 2, extent, library.View)
	Tween(frame, Theme.FitTime, { Position = UDim2.fromOffset(math.round(position.X), math.round(position.Y)) })
	if not self.Concealed then
		Tween(self.Scale, Theme.FitTime, { Scale = library.Fit })
	end
end

function Window:_Unit()
	return math.max(self.Scale.Scale, 0.01)
end

function Window:_Origin()
	return self.Frame:FindFirstAncestorWhichIsA("LayerCollector").AbsolutePosition
end

function Window:_Point(input)
	if input.UserInputType == Enum.UserInputType.Touch then
		return Vector2.new(input.Position.X, input.Position.Y) - self.Library.Gui.AbsolutePosition
	end
	return UserInputService:GetMouseLocation()
end

local function Touches(object, point)
	if not Contains(object, point) then
		return false
	end
	while object and not object:IsA("LayerCollector") do
		if object:IsA("GuiObject") and (not object.Visible or object.ClipsDescendants and not Contains(object, point)) then
			return false
		end
		object = object.Parent
	end
	return object ~= nil
end

function Window:_Free(point)
	if not Touches(self.Frame, point) then
		return false
	end
	for _, object in self.Frame:GetDescendants() do
		local solid = false
		if object:IsA("ScrollingFrame") then
			solid = object.AbsoluteCanvasSize.Y > object.AbsoluteWindowSize.Y + 1
		elseif object:IsA("GuiObject") then
			solid = object.Active or object:IsA("GuiButton") or object:IsA("TextBox")
		end
		if solid and Touches(object, point) then
			return false
		end
	end
	return true
end

function Window:_BindDrag()
	local held, startPos, startFrame

	self:_Connect(self.Frame.InputBegan, function(input)
		if input.UserInputType ~= Enum.UserInputType.MouseButton1 or self.Resizing or self.Opening or self.Closing or next(self.Blockers) then
			return
		end
		held = input
		startPos = self:_Point(input)
		startFrame = Offset(self.Frame)
	end)

	self:_Connect(UserInputService.InputBegan, function(input)
		if held or input.UserInputType ~= Enum.UserInputType.Touch or self.Resizing or self.Opening or self.Closing or not self.Library.Gui.Enabled then
			return
		end
		if self:_Free(Vector2.new(input.Position.X, input.Position.Y)) then
			held = input
			startPos = self:_Point(input)
			startFrame = Offset(self.Frame)
		end
	end)

	self:_Connect(UserInputService.InputChanged, function(input)
		if not held or self.Resizing or self.Closing or self.Concealed or input ~= held and input.UserInputType ~= Enum.UserInputType.MouseMovement then
			return
		end
		local delta = self:_Point(input) - startPos

		local size = Vector2.new(self.Frame.Size.X.Offset, self.Frame.Size.Y.Offset) * self.Library.Fit
		local position = ClampPosition(startFrame + delta, size, self.Library:Bounds())
		self.Frame.Position = UDim2.fromOffset(position.X, position.Y)
	end)

	self:_Connect(UserInputService.InputEnded, function(input)
		if held and (input == held or input.UserInputType == held.UserInputType and input.UserInputType ~= Enum.UserInputType.Touch) then
			held = nil
		end
	end)

	self:_Connect(UserInputService.WindowFocusReleased, function()
		held = nil
	end)
end

function Window:_BindResize()
	local startPos, startSize

	self:_Connect(self.ResizeHandle.InputBegan, function(input)
		if not IsPointer(input) or self.Opening or self.Minimized or self.Closing then
			return
		end
		self.Resizing = true
		startPos = self:_Point(input)
		startSize = Vector2.new(self.Frame.Size.X.Offset, self.Frame.Size.Y.Offset)
		local conn
		conn = input.Changed:Connect(function()
			if input.UserInputState == Enum.UserInputState.End then
				self.Resizing = false
				conn:Disconnect()
			end
		end)
	end)

	self:_Connect(UserInputService.InputChanged, function(input)
		if not self.Resizing or not IsMove(input) then
			return
		end
		local unit = self:_Unit()
		local delta = (self:_Point(input) - startPos) / unit
		local size = ClampSize(startSize + delta, self.MinSize, self.MaxSize, Offset(self.Frame) / unit, self.Library:Bounds() / unit)
		self.Frame.Size = UDim2.fromOffset(size.X, size.Y)
	end)

	self:_Connect(UserInputService.InputEnded, function(input)
		if IsPointer(input) then
			self.Resizing = false
		end
	end)
end

function Window:ToggleMinimize()
	if self.Opening or self.Closing or self.Animating then
		return
	end
	self.Animating = true
	self.Minimized = not self.Minimized
	self.SearchBox:ReleaseFocus()
	self:_CloseSuggestions()
	self:_CloseDropdown()

	if self.Minimized then
		self.RestoreHeight = self.Frame.Size.Y.Offset
		self.SavedScroll = self.TabScroll.CanvasPosition
		self.TabScroll.Visible = false
		self.TabList.Visible = false
		self.Highlight.Visible = false
		self.Content.Visible = false
		self.ResizeHandle.Visible = false
		Tween(self.Frame, 0.4, { Size = UDim2.fromOffset(self.Frame.Size.X.Offset, Theme.HeaderHeight) }).Completed:Connect(function()
			self.Animating = false
		end)
		return
	end

	local unit = self:_Unit()
	local size = ClampSize(Vector2.new(self.Frame.Size.X.Offset, self.RestoreHeight or self.MinSize.Y), self.MinSize, self.MaxSize, Offset(self.Frame) / unit, self.Library:Bounds() / unit)
	Tween(self.Frame, 0.4, { Size = UDim2.fromOffset(size.X, size.Y) }).Completed:Connect(function()
		self.Animating = false
		if self.Minimized or not self.Frame.Parent then
			return
		end
		self.TabScroll.Visible = true
		self.TabList.Visible = true
		self.Highlight.Visible = true
		self.Content.Visible = true
		self.ResizeHandle.Visible = true
		self.TabScroll.CanvasPosition = self.SavedScroll or Vector2.zero
		for _, tab in self.Tabs do
			if not tab.Visible then
				tab.Visible = true
				tab.Holder.Position = tab:_Rest()
				tab.TitleGradient.Enabled = tab.Selected
				tab.Title.TextTransparency = tab.Selected and 0 or Theme.TabIdle
				if tab.Icon then
					tab.IconGradient.Enabled = tab.Selected
					tab.Icon.ImageTransparency = tab.Title.TextTransparency
				end
			end
		end
		if self.ActiveTab then
			self.Highlight.Position = UDim2.fromOffset(Theme.SidebarPadding, self.ActiveTab.Offset)
			self.Highlight.Size = UDim2.new(1, -Theme.SidebarPadding * 2, 0, Theme.TabHeight)
			self.Highlight.BackgroundTransparency = Theme.TabHighlight
		end
	end)
end

function Window:Close()
	if self.Closing then
		return
	end
	self.Closing = true
	self.SearchBox:ReleaseFocus()
	self:_CloseSuggestions()
	self:_CloseDropdown()

	local frame = self.Frame
	local center = frame.AbsolutePosition - self.Library.Gui.AbsolutePosition + frame.AbsoluteSize / 2
	frame.AnchorPoint = Vector2.new(0.5, 0.5)
	frame.Position = UDim2.fromOffset(math.floor(center.X), math.floor(center.Y))

	Tween(self.Shadow, 0.25, { Transparency = 1 })
	Tween(self.PanelShadow, 0.2, { Transparency = 1 })
	Tween(self.HeaderShadow, 0.2, { Transparency = 1 })
	Tween(frame, 0.3, { BackgroundTransparency = 1 })
	Tween(self.PanelFill, 0.3, { BackgroundTransparency = 1 })
	Tween(self.Scale, 0.35, { Scale = 0 }, Enum.EasingStyle.Back, Enum.EasingDirection.In).Completed:Connect(function()
		local library = self.Library
		self:Destroy()
		if #library.Windows == 0 then
			library:Destroy()
		end
	end)
end

function Window:_InitSections()
	self.TabGroups = {}
	local list = self.TabList
	local layout = list:FindFirstChildOfClass("UIListLayout")
	if layout then
		layout:Destroy()
	end
	self.TabScroll = Create("ScrollingFrame", {
		Name = "Navigation",
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Position = UDim2.fromOffset(0, Theme.SidebarTop),
		Size = UDim2.new(1, 0, 1, -Theme.SidebarTop - Theme.SidebarPadding),
		CanvasSize = UDim2.new(),
		ScrollBarThickness = 0,
		ScrollingDirection = Enum.ScrollingDirection.Y,
		ZIndex = 3,
		Parent = self.Sidebar,
	})
	list.Position = UDim2.fromOffset(Theme.SidebarPadding, 0)
	list.Parent = self.TabScroll
	self.Highlight.Parent = self.TabScroll
	self.Highlight.Position = UDim2.fromOffset(Theme.SidebarPadding, 0)
end

function Window:_LayoutTabs()
	local y = 0
	for _, group in self.TabGroups do
		if group.Label then
			if y > 0 then
				y += Theme.TabGroupGap
			end
			group.Label.Position = UDim2.fromOffset(Theme.TabGroupInset, y)
			y += Theme.TabGroupHeight
		end
		for _, tab in group.Tabs do
			tab.Offset = y
			tab.Button.Position = UDim2.fromOffset(0, y)
			y += Theme.TabHeight + Theme.TabGap
		end
	end
	self.TabList.Size = UDim2.new(1, -Theme.SidebarPadding * 2, 0, y)
	self.TabScroll.CanvasSize = UDim2.fromOffset(0, y)
	if self.ActiveTab then
		Tween(self.Highlight, 0.12, { Position = UDim2.fromOffset(Theme.SidebarPadding, self.ActiveTab.Offset) })
	end
end

function Window:CreateTabSection(options)
	local title = type(options) == "table" and options.Title or options
	assert(type(title) == "string", "Expected a section title")
	local group = { Window = self, Tabs = {}, Title = title }
	group.Label = Create("TextLabel", {
		Name = "Section",
		BackgroundTransparency = 1,
		Size = UDim2.new(1, -Theme.TabGroupInset - 8, 0, Theme.TabGroupHeight),
		Text = title,
		TextSize = 12,
		FontFace = Theme.TabFont,
		TextColor3 = Paint.Text,
		TextTransparency = 0.54,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd,
		ZIndex = 4,
		Parent = self.TabList,
	})
	function group:CreateTab(tabOptions)
		return self.Window:CreateTab(tabOptions, self)
	end
	table.insert(self.TabGroups, group)
	self:_LayoutTabs()
	return group
end

function Window:_PlaceTab(tab, section)
	local group = section or self.TabGroups[#self.TabGroups]
	if not section and (not group or group.Label) then
		group = { Tabs = {} }
		table.insert(self.TabGroups, group)
	end
	tab.Section = section
	table.insert(group.Tabs, tab)
	self:_LayoutTabs()
end

function Tab:_Reveal()
	local scroll = self.Window.TabScroll
	local height = scroll.AbsoluteSize.Y
	if height <= 0 then
		return
	end
	local top = scroll.CanvasPosition.Y
	local unit = self.Window:_Unit()
	local y, row = self.Offset * unit, Theme.TabHeight * unit
	if y < top or y + row > top + height then
		scroll.CanvasPosition = Vector2.new(0, math.max(0, y < top and y or y + row - height))
	end
end

function Window:CreateTab(options, section)
	if type(options) == "string" then
		options = { Title = options }
	end
	options = options or {}
	section = section or options.Section
	assert(not section or section.Window == self and table.find(self.TabGroups, section), "Invalid tab section")

	local index = #self.Tabs + 1
	local tab = setmetatable({}, Tab)
	tab.Window = self
	tab.Index = index
	tab.Selected = false
	tab.Visible = false

	tab.Button = Create("TextButton", {
		Name = options.Title or "Tab",
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, Theme.TabHeight),
		LayoutOrder = index,
		Text = "",
		AutoButtonColor = false,
		ZIndex = 4,
		Parent = self.TabList,
	})

	tab.Holder = Create("Frame", {
		Name = "Holder",
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(-12, 0),
		Size = UDim2.fromScale(1, 1),
		ZIndex = 4,
		Parent = tab.Button,
	})

	local icon = ResolveIcon(options.Icon)
	local textX = 12
	if icon then
		tab.Icon = Create("ImageLabel", {
			Name = "Icon",
			AnchorPoint = Vector2.new(0, 0.5),
			BackgroundTransparency = 1,
			Position = UDim2.new(0, 12, 0.5, 0),
			Size = UDim2.fromOffset(Theme.IconSize, Theme.IconSize),
			ScaleType = Enum.ScaleType.Fit,
			Image = icon.Image,
			ImageRectOffset = icon.ImageRectOffset or Vector2.zero,
			ImageRectSize = icon.ImageRectSize or Vector2.zero,
			ImageColor3 = Paint.Text,
			ImageTransparency = 1,
			ZIndex = 4,
			Parent = tab.Holder,
		})
		tab.IconGradient = Accent(tab.Icon, false)
		textX = 12 + Theme.IconSize + 10
	end

	tab.Title = Create("TextLabel", {
		Name = "Title",
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(textX, 0),
		Size = UDim2.new(1, -textX - 8, 1, 0),
		FontFace = Theme.TabFont,
		Text = options.Title or "Tab",
		TextColor3 = Paint.Text,
		TextTransparency = 1,
		TextSize = Theme.TabTextSize,
		TextTruncate = Enum.TextTruncate.AtEnd,
		TextXAlignment = Enum.TextXAlignment.Left,
		ZIndex = 4,
		Parent = tab.Holder,
	})
	tab.TitleGradient = Accent(tab.Title, false)

	tab.Page = Create("Frame", {
		Name = options.Title or "Tab",
		BackgroundTransparency = 1,
		ClipsDescendants = true,
		Size = UDim2.fromScale(1, 1),
		Visible = false,
		ZIndex = 3,
		Parent = self.Content,
	})

	tab.Container = Create("ScrollingFrame", {
		Name = "Container",
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Size = UDim2.fromScale(1, 1),
		CanvasSize = UDim2.new(),
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		ScrollBarThickness = 0,
		ZIndex = 3,
		Parent = tab.Page,
	})

	self:_Connect(tab.Button.MouseButton1Click, function()
		tab:Select()
	end)
	self:_Block(tab.Button)

	table.insert(self.Tabs, index, tab)
	self:_PlaceTab(tab,section)
	self:_AddSearchItem({
		Title = options.Title or "Tab",
		Kind = "Tab",
		Icon = icon,
		Action = function()
			tab:Select()
		end,
	})

	local delay = 0
	if self.Opening then
		delay = math.max(0, self.OpenEnd - os.clock() - Theme.OpenTime * 0.4) + (index - 1) * 0.06
	end
	task.delay(delay, function()
		tab:_Appear()
	end)

	if not self.ActiveTab then
		tab:Select()
	end

	Lock.Apply(tab, options)
	return tab
end

function Tab:_Paint(time)
	local alpha = self.Selected and 0 or Theme.TabIdle
	self.TitleGradient.Enabled = self.Selected
	if self.IconGradient then
		self.IconGradient.Enabled = self.Selected
	end
	Tween(self.Title, time, { TextTransparency = alpha })
	if self.Icon then
		Tween(self.Icon, time, { ImageTransparency = alpha })
	end
	Tween(self.Holder, time, { Position = self:_Rest() })
end

function Tab:_Rest()
	return UDim2.fromOffset(self.Selected and Theme.TabShift or 0, 0)
end

function Tab:_Hide()
	self.Visible = false
	self.Holder.Position = UDim2.fromOffset(-12, 0)
	self.Title.TextTransparency = 1
	if self.Icon then
		self.Icon.ImageTransparency = 1
	end
end

function Tab:_Appear()
	if not self.Button.Parent or self.Window.Minimized then
		return
	end
	self.Visible = true
	self:_Paint(0.45)
	local window = self.Window
	if window.ActiveTab == self then
		window.Highlight.Position = UDim2.fromOffset(Theme.SidebarPadding, self.Offset)
		Tween(window.Highlight, 0.45, { BackgroundTransparency = Theme.TabHighlight })
	end
end

function Window:_MoveHighlight(tab)
	local highlight = self.Highlight
	local function place(top, bottom)
		return {
			Position = UDim2.fromOffset(Theme.SidebarPadding, top),
			Size = UDim2.new(1, -Theme.SidebarPadding * 2, 0, bottom - top),
			BackgroundTransparency = Theme.TabHighlight,
		}
	end
	local top = highlight.Position.Y.Offset
	local bottom = top + highlight.Size.Y.Offset
	local stretch = Tween(highlight, Theme.TabStretch, place(math.min(top, tab.Offset), math.max(bottom, tab.Offset + Theme.TabHeight)))
	stretch.Completed:Connect(function(state)
		if state == Enum.PlaybackState.Completed and self.ActiveTab == tab then
			Tween(highlight, Theme.TabSettle, place(tab.Offset, tab.Offset + Theme.TabHeight))
		end
	end)
end

function Window:_SlidePages(previous, tab)
	for _, other in self.Tabs do
		if other ~= previous and other ~= tab then
			other.Page.Visible = false
		end
	end
	if not previous then
		tab.Page.Position = UDim2.new()
		tab.Page.Visible = true
		return
	end

	local from = previous.Page.Position.Y.Scale
	local side = tab.Offset > previous.Offset and 1 or -1
	if tab.Page.Visible then
		side = tab.Page.Position.Y.Scale > from and 1 or -1
	end
	tab.Page.Position = UDim2.fromScale(0, from + side)
	tab.Page.Visible = true
	Tween(tab.Page, Theme.PageSlide, { Position = UDim2.new() })
	Tween(previous.Page, Theme.PageSlide, { Position = UDim2.fromScale(0, -side) }).Completed:Connect(function(state)
		if state == Enum.PlaybackState.Completed and self.ActiveTab ~= previous then
			previous.Page.Visible = false
		end
	end)
end

function Tab:Select()
	self:_Reveal()
	local window = self.Window
	local previous = window.ActiveTab
	if previous == self then
		return
	end

	window:_CloseDropdown()
	window.ActiveTab = self
	self.Container.ScrollingEnabled = true
	self.Selected = true

	if previous then
		previous.Selected = false
		previous:_Paint(0.25)
	end

	if self.Visible then
		self:_Paint(0.25)
		window:_MoveHighlight(self)
	end
	window:_SlidePages(previous, self)
	window:_RefreshLocks(0.05, self.Page)
end

function Tab:_BuildColumns()
	local body = Create("Frame", {
		Name = "Body",
		AutomaticSize = Enum.AutomaticSize.Y,
		BackgroundTransparency = 1,
		Size = UDim2.fromScale(1, 0),
		ZIndex = 4,
		Parent = self.Container,
	}, {
		Create("UIPadding", {
			PaddingTop = UDim.new(0, Theme.ContentPadding),
			PaddingBottom = UDim.new(0, Theme.ContentPadding),
			PaddingLeft = UDim.new(0, Theme.ContentPadding),
			PaddingRight = UDim.new(0, Theme.ContentPadding),
		}),
	})

	local function column(name, position)
		return Create("Frame", {
			Name = name,
			AutomaticSize = Enum.AutomaticSize.Y,
			BackgroundTransparency = 1,
			Position = position,
			Size = UDim2.new(0.5, -Theme.ColumnGap / 2, 0, 0),
			ZIndex = 4,
			Parent = body,
		}, {
			Create("UIListLayout", {
				Padding = UDim.new(0, Theme.SectionGap),
				SortOrder = Enum.SortOrder.LayoutOrder,
			}),
		})
	end

	self.Sections = {}
	self.Columns = {
		Left = column("Left", UDim2.new()),
		Right = column("Right", UDim2.new(0.5, Theme.ColumnGap / 2, 0, 0)),
	}
end

function Tab:CreateSection(options)
	if typeof(options) == "string" then
		options = { Title = options }
	end
	assert(typeof(options) == "table" and typeof(options.Title) == "string", "Expected a section title")

	if not self.Columns then
		self:_BuildColumns()
	end

	local index = #self.Sections + 1
	local side = options.Side or (index % 2 == 1 and "Left" or "Right")
	assert(self.Columns[side], "Section side must be Left or Right")

	local section = setmetatable({}, Section)
	section.Tab = self
	section.Window = self.Window
	section.Items = {}

	section.Frame = Create("Frame", {
		Name = options.Title,
		AutomaticSize = Enum.AutomaticSize.Y,
		BackgroundColor3 = Paint.Highlight,
		BackgroundTransparency = Paint.SectionTransparency,
		BorderSizePixel = 0,
		Size = UDim2.fromScale(1, 0),
		LayoutOrder = index,
		ZIndex = 4,
		Parent = self.Columns[side],
	}, {
		Create("UICorner", { CornerRadius = Paint.SectionCorner }),
		Create("UIPadding", {
			PaddingTop = UDim.new(0, Theme.SectionPadding),
			PaddingBottom = UDim.new(0, Theme.SectionPadding),
			PaddingLeft = UDim.new(0, Theme.SectionPadding),
			PaddingRight = UDim.new(0, Theme.SectionPadding),
		}),
		Create("UIListLayout", {
			Padding = UDim.new(0, Theme.RowGap),
			SortOrder = Enum.SortOrder.LayoutOrder,
		}),
	})

	local header = Create("Frame", {
		Name = "Header",
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, Theme.SectionTitleHeight),
		LayoutOrder = 0,
		ZIndex = 5,
		Parent = section.Frame,
	})

	local icon = ResolveIcon(options.Icon)
	local textX = 0
	if icon then
		section.Icon = Create("ImageLabel", {
			Name = "Icon",
			BackgroundTransparency = 1,
			Size = UDim2.fromOffset(Theme.SectionIcon, Theme.SectionIcon),
			ScaleType = Enum.ScaleType.Fit,
			Image = icon.Image,
			ImageRectOffset = icon.ImageRectOffset or Vector2.zero,
			ImageRectSize = icon.ImageRectSize or Vector2.zero,
			ImageColor3 = Paint.Text,
			ImageTransparency = Paint.SectionTitleTransparency,
			ZIndex = 5,
			Parent = header,
		})
		textX = Theme.SectionIcon + Theme.SectionIconGap
	end

	section.Title = Create("TextLabel", {
		Name = "Title",
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(textX, 0),
		Size = UDim2.new(1, -textX, 1, 0),
		FontFace = Theme.TabFont,
		Text = options.Title,
		TextColor3 = Paint.Text,
		TextTransparency = Paint.SectionTitleTransparency,
		TextSize = Theme.SectionTitleSize,
		TextTruncate = Enum.TextTruncate.AtEnd,
		TextXAlignment = Enum.TextXAlignment.Left,
		ZIndex = 5,
		Parent = header,
	})

	table.insert(self.Sections, section)
	Lock.Apply(section, options)
	return section
end

function Section:_Register(item, icon)
	table.insert(self.Items, item)
	self.Window:_AddSearchItem({
		Title = Language:Source(item.Title),
		Kind = Language:Source(self.Tab.Title),
		Icon = icon,
		Component = item,
		Action = function()
			self:_Find(item)
		end,
	})
end

function Section:_Find(item)
	local container = self.Tab.Container
	self.Tab:Select()
	task.wait()
	if not container.Parent then
		return
	end

	local row = item.Button
	local y = row.AbsolutePosition.Y - container.AbsolutePosition.Y + container.CanvasPosition.Y
	local view = container.AbsoluteWindowSize.Y
	local limit = math.max(0, container.AbsoluteCanvasSize.Y - view)
	local target = math.clamp(y + row.AbsoluteSize.Y / 2 - view / 2, 0, limit)
	Tween(container, 0.35, { CanvasPosition = Vector2.new(0, math.round(target)) })

	if not item.Gradients then
		item.Gradients = { Accent(item.Title, false) }
		if item.Icon then
			table.insert(item.Gradients, Accent(item.Icon, false))
		end
	end
	for _, gradient in item.Gradients do
		gradient.Enabled = true
	end
	Tween(item.Title, 0.2, { TextTransparency = 0 })
	if item.Icon then
		Tween(item.Icon, 0.2, { ImageTransparency = 0 })
	end

	item.FoundToken = (item.FoundToken or 0) + 1
	local token = item.FoundToken
	task.delay(Theme.FoundTime, function()
		if item.FoundToken ~= token or not row.Parent then
			return
		end
		for _, gradient in item.Gradients do
			gradient.Enabled = false
		end
		item:_Paint(0.4)
	end)
end

function Section:CreateToggle(options)
	options = options or {}

	local window = self.Window
	local toggle = setmetatable({}, Toggle)
	toggle.Section = self
	toggle.Value = options.Default == true
	toggle.Hovered = false
	toggle.Callback = options.Callback
	toggle.Description = options.Description

	toggle.Button = Create("TextButton", {
		Name = options.Title or "Toggle",
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, Theme.RowHeight),
		LayoutOrder = #self.Items + 1,
		Text = "",
		AutoButtonColor = false,
		ZIndex = 5,
		Parent = self.Frame,
	}, {
		Create("UIListLayout", {
			FillDirection = Enum.FillDirection.Horizontal,
			VerticalAlignment = Enum.VerticalAlignment.Center,
			Padding = UDim.new(0, Theme.RowIconGap),
			SortOrder = Enum.SortOrder.LayoutOrder,
		}),
	})

	local icon = ResolveIcon(options.Icon)
	local used = Theme.SwitchWidth + Theme.RowIconGap
	if icon then
		toggle.Icon = Create("ImageLabel", {
			Name = "Icon",
			BackgroundTransparency = 1,
			Size = UDim2.fromOffset(Theme.RowIcon, Theme.RowIcon),
			LayoutOrder = 1,
			ScaleType = Enum.ScaleType.Fit,
			Image = icon.Image,
			ImageRectOffset = icon.ImageRectOffset or Vector2.zero,
			ImageRectSize = icon.ImageRectSize or Vector2.zero,
			ImageColor3 = Paint.Text,
			ZIndex = 6,
			Parent = toggle.Button,
		})
		used += Theme.RowIcon + Theme.RowIconGap
	end

	toggle.Title = Create("TextLabel", {
		Name = "Title",
		BackgroundTransparency = 1,
		Size = UDim2.new(1, -used, 1, 0),
		FontFace = Theme.TabFont,
		Text = options.Title or "Toggle",
		TextColor3 = Paint.Text,
		TextSize = Theme.RowTextSize,
		TextTruncate = Enum.TextTruncate.AtEnd,
		TextXAlignment = Enum.TextXAlignment.Left,
		LayoutOrder = 2,
		ZIndex = 6,
		Parent = toggle.Button,
	})

	toggle.Switch = Create("Frame", {
		Name = "Switch",
		BackgroundTransparency = 1,
		Size = UDim2.fromOffset(Theme.SwitchWidth, Theme.SwitchHeight),
		LayoutOrder = 3,
		ZIndex = 6,
		Parent = toggle.Button,
	}, {
		Create("UICorner", { CornerRadius = UDim.new(1, 0) }),
	})
	toggle.Stroke = Create("UIStroke", {
		Color = Paint.Highlight,
		Thickness = 1,
		Parent = toggle.Switch,
	})

	toggle.Fill = Create("Frame", {
		Name = "Fill",
		BackgroundColor3 = Paint.Highlight,
		BorderSizePixel = 0,
		ZIndex = 7,
		Parent = toggle.Switch,
	}, {
		Create("UICorner", { CornerRadius = UDim.new(1, 0) }),
	})
	Accent(toggle.Fill, true)

	local knob = Theme.SwitchHeight - Theme.SwitchInset * 2
	toggle.Knob = Create("Frame", {
		Name = "Knob",
		BorderSizePixel = 0,
		Size = UDim2.fromOffset(knob, knob),
		ZIndex = 8,
		Parent = toggle.Switch,
	}, {
		Create("UICorner", { CornerRadius = UDim.new(1, 0) }),
	})

	window:_Connect(toggle.Button.MouseEnter, function()
		toggle.Hovered = true
		toggle:_Paint(0.15)
	end)
	window:_OnLeave(toggle.Button, function()
		toggle.Hovered = false
		toggle:_Paint(0.2)
	end)
	window:_Connect(toggle.Button.MouseButton1Click, function()
		toggle:Set(not toggle.Value)
	end)
	window:_Block(toggle.Button)

	toggle:_Paint(0)
	if options.Mirror then
		table.insert(self.Items, toggle)
	else
		self:_Register(toggle, icon)
		window:_Mirror(toggle)
	end
	return toggle
end

function Toggle:_Paint(time)
	local on = self.Value
	local alpha = on and Theme.RowActive or self.Hovered and Theme.RowHover or Theme.RowIdle
	local knobX = on and Theme.SwitchWidth - Theme.SwitchHeight + Theme.SwitchInset or Theme.SwitchInset
	Tween(self.Title, time, { TextTransparency = alpha + Theme.RowTitleDim })
	if self.Icon then
		Tween(self.Icon, time, { ImageTransparency = alpha })
	end
	Tween(self.Stroke, time, { Transparency = on and 1 or Theme.SwitchStroke })
	Tween(self.Fill, time, {
		BackgroundTransparency = on and Theme.FillActive or 1,
		Size = UDim2.fromOffset(on and Theme.SwitchWidth or Theme.SwitchHeight, Theme.SwitchHeight),
	})
	Tween(self.Knob, time, {
		BackgroundColor3 = on and Theme.KnobOn or Theme.KnobOff,
		BackgroundTransparency = on and 0 or Theme.KnobIdle,
		Position = UDim2.fromOffset(knobX, Theme.SwitchInset),
	})
	if self.Painted ~= on and self.Painted ~= nil and Theme.Liquid > 0 then
		local size = Theme.SwitchHeight - Theme.SwitchInset * 2
		self.Knob.Size = UDim2.fromOffset(size * 1.55, size * 0.86)
		Tween(self.Knob, time * 1.6, { Size = UDim2.fromOffset(size, size) }, Enum.EasingStyle.Elastic)
	end
	self.Painted = on
end

function Toggle:Set(value)
	value = value == true
	if value == self.Value then
		return
	end
	self.Value = value
	self:_Paint(Theme.FillTime)
	self.Section.Window:_Mirror(self)
	self.Section.Window.Library:_RefreshInfo()
	if typeof(self.Callback) == "function" then
		task.spawn(self.Callback, value)
	end
end

function Window:_Mirror(toggle)
	local dashboard = self.Dashboard
	if not dashboard or toggle.Section == dashboard.Active then
		return
	end
	local mirror = dashboard.Mirrored[toggle]
	if not mirror then
		if not toggle.Value then
			return
		end
		mirror = dashboard.Active:CreateToggle({
			Title = Language:Source(toggle.Title),
			Default = true,
			Mirror = true,
			Callback = function(value)
				toggle:Set(value)
			end,
		})
		dashboard.Mirrored[toggle] = mirror
	end
	mirror:Set(toggle.Value)
	if toggle.Value then
		mirror.Button.Visible = true
	else

		task.delay(Theme.FillTime, function()
			mirror.Button.Visible = toggle.Value
			dashboard:_Count()
		end)
	end
	dashboard:_Count()
end

local function DashLabel(parent, props)
	props.BackgroundTransparency = 1
	props.FontFace = props.FontFace or Theme.TabFont
	props.TextColor3 = Paint.Text
	props.TextTruncate = Enum.TextTruncate.AtEnd
	props.TextXAlignment = props.TextXAlignment or Enum.TextXAlignment.Left
	props.ZIndex = 6
	props.Parent = parent
	return Create("TextLabel", props)
end

local function DashCard(parent, name, position, size)
	return Create("Frame", {
		Name = name,
		BackgroundColor3 = Paint.Highlight,
		BackgroundTransparency = Paint.SectionTransparency,
		BorderSizePixel = 0,
		Position = position,
		Size = size,
		ZIndex = 4,
		Parent = parent,
	}, {
		Create("UICorner", { CornerRadius = Paint.SectionCorner }),
	})
end

local function Clock(seconds)
	seconds = math.floor(seconds)
	local hours, minutes = seconds // 3600, seconds // 60 % 60
	return hours > 0 and ("%d:%02d:%02d"):format(hours, minutes, seconds % 60) or ("%d:%02d"):format(minutes, seconds % 60)
end

function Window:_BuildLanguageSwitch(parent, width, position)
	local count, pad = #Language.List, 3
	local track = Create("Frame", {
		Name = "Language",
		AnchorPoint = Vector2.new(1, 0),
		BackgroundColor3 = Paint.Background,
		BackgroundTransparency = 0.45,
		BorderSizePixel = 0,
		Position = position,
		Size = UDim2.fromOffset(width, Theme.DashSwitch.Y),
		ZIndex = 5,
		Parent = parent,
	}, {
		Create("UICorner", { CornerRadius = UDim.new(1, 0) }),
	})
	local part = (width - pad * 2) / count
	local plate = Create("Frame", {
		Name = "Selected",
		BackgroundColor3 = Paint.Highlight,
		BorderSizePixel = 0,
		Size = UDim2.new(0, part, 1, -pad * 2),
		ZIndex = 6,
		Parent = track,
	}, {
		Create("UICorner", { CornerRadius = UDim.new(1, 0) }),
	})
	Accent(plate, true)
	local labels = {}
	local function paint(time)
		for i, name in Language.List do
			local on = name == Language.Current
			Tween(labels[i], time, { TextTransparency = on and 0 or Theme.DashLabelDim })
			if on then
				Tween(plate, time, { Position = UDim2.fromOffset(pad + (i - 1) * part, pad) })
			end
		end
	end
	for i, name in Language.List do
		local button = Create("TextButton", {
			Name = name,
			AutoButtonColor = false,
			BackgroundTransparency = 1,
			Position = UDim2.fromOffset(pad + (i - 1) * part, 0),
			Size = UDim2.new(0, part, 1, 0),
			Text = "",
			ZIndex = 8,
			Parent = track,
		})
		labels[i] = Create("TextLabel", {
			Literal = true,
			BackgroundTransparency = 1,
			FontFace = Theme.TitleFont,
			Size = UDim2.fromScale(1, 1),
			Text = Language.Codes[name],
			TextColor3 = Paint.KnobOn,
			TextSize = Theme.DashLabelSize,
			ZIndex = 7,
			Parent = button,
		})
		self:_Connect(button.MouseButton1Click, function()
			Language:Set(name)
		end)
		self:_Block(button)
	end
	self:_Connect(Language.Changed.Event, function()
		paint(Theme.FillTime)
	end)
	paint(0)
end

function Window:_BuildDashboard()
	local tab = self:CreateTab({ Title = "Dashboard", Icon = "home" })
	local player, gap = Players.LocalPlayer, Theme.SectionGap
	tab.Mirrored = {}
	tab:_BuildColumns()
	local body = tab.Columns.Left.Parent
	for _, column in tab.Columns do
		column.Position += UDim2.fromOffset(0, Theme.DashHero + Theme.DashTile + gap * 2)
	end

	local hero = DashCard(body, "Hero", UDim2.new(), UDim2.new(1, 0, 0, Theme.DashHero))
	Create("Frame", {
		Name = "Glow",
		BackgroundColor3 = Paint.AccentB,
		BorderSizePixel = 0,
		Size = UDim2.fromScale(1, 1),
		ZIndex = 4,
		Parent = hero,
	}, {
		Create("UICorner", { CornerRadius = Paint.SectionCorner }),
		Create("UIGradient", { Transparency = NumberSequence.new(0.45, 1) }),
	})
	local inset = (Theme.DashHero - Theme.DashAvatar) / 2
	Create("ImageLabel", {
		Name = "Avatar",
		BackgroundColor3 = Paint.Panel,
		Image = ("rbxthumb://type=AvatarHeadShot&id=%d&w=150&h=150"):format(player.UserId),
		Position = UDim2.fromOffset(inset, inset),
		Size = UDim2.fromOffset(Theme.DashAvatar, Theme.DashAvatar),
		ZIndex = 5,
		Parent = hero,
	}, {
		Create("UICorner", { CornerRadius = UDim.new(1, 0) }),
		Create("UIStroke", { Color = Paint.AccentA, Thickness = 2 }),
	})
	local left = inset * 2 + Theme.DashAvatar
	local hour = os.date("*t").hour
	local side = Theme.DashSwitch.X
	DashLabel(hero, {
		Text = hour >= 5 and hour < 12 and "Good morning" or hour >= 12 and hour < 18 and "Good afternoon" or "Good evening",
		Position = UDim2.fromOffset(left, 10),
		Size = UDim2.new(1, -left - side - inset * 2, 0, 14),
		TextSize = Theme.DashLabelSize,
		TextTransparency = 0.25,
	})
	DashLabel(hero, {
		Literal = true,
		Text = player.DisplayName,
		FontFace = Theme.TitleFont,
		Position = UDim2.fromOffset(left, 24),
		Size = UDim2.new(1, -left - side - inset * 2, 0, 19),
		TextSize = 16,
	})
	local place = DashLabel(hero, {
		Literal = true,
		Text = "@" .. player.Name,
		Position = UDim2.fromOffset(left, 44),
		Size = UDim2.new(1, -left - side - inset * 2, 0, 14),
		TextSize = Theme.DashLabelSize,
		TextTransparency = Theme.DashLabelDim,
	})
	task.spawn(function()
		local ok, info = pcall(function()
			return game:GetService("MarketplaceService"):GetProductInfo(game.PlaceId)
		end)
		if ok and info and info.Name then
			place.Text = info.Name
		end
	end)
	local key, rebind, refresh
	if UserInputService.KeyboardEnabled then
		key = DashLabel(hero, {
			Literal = true,
			Text = "",
			AnchorPoint = Vector2.new(1, 0),
			Position = UDim2.new(1, -inset, 0, 43),
			Size = UDim2.fromOffset(side, 14),
			TextSize = Theme.DashLabelSize,
			TextTransparency = 0.25,
			TextXAlignment = Enum.TextXAlignment.Center,
		})
		local gradient = Accent(key, false)
		rebind = Create("TextButton", {
			Name = "Rebind",
			AnchorPoint = key.AnchorPoint,
			AutoButtonColor = false,
			BackgroundTransparency = 1,
			Position = key.Position - UDim2.fromOffset(0, 4),
			Size = key.Size + UDim2.fromOffset(0, 8),
			Text = "",
			ZIndex = 7,
			Parent = hero,
		})
		local function listen(state)
			self.Binding = state and rebind or self.Binding ~= rebind and self.Binding or nil
			gradient.Enabled = state
			refresh()
		end
		self:_Block(rebind)
		self:_Connect(rebind.MouseEnter, function()
			gradient.Enabled = true
		end)
		self:_OnLeave(rebind, function()
			gradient.Enabled = self.Binding == rebind
		end)
		self:_Connect(rebind.MouseButton1Click, function()
			listen(self.Binding ~= rebind)
		end)
		self:_Connect(UserInputService.InputBegan, function(input)
			if self.Binding ~= rebind then
				return
			end
			if IsPointer(input) and not Contains(rebind, input.Position) then
				listen(false)
			elseif input.UserInputType == Enum.UserInputType.Keyboard then
				if input.KeyCode ~= Enum.KeyCode.Escape then
					self.Library:SetToggleKey(input.KeyCode)
				end
				task.defer(listen, false)
			end
		end)
	end
	self:_BuildLanguageSwitch(hero, side, UDim2.new(1, -inset, 0, 13))

	local tiles = {}
	for i, name in { "FPS", "Ping", "Players", "Session" } do
		local tile = DashCard(body, name, UDim2.new((i - 1) / 4, (i - 1) * gap / 4, 0, Theme.DashHero + gap), UDim2.new(0.25, -gap * 3 / 4, 0, Theme.DashTile))
		tiles[name] = DashLabel(tile, { Literal = true, Text = "-", FontFace = Theme.TitleFont, Position = UDim2.fromOffset(10, 9), Size = UDim2.new(1, -14, 0, 18), TextSize = Theme.DashValueSize })
		DashLabel(tile, { Literal = name == "FPS" or nil, Text = name, Position = UDim2.fromOffset(10, 29), Size = UDim2.new(1, -14, 0, 14), TextSize = Theme.DashLabelSize, TextTransparency = Theme.DashLabelDim })
	end

	tab.Active = tab:CreateSection({ Title = "Active Functions", Icon = "stats", Side = "Left" })
	local empty = DashLabel(tab.Active.Frame, { Text = "Nothing is on yet.", LayoutOrder = 1, Size = UDim2.new(1, 0, 0, Theme.RowHeight), TextSize = 13, TextTransparency = Theme.DashLabelDim })
	function tab:_Count()
		local count = 0
		for _, mirror in self.Mirrored do
			count += mirror.Button.Visible and 1 or 0
		end
		empty.Visible = count == 0
	end

	local chart = Create("Frame", {
		Name = "Chart",
		BackgroundTransparency = 1,
		LayoutOrder = 1,
		Size = UDim2.new(1, 0, 0, Theme.DashChart),
		ZIndex = 5,
		Parent = tab:CreateSection({ Title = "FPS", Icon = "speed", Side = "Right" }).Frame,
	})
	local bars, history, count = {}, {}, Theme.DashBars
	for i = 1, count do
		history[i] = 0
		bars[i] = Create("Frame", {
			AnchorPoint = Vector2.new(0, 1),
			BackgroundColor3 = Paint.AccentA,
			BackgroundTransparency = 0.75 * (1 - i / count),
			BorderSizePixel = 0,
			Position = UDim2.fromScale((i - 1) / count, 1),
			Size = UDim2.new(1 / count, -2, 0, 2),
			ZIndex = 6,
			Parent = chart,
		}, {
			Create("UICorner", { CornerRadius = UDim.new(0, 2) }),
		})
	end

	local started, elapsed, frames = os.clock(), 0, 0
	function refresh()
		local ok, ping = pcall(function()
			return game:GetService("Stats").Network.ServerStatsItem["Data Ping"]:GetValue()
		end)
		tiles.Ping.Text = ok and ("%d ms"):format(math.round(ping)) or "-"
		tiles.Players.Text = #Players:GetPlayers() .. "/" .. Players.MaxPlayers
		tiles.Session.Text = Clock(os.clock() - started)
		if key then
			local name = self.Library.ToggleKey and Language:Translate(KeyBind.Name(self.Library.ToggleKey)) or "-"
			key.Text = self.Binding == rebind and Theme.KeyListening or name
		end
	end
	refresh()
	self:_Connect(Language.Changed.Event, refresh)
	self:_Connect(self.Library.KeyChanged.Event, refresh)
	self:_Connect(RunService.RenderStepped, function(delta)
		elapsed += delta
		frames += 1
		if elapsed < 1 then
			return
		end
		local rate = math.round(frames / elapsed)
		elapsed, frames = 0, 0
		refresh()
		tiles.FPS.Text = tostring(rate)
		table.remove(history, 1)
		table.insert(history, rate)
		local peak = math.max(60, table.unpack(history))
		for i, bar in bars do
			Tween(bar, 0.35, { Size = UDim2.new(1 / count, -2, history[i] / peak, 2 - history[i] / peak * 2) })
		end
	end)
	self.Dashboard = tab
end

function Section:CreateButton(options)
	options = options or {}

	local window = self.Window
	local button = setmetatable({}, Button)
	button.Section = self
	button.Hovered = false
	button.Callback = options.Callback

	button.Button = Create("TextButton", {
		Name = options.Title or "Button",
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, Theme.RowHeight),
		LayoutOrder = #self.Items + 1,
		Text = "",
		AutoButtonColor = false,
		ZIndex = 5,
		Parent = self.Frame,
	})

	local icon = ResolveIcon(options.Icon)
	local textX = 0
	if icon then
		button.Icon = Create("ImageLabel", {
			Name = "Icon",
			BackgroundTransparency = 1,
			Position = UDim2.fromOffset(0, (Theme.RowHeight - Theme.RowIcon) / 2),
			Size = UDim2.fromOffset(Theme.RowIcon, Theme.RowIcon),
			ScaleType = Enum.ScaleType.Fit,
			Image = icon.Image,
			ImageRectOffset = icon.ImageRectOffset or Vector2.zero,
			ImageRectSize = icon.ImageRectSize or Vector2.zero,
			ImageColor3 = Paint.Text,
			ZIndex = 6,
			Parent = button.Button,
		})
		textX = Theme.RowIcon + Theme.RowIconGap
	end

	button.Title = Create("TextLabel", {
		Name = "Title",
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(textX, 0),
		Size = UDim2.new(1, -textX - Theme.ButtonArrow - Theme.RowIconGap, 1, 0),
		FontFace = Theme.TabFont,
		Text = options.Title or "Button",
		TextColor3 = Paint.Text,
		TextSize = Theme.RowTextSize,
		TextTruncate = Enum.TextTruncate.AtEnd,
		TextXAlignment = Enum.TextXAlignment.Left,
		ZIndex = 6,
		Parent = button.Button,
	})

	button.Rest = UDim2.new(1, -Theme.ButtonArrow, 0, (Theme.RowHeight - Theme.ButtonArrow) / 2)
	button.Arrow = Create("ImageLabel", {
		Name = "Arrow",
		BackgroundTransparency = 1,
		Position = button.Rest,
		Size = UDim2.fromOffset(Theme.ButtonArrow, Theme.ButtonArrow),
		ImageContent = PathIcon("Next", Theme.ButtonArrow) or Content.none,
		ImageColor3 = Paint.Text,
		ZIndex = 6,
		Parent = button.Button,
	})
	button.Color = Create("ImageLabel", {
		Name = "Color",
		BackgroundTransparency = 1,
		Size = UDim2.fromScale(1, 1),
		ImageContent = button.Arrow.ImageContent,
		ImageColor3 = Paint.Text,
		ImageTransparency = 1,
		ZIndex = 7,
		Parent = button.Arrow,
	})
	Accent(button.Color, true)

	window:_Connect(button.Button.MouseEnter, function()
		button.Hovered = true
		button:_Paint(0.15)
	end)
	window:_OnLeave(button.Button, function()
		button.Hovered = false
		button:_Paint(0.2)
	end)
	window:_Connect(button.Button.MouseButton1Click, function()
		button:Fire()
	end)
	window:_Block(button.Button)

	button:_Paint(0)
	self:_Register(button, icon)
	return button
end

function Button:_Paint(time)
	local alpha = self.Hovered and Theme.RowHover or Theme.RowIdle
	Tween(self.Title, time, { TextTransparency = alpha + Theme.RowTitleDim })
	Tween(self.Arrow, time, { ImageTransparency = alpha })
	if self.Icon then
		Tween(self.Icon, time, { ImageTransparency = alpha })
	end
end

function Button:Fire()
	self.Title.TextTransparency = Theme.RowActive
	if self.Icon then
		self.Icon.ImageTransparency = Theme.RowActive
	end
	self:_Paint(Theme.ButtonFlash)

	self.Color.ImageTransparency = 0
	Tween(self.Color, Theme.ButtonFlash, { ImageTransparency = 1 }, Enum.EasingStyle.Sine)
	self.Arrow.Position = self.Rest - UDim2.fromOffset(Theme.ButtonPush, 0)
	Tween(self.Arrow, Theme.ButtonFlash, { Position = self.Rest })

	if typeof(self.Callback) == "function" then
		task.spawn(self.Callback)
	end
end

function Section:CreateInput(options)
	options = options or {}

	local window = self.Window
	local input = setmetatable({}, Input)
	input.Section = self
	input.Value = tostring(options.Default or "")
	input.Hovered = false
	input.Focused = false
	input.Callback = options.Callback

	input.Button = Create("TextButton", {
		Name = options.Title or "Input",
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, Theme.RowHeight),
		LayoutOrder = #self.Items + 1,
		Text = "",
		AutoButtonColor = false,
		ZIndex = 5,
		Parent = self.Frame,
	})

	local icon = ResolveIcon(options.Icon)
	local textX = 0
	if icon then
		input.Icon = Create("ImageLabel", {
			Name = "Icon",
			BackgroundTransparency = 1,
			Position = UDim2.fromOffset(0, (Theme.RowHeight - Theme.RowIcon) / 2),
			Size = UDim2.fromOffset(Theme.RowIcon, Theme.RowIcon),
			ScaleType = Enum.ScaleType.Fit,
			Image = icon.Image,
			ImageRectOffset = icon.ImageRectOffset or Vector2.zero,
			ImageRectSize = icon.ImageRectSize or Vector2.zero,
			ImageColor3 = Paint.Text,
			ZIndex = 6,
			Parent = input.Button,
		})
		textX = Theme.RowIcon + Theme.RowIconGap
	end
	input.TextX = textX

	input.Title = Create("TextLabel", {
		Name = "Title",
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(textX, 0),
		FontFace = Theme.TabFont,
		Text = options.Title or "Input",
		TextColor3 = Paint.Text,
		TextSize = Theme.RowTextSize,
		TextTruncate = Enum.TextTruncate.AtEnd,
		TextXAlignment = Enum.TextXAlignment.Left,
		ZIndex = 6,
		Parent = input.Button,
	})

	input.Field = Create("Frame", {
		Name = "Field",
		BackgroundTransparency = 1,
		ClipsDescendants = true,
		ZIndex = 6,
		Parent = input.Button,
	})

	input.Box = Create("TextBox", {
		Name = "Box",
		BackgroundTransparency = 1,
		Size = UDim2.new(1, -1, 1, 0),
		ClearTextOnFocus = false,
		FontFace = Theme.TabFont,
		PlaceholderText = options.Placeholder or Theme.InputPlaceholder,
		PlaceholderColor3 = Paint.Muted,
		Text = input.Value,
		TextColor3 = Paint.Text,
		TextSize = Theme.InputTextSize,
		TextXAlignment = Enum.TextXAlignment.Right,
		ZIndex = 7,
		Parent = input.Field,
	})
	input.BoxGradient = Accent(input.Box, false)

	window:_Connect(input.Button:GetPropertyChangedSignal("AbsoluteSize"), function()
		input:_Fit()
	end)
	window:_Connect(input.Button.MouseEnter, function()
		input.Hovered = true
		input:_Paint(0.15)
	end)
	window:_OnLeave(input.Button, function()
		input.Hovered = false
		input:_Paint(0.2)
	end)
	window:_Connect(input.Button.MouseButton1Click, function()
		input.Box:CaptureFocus()
	end)
	window:_Connect(input.Box:GetPropertyChangedSignal("TextBounds"), function()
		input:_Align()
	end)
	window:_Connect(input.Box.Focused, function()
		input.Focused = true
		input:_Align()
		input:_Paint(0.2)
	end)
	window:_Connect(input.Box.FocusLost, function()
		input.Focused = false
		input:_Align()
		input:_Paint(0.25)
		input:Set(input.Box.Text)
	end)
	window:_Block(input.Button)
	window:_Block(input.Box)

	input:_Fit()
	input:_Paint(0)
	self:_Register(input, icon)
	return input
end

function Input:_Fit()
	local space = self.Button.AbsoluteSize.X / self.Section.Window:_Unit() - self.TextX
	local width = math.floor(math.clamp(space * Theme.InputScale, 0, Theme.InputWidth))
	self.Field.Position = UDim2.new(1, -width, 0, 0)
	self.Field.Size = UDim2.new(0, width, 1, 0)
	self.Title.Size = UDim2.new(1, -self.TextX - width - Theme.RowIconGap, 1, 0)
	self:_Align()
end

function Input:_Align()
	local box = self.Box
	local overflow = not self.Focused and box.Text ~= "" and box.TextBounds.X > box.AbsoluteSize.X
	box.TextXAlignment = overflow and Enum.TextXAlignment.Left or Enum.TextXAlignment.Right
end

function Input:_Paint(time)
	local alpha = (self.Focused or self.Hovered) and Theme.RowHover or Theme.RowIdle
	self.BoxGradient.Enabled = self.Focused
	Tween(self.Title, time, { TextTransparency = alpha + Theme.RowTitleDim })
	Tween(self.Box, time, { TextTransparency = self.Focused and Theme.RowActive or Theme.InputTextIdle })
	if self.Icon then
		Tween(self.Icon, time, { ImageTransparency = alpha })
	end
end

function Input:Set(value)
	value = tostring(value or "")
	if self.Box.Text ~= value then
		self.Box.Text = value
	end
	if value == self.Value then
		return
	end
	self.Value = value
	if typeof(self.Callback) == "function" then
		task.spawn(self.Callback, value)
	end
end

function Section:CreateProgressBar(options)
	options = options or {}
	local max = options.Max or 100
	assert(typeof(max) == "number" and max > 0, "Expected a positive progress max")

	local progress = setmetatable({}, Progress)
	progress.Section = self
	progress.Max = max
	progress.Value = 0

	progress.Button = Create("Frame", {
		Name = options.Title or "Progress",
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, Theme.ProgressHeight),
		LayoutOrder = #self.Items + 1,
		ZIndex = 5,
		Parent = self.Frame,
	})

	local icon = ResolveIcon(options.Icon)
	local textX = 0
	if icon then
		progress.Icon = Create("ImageLabel", {
			Name = "Icon",
			BackgroundTransparency = 1,
			Position = UDim2.fromOffset(0, (Theme.ProgressHeight - Theme.RowIcon) / 2),
			Size = UDim2.fromOffset(Theme.RowIcon, Theme.RowIcon),
			ScaleType = Enum.ScaleType.Fit,
			Image = icon.Image,
			ImageRectOffset = icon.ImageRectOffset or Vector2.zero,
			ImageRectSize = icon.ImageRectSize or Vector2.zero,
			ImageColor3 = Paint.Text,
			ZIndex = 6,
			Parent = progress.Button,
		})
		textX = Theme.RowIcon + Theme.RowIconGap
	end
	progress.TextX = textX

	progress.Title = Create("TextLabel", {
		Name = "Title",
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(textX, 0),
		FontFace = Theme.TabFont,
		Text = options.Title or "Progress",
		TextColor3 = Paint.Text,
		TextSize = Theme.RowTextSize,
		TextTruncate = Enum.TextTruncate.AtEnd,
		TextXAlignment = Enum.TextXAlignment.Left,
		ZIndex = 6,
		Parent = progress.Button,
	})

	progress.Label = Create("TextLabel", {
		Name = "Value",
		BackgroundTransparency = 1,
		FontFace = Theme.TabFont,
		Text = "",
		TextColor3 = Paint.Text,
		TextTransparency = Paint.DropdownValueTransparency,
		TextSize = Theme.DropdownValueSize,
		TextXAlignment = Enum.TextXAlignment.Left,
		ZIndex = 6,
		Parent = progress.Button,
	})

	progress.Track = Create("Frame", {
		Name = "Track",
		BackgroundColor3 = Paint.Highlight,
		BackgroundTransparency = Paint.ProgressTrack,
		BorderSizePixel = 0,
		Position = UDim2.fromOffset(textX, Theme.ProgressBarTop),
		Size = UDim2.new(1, -textX, 0, Theme.ProgressBarHeight),
		ZIndex = 6,
		Parent = progress.Button,
	}, {
		Create("UICorner", { CornerRadius = UDim.new(1, 0) }),
	})

	progress.Fill = Create("Frame", {
		Name = "Fill",
		BackgroundColor3 = Paint.Highlight,
		BackgroundTransparency = Paint.FillActive,
		BorderSizePixel = 0,
		Size = UDim2.fromScale(0, 1),
		ZIndex = 7,
		Parent = progress.Track,
	}, {
		Create("UICorner", { CornerRadius = UDim.new(1, 0) }),
	})
	Accent(progress.Fill, true)

	self.Window:_Connect(progress.Label:GetPropertyChangedSignal("TextBounds"), function()
		progress:_Fit()
	end)

	progress:Set(options.Default or 0)
	progress:_Paint(0)
	self:_Register(progress, icon)
	return progress
end

function Progress:_Fit()
	local width = math.ceil(self.Label.TextBounds.X / self.Section.Window:_Unit()) + 1
	self.Label.Position = UDim2.new(1, -width, 0, 0)
	self.Label.Size = UDim2.fromOffset(width, Theme.ProgressTextHeight)
	self.Title.Size = UDim2.new(1, -self.TextX - width - Theme.DropdownValueGap, 0, Theme.ProgressTextHeight)
end

function Progress:_Paint(time)
	Tween(self.Title, time, { TextTransparency = Theme.RowIdle + Theme.RowTitleDim })
	if self.Icon then
		Tween(self.Icon, time, { ImageTransparency = Theme.RowIdle })
	end
end

function Progress:Set(value)
	assert(typeof(value) == "number" and value == value, "Expected a progress number")
	self.Value = math.clamp(value, 0, self.Max)
	local alpha = self.Value / self.Max
	self.Label.Text = math.floor(alpha * 100 + 0.5) .. "%"
	self:_Fit()
	Tween(self.Fill, Theme.ProgressTime, { Size = UDim2.fromScale(alpha, 1) })
end

function Section:CreateComment(options)
	options = options or {}
	local comment = setmetatable({}, Comment)
	comment.Section = self

	comment.Button = Create("Frame", {
		Name = options.Title or "Comment",
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, Theme.RowIcon + Theme.CommentPadding * 2),
		LayoutOrder = #self.Items + 1,
		ZIndex = 5,
		Parent = self.Frame,
	}, {
		Create("UIPadding", {
			PaddingTop = UDim.new(0, Theme.CommentPadding),
			PaddingBottom = UDim.new(0, Theme.CommentPadding),
		}),
	})

	local icon = ResolveIcon(options.Icon)
	local textX = 0
	if icon then
		comment.Icon = Create("ImageLabel", {
			Name = "Icon",
			BackgroundTransparency = 1,
			Size = UDim2.fromOffset(Theme.RowIcon, Theme.RowIcon),
			ScaleType = Enum.ScaleType.Fit,
			Image = icon.Image,
			ImageRectOffset = icon.ImageRectOffset or Vector2.zero,
			ImageRectSize = icon.ImageRectSize or Vector2.zero,
			ImageColor3 = Paint.Text,
			ZIndex = 6,
			Parent = comment.Button,
		})
		textX = Theme.RowIcon + Theme.RowIconGap
	end

	comment.Title = Create("TextLabel", {
		Name = "Title",
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(textX, 0),
		Size = UDim2.new(1, -textX, 0, Theme.RowIcon),
		FontFace = Theme.TabFont,
		Text = options.Title or "Comment",
		TextColor3 = Paint.Text,
		TextSize = Theme.RowTextSize,
		TextTruncate = Enum.TextTruncate.AtEnd,
		TextXAlignment = Enum.TextXAlignment.Left,
		ZIndex = 6,
		Parent = comment.Button,
	})

	comment.Description = Create("TextLabel", {
		Name = "Description",
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(textX, Theme.RowIcon + Theme.CommentGap),
		Size = UDim2.new(1, -textX, 0, 0),
		FontFace = Theme.TabFont,
		Text = options.Description or "",
		TextColor3 = Paint.Text,
		TextSize = Theme.CommentTextSize,
		TextTransparency = Theme.CommentDim,
		TextWrapped = true,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextYAlignment = Enum.TextYAlignment.Top,
		Visible = (options.Description or "") ~= "",
		ZIndex = 6,
		Parent = comment.Button,
	})

	self.Window:_Connect(comment.Description:GetPropertyChangedSignal("AbsoluteSize"), function()
		comment:_Fit()
	end)
	self.Window:_Connect(Language.Changed.Event, function()
		comment.Width = nil
		comment:_Fit()
	end)
	comment:_Fit()
	comment:_Paint(0)
	self:_Register(comment, icon)
	return comment
end

function Comment:_Fit()
	local label = self.Description
	local scale = self.Section.Window.Scale.Scale
	local width = math.floor(label.AbsoluteSize.X / math.max(scale, 0.01) + 0.1)
	if not label.Visible or scale < self.Section.Window.Library.Fit * 0.5 or width < 1 or width == self.Width then
		return
	end
	self.Width = width
	local params = Instance.new("GetTextBoundsParams")
	params.Text = label.Text
	params.Font = label.FontFace
	params.Size = label.TextSize
	params.Width = width
	task.spawn(function()
		local ok, bounds = pcall(TextService.GetTextBoundsAsync, TextService, params)
		if not ok or self.Width ~= width then
			return
		end
		local height = math.ceil(bounds.Y)
		label.Size = UDim2.new(label.Size.X.Scale, label.Size.X.Offset, 0, height)
		self.Button.Size = UDim2.new(1, 0, 0, Theme.RowIcon + Theme.CommentGap + height + Theme.CommentPadding * 2)
	end)
end

function Comment:_Paint(time)
	Tween(self.Title, time, { TextTransparency = Theme.RowTitleDim })
	if self.Icon then
		Tween(self.Icon, time, { ImageTransparency = Theme.RowHover })
	end
end

function Section:CreateUpdateLog(options)
	options = table.clone(options or {})
	options.Title = options.Title or "Update Log"

	local log = setmetatable({}, UpdateLog)
	local icon = self:_CreateViewRow(log, options, 0)
	log.List = Create("Frame", {
		Name = "Changes",
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(0, Theme.RowHeight),
		Size = UDim2.new(1, 0, 1, -Theme.RowHeight),
		ZIndex = 6,
		Parent = log.Button,
	})
	self.Window:_Connect(log.List:GetPropertyChangedSignal("AbsoluteSize"), function()
		log:_Fit()
	end)
	self.Window:_Connect(Language.Changed.Event, function()
		log.Width = nil
		log:_Fit()
	end)
	log:Set(options.Changes or {})
	log:_Paint(0)
	self:_Register(log, icon)
	return log
end

UpdateLog._Paint = Comment._Paint
UpdateLog.Marks = {
	["+"] = { Icon = "Added", Color = Paint.AccentA },
	["-"] = { Icon = "Removed", Color = Paint.Text },
	["^"] = { Icon = "Improved", Color = Paint.AccentB },
}

function UpdateLog:Set(changes)
	assert(typeof(changes) == "table", "Expected a list of changes")
	for _, change in changes do
		assert(typeof(change) == "string", "Expected each change to be a string")
	end
	self.List:ClearAllChildren()
	self.Lines = {}
	for i, change in changes do
		local symbol, text = change:match("^%s*([%+%-%^])%s*(.+)$")
		local mark = self.Marks[symbol]
		local textX = mark and Theme.LogMark or 0
		local line = { Title = not mark }
		if mark then
			line.Mark = Create("ImageLabel", {
				Name = "Mark",
				BackgroundTransparency = 1,
				Size = UDim2.fromOffset(Theme.LogMarkSize, Theme.LogMarkSize),
				ImageContent = PathIcon(mark.Icon, Theme.LogMarkSize) or Content.none,
				ImageColor3 = mark.Color,
				ZIndex = 6,
				Parent = self.List,
			})
		end
		line.Label = Create("TextLabel", {
			Name = mark and "Change" or "Title",
			BackgroundTransparency = 1,
			Size = UDim2.new(1, -textX, 0, 0),
			FontFace = mark and Theme.TabFont or Theme.TitleFont,
			Text = text or change,
			TextColor3 = Paint.Text,
			TextSize = mark and Theme.LogTextSize or Theme.LogTitleSize,
			TextTransparency = mark and Theme.CommentDim or 0,
			TextWrapped = true,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextYAlignment = Enum.TextYAlignment.Top,
			ZIndex = 6,
			Parent = self.List,
		})
		line.X = textX
		self.Lines[i] = line
	end
	self.Width = nil
	self:_Fit()
end

function UpdateLog:_Fit()
	local window, lines = self.Section.Window, self.Lines
	local scale = window.Scale.Scale
	local width = math.floor(self.List.AbsoluteSize.X / math.max(scale, 0.01) + 0.1)
	if scale < window.Library.Fit * 0.5 or width <= Theme.LogMark or width == self.Width then
		return
	end
	self.Width = width
	task.spawn(function()
		local heights = {}
		for i, line in lines do
			local params = Instance.new("GetTextBoundsParams")
			params.Text = line.Label.Text
			params.Font = line.Label.FontFace
			params.Size = line.Label.TextSize
			params.Width = width - line.X
			local ok, bounds = pcall(TextService.GetTextBoundsAsync, TextService, params)
			if self.Width ~= width or self.Lines ~= lines then
				return
			end
			heights[i] = ok and math.ceil(bounds.Y) or line.Label.TextSize
		end
		local y = 0
		for i, line in lines do
			if i > 1 then
				y += line.Title and Theme.LogTitleGap or Theme.LogGap
			end
			line.Label.Position = UDim2.fromOffset(line.X, y)
			line.Label.Size = UDim2.new(1, -line.X, 0, heights[i])
			if line.Mark then
				line.Mark.Position = UDim2.fromOffset(0, y + math.round((Theme.LogLine - Theme.LogMarkSize) / 2))
			end
			y += heights[i]
		end
		self.Button.Size = UDim2.new(1, 0, 0, Theme.RowHeight + y + Theme.CommentPadding)
	end)
end

function Section:CreateSlider(options)
	options = options or {}
	local min, max, step = options.Min or 0, options.Max or 100, options.Step or 1
	assert(typeof(min) == "number" and typeof(max) == "number" and max > min, "Expected slider Max above Min")
	assert(typeof(step) == "number" and step > 0, "Expected a positive slider Step")

	local window = self.Window
	local slider = setmetatable({}, Slider)
	slider.Section = self
	slider.Min = min
	slider.Max = max
	slider.Step = step
	slider.Decimals = math.max(Decimals(min), Decimals(max), Decimals(step))
	slider.Suffix = options.Suffix or ""
	slider.Hovered = false
	slider.Dragging = false
	slider.Focused = false

	slider.Button = Create("TextButton", {
		Name = options.Title or "Slider",
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, Theme.ProgressHeight),
		LayoutOrder = #self.Items + 1,
		Text = "",
		AutoButtonColor = false,
		ZIndex = 5,
		Parent = self.Frame,
	})

	local icon = ResolveIcon(options.Icon)
	local textX = 0
	if icon then
		slider.Icon = Create("ImageLabel", {
			Name = "Icon",
			BackgroundTransparency = 1,
			Position = UDim2.fromOffset(0, (Theme.ProgressHeight - Theme.RowIcon) / 2),
			Size = UDim2.fromOffset(Theme.RowIcon, Theme.RowIcon),
			ScaleType = Enum.ScaleType.Fit,
			Image = icon.Image,
			ImageRectOffset = icon.ImageRectOffset or Vector2.zero,
			ImageRectSize = icon.ImageRectSize or Vector2.zero,
			ImageColor3 = Paint.Text,
			ZIndex = 6,
			Parent = slider.Button,
		})
		textX = Theme.RowIcon + Theme.RowIconGap
	end
	slider.TextX = textX

	slider.Title = Create("TextLabel", {
		Name = "Title",
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(textX, 0),
		FontFace = Theme.TabFont,
		Text = options.Title or "Slider",
		TextColor3 = Paint.Text,
		TextSize = Theme.RowTextSize,
		TextTruncate = Enum.TextTruncate.AtEnd,
		TextXAlignment = Enum.TextXAlignment.Left,
		ZIndex = 6,
		Parent = slider.Button,
	})

	slider.Label = Create("TextBox", {
		Name = "Value",
		BackgroundTransparency = 1,
		ClearTextOnFocus = false,
		ClipsDescendants = true,
		FontFace = Theme.TabFont,
		Text = "",
		TextColor3 = Paint.Text,
		TextSize = Theme.DropdownValueSize,
		TextXAlignment = Enum.TextXAlignment.Right,
		ZIndex = 9,
		Parent = slider.Button,
	})
	slider.LabelGradient = Accent(slider.Label, false)

	slider.Track = Create("Frame", {
		Name = "Track",
		BackgroundColor3 = Paint.Highlight,
		BackgroundTransparency = Paint.ProgressTrack,
		BorderSizePixel = 0,
		Position = UDim2.fromOffset(textX, Theme.ProgressBarTop),
		Size = UDim2.new(1, -textX, 0, Theme.ProgressBarHeight),
		ZIndex = 6,
		Parent = slider.Button,
	}, {
		Create("UICorner", { CornerRadius = UDim.new(1, 0) }),
	})

	slider.Fill = Create("Frame", {
		Name = "Fill",
		BackgroundColor3 = Paint.Highlight,
		BackgroundTransparency = Paint.FillActive,
		BorderSizePixel = 0,
		ZIndex = 7,
		Parent = slider.Track,
	}, {
		Create("UICorner", { CornerRadius = UDim.new(1, 0) }),
	})
	Accent(slider.Fill, true)

	slider.Knob = Create("Frame", {
		Name = "Knob",
		AnchorPoint = Vector2.new(0.5, 0.5),
		BackgroundColor3 = Paint.KnobSlider,
		BorderSizePixel = 0,
		Size = UDim2.fromOffset(Theme.SliderKnob, Theme.SliderKnob),
		ZIndex = 8,
		Parent = slider.Track,
	}, {
		Create("UICorner", { CornerRadius = UDim.new(1, 0) }),
	})

	window:_Connect(slider.Label:GetPropertyChangedSignal("TextBounds"), function()
		slider:_Fit()
	end)
	window:_Connect(slider.Label.Focused, function()
		slider.Focused = true
		slider.Label.Text = slider:_Format()
		slider:_Paint(0.2)
	end)
	window:_Connect(slider.Label.FocusLost, function()
		slider.Focused = false
		local number = tonumber((slider.Label.Text:gsub(",", "."):match("^%s*([%+%-]?%d*%.?%d+)")))
		if number then
			slider:Set(number)
		end
		slider:_Write()
		slider:_Paint(0.25)
	end)
	window:_Connect(slider.Button.MouseEnter, function()
		slider.Hovered = true
		slider:_Paint(0.15)
	end)
	window:_OnLeave(slider.Button, function()
		slider.Hovered = false
		slider:_Paint(0.2)
	end)
	window:_Connect(slider.Button.InputBegan, function(input)
		if IsPointer(input) and not slider.Dragging and not Contains(slider.Label, input.Position) then
			slider:_Grab(input)
		end
	end)
	window:_Connect(UserInputService.InputChanged, function(input)
		if not slider.Dragging or not IsMove(input) then
			return
		end
		if slider.Pointer.UserInputType == Enum.UserInputType.Touch then
			if input ~= slider.Pointer then
				return
			end
		elseif input.UserInputType ~= Enum.UserInputType.MouseMovement then
			return
		end
		slider:_Drag(input.Position.X)
	end)
	window:_Connect(UserInputService.InputEnded, function(input)
		if slider.Dragging and (input == slider.Pointer or input.UserInputType == slider.Pointer.UserInputType and input.UserInputType == Enum.UserInputType.MouseButton1) then
			slider:_Release()
		end
	end)
	window:_Connect(UserInputService.WindowFocusReleased, function()
		slider:_Release()
	end)
	window:_Block(slider.Button)
	window:_Block(slider.Label)

	slider:Set(options.Default or min, 0)
	slider.Callback = options.Callback
	slider:_Paint(0)
	self:_Register(slider, icon)
	return slider
end

function Slider:_Fit()
	local unit = self.Section.Window:_Unit()
	local limit = math.max(Theme.SliderValueWidth, math.floor((self.Button.AbsoluteSize.X / unit - self.TextX) / 2))
	local width = math.clamp(math.ceil(self.Label.TextBounds.X / unit) + 2, Theme.SliderValueWidth, limit)
	self.Label.Position = UDim2.new(1, -width, 0, 0)
	self.Label.Size = UDim2.fromOffset(width, Theme.ProgressTextHeight)
	self.Title.Size = UDim2.new(1, -self.TextX - width - Theme.DropdownValueGap, 0, Theme.ProgressTextHeight)
end

function Slider:_Format()
	return ("%%.%df"):format(self.Decimals):format(self.Value)
end

function Slider:_Write()
	if not self.Focused then
		self.Label.Text = self:_Format() .. Language:Translate(self.Suffix)
		self:_Fit()
	end
end

function Slider:_Grab(input)
	self.Dragging = true
	self.Pointer = input
	self.Section.Tab.Container.ScrollingEnabled = false
	self:_Paint(0.15)
	self:_Drag(input.Position.X)
end

function Slider:_Release()
	if not self.Dragging then
		return
	end
	self.Dragging = false
	self.Pointer = nil
	self.Section.Tab.Container.ScrollingEnabled = true
	self:_Paint(0.2)
end

function Slider:_Drag(x)
	local knob = Theme.SliderKnob * self.Section.Window:_Unit()
	local space = self.Track.AbsoluteSize.X - knob
	if space <= 0 then
		return
	end
	local alpha = math.clamp((x - self.Track.AbsolutePosition.X - knob / 2) / space, 0, 1)
	self:Set(self.Min + alpha * (self.Max - self.Min), Theme.SliderDragTime)
end

function Slider:_Paint(time)
	local active = self.Hovered or self.Dragging or self.Focused
	self.LabelGradient.Enabled = self.Focused
	local alpha = active and Theme.RowHover or Theme.RowIdle
	local knob = self.Dragging and Theme.SliderKnobActive or Theme.SliderKnob
	Tween(self.Title, time, { TextTransparency = alpha + Theme.RowTitleDim })
	Tween(self.Label, time, { TextTransparency = self.Focused and Theme.RowActive or Theme.DropdownValueTransparency })
	Tween(self.Knob, time, {
		BackgroundTransparency = active and 0 or Theme.SliderKnobIdle,
		Size = UDim2.fromOffset(knob, knob),
	})
	if self.Icon then
		Tween(self.Icon, time, { ImageTransparency = alpha })
	end
end

function Slider:Set(value, time)
	assert(typeof(value) == "number" and value == value, "Expected a slider number")
	value = math.clamp(value, self.Min, self.Max)
	if value < self.Max then
		value = self.Min + math.floor((value - self.Min) / self.Step + 0.5) * self.Step
		value = math.min(value, self.Max)
	end
	value = tonumber(("%%.%df"):format(self.Decimals):format(value)) + 0
	if value == self.Value then
		return
	end

	self.Value = value
	self:_Write()

	local alpha = (value - self.Min) / (self.Max - self.Min)
	local inset = (0.5 - alpha) * Theme.SliderKnob
	time = time or Theme.SliderTime
	Tween(self.Fill, time, { Size = UDim2.new(alpha, inset, 1, 0) })
	Tween(self.Knob, time, { Position = UDim2.new(alpha, inset, 0.5, 0) })
	if typeof(self.Callback) == "function" then
		task.spawn(self.Callback, value)
	end
end

function Section:CreateDropdown(options)
	options = options or {}
	assert(typeof(options.Options) == "table", "Expected dropdown options")

	local window = self.Window
	local dropdown = setmetatable({}, Dropdown)
	dropdown.Section = self
	dropdown.Window = window
	dropdown.Options = table.clone(options.Options)
	dropdown.OptionIcons = {}
	for index, option in dropdown.Options do
		if typeof(option) == "table" then
			dropdown.Options[index] = option.Name
			dropdown.OptionIcons[option.Name] = ResolveIcon(option.Icon)
		end
	end
	dropdown.Multi = options.Multi == true
	dropdown.Literal = options.Translate == false
	dropdown.Searchable = options.Search == true or options.Search == nil and #dropdown.Options > Theme.OptionMax
	local top = dropdown.Searchable and Theme.OptionHeight + Theme.OptionsPadding or 0
	dropdown.Selected = {}
	dropdown.Rows = {}
	dropdown.Opened = false
	dropdown.Hovered = false

	dropdown.Button = Create("TextButton", {
		Name = options.Title or "Dropdown",
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, Theme.RowHeight),
		LayoutOrder = #self.Items + 1,
		Text = "",
		AutoButtonColor = false,
		ZIndex = 5,
		Parent = self.Frame,
	})

	local icon = ResolveIcon(options.Icon)
	local textX = 0
	if icon then
		dropdown.Icon = Create("ImageLabel", {
			Name = "Icon",
			BackgroundTransparency = 1,
			Position = UDim2.fromOffset(0, (Theme.RowHeight - Theme.RowIcon) / 2),
			Size = UDim2.fromOffset(Theme.RowIcon, Theme.RowIcon),
			ScaleType = Enum.ScaleType.Fit,
			Image = icon.Image,
			ImageRectOffset = icon.ImageRectOffset or Vector2.zero,
			ImageRectSize = icon.ImageRectSize or Vector2.zero,
			ImageColor3 = Paint.Text,
			ZIndex = 6,
			Parent = dropdown.Button,
		})
		textX = Theme.RowIcon + Theme.RowIconGap
	end

	dropdown.Labels = Create("Frame", {
		Name = "Labels",
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(textX, 0),
		Size = UDim2.new(1, -textX - Theme.DropdownArrow - 4, 1, 0),
		ZIndex = 6,
		Parent = dropdown.Button,
	})

	dropdown.Title = Create("TextLabel", {
		Name = "Title",
		BackgroundTransparency = 1,
		Size = UDim2.fromScale(1, 1),
		FontFace = Theme.TabFont,
		Text = options.Title or "Dropdown",
		TextColor3 = Paint.Text,
		TextSize = Theme.RowTextSize,
		TextTruncate = Enum.TextTruncate.AtEnd,
		TextXAlignment = Enum.TextXAlignment.Left,
		ZIndex = 6,
		Parent = dropdown.Labels,
	})

	dropdown.Label = Create("TextLabel", {
		Name = "Value",
		BackgroundTransparency = 1,
		Size = UDim2.fromScale(1, 1),
		FontFace = Theme.TabFont,
		Text = "",
		TextColor3 = Paint.Text,
		TextTransparency = Paint.DropdownValueTransparency,
		TextSize = Theme.DropdownValueSize,
		TextTruncate = Enum.TextTruncate.AtEnd,
		TextXAlignment = Enum.TextXAlignment.Left,
		ZIndex = 6,
		Parent = dropdown.Labels,
	})
	dropdown.ValueIcon = Create("ImageLabel", {
		Name = "ValueIcon",
		AnchorPoint = Vector2.new(0, 0.5),
		BackgroundTransparency = 1,
		ImageColor3 = Paint.Text,
		ImageTransparency = Paint.DropdownValueTransparency,
		Position = UDim2.fromScale(0, 0.5),
		ScaleType = Enum.ScaleType.Fit,
		Size = UDim2.fromOffset(Theme.OptionIcon, Theme.OptionIcon),
		Visible = false,
		ZIndex = 6,
		Parent = dropdown.Labels,
	})

	dropdown.Arrow = Create("ImageLabel", {
		Name = "Arrow",
		BackgroundTransparency = 1,
		Position = UDim2.new(1, -Theme.DropdownArrow, 0, (Theme.RowHeight - Theme.DropdownArrow) / 2),
		Size = UDim2.fromOffset(Theme.DropdownArrow, Theme.DropdownArrow),
		ImageContent = PathIcon("Arrow", Theme.DropdownArrow) or Content.none,
		ImageColor3 = Paint.Text,
		ZIndex = 6,
		Parent = dropdown.Button,
	})

	dropdown.Popup = Create("Frame", {
		Name = "Options",
		Active = true,
		BackgroundColor3 = Paint.Dropdown,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Size = UDim2.fromOffset(Theme.OptionsWidth, top + math.min(#dropdown.Options, Theme.OptionMax) * Theme.OptionHeight + Theme.OptionsPadding * 2),
		Visible = false,
		ZIndex = 50,
		Parent = window.Frame,
	}, {
		Create("UICorner", { CornerRadius = Paint.OptionsCorner }),
		Create("UIShadow", {
			Color = Paint.Shadow,
			Transparency = 1,
			BlurRadius = UDim.new(0, Theme.OptionsShadowBlur),
		}),
	})

	dropdown.List = Create("ScrollingFrame", {
		Name = "List",
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Position = UDim2.fromOffset(Theme.OptionsPadding, Theme.OptionsPadding + top),
		Size = UDim2.new(1, -Theme.OptionsPadding * 2, 1, -Theme.OptionsPadding * 2 - top),
		CanvasSize = UDim2.fromOffset(0, #dropdown.Options * Theme.OptionHeight),
		ScrollBarThickness = 0,
		ScrollingDirection = Enum.ScrollingDirection.Y,
		ZIndex = 51,
		Parent = dropdown.Popup,
	})

	for i, option in dropdown.Options do
		dropdown:_CreateRow(option, i)
	end
	if dropdown.Searchable then
		dropdown:_BuildSearch()
	end

	window:_Connect(dropdown.Button:GetPropertyChangedSignal("AbsolutePosition"), function()
		dropdown:_Place()
		dropdown:_FitLabels()
	end)
	window:_Connect(dropdown.Labels:GetPropertyChangedSignal("AbsoluteSize"), function()
		dropdown:_FitLabels()
	end)
	window:_Connect(Language.Changed.Event, function()
		dropdown:_FitLabels()
	end)
	window:_Connect(UserInputService.InputBegan, function(input)
		if dropdown.Opened and IsPointer(input) and not Contains(dropdown.Popup, input.Position) and not Contains(dropdown.Button, input.Position) then
			dropdown:SetOpen(false)
		end
	end)
	window:_Connect(dropdown.Button.MouseEnter, function()
		dropdown.Hovered = true
		dropdown:_Paint(0.15)
	end)
	window:_OnLeave(dropdown.Button, function()
		dropdown.Hovered = false
		dropdown:_Paint(0.2)
	end)
	window:_Connect(dropdown.Button.MouseButton1Click, function()
		dropdown:SetOpen(not dropdown.Opened)
	end)
	window:_Block(dropdown.Button)
	window:_Block(dropdown.Popup)

	if options.Default ~= nil then
		dropdown:Set(options.Default)
	end
	dropdown.Callback = options.Callback
	dropdown:_Refresh(0)
	dropdown:_Paint(0)
	self:_Register(dropdown, icon)
	return dropdown
end

function Dropdown:_CreateRow(option, index)
	local window = self.Window
	local row = { Option = option, Hovered = false }

	row.Button = Create("TextButton", {
		Name = tostring(option),
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(0, (index - 1) * Theme.OptionHeight),
		Size = UDim2.new(1, 0, 0, Theme.OptionHeight),
		Text = "",
		AutoButtonColor = false,
		ZIndex = 52,
		Parent = self.List,
	})

	local icon = self.OptionIcons and self.OptionIcons[option]
	local textX = Theme.OptionTextX + (icon and Theme.OptionIcon + 6 or 0)
	if icon then
		row.Icon = Create("ImageLabel", {
			Name = "Icon",
			AnchorPoint = Vector2.new(0, 0.5),
			BackgroundTransparency = 1,
			Image = icon.Image,
			ImageRectOffset = icon.ImageRectOffset or Vector2.zero,
			ImageRectSize = icon.ImageRectSize or Vector2.zero,
			ImageColor3 = Paint.Text,
			ImageTransparency = 1,
			Position = UDim2.new(0, Theme.OptionTextX, 0.5, 0),
			ScaleType = Enum.ScaleType.Fit,
			Size = UDim2.fromOffset(Theme.OptionIcon, Theme.OptionIcon),
			ZIndex = 52,
			Parent = row.Button,
		})
	end

	row.Title = Create("TextLabel", {
		Name = "Title",
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(textX, 0),
		Size = UDim2.new(1, -textX - Theme.OptionTextX * 2 - Theme.OptionCheck, 1, 0),
		FontFace = Theme.TabFont,
		Text = tostring(option),
		Literal = self.Literal,
		TextColor3 = Paint.Text,
		TextTransparency = 1,
		TextSize = Theme.OptionTextSize,
		TextTruncate = Enum.TextTruncate.AtEnd,
		TextXAlignment = Enum.TextXAlignment.Left,
		ZIndex = 52,
		Parent = row.Button,
	})

	row.Check = Create("ImageLabel", {
		Name = "Check",
		BackgroundTransparency = 1,
		Position = UDim2.new(1, -Theme.OptionCheck - Theme.OptionTextX, 0, (Theme.OptionHeight - Theme.OptionCheck) / 2),
		Size = UDim2.fromOffset(Theme.OptionCheck, Theme.OptionCheck),
		ImageContent = PathIcon("Check", Theme.OptionCheck) or Content.none,
		ImageColor3 = Paint.Text,
		ImageTransparency = 1,
		ZIndex = 52,
		Parent = row.Button,
	})
	Accent(row.Check, true)

	window:_Connect(row.Button.MouseEnter, function()
		row.Hovered = true
		self:_PaintRow(row, 0.15)
	end)
	window:_OnLeave(row.Button, function()
		row.Hovered = false
		self:_PaintRow(row, 0.2)
	end)
	window:_Connect(row.Button.MouseButton1Click, function()
		if self.Opened then
			self:_Pick(option)
		end
	end)

	self.Rows[index] = row
end

function Dropdown:_PaintRow(row, time)
	local selected = self.Selected[row.Option] == true
	local alpha = selected and Theme.RowActive or row.Hovered and Theme.OptionHover or Theme.OptionIdle
	Tween(row.Title, time, { TextTransparency = self.Opened and alpha or 1 })
	if row.Icon then
		Tween(row.Icon, time, { ImageTransparency = self.Opened and alpha or 1 })
	end
	Tween(row.Check, time, { ImageTransparency = self.Opened and selected and Theme.RowActive or 1 })
end

function Dropdown:_Paint(time)
	local alpha = (self.Opened or self.Hovered) and Theme.RowHover or Theme.RowIdle
	Tween(self.Title, time, { TextTransparency = alpha + Theme.RowTitleDim })
	Tween(self.Arrow, time, { ImageTransparency = alpha })
	if self.Icon then
		Tween(self.Icon, time, { ImageTransparency = alpha })
	end
end

function Dropdown:_Refresh(time)
	local names = {}
	for _, row in self.Rows do
		if self.Selected[row.Option] then
			table.insert(names, tostring(row.Option))
		end
		self:_PaintRow(row, time)
	end
	Language:Write(self.Label, #names > 1 and Theme.DropdownMany:format(#names) or names[1] or Theme.DropdownEmpty, self.Literal and #names == 1)
	if self.ValueIcon then
		local icon = #names == 1 and self.OptionIcons[names[1]]
		self.ValueIcon.Visible = icon and true or false
		if icon then
			self.ValueIcon.Image = icon.Image
			self.ValueIcon.ImageRectOffset = icon.ImageRectOffset or Vector2.zero
			self.ValueIcon.ImageRectSize = icon.ImageRectSize or Vector2.zero
		end
	end
	self:_FitLabels()
end

function Dropdown:_FitLabels()
	local labels, title, label = self.Labels, self.Title, self.Label
	local unit = self.Section.Window:_Unit()
	local space = labels.AbsoluteSize.X / unit
	if space <= 0 then
		return
	end

	title.Size = UDim2.new(0, 4096, 1, 0)
	label.Size = UDim2.new(0, 4096, 1, 0)
	local icon = self.ValueIcon and self.ValueIcon.Visible and Theme.OptionIcon + 5 or 0
	local limit = math.max(space * Theme.DropdownValueScale, space - title.TextBounds.X / unit - Theme.DropdownValueGap) - icon
	local width = math.floor(math.min(math.ceil(label.TextBounds.X / unit) + 1, limit))
	local origin = labels.AbsolutePosition.X
	local x = (math.floor(origin + (space - width) * unit) - origin) / unit
	label.Position = UDim2.fromOffset(x, 0)
	label.Size = UDim2.new(0, width, 1, 0)
	if icon > 0 then
		self.ValueIcon.Position = UDim2.new(0, x - icon, 0.5, 0)
	end
	title.Size = UDim2.new(0, math.max(0, x - icon - Theme.DropdownValueGap), 1, 0)
end

function Dropdown:Get()
	local values = {}
	for _, option in self.Options do
		if self.Selected[option] then
			table.insert(values, option)
		end
	end
	if self.Multi then
		return values
	end
	return values[1]
end

function Dropdown:_Pick(option)
	if not self.Multi then
		self:Set(option)
		self:SetOpen(false)
		return
	end
	local values = self:Get()
	local index = table.find(values, option)
	if index then
		table.remove(values, index)
	else
		table.insert(values, option)
	end
	self:Set(values)
end

function Dropdown:Set(value)
	local list = typeof(value) == "table" and value or { value }
	local selected = {}
	for _, option in list do
		if table.find(self.Options, option) then
			selected[option] = true
			if not self.Multi then
				break
			end
		end
	end

	if #list > 0 and next(selected) == nil then
		return
	end

	local changed = false
	for _, option in self.Options do
		if selected[option] ~= self.Selected[option] then
			changed = true
			break
		end
	end
	if not changed then
		return
	end

	self.Selected = selected
	self:_Refresh(0.2)
	if typeof(self.Callback) == "function" then
		task.spawn(self.Callback, self:Get())
	end
end

function Dropdown:_Place()
	if not self.Opened then
		return
	end
	local button = self.Button
	local container = self.Section.Tab.Container
	local middle = button.AbsolutePosition.Y + button.AbsoluteSize.Y / 2 - container.AbsolutePosition.Y
	if middle < 0 or middle > container.AbsoluteWindowSize.Y then
		self:SetOpen(false)
		return
	end

	local origin = self.Window:_Origin()
	local bounds = self.Window.Library:Bounds()
	local frame = self.Window.Frame.AbsolutePosition - origin
	local corner = button.AbsolutePosition - origin
	local unit = self.Window:_Unit()
	local width, height, gap = self.Popup.Size.X.Offset * unit, self.Popup.Size.Y.Offset * unit, Theme.OptionsGap * unit

	local x = corner.X + button.AbsoluteSize.X + gap
	if x + width > bounds.X then
		x = math.max(0, corner.X - gap - width)
	end
	local y = math.clamp(corner.Y, 0, math.max(0, bounds.Y - height))
	self.Popup.Position = UDim2.fromOffset(math.round((x - frame.X) / unit), math.round((y - frame.Y) / unit))
end

function Dropdown:SetOpen(state)
	state = state == true and #self.Options > 0
	if state == self.Opened then
		return
	end
	local window = self.Window
	if state then
		if window.Minimized or window.Closing then
			return
		end
		window:_CloseDropdown()
		window.OpenDropdown = self
	elseif window.OpenDropdown == self then
		window.OpenDropdown = nil
	end
	self.Opened = state

	local popup = self.Popup
	if state then
		popup.Visible = true
		popup.AnchorPoint = Vector2.new(0.05, 0)
		self:_Place()
	end

	self:_Paint(Theme.DropdownTime)
	self:_Refresh(Theme.DropdownTime)
	Tween(self.Arrow, Theme.DropdownTime, { Rotation = state and 180 or 0 })
	Tween(popup.UIShadow, Theme.DropdownTime, { Transparency = state and Theme.DropdownShadowTransparency or 1 })
	Tween(popup, Theme.DropdownTime, {
		AnchorPoint = Vector2.new(state and 0 or 0.05, 0),
		BackgroundTransparency = state and Theme.OptionsTransparency or 1,
	}).Completed:Connect(function()
		if not self.Opened then
			popup.Visible = false
			if self.SearchBox then
				self.SearchBox.Text = ""
			end
			self.List.CanvasPosition = Vector2.zero
			window.Blockers[popup] = nil
		end
	end)
end

function Dropdown:_BuildSearch()
	local field = Create("Frame", {
		Name = "Search",
		BackgroundColor3 = Paint.Highlight,
		BackgroundTransparency = Theme.SearchFocus,
		BorderSizePixel = 0,
		Position = UDim2.fromOffset(Theme.OptionsPadding, Theme.OptionsPadding),
		Size = UDim2.new(1, -Theme.OptionsPadding * 2, 0, Theme.OptionHeight),
		ZIndex = 52,
		Parent = self.Popup,
	}, {
		Create("UICorner", { CornerRadius = UDim.new(0, 6) }),
	})
	Create("ImageLabel", {
		Name = "Icon",
		AnchorPoint = Vector2.new(0, 0.5),
		BackgroundTransparency = 1,
		ImageColor3 = Paint.Text,
		ImageContent = PathIcon("Search", 12) or Content.none,
		ImageTransparency = 0.4,
		Position = UDim2.new(0, Theme.OptionTextX, 0.5, 0),
		Size = UDim2.fromOffset(12, 12),
		ZIndex = 53,
		Parent = field,
	})
	self.SearchBox = Create("TextBox", {
		Name = "Box",
		BackgroundTransparency = 1,
		ClearTextOnFocus = false,
		ClipsDescendants = true,
		FontFace = Theme.TabFont,
		PlaceholderColor3 = Paint.Muted,
		PlaceholderText = Theme.SearchPlaceholder,
		Position = UDim2.fromOffset(Theme.OptionTextX * 2 + 12, 0),
		Size = UDim2.new(1, -Theme.OptionTextX * 3 - 12, 1, 0),
		Text = "",
		TextColor3 = Paint.Text,
		TextSize = Theme.OptionTextSize,
		TextXAlignment = Enum.TextXAlignment.Left,
		ZIndex = 53,
		Parent = field,
	})
	self.Empty = Create("TextLabel", {
		Name = "Empty",
		BackgroundTransparency = 1,
		FontFace = Theme.TabFont,
		Size = UDim2.new(1, 0, 0, Theme.OptionHeight),
		Text = Theme.SuggestionEmpty,
		TextColor3 = Paint.Muted,
		TextSize = Theme.OptionTextSize,
		Visible = false,
		ZIndex = 52,
		Parent = self.List,
	})
	self.Window:_Connect(self.SearchBox:GetPropertyChangedSignal("Text"), function()
		self:_Filter(self.SearchBox.Text)
	end)
	self.Window:_Block(self.SearchBox)
end

function Dropdown:_Filter(text)
	local query = Language.Fold(text):match("^%s*(.-)%s*$")
	local shown = 0
	for _, row in self.Rows do
		local match = query == "" or Language:Locate(tostring(row.Option), query) ~= nil
		row.Button.Visible = match
		if match then
			row.Button.Position = UDim2.fromOffset(0, shown * Theme.OptionHeight)
			shown += 1
		end
	end
	self.Empty.Visible = shown == 0
	self.List.CanvasSize = UDim2.fromOffset(0, math.max(shown, 1) * Theme.OptionHeight)
	self.List.CanvasPosition = Vector2.zero
end

function Window:_CloseDropdown()
	if self.OpenDropdown then
		self.OpenDropdown:SetOpen(false)
	end
end

function Orbit.new(window, container, parent, height, fill)
	local orbit = setmetatable({}, Orbit)
	orbit.Window = window
	orbit.Container = container
	orbit.Tangent = math.tan(math.rad(Theme.CharacterFov / 2))
	orbit.Center = Vector3.new(0, (BodyTop + BodyBottom) / 2, 0)
	orbit.Distance = (BodyTop - BodyBottom) / 2 / (fill * orbit.Tangent) + BodyFront
	orbit.Now = { Yaw = 0, Pitch = 0, Zoom = 1, PanX = 0, PanY = 0 }
	orbit.Goal = table.clone(orbit.Now)
	orbit.Hovered = false

	orbit.Frame = Create("ViewportFrame", {
		Name = "Character",
		BackgroundTransparency = 1,
		Ambient = Theme.CharacterLight,
		LightColor = Color3.new(1, 1, 1),
		ImageTransparency = 1,
		Position = UDim2.fromOffset(0, Theme.RowHeight),
		Size = UDim2.new(1, 0, 0, height),
		ZIndex = 6,
		Parent = parent,
	})
	orbit.Camera = Create("Camera", { FieldOfView = Theme.CharacterFov, Parent = orbit.Frame })
	orbit.Frame.CurrentCamera = orbit.Camera
	orbit.Area = Create("TextButton", {
		Name = "Area",
		BackgroundTransparency = 1,
		Size = UDim2.fromScale(1, 1),
		Text = "",
		AutoButtonColor = false,
		ZIndex = 10,
		Parent = orbit.Frame,
	})

	window:_Connect(orbit.Area.MouseEnter, function()
		orbit.Hovered = true
		orbit:_Hold()
	end)
	window:_OnLeave(orbit.Area, function()
		orbit.Hovered = false
		orbit:_Hold()
		if orbit.Hover then
			orbit.Hover(nil)
		end
	end)
	window:_Connect(orbit.Area.InputBegan, function(input)
		orbit:_Grab(input)
	end)
	window:_Connect(orbit.Area.InputChanged, function(input)
		if input.UserInputType == Enum.UserInputType.MouseWheel then
			orbit:_Zoom(orbit.Goal.Zoom * Theme.OrbitZoomStep ^ input.Position.Z)
		elseif input.UserInputType == Enum.UserInputType.MouseMovement and orbit.Hover and not orbit.Pointer then
			orbit.Hover(input.Position)
		end
	end)
	window:_Connect(orbit.Area.TouchPinch, function(_, scale, _, state)
		if state == Enum.UserInputState.Begin then
			orbit.PinchZoom = orbit.Goal.Zoom
			orbit.Moved = true
		elseif state == Enum.UserInputState.Change and orbit.PinchZoom then
			orbit:_Zoom(orbit.PinchZoom * scale)
		else
			orbit.PinchZoom = nil
		end
	end)
	window:_Connect(UserInputService.InputChanged, function(input)
		orbit:_Drag(input)
	end)
	window:_Connect(UserInputService.InputEnded, function(input)
		orbit:_Release(input)
	end)
	window:_Connect(UserInputService.WindowFocusReleased, function()
		orbit.Pointer = nil
		orbit:_Hold()
	end)

	orbit:_Apply()
	return orbit
end

function Orbit:_Hold()
	self.Container.ScrollingEnabled = not self.Hovered and not self.Pointer
end

function Orbit:_Grab(input)
	if self.Pointer or not IsPointer(input) and input.UserInputType ~= Enum.UserInputType.MouseButton2 then
		return
	end
	self.Pointer = input
	self.Panning = input.UserInputType == Enum.UserInputType.MouseButton2
	self.Start = input.Position
	self.Last = input.Position
	self.Moved = false
	self:_Hold()
end

function Orbit:_Drag(input)
	local pointer = self.Pointer
	if not pointer or self.PinchZoom or not IsMove(input) then
		return
	end
	if pointer.UserInputType == Enum.UserInputType.Touch and input ~= pointer then
		return
	end
	if not self.Moved and (input.Position - self.Start).Magnitude < Theme.OrbitClick then
		return
	end

	local delta = input.Position - self.Last
	self.Last = input.Position
	self.Moved = true
	local goal = self.Goal
	if self.Panning then
		local scale = self.Distance / goal.Zoom * self.Tangent * 2 / math.max(1, self.Frame.AbsoluteSize.Y)
		goal.PanX = math.clamp(goal.PanX - delta.X * scale, -Theme.OrbitPan, Theme.OrbitPan)
		goal.PanY = math.clamp(goal.PanY + delta.Y * scale, -Theme.OrbitPan, Theme.OrbitPan)
	else
		goal.Yaw -= delta.X * Theme.OrbitSpeed
		goal.Pitch = math.clamp(goal.Pitch + delta.Y * Theme.OrbitSpeed, -Theme.OrbitPitch, Theme.OrbitPitch)
	end
	self:_Follow()
end

function Orbit:_Release(input)
	local pointer = self.Pointer
	if not pointer or input ~= pointer and (pointer.UserInputType == Enum.UserInputType.Touch or input.UserInputType ~= pointer.UserInputType) then
		return
	end
	self.Pointer = nil
	if pointer.UserInputType == Enum.UserInputType.Touch then
		self.Hovered = false
	end
	self:_Hold()
	if self.Moved then
		return
	end
	if self.Panning then
		self:Reset()
	elseif self.Clicked then
		self.Clicked(self.Start)
	end
end

function Orbit:_Zoom(zoom)
	self.Goal.Zoom = math.clamp(zoom, Theme.OrbitZoomMin, Theme.OrbitZoomMax)
	self:_Follow()
end

function Orbit:Reset()
	local turn = math.pi * 2
	self.Now.Yaw = (self.Now.Yaw + math.pi) % turn - math.pi
	self.Goal = { Yaw = 0, Pitch = 0, Zoom = 1, PanX = 0, PanY = 0 }
	self:_Follow()
end

function Orbit:_Follow()
	if self.Following then
		return
	end
	self.Following = RunService.RenderStepped:Connect(function(delta)
		local alpha = 1 - math.exp(-delta * Theme.OrbitSmooth)
		local settled = true
		for key, goal in self.Goal do
			local now = self.Now[key]
			if math.abs(goal - now) < 0.001 then
				self.Now[key] = goal
			else
				self.Now[key] = now + (goal - now) * alpha
				settled = false
			end
		end
		if self.Frame:IsDescendantOf(game) then
			self:_Apply()
		else
			settled = true
		end
		if settled then
			self.Following:Disconnect()
			self.Following = nil
		end
	end)
end

function Orbit:_Apply()
	local now = self.Now
	self.CFrame = CFrame.new(self.Center)
		* CFrame.Angles(0, math.pi + now.Yaw, 0)
		* CFrame.Angles(-now.Pitch, 0, 0)
		* CFrame.new(now.PanX, now.PanY, self.Distance / now.Zoom)
	self.Camera.CFrame = self.CFrame
	self.Frame.LightDirection = self.CFrame.LookVector - Vector3.new(0, 0.6, 0)
	if self.Changed then
		self.Changed()
	end
end

function Orbit:Project(point)
	local size = self.Frame.AbsoluteSize
	local at = self.CFrame:PointToObjectSpace(point)
	local scale = size.Y / 2 / (self.Tangent * math.max(0.1, -at.Z))
	return Vector2.new(size.X / 2 + at.X * scale, size.Y / 2 - at.Y * scale)
end

function Orbit:Find(position)
	local size = self.Frame.AbsoluteSize
	local x = position.X - self.Frame.AbsolutePosition.X - size.X / 2
	local y = position.Y - self.Frame.AbsolutePosition.Y - size.Y / 2
	local scale = self.Tangent * 2 / math.max(1, size.Y)
	local direction = self.CFrame:VectorToWorldSpace(Vector3.new(x * scale, -y * scale, -1))
	local found, nearest
	for name, block in self.Blocks or BodyBlocks do
		local distance = RayBlock(self.CFrame.Position, direction, block)
		if distance and (not nearest or distance < nearest) then
			found, nearest = name, distance
		end
	end
	return found
end

function Section:_CreatePicker(button, modes, mode, color, changed)
	local window = self.Window
	local picker = setmetatable({}, Picker)
	picker.Section = self
	picker.Window = window
	picker.Button = button
	picker.Opened = false
	picker.Modes = modes or {}
	picker.Mode = mode
	picker.Color = color
	picker.Hue, picker.Saturation, picker.Brightness = color:ToHSV()
	picker.Changed = changed
	picker.Rows = {}

	local padding = Theme.OptionsPadding
	local top = #picker.Modes * Theme.OptionHeight + (#picker.Modes > 0 and padding or 0)
	picker.Popup = Create("Frame", {
		Name = "Picker",
		Active = true,
		BackgroundColor3 = Paint.Dropdown,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Size = UDim2.fromOffset(Theme.OptionsWidth, padding * 2 + top + Theme.PickerHeight + Theme.PickerGap + Theme.PickerHue + 2),
		Visible = false,
		ZIndex = 50,
		Parent = window.Frame,
	}, {
		Create("UICorner", { CornerRadius = Paint.OptionsCorner }),
		Create("UIShadow", {
			Color = Paint.Shadow,
			Transparency = 1,
			BlurRadius = UDim.new(0, Theme.OptionsShadowBlur),
		}),
	})

	picker.Group = Create("CanvasGroup", {
		Name = "Group",
		BackgroundTransparency = 1,
		GroupTransparency = 1,
		Position = UDim2.fromOffset(padding, padding),
		Size = UDim2.new(1, -padding * 2, 1, -padding * 2),
		ZIndex = 51,
		Parent = picker.Popup,
	})

	for i, name in picker.Modes do
		picker:_CreateRow(name, i)
	end

	picker.Area = Create("TextButton", {
		Name = "Area",
		BorderSizePixel = 0,
		Position = UDim2.fromOffset(0, top),
		Size = UDim2.new(1, 0, 0, Theme.PickerHeight),
		Text = "",
		AutoButtonColor = false,
		ZIndex = 52,
		Parent = picker.Group,
	}, {
		Create("UICorner", { CornerRadius = UDim.new(0, 6) }),
	})
	Create("Frame", {
		Name = "White",
		BackgroundColor3 = Color3.new(1, 1, 1),
		BorderSizePixel = 0,
		Size = UDim2.fromScale(1, 1),
		ZIndex = 53,
		Parent = picker.Area,
	}, {
		Create("UICorner", { CornerRadius = UDim.new(0, 6) }),
		Create("UIGradient", { Transparency = NumberSequence.new(0, 1) }),
	})
	Create("Frame", {
		Name = "Black",
		BackgroundColor3 = Color3.new(0, 0, 0),
		BorderSizePixel = 0,
		Size = UDim2.fromScale(1, 1),
		ZIndex = 54,
		Parent = picker.Area,
	}, {
		Create("UICorner", { CornerRadius = UDim.new(0, 6) }),
		Create("UIGradient", { Rotation = 90, Transparency = NumberSequence.new(1, 0) }),
	})

	local hues = {}
	for i = 0, 6 do
		hues[i + 1] = ColorSequenceKeypoint.new(i / 6, Color3.fromHSV(i / 6, 1, 1))
	end
	picker.HueBar = Create("TextButton", {
		Name = "Hue",
		BackgroundColor3 = Color3.new(1, 1, 1),
		BorderSizePixel = 0,
		Position = UDim2.fromOffset(0, top + Theme.PickerHeight + Theme.PickerGap),
		Size = UDim2.new(1, 0, 0, Theme.PickerHue),
		Text = "",
		AutoButtonColor = false,
		ZIndex = 52,
		Parent = picker.Group,
	}, {
		Create("UICorner", { CornerRadius = UDim.new(1, 0) }),
		Create("UIGradient", { Color = ColorSequence.new(hues) }),
	})

	local function cursor(parent)
		return Create("Frame", {
			Name = "Cursor",
			AnchorPoint = Vector2.new(0.5, 0.5),
			BorderSizePixel = 0,
			Size = UDim2.fromOffset(Theme.PickerCursor, Theme.PickerCursor),
			ZIndex = 55,
			Parent = parent,
		}, {
			Create("UICorner", { CornerRadius = UDim.new(1, 0) }),
			Create("UIStroke", { Color = Color3.new(1, 1, 1), Thickness = 1.5 }),
		})
	end
	picker.AreaCursor = cursor(picker.Area)
	picker.HueCursor = cursor(picker.HueBar)

	BindArea(window, picker.Area, function(x, y)
		picker.Saturation, picker.Brightness = x, 1 - y
		picker:_Pick()
	end)
	BindArea(window, picker.HueBar, function(x)
		picker.Hue = x
		picker:_Pick()
	end)
	window:_Connect(button:GetPropertyChangedSignal("AbsolutePosition"), function()
		picker:_Place()
	end)
	window:_Connect(UserInputService.InputBegan, function(input)
		if picker.Opened and IsPointer(input) and not Contains(picker.Popup, input.Position) and not Contains(button, input.Position) then
			picker:SetOpen(false)
		end
	end)
	window:_Block(picker.Popup)

	picker:_Refresh(0)
	return picker
end

Picker._Place = Dropdown._Place

function Picker:_CreateRow(name, index)
	local window = self.Window
	local row = { Name = name, Hovered = false }

	row.Button = Create("TextButton", {
		Name = name,
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(0, (index - 1) * Theme.OptionHeight),
		Size = UDim2.new(1, 0, 0, Theme.OptionHeight),
		Text = "",
		AutoButtonColor = false,
		ZIndex = 52,
		Parent = self.Group,
	})
	row.Title = Create("TextLabel", {
		Name = "Title",
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(Theme.OptionTextX, 0),
		Size = UDim2.new(1, -Theme.OptionTextX * 3 - Theme.OptionCheck, 1, 0),
		FontFace = Theme.TabFont,
		Text = name,
		TextColor3 = Paint.Text,
		TextSize = Theme.OptionTextSize,
		TextXAlignment = Enum.TextXAlignment.Left,
		ZIndex = 52,
		Parent = row.Button,
	})
	row.Check = Create("ImageLabel", {
		Name = "Check",
		BackgroundTransparency = 1,
		Position = UDim2.new(1, -Theme.OptionCheck - Theme.OptionTextX, 0, (Theme.OptionHeight - Theme.OptionCheck) / 2),
		Size = UDim2.fromOffset(Theme.OptionCheck, Theme.OptionCheck),
		ImageContent = PathIcon("Check", Theme.OptionCheck) or Content.none,
		ImageColor3 = Paint.Text,
		ZIndex = 52,
		Parent = row.Button,
	})
	Accent(row.Check, true)

	window:_Connect(row.Button.MouseEnter, function()
		row.Hovered = true
		self:_Refresh(0.15)
	end)
	window:_OnLeave(row.Button, function()
		row.Hovered = false
		self:_Refresh(0.2)
	end)
	window:_Connect(row.Button.MouseButton1Click, function()
		if self.Opened then
			self.Changed({ Mode = name })
		end
	end)
	self.Rows[index] = row
end

function Picker:_Refresh(time)
	for _, row in self.Rows do
		local selected = row.Name == self.Mode
		Tween(row.Title, time, { TextTransparency = selected and Theme.RowActive or row.Hovered and Theme.OptionHover or Theme.OptionIdle })
		Tween(row.Check, time, { ImageTransparency = selected and Theme.RowActive or 1 })
	end
	local hue = Color3.fromHSV(self.Hue, 1, 1)
	self.Area.BackgroundColor3 = hue
	self.AreaCursor.BackgroundColor3 = self.Color
	self.AreaCursor.Position = UDim2.fromScale(self.Saturation, 1 - self.Brightness)
	self.HueCursor.BackgroundColor3 = hue
	self.HueCursor.Position = UDim2.fromScale(self.Hue, 0.5)
end

function Picker:_Pick()
	self.Color = Color3.fromHSV(self.Hue, self.Saturation, self.Brightness)
	self:_Refresh(0)
	self.Changed({ Color = self.Color })
end

function Picker:Set(mode, color)
	self.Mode = mode
	if color ~= self.Color then
		self.Color = color
		self.Hue, self.Saturation, self.Brightness = color:ToHSV()
	end
	self:_Refresh(0.2)
end

function Picker:SetOpen(state)
	if state == self.Opened then
		return
	end
	local window = self.Window
	if state then
		if window.Minimized or window.Closing then
			return
		end
		window:_CloseDropdown()
		window.OpenDropdown = self
	elseif window.OpenDropdown == self then
		window.OpenDropdown = nil
	end
	self.Opened = state

	local popup = self.Popup
	if state then
		popup.Visible = true
		popup.AnchorPoint = Vector2.new(0.05, 0)
		self:_Place()
	end
	Tween(self.Group, Theme.DropdownTime, { GroupTransparency = state and 0 or 1 })
	Tween(popup.UIShadow, Theme.DropdownTime, { Transparency = state and Theme.DropdownShadowTransparency or 1 })
	Tween(popup, Theme.DropdownTime, {
		AnchorPoint = Vector2.new(state and 0 or 0.05, 0),
		BackgroundTransparency = state and Theme.OptionsTransparency or 1,
	}).Completed:Connect(function()
		if not self.Opened then
			popup.Visible = false
			window.Blockers[popup] = nil
		end
	end)
end

function Section:_CreateValueRow(item, options, name)
	item.Section = self
	item.Hovered = false
	item.Callback = options.Callback
	item.Button = Create("TextButton", {
		Name = options.Title or name,
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, Theme.RowHeight),
		LayoutOrder = #self.Items + 1,
		Text = "",
		AutoButtonColor = false,
		ZIndex = 5,
		Parent = self.Frame,
	})

	local icon = ResolveIcon(options.Icon)
	item.TextX = 0
	if icon then
		item.Icon = Create("ImageLabel", {
			Name = "Icon",
			BackgroundTransparency = 1,
			Position = UDim2.fromOffset(0, (Theme.RowHeight - Theme.RowIcon) / 2),
			Size = UDim2.fromOffset(Theme.RowIcon, Theme.RowIcon),
			ScaleType = Enum.ScaleType.Fit,
			Image = icon.Image,
			ImageRectOffset = icon.ImageRectOffset or Vector2.zero,
			ImageRectSize = icon.ImageRectSize or Vector2.zero,
			ImageColor3 = Paint.Text,
			ZIndex = 6,
			Parent = item.Button,
		})
		item.TextX = Theme.RowIcon + Theme.RowIconGap
	end

	item.Title = Create("TextLabel", {
		Name = "Title",
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(item.TextX, 0),
		FontFace = Theme.TabFont,
		Text = options.Title or name,
		TextColor3 = Paint.Text,
		TextSize = Theme.RowTextSize,
		TextTruncate = Enum.TextTruncate.AtEnd,
		TextXAlignment = Enum.TextXAlignment.Left,
		ZIndex = 6,
		Parent = item.Button,
	})

	local window = self.Window
	window:_Connect(item.Button.MouseEnter, function()
		item.Hovered = true
		item:_Paint(0.15)
	end)
	window:_OnLeave(item.Button, function()
		item.Hovered = false
		item:_Paint(0.2)
	end)
	window:_Block(item.Button)
	return icon
end

function KeyBind.Read(input)
	if input.KeyCode ~= Enum.KeyCode.Unknown then
		return input.KeyCode
	end
	return input.UserInputType.Name:find("^MouseButton") and input.UserInputType or nil
end

function KeyBind.Resolve(key)
	if typeof(key) == "string" then
		for _, kind in { Enum.KeyCode, Enum.UserInputType } do
			for _, item in kind:GetEnumItems() do
				if item.Name == key then
					return KeyBind.Resolve(item)
				end
			end
		end
	end
	if key == nil or key == Enum.KeyCode.Unknown then
		return nil
	end
	assert(typeof(key) == "EnumItem" and (key.EnumType == Enum.KeyCode or key.Name:find("^MouseButton")), "Expected a key or a mouse button")
	return key
end

function KeyBind.Name(key)
	local mouse = key.Name:match("^MouseButton(%d)$")
	if mouse then
		return "MB" .. mouse
	end

	if key.Value > 32 and key.Value < 127 then
		return string.char(key.Value):upper()
	end
	return (key.Name:gsub("(%l)(%u)", "%1 %2"))
end

function Section:CreateKeyBind(options)
	options = options or {}

	local window = self.Window
	local bind = setmetatable({}, KeyBind)
	bind.Value = KeyBind.Resolve(options.Default)
	bind.Hold = options.Hold == true
	bind.Changed = options.Changed
	bind.Held = false
	bind.Listening = false
	local icon = self:_CreateValueRow(bind, options, "KeyBind")

	bind.Key = Create("Frame", {
		Name = "Key",
		AnchorPoint = Vector2.new(1, 0.5),
		BackgroundColor3 = Paint.Highlight,
		BackgroundTransparency = Paint.ProgressTrack,
		BorderSizePixel = 0,
		ClipsDescendants = true,
		Position = UDim2.fromScale(1, 0.5),
		ZIndex = 6,
		Parent = bind.Button,
	}, {
		Create("UICorner", { CornerRadius = UDim.new(0, 6) }),
	})
	bind.Label = Create("TextLabel", {
		Name = "Value",
		BackgroundTransparency = 1,
		Size = UDim2.fromScale(1, 1),
		FontFace = Theme.TabFont,
		Text = "",
		TextColor3 = Paint.Text,
		TextSize = Theme.DropdownValueSize,
		ZIndex = 7,
		Parent = bind.Key,
	})
	bind.Gradient = Accent(bind.Label, false)

	window:_Connect(bind.Label:GetPropertyChangedSignal("TextBounds"), function()
		bind:_Fit()
	end)
	window:_Connect(bind.Button:GetPropertyChangedSignal("AbsoluteSize"), function()
		bind:_Fit()
	end)
	window:_Connect(bind.Button.MouseButton1Click, function()
		bind:_Listen(not bind.Listening)
	end)
	window:_Connect(UserInputService.InputBegan, function(input)
		bind:_Press(input)
	end)
	window:_Connect(UserInputService.InputEnded, function(input)
		if bind.Held and KeyBind.Read(input) == bind.Value then
			bind:_Release()
		end
	end)
	window:_Connect(UserInputService.WindowFocusReleased, function()
		bind:_Listen(false)
		bind:_Release()
	end)
	bind.Button.Destroying:Connect(function()
		bind:_Release()
	end)

	bind:_Write()
	bind:_Fit()
	bind:_Paint(0)
	self:_Register(bind, icon)
	return bind
end

function KeyBind:_Fit()
	local unit = self.Section.Window:_Unit()
	local limit = math.max(Theme.KeyHeight, math.floor((self.Button.AbsoluteSize.X / unit - self.TextX) / 2))
	local width = math.clamp(math.ceil(self.Label.TextBounds.X / unit) + Theme.KeyPadding * 2, Theme.KeyHeight, limit)
	self.Key.Size = UDim2.fromOffset(width, Theme.KeyHeight)
	self.Title.Size = UDim2.new(1, -self.TextX - width - Theme.RowIconGap, 1, 0)
end

function KeyBind:_Write()
	if self.Listening then
		Language:Write(self.Label, Theme.KeyListening, true)
	elseif self.Value then
		Language:Write(self.Label, KeyBind.Name(self.Value), #KeyBind.Name(self.Value) == 1)
	else
		Language:Write(self.Label, Theme.KeyEmpty)
	end
end

function KeyBind:_Paint(time)
	local alpha = (self.Listening or self.Hovered) and Theme.RowHover or Theme.RowIdle
	self.Gradient.Enabled = self.Listening
	Tween(self.Title, time, { TextTransparency = alpha + Theme.RowTitleDim })
	Tween(self.Label, time, { TextTransparency = self.Listening and Theme.RowActive or Theme.InputTextIdle })
	if self.Icon then
		Tween(self.Icon, time, { ImageTransparency = alpha })
	end
end

function KeyBind:_Listen(state)
	if state == self.Listening then
		return
	end
	local window = self.Section.Window
	self.Listening = state
	if state then
		window:_CloseDropdown()
		window.Binding = self
	else

		task.defer(function()
			if window.Binding == self and not self.Listening then
				window.Binding = nil
			end
		end)
	end
	self:_Write()
	self:_Paint(0.2)
end

function KeyBind:_Press(input)
	local key = KeyBind.Read(input)
	local locked = self.Cover or self.Section.Cover or self.Section.Tab.Cover
	if self.Listening then
		if locked then
			self:_Listen(false)
		elseif IsPointer(input) then
			if not Contains(self.Button, input.Position) then
				self:_Listen(false)
			end
		elseif key then
			if key ~= Enum.KeyCode.Escape then
				self:Set(key ~= Enum.KeyCode.Backspace and key or nil)
			end
			self:_Listen(false)
		end
		return
	end
	if not key or key ~= self.Value or self.Held or locked or self.Section.Window.Binding or UserInputService:GetFocusedTextBox() then
		return
	end
	self.Held = self.Hold
	if typeof(self.Callback) == "function" then
		task.spawn(self.Callback, true)
	end
end

function KeyBind:_Release()
	if not self.Held then
		return
	end
	self.Held = false
	if typeof(self.Callback) == "function" then
		task.spawn(self.Callback, false)
	end
end

function KeyBind:Set(key)
	key = KeyBind.Resolve(key)
	if key == self.Value then
		return
	end
	self:_Release()
	self.Value = key
	self:_Write()
	if typeof(self.Changed) == "function" then
		task.spawn(self.Changed, key)
	end
end

function Section:CreateColorPicker(options)
	options = options or {}
	local default = options.Default or Color3.new(1, 1, 1)
	assert(typeof(default) == "Color3", "Expected a Color3")

	local window = self.Window
	local color = setmetatable({}, ColorPicker)
	color.Value = default
	local icon = self:_CreateValueRow(color, options, "ColorPicker")
	color.Title.Size = UDim2.new(1, -color.TextX - Theme.SwitchWidth - Theme.RowIconGap, 1, 0)

	color.Swatch = Create("Frame", {
		Name = "Color",
		AnchorPoint = Vector2.new(1, 0.5),
		BackgroundColor3 = default,
		BorderSizePixel = 0,
		Position = UDim2.fromScale(1, 0.5),
		Size = UDim2.fromOffset(Theme.SwitchWidth, Theme.SwitchHeight),
		ZIndex = 6,
		Parent = color.Button,
	}, {
		Create("UICorner", { CornerRadius = UDim.new(1, 0) }),
		Create("UIStroke", { Color = Paint.Highlight, Thickness = 1, Transparency = Paint.SwitchStroke }),
	})

	color.Picker = self:_CreatePicker(color.Button, nil, nil, default, function(changes)
		color:Set(changes.Color)
	end)
	color.Picker.Popup.Size += UDim2.fromOffset(0, Theme.OptionHeight)
	color.Box = Create("TextBox", {
		Name = "Hex",
		AnchorPoint = Vector2.new(0, 1),
		BackgroundTransparency = 1,
		ClearTextOnFocus = false,
		FontFace = Theme.TabFont,
		Position = UDim2.fromScale(0, 1),
		Size = UDim2.new(1, 0, 0, Theme.OptionHeight),
		Text = "",
		TextColor3 = Paint.Text,
		TextSize = Theme.OptionTextSize,
		ZIndex = 52,
		Parent = color.Picker.Group,
	})

	window:_Connect(color.Button.MouseButton1Click, function()
		color.Picker:SetOpen(not color.Picker.Opened)
	end)
	window:_Connect(color.Box.FocusLost, function()
		local hex = color.Box.Text:match("^%s*#?(%x+)%s*$")
		if hex and (#hex == 3 or #hex == 6) then
			color:Set(Color3.fromHex(hex))
		end
		color:_Write()
	end)

	color:_Write()
	color:_Paint(0)
	self:_Register(color, icon)
	return color
end

function ColorPicker:_Write()
	self.Box.Text = "#" .. self.Value:ToHex():upper()
end

function ColorPicker:_Paint(time)
	local alpha = self.Hovered and Theme.RowHover or Theme.RowIdle
	Tween(self.Title, time, { TextTransparency = alpha + Theme.RowTitleDim })
	if self.Icon then
		Tween(self.Icon, time, { ImageTransparency = alpha })
	end
end

function ColorPicker:Set(color)
	assert(typeof(color) == "Color3", "Expected a Color3")
	if color == self.Value then
		return
	end
	self.Value = color
	self.Picker:Set(nil, color)
	self.Swatch.BackgroundColor3 = color
	self:_Write()
	if typeof(self.Callback) == "function" then
		task.spawn(self.Callback, color)
	end
end

function Section:_CreateViewRow(item, options, height)
	item.Section = self
	item.Button = Create("Frame", {
		Name = options.Title,
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, Theme.RowHeight + height),
		LayoutOrder = #self.Items + 1,
		ZIndex = 5,
		Parent = self.Frame,
	})

	local icon = ResolveIcon(options.Icon)
	local textX = 0
	if icon then
		item.Icon = Create("ImageLabel", {
			Name = "Icon",
			BackgroundTransparency = 1,
			Position = UDim2.fromOffset(0, (Theme.RowHeight - Theme.RowIcon) / 2),
			Size = UDim2.fromOffset(Theme.RowIcon, Theme.RowIcon),
			ScaleType = Enum.ScaleType.Fit,
			Image = icon.Image,
			ImageRectOffset = icon.ImageRectOffset or Vector2.zero,
			ImageRectSize = icon.ImageRectSize or Vector2.zero,
			ImageColor3 = Paint.Text,
			ZIndex = 6,
			Parent = item.Button,
		})
		textX = Theme.RowIcon + Theme.RowIconGap
	end

	item.Labels = Create("Frame", {
		Name = "Labels",
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(textX, 0),
		Size = UDim2.new(1, -textX, 0, Theme.RowHeight),
		ZIndex = 6,
		Parent = item.Button,
	})
	item.Title = Create("TextLabel", {
		Name = "Title",
		BackgroundTransparency = 1,
		Size = UDim2.fromScale(1, 1),
		FontFace = Theme.TabFont,
		Text = options.Title,
		TextColor3 = Paint.Text,
		TextSize = Theme.RowTextSize,
		TextTruncate = Enum.TextTruncate.AtEnd,
		TextXAlignment = Enum.TextXAlignment.Left,
		ZIndex = 6,
		Parent = item.Labels,
	})

	self.Window:_Block(item.Button)
	return icon
end

function Section:_CreateCharacterRow(item, options, height, fill, loaded)
	local icon = self:_CreateViewRow(item, options, height)
	item.Orbit = Orbit.new(self.Window, self.Tab.Container, item.Button, height, fill)
	item.View = item.Orbit.Frame
	task.defer(function()
		local model = GetCharacter()
		if not item.View.Parent then
			return
		end
		local shells = {}
		for _, part in model:GetDescendants() do
			if part:IsA("BasePart") and BodyParts[part.Name] and part.Parent == model then
				shells[part.Name] = part
			end
		end
		local blocks = {}
		for name, part in shells do
			blocks[name] = { part.Position, part.Size }
			shells[name] = CreateShell(part, item.View)
		end
		item.Orbit.Blocks = next(blocks) and blocks or nil
		model.Parent = item.View
		item.Shells = shells
		loaded()
		Tween(item.View, 0.4, { ImageTransparency = 0 })
	end)
	return icon
end

local function PaintCharacterRow(item, time)
	Tween(item.Title, time, { TextTransparency = Theme.RowIdle + Theme.RowTitleDim })
	if item.Icon then
		Tween(item.Icon, time, { ImageTransparency = Theme.RowIdle })
	end
end

function Section:CreateBodySelector(options)
	options = table.clone(options or {})
	options.Title = options.Title or "Body"

	local window = self.Window
	local selector = setmetatable({}, BodySelector)
	selector.Multi = options.Multi == true
	selector.Selected = {}
	selector.Regions = {}

	local icon = self:_CreateCharacterRow(selector, options, Theme.BodyHeight, Theme.BodyFill, function()
		selector:_Refresh(0)
	end)

	selector.Label = Create("TextLabel", {
		Name = "Value",
		BackgroundTransparency = 1,
		Size = UDim2.fromScale(1, 1),
		FontFace = Theme.TabFont,
		Text = "",
		TextColor3 = Paint.Text,
		TextTransparency = Paint.DropdownValueTransparency,
		TextSize = Theme.DropdownValueSize,
		TextTruncate = Enum.TextTruncate.AtEnd,
		TextXAlignment = Enum.TextXAlignment.Left,
		ZIndex = 6,
		Parent = selector.Labels,
	})

	for i, body in BodyRegions do
		selector.Regions[i] = { Name = body.Name, Body = body, Hovered = false }
	end
	selector.Orbit.Hover = function(position)
		selector:_Hover(position and selector:_Find(position))
	end
	selector.Orbit.Clicked = function(position)
		local region = selector:_Find(position)
		if region then
			selector:_Pick(region.Name)
		end
	end

	window:_Connect(selector.Labels:GetPropertyChangedSignal("AbsoluteSize"), function()
		selector:_FitLabels()
	end)

	if options.Default ~= nil then
		selector:Set(options.Default)
	end
	selector.Callback = options.Callback
	selector:_Refresh(0)
	selector:_Paint(0)
	self:_Register(selector, icon)
	return selector
end

BodySelector._FitLabels = Dropdown._FitLabels
BodySelector._Paint = PaintCharacterRow

function BodySelector:_Find(position)
	local part = self.Orbit:Find(position)
	for _, region in self.Regions do
		if table.find(region.Body.Parts, part) then
			return region
		end
	end
	return nil
end

function BodySelector:_Hover(found)
	for _, region in self.Regions do
		local hovered = region == found
		if region.Hovered ~= hovered then
			region.Hovered = hovered
			self:_PaintRegion(region, hovered and 0.15 or 0.25)
		end
	end
end

function BodySelector:_PaintRegion(region, time)
	if not self.Shells then
		return
	end
	local transparency = self.Selected[region.Name] and Theme.BodySelected or region.Hovered and Theme.BodyHover or 1
	for _, name in region.Body.Parts do
		local shell = self.Shells[name]
		if shell then
			shell.Color = Theme.AccentB:Lerp(Theme.AccentA, 0.35)
			Tween(shell, time, { Transparency = transparency })
		end
	end
end

function BodySelector:_Refresh(time)
	local names = {}
	for _, region in self.Regions do
		if self.Selected[region.Name] then
			table.insert(names, region.Name)
		end
		self:_PaintRegion(region, time)
	end
	Language:Write(self.Label, #names > 1 and Theme.BodyMany:format(#names) or names[1] or Theme.BodyEmpty)
	self:_FitLabels()
end

function BodySelector:Get()
	local values = {}
	for _, region in self.Regions do
		if self.Selected[region.Name] then
			table.insert(values, region.Name)
		end
	end
	if self.Multi then
		return values
	end
	return values[1]
end

function BodySelector:_Pick(name)
	if not self.Multi then
		self:Set(name)
		return
	end
	local values = self:Get()
	local index = table.find(values, name)
	if index then
		table.remove(values, index)
	else
		table.insert(values, name)
	end
	self:Set(values)
end

function BodySelector:Set(value)
	local list = typeof(value) == "table" and value or { value }
	local selected = {}
	for _, name in list do
		for _, region in self.Regions do
			if region.Name == name then
				selected[name] = true
			end
		end
		if not self.Multi and next(selected) then
			break
		end
	end
	if #list > 0 and next(selected) == nil then
		return
	end

	local changed = false
	for _, region in self.Regions do
		if selected[region.Name] ~= self.Selected[region.Name] then
			changed = true
			break
		end
	end
	if not changed then
		return
	end

	self.Selected = selected
	self:_Refresh(0.25)
	if typeof(self.Callback) == "function" then
		task.spawn(self.Callback, self:Get())
	end
end

function Section:CreateSkinChanger(options)
	options = table.clone(options or {})
	options.Title = options.Title or "Skin Changer"

	local window = self.Window
	local changer = setmetatable({}, SkinChanger)
	changer.Weapons = {}
	changer.Choices = {}
	changer.Loaded = {}

	local icon = self:_CreateViewRow(changer, options, Theme.SkinHeight + Theme.SkinRow * 2)
	changer.Orbit = Orbit.new(window, self.Tab.Container, changer.Button, Theme.SkinHeight, Theme.SkinFill)
	changer.Orbit.Center = Vector3.zero
	changer.View = changer.Orbit.Frame
	changer.View.Name = "Model"
	changer.View.Visible = false
	changer.Picture = Create("ImageLabel", {
		Name = "Picture",
		BackgroundTransparency = 1,
		ImageTransparency = 1,
		Position = UDim2.fromOffset(0, Theme.RowHeight),
		Size = UDim2.new(1, 0, 0, Theme.SkinHeight),
		ScaleType = Enum.ScaleType.Fit,
		Visible = false,
		ZIndex = 6,
		Parent = changer.Button,
	})
	changer.Notice = Create("TextLabel", {
		Name = "Notice",
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(0, Theme.RowHeight),
		Size = UDim2.new(1, 0, 0, Theme.SkinHeight),
		FontFace = Theme.TabFont,
		Text = Theme.SkinFailed,
		TextColor3 = Paint.Text,
		TextTransparency = Paint.DropdownValueTransparency,
		TextSize = Theme.DropdownValueSize,
		Visible = false,
		ZIndex = 6,
		Parent = changer.Button,
	})
	changer.Weapon = changer:_CreatePicker("Weapon", 0, Theme.SkinWeaponSize, Theme.SkinWeaponFade, function(name)
		changer:_Pick(name)
	end)
	changer.Skin = changer:_CreatePicker("Skin", 1, Theme.SkinNameSize, Theme.SkinNameFade, function(name)
		changer:Set(changer.Weapon.Selected, name)
	end)
	changer.Skin.Optional = true

	window:_Connect(changer.View:GetPropertyChangedSignal("AbsoluteSize"), function()
		changer:_Frame()
	end)

	changer:SetWeapons(options.Weapons or {}, options.Default)
	changer.Callback = options.Callback
	changer:_Paint(0)
	self:_Register(changer, icon)
	return changer
end

SkinChanger._Paint = PaintCharacterRow

function SkinChanger:_Image(skin)
	local image = skin.Image
	if typeof(image) == "string" and image:find("^https?://") then
		local ok, asset = pcall(DownloadImage, image)
		return ok and { Image = asset } or nil
	end
	return ResolveIcon(image)
end

function SkinChanger:_Model(skin)
	local entry = self.Loaded[skin]
	if not entry then
		entry = { Busy = true }
		self.Loaded[skin] = entry
		local ok, model, size = pcall(FitModel, skin.Model, skin.Rotation)
		if ok then
			entry.Model, entry.Size = model, size
		end
		entry.Busy = false
	end
	while entry.Busy do
		task.wait()
	end
	return entry.Model and entry.Model:Clone(), entry.Size
end

function SkinChanger:_CreatePicker(name, order, textSize, fade, pick)
	local picker = { Items = {}, Pick = pick, Fade = fade, Arrows = {} }
	picker.Frame = Create("Frame", {
		Name = name,
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(0, Theme.RowHeight + Theme.SkinHeight + Theme.SkinRow * order),
		Size = UDim2.new(1, 0, 0, Theme.SkinRow),
		ZIndex = 6,
		Parent = self.Button,
	})
	picker.Label = Create("TextLabel", {
		Name = "Name",
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(Theme.SkinArrowArea, 0),
		Size = UDim2.new(1, -Theme.SkinArrowArea * 2, 1, 0),
		FontFace = Theme.TabFont,
		Text = Theme.SkinEmpty,
		TextColor3 = Paint.Text,
		TextSize = textSize,
		TextTransparency = fade,
		TextTruncate = Enum.TextTruncate.AtEnd,
		ZIndex = 6,
		Parent = picker.Frame,
	})

	for _, side in { -1, 1 } do
		local button = Create("TextButton", {
			Name = side < 0 and "Previous" or "Next",
			AnchorPoint = Vector2.new(side < 0 and 0 or 1, 0),
			AutoButtonColor = false,
			BackgroundTransparency = 1,
			Position = UDim2.fromScale(side < 0 and 0 or 1, 0),
			Size = UDim2.new(0, Theme.SkinArrowArea, 1, 0),
			Text = "",
			ZIndex = 7,
			Parent = picker.Frame,
		})
		local rest = UDim2.fromOffset((Theme.SkinArrowArea - Theme.SkinArrow) / 2, (Theme.SkinRow - Theme.SkinArrow) / 2)
		local arrow = Create("ImageLabel", {
			Name = "Arrow",
			BackgroundTransparency = 1,
			ImageColor3 = Paint.Text,
			ImageContent = PathIcon("Next", Theme.SkinArrow) or Content.none,
			ImageTransparency = Paint.SkinArrowIdle,
			Position = rest,
			Rotation = side < 0 and 180 or 0,
			Size = UDim2.fromOffset(Theme.SkinArrow, Theme.SkinArrow),
			ZIndex = 7,
			Parent = button,
		})
		local gradient = Accent(arrow, false)
		picker.Arrows[side] = button

		local window = self.Section.Window
		window:_Connect(button.MouseEnter, function()
			gradient.Enabled = true
			Tween(arrow, 0.15, { ImageTransparency = 0 })
		end)
		window:_OnLeave(button, function()
			gradient.Enabled = false
			Tween(arrow, 0.2, { ImageTransparency = Theme.SkinArrowIdle })
		end)
		window:_Connect(button.MouseButton1Click, function()
			arrow.Position = rest + UDim2.fromOffset(side * Theme.SkinArrowPush, 0)
			Tween(arrow, Theme.SkinTime, { Position = rest })
			self:_Step(picker, side)
		end)
	end
	return picker
end

function SkinChanger:_Step(picker, side)
	local first = picker.Optional and 0 or 1
	local count = #picker.Items - first + 1
	if count < 2 then
		return
	end
	local index = 0
	for i, item in picker.Items do
		if item.Name == picker.Selected then
			index = i
		end
	end
	local item = picker.Items[(index - first + side) % count + first]
	picker.Side = side
	picker.Pick(item and item.Name)
	picker.Side = nil
end

function SkinChanger:_Write(picker)
	local label = picker.Label
	local text = picker.Selected or Theme.SkinEmpty
	local many = #picker.Items > (picker.Optional and 0 or 1)
	for _, arrow in picker.Arrows do
		arrow.Visible = many
	end
	if Language:Source(label) == text then
		return
	end
	Language:Write(label, text)
	label.TextTransparency = 1
	label.Position = UDim2.fromOffset(Theme.SkinArrowArea + (picker.Side or 0) * Theme.SkinSlide, 0)
	Tween(label, Theme.SkinTime, { TextTransparency = picker.Fade, Position = UDim2.fromOffset(Theme.SkinArrowArea, 0) })
end

local function CheckItems(items, kind)
	local names = {}
	for _, item in items do
		assert(typeof(item) == "table" and typeof(item.Name) == "string", "Expected a " .. kind .. " name")
		assert(not names[item.Name], "Expected unique " .. kind .. " names")
		names[item.Name] = item
	end
	return names
end

function SkinChanger:SetWeapons(weapons, default)
	local names = CheckItems(weapons, "weapon")
	local choices = {}
	for _, weapon in weapons do
		local skins = CheckItems(weapon.Skins or {}, "skin")
		local choice = weapon.Default
		choices[weapon.Name] = choice and skins[choice] and choice or nil
	end

	for _, entry in self.Loaded do
		if entry.Model then
			entry.Model:Destroy()
		end
	end
	self.Loaded = {}
	self.Weapons = names
	self.Choices = choices
	local first = default and names[default] or weapons[1]
	self.Weapon.Items = weapons
	self.Weapon.Selected = nil
	self:_Pick(first and first.Name)
end

function SkinChanger:_Pick(name)
	if name ~= nil and name == self.Weapon.Selected then
		return
	end
	local weapon = self.Weapons[name]
	self.Weapon.Selected = name
	self:_Write(self.Weapon)
	self.Skin.Items = weapon and weapon.Skins or {}
	self.Skin.Selected = self.Choices[name]
	self:_Write(self.Skin)
	self:_Preview()
end

function SkinChanger:_Find(picker, name)
	for _, item in picker.Items do
		if item.Name == name then
			return item
		end
	end
	return nil
end

function SkinChanger:_Preview()
	local shown = self:_Find(self.Skin, self.Skin.Selected) or self.Weapons[self.Weapon.Selected]
	if self.Shown ~= shown or not shown then
		self.Shown = shown
		self:_Show(shown)
	end
end

function SkinChanger:_Show(skin)
	local token = (self.Token or 0) + 1
	self.Token = token
	if self.Current then
		self.Current:Destroy()
		self.Current = nil
	end
	self.Picture.Visible = false
	self.Notice.Visible = false
	self.View.Visible = false
	self.Orbit.Hovered = false
	self.Orbit.Pointer = nil
	self.Orbit:_Hold()
	if not skin then
		return
	end

	task.defer(function()
		local model, size, image
		if skin.Model then
			model, size = self:_Model(skin)
		end
		if not model then
			image = self:_Image(skin)
		end
		if self.Token ~= token or not self.Button.Parent then
			if model then
				model:Destroy()
			end
			return
		end

		if model then
			self.Current = model
			self.CurrentSize = size
			model.Parent = self.View
			self.Orbit.Now = { Yaw = 0, Pitch = 0, Zoom = 1, PanX = 0, PanY = 0 }
			self.Orbit.Goal = table.clone(self.Orbit.Now)
			self.View.ImageTransparency = 1
			self.View.Visible = true
			self:_Frame()
			Tween(self.View, 0.3, { ImageTransparency = 0 })
		elseif image then
			self.Picture.Image = image.Image
			self.Picture.ImageRectOffset = image.ImageRectOffset or Vector2.zero
			self.Picture.ImageRectSize = image.ImageRectSize or Vector2.zero
			self.Picture.ImageTransparency = 1
			self.Picture.Visible = true
			Tween(self.Picture, 0.3, { ImageTransparency = 0 })
		else
			self.Notice.Visible = true
		end
	end)
end

function SkinChanger:_Frame()
	if self.Current then
		self.Orbit.Distance = FitDistance(self.CurrentSize, self.View.AbsoluteSize, self.Orbit.Tangent)
		self.Orbit:_Apply()
	end
end

function SkinChanger:Get(weapon)
	if weapon ~= nil then
		return self.Choices[weapon]
	end
	return self.Weapon.Selected, self.Skin.Selected
end

function SkinChanger:Set(weapon, skin)
	local data = self.Weapons[weapon]
	if not data then
		return
	end
	local found
	for _, item in data.Skins or {} do
		if item.Name == skin then
			found = item
		end
	end
	if skin ~= nil and not found then
		return
	end

	local changed = self.Choices[weapon] ~= skin
	self.Choices[weapon] = skin
	self:_Pick(weapon)
	self.Skin.Selected = skin
	self:_Write(self.Skin)
	self:_Preview()
	if changed and typeof(self.Callback) == "function" then
		task.spawn(self.Callback, weapon, skin, found)
	end
end

function Section:CreateESP(options)
	options = table.clone(options or {})
	options.Title = options.Title or "ESP"

	local window = self.Window
	local esp = setmetatable({}, Esp)
	esp.Values = {}
	esp.Toggles = {}
	esp.Pickers = {}
	esp.Swatches = {}

	for _, name in EspOrder do
		local given = options[name] or {}
		local modes = EspModes[name]
		local value = {
			Enabled = given.Enabled == true,
			Color = given.Color or EspColors[name],
			Mode = modes and (given.Mode or modes[1]) or nil,
		}
		assert(typeof(value.Color) == "Color3", name .. " Color must be a Color3")
		assert(not modes or table.find(modes, value.Mode), "Invalid " .. name .. " Mode")
		esp.Values[name] = value
	end

	local icon = self:_CreateCharacterRow(esp, options, Theme.EspHeight, Theme.EspFill, function()
		esp:_Draw(0)
	end)

	esp.Overlay = Create("Frame", {
		Name = "Overlay",
		BackgroundTransparency = 1,
		ClipsDescendants = true,
		Size = UDim2.fromScale(1, 1),
		ZIndex = 7,
		Parent = esp.View,
	})

	local function line()
		return Create("Frame", {
			Name = "Line",
			AnchorPoint = Vector2.new(0.5, 0.5),
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			ZIndex = 8,
			Parent = esp.Overlay,
		})
	end
	esp.Box = Create("Frame", {
		Name = "Box",
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ZIndex = 7,
		Parent = esp.Overlay,
	})
	esp.BoxStroke = Create("UIStroke", {
		LineJoinMode = Enum.LineJoinMode.Miter,
		Thickness = 1,
		Transparency = 1,
		Parent = esp.Box,
	})
	esp.Bones = {}
	for i in BodyBones do
		esp.Bones[i] = line()
	end
	esp.Tracer = line()
	esp.Health = Create("Frame", {
		Name = "Health",
		BackgroundColor3 = Paint.Highlight,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ZIndex = 8,
		Parent = esp.Overlay,
	})
	esp.HealthFill = Create("Frame", {
		Name = "Fill",
		AnchorPoint = Vector2.new(0, 1),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Position = UDim2.fromScale(0, 1),
		ZIndex = 9,
		Parent = esp.Health,
	})
	esp.NameLabel = Create("TextLabel", {
		Name = "PlayerName",
		BackgroundTransparency = 1,
		FontFace = Theme.TabFont,
		Text = options.PlayerName or Theme.EspName,
		Literal = options.PlayerName ~= nil,
		TextSize = Theme.EspNameSize,
		TextTransparency = 1,
		ZIndex = 8,
		Parent = esp.Overlay,
	})

	window:_Connect(esp.View:GetPropertyChangedSignal("AbsoluteSize"), function()
		esp:_Place()
	end)
	esp.Orbit.Changed = function()
		esp:_Place()
	end

	esp:_Paint(0)
	self:_Register(esp, icon)
	for _, name in EspOrder do
		esp:_CreateRow(name)
	end
	esp:_Draw(0)
	esp.Callback = options.Callback
	return esp
end

Esp._Paint = PaintCharacterRow

function Esp:_CreateRow(name)
	local window = self.Section.Window
	local value = self.Values[name]
	local toggle = self.Section:CreateToggle({
		Title = name,
		Default = value.Enabled,
		Callback = function(enabled)
			self:Set(name, { Enabled = enabled })
		end,
	})
	toggle.Title.Size -= UDim2.fromOffset(Theme.SwatchSize + Theme.RowIconGap, 0)
	toggle.Switch.LayoutOrder = 4

	local swatch = Create("TextButton", {
		Name = "Color",
		BackgroundTransparency = 1,
		Size = UDim2.fromOffset(Theme.SwatchSize, Theme.SwatchSize),
		LayoutOrder = 3,
		Text = "",
		AutoButtonColor = false,
		ZIndex = 7,
		Parent = toggle.Button,
	})
	local dot = Create("Frame", {
		Name = "Dot",
		BackgroundColor3 = value.Color,
		BorderSizePixel = 0,
		Position = UDim2.fromOffset((Theme.SwatchSize - Theme.SwatchDot) / 2, (Theme.SwatchSize - Theme.SwatchDot) / 2),
		Size = UDim2.fromOffset(Theme.SwatchDot, Theme.SwatchDot),
		ZIndex = 7,
		Parent = swatch,
	}, {
		Create("UICorner", { CornerRadius = UDim.new(1, 0) }),
	})

	local picker = self.Section:_CreatePicker(toggle.Button, EspModes[name], value.Mode, value.Color, function(changes)
		self:Set(name, changes)
	end)
	window:_Connect(swatch.MouseButton1Click, function()
		picker:SetOpen(not picker.Opened)
	end)
	window:_Block(swatch)

	self.Toggles[name] = toggle
	self.Pickers[name] = picker
	self.Swatches[name] = dot
end

function Esp:Get(name)
	local value = self.Values[name]
	assert(value, "Unknown ESP option")
	return table.clone(value)
end

function Esp:Set(name, changes)
	local value = self.Values[name]
	assert(value, "Unknown ESP option")
	assert(changes.Color == nil or typeof(changes.Color) == "Color3", name .. " Color must be a Color3")
	assert(changes.Mode == nil or EspModes[name] and table.find(EspModes[name], changes.Mode), "Invalid " .. name .. " Mode")

	local changed = false
	for _, key in { "Enabled", "Color", "Mode" } do
		if changes[key] ~= nil and changes[key] ~= value[key] then
			value[key] = changes[key]
			changed = true
		end
	end
	if not changed then
		return
	end

	self.Toggles[name]:Set(value.Enabled)
	self.Pickers[name]:Set(value.Mode, value.Color)
	self.Swatches[name].BackgroundColor3 = value.Color
	self:_Draw(0.2)
	if typeof(self.Callback) == "function" then
		task.spawn(self.Callback, name, table.clone(value))
	end
end

function Esp:_Place()
	local unit = self.Section.Window:_Unit()
	local size = self.View.AbsoluteSize / unit
	if size.X <= 0 or size.Y <= 0 then
		return
	end
	local health, name, tracer = self.Values.Health, self.Values.Name, self.Values.Tracer

	local low, high = Vector2.new(math.huge, math.huge), Vector2.new(-math.huge, -math.huge)
	for _, point in BodyCorners do
		local at = self.Orbit:Project(point) / unit
		low, high = low:Min(at), high:Max(at)
	end
	local corner = Vector2.new(math.floor(low.X) - 2, math.floor(low.Y) - 2)
	local extent = Vector2.new(math.ceil(high.X) + 2, math.ceil(high.Y) + 2) - corner
	local top, bottom = corner.Y, corner.Y + extent.Y
	self.Box.Position = UDim2.fromOffset(corner.X, corner.Y)
	self.Box.Size = UDim2.fromOffset(extent.X, extent.Y)

	for i, bone in BodyBones do
		SetLine(self.Bones[i], self.Orbit:Project(bone[1]) / unit, self.Orbit:Project(bone[2]) / unit, size)
	end

	local space = Theme.EspBar + Theme.EspGap
	if health.Mode == "Left" or health.Mode == "Right" then
		self.Health.Position = UDim2.fromOffset(health.Mode == "Left" and corner.X - space or corner.X + extent.X + Theme.EspGap, corner.Y)
		self.Health.Size = UDim2.fromOffset(Theme.EspBar, extent.Y)
		self.HealthFill.Size = UDim2.fromScale(1, Theme.EspHealth)
	else
		self.Health.Position = UDim2.fromOffset(corner.X, health.Mode == "Top" and top - space or bottom + Theme.EspGap)
		self.Health.Size = UDim2.fromOffset(extent.X, Theme.EspBar)
		self.HealthFill.Size = UDim2.fromScale(Theme.EspHealth, 1)
	end
	if health.Enabled and health.Mode == "Top" then
		top -= space
	elseif health.Enabled and health.Mode == "Below" then
		bottom += space
	end

	local middle = corner.X + math.round(extent.X / 2)
	self.NameLabel.Position = UDim2.fromOffset(middle - math.floor(size.X / 2), top - Theme.EspNameHeight - Theme.EspGap)
	self.NameLabel.Size = UDim2.new(1, 0, 0, Theme.EspNameHeight)
	if name.Enabled then
		top -= Theme.EspNameHeight + Theme.EspGap
	end

	local center = math.floor(size.X / 2)
	if tracer.Mode == "Top" then
		SetLine(self.Tracer, Vector2.new(center, 0), Vector2.new(middle, math.max(0, top)), size)
	else
		SetLine(self.Tracer, Vector2.new(center, size.Y), Vector2.new(middle, math.min(size.Y, bottom)), size)
	end
end

function Esp:_Draw(time)
	self:_Place()
	local values = self.Values
	local box, skeleton, health, name, tracer, chams = values.Box, values.Skeleton, values.Health, values.Name, values.Tracer, values.Chams

	self.Box.BackgroundColor3 = box.Color
	self.BoxStroke.Color = box.Color
	Tween(self.Box, time, { BackgroundTransparency = box.Enabled and box.Mode == "Full" and Theme.EspBoxFill or 1 })
	Tween(self.BoxStroke, time, { Transparency = box.Enabled and 0 or 1 })

	for _, bone in self.Bones do
		bone.BackgroundColor3 = skeleton.Color
		Tween(bone, time, { BackgroundTransparency = skeleton.Enabled and 0 or 1 })
	end

	self.HealthFill.BackgroundColor3 = health.Color
	Tween(self.Health, time, { BackgroundTransparency = health.Enabled and 0.85 or 1 })
	Tween(self.HealthFill, time, { BackgroundTransparency = health.Enabled and 0 or 1 })

	self.NameLabel.TextColor3 = name.Color
	Tween(self.NameLabel, time, { TextTransparency = name.Enabled and 0 or 1 })

	self.Tracer.BackgroundColor3 = tracer.Color
	Tween(self.Tracer, time, { BackgroundTransparency = tracer.Enabled and 0 or 1 })

	for _, shell in self.Shells or {} do
		shell.Color = chams.Color
		Tween(shell, time, { Transparency = not chams.Enabled and 1 or chams.Mode == "Color" and 0 or Theme.EspXray })
	end
end

function Lock.new(window, target)
	local lock = setmetatable({}, Lock)
	lock.Window = window
	lock.Target = target
	lock.Token = 0
	local stacked = target.AutomaticSize == Enum.AutomaticSize.Y

	window:_CloseDropdown()
	window:_Unhover()
	local box = UserInputService:GetFocusedTextBox()
	if box and box:IsDescendantOf(target) then
		box:ReleaseFocus()
	end
	for _, entry in window.SearchItems do
		local item = entry.Component
		if item and item.Dragging and item.Button:IsDescendantOf(window.Frame) and (item.Button == target or item.Button:IsDescendantOf(target)) then
			item:_Release()
		end
	end

	lock.Vault = Create("Frame", {
		Name = "Vault",
		AutomaticSize = target.AutomaticSize,
		BackgroundTransparency = 1,
		ClipsDescendants = true,
		Size = UDim2.fromScale(1, stacked and 0 or 1),
		ZIndex = 5,
	})
	lock.Content = Create("Frame", {
		Name = "Content",
		AutomaticSize = target.AutomaticSize,
		BackgroundTransparency = 1,
		Interactable = false,
		Position = UDim2.fromScale(2, 0),
		Size = UDim2.fromScale(1, stacked and 0 or 1),
		ZIndex = 5,
		Parent = lock.Vault,
	})
	lock.Cover = Create("Frame", {
		Name = "Lock",
		BackgroundTransparency = 1,
		Size = UDim2.fromScale(1, stacked and 0 or 1),
		ZIndex = 20,
	})
	lock.Shield = Create("TextButton", {
		Name = "Shield",
		BackgroundTransparency = 1,
		Size = UDim2.fromScale(1, 1),
		Text = "",
		AutoButtonColor = false,
		ZIndex = 21,
		Parent = lock.Cover,
	})
	lock.Badge = Create("Frame", {
		Name = "Badge",
		AnchorPoint = Vector2.new(0.5, 0.5),
		BackgroundColor3 = Paint.Dropdown,
		BackgroundTransparency = Theme.LockBadge,
		BorderSizePixel = 0,
		Position = UDim2.fromScale(0.5, 0.5),
		ZIndex = 22,
		Parent = lock.Cover,
	}, {
		Create("UICorner", { CornerRadius = UDim.new(0, 12) }),
	})
	lock.Icon = Create("ImageLabel", {
		Name = "Icon",
		AnchorPoint = Vector2.new(0, 0.5),
		BackgroundTransparency = 1,
		Position = UDim2.new(0, Theme.LockPadding.X, 0.5, 0),
		Size = UDim2.fromOffset(Theme.LockIcon, Theme.LockIcon),
		ImageContent = PathIcon("Lock", Theme.LockIcon) or Content.none,
		ImageColor3 = Paint.Text,
		ZIndex = 23,
		Parent = lock.Badge,
	})
	lock.Label = Create("TextLabel", {
		Name = "Message",
		BackgroundTransparency = 1,
		FontFace = Theme.TabFont,
		Position = UDim2.fromOffset(Theme.LockPadding.X + Theme.LockIcon + Theme.LockGap, Theme.LockPadding.Y),
		Size = UDim2.new(1, -Theme.LockPadding.X * 2 - Theme.LockIcon - Theme.LockGap, 1, -Theme.LockPadding.Y * 2),
		Text = Theme.LockText,
		TextColor3 = Paint.Text,
		TextSize = Theme.LockTextSize,
		TextTruncate = Enum.TextTruncate.AtEnd,
		TextWrapped = true,
		ZIndex = 23,
		Parent = lock.Badge,
	})
	lock.Label:GetPropertyChangedSignal("Text"):Connect(function()
		lock:_Arrange()
	end)
	for _, child in target:GetChildren() do
		lock:_Hide(child)
	end
	lock.Vault.Parent = target
	lock.Cover.Parent = target
	lock.Added = target.ChildAdded:Connect(function(child)
		lock:_Hide(child)
	end)
	if stacked then
		local function fit()
			lock.Cover.Size = UDim2.new(1, 0, 0, math.round(lock.Vault.AbsoluteSize.Y / window:_Unit()))
		end
		lock.Fitted = lock.Vault:GetPropertyChangedSignal("AbsoluteSize"):Connect(fit)
		fit()
	end
	lock.Changed = lock.Content.DescendantAdded:Connect(function()
		lock:_Refresh(Theme.LockDelay)
	end)
	lock.Resized = lock.Cover:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
		lock:_Arrange()
		lock:_Refresh(0.2)
	end)
	table.insert(window.Locks, lock)
	lock:_Arrange()
	task.spawn(lock._Draw, lock)
	lock:_Refresh(Theme.LockDelay)
	return lock
end

function Lock:_Hide(child)
	if child ~= self.Vault and child ~= self.Cover and (child:IsA("GuiObject") or child:IsA("UIListLayout")) then
		child.Parent = self.Content
	end
end

function Lock:_Arrange()
	local size = self.Cover.AbsoluteSize / self.Window:_Unit()
	local around = Theme.LockPadding * 2 + Vector2.new(Theme.LockIcon + Theme.LockGap, 0)
	local room = math.floor(size.X - around.X - Theme.LockPadding.X * 2)
	if room < 1 then
		return
	end
	local text = self.Label.Text
	local params = Instance.new("GetTextBoundsParams")
	params.Text = text
	params.Font = self.Label.FontFace
	params.Size = self.Label.TextSize
	params.Width = size.Y >= Theme.LockTall and room or 10000
	self.Measure = params
	task.spawn(function()
		local ok, bounds = pcall(TextService.GetTextBoundsAsync, TextService, params)
		if ok and self.Measure == params then
			self.Badge.Size = UDim2.fromOffset(math.min(math.ceil(bounds.X) + 1, room) + around.X, math.ceil(bounds.Y) + around.Y)
		end
	end)
end

function Lock:Say(message)
	self.Badge.Visible = message ~= false
	self.Label.Text = message or Theme.LockText
end

Lock.Taps = {
	{ 0, 0 }, { 1, 1 }, { 1, -1 }, { -1, 1 }, { -1, -1 },
	{ 2, 0 }, { -2, 0 }, { 0, 2 }, { 0, -2 },
	{ 2, 2 }, { 2, -2 }, { -2, 2 }, { -2, -2 },
	{ 3, 1 }, { 3, -1 }, { -3, 1 }, { -3, -1 }, { 1, 3 }, { 1, -3 }, { -1, 3 }, { -1, -3 },
}

Lock.Fades = {
	GuiObject = { "BackgroundTransparency" },
	TextLabel = { "TextTransparency" },
	TextButton = { "TextTransparency" },
	TextBox = { "TextTransparency" },
	ImageLabel = { "ImageTransparency" },
	ImageButton = { "ImageTransparency" },
	ViewportFrame = { "ImageTransparency" },
	UIStroke = { "Transparency" },
	UIShadow = { "Transparency" },
}

function Lock:_Draw()
	local object = self.Target
	while object and object:IsA("GuiObject") do
		if not object.Visible then
			self.Stale = true
			return
		end
		object = object.Parent
	end
	self.Stale = false

	local source = Create("Frame", { Name = "Copy", BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1) })
	for _, child in self.Content:GetChildren() do
		child:Clone().Parent = source
	end

	for _, copy in source:GetDescendants() do
		if copy.Name == "Vault" and copy:FindFirstChild("Content") then
			copy.Content.Position = UDim2.new()
			copy.Parent.Lock:Destroy()
		elseif copy:IsA("GuiObject") and not copy.Visible then
			copy:Destroy()
		end
		for class, properties in self.Fades do
			if copy:IsA(class) then
				for _, property in properties do
					copy[property] = 1 - (1 - copy[property]) * (1 - (class == "ViewportFrame" and Theme.LockViewFade or Theme.LockFade))
				end
			end
		end
	end

	local last = self.Blur
	local blur = Create("Frame", {
		Name = "Blur",
		BackgroundTransparency = 1,
		Interactable = false,
		Size = UDim2.fromScale(1, 1),
		ZIndex = 20,
	})
	self.Blur = blur
	for i, offset in self.Taps do
		local tap = source:Clone()
		tap.Position = UDim2.fromOffset(offset[1], offset[2])
		tap.Parent = blur
		if i == 5 then

			for _, copy in source:GetDescendants() do
				if copy:IsA("ViewportFrame") then
					copy:ClearAllChildren()
				end
			end
		end
		if i % 4 == 0 then
			RunService.Heartbeat:Wait()
			if self.Blur ~= blur or not self.Cover.Parent then
				blur:Destroy()
				source:Destroy()
				if last and self.Blur ~= blur then
					last:Destroy()
				end
				return
			end
		end
	end
	source:Destroy()
	blur.Parent = self.Cover
	if last then
		last:Destroy()
	end
end

function Lock:_Refresh(delay)
	self.Token += 1
	local token = self.Token
	task.delay(delay, function()
		if token == self.Token and self.Cover.Parent then
			self:_Draw()
		end
	end)
end

function Lock:Destroy()
	self.Added:Disconnect()
	self.Changed:Disconnect()
	self.Resized:Disconnect()
	if self.Fitted then
		self.Fitted:Disconnect()
	end
	self.Cover:Destroy()
	for _, child in self.Content:GetChildren() do
		child.Parent = self.Target
	end
	self.Vault:Destroy()
	table.remove(self.Window.Locks, table.find(self.Window.Locks, self))
end

function Lock.Apply(object, options)
	local locked = type(options) == "table" and options.Locked
	if locked then
		object:Lock(locked ~= true and locked or nil)
	end
end

function Lock.Extend(class, find)
	function class:Lock(message)
		assert(not message or typeof(message) == "string", "Expected a lock message")
		if self.Cover then
			self.Cover:Say(message)
			return
		end
		self.Cover = Lock.new(find(self))
		self.Cover:Say(message)
	end

	function class:Unlock()
		if self.Cover then
			self.Cover:Destroy()
			self.Cover = nil
		end
	end
end

local function Fetch(url)
	local ok, body = pcall(function()
		return game:HttpGet(url)
	end)
	if ok and typeof(body) == "string" then
		return body
	end
	local send = GetRequest()
	local response = send and send({ Url = url, Method = "GET" })
	if typeof(response) == "table" and tonumber(response.StatusCode) == 200 then
		return response.Body
	end
	error("Request failed: " .. url)
end

local function DownloadFile(url, extension)
	extension = extension or url:match("%.(%a%a%a%a?)$") or url:match("%.(%a%a%a%a?)%?") or "png"
	local file = "ayonlib_" .. url:gsub("%W", "_"):sub(-90) .. "." .. extension
	if not isfile(file) then
		writefile(file, Fetch(url))
	end
	return getcustomasset(file)
end

local function RemoteImage(source)
	if typeof(source) == "string" and source:find("^https?://") then
		return DownloadFile(source)
	end
	local icon = ResolveIcon(source)
	return icon and icon.Image
end

local function SlideNote(slide, text)
	return Create("TextLabel", {
		Name = "Note",
		BackgroundTransparency = 1,
		FontFace = Theme.TabFont,
		Size = UDim2.fromScale(1, 1),
		Text = text,
		TextColor3 = Paint.Text,
		TextSize = Theme.DropdownValueSize,
		TextTransparency = Paint.DropdownValueTransparency,
		ZIndex = 7,
		Parent = slide,
	})
end

local function PlayBadge(parent, color, size)
	local badge = Create("Frame", {
		Name = "Play",
		AnchorPoint = Vector2.new(0.5, 0.5),
		BackgroundColor3 = color,
		BorderSizePixel = 0,
		Position = UDim2.fromScale(0.5, 0.5),
		Size = size,
		ZIndex = 8,
		Parent = parent,
	}, {
		Create("UICorner", { CornerRadius = UDim.new(0, 9) }),
	})
	Create("ImageLabel", {
		Name = "Icon",
		AnchorPoint = Vector2.new(0.5, 0.5),
		BackgroundTransparency = 1,
		ImageColor3 = Color3.new(1, 1, 1),
		ImageContent = PathIcon("Play", 16) or Content.none,
		Position = UDim2.fromScale(0.52, 0.5),
		Size = UDim2.fromOffset(16, 16),
		ZIndex = 9,
		Parent = badge,
	})
	return badge
end

local Carousel = {}
local ImageView = {}
ImageView.__index = ImageView
local VideoView = {}
VideoView.__index = VideoView
local DiscordInvite = {}
DiscordInvite.__index = DiscordInvite

function Section:_CreateCarousel(item, options, height)
	local window = self.Window
	local icon = self:_CreateViewRow(item, options, height + Theme.CarouselDots)
	item.Index = 0
	item.DotList = {}
	item.Arrows = {}
	item.Stage = Create("Frame", {
		Name = "Stage",
		BackgroundColor3 = Paint.Highlight,
		BackgroundTransparency = 0.97,
		BorderSizePixel = 0,
		ClipsDescendants = true,
		Position = UDim2.fromOffset(0, Theme.RowHeight),
		Size = UDim2.new(1, 0, 0, height),
		ZIndex = 6,
		Parent = item.Button,
	}, {
		Create("UICorner", { CornerRadius = UDim.new(0, 8) }),
	})
	item.Notice = SlideNote(item.Stage, Theme.SkinEmpty)
	item.Dots = Create("Frame", {
		Name = "Dots",
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(0, Theme.RowHeight + height + (Theme.CarouselDots - 6) / 2),
		Size = UDim2.new(1, 0, 0, 6),
		ZIndex = 6,
		Parent = item.Button,
	}, {
		Create("UIListLayout", {
			FillDirection = Enum.FillDirection.Horizontal,
			HorizontalAlignment = Enum.HorizontalAlignment.Center,
			Padding = UDim.new(0, 5),
			SortOrder = Enum.SortOrder.LayoutOrder,
		}),
	})
	for _, side in { -1, 1 } do
		local button = Create("TextButton", {
			Name = side < 0 and "Previous" or "Next",
			AnchorPoint = Vector2.new(side < 0 and 0 or 1, 0.5),
			AutoButtonColor = false,
			BackgroundColor3 = Paint.Background,
			BackgroundTransparency = 0.4,
			Position = UDim2.new(side < 0 and 0 or 1, -side * 6, 0.5, 0),
			Size = UDim2.fromOffset(Theme.CarouselButton, Theme.CarouselButton),
			Text = "",
			Visible = false,
			ZIndex = 10,
			Parent = item.Stage,
		}, {
			Create("UICorner", { CornerRadius = UDim.new(1, 0) }),
		})
		local arrow = Create("ImageLabel", {
			Name = "Arrow",
			AnchorPoint = Vector2.new(0.5, 0.5),
			BackgroundTransparency = 1,
			ImageColor3 = Paint.Text,
			ImageContent = PathIcon("Next", Theme.CarouselArrow) or Content.none,
			Position = UDim2.fromScale(0.5, 0.5),
			Rotation = side < 0 and 180 or 0,
			Size = UDim2.fromOffset(Theme.CarouselArrow, Theme.CarouselArrow),
			ZIndex = 11,
			Parent = button,
		})
		local gradient = Accent(arrow, false)
		window:_Connect(button.MouseEnter, function()
			gradient.Enabled = true
		end)
		window:_OnLeave(button, function()
			gradient.Enabled = false
		end)
		window:_Connect(button.MouseButton1Click, function()
			item:_Go(item.Index + side, side)
		end)
		window:_Block(button)
		item.Arrows[side] = button
	end
	return icon
end

function Carousel:_Load(list)
	assert(typeof(list) == "table", "Expected a list")
	self.Items = table.clone(list)
	for _, dot in self.DotList do
		dot:Destroy()
	end
	self.DotList = {}
	if #self.Items > 1 then
		for i = 1, math.min(#self.Items, 12) do
			self.DotList[i] = Create("Frame", {
				Name = "Dot",
				BackgroundColor3 = Paint.Text,
				BackgroundTransparency = 0.75,
				BorderSizePixel = 0,
				LayoutOrder = i,
				Size = UDim2.fromOffset(6, 6),
				ZIndex = 6,
				Parent = self.Dots,
			}, {
				Create("UICorner", { CornerRadius = UDim.new(1, 0) }),
			})
		end
	end
	for _, arrow in self.Arrows do
		arrow.Visible = #self.Items > 1
	end
	self.Index = 0
	self:_Go(1, 0)
end

function Carousel:_Go(index, side)
	local count, old = #self.Items, self.Slide
	self.Notice.Visible = count == 0
	if count == 0 then
		if old then
			old:Destroy()
			self.Slide = nil
		end
		return
	end
	index = (index - 1) % count + 1
	if index == self.Index and old then
		return
	end
	self.Index = index
	local slide = Create("Frame", {
		Name = "Slide",
		BackgroundTransparency = 1,
		ClipsDescendants = true,
		Position = UDim2.fromScale(side, 0),
		Size = UDim2.fromScale(1, 1),
		ZIndex = 7,
		Parent = self.Stage,
	})
	self.Slide = slide
	self:_Render(self.Items[index], slide)
	if side ~= 0 then
		Tween(slide, Theme.CarouselTime, { Position = UDim2.new() })
	end
	if old then
		if side == 0 then
			old:Destroy()
		else
			Tween(old, Theme.CarouselTime, { Position = UDim2.fromScale(-side, 0) }).Completed:Connect(function()
				old:Destroy()
			end)
		end
	end
	local active = math.min(index, #self.DotList)
	for i, dot in self.DotList do
		Tween(dot, 0.2, { BackgroundTransparency = i == active and 0 or 0.75 })
	end
	if typeof(self.Callback) == "function" then
		task.spawn(self.Callback, index)
	end
end

function Carousel:Set(index)
	assert(typeof(index) == "number", "Expected an index")
	self:_Go(index, index >= self.Index and 1 or -1)
end

function Carousel:Get()
	return self.Index
end

for name, method in Carousel do
	ImageView[name] = method
	VideoView[name] = method
end
ImageView.SetImages = Carousel._Load
VideoView.SetVideos = Carousel._Load
ImageView._Paint = PaintCharacterRow
VideoView._Paint = PaintCharacterRow
DiscordInvite._Paint = PaintCharacterRow

function Section:CreateImage(options)
	options = table.clone(options or {})
	options.Title = options.Title or "Image"
	local view = setmetatable({}, ImageView)
	view.Crop = options.Fit == "Crop"
	local icon = self:_CreateCarousel(view, options, options.Height or Theme.ImageHeight)
	view:SetImages(options.Images or {})
	view.Callback = options.Callback
	view:_Paint(0)
	self:_Register(view, icon)
	return view
end

function ImageView:_Render(source, slide)
	local note = SlideNote(slide, "Loading...")
	local image = Create("ImageLabel", {
		Name = "Image",
		BackgroundTransparency = 1,
		ImageTransparency = 1,
		ScaleType = self.Crop and Enum.ScaleType.Crop or Enum.ScaleType.Fit,
		Size = UDim2.fromScale(1, 1),
		ZIndex = 7,
		Parent = slide,
	})
	task.spawn(function()
		local ok, asset = pcall(RemoteImage, source)
		if not slide.Parent then
			return
		end
		if ok and asset then
			image.Image = asset
			note:Destroy()
			Tween(image, 0.3, { ImageTransparency = 0 })
		else
			Language:Write(note, Theme.SkinFailed)
		end
	end)
end

local function YoutubeId(text)
	if typeof(text) ~= "string" then
		return nil
	end
	for _, pattern in { "youtu%.be/([%w_%-]+)", "[?&]v=([%w_%-]+)", "/shorts/([%w_%-]+)", "/embed/([%w_%-]+)", "/live/([%w_%-]+)" } do
		local id = text:match(pattern)
		if id then
			return id
		end
	end
	return #text == 11 and text:match("^[%w_%-]+$") or nil
end

function Section:CreateVideo(options)
	options = table.clone(options or {})
	options.Title = options.Title or "Video"
	local view = setmetatable({}, VideoView)
	local icon = self:_CreateCarousel(view, options, options.Height or Theme.VideoHeight)
	view:SetVideos(options.Videos or {})
	view.Callback = options.Callback
	view:_Paint(0)
	self:_Register(view, icon)
	return view
end

function VideoView:_Render(entry, slide)
	local source = typeof(entry) == "table" and (entry.Youtube or entry.Video) or entry
	local id = YoutubeId(source)
	if id then
		self:_Youtube(id, slide)
	else
		self:_Clip(source, slide)
	end
end

function VideoView:_Youtube(id, slide)
	local url = "https://www.youtube.com/watch?v=" .. id
	local note = SlideNote(slide, "Loading...")
	local thumb = Create("ImageLabel", {
		Name = "Thumbnail",
		BackgroundTransparency = 1,
		ImageTransparency = 1,
		ScaleType = Enum.ScaleType.Crop,
		Size = UDim2.fromScale(1, 1),
		ZIndex = 7,
		Parent = slide,
	})
	Create("Frame", {
		Name = "Shade",
		BackgroundColor3 = Color3.new(),
		BorderSizePixel = 0,
		Size = UDim2.fromScale(1, 1),
		ZIndex = 8,
		Parent = slide,
	}, {
		Create("UIGradient", {
			Rotation = 90,
			Transparency = NumberSequence.new({
				NumberSequenceKeypoint.new(0, 1),
				NumberSequenceKeypoint.new(0.45, 1),
				NumberSequenceKeypoint.new(1, 0.15),
			}),
		}),
	})
	local title = Create("TextLabel", {
		Name = "Title",
		BackgroundTransparency = 1,
		FontFace = Theme.TitleFont,
		Literal = true,
		Position = UDim2.new(0, 10, 1, -36),
		Size = UDim2.new(1, -20, 0, 16),
		Text = "",
		TextColor3 = Color3.new(1, 1, 1),
		TextSize = 13,
		TextTruncate = Enum.TextTruncate.AtEnd,
		TextXAlignment = Enum.TextXAlignment.Left,
		ZIndex = 9,
		Parent = slide,
	})
	local author = Create("TextLabel", {
		Name = "Author",
		BackgroundTransparency = 1,
		FontFace = Theme.TabFont,
		Literal = true,
		Position = UDim2.new(0, 10, 1, -19),
		Size = UDim2.new(1, -20, 0, 13),
		Text = "",
		TextColor3 = Color3.new(1, 1, 1),
		TextSize = 11,
		TextTransparency = 0.3,
		TextTruncate = Enum.TextTruncate.AtEnd,
		TextXAlignment = Enum.TextXAlignment.Left,
		ZIndex = 9,
		Parent = slide,
	})
	local badge = PlayBadge(slide, Color3.fromRGB(255, 0, 51), UDim2.fromOffset(44, 30))
	badge.Position = UDim2.fromScale(0.5, 0.42)
	local button = Create("TextButton", {
		Name = "Open",
		AutoButtonColor = false,
		BackgroundTransparency = 1,
		Size = UDim2.fromScale(1, 1),
		Text = "",
		ZIndex = 9,
		Parent = slide,
	})
	local window = self.Section.Window
	window:_Connect(button.MouseEnter, function()
		Tween(badge, 0.15, { Size = UDim2.fromOffset(50, 34) })
	end)
	window:_OnLeave(button, function()
		Tween(badge, 0.2, { Size = UDim2.fromOffset(44, 30) })
	end)
	window:_Connect(button.MouseButton1Click, function()
		window.Library:Notify({ Content = CopyText(url) and "Copied! Paste it in your browser." or url, Icon = "video" })
	end)
	window:_Block(button)
	task.spawn(function()
		local ok, asset = pcall(DownloadFile, "https://i.ytimg.com/vi/" .. id .. "/hqdefault.jpg", "jpg")
		if not slide.Parent then
			return
		end
		if ok then
			thumb.Image = asset
			Tween(thumb, 0.3, { ImageTransparency = 0 })
		end
		note.Visible = not ok
		if not ok then
			Language:Write(note, Theme.SkinFailed)
		end
	end)
	task.spawn(function()
		local ok, data = pcall(function()
			return HttpService:JSONDecode(Fetch("https://www.youtube.com/oembed?format=json&url=" .. HttpService:UrlEncode(url)))
		end)
		if ok and slide.Parent and typeof(data) == "table" then
			title.Text = tostring(data.title or "")
			author.Text = tostring(data.author_name or "")
		end
	end)
end

function VideoView:_Clip(source, slide)
	local note = SlideNote(slide, "Loading...")
	local frame = Create("VideoFrame", {
		Name = "Video",
		BackgroundColor3 = Color3.new(),
		BackgroundTransparency = 1,
		Looped = true,
		Size = UDim2.fromScale(1, 1),
		Volume = 0.5,
		ZIndex = 7,
		Parent = slide,
	})
	local badge = PlayBadge(slide, Color3.new(), UDim2.fromOffset(40, 40))
	badge.BackgroundTransparency = 0.35
	badge.UICorner.CornerRadius = UDim.new(1, 0)
	badge.Visible = false
	local button = Create("TextButton", {
		Name = "Toggle",
		AutoButtonColor = false,
		BackgroundTransparency = 1,
		Size = UDim2.fromScale(1, 1),
		Text = "",
		ZIndex = 9,
		Parent = slide,
	})
	local window = self.Section.Window
	window:_Connect(button.MouseButton1Click, function()
		if frame.IsLoaded then
			frame.Playing = not frame.Playing
			badge.Visible = not frame.Playing
		end
	end)
	window:_Block(button)
	task.spawn(function()
		local ok, asset = pcall(function()
			if typeof(source) == "number" or typeof(source) == "string" and source:match("^%d+$") then
				return "rbxassetid://" .. source
			elseif typeof(source) == "string" and source:find("^https?://") then
				return DownloadFile(source)
			end
			assert(typeof(source) == "string", "Expected a video")
			return source
		end)
		if not slide.Parent then
			return
		end
		if ok then
			frame.Video = asset
			local started = os.clock()
			while slide.Parent and not frame.IsLoaded and os.clock() - started < 10 do
				task.wait(0.1)
			end
		end
		if not slide.Parent then
			return
		end
		if ok and frame.IsLoaded then
			note:Destroy()
			frame.BackgroundTransparency = 0
			badge.Visible = true
		else
			Language:Write(note, Theme.SkinFailed)
		end
	end)
end

local function Thousands(number, separator)
	local text = tostring(math.floor(tonumber(number) or 0)):reverse():gsub("(%d%d%d)", "%1" .. separator):reverse()
	return (text:gsub("^%" .. separator, ""))
end

function Section:CreateDiscord(options)
	options = table.clone(options or {})
	options.Title = options.Title or "Discord"
	local window = self.Window
	local invite = setmetatable({}, DiscordInvite)
	invite.Url = options.Invite or Theme.Discord
	invite.Code = assert(invite.Url:match("([%w%-]+)/?$"), "Expected a Discord invite")
	local banner, size = Theme.InviteBanner, Theme.InviteIcon
	local icon = self:_CreateViewRow(invite, options, Theme.InviteHeight)

	invite.Card = Create("Frame", {
		Name = "Card",
		BackgroundColor3 = Paint.Dropdown,
		BackgroundTransparency = 0.2,
		BorderSizePixel = 0,
		ClipsDescendants = true,
		Position = UDim2.fromOffset(0, Theme.RowHeight),
		Size = UDim2.new(1, 0, 0, Theme.InviteHeight),
		ZIndex = 6,
		Parent = invite.Button,
	}, {
		Create("UICorner", { CornerRadius = Paint.SectionCorner }),
	})
	invite.Banner = Create("ImageLabel", {
		Name = "Banner",
		BackgroundColor3 = Paint.AccentB,
		BorderSizePixel = 0,
		ImageTransparency = 1,
		ScaleType = Enum.ScaleType.Crop,
		Size = UDim2.new(1, 0, 0, banner),
		ZIndex = 6,
		Parent = invite.Card,
	})
	local ring = Create("Frame", {
		Name = "Icon",
		BackgroundColor3 = Paint.Dropdown,
		BorderSizePixel = 0,
		Position = UDim2.fromOffset(12, banner - size / 2),
		Size = UDim2.fromOffset(size, size),
		ZIndex = 7,
		Parent = invite.Card,
	}, {
		Create("UICorner", { CornerRadius = UDim.new(1, 0) }),
	})
	invite.Icon = Create("ImageLabel", {
		Name = "Image",
		AnchorPoint = Vector2.new(0.5, 0.5),
		BackgroundColor3 = Paint.AccentA,
		BorderSizePixel = 0,
		ImageTransparency = 1,
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.new(1, -6, 1, -6),
		ZIndex = 8,
		Parent = ring,
	}, {
		Create("UICorner", { CornerRadius = UDim.new(1, 0) }),
	})
	invite.Name = Create("TextLabel", {
		Name = "Server",
		BackgroundTransparency = 1,
		FontFace = Theme.TitleFont,
		Position = UDim2.fromOffset(12, banner + size / 2 + 6),
		Size = UDim2.new(1, -24, 0, 18),
		Text = "Loading...",
		TextColor3 = Paint.Text,
		TextSize = 15,
		TextTruncate = Enum.TextTruncate.AtEnd,
		TextXAlignment = Enum.TextXAlignment.Left,
		ZIndex = 7,
		Parent = invite.Card,
	})
	invite.Counts = {}
	local x = 12
	for _, kind in { { "Online", Color3.fromRGB(35, 165, 90) }, { "Members", Color3.fromRGB(128, 132, 142) } } do
		local holder = Create("Frame", {
			Name = kind[1],
			AutomaticSize = Enum.AutomaticSize.X,
			BackgroundTransparency = 1,
			Position = UDim2.fromOffset(x, banner + size / 2 + 28),
			Size = UDim2.fromOffset(0, 14),
			ZIndex = 7,
			Parent = invite.Card,
		}, {
			Create("UIListLayout", {
				FillDirection = Enum.FillDirection.Horizontal,
				Padding = UDim.new(0, 5),
				SortOrder = Enum.SortOrder.LayoutOrder,
				VerticalAlignment = Enum.VerticalAlignment.Center,
			}),
		})
		Create("Frame", {
			Name = "Dot",
			BackgroundColor3 = kind[2],
			BorderSizePixel = 0,
			Size = UDim2.fromOffset(8, 8),
			ZIndex = 7,
			Parent = holder,
		}, {
			Create("UICorner", { CornerRadius = UDim.new(1, 0) }),
		})
		invite.Counts[kind[1]] = Create("TextLabel", {
			Name = "Count",
			AutomaticSize = Enum.AutomaticSize.X,
			BackgroundTransparency = 1,
			FontFace = Theme.TabFont,
			LayoutOrder = 1,
			Literal = true,
			Size = UDim2.fromOffset(0, 14),
			Text = "-",
			TextColor3 = Paint.Text,
			TextSize = 12,
			TextTransparency = 0.3,
			ZIndex = 7,
			Parent = holder,
		})
		invite.Counts[kind[1] .. "Holder"] = holder
		x += 92
	end

	local join = Create("Frame", {
		Name = "Join",
		AnchorPoint = Vector2.new(1, 0),
		BackgroundColor3 = Paint.Highlight,
		BorderSizePixel = 0,
		Position = UDim2.new(1, -12, 0, banner + 8),
		Size = UDim2.fromOffset(64, 26),
		ZIndex = 7,
		Parent = invite.Card,
	}, {
		Create("UICorner", { CornerRadius = UDim.new(0, 7) }),
	})
	Accent(join, true)
	Create("TextLabel", {
		Name = "Label",
		BackgroundTransparency = 1,
		FontFace = Theme.KeyFont,
		Size = UDim2.fromScale(1, 1),
		Text = "Join",
		TextColor3 = Paint.KnobOn,
		TextSize = 13,
		ZIndex = 8,
		Parent = join,
	})
	local press = Create("TextButton", {
		Name = "Button",
		AutoButtonColor = false,
		BackgroundTransparency = 1,
		Size = UDim2.fromScale(1, 1),
		Text = "",
		ZIndex = 9,
		Parent = join,
	})
	window:_Connect(press.MouseButton1Click, function()
		local copied = CopyText(invite.Url)
		task.spawn(OpenDiscordInvite, invite.Url)
		window.Library:Notify({ Content = copied and "Link copied." or invite.Url, Icon = "chat" })
	end)
	window:_Block(press)
	window:_Connect(Language.Changed.Event, function()
		invite:_Write()
	end)

	invite:_Paint(0)
	self:_Register(invite, icon)
	task.spawn(function()
		while invite.Card.Parent do
			invite:Refresh()
			task.wait(Theme.InviteRefresh)
		end
	end)
	return invite
end

function DiscordInvite:_Write()
	local portuguese = Language.Current == "Português"
	local separator = portuguese and "." or ","
	local online, members = self.Online, self.Members
	self.Counts.Online.Text = online and Thousands(online, separator) .. " online" or "-"
	self.Counts.Members.Text = members and Thousands(members, separator) .. (portuguese and " membros" or " members") or "-"
	task.defer(function()
		local holder = self.Counts.OnlineHolder
		if holder.Parent then
			self.Counts.MembersHolder.Position = UDim2.fromOffset(12 + holder.AbsoluteSize.X / self.Section.Window:_Unit() + 14, holder.Position.Y.Offset)
		end
	end)
end

function DiscordInvite:Refresh()
	local ok, data = pcall(function()
		return HttpService:JSONDecode(Fetch("https://discord.com/api/v10/invites/" .. self.Code .. "?with_counts=true"))
	end)
	if not self.Card.Parent then
		return
	end
	local guild = ok and typeof(data) == "table" and data.guild
	if typeof(guild) ~= "table" then
		if not self.Loaded then
			Language:Write(self.Name, "Couldn't load this server.")
		end
		return
	end
	Language:Write(self.Name, tostring(guild.name or ""), true)
	self.Online, self.Members = data.approximate_presence_count, data.approximate_member_count
	self:_Write()
	if self.Loaded then
		return
	end
	self.Loaded = true
	local cdn = "https://cdn.discordapp.com/"
	for _, image in {
		{ self.Icon, guild.icon and cdn .. "icons/" .. guild.id .. "/" .. guild.icon .. ".png?size=128" },
		{ self.Banner, guild.banner and cdn .. "banners/" .. guild.id .. "/" .. guild.banner .. ".png?size=600"
			or guild.splash and cdn .. "splashes/" .. guild.id .. "/" .. guild.splash .. ".png?size=600" },
	} do
		if image[2] then
			task.spawn(function()
				local found, asset = pcall(DownloadFile, image[2], "png")
				if found and image[1].Parent then
					image[1].Image = asset
					Tween(image[1], 0.3, { ImageTransparency = 0 })
				end
			end)
		end
	end
end

local function Draggable(library, handle, frame, clicked)
	local held, start, origin, moved
	table.insert(library.Connections, handle.InputBegan:Connect(function(input)
		if not held and IsPointer(input) then
			held, start, origin, moved = input, input.Position, Offset(frame), false
		end
	end))
	table.insert(library.Connections, UserInputService.InputChanged:Connect(function(input)
		if not held or input ~= held and not (input.UserInputType == Enum.UserInputType.MouseMovement and held.UserInputType == Enum.UserInputType.MouseButton1) then
			return
		end
		local delta = Vector2.new(input.Position.X - start.X, input.Position.Y - start.Y)
		moved = moved or delta.Magnitude > 6
		if moved then
			local position = ClampPosition(origin + delta, frame.AbsoluteSize, library:Bounds())
			frame.Position = UDim2.fromOffset(math.round(position.X), math.round(position.Y))
		end
	end))
	table.insert(library.Connections, UserInputService.InputEnded:Connect(function(input)
		if held and (input == held or input.UserInputType == held.UserInputType and input.UserInputType ~= Enum.UserInputType.Touch) then
			held = nil
			if not moved and clicked then
				clicked()
			end
		end
	end))
end

function Library:_BuildInfo()
	self.InfoEnabled = true
	self.InfoRows = {}
	self.Info = Create("Frame", {
		Name = "Functions",
		Active = true,
		AutomaticSize = Enum.AutomaticSize.Y,
		BackgroundColor3 = Paint.Panel,
		BackgroundTransparency = Theme.NoteTransparency,
		BorderSizePixel = 0,
		Position = UDim2.fromOffset(Theme.NoteMargin, 140),
		Size = UDim2.fromOffset(Theme.InfoWidth, 0),
		Visible = false,
		ZIndex = Theme.NoteLayer,
		Parent = self.Gui,
	}, {
		Create("UICorner", { CornerRadius = Paint.OptionsCorner }),
		Create("UIShadow", {
			Color = Paint.Shadow,
			Transparency = Theme.NoteShadow,
			BlurRadius = UDim.new(0, Theme.NoteShadowBlur),
		}),
		Create("UIScale", { Scale = self.Fit }),
		Create("UIPadding", {
			PaddingTop = UDim.new(0, 10),
			PaddingBottom = UDim.new(0, 10),
			PaddingLeft = UDim.new(0, 12),
			PaddingRight = UDim.new(0, 12),
		}),
		Create("UIListLayout", {
			Padding = UDim.new(0, 4),
			SortOrder = Enum.SortOrder.LayoutOrder,
		}),
	})
	local header = Create("Frame", {
		Name = "Header",
		BackgroundTransparency = 1,
		LayoutOrder = 0,
		Size = UDim2.new(1, 0, 0, 20),
		ZIndex = Theme.NoteLayer + 1,
		Parent = self.Info,
	})
	local logo = BrandImage()
	if logo then
		Create("ImageLabel", {
			Name = "Logo",
			AnchorPoint = Vector2.new(0, 0.5),
			BackgroundTransparency = 1,
			Image = logo,
			Position = UDim2.fromScale(0, 0.5),
			ScaleType = Enum.ScaleType.Fit,
			Size = UDim2.fromOffset(16, 16),
			ZIndex = Theme.NoteLayer + 1,
			Parent = header,
		})
	end
	Create("TextLabel", {
		Name = "Title",
		BackgroundTransparency = 1,
		FontFace = Theme.TitleFont,
		Position = UDim2.fromOffset(logo and 22 or 0, 0),
		Size = UDim2.new(1, logo and -22 or 0, 1, 0),
		Text = "Functions",
		TextColor3 = Paint.Text,
		TextSize = 13,
		TextXAlignment = Enum.TextXAlignment.Left,
		ZIndex = Theme.NoteLayer + 1,
		Parent = header,
	})
	local line = Create("Frame", {
		Name = "Line",
		BackgroundColor3 = Paint.Highlight,
		BorderSizePixel = 0,
		LayoutOrder = 1,
		Size = UDim2.new(1, 0, 0, 2),
		ZIndex = Theme.NoteLayer + 1,
		Parent = self.Info,
	}, {
		Create("UICorner", { CornerRadius = UDim.new(1, 0) }),
	})
	Accent(line, true)
	self.InfoEmpty = Create("TextLabel", {
		Name = "Empty",
		BackgroundTransparency = 1,
		FontFace = Theme.TabFont,
		LayoutOrder = 2,
		Size = UDim2.new(1, 0, 0, Theme.InfoRow),
		Text = "Nothing is on yet.",
		TextColor3 = Paint.Text,
		TextSize = 12,
		TextTransparency = Theme.DashLabelDim,
		TextXAlignment = Enum.TextXAlignment.Left,
		ZIndex = Theme.NoteLayer + 1,
		Parent = self.Info,
	})
	Draggable(self, self.Info, self.Info)
end

function Library:_InfoRow(index)
	local frame = Create("Frame", {
		Name = "Function",
		BackgroundTransparency = 1,
		LayoutOrder = 2 + index,
		Size = UDim2.new(1, 0, 0, Theme.InfoRow),
		ZIndex = Theme.NoteLayer + 1,
		Parent = self.Info,
	})
	local dot = Create("Frame", {
		Name = "Dot",
		AnchorPoint = Vector2.new(0, 0.5),
		BackgroundColor3 = Paint.Highlight,
		BorderSizePixel = 0,
		Position = UDim2.fromScale(0, 0.5),
		Size = UDim2.fromOffset(6, 6),
		ZIndex = Theme.NoteLayer + 1,
		Parent = frame,
	}, {
		Create("UICorner", { CornerRadius = UDim.new(1, 0) }),
	})
	Accent(dot, true)
	local label = Create("TextLabel", {
		Name = "Title",
		BackgroundTransparency = 1,
		FontFace = Theme.TabFont,
		Position = UDim2.fromOffset(14, 0),
		Size = UDim2.new(1, -14, 1, 0),
		Text = "",
		TextColor3 = Paint.Text,
		TextSize = 12,
		TextTruncate = Enum.TextTruncate.AtEnd,
		TextXAlignment = Enum.TextXAlignment.Left,
		ZIndex = Theme.NoteLayer + 1,
		Parent = frame,
	})
	return { Frame = frame, Label = label }
end

function Library:_RefreshInfo()
	local info = self.Info
	if not info or self.Destroyed then
		return
	end
	local hidden = #self.Windows > 0
	local names = {}
	for _, window in self.Windows do
		hidden = hidden and window.Concealed == true
		for _, entry in window.SearchItems or {} do
			local item = entry.Component
			if item and getmetatable(item) == Toggle and item.Value then
				table.insert(names, Language:Source(item.Title))
			end
		end
	end
	for i, name in names do
		local row = self.InfoRows[i] or self:_InfoRow(i)
		self.InfoRows[i] = row
		Language:Write(row.Label, name)
		row.Frame.Visible = true
	end
	for i = #names + 1, #self.InfoRows do
		self.InfoRows[i].Frame.Visible = false
	end
	self.InfoEmpty.Visible = #names == 0
	local show = hidden and self.InfoEnabled
	if show and not info.Visible then
		info.Visible = true
		info.UIScale.Scale = self.Fit * 0.85
		Tween(info.UIScale, 0.3, { Scale = self.Fit }, Enum.EasingStyle.Back)
	elseif not show then
		info.Visible = false
	end
end

function Library:SetFunctionsInfo(state)
	self.InfoEnabled = state ~= false
	self:_RefreshInfo()
end

function Library:_BuildMobile()
	self.Mobile = Create("ImageButton", {
		Name = "Open",
		AutoButtonColor = false,
		BackgroundColor3 = Paint.Panel,
		BackgroundTransparency = 0.1,
		Image = "",
		Position = UDim2.fromOffset(Theme.NoteMargin, 70),
		Size = UDim2.fromOffset(Theme.MobileSize, Theme.MobileSize),
		Visible = UserInputService.TouchEnabled,
		ZIndex = Theme.NoteLayer + 2,
		Parent = self.Gui,
	}, {
		Create("UICorner", { CornerRadius = UDim.new(1, 0) }),
		Create("UIScale", { Scale = self.Fit }),
	})
	Accent(Create("UIStroke", { Color = Paint.Highlight, Thickness = 1.5, Parent = self.Mobile }), true)
	local logo = BrandImage()
	if logo then
		Create("ImageLabel", {
			Name = "Logo",
			AnchorPoint = Vector2.new(0.5, 0.5),
			BackgroundTransparency = 1,
			Image = logo,
			Position = UDim2.fromScale(0.5, 0.5),
			ScaleType = Enum.ScaleType.Fit,
			Size = UDim2.fromScale(0.62, 0.62),
			ZIndex = Theme.NoteLayer + 3,
			Parent = self.Mobile,
		})
	else
		Create("TextLabel", {
			Name = "Logo",
			BackgroundTransparency = 1,
			FontFace = Theme.TitleFont,
			Literal = true,
			Size = UDim2.fromScale(1, 1),
			Text = "A",
			TextColor3 = Paint.Text,
			TextSize = 20,
			ZIndex = Theme.NoteLayer + 3,
			Parent = self.Mobile,
		})
	end
	Draggable(self, self.Mobile, self.Mobile, function()
		self:_ToggleVisible()
	end)
end

function Library:SetMobileButton(state)
	self.Mobile.Visible = state == true
end

Lock.Extend(Tab, function(tab)
	return tab.Window, tab.Page
end)
Lock.Extend(Section, function(section)
	return section.Window, section.Frame
end)
for _, class in { Toggle, Button, Input, Progress, Comment, UpdateLog, Slider, Dropdown, KeyBind, ColorPicker, BodySelector, SkinChanger, Esp, ImageView, VideoView, DiscordInvite } do
	Lock.Extend(class, function(item)
		return item.Section.Window, item.Button
	end)
end
for _, name in { "Toggle", "Button", "Input", "ProgressBar", "Comment", "UpdateLog", "Slider", "Dropdown", "KeyBind", "ColorPicker", "BodySelector", "SkinChanger", "ESP", "Image", "Video", "Discord" } do
	local create = Section["Create" .. name]
	Section["Create" .. name] = function(self, options)
		local item = create(self, options)
		Lock.Apply(item, options)
		return item
	end
end

Esp._LockView, Esp._UnlockView = Esp.Lock, Esp.Unlock

function Esp:Lock(message)
	self:_LockView(message)
	for _, toggle in self.Toggles do
		toggle:Lock(false)
	end
end

function Esp:Unlock()
	self:_UnlockView()
	for _, toggle in self.Toggles do
		toggle:Unlock()
	end
end

function Window:_RefreshLocks(delay, root)
	for _, lock in self.Locks do
		if not root or lock.Stale and (lock.Target == root or lock.Target:IsDescendantOf(root)) then
			lock:_Refresh(delay)
		end
	end
end

function Window:SetVisible(state)
	if self.Closing or state == not self.Concealed then
		return
	end
	self.Concealed = not state
	self.Library:_RefreshInfo()
	if self.Opening then
		self.Frame.Visible = state
		return
	end
	self:_Settle()
end

function Window:_Settle()
	if not self.Concealed then
		self.Frame.Visible = true
		Tween(self.Scale, Theme.DockTime, { Scale = self.Library.Fit }, Enum.EasingStyle.Back)
		return
	end
	if self.SearchBox then
		self.SearchBox:ReleaseFocus()
		self:_CloseSuggestions()
	else
		self.Box:ReleaseFocus()
	end
	self:_CloseDropdown()
	Tween(self.Scale, Theme.DockTime, { Scale = 0 }, Enum.EasingStyle.Back, Enum.EasingDirection.In).Completed:Connect(function(result)
		if result == Enum.PlaybackState.Completed and self.Concealed then
			self.Frame.Visible = false
			table.clear(self.Blockers)
		end
	end)
end

function Window:Destroy()
	for _, conn in self.Connections do
		conn:Disconnect()
	end
	table.clear(self.Connections)
	table.clear(self.Blockers)
	self.Frame:Destroy()
	local list = self.Library.Windows
	local index = table.find(list, self)
	if index then
		table.remove(list, index)
	end
	self.Library:_RefreshInfo()
end

function Library:_ToggleVisible()
	local shown = false
	for _, window in self.Windows do
		if window.Binding then
			return
		end
		shown = shown or not window.Concealed
	end
	for _, window in self.Windows do
		window:SetVisible(not shown)
	end
end

function Library:SetStreamMode(state)
	state = state == true
	if state == self.StreamMode then
		return
	end
	self.StreamMode = state
	if state then
		local box = UserInputService:GetFocusedTextBox()
		if box and box:IsDescendantOf(self.Gui) then
			box:ReleaseFocus()
		end
	end
	self.Gui.Enabled = not state
	for _, window in self.Windows do
		table.clear(window.Blockers)
	end
	for _, callback in self.StreamCallbacks do
		task.spawn(callback, state)
	end
end

function Library:OnStreamMode(callback)
	assert(typeof(callback) == "function", "Expected a stream mode callback")
	table.insert(self.StreamCallbacks, callback)
	task.spawn(callback, self.StreamMode)
end

function Library:Notify(options)
	options = options or {}
	local note = setmetatable({ Library = self }, Notification)
	local found, icon = pcall(ResolveIcon, options.Icon)
	icon = found and icon or nil
	local pad, size = Theme.NotePadding, Theme.NoteIcon
	note.Left = pad + (icon and size + Theme.RowIconGap or 0)

	note.Frame = Create("Frame", {
		Name = "Notification",
		AnchorPoint = Vector2.new(1, 1),
		BackgroundColor3 = Paint.Panel,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ZIndex = Theme.NoteLayer,
		Parent = self.Gui,
	}, {
		Create("UICorner", { CornerRadius = Paint.OptionsCorner }),
		Create("UIShadow", {
			Color = Paint.Shadow,
			Transparency = 1,
			BlurRadius = UDim.new(0, Theme.NoteShadowBlur),
			Offset = UDim2.fromOffset(0, 4),
		}),
		Create("UIScale", { Scale = self.Fit }),
	})
	note.Scale = note.Frame.UIScale
	if icon then
		note.Icon = Create("ImageLabel", {
			Name = "Icon",
			AnchorPoint = Vector2.new(0, 0.5),
			BackgroundTransparency = 1,
			Position = UDim2.new(0, pad, 0.5, 0),
			Size = UDim2.fromOffset(size, size),
			ScaleType = Enum.ScaleType.Fit,
			Image = icon.Image,
			ImageRectOffset = icon.ImageRectOffset or Vector2.zero,
			ImageRectSize = icon.ImageRectSize or Vector2.zero,
			ImageTransparency = 1,
			ZIndex = Theme.NoteLayer + 1,
			Parent = note.Frame,
		})
		note.Gradient = Accent(note.Icon, true)
	end
	note.Label = Create("TextLabel", {
		Name = "Content",
		AnchorPoint = Vector2.new(0, 0.5),
		BackgroundTransparency = 1,
		Position = UDim2.new(0, note.Left, 0.5, 0),
		Size = UDim2.fromOffset(note:_Room(), 1000),
		FontFace = Theme.TabFont,
		Text = tostring(options.Content or ""),
		TextColor3 = Paint.Text,
		TextSize = Theme.NoteTextSize,
		TextTransparency = 1,
		TextWrapped = true,
		TextXAlignment = Enum.TextXAlignment.Left,
		ZIndex = Theme.NoteLayer + 1,
		Parent = note.Frame,
	})

	table.insert(self.Notes, note)
	if #self.Notes > Theme.NoteLimit then
		self.Notes[1]:Close()
	end
	note:_Measure()
	note.Frame.Position = UDim2.new(1, (note.Frame.Size.X.Offset + Theme.NoteMargin) * self.Fit, 1, -Theme.NoteMargin * self.Fit)
	self:_StackNotes()
	note.Label:GetPropertyChangedSignal("TextBounds"):Connect(function()
		note:_Measure()
		self:_StackNotes()
	end)
	note:_Fade(0, Enum.EasingDirection.Out)
	task.delay(tonumber(options.Duration) or Theme.NoteTime, function()
		note:Close()
	end)
	return note
end

function Library:_StackNotes()
	local offset = Theme.NoteMargin * self.Fit
	for i = #self.Notes, 1, -1 do
		local frame = self.Notes[i].Frame
		Tween(frame, Theme.NoteSlide, { Position = UDim2.new(1, -Theme.NoteMargin * self.Fit, 1, -offset) })
		offset += (frame.Size.Y.Offset + Theme.NoteGap) * self.Fit
	end
end

function Notification:_Room()
	return math.min(Theme.NoteWidth, self.Library:Bounds().X / self.Library.Fit - Theme.NoteMargin * 2) - self.Left - Theme.NotePadding
end

function Notification:_Measure()
	local bounds = self.Label.TextBounds / self.Scale.Scale
	local height = math.max(math.ceil(bounds.Y), Theme.NoteIcon)
	self.Label.Size = UDim2.fromOffset(self:_Room(), height)
	self.Frame.Size = UDim2.fromOffset(self.Left + math.ceil(bounds.X) + Theme.NotePadding, height + Theme.NotePadding * 2)
end

function Notification:_Fade(hidden, direction)
	local style = Enum.EasingStyle.Quint
	local time = Theme.NoteSlide
	Tween(self.Frame, time, { BackgroundTransparency = hidden + (1 - hidden) * Theme.NoteTransparency }, style, direction)
	Tween(self.Frame.UIShadow, time, { Transparency = hidden + (1 - hidden) * Theme.NoteShadow }, style, direction)
	if self.Icon then
		Tween(self.Icon, time, { ImageTransparency = hidden }, style, direction)
	end
	return Tween(self.Label, time, { TextTransparency = hidden }, style, direction)
end

function Notification:Close()
	if self.Closed then
		return
	end
	self.Closed = true
	local library, frame = self.Library, self.Frame
	local index = table.find(library.Notes, self)
	if index then
		table.remove(library.Notes, index)
	end
	if not frame.Parent then
		return
	end
	library:_StackNotes()
	local position = frame.Position
	Tween(frame, Theme.NoteSlide, { Position = UDim2.new(1, (frame.Size.X.Offset + Theme.NoteMargin) * library.Fit, 1, position.Y.Offset) }, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
	self:_Fade(1, Enum.EasingDirection.In).Completed:Once(function()
		if self.Gradient then
			Gradients[self.Gradient] = nil
		end
		frame:Destroy()
	end)
end

function Library:SetLanguage(name)
	Language:Set(name)
end

function Library:AddTranslations(phrases)
	for source, text in phrases do
		Language:Add(source, text, true)
	end
	Language:Refresh()
end

function Window:_Invite(link)
	link = link or Theme.Discord
	local copied = CopyText(link)
	if not self.OpeningInvite then
		self.OpeningInvite = true
		task.spawn(function()
			OpenDiscordInvite(link)
			task.wait(Theme.InviteCooldown)
			self.OpeningInvite = false
		end)
	end
	return copied
end

local KeyScreen = setmetatable({}, { __index = Window })
KeyScreen.__index = KeyScreen

function KeyScreen:_AddSearchItem(item)
	table.insert(self.SearchItems, item)
end

function KeyScreen:_Box(name, position, size)
	local box = Create("Frame", {
		Name = name,
		BackgroundColor3 = Paint.Highlight,
		BackgroundTransparency = Theme.KeyBox,
		BorderSizePixel = 0,
		Position = position,
		Size = size,
		ZIndex = 5,
		Parent = self.Frame,
	}, {
		Create("UICorner", { CornerRadius = Paint.SearchCorner }),
	})
	return box
end

function KeyScreen:_Icon(name, parent, position, color)
	return Create("ImageLabel", {
		Name = "Icon",
		AnchorPoint = Vector2.new(0, 0.5),
		BackgroundTransparency = 1,
		ImageContent = PathIcon(name, Theme.KeyIcon) or Content.none,
		ImageColor3 = color,
		ImageTransparency = 1,
		Position = position,
		Size = UDim2.fromOffset(Theme.KeyIcon, Theme.KeyIcon),
		ZIndex = 7,
		Parent = parent,
	})
end

function KeyScreen:_Button(text, icon, position, size, callback)
	local entry = { Hovered = false }
	entry.Frame = Create("Frame", {
		Name = text,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Position = position,
		Size = size,
		ZIndex = 5,
		Parent = self.Frame,
	}, {
		Create("UICorner", { CornerRadius = Paint.SearchCorner }),
	})
	Accent(entry.Frame, true)
	entry.Glow = Create("Frame", {
		Name = "Glow",
		BackgroundColor3 = Color3.new(1, 1, 1),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Size = UDim2.fromScale(1, 1),
		ZIndex = 6,
		Parent = entry.Frame,
	}, {
		Create("UICorner", { CornerRadius = Paint.SearchCorner }),
	})
	local content = Create("Frame", {
		Name = "Content",
		BackgroundTransparency = 1,
		Size = UDim2.fromScale(1, 1),
		ZIndex = 7,
		Parent = entry.Frame,
	}, {
		Create("UIListLayout", {
			FillDirection = Enum.FillDirection.Horizontal,
			HorizontalAlignment = Enum.HorizontalAlignment.Center,
			VerticalAlignment = Enum.VerticalAlignment.Center,
			Padding = UDim.new(0, Theme.KeyIconGap),
			SortOrder = Enum.SortOrder.LayoutOrder,
		}),
	})
	entry.Icon = self:_Icon(icon, content, UDim2.new(), Paint.KnobOn)
	entry.Label = Create("TextLabel", {
		Name = "Label",
		AutomaticSize = Enum.AutomaticSize.X,
		BackgroundTransparency = 1,
		Size = UDim2.fromScale(0, 1),
		LayoutOrder = 1,
		FontFace = Theme.KeyFont,
		Text = text,
		TextColor3 = Paint.KnobOn,
		TextSize = Theme.KeyTextSize,
		TextTransparency = 1,
		ZIndex = 7,
		Parent = content,
	})
	entry.Button = Create("TextButton", {
		Name = "Button",
		BackgroundTransparency = 1,
		Size = UDim2.fromScale(1, 1),
		Text = "",
		AutoButtonColor = false,
		ZIndex = 8,
		Parent = entry.Frame,
	})
	self:_Connect(entry.Button.MouseEnter, function()
		entry.Hovered = true
		self:_PaintButton(entry, 0.15)
	end)
	self:_OnLeave(entry.Button, function()
		entry.Hovered = false
		self:_PaintButton(entry, 0.25)
	end)
	self:_Connect(entry.Button.MouseButton1Click, callback)
	self:_Block(entry.Button)
	table.insert(self.Actions, entry)
	return entry
end

function KeyScreen:_PaintButton(entry, time)
	Tween(entry.Frame, time, { BackgroundTransparency = 0 })
	Tween(entry.Glow, time, { BackgroundTransparency = entry.Hovered and Theme.KeyHover or 1 })
	Tween(entry.Label, time, { TextTransparency = 0 })
	Tween(entry.Icon, time, { ImageTransparency = 0 })
end

function KeyScreen:_Paint(time)
	for _, entry in self.Actions do
		self:_PaintButton(entry, time)
	end
	Tween(self.Box, time, { TextTransparency = self.Box.Text == "" and Theme.KeyHint or 0 })
	Tween(self.CloseButton.Icon, time, { ImageTransparency = self.CloseButton.Hovered and 1 or Theme.ButtonIdle, Position = self.CloseButton.Rest })
	Tween(self.LockIcon, time, { ImageTransparency = Theme.KeyIdle })
	for _, selector in self.Selectors do
		selector:_Paint(time)
		selector:_Refresh(time)
	end
end

function KeyScreen:_Say(text)
	self.Library:Notify({ Content = text })
end

function KeyScreen:_Guide(text, link)
	link = link or Theme.Discord
	local copied = self:_Invite(link)
	self:_Say(copied and text or "Join our Discord: " .. link:gsub("^https?://", ""))
end

function KeyScreen:_Check(key)
	if self.Verify then
		local ok, valid = pcall(self.Verify, key)
		return ok and valid == true
	end
	return table.find(self.Keys, key) ~= nil
end

function KeyScreen:Submit()
	if self.Checking or self.Closing or self.Opening then
		return
	end
	local key = self.Box.Text:match("^%s*(.-)%s*$")
	if key == "" then
		self:_Say("Type your key in the box first.")
		return
	end

	self.Checking = true
	Language:Write(self.SubmitButton.Label, "Checking...")
	local valid = self:_Check(key)
	if not self.Frame.Parent or self.Closing then
		return
	end
	Language:Write(self.SubmitButton.Label, "Submit")
	if not valid then
		self.Checking = false
		self:_Say("This key is not valid. Check it and try again.")
		return
	end
	self:_Say("Key accepted.")
	task.delay(Theme.KeyDelay, function()
		self:_Leave(true)
	end)
end

function KeyScreen:Close()
	self:_Leave(false)
end

function KeyScreen:_Leave(accepted)
	if self.Closing or not self.Frame.Parent then
		return
	end
	self.Closing = true
	self.Box:ReleaseFocus()
	self:_CloseDropdown()
	local frame = self.Frame
	local center = frame.AbsolutePosition - self.Library.Gui.AbsolutePosition + frame.AbsoluteSize / 2
	frame.AnchorPoint = Vector2.new(0.5, 0.5)
	frame.Position = UDim2.fromOffset(math.floor(center.X), math.floor(center.Y))
	Tween(self.Shadow, 0.25, { Transparency = 1 })
	Tween(frame, 0.3, { BackgroundTransparency = 1 })
	Tween(self.Scale, 0.35, { Scale = 0 }, Enum.EasingStyle.Back, Enum.EasingDirection.In).Completed:Connect(function()
		local library = self.Library
		self:Destroy()
		if accepted then
			if typeof(self.Callback) == "function" then
				task.spawn(self.Callback)
			end
		elseif #library.Windows == 0 then
			library:Destroy()
		end
	end)
end

function KeyScreen:_Open()
	local info = TweenInfo.new(Theme.OpenTime, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
	TweenService:Create(self.Frame, info, { BackgroundTransparency = Theme.BackgroundTransparency }):Play()
	TweenService:Create(self.Shadow, info, { Transparency = Theme.ShadowTransparency }):Play()
	task.delay(Theme.OpenTime * 0.35, function()
		if self.Frame.Parent and not self.Closing then
			self.Logo:Show()
			self:_Paint(0.4)
		end
	end)
	local scale = TweenService:Create(self.Scale, TweenInfo.new(Theme.OpenTime, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = self.Library.Fit })
	scale.Completed:Connect(function()
		if not self.Frame.Parent then
			return
		end
		local corner = self.Frame.AbsolutePosition - self.Library.Gui.AbsolutePosition
		self.Frame.AnchorPoint = Vector2.zero
		self.Frame.Position = UDim2.fromOffset(math.floor(corner.X), math.floor(corner.Y))
		self.Opening = false
		if self.Scale.Scale ~= self.Library.Fit then
			self:_Refit(self.Library.View, self.Library.Fit)
		end
	end)
	scale:Play()
end

function KeyScreen:_Selector(title, icon, order, options)
	local size = Theme.KeyRow
	local box = self:_Box(title, UDim2.fromOffset(Theme.KeyMargin + (size + Theme.KeyGap) * order, (Theme.KeyHeader - size) / 2), UDim2.fromOffset(size, size))
	local section = setmetatable({
		Window = self,
		Frame = box,
		Items = {},
		Tab = { Window = self, Title = { Text = "Key" }, Container = self.Frame },
	}, Section)
	options.Title = ""
	local selector = section:CreateDropdown(options)
	selector.Icon = self:_Icon(icon, box, UDim2.new(0, (size - Theme.KeyIcon) / 2, 0.5, 0), Paint.Text)
	selector.Button.Size = UDim2.fromScale(1, 1)
	selector.Labels.Visible = false
	selector.Arrow.Visible = false
	selector._Paint = function(dropdown, time)
		Tween(dropdown.Icon, time, { ImageTransparency = (dropdown.Opened or dropdown.Hovered) and 0 or Theme.KeyIdle })
	end
	selector._Place = function(dropdown)
		local corner = box.Position
		dropdown.Popup.Position = UDim2.fromOffset(corner.X.Offset, corner.Y.Offset + box.Size.Y.Offset + 4)
	end
	table.insert(self.Selectors, selector)
	return selector
end

function KeyScreen:_Build()
	self.Selector = self:_Selector("Language", "Translate", 0, {
		Options = Language.List,
		Default = Language.Current,
		Callback = function(value)
			Language:Set(value)
		end,
	})
	self:_Connect(Language.Changed.Event, function()
		self.Selector:Set(Language.Current)
	end)
	self.CloseButton = self:_HeaderButton(self.Frame, "Close", "Close", 1, "Danger")
	self.CloseButton.Button.Position = UDim2.new(1, -Theme.KeyMargin + (Theme.ButtonSize - Theme.ButtonIcon) / 2 - Theme.ButtonSize, 0, (Theme.KeyHeader - Theme.ButtonSize) / 2)
	self:_Connect(self.CloseButton.Button.MouseButton1Click, function()
		self:Close()
	end)

	local margin, height = Theme.KeyMargin, Theme.KeyRow
	local y = Theme.KeyHeader + Theme.HeaderHeight + Theme.KeyGap
	local wide = UDim2.new(1, -margin * 2, 0, height)
	self.Field = self:_Box("Field", UDim2.fromOffset(margin, y), wide)
	self.LockIcon = self:_Icon("Lock", self.Field, UDim2.new(0, Theme.KeyPadding, 0.5, 0), Paint.Text)
	local left = Theme.KeyPadding + Theme.KeyIcon + Theme.KeyIconGap
	self.Box = Create("TextBox", {
		Name = "Box",
		BackgroundTransparency = 1,
		ClearTextOnFocus = false,
		ClipsDescendants = true,
		FontFace = Theme.TabFont,
		PlaceholderText = "Enter your key...",
		PlaceholderColor3 = Paint.Text,
		Position = UDim2.fromOffset(left, 0),
		Size = UDim2.new(1, -left - Theme.KeyPadding, 1, 0),
		Text = "",
		TextColor3 = Paint.Text,
		TextSize = Theme.KeyTextSize,
		TextTransparency = 1,
		TextXAlignment = Enum.TextXAlignment.Left,
		ZIndex = 7,
		Parent = self.Field,
	})
	self:_Block(self.Box)
	self:_Connect(self.Box:GetPropertyChangedSignal("Text"), function()
		Tween(self.Box, 0.1, { TextTransparency = self.Box.Text == "" and Theme.KeyHint or 0 })
	end)
	self:_Connect(self.Box.FocusLost, function(entered)
		if entered then
			self:Submit()
		end
	end)

	y += height + Theme.KeyGap
	self.SubmitButton = self:_Button("Submit", "Send", UDim2.fromOffset(margin, y), wide, function()
		self:Submit()
	end)
	y += height + Theme.KeyGap
	local half = UDim2.new(0.5, -margin - Theme.KeyGap / 2, 0, height)
	self.BuyButton = self:_Button("Buy", "Cart", UDim2.fromOffset(margin, y), half, function()
		self:_Guide("You can buy your key on our Discord. I copied the link for you.")
	end)
	self.GetButton = self:_Button("Get Key", "Key", UDim2.new(0.5, Theme.KeyGap / 2, 0, y), half, function()
		self:_Guide("You can get your key on our Discord. I copied the link for you.", self.KeyLink)
	end)
	return y + height + margin
end

function Library:CreateKeySystem(options)
	options = options or {}
	local keys = typeof(options.Keys) == "table" and table.clone(options.Keys) or {}
	if options.Key ~= nil then
		table.insert(keys, options.Key)
	end
	assert(typeof(options.Verify) == "function" or #keys > 0, "Expected a Key, Keys or Verify function")

	local view = self:Bounds()
	local screen = setmetatable({}, KeyScreen)
	screen.Library = self
	screen.Keys = keys
	screen.Verify = options.Verify
	screen.KeyLink = options.KeyLink or Theme.KeyLink
	screen.Callback = options.Callback
	screen.Connections = {}
	screen.SearchItems = {}
	screen.Blockers = {}
	screen.Hovers = {}
	screen.Actions = {}
	screen.Selectors = {}
	screen.Tabs = {}
	screen.Opening = true

	local width = math.min(Theme.KeyWidth, math.floor(view.X / self.Fit - Theme.KeyMargin * 2))
	screen.Frame = Create("Frame", {
		Name = "KeySystem",
		Active = true,
		AnchorPoint = Vector2.new(0.5, 0.5),
		BackgroundColor3 = Paint.Background,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Position = UDim2.fromOffset(math.floor(view.X / 2), math.floor(view.Y / 2)),
		Size = UDim2.fromOffset(width, 0),
		ZIndex = 2,
		Parent = self.Gui,
	}, {
		Create("UICorner", { CornerRadius = UDim.new(0, Theme.Corner) }),
		Create("UIShadow", {
			Color = Paint.Shadow,
			Transparency = 1,
			BlurRadius = UDim.new(0, Theme.ShadowBlur),
		}),
		Create("UIScale", { Scale = 0.88 * self.Fit }),
	})
	screen.Shadow = screen.Frame.UIShadow
	screen.Scale = screen.Frame.UIScale
	screen.Sidebar = Create("Frame", {
		Name = "Brand",
		AnchorPoint = Vector2.new(0.5, 0),
		BackgroundTransparency = 1,
		Position = UDim2.new(0.5, 0, 0, Theme.KeyHeader),
		Size = UDim2.fromOffset(Theme.SidebarWidth, Theme.HeaderHeight),
		ZIndex = 4,
		Parent = screen.Frame,
	})
	screen.Logo = Logo.new(screen, options.Title or Theme.TitleText, options)
	screen.Frame.Size = UDim2.fromOffset(width, screen:_Build())
	screen:_BindDrag()
	table.insert(self.Windows, screen)
	screen:_Open()
	return screen
end

function Library:Destroy()
	if self.Destroyed then
		return
	end
	self.Destroyed = true
	self.StreamInput:Disconnect()
	self.KeyChanged:Destroy()
	for _, connection in self.Connections do
		connection:Disconnect()
	end
	for i = #self.Windows, 1, -1 do
		self.Windows[i]:Destroy()
	end
	if self.Cursor then
		self.Cursor:Destroy()
		self.Cursor = nil
	end
	self.Gui:Destroy()
	table.clear(Painted.List)
	table.clear(Painted.Accents)
	if GradientLoop then
		GradientLoop:Disconnect()
		GradientLoop = nil
	end
end

return Library.new()
