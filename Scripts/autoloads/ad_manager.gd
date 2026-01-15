extends Node

const app_debug_id := "ca-app-pub-3940256099942544~3347511713"
const app_real_id := "ca-app-pub-1719015432120895~4290192238"

const interstitial_debug_id := "ca-app-pub-3940256099942544/1033173712"
const interstitial_real_id := "ca-app-pub-3940256099942544/1033173712"

const rewarded_debug_id := "ca-app-pub-3940256099942544/5224354917"
const rewarded_real_id := "ca-app-pub-3940256099942544/5224354917"

@onready var AdMobNode : Admob = $AdMobNode

var _is_initialized := false

var _interstitial_is_loading := false
var _rewarded_is_loading := false

@onready var AdTimer  : Timer = $AdTimer

func _ready() -> void:
	print("AdManager started")
	AdMobNode.initialize()
	
	AdTimer.one_shot = true

func _process(delta: float) -> void:
	if not _is_initialized:
		return
	
	if not _interstitial_is_loading:
		load_interstitial()
	
	if not _rewarded_is_loading:
		load_rewarded()

# initialization
func _on_admob_initialization_completed(status_data: InitializationStatus) -> void:
	print("AdMob initialized: ", status_data)
	_is_initialized = true
	pass

# interstitial
func load_interstitial() -> void:
	if not _is_initialized:
		print("cannot load interstitial")
		return
	
	if AdMobNode.is_interstitial_ad_loaded():
		return
	
	print("loading interstitial")
	_interstitial_is_loading = true
	AdMobNode.load_interstitial_ad()

func show_interstitial() -> void:
	if not _is_initialized:
		print("cannot show interstitial")
		return
	
	if AdMobNode.is_interstitial_ad_loaded():
		print("showing interstitial")
		AdMobNode.show_interstitial_ad()
	else:
		print("interstitial not ready")
		load_interstitial()
	pass

func _on_admob_interstitial_ad_loaded(ad_id: String, response_info: ResponseInfo) -> void:
	print('interstitial_ad_loaded: ', response_info)
	_interstitial_is_loading = false
	pass

func _on_admob_interstitial_ad_failed_to_load(ad_id: String, error_data: LoadAdError) -> void:
	print('interstitial_ad_failed_to_load: ', error_data)
	pass

# rewarded
func load_rewarded() -> void:
	if not _is_initialized:
		print("cannot load rewarded")
		return
	
	if AdMobNode.is_rewarded_ad_loaded():
		return
	
	print("loading rewarded")
	_rewarded_is_loading = true
	AdMobNode.load_rewarded_ad()

func show_rewarded() -> void:
	if not _is_initialized:
		print("cannot show rewarded")
		return
	
	if AdMobNode.is_rewarded_ad_loaded():
		print("showing rewarded")
		AdMobNode.show_rewarded_ad()
	else:
		print("rewarded not ready")
		load_rewarded()

func _on_admob_rewarded_ad_loaded(ad_id: String, response_info: ResponseInfo) -> void:
	print('rewarded_ad_loaded: ', response_info)
	_rewarded_is_loading = false
	pass

func _on_admob_rewarded_ad_failed_to_load(ad_id: String, error_data: LoadAdError) -> void:
	print('rewarded_ad_failed_to_load: ', error_data)
	pass

func _on_ad_mob_node_rewarded_ad_user_earned_reward(ad_id: String, reward_data: RewardItem) -> void:
	print('user_earned_reward')	
	GameManager._add_diamonds(float(reward_data.get_amount()))
	
	_ad_timer_restart()
	pass
	
# timer 
func _ad_timer_restart() -> void:
	AdTimer.wait_time = randf_range(20.0, 30.0) + 30.0
	AdTimer.start()
