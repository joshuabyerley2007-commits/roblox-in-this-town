# Billy’s Chronicles

Use this folder for short scripts and Studio previews. The [Blender test](https://github.com/joshuabyerley2007-commits/town-story-engine/tree/billy/random-pets-pilot/examples/billy_jump) lives in the companion engine repository. These are independent previews.

## Random Pets · 14 seconds

In a blank Roblox Studio place, copy RandomPets.client.lua into a LocalScript under StarterPlayer > StarterPlayerScripts. Select a portrait phone in the device emulator and press Play. The preview is silent. It removes its temporary set and restores the camera after playback.

Watch for Billy in red, Jake in blue, the dragon landing at 3 seconds and the chicken appearing at 6. Check that the dragon visibly trembles before the boss caption and flees at 12. Review the first three seconds and the chicken close-up at phone size before recording narration.

## Random Jump · Blender staging test

From the companion branch root, run `python examples/billy_jump/prepare.py` once. It generates bounce/clips/billy_jump and refuses to replace an existing clip. The plan is the source for the script. The bundled red avatar stands in for Billy.

For a later voiced preview, confirm a free voice configuration first. Run `python make_video.py voice billy_jump --target 18`, then `python make_video.py check billy_jump`. Resolve staging warnings before `python make_video.py preview billy_jump`. Check the high jump and landing for clipping. No production voice or soundtrack is selected here.
