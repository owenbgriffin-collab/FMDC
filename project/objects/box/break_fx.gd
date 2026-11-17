extends Node2D

# In addition to the sound, a little wooden particle explosion can go here.
# If you do this make sure both the sound and the particles are finished
# before freeing the node.


func _on_sound_finished() -> void:
	queue_free()
