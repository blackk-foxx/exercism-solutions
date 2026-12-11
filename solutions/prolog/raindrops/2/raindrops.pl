convert(N, Sounds) :-
	findall(Sound, (sound(Div, Sound), 0 is N mod Div), SoundList),
    combine_sounds(N, SoundList, Sounds).

combine_sounds(N, [], Sounds) :- number_string(N, Sounds).
combine_sounds(_, List, Sounds) :- atomics_to_string(List, Sounds).

sound(3, "Pling").
sound(5, "Plang").
sound(7, "Plong").
