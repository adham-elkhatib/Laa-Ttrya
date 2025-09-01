import 'package:laa_ttrya/Data/Models/Scheduled%20Games/scheduled_games.model.dart';

List<ScheduledGames> scheduledGames = [];

List<String> addedToSchedule = [];

int selectedGate = 0;

List<String> attributes = [
  "Family",
  "Play Area",
  "Indoor",
  "Outdoor",
  "Kiddie Ride",
  "4D Experience",
  "Interactive Experience",
  "Big Thrill",
  "Parental Guidance",
  "Violent Content",
  "Water Ride",
];

// Map<ScheduledGames, bool> addedToSchedule = {
//   "Camp Viking": true,
//   "Penguin Air": true,
//   "Hollywood Theatre": true,
//   "Smurfberry Factory": true,
//   "Kung Fu Panda Unstoppable Awesomeness": true,
//   "Melman-Go-Round": true,
//   "Panem Aerial Tour": true,
//   "Mr. Ping's Noodle Fling": true,
//   "The Fountain of Dreams": true,
//   "The Swinging Viking": true,
//   "Smurf's Studio Tour": true,
//   "Shrek's Merry Fairy Tale Journey": true,
//   "Swamp Celebration": true,
//   "Madagascar Mad Pursuit": true,
//   "Smurf Village Express": true,
//   "Woodland Play Park": true,
//   "Dragon Gliders": true,
//   "Capitol Bullet Train": true,
//   "Now You See Me: High Roller": true,
//   "John Wick Open Contract": true,
//   "Flint’s Imagination Lab": true,
//   "Underworld 4D": true,
//   "Hotel Transylvania": true,
//   "Zombieland Blast-Off": true,
//   "The Green Hornet: High Speed Chase": true,
//   "Cloudy with A Chance of Meatballs: River Expedition": true,
//   "Ghostbusters – Battle for New York": true,
// };
