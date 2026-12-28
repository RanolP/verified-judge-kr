import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 대법원 1992-02-28 선고 91도3364 (특정범죄가중처벌등에관한법률위반(뇌물),공갈,배임수재)

원문: precedent-kr `형사/대법원/대법원_1992-02-28_91도3364.md` (sha256 `d2cb692e26e82886…`).
문장 대장: `docs/agg3/ledger/91도3364.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C91Do3364

namespace I1

/-!
## 쟁점 91도3364-1 — hold-out(사후 검증)

법원의 결론: 가중처벌 조항에 해당한다
[s20] 원문: "피고인 A, C를 특정범죄가중처벌등에관한법률의 뇌물죄로 의율한 제1심판결을 그대로 유지하는 한편"

**미증명** (no_facts): 수뢰액과 수수한 날짜를 적은 구절이 판결문에 없다(원심의 인정을 가리킬 뿐이다). 본죄의 성립(직무관련성·뇌물성)이 다툰 점이어서 baseCrime도 전제로 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "피고인 A, C를 특정범죄가중처벌등에관한법률의 뇌물죄로 의율한 제1심판결을 그대로 유지하는 한편" -/
  f1 : w.law = .bribe
  /-- [s13] 원문: "피고인들은 각각 그 직무에 관하여 뇌물을 수수하였다" -/
  f2 : w.base = some .bribery
  /-- [s4] 원문: "서울고등법원 1991.12.6. 선고" -/
  f3 : w.lowerOn = some 19911206

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Covered w := by
  simp [Covered, hf.f1, hf.f2]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .bribe
    base := some .bribery
    lowerOn := some 19911206 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 91도3364-2 — hold-out(사후 검증)

법원의 결론: 가중처벌 조항에 해당한다
[s20] 원문: "피고인 A, C를 특정범죄가중처벌등에관한법률의 뇌물죄로 의율한 제1심판결을 그대로 유지하는 한편"

**미증명** (no_facts): 수뢰액과 수수한 날짜를 적은 구절이 판결문에 없다(원심의 인정을 가리킬 뿐이다). 적용한 호도 말하지 않았다. 본죄의 성립(직무관련성·뇌물성)이 다툰 점이어서 baseCrime도 전제로 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "피고인 A, C를 특정범죄가중처벌등에관한법률의 뇌물죄로 의율한 제1심판결을 그대로 유지하는 한편" -/
  f1 : w.law = .bribe
  /-- [s13] 원문: "피고인들은 각각 그 직무에 관하여 뇌물을 수수하였다" -/
  f2 : w.base = some .bribery
  /-- [s4] 원문: "서울고등법원 1991.12.6. 선고" -/
  f3 : w.lowerOn = some 19911206

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Covered w := by
  simp [Covered, hf.f1, hf.f2]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .bribe
    base := some .bribery
    lowerOn := some 19911206 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 91도3364-3 — hold-out(사후 검증)

법원의 결론: 가중처벌 조항에 해당한다
[s20] 원문: "피고인 D를 같은 죄로 의율하였으므로"

**미증명** (no_facts): 수뢰액과 수수한 날짜를 적은 구절이 판결문에 없다(원심의 인정을 가리킬 뿐이다). 적용한 호도 말하지 않았다. 본죄의 성립(직무관련성·뇌물성)이 다툰 점이어서 baseCrime도 전제로 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "특정범죄가중처벌등에관한법률의 뇌물죄로 의율한 제1심판결을 그대로 유지하는 한편 피고인 D를 같은 죄로 의율하였으므로" -/
  f1 : w.law = .bribe
  /-- [s13] 원문: "피고인들은 각각 그 직무에 관하여 뇌물을 수수하였다" -/
  f2 : w.base = some .bribery
  /-- [s4] 원문: "서울고등법원 1991.12.6. 선고" -/
  f3 : w.lowerOn = some 19911206

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Covered w := by
  simp [Covered, hf.f1, hf.f2]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .bribe
    base := some .bribery
    lowerOn := some 19911206 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I3

end VJK.Crim.AmountTier.Cases.C91Do3364
