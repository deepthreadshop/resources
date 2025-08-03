return {
	['testburger'] = {
		label = 'Test Burger',
		weight = 220,
		degrade = 60,
		client = {
			image = 'burger_chicken.png',
			status = { hunger = 200000 },
			anim = 'eating',
			prop = 'burger',
			usetime = 2500,
			export = 'ox_inventory_examples.testburger'
		},
		server = {
			export = 'ox_inventory_examples.testburger',
			test = 'what an amazingly delicious burger, amirite?'
		},
		buttons = {
			{
				label = 'Lick it',
				action = function(slot)
					print('You licked the burger')
				end
			},
			{
				label = 'Squeeze it',
				action = function(slot)
					print('You squeezed the burger :(')
				end
			},
			{
				label = 'What do you call a vegan burger?',
				group = 'Hamburger Puns',
				action = function(slot)
					print('A misteak.')
				end
			},
			{
				label = 'What do frogs like to eat with their hamburgers?',
				group = 'Hamburger Puns',
				action = function(slot)
					print('French flies.')
				end
			},
			{
				label = 'Why were the burger and fries running?',
				group = 'Hamburger Puns',
				action = function(slot)
					print('Because they\'re fast food.')
				end
			}
		},
		consume = 0.3
	},

	['bandage'] = {
		label = 'Bandage',
		weight = 115,
		client = {
			anim = { dict = 'missheistdockssetup1clipboard@idle_a', clip = 'idle_a', flag = 49 },
			prop = { model = `prop_rolled_sock_02`, pos = vec3(-0.14, -0.14, -0.08), rot = vec3(-50.0, -50.0, 0.0) },
			disable = { move = true, car = true, combat = true },
			usetime = 2500,
		}
	},

	['black_money'] = {
		label = 'Dirty Money',
	},

	['burger'] = {
		label = 'Burger',
		weight = 220,
		client = {
			status = { hunger = 200000 },
			anim = 'eating',
			prop = 'burger',
			usetime = 2500,
			notification = 'You ate a delicious burger'
		},
	},

	['sprunk'] = {
	label = 'Sprunk',
	weight = 350,
	client = {
		status = { thirst = 200000 },
		usetime = 2500, -- nadal wymagane, ale tylko informacyjne tutaj
		notification = 'You quenched your thirst with a Sprunk!',
		event = 'sprunk:use'
	}
},

	['meth'] = {
	label = 'Meta',
	weight = 350,
	client = {
		status = { hunger = -100000 },
		usetime = 2000, -- nadal wymagane, ale tylko informacyjne tutaj 
		notification = 'pierdole..',
		event = 'meth:use',
		image = 'baggy_meth.png'
	}
},


	['wooden_table'] = {
    label = 'Stół do craftingu',
    weight = 5000,
    stack = false,
    close = true,
    client = {
        event = 'wooden_table:place',
		image = 'wooden_table.png'
    }
},


['syrop'] = {
    label = 'Syrop',
    weight = 100,
    stack = true
},

['krystal'] = {
    label = 'Kryształ', 
    weight = 100,
    stack = true,
	client = {
		image = 'krystal1.png'
    }
},



	['parachute'] = {
		label = 'Parachute',
		weight = 8000,
		stack = false,
		client = {
			anim = { dict = 'clothingshirt', clip = 'try_shirt_positive_d' },
			usetime = 1500
		}
	},

	['garbage'] = {
		label = 'Garbage',
	},

	['paperbag'] = {
		label = 'Paper Bag',
		weight = 1,
		stack = false,
		close = false,
		consume = 0
	},

	['identification'] = {
		label = 'Identification',
		client = {
			image = 'card_id.png'
		}
	},

	['panties'] = {
		label = 'Knickers',
		weight = 10,
		consume = 0,
		client = {
			status = { thirst = -100000, stress = -25000 },
			anim = { dict = 'mp_player_intdrink', clip = 'loop_bottle' },
			prop = { model = `prop_cs_panties_02`, pos = vec3(0.03, 0.0, 0.02), rot = vec3(0.0, -13.5, -1.5) },
			usetime = 2500,
		}
	},

	['lockpick'] = {
		label = 'Lockpick',
		weight = 160,
	},

	['phone'] = {
		label = 'Phone',
		weight = 190,
		stack = false,
		consume = 0,
		client = {
			add = function(total)
				if total > 0 then
					pcall(function() return exports.npwd:setPhoneDisabled(false) end)
				end
			end,

			remove = function(total)
				if total < 1 then
					pcall(function() return exports.npwd:setPhoneDisabled(true) end)
				end
			end
		}
	},

	['money'] = {
		label = 'Money',
	},

	['mustard'] = {
		label = 'Mustard',
		weight = 500,
		client = {
			status = { hunger = 25000, thirst = 25000 },
			anim = { dict = 'mp_player_intdrink', clip = 'loop_bottle' },
			prop = { model = `prop_food_mustard`, pos = vec3(0.01, 0.0, -0.07), rot = vec3(1.0, 1.0, -1.5) },
			usetime = 2500,
			notification = 'You.. drank mustard'
		}
	},

	['water'] = {
		label = 'Water',
		weight = 500,
		client = {
			status = { thirst = 200000 },
			anim = { dict = 'mp_player_intdrink', clip = 'loop_bottle' },
			prop = { model = `prop_ld_flow_bottle`, pos = vec3(0.03, 0.03, 0.02), rot = vec3(0.0, 0.0, -1.5) },
			usetime = 2500,
			cancel = true,
			notification = 'You drank some refreshing water'
		}
	},

	['radio'] = {
		label = 'Radio',
		weight = 1000,
		stack = false,
		allowArmed = true
	},

	['armour'] = {
		label = 'Bulletproof Vest',
		weight = 3000,
		stack = false,
		client = {
			anim = { dict = 'clothingshirt', clip = 'try_shirt_positive_d' },
			usetime = 3500
		}
	},

	['clothing'] = {
		label = 'Clothing',
		consume = 0,
	},

	['coke'] = {
		label = 'coke',
		weight= 20,
		stack = true,
		client = {
			image = 'coke.png'
		}

	},

	['expensive_crystals'] = {
		label = 'Expensive Crystals',
		weight= 30,
		stack = true,
		client = {
			image = 'expensive_crystals.png'
		}

	},

	['kq_club_card'] = {
		label = 'Club Card',
		weight= 10,
		stack = false,
		client = {
			image = 'kq_club_card.png'
		}

	},

	['kq_club_keys'] = {
		label = 'Club keys',
		weight= 15,
		stack = false,
		client = {
			image = 'kq_club_keys.png'
		}

	},

	['kq_hacker_usb'] = {
		label = 'USB Hacker Club',
		weight= 5,
		stack = false,
		client = {
			image = 'kq_hacker_usb.png'
		}

	},

	['xtc'] = {
		label = 'XTC',
		weight= 5,
		stack = true,
		client = {
			image = 'xtc.png'
		}

	},


	['mastercard'] = {
		label = 'Fleeca Card',
		stack = false,
		weight = 10,
		client = {
			image = 'card_bank.png'
		}
	},

    ['mdt'] = {
		label = 'Police MDT',
		weight = 500,
		stack = false,
		client = {
			export = 'vrs_mdt.showMDT'
		}
	},

	    ['secure_card'] = {
		label = 'Secure Card',
		weight = 15,
		stack = false,
		client = {
			image = 'secure_card.png'
		}
	},

	    ['id_card_f'] = {
		label = 'Fake ID Card',
		weight = 15,
		stack = false,
		client = {
			image = 'id_card_f.png'
		}
	},

		    ['engine1'] = {
		label = 'Engine',
		weight = 100,
		stack = false,
		client = {
			image = 'engine1.png'
		}
	},

	['scrapmetal'] = { 
		label = 'Scrap Metal',
		weight = 80,

	},

		['handcuffs'] = { --hacking_laptop
		label = 'Handcuffs',
		weight = 30,
		stack = false,
		client = {
			image = 'handcuffs2.png'
		}
	},


		['rope'] = { --hacking_laptop
		label = 'Rope',
		weight = 50,
		stack = false,
		client = {
			image = 'rope.png'
		}
	},

		['hacking_laptop'] = { --hacking_laptop
		label = 'Hacking Laptop',
		weight = 100,
		stack = false,
		client = {
			image = 'hacking_laptop.png'
		}
	},

		['jewels'] = { --hacking_laptop
		label = 'Jewels',
		weight = 20,
		stack = true,
		client = {
			image = 'jewels.png'
		}
	},

		['apteczka'] = { --hacking_laptop
		label = 'Apteczka',
		weight = 20,
		stack = true,
		client = {
			image = 'apteczka.png'
		}
	},

		['hacking_computer'] = { --hacking_laptop
		label = 'ATM Computer',
		weight = 150,
		stack = false,
		client = {
			image = 'hacking_laptop.png'
		}
	},

	
}
