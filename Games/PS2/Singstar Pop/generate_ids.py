achievement_id = 637945
leaderboard_id = 172448

in_phrase_count = False
score_target_achievement_id = achievement_id

with open("out.rascript", "w", encoding="utf-8") as out_file:
	with open("SingstarPop.rascript", "r", encoding="utf-8") as in_file:
		for line in in_file:
			if line == "                        NormalLengthId = 0, // TODO:\n":
				out_file.write(f"                        NormalLengthId = {leaderboard_id},\n")
				leaderboard_id += 1
			elif line == "                        NormalLengthId = 0 // TODO:\n":
				out_file.write(f"                        NormalLengthId = {leaderboard_id}\n")
				leaderboard_id += 1
			elif line == "                        NormalLengthRapId = 0, // TODO:\n":
				out_file.write(f"                        NormalLengthRapId = {leaderboard_id},\n")
				leaderboard_id += 1
			elif line == "                        ShortLengthId = 0 // TODO:\n":
				out_file.write(f"                        ShortLengthId = {leaderboard_id}\n")
				leaderboard_id += 1
			elif line == "            DIFFICULTY_EASY: 0, // TODO:\n":
				out_file.write(f"            DIFFICULTY_EASY: {leaderboard_id},\n")
				leaderboard_id += 1
			elif line == "            DIFFICULTY_MEDIUM: 0, // TODO:\n":
				out_file.write(f"            DIFFICULTY_MEDIUM: {leaderboard_id},\n")
				leaderboard_id += 1
			elif line == "            DIFFICULTY_HARD: 0, // TODO:\n":
				out_file.write(f"            DIFFICULTY_HARD: {leaderboard_id}\n")
				leaderboard_id += 1
			elif line == "        Title = \"Das Spiel\",\n":
				out_file.write(line)
				leaderboard_id = 172667
			else:
				out_file.write(line)