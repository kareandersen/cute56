TEMPLATE = subdirs

SUBDIRS += \
	dsplib \
	atari \
	display

# Ensure proper build order
display.depends = dsplib atari
