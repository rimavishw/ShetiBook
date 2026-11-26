// Extra crop information shown on the crop detail page.
// To edit: change the text inside the quotes. To add a new crop, copy one block
// and use the crop's name exactly as it appears in the app (for example "Maize").
// These are general guidelines for India. Exact dates, doses and varieties change
// with region, so farmers should confirm with a local Krishi Vigyan Kendra (KVK).
const cropExtraInfo = {
  Wheat: {
    facts: {
      "Sowing time": "Mid-October to November (rabi). Late sowing after mid-December reduces yield.",
      "Harvest time": "March to April, when the grains are hard and the straw turns golden.",
      "Duration": "About 120-150 days.",
      "Climate": "Cool weather while growing (10-25 C), warm and dry at ripening.",
      "Irrigation": "4-6 irrigations. The first one, about 20-25 days after sowing, is the most important.",
      "Fertilizer (approx.)": "About 120 kg N, 60 kg P2O5 and 40 kg K2O per hectare for irrigated wheat. Confirm with a soil test.",
      "Major states": "Uttar Pradesh, Punjab, Haryana, Madhya Pradesh, Rajasthan.",
      "Popular varieties": "HD-2967, HD-3086, PBW-343."
    },
    pests: "Aphids, termites",
    tips: [
      "Use certified seed and treat it before sowing to prevent smut.",
      "Sow on time. Late sowing lowers the yield.",
      "Do not let water stand in the field; drain extra water.",
      "Check for yellow rust in cool, humid weather and spray early."
    ]
  },
  Rice: {
    facts: {
      "Sowing time": "Nursery in May-June. Transplant seedlings in June-July with the monsoon (kharif).",
      "Harvest time": "October to November, when about 80% of the grains turn golden.",
      "Duration": "About 100-150 days depending on the variety.",
      "Climate": "Warm and humid (20-35 C) with plenty of rain.",
      "Irrigation": "Keep a thin layer of standing water (about 2-5 cm) for most of the growth. Drain the field about 10 days before harvest.",
      "Fertilizer (approx.)": "Roughly 100:50:50 kg N:P2O5:K2O per hectare for many varieties. Confirm with a soil test.",
      "Major states": "West Bengal, Uttar Pradesh, Punjab, Andhra Pradesh, Bihar.",
      "Popular varieties": "Pusa Basmati 1121, IR-64, MTU-1010, Swarna."
    },
    pests: "Stem borer, brown planthopper, leaf folder",
    tips: [
      "Transplant healthy seedlings that are about 20-25 days old.",
      "Remove weeds early, in the first 3-4 weeks.",
      "Avoid too much nitrogen fertilizer. It makes the crop more prone to blast.",
      "Use resistant varieties in areas where blast or blight is common."
    ]
  },
  Cotton: {
    facts: {
      "Sowing time": "April-May with irrigation in north India. June-July with monsoon rain in Maharashtra and central India.",
      "Harvest time": "October to January, in several pickings as the bolls open.",
      "Duration": "About 150-180 days.",
      "Climate": "Warm (21-30 C) with plenty of sunshine and a frost-free season.",
      "Irrigation": "Medium water need. Water at flowering and boll formation matters most. Avoid waterlogging.",
      "Fertilizer (approx.)": "Apply in split doses. The exact amount depends on the hybrid and a soil test.",
      "Major states": "Gujarat, Maharashtra, Telangana, Rajasthan, Madhya Pradesh.",
      "Popular varieties": "Bt cotton hybrids are the most widely grown."
    },
    pests: "Pink bollworm, whitefly, aphids, jassids",
    tips: [
      "Use recommended hybrid seed and keep the correct spacing so air can pass between plants.",
      "Check the field every week for pink bollworm and whitefly.",
      "Pick only fully opened, dry bolls and keep the picked cotton clean.",
      "Rotate with a different crop to reduce soil diseases such as wilt."
    ]
  },
  Tomato: {
    facts: {
      "Sowing time": "Raise seedlings in a nursery for 4-5 weeks, then transplant. Grown in kharif (Jun-Jul), rabi (Sep-Oct) and summer (Jan-Feb).",
      "Harvest time": "First picking about 60-90 days after transplanting. Pick every few days.",
      "Duration": "About 100-150 days including the picking period.",
      "Climate": "Best at 20-28 C. Flowers drop in very hot or very cold weather.",
      "Irrigation": "Light and regular watering. Drip irrigation saves water. Try not to wet the leaves.",
      "Fertilizer (approx.)": "Add well-rotted farmyard manure before planting and give NPK in split doses as per a soil test.",
      "Major states": "Andhra Pradesh, Madhya Pradesh, Karnataka, Gujarat.",
      "Popular varieties": "Pusa Ruby, Arka Vikas and many hybrids."
    },
    pests: "Fruit borer, whitefly, leaf miner",
    tips: [
      "Support plants with stakes so fruits do not touch the soil.",
      "Do not grow tomato after tomato, potato or brinjal in the same field.",
      "Use mulch to keep moisture steady and reduce weeds.",
      "Remove infected leaves early to slow blight and leaf curl."
    ]
  },
  Sugarcane: {
    facts: {
      "Sowing time": "Spring planting in February-March, autumn planting in September-October, and 'Adsali' planting in July-August in Maharashtra.",
      "Harvest time": "10-12 months after planting in north India, 12-18 months in Maharashtra and the south.",
      "Duration": "About 10-18 months.",
      "Climate": "Hot and humid (20-35 C) with good sunshine.",
      "Irrigation": "High water need. Irrigate regularly, especially during tillering and the grand growth stage. Drip irrigation can save a lot of water.",
      "Fertilizer (approx.)": "Heavy feeder. Apply organic manure and give nitrogen in split doses as per a soil test.",
      "Major states": "Uttar Pradesh, Maharashtra, Karnataka, Tamil Nadu, Gujarat.",
      "Popular varieties": "Co-0238, Co-86032, CoM-0265."
    },
    pests: "Early shoot borer, top borer, woolly aphid, whitefly",
    tips: [
      "Use healthy, disease-free setts (seed pieces) and treat them before planting.",
      "Earthing up and trash mulching help control weeds and save water.",
      "A ratoon crop (regrowth after harvest) can reduce the cost of the next season.",
      "Harvest at the right maturity to get the best sugar content."
    ]
  },
  Soybean: {
    facts: {
      "Sowing time": "Mid-June to early July, after the monsoon has set in (kharif).",
      "Harvest time": "September to October, when the leaves turn yellow and fall and the pods are dry.",
      "Duration": "About 90-110 days.",
      "Climate": "Warm (25-30 C) with moderate rainfall.",
      "Irrigation": "Mostly rainfed. Give protective irrigation in a long dry spell at flowering or pod filling.",
      "Fertilizer (approx.)": "Needs little nitrogen because the crop makes its own. Treat seed with Rhizobium culture and apply phosphorus as per a soil test.",
      "Major states": "Madhya Pradesh, Maharashtra, Rajasthan.",
      "Popular varieties": "JS-335, JS-95-60, MAUS-71."
    },
    pests: "Stem fly, girdle beetle, leaf-eating caterpillars",
    tips: [
      "Choose well-drained fields. Waterlogging harms the crop.",
      "Treat seed with Rhizobium culture and a fungicide before sowing.",
      "Keep the field weed-free in the first 30-40 days.",
      "Harvest on time to avoid pods bursting open and losing seed."
    ]
  },
  Onion: {
    facts: {
      "Sowing time": "Rabi: nursery in October-November, transplant in December-January. Kharif: transplant in July-August.",
      "Harvest time": "March to May for rabi onion, when the tops fall over and dry.",
      "Duration": "About 100-150 days.",
      "Climate": "Cool during leaf growth, warm and dry while the bulbs ripen.",
      "Irrigation": "Light and frequent irrigation. Stop 10-15 days before harvest.",
      "Fertilizer (approx.)": "Add compost or farmyard manure. Sulphur helps bulb quality. Give NPK as per a soil test.",
      "Major states": "Maharashtra, Karnataka, Madhya Pradesh, Gujarat.",
      "Popular varieties": "Bhima Super, Agrifound Dark Red, N-53."
    },
    pests: "Thrips, onion fly",
    tips: [
      "Remove weeds early because onion roots are shallow.",
      "Avoid waterlogging to prevent bulb rot.",
      "After harvest, dry bulbs in the field for 2-3 days, then in shade, before storing.",
      "Store in a well-ventilated place."
    ]
  },
  Potato: {
    facts: {
      "Sowing time": "October to November in the north Indian plains (rabi). Seed tubers are planted on ridges.",
      "Harvest time": "January to March, 2-3 weeks after the plants (vines) dry.",
      "Duration": "About 90-120 days.",
      "Climate": "Cool weather (15-25 C). Tuber formation slows when it gets too hot.",
      "Irrigation": "Keep the soil evenly moist. Stop irrigation about 10 days before harvest.",
      "Fertilizer (approx.)": "Heavy feeder. Apply farmyard manure and give NPK in split doses as per a soil test.",
      "Major states": "Uttar Pradesh, West Bengal, Bihar, Gujarat, Punjab.",
      "Popular varieties": "Kufri Jyoti, Kufri Pukhraj, Kufri Bahar."
    },
    pests: "Aphids, cutworms, potato tuber moth",
    tips: [
      "Use healthy, certified seed tubers.",
      "Do earthing up about 25-30 days after planting so tubers stay covered.",
      "Watch for late blight in cool, cloudy, humid weather and act early.",
      "Dry tubers in shade before storing."
    ]
  }
};
