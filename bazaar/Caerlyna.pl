# items: 33233, 93665, 93450, 93668, 92871, 56873, 17405, 56852, 17354, 56843, 17403, 56850, 17071, 56805, 63819, 51522, 63820, 51523, 63821, 51524, 63822, 51525, 63807, 51514, 63808, 51515, 63809, 51516, 63810, 51517, 17798, 56860, 17799, 56861, 11703, 56800, 17082, 56808, 92877, 56879, 63811, 51518, 63812, 51519, 63814, 51521, 17157, 56824, 17201, 56826, 17703, 56857, 17966, 51537, 17406, 56853, 17081, 56807, 17806, 51538, 92873, 56875, 70162, 70193, 17241, 56834, 17587, 56854, 17813, 56876, 17105, 56813, 17327, 56839, 17213, 56832, 92868, 56870, 92870, 56872, 17969, 56863, 17358, 56845, 63799, 51510, 63800, 51511, 63801, 51512, 63802, 51513, 72502, 93166, 92879, 56881, 17701, 56855, 17062, 56804, 92875, 56877, 51175, 56869, 17404, 56851, 17144, 56821, 17142, 56819, 17145, 56822, 17143, 56820, 17141, 56818, 17140, 56817, 51172, 56866, 17353, 56842, 17350, 56840, 17139, 51535, 17204, 56829, 51174, 56868, 17402, 56849, 92872, 56874, 17196, 56825, 17186, 51536, 92880, 56882, 17302, 56838, 17072, 56806, 17008, 56801, 17359, 56846, 17251, 56835, 17129, 56816, 33234, 93666, 92869, 56871, 17401, 56848, 17203, 56828, 51173, 56867, 93492, 93667, 63815, 63816, 51526, 51527, 63817, 51528, 63803, 51530, 63804, 51531, 63805, 51532, 63806, 51533, 66136, 51542, 17123, 56815, 17084, 56810, 17083, 56809, 17804, 56862, 17047, 56803, 17085, 56811, 92876, 56878, 17352, 56841, 17202, 56827, 17301, 56837, 17300, 56836, 17702, 56856, 17705, 56859, 92881, 56883, 17812, 51543, 92882, 56884, 17207, 56831, 17104, 56812
sub EVENT_SAY {
  if($text=~/hail/i) {
    quest::say("Greetings $name! Nice to meet you. I've started up a complimentary bag check service. Feel free to give me your weight reducing bag, and I'll give you a token in return. When you would like to get your bag back, simply return to me with your token.");
  }
}

sub EVENT_ITEM {
  my @handin_requirements = (
    { 
      required_handin => { 33233 => 1 }, #Item: Ambleshifts Amazing Automated Amalgamator
      result_item => 93665, #Item: Ambleshift's Amazing Automated Amalgamator Token
      message => "Here you go. Bring this token back to me when you would like your bag back."
    },
    { 
      required_handin => { 93665 => 1 }, #Item: Ambleshift's Amazing Automated Amalgamator Token
      result_item => 33233, #Item: Ambleshifts Amazing Automated Amalgamator
      message => "Here you go. Here is your bag back."
    },
    {
      required_handin => { 93450 => 1 }, #Item: Anizok's Bait Dispenser
      result_item => 93668, #Item: Anizok's Bait Dispenser Token
      message => "Here you go. Bring this token back to me when you would like your bag back."
    },
    {
      required_handin => { 93668 => 1 }, #Item: Anizok's Bait Dispenser Token
      result_item => 93450, #Item: Anizok's Bait Dispenser
      message => "Here you go. Here is your bag back."
    },
    {
      required_handin => { 92871 => 1 }, #Item: Antonican Sewing Kit
      result_item => 56873, #Item: Antonican Sewing Kit Token
      message => "Here you go. Bring this token back to me when you would like your bag back."
    },
    {
      required_handin => { 56873 => 1 }, #Item: Antonican Sewing Kit Token
      result_item => 92871, #Item: Antonican Sewing Kit
      message => "Here you go. Here is your bag back."
    },
    {
      required_handin => { 17405 => 1 }, #Item: Archaeologist Pack
      result_item => 56852, #Item: Archaeologist Pack Token
      message => "Here you go. Bring this token back to me when you would like your bag back."
    },
    {
      required_handin => { 56852 => 1 }, #Item: Archaeologist Pack Token
      result_item => 17405, #Item: Archaeologist Pack
      message => "Here you go. Here is your bag back."
    },
    {
      required_handin => { 17354 => 1 }, #Item: Bag of Sewn Evil-Eye
      result_item => 56843, #Item: Bag of Sewn Evil-Eye Token
      message => "Here you go. Bring this token back to me when you would like your bag back."
    },
    {
      required_handin => { 56843 => 1 }, #Item: Bag of Sewn Evil-Eye Token
      result_item => 17354, #Item: Bag of Sewn Evil-Eye
      message => "Here you go. Here is your bag back."
    },
    {
      required_handin => { 17403 => 1 }, #Item: Bag of the Tinkerers
      result_item => 56850, #Item: Bag of the Tinkerers Token
      message => "Here you go. Bring this token back to me when you would like your bag back."
    },
    {
      required_handin => { 56850 => 1 }, #Item: Bag of the Tinkerers Token
      result_item => 17403, #Item: Bag of the Tinkerers
      message => "Here you go. Here is your bag back."
    },
    {
      required_handin => { 17071 => 1 }, #Item: Beetle Box
      result_item => 56805, #Item: Beetle Box Token
      message => "Here you go. Bring this token back to me when you would like your bag back."
    },
    {
      required_handin => { 56805 => 1 }, #Item: Beetle Box Token
      result_item => 17071, #Item: Beetle Box
      message => "Here you go. Here is your bag back."
    },
    {
      required_handin => { 63819 => 1 }, #Item: Bolstered Cragbeast Backpack
      result_item => 51522, #Item: Bolstered Cragbeast Backpack Token
      message => "Here you go. Bring this token back to me when you would like your bag back."
    },
    {
      required_handin => { 51522 => 1 }, #Item: Bolstered Cragbeast Backpack Token
      result_item => 63819, #Item: Bolstered Cragbeast Backpack
      message => "Here you go. Here is your bag back."
    },
    {
      required_handin => { 63820 => 1 }, #Item: Bolstered Cragbeast Bag
      result_item => 51523, #Item: Bolstered Cragbeast Bag Token
      message => "Here you go. Bring this token back to me when you would like your bag back."
    },
    {
      required_handin => { 51523 => 1 }, #Item: Bolstered Cragbeast Bag Token
      result_item => 63820, #Item: Bolstered Cragbeast Bag
      message => "Here you go. Here is your bag back."
    },
    {
      required_handin => { 63821 => 1 }, #Item: Bolstered Cragbeast Pack
      result_item => 51524, #Item: Bolstered Cragbeast Pack Token
      message => "Here you go. Bring this token back to me when you would like your bag back."
    },
    {
      required_handin => { 51524 => 1 }, #Item: Bolstered Cragbeast Pack Token
      result_item => 63821, #Item: Bolstered Cragbeast Pack
      message => "Here you go. Here is your bag back."
    },
    {
      required_handin => { 63822 => 1 }, #Item: Bolstered Cragbeast Sack
      result_item => 51525, #Item: Bolstered Cragbeast Sack Token
      message => "Here you go. Bring this token back to me when you would like your bag back."
    },
    {
      required_handin => { 51525 => 1 }, #Item: Bolstered Cragbeast Sack Token
      result_item => 63822, #Item: Bolstered Cragbeast Sack
      message => "Here you go. Here is your bag back."
    },
    {
      required_handin => { 63807 => 1 }, #Item: Bolstered Hynid-Hide Backpack
      result_item => 51514, #Item: Bolstered Hynid-Hide Backpack Token
      message => "Here you go. Bring this token back to me when you would like your bag back."
    },
    {
      required_handin => { 51514 => 1 }, #Item: Bolstered Hynid-Hide Backpack Token
      result_item => 63807, #Item: Bolstered Hynid-Hide Backpack
      message => "Here you go. Here is your bag back."
    },
    {
      required_handin => { 63808 => 1 }, #Item: Bolstered Hynid-Hide Bag
      result_item => 51515, #Item: Bolstered Hynid-Hide Bag Token
      message => "Here you go. Bring this token back to me when you would like your bag back."
    },
    {
      required_handin => { 51515 => 1 }, #Item: Bolstered Hynid-Hide Bag Token
      result_item => 63808, #Item: Bolstered Hynid-Hide Bag
      message => "Here you go. Here is your bag back."
    },
    {
      required_handin => { 63809 => 1 }, #Item: Bolstered Hynid-Hide Pack
      result_item => 51516, #Item: Bolstered Hynid-Hide Pack Token
      message => "Here you go. Bring this token back to me when you would like your bag back."
    },
    {
      required_handin => { 51516 => 1 }, #Item: Bolstered Hynid-Hide Pack Token
      result_item => 63809, #Item: Bolstered Hynid-Hide Pack
      message => "Here you go. Here is your bag back."
    },
    {
      required_handin => { 63810 => 1 }, #Item: Bolstered Hynid-Hide Sack
      result_item => 51517, #Item: Bolstered Hynid-Hide Sack Token
      message => "Here you go. Bring this token back to me when you would like your bag back."
    },
    {
      required_handin => { 51517 => 1 }, #Item: Bolstered Hynid-Hide Sack Token
      result_item => 63810, #Item: Bolstered Hynid-Hide Sack
      message => "Here you go. Here is your bag back."
    },
    {
      required_handin => { 17798 => 1 }, #Item: Bonecollector's Sack
      result_item => 56860, #Item: Bonecollector's Sack Token
      message => "Here you go. Bring this token back to me when you would like your bag back."
    },
    {
      required_handin => { 56860 => 1 }, #Item: Bonecollector's Sack Token
      result_item => 17798, #Item: Bonecollector's Sack
      message => "Here you go. Here is your bag back."
    },
    {
      required_handin => { 17799 => 1 }, #Item: Bottomless Box
      result_item => 56861, #Item: Bottomless Box Token
      message => "Here you go. Bring this token back to me when you would like your bag back."
    },
    {
      required_handin => { 56861 => 1 }, #Item: Bottomless Box Token
      result_item => 17799, #Item: Bottomless Box
      message => "Here you go. Here is your bag back."
    },
    {
      required_handin => { 11703 => 1 }, #Item: Box of Abu-Kar
      result_item => 56800, #Item: Box of Abu-Kar Token
      message => "Here you go. Bring this token back to me when you would like your bag back."
    },
    {
      required_handin => { 56800 => 1 }, #Item: Box of Abu-Kar Token
      result_item => 11703, #Item: Box of Abu-Kar
      message => "Here you go. Here is your bag back."
    },
    {
      required_handin => { 17082 => 1 }, #Item: Box of Nil Space
      result_item => 56808, #Item: Box of Nil Space Token
      message => "Here you go. Bring this token back to me when you would like your bag back."
    },
    {
      required_handin => { 56808 => 1 }, #Item: Box of Nil Space Token
      result_item => 17082, #Item: Box of Nil Space
      message => "Here you go. Here is your bag back."
    },
    {
      required_handin => { 92877 => 1 }, #Item: Clockwork Sewing Kit
      result_item => 56879, #Item: Clockwork Sewing Kit Token
      message => "Here you go. Bring this token back to me when you would like your bag back."
    },
    {
      required_handin => { 56879 => 1 }, #Item: Clockwork Sewing Kit Token
      result_item => 92877, #Item: Clockwork Sewing Kit
      message => "Here you go. Here is your bag back."
    },
    {
      required_handin => { 63811 => 1 }, #Item: Cragbeast Backpack
      result_item => 51518, #Item: Cragbeast Backpack Token
      message => "Here you go. Bring this token back to me when you would like your bag back."
    },
    {
      required_handin => { 51518 => 1 }, #Item: Cragbeast Backpack Token
      result_item => 63811, #Item: Cragbeast Backpack
      message => "Here you go. Here is your bag back."
    },
    {
      required_handin => { 63812 => 1 }, #Item: Cragbeast Bag
      result_item => 51519, #Item: Cragbeast Bag Token
      message => "Here you go. Bring this token back to me when you would like your bag back."
    },
    {
      required_handin => { 51519 => 1 }, #Item: Cragbeast Bag Token
      result_item => 63812, #Item: Cragbeast Bag
      message => "Here you go. Here is your bag back."
    },
    {
      required_handin => { 63814 => 1 }, #Item: Cragbeast Pouch
      result_item => 51521, #Item: Cragbeast Pouch Token
      message => "Here you go. Bring this token back to me when you would like your bag back."
    },
    {
      required_handin => { 51521 => 1 }, #Item: Cragbeast Pouch Token
      result_item => 63814, #Item: Cragbeast Pouch
      message => "Here you go. Here is your bag back."
    },
    {
      required_handin => { 17157 => 1 }, #Item: Crude Fur Bandolier
      result_item => 56824, #Item: Crude Fur Bandolier Token
      message => "Here you go. Bring this token back to me when you would like your bag back."
    },
    {
      required_handin => { 56824 => 1 }, #Item: Crude Fur Bandolier Token
      result_item => 17157, #Item: Crude Fur Bandolier
      message => "Here you go. Here is your bag back."
    },
    {
      required_handin => { 17201 => 1 }, #Item: Dakoit Coin Purse
      result_item => 56826, #Item: Dakoit Coin Purse Token
      message => "Here you go. Bring this token back to me when you would like your bag back."
    },
    {
      required_handin => { 56826 => 1 }, #Item: Dakoit Coin Purse Token
      result_item => 17201, #Item: Dakoit Coin Purse
      message => "Here you go. Here is your bag back."
    },
    {
      required_handin => { 17703 => 1 }, #Item: Darkwood Trunk
      result_item => 56857, #Item: Darkwood Trunk Token
      message => "Here you go. Bring this token back to me when you would like your bag back."
    },
    {
      required_handin => { 56857 => 1 }, #Item: Darkwood Trunk Token
      result_item => 17703, #Item: Darkwood Trunk
      message => "Here you go. Here is your bag back."
    },
    {
      required_handin => { 17966 => 1 }, #Item: Deluxe Sewing Kit
      result_item => 51537, #Item: Deluxe Sewing Kit Token
      message => "Here you go. Bring this token back to me when you would like your bag back."
    },
    {
      required_handin => { 51537 => 1 }, #Item: Deluxe Sewing Kit Token
      result_item => 17966, #Item: Deluxe Sewing Kit
      message => "Here you go. Here is your bag back."
    },
    {
      required_handin => { 17406 => 1 }, #Item: Driftwood Treasure Chest
      result_item => 56853, #Item: Driftwood Treasure Chest Token
      message => "Here you go. Bring this token back to me when you would like your bag back."
    },
    {
      required_handin => { 56853 => 1 }, #Item: Driftwood Treasure Chest Token
      result_item => 17406, #Item: Driftwood Treasure Chest
      message => "Here you go. Here is your bag back."
    },
    {
      required_handin => { 17081 => 1 }, #Item: Dusty Ransacker's Pack
      result_item => 56807, #Item: Dusty Ransacker's Pack Token
      message => "Here you go. Bring this token back to me when you would like your bag back."
    },
    {
      required_handin => { 56807 => 1 }, #Item: Dusty Ransacker's Pack Token
      result_item => 17081, #Item: Dusty Ransacker's Pack
      message => "Here you go. Here is your bag back."
    },
    {
      required_handin => { 17806 => 1 }, #Item: Worn Erudite Sewing Kit
      result_item => 51538, #Item: Worn Erudite Sewing Kit Token
      message => "Here you go. Bring this token back to me when you would like your bag back."
    },
    {
      required_handin => { 51538 => 1 }, #Item: Worn Erudite Sewing Kit Token
      result_item => 17806, #Item: Worn Erudite Sewing Kit
      message => "Here you go. Here is your bag back."
    },
    {
      required_handin => { 92873 => 1 }, #Item: Erudite Sewing Kit
      result_item => 56875, #Item: Erudite Sewing Kit Token
      message => "Here you go. Bring this token back to me when you would like your bag back."
    },
    {
      required_handin => { 56875 => 1 }, #Item: Erudite Sewing Kit Token
      result_item => 92873, #Item: Erudite Sewing Kit
      message => "Here you go. Here is your bag back."
    },
    {
      required_handin => { 70162 => 1 }, #Item: Ethereal Satchel of Gathering
      result_item => 70193, #Item: Ethereal Satchel of Gathering Token
      message => "Here you go. Bring this token back to me when you would like your bag back."
    },
    {
      required_handin => { 70193 => 1 }, #Item: Ethereal Satchel of Gathering Token
      result_item => 70162, #Item: Ethereal Satchel of Gathering
      message => "Here you go. Here is your bag back."
    },
    {
      required_handin => { 17241 => 1 }, #Item: Feather Lined Bag
      result_item => 56834, #Item: Feather Lined Bag Token
      message => "Here you go. Bring this token back to me when you would like your bag back."
    },
    {
      required_handin => { 56834 => 1 }, #Item: Feather Lined Bag Token
      result_item => 17241, #Item: Feather Lined Bag
      message => "Here you go. Here is your bag back."
    },
    {
      required_handin => { 17587 => 1 }, #Item: Feather Lined Box
      result_item => 56854, #Item: Feather Lined Box Token
      message => "Here you go. Bring this token back to me when you would like your bag back."
    },
    {
      required_handin => { 56854 => 1 }, #Item: Feather Lined Box Token
      result_item => 17587, #Item: Feather Lined Box
      message => "Here you go. Here is your bag back."
    },
    {
      required_handin => { 17813 => 1 }, #Item: Worn Feir`Dal Sewing Kit
      result_item => 56876, #Item: Feir`Dal Sewing Kit Token
      message => "Here you go. Bring this token back to me when you would like your bag back."
    },
    {
      required_handin => { 56876 => 1 }, #Item: Feir`Dal Sewing Kit Token
      result_item => 17813, #Item: Worn Feir`Dal Sewing Kit
      message => "Here you go. Here is your bag back."
    },
    {
      required_handin => { 17105 => 1 }, #Item: Fine Xakra Runed Jar
      result_item => 56813, #Item: Fine Xakra Runed Jar Token
      message => "Here you go. Bring this token back to me when you would like your bag back."
    },
    {
      required_handin => { 56813 => 1 }, #Item: Fine Xakra Runed Jar Token
      result_item => 17105, #Item: Fine Xakra Runed Jar
      message => "Here you go. Here is your bag back."
    },
    {
      required_handin => { 17327 => 1 }, #Item: Fleeting Quiver
      result_item => 56839, #Item: Fleeting Quiver Token
      message => "Here you go. Bring this token back to me when you would like your bag back."
    },
    {
      required_handin => { 56839 => 1 }, #Item: Fleeting Quiver Token
      result_item => 17327, #Item: Fleeting Quiver
      message => "Here you go. Here is your bag back."
    },
    {
      required_handin => { 17213 => 1 }, #Item: Gem Pouch
      result_item => 56832, #Item: Gem Pouch Token
      message => "Here you go. Bring this token back to me when you would like your bag back."
    },
    {
      required_handin => { 56832 => 1 }, #Item: Gem Pouch Token
      result_item => 17213, #Item: Gem Pouch
      message => "Here you go. Here is your bag back."
    },
    {
      required_handin => { 92868 => 1 }, #Item: Guktan Sewing Kit
      result_item => 56870, #Item: Guktan Sewing Kit Token
      message => "Here you go. Bring this token back to me when you would like your bag back."
    },
    {
      required_handin => { 56870 => 1 }, #Item: Guktan Sewing Kit Token
      result_item => 92868, #Item: Guktan Sewing Kit
      message => "Here you go. Here is your bag back."
    },
    {
      required_handin => { 92870 => 1 }, #Item: Half Elf Sewing Kit
      result_item => 56872, #Item: Half Elf Sewing Kit Token
      message => "Here you go. Bring this token back to me when you would like your bag back."
    },
    {
      required_handin => { 56872 => 1 }, #Item: Half Elf Sewing Kit Token
      result_item => 92870, #Item: Half Elf Sewing Kit
      message => "Here you go. Here is your bag back."
    },
    {
      required_handin => { 17969 => 1 }, #Item: Hand Made Backpack
      result_item => 56863, #Item: Hand Made Backpack Token
      message => "Here you go. Bring this token back to me when you would like your bag back."
    },
    {
      required_handin => { 56863 => 1 }, #Item: Hand Made Backpack Token
      result_item => 17969, #Item: Hand Made Backpack
      message => "Here you go. Here is your bag back."
    },
    {
      required_handin => { 17358 => 1 }, #Item: Herbalist Pack
      result_item => 56845, #Item: Herbalist Pack Token
      message => "Here you go. Bring this token back to me when you would like your bag back."
    },
    {
      required_handin => { 56845 => 1 }, #Item: Herbalist Pack Token
      result_item => 17358, #Item: Herbalist Pack
      message => "Here you go. Here is your bag back."
    },
    {
      required_handin => { 63799 => 1 }, #Item: Hynid-Hide Backpack
      result_item => 51510, #Item: Hynid-Hide Backpack Token
      message => "Here you go. Bring this token back to me when you would like your bag back."
    },
    {
      required_handin => { 51510 => 1 }, #Item: Hynid-Hide Backpack Token
      result_item => 63799, #Item: Hynid-Hide Backpack
      message => "Here you go. Here is your bag back."
    },
    {
      required_handin => { 63800 => 1 }, #Item: Hynid-Hide Bag
      result_item => 51511, #Item: Hynid-Hide Bag Token
      message => "Here you go. Bring this token back to me when you would like your bag back."
    },
    {
      required_handin => { 51511 => 1 }, #Item: Hynid-Hide Bag Token
      result_item => 63800, #Item: Hynid-Hide Bag
      message => "Here you go. Here is your bag back."
    },
    {
      required_handin => { 63801 => 1 }, #Item: Hynid-Hide Pack
      result_item => 51512, #Item: Hynid-Hide Pack Token
      message => "Here you go. Bring this token back to me when you would like your bag back."
    },
    {
      required_handin => { 51512 => 1 }, #Item: Hynid-Hide Pack Token
      result_item => 63801, #Item: Hynid-Hide Pack
      message => "Here you go. Here is your bag back."
    },
    {
      required_handin => { 63802 => 1 }, #Item: Hynid-Hide Sack
      result_item => 51513, #Item: Hynid-Hide Sack Token
      message => "Here you go. Bring this token back to me when you would like your bag back."
    },
    {
      required_handin => { 51513 => 1 }, #Item: Hynid-Hide Sack Token
      result_item => 63802, #Item: Hynid-Hide Sack
      message => "Here you go. Here is your bag back."
    },
    {
      required_handin => { 72502 => 1 }, #Item: Ice Cream Churn
      result_item => 93166, #Item: Ice Cream Churn Token
      message => "Here you go. Bring this token back to me when you would like your bag back."
    },
    {
      required_handin => { 93166 => 1 }, #Item: Ice Cream Churn Token
      result_item => 72502, #Item: Ice Cream Churn
      message => "Here you go. Here is your bag back."
    },
    {
      required_handin => { 92879 => 1 }, #Item: Iksar Sewing Kit
      result_item => 56881, #Item: Iksar Sewing Kit Token
      message => "Here you go. Bring this token back to me when you would like your bag back."
    },
    {
      required_handin => { 56881 => 1 }, #Item: Iksar Sewing Kit Token
      result_item => 92879, #Item: Iksar Sewing Kit
      message => "Here you go. Here is your bag back."
    },
    {
      required_handin => { 17701 => 1 }, #Item: Kavruul`s Mystic Pouch
      result_item => 56855, #Item: Kavruul`s Mystic Pouch Token
      message => "Here you go. Bring this token back to me when you would like your bag back."
    },
    {
      required_handin => { 56855 => 1 }, #Item: Kavruul`s Mystic Pouch Token
      result_item => 17701, #Item: Kavruul`s Mystic Pouch
      message => "Here you go. Here is your bag back."
    },
    {
      required_handin => { 17062 => 1 }, #Item: Kejekan Tool Kit
      result_item => 56804, #Item: Kejekan Tool Kit Token
      message => "Here you go. Bring this token back to me when you would like your bag back."
    },
    {
      required_handin => { 56804 => 1 }, #Item: Kejekan Tool Kit Token
      result_item => 17062, #Item: Kejekan Tool Kit
      message => "Here you go. Here is your bag back."
    },
    {
      required_handin => { 92875 => 1 }, #Item: Koada`Dal Sewing Kit
      result_item => 56877, #Item: Koada`Dal Sewing Kit Token
      message => "Here you go. Bring this token back to me when you would like your bag back."
    },
    {
      required_handin => { 56877 => 1 }, #Item: Koada`Dal Sewing Kit Token
      result_item => 92875, #Item: Koada`Dal Sewing Kit
      message => "Here you go. Here is your bag back."
    },
    {
      required_handin => { 51175 => 1 }, #Item: Large Lemming Fur Bag
      result_item => 56869, #Item: Large Lemming Fur Bag Token
      message => "Here you go. Bring this token back to me when you would like your bag back."
    },
    {
      required_handin => { 56869 => 1 }, #Item: Large Lemming Fur Bag Token
      result_item => 51175, #Item: Large Lemming Fur Bag
      message => "Here you go. Here is your bag back."
    },
    {
      required_handin => { 17404 => 1 }, #Item: Large Soiled Bag
      result_item => 56851, #Item: Large Soiled Bag Token
      message => "Here you go. Bring this token back to me when you would like your bag back."
    },
    {
      required_handin => { 56851 => 1 }, #Item: Large Soiled Bag Token
      result_item => 17404, #Item: Large Soiled Bag
      message => "Here you go. Here is your bag back."
    },
    {
      required_handin => { 17144 => 1 }, #Item: Leatherfoot Backpack
      result_item => 56821, #Item: Leatherfoot Backpack Token
      message => "Here you go. Bring this token back to me when you would like your bag back."
    },
    {
      required_handin => { 56821 => 1 }, #Item: Leatherfoot Backpack Token
      result_item => 17144, #Item: Leatherfoot Backpack
      message => "Here you go. Here is your bag back."
    },
    {
      required_handin => { 17142 => 1 }, #Item: Leatherfoot Belt Pouch
      result_item => 56819, #Item: Leatherfoot Belt Pouch Token
      message => "Here you go. Bring this token back to me when you would like your bag back."
    },
    {
      required_handin => { 56819 => 1 }, #Item: Leatherfoot Belt Pouch Token
      result_item => 17142, #Item: Leatherfoot Belt Pouch
      message => "Here you go. Here is your bag back."
    },
    {
      required_handin => { 17145 => 1 }, #Item: Leatherfoot Haversack
      result_item => 56822, #Item: Leatherfoot Haversack Token
      message => "Here you go. Bring this token back to me when you would like your bag back."
    },
    {
      required_handin => { 56822 => 1 }, #Item: Leatherfoot Haversack Token
      result_item => 17145, #Item: Leatherfoot Haversack
      message => "Here you go. Here is your bag back."
    },
    {
      required_handin => { 17143 => 1 }, #Item: Leatherfoot Shoulderbag
      result_item => 56820, #Item: Leatherfoot Shoulderbag Token
      message => "Here you go. Bring this token back to me when you would like your bag back."
    },
    {
      required_handin => { 56820 => 1 }, #Item: Leatherfoot Shoulderbag Token
      result_item => 17143, #Item: Leatherfoot Shoulderbag
      message => "Here you go. Here is your bag back."
    },
    {
      required_handin => { 17141 => 1 }, #Item: Leatherfoot Small Pouch
      result_item => 56818, #Item: Leatherfoot Small Pouch Token
      message => "Here you go. Bring this token back to me when you would like your bag back."
    },
    {
      required_handin => { 56818 => 1 }, #Item: Leatherfoot Small Pouch Token
      result_item => 17141, #Item: Leatherfoot Small Pouch
      message => "Here you go. Here is your bag back."
    },
    {
      required_handin => { 17140 => 1 }, #Item: Leatherfoot Wrist Pouch
      result_item => 56817, #Item: Leatherfoot Wrist Pouch Token
      message => "Here you go. Bring this token back to me when you would like your bag back."
    },
    {
      required_handin => { 56817 => 1 }, #Item: Leatherfoot Wrist Pouch Token
      result_item => 17140, #Item: Leatherfoot Wrist Pouch
      message => "Here you go. Here is your bag back."
    },
    {
      required_handin => { 51172 => 1 }, #Item: Lemming Fur Backpack
      result_item => 56866, #Item: Lemming Fur Backpack Token
      message => "Here you go. Bring this token back to me when you would like your bag back."
    },
    {
      required_handin => { 56866 => 1 }, #Item: Lemming Fur Backpack Token
      result_item => 51172, #Item: Lemming Fur Backpack
      message => "Here you go. Here is your bag back."
    },
    {
      required_handin => { 17353 => 1 }, #Item: Light Burlap Sack
      result_item => 56842, #Item: Light Burlap Sack Token
      message => "Here you go. Bring this token back to me when you would like your bag back."
    },
    {
      required_handin => { 56842 => 1 }, #Item: Light Burlap Sack Token
      result_item => 17353, #Item: Light Burlap Sack
      message => "Here you go. Here is your bag back."
    },
    {
      required_handin => { 17350 => 1 }, #Item: Lionhide Backpack
      result_item => 56840, #Item: Lionhide Backpack Token
      message => "Here you go. Bring this token back to me when you would like your bag back."
    },
    {
      required_handin => { 56840 => 1 }, #Item: Lionhide Backpack Token
      result_item => 17350, #Item: Lionhide Backpack
      message => "Here you go. Here is your bag back."
    },
    {
      required_handin => { 17139 => 1 }, #Item: Marble Mortar and Pestle
      result_item => 51535, #Item: Marble Mortar and Pestle Token
      message => "Here you go. Bring this token back to me when you would like your bag back."
    },
    {
      required_handin => { 51535 => 1 }, #Item: Marble Mortar and Pestle Token
      result_item => 17139, #Item: Marble Mortar and Pestle
      message => "Here you go. Here is your bag back."
    },
    {
      required_handin => { 17204 => 1 }, #Item: Medium Coin Purse
      result_item => 56829, #Item: Medium Coin Purse Token
      message => "Here you go. Bring this token back to me when you would like your bag back."
    },
    {
      required_handin => { 56829 => 1 }, #Item: Medium Coin Purse Token
      result_item => 17204, #Item: Medium Coin Purse
      message => "Here you go. Here is your bag back."
    },
    {
      required_handin => { 51174 => 1 }, #Item: Medium Lemming Fur Bag
      result_item => 56868, #Item: Medium Lemming Fur Bag Token
      message => "Here you go. Bring this token back to me when you would like your bag back."
    },
    {
      required_handin => { 56868 => 1 }, #Item: Medium Lemming Fur Bag Token
      result_item => 51174, #Item: Medium Lemming Fur Bag
      message => "Here you go. Here is your bag back."
    },
    {
      required_handin => { 17402 => 1 }, #Item: Memento Box
      result_item => 56849, #Item: Memento Box Token
      message => "Here you go. Bring this token back to me when you would like your bag back."
    },
    {
      required_handin => { 56849 => 1 }, #Item: Memento Box Token
      result_item => 17402, #Item: Memento Box
      message => "Here you go. Here is your bag back."
    },
    {
      required_handin => { 92872 => 1 }, #Item: Northman Sewing Kit
      result_item => 56874, #Item: Northman Sewing Kit Token
      message => "Here you go. Bring this token back to me when you would like your bag back."
    },
    {
      required_handin => { 56874 => 1 }, #Item: Northman Sewing Kit Token
      result_item => 92872, #Item: Northman Sewing Kit
      message => "Here you go. Here is your bag back."
    },
    {
      required_handin => { 17196 => 1 }, #Item: Nugrud's Satchel
      result_item => 56825, #Item: Nugrud's Satchel Token
      message => "Here you go. Bring this token back to me when you would like your bag back."
    },
    {
      required_handin => { 56825 => 1 }, #Item: Nugrud's Satchel Token
      result_item => 17196, #Item: Nugrud's Satchel
      message => "Here you go. Here is your bag back."
    },
    {
      required_handin => { 17186 => 1 }, #Item: Odylic Vial
      result_item => 51536, #Item: Odylic Vial Token
      message => "Here you go. Bring this token back to me when you would like your bag back."
    },
    {
      required_handin => { 51536 => 1 }, #Item: Odylic Vial Token
      result_item => 17186, #Item: Odylic Vial
      message => "Here you go. Here is your bag back."
    },
    {
      required_handin => { 92880 => 1 }, #Item: Ogre Sewing Kit
      result_item => 56882, #Item: Ogre Sewing Kit Token
      message => "Here you go. Bring this token back to me when you would like your bag back."
    },
    {
      required_handin => { 56882 => 1 }, #Item: Ogre Sewing Kit Token
      result_item => 92880, #Item: Ogre Sewing Kit
      message => "Here you go. Here is your bag back."
    },
    {
      required_handin => { 17302 => 1 }, #Item: Pierce's Pouch of Storing
      result_item => 56838, #Item: Pierce's Pouch of Storing Token
      message => "Here you go. Bring this token back to me when you would like your bag back."
    },
    {
      required_handin => { 56838 => 1 }, #Item: Pierce's Pouch of Storing Token
      result_item => 17302, #Item: Pierce's Pouch of Storing
      message => "Here you go. Here is your bag back."
    },
    {
      required_handin => { 17072 => 1 }, #Item: Pristine Beetle Box
      result_item => 56806, #Item: Pristine Beetle Box Token
      message => "Here you go. Bring this token back to me when you would like your bag back."
    },
    {
      required_handin => { 56806 => 1 }, #Item: Pristine Beetle Box Token
      result_item => 17072, #Item: Pristine Beetle Box
      message => "Here you go. Here is your bag back."
    },
    {
      required_handin => { 17008 => 1 }, #Item: Quiver
      result_item => 56801, #Item: Quiver Token
      message => "Here you go. Bring this token back to me when you would like your bag back."
    },
    {
      required_handin => { 56801 => 1 }, #Item: Quiver Token
      result_item => 17008, #Item: Quiver
      message => "Here you go. Here is your bag back."
    },
    {
      required_handin => { 17359 => 1 }, #Item: Rallic Pack
      result_item => 56846, #Item: Rallic Pack Token
      message => "Here you go. Bring this token back to me when you would like your bag back."
    },
    {
      required_handin => { 56846 => 1 }, #Item: Rallic Pack Token
      result_item => 17359, #Item: Rallic Pack
      message => "Here you go. Here is your bag back."
    },
    {
      required_handin => { 17251 => 1 }, #Item: Rotted Skin Bag
      result_item => 56835, #Item: Rotted Skin Bag Token
      message => "Here you go. Bring this token back to me when you would like your bag back."
    },
    {
      required_handin => { 56835 => 1 }, #Item: Rotted Skin Bag Token
      result_item => 17251, #Item: Rotted Skin Bag
      message => "Here you go. Here is your bag back."
    },
    {
      required_handin => { 17129 => 1 }, #Item: Satchel of the Hatchling
      result_item => 56816, #Item: Satchel of the Hatchling Token
      message => "Here you go. Bring this token back to me when you would like your bag back."
    },
    {
      required_handin => { 56816 => 1 }, #Item: Satchel of the Hatchling Token
      result_item => 17129, #Item: Satchel of the Hatchling
      message => "Here you go. Here is your bag back."
    },
    {
      required_handin => { 33234 => 1 }, #Item: Scrindite's Mechanoinstruction Holepoker
      result_item => 93666, #Item: Scrindite's Mechanoinstruction Holepoker Token
      message => "Here you go. Bring this token back to me when you would like your bag back."
    },
    {
      required_handin => { 93666 => 1 }, #Item: Scrindite's Mechanoinstruction Holepoker Token
      result_item => 33234, #Item: Scrindite's Mechanoinstruction Holepoker
      message => "Here you go. Here is your bag back."
    },
    {
      required_handin => { 92869 => 1 }, #Item: Shar Vahl Sewing Kit
      result_item => 56871, #Item: Shar Vahl Sewing Kit Token
      message => "Here you go. Bring this token back to me when you would like your bag back."
    },
    {
      required_handin => { 56871 => 1 }, #Item: Shar Vahl Sewing Kit Token
      result_item => 92869, #Item: Shar Vahl Sewing Kit
      message => "Here you go. Here is your bag back."
    },
    {
      required_handin => { 17401 => 1 }, #Item: Shralok Pack
      result_item => 56848, #Item: Shralok Pack Token
      message => "Here you go. Bring this token back to me when you would like your bag back."
    },
    {
      required_handin => { 56848 => 1 }, #Item: Shralok Pack Token
      result_item => 17401, #Item: Shralok Pack
      message => "Here you go. Here is your bag back."
    },
    {
      required_handin => { 17203 => 1 }, #Item: Small Coin Purse
      result_item => 56828, #Item: Small Coin Purse Token
      message => "Here you go. Bring this token back to me when you would like your bag back."
    },
    {
      required_handin => { 56828 => 1 }, #Item: Small Coin Purse Token
      result_item => 17203, #Item: Small Coin Purse
      message => "Here you go. Here is your bag back."
    },
    {
      required_handin => { 51173 => 1 }, #Item: Small Lemming Fur Bag
      result_item => 56867, #Item: Small Lemming Fur Bag Token
      message => "Here you go. Bring this token back to me when you would like your bag back."
    },
    {
      required_handin => { 56867 => 1 }, #Item: Small Lemming Fur Bag Token
      result_item => 51173, #Item: Small Lemming Fur Bag
      message => "Here you go. Here is your bag back."
    },
    {
      required_handin => { 93492 => 1 }, #Item: Spell Research Kit
      result_item => 93667, #Item: Spell Research Kit Token
      message => "Here you go. Bring this token back to me when you would like your bag back."
    },
    {
      required_handin => { 93667 => 1 }, #Item: Spell Research Kit Token
      result_item => 93492, #Item: Spell Research Kit
      message => "Here you go. Here is your bag back."
    },
    {
      required_handin => { 63815 => 1 }, #Item: Steel-Reinforced Cragbeast Backpack
      result_item => 51526, #Item: Steel-Reinforced Cragbeast Backpack Token
      message => "Here you go. Bring this token back to me when you would like your bag back."
    },
    {
      required_handin => { 51526 => 1 }, #Item: Steel-Reinforced Cragbeast Backpack Token
      result_item => 63815, #Item: Steel-Reinforced Cragbeast Backpack
      message => "Here you go. Here is your bag back."
    },
    {
      required_handin => { 63816 => 1 }, #Item: Steel-Reinforced Cragbeast Bag
      result_item => 51527, #Item: Steel-Reinforced Cragbeast Bag Token
      message => "Here you go. Bring this token back to me when you would like your bag back."
    },
    {
      required_handin => { 51527 => 1 }, #Item: Steel-Reinforced Cragbeast Bag Token
      result_item => 63816, #Item: Steel-Reinforced Cragbeast Bag
      message => "Here you go. Here is your bag back."
    },
    {
      required_handin => { 63817 => 1 }, #Item: Steel-Reinforced Cragbeast Pack
      result_item => 51528, #Item: Steel-Reinforced Cragbeast Pack Token
      message => "Here you go. Bring this token back to me when you would like your bag back."
    },
    {
      required_handin => { 51528 => 1 }, #Item: Steel-Reinforced Cragbeast Pack Token
      result_item => 63817, #Item: Steel-Reinforced Cragbeast Pack
      message => "Here you go. Here is your bag back."
    },
    {
      required_handin => { 63803 => 1 }, #Item: Steel-Reinforced Hynid-Hide Backpack
      result_item => 51530, #Item: Steel-Reinforced Hynid-hide Backpack Token
      message => "Here you go. Bring this token back to me when you would like your bag back."
    },
    {
      required_handin => { 51530 => 1 }, #Item: Steel-Reinforced Hynid-hide Backpack Token
      result_item => 63803, #Item: Steel-Reinforced Hynid-Hide Backpack
      message => "Here you go. Here is your bag back."
    },
    {
      required_handin => { 63804 => 1 }, #Item: Steel-Reinforced Hynid-Hide Bag
      result_item => 51531, #Item: Steel-Reinforced Hynid-hide Bag Token
      message => "Here you go. Bring this token back to me when you would like your bag back."
    },
    {
      required_handin => { 51531 => 1 }, #Item: Steel-Reinforced Hynid-hide Bag Token
      result_item => 63804, #Item: Steel-Reinforced Hynid-Hide Bag
      message => "Here you go. Here is your bag back."
    },
    {
      required_handin => { 63805 => 1 }, #Item: Steel-Reinforced Hynid-Hide Pack
      result_item => 51532, #Item: Steel-Reinforced Hynid-hide Pack Token
      message => "Here you go. Bring this token back to me when you would like your bag back."
    },
    {
      required_handin => { 51532 => 1 }, #Item: Steel-Reinforced Hynid-hide Pack Token
      result_item => 63805, #Item: Steel-Reinforced Hynid-Hide Pack
      message => "Here you go. Here is your bag back."
    },
    {
      required_handin => { 63806 => 1 }, #Item: Steel-Reinforced Hynid-Hide Sack
      result_item => 51533, #Item: Steel-Reinforced Hynid-hide Sack Token
      message => "Here you go. Bring this token back to me when you would like your bag back."
    },
    {
      required_handin => { 51533 => 1 }, #Item: Steel-Reinforced Hynid-hide Sack Token
      result_item => 63806, #Item: Steel-Reinforced Hynid-Hide Sack
      message => "Here you go. Here is your bag back."
    },
    {
      required_handin => { 66136 => 1 }, #Item: Surefall Fletching Kit
      result_item => 51542, #Item: Surefall Fletching Kit Token
      message => "Here you go. Bring this token back to me when you would like your bag back."
    },
    {
      required_handin => { 51542 => 1 }, #Item: Surefall Fletching Kit Token
      result_item => 66136, #Item: Surefall Fletching Kit
      message => "Here you go. Here is your bag back."
    },
    {
      required_handin => { 17123 => 1 }, #Item: Tae Ew Hide Sack
      result_item => 56815, #Item: Tae Ew Hide Sack Token
      message => "Here you go. Bring this token back to me when you would like your bag back."
    },
    {
      required_handin => { 56815 => 1 }, #Item: Tae Ew Hide Sack Token
      result_item => 17123, #Item: Tae Ew Hide Sack
      message => "Here you go. Here is your bag back."
    },
    {
      required_handin => { 17084 => 1 }, #Item: Tailored Large Bag
      result_item => 56810, #Item: Tailored Large Bag Token
      message => "Here you go. Bring this token back to me when you would like your bag back."
    },
    {
      required_handin => { 56810 => 1 }, #Item: Tailored Large Bag Token
      result_item => 17084, #Item: Tailored Large Bag
      message => "Here you go. Here is your bag back."
    },
    {
      required_handin => { 17083 => 1 }, #Item: Tailored Large Belt Pouch
      result_item => 56809, #Item: Tailored Large Belt Pouch Token
      message => "Here you go. Bring this token back to me when you would like your bag back."
    },
    {
      required_handin => { 56809 => 1 }, #Item: Tailored Large Belt Pouch Token
      result_item => 17083, #Item: Tailored Large Belt Pouch
      message => "Here you go. Here is your bag back."
    },
    {
      required_handin => { 17804 => 1 }, #Item: Tailored Quiver
      result_item => 56862, #Item: Tailored Quiver Token
      message => "Here you go. Bring this token back to me when you would like your bag back."
    },
    {
      required_handin => { 56862 => 1 }, #Item: Tailored Quiver Token
      result_item => 17804, #Item: Tailored Quiver
      message => "Here you go. Here is your bag back."
    },
    {
      required_handin => { 17047 => 1 }, #Item: Tailored Small Bag
      result_item => 56803, #Item: Tailored Small Bag Token
      message => "Here you go. Bring this token back to me when you would like your bag back."
    },
    {
      required_handin => { 56803 => 1 }, #Item: Tailored Small Bag Token
      result_item => 17047, #Item: Tailored Small Bag
      message => "Here you go. Here is your bag back."
    },
    {
      required_handin => { 17085 => 1 }, #Item: Tailored Wrist Pouch
      result_item => 56811, #Item: Tailored Wrist Pouch Token
      message => "Here you go. Bring this token back to me when you would like your bag back."
    },
    {
      required_handin => { 56811 => 1 }, #Item: Tailored Wrist Pouch Token
      result_item => 17085, #Item: Tailored Wrist Pouch
      message => "Here you go. Here is your bag back."
    },
    {
      required_handin => { 92876 => 1 }, #Item: Teir`Dal Sewing Kit
      result_item => 56878, #Item: Teir`Dal Sewing Kit Token
      message => "Here you go. Bring this token back to me when you would like your bag back."
    },
    {
      required_handin => { 56878 => 1 }, #Item: Teir`Dal Sewing Kit Token
      result_item => 92876, #Item: Teir`Dal Sewing Kit
      message => "Here you go. Here is your bag back."
    },
    {
      required_handin => { 17352 => 1 }, #Item: Thunderhoof Quiver
      result_item => 56841, #Item: Thunderhoof Quiver Token
      message => "Here you go. Bring this token back to me when you would like your bag back."
    },
    {
      required_handin => { 56841 => 1 }, #Item: Thunderhoof Quiver Token
      result_item => 17352, #Item: Thunderhoof Quiver
      message => "Here you go. Here is your bag back."
    },
    {
      required_handin => { 17202 => 1 }, #Item: Tiny Coin Purse
      result_item => 56827, #Item: Tiny Coin Purse Token
      message => "Here you go. Bring this token back to me when you would like your bag back."
    },
    {
      required_handin => { 56827 => 1 }, #Item: Tiny Coin Purse Token
      result_item => 17202, #Item: Tiny Coin Purse
      message => "Here you go. Here is your bag back."
    },
    {
      required_handin => { 17301 => 1 }, #Item: Travelers Pack
      result_item => 56837, #Item: Travelers Pack Token
      message => "Here you go. Bring this token back to me when you would like your bag back."
    },
    {
      required_handin => { 56837 => 1 }, #Item: Travelers Pack Token
      result_item => 17301, #Item: Travelers Pack
      message => "Here you go. Here is your bag back."
    },
    {
      required_handin => { 17300 => 1 }, #Item: Travelers Pouch
      result_item => 56836, #Item: Travelers Pouch Token
      message => "Here you go. Bring this token back to me when you would like your bag back."
    },
    {
      required_handin => { 56836 => 1 }, #Item: Travelers Pouch Token
      result_item => 17300, #Item: Travelers Pouch
      message => "Here you go. Here is your bag back."
    },
    {
      required_handin => { 17702 => 1 }, #Item: Treasure Hunter`s Satchel
      result_item => 56856, #Item: Treasure Hunter`s Satchel Token
      message => "Here you go. Bring this token back to me when you would like your bag back."
    },
    {
      required_handin => { 56856 => 1 }, #Item: Treasure Hunter`s Satchel Token
      result_item => 17702, #Item: Treasure Hunter`s Satchel
      message => "Here you go. Here is your bag back."
    },
    {
      required_handin => { 17705 => 1 }, #Item: Treasure Seekers Pack
      result_item => 56859, #Item: Treasure Seekers Pack Token
      message => "Here you go. Bring this token back to me when you would like your bag back."
    },
    {
      required_handin => { 56859 => 1 }, #Item: Treasure Seekers Pack Token
      result_item => 17705, #Item: Treasure Seekers Pack
      message => "Here you go. Here is your bag back."
    },
    {
      required_handin => { 92881 => 1 }, #Item: Troll Sewing Kit
      result_item => 56883, #Item: Troll Sewing Kit Token
      message => "Here you go. Bring this token back to me when you would like your bag back."
    },
    {
      required_handin => { 56883 => 1 }, #Item: Troll Sewing Kit Token
      result_item => 92881, #Item: Troll Sewing Kit
      message => "Here you go. Here is your bag back."
    },
    {
      required_handin => { 92882 => 1 }, #Item: Vale Sewing Kit
      result_item => 56884, #Item: Vale Sewing Kit Token
      message => "Here you go. Bring this token back to me when you would like your bag back."
    },
    {
      required_handin => { 56884 => 1 }, #Item: Vale Sewing Kit Token
      result_item => 92882, #Item: Vale Sewing Kit
      message => "Here you go. Here is your bag back."
    },
    {
      required_handin => { 17207 => 1 }, #Item: Very Large Coin Purse
      result_item => 56831, #Item: Very Large Coin Purse Token
      message => "Here you go. Bring this token back to me when you would like your bag back."
    },
    {
      required_handin => { 56831 => 1 }, #Item: Very Large Coin Purse Token
      result_item => 17207, #Item: Very Large Coin Purse
      message => "Here you go. Here is your bag back."
    },
    {
      required_handin => { 17812 => 1 }, #Item: Worn Vale Sewing Kit
      result_item => 51543, #Item: Worn Vale Sewing Kit Token
      message => "Here you go. Bring this token back to me when you would like your bag back."
    },
    {
      required_handin => { 51543 => 1 }, #Item: Worn Vale Sewing Kit Token
      result_item => 17812, #Item: Worn Vale Sewing Kit
      message => "Here you go. Here is your bag back."
    },
    {
      required_handin => { 17104 => 1 }, #Item: Xakra Runed Jar
      result_item => 56812, #Item: Xakra Runed Jar Token
      message => "Here you go. Bring this token back to me when you would like your bag back."
    },
    {
      required_handin => { 56812 => 1 }, #Item: Xakra Runed Jar Token
      result_item => 17104, #Item: Xakra Runed Jar
      message => "Here you go. Here is your bag back."
    }
  );

  foreach my $handin (@handin_requirements) {
    if (quest::handin($handin->{required_handin})) {
      quest::say($handin->{message}) if $handin->{message};
      quest::summonitem($handin->{result_item}) if $handin->{result_item};
      return;
    }
  }
}
#End of File zone: bazaar ID: 151004 -- Caerlyna