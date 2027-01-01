String exerciseInsight(String name, {required bool hindi}) {
  final (en, hi) = switch (name) {
    'Single-Leg Standing Dumbbell Calf Raise' ||
    'Smith-Machine Standing Calf Raise' ||
    'Standing Calf Raise' ||
    'Standing Machine Calf Raise' ||
    'Straight-Knee Leg Press Calf Raise' => (
      'Watch heel height, not just the rep count. If the last five reps all stop below the first peak, log them as partials. A set of 15 may really be 10 full plus 5 short.',
      'पहली रेप में एड़ी जितनी ऊँची उठी थी, आखिरी पाँच में वहाँ तक नहीं पहुँची? 15 पूरी गिनने की जगह 10 पूरी और 5 अधूरी दर्ज करें।',
    ),
    '45° Leg Press' => (
      'A new seat angle can make the sled travel farther without adding knee bend. Compare the angle behind your knee at the bottom before calling it a deeper rep.',
      'सीट बदलने से स्लेड ज़्यादा चल सकती है जबकि घुटना उतना ही मुड़े। गहराई की तुलना नीचे घुटने के कोण से करें।',
    ),
    'Prone Lying Leg Curl' || 'Seated Leg Curl Machine' => (
      'Bending at the hip lengthens the hamstrings that cross both joints. In a 12-week study those muscles grew more with seated curls than lying curls. The short head, which crosses only the knee, showed no clear advantage.',
      'बैठने पर कूल्हे और घुटने दोनों से जुड़ी मांसपेशियाँ लंबी होती हैं। 12 हफ़्ते के अध्ययन में इनकी बढ़त लेटकर कर्ल करने से ज़्यादा थी। सिर्फ़ घुटने से जुड़े छोटे हिस्से में स्पष्ट अंतर नहीं था।',
    ),
    'Seated Leg Extension' || 'Single-Leg Extension' => (
      'Check the starting notch. A stop one hole higher can remove the first part of knee extension. Record it with the stack weight so a shorter start does not look like a strength gain.',
      'मशीन की शुरुआती सेटिंग एक खाँचा बदलने से घुटना कम मुड़ी स्थिति से शुरू हो सकता है। वज़न के साथ खाँचा भी लिखें ताकि छोटी रेप को ताकत की बढ़त न समझें।',
    ),
    'Barbell Glute Bridge' || 'Barbell Hip Thrust' || 'Single-Leg Barbell Hip Thrust' || 'Smith Hip Thrust' => (
      'Film the final inch from the side. If the bar keeps rising after your thighs and torso line up, check whether your ribs are lifting. More bar travel need not mean more hip extension.',
      'बगल से आखिरी हिस्सा देखें। जाँघ और धड़ एक सीध में आने के बाद भी बार ऊपर जाए तो पसलियाँ देखें। अतिरिक्त ऊँचाई कमर मोड़ने से आ सकती है।',
    ),
    'Barbell Step-Up' || 'Dumbbell Step-Up' => (
      'Watch the trailing ankle in slow motion. If the heel springs up before the front knee opens, the floor leg is launching the rep. A lower box can make the working leg do more.',
      'पीछे की एड़ी आगे का घुटना खुलने से पहले उछले तो नीचे वाला पैर धक्का दे रहा है। कम ऊँचाई का बॉक्स ऊपर वाले पैर का काम बढ़ा सकता है।',
    ),
    'Barbell Sumo Deadlift' => (
      'Compare the frame before you pull with the instant the plates lift. If your hips shoot up while the bar stays down, your actual pulling position is higher than your setup suggests.',
      'खींचने से पहले और प्लेट उठते समय कूल्हों की ऊँचाई देखें। बार ज़मीन पर रहते ही कूल्हे उठ जाएँ तो असली खिंचाव आपकी शुरुआती स्थिति से ऊपर शुरू होता है।',
    ),
    'Barbell Romanian Deadlift' || 'Dumbbell Romanian Deadlift' || 'Dumbbell Stiff-Leg Deadlift' => (
      'Extra knee bend near the bottom lets the weight descend while shortening the hamstrings at the knee. Compare where your hips stop moving back, not how close the weight gets to the floor.',
      'नीचे घुटने और मोड़ने से वज़न नीचे जाता है पर हैमस्ट्रिंग घुटने की ओर से छोटी होती है। देखें कूल्हे कब पीछे जाना बंद करते हैं।',
    ),
    '45° Back Extension' || 'Cable Pull-Through' || 'Cable Standing Hip Extension' => (
      'Trace the line of resistance past your hip. The farther that line passes from the joint, the more turning force the same load creates. The hardest point can move when you change the cable angle or body position.',
      'खींचने की दिशा में एक रेखा सोचें। कूल्हे से उसकी लम्बवत दूरी जितनी बढ़ेगी, उतना ही ज़ोर लगेगा। केबल या शरीर का कोण बदलने से कठिन हिस्सा बदल सकता है।',
    ),
    'Curtsey Squat' || 'Dumbbell Bulgarian Split Squat' || 'Dumbbell Reverse Lunge' || 'Walking Dumbbell Lunge' => (
      'The same stride can load the front leg differently. A small forward torso lean generally shifts more demand toward the hip. Compare torso angles before judging which side is stronger.',
      'कदम की दूरी समान हो तब भी धड़ थोड़ा आगे झुकाने से कूल्हे का काम बढ़ सकता है। दोनों पैरों की ताकत की तुलना से पहले धड़ का कोण देखें।',
    ),
    'Paused Back Squat' => (
      'Start timing the pause when the hips stop descending. Counting the last slow inch as part of the hold can turn a two-second pause into one.',
      'समय तब गिनें जब कूल्हे नीचे जाना बंद करें। आखिरी धीमे हिस्से को गिनने से दो सेकंड का ठहराव एक सेकंड का रह सकता है।',
    ),
    'Dumbbell Goblet Squat' ||
    'Front Squat' ||
    'Hack Squat Machine' ||
    'High-Bar Barbell Back Squat' ||
    'Smith Machine Squat' => (
      'At equal depth, compare how far the knees travel forward and hips travel back. A heavier set with more hip travel may reflect a shift toward the hips rather than stronger quads.',
      'समान गहराई पर घुटनों और कूल्हों की दूरी देखें। भारी सेट में कूल्हे और पीछे जाएँ तो बढ़ा वज़न जाँघ के बजाय कूल्हे की मदद से उठ सकता है।',
    ),
    'Side Bridge Hip Abduction' => (
      'Both hips work here. The lower side holds the pelvis up while the upper leg moves. If the waist drops first, the support side may be ending the set.',
      'दोनों कूल्हे काम करते हैं। नीचे वाला शरीर थामता है और ऊपर वाला पैर उठाता है। कमर पहले झुके तो थकान नीचे वाले हिस्से में हो सकती है।',
    ),
    'Seated Hip Abduction Machine' || 'Seated Hip Adduction Machine' => (
      'Listen for the plates touching between reps. If they settle before your legs finish returning, the last few degrees are unloaded. Compare the start setting before increasing weight.',
      'वापसी में पैरों के रुकने से पहले प्लेटें टिक जाएँ तो आखिरी हिस्से में भार हट जाता है। वज़न बढ़ाने से पहले शुरुआती सेटिंग जाँचें।',
    ),
    'Cable Pallof Press' => (
      'Moving farther from the stack does not automatically add resistance. At the same weight, how far you reach forward changes the twisting force. Match your reach on both sides.',
      'मशीन से दूर खड़े होने पर अपने आप भार नहीं बढ़ता। हाथ कितने आगे हैं इससे घुमाव का ज़ोर बदलता है। दोनों तरफ़ दूरी बराबर रखें।',
    ),
    'Cable Torso Rotation' => (
      'If your hands sweep farther but your sternum turns the same amount, the extra arc comes from your arms. Compare the direction your chest faces at each end.',
      'हाथ ज़्यादा दूर जाएँ पर छाती उतनी ही घूमे तो अतिरिक्त दूरी बाँहों से आई है। दोनों सिरों पर छाती की दिशा देखें।',
    ),
    'Dead Bug' || 'Kneeling Ab Wheel Rollout' || 'Weighted Front Plank' => (
      'Watch the space between the lower ribs and pelvis on the last breath. If it opens only when you inhale, the first loss of control may be invisible during a breath hold.',
      'आखिरी साँस में पसलियों और कूल्हों का फ़ासला देखें। अगर साँस अंदर लेते ही बढ़ता है तो साँस रोकने पर यह बदलाव छिप सकता है।',
    ),
    'Hanging Knee Raise' || 'Hanging Leg Raise' => (
      'Lifting straight legs increases leverage, but the thigh can rise without the pelvis curling. Check whether your belt buckle rolls toward your ribs before progressing from bent knees.',
      'सीधे पैर उठाना कठिन है, लेकिन जाँघ उठने पर भी कूल्हा स्थिर रह सकता है। घुटने सीधे करने से पहले देखें कि बेल्ट का बकल पसलियों की ओर घूमता है या नहीं।',
    ),
    'Kneeling Rope Cable Crunch' || 'Weighted Decline Bench Crunch' => (
      'A longer arc can come entirely from the hips. Compare the gap between your lowest ribs and belt at the finish. If it stays constant, the extra travel is doing little for spinal flexion.',
      'अतिरिक्त दूरी सिर्फ़ कूल्हे मोड़ने से आ सकती है। अंत में पसलियों और बेल्ट का फ़ासला समान रहे तो रीढ़ का मोड़ खास नहीं बढ़ा।',
    ),
    'Cable Preacher Curl' || 'EZ-Bar Preacher Curl' || 'Machine Preacher Curl' => (
      'A preacher pad fixes your upper arm, not the resistance curve. With a free weight the elbow works hardest against gravity when the forearm is horizontal. A cable or machine can shift that point.',
      'पैड बाँह को टिकाता है। खुले वज़न में अग्रबाँह ज़मीन के समानांतर हो तो कोहनी पर घुमाव का ज़ोर सबसे अधिक होता है। केबल या मशीन में यह बिंदु बदल सकता है।',
    ),
    '45° Incline Dumbbell Curl' ||
    'Alternating Dumbbell Hammer Curl' ||
    'Bayesian Behind-the-Back Cable Curl' ||
    'Seated Incline Hammer Curl' => (
      'A stretched biceps can still have little resistance at the elbow. When your forearm lines up with the pull, leverage falls. Compare the cable direction with the vertical pull of a dumbbell.',
      'बाइसेप्स में खिंचाव के बावजूद कोहनी पर भार कम हो सकता है। अग्रबाँह खिंचाव की दिशा में आते ही घुमाव का ज़ोर घटता है। केबल की दिशा की तुलना डम्बल के सीधे नीचे खिंचाव से करें।',
    ),
    '15° Low-Incline Dumbbell Bench Press' ||
    '30° Incline Barbell Bench Press' ||
    '30° Incline Dumbbell Press' ||
    'Low-Incline Smith Machine Press' => (
      'The bench dial measures the pad, not your chest. A bigger arch flattens your torso relative to the floor. Compare side views before deciding whether 15° or 30° feels better for your upper chest.',
      'बेंच का अंक पैड का कोण है। कमर की मेहराब बढ़े तो छाती ज़्यादा सपाट हो जाती है। ऊपरी छाती के लिए 15° और 30° की तुलना बगल से भी करें।',
    ),
    'Dual-Cable Cross-Body Lateral Raise' ||
    'Leaning Cable Lateral Raise' ||
    'Leaning Dumbbell Lateral Raise' ||
    'Machine Lateral Raise' ||
    'Single-Arm Cable Lateral Raise' ||
    'Standing Cable Lateral Raise' ||
    'Standing Dumbbell Lateral Raise' => (
      'With a dumbbell, the pull is vertical. A low cable pulling across your body can load the first few degrees more. Check the angle between your arm and the pull at the bottom.',
      'डम्बल सीधा नीचे खींचता है। शरीर के पार खींचने वाली निचली केबल शुरुआत में ज़्यादा भार दे सकती है। नीचे बाँह और खिंचाव का कोण देखें।',
    ),
    'Dual-Cable Rear Delt Reverse Fly' ||
    'High-Pulley Cable Rope Face Pull' ||
    'Incline Bench Chest-Supported Rear Fly' ||
    'Machine Reverse Pec Deck Fly' => (
      'Watch your upper arm relative to your ribs. If it stops moving while your hands keep going, shoulder blade movement or elbow bend is finishing the rep. That extra distance alone says little about rear delt work.',
      'पसलियों के सापेक्ष ऊपरी बाँह देखें। वह रुक जाए और हाथ चलते रहें तो बाकी दूरी कंधे की हड्डी या कोहनी से आती है। इससे पीछे के कंधे का काम बढ़ना तय नहीं है।',
    ),
    'Bent-Forward Cable Crossover' ||
    'Horizontal Cable Fly' ||
    'Pec Deck Machine Fly' ||
    'Seated Cable Chest Fly (Low-to-High)' => (
      'Hands touching is a poor measure of chest range. Two reps can finish with the hands together and very different elbow positions. Compare how far the upper arms come across the chest.',
      'हाथ दोनों बार मिल सकते हैं जबकि कोहनियाँ अलग जगह हों। छाती की हरकत के लिए देखें कि ऊपरी बाँहें छाती के सामने कितनी आईं।',
    ),
    'Bent-Over Barbell Row' ||
    'Chest-Supported Dumbbell Row' ||
    'Chest-Supported Plate-Loaded Row' ||
    'Chest-Supported T-Bar Row' ||
    'Incline Bench Dumbbell Row' ||
    'Seated Cable Row (Neutral Handle)' ||
    'Single-Arm Dumbbell Row' ||
    'Wide-Grip Seated Cable Row' => (
      'If the handle reaches your torso but your elbows finish farther forward than before, check your wrists and torso angle. A shorter shoulder movement can hide behind the same handle travel.',
      'हैंडल धड़ तक पहुँचे लेकिन कोहनियाँ पहले से आगे रुकें तो कलाई और धड़ का कोण देखें। हैंडल की समान दूरी कंधे की छोटी हरकत छिपा सकती है।',
    ),
    'Assisted Pull-Up' => (
      'Track body weight minus assistance on the same machine. At 80 kg with 25 kg assistance and 75 kg with 20 kg assistance, the nominal load is 55 kg both times.',
      'एक मशीन पर शरीर के वज़न से सहायता घटाएँ। 80 किलो पर 25 किलो मदद और 75 किलो पर 20 किलो मदद में दोनों बार लगभग 55 किलो उठता है।',
    ),
    'Weighted Chin-Up' || 'Weighted Pull-Up' => (
      'During a cut, a heavier belt can hide an unchanged total load. At 80 kg plus 10 kg and 75 kg plus 15 kg you lift roughly the same mass. Compare reps at both totals.',
      'वज़न घटाते समय बेल्ट पर ज़्यादा प्लेट लगना भ्रामक हो सकता है। 80 के साथ 10 और 75 के साथ 15 किलो में कुल भार लगभग बराबर है। रेप्स भी देखें।',
    ),
    'Close-Grip V-Bar Lat Pulldown' ||
    'Neutral-Grip Lat Pulldown' ||
    'Single-Arm Cable Lat Pulldown' ||
    'Supinated Lat Pulldown' ||
    'Wide-Pronated Lat Pulldown' => (
      'Check the top rep after a grip change. A wider grip can shorten handle travel even if your elbows move through a useful arc. Compare elbow position relative to your ribs, not the bar alone.',
      'पकड़ चौड़ी करने से हैंडल की दूरी घट सकती है। सिर्फ़ बार की जगह पसलियों के सापेक्ष कोहनी की शुरुआत और अंत देखें।',
    ),
    'Straight-Arm Cable Lat Pullover' => (
      'If the cable points straight along your arms at the top, it creates little turning force at the shoulder. Taking a small step back can change the load there without moving the pin.',
      'ऊपर केबल बाँहों की सीध में हो तो कंधे पर घुमाव का ज़ोर कम होता है। पिन बदले बिना थोड़ा पीछे हटने से वहाँ भार बदल सकता है।',
    ),
    'Cable Rope Triceps Pushdown' ||
    'Incline Dumbbell Overhead Extension' ||
    'Overhead Cable Rope Triceps Extension' ||
    'Seated EZ-Bar Overhead French Press' ||
    'Single-Arm Cable Triceps Extension' ||
    'Single-Arm Overhead Cable Triceps Extension' => (
      'The long head of the triceps crosses the shoulder. Raising the upper arm overhead lengthens it, so a lighter overhead set can challenge it differently from a heavier pushdown.',
      'ट्राइसेप्स का लंबा हिस्सा कंधे से भी जुड़ा है। बाँह सिर के ऊपर ले जाने पर वह लंबा होता है। इसलिए हल्का ओवरहेड सेट भारी पुशडाउन से अलग चुनौती देता है।',
    ),
    'Deep Push-Up' || 'Feet-Elevated Push-Up' => (
      'Changing hand height changes how much body weight your hands support. If you add handles for depth, record their height too. A deeper rep can also be a lighter one.',
      'हाथों की ऊँचाई से उन पर आने वाला भार बदलता है। गहराई के लिए हैंडल लगाएँ तो ऊँचाई भी लिखें। गहरी रेप हल्की भी हो सकती है।',
    ),
    'Weighted Chest Dip' => (
      'A swinging plate can carry you through part of a dip. Pause until the chain hangs still before the first rep and compare how the bottom feels at the same depth.',
      'झूलती प्लेट डिप के कुछ हिस्से में मदद कर सकती है। पहली रेप से पहले चेन स्थिर होने दें और समान गहराई पर अंतर देखें।',
    ),
    'Close-Grip Barbell Bench Press' ||
    'Converging Machine Chest Press' ||
    'Flat Barbell Bench Press' ||
    'Flat Dumbbell Bench Press' => (
      'Check the bottom from the front and side. A wrist can look stacked over the elbow from one angle and sit well ahead of it from the other. That offset changes the turning force at the elbow.',
      'नीचे कलाई और कोहनी को सामने और बगल दोनों से देखें। एक तरफ़ से सीध दिख सकती है जबकि दूसरी से फ़ासला हो। इससे कोहनी पर घुमाव का ज़ोर बदलता है।',
    ),
    'Seated Dumbbell Overhead Press' ||
    'Seated Machine Shoulder Press' ||
    'Single-Arm Dumbbell Overhead Press' ||
    'Standing Barbell Overhead Press' => (
      'Compare torso angle at the start and at the sticking point. If you lean back only there, you are briefly turning an overhead press into an incline press. Check that before adding weight.',
      'शुरुआत और सबसे कठिन हिस्से में धड़ का कोण देखें। सिर्फ़ वहीं पीछे झुकें तो कुछ पल के लिए ओवरहेड प्रेस इंक्लाइन प्रेस जैसा हो जाता है।',
    ),
    _ => (
      'If your range shrinks as you tire, compare only reps with the same range.',
      'थकने पर दूरी घटे तो केवल एक जैसी दूरी वाले रेप्स की तुलना करें।',
    ),
  };
  return hindi ? hi : en;
}
