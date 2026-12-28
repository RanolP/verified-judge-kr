import VerifiedJudgeKr.Civil.Parentage.Rules

/-!
# 대구고등법원 1994-09-16 선고 93르202 (사실상혼인관계존재확인)

원문: precedent-kr `가사/하급심/대구고등법원_1994-09-16_93르202.md` (sha256 `0975b5ee60fdc5cd…`).
문장 대장: `docs/parent847/ledger/93르202.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Parentage.Cases.C93Reu202

namespace I1

/-!
## 쟁점 93르202-1 — hold-out(사후 검증)

법원의 결론: 친생부인의 소를 거치지 않고 다툴 수 있다
[s26] 원문: "검사가 피고적격을 가진다고 할 것이어서"

**미증명** (rule_gap): 쟁점은 검사의 피고적격과 과거 신분관계의 확인의 이익이다. 규칙에는 사실혼관계존부확인의 소에 기간을 유추적용하는 것만 있고, 피고적격이나 확인의 이익이 있다는 결론을 내는 술어가 없다. 기간은 법원이 판단하지 않았고 소를 낸 날도 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s26] 원문: "원고와 망인 사이의 사실상 혼인관계 존재확인을 구하는 이 사건 소" -/
  f1 : w.suit = some .deFactoMarriage
  /-- [s26] 원문: "망인의 최후주소지를 관할하는 대구지방검찰청 상주지청의 검사가 피고적격을 가진다고 할 것이어서, 피고에게는 당사자적격이 없다는" -/
  f2 : w.defendant = some .prosecutor
  /-- [s29] 원문: "같은 해 5.27. 망인이 사망할 때까지" -/
  f3 : w.eventOn = some 19920527

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : clockOf w = some .death := by
  simp [clockOf, hf.f1, hf.f2]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    suit := some .deFactoMarriage,
    defendant := some .prosecutor,
    eventOn := some 19920527 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Parentage.Cases.C93Reu202
