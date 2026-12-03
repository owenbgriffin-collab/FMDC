extends Control

@export var _title_screen: SceneHolder

@onready var credits: VBoxContainer = %Credits
@onready var godot_license_body: Label = %GodotLicenseBody

@onready var third_party_container: VBoxContainer = %ThirdParty
@onready var third_party_license_header: Label = %ThirdPartyLicenseHeader
@onready var third_party_license_body: Label = %ThirdPartyLicenseBody


func _ready() -> void:
	godot_license_body.text = Engine.get_license_text()
	var licenses := Engine.get_license_info()
	for license in licenses:
		var container := third_party_container.duplicate()
		var header := third_party_license_header.duplicate()
		var body := third_party_license_body.duplicate()
		container.get_children()

		container.name = license
		header.text = license
		body.text = licenses[license]

		container.visible = true
		header.visible = true
		body.visible = true

		credits.add_child(container)
		container.add_child(header)
		container.add_child(body)


func _on_exit_button_pressed() -> void:
	SceneSwitcher.change_scene_to_holder(_title_screen)
