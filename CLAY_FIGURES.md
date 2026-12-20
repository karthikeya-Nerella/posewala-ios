# PoseWala Clay Figures — 500 unique (Men 220 / Women 220 / Couple 60)

Original clay-human renders, transparent PNGs in PoseWala/Assets.xcassets.
Generated as green-screen contact sheets, chroma-keyed, trimmed.

## Original 25
- coffee-walk — cap, overshirt, coffee cup, walking
- men-crossed-arms, men-hands-pocket, men-thinking, men-wave, men-lean, men-sitting
- men-couch-selfie, men-smiley-cap, men-walking-sunnies, men-coffee-lean, men-lean-phone, men-arms-up
- women-hand-hair, women-hip-pop, women-twirl, women-cafe-sit, women-mirror-selfie, women-walking-bag
- couple-hold-hands, couple-hug, couple-forehead, couple-shoulder-cuddle, couple-dance-spin, couple-selfie
- women-183 festive greeting, women-184 paper lantern, women-185 beach volleyball, women-186 beach umbrella dress, women-187 snorkel wetsuit, women-188 scuba gear (regenerated after a blocked sheet)

## clay-manifest-couple-base.md

# Clay manifest — couple base (couple-007 to couple-012)

Source sheet: `workspace/posewala-clay-sheets-couple/base/media-generation-contact-sheet-grid-exactly-3-c-0-186a5203-cf45-40a1-a335-420d9d776513.webp` (1792x1344, 3x2 grid, sliced in reading order, green-keyed, despilled, trimmed, thumbnailed to fit 560x900).

| Asset | Theme | Size |
|---|---|---|
| couple-007 | piggyback ride | 280x609 |
| couple-008 | dip dance pose | 487x576 |
| couple-009 | sitting picnic together | 560x392 |
| couple-010 | riding tandem bicycle pose | 523x546 |
| couple-011 | holding umbrella together | 372x630 |
| couple-012 | back-to-back arms crossed | 332x607 |

## clay-manifest-couple-n.md

# PoseWala clay manifest — couple-n (couple-013..couple-036)

Method: 4 contact sheets (3x2=6 cells each, 24 cells) in `~/workspace/posewala-clay-sheets-couple/n/` (sheet-1.webp .. sheet-4.webp). Sliced in reading order via PIL/numpy/scipy connected components assigned by cell centroid (preserves wide elements crossing cell borders, excludes neighbouring figures and small rain/flour speckles <400px), green-keyed (alpha 0 where G-max(R,B)>70, ramp 25..70, despill on greenish pixels), trimmed to alpha bbox, thumbnail max 560x900.

| Asset | Theme | Sheet | Cell (reading order) | Size | Status |
|---|---|---|---|---|---|
| couple-013 | wedding bride groom holding hands | sheet-1.webp | 1 | 451x614 | ok |
| couple-014 | wedding dip kiss pose tasteful | sheet-1.webp | 2 | 464x593 | ok |
| couple-015 | traditional Indian couple kurta saree namaste | sheet-1.webp | 3 | 390x617 | ok |
| couple-016 | holding diya together Diwali | sheet-1.webp | 4 | 472x584 | ok |
| couple-017 | Christmas sweater couple holding gift | sheet-1.webp | 5 | 292x606 | ok |
| couple-018 | New Year toast glasses | sheet-1.webp | 6 | 376x605 | ok |
| couple-019 | beach couple holding hands running | sheet-2.webp | 1 | 519x589 | ok |
| couple-020 | picnic sitting blanket | sheet-2.webp | 2 | 560x505 | ok |
| couple-021 | camping tent lantern couple | sheet-2.webp | 3 | 560x457 | ok |
| couple-022 | hiking couple backpacks | sheet-2.webp | 4 | 475x598 | ok |
| couple-023 | cycling tandem | sheet-2.webp | 5 | 512x567 | ok |
| couple-024 | kayaking together | sheet-2.webp | 6 | 560x385 | ok |
| couple-025 | dancing salsa | sheet-3.webp | 1 | 462x621 | ok |
| couple-026 | dancing ballroom | sheet-3.webp | 2 | 441x617 | ok |
| couple-027 | yoga partner pose | sheet-3.webp | 3 | 560x387 | ok |
| couple-028 | gym couple flex together | sheet-3.webp | 4 | 495x610 | ok |
| couple-029 | cooking together aprons | sheet-3.webp | 5 | 357x619 | ok |
| couple-030 | baking flour fight playful | sheet-3.webp | 6 | 548x604 | ok |
| couple-031 | painting wall together | sheet-4.webp | 1 | 467x628 | ok |
| couple-032 | gardening together | sheet-4.webp | 2 | 560x364 | ok |
| couple-033 | holding puppy together | sheet-4.webp | 3 | 274x594 | ok |
| couple-034 | holding kitten together | sheet-4.webp | 4 | 269x592 | ok |
| couple-035 | shopping bags couple | sheet-4.webp | 5 | 456x595 | ok |
| couple-036 | holding umbrella rain | sheet-4.webp | 6 | 343x622 | ok |

Total: 24/24 ok. Failures: 0.

## clay-manifest-couple-o.md

# Clay manifest — couple-o (couple-037 to couple-060)

4 contact sheets (3x2) in `~/workspace/posewala-clay-sheets-couple/o/`, sliced with PIL green-key, trimmed, thumbnail max 560x900, into `PoseWala/Assets.xcassets/couple-NNN.imageset`.

Note: task listed 25 themes for 24 slots; omitted the ambiguous 'lying picnic heads together top view standing?' theme so 'holding coffee cups cheers cafe' is couple-060.

| Asset | Theme | Size | Sheet |
|---|---|---|---|
| couple-037 | proposal kneeling ring | 487x555 | media-generation-contact-sheet-exactly-3-column-0-e5201c13-e7a8-4fb3-88c1-68af32150377.webp |
| couple-038 | bride groom bouquet walk | 460x570 | media-generation-contact-sheet-exactly-3-column-0-e5201c13-e7a8-4fb3-88c1-68af32150377.webp |
| couple-039 | holding hands jumping | 542x519 | media-generation-contact-sheet-exactly-3-column-0-e5201c13-e7a8-4fb3-88c1-68af32150377.webp |
| couple-040 | piggyback beach | 316x605 | media-generation-contact-sheet-exactly-3-column-0-e5201c13-e7a8-4fb3-88c1-68af32150377.webp |
| couple-041 | shoulder ride festival | 300x638 | media-generation-contact-sheet-exactly-3-column-0-e5201c13-e7a8-4fb3-88c1-68af32150377.webp |
| couple-042 | forehead kiss | 293x621 | media-generation-contact-sheet-exactly-3-column-0-e5201c13-e7a8-4fb3-88c1-68af32150377.webp |
| couple-043 | cheek kiss pose | 329x600 | media-generation-contact-sheet-exactly-3-column-0-8dc34fb5-849c-4947-9118-b6dbf94a3029.webp |
| couple-044 | nose-to-nose eskimo kiss | 322x588 | media-generation-contact-sheet-exactly-3-column-0-8dc34fb5-849c-4947-9118-b6dbf94a3029.webp |
| couple-045 | holding heart balloon | 367x649 | media-generation-contact-sheet-exactly-3-column-0-8dc34fb5-849c-4947-9118-b6dbf94a3029.webp |
| couple-046 | holding sparklers night | 452x633 | media-generation-contact-sheet-exactly-3-column-0-8dc34fb5-849c-4947-9118-b6dbf94a3029.webp |
| couple-047 | holding lantern sky | 400x586 | media-generation-contact-sheet-exactly-3-column-0-8dc34fb5-849c-4947-9118-b6dbf94a3029.webp |
| couple-048 | sitting bench cuddle | 446x647 | media-generation-contact-sheet-exactly-3-column-0-8dc34fb5-849c-4947-9118-b6dbf94a3029.webp |
| couple-049 | sitting swing together | 440x621 | media-generation-contact-sheet-exactly-3-column-0-fc7f330b-c76d-467c-976d-6ecf84683cf8.webp |
| couple-050 | sitting back to back reading | 560x409 | media-generation-contact-sheet-exactly-3-column-0-fc7f330b-c76d-467c-976d-6ecf84683cf8.webp |
| couple-051 | playing guitar serenade | 469x550 | media-generation-contact-sheet-exactly-3-column-0-fc7f330b-c76d-467c-976d-6ecf84683cf8.webp |
| couple-052 | dancing rain umbrella | 444x626 | media-generation-contact-sheet-exactly-3-column-0-fc7f330b-c76d-467c-976d-6ecf84683cf8.webp |
| couple-053 | snow couple holding small snowman | 406x541 | media-generation-contact-sheet-exactly-3-column-0-fc7f330b-c76d-467c-976d-6ecf84683cf8.webp |
| couple-054 | skiing couple | 447x586 | media-generation-contact-sheet-exactly-3-column-0-fc7f330b-c76d-467c-976d-6ecf84683cf8.webp |
| couple-055 | surfing couple boards | 560x578 | media-generation-contact-sheet-exactly-3-column-0-44a937a6-cbdd-408f-906c-c6747494fa4d.webp |
| couple-056 | holding surfboard together | 560x572 | media-generation-contact-sheet-exactly-3-column-0-44a937a6-cbdd-408f-906c-c6747494fa4d.webp |
| couple-057 | travel suitcase couple airport | 560x589 | media-generation-contact-sheet-exactly-3-column-0-44a937a6-cbdd-408f-906c-c6747494fa4d.webp |
| couple-058 | holding map together lost | 470x610 | media-generation-contact-sheet-exactly-3-column-0-44a937a6-cbdd-408f-906c-c6747494fa4d.webp |
| couple-059 | holding camera selfie tourist | 522x618 | media-generation-contact-sheet-exactly-3-column-0-44a937a6-cbdd-408f-906c-c6747494fa4d.webp |
| couple-060 | holding coffee cups cheers cafe | 441x622 | media-generation-contact-sheet-exactly-3-column-0-44a937a6-cbdd-408f-906c-c6747494fa4d.webp |

Verified: 24 assets (couple-037..couple-060).

## clay-manifest-men-a.md

# Clay manifest — men A (men-014 to men-037)

- men-014: hoodie hands in kangaroo pocket (209x630)
- men-015: denim jacket collar pop (250x631)
- men-016: white sneakers one foot on invisible step (306x624)
- men-017: backpack one strap (235x629)
- men-018: skateboard under arm (246x624)
- men-019: basketball hold (241x629)
- men-020: guitar hold (380x631)
- men-021: reading book standing (235x637)
- men-022: headphones around neck (227x639)
- men-023: peace sign (243x629)
- men-024: thumbs up (239x627)
- men-025: pointing at camera (218x629)
- men-026: adjusting watch (215x645)
- men-027: rolling sleeves (209x645)
- men-028: stretching arms overhead (202x648)
- men-029: tying shoe crouch (313x643)
- men-030: sitting cross-legged (362x640)
- men-031: sitting on invisible stool leaning elbows knees (284x651)
- men-032: walking looking back (332x626)
- men-033: jogging mid-stride (309x618)
- men-034: jumping fist pump (280x655)
- men-035: shrugging (393x619)
- men-036: clapping (205x627)
- men-037: holding umbrella (362x661)

## clay-manifest-men-b.md

# Clay manifest — men B (men-038 to men-061)

Dating-profile / smart looks. Generated via 4 contact sheets (3x2) in `workspace/posewala-clay-sheets-men/b/`, green-screen keyed, trimmed, max 520x900.

- men-038: suit blazer buttoning (206x641)
- men-039: suit hands in pockets (195x645)
- men-040: blazer over shoulder (221x643)
- men-041: dress shirt sleeves rolled holding coffee (205x642)
- men-042: turtleneck arms folded (183x646)
- men-043: leather jacket zip pull (209x645)
- men-044: sunglasses on head smiling (304x837)
- men-045: holding bouquet (328x838)
- men-046: leaning invisible wall one knee bent (287x824)
- men-047: sitting cafe table pose (347x706)
- men-048: standing holding phone to ear (258x818)
- men-049: checking phone smiling (241x813)
- men-050: holding camera (224x627)
- men-051: holding map travel pose (270x625)
- men-052: suitcase beside pose holding handle (292x628)
- men-053: airport walking with duffel (286x622)
- men-054: beach shirt open over tee (204x622)
- men-055: shorts flip-flops holding coconut drink (222x625)
- men-056: winter coat scarf (220x627)
- men-057: beanie winter pose (180x630)
- men-058: formal bowtie tuxedo (210x631)
- men-059: kurta traditional outfit (195x631)
- men-060: sherwani-inspired outfit (204x625)
- men-061: polo shirt golf swing pose (405x617)

## clay-manifest-men-c.md

# Clay manifest — men C (men-062 to men-085)

Fitness/sport themes. Generated as 4 contact sheets (3x2) in `workspace/posewala-clay-sheets-men/c/`, sliced in reading order, green-screen keyed, trimmed, max 520x900.

- men-062: gym tank flex biceps (313x590)
- men-063: dumbbells curl (293x590)
- men-064: push-up plank (520x257)
- men-065: squat pose (316x502)
- men-066: yoga tree pose (217x612)
- men-067: yoga warrior (520x483)
- men-068: running sprint start (520x398)
- men-069: cycling pose holding invisible bike (465x573)
- men-070: football/soccer kick (520x586)
- men-071: cricket bat swing (345x612)
- men-072: tennis serve (311x631)
- men-073: boxing guard (346x591)
- men-074: martial arts kick (490x538)
- men-075: swimming goggles cap (187x583)
- men-076: basketball jump shot (167x622)
- men-077: deadlift barbell (516x517)
- men-078: kettlebell hold (251x586)
- men-079: stretching hamstring (339x414)
- men-080: medal around neck thumbs up (284x610)
- men-081: trophy hold overhead (186x624)
- men-082: sweat towel over shoulder (280x597)
- men-083: water bottle drink (269x590)
- men-084: skipping rope (337x588)
- men-085: climbing pose (311x595)

## clay-manifest-men-d.md

# Clay manifest — men D (men-086 to men-109)

- men-086: mirror selfie gym (305x653)
- men-087: mirror selfie outfit check (270x640)
- men-088: selfie peace sign close stance (280x655)
- men-089: selfie wink point (250x640)
- men-090: holding ring light pose (314x641)
- men-091: vlogging holding camera selfie stick (424x638)
- men-092: laptop under arm work pose (229x657)
- men-093: holding tablet (239x653)
- men-094: gaming controller pose (306x638)
- men-095: holding popcorn movie pose (226x638)
- men-096: eating burger (225x637)
- men-097: holding pizza slice (277x636)
- men-098: chef apron holding pan (326x658)
- men-099: barista holding latte art cup (223x633)
- men-100: artist holding paintbrush palette (306x639)
- men-101: musician keyboard pose (461x638)
- men-102: DJ headphones one ear (392x627)
- men-103: dancing disco point (336x646)
- men-104: breakdance freeze (443x590)
- men-105: skateboard trick stance (482x580)
- men-106: fishing rod hold (442x602)
- men-107: camping backpack lantern (218x582)
- men-108: hiking stick mountain pose (266x593)
- men-109: holding binoculars (209x590)

## clay-manifest-men-e-couple.md

# Clay manifest — men-e + couple

## Men (men-110 to men-128)

| Asset | Theme | Size |
|---|---|---|
| men-110 | superhero hands on hips | 288x634 |
| men-111 | bowing namaste | 220x585 |
| men-112 | saluting | 259x627 |
| men-113 | blowing kiss | 231x611 |
| men-114 | heart hands | 240x636 |
| men-115 | finger heart | 223x614 |
| men-116 | dab pose | 359x602 |
| men-117 | moonwalk lean | 412x576 |
| men-118 | sitting reading newspaper | 384x484 |
| men-119 | lying side propped elbow | 520x171 |
| men-120 | kneeling proposal ring box | 346x536 |
| men-121 | holding puppy | 186x576 |
| men-122 | holding shopping bags | 398x635 |
| men-123 | pushing invisible shopping cart | 353x602 |
| men-124 | holding graduation cap gown | 224x634 |
| men-125 | doctor coat stethoscope | 219x634 |
| men-126 | engineer hard hat blueprint | 255x637 |
| men-127 | pilot uniform cap | 189x631 |
| men-128 | astronaut suit helmet under arm | 361x731 |

## Couple (couple-007 to couple-012)

PENDING: couple sheet not yet generated in this batch (image generation limit of 4 calls per response reached with the 4 men sheets). Themes queued: piggyback ride, dip dance pose, sitting picnic together, riding tandem bicycle pose, holding umbrella together, back-to-back arms crossed.

## clay-manifest-men-j.md

# PoseWala Clay Manifest — Men J (men-129..men-152)

Themes: streetwear variations 2. Generated as 4 contact sheets (3x2=6 each) in `workspace/posewala-clay-sheets-men/j/`, sliced in reading order, green-keyed (alpha 0 when green dominance >70, ramp 25–70, despilled), trimmed to bbox, thumbnail max 520x900.

| Asset | Theme | Source sheet | Size |
|---|---|---|---|
| men-129 | cargo pants hands pockets | media-generation-contact-sheet-grid-exactly-3-c-0-ea17ddc4-3f4d-466f-a11f-f1ca5c08e3fc.webp | 208x658 |
| men-130 | varsity jacket | media-generation-contact-sheet-grid-exactly-3-c-0-ea17ddc4-3f4d-466f-a11f-f1ca5c08e3fc.webp | 231x658 |
| men-131 | bomber jacket | media-generation-contact-sheet-grid-exactly-3-c-0-ea17ddc4-3f4d-466f-a11f-f1ca5c08e3fc.webp | 229x659 |
| men-132 | flannel shirt open | media-generation-contact-sheet-grid-exactly-3-c-0-ea17ddc4-3f4d-466f-a11f-f1ca5c08e3fc.webp | 227x656 |
| men-133 | graphic tee skateboard | media-generation-contact-sheet-grid-exactly-3-c-0-ea17ddc4-3f4d-466f-a11f-f1ca5c08e3fc.webp | 288x653 |
| men-134 | bucket hat | media-generation-contact-sheet-grid-exactly-3-c-0-ea17ddc4-3f4d-466f-a11f-f1ca5c08e3fc.webp | 205x653 |
| men-135 | snapback backwards | media-generation-contact-sheet-grid-exactly-3-c-0-e034b9fe-3946-4850-a46e-c0853fea417e.webp | 235x808 |
| men-136 | chain necklace pose | media-generation-contact-sheet-grid-exactly-3-c-0-e034b9fe-3946-4850-a46e-c0853fea417e.webp | 290x801 |
| men-137 | sneakers collection hold shoe | media-generation-contact-sheet-grid-exactly-3-c-0-e034b9fe-3946-4850-a46e-c0853fea417e.webp | 304x801 |
| men-138 | holding vinyl record | media-generation-contact-sheet-grid-exactly-3-c-0-e034b9fe-3946-4850-a46e-c0853fea417e.webp | 308x798 |
| men-139 | holding microphone singer | media-generation-contact-sheet-grid-exactly-3-c-0-e034b9fe-3946-4850-a46e-c0853fea417e.webp | 317x799 |
| men-140 | holding trumpet | media-generation-contact-sheet-grid-exactly-3-c-0-e034b9fe-3946-4850-a46e-c0853fea417e.webp | 317x792 |
| men-141 | holding violin | media-generation-contact-sheet-grid-exactly-3-c-0-e1b1fd6f-d984-48d8-9e98-de050137989e.webp | 316x593 |
| men-142 | holding drumsticks | media-generation-contact-sheet-grid-exactly-3-c-0-e1b1fd6f-d984-48d8-9e98-de050137989e.webp | 284x595 |
| men-143 | holding spray paint can graffiti pose | media-generation-contact-sheet-grid-exactly-3-c-0-e1b1fd6f-d984-48d8-9e98-de050137989e.webp | 263x586 |
| men-144 | holding basketball spinning finger | media-generation-contact-sheet-grid-exactly-3-c-0-e1b1fd6f-d984-48d8-9e98-de050137989e.webp | 241x602 |
| men-145 | holding football helmet | media-generation-contact-sheet-grid-exactly-3-c-0-e1b1fd6f-d984-48d8-9e98-de050137989e.webp | 256x596 |
| men-146 | holding baseball bat | media-generation-contact-sheet-grid-exactly-3-c-0-e1b1fd6f-d984-48d8-9e98-de050137989e.webp | 268x589 |
| men-147 | holding hockey stick | media-generation-contact-sheet-grid-exactly-3-c-0-9640bb6d-cbd7-46f7-817e-c19a1e509a53.webp | 229x635 |
| men-148 | holding surfboard | media-generation-contact-sheet-grid-exactly-3-c-0-9640bb6d-cbd7-46f7-817e-c19a1e509a53.webp | 310x626 |
| men-149 | holding snowboard | media-generation-contact-sheet-grid-exactly-3-c-0-9640bb6d-cbd7-46f7-817e-c19a1e509a53.webp | 285x620 |
| men-150 | holding ski poles | media-generation-contact-sheet-grid-exactly-3-c-0-9640bb6d-cbd7-46f7-817e-c19a1e509a53.webp | 346x620 |
| men-151 | holding golf club follow-through | media-generation-contact-sheet-grid-exactly-3-c-0-9640bb6d-cbd7-46f7-817e-c19a1e509a53.webp | 317x618 |
| men-152 | holding fishing trophy fish | media-generation-contact-sheet-grid-exactly-3-c-0-9640bb6d-cbd7-46f7-817e-c19a1e509a53.webp | 344x625 |

Total: 24/24

Failures: none

## clay-manifest-men-k.md

# Clay manifest — men K (men-153 to men-176)

- men-153: firefighter uniform hose (310x645)
- men-154: police uniform salute (275x637)
- men-155: chef tall hat whisk (257x638)
- men-156: waiter tray balance (320x650)
- men-157: bartender cocktail shaker (256x630)
- men-158: barber clippers (258x636)
- men-159: mechanic wrench overalls (296x634)
- men-160: construction vest drill (278x636)
- men-161: farmer holding pitchfork hat (264x632)
- men-162: fisherman net (375x626)
- men-163: sailor captain hat (213x629)
- men-164: soldier camouflage salute (287x625)
- men-165: knight armor sword shield clay (328x639)
- men-166: cowboy hat lasso (284x646)
- men-167: magician top hat wand (372x641)
- men-168: tasteful mime pose (317x610)
- men-169: Santa suit holding gift (292x620)
- men-170: superhero cape flying pose (520x523)
- men-171: vampire cape collar (515x755)
- men-172: pirate hat telescope (365x749)
- men-173: viking helmet axe shield (401x750)
- men-174: Roman gladiator (357x763)
- men-175: samurai-inspired robe katana (398x745)
- men-176: monk robe meditation sitting (513x518)

## clay-manifest-men-l.md

# Clay manifest — men-l (men-177 to men-200)

Themes: seasons/holidays/travel 2. Sheets in `workspace/posewala-clay-sheets-men/l/` (4 sheets, 3x2). Sliced PIL, green-keyed (alpha 0 where green dominance >70, ramp 20–70, despill), trimmed, thumbnailed to max 520x900.

| Asset | Theme | Size |
|---|---|---|
| men-177 | holding pumpkin Halloween | 327x796 |
| men-178 | ghost costume sheet pose | 468x750 |
| men-179 | holding small Christmas tree | 322x790 |
| men-180 | holding gift boxes stack | 324x789 |
| men-181 | New Year party hat confetti pose | 449x847 |
| men-182 | holding sparkler | 391x816 |
| men-183 | Diwali kurta holding diya lamp | 205x663 |
| men-184 | Holi white kurta color powder hands | 398x653 |
| men-185 | Eid sherwani greeting | 258x655 |
| men-186 | holding lantern festival | 298x643 |
| men-187 | beach volleyball serve | 327x646 |
| men-188 | holding beach umbrella and chair | 374x634 |
| men-189 | snorkeling fins mask | 451x613 |
| men-190 | scuba tank pose | 265x637 |
| men-191 | kayaking paddle | 520x419 |
| men-192 | rowing pose | 520x378 |
| men-193 | paragliding harness pose | 520x546 |
| men-194 | skydiving freefall pose | 520x253 |
| men-195 | hot air balloon basket holding ropes | 431x652 |
| men-196 | train conductor pose | 292x627 |
| men-197 | holding passport boarding pass | 325x600 |
| men-198 | sitting on suitcase | 332x580 |
| men-199 | holding globe | 240x615 |
| men-200 | holding Eiffel tower souvenir tourist | 321x639 |

Notes: men-179 Christmas tree rendered teal-blue to survive green key. men-192 rowing oar tip cropped at cell edge; men-193 paraglider lines cropped at top of cell; men-195 balloon envelope cropped at top (basket + ropes pose intact). No failures; all 24 generated.

## clay-manifest-men-m.md

# Clay manifest — men M (men-201 to men-220)

- men-201: holding trophy cup kiss (221x628)
- men-202: holding championship belt (349x656)
- men-203: holding Oscar-like statue (279x635)
- men-204: holding microphone stand rock pose (502x665)
- men-205: air guitar (432x666)
- men-206: holding saxophone (247x667)
- men-207: holding accordion (315x649)
- men-208: holding banjo (354x646)
- men-209: holding harmonica (227x646)
- men-210: beatbox pose (276x636)
- men-211: holding watering can garden (309x616)
- men-212: holding axe lumberjack flannel (318x644)
- men-213: holding saw carpenter (518x551)
- men-214: holding paint roller ladder pose (328x623)
- men-215: holding vacuum cleaner funny (502x557)
- men-216: ironing pose holding iron (418x569)
- men-217: holding laundry basket (295x593)
- men-218: holding broom sweeping dance (406x554)
- men-219: holding mop bucket (422x620)
- men-220: holding feather duster man cleaning pose (277x664)

Note: men-205 rendered holding a real electric guitar rather than air guitar.

## clay-manifest-women-f.md

# Clay manifest — women-f (women-007..women-042)

36 figures, 6 contact sheets (3x2) in `workspace/posewala-clay-sheets-women/f/`, sliced/keyed/trimmed/thumbnail max (520,900) into `PoseWala/Assets.xcassets/women-NNN.imageset/` (PNG + Contents.json). No blank/cut-off cells; no redos needed. Note: women-023 stool itself not rendered (seated legs-crossed pose intact).

| Asset | Theme |
|---|---|
| women-007 | sundress holding hat |
| women-008 | jeans white tee peace sign |
| women-009 | oversized sweater hug self |
| women-010 | denim jacket walking |
| women-011 | holding coffee both hands |
| women-012 | holding bouquet smile |
| women-013 | blowing kiss |
| women-014 | heart hands |
| women-015 | finger heart |
| women-016 | wink point camera |
| women-017 | sunglasses head tilt |
| women-018 | holding ice cream |
| women-019 | picnic sitting dress |
| women-020 | leaning invisible wall |
| women-021 | one leg bent against wall pose |
| women-022 | sitting cross-legged |
| women-023 | sitting stool legs crossed |
| women-024 | holding book |
| women-025 | holding shopping bags |
| women-026 | pushing sunglasses up |
| women-027 | hair flip mid-motion |
| women-028 | looking over shoulder |
| women-029 | arms overhead stretch |
| women-030 | jumping joy |
| women-031 | spinning skirt |
| women-032 | holding umbrella |
| women-033 | raincoat boots |
| women-034 | winter coat scarf beanie |
| women-035 | holding puppy |
| women-036 | holding cat |
| women-037 | picnic basket |
| women-038 | bicycle pose |
| women-039 | roller skates pose |
| women-040 | holding balloons |
| women-041 | birthday cake hold |
| women-042 | graduation gown cap throw pose |

Sheets (in order women-007-012, 013-018, 019-024, 025-030, 031-036, 037-042):
- media-generation-contact-sheet-grid-exactly-3-c-0-57e4c7ae-0b5e-4b30-b11a-34b1718719d6.webp
- media-generation-contact-sheet-grid-exactly-3-c-0-c66e1e5b-1361-46d9-be91-c0a595276f2b.webp
- media-generation-contact-sheet-grid-exactly-3-c-0-745859ce-8a26-4d57-ae2e-413af06c04e0.webp
- media-generation-contact-sheet-grid-exactly-3-c-0-187f2ca7-042a-4309-9e25-bc0421345f4a.webp
- media-generation-contact-sheet-grid-exactly-3-c-0-5242fb26-bd10-4364-8d47-e90356c64477.webp
- media-generation-contact-sheet-grid-exactly-3-c-0-b77ee258-a54e-45d7-8b72-dc2f85954101.webp

Verified: 36 imagesets women-007..women-042, each with PNG + Contents.json. Failures: none.

## clay-manifest-women-g.md

# Clay manifest — women G (043–078)

36 figures, 6 contact sheets (3x2) in `workspace/posewala-clay-sheets-women/g/` (sheet1-043-048.webp … sheet6-073-078.webp).
Sliced reading order, green-keyed (alpha 0 if g-max(r,b)>70, ramp 25–70, despill), trimmed, thumbnail ≤520x900.
Assets: `PoseWala/Assets.xcassets/women-NNN.imageset/women-NNN.png` + Contents.json (universal 1x).

| ID | Theme |
|---|---|
| women-043 | saree drape standing graceful |
| women-044 | saree twirl |
| women-045 | lehenga pose |
| women-046 | salwar kameez dupatta hold |
| women-047 | anarkali spin |
| women-048 | bridal-inspired gown bouquet |
| women-049 | evening gown red-carpet hand hip |
| women-050 | cocktail dress holding clutch |
| women-051 | blazer office pose laptop |
| women-052 | business suit arms crossed |
| women-053 | doctor coat stethoscope |
| women-054 | chef apron cupcake tray |
| women-055 | artist easel brush |
| women-056 | musician violin |
| women-057 | dancer ballet arabesque |
| women-058 | classical dance pose hands mudra |
| women-059 | flamenco dress pose |
| women-060 | kimono-inspired robe pose |
| women-061 | holding suitcase travel |
| women-062 | airport walking duffel |
| women-063 | holding map |
| women-064 | holding camera tourist |
| women-065 | binoculars safari |
| women-066 | beach dress holding sunhat |
| women-067 | swimsuit cover-up holding beach ball |
| women-068 | snorkel mask fins |
| women-069 | holding surfboard |
| women-070 | ski outfit poles |
| women-071 | hiking backpack stick |
| women-072 | camping lantern |
| women-073 | holding passport tickets |
| women-074 | sitting cafe croissant |
| women-075 | holding wine glass toast |
| women-076 | holding teacup elegant |
| women-077 | library holding stack books |
| women-078 | holding diploma scroll |

Notes: sheet1 wide skirts (044/045/047/048) touch cell edges — minor edge contact, figures intact; sheer fabric retains slight green tint after despill. No failures, no redos needed. Verified 36 imagesets via ls.

## clay-manifest-women-h.md

# Clay manifest — women H (women-079 … women-114)

Generated 2026-12-19 (America/Chicago) via media.image_gen contact sheets,
3 columns × 2 rows = 6 figures/sheet, 6 sheets, in batches of 4 + 2 calls.
Sheets saved in `~/workspace/posewala-clay-sheets-women/h/`.
Sliced with PIL in reading order; green key alpha 0 when green dominance
(G − max(R,B)) > 70, ramp 25…70, despill (G capped at max(R,B)), trimmed to
alpha bbox, thumbnail max (520, 900). Saved to
`PoseWala/Assets.xcassets/women-NNN.imageset/` (PNG + Contents.json, 1x universal).
Slicer: `~/workspace/posewala-clay-sheets-women/h/slice.py`.

## Sheets

| Sheet file | Range | Themes (reading order) |
|---|---|---|
| media-generation-…-b2b74808-….webp (1600×1600) | women-079…084 | gym leggings flex, dumbbells overhead, yoga tree, yoga warrior, yoga downward dog, pilates stretch |
| media-generation-…-51a56080-….webp (1792×1344) | women-085…090 | running stride, cycling pose, tennis serve, badminton smash, boxing gloves guard, martial arts kick |
| media-generation-…-3acf409c-….webp (1792×1344) | women-091…096 | swimming cap goggles, basketball hold, medal thumbs up, trophy overhead, mirror selfie gym, mirror selfie dress |
| media-generation-…-777c7459-….webp (1408×1760) | women-097…102 | selfie peace wink, tasteful pout point selfie, holding ring light vlog, selfie stick travel, holding phone video call wave, gaming headset controller |
| media-generation-…-f44d93fa-….webp (1792×1344) | women-103…108 | holding popcorn, eating noodles chopsticks, holding pizza slice, baking holding mixing bowl, gardening watering can, holding plant pot |
| media-generation-…-38998a45-….webp (1792×1344) | women-109…114 | painting wall roller, holding drill DIY, skateboard pose, rollerblades, ice skating spin, horse riding pose holding reins |

Full sheet filenames are in `~/workspace/posewala-clay-sheets-women/h/`
(prefix `media-generation-contact-sheet-grid-exactly-3-c-0-`).

## Figures

| Asset | Theme | Size (px) |
|---|---|---|
| women-079 | gym leggings flex (dumbbells at shoulder height) | 365×808 |
| women-080 | dumbbells overhead | 250×864 |
| women-081 | yoga tree | 317×801 |
| women-082 | yoga warrior | 519×575 |
| women-083 | yoga downward dog | 520×429 |
| women-084 | pilates stretch | 492×409 |
| women-085 | running stride | 304×575 |
| women-086 | cycling pose (clay bicycle) | 396×575 |
| women-087 | tennis serve | 292×623 |
| women-088 | badminton smash | 389×617 |
| women-089 | boxing gloves guard | 337×587 |
| women-090 | martial arts kick | 503×566 |
| women-091 | swimming cap goggles | 380×629 |
| women-092 | basketball hold | 257×642 |
| women-093 | medal thumbs up | 264×639 |
| women-094 | trophy overhead | 172×649 |
| women-095 | mirror selfie gym | 276×643 |
| women-096 | mirror selfie dress | 276×646 |
| women-097 | selfie peace wink | 344×841 |
| women-098 | tasteful pout point selfie | 344×843 |
| women-099 | holding ring light vlog | 395×836 |
| women-100 | selfie stick travel | 410×815 |
| women-101 | holding phone video call wave | 330×790 |
| women-102 | gaming headset controller | 352×777 |
| women-103 | holding popcorn | 237×631 |
| women-104 | eating noodles chopsticks | 236×627 |
| women-105 | holding pizza slice | 248×636 |
| women-106 | baking holding mixing bowl | 244×622 |
| women-107 | gardening watering can | 313×621 |
| women-108 | holding plant pot | 236×622 |
| women-109 | painting wall roller | 259×640 |
| women-110 | holding drill DIY | 292×620 |
| women-111 | skateboard pose | 450×614 |
| women-112 | rollerblades | 401×616 |
| women-113 | ice skating spin | 443×623 |
| women-114 | horse riding pose holding reins (clay horse) | 449×621 |

## Notes / failures

- Count verified: 36/36 imagesets (women-079…women-114), each containing
  exactly `women-NNN.png` + `Contents.json`; all RGBA.
- No generation failures, no redos needed.
- Sheet 1 (women-079…084) was not aligned to the exact half-height split:
  top-row feet crossed y=800 and warrior/downward-dog hands crossed the
  column boundary. Re-sliced that sheet with row split at the empty green
  band (y=930), 40px column overlap, and largest-connected-component cleanup
  to drop neighbour fragments. Final cells verified visually: complete
  figures, no shoe/hand fragments, no clipping.
- All 36 final figures visually checked on a maroon contact preview:
  correct theme per number, isolated, no green fringe, no text/labels.
- Minor: women-079 flex holds dumbbells (still distinct from women-080
  overhead press); women-087 tennis ball is small yellow-green and survived
  keying; women-094 trophy figure is narrower/smaller in frame than others.
- No ClayPose.swift edits, no zip, no publish (per task).

## clay-manifest-women-i.md

# PoseWala clay manifest — women-i (women-115..women-128)

Method: 3 contact sheets (3x2=6 cells each, 18 cells; first 14 in reading order used, last 4 of sheet 3 discarded) in `~/workspace/posewala-clay-sheets-women/i/` (sheet-1.webp, sheet-2.webp, sheet-3.webp). Sliced in reading order via PIL/numpy/scipy connected components assigned by cell centroid (preserves wide elements crossing cell borders, excludes neighbouring figures), green-keyed (alpha 0 where G-max(R,B)>70, ramp 25..70, despill on edge pixels), trimmed to alpha bbox, thumbnail max 520x900.

| Asset | Theme | Sheet | Cell (reading order) | Size | Status |
|---|---|---|---|---|---|
| women-115 | superhero hands on hips with cape | sheet-1.webp | 1 | 516x652 | ok |
| women-116 | namaste bow in saree | sheet-1.webp | 2 | 318x641 | ok |
| women-117 | saluting pilot uniform | sheet-1.webp | 3 | 276x651 | ok |
| women-118 | astronaut suit helmet under arm | sheet-1.webp | 4 | 309x641 | ok |
| women-119 | holding guitar | sheet-1.webp | 5 | 335x644 | ok |
| women-120 | DJ headphones | sheet-1.webp | 6 | 328x633 | ok |
| women-121 | disco dance point | sheet-2.webp | 1 | 317x642 | ok |
| women-122 | kneeling holding ring box surprise | sheet-2.webp | 2 | 380x596 | ok |
| women-123 | lying on side propped on elbow in dress | sheet-2.webp | 3 | 520x245 | ok |
| women-124 | sitting reading newspaper | sheet-2.webp | 4 | 471x571 | ok |
| women-125 | holding graduation cap | sheet-2.webp | 5 | 303x628 | ok |
| women-126 | holding shopping cart | sheet-2.webp | 6 | 442x603 | ok |
| women-127 | blowing bubbles with wand | sheet-3.webp | 1 | 363x617 | ok |
| women-128 | holding kite string looking up | sheet-3.webp | 2 | 267x590 | ok |

Total: 14/14 ok. Failures: 0.

## clay-manifest-women-j.md

# PoseWala clay manifest — women-j (women-129..women-152)

Method: 4 contact sheets (3x2=6 cells each, 24 cells) in `~/workspace/posewala-clay-sheets-women/j/` (sheet-1.webp..sheet-4.webp). Sliced in reading order via PIL/numpy/scipy connected components assigned by cell centroid (preserves wide elements crossing cell borders, excludes neighbouring figures; components <30px ignored), green-keyed (alpha 0 where G-max(R,B)>70, ramp 25..70, despill capping G at max(R,B) on green-dominant pixels), trimmed to alpha bbox, thumbnail max 520x900.

| Asset | Theme | Sheet | Cell (reading order) | Size | Status |
|---|---|---|---|---|---|
| women-129 | cargo pants crop top streetwear | sheet-1.webp | 1 | 234x667 | ok |
| women-130 | varsity jacket | sheet-1.webp | 2 | 242x664 | ok |
| women-131 | bomber jacket | sheet-1.webp | 3 | 261x666 | ok |
| women-132 | flannel shirt | sheet-1.webp | 4 | 228x644 | ok |
| women-133 | bucket hat peace sign | sheet-1.webp | 5 | 300x642 | ok |
| women-134 | snapback cap backwards pointing | sheet-1.webp | 6 | 290x637 | ok |
| women-135 | holding vinyl record | sheet-2.webp | 1 | 300x628 | ok |
| women-136 | holding microphone singer | sheet-2.webp | 2 | 342x623 | ok |
| women-137 | holding trumpet | sheet-2.webp | 3 | 336x617 | ok |
| women-138 | holding violin | sheet-2.webp | 4 | 360x597 | ok |
| women-139 | holding drumsticks | sheet-2.webp | 5 | 337x639 | ok |
| women-140 | graffiti spray can | sheet-2.webp | 6 | 366x593 | ok |
| women-141 | holding skateboard | sheet-3.webp | 1 | 367x844 | ok |
| women-142 | holding basketball | sheet-3.webp | 2 | 406x844 | ok |
| women-143 | holding soccer ball | sheet-3.webp | 3 | 335x847 | ok |
| women-144 | holding tennis racket | sheet-3.webp | 4 | 453x791 | ok |
| women-145 | holding surfboard | sheet-3.webp | 5 | 337x798 | ok |
| women-146 | holding snowboard | sheet-3.webp | 6 | 414x798 | ok |
| women-147 | holding ski poles | sheet-4.webp | 1 | 325x624 | ok |
| women-148 | holding golf club | sheet-4.webp | 2 | 413x616 | ok |
| women-149 | holding fishing rod | sheet-4.webp | 3 | 367x650 | ok |
| women-150 | holding vintage film camera | sheet-4.webp | 4 | 220x633 | ok |
| women-151 | holding instant camera selfie | sheet-4.webp | 5 | 326x630 | ok |
| women-152 | holding shopping bag luxury pose | sheet-4.webp | 6 | 289x638 | ok |

Total: 24/24 ok. Failures: 0.

## clay-manifest-women-k.md

# PoseWala clay manifest — women-k (women-153..women-176)

Method: 4 contact sheets (3x2=6 cells each, 24 figures) in `~/workspace/posewala-clay-sheets-women/k/` (sheet-1.webp .. sheet-4.webp). Sliced in reading order via PIL/numpy/scipy connected components assigned by cell centroid (preserves wide elements crossing cell borders, excludes neighbouring figures), green-keyed (alpha 0 where G-max(R,B)>70, ramp 25..70, despill on edge pixels), trimmed to alpha bbox, thumbnail max 520x900. Visually verified all 24 sheets figures match themes in order, head to shoes.

| Asset | Theme | Sheet | Cell (reading order) | Size | Status |
|---|---|---|---|---|---|
| women-153 | firefighter holding hose | sheet-1.webp | 1 | 352x617 | ok |
| women-154 | police salute | sheet-1.webp | 2 | 268x625 | ok |
| women-155 | chef holding whisk | sheet-1.webp | 3 | 297x627 | ok |
| women-156 | waitress holding tray | sheet-1.webp | 4 | 346x606 | ok |
| women-157 | bartender shaking shaker | sheet-1.webp | 5 | 252x611 | ok |
| women-158 | hairdresser scissors and dryer | sheet-1.webp | 6 | 346x614 | ok |
| women-159 | mechanic holding wrench | sheet-2.webp | 1 | 286x647 | ok |
| women-160 | construction vest holding drill | sheet-2.webp | 2 | 275x652 | ok |
| women-161 | farmer hat holding pitchfork | sheet-2.webp | 3 | 302x645 | ok |
| women-162 | sailor captain hands on hips | sheet-2.webp | 4 | 247x649 | ok |
| women-163 | soldier salute | sheet-2.webp | 5 | 252x648 | ok |
| women-164 | knight armor holding sword | sheet-2.webp | 6 | 250x647 | ok |
| women-165 | cowgirl hat swinging lasso | sheet-3.webp | 1 | 339x653 | ok |
| women-166 | magician top hat wand | sheet-3.webp | 2 | 317x651 | ok |
| women-167 | Santa dress holding gift | sheet-3.webp | 3 | 279x632 | ok |
| women-168 | superhero cape flying | sheet-3.webp | 4 | 520x516 | ok |
| women-169 | witch hat broom Halloween | sheet-3.webp | 5 | 389x630 | ok |
| women-170 | pirate hat telescope | sheet-3.webp | 6 | 311x630 | ok |
| women-171 | viking helmet shield | sheet-4.webp | 1 | 305x640 | ok |
| women-172 | Greek goddess robe laurel | sheet-4.webp | 2 | 277x646 | ok |
| women-173 | Egyptian-inspired costume | sheet-4.webp | 3 | 174x636 | ok |
| women-174 | geisha-inspired kimono fan | sheet-4.webp | 4 | 294x622 | ok |
| women-175 | flamenco dancer fan | sheet-4.webp | 5 | 404x637 | ok |
| women-176 | belly dance-inspired costume tasteful | sheet-4.webp | 6 | 306x629 | ok |

Total: 24/24 ok. Failures: 0.

## clay-manifest-women-l.md

# PoseWala clay manifest — women-l (women-177..women-200)

Method: 4 contact sheets requested (3x2=6 cells each) in `~/workspace/posewala-clay-sheets-women/l/`; sheet-1.webp, sheet-3.webp, sheet-4.webp generated. Sheet-2 (women-183..188) was blocked by the image tool's safety check and was not retried, per tool instruction. Sliced in reading order via PIL/numpy/scipy connected components assigned by cell centroid (preserves wide elements crossing cell borders, excludes neighbouring figures), green-keyed (alpha ramp on G-max(R,B) 25..70 weighted by G>120 so darker green props like the Christmas tree/globe survive), despill on edge pixels, trimmed to alpha bbox, thumbnail max 520x900.

| Asset | Theme | Sheet | Cell (reading order) | Size | Status |
|---|---|---|---|---|---|
| women-177 | holding pumpkin | sheet-1.webp | 1 | 326x657 | ok |
| women-178 | holding small Christmas tree | sheet-1.webp | 2 | 328x659 | ok |
| women-179 | gift boxes stack | sheet-1.webp | 3 | 315x652 | ok |
| women-180 | New Year party dress sparkler | sheet-1.webp | 4 | 343x654 | ok |
| women-181 | Diwali saree holding diya | sheet-1.webp | 5 | 355x638 | ok |
| women-182 | Holi white outfit color hands | sheet-1.webp | 6 | 430x639 | ok |
| women-183 | Eid outfit greeting | sheet-2.webp | - | - | BLOCKED - image tool safety check, not retried |
| women-184 | holding lantern | sheet-2.webp | - | - | BLOCKED - image tool safety check, not retried |
| women-185 | beach volleyball | sheet-2.webp | - | - | BLOCKED - image tool safety check, not retried |
| women-186 | beach umbrella | sheet-2.webp | - | - | BLOCKED - image tool safety check, not retried |
| women-187 | snorkel fins | sheet-2.webp | - | - | BLOCKED - image tool safety check, not retried |
| women-188 | scuba pose | sheet-2.webp | - | - | BLOCKED - image tool safety check, not retried |
| women-189 | kayak paddle | sheet-3.webp | 1 | 520x583 | ok |
| women-190 | rowing | sheet-3.webp | 2 | 520x409 | ok |
| women-191 | paraglide harness | sheet-3.webp | 3 | 418x664 | ok |
| women-192 | skydiving | sheet-3.webp | 4 | 520x324 | ok |
| women-193 | hot air balloon basket ropes | sheet-3.webp | 5 | 296x686 | ok |
| women-194 | holding passport | sheet-3.webp | 6 | 334x636 | ok |
| women-195 | sitting suitcase | sheet-4.webp | 1 | 402x662 | ok |
| women-196 | holding globe | sheet-4.webp | 2 | 364x662 | ok |
| women-197 | tourist holding mini tower souvenir | sheet-4.webp | 3 | 322x666 | ok |
| women-198 | holding train ticket travel hat scarf | sheet-4.webp | 4 | 348x666 | ok |
| women-199 | holding picnic basket blanket | sheet-4.webp | 5 | 403x670 | ok |
| women-200 | holding kite beach | sheet-4.webp | 6 | 485x660 | ok |

Total: 18/24 ok. Blocked/missing: 6 (women-183..women-188, sheet-2). No ClayPose/zip/publish done.

## clay-manifest-women-m.md

# PoseWala clay manifest — women-m (women-201..women-220)

Method: 4 contact sheets (3x2=6 cells each, 24 cells; first 20 in reading order used, last 4 of sheet 4 discarded) in `~/workspace/posewala-clay-sheets-women/m/` (sheet-1.webp .. sheet-4.webp). Sliced in reading order via PIL/numpy/scipy connected components assigned by cell centroid (preserves wide elements crossing cell borders, excludes neighbouring figures), green-keyed (alpha 0 where G-max(R,B)>70, ramp 25..70, despill on edge pixels), trimmed to alpha bbox, thumbnail max 520x900.

| Asset | Theme | Sheet | Cell (reading order) | Size | Status |
|---|---|---|---|---|---|
| women-201 | trophy kiss | sheet-1.webp | 1 | 368x628 | ok |
| women-202 | championship belt | sheet-1.webp | 2 | 348x625 | ok |
| women-203 | award statue hold | sheet-1.webp | 3 | 378x675 | ok |
| women-204 | microphone stand rock | sheet-1.webp | 4 | 462x594 | ok |
| women-205 | air guitar | sheet-1.webp | 5 | 385x608 | ok |
| women-206 | saxophone | sheet-1.webp | 6 | 322x605 | ok |
| women-207 | accordion | sheet-2.webp | 1 | 372x619 | ok |
| women-208 | banjo | sheet-2.webp | 2 | 426x616 | ok |
| women-209 | harmonica | sheet-2.webp | 3 | 273x618 | ok |
| women-210 | watering can garden | sheet-2.webp | 4 | 471x597 | ok |
| women-211 | lumberjack flannel axe | sheet-2.webp | 5 | 395x606 | ok |
| women-212 | carpenter saw | sheet-2.webp | 6 | 368x598 | ok |
| women-213 | paint roller | sheet-3.webp | 1 | 387x619 | ok |
| women-214 | vacuum funny dance | sheet-3.webp | 2 | 443x592 | ok |
| women-215 | ironing | sheet-3.webp | 3 | 444x599 | ok |
| women-216 | laundry basket | sheet-3.webp | 4 | 372x582 | ok |
| women-217 | broom dance | sheet-3.webp | 5 | 385x578 | ok |
| women-218 | mop bucket | sheet-3.webp | 6 | 520x549 | ok |
| women-219 | feather duster | sheet-4.webp | 1 | 280x663 | ok |
| women-220 | holding feather boa glam pose | sheet-4.webp | 2 | 279x635 | ok |

Total: 20/20 ok. Failures: 0.
