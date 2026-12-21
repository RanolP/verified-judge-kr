import VerifiedJudgeKr.Crim.DrunkDriving

/-!
# 음주운전·음주측정거부 보정용 판례 (2000~2014년 선고)

`scripts/dui44/calibration.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.Crim.DrunkDriving.Calibration

open Verdict

/-- 99도5210-1 (선고 20000421). 피고인은 음주운전 상당한 이유가 있는 상태에서 40여 분간 여러 차례 빨대를 물고 숨을 부는 시늉만 하여 측정수치가 나타나지 않게 하였다. 이는 실질적 측정불응으로 음주측정불응죄가 성립하고, 그 후 혈액채취를 요구하였더라도 이미 성립한 죄에 영향이 없다. 유죄로 본 원심을 지지. -/
def «99도5210-1» : Facts := { date := 20000421, kind := .refusal, driving := some true, suspicion := some true, refused := some true, lawfulRequest := some true }

/-- 99도5541-1 (선고 20001110). 원심은 위드마크 공식이 개인차를 무시한 통계자료에 불과하다며 무죄로 판단하였다. 대법원은 음주량(소주 900ml)·음주시각·체중(54kg)이 엄격히 증명되었고, 위드마크 상수 0.86, 흡수율 70%, 분해율 0.03%/h 등 피고인에게 가장 유리한 수치를 대입해도 0.1177%로 0.05%를 상당히 초과하므로 증명에 이르렀다고 볼 여지가 있다며 원심의 무 -/
def «99도5541-1» : Facts := { date := 19990627, kind := .drunk, bacMilli := some 118, driving := some true, bacProven := some true }

/-- 99도5393-1 (선고 20010626). 사고 9시간 50분 후 측정치 0.005%에 평균 분해량 0.015%를 적용한 0.152%는 근거가 없으나, 가장 유리한 0.008%를 적용하면 0.0836%로 0.05% 이상임이 인정될 여지가 있다. 근거 없이 체중 60kg을 가정해 측정치를 배척하고 무죄로 본 원심을 채증법칙 위반·법리오해로 파기환송. -/
def «99도5393-1» : Facts := { date := 19990527, kind := .drunk, bacMilli := some 84, driving := some true, bacProven := some true }

/-- 2001도1929-1 (선고 20010713). 사고 68분 후 측정치 0.045%에 가장 유리한 0.008%/h를 가산해도 0.054%로 근소하게 초과할 뿐이고, 음주시각(00:00경)과 사고시각(01:30) 간격만으로는 상승기인지 하강기인지 확정할 수 없다. 처벌기준치 초과를 단정할 수 없어 무죄로 본 원심 결론을 지지하고 검사 상고 기각. -/
def «2001도1929-1» : Facts := { date := 19990217, kind := .drunk, driving := some true, bacProven := some false }

/-- 2001도2823-1 (선고 20010821). 원심은 근거 없이 시간당 0.012%를 적용한 0.09%로 음주운전을 인정하였으나, 측정치 0.012%(09:47)에 가장 유리한 0.008%를 적용해도 03:20 운전 당시 0.0636%로 처벌기준을 넘으므로 음주운전 유죄 결론은 정당하다. 다만 경합범인 도주차량 부분 파기로 원심판결 전부 파기환송. -/
def «2001도2823-1» : Facts := { date := 20000719, kind := .drunk, bacMilli := some 64, driving := some true, bacProven := some true }

/-- 2000도6026-1 (선고 20010824). 원심은 운전 종료부터 측정 요구까지 시간적·장소적 근접성이 부족하다며 무죄로 보았다. 대법원은 식당 주인·종업원이 음주와 음주 후 화물차 운전을 목격하였고 경찰관도 취기를 느낀 점 등에 비추어 상당한 이유가 있으며, 5시간 경과·귀가 후 음주 진술만으로 사후측정으로 확인할 수 없음이 명백하다고 할 수 없으므로 음주측정불응죄가 성립한다며 파기환송하였다. -/
def «2000도6026-1» : Facts := { date := 20000406, kind := .refusal, driving := some true, suspicion := some true, refused := some true, lawfulRequest := some true }

/-- 2001도7121-1 (선고 20020315). 피고인은 호흡측정 결과 0.175%를 확인받고도 이의 없이 면허취소만 면하게 해 달라고 하다가 약 1시간 후에야 혈액채취를 요구하였다. 이는 정당한 요구시기를 도과한 것이어서 경찰관의 거부는 정당하고, 호흡측정 결과만으로 음주운전을 인정한 원심을 지지하였다. -/
def «2001도7121-1» : Facts := { date := 20000706, kind := .drunk, bacMilli := some 175, driving := some true, onRoad := some true, bacProven := some true, lawfulRequest := some true }

/-- 2001도5987-1 (선고 20020614). 음주감지기에서 반응이 나왔으나 감지기는 0.02%부터 반응하고, 피고인은 낮에 소주 2잔 정도를 마셨다고 하였으며 단속경찰관도 별로 취해 보이지 않았다고 진술하고 정황보고서상 언행·보행·혈색이 정상이었다. 술에 취한 상태라고 인정할 상당한 이유가 없어 음주측정불응죄 불성립으로 본 원심을 지지. -/
def «2001도5987-1» : Facts := { date := 20020614, kind := .refusal, driving := some true, suspicion := some false, refused := some true }

/-- 2002도4220-1 (선고 20021025). 피고인은 음주운전 상당한 이유가 있는 상태에서 약 21분간 불대에 입을 대고 부는 시늉만 하다 떼기를 반복하였고, 호흡장애로 불 수 없었다고 볼 자료가 없다. 신체 이상이나 처음부터 혈액채취를 요구하는 등 특별한 사정이 없고 경찰관에게 혈액측정 방법 고지의무도 없으므로 음주측정불응죄가 성립한다고 본 원심을 지지. -/
def «2002도4220-1» : Facts := { date := 20021025, kind := .refusal, driving := some true, suspicion := some true, refused := some true, lawfulRequest := some true }

/-- 2002도6632-1 (선고 20030124). 음주감지기 반응이 있었으나 단속경찰관도 술냄새나 걸음걸이 이상은 없었다고 진술하였고, 약 25분 후 측정 결과도 0.032%로 기준 미달이었다. 0.05% 이상 상태라고 인정할 상당한 이유가 없어 음주측정불응죄가 성립하지 않는다며 무죄 원심을 지지하였다. -/
def «2002도6632-1» : Facts := { date := 20010815, kind := .refusal, driving := some true, suspicion := some false, refused := some true }

/-- 2002도6762-1 (선고 20030425). 운전 5시간 25분 후 측정치 0.007%에 가장 유리한 0.008%/h를 적용하면 0.0503%로 기준치를 0.0003% 넘을 뿐이고, 이는 약 2분 30초간의 감소치에 불과하여 사건발생시각 특정 오차만으로도 기준 초과를 단정할 수 없다. 무죄로 본 원심 결론을 지지. -/
def «2002도6762-1» : Facts := { date := 20020515, kind := .drunk, driving := some true, bacProven := some false }

/-- 2003도6905-1 (선고 20040213). 원심은 호흡측정치를 배척하고 혈액채취 검사결과를 채택하여 무죄를 선고하였다(구체 수치는 판결문에 없음). 혈액검사 결과를 믿지 못할 특별한 사정이 없는 한 혈액검사치가 더 근접한 수치라는 경험칙에 따른 것으로 정당하다며 검사 상고를 기각. -/
def «2003도6905-1» : Facts := { date := 20040213, kind := .drunk, driving := some true, bacProven := some false }

/-- 2004도4408-1 (선고 20040924). 원심은 위드마크 공식을 적용해도 운전 당시 0.05%를 넘는다는 결과가 산출되지 않고, 운전 당시 술을 마신 것 같지 않았다는 증인 진술도 이를 뒷받침한다며 무죄를 유지하였다. 대법원은 이를 정당하다고 보아 검사 상고를 기각. -/
def «2004도4408-1» : Facts := { date := 20040924, kind := .drunk, driving := some true, bacProven := some false }

/-- 2004도5249-1 (선고 20041014). 피고인은 소주 3잔 음주를 인정하고 얼굴이 붉고 술냄새를 풍겼으며, 수회 요청에도 측정기 작동에 필요한 숨을 불어넣지 않고 혈액채취 요구도 거부한 뒤 말을 바꾸었다. 심장질환이나 측정기 이상을 인정할 자료도 없어 상당한 이유 있는 상태에서 정당한 사유 없이 불응하였다고 본 원심 유죄를 지지. -/
def «2004도5249-1» : Facts := { date := 20041014, kind := .refusal, driving := some true, suspicion := some true, refused := some true, lawfulRequest := some true }

/-- 2004도4789-1 (선고 20041015). 음주감지기 반응, 술 냄새, 붉은 혈색, 약간 흔들리는 보행, 전투복으로 갈아입고 군인이니 봐 달라고 부탁한 점 등에 비추어 상당한 이유가 있었다. 일단 불응한 이상 이후 스스로 혈액채취를 요구하여 처벌기준 미달 수치가 나왔더라도 음주측정불응죄 성립에 영향이 없다며 유죄 원심(고등군사법원)을 지지. -/
def «2004도4789-1» : Facts := { date := 20041015, kind := .refusal, driving := some true, suspicion := some true, refused := some true, lawfulRequest := some true }

/-- 2004도5257-1 (선고 20041112). 피고인은 3차례 측정을 거부한 뒤 스스로 채혈을 요구하여 23:02 채혈 결과 0.130%로 판명되었다(운전 당시 수치는 따로 산정되지 않음). 원심은 측정거부죄로만 처벌해야 한다며 주취운전 부분을 무죄로 보았으나, 대법원은 주취운전과 음주측정거부는 보호법익과 행위주체가 달라 실체적 경합관계라며 무죄 부분을 파기환송하였다(주취운전 성립 방향). -/
def «2004도5257-1» : Facts := { date := 20030703, kind := .drunk, driving := some true, onRoad := some true }

/-- 2004도5257-2 (선고 20041112). 음주감지기 반응, 붉은 혈색, 술 냄새가 있는 상태에서 21:35, 21:47, 21:57 세 차례 측정을 거부하여 원심이 음주측정거부죄를 유죄로 인정하였고, 대법원도 이를 전제로 주취운전과의 실체적 경합을 판단하였다(이 부분은 상고 대상이 아님). -/
def «2004도5257-2» : Facts := { date := 20030703, kind := .refusal, driving := some true, onRoad := some true, suspicion := some true, refused := some true, lawfulRequest := some true }

/-- 2004도8387-1 (선고 20050225). 호흡측정에 불복해 실시한 혈액채취 결과 0.046%에 가장 유리한 시간당 0.008%를 최종 운전시점 기준으로 적용하여 운전 당시 0.0517%로 인정하고 0.051% 공소사실을 유죄로 본 원심을 지지. 위드마크 공식은 경험법칙에 의한 채증방법에 불과하므로 사전 고지나 피측정자 귀책 지연 요건이 필요하다는 주장은 배척. -/
def «2004도8387-1» : Facts := { date := 20050225, kind := .drunk, bacMilli := some 52, driving := some true, bacProven := some true, lawfulRequest := some true }

/-- 2005도3298-1 (선고 20050714). 음주 종료 25분 후 사고, 사고 1시간 41분 후 측정치 0.047%. 가장 유리하게 음주 90분 후 최고치, 0.008%/h 감소를 적용하면 최고치 시점 0.0518%이나 근소 초과이고, 사고시점은 최고치 65분 전 상승기여서 시간당 0.002%만 증가한다 해도 0.05% 미만이 된다. 무죄 원심을 지지. -/
def «2005도3298-1» : Facts := { date := 20040406, kind := .drunk, driving := some true, bacProven := some false }

/-- 2005도3904-1 (선고 20050728). 원심은 혈액채취 측정치 0.047%(15:37)에 0.008%/h를 가산한 0.051%로 유죄를 선고하였다. 대법원은 초과 정도 0.001%가 약 7분 30초간의 감소치에 불과하여 사건발생시각 특정 오차와 위드마크 공식의 불확실성을 고려하면 기준 초과를 단정할 수 없다며 유죄 원심을 파기환송(무죄 방향). -/
def «2005도3904-1» : Facts := { date := 20031211, kind := .drunk, driving := some true, bacProven := some false }

/-- 2005도7125-1 (선고 20060113). 피고인은 사고로 좌쇄골 분쇄골절, 다발성 늑골·흉골 골절을 입어 깊은 호흡 시 심한 통증이 있었고, 3시간 동안 20여 회 불었으나 측정되지 않았다. 신체 이상으로 호흡측정이 심히 곤란한 경우이므로 측정 불응으로 볼 수 없다는 무죄 원심을 지지. -/
def «2005도7125-1» : Facts := { date := 20060113, kind := .refusal, driving := some true, refused := some false, lawfulRequest := some false }

/-- 2005도7528-1 (선고 20060526). 입을 헹구게 하는 등 잔류 알코올 방지 조치가 없었고, 불대 교체 없이 약 5분 사이 5회 연속 측정하였으며, 두 측정치 사이 0.021%의 현저한 차이가 있었음에도 낮은 수치를 음주수치로 간주하였다. 0.058% 측정치만으로 0.05% 이상 운전을 단정할 수 없다는 무죄 원심(고등군사법원)을 지지. -/
def «2005도7528-1» : Facts := { date := 20060526, kind := .drunk, driving := some true, bacProven := some false }

/-- 2006도5683-1 (선고 20061026). 호흡측정 0.053%(23:26), 혈액채취 0.046%(23:57)이고 혈액치로 역산하면 0.05%에 불과하다. 음주시각과 채혈시각 간격이 87분에 불과하여 상승기·하강기를 알 수 없고 역산치가 유죄 증거가 될 수 없다면, 기준치를 겨우 0.003% 넘는 호흡측정치만으로는 증명이 부족하다며 유죄 원심을 파기환송(무죄 방향). -/
def «2006도5683-1» : Facts := { date := 20050829, kind := .drunk, driving := some true, bacProven := some false }

/-- 2004도8404-1 (선고 20061109). 피고인은 오토바이를 운전하여 집에 도착한 상태에서 파출소 동행을 명백히 거절하였음에도 위법하게 체포·감금된 상태에서 측정요구를 받았다. 위법한 체포와 이어진 측정요구는 전체적으로 위법한 측정요구이므로 불응해도 음주측정거부죄로 처벌할 수 없다는 무죄 원심을 지지. -/
def «2004도8404-1» : Facts := { date := 20061109, kind := .refusal, driving := some true, refused := some true, lawfulRequest := some false }

/-- 2005도6368-1 (선고 20061123). 음주시점(23:30경)으로부터 80분 후 운전(00:50경)으로 운전 전에 이미 최고치에 이르렀다고 확정할 수 없다. 혈액치 0.050%에 감소치를 단순 가산한 0.052%로는 기준 초과를 단정할 수 없고, 호흡측정 0.065%도 정확성 문제가 있을 수 있어 달리 볼 것이 아니다. 운전 당시 0.0499%로 계산될 수 있다며 무죄로 본 원심을 지지. -/
def «2005도6368-1» : Facts := { date := 20061123, kind := .drunk, driving := some true, bacProven := some false }

/-- 2005도7034-1 (선고 20061123). 물로 입 안을 헹굴 기회를 달라는 피고인의 요구를 무시한 채 측정한 호흡측정 결과(0.05%)만으로는 0.05% 이상 상태에서 운전하였다고 단정할 수 없고 달리 증거가 없다며 무죄 원심을 지지. -/
def «2005도7034-1» : Facts := { date := 20061123, kind := .drunk, driving := some true, bacProven := some false }

/-- 2007도678-1 (선고 20070330). 피고인이 0.134% 주취상태로 주상복합건물 1층 주차장에서 승용차를 운전해 나와 입구와 연결된 횡단보도에 앞부분이 30cm가량 걸치도록 진입하였다. 자동차의 일부라도 주차장을 벗어나 도로에 진입하면 도로에서의 주취운전에 해당한다며 유죄 원심을 지지. -/
def «2007도678-1» : Facts := { date := 20070330, kind := .drunk, bacMilli := some 134, driving := some true, onRoad := some true, bacProven := some true }

/-- 2008도2170-1 (선고 20080508). 피고인이 호흡측정 결과에 불복하면서 상당한 시간 내에 명시적으로 2차 호흡측정이나 혈액채취를 요구한 자료가 없고 측정 결과가 실제보다 높게 나왔다고 볼 객관적 사정도 없으므로, 1차 호흡측정 결과 등으로 음주운전을 인정한 원심을 지지. -/
def «2008도2170-1» : Facts := { date := 20080508, kind := .drunk, driving := some true, bacProven := some true, lawfulRequest := some true }

/-- 2008도5531-1 (선고 20080821). 피고인은 사고 직후 소주 약 260ml를 마셨고, 경찰은 그 후 10분도 안 되어 입 헹굼 없이 측정(0.109%)한 뒤 위드마크인수 0.86으로 후발음주분 0.047%를 공제해 0.062%를 산출하였다. 측정은 잔류 알코올로 과다측정 가능성이 있어 유죄 증거로 쓸 수 없고, 가장 유리한 인수 0.52를 적용하면 사고 당시 0.032%에 불과하여 0.05% -/
def «2008도5531-1» : Facts := { date := 20071013, kind := .drunk, driving := some true, bacProven := some false }

/-- 2008도7143-1 (선고 20081113). 원심은 위험운전치사상죄가 음주운전죄를 기본범죄로 하는 결과적 가중범이므로 음주운전죄가 흡수된다고 보았다. 대법원은 두 죄가 입법 취지·보호법익·적용영역을 달리하는 별개의 범죄로 실체적 경합관계이므로 음주운전죄도 별도로 성립한다며 파기환송. -/
def «2008도7143-1» : Facts := { date := 20081113, kind := .drunk, driving := some true }

/-- 2009도7924-1 (선고 20090924). 호흡측정은 신체의 물리적·사실적 상태를 드러내는 행위에 불과하여 '진술'이 아니므로, 측정 불응을 처벌하는 도로교통법 제150조 제2호, 제44조 제2항은 헌법 제12조 제2항에 위반되지 않는다며 유죄 원심에 대한 피고인 상고를 기각. -/
def «2009도7924-1» : Facts := { date := 20090924, kind := .refusal, driving := some true, refused := some true, lawfulRequest := some true }

/-- 2009도8376-1 (선고 20100114). 원심(고등군사법원)은 음주측정 결과를 기재한 음주운전자 적발보고서가 적법절차에 의하지 아니하고 수집된 증거로서 증거능력이 없다고 보고 범죄의 증명이 없다며 무죄를 유지하였다. 대법원은 이를 정당하다며 검찰관 상고를 기각(구체 사정은 판결문에 기재 없음). -/
def «2009도8376-1» : Facts := { date := 20100114, kind := .drunk, bacProven := some false, lawfulRequest := some false }

/-- 2009도1856-1 (선고 20100624). 원심(고등군사법원)은 음주 4시간 후 측정이므로 잔존 알코올 가능성이 없다며 유죄로 보았다. 대법원은 4시간 경과는 위장 잔존이 없다는 의미일 뿐이고, 타액 내 알코올, 만성 치주염과 치아보철물로 인한 구강 잔존 가능성, 입 헹굼 미실시, 측정치가 한계치 0.05%에 불과한 점, 언행·보행 정상 등을 들어 증명 부족이라며 파기환송(무죄 방향). -/
def «2009도1856-1» : Facts := { date := 20100624, kind := .drunk, driving := some true, bacProven := some false }

/-- 2010도2935-1 (선고 20100715). 피고인은 지체장애 3급으로 폐활량 0.71ℓ(정상인의 약 26.9%)여서 측정기 작동에 필요한 최소 1.251ℓ를 충족하지 못하므로 숨을 불다 끊은 것을 불응으로 볼 수 없다. 또 처벌대상 측정은 호흡조사에 한정되므로 혈액채취 측정 요구에 불응한 것도 음주측정불응이 아니라며 무죄 원심을 지지. -/
def «2010도2935-1» : Facts := { date := 20100715, kind := .refusal, driving := some true, refused := some false, lawfulRequest := some false }

/-- 2010도6579-1 (선고 20100909). 원심은 출입구가 1개이고 옹벽·울타리로 외부와 차단되어 주민 등 특정인만 사용하는 통로라며 도로가 아니라고 보아 무죄를 선고하였다. 대법원은 통행로가 왕복 4차선 외부도로와 직접 연결되고 경비초소·차단기·출입금지 표지가 없어 외부차량 통행에 제한이 없으며 주차관리인도 없는 점에 비추어 도로에 해당한다며 파기환송. -/
def «2010도6579-1» : Facts := { date := 20090929, kind := .refusal, driving := some true, onRoad := some true, refused := some true }

/-- 2009도2109-1 (선고 20110428). 피고인이 사고로 의식을 잃고 응급실에 호송되자 경찰관이 영장 없이 피고인의 동서로부터 채혈동의를 받아 의사로 하여금 채혈하게 하였고 사후 영장도 받지 않았다. 혈액 감정서와 이에 기초한 주취운전자적발보고서는 위법수집증거로 증거능력이 없어 음주운전 무죄로 본 원심을 지지. -/
def «2009도2109-1» : Facts := { date := 20080625, kind := .drunk, driving := some true, bacProven := some false, lawfulRequest := some false, onRoad := some true }

/-- 2009도10871-1 (선고 20110513). 피고인이 사고로 의식을 잃고 응급실에 호송되자 경찰관이 영장이나 감정처분허가장 없이 피고인의 처로부터 동의를 받아 간호사로 하여금 채혈하게 하였고 사후 영장도 받지 않았다. 감정의뢰회보, 수사보고, 주취운전자적발보고서는 위법수집증거로 증거능력이 없고 동승자 진술만으로는 부족하다며 주위적 공소사실 무죄인 원심을 지지(예비적 공소사실은 상고이유 기재 없음). -/
def «2009도10871-1» : Facts := { date := 20080711, kind := .drunk, driving := some true, bacProven := some false, lawfulRequest := some false, onRoad := some true }

/-- 2011도4328-1 (선고 20120209). 피고인은 도로 1차로에 시동을 켠 채 정차하여 잠들어 있다가 깨우는 경찰관을 폭행하였고, 술냄새·붉은 혈색·꼬인 혀·비틀거림으로 보호조치되어 지구대에 온 직후 3회 측정요구에 불응하였다. 원심은 보호조치 종결 후 위법 체포 상태의 요구라며 무죄로 보았으나, 대법원은 보호조치된 운전자에 대한 측정요구도 적법하고 위법한 보호조치 이용 등 특별한 사정이 없는 한 -/
def «2011도4328-1» : Facts := { date := 20091103, kind := .refusal, onRoad := some true, suspicion := some true, refused := some true, lawfulRequest := some true }

/-- 2011도10012-1 (선고 20120329). 피고인은 도로 갓길에 시동을 켠 채 차량을 정차하고 횡단보도 위에 누워 있다가 만취 상태(대화 곤란, 실금, 보행 불능)로 보호조치되어 파출소에 온 직후 3회 측정요구에 불응하였다. 보호조치 종료를 전제로 위법 체포 상태의 요구라며 무죄로 본 원심을 법리오해·심리미진으로 파기환송. -/
def «2011도10012-1» : Facts := { date := 20100827, kind := .refusal, onRoad := some true, suspicion := some true, refused := some true, lawfulRequest := some true }

/-- 2012도10269-1 (선고 20121129). 개정법 시행(2011. 12. 9.) 이전의 구 도로교통법 제44조 제1항 위반 전과를 포함하는 해석은 형벌불소급·일사부재리·비례원칙에 위배되지 않고, 형이 실효되거나 사면으로 형 선고의 효력이 상실된 전과도 포함된다며 가중처벌한 원심을 지지. -/
def «2012도10269-1» : Facts := { date := 20121129, kind := .drunk, driving := some true }

/-- 2012도11162-1 (선고 20121213). 피고인은 음주단속에 불응해 화물차로 약 3km 도주하다 막히자 내려 도주하려다 검거되었고, 처가 옆에 있었음에도 의사에 반해 지구대로 데려가져 2회 측정요구를 거부하였다. 만취로 판단·의사능력을 상실한 상태가 아니어서 보호조치 요건이 없고 실제 목적은 음주측정 수사였으므로 위법한 체포이며, 그 상태의 측정요구도 위법하여 음주측정거부죄로 처벌할 수 없다며 유 -/
def «2012도11162-1» : Facts := { date := 20121213, kind := .refusal, driving := some true, onRoad := some true, suspicion := some true, refused := some true, lawfulRequest := some false }

/-- 2013도6285-1 (선고 20131024). 운전 시점이 상승기인지 하강기인지 확정하기 어렵고 혈액측정치가 0.2% 기준을 불과 0.001% 초과하므로, 운전 당시 0.2% 이상을 단정할 수 없다는 원심의 무죄 결론은 정당하다(다만 예비적 공소사실과 동일체로 함께 파기). -/
def «2013도6285-1» : Facts := { date := 20120708, kind := .drunk, driving := some true, bacProven := some false }

/-- 2013도6285-2 (선고 20131024). 운전 종료와 호흡측정 간격이 23분에 불과하고 0.08%로 기준을 크게 상회하며, 언행 더듬거림·보행 비틀거림 등 외관상 상당히 취했고, 2시간 이상 음주하여 반드시 상승기라 단정하기 어려우며, 12분 후 혈액측정 0.201%를 믿지 못할 특별한 사정도 없다. 0.05% 이상 증명이 없다고 본 원심을 법리오해·경험칙 위반으로 파기환송. -/
def «2013도6285-2» : Facts := { date := 20120708, kind := .drunk, driving := some true, bacProven := some true }

/-- 2013도10436-1 (선고 20131128). 피고인은 약 6시간 음주 후 04:00경까지 운전하다 전신주를 들이받아 부러뜨리는 이례적 사고를 냈고, 04:56 측정치 0.09%로 기준을 크게 상회하며 술 냄새가 많이 났다. 처음 음주 시각 기준 6시간 뒤 운전이어서 상승기라 단정하기 어렵다. 적어도 0.05% 이상이었다고 봄이 상당한데 무죄로 본 원심을 파기환송. -/
def «2013도10436-1» : Facts := { date := 20111111, kind := .drunk, driving := some true, bacProven := some true }

/-- 2013도8649-1 (선고 20131128). 전날 밤 상당량 음주 후 아침에 다시 소주 1병을 마시고 11:45~11:55 운전하며 역주행하다 버스를 충격하였고, 12:54 측정치 0.255%로 가중기준 0.2%를 크게 상회하며 발음 부정확·비틀거림·안면홍조였다. 측정 당시 반드시 상승기라 단정하기 어렵고 피고인도 수치를 다투지 않았다. 적어도 0.2% 이상이었다고 봄이 상당한데 무죄로 본 원심을 파 -/
def «2013도8649-1» : Facts := { date := 20121214, kind := .drunk, driving := some true, onRoad := some true, bacProven := some true }

/-- 2014도3360-1 (선고 20140612). 최종 음주시각(08:10경 주장)으로부터 약 98분 후 측정치 0.158%로 기준 0.1%를 크게 상회하고, 06:40경부터 음주하여 운전 당시 반드시 상승기라 단정하기 어려우며, 주차차량 충돌 후 인식하지 못하고 진행했고 만취 상태로 보였다. 적어도 0.1% 이상이었다고 봄이 상당한데 무죄로 본 원심을 파기환송(음주 종료 시점에 관한 원심 판단은 수긍). -/
def «2014도3360-1» : Facts := { date := 20120922, kind := .drunk, driving := some true, onRoad := some true, bacProven := some true }

/-- 2014도5868-1 (선고 20140710). 반복 음주운전 가중조항은 독자적 구성요건을 규정한 것이고 누범가중은 기왕의 경고를 무시한 데 대한 책임 가중이므로, 위 조항 적용 후 누범가중을 하여도 일사부재리·이중처벌금지에 반하지 않는다며 유죄 원심을 지지. -/
def «2014도5868-1» : Facts := { date := 20140710, kind := .drunk, driving := some true }

/-- 2013도1228-1 (선고 20141113). 피고인(미성년자)이 오토바이 사고로 의식을 잃고 응급실에 후송되자 경찰관이 영장 없이 아버지의 동의만 받아 채혈하고 사후 영장도 받지 않았다. 법정대리인은 명문 규정 없이 채혈 동의를 대리할 수 없어 감정의뢰회보 등은 위법수집증거이고 자백 보강증거도 없으므로 음주운전 무죄인 원심을 지지. -/
def «2013도1228-1» : Facts := { date := 20110224, kind := .drunk, driving := some true, bacProven := some false, lawfulRequest := some false }

theorem «99도5210-1_ok» : calibrated «99도5210-1» = lawful := by decide
theorem «99도5541-1_ok» : calibrated «99도5541-1» = lawful := by decide
theorem «99도5393-1_ok» : calibrated «99도5393-1» = lawful := by decide
theorem «2001도1929-1_ok» : calibrated «2001도1929-1» = unlawful := by decide
theorem «2001도2823-1_ok» : calibrated «2001도2823-1» = lawful := by decide
theorem «2000도6026-1_ok» : calibrated «2000도6026-1» = lawful := by decide
theorem «2001도7121-1_ok» : calibrated «2001도7121-1» = lawful := by decide
theorem «2001도5987-1_ok» : calibrated «2001도5987-1» = unlawful := by decide
theorem «2002도4220-1_ok» : calibrated «2002도4220-1» = lawful := by decide
theorem «2002도6632-1_ok» : calibrated «2002도6632-1» = unlawful := by decide
theorem «2002도6762-1_ok» : calibrated «2002도6762-1» = unlawful := by decide
theorem «2003도6905-1_ok» : calibrated «2003도6905-1» = unlawful := by decide
theorem «2004도4408-1_ok» : calibrated «2004도4408-1» = unlawful := by decide
theorem «2004도5249-1_ok» : calibrated «2004도5249-1» = lawful := by decide
theorem «2004도4789-1_ok» : calibrated «2004도4789-1» = lawful := by decide
theorem «2004도5257-1_ok» : calibrated «2004도5257-1» = lawful := by decide
theorem «2004도5257-2_ok» : calibrated «2004도5257-2» = lawful := by decide
theorem «2004도8387-1_ok» : calibrated «2004도8387-1» = lawful := by decide
theorem «2005도3298-1_ok» : calibrated «2005도3298-1» = unlawful := by decide
theorem «2005도3904-1_ok» : calibrated «2005도3904-1» = unlawful := by decide
theorem «2005도7125-1_ok» : calibrated «2005도7125-1» = unlawful := by decide
theorem «2005도7528-1_ok» : calibrated «2005도7528-1» = unlawful := by decide
theorem «2006도5683-1_ok» : calibrated «2006도5683-1» = unlawful := by decide
theorem «2004도8404-1_ok» : calibrated «2004도8404-1» = unlawful := by decide
theorem «2005도6368-1_ok» : calibrated «2005도6368-1» = unlawful := by decide
theorem «2005도7034-1_ok» : calibrated «2005도7034-1» = unlawful := by decide
theorem «2007도678-1_ok» : calibrated «2007도678-1» = lawful := by decide
theorem «2008도2170-1_ok» : calibrated «2008도2170-1» = lawful := by decide
theorem «2008도5531-1_ok» : calibrated «2008도5531-1» = unlawful := by decide
theorem «2008도7143-1_ok» : calibrated «2008도7143-1» = lawful := by decide
theorem «2009도7924-1_ok» : calibrated «2009도7924-1» = lawful := by decide
theorem «2009도8376-1_ok» : calibrated «2009도8376-1» = unlawful := by decide
theorem «2009도1856-1_ok» : calibrated «2009도1856-1» = unlawful := by decide
theorem «2010도2935-1_ok» : calibrated «2010도2935-1» = unlawful := by decide
theorem «2010도6579-1_ok» : calibrated «2010도6579-1» = lawful := by decide
theorem «2009도2109-1_ok» : calibrated «2009도2109-1» = unlawful := by decide
theorem «2009도10871-1_ok» : calibrated «2009도10871-1» = unlawful := by decide
theorem «2011도4328-1_ok» : calibrated «2011도4328-1» = lawful := by decide
theorem «2011도10012-1_ok» : calibrated «2011도10012-1» = lawful := by decide
theorem «2012도10269-1_ok» : calibrated «2012도10269-1» = lawful := by decide
theorem «2012도11162-1_ok» : calibrated «2012도11162-1» = unlawful := by decide
theorem «2013도6285-1_ok» : calibrated «2013도6285-1» = unlawful := by decide
theorem «2013도6285-2_ok» : calibrated «2013도6285-2» = lawful := by decide
theorem «2013도10436-1_ok» : calibrated «2013도10436-1» = lawful := by decide
theorem «2013도8649-1_ok» : calibrated «2013도8649-1» = lawful := by decide
theorem «2014도3360-1_ok» : calibrated «2014도3360-1» = lawful := by decide
theorem «2014도5868-1_ok» : calibrated «2014도5868-1» = lawful := by decide
theorem «2013도1228-1_ok» : calibrated «2013도1228-1» = unlawful := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «99도5210-1_literal» : literal «99도5210-1» = lawful := by decide
theorem «99도5541-1_literal» : literal «99도5541-1» = lawful := by decide
theorem «99도5393-1_literal» : literal «99도5393-1» = lawful := by decide
theorem «2001도1929-1_literal» : literal «2001도1929-1» = unlawful := by decide
theorem «2001도2823-1_literal» : literal «2001도2823-1» = lawful := by decide
theorem «2000도6026-1_literal» : literal «2000도6026-1» = lawful := by decide
theorem «2001도7121-1_literal» : literal «2001도7121-1» = lawful := by decide
theorem «2001도5987-1_literal» : literal «2001도5987-1» = unlawful := by decide
theorem «2002도4220-1_literal» : literal «2002도4220-1» = lawful := by decide
theorem «2002도6632-1_literal» : literal «2002도6632-1» = unlawful := by decide
theorem «2002도6762-1_literal» : literal «2002도6762-1» = unlawful := by decide
theorem «2003도6905-1_literal» : literal «2003도6905-1» = unlawful := by decide
theorem «2004도4408-1_literal» : literal «2004도4408-1» = unlawful := by decide
theorem «2004도5249-1_literal» : literal «2004도5249-1» = lawful := by decide
theorem «2004도4789-1_literal» : literal «2004도4789-1» = lawful := by decide
theorem «2004도5257-1_literal» : literal «2004도5257-1» = lawful := by decide
theorem «2004도5257-2_literal» : literal «2004도5257-2» = lawful := by decide
theorem «2004도8387-1_literal» : literal «2004도8387-1» = lawful := by decide
theorem «2005도3298-1_literal» : literal «2005도3298-1» = unlawful := by decide
theorem «2005도3904-1_literal» : literal «2005도3904-1» = unlawful := by decide
theorem «2005도7125-1_literal» : literal «2005도7125-1» = unlawful := by decide
theorem «2005도7528-1_literal» : literal «2005도7528-1» = unlawful := by decide
theorem «2006도5683-1_literal» : literal «2006도5683-1» = unlawful := by decide
theorem «2004도8404-1_literal_fails» : literal «2004도8404-1» ≠ unlawful := by decide
theorem «2005도6368-1_literal» : literal «2005도6368-1» = unlawful := by decide
theorem «2005도7034-1_literal» : literal «2005도7034-1» = unlawful := by decide
theorem «2007도678-1_literal» : literal «2007도678-1» = lawful := by decide
theorem «2008도2170-1_literal» : literal «2008도2170-1» = lawful := by decide
theorem «2008도5531-1_literal» : literal «2008도5531-1» = unlawful := by decide
theorem «2008도7143-1_literal» : literal «2008도7143-1» = lawful := by decide
theorem «2009도7924-1_literal» : literal «2009도7924-1» = lawful := by decide
theorem «2009도8376-1_literal» : literal «2009도8376-1» = unlawful := by decide
theorem «2009도1856-1_literal» : literal «2009도1856-1» = unlawful := by decide
theorem «2010도2935-1_literal» : literal «2010도2935-1» = unlawful := by decide
theorem «2010도6579-1_literal» : literal «2010도6579-1» = lawful := by decide
theorem «2009도2109-1_literal» : literal «2009도2109-1» = unlawful := by decide
theorem «2009도10871-1_literal» : literal «2009도10871-1» = unlawful := by decide
theorem «2011도4328-1_literal» : literal «2011도4328-1» = lawful := by decide
theorem «2011도10012-1_literal» : literal «2011도10012-1» = lawful := by decide
theorem «2012도10269-1_literal» : literal «2012도10269-1» = lawful := by decide
theorem «2012도11162-1_literal_fails» : literal «2012도11162-1» ≠ unlawful := by decide
theorem «2013도6285-1_literal» : literal «2013도6285-1» = unlawful := by decide
theorem «2013도6285-2_literal» : literal «2013도6285-2» = lawful := by decide
theorem «2013도10436-1_literal» : literal «2013도10436-1» = lawful := by decide
theorem «2013도8649-1_literal» : literal «2013도8649-1» = lawful := by decide
theorem «2014도3360-1_literal» : literal «2014도3360-1» = lawful := by decide
theorem «2014도5868-1_literal» : literal «2014도5868-1» = lawful := by decide
theorem «2013도1228-1_literal» : literal «2013도1228-1» = unlawful := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("99도5210-1", «99도5210-1», lawful),
  ("99도5541-1", «99도5541-1», lawful),
  ("99도5393-1", «99도5393-1», lawful),
  ("2001도1929-1", «2001도1929-1», unlawful),
  ("2001도2823-1", «2001도2823-1», lawful),
  ("2000도6026-1", «2000도6026-1», lawful),
  ("2001도7121-1", «2001도7121-1», lawful),
  ("2001도5987-1", «2001도5987-1», unlawful),
  ("2002도4220-1", «2002도4220-1», lawful),
  ("2002도6632-1", «2002도6632-1», unlawful),
  ("2002도6762-1", «2002도6762-1», unlawful),
  ("2003도6905-1", «2003도6905-1», unlawful),
  ("2004도4408-1", «2004도4408-1», unlawful),
  ("2004도5249-1", «2004도5249-1», lawful),
  ("2004도4789-1", «2004도4789-1», lawful),
  ("2004도5257-1", «2004도5257-1», lawful),
  ("2004도5257-2", «2004도5257-2», lawful),
  ("2004도8387-1", «2004도8387-1», lawful),
  ("2005도3298-1", «2005도3298-1», unlawful),
  ("2005도3904-1", «2005도3904-1», unlawful),
  ("2005도7125-1", «2005도7125-1», unlawful),
  ("2005도7528-1", «2005도7528-1», unlawful),
  ("2006도5683-1", «2006도5683-1», unlawful),
  ("2004도8404-1", «2004도8404-1», unlawful),
  ("2005도6368-1", «2005도6368-1», unlawful),
  ("2005도7034-1", «2005도7034-1», unlawful),
  ("2007도678-1", «2007도678-1», lawful),
  ("2008도2170-1", «2008도2170-1», lawful),
  ("2008도5531-1", «2008도5531-1», unlawful),
  ("2008도7143-1", «2008도7143-1», lawful),
  ("2009도7924-1", «2009도7924-1», lawful),
  ("2009도8376-1", «2009도8376-1», unlawful),
  ("2009도1856-1", «2009도1856-1», unlawful),
  ("2010도2935-1", «2010도2935-1», unlawful),
  ("2010도6579-1", «2010도6579-1», lawful),
  ("2009도2109-1", «2009도2109-1», unlawful),
  ("2009도10871-1", «2009도10871-1», unlawful),
  ("2011도4328-1", «2011도4328-1», lawful),
  ("2011도10012-1", «2011도10012-1», lawful),
  ("2012도10269-1", «2012도10269-1», lawful),
  ("2012도11162-1", «2012도11162-1», unlawful),
  ("2013도6285-1", «2013도6285-1», unlawful),
  ("2013도6285-2", «2013도6285-2», lawful),
  ("2013도10436-1", «2013도10436-1», lawful),
  ("2013도8649-1", «2013도8649-1», lawful),
  ("2014도3360-1", «2014도3360-1», lawful),
  ("2014도5868-1", «2014도5868-1», lawful),
  ("2013도1228-1", «2013도1228-1», unlawful)
]

end VJK.Crim.DrunkDriving.Calibration
