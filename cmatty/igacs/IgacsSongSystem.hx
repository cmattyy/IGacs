package cmatty.igacs;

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

        var startingQueue:CutsceneQueue = new CutsceneQueue('$song-starting');
        startingQueue.queueCutscene(song, CutsceneType.CUSTOM, {storyOnly: false, allowInCharting: true});
        PlayState.instance.cutscenePlayer.setAutoPlayQueue(startingQueue, SongState.Starting);
	}
}
