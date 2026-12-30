import VerifiedJudgeKr.Crim.Confiscation.Rules

/-!
# 대법원 1970-12-22 선고 70도2250 (뇌물수수)

원문: precedent-kr `형사/대법원/대법원_1970-12-22_70도2250.md` (sha256 `064f50d0e2a0b6ea…`).
문장 대장: `docs/confisc48/ledger/70도2250.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.Confiscation.Cases.C70Do2250

namespace I1

/-!
## 쟁점 70도2250-1 — 검증용(사후 검증)

법원의 결론: 이 피고인에게 이 몫의 몰수·추징을 할 수 있다(필요적이면 해야 한다)
[s8] 원문: "피고인으로부터 이를 추징하는 것을 위법이라고 할 수 없다"

**미증명** (no_facts): 적용 법조가 이유에 없고 참조조문은 형법 제48조뿐이어서 근거 조항을 정할 수 없다(뇌물죄의 추징이므로 제134조일 터이나 판결문에 없다). 형법 제48조로 보면 물건으로 받았다는 구절과 귀속에 관한 판단(attributed48)이 더 있어야 한다. 쓴 용도(비위사실 무마, 숙식비·차량운영비)는 "사실이 있다고 하더라도"라고 가정해 적었고, 그렇게 쓴 돈도 피고인의 소비로 보는지가 다툼이어서 flow를 옮기지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "피고인이 뇌물로 받은 것 중에서" -/
  f1 : w.link = some .bribeTaken
  /-- [s8] 원문: "피고인이 뇌물로 받은 것 중에서" -/
  f2 : w.side = some .taker
  /-- [s8] 원문: "금 450,000원은 이미 소비하여 몰수불능이라는 사실을 인정하는 취지이므로" -/
  f3 : w.state = some .gone
  /-- [s8] 원문: "원심은 피고인에 대한 이 사건 범죄사실로서" -/
  f4 : w.crimeFact = some .convicted
  /-- [s8] 원문: "피고인이 수수한 것이 금 55만원에 해당한 것으로 인정하고" -/
  f5 : w.total = some 550000
  /-- [s9] 원문: "피고인으로 부터 금450,000원 전액을 추징함" -/
  f6 : w.ordered = some 450000

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    link := some .bribeTaken
    side := some .taker
    state := some .gone
    crimeFact := some .convicted
    total := some 550000
    ordered := some 450000 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.Confiscation.Cases.C70Do2250
