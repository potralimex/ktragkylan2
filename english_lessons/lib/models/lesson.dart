// models/lesson.dart
// Model dữ liệu cho mỗi bài học

class Lesson {
  final int id;
  final String title;
  final String description;
  final String content;
  final String thumbnailUrl;
  final String category;
  final String level; // Beginner, Intermediate, Advanced
  final int durationMinutes;

  const Lesson({
    required this.id,
    required this.title,
    required this.description,
    required this.content,
    required this.thumbnailUrl,
    required this.category,
    required this.level,
    required this.durationMinutes,
  });
}

// ─── Mock Data ───────────────────────────────────────────────────────────────

const List<Lesson> mockLessons = [
  Lesson(
    id: 1,
    title: 'Greetings & Introductions',
    description: 'Learn how to introduce yourself and greet people in English naturally.',
    content: '''Welcome to your first English lesson! In this lesson, you'll master the art of introductions and greetings — the foundation of every English conversation.

## 🗣️ Basic Greetings

**Formal Greetings:**
- "Good morning / Good afternoon / Good evening"
- "How do you do?" (very formal, British)
- "It's a pleasure to meet you."

**Informal Greetings:**
- "Hi! / Hey! / Hello!"
- "What's up?" / "How's it going?"
- "Long time no see!" (when meeting someone after a while)

## 👤 Introducing Yourself

**Full introduction:**
> "Hi, my name is Alex. I'm from Vietnam. I'm a software developer. It's great to meet you!"

**Short intro:**
> "Hey, I'm Alex. Nice to meet you!"

## 💬 Common Responses

| Someone says | You reply |
|---|---|
| "Nice to meet you" | "Nice to meet you too!" |
| "How are you?" | "I'm doing great, thanks!" |
| "What do you do?" | "I'm a student / teacher / engineer..." |

## 🎯 Practice Exercise

Try introducing yourself using this template:
*"Hello! My name is ___. I'm from ___. I'm a/an ___ and I love ___. Nice to meet you!"*

Remember: Confidence is key! Even if you make mistakes, keep smiling and keep talking. 😊''',
    thumbnailUrl: 'https://images.unsplash.com/photo-1516321318423-f06f85e504b3?w=800&q=80',
    category: 'Speaking',
    level: 'Beginner',
    durationMinutes: 15,
  ),
  Lesson(
    id: 2,
    title: 'Present Simple Tense',
    description: 'Master the most used tense in English for habits, facts, and routines.',
    content: '''The Present Simple is the most fundamental tense in English. Once you master this, you can describe your daily life, universal truths, and regular habits with confidence.

## 📌 When to Use Present Simple

1. **Daily routines & habits**
   - "I wake up at 7 AM every day."
   - "She drinks coffee every morning."

2. **Universal truths & facts**
   - "The sun rises in the east."
   - "Water boils at 100°C."

3. **Permanent situations**
   - "He lives in Hanoi."
   - "They work for Google."

## 🔧 Structure

**Positive:** Subject + base verb (he/she/it → add -s/-es)
> "I play tennis." / "She plays tennis."

**Negative:** Subject + do/does + not + base verb
> "I don't like spicy food." / "He doesn't eat meat."

**Question:** Do/Does + subject + base verb?
> "Do you speak English?" / "Does she like music?"

## ⚠️ Common Mistakes

❌ "She don't like it." → ✅ "She **doesn't** like it."
❌ "He go to school." → ✅ "He **goes** to school."
❌ "Do she work here?" → ✅ "**Does** she work here?"

## 🎯 Practice

Fill in the blanks:
1. "My sister ___ (study) English every night."
2. "They ___ (not / eat) breakfast."
3. "___ (you / work) on weekends?"

*Answers: studies / don't eat / Do you work*''',
    thumbnailUrl: 'https://images.unsplash.com/photo-1456513080510-7bf3a84b82f8?w=800&q=80',
    category: 'Grammar',
    level: 'Beginner',
    durationMinutes: 20,
  ),
  Lesson(
    id: 3,
    title: 'Travel English Essentials',
    description: 'Essential phrases and vocabulary for traveling in English-speaking countries.',
    content: '''Planning a trip abroad? This lesson gives you all the English tools you need to navigate airports, hotels, restaurants, and more with ease!

## ✈️ At the Airport

**Check-in:**
> "I'd like to check in for my flight to London."
> "Can I have a window seat, please?"
> "How many bags can I check?"

**At Security / Immigration:**
> "Here is my passport."
> "I'm here for tourism / business."
> "I'll be staying for two weeks."

## 🏨 At the Hotel

**Checking in:**
> "I have a reservation under the name..."
> "Could I get a room with a city view?"
> "What time is check-out?"

**Requesting services:**
> "Could you bring extra towels?"
> "Is breakfast included?"
> "I'd like a wake-up call at 7 AM."

## 🍽️ At a Restaurant

> "A table for two, please."
> "What do you recommend?"
> "I'm allergic to nuts."
> "Could I get the bill, please?"

## 🗺️ Asking for Directions

> "Excuse me, how do I get to the train station?"
> "Is it within walking distance?"
> "Could you show me on the map?"

## 🚨 Emergency Phrases

- "I need help!"
- "Please call an ambulance / the police."
- "I've lost my passport."
- "Where is the nearest hospital?"

## 🎯 Pro Tips

✅ Always carry a phrasebook or translation app as backup
✅ Speak slowly and clearly — most locals will appreciate the effort
✅ "Could you repeat that, please?" is your best friend!''',
    thumbnailUrl: 'https://images.unsplash.com/photo-1436491865332-7a61a109cc05?w=800&q=80',
    category: 'Vocabulary',
    level: 'Intermediate',
    durationMinutes: 25,
  ),
  Lesson(
    id: 4,
    title: 'Business Email Writing',
    description: 'Write professional emails in English that make a great impression.',
    content: '''In today's global workplace, writing clear and professional emails in English is an essential skill. This lesson covers everything from subject lines to sign-offs.

## 📧 Email Structure

**1. Subject Line**
Be clear and specific:
- ✅ "Meeting Request – Q3 Budget Review – Nov 15"
- ❌ "Meeting" or "Important"

**2. Salutation**
- Formal: "Dear Mr./Ms. [Last Name],"
- Semi-formal: "Dear [First Name],"
- Group: "Dear Team," / "To Whom It May Concern,"

**3. Opening Line**
- "I hope this email finds you well."
- "Thank you for your prompt response."
- "I am writing to inquire about..."

**4. Body**
Keep it concise, use paragraphs, and bullet points where appropriate.

**5. Closing**
- "Please let me know if you have any questions."
- "I look forward to hearing from you."
- "Thank you for your time and consideration."

**6. Sign-off**
- Formal: "Yours sincerely," / "Yours faithfully,"
- Semi-formal: "Best regards," / "Kind regards,"
- Informal: "Best," / "Thanks,"

## 📝 Sample Email

> **Subject:** Partnership Proposal – ABC Corp
>
> Dear Ms. Johnson,
>
> I hope this email finds you well. My name is Nguyen Van A, and I am the Business Development Manager at XYZ Company in Vietnam.
>
> I am writing to explore a potential partnership opportunity between our companies. We believe our complementary services could create significant value for both organizations.
>
> I would love to schedule a 30-minute call at your convenience to discuss this further. Please let me know your availability next week.
>
> Thank you for your time, and I look forward to your response.
>
> Best regards,
> Nguyen Van A

## ⚠️ Common Mistakes to Avoid

- Using "Dear Sir/Madam" when you know the name
- Overly long emails — get to the point
- Forgetting to proofread before sending
- Using ALL CAPS (it reads as shouting!)''',
    thumbnailUrl: 'https://images.unsplash.com/photo-1596526131083-e8c633c948d2?w=800&q=80',
    category: 'Writing',
    level: 'Intermediate',
    durationMinutes: 30,
  ),
  Lesson(
    id: 5,
    title: 'Idioms in Daily Conversation',
    description: 'Sound like a native speaker by mastering common English idioms.',
    content: '''Idioms are the secret sauce of natural English! They're expressions where the meaning isn't literal. Once you know them, your English will sound much more natural and fluent.

## 🌟 Top 20 Essential Idioms

### 💪 About Effort & Persistence
- **"Hit the nail on the head"** – to be exactly right
  > "You hit the nail on the head with that analysis!"
- **"Bite the bullet"** – to endure a painful situation
  > "Just bite the bullet and finish the report tonight."
- **"Go the extra mile"** – to do more than expected
  > "She always goes the extra mile for her students."

### 🤔 About Thinking & Understanding
- **"Wrap your head around"** – to understand something complex
  > "I can't wrap my head around quantum physics."
- **"See eye to eye"** – to agree with someone
  > "We don't always see eye to eye, but we respect each other."
- **"The ball is in your court"** – it's your decision/turn to act
  > "I've made my offer — the ball is in your court now."

### ⏰ About Time
- **"In the nick of time"** – just in time
  > "We caught the train in the nick of time!"
- **"Once in a blue moon"** – very rarely
  > "I eat fast food once in a blue moon."
- **"Beat around the bush"** – to avoid the main topic
  > "Stop beating around the bush — just tell me the truth!"

### 💰 About Money & Success
- **"Break the bank"** – to cost too much money
  > "A trip to Europe doesn't have to break the bank."
- **"Hit the jackpot"** – to have great success or luck
  > "She hit the jackpot with that business idea."

### 😊 About Feelings
- **"On cloud nine"** – extremely happy
  > "After his promotion, he was on cloud nine all week."
- **"Have butterflies in your stomach"** – to feel nervous
  > "I always have butterflies before a presentation."

## 🎯 Quick Quiz

Match the idiom to its meaning:
1. "Spill the beans" → a) to reveal a secret
2. "Cost an arm and a leg" → b) very expensive
3. "Under the weather" → c) feeling sick

*Answers: 1-a, 2-b, 3-c* ✅''',
    thumbnailUrl: 'https://images.unsplash.com/photo-1543269664-7eef42226a21?w=800&q=80',
    category: 'Speaking',
    level: 'Advanced',
    durationMinutes: 35,
  ),
  Lesson(
    id: 6,
    title: 'Listening Skills: News English',
    description: 'Improve your comprehension by learning to understand English news broadcasts.',
    content: '''News English can be challenging due to its fast pace and formal vocabulary. This lesson teaches you proven strategies to understand news broadcasts and improve your listening comprehension.

## 📻 Why News English is Challenging

- **Fast speech rate** – anchors speak ~180 words per minute
- **Formal vocabulary** – "amid mounting tensions" vs "because of growing problems"
- **Reduced speech** – "gonna", "wanna", "kinda"
- **Background noise** – reports from the field

## 🎧 Top Listening Strategies

### 1. Top-Down Processing
Before listening, activate your background knowledge:
- What do you already know about the topic?
- What vocabulary might be used?
- What's the likely structure?

### 2. Bottom-Up Processing
Focus on individual sounds and words:
- Listen for stressed words (they carry the meaning)
- Identify word boundaries
- Note linking sounds: "turn it off" → "tur-ni-toff"

### 3. The KWLH Method
| Know | Want to know | Learned | How to learn more |
|---|---|---|---|
| Write what you know | Write your questions | Fill in after listening | Next steps |

## 📺 Recommended Resources

**Beginner to Intermediate:**
- **VOA Learning English** (voanews.com/learningenglish) — slower pace, simple vocabulary
- **BBC Learning English** (bbc.co.uk/learningenglish)
- **CNN 10** — 10-minute daily news digest

**Intermediate to Advanced:**
- **NPR News Now** podcasts
- **BBC World Service**
- **The Guardian Podcasts**

## 🔑 Key News Vocabulary

| Formal (News) | Informal (Everyday) |
|---|---|
| "Amid" | "During / Because of" |
| "Surge" | "Big increase" |
| "Unveiled" | "Showed / Announced" |
| "Pledged" | "Promised" |
| "Clashed" | "Fought / Argued" |

## 🎯 Daily Practice Plan

1. **Morning (5 min):** Listen to CNN 10 or VOA
2. **Afternoon (10 min):** Shadowing — repeat what you heard
3. **Evening (5 min):** Write 3 new words you learned''',
    thumbnailUrl: 'https://images.unsplash.com/photo-1478737270239-2f02b77fc618?w=800&q=80',
    category: 'Listening',
    level: 'Intermediate',
    durationMinutes: 40,
  ),
];
