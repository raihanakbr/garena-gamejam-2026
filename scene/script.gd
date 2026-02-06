extends Node2D

var capture: AudioEffectCapture

#func _ready():
	#print("---- AUDIO DEBUG ----")
#
	## List buses
	#var bus_count = AudioServer.get_bus_count()
	#for i in range(bus_count):
		#print("Bus", i, ":", AudioServer.get_bus_name(i))
#
	## Set mic
	#AudioServer.input_device = "Microphone Array (Realtek(R) Audio)"
	#print("Using mic:", AudioServer.input_device)
#
	## Get capture bus
	#var bus_index = AudioServer.get_bus_index("Capture")
	#print("Capture bus index:", bus_index)
#
	#if bus_index == -1:
		#print("ERROR: Capture bus not found")
		#return
#
	#var effect_count = AudioServer.get_bus_effect_count(bus_index)
	#print("Effects on Capture bus:", effect_count)
#
	#for i in range(effect_count):
		#var effect = AudioServer.get_bus_effect(bus_index, i)
		#print("Effect", i, ":", effect)
#
	#capture = AudioServer.get_bus_effect(bus_index, 0)
	#print("Capture object:", capture)


func _ready():
	var devices = AudioServer.get_input_device_list()
	print("Devices:", devices)

	var target = "Microphone Array (Realtek(R) Audio)"
	AudioServer.input_device = target
	print("Using:", target)

	var bus_index = AudioServer.get_bus_index("Capture")
	capture = AudioServer.get_bus_effect(bus_index, 0)
	print(AudioServer.get_input_device_list())


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	#print(capture.get_frames_available())
	if capture.get_frames_available() > 0:
		var frames = capture.get_buffer(capture.get_frames_available())
		#print(frames)
		# Example: calculate volume
		var volume = 0.0
		for frame in frames:
			volume += abs(frame.x) + abs(frame.y)

		volume /= frames.size()

		print("Mic volume:", volume)
