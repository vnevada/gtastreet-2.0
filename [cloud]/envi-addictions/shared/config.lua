Config = {}

Config.Target = true  -- if false, we will use Press E Point Interactions

Config.TestCommands = false -- if true, this will enable various debug commands - DO NOT LEAVE THIS ON IN YOUR LIVE SERVER!
Config.SelfTestMode = false
Config.DebugPrints = false -- if true, it will print debug messages F8 and Server Console

-- NEW --
Config.UnderTheInfluenceTime = 30 -- the time in minutes after taking a drug that you will be classed as "Under The Influence" of that drug when checked via the new exports. See export guide for more info.
---------------------------------------

Config.AddictionsUICommand = 'addictions' -- the command to open the players personal addiction monitor

Config.Addictions = {
     -- Envi-Prescriptions V3 Items --
    ['lean'] = {   -- Need A Lean Script + Many More Prescription Items?   Check Out Envi-Prescriptions V3 - https://envi-scripts.tebex.io/package/5604452
        name = 'Lean',
        icon = 'fas fa-prescription-bottle',
        displayName = 'Codeine',
        treatmentCost = 8500,
        treatmentDuration = 16, -- minutes
        colors = {
            icon = {from = '#9b59b6', to = '#6c5ce7'},
            progress = {from = '#9b59b6', to = '#6c5ce7'}
        },
        items = {
            ['lean'] = 1, -- item / amount added to addiction (1 - 100)
        },
        levels = {
            ['Just Started'] = {
                threshold = 5,
                riskLevel = 'low',
                cravingMultiplier = 1.3,
                physiologicalEffects = {'Drowsiness', 'Euphoria', 'Slowed reflexes'},
                cravings = {
                    every = 35, -- minutes
                    notify = {
                        messages = {
                            'You feel like sipping some lean',
                            'Some lean would be nice right about now',
                            'You need some lean',
                            'You feel like sipping some drank',
                            'You are thinking about lean...',
                        },
                        title = 'Craving',
                        duration = 10000,
                        type = 'error',
                    },
                    anim = {}, -- no animation triggered, just notification
                    whenNotSatisfied = { -- after ignoring the first craving notification
                        threshold = 75, -- if 75% or over on the craving meter, you are considered "not satisfied"
                        messages = {
                            'You could really use some lean right now!!',
                            'You better find some lean soon!!',
                            'You have a real bad craving for lean',
                            'You really need some lean right now!!',
                            'You are really craving some lean!!',
                            'You are really thinking about lean!',
                        },
                        title = 'Craving',
                        duration = 15000,
                        type = 'error',
                        every = 10, -- minutes
                        anim = {}, -- no animation triggered, just notification
                    }
                }
            },
            ['Casual Sipper'] = {
                threshold = 15,
                riskLevel = 'low',
                cravingMultiplier = 1.6, -- Higher progression due to codeine
                physiologicalEffects = {'Constipation', 'Mood swings', 'Sleep issues'},
                cravings = {
                    every = 14, -- minutes
                    notify = {
                        messages = {
                            'You fancy some lean?',
                            'A sip of lean sounds perfect right now',
                            'You could go for some purple drank',
                            'That lean taste is calling you',
                            'Some codeine would hit the spot',
                            'You find yourself wanting lean',
                        },
                        title = 'Craving',
                        duration = 10000,
                        type = 'error',
                    },
                    anim = {
                        dict = "amb@world_human_stand_impatient@male@no_sign@base",
                        anim = "base",
                        flags = 48,
                    },
                    whenNotSatisfied = { -- after ignoring the first craving notification
                        threshold = 70, -- if 70% or over on the craving meter, you are considered "not satisfied"
                        messages = {
                            'You need some lean!',
                            'The lean withdrawal is kicking in',
                            'Your body is demanding purple drank',
                            'You feel sick without lean',
                            'Codeine withdrawal is starting',
                            'You need that purple medicine now',
                        },
                        title = 'Craving',
                        duration = 15000,
                        type = 'error',
                        every = 5, -- minutes
                        damage = 3, -- health damage
                        anim = {}, -- no animation triggered, just notification
                    }
                }
            },
            ['Regular Abuser'] = {
                threshold = 25,
                riskLevel = 'medium',
                cravingMultiplier = 2.2, -- Higher multiplier = faster craving increase
                physiologicalEffects = {'Respiratory depression', 'Addiction symptoms', 'Tolerance building'},
                cravings = {
                    every = 11, -- minutes
                    notify = {
                        messages = {
                            'You need some lean!',
                            'The purple drank is calling your name',
                            'Your body craves that lean fix',
                            'You need that codeine comfort',
                            'Lean would make everything better',
                            'The withdrawal is getting stronger',
                        },
                        title = 'Craving',
                        duration = 10000,
                        type = 'error',
                    },
                    anim = {
                        dict = 'amb@world_human_bum_standing@twitchy@idle_a',
                        anim = 'idle_a',
                        flags = 48,
                    },
                    whenNotSatisfied = { -- after ignoring the first craving notification
                        threshold = 65, -- if 65% or over on the craving meter, you are considered "not satisfied"
                        every = 4, -- minutes
                        messages = {
                            'You need lean right now!!',
                            'Severe lean cravings are hitting hard',
                            'Your body is shaking for purple drank',
                            'The codeine withdrawal is intense',
                            'You feel desperate for lean relief',
                            'Every cell is screaming for lean',
                        },
                        title = 'Craving',
                        duration = 15000,
                        type = 'error',
                        anim = {
                            dict = 'amb@world_human_bum_standing@twitchy@idle_a',
                            anim = 'idle_a',
                            flags = 48,
                        },   -- animation plus notification
                        damage = 4, -- health damage
                        stress = 6, -- added stress
                    }
                }
            },
            ['Lean Addict'] = {
                threshold = 35,
                riskLevel = 'high',
                cravingMultiplier = 3.0, -- Much higher multiplier for severe addiction
                physiologicalEffects = {'Severe respiratory issues', 'Codeine dependency', 'Organ damage'},
                cravings = {
                    every = 9, -- minutes
                    notify = {
                        messages = {
                            'You need lean to function!',
                            'Life feels impossible without lean',
                            'The world is gray without purple drank',
                            'You cannot cope without codeine',
                            'Lean is the only thing that helps',
                            'Your brain demands lean to work',
                        },
                        title = 'Craving',
                        duration = 10000,
                        type = 'error',
                    },
                    anim = {
                        dict = 'timetable@gardener@smoking_joint',
                        anim = 'idle_cough',
                        flags = 48,
                    },
                    visualEffects = {
                        blemishes = {
                            type = 5,   -- Pallor/sickly appearance
                            severity = 0.6,
                        },
                        aging = {
                            type = 4,   -- Sunken eyes
                            severity = 0.5,
                        },
                    },
                    whenNotSatisfied = { -- after ignoring the first craving notification
                        threshold = 50, -- if 50% or over on the craving meter, you are considered "not satisfied"
                        messages = {
                            'You need lean right now!!',
                            'Critical lean withdrawal setting in',
                            'Your organs are crying for lean',
                            'Purple drank is life or death now',
                            'The pain is unbearable without lean',
                            'You might collapse without codeine',
                        },
                        title = 'Craving',
                        duration = 15000,
                        type = 'error',
                        every = 3, -- minutes
                        anim = {
                            dict = 'amb@world_human_bum_standing@twitchy@idle_a',
                            anim = 'idle_a',
                            flags = 48,
                        },   -- animation plus notification
                        damage = 5, -- health damage
                        stress = 8, -- added stress
                    }
                }
            },
            ['Drank Fiend'] = {
                threshold = 50,
                riskLevel = 'critical',
                cravingMultiplier = 4.2, -- Very high multiplier for most severe addiction
                physiologicalEffects = {'Respiratory failure risk', 'Severe codeine withdrawal', 'Life-threatening complications'},
                cravings = {
                    every = 6, -- minutes
                    notify = {
                        messages = {
                            'You need lean to survive!',
                            'Lean is your only reason to live',
                            'Death feels closer without purple drank',
                            'Your soul aches for lean',
                            'Nothing matters but getting lean',
                            'You would die for one sip of lean',
                        },
                        title = 'Desperate Craving',
                        duration = 10000,
                        type = 'error',
                    },
                    anim = {
                        dict = 'timetable@gardener@smoking_joint',
                        anim = 'idle_cough',
                        flags = 48,
                    },
                    visualEffects = {
                        blemishes = {
                            type = 5,   -- Severe pallor/sickly appearance
                            severity = 0.9,
                        },
                        aging = {
                            type = 4,   -- Severe sunken eyes
                            severity = 0.8,
                        },
                    },
                    whenNotSatisfied = { -- after ignoring the first craving notification
                        threshold = 35, -- if 35% or over on the craving meter, you are considered "not satisfied"
                        messages = {
                            'You could DIE without lean right now!!',
                            'FATAL WITHDRAWAL - need lean immediately!',
                            'Your heart is stopping without lean!',
                            'EMERGENCY - lean or death!',
                            'Critical organ failure without purple drank!',
                            'You are literally dying for lean!',
                        },
                        title = 'Life-Threatening Withdrawal',
                        duration = 15000,
                        type = 'error',
                        every = 2, -- minutes
                        damage = 7, -- health damage
                        stress = 12, -- added stress
                        anim = {
                            dict = 'amb@world_human_bum_standing@twitchy@idle_a',
                            anim = 'idle_a',
                            flags = 48,
                        },   -- animation plus notification
                        timeCycle = {          -- NEW - TIMECYCLE EFFECTS!!
                            effect = 'PPFilter', -- name of the TimeCycle Effect
                            strength = 1.0, -- strength of the effect (0.0 - 1.0)
                            time = 5, -- seconds it will play for
                        },
                        code = function()
                            -- Execute custom client code here
                            print('You could DIE without lean right now!!')
                        end  -- also custom client code
                    }
                }
            },
        }
    },

    ['adrenaline'] = {
        -- Need A Adrenaline Script + Many More Prescription Items?   Check Out Envi-Prescriptions V3 - https://envi-scripts.tebex.io/package/5604452
        name = 'Adrenaline',
        icon = 'fas fa-heartbeat',
        displayName = 'Adrenaline Rush',
        treatmentCost = 6000,
        treatmentDuration = 14, -- minutes
        colors = {
            icon = {from = '#ff0000', to = '#ff6b6b'},
            progress = {from = '#ff0000', to = '#ff6b6b'}
        },
        items = {
            ['adrenaline'] = 1,
        },
        levels = {
            ['Just Started'] = {
                threshold = 5,
                riskLevel = 'low',
                cravingMultiplier = 0.8,
                physiologicalEffects = {'Mild excitement', 'Occasional rush seeking'},
                cravings = {
                    every = 30,
                    notify = {
                        messages = {
                            'You feel like seeking some excitement',
                            'Life feels a bit boring right now',
                            'You could use some thrills',
                            'Something adventurous sounds appealing',
                            'A little danger might be fun',
                            'You miss that adrenaline rush',
                        },
                        title = 'Mild Craving',
                        duration = 10000,
                        type = 'info',
                    },
                    anim = {}, -- no animation triggered, just notification
                    whenNotSatisfied = {
                        threshold = 80,
                        messages = {
                            'You feel a bit restless',
                            'You need to move around more',
                            'Everything feels too calm',
                            'Your energy levels are dropping',
                            'You feel understimulated',
                            'Something exciting would help',
                        },
                        title = 'Craving',
                        duration = 15000,
                        type = 'info',
                        every = 10,
                        stress = 2,
                        anim = {}, -- no animation triggered, just notification
                    }
                }
            },
            ['Thrill Seeker'] = {
                threshold = 15,
                riskLevel = 'low',
                cravingMultiplier = 1.0,
                physiologicalEffects = {'Increased heart rate', 'Heightened alertness', 'Energy boost'},
                cravings = {
                    every = 25,
                    notify = {
                        messages = {
                            'You crave excitement and thrills',
                            'You need to feel that rush again',
                            'Your heart rate feels too slow',
                            'Life without danger feels empty',
                            'You miss the adrenaline high',
                            'Something risky would feel amazing',
                        },
                        title = 'Adrenaline Craving',
                        duration = 10000,
                        type = 'info',
                    },
                    anim = {
                        dict = "amb@world_human_stand_impatient@male@no_sign@base",
                        anim = "base",
                        flags = 48,
                        every = 45,
                    },
                    whenNotSatisfied = {
                        threshold = 75,
                        messages = {
                            'You feel sluggish without adrenaline',
                            'Your body feels heavy and slow',
                            'Everything feels too peaceful',
                            'You need some excitement to wake up',
                            'Life lacks the energy you crave',
                            'Your pulse feels disappointingly normal',
                        },
                        title = 'Craving',
                        duration = 15000,
                        type = 'warning',
                        every = 8,
                        stress = 3,
                        anim = {}, -- no animation triggered, just notification
                    }
                }
            },
            ['Adrenaline Junkie'] = {
                threshold = 25,
                riskLevel = 'medium',
                cravingMultiplier = 1.5,
                physiologicalEffects = {'Anxiety when calm', 'Risk-taking behavior', 'Sleep issues'},
                cravings = {
                    every = 18,
                    notify = {
                        messages = {
                            'You need an adrenaline rush',
                            'Your body craves that heart-pounding feeling',
                            'You need to feel alive with danger',
                            'Something extreme would feel incredible',
                            'Your system demands high stimulation',
                            'You feel incomplete without the rush',
                        },
                        title = 'Adrenaline Craving',
                        duration = 10000,
                        type = 'warning',
                    },
                    anim = {
                        dict = 'amb@world_human_bum_standing@twitchy@idle_a',
                        anim = 'idle_a',
                        flags = 48,
                        every = 30,
                    },
                    whenNotSatisfied = {
                        threshold = 65,
                        messages = {
                            'Your body craves dangerous excitement',
                            'Safe activities feel meaningless now',
                            'You need to risk something important',
                            'Only extreme danger feels satisfying',
                            'Your nervous system demands chaos',
                            'Calm situations make you anxious',
                        },
                        title = 'Strong Craving',
                        duration = 15000,
                        type = 'error',
                        every = 6,
                        stress = 5,
                        damage = 1,
                        anim = {}, -- no animation triggered, just notification
                    }
                }
            },
            ['Extreme Addict'] = {
                threshold = 35,
                riskLevel = 'high',
                cravingMultiplier = 2.2,
                physiologicalEffects = {'Reckless behavior', 'Paranoia', 'Heart palpitations'},
                cravings = {
                    every = 12,
                    notify = {
                        messages = {
                            'You desperately need danger and excitement',
                            'Your life feels pointless without risk',
                            'You crave the edge of death',
                            'Nothing but extreme danger will satisfy you',
                            'Your soul aches for adrenaline',
                            'You need to feel your heart explode',
                        },
                        title = 'Intense Craving',
                        duration = 12000,
                        type = 'error',
                    },
                    anim = {
                        dict = 'amb@world_human_bum_standing@twitchy@idle_a',
                        anim = 'idle_c',
                        flags = 48,
                        every = 20,
                    },
                    whenNotSatisfied = {
                        threshold = 50,
                        messages = {
                            'You might do something stupid for a rush',
                            'Rational thinking is overrated',
                            'You consider increasingly risky actions',
                            'Death seems like an acceptable risk',
                            'You fantasize about dangerous stunts',
                            'Logic cannot override your need for thrills',
                        },
                        title = 'Dangerous Craving',
                        duration = 15000,
                        type = 'error',
                        every = 4,
                        stress = 8,
                        damage = 3,
                        anim = {}, -- no animation triggered, just notification
                    }
                }
            },
            ['Rush Fiend'] = {
                threshold = 50,
                riskLevel = 'critical',
                cravingMultiplier = 3.0,
                physiologicalEffects = {'Heart problems', 'Suicidal behavior', 'Complete recklessness'},
                cravings = {
                    every = 8,
                    notify = {
                        messages = {
                            'You need to risk your life for a rush',
                            'Only mortal danger feels good anymore',
                            'You crave the taste of death',
                            'Life without risk is not worth living',
                            'Your veins burn for ultimate danger',
                            'You would trade anything for one perfect thrill',
                        },
                        title = 'Life-Threatening Craving',
                        duration = 15000,
                        type = 'error',
                    },
                    anim = {
                        dict = 'anim@mp_yacht@shower@male@',
                        anim = 'male_shower_idle_c',
                        flags = 48,
                    },
                    whenNotSatisfied = {
                        threshold = 40,
                        messages = {
                            'You would rather die than live without thrills',
                            'Death is preferable to this boring existence',
                            'You consider ending it all without adrenaline',
                            'A meaningless life without danger disgusts you',
                            'You contemplate suicide over safety',
                            'Better to die spectacularly than live safely',
                        },
                        title = 'Suicidal Craving',
                        duration = 20000,
                        type = 'error',
                        every = 2,
                        stress = 12,
                        damage = 6,
                        anim = {
                            dict = 'anim@mp_yacht@shower@male@',
                            anim = 'male_shower_idle_c',
                            flags = 48,
                        },
                        timeCycle = {          -- NEW - TIMECYCLE EFFECTS!!
                            effect = 'PPFilter', -- name of the TimeCycle Effect
                            strength = 1.0, -- strength of the effect (0.0 - 1.0)
                            time = 5, -- seconds it will play for
                        },
                        code = function()
                            print('Adrenaline addiction is making you suicidal!')
                        end
                    }
                }
            },
        }
    },

    ['steroids'] = {
        -- Need A Steroids Script + Many More Prescription Items?   Check Out Envi-Prescriptions V3 - https://envi-scripts.tebex.io/package/5604452
        name = 'Steroids',
        icon = 'fas fa-dumbbell',
        displayName = 'Anabolic Steroids',
        treatmentCost = 9000,
        treatmentDuration = 18, -- minutes
        colors = {
            icon = {from = '#ff4757', to = '#ff3838'},
            progress = {from = '#ff4757', to = '#ff3838'}
        },
        items = {
            ['steroids'] = 3,
        },
        levels = {
            ['Just Started'] = {
                threshold = 5,
                riskLevel = 'low',
                cravingMultiplier = 0.7,
                physiologicalEffects = {'Slight muscle gain', 'Confidence boost'},
                cravings = {
                    every = 30,
                    notify = {
                        messages = {
                            'You wonder about using steroids again',
                            'Those gains were pretty impressive',
                            'Maybe just one more cycle wouldn\'t hurt',
                            'You miss feeling that strong',
                            'Your muscles felt so much better on gear',
                            'A little chemical assistance sounds tempting',
                        },
                        title = 'Mild Interest',
                        duration = 10000,
                        type = 'info',
                    },
                    whenNotSatisfied = {
                        threshold = 85,
                        messages = {
                            'You think about getting stronger',
                            'Natural progress feels too slow',
                            'Your current physique disappoints you',
                            'You need that extra edge in the gym',
                            'Everyone else seems to be getting ahead',
                            'Those gains won\'t come naturally anymore',
                        },
                        title = 'Craving',
                        duration = 15000,
                        type = 'info',
                        every = 12,
                        stress = 1
                    }
                }
            },
            ['Gym Enthusiast'] = {
                threshold = 15,
                riskLevel = 'low',
                cravingMultiplier = 0.9,
                physiologicalEffects = {'Increased muscle mass', 'Mild aggression', 'Acne'},

                cravings = {
                    every = 22,
                    notify = {
                        messages = {
                            'You want to get swole with steroids',
                            'Your muscles deserve that extra boost',
                            'Gear would take your physique to the next level',
                            'You need that competitive edge',
                            'Natural lifting feels like a waste of time',
                            'Those incredible pumps are calling you',
                        },
                        title = 'Performance Craving',
                        duration = 10000,
                        type = 'info',
                    },
                    anim = {}, -- no animation triggered, just notification
                    whenNotSatisfied = {
                        threshold = 80,
                        messages = {
                            'You feel weak without steroids',
                            'Your natural strength feels pathetic',
                            'You\'re losing your hard-earned gains',
                            'The mirror shows your shrinking physique',
                            'Without gear, you\'re just average',
                            'Your muscles are crying for enhancement',
                        },
                        title = 'Craving',
                        duration = 15000,
                        type = 'warning',
                        every = 7,
                        stress = 2,
                        anim = {}, -- no animation triggered, just notification
                    }
                }
            },
            ['Steroid User'] = {
                threshold = 25,
                riskLevel = 'medium',
                cravingMultiplier = 1.4,
                physiologicalEffects = {'Roid rage', 'Liver stress', 'Hormonal imbalance'},
                cravings = {
                    every = 16,
                    notify = {
                        messages = {
                            'You need steroids to maintain your gains',
                            'Your muscle mass is slipping away',
                            'Gear is essential to keep your physique',
                            'Without steroids, all progress will be lost',
                            'Your body demands chemical enhancement',
                            'The gym is pointless without juice',
                        },
                        title = 'Steroid Craving',
                        duration = 10000,
                        type = 'warning',
                    },
                    anim = {}, -- no animation triggered, just notification
                    visualEffects = {
                        blemishes = {
                            type = 9,   -- Acne/skin issues
                            severity = 0.4,
                        },
                    },
                    whenNotSatisfied = {
                        threshold = 70,
                        messages = {
                            'Your muscles are shrinking without steroids',
                            'You can feel your gains disappearing',
                            'The mirror shows rapid muscle loss',
                            'Your strength is evaporating daily',
                            'Catabolism is destroying your physique',
                            'You\'re becoming a shadow of your former self',
                        },
                        title = 'Strong Craving',
                        duration = 15000,
                        type = 'error',
                        every = 5,
                        stress = 4,
                        damage = 2,
                        anim = {
                            dict = 'amb@world_human_muscle_flex@arms_at_side@idle_a',
                            anim = 'idle_a',
                            flags = 48,
                        },
                    }
                }
            },
            ['Roid Rager'] = {
                threshold = 35,
                riskLevel = 'high',
                cravingMultiplier = 2.0,
                physiologicalEffects = {'Extreme aggression', 'Heart problems', 'Severe acne'},
                cravings = {
                    every = 12,
                    notify = {
                        messages = {
                            'You need steroids to feel powerful',
                            'Only gear makes you feel truly strong',
                            'Your natural power feels insignificant',
                            'Steroids are the source of your confidence',
                            'Without juice, you\'re just weak meat',
                            'Chemical enhancement is your identity now',
                        },
                        title = 'Intense Craving',
                        duration = 12000,
                        type = 'error',
                    },
                    anim = {
                        dict = 'amb@world_human_muscle_flex@arms_at_side@idle_a',
                        anim = 'idle_b',
                        flags = 48,
                    },
                    visualEffects = {
                        blemishes = {
                            type = 9,   -- Severe acne
                            severity = 0.7,
                        },
                    },
                    whenNotSatisfied = {
                        threshold = 55,
                        messages = {
                            'You feel rage building without steroids',
                            'Anger is consuming you without gear',
                            'Your temper is explosive without juice',
                            'You want to break things without steroids',
                            'Violent thoughts flood your mind',
                            'The world pisses you off without chemicals',
                        },
                        title = 'Roid Rage',
                        duration = 15000,
                        type = 'error',
                        every = 3,
                        stress = 7,
                        damage = 4,
                        anim = {
                            dict = 'amb@world_human_muscle_flex@arms_at_side@idle_a',
                            anim = 'idle_a',
                            flags = 48,
                        },
                    }
                }
            },
            ['Steroid Freak'] = {
                threshold = 50,
                riskLevel = 'critical',
                cravingMultiplier = 3.2,
                physiologicalEffects = {'Organ damage', 'Psychosis', 'Violent tendencies'},
                cravings = {
                    every = 8,
                    notify = {
                        messages = {
                            'You need steroids to avoid violent rage',
                            'Without gear, you might hurt someone',
                            'Chemical stability is your only peace',
                            'Steroids are the only thing keeping you sane',
                            'Your aggression is uncontrollable without juice',
                            'Violence feels inevitable without steroids',
                        },
                        title = 'Critical Craving',
                        duration = 15000,
                        type = 'error',
                    },
                    anim = {
                        dict = 'amb@world_human_muscle_flex@arms_at_side@idle_a',
                        anim = 'idle_b',
                        flags = 48,
                    },
                    visualEffects = {
                        blemishes = {
                            type = 9,   -- Extreme acne/skin damage
                            severity = 1.0,
                        },
                    },
                    whenNotSatisfied = {
                        threshold = 35,
                        messages = {
                            'You want to hurt people without steroids',
                            'Everyone around you deserves violence',
                            'Your fists ache to crush someone',
                            'Murder feels justified without gear',
                            'You fantasize about brutal beatings',
                            'Blood and pain would feel so satisfying',
                        },
                        title = 'Violent Rage',
                        duration = 20000,
                        type = 'error',
                        every = 2,
                        stress = 15,
                        damage = 8,
                        anim = {
                            dict = 'amb@world_human_muscle_flex@arms_at_side@idle_a',
                            anim = 'idle_c',
                            flags = 48,
                        },
                        code = function()
                            print('Steroid rage is making you dangerous!')
                        end
                    }
                }
            },
        }
    },

    ['oxy'] = {
        -- Need A OxyContin Script + Many More Prescription Items?   Check Out Envi-Prescriptions V3 - https://envi-scripts.tebex.io/package/5604452
        name = 'OxyContin',
        icon = 'fas fa-pills',
        displayName = 'OxyContin (Oxycodone)',
        treatmentCost = 12000,
        treatmentDuration = 22, -- minutes
        colors = {
            icon = {from = '#00a8ff', to = '#0078d4'},
            progress = {from = '#00a8ff', to = '#0078d4'}
        },
        items = {
            ['oxy'] = 1,
        },
        levels = {
            ['Just Started'] = {
                threshold = 5,
                riskLevel = 'low',
                cravingMultiplier = 1.2,
                physiologicalEffects = {'Pain relief', 'Mild euphoria', 'Light drowsiness'},
                cravings = {
                    every = 25,
                    notify = {
                        messages = {
                            'You remember how good oxy felt',
                            'That warm, floating feeling was amazing',
                            'The pain relief was incredible',
                            'You miss that peaceful euphoria',
                            'Nothing has felt that good since',
                            'Maybe just one more wouldn\'t hurt',
                        },
                        title = 'Mild Craving',
                        duration = 10000,
                        type = 'info',
                    },
                    whenNotSatisfied = {
                        threshold = 80,
                        messages = {
                            'You feel slight discomfort',
                            'Something feels off in your body',
                            'You have a subtle ache that won\'t go away',
                            'Your mood feels a little low',
                            'Everything feels slightly more difficult',
                            'A small dose would make you feel normal',
                        },
                        title = 'Craving',
                        duration = 15000,
                        type = 'info',
                        every = 8,
                        damage = 1
                    }
                }
            },
            ['First Prescription'] = {
                threshold = 15,
                riskLevel = 'low',
                cravingMultiplier = 1.5,
                physiologicalEffects = {'Pain relief', 'Drowsiness', 'Constipation'},
                cravings = {
                    every = 16,
                    notify = {
                        messages = {
                            'You need your pain medication',
                            'Your prescription is calling to you',
                            'The doctor said you needed these pills',
                            'Medical reasons justify taking oxy',
                            'Your body requires proper pain management',
                            'It\'s medicine, not addiction',
                        },
                        title = 'Medication Craving',
                        duration = 10000,
                        type = 'info',
                    },
                    anim = {
                        dict = "amb@world_human_stand_impatient@male@no_sign@base",
                        anim = "base",
                        flags = 48,
                    },
                    whenNotSatisfied = {
                        threshold = 70,
                        messages = {
                            'The pain is coming back without oxy',
                            'Your body aches without medication',
                            'Discomfort is creeping back in',
                            'You feel the need for pain relief',
                            'The prescription worked so well before',
                            'Medical withdrawal feels uncomfortable',
                        },
                        title = 'Withdrawal Pain',
                        duration = 15000,
                        type = 'warning',
                        every = 6,
                        damage = 2,
                        anim = {}, -- no animation triggered, just notification
                    }
                }
            },
            ['Dependent Patient'] = {
                threshold = 25,
                riskLevel = 'medium',
                cravingMultiplier = 2.2,
                physiologicalEffects = {'Physical dependence', 'Tolerance building', 'Mood swings'},
                cravings = {
                    every = 12,
                    notify = {
                        messages = {
                            'You desperately need more oxy',
                            'The pills are the only thing that works',
                            'Your body demands opioid relief',
                            'Nothing else touches this kind of pain',
                            'You need that chemical comfort now',
                            'Oxy is your lifeline to feeling normal',
                        },
                        title = 'Opioid Craving',
                        duration = 10000,
                        type = 'warning',
                    },
                    anim = {
                        dict = 'mp_player_inteat@pnq',
                        anim = 'loop',
                        flags = 48,
                    },
                    whenNotSatisfied = {
                        threshold = 65,
                        messages = {
                            'Withdrawal symptoms are starting',
                            'Your body is rebelling without oxy',
                            'Cold sweats and nausea are setting in',
                            'The shakes are beginning',
                            'You feel sick without your pills',
                            'Opioid withdrawal is kicking in hard',
                        },
                        title = 'Opioid Withdrawal',
                        duration = 15000,
                        type = 'error',
                        every = 4,
                        damage = 4,
                        stress = 6,
                        anim = {}, -- no animation triggered, just notification
                    }
                }
            },
            ['Pill Popper'] = {
                threshold = 35,
                riskLevel = 'high',
                cravingMultiplier = 3.5,
                physiologicalEffects = {'Severe addiction', 'Respiratory depression', 'Overdose risk'},
                cravings = {
                    every = 8,
                    notify = {
                        messages = {
                            'You need oxy to function normally',
                            'Every basic task requires opioid assistance',
                            'Life is unbearable without your pills',
                            'Oxy is your chemical crutch now',
                            'Normal existence demands oxycodone',
                            'You cannot be human without these pills',
                        },
                        title = 'Severe Craving',
                        duration = 12000,
                        type = 'error',
                    },
                    anim = {
                        dict = 'timetable@gardener@smoking_joint',
                        anim = 'idle_cough',
                        flags = 48,
                    },
                    visualEffects = {
                        blemishes = {
                            type = 5,   -- Pallor/sickly appearance
                            severity = 0.5,
                        },
                    },
                    whenNotSatisfied = {
                        threshold = 50,
                        messages = {
                            'Severe withdrawal is setting in',
                            'Your body is shutting down without oxy',
                            'Agonizing pain floods every nerve',
                            'You feel like you\'re dying inside',
                            'Opioid withdrawal is torture',
                            'Every second without pills is hell',
                        },
                        title = 'Severe Withdrawal',
                        duration = 15000,
                        type = 'error',
                        every = 2,
                        damage = 6,
                        stress = 9,
                        anim = {}, -- no animation triggered, just notification
                        timeCycle = {          -- NEW - TIMECYCLE EFFECTS!!
                            effect = 'spectator9', -- name of the TimeCycle Effect
                            strength = 1.0, -- strength of the effect (0.0 - 1.0)
                            time = 5, -- seconds it will play for
                        },
                    }
                }
            },
            ['Oxy Addict'] = {
                threshold = 50,
                riskLevel = 'critical',
                cravingMultiplier = 5.0,
                physiologicalEffects = {'Life-threatening addiction', 'Organ failure risk', 'Mental deterioration'},
                cravings = {
                    every = 5,
                    notify = {
                        messages = {
                            'You will die without oxy',
                            'Death is the only alternative to pills',
                            'Oxy is your lifeline to existence',
                            'Your organs are failing without opioids',
                            'Life and oxy are the same thing now',
                            'Without these pills, you are already dead',
                        },
                        title = 'Life-Threatening Withdrawal',
                        duration = 15000,
                        type = 'error',
                    },
                    anim = {
                        dict = 'timetable@gardener@smoking_joint',
                        anim = 'idle_cough',
                        flags = 48,
                    },
                    visualEffects = {
                        blemishes = {
                            type = 5,   -- Severe sickly appearance
                            severity = 0.9,
                        },
                        aging = {
                            type = 4,   -- Sunken features
                            severity = 0.7,
                        },
                    },
                    whenNotSatisfied = {
                        threshold = 30,
                        messages = {
                            'You could die from oxy withdrawal',
                            'Your heart might stop without pills',
                            'Fatal withdrawal symptoms are setting in',
                            'Death rattles through your bones',
                            'You are dying without oxycodone',
                            'This could be your final withdrawal',
                        },
                        title = 'Fatal Withdrawal',
                        duration = 20000,
                        type = 'error',
                        every = 1,
                        damage = 10,
                        stress = 15,
                        anim = {}, -- no animation triggered, just notification
                        timeCycle = {          -- NEW - TIMECYCLE EFFECTS!!
                            effect = 'spectator9', -- name of the TimeCycle Effect
                            strength = 1.0, -- strength of the effect (0.0 - 1.0)
                            time = 5, -- seconds it will play for
                        },
                        code = function()
                            print('OxyContin withdrawal could be fatal!')
                        end
                    }
                }
            },
        }
    },

    ['valium'] = {
        -- Need A Valium Script + Many More Prescription Items?   Check Out Envi-Prescriptions V3 - https://envi-scripts.tebex.io/package/5604452
        name = 'Valium',
        icon = 'fas fa-capsules',
        displayName = 'Valium (Diazepam)',
        treatmentCost = 7500,
        treatmentDuration = 16, -- minutes
        colors = {
            icon = {from = '#00d2d3', to = '#54a0ff'},
            progress = {from = '#00d2d3', to = '#54a0ff'}
        },
        items = {
            ['valium'] = 1,
        },
        levels = {
            ['Just Started'] = {
                threshold = 5,
                riskLevel = 'low',
                cravingMultiplier = 0.9,
                physiologicalEffects = {'Mild relaxation', 'Slight drowsiness'},
                cravings = {
                    every = 35,
                    notify = {
                        messages = {
                            'You remember feeling calm with valium',
                            'That peaceful feeling was wonderful',
                            'Life felt so much easier on valium',
                            'All your worries just melted away',
                            'You miss that chemical serenity',
                            'Maybe just one to take the edge off',
                        },
                        title = 'Mild Craving',
                        duration = 10000,
                        type = 'info',
                    },
                    anim = {}, -- no animation triggered, just notification
                    whenNotSatisfied = {
                        threshold = 85,
                        messages = {
                            'You feel slightly on edge',
                            'Things seem a bit more stressful',
                            'You notice more tension in your body',
                            'Anxiety is creeping back slowly',
                            'Your nerves feel a bit frayed',
                            'A small dose would help you relax',
                        },
                        title = 'Craving',
                        duration = 15000,
                        type = 'info',
                        every = 10,
                        stress = 2,
                        anim = {}, -- no animation triggered, just notification
                    }
                }
            },
            ['Anxiety Relief'] = {
                threshold = 15,
                riskLevel = 'low',
                cravingMultiplier = 1.1,
                physiologicalEffects = {'Reduced anxiety', 'Drowsiness', 'Muscle relaxation'},
                cravings = {
                    every = 20,
                    notify = {
                        messages = {
                            'You feel anxious without valium',
                            'Your chest feels tight with worry',
                            'Panic is lurking at the edges',
                            'You need that calming medication',
                            'Benzos made everything manageable',
                            'Your anxiety is returning full force',
                        },
                        title = 'Anxiety Return',
                        duration = 10000,
                        type = 'info',
                    },
                    anim = {
                        dict = "amb@world_human_stand_impatient@male@no_sign@base",
                        anim = "base",
                        flags = 48,
                        every = 50,
                    },
                    whenNotSatisfied = {
                        threshold = 75,
                        messages = {
                            'Panic is setting in without valium',
                            'Your heart is racing with anxiety',
                            'Terror is gripping your chest',
                            'You can\'t breathe without benzos',
                            'Fear is consuming every thought',
                            'Panic attacks are coming without pills',
                        },
                        title = 'Anxiety Craving',
                        duration = 15000,
                        type = 'warning',
                        every = 8,
                        stress = 4,
                        damage = 1,
                        anim = {}, -- no animation triggered, just notification
                    }
                }
            },
            ['Dependent User'] = {
                threshold = 25,
                riskLevel = 'medium',
                cravingMultiplier = 1.8,
                physiologicalEffects = {'Memory problems', 'Confusion', 'Tolerance'},
                cravings = {
                    every = 14,
                    notify = {
                        messages = {
                            'You need valium to stay calm',
                            'Benzos are your only peace now',
                            'Life is chaos without diazepam',
                            'Your nerves are shot without pills',
                            'Chemical calm is the only option',
                            'Valium is your emotional stability',
                        },
                        title = 'Benzo Craving',
                        duration = 10000,
                        type = 'warning',
                    },
                    anim = {
                        dict = "amb@world_human_stand_impatient@male@no_sign@base",
                        anim = "base",
                        flags = 48,
                    },
                    whenNotSatisfied = {
                        threshold = 65,
                        messages = {
                            'Severe anxiety without valium',
                            'Panic is crushing your chest',
                            'You can\'t breathe without benzos',
                            'Fear is consuming your mind',
                            'Your heart is exploding with anxiety',
                            'Terror floods every thought',
                        },
                        title = 'Panic Attack',
                        duration = 15000,
                        type = 'error',
                        every = 5,
                        stress = 7,
                        damage = 2,
                        anim = {}, -- no animation triggered, just notification
                        timeCycle = {          -- NEW - TIMECYCLE EFFECTS!!
                            effect = 'spectator9', -- name of the TimeCycle Effect
                            strength = 0.3, -- strength of the effect (0.0 - 1.0)
                            time = 5, -- seconds it will play for
                        },
                    }
                }
            },
            ['Dependent'] = {
                threshold = 35,
                riskLevel = 'high',
                cravingMultiplier = 2.5,
                physiologicalEffects = {'Severe dependence', 'Cognitive impairment', 'Seizure risk'},
                cravings = {
                    every = 10,
                    notify = {
                        messages = {
                            'You desperately need valium to avoid seizures',
                            'Your brain might short-circuit without benzos',
                            'Seizures are inevitable without diazepam',
                            'Your nervous system is failing',
                            'Valium withdrawal could kill you',
                            'Medical emergency without these pills',
                        },
                        title = 'Dangerous Withdrawal',
                        duration = 12000,
                        type = 'error',
                    },
                    anim = {
                        dict = 'timetable@gardener@smoking_joint',
                        anim = 'idle_cough',
                        flags = 48,
                    },
                    whenNotSatisfied = {
                        threshold = 50,
                        messages = {
                            'You might have a seizure without valium',
                            'Your brain is misfiring without benzos',
                            'Convulsions are coming without diazepam',
                            'Your neurons are screaming',
                            'Electrical chaos without valium',
                            'Seizure activity is building',
                        },
                        title = 'Dangerous Withdrawal',
                        duration = 15000,
                        type = 'error',
                        every = 3,
                        stress = 10,
                        damage = 5,
                        anim = {}, -- no animation triggered, just notification
                        timeCycle = {          -- NEW - TIMECYCLE EFFECTS!!
                            effect = 'spectator9', -- name of the TimeCycle Effect
                            strength = 0.7, -- strength of the effect (0.0 - 1.0)
                            time = 5, -- seconds it will play for
                        },
                    }
                }
            },
            ['Valium Addict'] = {
                threshold = 50,
                riskLevel = 'critical',
                cravingMultiplier = 4.0,
                physiologicalEffects = {'Life-threatening withdrawal', 'Memory loss', 'Seizure disorder'},
                cravings = {
                    every = 6,
                    notify = {
                        messages = {
                            'Valium withdrawal could kill you',
                            'Death is the only alternative to benzos',
                            'Your brain will shut down without diazepam',
                            'Fatal withdrawal is starting',
                            'Valium is keeping you alive',
                            'Without these pills, you\'re already dying',
                        },
                        title = 'Life-Threatening Craving',
                        duration = 15000,
                        type = 'error',
                    },
                    anim = {
                        dict = 'timetable@gardener@smoking_joint',
                        anim = 'idle_cough',
                        flags = 48,
                    },
                    whenNotSatisfied = {
                        threshold = 35,
                        messages = {
                            'Grand mal seizure risk without valium',
                            'FATAL SEIZURE IMMINENT without benzos',
                            'Your brain is about to explode',
                            'Convulsions will tear you apart',
                            'Electrical storm building in your skull',
                            'You\'re about to seize to death',
                        },
                        title = 'Seizure Risk',
                        duration = 20000,
                        type = 'error',
                        every = 2,
                        stress = 15,
                        damage = 8,
                        anim = {}, -- no animation triggered, just notification
                        timeCycle = {          -- NEW - TIMECYCLE EFFECTS!!
                            effect = 'spectator9', -- name of the TimeCycle Effect
                            strength = 1.0, -- strength of the effect (0.0 - 1.0)
                            time = 10, -- seconds it will play for
                        },
                        code = function()
                            print('Valium withdrawal seizure risk!')
                        end
                    }
                }
            },
        }
    },

    ['xanax'] = {
        -- Need A Xanax Script + Many More Prescription Items?   Check Out Envi-Prescriptions V3 - https://envi-scripts.tebex.io/package/5604452
        name = 'Xanax',
        icon = 'fas fa-pills',
        displayName = 'Xanax (Alprazolam)',
        treatmentCost = 8500,
        treatmentDuration = 18, -- minutes
        colors = {
            icon = {from = '#5f27cd', to = '#a55eea'},
            progress = {from = '#5f27cd', to = '#a55eea'}
        },
        items = {
            ['xanax'] = 1,
        },
        levels = {
            ['Just Started'] = {
                threshold = 5,
                riskLevel = 'low',
                cravingMultiplier = 1.0,
                physiologicalEffects = {'Mild relaxation', 'Reduced panic'},
                cravings = {
                    every = 30,
                    notify = {
                        messages = {
                            'You remember the calm feeling from xanax',
                            'That instant peace was incredible',
                            'Panic attacks were no match for xanax',
                            'You miss that chemical confidence',
                            'Life felt so much simpler on alprazolam',
                            'Maybe just one for old times sake',
                        },
                        title = 'Mild Craving',
                        duration = 10000,
                        type = 'info',
                    },
                    anim = {}, -- no animation triggered, just notification
                    whenNotSatisfied = {
                        threshold = 80,
                        messages = {
                            'You feel slightly anxious',
                            'Worry is creeping back into your mind',
                            'Your confidence feels shaky',
                            'Panic is lurking beneath the surface',
                            'You feel vulnerable without protection',
                            'A bar would make everything better',
                        },
                        title = 'Craving',
                        duration = 15000,
                        type = 'info',
                        every = 10,
                        stress = 3,
                        anim = {}, -- no animation triggered, just notification
                    }
                }
            },
            ['Panic Relief'] = {
                threshold = 15,
                riskLevel = 'low',
                cravingMultiplier = 1.3,
                physiologicalEffects = {'Panic relief', 'Sedation', 'Memory gaps'},
                cravings = {
                    every = 18,
                    notify = {
                        messages = {
                            'You feel panicked without xanax',
                            'Terror is building in your chest',
                            'You need that instant anxiety relief',
                            'Xanax is your panic shield',
                            'Fear is consuming your thoughts',
                            'Xanax bars made everything manageable',
                        },
                        title = 'Panic Return',
                        duration = 10000,
                        type = 'warning',
                    },
                    anim = {
                        dict = "amb@world_human_stand_impatient@male@no_sign@base",
                        anim = "base",
                        flags = 48,
                    },
                    whenNotSatisfied = {
                        threshold = 70,
                        messages = {
                            'Extreme panic without xanax',
                            'Your heart is exploding with terror',
                            'You can\'t breathe without bars',
                            'Panic is crushing your soul',
                            'Death feels imminent without xanax',
                            'You\'re drowning in pure fear',
                        },
                        title = 'Panic Attack',
                        duration = 15000,
                        type = 'error',
                        every = 6,
                        stress = 5,
                        damage = 2,
                        anim = {}, -- no animation triggered, just notification
                    }
                }
            },
            ['Xanax Dependent'] = {
                threshold = 25,
                riskLevel = 'medium',
                cravingMultiplier = 2.0,
                physiologicalEffects = {'Blackouts', 'Emotional numbness', 'Coordination loss'},
                cravings = {
                    every = 12,
                    notify = {
                        messages = {
                            'You need xanax to function',
                            'Xanax is your only stability',
                            'Life is impossible without xans',
                            'Xanax is your emotional crutch',
                            'You can\'t be normal without xanax',
                            'Chemical courage is all you have left',
                        },
                        title = 'Benzo Craving',
                        duration = 10000,
                        type = 'error',
                    },
                    anim = {
                        dict = "amb@world_human_stand_impatient@male@no_sign@base",
                        anim = "base",
                        flags = 48,
                        every = 28,
                    },
                    whenNotSatisfied = {
                        threshold = 60,
                        messages = {
                            'Crippling anxiety without xanax',
                            'Terror is paralyzing your entire being',
                            'You\'re completely helpless without bars',
                            'Panic has taken over your existence',
                            'Fear is your only reality now',
                            'You\'re trapped in anxiety hell',
                        },
                        title = 'Severe Anxiety',
                        duration = 15000,
                        type = 'error',
                        every = 4,
                        stress = 8,
                        damage = 3,
                        anim = {}, -- no animation triggered, just notification
                    }
                }
            },
            ['Bar Addict'] = {
                threshold = 35,
                riskLevel = 'high',
                cravingMultiplier = 3.2,
                physiologicalEffects = {'Memory loss', 'Dangerous behavior', 'Seizure risk'},
                cravings = {
                    every = 8,
                    notify = {
                        messages = {
                            'You desperately need xanax bars',
                            'Bars are your only salvation now',
                            'Life without xanax is torture',
                            'You\'d do anything for a xanax',
                            'Benzos are your lifeline to sanity',
                            'Without bars, you\'re completely lost',
                        },
                        title = 'Desperate Craving',
                        duration = 12000,
                        type = 'error',
                    },
                    anim = {
                        dict = 'amb@world_human_bum_standing@twitchy@idle_a',
                        anim = 'idle_a',
                        flags = 48,
                    },
                    whenNotSatisfied = {
                        threshold = 45,
                        messages = {
                            'You might die without xanax',
                            'Your brain is misfiring without bars',
                            'Fear is building without xanax',
                            'Electrical chaos in your skull',
                            'Convulsions are inevitable without xanax',
                            'Your nervous system is failing without xanax',
                        },
                        title = 'Seizure Warning',
                        duration = 15000,
                        type = 'error',
                        every = 2,
                        stress = 12,
                        damage = 6,
                        anim = {}, -- no animation triggered, just notification
                        timeCycle = {          -- NEW - TIMECYCLE EFFECTS!!
                            effect = 'spectator7', -- name of the TimeCycle Effect
                            strength = 0.5, -- strength of the effect (0.0 - 1.0)
                            time = 10, -- seconds it will play for
                        },
                    }
                }
            },
            ['Xanax Zombie'] = {
                threshold = 50,
                riskLevel = 'critical',
                cravingMultiplier = 4.5,
                physiologicalEffects = {'Complete memory loss', 'Personality change', 'Life-threatening withdrawal'},
                cravings = {
                    every = 5,
                    notify = {
                        messages = {
                            'Xanax withdrawal could be fatal',
                            'Death is the only escape from this hell',
                            'Your brain will shut down without bars',
                            'Death is imminent without xans',
                            'Xanax is keeping you alive',
                            'Without xans, you\'re already dying',
                        },
                        title = 'Fatal Withdrawal Risk',
                        duration = 15000,
                        type = 'error',
                    },
                    anim = {
                        dict = 'amb@world_human_bum_standing@twitchy@idle_a',
                        anim = 'idle_c',
                        flags = 48,
                    },
                    whenNotSatisfied = {
                        threshold = 30,
                        messages = {
                            'Death is imminent without xans',
                            'FATAL CONVULSIONS STARTING NOW',
                            'Your brain is about to explode',
                            'You need Xanax right now!!!',
                            'You\'re dying without xans',
                            'CRITICAL BRAIN FAILURE IMMINENT',
                        },
                        title = 'Fatal  Risk',
                        duration = 20000,
                        type = 'error',
                        every = 1,
                        stress = 20,
                        damage = 10,
                        anim = {}, -- no animation triggered, just notification
                        timeCycle = {          -- NEW - TIMECYCLE EFFECTS!!
                            effect = 'spectator7', -- name of the TimeCycle Effect
                            strength = 1.0, -- strength of the effect (0.0 - 1.0)
                            time = 5, -- seconds it will play for
                        },
                        code = function()
                            print('Xanax withdrawal could cause death!')
                        end
                    }
                }
            },
        }
    },
    -- End of Envi-Prescriptions V3 Items

    ['cigarettes'] = {
        name = 'Cigarettes',
        icon = 'fas fa-smoking',
        displayName = 'Cigarettes',
        treatmentCost = 2500,
        treatmentDuration = 8, -- minutes
        colors = {
            icon = {from = '#ff9a56', to = '#ff6b35'},
            progress = {from = '#ff9a56', to = '#ff6b35'}
        },
        items = {
            ['cigarette'] = 1,
            ['redwoods'] = 1,
            ['cigar'] = 1,
        },
        levels = {
            ['Just Started'] = {
                threshold = 5,
                riskLevel = 'low',
                cravingMultiplier = 0.8, -- Lower multiplier = slower craving increase
                physiologicalEffects = {'Mild throat irritation', 'Occasional coughing'},
                cravings = {
                    every = 20, -- minutes
                    notify = {
                        messages = {
                            'You feel like you need a cigarette',
                            'A smoke break sounds really good',
                            'You could use some nicotine right now',
                            'Your fingers are itching for a cigarette',
                            'A quick drag would be perfect',
                            'You miss that tobacco taste',
                        },
                        title = 'Craving',
                        duration = 10000,
                        type = 'error',
                    },
                    whenNotSatisfied = { -- after ignoring the first craving notification
                        threshold = 80, -- if 80% or over on the craving meter, you are considered "not satisfied"
                        messages = {
                            'You could really use a cigarette!',
                            'The nicotine craving is getting stronger',
                            'Your hands feel empty without a smoke',
                            'You need that tobacco fix',
                            'A cigarette would calm your nerves',
                            'The urge to smoke is building',
                        },
                        title = 'Craving',
                        duration = 15000,
                        type = 'error',
                        every = 5, -- minutes
                        damage = 1, -- health damage
                    }
                }
            },
            ['Casual Smoker'] = {
                threshold = 15,
                riskLevel = 'low',
                cravingMultiplier = 1.0, -- Base multiplier
                physiologicalEffects = {'Regular coughing', 'Reduced lung capacity'},
                cravings = {
                    every = 13, -- minutes
                    notify = {
                        messages = {
                            'You fancy a cigarette?',
                            'Time for a smoke break',
                            'Your body is asking for nicotine',
                            'A cigarette would hit the spot',
                            'You could use a tobacco fix',
                            'The smoking habit is calling',
                        },
                        title = 'Craving',
                        duration = 10000,
                        type = 'error',
                    },
                    anim = {
                        dict = 'timetable@gardener@smoking_joint',
                        anim = 'idle_cough',
                        flags = 48,
                    },
                    whenNotSatisfied = { -- after ignoring the first craving notification
                        threshold = 80, -- if 80% or over on the craving meter, you are considered "not satisfied"
                        messages = {
                            'You need a cigarette!',
                            'The nicotine withdrawal is starting',
                            'Your lungs are craving tobacco smoke',
                            'You feel irritable without cigarettes',
                            'A smoke would calm your nerves',
                            'The addiction is demanding satisfaction',
                        },
                        title = 'Craving',
                        duration = 15000,
                        type = 'error',
                        every = 4, -- minutes
                        damage = 2, -- health damage
                        anim = {}, -- no animation triggered, just notification
                    }
                }
            },
            ['Smoker'] = {
                threshold = 25,
                riskLevel = 'medium',
                cravingMultiplier = 1.5, -- Higher multiplier = faster craving increase
                physiologicalEffects = {'Persistent cough', 'Shortness of breath', 'Stained teeth'},
                cravings = {
                    every = 10, -- minutes
                    notify = {
                        messages = {
                            'You need a cigarette!',
                            'Nicotine withdrawal is kicking in',
                            'Your body demands tobacco',
                            'The smoking urge is strong',
                            'You feel restless without cigarettes',
                            'A smoke would fix everything',
                        },
                        title = 'Craving',
                        duration = 10000,
                        type = 'error',
                    },
                    anim = {
                        dict = 'timetable@gardener@smoking_joint',
                        anim = 'idle_cough',
                        flags = 48,
                    },
                    whenNotSatisfied = { -- after ignoring the first craving notification
                        threshold = 60, -- if 60% or over on the craving meter, you are considered "not satisfied"
                        messages = {
                            'You need a cigarette right now!!',
                            'Nicotine withdrawal is getting intense',
                            'Your hands are shaking for a smoke',
                            'The craving is becoming unbearable',
                            'You feel angry without tobacco',
                            'A cigarette is all you can think about',
                        },
                        title = 'Craving',
                        duration = 15000,
                        type = 'error',
                        every = 3, -- minutes
                        damage = 3, -- health damage
                        stress = 5, -- added stress
                        anim = {}, -- no animation triggered, just notification
                    }
                }
            },
            ['Avid Smoker'] = {
                threshold = 35,
                riskLevel = 'high',
                cravingMultiplier = 2.0, -- Much higher multiplier for severe addiction
                physiologicalEffects = {'Chronic bronchitis risk', 'Severe breathing issues'},
                cravings = {
                    every = 8, -- minutes
                    notify = {
                        messages = {
                            'You need a cigarette!',
                            'Heavy smoking withdrawal is setting in',
                            'Your lungs ache for tobacco smoke',
                            'The nicotine addiction is controlling you',
                            'You can\'t focus without cigarettes',
                            'Chain smoking urges are overwhelming',
                        },
                        title = 'Craving',
                        duration = 10000,
                        type = 'error',
                    },
                    anim = {
                        dict = 'timetable@gardener@smoking_joint',
                        anim = 'idle_cough',
                        flags = 48,
                    },
                    visualEffects = {
                        blemishes = {
                            type = 1,   -- Yellowing/staining
                            severity = 0.7,
                        },
                    },
                    whenNotSatisfied = { -- after ignoring the first craving notification
                        threshold = 40, -- if 40% or over on the craving meter, you are considered "not satisfied"
                        messages = {
                            'You need a cigarette right now!!',
                            'The nicotine demon demands satisfaction',
                            'Your addiction owns your soul now',
                            'Cigarettes are your master',
                            'You exist only to smoke',
                            'Tobacco is your existence now',
                        },
                        title = 'Craving',
                        duration = 15000,
                        type = 'error',
                        every = 2, -- minutes
                        damage = 4, -- health damage
                        stress = 7, -- added stress
                        anim = {
                            dict = 'timetable@gardener@smoking_joint',
                            anim = 'idle_cough',
                            flags = 48,
                        },
                        timeCycle = {          -- NEW - TIMECYCLE EFFECTS!!
                            effect = 'damage', -- name of the TimeCycle Effect
                            strength = 0.3, -- strength of the effect (0.0 - 1.0)
                            time = 5, -- seconds it will play for
                        },
                    }
                }
            },
            ['Addicted'] = {
                threshold = 50,
                riskLevel = 'critical',
                cravingMultiplier = 3.0, -- Highest multiplier for most severe addiction
                physiologicalEffects = {'High cancer risk', 'Cardiovascular damage', 'Severe withdrawal symptoms'},

                cravings = {
                    every = 15, -- minutes
                    notify = {
                        messages = {
                            'You need a cigarette to feed your addiction!',
                            'The nicotine demon demands satisfaction',
                            'Your addiction owns your soul now',
                            'Cigarettes are your master',
                            'You exist only to smoke',
                            'Tobacco is your only escape',
                        },
                        title = 'Craving',
                        duration = 10000,
                        type = 'error',
                    },
                    anim = {
                        dict = 'timetable@gardener@smoking_joint',
                        anim = 'idle_cough',
                        flags = 48,
                    },
                    visualEffects = {
                        blemishes = {
                            type = 3,   -- Heavy yellowing/staining
                            severity = 0.8,
                        },
                    },
                    whenNotSatisfied = { -- after ignoring the first craving notification
                        threshold = 30, -- if 40% or over on the craving meter, you are considered "not satisfied"
                        messages = {
                            'You could KILL for a cigarette right now!!',
                            'MURDER feels justified for tobacco',
                            'You would commit crimes for nicotine',
                            'Violence seems reasonable for a smoke',
                            'Death before going without cigarettes',
                            'You\'d sell your soul for one drag',
                        },
                        title = 'Craving',
                        duration = 15000,
                        type = 'error',
                        every = 1, -- minutes
                        damage = 5, -- health damage
                        stress = 10, -- added stress
                        anim = {
                            dict = 'timetable@gardener@smoking_joint',
                            anim = 'idle_cough',
                            flags = 48,
                        },
                        timeCycle = {          -- NEW - TIMECYCLE EFFECTS!!
                            effect = 'damage', -- name of the TimeCycle Effect
                            strength = 1.0, -- strength of the effect (0.0 - 1.0)
                            time = 5, -- seconds it will play for
                        },
                        code = function()
                            -- Execute custom client code here
                            print('You could KILL for a cigarette right now!!')
                        end
                    }
                }
            },
        }
    },

    ['alcohol'] = {
        name = 'Alcohol',
        icon = 'fas fa-wine-bottle',
        displayName = 'Alcohol',
        treatmentCost = 4000,
        treatmentDuration = 12, -- minutes
        colors = {
            icon = {from = '#f093fb', to = '#f5576c'},
            progress = {from = '#f093fb', to = '#f5576c'}
        },
        items = {
            ['beer'] = 1,
            ['vodka'] = 10,
            ['whiskey'] = 2,
            ['tequila'] = 2,
            ['rum'] = 2,
            ['wine'] = 1,
            ['champagne'] = 1
        },
        levels = {
            ['Just Started'] = {
                threshold = 5,
                riskLevel = 'low',
                cravingMultiplier = 0.8, -- Lower multiplier = slower craving increase
                physiologicalEffects = {'Mild dehydration', 'Occasional dizziness'},
                cravings = {
                    every = 20, -- minutes
                    notify = {
                        messages = {
                            'You feel like you need a drink of alcohol',
                            'A cold beer sounds really good right now',
                            'Maybe just one drink to relax',
                            'You miss that warm feeling from alcohol',
                            'A glass of wine would be perfect',
                            'Just a quick drink to unwind',
                        },
                        title = 'Craving',
                        duration = 10000,
                        type = 'error',
                    },
                    whenNotSatisfied = { -- after ignoring the first craving notification
                        threshold = 80, -- if 80% or over on the craving meter, you are considered "not satisfied"
                        messages = {
                            'You could really use a drink of alcohol!',
                            'The urge for a drink is getting stronger',
                            'Your body is asking for alcohol',
                            'A shot would make everything better',
                            'You feel restless without a drink',
                            'The craving for booze is building',
                        },
                        title = 'Craving',
                        duration = 15000,
                        type = 'error',
                        every = 5, -- minutes
                        damage = 1, -- health damage
                    }
                }
            },
            ['Casual Drinker'] = {
                threshold = 15,
                riskLevel = 'low',
                cravingMultiplier = 1.0, -- Base multiplier
                physiologicalEffects = {'Tolerance building', 'Sleep disruption'},

                cravings = {
                    every = 13, -- minutes
                    notify = {
                        messages = {
                            'You fancy a drink of alcohol?',
                            'Happy hour sounds appealing',
                            'Your usual drink is calling to you',
                            'A cocktail would hit the spot',
                            'You could use some liquid courage',
                            'Time for a drink to take the edge off',
                        },
                        title = 'Craving',
                        duration = 10000,
                        type = 'error',
                    },
                    whenNotSatisfied = { -- after ignoring the first craving notification
                        threshold = 80, -- if 80% or over on the craving meter, you are considered "not satisfied"
                        messages = {
                            'You need a drink of alcohol!',
                            'The alcohol withdrawal is starting',
                            'Your hands are shaking for a drink',
                            'You feel anxious without booze',
                            'A drink would calm your nerves',
                            'The addiction is demanding satisfaction',
                        },
                        title = 'Craving',
                        duration = 15000,
                        type = 'error',
                        every = 4, -- minutes
                        damage = 2, -- health damage
                    }
                }
            },
            ['Drinker'] = {
                threshold = 25,
                riskLevel = 'medium',
                cravingMultiplier = 1.5, -- Higher multiplier = faster craving increase
                physiologicalEffects = {'Liver stress', 'Memory issues', 'Mood swings'},

                cravings = {
                    every = 10, -- minutes
                    notify = {
                        messages = {
                            'You need a drink of alcohol!',
                            'Alcohol withdrawal is kicking in',
                            'Your body demands booze',
                            'The drinking urge is strong',
                            'You feel incomplete without alcohol',
                            'A drink would fix everything',
                        },
                        title = 'Craving',
                        duration = 10000,
                        type = 'error',
                    },
                    whenNotSatisfied = { -- after ignoring the first craving notification
                        threshold = 75, -- if 75% or over on the craving meter, you are considered "not satisfied"
                        messages = {
                            'You need a drink of alcohol right now!!',
                            'Alcohol withdrawal is getting intense',
                            'Your hands are trembling for booze',
                            'The craving is becoming unbearable',
                            'You feel sick without alcohol',
                            'A drink is all you can think about',
                        },
                        title = 'Craving',
                        duration = 15000,
                        type = 'error',
                        every = 3, -- minutes
                        damage = 3, -- health damage
                        stress = 5, -- added stress
                    }
                }
            },
            ['Alcoholic'] = {
                threshold = 35,
                riskLevel = 'high',
                cravingMultiplier = 2.5, -- Much higher multiplier for severe addiction
                physiologicalEffects = {'Liver damage risk', 'Cognitive impairment'},

                cravings = {
                    every = 8, -- minutes
                    notify = {
                        messages = {
                            'You need a drink of alcohol!',
                            'Heavy drinking withdrawal is setting in',
                            'Your liver aches for alcohol',
                            'The alcohol addiction is controlling you',
                            'You can\'t function without booze',
                            'Drinking urges are overwhelming',
                        },
                        title = 'Craving',
                        duration = 10000,
                        type = 'error',
                    },
                    visualEffects = {
                        blemishes = {
                            type = 7,   -- Redness/rosacea
                            severity = 0.4,
                        },
                    },
                    whenNotSatisfied = { -- after ignoring the first craving notification
                        threshold = 50, -- if 50% or over on the craving meter, you are considered "not satisfied" 
                        messages = {
                            'You need a drink of alcohol right now!!',
                            'Severe alcohol withdrawal is torturing you',
                            'Your entire body craves booze',
                            'You feel like dying without alcohol',
                            'The addiction is consuming your thoughts',
                            'You\'d do anything for a drink',
                        },
                        title = 'Craving',
                        duration = 15000,
                        type = 'error',
                        every = 2, -- minutes
                        damage = 4, -- health damage
                        stress = 7, -- added stress
                    }
                }
            },
            ['Chronic Alcoholic'] = {
                threshold = 50,
                riskLevel = 'critical',
                cravingMultiplier = 3.5, -- Highest multiplier for most severe addiction (alcohol is very addictive)
                physiologicalEffects = {'Severe organ damage', 'Dangerous withdrawal', 'Life-threatening complications'},

                cravings = {
                    every = 15, -- minutes
                    notify = {
                        messages = {
                            'You need a drink of alcohol to feed your addiction!',
                            'The alcohol demon demands satisfaction',
                            'Your addiction owns your soul now',
                            'Booze is your master',
                            'You exist only to drink',
                            'Alcohol is your god now',
                        },
                        title = 'Craving',
                        duration = 10000,
                        type = 'error',
                    },
                    anim = {
                        dict = 'timetable@gardener@smoking_joint',
                        anim = 'idle_cough',
                        flags = 48,
                    },
                    visualEffects = {
                        blemishes = {
                            type = 7,   -- Severe facial redness
                            severity = 1.0,
                        },
                        aging = {
                            type = 11,   -- Severe bloating/liver damage appearance
                            severity = 0.5,
                        },
                    },
                    whenNotSatisfied = { -- after ignoring the first craving notification
                        threshold = 40, -- if 40% or over on the craving meter, you are considered "not satisfied"
                        messages = {
                            'You could KILL for a drink of alcohol right now!!',
                            'MURDER feels justified for booze',
                            'You would commit crimes for alcohol',
                            'Violence seems reasonable for a drink',
                            'Death before going without alcohol',
                            'You\'d sell your soul for one sip',
                        },
                        title = 'Craving',
                        duration = 15000,
                        type = 'error',
                        every = 5, -- minutes
                        damage = 5, -- health damage
                        stress = 10, -- added stress
                        anim = {}, -- no animation triggered, just notification
                        code = function()
                            -- Execute custom client code here
                            print('You could KILL for a drink of alcohol right now!!')
                        end
                    }
                }
            },
        }
    },

    ['meth'] = {
        name = 'Methamphetamine',
        icon = 'fas fa-flask',
        displayName = 'Methamphetamine',
        treatmentCost = 15000,
        treatmentDuration = 25, -- minutes
        colors = {
            icon = {from = '#4facfe', to = '#00f2fe'},
            progress = {from = '#4facfe', to = '#00f2fe'}
        },
        items = {
            ['meth'] = 1, -- item / amount added to addiction
            ['meth_baggy'] = 1,
            ['meth_bag'] = 1,
            ['meth_pooch'] = 1,
        },
        levels = {
            ['Just Started'] = {
                threshold = 5,
                riskLevel = 'low',
                cravingMultiplier = 1.0, -- Base multiplier (meth is immediately more addictive)
                physiologicalEffects = {'Increased alertness', 'Appetite suppression'},
                cravings = {
                    every = 30, -- minutes
                    notify = {
                        messages = {
                            'You feel like you need some meth',
                            'That crystal clarity was amazing',
                            'You miss that intense energy boost',
                            'Maybe just a small hit wouldn\'t hurt',
                            'You remember feeling so focused on meth',
                            'That euphoric rush was incredible',
                        },
                        title = 'Craving',
                        duration = 10000,
                        type = 'error',
                    },
                    whenNotSatisfied = { -- after ignoring the first craving notification
                        threshold = 80, -- if 80% or over on the craving meter, you are considered "not satisfied"
                        messages = {
                            'You could really use some meth!',
                            'The crystal craving is getting stronger',
                            'Your energy feels so low without meth',
                            'You need that chemical boost',
                            'A hit would make everything better',
                            'The urge for crystal is building',
                        },
                        title = 'Craving',
                        duration = 15000,
                        type = 'error',
                        every = 5, -- minutes
                        damage = 1, -- health damage
                    }
                }
            },
            ['Casual Junkie'] = {
                threshold = 15,
                riskLevel = 'medium',
                cravingMultiplier = 1.8, -- Higher than normal due to meth's addictive nature
                physiologicalEffects = {'Sleep disruption', 'Anxiety spikes'},
                cravings = {
                    every = 13, -- minutes
                    notify = {
                        messages = {
                            'You fancy some meth?',
                            'Crystal meth sounds really good right now',
                            'You could use that stimulant high',
                            'A hit would give you that edge',
                            'You miss that crystal energy',
                            'Time for some glass to wake up',
                        },
                        title = 'Craving',
                        duration = 10000,
                        type = 'error',
                    },
                    whenNotSatisfied = { -- after ignoring the first craving notification
                        threshold = 75, -- if 75% or over on the craving meter, you are considered "not satisfied"
                        messages = {
                            'You need some meth!',
                            'Crystal withdrawal is starting',
                            'Your body is crashing without meth',
                            'You feel sluggish without stimulants',
                            'A hit would fix everything',
                            'The addiction is demanding satisfaction',
                        },
                        title = 'Craving',
                        duration = 15000,
                        type = 'error',
                        every = 4, -- minutes
                        damage = 2, -- health damage
                        anim = {}, -- no animation triggered, just notification
                    }
                }
            },
            ['Junkie'] = {
                threshold = 25,
                riskLevel = 'medium',
                cravingMultiplier = 2.5, -- Much higher multiplier
                physiologicalEffects = {'Paranoia', 'Dental problems', 'Weight loss'},
                cravings = {
                    every = 10, -- minutes
                    notify = {
                        messages = {
                            'You need some meth!',
                            'Crystal meth withdrawal is kicking in',
                            'Your brain demands stimulants',
                            'The meth urge is strong',
                            'You feel dead without crystal',
                            'Glass would bring you back to life',
                        },
                        title = 'Craving',
                        duration = 10000,
                        type = 'error',
                    },
                    anim = {
                        dict = 'switch@trevor@trev_smoking_meth',
                        anim = 'trev_smoking_meth_loop',
                        flags = 48,
                    },
                    visualEffects = {
                        blemishes = {
                            type = 15,  -- index of the blemish type
                            severity = 0.3, -- between 0.1 and 1.0 (opacity)
                        },
                        aging = {
                            type = 13,   -- Addict Face
                            severity = 0.6,
                        },
                    },
                    whenNotSatisfied = { -- after ignoring the first craving notification
                        threshold = 60, -- if 60% or over on the craving meter, you are considered "not satisfied"
                        messages = {
                            'You need some meth right now!!',
                            'Crystal withdrawal is getting intense',
                            'Your brain is screaming for stimulants',
                            'The craving is becoming unbearable',
                            'You feel like dying without meth',
                            'Glass is all you can think about',
                        },
                        title = 'Craving',
                        duration = 15000,
                        type = 'error',
                        every = 3, -- minutes
                        damage = 3, -- health damage
                        stress = 5, -- added stress
                        anim = {
                            dict = "amb@world_human_bum_standing@twitchy@idle_a",
                            anim = "idle_a",
                            flags = 48,
                        },
                    }
                }
            },
            ['Meth Addict'] = {
                threshold = 35,
                riskLevel = 'high',
                cravingMultiplier = 4.0, -- Very high multiplier for severe meth addiction
                physiologicalEffects = {'Severe psychological issues', 'Physical deterioration'},
                cravings = {
                    every = 8, -- minutes
                    notify = {
                        messages = {
                            'You need meth!',
                            'Heavy crystal withdrawal is setting in',
                            'Your brain aches for stimulants',
                            'The meth addiction is controlling you',
                            'You can\'t function without crystal',
                            'Glass urges are overwhelming',
                        },
                        title = 'Craving',
                        duration = 10000,
                        type = 'error',
                        anim = {}, -- no animation triggered, just notification
                    },
                    visualEffects = {
                        blemishes = {
                            type = 15,  -- Severe acne/sores
                            severity = 0.6,
                        },
                        aging = {
                            type = 13,   -- Addict Face
                            severity = 0.8,
                        },
                    },
                    whenNotSatisfied = { -- after ignoring the first craving notification
                        threshold = 50, -- if 50% or over on the craving meter, you are considered "not satisfied"
                        messages = {
                            'You need meth right now!!',
                            'Severe crystal withdrawal is torturing you',
                            'Your entire brain craves stimulants',
                            'You feel like dying without meth',
                            'The addiction is consuming your thoughts',
                            'You\'d do anything for glass',
                        },
                        title = 'Craving',
                        duration = 15000,
                        type = 'error',
                        every = 2, -- minutes
                        damage = 4, -- health damage
                        stress = 7, -- added stress
                        anim = {
                            dict = "amb@world_human_bum_standing@twitchy@idle_a",
                            anim = "idle_a",
                            flags = 48,
                        },
                    }
                }
            },
            ['Tweaker'] = {
                threshold = 50,
                riskLevel = 'critical',
                cravingMultiplier = 6.0, -- Extreme multiplier for tweaker level addiction
                physiologicalEffects = {'Psychosis risk', 'Extreme paranoia', 'Life-threatening behavior'},
                cravings = {
                    every = 1, -- minutes
                    notify = {
                        messages = {
                            'You are thinking about meth...',
                            'Crystal thoughts consume your mind',
                            'Meth is all you can think about',
                            'Glass visions haunt your brain',
                            'The crystal demon owns your soul',
                            'Meth is your only reality now',
                        },
                        title = 'Intrusive Thoughts',
                        duration = 10000,
                        type = 'error',
                        anim = {
                            dict = "amb@world_human_bum_standing@twitchy@idle_a",
                            anim = "idle_a",
                            flags = 48,
                        },
                    },
                    visualEffects = {
                        blemishes = {
                            type = 15,  -- Severe acne/sores
                            severity = 1.0, -- Maximum severity
                        },
                        aging = {
                            type = 13,   -- Addict Face
                            severity = 1.0,
                        },
                    },
                    whenNotSatisfied = { -- after ignoring the first craving notification
                        threshold = 40, -- if 50% or over on the craving meter, you are considered "not satisfied"
                        messages = {
                            'You could KILL for meth right now!!',
                            'MURDER feels justified for crystal',
                            'You would commit crimes for meth',
                            'Violence seems reasonable for glass',
                            'Death before going without crystal',
                            'You\'d sell your soul for one hit',
                        },
                        title = 'Craving',
                        duration = 15000,
                        type = 'error',
                        every = 1, -- minutes
                        damage = 50, -- health damage
                        stress = 10, -- added stress
                        code = function()
                            -- Execute custom client code here
                            print('You could KILL for meth right now!!')
                        end,
                        anim = {
                            dict = "anim@mp_yacht@shower@male@",
                            anim = "male_shower_idle_c",
                            flags = 48,
                        },
                        timeCycle = {          -- NEW - TIMECYCLE EFFECTS!!
                            effect = 'damage', -- name of the TimeCycle Effect
                            strength = 0.5, -- strength of the effect (0.0 - 1.0)
                            time = 5, -- seconds it will play for
                        },
                    }
                }
            },
        }
    },

    ['cocaine'] = {
        name = 'Cocaine',
        icon = 'fas fa-wind',
        displayName = 'Cocaine',
        treatmentCost = 12000,
        treatmentDuration = 20, -- minutes
        colors = {
            icon = {from = '#ff3366', to = '#ff6b9d'},
            progress = {from = '#ff3366', to = '#ff6b9d'}
        },
        items = {
            ['cocaine'] = 1,
            ['cocaine_baggy'] = 1,
            ['cocaine_bag'] = 1,
            ['cocaine_pooch'] = 1,
            ['coke'] = 1,
            ['coke_baggy'] = 1,
            ['coke_bag'] = 1,
            ['coke_pooch'] = 1,
            ['crack'] = 3,
            ['crack_baggy'] = 3,
            ['crack_bag'] = 3,
            ['crack_pooch'] = 3,

        },
        levels = {
            ['Just Started'] = {
                threshold = 5,
                riskLevel = 'low',
                cravingMultiplier = 1.2, -- Higher than normal starting multiplier (cocaine is very addictive)
                physiologicalEffects = {'Euphoria', 'Increased energy'},
                cravings = {
                    every = 15,
                    notify = {
                        messages = {
                            'You could use a hit...',
                            'That white powder was incredible',
                            'You miss that instant confidence boost',
                            'Maybe just a small line wouldn\'t hurt',
                            'You remember feeling so powerful on coke',
                            'That euphoric rush was amazing',
                        },
                        title = 'Craving',
                        duration = 10000,
                        type = 'error',
                    },
                    whenNotSatisfied = {
                        threshold = 70,
                        messages = {
                            'The craving is getting stronger',
                            'The cocaine urge is building',
                            'Your energy feels so low without coke',
                            'You need that chemical confidence',
                            'A line would make everything better',
                            'The white powder is calling to you',
                        },
                        title = 'Craving',
                        duration = 15000,
                        type = 'error',
                        every = 5,
                        damage = 2,
                        stress = 3
                    }
                }
            },
            ['Regular User'] = {
                threshold = 15,
                riskLevel = 'medium',
                cravingMultiplier = 2.0, -- Higher multiplier = faster craving increase
                physiologicalEffects = {'Anxiety', 'Sleep problems'},
                cravings = {
                    every = 10,
                    notify = {
                        messages = {
                            'You need a fix soon...',
                            'Cocaine sounds really good right now',
                            'You could use that stimulant high',
                            'A line would give you that edge',
                            'You miss that coke energy',
                            'Time for some white powder to wake up',
                        },
                        title = 'Craving',
                        duration = 10000,
                        type = 'error',
                    },
                    anim = {
                        dict = 'switch@trevor@trev_smoking_meth',
                        anim = 'trev_smoking_meth_loop',
                        flags = 48,
                    },
                    whenNotSatisfied = {
                        threshold = 60,
                        messages = {
                            'Your body is craving cocaine',
                            'Coke withdrawal is starting',
                            'Your body is crashing without stimulants',
                            'You feel sluggish without cocaine',
                            'A line would fix everything',
                            'The addiction is demanding satisfaction',
                        },
                        title = 'Intense Craving',
                        duration = 15000,
                        type = 'error',
                        every = 4,
                        damage = 3,
                        stress = 5,
                        anim = {
                            dict = "amb@world_human_bum_standing@twitchy@idle_a",
                            anim = "idle_a",
                            flags = 48,
                        },
                    }
                }
            },
            ['Heavy User'] = {
                threshold = 25,
                riskLevel = 'high',
                cravingMultiplier = 3.0, -- Much higher multiplier for heavy use
                physiologicalEffects = {'Heart issues', 'Paranoia'},
                cravings = {
                    every = 8,
                    notify = {
                        messages = {
                            'You desperately need cocaine',
                            'Coke withdrawal is kicking in',
                            'Your brain demands stimulants',
                            'The cocaine urge is strong',
                            'You feel dead without white powder',
                            'A line would bring you back to life',
                        },
                        title = 'Strong Craving',
                        duration = 10000,
                        type = 'error',
                    },
                    anim = {
                        dict = 'switch@trevor@trev_smoking_meth',
                        anim = 'trev_smoking_meth_loop',
                        flags = 48,
                    },
                    visualEffects = {
                        blemishes = {
                            type = 8,   -- Nose damage/irritation
                            severity = 0.4,
                        },
                        aging = {
                            type = 2,   -- Stress lines
                            severity = 0.3,
                        }
                    },
                    whenNotSatisfied = {
                        threshold = 50,
                        messages = {
                            'Your entire body is screaming for cocaine',
                            'Severe coke withdrawal is torturing you',
                            'Your entire brain craves stimulants',
                            'You feel like dying without cocaine',
                            'The addiction is consuming your thoughts',
                            'You\'d do anything for white powder',
                        },
                        title = 'Severe Craving',
                        duration = 15000,
                        type = 'error',
                        every = 3,
                        damage = 4,
                        stress = 7,
                        anim = {
                            dict = "amb@world_human_bum_standing@twitchy@idle_a",
                            anim = "idle_a",
                            flags = 48,
                        },
                    }
                }
            },
            ['Cocaine Addict'] = {
                threshold = 35,
                riskLevel = 'critical',
                cravingMultiplier = 4.5, -- Very high multiplier for severe addiction
                physiologicalEffects = {'Severe cardiovascular problems', 'Mental instability'},
                
                cravings = {
                    every = 5,
                    notify = {
                        messages = {
                            'You need cocaine NOW',
                            'Heavy coke withdrawal is setting in',
                            'Your brain aches for stimulants',
                            'The cocaine addiction is controlling you',
                            'You can\'t function without white powder',
                            'Coke urges are overwhelming',
                        },
                        title = 'Critical Craving',
                        duration = 10000,
                        type = 'error',
                        anim = {
                            dict = 'switch@trevor@trev_smoking_meth',
                            anim = 'trev_smoking_meth_loop',
                            flags = 48,
                        },
                    },
                    visualEffects = {
                        blemishes = {
                            type = 8,   -- Severe nose damage
                            severity = 0.7,
                        },
                        aging = {
                            type = 2,   -- Heavy stress lines
                            severity = 0.6,
                        },
                    },
                    whenNotSatisfied = {
                        threshold = 40,
                        messages = {
                            'Withdrawal is setting in hard',
                            'Critical cocaine withdrawal is torturing you',
                            'Your entire system craves stimulants',
                            'You feel like dying without coke',
                            'The addiction owns your soul',
                            'You\'d kill for white powder',
                        },
                        title = 'Withdrawal',
                        duration = 15000,
                        type = 'error',
                        every = 2,
                        damage = 5,
                        stress = 8,
                        anim = {
                            dict = "amb@world_human_bum_standing@twitchy@idle_a",
                            anim = "idle_a",
                            flags = 48, 
                        },
                    }
                }
            },
            ['Crack Fiend'] = {
                threshold = 50,
                riskLevel = 'critical',
                cravingMultiplier = 6.5, -- Extreme multiplier for crack addiction (highest)
                physiologicalEffects = {'Heart attack risk', 'Psychosis', 'Organ failure'},
                cravings = {
                    every = 15,
                    notify = {
                        messages = {
                            'Your life depends on cocaine',
                            'The coke demon demands satisfaction',
                            'Your addiction owns your soul now',
                            'White powder is your master',
                            'You exist only to snort lines',
                            'Cocaine is your god now',
                        },
                        title = 'Severe Withdrawal',
                        duration = 10000,
                        type = 'error',
                        anim = {
                            dict = 'switch@trevor@trev_smoking_meth',
                            anim = 'trev_smoking_meth_loop',
                            flags = 48, 
                        },
                    },
                    visualEffects = {
                        blemishes = {
                            type = 8,   -- Destroyed nasal area
                            severity = 1.0,
                        },
                        aging = {
                            type = 2,   -- Extreme premature aging
                            severity = 0.9,
                        },
                    },
                    whenNotSatisfied = {
                        threshold = 30,
                        messages = {
                            'You feel like you might die without cocaine',
                            'MURDER feels justified for coke',
                            'You would commit crimes for cocaine',
                            'Violence seems reasonable for white powder',
                            'Death before going without stimulants',
                            'You\'d sell your soul for one line',
                        },
                        title = 'Life-Threatening Withdrawal',
                        duration = 15000,
                        type = 'error',
                        every = 1,
                        damage = 6,
                        stress = 10,
                        code = function()
                            print('Cocaine withdrawal is killing you!')
                        end,
                        anim = {
                            dict = "amb@world_human_bum_standing@twitchy@idle_a",
                            anim = "idle_a",
                            flags = 48,
                        },
                        timeCycle = {          -- NEW - TIMECYCLE EFFECTS!!
                            effect = 'BlackOut', -- name of the TimeCycle Effect
                            strength = 1.0, -- strength of the effect (0.0 - 1.0)
                            time = 5, -- seconds it will play for
                        },
                    }
                }
            }
        }
    },

    ['weed'] = {
        name = 'Cannabis',
        icon = 'fas fa-cannabis',
        displayName = 'Marijuana',
        treatmentCost = 1500,
        treatmentDuration = 6, -- minutes
        colors = {
            icon = {from = '#32dd32', to = '#00b894'},
            progress = {from = '#32dd32', to = '#00b894'}
        },
        items = {
            ['joint'] = 1,
            ['weed_joint'] = 1,
            ['weed'] = 1,
            ['weed_baggy'] = 1,
            ['weed_bag'] = 1,
            ['weed_pooch'] = 1,
            ['hash'] = 1,
            ['hash_baggy'] = 1,
            ['hash_bag'] = 1,
            ['hash_pooch'] = 1,
        },
        levels = {
            ['Just Started'] = {
                threshold = 5,
                riskLevel = 'low',
                cravingMultiplier = 0.5, -- Lower multiplier (weed is less physically addictive)
                physiologicalEffects = {'Mild euphoria', 'Increased appetite', 'Clumsiness'},
                cravings = {
                    every = 30,
                    notify = {
                        messages = {
                            'You could go for a smoke',
                            'A joint sounds pretty relaxing',
                            'Maybe just a quick puff wouldn\'t hurt',
                            'You miss that mellow feeling',
                            'Some green would be nice right now',
                            'A little 420 break sounds good',
                        },
                        title = 'Mild Craving',
                        duration = 10000,
                        type = 'info',
                        anim = {}, -- no animation triggered, just notification
                    },
                    whenNotSatisfied = {
                        threshold = 90,
                        messages = {
                            'A joint would be nice right now',
                            'You\'re starting to feel a bit restless',
                            'Some weed would help you chill out',
                            'Your mind keeps wandering to smoking',
                            'A little green therapy sounds perfect',
                            'You could use that cannabis calm',
                        },
                        title = 'Craving',
                        duration = 15000,
                        type = 'info',
                        every = 10,
                        stress = 2,
                        anim = {}, -- no animation triggered, just notification
                    }
                }
            },
            ['Regular User'] = {
                threshold = 15,
                riskLevel = 'low',
                cravingMultiplier = 0.8, -- Still relatively low
                physiologicalEffects = {'Memory issues', 'Reduced motivation'},
                
                cravings = {
                    every = 25,
                    notify = {
                        messages = {
                            'Time for a 420 smoke break?',
                            'You could really use a joint right now',
                            'Some kush would hit the spot',
                            'Your stash is calling to you',
                            'A smoke session sounds perfect',
                            'Time to light up some green?',
                        },
                        title = 'Craving',
                        duration = 10000,
                        type = 'info',
                    },
                    anim = {}, -- no animation triggered, just notification
                    whenNotSatisfied = {
                        threshold = 80,
                        messages = {
                            'You really want to smoke a joint right now',
                            'The urge to smoke is getting stronger',
                            'You feel restless without weed',
                            'Cannabis would calm your nerves',
                            'A joint would make everything better',
                            'You need that green relaxation',
                        },
                        title = 'Strong Craving',
                        duration = 15000,
                        type = 'info',
                        every = 8,
                        stress = 3,
                        anim = {}, -- no animation triggered, just notification
                    }
                }
            },
            ['Heavy User'] = {
                threshold = 25,
                riskLevel = 'medium',
                cravingMultiplier = 1.2, -- Moderate multiplier
                physiologicalEffects = {'Dependency', 'Cognitive issues'},
                
                cravings = {
                    every = 20,
                    notify = {
                        messages = {
                            'You need to smoke a joint soon',
                            'Weed withdrawal is real',
                            'You need weeeeeeeeed!!',
                            'The smoking urge is getting strong',
                            'You feel the urge to light it up',
                            'It\'s 420 somewhere, right?',
                        },
                        title = 'Strong Craving',
                        duration = 10000,
                        type = 'error',
                    },
                    anim = {}, -- no animation triggered, just notification
                    whenNotSatisfied = {
                        threshold = 70,
                        messages = {
                            'Your mind keeps drifting to smoking',
                            'Who got that kush?',
                            'You can\'t stop thinking about weed',
                            'The craving is becoming unbearable',
                            'You feel anxious without smoke',
                            'A joint is all you can think about',
                        },
                        title = 'Intense Craving',
                        duration = 15000,
                        type = 'error',
                        every = 6,
                        stress = 4,
                        anim = {
                            dict = "timetable@gardener@smoking_joint",
                            anim = "idle_cough",
                            flags = 48, 
                        }
                    }
                }
            },
            ['Pothead'] = {
                threshold = 35,
                riskLevel = 'high',
                cravingMultiplier = 1.8, -- Higher but still reasonable for weed
                physiologicalEffects = {'Psychological addiction', 'Severe lethargy'},
                
                cravings = {
                    every = 15,
                    notify = {
                        messages = {
                            'You really need to smoke a joint right now',
                            'Heavy weed withdrawal is setting in',
                            'Your brain aches for cannabis',
                            'The marijuana addiction is controlling you',
                            'You can\'t function without green',
                            'Smoking urges are overwhelming',
                        },
                        title = 'Severe Craving',
                        duration = 10000,
                        type = 'error',
                        anim = {}, -- no animation triggered, just notification
                    },
                    whenNotSatisfied = {
                        threshold = 60,
                        messages = {
                            'Your anxiety is rising without weed',
                            'Weed withdrawal is REAL!',
                            'Your entire mind craves weed',
                            'You feel like dying without weed',
                            'The addiction is consuming your thoughts',
                            'You\'d do anything for some smoke',
                        },
                        title = 'Withdrawal',
                        duration = 15000,
                        type = 'error',
                        every = 4,
                        stress = 6,
                        anim = {
                            dict = "timetable@gardener@smoking_joint",
                            anim = "idle_cough",
                            flags = 48,
                        }
                    }
                }
            },
            ['Chronic Stoner'] = {
                threshold = 50,
                riskLevel = 'critical',
                cravingMultiplier = 2.5, -- Highest for weed but still lower than hard drugs
                physiologicalEffects = {'Memory loss', 'Anxiety when sober', 'Depression'},
                
                cravings = {
                    every = 15,
                    notify = {
                        messages = {
                            'You need to smoke a joint right now',
                            'The weed demon demands satisfaction',
                            'Your addiction owns your soul now',
                            'Cannabis is your master',
                            'You exist only to smoke green',
                            'Marijuana is your god now',
                        },
                        title = 'Severe Craving',
                        duration = 10000,
                        type = 'error',
                        anim = {}, -- no animation triggered, just notification
                    },
                    whenNotSatisfied = {
                        threshold = 40,
                        messages = {
                            'You feel like you might die without weed',
                            'MURDER feels justified for cannabis',
                            'You would commit crimes for marijuana',
                            'Violence seems reasonable for green',
                            'Death before going without weed',
                            'You\'d sell your soul for one joint',
                        },
                        title = 'Weed Withdrawal',
                        duration = 15000,
                        type = 'error',
                        every = 1,
                        damage = 50,
                        stress = 10,
                        code = function()
                            print('You feel like you might die without weed')
                        end,
                        anim = {
                            dict = "timetable@gardener@smoking_joint",
                            anim = "idle_cough",
                            flags = 48,
                        },
                        timeCycle = {          -- NEW - TIMECYCLE EFFECTS!!
                            effect = 'NG_filmic10', -- name of the TimeCycle Effect
                            strength = 1.0, -- strength of the effect (0.0 - 1.0)
                            time = 5, -- seconds it will play for
                        },
                    }
                }
            }
        }
    },

    ['gambling'] = {
        name = 'Gambling',
        icon = 'fas fa-dice',
        displayName = 'Gambling Addiction',
        treatmentCost = 8000,
        treatmentDuration = 18, -- minutes
        colors = {
            icon = {from = '#ffd700', to = '#ff8c00'},
            progress = {from = '#ffd700', to = '#ff8c00'}
        },
        -- No items array - this addiction is triggered only via exports
        levels = {
            ['Occasional Gambler'] = {
                threshold = 5,
                riskLevel = 'low',
                cravingMultiplier = 0.9, -- Slightly higher than normal starting point
                physiologicalEffects = {'Mild excitement when gambling', 'Occasional thoughts about winning'},
                cravings = {
                    every = 25, -- minutes
                    notify = {
                        messages = {
                            'You feel like placing a small bet',
                            'A quick game sounds fun right now',
                            'Maybe just a small wager wouldn\'t hurt',
                            'You miss that thrill of winning',
                            'Some action would be exciting',
                            'A little gambling break sounds good',
                        },
                        title = 'Gambling Urge',
                        duration = 10000,
                        type = 'info',
                    },
                    anim = {}, -- no animation triggered, just notification
                    whenNotSatisfied = {
                        threshold = 85,
                        messages = {
                            'Maybe just one quick game...',
                            'The urge to bet is getting stronger',
                            'You feel restless without gambling',
                            'A small wager would be harmless',
                            'The casino is calling to you',
                            'You need that gambling excitement',
                        },
                        title = 'Gambling Craving',
                        duration = 12000,
                        type = 'info',
                        every = 8,
                        stress = 2,
                        anim = {}, -- no animation triggered, just notification
                    }
                }
            },
            ['Regular Gambler'] = {
                threshold = 15,
                riskLevel = 'low',
                cravingMultiplier = 1.3, -- Higher than most substances at this level
                physiologicalEffects = {'Increased anxiety', 'Difficulty concentrating on other activities'},
                cravings = {
                    every = 18,
                    notify = {
                        messages = {
                            'You want to place a bet',
                            'Gambling sounds really good right now',
                            'You could use that adrenaline rush',
                            'A bet would give you that thrill',
                            'You miss that casino energy',
                            'Time for some action at the tables',
                        },
                        title = 'Gambling Urge',
                        duration = 10000,
                        type = 'warning',
                        anim = {}, -- no animation triggered, just notification
                    },
                    whenNotSatisfied = {
                        threshold = 75,
                        messages = {
                            'Your hands are getting restless without gambling',
                            'Gambling withdrawal is starting',
                            'Your body craves that betting rush',
                            'You feel incomplete without wagering',
                            'A bet would fix everything',
                            'The addiction is demanding satisfaction',
                        },
                        title = 'Strong Urge',
                        duration = 12000,
                        type = 'warning',
                        every = 6,
                        stress = 4,
                        anim = {}, -- no animation triggered, just notification
                    }
                }
            },
            ['Problem Gambler'] = {
                threshold = 25,
                riskLevel = 'medium',
                cravingMultiplier = 2.0, -- High multiplier for behavioral addiction
                physiologicalEffects = {'Financial stress', 'Mood swings', 'Lying about gambling'},
                cravings = {
                    every = 12,
                    notify = {
                        messages = {
                            'You need to gamble to feel normal',
                            'Gambling withdrawal is kicking in',
                            'Your brain demands that betting high',
                            'The gambling urge is strong',
                            'You feel dead without wagering',
                            'A bet would bring you back to life',
                        },
                        title = 'Gambling Craving',
                        duration = 10000,
                        type = 'error',
                    },
                    anim = {}, -- no animation triggered, just notification
                    whenNotSatisfied = {
                        threshold = 65,
                        messages = {
                            'Your mind is racing with gambling thoughts',
                            'Severe gambling withdrawal is torturing you',
                            'Your entire brain craves betting',
                            'You feel like dying without gambling',
                            'The addiction is consuming your thoughts',
                            'You\'d do anything to place a bet',
                        },
                        title = 'Intense Craving',
                        duration = 15000,
                        type = 'error',
                        every = 4,
                        stress = 6,
                        anim = {}, -- no animation triggered, just notification
                    }
                }
            },
            ['Compulsive Gambler'] = {
                threshold = 35,
                riskLevel = 'high',
                cravingMultiplier = 3.2, -- Very high for severe addiction
                physiologicalEffects = {'Severe financial problems', 'Relationship damage', 'Depression'},
                cravings = {
                    every = 8,
                    notify = {
                        messages = {
                            'You NEED to gamble right now',
                            'Heavy gambling withdrawal is setting in',
                            'Your brain aches for betting action',
                            'The gambling addiction is controlling you',
                            'You can\'t function without wagering',
                            'Betting urges are overwhelming',
                        },
                        title = 'Gambling Desperation',
                        duration = 12000,
                        type = 'error',
                        anim = {}, -- no animation triggered, just notification
                    },
                    whenNotSatisfied = {
                        threshold = 50,
                        messages = {
                            'You would do anything to get money to gamble',
                            'Critical gambling withdrawal is torturing you',
                            'Your entire system craves betting',
                            'You feel like dying without gambling',
                            'The addiction owns your soul',
                            'You\'d steal for gambling money',
                        },
                        title = 'Desperate Craving',
                        duration = 15000,
                        type = 'error',
                        every = 3,
                        stress = 8,
                        damage = 2, -- Stress-related health issues?
                        anim = {
                            dict = 'amb@world_human_bum_standing@twitchy@idle_a',
                            anim = 'idle_c',
                            flags = 48,
                        },
                    }
                }
            },
            ['Pathological Gambler'] = {
                threshold = 50,
                riskLevel = 'critical',
                cravingMultiplier = 4.5, -- Extreme multiplier for pathological gambling
                physiologicalEffects = {'Complete financial ruin', 'Suicidal thoughts', 'Complete life destruction'},
                cravings = {
                    every = 5,
                    notify = {
                        messages = {
                            'Gambling is the only thing that matters',
                            'The gambling demon demands satisfaction',
                            'Your addiction owns your soul now',
                            'Betting is your master',
                            'You exist only to gamble',
                            'Gambling is your god now',
                        },
                        title = 'Pathological Craving',
                        duration = 15000,
                        type = 'error',
                        anim = {}, -- no animation triggered, just notification
                    },
                    whenNotSatisfied = {
                        threshold = 35,
                        messages = {
                            'You would steal, lie, or hurt people to get gambling money',
                            'MURDER feels justified for gambling money',
                            'You would commit crimes for betting cash',
                            'Violence seems reasonable for gambling funds',
                            'Death before going without gambling',
                            'You\'d sell your soul for one bet',
                        },
                        title = 'Dangerous Desperation',
                        duration = 20000,
                        type = 'error',
                        every = 2,
                        stress = 12,
                        damage = 5, -- Severe stress-related health damage
                        code = function()
                            -- Execute custom client code here
                            print('Pathological gambling is destroying your life!')
                        end,
                        anim = {
                            dict = 'amb@world_human_bum_standing@twitchy@idle_a',
                            anim = 'idle_c',
                            flags = 48, 
                        },
                    }
                }
            },
        }
    },

    ['crime'] = {
        name = 'Crime',
        icon = 'fas fa-mask',
        displayName = 'Criminal Behavior',
        treatmentCost = 10000,
        treatmentDuration = 22, -- minutes
        colors = {
            icon = {from = '#8b0000', to = '#ff4500'},
            progress = {from = '#8b0000', to = '#ff4500'}
        },
        -- No items array - this addiction is triggered only via exports from crime scripts
        levels = {
            ['First Timer'] = {
                threshold = 5,
                riskLevel = 'low',
                cravingMultiplier = 1.1, -- Slightly higher than normal (crime can be immediately addictive)
                physiologicalEffects = {'Adrenaline rush', 'Heightened awareness', 'Mild paranoia'},
                cravings = {
                    every = 30, -- minutes
                    notify = {
                        messages = {
                            'You feel like pulling off something small',
                            'A quick heist sounds exciting',
                            'Maybe just a small crime wouldn\'t hurt',
                            'You miss that criminal thrill',
                            'Some illegal action would be fun',
                            'A little criminal break sounds good',
                        },
                        title = 'Criminal Urge',
                        duration = 10000,
                        type = 'warning',
                        anim = {}, -- no animation triggered, just notification
                    },
                    whenNotSatisfied = {
                        threshold = 80,
                        messages = {
                            'Maybe just one quick job...',
                            'The urge to break the law is growing',
                            'You feel restless without criminal activity',
                            'A small heist would be harmless',
                            'The streets are calling to you',
                            'You need that criminal excitement',
                        },
                        title = 'Criminal Craving',
                        duration = 12000,
                        type = 'warning',
                        every = 10,
                        stress = 3,
                        anim = {}, -- no animation triggered, just notification
                    }
                }
            },
            ['Repeat Offender'] = {
                threshold = 15,
                riskLevel = 'low',
                cravingMultiplier = 1.6, -- Higher progression due to psychological nature
                physiologicalEffects = {'Increased risk tolerance', 'Social disconnection', 'Authority defiance'},
                cravings = {
                    every = 20,
                    notify = {
                        messages = {
                            'You want to commit a crime',
                            'Criminal activity sounds really good right now',
                            'You could use that illegal adrenaline rush',
                            'A heist would give you that thrill',
                            'You miss that criminal energy',
                            'Time for some action on the streets',
                        },
                        title = 'Criminal Urge',
                        duration = 10000,
                        type = 'error',
                        anim = {}, -- no animation triggered, just notification
                    },
                    whenNotSatisfied = {
                        threshold = 70,
                        messages = {
                            'Your hands are itching for some action',
                            'Criminal withdrawal is starting',
                            'Your body craves that illegal rush',
                            'You feel incomplete without crime',
                            'A heist would fix everything',
                            'The addiction is demanding satisfaction',
                        },
                        title = 'Strong Urge',
                        duration = 12000,
                        type = 'error',
                        every = 7,
                        stress = 5,
                        anim = {}, -- no animation triggered, just notification
                    }
                }
            },
            ['Habitual Criminal'] = {
                threshold = 25,
                riskLevel = 'medium',
                cravingMultiplier = 2.2, -- High multiplier for behavioral addiction
                physiologicalEffects = {'Chronic paranoia', 'Sleep disturbances', 'Relationship breakdown'},
                cravings = {
                    every = 15,
                    notify = {
                        messages = {
                            'You need to commit a crime to feel alive',
                            'Criminal withdrawal is kicking in',
                            'Your brain demands that illegal high',
                            'The criminal urge is strong',
                            'You feel dead without breaking the law',
                            'A heist would bring you back to life',
                        },
                        title = 'Criminal Craving',
                        duration = 10000,
                        type = 'error',
                        anim = {}, -- no animation triggered, just notification
                    },
                    whenNotSatisfied = {
                        threshold = 60,
                        messages = {
                            'Crime is the only thing that makes sense anymore',
                            'Severe criminal withdrawal is torturing you',
                            'Your entire brain craves illegal activity',
                            'You feel like dying without crime',
                            'The addiction is consuming your thoughts',
                            'You\'d do anything to pull off a heist',
                        },
                        title = 'Intense Craving',
                        duration = 15000,
                        type = 'error',
                        every = 5,
                        stress = 7,
                        damage = 1, -- Stress-related health issues
                        anim = {}, -- no animation triggered, just notification
                    }
                }
            },
            ['Career Criminal'] = {
                threshold = 35,
                riskLevel = 'high',
                cravingMultiplier = 3.5, -- Very high for severe criminal addiction
                physiologicalEffects = {'Antisocial personality traits', 'Extreme paranoia', 'Violence tendency'},
                cravings = {
                    every = 10,
                    notify = {
                        messages = {
                            'You NEED to commit a crime right now',
                            'Heavy criminal withdrawal is setting in',
                            'Your brain aches for illegal action',
                            'The criminal addiction is controlling you',
                            'You can\'t function without breaking laws',
                            'Criminal urges are overwhelming',
                        },
                        title = 'Criminal Desperation',
                        duration = 12000,
                        type = 'error',
                        anim = {}, -- no animation triggered, just notification
                    },
                    whenNotSatisfied = {
                        threshold = 45,
                        messages = {
                            'Violence is becoming the only solution to everything',
                            'Critical criminal withdrawal is torturing you',
                            'Your entire system craves illegal activity',
                            'You feel like dying without crime',
                            'The addiction owns your soul',
                            'You\'d kill for one more heist',
                        },
                        title = 'Dangerous Craving',
                        duration = 15000,
                        type = 'error',
                        every = 3,
                        stress = 10,
                        damage = 3, -- Significant stress damage
                        anim = {
                            dict = 'amb@world_human_bum_standing@twitchy@idle_a',
                            anim = 'idle_c',
                            flags = 48,
                        },
                    }
                }
            },
            ['Psychopathic Criminal'] = {
                threshold = 50,
                riskLevel = 'critical',
                cravingMultiplier = 5.0, -- Extreme multiplier for psychopathic criminal behavior
                physiologicalEffects = {'Complete lack of empathy', 'Extreme violence', 'Society destruction'},
                cravings = {
                    every = 8,
                    notify = {
                        messages = {
                            'Crime is your only reason for existing',
                            'The criminal demon demands satisfaction',
                            'Your addiction owns your soul now',
                            'Crime is your master',
                            'You exist only to break laws',
                            'Criminal activity is your everything',
                        },
                        title = 'Psychopathic Craving',
                        duration = 15000,
                        type = 'error',
                        anim = {
                            dict = 'amb@world_human_bum_standing@twitchy@idle_a',
                            anim = 'idle_a',
                            flags = 48,
                        },
                    },
                    whenNotSatisfied = {
                        threshold = 30,
                        messages = {
                            'You would kill anyone who gets in your way',
                            'MURDER feels justified for criminal satisfaction',
                            'You would commit genocide for crime',
                            'Violence is your only reality now',
                            'Death before going without criminal activity',
                            'Just one more heist...',
                        },
                        title = 'Homicidal Rage',
                        duration = 20000,
                        type = 'error',
                        every = 2,
                        stress = 15,
                        damage = 8, -- Severe stress and health damage
                        code = function()
                            -- Execute custom client code here
                            print('Psychopathic criminal behavior is destroying everything!')
                        end,
                        anim = {
                            dict = 'amb@world_human_bum_standing@twitchy@idle_a',
                            anim = 'idle_c',
                            flags = 48,
                        },
                    }
                }
            },
        }
    },

    -- Wasabi Ambulance Items  -    Download it here: https://wasabiscripts.com/package/5306547
    ['percocet'] = {
        name = 'Percocet',
        icon = 'fas fa-pills',
        displayName = 'Percocet (Acetaminophen)',
        treatmentCost = 11000,
        treatmentDuration = 20, -- minutes
        colors = {
            icon = {from = '#ff6b35', to = '#f7931e'},
            progress = {from = '#ff6b35', to = '#f7931e'}
        },
        items = {   -- wasabi ambulance items
            ['perc30'] = 3,
            ['perc10'] = 2,
            ['perc5'] = 1
        },
        levels = {
            ['Just Started'] = {
                threshold = 5,
                riskLevel = 'low',
                cravingMultiplier = 1.1,
                physiologicalEffects = {'Mild pain relief', 'Light drowsiness', 'Nausea'},
                cravings = {
                    every = 22,
                    notify = {
                        messages = {
                            'You remember the relief percocet provided',
                            'That warm, floating feeling was amazing',
                            'The pain relief was incredible',
                            'You miss that peaceful perc euphoria',
                            'Nothing has felt that good since those pills',
                            'Maybe just one more pill wouldn\'t hurt',
                        },
                        title = 'Mild Craving',
                        duration = 10000,
                        type = 'info',
                        anim = {}, -- no animation triggered, just notification
                    },
                    whenNotSatisfied = {
                        threshold = 85,
                        messages = {
                            'You feel slight discomfort returning - you need to take a pill',
                            'Something feels off in your body, better pop a percocet',
                            'You have a subtle ache that won\'t go away, better pop a percocet',
                            'Your mood feels a little low, you should pop a percocet',
                            'A small dose of perc would make you feel normal',
                        },
                        title = 'Craving',
                        duration = 15000,
                        type = 'info',
                        every = 9,
                        damage = 1,
                        anim = {}, -- no animation triggered, just notification
                    }
                }
            },
            ['Pain Management'] = {
                threshold = 15,
                riskLevel = 'low',
                cravingMultiplier = 1.4,
                physiologicalEffects = {'Tolerance building', 'Constipation', 'Mood changes'},
                cravings = {
                    every = 14,
                    notify = {
                        messages = {
                            'You need your pain medication',
                            'Your prescription is calling to you',
                            'The doctor said you needed these pills',
                            'Medical reasons justify taking percocet',
                            'Your body requires proper pain management',
                            'It\'s medicine, not addiction',
                        },
                        title = 'Medication Craving',
                        duration = 10000,
                        type = 'warning',
                        anim = {}, -- no animation triggered, just notification
                    },
                    whenNotSatisfied = {
                        threshold = 75,
                        messages = {
                            'Pain is returning without percocet',
                            'Your body aches without medication',
                            'Discomfort is creeping back in',
                            'You feel the need for pain relief',
                            'The prescription percocet worked so well before',
                            'Medical withdrawal feels uncomfortable',
                        },
                        title = 'Withdrawal Pain',
                        duration = 15000,
                        type = 'warning',
                        every = 6,
                        damage = 2,
                        stress = 3,
                        anim = {}, -- no animation triggered, just notification
                    }
                }
            },  
            ['Dependent User'] = {
                threshold = 25,
                riskLevel = 'medium',
                cravingMultiplier = 2.1,
                physiologicalEffects = {'Physical dependence', 'Respiratory depression', 'Liver stress'},
                
                cravings = {
                    every = 10,
                    notify = {
                        messages = {
                            'You desperately need percocet',
                            'The pills are the only thing that works',
                            'Your body demands opioid relief',
                            'Nothing else touches this kind of pain',
                            'You need that chemical comfort now',
                            'Percocet is your lifeline to feeling normal',
                        },
                        title = 'Opioid Craving',
                        duration = 10000,
                        type = 'error',
                        anim = {}, -- no animation triggered, just notification
                    },
                    whenNotSatisfied = {
                        threshold = 65,
                        messages = {
                            'Withdrawal symptoms are starting',
                            'Your body is rebelling without percocet',
                            'Cold sweats and nausea are setting in',
                            'The shakes are beginning',
                            'You feel sick without your pills',
                            'Opioid withdrawal is kicking in hard',
                        },
                        title = 'Opioid Withdrawal',
                        duration = 15000,
                        type = 'error',
                        every = 4,
                        damage = 4,
                        stress = 6,
                        anim = {
                            dict = 'amb@world_human_bum_standing@twitchy@idle_a',
                            anim = 'idle_c',
                            flags = 48,
                        },
                    }
                }
            },
            ['Pill Addict'] = {
                threshold = 35,
                riskLevel = 'high',
                cravingMultiplier = 3.2,
                physiologicalEffects = {'Severe addiction', 'Overdose risk', 'Organ damage'},
                
                cravings = {
                    every = 7,
                    notify = {
                        messages = {
                            'You need percocet to function',
                            'Every basic task requires opioid assistance',
                            'Life is unbearable without your pills',
                            'Percocet is your chemical crutch now',
                            'Normal existence demands these pills',
                            'You cannot be human without percocet',
                        },
                        title = 'Severe Craving',
                        duration = 12000,
                        type = 'error',
                    },
                    anim = {}, -- no animation triggered, just notification
                    visualEffects = {
                        blemishes = {
                            type = 5,   -- Pallor/sickly appearance
                            severity = 0.4,
                        },
                    },
                    whenNotSatisfied = {
                        threshold = 50,
                        messages = {
                            'Severe withdrawal is setting in',
                            'Your body is shutting down without percocet',
                            'Agonizing pain floods every nerve',
                            'You feel like you\'re dying inside',
                            'Opioid withdrawal is torture',
                            'Every second without pills is hell',
                        },
                        title = 'Severe Withdrawal',
                        duration = 15000,
                        type = 'error',
                        every = 2,
                        damage = 6,
                        stress = 8,
                        anim = {
                            dict = 'amb@world_human_bum_standing@twitchy@idle_a',
                            anim = 'idle_a',
                            flags = 48, 
                        },
                    }
                }
            },
            ['Percocet Addict'] = {
                threshold = 50,
                riskLevel = 'critical',
                cravingMultiplier = 4.5,
                physiologicalEffects = {'Life-threatening addiction', 'Respiratory failure risk', 'Complete dependency'},
                cravings = {
                    every = 4,
                    notify = {
                        messages = {
                            'You will die without percocet',
                            'Death is the only alternative to pills',
                            'Percocet is your lifeline to existence',
                            'Your organs are failing without opioids',
                            'Life and percocet are the same thing now',
                            'Without these pills, you are already dead',
                        },
                        title = 'Life-Threatening Withdrawal',
                        duration = 15000,
                        type = 'error',
                    },
                    anim = {}, -- no animation triggered, just notification
                    visualEffects = {
                        blemishes = {
                            type = 5,   -- Severe sickly appearance
                            severity = 0.8,
                        },
                        aging = {
                            type = 4,   -- Sunken features
                            severity = 0.6,
                        },
                    },
                    whenNotSatisfied = {
                        threshold = 35,
                        messages = {
                            'Percocet withdrawal could be fatal',
                            'Your heart might stop without pills',
                            'Fatal withdrawal symptoms are setting in',
                            'Death rattles through your bones',
                            'You are dying without percocet',
                            'This could be your final withdrawal',
                        },
                        title = 'Fatal Withdrawal',
                        duration = 20000,
                        type = 'error',
                        every = 1,
                        damage = 9,
                        stress = 12,
                        code = function()
                            print('Percocet withdrawal could be fatal!')
                        end,
                        anim = {
                            dict = 'amb@world_human_bum_standing@twitchy@idle_a',
                            anim = 'idle_c',
                            flags = 48,
                        },
                    }
                }
            },
        }
    },

    ['morphine'] = {
        name = 'Morphine',
        icon = 'fas fa-syringe',
        displayName = 'Morphine',
        treatmentCost = 14000,
        treatmentDuration = 25, -- minutes
        colors = {
            icon = {from = '#8b5cf6', to = '#6366f1'},
            progress = {from = '#8b5cf6', to = '#6366f1'}
        },
        items = {   -- wasabi ambulance items
            ['morphine30'] = 2,
            ['morphine15'] = 1
        },
        levels = {
            ['Just Started'] = {
                threshold = 5,
                riskLevel = 'low',
                cravingMultiplier = 1.3,
                physiologicalEffects = {'Euphoria', 'Pain relief', 'Drowsiness'},
                cravings = {
                    every = 20,
                    notify = {
                        messages = {
                            'You remember the peace morphine brought',
                            'That divine tranquility was incredible',
                            'The ultimate pain relief was amazing',
                            'You miss that heavenly euphoria',
                            'Nothing compares to morphine\'s embrace',
                            'Maybe just one more dose wouldn\'t hurt',
                        },
                        title = 'Mild Craving',
                        duration = 10000,
                        type = 'info',
                    },
                    anim = {}, -- no animation triggered, just notification
                    whenNotSatisfied = {
                        threshold = 80,
                        messages = {
                            'You feel restless without morphine',
                            'Something profound feels missing',
                            'You have a deep ache that won\'t go away',
                            'Your soul feels empty',
                            'Everything feels harsh without morphine',
                            'A small dose would restore your peace',
                        },
                        title = 'Craving',
                        duration = 15000,
                        type = 'info',
                        every = 8,
                        damage = 2
                    }
                }
            },
            ['Medical User'] = {
                threshold = 15,
                riskLevel = 'low',
                cravingMultiplier = 1.6,
                physiologicalEffects = {'Physical dependence', 'Tolerance', 'Respiratory depression'},
                cravings = {
                    every = 12,
                    notify = {
                        messages = {
                            'You need your morphine dose',
                            'Your medical prescription is calling',
                            'The doctor prescribed this for a reason',
                            'Medical morphine is necessary',
                            'Your body requires proper pain management',
                            'It\'s medical treatment, not addiction',
                        },
                        title = 'Medical Craving',
                        duration = 10000,
                        type = 'warning',
                    },
                    anim = {}, -- no animation triggered, just notification
                    whenNotSatisfied = {
                        threshold = 70,
                        messages = {
                            'Severe pain returning without morphine',
                            'Your body screams without medication',
                            'Agony is flooding back in',
                            'You need that divine pain relief',
                            'Medical morphine worked so perfectly',
                            'Withdrawal feels like torture',
                        },
                        title = 'Withdrawal Pain',
                        duration = 15000,
                        type = 'warning',
                        every = 5,
                        damage = 3,
                        stress = 4,
                        anim = {}, -- no animation triggered, just notification
                    }
                }
            },
            ['Morphine Dependent'] = {
                threshold = 25,
                riskLevel = 'medium',
                cravingMultiplier = 2.4,
                physiologicalEffects = {'Severe dependence', 'Injection site problems', 'Immune suppression'},
                cravings = {
                    every = 8,
                    notify = {
                        messages = {
                            'You desperately need morphine',
                            'The needle is the only salvation',
                            'Your veins demand opioid relief',
                            'Nothing else can touch this pain',
                            'You need that chemical heaven now',
                            'Morphine is your lifeline to peace',
                        },
                        title = 'Opioid Craving',
                        duration = 10000,
                        type = 'error',
                    },
                    anim = {}, -- no animation triggered, just notification
                    whenNotSatisfied = {
                        threshold = 60,
                        messages = {
                            'Morphine withdrawal is setting in',
                            'Your body is rebelling without morphine',
                            'Cold sweats and agony are starting',
                            'The shakes are beginning violently',
                            'You feel death without your medicine',
                            'Opioid withdrawal is pure hell',
                        },
                        title = 'Opioid Withdrawal',
                        duration = 15000,
                        type = 'error',
                        every = 3,
                        damage = 5,
                        stress = 7,
                        anim = {
                            dict = 'amb@world_human_bum_standing@twitchy@idle_a',
                            anim = 'idle_a',
                            flags = 48, 
                        },
                    }
                }
            },
            ['Morphine Addict'] = {
                threshold = 35,
                riskLevel = 'high',
                cravingMultiplier = 3.8,
                physiologicalEffects = {'Severe addiction', 'Collapsed veins', 'Organ failure risk'},
                cravings = {
                    every = 6,
                    notify = {
                        messages = {
                            'You need morphine to survive',
                            'Every breath requires opioid assistance',
                            'Life is impossible without morphine',
                            'The needle is your only salvation',
                            'Normal existence demands this medicine',
                            'You cannot live without morphine',
                        },
                        title = 'Desperate Craving',
                        duration = 12000,
                        type = 'error',
                    },
                    anim = {}, -- no animation triggered, just notification
                    visualEffects = {
                        blemishes = {
                            type = 5,   -- Severe pallor
                            severity = 0.6,
                        },
                        aging = {
                            type = 4,   -- Sunken appearance
                            severity = 0.4,
                        },
                    },
                    whenNotSatisfied = {
                        threshold = 45,
                        messages = {
                            'Severe morphine withdrawal',
                            'Your body is shutting down without morphine',
                            'Agonizing pain floods every nerve',
                            'You feel like you\'re dying inside',
                            'Opioid withdrawal is torture',
                            'Every second without morphine is hell',
                        },
                        title = 'Severe Withdrawal',
                        duration = 15000,
                        type = 'error',
                        every = 2,
                        damage = 7,
                        stress = 9,
                        anim = {}, -- no animation triggered, just notification
                    }
                }
            },
            ['Morphine Fiend'] = {
                threshold = 50,
                riskLevel = 'critical',
                cravingMultiplier = 5.2,
                physiologicalEffects = {'Life-threatening addiction', 'Multiple organ failure', 'Respiratory arrest risk'},
                cravings = {
                    every = 3,
                    notify = {
                        messages = {
                            'Morphine is your only reason to live',
                            'Death is the only alternative to morphine',
                            'The needle is your lifeline to existence',
                            'Your organs are failing without opioids',
                            'Life and morphine are the same thing now',
                            'Without morphine, you are already dead',
                        },
                        title = 'Fatal Withdrawal Risk',
                        duration = 15000,
                        type = 'error',
                    },
                    anim = {}, -- no animation triggered, just notification
                    visualEffects = {
                        blemishes = {
                            type = 5,   -- Extreme sickly appearance
                            severity = 1.0,
                        },
                        aging = {
                            type = 4,   -- Severe deterioration
                            severity = 0.9,
                        },
                    },
                    whenNotSatisfied = {
                        threshold = 25,
                        messages = {
                            'Morphine withdrawal could kill you',
                            'Your heart might stop without morphine',
                            'Fatal withdrawal symptoms are setting in',
                            'Death rattles through your bones',
                            'You are dying without morphine',
                            'This could be your final withdrawal',
                        },
                        title = 'Fatal Withdrawal',
                        duration = 20000,
                        type = 'error',
                        every = 1,
                        damage = 12,
                        stress = 15,
                        code = function()
                            print('Morphine withdrawal could be fatal!')
                        end,
                        anim = {
                            dict = 'amb@world_human_bum_standing@twitchy@idle_a',
                            anim = 'idle_c',
                            flags = 48,
                        },
                    }
                }
            },
        }
    },

    ['vicodin'] = {
        name = 'Vicodin',
        icon = 'fas fa-pills',
        displayName = 'Vicodin (Hydrocodone/Acetaminophen)',
        treatmentCost = 9500,
        treatmentDuration = 18, -- minutes
        colors = {
            icon = {from = '#10ac84', to = '#1dd1a1'},
            progress = {from = '#10ac84', to = '#1dd1a1'}
        },
        items = {   -- wasabi ambulance items
            ['vic10'] = 2,
            ['vic5'] = 1
        },
        levels = {
            ['Just Started'] = {
                threshold = 5,
                riskLevel = 'low',
                cravingMultiplier = 1.0,
                physiologicalEffects = {'Pain relief', 'Mild euphoria', 'Drowsiness'},
                cravings = {
                    every = 28,
                    notify = {
                        messages = {
                            'You think about taking vicodin again',
                            'That comfortable numbness was nice',
                            'The pain relief was so effective',
                            'You miss that gentle euphoria',
                            'Nothing has felt that soothing since',
                            'Maybe just one more wouldn\'t hurt',
                        },
                        title = 'Mild Craving',
                        duration = 10000,
                        type = 'info',
                    },
                    anim = {}, -- no animation triggered, just notification
                    whenNotSatisfied = {
                        threshold = 85,
                        messages = {
                            'You feel some discomfort',
                            'Something feels slightly off',
                            'You have a nagging ache',
                            'Your mood feels a bit low',
                            'Everything feels slightly harder',
                            'A small dose would help',
                        },
                        title = 'Craving',
                        duration = 15000,
                        type = 'info',
                        every = 10,
                        damage = 1,
                        anim = {}, -- no animation triggered, just notification
                    }
                }
            },
            ['Regular User'] = {
                threshold = 15,
                riskLevel = 'low',
                cravingMultiplier = 1.3,
                physiologicalEffects = {'Tolerance building', 'Constipation', 'Nausea'},
                cravings = {
                    every = 18,
                    notify = {
                        messages = {
                            'You need your vicodin prescription',
                            'Your medication is calling to you',
                            'The doctor prescribed this for good reason',
                            'Medical vicodin is necessary',
                            'Your body requires proper pain management',
                            'It\'s legitimate medicine, not addiction',
                        },
                        title = 'Medication Craving',
                        duration = 10000,
                        type = 'warning',
                    },
                    anim = {}, -- no animation triggered, just notification
                    whenNotSatisfied = {
                        threshold = 75,
                        messages = {
                            'Pain is coming back without vicodin',
                            'Your body aches without medication',
                            'Discomfort is creeping back',
                            'You need that pain relief',
                            'The prescription worked so well',
                            'Medical withdrawal feels uncomfortable',
                        },
                        title = 'Withdrawal Pain',
                        duration = 15000,
                        type = 'warning',
                        every = 7,
                        damage = 2,
                        stress = 3,
                        anim = {}, -- no animation triggered, just notification
                    }
                }
            },
            ['Vicodin Dependent'] = {
                threshold = 25,
                riskLevel = 'medium',
                cravingMultiplier = 1.9,
                physiologicalEffects = {'Physical dependence', 'Liver damage risk', 'Mood swings'},
                cravings = {
                    every = 11,
                    notify = {
                        messages = {
                            'You desperately need vicodin',
                            'The pills are your only relief',
                            'Your body demands opioid comfort',
                            'Nothing else touches this pain',
                            'You need that chemical peace now',
                            'Vicodin is your lifeline to normalcy',
                        },
                        title = 'Opioid Craving',
                        duration = 10000,
                        type = 'error',
                    },
                    anim = {
                        dict = "amb@world_human_stand_impatient@male@no_sign@base",
                        anim = "base",
                        flags = 48,
                    },
                    whenNotSatisfied = {
                        threshold = 65,
                        messages = {
                            'Withdrawal symptoms are starting',
                            'Your body is rebelling without vicodin',
                            'Cold sweats and nausea are beginning',
                            'The shakes are starting',
                            'You feel sick without your pills',
                            'Opioid withdrawal is kicking in',
                        },
                        title = 'Opioid Withdrawal',
                        duration = 15000,
                        type = 'error',
                        every = 4,
                        damage = 4,
                        stress = 5,
                        anim = {
                            dict = 'amb@world_human_bum_standing@twitchy@idle_a',
                            anim = 'idle_c',
                            flags = 48,
                        }
                    }
                }
            },
            ['Pill Popper'] = {
                threshold = 35,
                riskLevel = 'high',
                cravingMultiplier = 2.8,
                physiologicalEffects = {'Severe addiction', 'Respiratory depression', 'Overdose risk'},
                cravings = {
                    every = 8,
                    notify = {
                        messages = {
                            'You need vicodin to function normally',
                            'Every basic task requires pill assistance',
                            'Life is unbearable without vicodin',
                            'Pills are your chemical crutch now',
                            'Normal existence demands these pills',
                            'You cannot be human without vicodin',
                        },
                        title = 'Severe Craving',
                        duration = 12000,
                        type = 'error',
                    },
                    anim = {
                        dict = "amb@world_human_stand_impatient@male@no_sign@base",
                        anim = "base",
                        flags = 48, 
                    },
                    visualEffects = {
                        blemishes = {
                            type = 5,   -- Pallor/sickly appearance
                            severity = 0.5,
                        },
                    },
                    whenNotSatisfied = {
                        threshold = 50,
                        messages = {
                            'Severe withdrawal is setting in',
                            'Your body is shutting down without vicodin',
                            'Agonizing pain floods every nerve',
                            'You feel like you\'re dying inside',
                            'Opioid withdrawal is torture',
                            'Every second without pills is hell',
                        },
                        title = 'Severe Withdrawal',
                        duration = 15000,
                        type = 'error',
                        every = 3,
                        damage = 5,
                        stress = 7,
                        anim = {
                            dict = 'amb@world_human_bum_standing@twitchy@idle_a',
                            anim = 'idle_c',
                            flags = 48,
                        }
                    }
                }
            },
            ['Vicodin Addict'] = {
                threshold = 50,
                riskLevel = 'critical',
                cravingMultiplier = 4.0,
                physiologicalEffects = {'Life-threatening addiction', 'Liver failure risk', 'Complete dependency'},
                cravings = {
                    every = 5,
                    notify = {
                        messages = {
                            'You will die without vicodin',
                            'Death is the only alternative to pills',
                            'Vicodin is your lifeline to existence',
                            'Your organs are failing without opioids',
                            'Life and vicodin are the same thing now',
                            'Without these pills, you are already dead',
                        },
                        title = 'Life-Threatening Withdrawal',
                        duration = 15000,
                        type = 'error',
                    },
                    anim = {}, -- no animation triggered, just notification
                    visualEffects = {
                        blemishes = {
                            type = 5,   -- Severe sickly appearance
                            severity = 0.8,
                        },
                        aging = {
                            type = 4,   -- Sunken features
                            severity = 0.5,
                        },
                    },
                    whenNotSatisfied = {
                        threshold = 35,
                        messages = {
                            'Vicodin withdrawal could be fatal',
                            'Your heart might stop without pills',
                            'Fatal withdrawal symptoms are setting in',
                            'Death rattles through your bones',
                            'You are dying without vicodin',
                            'This could be your final withdrawal',
                        },
                        title = 'Fatal Withdrawal',
                        duration = 20000,
                        type = 'error',
                        every = 1,
                        damage = 8,
                        stress = 11,
                        code = function()
                            print('Vicodin withdrawal could be fatal!')
                        end,
                        anim = {
                            dict = 'amb@world_human_bum_standing@twitchy@idle_a',
                            anim = 'idle_c',
                            flags = 48,
                        }
                    }
                }
            },
        }
    },
}

Config.RehabZones = {
    [1]= {
        name = 'Parsons Rehabilitation Center', -- Native GTA Rehab Center, Move it elsewhere if you have a giant mansion here lol
        enterance = vector4(-1501.3473, 856.9818, 181.5947, 174.1103),
        height = 50.0,
        debug = false,
        points = {
            vector3(-1623.7449, 726.4937, 170.0), -- if changing, make sure all the Z coords match (170.0 in this case)
            vector3(-1621.5912, 854.8314, 170.0), -- if changing, make sure all the Z coords match (170.0 in this case)
            vector3(-1504.1873, 925.9734, 170.0), -- if changing, make sure all the Z coords match (170.0 in this case)
            vector3(-1471.7681, 890.0535, 170.0), -- if changing, make sure all the Z coords match (170.0 in this case)
            vector3(-1452.3112, 812.7595, 170.0), -- if changing, make sure all the Z coords match (170.0 in this case)
        },
        blip = {
            sprite = 398,
            color = 2,
            scale = 0.8,
            label = 'Parsons Rehabilitation Center',
            display = 2,
        },
        activities = {   -- NEW ACTIVITIES for time reduction
            ['puzzle'] = {
                label = 'Therapeutic Puzzle',
                location = vector3(-1526.6764, 848.0787, 181.5946),
                radius = 7.0,
                timeReduction = 1, -- mins
                debug = false,
            },
            ['painting'] = {
                label = 'Therapy Painting',
                location = vector3(-1529.6381, 838.5906, 181.5947),
                radius = 7.0,
                timeReduction = 1, -- mins
                requiredCoverage = 50, -- % of the canvas for completion
                debug = false,
            },
            ['memory'] = {
                label = 'Memory Therapy',
                location = vector3(-1526.9344, 831.6406, 181.5948),
                radius = 7.0,
                timeReduction = {  -- mins (easy, medium, hard)
                    easy = 1,
                    medium = 2,
                    hard = 3,
                },
                debug = false,
            },
        }
    },
}

Config.RehabSettings = {
   detoxCost = 30000,
   timeForDetox = 30, -- minutes   -- time players must stay in Rehab Zone to receive a complete detox treatment
}

Config.BloodTestPoints = {
    [1] = {
        coords = vector3(461.3392, -991.3412, 24.9154),    -- Inside the Police Station
        radius = 2.0,
        label = 'Blood Testing Laboratory',
        icon = 'fas fa-vial',
        debug = false,            -- This will enable / disable DEBUG ZONE (Red Circles)
    },
    [2] = {
        coords = vector3(3536.8450, 3662.5977, 28.1219),   -- Humane Labs
        radius = 2.0,
        label = 'Blood Testing Laboratory',
        icon = 'fas fa-vial',
        debug = false,            -- This will enable / disable DEBUG ZONE (Red Circles)
    },
}

-- Job Config for Addiction Checks and Forceable Rehab
Config.AuthorizedJobs = {
    ['police'] = true,
    ['ems'] = true,
    ['doctor'] = true,
    ['sheriff'] = true,
    ['deputy'] = true,
    ['paramedic'] = true,
    ['ambulance'] = true,
    -- Add more jobs as needed
}

--------------------
-- REHAB SETTINGS --
--------------------
Config.InvoluntaryRehab = {
    severeAddictionThreshold = 'high',  -- Minimum risk level required for involuntary commitment ('high' or 'critical')
    checkDistance = 5.0,  -- Distance in meters to check for nearby players
    onPlayerLeaveRehab = 'teleport',  -- 'dispatch' or 'teleport'  -- if set to 'dispatch' then edit the client_open/ server_open accordingly
    teleportLocation = vector4(-1501.3473, 856.9818, 181.5947, 174.1103),  -- Where to teleport back (rehab entrance)
    duration = 30, -- minutes
    timeReduction = {                   -- SEE RehabZones for NEW ACTIVITIES for time reduction
        Yoga = {
            enabled = true,
            command = 'yoga',
            stopCommand = 'stopYoga',
        },
        Swimming = {
            enabled = true,
        },
    }
}

---------------------------------------
-- OVERDOSES & STOMACH PUMP SETTINGS --
---------------------------------------

Config.OverDoses = {
    ['codeine'] = {
        minTakenToTrigger = 5,
        chance = 10,
        maxTakenToTrigger = 10,
        drugCooldown = 5,
        goodMeds = 'cleanair',
        badMeds = 'focuspatch',
    },
    ['adrenaline'] = {
        minTakenToTrigger = 5,
        chance = 10,
        maxTakenToTrigger = 10,
        drugCooldown = 5,
        goodMeds = 'cardioclamp',
        badMeds = 'zendose',
    },
    ['meth'] = {
        minTakenToTrigger = 5,
        chance = 10,
        maxTakenToTrigger = 10,
        drugCooldown = 5,
        goodMeds = 'antipsychotix',
        badMeds = 'opionix',
    },
    ['xanax'] = {
        minTakenToTrigger = 5,
        chance = 10,
        maxTakenToTrigger = 10,
        drugCooldown = 5,
        goodMeds = 'neurolift',
        badMeds = 'pulsedown',
    },
    ['alcohol'] = {
        minTakenToTrigger = 5,
        chance = 10,
        maxTakenToTrigger = 10,
        drugCooldown = 5,
        goodMeds = 'gutflush',
        badMeds = 'antipsychotix',
    },
    ['steroids'] = {
        minTakenToTrigger = 5,
        chance = 10,
        maxTakenToTrigger = 10,
        drugCooldown = 5,
        goodMeds = 'zendose',
        badMeds = 'gutflush',
    },
    ['valium'] = {
        minTakenToTrigger = 5,
        chance = 10,
        maxTakenToTrigger = 10,
        drugCooldown = 5,
        goodMeds = 'focuspatch',
        badMeds = 'cleanair',
    },
    ['oxy'] = {
        minTakenToTrigger = 5,
        chance = 10,
        maxTakenToTrigger = 10,
        drugCooldown = 5,
        goodMeds = 'opionix',
        badMeds = 'neurolift',
    },
    ['cocaine'] = {
        minTakenToTrigger = 5,
        chance = 10,
        maxTakenToTrigger = 10,
        drugCooldown = 5,
        goodMeds = 'pulsedown',
        badMeds = 'cardioclamp',
    },
    -- Wasabi Ambulance Items
    ['percocet'] = {
        minTakenToTrigger = 4,
        chance = 12,
        maxTakenToTrigger = 8,
        drugCooldown = 5,
        goodMeds = 'opionix',
        badMeds = 'neurolift',
    },
    ['morphine'] = {
        minTakenToTrigger = 3,
        chance = 15,
        maxTakenToTrigger = 6,
        drugCooldown = 5,
        goodMeds = 'cleanair',
        badMeds = 'pulsedown',
    },
    ['vicodin'] = {
        minTakenToTrigger = 4,
        chance = 11,
        maxTakenToTrigger = 9,
        drugCooldown = 5,
        goodMeds = 'gutflush',
        badMeds = 'antipsychotix',
    },
}


Config.OverdoseStomachPumpLocations = {    -- other than giving individual items, autorised jobs can also hook up an overdosing player to a stomach pump and stop all overdoses
   [1] = {
        stationCoords = vector3(-255.19, 6314.83, 32.42),
        patientLayDownCoords = vector3(-256.01, 6315.60, 33.34),
        patientLayDownHeading = 226.96,
   }
}

Config.OverdoseMaxCameraShake = 6.0 -- max camera shake amount when overdosing (gets more intense over time)

-----------------------------
-- CRAVING SYSTEM SETTINGS --
-----------------------------

Config.CravingSystem = {
    uiUpdateInterval = 30000, -- How often to update UI in ms (30 seconds)
    maxCravingPoints = 100, -- Maximum craving points (100%)
    cravingPoints = {
        onAddictionEffect = 2, -- Points added when PlayAddictionEffect is triggered
        onCravingNotification = 8, -- Points added when HandleCraving (normal) is triggered
        onCravingPenalty = 15, -- Points added when HandleCraving (escalated/penalty) is triggered
    }
}

-----------------------
-- DATABASE SETTINGS --
-----------------------

Config.DatabaseRecords = {
    bloodTests = {
        maxHistory = 50,
    }
}


-------------------------
--- LANGUAGE SETTINGS ---
-------------------------

Config.Lang = {
    -- Overdose
    overdose = 'Overdose',
    overdoseMessage = 'You dont feel too good!',
    overdoseMessage2 = 'You have severly overdosing.. Seek medical attention immediately!',
    medicationTitle = 'Medication',
    medicationTooFarAway = 'Patient is too far away',
    medicationPatientImproving = 'The patient looks to be improving',
    medicationIncorrectMedication = 'You administed the incorrect medication, the patient seems to be getting worse',
    medicationBeingAdministered = 'You are being administered overdose medication',
    medicationConditionImproving = 'You can feel your condition improving',
    medicationGettingWorse = 'Whatever they gave you is making you feel worse!',
    -- Detox and Treatments
    detoxRequest = 'Detox Request',
    detoxRehabCenterRequired = 'Please head to your nearest Rehab Center to request a detox treatment',
    detoxAlreadyInRehab = 'You are already in rehab. Please wait for your current treatment to end',
    detoxRequestSubmitted = 'Detox request has been submitted to medical staff',
    treatmentRequest = 'Treatment Request',
    treatmentRehabCenterRequired = 'Please head to your nearest Rehab Center to request a treatment',
    treatmentAlreadyInRehab = 'You are already in rehab. Please wait for your current treatment to end',
    treatmentRequestSubmitted = 'Treatment request for %s submitted',
    -- History
    historyTitle = 'History',
    historyComingSoon = 'Usage history for %s feature coming soon',
    -- Stomach Pump
    stomachPumpTitle = 'Stomach Pump',
    stomachPumpNotAuthorized = 'You are not authorized to access the stomach pump station',
    stomachPumpProcedureInitiated = 'Emergency stomach pump procedure initiated for %s',
    stomachPumpNotNearStation = 'You must be near a stomach pump station to perform this procedure',
    stomachPumpPatientNotFound = 'Patient not found or not in range',
    stomachPumpTooFarAway = 'You are too far away from the stomach pump',
    stomachPumpComplete = 'You have completed the stomach pump procedure',
    stomachPumpPatientNotOverdosing = 'Patient is not currently overdosing',
    stomachPumpProcedureCompleted = 'Emergency procedure completed successfully',
    -- Blood Testing
    bloodTestingTitle = 'Blood Testing',
    bloodTestingNotAuthorized = 'You are not authorized to access the blood testing laboratory',
    bloodDrawTitle = 'Blood Draw',
    bloodDrawNobodyNearby = 'Nobody nearby to draw blood from',
    bloodDrawInProgress = 'Drawing blood sample...',
    bloodDrawComplete = 'Blood sample collected successfully',
    bloodDrawnFrom = 'Your blood was drawn by %s for medical testing',
    bloodSampleTitle = 'Blood Sample',
    bloodSampleCollected = 'Blood vial for %s has been collected',
    -- Involuntary Commitment and Rehab
    involuntaryCommitmentTitle = 'Involuntary Commitment',
    involuntaryCommitmentSuccess = 'Patient has been committed to involuntary rehab',
    involuntaryCommitmentTeleport = 'You have been brought to the rehabilitation facility',
    involuntaryRehabStarted = 'You are now in involuntary rehabilitation. Do not leave the facility.',
    involuntaryRehabRemaining = 'You are still in involuntary rehabilitation. Time remaining: %d minutes',
    involuntaryRehabCommitted = 'You have been committed to involuntary rehabilitation by Dr. %s',

    involuntaryRehabTitle = 'Involuntary Rehab',          -- NEW
    involuntaryRehabSubtitle = 'Court-Ordered Rehabilitation', -- NEW
    rehabTitle = 'Rehabilitation Session',                  -- NEW
    rehabSubtitle = 'Treatment in progress',                 -- NEW

    -- Treatment and Commitment Process
    commitmentProcessTitle = 'Commitment Process',
    commitmentProcessSearching = 'Searching for patient nearby...',
    commitmentProcessCommitting = 'Committing %s to involuntary rehabilitation...',
    commitmentCancelled = 'Patient has been removed from the commitment list',
    commitmentSuccessful = 'Successfully committed %s to involuntary rehabilitation',
    commitmentDenied = 'Patient %s does not meet the criteria for involuntary commitment',
    treatmentEndedTitle = 'Treatment Ended',
    treatmentEndedMessage = 'Involuntary rehab treatment has been ended',
    treatmentCompleteTitle = 'Treatment Complete',
    treatmentCompleteMessage = 'Your involuntary rehabilitation is complete. You are free to leave.',
    treatmentAuthorizationTitle = 'Treatment Authorization',
    treatmentAuthorizationSuccess = 'Treatment has been authorized for the patient',
    -- Rehab General
    rehabStartedTitle = 'Rehab Started',
    rehabStartedMessage = 'You are now in rehab',
    rehabEndedTitle = 'Rehab Ended',
    rehabEndedMessage = 'Treatment ended! You are no longer in rehab',
    -- Patient and Medical
    patientNotFoundTitle = 'Patient Not Found',
    patientNotFoundMessage = 'Patient "%s" not found within 5 units of your location',
    patientNotFoundOnline = 'Patient %s is not online or not found',
    patientNotFoundTarget = 'Target player not found or not online',
    patientReleasedTitle = 'Patient Released',
    patientReleasedMessage = 'Released %s %s from involuntary rehabilitation',
    healthImpactTitle = 'Health Impact',
    healthImpactMessage = 'Your addiction is effecting your health',
    emergencyTreatmentTitle = 'Emergency Treatment',
    emergencyTreatmentMessage = 'You are receiving emergency stomach pump treatment',
    -- Interactions
    emergencyStomachPumpPrompt = '[E] - Emergency Stomach Pump',
    checkBloodSamplesPrompt = '[E] - Check Blood Samples',
    emergencyStomachPumpLabel = 'Emergency Stomach Pump',
    openAddictionMonitorKeyMapping = 'Open Addiction Monitor',
    toggleNuiFocusKeyMapping = 'Toggle NUI Focus',
    stopYogaKeyMapping = 'Stop Yoga',
    -- Addiction System
    addictionEffectTitle = 'Addiction Effect',
    cravingTitle = 'Craving',
    addictionLevelChangeTitle = 'Addiction Level Change',
    addictionLevelChangeMessage = 'Your %s addiction level is now: %s',
    addictionRemovedTitle = 'Addiction Removed',
    addictionRemovedMessage = 'Your %s addiction has been completely removed',
    addictionSetTitle = 'Addiction Set',
    addictionSetMessage = 'Set %s addiction to %d points',
    maximumAddictionTitle = 'Maximum Addiction',
    maximumAddictionMessage = 'Your %s addiction has been set to maximum level: %s',
    -- Detox
    detoxErrorTitle = 'Detox Error',
    detoxActiveSession = 'You already have an active detox session',
    detoxStartedTitle = 'Detox Started',
    detoxStartedMessage = 'Detox treatment started. Stay in the rehab area for %d minutes.',
    detoxCompleteTitle = 'Detox Complete',
    detoxCompleteMessage = 'Detox treatment completed successfully',
    detoxCancelledTitle = 'Treatment Cancelled',
    detoxCancelledMessage = 'You left the Rehab Center. Detox treatment has been cancelled',
    -- Treatment
    invalidTreatmentTitle = 'Invalid Treatment',
    invalidTreatmentMessage = 'Invalid treatment type requested',
    treatmentActiveTitle = 'Treatment Active',
    treatmentActiveMessage = 'You already have an active treatment for %s',
    noAddictionTitle = 'No Addiction',
    noAddictionMessage = 'You do not have an active %s addiction to treat',
    noAddictionFoundTitle = 'No Addiction Found',
    noAddictionFoundMessage = 'No active %s addiction found to treat',
    freetreatmentTitle = 'Free Treatment',
    freetreatmentMessage = 'Free %s treatment authorized by Dr. %s - Treatment starting now',
    treatmentStartedTitle = 'Treatment Started',
    treatmentStartedMessage = 'Paid $%d for %s treatment - Treatment starting now',
    treatmentProgressTitle = 'Treatment Progress',
    treatmentProgressMessage = 'Treatment for %s addiction started. Stay in the rehab area for %d minutes.',
    treatmentsCancelledTitle = 'Treatments Cancelled',
    treatmentsCancelledMessage = 'You left the Rehab Center. All treatments have been cancelled',
    treatmentCompleteAuth = 'Treatment for %s addiction completed successfully (Authorized by Dr. %s)',
    treatmentCompleteRegular = 'Treatment for %s addiction completed successfully',
    -- Money
    insufficientFundsTitle = 'Insufficient Funds',
    insufficientFundsDetox = 'Detox treatment costs $%d. Insufficient funds.',
    insufficientFundsTreatment = 'Treatment costs $%d. Insufficient funds.',
    -- Authorization
    authorizationErrorTitle = 'Authorization Error',
    authorizationErrorTreatment = 'You are not authorized to authorize treatments',
    authorizationErrorCommitment = 'You are not authorized to commit patients to involuntary rehab',
    invalidSubstanceTitle = 'Invalid Substance',
    invalidSubstanceMessage = 'Invalid substance type specified',
    authorizationDeniedTitle = 'Authorization Denied',
    authorizationDeniedMessage = 'Patient %s does not meet the criteria for treatment authorization. Only high/critical risk addictions qualify for free treatment.',
    alreadyAuthorizedTitle = 'Already Authorized',
    alreadyAuthorizedMessage = 'Patient %s already has an active authorization for %s treatment',
    authorizationSuccessfulTitle = 'Authorization Successful',
    authorizationSuccessfulMessage = 'Treatment authorized for %s - Patient can receive free %s treatment at any rehab facility within 24 hours',
    freetreatmentAuthorizedTitle = 'Free Treatment Authorized',
    freetreatmentAuthorizedMessage = 'Dr. %s has authorized free %s treatment for you. Visit any rehab facility within 24 hours to claim this treatment.',
    -- Distance and Location
    distanceErrorTitle = 'Distance Error',
    distanceErrorTooFar = 'Patient %s is too far away (%.1fm). Must be within 3m',
    distanceErrorTreatment = 'Patient is too far away (%.1fm). Must be within 3m to authorize treatment',
    distanceErrorCommitment = 'Patient is too far away (%.1fm). Must be within 3m to commit to involuntary rehab',
    -- Rehab Security and Control
    returnToRehabTitle = 'Return to Rehab',
    returnToRehabMessage = 'You cannot leave the rehabilitation facility. You have been returned.',
    securityAlertTitle = 'Security Alert',
    securityAlertMessage = 'Security has been alerted of your escape attempt',
    earlyReleaseTitle = 'Early Release',
    earlyReleaseMessage = 'You have been released from involuntary rehabilitation',
    -- Time Reduction
    timeReductionTitle = 'Time Reduction',
    timeReductionGoodBehavior = 'Good behavior! Time reduced by %d minute(s). Remaining: %d minutes',
    timeReductionCannotReduce = 'Cannot reduce time further - treatment almost complete',
    timeReductionDetox = 'Good behavior! Detox time reduced by %d minute(s). Remaining: %d minutes',
    timeReductionDetoxAlmostComplete = 'Cannot reduce time further - detox almost complete',
    timeReductionMultipleTreatments = 'Good behavior! Treatment time reduced by %d minute(s) for %d substance(s)',
    timeReductionTreatmentsAlmostComplete = 'Cannot reduce time further - treatments almost complete',
    timeReductionNoActiveRehab = 'No active rehabilitation to reduce time for',
    -- Therapeutic Activities
    therapeuticActivityCompleted = 'Therapeutic activity completed! Time reduced by %d minute(s)',
    paintingTherapyTitle = 'Painting Therapy',
    puzzleTherapyTitle = 'Puzzle Therapy', 
    memoryTherapyTitle = 'Memory Training',
    -- Blood Testing
    noBloodVialsTitle = 'No Blood Vials',
    noBloodVialsMessage = 'No blood vials found',
    analysisCompleteTitle = 'Analysis Complete',
    analysisCompleteMessage = 'Blood analysis for %s completed and stored in database',
    disposalFailedTitle = 'Disposal Failed',
    disposalFailedMessage = 'Failed to dispose of blood vial',
    vialNotFoundTitle = 'Vial Not Found',
    vialNotFoundMessage = 'Could not find the specified blood vial',
    -- Test Commands
    addictionsAddedTitle = 'Addictions Added',
    addictionsAddedMessage = 'All addictions given with random levels',
    -- Database
    databaseErrorTitle = 'Database Error',
    databaseErrorTreatment = 'Failed to authorize treatment - database error',
    databaseErrorRehab = 'Failed to access patient rehab records',
    databaseErrorCommitment = 'Failed to commit patient - database error',

    -- Blood Testing Metadata
    patientName = 'Patient Name',
    patientId = 'Patient ID',
    collectedBy = 'Collected By',
    collectionTime = 'Collected At',

    -- NEW FOR FULL RELEASE
    rehabOpened = 'You can view your Addictions at any time by doing /'..Config.AddictionsUICommand,
}
