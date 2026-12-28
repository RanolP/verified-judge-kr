import VerifiedJudgeKr.Civil.Parentage.Rules

/-!
# 대법원 2004-02-12 선고 2003므2503 (친생자관계부존재확인)

원문: precedent-kr `가사/대법원/대법원_2004-02-12_2003므2503.md` (sha256 `4ab91c03fe4c07f9…`).
문장 대장: `docs/parent847/ledger/2003므2503.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Parentage.Cases.C2003Meu2503

namespace I1

/-!
## 쟁점 2003므2503-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s11] 원문: "원고가 안 날로부터 1년의 기간이 도과되었는지 여부에 대한 심리를 한 후에야 비로소 민법 제865조 제2항의 제척기간의 도과 여부에 대한 판단이 가능할 것이다"

**미증명** (court_undetermined): 법원은 제3자의 소에서 기산점이 친자 쌍방이 모두 사망한 사실을 안 날이라고 밝히고, 원고가 소외 4 등의 사망을 안 때를 심리하라며 파기환송했다. 기간이 지났는지는 결론을 내지 않았고 소외 4 등의 사망일과 이를 안 날도 적혀 있지 않다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "원고의 망 소외 4 등과 망 소외 1, 소외 2 사이의 친생자관계부존재확인의 소" -/
  f1 : w.suit = some .nonParentage
  /-- [s11] 원문: "검사를 상대로 친생자관계존부확인의 소를 제기하지 아니하였다는 것만으로는 그 소가 부적법하다고 단정할 수 없다" -/
  f2 : w.defendant = some .prosecutor
  /-- [s10] 원문: "원고가 망 소외 1, 소외 2의 손자이고" -/
  f3 : w.plaintiff = some .third
  /-- [s7] 원문: "2003. 1. 29.에 이르러서야 비로소 이 사건 소가 제기된 점" -/
  f4 : w.filedFrom = some 20030129 ∧ w.filedBy = some 20030129
  /-- [s10] 원문: "소외 1은 1956. 2. 13.에, 소외 2는 1972. 3. 25.에 각 사망하였으므로" -/
  f5 : w.parentAlive = some false
  /-- [s13] 원문: "소외 4 등의 사망 사실을 원고가 언제 알게 되었는지" -/
  f6 : w.childAlive = some false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : clockOf w = some .death := by
  simp [clockOf, hf.f1, hf.f2]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    suit := some .nonParentage
    defendant := some .prosecutor
    plaintiff := some .third
    filedFrom := some 20030129
    filedBy := some 20030129
    parentAlive := some false
    childAlive := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Parentage.Cases.C2003Meu2503
