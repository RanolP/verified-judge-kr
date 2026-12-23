import VerifiedJudgeKr.Gift.Presumption.Rules

/-!
# 대법원 1989-03-28 선고 88누7132 (증여세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1989-03-28_88누7132.md` (sha256 `d8309bfa6baf32cd…`).
문장 대장: `docs/gift44/ledger/88누7132.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Presumption.Cases.C88Nu7132

namespace I1

/-!
## 쟁점 88누7132-1 — hold-out(사후 검증)

법원의 결론: 증여로 추정할 수 없다(요건이 없거나 양도가 없거나 적용 제외에 해당한다)
[s14] 원문: "상속세법 제34조 제2항의 특수관계에 있음을 전제로 한 이 사건 과세처분이 위법하다고 판단한 것은 정당하고"

**미증명** (no_facts): ¬ Presumed44 w 를 닫으려면 (1) 당초 양도자가 배우자등에게 직접 양도한 것이 아니라는 사실(conveyed = false 또는 양수인의 가족관계), (2) 시행령 제41조 제2항 제6호 '친지' 말고 다른 호의 특수관계도 없다는 판단(¬ intermediaryRelated)이 필요한데, 판결문에는 둘 다 구절이 없다. 판결문은 소외인들이 원고에게 주식을 양도했다는 것과 '친지' 관계가 증명되지 않았다는 것만 말하고, 누가 당초 양도자이고 누가 그 배우자등인지, 재양도가 언제 있었는지 적지 않았다. 친지 관계가 증명되지 않았다는 부분만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "상속세법 제34조 제2항의 특수관계" -/
  f1 : w.statute = .inheritanceTaxAct

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "원고와 그들 사이가 친한 관계였다고 인정할만한 증거가 없음" -/
  a1 : ¬ w.closeAtTransfer

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ (OldAct w ∧ w.closeAtTransfer) := by
  exact fun h => ha.a1 h.2

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    statute := .inheritanceTaxAct }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.Presumption.Cases.C88Nu7132
