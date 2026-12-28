import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 대법원 2006-03-10 선고 2005도9387 (특정경제범죄가중처벌등에관한법률위반(사기)·석유사업법위반·변호사법위반)

원문: precedent-kr `형사/대법원/대법원_2006-03-10_2005도9387.md` (sha256 `c57a107edf9ef934…`).
문장 대장: `docs/agg3/ledger/2005도9387.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C2005Do9387

namespace I1

/-!
## 쟁점 2005도9387-1 — 보정용

법원의 결론: 가중처벌 조항에 해당한다
[s16] 원문: "유류의 가액을 평가하여 이득액을 산정한 원심의 조치는 위와 같은 법리에 따른 것으로서 정당하고"

**미증명** (no_facts): 편취한 유류의 가액(시중가격), 행위일, 행위의 수와 죄수, 적용한 호를 말하는 구절이 없다. 판결문은 이득액을 정하는 방법만 판단했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "특경법 제3조 제1항 소정의 이득액" -/
  f1 : w.law = .property
  /-- [s13] 원문: "특경법 위반(사기) 사건" -/
  f2 : w.base = some .fraud
  /-- [s4] 원문: "부산고법 2005. 11. 10. 선고" -/
  f3 : w.lowerOn = some 20051110
  /-- [판결문 전체] 해당 표기가 없다. -/
  f4 : w.endedOn = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.endedNotBefore = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Covered w := by
  simp [Covered, hf.f1, hf.f2]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    base := some .fraud
    lowerOn := some 20051110 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.AmountTier.Cases.C2005Do9387
