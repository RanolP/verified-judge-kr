import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 대법원 2005-05-12 선고 2004도7141 (특정범죄가중처벌등에관한법률위반(조세)·조세범처벌법위반·윤락행위등방지법위반)

원문: precedent-kr `형사/대법원/대법원_2005-05-12_2004도7141.md` (sha256 `7f0160be85012caa…`).
문장 대장: `docs/agg3/ledger/2004도7141.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C2004Do7141

namespace I1

/-!
## 쟁점 2004도7141-1 — 보정용

법원의 결론: 가중처벌 조항에 해당한다
[s11] 원문: "특정범죄가중처벌등에관한법률 제8조 제1항 위반죄로 처단하였는바, 앞서 본 법리에 비추어 보면, 이러한 원심의 조치는 옳고"

**미증명** (no_facts): 판결문이 포탈세액을 전혀 적지 않았고 적용한 호와 각 세목의 기수일도 적지 않았다. 액수(AmountIs)와 호(Applies)를 세울 구절이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "특정범죄가중처벌등에관한법률 제8조 제1항 위반죄로 처단하였는바" -/
  f1 : w.law = .tax
  /-- [s11] 원문: "소득세의 포탈세액" -/
  f2 : w.base = some .taxEvasion
  /-- [s4] 원문: "대전고법 2004. 10. 8. 선고 2004노3 판결" -/
  f3 : w.lowerOn = some 20041008

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Covered w := by
  simp [Covered, hf.f1, hf.f2]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .tax
    base := some .taxEvasion
    lowerOn := some 20041008 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.AmountTier.Cases.C2004Do7141
