import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 1993-06-11 선고 92누10029 (등록세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1993-06-11_92누10029.md` (sha256 `a38c179e9febe1d0…`).
문장 대장: `docs/metro13/ledger/92누10029.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C92Nu10029

namespace I1

/-!
## 쟁점 92누10029-1 — hold-out(사후 검증)

법원의 결론: 중과하지 않는다
[s19] 원문: "위 전산실이 들어 있는 이 사건 부동산의 취득등기는 등록세 중과의 요건을 갖추지 못하였다고 할 것이다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "지방세법 제138조 제1항 제3호" -/
  f1 : w.basis = .metroCorp
  /-- [s19] 원문: "이 사건 부동산의 취득등기는 등록세 중과의 요건을 갖추지 못하였다" -/
  f2 : w.tax = .registration
  /-- [s16] 원문: "이 사건 건물 내에 설치된 원고 회사의 전산실" -/
  f3 : w.eventKind = .branch
  /-- [s16] 원문: "본사와는 별도로 사업자등록도 하지 아니하였다면" -/
  f4 : w.branchRegistered = some false
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f6 : w.decreeBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f7 : w.decreeAsOf = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s19] 원문: "같은법 시행규칙 제55조의2 소정의 지점 또는 분사무소에 해당하지 아니하므로" -/
  a1 : ¬ BranchOk w

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Heavy w := by
  apply not_heavy_of_not_trigger w hf.f1
  simp only [TriggerMet, hf.f3]
  intro ⟨_, hb, _⟩
  exact ha.a1 hb

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    eventKind := .branch
    branchRegistered := some false }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨by constructor <;> simp [model, World.base], ⟨fun h => h.1⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Metro.Cases.C92Nu10029
