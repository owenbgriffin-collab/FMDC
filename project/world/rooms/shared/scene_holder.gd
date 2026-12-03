class_name SceneHolder extends Resource

# Any scene can be paired with a SceneResource, which other Scenes should reference
# instead of referencing this Scene directly (e.g. PackedScene, hardcoded path).
# This allows access to another scene without hardcoding it inline,
# while also not needing to load it as a dependency.
# This is important to avoiding circular dependency, while still allowing changes to filesystem
# structure to take place.

# ⚠️ ⚠️ ⚠️
# Avoid making any instances of this resource local to scene.
# Instead, create it in the FileSystem and drag it from the FileSystem dock into the slot.
# ⚠️ ⚠️ ⚠️

@export_file_path("*.tscn") var path: String
