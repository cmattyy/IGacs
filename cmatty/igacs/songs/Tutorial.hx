package cmatty.igacs.songs;

class Tutorial extends Cutscene
{
	override public function new()
	{
		super('tutorial-default');
	}

	override public function onCreate(event)
	{
		super.onCreate(event);

		var game = PlayState.instance;

		var bf = game.currentStage?.getBoyfriend();
		var gf = game.currentStage?.getGirlfriend();
		var dad = game.currentStage?.getDad();

		initializeSequence();

		addSequenceEvent(0, () ->
		{
			IgacsSongSystem.fadeOutHUDS();
		});

		addSequenceEvent(5, () ->
		{
			IgacsSongSystem.fadeInHUDS();

			endCutscene();
		});
	}

	override public function onCutsceneStart(event)
	{
		super.onCutsceneStart(event);

		startSequence();

		IgacsSongSystem.fadeOutHUDS();
	}
}
