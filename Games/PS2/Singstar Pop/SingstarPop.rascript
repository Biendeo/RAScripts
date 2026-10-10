// Singstar Pop
// #ID = 38256
// md5: 53c0a0f116431d4c77d98868e3a3d7ed

// SCES_531.78 - Europe
// SCES_531.79 - France
// SCES_531.80 - Germany (The Dome)
// SCES_531.81 - Italy (Radio 105)
// SCES_531.82 - Spain
// SCES_531.83 - Australia
// SCES_531.84 - Norway (Norkse Hits)
// SCES_531.85 - Sweden (Svenska Hits)
// SCES_533.23 - UK (Popworld)

REGIONAL_EXCLUSIVES_SUBSET = achievement_set("Regional Exclusives", type = "BONUS", id = 38247)

// Internal region constants for this script
REGION_EUROPE    = 1
REGION_FRANCE    = 2
REGION_GERMANY   = 3
REGION_ITALY     = 4
REGION_SPAIN     = 5
REGION_AUSTRALIA = 6
REGION_NORWAY    = 7
REGION_SWEDEN    = 8
REGION_UK        = 9

// These three regions contain all the same 30 songs, so if a song is in any one of them, it's in the base set rather than the regional exclusives subset.
PRIMARY_REGIONS = [REGION_EUROPE, REGION_FRANCE, REGION_UK]

REGION_TO_SHORT_NAME = {
    REGION_EUROPE    : "EUR",
    REGION_FRANCE    : "FRA",
    REGION_GERMANY   : "GER",
    REGION_ITALY     : "ITA",
    REGION_SPAIN     : "SPA",
    REGION_AUSTRALIA : "AUS",
    REGION_NORWAY    : "NOR",
    REGION_SWEDEN    : "SWE",
    REGION_UK        : "UK"
}

DIFFICULTY_EASY   = 0x00
DIFFICULTY_MEDIUM = 0x01
DIFFICULTY_HARD   = 0x02

DIFFICULTY_TO_NAME = {
    DIFFICULTY_EASY   : "Easy",
    DIFFICULTY_MEDIUM : "Medium",
    DIFFICULTY_HARD   : "Hard"
}

class AchievementMetadata {
    Id = -1
    Name = ""
}

class ScoreTargetAchievementMetadata {
    TargetScore = -1
    Id = -1
    Name = ""
}

class RegionId {
    Region = -1
    Id = -1
}

class SongPart {
    Id = -1
    Name = ""
    Phrases = -1
    PhraseCountAchievement = AchievementMetadata()
    Leaderboards = []
}

class SongPartLeaderboard {
    NormalLengthId = -1
    NormalLengthRapId = -1
    ShortLengthId = -1
}

class Song {
    Title = ""
    Artist = ""
    Length = -1
    ShortLength = -1
    HasRapOption = false
    Ids = []
    Parts = []
    EasyAchievement = ScoreTargetAchievementMetadata()
    HardAchievement = ScoreTargetAchievementMetadata()

    function HasShortVersion() => this.ShortLength != -1
    function HasParts() => array_length(this.Parts) > 1
}

SONG_DETAILS = [
    Song(
        Title = "Heartbeat",
        Artist =  "Annie",
        Length = 8900,
        ShortLength = 5009,
        Ids = [
            RegionId(
                Region = REGION_EUROPE,
                Id = 0x008e6900
            ),
            RegionId(
                Region = REGION_FRANCE,
                Id = 0x008e6fc0
            ),
            RegionId(
                Region = REGION_NORWAY,
                Id = 0x008c6c80
            ),
            RegionId(
                Region = REGION_UK,
                Id = 0x008e6700
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 66,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 637946,
                    Name = "Like a Symphony"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 172448,
                        ShortLengthId = 172449
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 172450,
                        ShortLengthId = 172451
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 172452,
                        ShortLengthId = 172453
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 7450,
            Id = 634536,
            Name = "And I Was Dancing with You"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6910,
            Id = 637945,
            Name = "Drumming to the Beat"
        )
    ),
    Song(
        Title = "Pieces Of Me",
        Artist =  "Ashlee Simpson",
        Length = 9601,
        ShortLength = 4507,
        Ids = [
            RegionId(
                Region = REGION_EUROPE,
                Id = 0x008e0910
            ),
            RegionId(
                Region = REGION_FRANCE,
                Id = 0x008e0fb0
            ),
            RegionId(
                Region = REGION_GERMANY,
                Id = 0x008ddfb0
            ),
            RegionId(
                Region = REGION_AUSTRALIA,
                Id = 0x008c7f00
            ),
            RegionId(
                Region = REGION_UK,
                Id = 0x008e0710
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 81,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 637949,
                    Name = "Am I That Obvious?"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 172454,
                        ShortLengthId = 172455
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 172456,
                        ShortLengthId = 172457
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 172458,
                        ShortLengthId = 172459
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6320,
            Id = 637947,
            Name = "Fall, with You, I Fall So Fast"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 5780,
            Id = 637948,
            Name = "I Can Hardly Catch My Breath, I Hope It Lasts"
        )
    ),
    Song(
        Title = "Sk8er Boi",
        Artist =  "Avril Lavigne",
        Length = 10915,
        ShortLength = 5977,
        Ids = [
            RegionId(
                Region = REGION_EUROPE,
                Id = 0x008e0af0
            ),
            RegionId(
                Region = REGION_FRANCE,
                Id = 0x008e1190
            ),
            RegionId(
                Region = REGION_GERMANY,
                Id = 0x008dddd0
            ),
            RegionId(
                Region = REGION_ITALY,
                Id = 0x008c58d0
            ),
            RegionId(
                Region = REGION_AUSTRALIA,
                Id = 0x008c80d0
            ),
            RegionId(
                Region = REGION_NORWAY,
                Id = 0x008c4730
            ),
            RegionId(
                Region = REGION_UK,
                Id = 0x008e08f0
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 80,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 637952,
                    Name = "How We Rock Each Other's World"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 172460,
                        ShortLengthId = 172461
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 172462,
                        ShortLengthId = 172463
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 172464,
                        ShortLengthId = 172465
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6330,
            Id = 637950,
            Name = "Can I Make It Any More Obvious?"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 5790,
            Id = 637951,
            Name = "He Wasn't Good Enough for Her"
        )
    ),
    Song(
        Title = "Crazy In Love",
        Artist =  "Beyoncé",
        Length = 8583,
        ShortLength = 5007,
        Ids = [
            RegionId(
                Region = REGION_EUROPE,
                Id = 0x008e0cd0
            ),
            RegionId(
                Region = REGION_FRANCE,
                Id = 0x008e1370
            ),
            RegionId(
                Region = REGION_GERMANY,
                Id = 0x008dc360
            ),
            RegionId(
                Region = REGION_ITALY,
                Id = 0x008c5ec0
            ),
            RegionId(
                Region = REGION_AUSTRALIA,
                Id = 0x008c9090
            ),
            RegionId(
                Region = REGION_NORWAY,
                Id = 0x008c4ae0
            ),
            RegionId(
                Region = REGION_SWEDEN,
                Id = 0x008bfea0
            ),
            RegionId(
                Region = REGION_UK,
                Id = 0x008e0ad0
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 122,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 637955,
                    Name = "You're Making a Fool of Me"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 172466,
                        ShortLengthId = 172467
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 172468,
                        ShortLengthId = 172469
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 172470,
                        ShortLengthId = 172471
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6340,
            Id = 637953,
            Name = "If You Ain't There, Ain't Nobody Else to Impress"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 5800,
            Id = 637954,
            Name = "Your Kiss Got Me Hoping You'll Save Me Right Now"
        )
    ),
    Song(
        Title = "Shut Up",
        Artist =  "Black Eyed Peas",
        Length = 13259,
        ShortLength = 7863,
        Ids = [
            RegionId(
                Region = REGION_EUROPE,
                Id = 0x008e1080
            ),
            RegionId(
                Region = REGION_FRANCE,
                Id = 0x008e1720
            ),
            RegionId(
                Region = REGION_GERMANY,
                Id = 0x008de190
            ),
            RegionId(
                Region = REGION_ITALY,
                Id = 0x008c5ab0
            ),
            RegionId(
                Region = REGION_AUSTRALIA,
                Id = 0x008c8e80
            ),
            RegionId(
                Region = REGION_UK,
                Id = 0x008e0e80
            )
        ],
        Parts = [
            SongPart(
                Name = "Fergie",
                Id = 0,
                Phrases = 77,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 637958,
                    Name = "No It Ain't"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 172472,
                        ShortLengthId = 172473
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 172474,
                        ShortLengthId = 172475
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 172476,
                        ShortLengthId = 172477
                    )
                }
            ),
            SongPart(
                Name = "The Peas",
                Id = 1,
                Phrases = 74,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 637959,
                    Name = "That Was a Different Thing"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 172478,
                        ShortLengthId = 172479
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 172480,
                        ShortLengthId = 172481
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 172482,
                        ShortLengthId = 172483
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6800,
            Id = 637956,
            Name = "We're Tryin' to Take It Slow"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6260,
            Id = 637957,
            Name = "Fools in Lust Could Never Get Enough"
        )
    ),
    Song(
        Title = "What's My Age Again?",
        Artist =  "Blink-182",
        Length = 7219,
        ShortLength = 3809,
        Ids = [
            RegionId(
                Region = REGION_EUROPE,
                Id = 0x008e12a0
            ),
            RegionId(
                Region = REGION_FRANCE,
                Id = 0x008e1940
            ),
            RegionId(
                Region = REGION_GERMANY,
                Id = 0x008dc540
            ),
            RegionId(
                Region = REGION_ITALY,
                Id = 0x008c5cd0
            ),
            RegionId(
                Region = REGION_AUSTRALIA,
                Id = 0x008c5d10
            ),
            RegionId(
                Region = REGION_SWEDEN,
                Id = 0x008bf740
            ),
            RegionId(
                Region = REGION_UK,
                Id = 0x008e10a0
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 54,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 637962,
                    Name = "Nobody Likes You When You're Twenty-Three"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 172484,
                        ShortLengthId = 172485
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 172486,
                        ShortLengthId = 172487
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 172488,
                        ShortLengthId = 172489
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6810,
            Id = 637960,
            Name = "What the Hell Is ADD?"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6270,
            Id = 637961,
            Name = "What the Hell Is Call ID?"
        )
    ),
    Song(
        Title = "Should I Stay Or Should I Go",
        Artist =  "The Clash",
        Length = 9457,
        ShortLength = 4519,
        Ids = [
            RegionId(
                Region = REGION_EUROPE,
                Id = 0x008e17d0
            ),
            RegionId(
                Region = REGION_FRANCE,
                Id = 0x008e1e70
            ),
            RegionId(
                Region = REGION_GERMANY,
                Id = 0x008dbf80
            ),
            RegionId(
                Region = REGION_SPAIN,
                Id = 0x008c7d40
            ),
            RegionId(
                Region = REGION_AUSTRALIA,
                Id = 0x008cacb0
            ),
            RegionId(
                Region = REGION_NORWAY,
                Id = 0x008c4cc0
            ),
            RegionId(
                Region = REGION_SWEDEN,
                Id = 0x008c0e90
            ),
            RegionId(
                Region = REGION_UK,
                Id = 0x008e15d0
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 35,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 637965,
                    Name = "Darling, You Got to Let Me Know"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 172490,
                        ShortLengthId = 172491
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 172492,
                        ShortLengthId = 172493
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 172494,
                        ShortLengthId = 172495
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6820,
            Id = 637963,
            Name = "You're Happy When I'm on My Knees"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6280,
            Id = 637964,
            Name = "Should I Cool It, or Should I Blow?"
        )
    ),
    Song(
        Title = "Bohemian Like You",
        Artist =  "The Dandy Warhols",
        Length = 9827,
        ShortLength = 4571,
        Ids = [
            RegionId(
                Region = REGION_EUROPE,
                Id = 0x008e19c0
            ),
            RegionId(
                Region = REGION_FRANCE,
                Id = 0x008e2060
            ),
            RegionId(
                Region = REGION_GERMANY,
                Id = 0x008e10a0
            ),
            RegionId(
                Region = REGION_ITALY,
                Id = 0x008c7b80
            ),
            RegionId(
                Region = REGION_AUSTRALIA,
                Id = 0x008cae90
            ),
            RegionId(
                Region = REGION_UK,
                Id = 0x008e17c0
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 77,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 637968,
                    Name = "I Guess It's Fair If He Always Pays the Rent"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 172496,
                        ShortLengthId = 172497
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 172498,
                        ShortLengthId = 172499
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 172500,
                        ShortLengthId = 172501
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 7280,
            Id = 637966,
            Name = "I Really Love Your Hairdo"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6740,
            Id = 637967,
            Name = "Oh, Yeah, I Wait Tables, Too"
        )
    ),
    Song(
        Title = "Paid In Full",
        Artist =  "Eric B And Rakim",
        Length = 7537,
        Ids = [
            RegionId(
                Region = REGION_EUROPE,
                Id = 0x008e1bc0
            ),
            RegionId(
                Region = REGION_FRANCE,
                Id = 0x008e2260
            ),
            RegionId(
                Region = REGION_AUSTRALIA,
                Id = 0x008c5620
            ),
            RegionId(
                Region = REGION_UK,
                Id = 0x008e19c0
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 48,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 637971,
                    Name = "Fish, Which Is My Favorite Dish"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 172502
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 172503
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 172504
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 7290,
            Id = 637969,
            Name = "Thinkin' of a Master Plan"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6750,
            Id = 637970,
            Name = "How Could I Get Some Dead Presidents?"
        )
    ),
    Song(
        Title = "Stacy's Mom",
        Artist =  "Fountains of Wayne",
        Length = 9893,
        ShortLength = 4523,
        Ids = [
            RegionId(
                Region = REGION_EUROPE,
                Id = 0x008e1db0
            ),
            RegionId(
                Region = REGION_FRANCE,
                Id = 0x008e2450
            ),
            RegionId(
                Region = REGION_AUSTRALIA,
                Id = 0x008c5010
            ),
            RegionId(
                Region = REGION_UK,
                Id = 0x008e1bb0
            )
        ],
        Parts = [
            SongPart(
                Name = "Chris",
                Id = 0,
                Phrases = 65,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 637974,
                    Name = "Did Your Mom Get Back from Her Business Trip?"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 172505,
                        ShortLengthId = 172506
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 172507,
                        ShortLengthId = 172508
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 172509,
                        ShortLengthId = 172510
                    )
                }
            ),
            SongPart(
                Name = "Adam",
                Id = 1,
                Phrases = 54,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 637975,
                    Name = "Your Mom Came Out with Just a Towel On"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 172511,
                        ShortLengthId = 172512
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 172513,
                        ShortLengthId = 172514
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 172515,
                        ShortLengthId = 172516
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 7300,
            Id = 637972,
            Name = "I Know It Might Be Wrong"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6760,
            Id = 637973,
            Name = "Stacy, Can't You See? You're Just Not the Girl for Me"
        )
    ),
    Song(
        Title = "Love Machine",
        Artist =  "Girls Aloud",
        Length = 10907,
        ShortLength = 6323,
        Ids = [
            RegionId(
                Region = REGION_EUROPE,
                Id = 0x008e2ec0
            ),
            RegionId(
                Region = REGION_FRANCE,
                Id = 0x008e3560
            ),
            RegionId(
                Region = REGION_UK,
                Id = 0x008e2cc0
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 100,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 637978,
                    Name = "We're Living in Two Tribes"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 172517,
                        ShortLengthId = 172518
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 172519,
                        ShortLengthId = 172520
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 172521,
                        ShortLengthId = 172522
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 7760,
            Id = 637976,
            Name = "We're Gift Wrapped Kitty Cats"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 7220,
            Id = 637977,
            Name = "What Will the Neighbours Say, This Time?"
        )
    ),
    Song(
        Title = "I Just Wanna Live",
        Artist =  "Good Charlotte",
        Length = 9647,
        ShortLength = 5981,
        Ids = [
            RegionId(
                Region = REGION_EUROPE,
                Id = 0x008e6530
            ),
            RegionId(
                Region = REGION_FRANCE,
                Id = 0x008e6bf0
            ),
            RegionId(
                Region = REGION_GERMANY,
                Id = 0x008de3b0
            ),
            RegionId(
                Region = REGION_ITALY,
                Id = 0x008c6f80
            ),
            RegionId(
                Region = REGION_AUSTRALIA,
                Id = 0x008c9260
            ),
            RegionId(
                Region = REGION_SWEDEN,
                Id = 0x008c0080
            ),
            RegionId(
                Region = REGION_UK,
                Id = 0x008e6330
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 82,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 637981,
                    Name = "Lifestyles of the Rich and Famous"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 172523,
                        ShortLengthId = 172524
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 172525,
                        ShortLengthId = 172526
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 172527,
                        ShortLengthId = 172528
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6980,
            Id = 637979,
            Name = "I'm Paranoid of All the People I Meet"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6440,
            Id = 637980,
            Name = "We've Already Seen the Worst That This Life Can Bring"
        )
    ),
    Song(
        Title = "Main Offender",
        Artist =  "The Hives",
        Length = 7699,
        ShortLength = 3657,
        Ids = [
            RegionId(
                Region = REGION_EUROPE,
                Id = 0x008e30a0
            ),
            RegionId(
                Region = REGION_FRANCE,
                Id = 0x008e3740
            ),
            RegionId(
                Region = REGION_GERMANY,
                Id = 0x008ddbf0
            ),
            RegionId(
                Region = REGION_SWEDEN,
                Id = 0x008c1ef0
            ),
            RegionId(
                Region = REGION_UK,
                Id = 0x008e2ea0
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 38,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 637984,
                    Name = "Why Me?"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 172529,
                        ShortLengthId = 172530
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 172531,
                        ShortLengthId = 172532
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 172533,
                        ShortLengthId = 172534
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6170,
            Id = 637982,
            Name = "I Got a Lotta Nerve That I'm Ready to Pass"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 5630,
            Id = 637983,
            Name = "I Spit on Those That I Care Less About"
        )
    ),
    Song(
        Title = "The Reason",
        Artist =  "Hoobastank",
        Length = 12409,
        ShortLength = 6155,
        Ids = [
            RegionId(
                Region = REGION_EUROPE,
                Id = 0x008e6ae0
            ),
            RegionId(
                Region = REGION_FRANCE,
                Id = 0x008e71a0
            ),
            RegionId(
                Region = REGION_ITALY,
                Id = 0x008c7170
            ),
            RegionId(
                Region = REGION_AUSTRALIA,
                Id = 0x008c9440
            ),
            RegionId(
                Region = REGION_NORWAY,
                Id = 0x008c7240
            ),
            RegionId(
                Region = REGION_UK,
                Id = 0x008e68e0
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 55,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 637987,
                    Name = "To Change Who I Used to Be"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 172535,
                        ShortLengthId = 172536
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 172537,
                        ShortLengthId = 172538
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 172539,
                        ShortLengthId = 172540
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 7460,
            Id = 637985,
            Name = "I'm Not a Perfect Person"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6920,
            Id = 637986,
            Name = "I'm Sorry That I Hurt You"
        )
    ),
    Song(
        Title = "Stop",
        Artist =  "Jamelia",
        Length = 10691,
        ShortLength = 6367,
        Ids = [
            RegionId(
                Region = REGION_EUROPE,
                Id = 0x008e3280
            ),
            RegionId(
                Region = REGION_FRANCE,
                Id = 0x008e3920
            ),
            RegionId(
                Region = REGION_GERMANY,
                Id = 0x008dfad0
            ),
            RegionId(
                Region = REGION_AUSTRALIA,
                Id = 0x008c9610
            ),
            RegionId(
                Region = REGION_UK,
                Id = 0x008e3080
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 59,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 637990,
                    Name = "When Your Soul Is Torn in Two"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 172541,
                        ShortLengthId = 172542
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 172543,
                        ShortLengthId = 172544
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 172545,
                        ShortLengthId = 172546
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6180,
            Id = 637988,
            Name = "I Gave You All the Love I Had in Me"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 5640,
            Id = 637989,
            Name = "Time After Time I Tried to Walk Away"
        )
    ),
    Song(
        Title = "Eyes On You",
        Artist =  "Jay Sean featuring The Rishi Rich Project",
        Length = 10013,
        ShortLength = 6367,
        Ids = [
            RegionId(
                Region = REGION_EUROPE,
                Id = 0x008e3460
            ),
            RegionId(
                Region = REGION_FRANCE,
                Id = 0x008e3b00
            ),
            RegionId(
                Region = REGION_UK,
                Id = 0x008e3260
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 86,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 637993,
                    Name = "Tonight Anything Is Possible"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 172547,
                        ShortLengthId = 172548
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 172549,
                        ShortLengthId = 172550
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 172551,
                        ShortLengthId = 172552
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6640,
            Id = 637991,
            Name = "It's About Time to Get Rowdy"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6100,
            Id = 637992,
            Name = "Excite It Over Here"
        )
    ),
    Song(
        Title = "Super Duper Love (Are You Diggin' On Me?) Pt. 1",
        Artist =  "Joss Stone",
        Length = 11407,
        ShortLength = 5723,
        Ids = [
            RegionId(
                Region = REGION_EUROPE,
                Id = 0x008e3680
            ),
            RegionId(
                Region = REGION_FRANCE,
                Id = 0x008e3d20
            ),
            RegionId(
                Region = REGION_GERMANY,
                Id = 0x008dfcb0
            ),
            RegionId(
                Region = REGION_ITALY,
                Id = 0x008c4e00
            ),
            RegionId(
                Region = REGION_NORWAY,
                Id = 0x008c6e60
            ),
            RegionId(
                Region = REGION_UK,
                Id = 0x008e3480
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 93,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 637996,
                    Name = "Wait a Minute"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 172553,
                        ShortLengthId = 172554
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 172555,
                        ShortLengthId = 172556
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 172557,
                        ShortLengthId = 172558
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6650,
            Id = 637994,
            Name = "You Stood There Holdin' My Hand"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6110,
            Id = 637995,
            Name = "I'm as Proud as a Girl Can Be"
        )
    ),
    Song(
        Title = "Somewhere Only We Know",
        Artist =  "Keane",
        Length = 11797,
        ShortLength = 7237,
        Ids = [
            RegionId(
                Region = REGION_EUROPE,
                Id = 0x008e3880
            ),
            RegionId(
                Region = REGION_FRANCE,
                Id = 0x008e3f20
            ),
            RegionId(
                Region = REGION_GERMANY,
                Id = 0x008dfeb0
            ),
            RegionId(
                Region = REGION_ITALY,
                Id = 0x008c7350
            ),
            RegionId(
                Region = REGION_UK,
                Id = 0x008e3680
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 65,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 637999,
                    Name = "This Could Be the End of Everything"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 172559,
                        ShortLengthId = 172560
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 172561,
                        ShortLengthId = 172562
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 172563,
                        ShortLengthId = 172564
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6660,
            Id = 637997,
            Name = "I'm Getting Tired and I Need Somewhere to Begin"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6120,
            Id = 637998,
            Name = "Is This the Place That I've Been Dreaming Of?"
        )
    ),
    Song(
        Title = "In Your Eyes",
        Artist =  "Kylie Minogue",
        Length = 9797,
        ShortLength = 5679,
        Ids = [
            RegionId(
                Region = REGION_EUROPE,
                Id = 0x008e3a70
            ),
            RegionId(
                Region = REGION_FRANCE,
                Id = 0x008e4110
            ),
            RegionId(
                Region = REGION_GERMANY,
                Id = 0x008e00a0
            ),
            RegionId(
                Region = REGION_ITALY,
                Id = 0x008c7d80
            ),
            RegionId(
                Region = REGION_AUSTRALIA,
                Id = 0x008c5800
            ),
            RegionId(
                Region = REGION_NORWAY,
                Id = 0x008c51f0
            ),
            RegionId(
                Region = REGION_SWEDEN,
                Id = 0x008c1b30
            ),
            RegionId(
                Region = REGION_UK,
                Id = 0x008e3870
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 61,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638002,
                    Name = "I Don't Feel Like Coming Down"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 172565,
                        ShortLengthId = 172566
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 172567,
                        ShortLengthId = 172568
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 172569,
                        ShortLengthId = 172570
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 7120,
            Id = 638000,
            Name = "My Heart Is Sinking, Too"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6580,
            Id = 638001,
            Name = "Is the World Still Spinning Around?"
        )
    ),
    Song(
        Title = "Do Wah Diddy Diddy",
        Artist =  "Manfred Mann",
        Length = 7167,
        ShortLength = 4507,
        Ids = [
            RegionId(
                Region = REGION_EUROPE,
                Id = 0x008e3c50
            ),
            RegionId(
                Region = REGION_FRANCE,
                Id = 0x008e42f0
            ),
            RegionId(
                Region = REGION_GERMANY,
                Id = 0x008e0280
            ),
            RegionId(
                Region = REGION_AUSTRALIA,
                Id = 0x008c97e0
            ),
            RegionId(
                Region = REGION_NORWAY,
                Id = 0x008c53d0
            ),
            RegionId(
                Region = REGION_SWEDEN,
                Id = 0x008c0270
            ),
            RegionId(
                Region = REGION_UK,
                Id = 0x008e3a50
            )
        ],
        Parts = [
            SongPart(
                Name = "Manfred Mann",
                Id = 0,
                Phrases = 61,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638005,
                    Name = "I Knew We Was Falling in Love"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 172571,
                        ShortLengthId = 172572
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 172573,
                        ShortLengthId = 172574
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 172575,
                        ShortLengthId = 172576
                    )
                }
            ),
            SongPart(
                Name = "Backing Singers",
                Id = 1,
                Phrases = 38,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638006,
                    Name = "Wedding Bells Are Gonna Chime"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 172577,
                        ShortLengthId = 172578
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 172579,
                        ShortLengthId = 172580
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 172581,
                        ShortLengthId = 172582
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 7130,
            Id = 638003,
            Name = "There She Was Just Walkin' Down the Street"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6590,
            Id = 638004,
            Name = "Snappin' Her Fingers and Shufflin' Her Feet"
        )
    ),
    Song(
        Title = "Personal Jesus",
        Artist =  "Marilyn Manson",
        Length = 10521,
        ShortLength = 6745,
        Ids = [
            RegionId(
                Region = REGION_EUROPE,
                Id = 0x008e53b0
            ),
            RegionId(
                Region = REGION_FRANCE,
                Id = 0x008e5a50
            ),
            RegionId(
                Region = REGION_UK,
                Id = 0x008e51b0
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 52,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638009,
                    Name = "Reach Out and Touch Faith"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 172583,
                        ShortLengthId = 172584
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 172585,
                        ShortLengthId = 172586
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 172587,
                        ShortLengthId = 172588
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 7140,
            Id = 638007,
            Name = "Flesh and Bone by the Telephone"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6600,
            Id = 638008,
            Name = "I Will Deliver, You Know I'm a Forgiver"
        )
    ),
    Song(
        Title = "Obviously",
        Artist =  "McFly",
        Length = 9715,
        ShortLength = 5815,
        Ids = [
            RegionId(
                Region = REGION_EUROPE,
                Id = 0x008e5590
            ),
            RegionId(
                Region = REGION_FRANCE,
                Id = 0x008e5c30
            ),
            RegionId(
                Region = REGION_GERMANY,
                Id = 0x008e04b0
            ),
            RegionId(
                Region = REGION_UK,
                Id = 0x008e5390
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 79,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638012,
                    Name = "I Never Will Be Good Enough for Her"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 172589,
                        ShortLengthId = 172590
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 172591,
                        ShortLengthId = 172592
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 172593,
                        ShortLengthId = 172594
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 7600,
            Id = 638010,
            Name = "He's in the Marines, He'd Kill Me"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 7060,
            Id = 638011,
            Name = "She's Out of My League"
        )
    ),
    Song(
        Title = "These Words",
        Artist =  "Natasha Bedingfield",
        Length = 11001,
        ShortLength = 6373,
        Ids = [
            RegionId(
                Region = REGION_EUROPE,
                Id = 0x008e5770
            ),
            RegionId(
                Region = REGION_FRANCE,
                Id = 0x008e5e10
            ),
            RegionId(
                Region = REGION_GERMANY,
                Id = 0x008e0690
            ),
            RegionId(
                Region = REGION_AUSTRALIA,
                Id = 0x008c9a00
            ),
            RegionId(
                Region = REGION_UK,
                Id = 0x008e5570
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 95,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638015,
                    Name = "With Dead Poets and Drum Machines"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 172595,
                        ShortLengthId = 172596
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 172597,
                        ShortLengthId = 172598
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 172599,
                        ShortLengthId = 172600
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 7610,
            Id = 638013,
            Name = "No Hyperbole to Hide Behind"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 7070,
            Id = 638014,
            Name = "Clever Rhymes, See Ya Later"
        )
    ),
    Song(
        Title = "Roses",
        Artist =  "OutKast",
        Length = 12653,
        ShortLength = 7981,
        HasRapOption = true,
        Ids = [
            RegionId(
                Region = REGION_EUROPE,
                Id = 0x008e5960
            ),
            RegionId(
                Region = REGION_FRANCE,
                Id = 0x008e6000
            ),
            RegionId(
                Region = REGION_GERMANY,
                Id = 0x008dd610
            ),
            RegionId(
                Region = REGION_ITALY,
                Id = 0x008c9490
            ),
            RegionId(
                Region = REGION_AUSTRALIA,
                Id = 0x008c5ef0
            ),
            RegionId(
                Region = REGION_SWEDEN,
                Id = 0x008c1d10
            ),
            RegionId(
                Region = REGION_UK,
                Id = 0x008e5760
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 130,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638018,
                    Name = "You'd Need a Golden Calculator to Divide"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 172601,
                        NormalLengthRapId = 172602,
                        ShortLengthId = 172603
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 172604,
                        NormalLengthRapId = 172605,
                        ShortLengthId = 172606
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 172607,
                        NormalLengthRapId = 172608,
                        ShortLengthId = 172609
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6020,
            Id = 638016,
            Name = "Mighty Fine Only Got You Somewhere Half the Time"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 5480,
            Id = 638017,
            Name = "Roses Really Smell Like Poo-Poo-Poo"
        )
    ),
    Song(
        Title = "Let Me Entertain You",
        Artist =  "Robbie Williams",
        Length = 11929,
        ShortLength = 5221,
        Ids = [
            RegionId(
                Region = REGION_EUROPE,
                Id = 0x008e5b40
            ),
            RegionId(
                Region = REGION_FRANCE,
                Id = 0x008e61e0
            ),
            RegionId(
                Region = REGION_GERMANY,
                Id = 0x008e0880
            ),
            RegionId(
                Region = REGION_ITALY,
                Id = 0x008c7540
            ),
            RegionId(
                Region = REGION_AUSTRALIA,
                Id = 0x008ca530
            ),
            RegionId(
                Region = REGION_NORWAY,
                Id = 0x008c5600
            ),
            RegionId(
                Region = REGION_SWEDEN,
                Id = 0x008c0ac0
            ),
            RegionId(
                Region = REGION_UK,
                Id = 0x008e5940
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 73,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638021,
                    Name = "Look Me up in the Yellow Pages"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 172610,
                        ShortLengthId = 172611
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 172612,
                        ShortLengthId = 172613
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 172614,
                        ShortLengthId = 172615
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6480,
            Id = 638019,
            Name = "I'm a Burning Effigy"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 5940,
            Id = 638020,
            Name = "Separate Your Right from Wrongs"
        )
    ),
    Song(
        Title = "Kids",
        Artist =  "Robbie Williams and Kylie Minogue",
        Length = 10763,
        ShortLength = 6819,
        Ids = [
            RegionId(
                Region = REGION_EUROPE,
                Id = 0x008e5d30
            ),
            RegionId(
                Region = REGION_FRANCE,
                Id = 0x008e63d0
            ),
            RegionId(
                Region = REGION_GERMANY,
                Id = 0x008e0a70
            ),
            RegionId(
                Region = REGION_ITALY,
                Id = 0x008c7730
            ),
            RegionId(
                Region = REGION_AUSTRALIA,
                Id = 0x008c5230
            ),
            RegionId(
                Region = REGION_SWEDEN,
                Id = 0x008bfc70
            ),
            RegionId(
                Region = REGION_UK,
                Id = 0x008e5b30
            )
        ],
        Parts = [
            SongPart(
                Name = "Robbie",
                Id = 0,
                Phrases = 63,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638024,
                    Name = "Me Smoke Heavy Tar"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 172616,
                        ShortLengthId = 172617
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 172618,
                        ShortLengthId = 172619
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 172620,
                        ShortLengthId = 172621
                    )
                }
            ),
            SongPart(
                Name = "Kylie",
                Id = 1,
                Phrases = 56,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638025,
                    Name = "Me No Bubblicious"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 172622,
                        ShortLengthId = 172623
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 172624,
                        ShortLengthId = 172625
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 172626,
                        ShortLengthId = 172627
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6490,
            Id = 638022,
            Name = "I've Been Dropping Beats Since Back in Black"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 5950,
            Id = 638023,
            Name = "Take a Ride on My 12-Cylinder Symphony"
        )
    ),
    Song(
        Title = "Father And Son",
        Artist =  "Ronan Keating featuring Yusuf",
        Length = 10147,
        ShortLength = 4987,
        Ids = [
            RegionId(
                Region = REGION_EUROPE,
                Id = 0x00e4ec30
            ),
            RegionId(
                Region = REGION_FRANCE,
                Id = 0x008e6610
            ),
            RegionId(
                Region = REGION_GERMANY,
                Id = 0x008e0cb0
            ),
            RegionId(
                Region = REGION_ITALY,
                Id = 0x008c7970
            ),
            RegionId(
                Region = REGION_AUSTRALIA,
                Id = 0x008ca710
            ),
            RegionId(
                Region = REGION_UK,
                Id = 0x008e5d70
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 67,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638028,
                    Name = "Think of Everything You've Got"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 172628,
                        ShortLengthId = 172629
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 172630,
                        ShortLengthId = 172631
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 172632,
                        ShortLengthId = 172633
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6500,
            Id = 638026,
            Name = "You're Still Young, That's Your Fault"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 5960,
            Id = 638027,
            Name = "Look at Me, I Am Old, but I'm Happy"
        )
    ),
    Song(
        Title = "We Are Family",
        Artist =  "Sister Sledge",
        Length = 9569,
        ShortLength = 4971,
        Ids = [
            RegionId(
                Region = REGION_EUROPE,
                Id = 0x00e47ba0
            ),
            RegionId(
                Region = REGION_FRANCE,
                Id = 0x008e6820
            ),
            RegionId(
                Region = REGION_GERMANY,
                Id = 0x008e0ec0
            ),
            RegionId(
                Region = REGION_AUSTRALIA,
                Id = 0x008ca910
            ),
            RegionId(
                Region = REGION_NORWAY,
                Id = 0x008c57f0
            ),
            RegionId(
                Region = REGION_UK,
                Id = 0x008e5f60
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 59,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638031,
                    Name = "High Hopes We Have for the Future"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 172634,
                        ShortLengthId = 172635
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 172636,
                        ShortLengthId = 172637
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 172638,
                        ShortLengthId = 172639
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6960,
            Id = 638029,
            Name = "We Flock Just like Birds of a Feather"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6420,
            Id = 638030,
            Name = "We're Giving Love in a Family Dose"
        )
    ),
    Song(
        Title = "Born To Be Wild",
        Artist =  "Steppenwolf",
        Length = 10347,
        ShortLength = 4839,
        Ids = [
            RegionId(
                Region = REGION_EUROPE,
                Id = 0x008e6720
            ),
            RegionId(
                Region = REGION_FRANCE,
                Id = 0x008e6de0
            ),
            RegionId(
                Region = REGION_GERMANY,
                Id = 0x008dba60
            ),
            RegionId(
                Region = REGION_AUSTRALIA,
                Id = 0x008caae0
            ),
            RegionId(
                Region = REGION_NORWAY,
                Id = 0x008c6aa0
            ),
            RegionId(
                Region = REGION_SWEDEN,
                Id = 0x008c0cb0
            ),
            RegionId(
                Region = REGION_UK,
                Id = 0x008e6520
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 36,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638034,
                    Name = "We Can Climb So High, I Never Wanna Die"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 172640,
                        ShortLengthId = 172641
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 172642,
                        ShortLengthId = 172643
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 172644,
                        ShortLengthId = 172645
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 7440,
            Id = 638032,
            Name = "Get Your Motor Runnin'"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6900,
            Id = 638033,
            Name = "Heavy Metal Thunder"
        )
    ),
    Song(
        Title = "It's Not Unusual",
        Artist =  "Tom Jones",
        Length = 5643,
        Ids = [
            RegionId(
                Region = REGION_EUROPE,
                Id = 0x008e6340
            ),
            RegionId(
                Region = REGION_FRANCE,
                Id = 0x008e6a00
            ),
            RegionId(
                Region = REGION_GERMANY,
                Id = 0x008dc170
            ),
            RegionId(
                Region = REGION_SPAIN,
                Id = 0x008c7b50
            ),
            RegionId(
                Region = REGION_AUSTRALIA,
                Id = 0x008c4e30
            ),
            RegionId(
                Region = REGION_NORWAY,
                Id = 0x008c68b0
            ),
            RegionId(
                Region = REGION_SWEDEN,
                Id = 0x008c1940
            ),
            RegionId(
                Region = REGION_UK,
                Id = 0x008e6140
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 37,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638037,
                    Name = "It Happens Every Day, No Matter What You Say"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 172646
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 172647
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 172648
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6970,
            Id = 638035,
            Name = "Why Can't This Crazy Love Be Mine?"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6430,
            Id = 638036,
            Name = "I Wanna Die"
        )
    ),
    Song(
        Title = "Das Spiel",
        Artist =  "Annett Louisan",
        Length = 9067,
        ShortLength = 4575,
        Ids = [
            RegionId(
                Region = REGION_GERMANY,
                Id = 0x008dd9f0
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 69,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638047,
                    Name = "Dass du Fast Verbrennst Unter Meiner Hand"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 172667,
                        ShortLengthId = 172668
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 172669,
                        ShortLengthId = 172670
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 172671,
                        ShortLengthId = 172672
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6180,
            Id = 634537,
            Name = "Nur Zwischen Den Stühlen"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 5640,
            Id = 638046,
            Name = "Dass Es Dich So Trifft, Hab' Ich Nicht Gewusst"
        )
    ),
    Song(
        Title = "Geboren",
        Artist =  "Die Fantastischen Vier",
        Length = 11409,
        ShortLength = 4527,
        Ids = [
            RegionId(
                Region = REGION_GERMANY,
                Id = 0x008db0b0
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 104,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638050,
                    Name = "Fechtet's an und Rechnet Ab"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 172673,
                        ShortLengthId = 172674
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 172675,
                        ShortLengthId = 172676
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 172677,
                        ShortLengthId = 172678
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6320,
            Id = 638048,
            Name = "Und Das Weißt du Auch"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 5780,
            Id = 638049,
            Name = "Wo Kommen Wir Her?"
        )
    ),
    Song(
        Title = "Alles An Dir",
        Artist =  "Laith Al-Deen",
        Length = 10921,
        ShortLength = 5481,
        Ids = [
            RegionId(
                Region = REGION_GERMANY,
                Id = 0x008db2d0
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 79,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638053,
                    Name = "Du Mich Siehst und Mir Vergibst"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 172679,
                        ShortLengthId = 172680
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 172681,
                        ShortLengthId = 172682
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 172683,
                        ShortLengthId = 172684
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6330,
            Id = 638051,
            Name = "Ich Schließe Die Augen und Weiß, Wo du Bist"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 5790,
            Id = 638052,
            Name = "Ich Kann Es Fühlen, Muß Es Nicht Sehn"
        )
    ),
    Song(
        Title = "Angel Of Berlin",
        Artist =  "Martin Kesici",
        Length = 11493,
        ShortLength = 5923,
        Ids = [
            RegionId(
                Region = REGION_GERMANY,
                Id = 0x008dd7f0
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 62,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638056,
                    Name = "You've Been So Close"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 172685,
                        ShortLengthId = 172686
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 172687,
                        ShortLengthId = 172688
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 172689,
                        ShortLengthId = 172690
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6170,
            Id = 638054,
            Name = "Caught up in the Mist Within Myself"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 5630,
            Id = 638055,
            Name = "So Let Me Be a Better Man This Time"
        )
    ),
    Song(
        Title = "Abenteuerland",
        Artist =  "Pur",
        Length = 13973,
        ShortLength = 7007,
        Ids = [
            RegionId(
                Region = REGION_GERMANY,
                Id = 0x008e12a0
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 114,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638059,
                    Name = "Trau Dich Nur Zu Spinnen, Es Liegt in Deiner Hand"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 172691,
                        ShortLengthId = 172692
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 172693,
                        ShortLengthId = 172694
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 172695,
                        ShortLengthId = 172696
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 7460,
            Id = 638057,
            Name = "Die Batterien Sind Leer"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6920,
            Id = 638058,
            Name = "Der Eintritt Kostet Den Verstand"
        )
    ),
    Song(
        Title = "Supergirl",
        Artist =  "Reamonn",
        Length = 10423,
        ShortLength = 5855,
        Ids = [
            RegionId(
                Region = REGION_GERMANY,
                Id = 0x008db4d0
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 55,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638062,
                    Name = "She's Sowin' Seeds, She's Burnin' Trees"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 172697,
                        ShortLengthId = 172698
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 172699,
                        ShortLengthId = 172700
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 172701,
                        ShortLengthId = 172702
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6340,
            Id = 638060,
            Name = "You Can See in Her Eyes That No One Is Her Chain"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 5800,
            Id = 638061,
            Name = "She'd Laugh the Night Time Into Day"
        )
    ),
    Song(
        Title = "Willkommen",
        Artist =  "Rosenstoiz",
        Length = 12283,
        ShortLength = 6343,
        Ids = [
            RegionId(
                Region = REGION_GERMANY,
                Id = 0x008db880
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 81,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638065,
                    Name = "Sie Werden Uns Nicht Finden"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 172703,
                        ShortLengthId = 172704
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 172705,
                        ShortLengthId = 172706
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 172707,
                        ShortLengthId = 172708
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6800,
            Id = 638063,
            Name = "Sie Werden Uns Nicht Finden, Geht Die Welt Auch Unter"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6260,
            Id = 638064,
            Name = "Selbst Im Keller Hab'n Die Ratten Sich Erhängt"
        )
    ),
    Song(
        Title = "Canzone D'Amore",
        Artist =  "Aeroplanitaliani",
        Length = 12307,
        ShortLength = 5171,
        Ids = [
            RegionId(
                Region = REGION_ITALY,
                Id = 0x008c4bf0
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 65,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638068,
                    Name = "Senti Il Mondo Che Non Grida Più"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 172709,
                        ShortLengthId = 172710
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 172711,
                        ShortLengthId = 172712
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 172713,
                        ShortLengthId = 172714
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6330,
            Id = 638066,
            Name = "Amore Mio, Scrivo per Te Una Canzone"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 5790,
            Id = 638067,
            Name = "Voglio Pensare Un Po' a Te"
        )
    ),
    Song(
        Title = "Non È Per Sempre",
        Artist =  "Afterhours",
        Length = 11793,
        ShortLength = 6049,
        Ids = [
            RegionId(
                Region = REGION_ITALY,
                Id = 0x008ca630
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 70,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638071,
                    Name = "Ogni Segnale Che Ti Può Cambiare"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 172715,
                        ShortLengthId = 172716
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 172717,
                        ShortLengthId = 172718
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 172719,
                        ShortLengthId = 172720
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6980,
            Id = 638069,
            Name = "Invece Resti Uguale per L'Eternità"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6440,
            Id = 638070,
            Name = "So Che Hai Fame"
        )
    ),
    Song(
        Title = "Oggi Sono Io",
        Artist =  "Alex Britti",
        Length = 11571,
        ShortLength = 5725,
        Ids = [
            RegionId(
                Region = REGION_ITALY,
                Id = 0x008c9670
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 103,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638074,
                    Name = "E Domani Poi Ti Rivedo Ancora"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 172721,
                        ShortLengthId = 172722
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 172723,
                        ShortLengthId = 172724
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 172725,
                        ShortLengthId = 172726
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 7600,
            Id = 638072,
            Name = "O Resterà Soltanto Un'Altra Fragile Illusione"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 7060,
            Id = 638073,
            Name = "Come Vorrei Poter Parlare Senza Preoccuparmi"
        )
    ),
    Song(
        Title = "Da Grande",
        Artist =  "Alexia",
        Length = 11007,
        ShortLength = 5089,
        Ids = [
            RegionId(
                Region = REGION_ITALY,
                Id = 0x008c53b0
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 77,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638077,
                    Name = "I Sogni Son Come Le Stelle Ti Sembran Vicine"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 172727,
                        ShortLengthId = 172728
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 172729,
                        ShortLengthId = 172730
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 172731,
                        ShortLengthId = 172732
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6810,
            Id = 638075,
            Name = "In Quel Viaggio Nel Mio Mondo"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6270,
            Id = 638076,
            Name = "Ore Che Passano Lente E Non Hanno Mai Fine"
        )
    ),
    Song(
        Title = "Convivendo",
        Artist =  "Biagio Antonacci",
        Length = 11569,
        ShortLength = 5393,
        Ids = [
            RegionId(
                Region = REGION_ITALY,
                Id = 0x008c9e50
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 87,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638080,
                    Name = "Perché Quello Che Noi Abbiamo Dentro è Grande"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 172733,
                        ShortLengthId = 172734
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 172735,
                        ShortLengthId = 172736
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 172737,
                        ShortLengthId = 172738
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6490,
            Id = 638078,
            Name = "In Una Bugia C'è la Verità Di Vivere"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 5950,
            Id = 638079,
            Name = "Fanno Di Me Fanno Di Te la Fantasia"
        )
    ),
    Song(
        Title = "Che Farò",
        Artist =  "La Differenza",
        Length = 10203,
        ShortLength = 4989,
        Ids = [
            RegionId(
                Region = REGION_ITALY,
                Id = 0x008ca240
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 114,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638083,
                    Name = "Vivo in Fondo Ogni Giorno Come Se Fosse L'Ultimo"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 172739,
                        ShortLengthId = 172740
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 172741,
                        ShortLengthId = 172742
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 172743,
                        ShortLengthId = 172744
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6960,
            Id = 638081,
            Name = "Il Buio Ti Spaventa e Vuoi Fuggire"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6420,
            Id = 638082,
            Name = "\"Ho Paura a Innamorarmi\""
        )
    ),
    Song(
        Title = "Luce",
        Artist =  "Elisa",
        Length = 13133,
        ShortLength = 5009,
        Ids = [
            RegionId(
                Region = REGION_ITALY,
                Id = 0x008c4a10
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 85,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638086,
                    Name = "Sui Tramonti Della Mia Terra"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 172745,
                        ShortLengthId = 172746
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 172747,
                        ShortLengthId = 172748
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 172749,
                        ShortLengthId = 172750
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6320,
            Id = 638084,
            Name = "Come Il Vento Fra Gli Alberi"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 5780,
            Id = 638085,
            Name = "Come Il Cielo Con la Sua Terra"
        )
    ),
    Song(
        Title = "Meravigliosa",
        Artist =  "Francesco Renga",
        Length = 12221,
        ShortLength = 5893,
        Ids = [
            RegionId(
                Region = REGION_ITALY,
                Id = 0x008c9a90
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 86,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638089,
                    Name = "Ho Capito Adesso Che la Luna Non Si Lascia Prendere"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 172751,
                        ShortLengthId = 172752
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 172753,
                        ShortLengthId = 172754
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 172755,
                        ShortLengthId = 172756
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6020,
            Id = 638087,
            Name = "Ho Tirato Troppo la Corda e Non Perdonerai"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 5480,
            Id = 638088,
            Name = "Guardo in Faccio la Realtà"
        )
    ),
    Song(
        Title = "Le Ore Piccole",
        Artist =  "Neffa",
        Length = 6753,
        Ids = [
            RegionId(
                Region = REGION_ITALY,
                Id = 0x008ca060
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 53,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638092,
                    Name = "Resto Senza Orgoglio"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 172757
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 172758
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 172759
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6500,
            Id = 638090,
            Name = "Finalmente Ho Il Tempo Che Mi Serve"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 5960,
            Id = 638091,
            Name = "Ho Ripreso la Routine Di Sempre"
        )
    ),
    Song(
        Title = "Magnolia",
        Artist =  "Negrita",
        Length = 11825,
        ShortLength = 5843,
        Ids = [
            RegionId(
                Region = REGION_ITALY,
                Id = 0x008c51d0
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 75,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638095,
                    Name = "Fino Alla Fine"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 172760,
                        ShortLengthId = 172761
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 172762,
                        ShortLengthId = 172763
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 172764,
                        ShortLengthId = 172765
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6800,
            Id = 638093,
            Name = "Mi Piace Quel Tuo Senso Pratico"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6260,
            Id = 638094,
            Name = "Pioggia Io Sarò per Toglierti la Sete"
        )
    ),
    Song(
        Title = "A Modo Mio",
        Artist =  "Paola & Chiara",
        Length = 11791,
        ShortLength = 6657,
        Ids = [
            RegionId(
                Region = REGION_ITALY,
                Id = 0x008ca820
            )
        ],
        Parts = [
            SongPart(
                Name = "Paola",
                Id = 0,
                Phrases = 37,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638098,
                    Name = "Non Ti Cercherò Da Ora in Poi"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 172766,
                        ShortLengthId = 172767
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 172768,
                        ShortLengthId = 172769
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 172770,
                        ShortLengthId = 172771
                    )
                }
            ),
            SongPart(
                Name = "Chiara",
                Id = 1,
                Phrases = 50,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638099,
                    Name = "Non è Un Addio, Non è la Fine"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 172772,
                        ShortLengthId = 172773
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 172774,
                        ShortLengthId = 172775
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 172776,
                        ShortLengthId = 172777
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 7440,
            Id = 638096,
            Name = "Nel Silenzio Io Ho Sentito Te"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6900,
            Id = 638097,
            Name = "Troverò la Mia Libertà Ad Ogni Costo"
        )
    ),
    Song(
        Title = "Tutti I Miei Sbagli",
        Artist =  "Subsonica",
        Length = 12603,
        ShortLength = 7173,
        Ids = [
            RegionId(
                Region = REGION_ITALY,
                Id = 0x008ca440
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 76,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638102,
                    Name = "Il Tempo Reale Sei Tu"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 172778,
                        ShortLengthId = 172779
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 172780,
                        ShortLengthId = 172781
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 172782,
                        ShortLengthId = 172783
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6970,
            Id = 638100,
            Name = "Ammazzarmi e Ricominciare"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6430,
            Id = 638101,
            Name = "Le Parole Su Di Noi Si Dissolvono Così"
        )
    ),
    Song(
        Title = "Sere Nere",
        Artist =  "Tiziano Ferro",
        Length = 13193,
        ShortLength = 6835,
        Ids = [
            RegionId(
                Region = REGION_ITALY,
                Id = 0x008caa40
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 84,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638105,
                    Name = "Ho Combattuto Il Silenzio Parlandogli Addosso"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 172784,
                        ShortLengthId = 172785
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 172786,
                        ShortLengthId = 172787
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 172788,
                        ShortLengthId = 172789
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 7450,
            Id = 638103,
            Name = "Passa Distratta la Notizia Di Noi Due"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6910,
            Id = 638104,
            Name = "Ma Mi Distrae la Pubblicità"
        )
    ),
    Song(
        Title = "Funzioni Primarie",
        Artist =  "Velvet",
        Length = 12205,
        ShortLength = 6449,
        Ids = [
            RegionId(
                Region = REGION_ITALY,
                Id = 0x008c2b90
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 71,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638108,
                    Name = "E i Dottori Non Sanno Che Fare"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 172790,
                        ShortLengthId = 172791
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 172792,
                        ShortLengthId = 172793
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 172794,
                        ShortLengthId = 172795
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 7460,
            Id = 638106,
            Name = "Riscuoti L'Assicurazione"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6920,
            Id = 638107,
            Name = "MI Conforta Credere"
        )
    ),
    Song(
        Title = "Baila",
        Artist =  "Zucchero",
        Length = 12279,
        ShortLength = 6589,
        Ids = [
            RegionId(
                Region = REGION_ITALY,
                Id = 0x008c9c70
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 76,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638111,
                    Name = "Sotto Questa Luna Piena"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 172796,
                        ShortLengthId = 172797
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 172798,
                        ShortLengthId = 172799
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 172800,
                        ShortLengthId = 172801
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6480,
            Id = 638109,
            Name = "You've Got to Have Chaos Burnin' in You"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 5940,
            Id = 638110,
            Name = "A Scandal in the Night"
        )
    ),
    Song(
        Title = "Il Grande Baboomba",
        Artist =  "Zucchero & Mousse T",
        Length = 10213,
        ShortLength = 5633,
        Ids = [
            RegionId(
                Region = REGION_ITALY,
                Id = 0x008c9870
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 81,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638114,
                    Name = "Sono Un Fenomeno e Sai Perchè"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 172802,
                        ShortLengthId = 172803
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 172804,
                        ShortLengthId = 172805
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 172806,
                        ShortLengthId = 172807
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 7610,
            Id = 638112,
            Name = "Che Devo Fare Brutta Figura"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 7070,
            Id = 638113,
            Name = "C'Ho Una Calamita per la Sfiga"
        )
    ),
    Song(
        Title = "El Universo Sobre Mi",
        Artist =  "Amaral",
        Length = 12199,
        ShortLength = 5655,
        Ids = [
            RegionId(
                Region = REGION_SPAIN,
                Id = 0x008ca210
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 95,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638117,
                    Name = "Sólo Queda Una Vela"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 172808,
                        ShortLengthId = 172809
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 172810,
                        ShortLengthId = 172811
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 172812,
                        ShortLengthId = 172813
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6960,
            Id = 638115,
            Name = "Ya Se Van Los Invitados"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6420,
            Id = 638116,
            Name = "Que Estoy Sola en Medio de Un Montón de Gente"
        )
    ),
    Song(
        Title = "Sin Ti No Soy Nada",
        Artist =  "Amaral",
        Length = 13107,
        ShortLength = 6633,
        Ids = [
            RegionId(
                Region = REGION_SPAIN,
                Id = 0x008c9840
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 62,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638120,
                    Name = "Las Noches de Juerga Se Vuelven Amargas"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 172814,
                        ShortLengthId = 172815
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 172816,
                        ShortLengthId = 172817
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 172818,
                        ShortLengthId = 172819
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 7610,
            Id = 638118,
            Name = "Mi Mundo Es Pequeño Y Mi Corazón Pedacitos de Hielo"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 7070,
            Id = 638119,
            Name = "En Lo Más Cierto Y Profundo Del Alma"
        )
    ),
    Song(
        Title = "Estoy Por Ti",
        Artist =  "Amistades Peligrosas",
        Length = 14053,
        ShortLength = 6935,
        Ids = [
            RegionId(
                Region = REGION_SPAIN,
                Id = 0x008c4830
            )
        ],
        Parts = [
            SongPart(
                Name = "Alberto",
                Id = 0,
                Phrases = 80,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638123,
                    Name = "Citandonos a Ciegas en Un Viejo Hotel"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 172820,
                        ShortLengthId = 172821
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 172822,
                        ShortLengthId = 172823
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 172824,
                        ShortLengthId = 172825
                    )
                }
            ),
            SongPart(
                Name = "Cristina",
                Id = 1,
                Phrases = 86,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638124,
                    Name = "Sin Nombre, Sin Pasado Y Sin Querer Saber"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 172826,
                        ShortLengthId = 172827
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 172828,
                        ShortLengthId = 172829
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 172830,
                        ShortLengthId = 172831
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6320,
            Id = 638121,
            Name = "Hoy Voy a Ir Al Grano Te Voy a Meter Mano"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 5780,
            Id = 638122,
            Name = "Sesenta Y Nueve Formas de Pasarlo Bien"
        )
    ),
    Song(
        Title = "Cuando Zarpa El Amor",
        Artist =  "Camela",
        Length = 15465,
        ShortLength = 7511,
        Ids = [
            RegionId(
                Region = REGION_SPAIN,
                Id = 0x008c7920
            )
        ],
        Parts = [
            SongPart(
                Name = "Ángeles",
                Id = 0,
                Phrases = 61,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638127,
                    Name = "¿Por Qué Voy a Mentir?"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 172832,
                        ShortLengthId = 172833
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 172834,
                        ShortLengthId = 172835
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 172836,
                        ShortLengthId = 172837
                    )
                }
            ),
            SongPart(
                Name = "Dionisio",
                Id = 1,
                Phrases = 61,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638128,
                    Name = "Estoy Muerto en Vida Si No Estás Aquí"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 172838,
                        ShortLengthId = 172839
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 172840,
                        ShortLengthId = 172841
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 172842,
                        ShortLengthId = 172843
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6660,
            Id = 638125,
            Name = "Dime Que Sientes Lo Mismo Que Yo"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6120,
            Id = 638126,
            Name = "No Podemos Hacer Nada Por Cambiar El Rumbo Que Marcó"
        )
    ),
    Song(
        Title = "Bulería",
        Artist =  "David Bisbal",
        Length = 12803,
        ShortLength = 6989,
        Ids = [
            RegionId(
                Region = REGION_SPAIN,
                Id = 0x008c5040
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 143,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638131,
                    Name = "Quiero Ser Tu Calma Y Tempestad"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 172844,
                        ShortLengthId = 172845
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 172846,
                        ShortLengthId = 172847
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 172848,
                        ShortLengthId = 172849
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6800,
            Id = 638129,
            Name = "Ay Virgencita Del Cielo, Como la Quiero"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6260,
            Id = 638130,
            Name = "Ay Tienes El Embrujo de la Luna"
        )
    ),
    Song(
        Title = "Camina Y Ven",
        Artist =  "David Bisbal",
        Length = 13103,
        ShortLength = 7649,
        Ids = [
            RegionId(
                Region = REGION_SPAIN,
                Id = 0x008c5bb0
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 113,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638134,
                    Name = "El Tiempo Se Nos Va Y Nunca Volverá"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 172850,
                        ShortLengthId = 172851
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 172852,
                        ShortLengthId = 172853
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 172854,
                        ShortLengthId = 172855
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 7290,
            Id = 638132,
            Name = "Perdiendo Vuelo Entre El Cielo Y Tus Ojos"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6750,
            Id = 638133,
            Name = "Contando Estrellas Al Amanecer"
        )
    ),
    Song(
        Title = "Búscate Un Hombre Que Te Quiera",
        Artist =  "El Arrebato",
        Length = 11323,
        ShortLength = 5827,
        Ids = [
            RegionId(
                Region = REGION_SPAIN,
                Id = 0x008ca000
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 105,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638137,
                    Name = "Miramé No Ves Que Soy Flamenco"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 172856,
                        ShortLengthId = 172857
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 172858,
                        ShortLengthId = 172859
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 172860,
                        ShortLengthId = 172861
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6500,
            Id = 638135,
            Name = "Ya Tengo Echa la Maleta"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 5960,
            Id = 638136,
            Name = "Yo Te Juro Que Te Adoro"
        )
    ),
    Song(
        Title = "Una Noche Con Arte",
        Artist =  "El Arrebato",
        Length = 12519,
        ShortLength = 6511,
        Ids = [
            RegionId(
                Region = REGION_SPAIN,
                Id = 0x008c5db0
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 139,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638140,
                    Name = "Quiero Cantarte Bajito Al O'Do Canciones de Amor"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 172862,
                        ShortLengthId = 172863
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 172864,
                        ShortLengthId = 172865
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 172866,
                        ShortLengthId = 172867
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 7300,
            Id = 638138,
            Name = "Y El 14 de Febrero Para Mí Nunca Existió"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6760,
            Id = 638139,
            Name = "No No No No No No Voy a Devorarte"
        )
    ),
    Song(
        Title = "Que yo no lo Sabía",
        Artist =  "Elefantes",
        Length = 12103,
        ShortLength = 6997,
        Ids = [
            RegionId(
                Region = REGION_SPAIN,
                Id = 0x008c70b0
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 75,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638143,
                    Name = "Todo Es Magia, Todo Es Arte"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 172868,
                        ShortLengthId = 172869
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 172870,
                        ShortLengthId = 172871
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 172872,
                        ShortLengthId = 172873
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6170,
            Id = 638141,
            Name = "Inundarías Todo Mi Ser de Alegría"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 5630,
            Id = 638142,
            Name = "Eres Lo Más Bonito Que He Visto en Mi Vida"
        )
    ),
    Song(
        Title = "Cuando Los Sapos Bailen Flamenco",
        Artist =  "Ella Baila Sola",
        Length = 9177,
        ShortLength = 5545,
        Ids = [
            RegionId(
                Region = REGION_SPAIN,
                Id = 0x008c76e0
            )
        ],
        Parts = [
            SongPart(
                Name = "Marilia",
                Id = 0,
                Phrases = 65,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638146,
                    Name = "Me Alegra Tanto Oír Tu Voz Aunque Dormido"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 172874,
                        ShortLengthId = 172875
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 172876,
                        ShortLengthId = 172877
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 172878,
                        ShortLengthId = 172879
                    )
                }
            ),
            SongPart(
                Name = "Marta",
                Id = 1,
                Phrases = 35,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638147,
                    Name = "Van a Cambiar Las Caras, Los Sueños, Los Días"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 172880,
                        ShortLengthId = 172881
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 172882,
                        ShortLengthId = 172883
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 172884,
                        ShortLengthId = 172885
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6650,
            Id = 638144,
            Name = "Como Un Vaso Después de Beber El Trago Más Dulce"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6110,
            Id = 638145,
            Name = "Prefiero Que Estés a Mi Lado Que No Tengas Nada"
        )
    ),
    Song(
        Title = "Lo Echamos A Suertes",
        Artist =  "Ella Baila Sola",
        Length = 11893,
        ShortLength = 6583,
        Ids = [
            RegionId(
                Region = REGION_SPAIN,
                Id = 0x008c5780
            )
        ],
        Parts = [
            SongPart(
                Name = "Marta",
                Id = 0,
                Phrases = 62,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638150,
                    Name = "Porqué No Me Arreglé Para la Última Cita"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 172886,
                        ShortLengthId = 172887
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 172888,
                        ShortLengthId = 172889
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 172890,
                        ShortLengthId = 172891
                    )
                }
            ),
            SongPart(
                Name = "Marilia",
                Id = 1,
                Phrases = 58,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638151,
                    Name = "Porqué Ya No Es Mi Tipo"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 172892,
                        ShortLengthId = 172893
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 172894,
                        ShortLengthId = 172895
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 172896,
                        ShortLengthId = 172897
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6820,
            Id = 638148,
            Name = "Será Que Nuestra Vida Ya No Es Diferente"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6280,
            Id = 638149,
            Name = "Será Que la Rutina Ha Sido Mas Mas Fuerte"
        )
    ),
    Song(
        Title = "La Culpa Fue Del Cha-Cha-Chá",
        Artist =  "Gabinete Caligari",
        Length = 11095,
        ShortLength = 6261,
        Ids = [
            RegionId(
                Region = REGION_SPAIN,
                Id = 0x008c72a0
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 65,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638154,
                    Name = "Yo Me Asomaba Al Balcón de Tu Escote"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 172898,
                        ShortLengthId = 172899
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 172900,
                        ShortLengthId = 172901
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 172902,
                        ShortLengthId = 172903
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6180,
            Id = 638152,
            Name = "Mientras Me Arrimaba a Tan Brava Mujer"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 5640,
            Id = 638153,
            Name = "Entre Olés, Ovaciones Y Aclamaciones de Satisfacción"
        )
    ),
    Song(
        Title = "Iberia Sumergida",
        Artist =  "Héroes del Silencio",
        Length = 12093,
        ShortLength = 6249,
        Ids = [
            RegionId(
                Region = REGION_SPAIN,
                Id = 0x008ca400
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 61,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638157,
                    Name = "La Venganza Es Un Trasto Tan Inútil"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 172904,
                        ShortLengthId = 172905
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 172906,
                        ShortLengthId = 172907
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 172908,
                        ShortLengthId = 172909
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6970,
            Id = 638155,
            Name = "La Rabia Insolente de Mi Juventud"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6430,
            Id = 638156,
            Name = "La Ingenuidad Nos Absuelve de Equivocarnos"
        )
    ),
    Song(
        Title = "Mar adentro",
        Artist =  "Héroes del Silencio",
        Length = 12153,
        ShortLength = 5103,
        Ids = [
            RegionId(
                Region = REGION_SPAIN,
                Id = 0x008c6ea0
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 53,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638160,
                    Name = "Y Por Fin He Encontrado El Camino"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 172910,
                        ShortLengthId = 172911
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 172912,
                        ShortLengthId = 172913
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 172914,
                        ShortLengthId = 172915
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 7760,
            Id = 638158,
            Name = "Ardía El Recuerdo en Mi Interior"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 7220,
            Id = 638159,
            Name = "La Tumba Que Sé Que Me Espera"
        )
    ),
    Song(
        Title = "Te perdí",
        Artist =  "Iguana Tango",
        Length = 11051,
        ShortLength = 4979,
        Ids = [
            RegionId(
                Region = REGION_SPAIN,
                Id = 0x008c5240
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 65,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638163,
                    Name = "Son Las Migajas de Tu Amor"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 172916,
                        ShortLengthId = 172917
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 172918,
                        ShortLengthId = 172919
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 172920,
                        ShortLengthId = 172921
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6810,
            Id = 638161,
            Name = "Dices Que Llevas Un Tiempo Dándole Vueltas"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6270,
            Id = 638162,
            Name = "No Sabes Si Yo Soy El Mismo O He Cambiado"
        )
    ),
    Song(
        Title = "La Flaca",
        Artist =  "Jarabe De Palo",
        Length = 13089,
        ShortLength = 6293,
        Ids = [
            RegionId(
                Region = REGION_SPAIN,
                Id = 0x008c59b0
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 63,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638166,
                    Name = "Dice Que así El Hambre Engaña"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 172922,
                        ShortLengthId = 172923
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 172924,
                        ShortLengthId = 172925
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 172926,
                        ShortLengthId = 172927
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 7280,
            Id = 638164,
            Name = "Yo Daría Lo Que Fuera"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6740,
            Id = 638165,
            Name = "Cien Libras de Piel Y Hueso, Cuarenta Kilos de Salsa"
        )
    ),
    Song(
        Title = "Cadillac Solitario",
        Artist =  "Loquillo Y Trogloditas",
        Length = 12927,
        ShortLength = 6833,
        Ids = [
            RegionId(
                Region = REGION_SPAIN,
                Id = 0x008c74c0
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 80,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638169,
                    Name = "Me Han Atrapado Luces de Ciudad"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 172928,
                        ShortLengthId = 172929
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 172930,
                        ShortLengthId = 172931
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 172932,
                        ShortLengthId = 172933
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6640,
            Id = 638167,
            Name = "Siempre Quise Ir a L.A"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6100,
            Id = 638168,
            Name = "No Sé Que Aventuras Correré Sin Ti"
        )
    ),
    Song(
        Title = "Caminando Por La Vida",
        Artist =  "Melendi",
        Length = 10187,
        ShortLength = 5193,
        Ids = [
            RegionId(
                Region = REGION_SPAIN,
                Id = 0x008c2b90
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 105,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638172,
                    Name = "Se Me Van Solo' Lo' Pie'"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 172934,
                        ShortLengthId = 172935
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 172936,
                        ShortLengthId = 172937
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 172938,
                        ShortLengthId = 172939
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 7450,
            Id = 638170,
            Name = "Tengo Alergía en El Corazón"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6910,
            Id = 638171,
            Name = "De Copiloto Llevo El Sol"
        )
    ),
    Song(
        Title = "Con La Luna Llena",
        Artist =  "Melendi",
        Length = 9763,
        ShortLength = 6175,
        Ids = [
            RegionId(
                Region = REGION_SPAIN,
                Id = 0x008c9c30
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 86,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638175,
                    Name = "Pa' Hacer To'vía Má' Bonito"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 172940,
                        ShortLengthId = 172941
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 172942,
                        ShortLengthId = 172943
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 172944,
                        ShortLengthId = 172945
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6480,
            Id = 638173,
            Name = "Sentado en Un Coche de Hielo Que Se Derrite Cada Amanecer"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 5940,
            Id = 638174,
            Name = "Pedirte Que Me Enredes Hoy en Tu Pelo"
        )
    ),
    Song(
        Title = "Hablando En Plata",
        Artist =  "Melendi",
        Length = 9217,
        ShortLength = 5047,
        Ids = [
            RegionId(
                Region = REGION_SPAIN,
                Id = 0x008c2d80
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 98,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638178,
                    Name = "Me He Creído Lo Increíble"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 172946,
                        ShortLengthId = 172947
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 172948,
                        ShortLengthId = 172949
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 172950,
                        ShortLengthId = 172951
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 7460,
            Id = 638176,
            Name = "Subiendo Al Cielo, Bajando Al Moro"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6920,
            Id = 638177,
            Name = "Me Burlé en la Cara de la Ironía"
        )
    ),
    Song(
        Title = "Frío Sin Ti",
        Artist =  "Navajita Plateá",
        Length = 11853,
        ShortLength = 7223,
        Ids = [
            RegionId(
                Region = REGION_SPAIN,
                Id = 0x008c4a60
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 62,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638181,
                    Name = "Es Que la Noche a Mí Me Quemaba"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 172952,
                        ShortLengthId = 172953
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 172954,
                        ShortLengthId = 172955
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 172956,
                        ShortLengthId = 172957
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6330,
            Id = 638179,
            Name = "Lloraba la Madrugada"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 5790,
            Id = 638180,
            Name = "La Tentación de Pecar Me Daba"
        )
    ),
    Song(
        Title = "Noches de Bohemia",
        Artist =  "Navajita Plateá",
        Length = 12403,
        ShortLength = 7993,
        Ids = [
            RegionId(
                Region = REGION_SPAIN,
                Id = 0x008c4c60
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 82,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638184,
                    Name = "Pero El Aire Me Trae Aromas de Recuerdo"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 172958,
                        ShortLengthId = 172959
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 172960,
                        ShortLengthId = 172961
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 172962,
                        ShortLengthId = 172963
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6340,
            Id = 638182,
            Name = "¿Cómo Te Olvidaste de Eso?"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 5800,
            Id = 638183,
            Name = "Graba' en Mi Pensamiento"
        )
    ),
    Song(
        Title = "Ojú",
        Artist =  "Las Niñas",
        Length = 10959,
        ShortLength = 6163,
        HasRapOption = true,
        Ids = [
            RegionId(
                Region = REGION_SPAIN,
                Id = 0x008c9e20
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 114,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638187,
                    Name = "El Triunfo Manejado Por Los Hilos Del Mercado"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 172964,
                        NormalLengthRapId = 172965,
                        ShortLengthId = 172966
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 172967,
                        NormalLengthRapId = 172968,
                        ShortLengthId = 172969
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 172970,
                        NormalLengthRapId = 172971,
                        ShortLengthId = 172972
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6490,
            Id = 638185,
            Name = "¡Decimos No!"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 5950,
            Id = 638186,
            Name = "Corralito, Corralejo"
        )
    ),
    Song(
        Title = "Dámelo Ya",
        Artist =  "Pastora Soler",
        Length = 11753,
        ShortLength = 7865,
        Ids = [
            RegionId(
                Region = REGION_SPAIN,
                Id = 0x008c9460
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 93,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638190,
                    Name = "Que Me Mareas"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 172973,
                        ShortLengthId = 172974
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 172975,
                        ShortLengthId = 172976
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 172977,
                        ShortLengthId = 172978
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 7140,
            Id = 638188,
            Name = "Que Puntito Tiene la Noche"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6600,
            Id = 638189,
            Name = "El Tiempo Vuela Y Se Va la Luna"
        )
    ),
    Song(
        Title = "Tengo",
        Artist =  "Queco",
        Length = 11157,
        ShortLength = 5401,
        Ids = [
            RegionId(
                Region = REGION_SPAIN,
                Id = 0x008c9660
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 138,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638193,
                    Name = "Y Si Llueve, Abre Tu Paragüas"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 172979,
                        ShortLengthId = 172980
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 172981,
                        ShortLengthId = 172982
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 172983,
                        ShortLengthId = 172984
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 7600,
            Id = 638191,
            Name = "Buscando la Primera Luz Del Alba"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 7060,
            Id = 638192,
            Name = "Para Que Ntiendas Que Nunca He Dejado de Quererte"
        )
    ),
    Song(
        Title = "Idiota",
        Artist =  "Los Ronaldos",
        Length = 10435,
        ShortLength = 6313,
        Ids = [
            RegionId(
                Region = REGION_SPAIN,
                Id = 0x008c9a30
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 105,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638196,
                    Name = "Te Lo Digo a la Cara"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 172985,
                        ShortLengthId = 172986
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 172987,
                        ShortLengthId = 172988
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 172989,
                        ShortLengthId = 172990
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6020,
            Id = 638194,
            Name = "¡No Será Que Eres Un Cabezota!"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 5480,
            Id = 638195,
            Name = "¡No Será Que Eres Un Poco Idiota!"
        )
    ),
    Song(
        Title = "Llevo Tu Voz",
        Artist =  "La Sonrisa De Julia",
        Length = 13463,
        ShortLength = 5637,
        Ids = [
            RegionId(
                Region = REGION_SPAIN,
                Id = 0x008ca810
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 50,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638199,
                    Name = "El Cielo Está Lleno de Ti"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 172991,
                        ShortLengthId = 172992
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 172993,
                        ShortLengthId = 172994
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 172995,
                        ShortLengthId = 172996
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 7440,
            Id = 638197,
            Name = "Sigues Creciendo en Mí Jardín"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6900,
            Id = 638198,
            Name = "Sé Rescatar Toda Tu Piel"
        )
    ),
    Song(
        Title = "Eres Un Enfermo",
        Artist =  "Las Supremas de Móstoles",
        Length = 9501,
        ShortLength = 5605,
        Ids = [
            RegionId(
                Region = REGION_SPAIN,
                Id = 0x008ca600
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 127,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638202,
                    Name = "Con El Disco Duro, la Pantalla Y El Ratón"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 172997,
                        ShortLengthId = 172998
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 172999,
                        ShortLengthId = 173000
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 173001,
                        ShortLengthId = 173002
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6980,
            Id = 638200,
            Name = "Te Salen Más Baratas Las Mujeres Del PC"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6440,
            Id = 638201,
            Name = "Uve Doble Uve Tías Güenas Punto Com"
        )
    ),
    Song(
        Title = "Sway",
        Artist =  "Bic Runga",
        Length = 13135,
        ShortLength = 7103,
        Ids = [
            RegionId(
                Region = REGION_AUSTRALIA,
                Id = 0x008c7b40
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 101,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638205,
                    Name = "Don't Let Me Drown"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 173003,
                        ShortLengthId = 173004
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 173005,
                        ShortLengthId = 173006
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 173007,
                        ShortLengthId = 173008
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6650,
            Id = 638203,
            Name = "I Fall Into an Ocean of You"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6110,
            Id = 638204,
            Name = "Why Everything's Turned Inside Out"
        )
    ),
    Song(
        Title = "Born To Try",
        Artist =  "Delta Goodrem",
        Length = 12551,
        ShortLength = 7903,
        Ids = [
            RegionId(
                Region = REGION_AUSTRALIA,
                Id = 0x008c60c0
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 74,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638208,
                    Name = "Sometimes You've Got to Sacrifice the Things You Like"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 173009,
                        ShortLengthId = 173010
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 173011,
                        ShortLengthId = 173012
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 173013,
                        ShortLengthId = 173014
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 7290,
            Id = 638206,
            Name = "Protected from the Walls of Love"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6750,
            Id = 638207,
            Name = "Remove the Clouds, Look at the Bigger Picture"
        )
    ),
    Song(
        Title = "It's Too Late",
        Artist =  "Evermore",
        Length = 11825,
        ShortLength = 5105,
        Ids = [
            RegionId(
                Region = REGION_AUSTRALIA,
                Id = 0x008c7970
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 70,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638211,
                    Name = "Ride On, Ride 'Till Early Morning Turn"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 173015,
                        ShortLengthId = 173016
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 173017,
                        ShortLengthId = 173018
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 173019,
                        ShortLengthId = 173020
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6640,
            Id = 638209,
            Name = "Monday Morning, Hesitate"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6100,
            Id = 638210,
            Name = "Tuesday Evening, Pack My Bags"
        )
    ),
    Song(
        Title = "New Sensation",
        Artist =  "INXS",
        Length = 11039,
        ShortLength = 7207,
        Ids = [
            RegionId(
                Region = REGION_AUSTRALIA,
                Id = 0x008c7580
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 64,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638214,
                    Name = "Dream, Baby, Dream"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 173021,
                        ShortLengthId = 173022
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 173023,
                        ShortLengthId = 173024
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 173025,
                        ShortLengthId = 173026
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6170,
            Id = 638212,
            Name = "Live, Baby, Live"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 5630,
            Id = 638213,
            Name = "Sleep, Baby, Sleep"
        )
    ),
    Song(
        Title = "Scar",
        Artist =  "Missy Higgins",
        Length = 10437,
        ShortLength = 6489,
        Ids = [
            RegionId(
                Region = REGION_AUSTRALIA,
                Id = 0x008c7d10
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 108,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638217,
                    Name = "Did You Think We'd All Dream the Same?"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 173027,
                        ShortLengthId = 173028
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 173029,
                        ShortLengthId = 173030
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 173031,
                        ShortLengthId = 173032
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6660,
            Id = 638215,
            Name = "Doesn't That Sound Familiar?"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6120,
            Id = 638216,
            Name = "Doesn't That Hit Too Close to Home?"
        )
    ),
    Song(
        Title = "To The Moon And Back",
        Artist =  "Savage Garden",
        Length = 12465,
        ShortLength = 7125,
        Ids = [
            RegionId(
                Region = REGION_AUSTRALIA,
                Id = 0x008c62b0
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 80,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638220,
                    Name = "If Love Was Red, Then She Was Color Blind"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 173033,
                        ShortLengthId = 173034
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 173035,
                        ShortLengthId = 173036
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 173037,
                        ShortLengthId = 173038
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 7300,
            Id = 638218,
            Name = "She Packs Her Bags for Outer Space"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6760,
            Id = 638219,
            Name = "I've Got a Ticket for a World Where We Belong"
        )
    ),
    Song(
        Title = "What About Me",
        Artist =  "Shannon Noll",
        Length = 10113,
        ShortLength = 4845,
        Ids = [
            RegionId(
                Region = REGION_AUSTRALIA,
                Id = 0x008c7390
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 82,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638223,
                    Name = "Sometimes I Wish for More than I've Got"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 173039,
                        ShortLengthId = 173040
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 173041,
                        ShortLengthId = 173042
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 173043,
                        ShortLengthId = 173044
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 7760,
            Id = 638221,
            Name = "I've Had Enough Now I Want My Share"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 7220,
            Id = 638222,
            Name = "You Just Take More than You Give"
        )
    ),
    Song(
        Title = "My Boyfriend's Back",
        Artist =  "The Spazzys",
        Length = 7935,
        ShortLength = 5915,
        Ids = [
            RegionId(
                Region = REGION_AUSTRALIA,
                Id = 0x008c7750
            )
        ],
        Parts = [
            SongPart(
                Name = "Lucy",
                Id = 0,
                Phrases = 51,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638226,
                    Name = "He's Gonna Save My Reputation"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 173045,
                        ShortLengthId = 173046
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 173047,
                        ShortLengthId = 173048
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 173049,
                        ShortLengthId = 173050
                    )
                }
            ),
            SongPart(
                Name = "The Band",
                Id = 1,
                Phrases = 37,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638227,
                    Name = "If I Were You I'd Take a Permanent Vacation"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 173051,
                        ShortLengthId = 173052
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 173053,
                        ShortLengthId = 173054
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 173055,
                        ShortLengthId = 173056
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6180,
            Id = 638224,
            Name = "You've Been Spreading Lies That I Was Untrue"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 5640,
            Id = 638225,
            Name = "You're a Big Man Now but He'll Cut You Down to Size"
        )
    ),
    Song(
        Title = "The Sun Always Shines On TV",
        Artist =  "A-ha",
        Length = 13733,
        ShortLength = 9161,
        Ids = [
            RegionId(
                Region = REGION_NORWAY,
                Id = 0x008c7420
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 48,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638230,
                    Name = "I'm Drifting Gloomily Through Time"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 173057,
                        ShortLengthId = 173058
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 173059,
                        ShortLengthId = 173060
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 173061,
                        ShortLengthId = 173062
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 7120,
            Id = 638228,
            Name = "Nothing There to Ease the Pressure"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6580,
            Id = 638229,
            Name = "All My Powers Waste Away"
        )
    ),
    Song(
        Title = "Gal av lengsel",
        Artist =  "Arne Schau-Knudsen",
        Length = 11221,
        ShortLength = 4341,
        Ids = [
            RegionId(
                Region = REGION_NORWAY,
                Id = 0x008c4330
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 100,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638233,
                    Name = "Jeg Har Fått en Stemme Inne I Hodet Mitt"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 173063,
                        ShortLengthId = 173064
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 173065,
                        ShortLengthId = 173066
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 173067,
                        ShortLengthId = 173068
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6320,
            Id = 638231,
            Name = "Får Jeg Alltid Yndlingsplassen"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 5780,
            Id = 638232,
            Name = "Jeg Må Ikke Motsi Deg Hver Dag"
        )
    ),
    Song(
        Title = "Girl In Oslo",
        Artist =  "Bigbang",
        Length = 13165,
        ShortLength = 5595,
        Ids = [
            RegionId(
                Region = REGION_NORWAY,
                Id = 0x008c7060
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 66,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638236,
                    Name = "I Kiss Your Shoulder and Your Sleepy Head"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 173069,
                        ShortLengthId = 173070
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 173071,
                        ShortLengthId = 173072
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 173073,
                        ShortLengthId = 173074
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6650,
            Id = 638234,
            Name = "Won't You Meet Me by the Station"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6110,
            Id = 638235,
            Name = "Nothing Between You and Calvin Klein"
        )
    ),
    Song(
        Title = "Wild At Heart",
        Artist =  "David",
        Length = 8641,
        ShortLength = 5399,
        Ids = [
            RegionId(
                Region = REGION_NORWAY,
                Id = 0x008c8f90
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 68,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638239,
                    Name = "People Say That I'm Not That Smart"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 173075,
                        ShortLengthId = 173076
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 173077,
                        ShortLengthId = 173078
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 173079,
                        ShortLengthId = 173080
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6500,
            Id = 638237,
            Name = "But I'm Standing on My Own Feet This Time"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 5960,
            Id = 638238,
            Name = "People Say That I'm Not That Strong"
        )
    ),
    Song(
        Title = "Lenge Leve Livet",
        Artist =  "Dollie",
        Length = 9619,
        ShortLength = 4579,
        Ids = [
            RegionId(
                Region = REGION_NORWAY,
                Id = 0x008ca500
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 54,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638242,
                    Name = "Våpen Blir Varme Mens Kroppe Blir Kalde"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 173081,
                        ShortLengthId = 173082
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 173083,
                        ShortLengthId = 173084
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 173085,
                        ShortLengthId = 173086
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 7460,
            Id = 638240,
            Name = "Himmel Og Helvete over OSs Alle"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6920,
            Id = 638241,
            Name = "Hvor Mange Flere Martyrer Må Falle"
        )
    ),
    Song(
        Title = "Splitter pine",
        Artist =  "Dumdum Boys",
        Length = 13305,
        ShortLength = 4319,
        Ids = [
            RegionId(
                Region = REGION_NORWAY,
                Id = 0x008c8d90
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 55,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638245,
                    Name = "Noe Sier Meg at Jeg Er Helt Klar for Paradis"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 173087,
                        ShortLengthId = 173088
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 173089,
                        ShortLengthId = 173090
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 173091,
                        ShortLengthId = 173092
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6490,
            Id = 638243,
            Name = "Det Er Deilig å Sløve I Skyggen"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 5950,
            Id = 638244,
            Name = "Store Høvding Skviser Litt Hardere"
        )
    ),
    Song(
        Title = "På'an igjen",
        Artist =  "Jan Eggum",
        Length = 14223,
        ShortLength = 6455,
        Ids = [
            RegionId(
                Region = REGION_NORWAY,
                Id = 0x008c8bb0
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 92,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638248,
                    Name = "Rock'n Roll Ble Til Vals"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 173093,
                        ShortLengthId = 173094
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 173095,
                        ShortLengthId = 173096
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 173097,
                        ShortLengthId = 173098
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6480,
            Id = 638246,
            Name = "De Syns Livets Vei Skal være Sånn"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 5940,
            Id = 638247,
            Name = "\"Sammen Skal VI være Til Døden Skiller Kjære\""
        )
    ),
    Song(
        Title = "Vi seiler vår egen sjø",
        Artist =  "Kaptein Sabeltann",
        Length = 8977,
        ShortLength = 5095,
        Ids = [
            RegionId(
                Region = REGION_NORWAY,
                Id = 0x008c8990
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 42,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638251,
                    Name = "Drømmen Kan Ingen Ta Fra Oss"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 173099,
                        ShortLengthId = 173100
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 173101,
                        ShortLengthId = 173102
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 173103,
                        ShortLengthId = 173104
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6020,
            Id = 638249,
            Name = "Nå Kan Ingen Stanse Oss"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 5480,
            Id = 638250,
            Name = "Her Er Det Plass Til en Skummel Banditt"
        )
    ),
    Song(
        Title = "In The Air Tonight",
        Artist =  "Kine",
        Length = 12495,
        ShortLength = 4987,
        Ids = [
            RegionId(
                Region = REGION_NORWAY,
                Id = 0x008c4540
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 88,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638254,
                    Name = "It's No Stranger to You and Me"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 173105,
                        ShortLengthId = 173106
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 173107,
                        ShortLengthId = 173108
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 173109,
                        ShortLengthId = 173110
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6330,
            Id = 638252,
            Name = "It's the First Time, the Last Time We Ever Met"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 5790,
            Id = 638253,
            Name = "It's All Been a Pack of Lies"
        )
    ),
    Song(
        Title = "My Lullaby",
        Artist =  "Maria Mena",
        Length = 8573,
        ShortLength = 5127,
        Ids = [
            RegionId(
                Region = REGION_NORWAY,
                Id = 0x008c87b0
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 31,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638257,
                    Name = "Ask Me When I Start to Weep"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 173111,
                        ShortLengthId = 173112
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 173113,
                        ShortLengthId = 173114
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 173115,
                        ShortLengthId = 173116
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 7610,
            Id = 638255,
            Name = "You Said Those Words That Made Me Cry"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 7070,
            Id = 638256,
            Name = "Was It My Fault They Lead You in the Wrong Direction?"
        )
    ),
    Song(
        Title = "Loving You Girl",
        Artist =  "Opus X",
        Length = 8931,
        ShortLength = 5397,
        HasRapOption = true,
        Ids = [
            RegionId(
                Region = REGION_NORWAY,
                Id = 0x008ca320
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 68,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638260,
                    Name = "This Picture of You and Me, Wasn't It Meant to Be"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 173117,
                        NormalLengthRapId = 173118,
                        ShortLengthId = 173119
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 173120,
                        NormalLengthRapId = 173121,
                        ShortLengthId = 173122
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 173123,
                        NormalLengthRapId = 173124,
                        ShortLengthId = 173125
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 7450,
            Id = 638258,
            Name = "Jump Into a Cab on Fifty-Ninth Street"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6910,
            Id = 638259,
            Name = "I'll Always Be Lost in You"
        )
    ),
    Song(
        Title = "Sommerflørt",
        Artist =  "Philip & Sandra",
        Length = 10209,
        ShortLength = 4787,
        Ids = [
            RegionId(
                Region = REGION_NORWAY,
                Id = 0x008ca100
            )
        ],
        Parts = [
            SongPart(
                Name = "Phillip", // Yes it's spelled wrong
                Id = 0,
                Phrases = 55,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638263,
                    Name = "I Verste Fall Sende Et Brev Til Deg"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 173126,
                        ShortLengthId = 173127
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 173128,
                        ShortLengthId = 173129
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 173130,
                        ShortLengthId = 173131
                    )
                }
            ),
            SongPart(
                Name = "Sandra",
                Id = 1,
                Phrases = 41,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638264,
                    Name = "Så Jeg Venter at du Ringer Opp"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 173132,
                        ShortLengthId = 173133
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 173134,
                        ShortLengthId = 173135
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 173136,
                        ShortLengthId = 173137
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 7440,
            Id = 638261,
            Name = "Jeg Vet du Ikke Har Glemt at Jeg Var Din Favoritt"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6900,
            Id = 638262,
            Name = "Du Sa: \"Kan du Følge Mæ Heim I Kvæld?\""
        )
    ),
    Song(
        Title = "Ut Mot Havet",
        Artist =  "Rune Rudberg",
        Length = 12203,
        ShortLength = 6529,
        Ids = [
            RegionId(
                Region = REGION_NORWAY,
                Id = 0x008c95b0
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 86,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638267,
                    Name = "Jeg Ser Et Bilde Av Et Ungt Og Lykkelig Par"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 173138,
                        ShortLengthId = 173139
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 173140,
                        ShortLengthId = 173141
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 173142,
                        ShortLengthId = 173143
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6980,
            Id = 638265,
            Name = "Du Lokker Meg Med Et Smil"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6440,
            Id = 638266,
            Name = "Der Drømmer Blir Sanne, Og Vinden Gir Svar"
        )
    ),
    Song(
        Title = "Lukk opp din hjertedør",
        Artist =  "Sputnik",
        Length = 8573,
        ShortLength = 5277,
        Ids = [
            RegionId(
                Region = REGION_NORWAY,
                Id = 0x008c85c0
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 56,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638270,
                    Name = "Og Slipp Solen Inn"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 173144,
                        ShortLengthId = 173145
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 173146,
                        ShortLengthId = 173147
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 173148,
                        ShortLengthId = 173149
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 7600,
            Id = 638268,
            Name = "Lyse I Ditt Smil"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 7060,
            Id = 638269,
            Name = "Det Bor Et Smil I Alle Mennesker Når du Møter Dem"
        )
    ),
    Song(
        Title = "Forelska i lærer'n",
        Artist =  "The Kids",
        Length = 10995,
        ShortLength = 6273,
        Ids = [
            RegionId(
                Region = REGION_NORWAY,
                Id = 0x008c83d0
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 44,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638273,
                    Name = "Hun Sier \"Kom Tilbake Om Fire År\""
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 173150,
                        ShortLengthId = 173151
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 173152,
                        ShortLengthId = 173153
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 173154,
                        ShortLengthId = 173155
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 7140,
            Id = 638271,
            Name = "Hun Har Blå øYne ER Bestandig Glad"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6600,
            Id = 638272,
            Name = "Jeg Sender Lapper Men Jeg Få'Kke No' Svar"
        )
    ),
    Song(
        Title = "Sunday People",
        Artist =  "The Monroes",
        Length = 10519,
        ShortLength = 6987,
        Ids = [
            RegionId(
                Region = REGION_NORWAY,
                Id = 0x008c93b0
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 55,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638276,
                    Name = "Time to Settle Down and Have Some Kids"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 173156,
                        ShortLengthId = 173157
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 173158,
                        ShortLengthId = 173159
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 173160,
                        ShortLengthId = 173161
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6970,
            Id = 638274,
            Name = "Looks like Any Other Mum I Know"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6430,
            Id = 638275,
            Name = "Mother's Changing Lovers Every Day"
        )
    ),
    Song(
        Title = "Cries Like A Baby",
        Artist =  "The September When",
        Length = 14111,
        ShortLength = 5289,
        Ids = [
            RegionId(
                Region = REGION_NORWAY,
                Id = 0x008c9190
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 40,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638279,
                    Name = "I Want to Know Her Deepest Feelings"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 173162,
                        ShortLengthId = 173163
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 173164,
                        ShortLengthId = 173165
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 173166,
                        ShortLengthId = 173167
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6960,
            Id = 638277,
            Name = "She Makes No Plans for My Days"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6420,
            Id = 638278,
            Name = "She Says It's Best Not to Know"
        )
    ),
    Song(
        Title = "Vil ha deg",
        Artist =  "Tine",
        Length = 10791,
        ShortLength = 6117,
        Ids = [
            RegionId(
                Region = REGION_NORWAY,
                Id = 0x008c7610
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 72,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638282,
                    Name = "Som Stjerner I Natten, ET Lys Som Viser Vei"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 173168,
                        ShortLengthId = 173169
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 173170,
                        ShortLengthId = 173171
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 173172,
                        ShortLengthId = 173173
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 7130,
            Id = 638280,
            Name = "Et Savn Ved Deg Hos Meg"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6590,
            Id = 638281,
            Name = "Snurrer Verden Rundt I Sirkler, Og Jeg Faller for Deg"
        )
    ),
    Song(
        Title = "Never Let It Go",
        Artist =  "Afro-Dite",
        Length = 8435,
        ShortLength = 5233,
        Ids = [
            RegionId(
                Region = REGION_SWEDEN,
                Id = 0x008c2eb0
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 63,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638285,
                    Name = "Surrender to the Beat up and Down"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 173174,
                        ShortLengthId = 173175
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 173176,
                        ShortLengthId = 173177
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 173178,
                        ShortLengthId = 173179
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 7140,
            Id = 638283,
            Name = "Forgetting All the Words of Advice"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6600,
            Id = 638284,
            Name = "We'll Be Reaching for the Top Tonight"
        )
    ),
    Song(
        Title = "ABC",
        Artist =  "Anna Book",
        Length = 9225,
        ShortLength = 5605,
        Ids = [
            RegionId(
                Region = REGION_SWEDEN,
                Id = 0x008c3090
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 68,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638288,
                    Name = "Do-Re-MI-Fa-So-La, La-Ti-Do"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 173180,
                        ShortLengthId = 173181
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 173182,
                        ShortLengthId = 173183
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 173184,
                        ShortLengthId = 173185
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 7600,
            Id = 638286,
            Name = "Du Är Den Bästa I Hela Klassen I Biologi"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 7060,
            Id = 638287,
            Name = "Matematik, Tillsammans Är Vi Två"
        )
    ),
    Song(
        Title = "Eloise",
        Artist =  "Arvingarna",
        Length = 9387,
        ShortLength = 4631,
        Ids = [
            RegionId(
                Region = REGION_SWEDEN,
                Id = 0x008c3290
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 57,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638291,
                    Name = "För Mig Är du Den Enda"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 173186,
                        ShortLengthId = 173187
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 173188,
                        ShortLengthId = 173189
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 173190,
                        ShortLengthId = 173191
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 7610,
            Id = 638289,
            Name = "När Jag Nu Ringer På, Öppnar du Då?"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 7070,
            Id = 638290,
            Name = "Jag Är Som en Boll I Ett Flipperspel"
        )
    ),
    Song(
        Title = "Ooa hela natten",
        Artist =  "Attack",
        Length = 12691,
        ShortLength = 5463,
        Ids = [
            RegionId(
                Region = REGION_SWEDEN,
                Id = 0x008c3490
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 91,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638294,
                    Name = "Helt I Dina Händer, Ta Mig Dit du Vill"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 173192,
                        ShortLengthId = 173193
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 173194,
                        ShortLengthId = 173195
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 173196,
                        ShortLengthId = 173197
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6020,
            Id = 638292,
            Name = "Skrämma Slag På Halva Stan"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 5480,
            Id = 638293,
            Name = "Hör du Ugglor I Mossen, Ja, Då Är Jag Där"
        )
    ),
    Song(
        Title = "Kom hem",
        Artist =  "Barbados",
        Length = 11117,
        ShortLength = 5799,
        Ids = [
            RegionId(
                Region = REGION_SWEDEN,
                Id = 0x008befa0
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 66,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638297,
                    Name = "Vi Glömmer Allt, Där Ute Är Det Så Kallt"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 173198,
                        ShortLengthId = 173199
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 173200,
                        ShortLengthId = 173201
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 173202,
                        ShortLengthId = 173203
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6330,
            Id = 638295,
            Name = "Du Gav Mig Löften, du Gav Mig Svek"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 5790,
            Id = 638296,
            Name = "Men Om du Stannar Kvar Och Ger Mig Chansen"
        )
    ),
    Song(
        Title = "Fångad av en stormvind",
        Artist =  "Carola",
        Length = 9007,
        ShortLength = 4715,
        Ids = [
            RegionId(
                Region = REGION_SWEDEN,
                Id = 0x008c3670
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 70,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638300,
                    Name = "Utan Saknad Lämnar Jag Min Trygga Hamn"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 173204,
                        ShortLengthId = 173205
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 173206,
                        ShortLengthId = 173207
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 173208,
                        ShortLengthId = 173209
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6480,
            Id = 638298,
            Name = "Plötsligt Står Jag I en Levande Orkan"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 5940,
            Id = 638299,
            Name = "För Stunder Som Har Flytt Kommer Aldrig Mer"
        )
    ),
    Song(
        Title = "Never Be Afraid Again",
        Artist =  "Christian Walz",
        Length = 11127,
        ShortLength = 8021,
        Ids = [
            RegionId(
                Region = REGION_SWEDEN,
                Id = 0x008c3860
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 76,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638303,
                    Name = "Stay for Silence, Stay for When"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 173210,
                        ShortLengthId = 173211
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 173212,
                        ShortLengthId = 173213
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 173214,
                        ShortLengthId = 173215
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6490,
            Id = 638301,
            Name = "I Will Let You Take Me Down to Your Underworld"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 5950,
            Id = 638302,
            Name = "No Use to SOS, When You Know You're Gonna Drown"
        )
    ),
    Song(
        Title = "Coming True",
        Artist =  "Daniel Lindström",
        Length = 10913,
        ShortLength = 5199,
        Ids = [
            RegionId(
                Region = REGION_SWEDEN,
                Id = 0x008bed90
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 74,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638306,
                    Name = "Reaching to Embrace Me"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 173216,
                        ShortLengthId = 173217
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 173218,
                        ShortLengthId = 173219
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 173220,
                        ShortLengthId = 173221
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6320,
            Id = 638304,
            Name = "Tonight Must Be a Magic Night"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 5780,
            Id = 638305,
            Name = "Everytime You Smile at Me, Angels Walk on Through"
        )
    ),
    Song(
        Title = "Money For Nothing",
        Artist =  "Darin",
        Length = 9255,
        ShortLength = 6663,
        Ids = [
            RegionId(
                Region = REGION_SWEDEN,
                Id = 0x008c3a70
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 109,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638309,
                    Name = "I'm Not Made for Getting Paid for 9 to 5"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 173222,
                        ShortLengthId = 173223
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 173224,
                        ShortLengthId = 173225
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 173226,
                        ShortLengthId = 173227
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6500,
            Id = 638307,
            Name = "Stop Complaining 'Cause I'm Just Trying to Live My Life"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 5960,
            Id = 638308,
            Name = "Messing Around with the Sound"
        )
    ),
    Song(
        Title = "Listen To Your Heartbeat",
        Artist =  "Friends",
        Length = 9871,
        ShortLength = 4855,
        Ids = [
            RegionId(
                Region = REGION_SWEDEN,
                Id = 0x008c4280
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 57,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638312,
                    Name = "The Feeling Will Guide You"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 173228,
                        ShortLengthId = 173229
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 173230,
                        ShortLengthId = 173231
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 173232,
                        ShortLengthId = 173233
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 7440,
            Id = 638310,
            Name = "I Do Believe in the Two of Us"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6900,
            Id = 638311,
            Name = "Follow Your Emotions"
        )
    ),
    Song(
        Title = "Vi kan gunga",
        Artist =  "Jimmy Jansson",
        Length = 9141,
        ShortLength = 6753,
        Ids = [
            RegionId(
                Region = REGION_SWEDEN,
                Id = 0x008c3c60
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 90,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638315,
                    Name = "Nr Knslor Svallar Med en Vldig Fart"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 173234,
                        ShortLengthId = 173235
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 173236,
                        ShortLengthId = 173237
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 173238,
                        ShortLengthId = 173239
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6960,
            Id = 638313,
            Name = "God Morgon Vrlden Sg Vad Som Str P"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6420,
            Id = 638314,
            Name = "Vill du Flja Med Mig Ut P Nya Ventyr"
        )
    ),
    Song(
        Title = "Det gör ont",
        Artist =  "Lena Philipsson",
        Length = 9535,
        ShortLength = 6217,
        Ids = [
            RegionId(
                Region = REGION_SWEDEN,
                Id = 0x008c20d0
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 60,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638318,
                    Name = "De Sista Jag Behöver Är Flera Minnen Utav Dig"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 173240,
                        ShortLengthId = 173241
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 173242,
                        ShortLengthId = 173243
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 173244,
                        ShortLengthId = 173245
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 7130,
            Id = 638316,
            Name = "Finns de Nått Mer O Säga?"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6590,
            Id = 638317,
            Name = "Allt Vi Gjort I Våra Dar"
        )
    ),
    Song(
        Title = "Himlen runt hörnet",
        Artist =  "Lisa Nilsson",
        Length = 13063,
        ShortLength = 5837,
        Ids = [
            RegionId(
                Region = REGION_SWEDEN,
                Id = 0x008c3e60
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 57,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638321,
                    Name = "Men du Fanns Här Mitt Framför Mig"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 173246,
                        ShortLengthId = 173247
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 173248,
                        ShortLengthId = 173249
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 173250,
                        ShortLengthId = 173251
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6970,
            Id = 638319,
            Name = "Alltid Nån Som Blir Över"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6430,
            Id = 638320,
            Name = "En Egen Ängel I en Säng"
        )
    ),
    Song(
        Title = "Värsta grymma tjejen",
        Artist =  "Magnus Uggla",
        Length = 9537,
        ShortLength = 7237,
        Ids = [
            RegionId(
                Region = REGION_SWEDEN,
                Id = 0x008c4490
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 65,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638324,
                    Name = "Nya Damer Varje Dag Har Vart Min Filosofi"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 173252,
                        ShortLengthId = 173253
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 173254,
                        ShortLengthId = 173255
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 173256,
                        ShortLengthId = 173257
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 7450,
            Id = 638322,
            Name = "Hon Är Mitt Alternativ"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6910,
            Id = 638323,
            Name = "Cattenaccis Bäste Kund"
        )
    ),
    Song(
        Title = "Sarah",
        Artist =  "Mauro Scocco",
        Length = 13457,
        ShortLength = 7105,
        Ids = [
            RegionId(
                Region = REGION_SWEDEN,
                Id = 0x008c52c0
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 79,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638327,
                    Name = "Och Sen Finns Bara Längtan Kvar"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 173258,
                        ShortLengthId = 173259
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 173260,
                        ShortLengthId = 173261
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 173262,
                        ShortLengthId = 173263
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 7460,
            Id = 638325,
            Name = "Jag väntar I Hörnet Vid 7-Eleven"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6920,
            Id = 638326,
            Name = "De Ropar Hennes Namn Fast Ingen Hör"
        )
    ),
    Song(
        Title = "Hos dig är jag underbar",
        Artist =  "Patrik Isaksson",
        Length = 12375,
        ShortLength = 7801,
        Ids = [
            RegionId(
                Region = REGION_SWEDEN,
                Id = 0x008c4070
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 60,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638330,
                    Name = "För Allt Jag Kräver Är Ett Svar"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 173264,
                        ShortLengthId = 173265
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 173266,
                        ShortLengthId = 173267
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 173268,
                        ShortLengthId = 173269
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6980,
            Id = 638328,
            Name = "Säg Nu Hur du Ser Mig"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6440,
            Id = 638329,
            Name = "Vågat Bygga På Nåt Nytt"
        )
    ),
    Song(
        Title = "Show Me Love",
        Artist =  "Robyn",
        Length = 11419,
        ShortLength = 7101,
        Ids = [
            RegionId(
                Region = REGION_SWEDEN,
                Id = 0x008bf180
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 83,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638333,
                    Name = "I'll Give You My Heart If You Just Give Me Love"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 173270,
                        ShortLengthId = 173271
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 173272,
                        ShortLengthId = 173273
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 173274,
                        ShortLengthId = 173275
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6340,
            Id = 638331,
            Name = "Never Thought I Would Meet Someone like You"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 5800,
            Id = 638332,
            Name = "I Know You've Got Potential"
        )
    ),
    Song(
        Title = "Under ytan",
        Artist =  "Uno Svenningsson",
        Length = 10113,
        ShortLength = 5429,
        Ids = [
            RegionId(
                Region = REGION_SWEDEN,
                Id = 0x008bf530
            )
        ],
        Parts = [
            SongPart(
                Id = 2,
                Phrases = 59,
                PhraseCountAchievement = AchievementMetadata(
                    Id = 638336,
                    Name = "Bränner Bilden Mig"
                ),
                Leaderboards = {
                    DIFFICULTY_EASY: SongPartLeaderboard(
                        NormalLengthId = 173276,
                        ShortLengthId = 173277
                    ),
                    DIFFICULTY_MEDIUM: SongPartLeaderboard(
                        NormalLengthId = 173278,
                        ShortLengthId = 173279
                    ),
                    DIFFICULTY_HARD: SongPartLeaderboard(
                        NormalLengthId = 173280,
                        ShortLengthId = 173281
                    )
                }
            )
        ],
        EasyAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6800,
            Id = 638334,
            Name = "Finns Det Skratt Och Gråt"
        ),
        HardAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6260,
            Id = 638335,
            Name = "Jag Vet, Jag Vet, Jag Vet Att du Finns Där"
        )
    )
]



// Germany has 7 unique songs
// Italy has 16 unique songs
// Spain has 28 unique songs
// Australia has 8 unique songs
// Norway has 18 unique songs
// Sweden has 18 unique songs

function format_song_length(song_length) {
    minutes = song_length / 3000
    seconds = song_length % 3000 / 50
    if (seconds < 10) {
        seconds = "0" + seconds
    }
    return minutes + ":" + seconds
}

SONG_TO_NAME = {}
SONG_TO_ARTIST_NAME = {}
SONG_TO_LENGTH = {}
SONG_TO_LENGTH_FORMATTED = {}
PART_TO_NAME = {}
for song in SONG_DETAILS {
    for song_id in song.Ids {
        id = song_id.Id
        region = song_id.Region
        SONG_TO_NAME[id + (region * 3)] = song.Title
        SONG_TO_ARTIST_NAME[id + (region * 3)] = song.Artist
        SONG_TO_LENGTH[id + (region * 3)] = song.Length
        SONG_TO_LENGTH_FORMATTED[id + (region * 3)] = format_song_length(song.Length)
        if (song.HasShortVersion()) {
            SONG_TO_LENGTH[id + 1 + (region * 3)] = song.ShortLength
            SONG_TO_LENGTH_FORMATTED[id + 1 + (region * 3)] = format_song_length(song.ShortLength)
        }
        for part in song.Parts {
            if (part.Name == "") {
                part_format = ""
            } else {
                part_format = format("({0}) ", part.Name)
            }
            PART_TO_NAME[id + part.Id + (region * 3)] = part_format
        }
    }
}


class Medley {
    Title = ""
    Length = -1
    Ids = []
    ScoreAchievement = ScoreTargetAchievementMetadata()
    Leaderboards = []
    function HasAchievement() => this.ScoreAchievement.TargetScore > 0
}

class MedleyRegionDetails {
    Title = ""
    Region = -1
    Id = -1
}

MEDLEY_DETAILS = [
    Medley(
        // Purely random
        Title = "Random Medley",
        Ids = [
            MedleyRegionDetails(
                Title = "Random Medley",
                Region = REGION_EUROPE,
                Id = 0x008dfb90
            ),
            MedleyRegionDetails(
                Title = "Medley Aléatoire",
                Region = REGION_FRANCE,
                Id = 0x008dff20
            ),
            MedleyRegionDetails(
                Title = "Random Medley",
                Region = REGION_UK,
                Id = 0x008df990
            )
        ],
        ScoreAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 7500,
            Id = 638038,
            Name = "Top of the Pops"
        ),
        Leaderboards = {
            DIFFICULTY_EASY: 172649,
            DIFFICULTY_MEDIUM: 172650,
            DIFFICULTY_HARD: 172651
        }
    ),
    Medley(
        // Do Wah Diddy Diddy, We Are Family, Should I Stay Or Should I Go, Born To Be Wild, It's Not Unusual
        Title = "Golden Oldies Medley",
        Length = 7053,
        Ids = [
            MedleyRegionDetails(
                Title = "Golden Oldies Medley",
                Region = REGION_EUROPE,
                Id = 0x008dfb30
            ),
            MedleyRegionDetails(
                Title = "Medley Golden Oldies",
                Region = REGION_FRANCE,
                Id = 0x008e00e0
            ),
            MedleyRegionDetails(
                Title = "Golden Oldies Medley",
                Region = REGION_GERMANY,
                Id = 0x00a88620
            ),
            MedleyRegionDetails(
                Title = "Golden Oldies Medley",
                Region = REGION_UK,
                Id = 0x008df930
            )
        ],
        ScoreAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6810,
            Id = 638039,
            Name = "Living Life Is Fun and We've Just Begun"
        ),
        Leaderboards = {
            DIFFICULTY_EASY: 172652,
            DIFFICULTY_MEDIUM: 172653,
            DIFFICULTY_HARD: 172654
        }
    ),
    Medley(
        // Bohemian Like You, Kids, Obviously, Roses, Stacy's Mom
        Title = "Sunshine Medley",
        Length = 6063,
        Ids = [
            MedleyRegionDetails(
                Title = "Sunshine Medley",
                Region = REGION_EUROPE,
                Id = 0x008dfae0
            ),
            MedleyRegionDetails(
                Title = "Medley Sunshine",
                Region = REGION_FRANCE,
                Id = 0x008e0090
            ),
            MedleyRegionDetails(
                Title = "Sunshine Medley",
                Region = REGION_UK,
                Id = 0x008df8e0
            ),
        ],
        ScoreAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6800,
            Id = 638040,
            Name = "Jump on Board, Take a Ride"
        ),
        Leaderboards = {
            DIFFICULTY_EASY: 172655,
            DIFFICULTY_MEDIUM: 172656,
            DIFFICULTY_HARD: 172657
        }
    ),
    Medley(
        // Personal Jesus, I Just Wanna Live, Main Offender, What's My Age Again?, Let Me Entertain You
        Title = "Rebel Yell Medley",
        Length = 6729,
        Ids = [
            MedleyRegionDetails(
                Title = "Rebel Yell Medley",
                Region = REGION_EUROPE,
                Id = 0x008dfa80
            ),
            MedleyRegionDetails(
                Title = "Medley Rebelle",
                Region = REGION_FRANCE,
                Id = 0x008e0040
            ),
            MedleyRegionDetails(
                Title = "Rebel Yell Medley",
                Region = REGION_UK,
                Id = 0x008df880
            )
        ],
        ScoreAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6340,
            Id = 638041,
            Name = "Don't Really Care About the Things That They Say"
        ),
        Leaderboards = {
            DIFFICULTY_EASY: 172658,
            DIFFICULTY_MEDIUM: 172659,
            DIFFICULTY_HARD: 172660
        }
    ),
    Medley(
        // Shut Up, Crazy In Love, Sk8er Boi, These Words, In Your Eyes
        Title = "Grrrl Power Medley",
        Length = 5489,
        Ids = [
            MedleyRegionDetails(
                Title = "Grrrl Power Medley",
                Region = REGION_EUROPE,
                Id = 0x008dfa20
            ),
            MedleyRegionDetails(
                Title = "Medley Grrrl Power",
                Region = REGION_FRANCE,
                Id = 0x008dffe0
            ),
            MedleyRegionDetails(
                Title = "Grrrl Power Medley",
                Region = REGION_GERMANY,
                Id = 0x00a88510
            ),
            MedleyRegionDetails(
                Title = "Grrrl Power Medley",
                Region = REGION_UK,
                Id = 0x008df820
            )
        ],
        ScoreAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6330,
            Id = 638042,
            Name = "She Needed to Come Back Down to Earth"
        ),
        Leaderboards = {
            DIFFICULTY_EASY: 172661,
            DIFFICULTY_MEDIUM: 172662,
            DIFFICULTY_HARD: 172663
        }
    ),
    Medley(
        // The Reason, Stop, Father And Son, Pieces Of Me, Somewhere Only We Know
        Title = "Heartache Medley",
        Length = 8085,
        Ids = [
            MedleyRegionDetails(
                Title = "Heartache Medley",
                Region = REGION_EUROPE,
                Id = 0x008df9c0
            ),
            MedleyRegionDetails(
                Title = "Medley Coeur Brisé",
                Region = REGION_FRANCE,
                Id = 0x008dff80
            ),
            MedleyRegionDetails(
                Title = "Heartache Medley",
                Region = REGION_UK,
                Id = 0x008df7c0
            )
        ],
        ScoreAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6320,
            Id = 638043,
            Name = "Sat by the River and It Made Me Complete"
        ),
        Leaderboards = {
            DIFFICULTY_EASY: 172664,
            DIFFICULTY_MEDIUM: 172665,
            DIFFICULTY_HARD: 172666
        }
    ),
    Medley(
        // Purely random
        Title = "Random Medley",
        Ids = [
            MedleyRegionDetails(
                Title = "Random Medley",
                Region = REGION_GERMANY,
                Id = 0x00a88680
            )
        ],
        Leaderboards = {
            DIFFICULTY_EASY: 173282,
            DIFFICULTY_MEDIUM: 173283,
            DIFFICULTY_HARD: 173284
        }
    ),
    Medley(
        // Bohemian Like You, Kids, Obviously, Roses, Super Duper Love (Are You Diggin' On Me?) Pt. 1
        // Score 6800, skipped achievement due to it only differing from the EUR medley by the last song (which is not an exclusive).
        Title = "Sunshine Medley",
        Length = 6217,
        Ids = [
            MedleyRegionDetails(
                Title = "Sunshine Medley",
                Region = REGION_GERMANY,
                Id = 0x00a885d0
            )
        ],
        Leaderboards = {
            DIFFICULTY_EASY: 173285,
            DIFFICULTY_MEDIUM: 173286,
            DIFFICULTY_HARD: 173287
        }
    ),
    Medley(
        // Stop, Supergirl, Father And Son, Angel Of Berlin, Somewhere Only We Know
        Title = "Heartache Medley",
        Length = 8343,
        Ids = [
            MedleyRegionDetails(
                Title = "Heartache Medley",
                Region = REGION_GERMANY,
                Id = 0x00a88570
            )
        ],
        ScoreAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6340,
            Id = 638337,
            Name = "When You're in Love, What Can Go Wrong?"
        ),
        Leaderboards = {
            DIFFICULTY_EASY: 173288,
            DIFFICULTY_MEDIUM: 173289,
            DIFFICULTY_HARD: 173290
        }
    ),
    Medley(
        // Geboren, Willkommen, Alles An Dir, Das Spiel, Abenteuerland
        Title = "Deutsches Medley",
        Length = 7635,
        Ids = [
            MedleyRegionDetails(
                Title = "Deutsches Medley",
                Region = REGION_GERMANY,
                Id = 0x00a884b0
            )
        ],
        ScoreAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6320,
            Id = 638338,
            Name = "Du Mich Überall Erreichst"
        ),
        Leaderboards = {
            DIFFICULTY_EASY: 173291,
            DIFFICULTY_MEDIUM: 173292,
            DIFFICULTY_HARD: 173293
        }
    ),
    Medley(
        // Purely random
        Title = "Casuale Medley",
        Ids = [
            MedleyRegionDetails(
                Title = "Casuale Medley",
                Region = REGION_ITALY,
                Id = 0x00a72d80
            )
        ],
        Leaderboards = {
            DIFFICULTY_EASY: 173294,
            DIFFICULTY_MEDIUM: 173295,
            DIFFICULTY_HARD: 173296
        }
    ),
    Medley(
        // Che Farò, Convivendo, Magnolia, Sere Nere, Tutti I Miei Sbagli
        Title = "Italian Pop Medley",
        Length = 6789,
        Ids = [
            MedleyRegionDetails(
                Title = "Italian Pop Medley",
                Region = REGION_ITALY,
                Id = 0x00a72d20
            )
        ],
        ScoreAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6810,
            Id = 638339,
            Name = "Bisognerebbe Darti e Mai Privarti"
        ),
        Leaderboards = {
            DIFFICULTY_EASY: 173297,
            DIFFICULTY_MEDIUM: 173298,
            DIFFICULTY_HARD: 173299
        }
    ),
    Medley(
        // Bohemian Like You, Kids, What's My Age Again?, Baila, Roses
        // Score 6800, skipped achievement due to only one song different from the EUR medley.
        Title = "Sunshine Medley",
        Length = 6433,
        Ids = [
            MedleyRegionDetails(
                Title = "Sunshine Medley",
                Region = REGION_ITALY,
                Id = 0x00a72cd0
            )
        ],
        Leaderboards = {
            DIFFICULTY_EASY: 173300,
            DIFFICULTY_MEDIUM: 173301,
            DIFFICULTY_HARD: 173302
        }
    ),
    Medley(
        // Funzioni Primarie, Meravigliosa, Canzone D'Amore, Da Grande, Il Grande Baboomba
        Title = "Party Medley",
        Length = 6757,
        Ids = [
            MedleyRegionDetails(
                Title = "Party Medley",
                Region = REGION_ITALY,
                Id = 0x00a72c80
            )
        ],
        ScoreAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6340,
            Id = 638340,
            Name = "Dando Un Senso Ai Sogni Miei"
        ),
        Leaderboards = {
            DIFFICULTY_EASY: 173303,
            DIFFICULTY_MEDIUM: 173304,
            DIFFICULTY_HARD: 173305
        }
    ),
    Medley(
        // Shut Up, Crazy In Love, Sk8er Boi, Super Duper Love (Are You Diggin' On Me?) Pt. 1, In Your Eyes
        // Score 6330, skipped achievement due to it only differing from the EUR medley by the fourth song (which is not an exclusive).
        Title = "Grrrl Power Medley",
        Length = 5459,
        Ids = [
            MedleyRegionDetails(
                Title = "Grrrl Power Medley",
                Region = REGION_ITALY,
                Id = 0x00a72c20
            )
        ],
        Leaderboards = {
            DIFFICULTY_EASY: 173306,
            DIFFICULTY_MEDIUM: 173307,
            DIFFICULTY_HARD: 173308
        }
    ),
    Medley(
        // Le Ore Piccole, Non È Per Sempre, Luce, Oggi Sono Io, A Modo Mio
        Title = "Heartache Medley",
        Length = 7205,
        Ids = [
            MedleyRegionDetails(
                Title = "Heartache Medley",
                Region = REGION_ITALY,
                Id = 0x00a72bc0
            )
        ],
        ScoreAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6320,
            Id = 638341,
            Name = "Quello Che Succederà Se Poi Ti Senti Uguale"
        ),
        Leaderboards = {
            DIFFICULTY_EASY: 173309,
            DIFFICULTY_MEDIUM: 173310,
            DIFFICULTY_HARD: 173311
        }
    ),
    Medley(
        // Iberia Sumergida, Cadillac Solitario, La Culpa Fue Del Cha-Cha-Chá", Mar adentro, Idiota
        Title = "Popurrí de Rock",
        Length = 8409,
        Ids = [
            MedleyRegionDetails(
                Title = "Popurrí de Rock",
                Region = REGION_SPAIN,
                Id = 0x00a72cb0
            )
        ],
        ScoreAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6810,
            Id = 638342,
            Name = "Que Me Volvió Un Caradura"
        ),
        Leaderboards = {
            DIFFICULTY_EASY: 173312,
            DIFFICULTY_MEDIUM: 173313,
            DIFFICULTY_HARD: 173314
        }
    ),
    Medley(
        // El Universo Sobre Mi, Frío Sin Ti, Estoy Por Ti, Sin Ti No Soy Nada, La Flaca
        Title = "Popurrí de Folk Moderno",
        Length = 7779,
        Ids = [
            MedleyRegionDetails(
                Title = "Popurrí de Folk Moderno",
                Region = REGION_SPAIN,
                Id = 0x00a72c50
            )
        ],
        ScoreAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6800,
            Id = 638343,
            Name = "Vuelve El Espíritu Olvidado"
        ),
        Leaderboards = {
            DIFFICULTY_EASY: 173315,
            DIFFICULTY_MEDIUM: 173316,
            DIFFICULTY_HARD: 173317
        }
    ),
    Medley(
        // Te perdí, Que yo no lo Sabía, Ojú, Tengo, Hablando En Plata
        Title = "Popurrí de Compás Débil",
        Length = 6669,
        Ids = [
            MedleyRegionDetails(
                Title = "Popurrí de Compás Débil",
                Region = REGION_SPAIN,
                Id = 0x00a72bf0
            )
        ],
        ScoreAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6340,
            Id = 638344,
            Name = "Tiempos Raros Pa' la Peña en Este Planeta"
        ),
        Leaderboards = {
            DIFFICULTY_EASY: 173318,
            DIFFICULTY_MEDIUM: 173319,
            DIFFICULTY_HARD: 173320
        }
    ),
    Medley(
        // Bulería, Caminando Por La Vida, Eres Un Enfermo, Dámelo Ya, Camina Y Ven
        Title = "Popurrí de Compás Acentuado",
        Length = 7273,
        Ids = [
            MedleyRegionDetails(
                Title = "Popurrí de Compás Acentuado",
                Region = REGION_SPAIN,
                Id = 0x00a72b90
            )
        ],
        ScoreAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6330,
            Id = 638345,
            Name = "Es la Sangre de la Tierra en Que Nací"
        ),
        Leaderboards = {
            DIFFICULTY_EASY: 173321,
            DIFFICULTY_MEDIUM: 173322,
            DIFFICULTY_HARD: 173323
        }
    ),
    Medley(
        // Búscate Un Hombre Que Te Quiera, Con La Luna Llena, Noches de Bohemia, Una Noche Con Arte, Llevo Tu Voz
        Title = "Popurrí Romántico",
        Length = 6695,
        Ids = [
            MedleyRegionDetails(
                Title = "Popurrí Romántico",
                Region = REGION_SPAIN,
                Id = 0x00a72b30
            )
        ],
        ScoreAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6320,
            Id = 638346,
            Name = "Canija, Yo No Te Merezco"
        ),
        Leaderboards = {
            DIFFICULTY_EASY: 173324,
            DIFFICULTY_MEDIUM: 173325,
            DIFFICULTY_HARD: 173326
        }
    ),
    Medley(
        // Purely random
        // The other regions don't have an achievement for the purely random medley (since there's no in-game leaderboard), but since there's 28 unique songs, it's worth something.
        Title = "Popurrí al Azar",
        Ids = [
            MedleyRegionDetails(
                Title = "Popurrí al Azar",
                Region = REGION_SPAIN,
                Id = 0x00a72ae0
            )
        ],
        ScoreAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 7500,
            Id = 638347,
            Name = "Lo Más Popular"
        ),
        Leaderboards = {
            DIFFICULTY_EASY: 173327,
            DIFFICULTY_MEDIUM: 173328,
            DIFFICULTY_HARD: 173329
        }
    ),
    Medley(
        // Let Me Entertain You, Should I Stay Or Should I Go, Shut Up, We Are Family, In Your Eyes
        // Score 6810, skipped achievement due to all these songs existing in EUR (although it is a somewhat unique mix).
        Title = "Party Medley",
        Length = 6435,
        Ids = [
            MedleyRegionDetails(
                Title = "Party Medley",
                Region = REGION_AUSTRALIA,
                Id = 0x00a722c0
            )
        ],
        Leaderboards = {
            DIFFICULTY_EASY: 173330,
            DIFFICULTY_MEDIUM: 173331,
            DIFFICULTY_HARD: 173332
        }
    ),
    Medley(
        // Born To Be Wild, Bohemian Like You, Roses, The Reason, Father And Son
        // Score 6800, skipped achievement due to all these songs existing in EUR (although it is a somewhat unique mix).
        Title = "Male Medley",
        Length = 6763,
        Ids = [
            MedleyRegionDetails(
                Title = "Male Medley",
                Region = REGION_AUSTRALIA,
                Id = 0x00a72270
            )
        ],
        Leaderboards = {
            DIFFICULTY_EASY: 173333,
            DIFFICULTY_MEDIUM: 173334,
            DIFFICULTY_HARD: 173335
        }
    ),
    Medley(
        // These Words, Crazy In Love, Pieces Of Me, Stop, Born To Try
        // Score 6340, skipped achievement due to only one unique song.
        Title = "Female Medley",
        Length = 7167,
        Ids = [
            MedleyRegionDetails(
                Title = "Female Medley",
                Region = REGION_AUSTRALIA,
                Id = 0x00a72220
            )
        ],
        Leaderboards = {
            DIFFICULTY_EASY: 173336,
            DIFFICULTY_MEDIUM: 173337,
            DIFFICULTY_HARD: 173338
        }
    ),
    Medley(
        // New Sensation, I Just Wanna Live, What's My Age Again?, Sk8er Boi, My Boyfriend's Back
        Title = "Guitar Medley",
        Length = 5251,
        Ids = [
            MedleyRegionDetails(
                Title = "Guitar Medley",
                Region = REGION_AUSTRALIA,
                Id = 0x00a721d0
            )
        ],
        ScoreAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6330,
            Id = 638348,
            Name = "Right Now, It's Gonna Take You Over"
        ),
        Leaderboards = {
            DIFFICULTY_EASY: 173339,
            DIFFICULTY_MEDIUM: 173340,
            DIFFICULTY_HARD: 173341
        }
    ),
    Medley(
        // What About Me, Sway, It's Too Late, Scar, To The Moon And Back
        Title = "Down Under Medley",
        Length = 6889,
        Ids = [
            MedleyRegionDetails(
                Title = "Down Under Medley",
                Region = REGION_AUSTRALIA,
                Id = 0x00a72170
            )
        ],
        ScoreAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6320,
            Id = 638349,
            Name = "A Triangle Trying to Squeeze Through a Circle"
        ),
        Leaderboards = {
            DIFFICULTY_EASY: 173342,
            DIFFICULTY_MEDIUM: 173343,
            DIFFICULTY_HARD: 173344
        }
    ),
    Medley(
        // Purely random
        Title = "Random Medley",
        Ids = [
            MedleyRegionDetails(
                Title = "Random Medley",
                Region = REGION_AUSTRALIA,
                Id = 0x00a72120
            )
        ],
        Leaderboards = {
            DIFFICULTY_EASY: 173345,
            DIFFICULTY_MEDIUM: 173346,
            DIFFICULTY_HARD: 173347
        }
    ),
    Medley(
        // Lenge Leve Livet, Heartbeat, The Sun Always Shines On TV, In Your Eyes, Vil ha deg
        Title = "Party-medley",
        Length = 7281,
        Ids = [
            MedleyRegionDetails(
                Title = "Party-medley",
                Region = REGION_NORWAY,
                Id = 0x008c3410
            )
        ],
        ScoreAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6810,
            Id = 638350,
            Name = "Touch Me, How Can It Be?"
        ),
        Leaderboards = {
            DIFFICULTY_EASY: 173348,
            DIFFICULTY_MEDIUM: 173349,
            DIFFICULTY_HARD: 173350
        }
    ),
    Medley(
        // It's Not Unusual, Splitter pine, Should I Stay Or Should I Go, Forelska i lærer'n, Girl In Oslo
        Title = "Klassiker-medley",
        Length = 7271,
        Ids = [
            MedleyRegionDetails(
                Title = "Klassiker-medley",
                Region = REGION_NORWAY,
                Id = 0x008c33b0
            )
        ],
        ScoreAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6800,
            Id = 638351,
            Name = "We Move Together and We Dig the Song"
        ),
        Leaderboards = {
            DIFFICULTY_EASY: 173351,
            DIFFICULTY_MEDIUM: 173352,
            DIFFICULTY_HARD: 173353
        }
    ),
    Medley(
        // Let Me Entertain You, Crazy In Love, Sunday People, Wild At Heart, Sk8er Boi
        Title = "Rask medley",
        Length = 6347,
        Ids = [
            MedleyRegionDetails(
                Title = "Rask medley",
                Region = REGION_NORWAY,
                Id = 0x008c3360
            )
        ],
        ScoreAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6340,
            Id = 638352,
            Name = "People Say Nothing's Gonna Save Me"
        ),
        Leaderboards = {
            DIFFICULTY_EASY: 173354,
            DIFFICULTY_MEDIUM: 173355,
            DIFFICULTY_HARD: 173356
        }
    ),
    Medley(
        // Gal av lengsel, Ut Mot Havet, Lukk opp din hjertedør, Vi seiler vår egen sjø, Sommerflørt
        Title = "Norsk medley",
        Length = 7425,
        Ids = [
            MedleyRegionDetails(
                Title = "Norsk medley",
                Region = REGION_NORWAY,
                Id = 0x008c3310
            )
        ],
        ScoreAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6330,
            Id = 638353,
            Name = "Skal Vi Seile vårt Skip Mot Et Ukjent Land"
        ),
        Leaderboards = {
            DIFFICULTY_EASY: 173357,
            DIFFICULTY_MEDIUM: 173358,
            DIFFICULTY_HARD: 173359
        }
    ),
    Medley(
        // In The Air Tonight, Cries Like A Baby, Loving You Girl, My Lullaby, På'an igjen
        Title = "Rolig medley",
        Length = 6803,
        Ids = [
            MedleyRegionDetails(
                Title = "Rolig medley",
                Region = REGION_NORWAY,
                Id = 0x008c32c0
            )
        ],
        ScoreAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6320,
            Id = 638354,
            Name = "Det Er Amor Som Regjerer"
        ),
        Leaderboards = {
            DIFFICULTY_EASY: 173360,
            DIFFICULTY_MEDIUM: 173361,
            DIFFICULTY_HARD: 173362
        }
    ),
    Medley(
        // Purely random
        Title = "Tilfeldig medley",
        Ids = [
            MedleyRegionDetails(
                Title = "Tilfeldig medley",
                Region = REGION_NORWAY,
                Id = 0x008c3260
            )
        ],
        Leaderboards = {
            DIFFICULTY_EASY: 173363,
            DIFFICULTY_MEDIUM: 173364,
            DIFFICULTY_HARD: 173365
        }
    ),
    Medley(
        // Eloise, Money For Nothing, Hos dig är jag underbar, Värsta grymma tjejen, Coming True
        Title = "Medley för killar",
        Length = 8469,
        Ids = [
            MedleyRegionDetails(
                Title = "Medley för killar",
                Region = REGION_SWEDEN,
                Id = 0x008bdd60
            )
        ],
        ScoreAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6810,
            Id = 638355,
            Name = "Även Vindarna Kan Vända"
        ),
        Leaderboards = {
            DIFFICULTY_EASY: 173366,
            DIFFICULTY_MEDIUM: 173367,
            DIFFICULTY_HARD: 173368
        }
    ),
    Medley(
        // Fångad av en stormvind, Det gör ont, Never Let It Go, In Your Eyes, Crazy In Love
        Title = "Medley för tjejer",
        Length = 6971,
        Ids = [
            MedleyRegionDetails(
                Title = "Medley för tjejer",
                Region = REGION_SWEDEN,
                Id = 0x008bdd00
            )
        ],
        ScoreAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6800,
            Id = 638356,
            Name = "Här Finns Bara du Och Jag"
        ),
        Leaderboards = {
            DIFFICULTY_EASY: 173369,
            DIFFICULTY_MEDIUM: 173370,
            DIFFICULTY_HARD: 173371
        }
    ),
    Medley(
        // Ooa hela natten, Vi kan gunga, ABC, Show Me Love, Under ytan
        Title = "Svenskt medley",
        Length = 6505,
        Ids = [
            MedleyRegionDetails(
                Title = "Svenskt medley",
                Region = REGION_SWEDEN,
                Id = 0x008bdcb0
            )
        ],
        ScoreAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6340,
            Id = 638357,
            Name = "Sitter Stadigt På Grenen"
        ),
        Leaderboards = {
            DIFFICULTY_EASY: 173372,
            DIFFICULTY_MEDIUM: 173373,
            DIFFICULTY_HARD: 173374
        }
    ),
    Medley(
        // Let Me Entertain You, Kom hem, Main Offender, Born To Be Wild, Kids
        // Score 6330, skipped achievement due to only one unique song.
        Title = "Partymedley",
        Length = 6505,
        Ids = [
            MedleyRegionDetails(
                Title = "Partymedley",
                Region = REGION_SWEDEN,
                Id = 0x008bdc60
            )
        ],
        Leaderboards = {
            DIFFICULTY_EASY: 173375,
            DIFFICULTY_MEDIUM: 173376,
            DIFFICULTY_HARD: 173377
        }
    ),
    Medley(
        // Sarah, It's Not Unusual, Never Be Afraid Again, Himlen runt hörnet, Listen To Your Heartbeat
        Title = "Kärlekssångsmedley",
        Length = 6505,
        Ids = [
            MedleyRegionDetails(
                Title = "Kärlekssångsmedley",
                Region = REGION_SWEDEN,
                Id = 0x008bdc00
            )
        ],
        ScoreAchievement = ScoreTargetAchievementMetadata(
            TargetScore = 6320,
            Id = 638358,
            Name = "Det Verkar Som Om Mina Ensamma Dar För Alltid Är Över"
        ),
        Leaderboards = {
            DIFFICULTY_EASY: 173378,
            DIFFICULTY_MEDIUM: 173379,
            DIFFICULTY_HARD: 173380
        }
    ),
    Medley(
        // Purely random
        Title = "Slumpmässigt medleyval",
        Length = 6505,
        Ids = [
            MedleyRegionDetails(
                Title = "Slumpmässigt medleyval",
                Region = REGION_SWEDEN,
                Id = 0x008bdba0
            )
        ],
        Leaderboards = {
            DIFFICULTY_EASY: 173381,
            DIFFICULTY_MEDIUM: 173382,
            DIFFICULTY_HARD: 173383
        }
    )
]

MEDLEY_TO_NAME = {}
MEDLEY_TO_LENGTH = {}
MEDLEY_TO_LENGTH_FORMATTED = {}
for medley in MEDLEY_DETAILS {
    for medley_id in medley.Ids {
        MEDLEY_TO_NAME[medley_id.Id + (medley_id.Region * 3)] = medley_id.Title
        MEDLEY_TO_LENGTH[medley_id.Id + (medley_id.Region * 3)] = medley.Length
        if (medley.Length != -1) {
            MEDLEY_TO_LENGTH_FORMATTED[medley_id.Id + (medley_id.Region * 3)] = format_song_length(medley.Length)
        } else {
            MEDLEY_TO_LENGTH_FORMATTED[medley_id.Id + (medley_id.Region * 3)] = "-:--"
        }
    }
}

// == DATA VALIDATION ==

assert(length(SONG_DETAILS) == 125, format("{0} songs defined out of 125 expected", length(SONG_DETAILS)))

function contains_substring(s, sub) {
    if (length(sub) <= length(s)) {
        for i in range(0, length(s) - length(sub)) {
            if (substring(s, i, length(sub)) == sub) {
                return true
            }
        }
    }
    return false
}

for region in REGION_TO_SHORT_NAME {
    songs_in_region = length(array_filter(SONG_DETAILS, song => length(array_filter(song.Ids, region_id => region_id.Region == region)) > 0))
    assert(songs_in_region == 30, format("Region {0} does not have 30 songs, {1} found", REGION_TO_SHORT_NAME[region], songs_in_region))
    medlies_in_region = length(array_filter(MEDLEY_DETAILS, medley => length(array_filter(medley.Ids, region_id => region_id.Region == region)) > 0))
    assert(medlies_in_region == 6, format("Region {0} does not have 6 medlies, {1} found", REGION_TO_SHORT_NAME[region], medlies_in_region))
}

for song in SONG_DETAILS {
    assert(length(song.Ids) > 0, format("Song {0} has no Ids", song.Title))
    
    primary_region_id_count = length(array_filter(song.Ids, region_id => array_contains(PRIMARY_REGIONS, region_id.Region)))
    assert(primary_region_id_count == 0 || primary_region_id_count == length(PRIMARY_REGIONS), format("Song {0} does not appear in all {1} primary regions", song.Title, length(PRIMARY_REGIONS)))

    for id in song.Ids {
        for other_song in SONG_DETAILS {
            for other_id in other_song.Ids {
                if (song != other_song || id != other_id) {
                    assert(id.Region != other_id.Region || id.Id != other_id.Id, format("Song {0} has {1} ID matching song {2}", song.Title, REGION_TO_SHORT_NAME[id.Region], other_song.Title))
                }
            }
        }
    }

    assert(song.Length != 0 && song.Length != -1, format("Song {0} has no length", song.Title))

    for part in song.Parts {
        assert(part.Id >= 0 && part.Id <= 2, format("Song {0} has Part ID {1}", song.Title, part.Id))
        assert(part.Phrases > 0, format("Song {0} Part {1} has no phrases counted", song.Title, part.Id))
        assert(part.PhraseCountAchievement.Id != 0 && part.PhraseCountAchievement.Id != -1, format("Song {0} Part {1} has no Phrase Count Achievement ID", song.Title, part.Id))
        assert(!contains_substring(part.PhraseCountAchievement.Name, "(Phrase Achievement)"), format("Song {0} Part {1} has a placeholder achievement name {2}", song.Title, part.Id, part.PhraseCountAchievement.Name))
        assert(length(part.PhraseCountAchievement.Name) <= 58, format("Song {0} Part {1} has a too long phrase achievement name {2}", song.Title, part.Id, part.PhraseCountAchievement.Name))
        assert(part.Leaderboards[DIFFICULTY_EASY].NormalLengthId != 0 && part.Leaderboards[DIFFICULTY_EASY].NormalLengthId != -1, format("Song {0} Part {1} has no Easy Leaderboard ID", song.Title, part.Id))
        assert(part.Leaderboards[DIFFICULTY_MEDIUM].NormalLengthId != 0 && part.Leaderboards[DIFFICULTY_MEDIUM].NormalLengthId != -1, format("Song {0} Part {1} has no Medium Leaderboard ID", song.Title, part.Id))
        assert(part.Leaderboards[DIFFICULTY_HARD].NormalLengthId != 0 && part.Leaderboards[DIFFICULTY_HARD].NormalLengthId != -1, format("Song {0} Part {1} has no Hard Leaderboard ID", song.Title, part.Id))
        if (song.HasShortVersion()) {
            assert(part.Leaderboards[DIFFICULTY_EASY].ShortLengthId != 0 && part.Leaderboards[DIFFICULTY_EASY].ShortLengthId != -1, format("Song {0} Part {1} has no Easy short Leaderboard ID", song.Title, part.Id))
            assert(part.Leaderboards[DIFFICULTY_MEDIUM].ShortLengthId != 0 && part.Leaderboards[DIFFICULTY_MEDIUM].ShortLengthId != -1, format("Song {0} Part {1} has no Medium short Leaderboard ID", song.Title, part.Id))
            assert(part.Leaderboards[DIFFICULTY_HARD].ShortLengthId != 0 && part.Leaderboards[DIFFICULTY_HARD].ShortLengthId != -1, format("Song {0} Part {1} has no Hard short Leaderboard ID", song.Title, part.Id))
        }
    }

    assert(song.EasyAchievement.Id != 0 && song.EasyAchievement.Id != -1, format("Song {0} has no Easy Achievement ID", song.Title))
    assert(!contains_substring(song.EasyAchievement.Name, "(Easy Achievement)"), format("Song {0} has a placeholder achievement name {1}", song.Title, song.EasyAchievement.Name))
    assert(length(song.EasyAchievement.Name) <= 58, format("Song {0} has a too long easy achievement name {1}", song.Title, song.EasyAchievement.Name))
    assert(song.EasyAchievement.TargetScore != 0 && song.EasyAchievement.TargetScore != -1, format("Song {0} has no Easy score target", song.Title))
    assert(song.HardAchievement.Id != 0 && song.HardAchievement.Id != -1, format("Song {0} has no Hard Achievement ID", song.Title))
    assert(!contains_substring(song.HardAchievement.Name, "(Hard Achievement)"), format("Song {0} has a placeholder achievement name {1}", song.Title, song.HardAchievement.Name))
    assert(length(song.HardAchievement.Name) <= 58, format("Song {0} has a too long hard achievement name {1}", song.Title, song.HardAchievement.Name))
    assert(song.HardAchievement.TargetScore != 0 && song.HardAchievement.TargetScore != -1, format("Song {0} has no Hard score target", song.Title))
    assert(song.EasyAchievement.TargetScore - song.HardAchievement.TargetScore == 540, format("Song {0}'s Hard score is not 540 less than its Easy score", song.Title))
}

for medley in MEDLEY_DETAILS {
    primary_region_id_count = length(array_filter(medley.Ids, region_id => array_contains(PRIMARY_REGIONS, region_id.Region)))
    assert(primary_region_id_count == 0 || primary_region_id_count == 3, format("Medley {0} does not appear in all {1} primary regions", medley.Title, length(PRIMARY_REGIONS)))

    for id in medley.Ids {
        for other_medley in MEDLEY_DETAILS {
            for other_id in other_medley.Ids {
                if (medley != other_medley || id != other_id) {
                    assert(id.Region != other_id.Region || id.Id != other_id.Id, format("Medley {0} has {1} ID matching medley {2}", medley.Title, REGION_TO_SHORT_NAME[id.Region], other_medley.Title))
                }
            }
        }
    }

    assert(!medley.HasAchievement() || (medley.ScoreAchievement.Id != 0 && medley.ScoreAchievement.Id != -1), format("Medley {0} has no Score Achievement ID", medley.Title))
    assert(!contains_substring(medley.ScoreAchievement.Name, "(Score Achievement)"), format("Medley {0} has a placeholder achievement name {1}", medley.Title, medley.ScoreAchievement.Name))
    assert(length(medley.ScoreAchievement.Name) <= 58, format("Medley {0} has a too long achievement name {1}", medley.Title, medley.ScoreAchievement.Name))

    assert(medley.Leaderboards[DIFFICULTY_EASY] != 0 && medley.Leaderboards[DIFFICULTY_EASY] != -1, format("Medley {0} has no Easy Leaderboard ID", medley.Title))
    assert(medley.Leaderboards[DIFFICULTY_MEDIUM] != 0 && medley.Leaderboards[DIFFICULTY_MEDIUM] != -1, format("Medley {0} has no Medium Leaderboard ID", medley.Title))
    assert(medley.Leaderboards[DIFFICULTY_HARD] != 0 && medley.Leaderboards[DIFFICULTY_HARD] != -1, format("Medley {0} has no Hard Leaderboard ID", medley.Title))
}

// == RICH PRESENCE ==

MODE_ADDR = {
    REGION_EUROPE    : 0x00411458,
    REGION_FRANCE    : 0x004110d8,
    REGION_GERMANY   : 0x004119d8,
    REGION_ITALY     : 0x00405558,
    REGION_SPAIN     : 0x00405758,
    REGION_AUSTRALIA : 0x004050d8,
    REGION_NORWAY    : 0x0040a5d8,
    REGION_SWEDEN    : 0x004050d8, // Yes it's the same as the Australian address.
    REGION_UK        : 0x00411258
}
function is_in_solo_mode(region) => dword(MODE_ADDR[region]) == 0x00
function is_in_party_mode(region) => dword(MODE_ADDR[region]) == 0x01
function is_in_freestyle_mode(region) => dword(MODE_ADDR[region]) == 0x03
function mode_raw(region) => dword(MODE_ADDR[region])

PLAYER_DETAILS_POINTER_ADDR = {
    REGION_EUROPE    : 0x00476aec,
    REGION_FRANCE    : 0x00476b6c,
    REGION_GERMANY   : 0x0047706c,
    REGION_ITALY     : 0x0045a5ac,
    REGION_SPAIN     : 0x0045a7ac,
    REGION_AUSTRALIA : 0x0045a4ac,
    REGION_NORWAY    : 0x0045f92c,
    REGION_SWEDEN    : 0x0045a4ac,
    REGION_UK        : 0x004768ec
}
PLAYER_PART_DETAILS_ADDR = {
    REGION_EUROPE    : 0x00362ba4,
    REGION_FRANCE    : 0x00362c9c,
    REGION_GERMANY   : 0x00362da4,
    REGION_ITALY     : 0x00356c64,
    REGION_SPAIN     : 0x00356e64,
    REGION_AUSTRALIA : 0x00356c64, // Yes it's the same as the Italian address.
    REGION_NORWAY    : 0x0035c19c, 
    REGION_SWEDEN    : 0x00356c64, // Same one again.
    REGION_UK        : 0x003629a4
}
function current_song_id(region) => dword(dword(PLAYER_DETAILS_POINTER_ADDR[region]) + 0x049c)
function is_song_short_version(region) => dword(dword(PLAYER_DETAILS_POINTER_ADDR[region]) + 0x049c + 0x04) == 1
function is_song_short_version_raw(region) => dword(dword(PLAYER_DETAILS_POINTER_ADDR[region]) + 0x049c + 0x04)
function is_rap_scoring_on(region) => dword(dword(PLAYER_DETAILS_POINTER_ADDR[region]) + 0x049c + 0x08) == 1
function is_rap_scoring_on_raw(region) => dword(dword(PLAYER_DETAILS_POINTER_ADDR[region]) + 0x049c + 0x08)
function current_medley_id(region) => dword(dword(PLAYER_DETAILS_POINTER_ADDR[region]) + 0x049c + 0x1c)
function is_in_medley(region) => current_song_id(region) == 0
function song_part_id(region) => dword(dword(PLAYER_PART_DETAILS_ADDR[region]) + 0x0120)
function difficulty(region) => dword(dword(PLAYER_DETAILS_POINTER_ADDR[region]) + 0x049c + 0x30)

SONG_DETAILS_POINTER_ADDR = {
    REGION_EUROPE    : 0x01c3e654, // This is a weirdly stack-based space but I've never seen it move so we'll roll with it.
    REGION_FRANCE    : 0x01c3e6e4,
    REGION_GERMANY   : 0x01c3ebd4,
    REGION_ITALY     : 0x01c22094,
    REGION_SPAIN     : 0x01c22294,
    REGION_AUSTRALIA : 0x01c22024,
    REGION_NORWAY    : 0x01c27524,
    REGION_SWEDEN    : 0x01c22024,
    REGION_UK        : 0x01c3e454
}
function phrase_bonus(region) => dword(dword(SONG_DETAILS_POINTER_ADDR[region]) + 0x3c)
function total_score(region) => dword(dword(SONG_DETAILS_POINTER_ADDR[region]) + 0x40)

SONG_POSITION_ADDR = {
    REGION_EUROPE    : 0x004461e8,
    REGION_FRANCE    : 0x00445e68,
    REGION_GERMANY   : 0x00446768,
    REGION_ITALY     : 0x0043a2e8,
    REGION_SPAIN     : 0x0043a4e8,
    REGION_AUSTRALIA : 0x00439e68,
    REGION_NORWAY    : 0x0043f368,
    REGION_SWEDEN    : 0x00439e68, // Yep, same as Australia.
    REGION_UK        : 0x00445fe8
}
function song_position(region) => dword(SONG_POSITION_ADDR[region])

CURRENT_DISC_NAME_ADDR = {
    REGION_EUROPE    : 0x008e0ca0,
    REGION_FRANCE    : 0x008e1160,
    REGION_GERMANY   : 0x008dbc10,
    REGION_ITALY     : 0x008c4fd0,
    REGION_SPAIN     : 0x008c7d10,
    REGION_AUSTRALIA : 0x008c59b0,
    REGION_NORWAY    : 0x008c48e0,
    REGION_SWEDEN    : 0x008bf900,
    REGION_UK        : 0x008e08c0
}
MASTER_DISC_NAME_ADDR = {
    REGION_EUROPE    : 0x008de890,
    REGION_FRANCE    : 0x008def10,
    REGION_GERMANY   : 0x008d8f90,
    REGION_ITALY     : 0x008c2a10,
    REGION_SPAIN     : 0x008c2910,
    REGION_AUSTRALIA : 0x008c2c90,
    REGION_NORWAY    : 0x008c2210,
    REGION_SWEDEN    : 0x008bcc90,
    REGION_UK        : 0x008de690
}
MASTER_DISC_NAME = {
    REGION_EUROPE    : "53178#SingStar Pop",
    REGION_FRANCE    : "53179#SingStar Pop",
    REGION_GERMANY   : "53180#S'Star The Dome",
    REGION_ITALY     : "53181#SStar Radio 105",
    REGION_SPAIN     : "53182#SingStar Pop",
    REGION_AUSTRALIA : "53183#SingStar", // No Pop for some reason.
    REGION_NORWAY    : "53184#SingStar Norske",
    REGION_SWEDEN    : "53185#S'Star Svenska",
    REGION_UK        : "53323#S'Star Popworld"
}
MASTER_DISC_BYTES_FIRST = {
    REGION_EUROPE    : 0x37313335,
    REGION_FRANCE    : 0x37313335,
    REGION_GERMANY   : 0x38313335,
    REGION_ITALY     : 0x38313335,
    REGION_SPAIN     : 0x38313335,
    REGION_AUSTRALIA : 0x38313335,
    REGION_NORWAY    : 0x38313335,
    REGION_SWEDEN    : 0x38313335,
    REGION_UK        : 0x32333335,
}

MASTER_DISC_BYTES_SECOND = {
    REGION_EUROPE    : 0x69532338,
    REGION_FRANCE    : 0x69532339,
    REGION_GERMANY   : 0x27532330,
    REGION_ITALY     : 0x53532331,
    REGION_SPAIN     : 0x69532332,
    REGION_AUSTRALIA : 0x69532333,
    REGION_NORWAY    : 0x69532334,
    REGION_SWEDEN    : 0x27532335,
    REGION_UK        : 0x27532333,
}
function is_master_disc_in_use(region) => ascii_string_equals(CURRENT_DISC_NAME_ADDR[region], MASTER_DISC_NAME[region], length(MASTER_DISC_NAME[region])) && ascii_string_equals(MASTER_DISC_NAME_ADDR[region], MASTER_DISC_NAME[region], length(MASTER_DISC_NAME[region]))
function is_in_region(region) {
    return ascii_string_equals(MASTER_DISC_NAME_ADDR[region], MASTER_DISC_NAME[region], length(MASTER_DISC_NAME[region]))
}

UINT32_MAX = 4294967295
function is_in_region_boolean(region) {
    return ((dword(MASTER_DISC_NAME_ADDR[region] + 4) + (UINT32_MAX - MASTER_DISC_BYTES_SECOND[region])) / UINT32_MAX)
}

IS_IN_PASS_THE_MIC_MODE_ADDR = {
    REGION_EUROPE    : 0x003dcffc,
    REGION_FRANCE    : 0x003dcedc,
    REGION_GERMANY   : 0x003dd57c,
    REGION_ITALY     : 0x003d10fc,
    REGION_SPAIN     : 0x003d12fc,
    REGION_AUSTRALIA : 0x003d0c7c,
    REGION_NORWAY    : 0x003d617c,
    REGION_SWEDEN    : 0x003d0c7c,
    REGION_UK        : 0x003dcdfc
}
function is_in_pass_the_mic_mode(region) => dword(IS_IN_PASS_THE_MIC_MODE_ADDR[region]) == 0x01

PASS_THE_MIC_MODE_BLUE_SCORE_ADDR = {
    REGION_EUROPE    : 0x003dcf9c,
    REGION_FRANCE    : 0x003dce7c,
    REGION_GERMANY   : 0x003dd51c,
    REGION_ITALY     : 0x003d109c,
    REGION_SPAIN     : 0x003d129c,  
    REGION_AUSTRALIA : 0x003d0c1c,
    REGION_NORWAY    : 0x003d611c,
    REGION_SWEDEN    : 0x003d0c1c,
    REGION_UK        : 0x003dcd9c
}
function pass_the_mic_blue_score(region) => dword(dword(PASS_THE_MIC_MODE_BLUE_SCORE_ADDR[region]) + 0x14)

PASS_THE_MIC_MODE_RED_SCORE_ADDR = {
    REGION_EUROPE    : 0x003dcfa0,
    REGION_FRANCE    : 0x003dce80,
    REGION_GERMANY   : 0x003dd520,
    REGION_ITALY     : 0x003d10a0,
    REGION_SPAIN     : 0x003d12a0,
    REGION_AUSTRALIA : 0x003d0c20,
    REGION_NORWAY    : 0x003d6120,
    REGION_SWEDEN    : 0x003d0c20,
    REGION_UK        : 0x003dcda0
}
function pass_the_mic_red_score(region) => dword(dword(PASS_THE_MIC_MODE_RED_SCORE_ADDR[region]) + 0x14)

IS_IN_SONG_ADDR = {
    REGION_EUROPE    : 0x003ccc94,
    REGION_FRANCE    : 0x003cc914,
    REGION_GERMANY   : 0x003cd214,
    REGION_ITALY     : 0x003c0d94,
    REGION_SPAIN     : 0x003c0f94,
    REGION_AUSTRALIA : 0x003c0914,
    REGION_NORWAY    : 0x003c5e14,
    REGION_SWEDEN    : 0x003c0914, // Same as Australia again
    REGION_UK        : 0x003cca94
} // + 0x095c
GAMEPLAY_CALLBACK_POINTER_ADDR = {
    REGION_EUROPE    : 0x00363500,
    REGION_FRANCE    : 0x003635f8,
    REGION_GERMANY   : 0x00363700,
    REGION_ITALY     : 0x003575a0,
    REGION_SPAIN     : 0x003577a0,
    REGION_AUSTRALIA : 0x003575a0,
    REGION_NORWAY    : 0x0035caf8,
    REGION_SWEDEN    : 0x003575a0,
    REGION_UK        : 0x00363300
}
// function is_in_song(region) => dword(IS_IN_SONG_ADDR[region]) == 0x01
function is_in_song(region) => dword(GAMEPLAY_CALLBACK_POINTER_ADDR[region]) != 0x00000000
function is_in_song_raw(region) => dword(GAMEPLAY_CALLBACK_POINTER_ADDR[region])

MODE_NAME = {
    0: "Solo Mode",
    1: "Party Mode",
    3: "Freestyle Mode"
}
SHORT_NAME = {
    1: "(Short) "
}
RAP_NAME = {
    1: "(Rap) "
}

for region in REGION_TO_SHORT_NAME {
    region_name = REGION_TO_SHORT_NAME[region]
    rich_presence_conditional_display(is_in_region(region) && !is_master_disc_in_use(region), "[" + region_name + "] Singing with a different disc")
    rich_presence_conditional_display(is_in_region(region) && is_in_pass_the_mic_mode(region), "[" + region_name + "] Pass The Mic Mode: Blue {0} vs. Red {1}",
        rich_presence_macro("Number", pass_the_mic_blue_score(region)),
        rich_presence_macro("Number", pass_the_mic_red_score(region))
    )
    rich_presence_conditional_display(is_in_region(region) && is_in_freestyle_mode(region) && is_in_song(region) && !is_in_medley(region) && song_position(region) > 0, "[" + region_name + "] Freestyle Mode: {0} {1}{2}{3}by {4} - Time: {5}/{6} {7}",
        rich_presence_lookup("SongName", current_song_id(region) + (region * 3), SONG_TO_NAME),
        rich_presence_lookup("PartName", current_song_id(region) + song_part_id(region) + (region * 3), PART_TO_NAME),
        rich_presence_lookup("ShortName", is_song_short_version_raw(region), SHORT_NAME),
        rich_presence_lookup("RapName", is_rap_scoring_on_raw(region), RAP_NAME),
        rich_presence_lookup("ArtistName", current_song_id(region) + (region * 3), SONG_TO_ARTIST_NAME),
        rich_presence_macro("Seconds", song_position(region) / 50),
        rich_presence_lookup("SongLength", current_song_id(region) + is_song_short_version_raw(region) + (region * 3), SONG_TO_LENGTH_FORMATTED),
        rich_presence_macro("Number", current_song_id(region) + (region * 3))
    )
    rich_presence_conditional_display(is_in_region(region) && is_in_freestyle_mode(region) && is_in_song(region) && is_in_medley(region) && song_position(region) > 0, "[" + region_name + "] Freestyle Mode: {0} - Time: {1}/{2}",
        rich_presence_lookup("MedleyName", current_medley_id(region) + (region * 3), MEDLEY_TO_NAME),
        rich_presence_macro("Seconds", song_position(region) / 50),
        rich_presence_lookup("MedleyLength", current_medley_id(region) + (region * 3), MEDLEY_TO_LENGTH_FORMATTED)
    )
    rich_presence_conditional_display(is_in_region(region) && is_in_song(region) && !is_in_medley(region) && song_position(region) > 0, "[" + region_name + "] {0}: {1} {2}{3}{4}by {5} - Difficulty: {6}, Score: {7}, Time: {8}/{9}",
        rich_presence_lookup("ModeName", mode_raw(region), MODE_NAME),
        rich_presence_lookup("SongName", current_song_id(region) + (region * 3), SONG_TO_NAME),
        rich_presence_lookup("PartName", current_song_id(region) + song_part_id(region) + (region * 3), PART_TO_NAME),
        rich_presence_lookup("ShortName", is_song_short_version_raw(region), SHORT_NAME),
        rich_presence_lookup("RapName", is_rap_scoring_on_raw(region), RAP_NAME),
        rich_presence_lookup("ArtistName", current_song_id(region) + (region * 3), SONG_TO_ARTIST_NAME),
        rich_presence_lookup("Difficulty", difficulty(region), DIFFICULTY_TO_NAME),
        rich_presence_macro("Number", total_score(region)),
        rich_presence_macro("Seconds", song_position(region) / 50),
        rich_presence_lookup("SongLength", current_song_id(region) + is_song_short_version_raw(region) + (region * 3), SONG_TO_LENGTH_FORMATTED)
    )
    rich_presence_conditional_display(is_in_region(region) && is_in_song(region) && is_in_medley(region) && song_position(region) > 0, "[" + region_name + "] {0}: {1} - Difficulty: {2}, Score: {3}, Time: {4}/{5}",
        rich_presence_lookup("ModeName", mode_raw(region), MODE_NAME),
        rich_presence_lookup("MedleyName", current_medley_id(region) + (region * 3), MEDLEY_TO_NAME),
        rich_presence_lookup("Difficulty", difficulty(region), DIFFICULTY_TO_NAME),
        rich_presence_macro("Number", total_score(region)),
        rich_presence_macro("Seconds", song_position(region) / 50),
        rich_presence_lookup("MedleyLength", current_medley_id(region) + (region * 3), MEDLEY_TO_LENGTH_FORMATTED)
    )
    rich_presence_conditional_display(is_in_region(region), "[" + region_name + "] Looking through menus")
}
rich_presence_display("Booting up...")


// == LEADERBOARDS ==

function start_song_leaderboard_region(region, song_id, part_id, song_difficulty, is_short, is_rap_an_option, is_rap_on) {
    if (is_short == true) {
        length_condition = is_song_short_version(region)
    } else {
        length_condition = !is_song_short_version(region)
    }
    if (is_rap_an_option == true && is_rap_on == true) {
        rap_scoring_condition = is_rap_scoring_on(region)
    } else if (is_rap_an_option == true && is_rap_on == false) {
        rap_scoring_condition = !is_rap_scoring_on(region)
    } else {
        rap_scoring_condition = always_true()
    }
    return is_master_disc_in_use(region)
        && !is_in_pass_the_mic_mode(region)
        && is_in_solo_mode(region)
        && song_position(region) == 1
        && prev(song_position(region)) == 0
        && current_song_id(region) == song_id
        && song_part_id(region) == part_id
        && difficulty(region) == song_difficulty
        && length_condition
        && rap_scoring_condition
}

function start_song_leaderboard(ids, part_id, song_difficulty, is_short, is_rap_an_option, is_rap_on) {
    return any_of(
        ids, id => start_song_leaderboard_region(id.Region, id.Id, part_id, song_difficulty, is_short, is_rap_an_option, is_rap_on)
    )
}

function start_medley_leaderboard_region(region, medley_id, medley_difficulty) {
    return is_master_disc_in_use(region)
        && !is_in_pass_the_mic_mode(region)
        && is_in_solo_mode(region)
        && song_position(region) == 1
        && prev(song_position(region)) == 0
        && current_medley_id(region) == medley_id
        && difficulty(region) == medley_difficulty
}

function start_medley_leaderboard(ids, medley_difficulty) {
    return any_of(
        ids, id => start_medley_leaderboard_region(id.Region, id.Id, medley_difficulty)
    )
}

function cancel_leaderboard(ids) {
    return any_of(
        ids, id => is_master_disc_in_use(id.Region) && (song_position(id.Region) == 0 || prev(is_in_song_raw(id.Region)) == 0)
    )
}

SONG_STATE_ADDR = {
    REGION_EUROPE    : 0x003ccd60,
    REGION_FRANCE    : 0x003cc9e0,
    REGION_GERMANY   : 0x003cd2e0,
    REGION_ITALY     : 0x003c0e60,
    REGION_SPAIN     : 0x003c1060,
    REGION_AUSTRALIA : 0x003c09e0,
    REGION_NORWAY    : 0x003c5ee0,
    REGION_SWEDEN    : 0x003c09e0,
    REGION_UK        : 0x003ccb60
}
function did_song_just_finish(region) => prev(dword(SONG_STATE_ADDR[region])) == 0x01 && dword(SONG_STATE_ADDR[region]) == 0x02

function submit_leaderboard(ids) {
    return any_of(
        ids, id => is_master_disc_in_use(id.Region) && !is_in_pass_the_mic_mode(id.Region) && did_song_just_finish(id.Region)
    )
}

function leaderboard_value(ids) {
    return max_of(
        array_map(ids, id => is_in_region_boolean(id.Region) * total_score(id.Region))
    )
}

function concat_region_title_prefix(regions) {
    s = ""
    for region in regions {
        s = s + format("[{0}] ", REGION_TO_SHORT_NAME[region])
    }
    return s
}

for song in SONG_DETAILS {
    song_name = song.Title
    if (any_of(array_map(song.Ids, id => id.Region), region => region == REGION_EUROPE)) {
        set = 0
        region_title_prefix = ""
    } else {
        set = REGIONAL_EXCLUSIVES_SUBSET
        region_title_prefix = concat_region_title_prefix(array_map(song.Ids, id => id.Region))
    }
    for part in song.Parts {
        if (part.Id == 2) {
            part_title_format = ""
            part_description_format = ""
        } else {
            part_title_format = format("({0}) ", part.Name)
            part_description_format = format("as {0} ", part.Name)
        }
        part_id = part.Id
        for song_difficulty in DIFFICULTY_TO_NAME {
            difficulty_name = DIFFICULTY_TO_NAME[song_difficulty]
            normal_leaderboard_id = part.Leaderboards[song_difficulty].NormalLengthId
            if (song.HasRapOption != true) {
                leaderboard(
                    title = format("{0}{1} {2}- {3} - Highest Score", region_title_prefix, song_name, part_title_format, difficulty_name),
                    description = format("Highest score for {0} {1}on {2} in Sing Solo mode", song_name, part_description_format, difficulty_name),
                    id = normal_leaderboard_id,
                    start = start_song_leaderboard(song.Ids, part_id, song_difficulty, false, false, false),
                    cancel = cancel_leaderboard(song.Ids),
                    submit = submit_leaderboard(song.Ids),
                    value = leaderboard_value(song.Ids),
                    format = "VALUE",
                    set = set
                )
            } else {
                // There's three songs with rap scoring as an option across all the region. They're all single part songs, and rap scoring is not an option in short mode. This may be expanded upon in future games but for now this does the job.
                // For note, songs with rap parts auto-set the property to 1 and songs without rap parts auto-set it to 0 (see Shut Up and Paid In Full). But since they're not options, we only have to use a condition if it's something the player can choose.
                leaderboard(
                    title = format("{0}{1} {2}(Rap Off) - {3} - Highest Score", region_title_prefix, song_name, part_title_format, difficulty_name),
                    description = format("Highest score for {0} {1}on {2} with rap scoring off in Sing Solo mode", song_name, part_description_format, difficulty_name),
                    id = normal_leaderboard_id,
                    start = start_song_leaderboard(song.Ids, part_id, song_difficulty, false, true, false),
                    cancel = cancel_leaderboard(song.Ids),
                    submit = submit_leaderboard(song.Ids),
                    value = leaderboard_value(song.Ids),
                    format = "VALUE",
                    set = set
                )

                normal_rap_scoring_leaderboard_id = part.Leaderboards[song_difficulty].NormalLengthRapId
                leaderboard(
                    title = format("{0}{1} {2}(Rap On)- {3} - Highest Score", region_title_prefix, song_name, part_title_format, difficulty_name),
                    description = format("Highest score for {0} {1}on {2} with rap scoring on in Sing Solo mode", song_name, part_description_format, difficulty_name),
                    id = normal_rap_scoring_leaderboard_id,
                    start = start_song_leaderboard(song.Ids, part_id, song_difficulty, false, true, true),
                    cancel = cancel_leaderboard(song.Ids),
                    submit = submit_leaderboard(song.Ids),
                    value = leaderboard_value(song.Ids),
                    format = "VALUE",
                    set = set
                )
            }

            if (song.HasShortVersion()) {
                short_leaderboard_id = part.Leaderboards[song_difficulty].ShortLengthId
                leaderboard(
                    title = format("{0}{1} {2}(Short) - {3} - Highest Score", region_title_prefix, song_name, part_title_format, difficulty_name),
                    description = format("Highest score for {0} (Short) {1}on {2} in Sing Solo mode", song_name, part_description_format, difficulty_name),
                    id = short_leaderboard_id,
                    start = start_song_leaderboard(song.Ids, part_id, song_difficulty, true, false, false),
                    cancel = cancel_leaderboard(song.Ids),
                    submit = submit_leaderboard(song.Ids),
                    value = leaderboard_value(song.Ids),
                    format = "VALUE",
                    set = set
                )
            }
        }
    }
}

for medley in MEDLEY_DETAILS {
    medley_name = medley.Title
    if (any_of(array_map(medley.Ids, id => id.Region), region => region == REGION_EUROPE)) {
        set = 0
        region_title_prefix = ""
    } else {
        set = REGIONAL_EXCLUSIVES_SUBSET
        region_title_prefix = concat_region_title_prefix(array_map(medley.Ids, id => id.Region))
    }
    for difficulty in DIFFICULTY_TO_NAME {
        difficulty_name = DIFFICULTY_TO_NAME[difficulty]
        leaderboard_id = medley.Leaderboards[difficulty]
        leaderboard(
            title = format("{0}{1} - {2} - Highest Score", region_title_prefix, medley_name, difficulty_name),
            description = format("Highest score for {0} on {1} in Sing Solo mode", medley_name, difficulty_name),
            id = leaderboard_id,
            start = start_medley_leaderboard(medley.Ids, difficulty),
            cancel = cancel_leaderboard(medley.Ids),
            submit = submit_leaderboard(medley.Ids),
            value = leaderboard_value(medley.Ids),
            format = "VALUE",
            set = set
        )
    }
}


// == ACHIEVEMENTS ==
function format_int_with_commas(i) {
    is_negative = i < 0
    if (is_negative == true) {
        i = i * -1
    }
    s = ""
    for index in range(0, 100) {
        if (i > 0) {
            s = (i % 10) + s
            i = i / 10
            if (index % 3 == 2 && i > 0) {
                s = "," + s
            }
        }
    }
    if (is_negative == true) {
        s = "-" + s
    }
    if (s == "") {
        return "0"
    }
    return s
}

function easy_achievement(region, song_id, is_rap_an_option, easy_target_score) {
    if (is_rap_an_option == true) {
        rap_scoring_condition = is_rap_scoring_on(region)
    } else {
        rap_scoring_condition = always_true()
    }
    return is_master_disc_in_use(region)
        && !is_in_pass_the_mic_mode(region)
        && is_in_solo_mode(region)
        && !is_song_short_version(region)
        && rap_scoring_condition
        && did_song_just_finish(region)
        && current_song_id(region) == song_id
        && total_score(region) >= easy_target_score
}

function hard_achievement(region, song_id, is_rap_an_option, hard_target_score) {
    if (is_rap_an_option == true) {
        rap_scoring_condition = is_rap_scoring_on(region)
    } else {
        rap_scoring_condition = always_true()
    }
    return is_master_disc_in_use(region)
        && !is_in_pass_the_mic_mode(region)
        && is_in_solo_mode(region)
        && !is_song_short_version(region)
        && rap_scoring_condition
        && difficulty(region) == DIFFICULTY_HARD
        && did_song_just_finish(region)
        && current_song_id(region) == song_id
        && total_score(region) >= hard_target_score
}

function phrase_achievement(region, song_id, part_id, is_rap_an_option, target_phrase_count) {
    if (is_rap_an_option == true) {
        rap_scoring_condition = is_rap_scoring_on(region)
    } else {
        rap_scoring_condition = always_true()
    }
    return measured(
        repeated(target_phrase_count, prev(phrase_bonus(region)) < phrase_bonus(region)),
        is_master_disc_in_use(region)
            && !is_in_pass_the_mic_mode(region)
            && is_in_solo_mode(region)
            && !is_song_short_version(region)
            && rap_scoring_condition
            && difficulty(region) == DIFFICULTY_HARD
            && current_song_id(region) == song_id
            && song_part_id(region) == part_id
    )
        && never(is_master_disc_in_use(region) && (song_position(region) == 0 || prev(is_in_song_raw(region)) == 0))
        && did_song_just_finish(region)
}

for song in SONG_DETAILS {
    song_name = song.Title
    if (any_of(array_map(song.Ids, id => id.Region), region => region == REGION_EUROPE)) {
        set = 0
        region_title_prefix = ""
        type = "progression"
    } else {
        set = REGIONAL_EXCLUSIVES_SUBSET
        region_title_prefix = concat_region_title_prefix(array_map(song.Ids, id => id.Region))
        type = ""
    }
    if (array_reduce(song.Parts, 0, (acc, value) => acc + 1) > 1) {
        with_any_part_phrase = "with either singer part "
    } else {
        with_any_part_phrase = ""
    }
    if (song.HasRapOption == true) {
        rap_scoring_phrase = "with rap scoring "
        rap_scoring_target = 1
    } else {
        rap_scoring_phrase = ""
        rap_scoring_target = 0
    }
    easy_target_score = song.EasyAchievement.TargetScore
    achievement(
        title = format("{0}{1}", region_title_prefix, song.EasyAchievement.Name),
        description = format("Achieve a score of {0} or more on {1} (normal length) {2}{3}on any difficulty in Sing Solo mode", format_int_with_commas(easy_target_score), song_name, with_any_part_phrase, rap_scoring_phrase),
        points = 5,
        id = song.EasyAchievement.Id,
        type = type,
        trigger = any_of(
            song.Ids,
            id => easy_achievement(id.Region, id.Id, song.HasRapOption, easy_target_score)
        ),
        set = set
    )

    hard_target_score = song.HardAchievement.TargetScore
    achievement(
        title = format("{0}{1}", region_title_prefix, song.HardAchievement.Name),
        description = format("Achieve a score of {0} or more on {1} (normal length) {2}{3}on the hard difficulty in Sing Solo mode", format_int_with_commas(hard_target_score), song_name, with_any_part_phrase, rap_scoring_phrase),
        points = 5,
        id = song.HardAchievement.Id,
        trigger = any_of(
            song.Ids,
            id => hard_achievement(id.Region, id.Id, song.HasRapOption, hard_target_score)
        ),
        set = set
    )

    for part in song.Parts {
        if (part.Id == 2) {
            part_format = ""
        } else {
            part_format = format("as {0} ", part.Name)
        }
        part_id = part.Id
        total_phrase_count = part.Phrases
        target_phrase_count = total_phrase_count * 3 / 4

        achievement(
            title = format("{0}{1}", region_title_prefix, part.PhraseCountAchievement.Name),
            description = format("Get a line bonus on at least {0} of the {1} phrases on {2} {3}{4}on the hard difficulty in Sing Solo mode", target_phrase_count, total_phrase_count, song_name, part_format, rap_scoring_phrase),
            points = 10,
            id = part.PhraseCountAchievement.Id,
            trigger = any_of(
                song.Ids,
                id => phrase_achievement(id.Region, id.Id, part_id, song.HasRapOption, target_phrase_count)
            ),
            set = set
        )
    }
}

for medley in MEDLEY_DETAILS {
    if (medley.HasAchievement()) {
        medley_title = medley.Ids[0].Title
        if (any_of(array_map(medley.Ids, id => id.Region), region => region == REGION_EUROPE)) {
            set = 0
            region_title_prefix = ""
        } else {
            set = REGIONAL_EXCLUSIVES_SUBSET
            region_title_prefix = concat_region_title_prefix(array_map(medley.Ids, id => id.Region))
        }
        target_score = medley.ScoreAchievement.TargetScore
        achievement(
            title = format("{0}{1}", region_title_prefix, medley.ScoreAchievement.Name),
            description = format("Achieve a score of {0} or more on {1} on any difficulty in Sing Solo mode", format_int_with_commas(target_score), medley_title),
            points = 5,
            id = medley.ScoreAchievement.Id,
            trigger = any_of(
                medley.Ids,
                id => (
                    is_master_disc_in_use(id.Region)
                        && !is_in_pass_the_mic_mode(id.Region)
                        && is_in_solo_mode(id.Region)
                        && !is_song_short_version(id.Region)
                        && did_song_just_finish(id.Region)
                        && current_medley_id(id.Region) == id.Id
                        && total_score(id.Region) >= target_score
                )
            ),
            set = set
        )
    }
}

achievement(
    title = "It's Over 9000! (Pop Edition)",
    description = "Achieve a score of 9,000 or more on any song on the hard difficulty in Sing Solo mode",
    points = 10,
    id = 638044,
    trigger = any_of(
        PRIMARY_REGIONS,
        region => (
            is_master_disc_in_use(region)
                && !is_in_pass_the_mic_mode(region)
                && is_in_solo_mode(region)
                && difficulty(region) == DIFFICULTY_HARD
                && did_song_just_finish(region)
                && total_score(region) >= 9000
        )
    )
)

EYETOY_GOLDEN_MOMENTS_INDEX_ADDR = {
    REGION_EUROPE    : 0x004094c0,
    REGION_FRANCE    : 0x00409140,
    REGION_UK        : 0x004092c0
}
function eyetoy_golden_moments_index(region) => dword(EYETOY_GOLDEN_MOMENTS_INDEX_ADDR[region])

achievement(
    title = "The Camera Eye",
    description = "Smile for the camera and snap at least 10 Eyetoy Golden Moments in any song in Sing Solo mode",
    points = 3,
    id = 638045,
    trigger = any_of(
        PRIMARY_REGIONS,
        region => (
            is_master_disc_in_use(region)
                && !is_in_pass_the_mic_mode(region)
                && is_in_solo_mode(region)
                && did_song_just_finish(region)
                && eyetoy_golden_moments_index(region) >= 10
        )
    )
)