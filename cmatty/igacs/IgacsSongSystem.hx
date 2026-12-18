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
		startingQueue.queueCutscene(song, CutsceneType.CUSTOM, {
			storyOnly: false,
			allowInCharting: true
		});
		PlayState.instance.cutscenePlayer.setAutoPlayQueue(startingQueue, SongState.Starting);
	}

	public static function fadeOutHUDS()
	{
		var game = PlayState.instance;

		game.playerStrumline.fadeOutArrows();
		FlxTween.tween(game.playerStrumline.background, {
			alpha: 0
		}, 1, {
			ease: FlxEase.circOut,
			startDelay: 0.5
		});

		game.opponentStrumline.fadeOutArrows();
		FlxTween.tween(game.opponentStrumline.background, {
			alpha: 0
		}, 1, {
			ease: FlxEase.circOut,
			startDelay: 0.5
		});
	}

	public static function fadeInHUDS()
	{
		var game = PlayState.instance;

		if (game == null) return;

		if (game.playerStrumline != null)
		{
			for (note in game.playerStrumline.strumlineNotes) FlxTween.cancelTweensOf(note);

			game.playerStrumline.fadeInArrows();
			FlxTween.tween(game.playerStrumline.background, {
				alpha: 1
			}, 1, {
				ease: FlxEase.circOut,
				startDelay: 0.5
			});
		}

		if (game.opponentStrumline != null)
		{
			for (note in game.opponentStrumline.strumlineNotes) FlxTween.cancelTweensOf(note);

			game.opponentStrumline.fadeInArrows();
			FlxTween.tween(game.opponentStrumline.background, {
				alpha: 1
			}, 1, {
				ease: FlxEase.circOut,
				startDelay: 0.5
			});
		}
	}
}
