class_name RoomResource extends Resource

# Every Room is paired with a RoomResource, which other Rooms should reference
# instead of referencing this Room directly.
# This allows access to information about that room,
# without necessarily needing to instantiate it.

# ⚠️ ⚠️ ⚠️
# Avoid making any instances of this resource local to scene.
# Instead, create and drag it from the FileSystem dock into the slot.
# ⚠️ ⚠️ ⚠️

# At the moment, only it's file path is stored here.
# Accessing a scene by it's file path, but storing that file path in a resource like this,
# allows that scene to be moved around the filesystem,
# while still avoiding circular dependency.

# Other things can go here in the future if we need it,
# such as connections between rooms.

@export_file_path("*.tscn") var scene_path: String
