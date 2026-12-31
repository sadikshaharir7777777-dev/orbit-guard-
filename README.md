SAFEORBIT – ORBIT GUARD (Version 0.5)
Team: নভোনাবিক | Team 20 (Secondary Group)
Event: BSCF National Astronomy Camp
Track: Track A (Web Application)
Reference Case: CDM-2026-884
1. Overview & Problem Statement
রাতের শিফটে থাকা একজন নতুন স্যাটেলাইট অপারেটর Meghna-Sat 1 স্যাটেলাইট পর্যবেক্ষণ করছেন। এ সময় একটি নিয়ন্ত্রণহীন রকেটের টুকরা (SL-16 DEB) কাছাকাছি চলে আসছে। অপারেটর যাতে দ্রুত বুঝতে পারেন ঝুঁকি কতটা, কী সিদ্ধান্ত নিতে হবে এবং কেন নিতে হবে—তা সহজ ও স্পষ্টভাবে দেখানোর জন্য Orbit Guard একটি ওয়েব-ভিত্তিক ডিসিশন-সাপোর্ট ড্যাশবোর্ড হিসেবে তৈরি করা হয়েছে।
2. Sample Case Data (CDM-2026-884)
টুলটিতে ডিফল্টভাবে নিচের মানগুলো যুক্ত করা আছে (প্রয়োজনে ইনপুট পরিবর্তন করে পরীক্ষা করা যায়):
তথ্য (Parameter)
মান (Value)
সহজ অর্থ
Satellite
Meghna-Sat 1
সুরক্ষিত স্যাটেলাইট
Debris Object
SL-16 DEB
নিয়ন্ত্রণহীন রকেটের টুকরা
Altitude
540 km
স্যাটেলাইটটির উচ্চতা
Debris Size
0.4 m (Guide ref: 0.8 m)
টুকরাটির আকার (ইনপুট থেকে পরিবর্তনযোগ্য)
TCA (Closest Approach)
26 hours
সবচেয়ে কাছে আসতে বাকি সময়
Miss Distance
420 m
অনুমান করা ফাঁক
Position Uncertainty
±650 m
হিসাবের ভুল হওয়ার সীমা (ফাঁকের চেয়েও বড়)
Collision Probability ($P_c$)
$8.5 \times 10^{-4}$ (0.00085)
প্রায় ১,১৭৫-এ ১ (১0,০০০-এ ১ সীমার চেয়ে বেশি)
Fresh Radar Update
5 hours
নতুন রাডার তথ্য আসার সময় (অনিশ্চয়তা কমাবে)
Burn Upload Deadline
14 hours
এর পরে সরানোর নির্দেশ পাঠানো যাবে না
Fuel Remaining
18%
একবার burn করলে আয়ু প্রায় ২ মাস কমে
Mission Pass
18 hours
বাংলাদেশের দক্ষিণে Flood-Mapping মিশন
3. Decision Logic & Outcomes
টুলটি মূলত নিচের নিয়মগুলোর ওপর ভিত্তি করে তিনটি সিদ্ধান্তের একটি সুপারিশ করে:
Monitor Only:
যদি $P_c < 1 \times 10^{-4}$ (১০,০০০-এ ১-এর কম) হয়, তবে স্যাটেলাইট না সরিয়ে শুধু নজর রাখা। (তবে $P_c > 1 \times 10^{-5}$ হলে সতর্কতা হিসেবে রিভিউ করতে বলা হয়)।
Prep & Wait for Fresh Radar:
যদি $P_c \ge 1 \times 10^{-4}$ হয় এবং নতুন রাডার তথ্য Burn Upload Deadline বা TCA-এর আগে আসে (radar > 0 && radar < min(burn, tca)), তবে বার্ন প্রস্তুত রেখে নতুন রাডার তথ্যের জন্য অপেক্ষা করা।
Immediate Avoidance Burn:
যদি $P_c \ge 1 \times 10^{-4}$ হয় এবং নতুন রাডার তথ্য সময়মতো না আসে, তবে অপারেটরের অনুমোদন নিয়ে ডেডলাইনের আগে বার্ন সম্পন্ন করা।
(বিশেষ ক্ষেত্র: ডেডলাইন বা TCA পার হয়ে গেলে সরাসরি অভিজ্ঞ অপারেটরদের জানানোর জন্য Escalate নির্দেশ দেখায়।)
4. Key Features
Interactive Orbital View (2D/3D Canvas): পৃথিবী, স্যাটেলাইট ও ডেব্রিসের ঘূর্ণায়মান ভিজ্যুয়ালাইজেশন। মাউস বা টাচ দিয়ে ক্যামেরা ঘোরানো এবং স্যাটেলাইট বা ডেব্রিসের অবস্থান পরিবর্তন করা যায়।
Live Countdowns: Burn Upload Deadline, Fresh Radar, Closest Approach (TCA) এবং Flood-Mapping Pass-এর রিয়েল-টাইম কাউন্টডাউন।
Risk Gauge & Why This Matters: লগারিদমিক স্কেলে ঝুঁকির মাত্রা, সিদ্ধান্তের পেছনের বৈজ্ঞানিক কারণ এবং জ্বালানি/মিশনের ওপর সম্ভাব্য প্রভাব।
Radar Update Simulator: ৫ ঘণ্টা পরের সম্ভাব্য দুটি পরিস্থিতি ("Radar says: safer" এবং "Radar says: worse") এক ক্লিকে পরীক্ষা করার সুবিধা।
Close-Approach Decision System: ডেব্রিস কাছে এলে বা Miss Distance ১,০০০ মিটারের কম হলে স্বয়ংক্রিয় সতর্কতা ও করণীয় ধাপসমূহ।
Operator Decision Log: অপারেটরের নাম, নোট ও বর্তমান সিদ্ধান্ত সংরক্ষণ (localStorage) এবং CSV ফাইল হিসেবে এক্সপোর্ট করার সুবিধা।
Past vs Current Mission State Comparison: পূর্বের সংরক্ষিত অবস্থা এবং বর্তমান লাইভ অবস্থার পাশাপাশি ৩ডি তুলনা ও পরিবর্তনের তালিকা।
Live Project File Generator: বর্তমান ডেটা ও অরবিটাল অবস্থানসহ একটি স্বতন্ত্র HTML স্ন্যাপশট ডাউনলোড করার সুবিধা।
5. How to Run
কোনো এক্সটার্নাল সার্ভার বা পেইড হোস্টিংয়ের প্রয়োজন নেই:
Orbit_Guard_v0.5.html ফাইলটি ডাউনলোড করুন।
যেকোনো আধুনিক ওয়েব ব্রাউজারে (Chrome, Edge, Safari, Firefox) ফাইলটি ওপেন করুন।
Alert inputs সেকশনে মান পরিবর্তন করে বা Radar update simulator ব্যবহার করে তাৎক্ষণিক ফলাফল দেখুন।
6. Assumptions & Limitations
Simulation Only: এটি একটি শিক্ষামূলক প্রোটোটাইপ; এতে কোনো লাইভ ডেটা (Live Data) ব্যবহার করা হয়নি এবং এটি বাস্তব স্যাটেলাইট অপারেশনের জন্য নয়।
No Orbital Mechanics Calculation: এটি প্রকৃত অরবিটাল ট্র্যাজেক্টরি, সংঘর্ষের জ্যামিতি, প্রয়োজনীয় Δv (burn size) বা নতুন কক্ষপথ হিসাব করে না।
Threshold Assumption: $1 \text{ in } 10,000$ ($10^{-4}$) একটি রেফারেন্স সীমা হিসেবে ধরা হয়েছে, যা সর্বজনীন নিয়ম নয়।
Visuals Not to Scale: অরবিটাল ভিউ এবং ডেব্রিসের অবস্থান শুধুমাত্র বোঝার সুবিধার জন্য তৈরি, এগুলো প্রকৃত স্কেলে নয়।
Final Responsibility: সিদ্ধান্ত গ্রহণের ক্ষেত্রে চূড়ান্ত দায়িত্ব মানুষের (অভিজ্ঞ অপারেটরদের)।
7. Technology Used
HTML5: কাঠামো ও ফর্ম ভ্যালিডেশন।
CSS3: ডার্ক স্পেস থিম, রেসপন্সিভ গ্রিড এবং ৩ডি তুলনামূলক কার্ড।
JavaScript (Vanilla): রিস্ক অ্যানালাইসিস লজিক, কাউন্টডাউন, ক্যানভাস অ্যানিমেশন, লোকাল স্টোরেজ ও ফাইল এক্সপোর্ট।
8. AI & Tools Disclosure
এই প্রজেক্টের প্রায় 60% কাজে AI সহায়তা নেওয়া হয়েছে।
ব্যবহৃত টুল: Claude, ChatGPT
AI-এর সহায়তার ক্ষেত্র: অল্টিটিউড ও ডেব্রিস সাইজ ইনপুট যোগ করা, কাউন্টডাউন টাইমার, সিদ্ধান্তের অপশন ও ব্যাখ্যামূলক টেক্সট, টিমের নাম যুক্ত করা, ডিসক্লোজার লেখা এবং কোডের বাগ ফিক্স করা।
9. Team & Presenters
Team Name: নভোনাবিক |Team 20 (Secondary Group)
Presenters 