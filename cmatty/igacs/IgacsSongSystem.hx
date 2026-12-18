package cmatty.igacs;

import funkin.modding.module.Module;
import funkin.play.PlayState;

class IgacsSongSystem extends Module
{
	override public function new()
	{
		super('IgacsSongSystem', {
			state: PlayState
		});
	}

	override function onSongLoaded(event)
	{
		super.onSongLoaded(event);

        var song = '${event.id}-${PlayState.instance.currentVariation}';
        trace(song);

        switch(song)
        {
            case 'tutorial-default':

            default:
        }
	}
}
