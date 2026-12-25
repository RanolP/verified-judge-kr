import VerifiedJudgeKr.VAT.Exempt.Rules

/-!
# 대법원 2008-10-09 선고 2008두11594 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2008-10-09_2008두11594.md` (sha256 `9e36a11bd0719637…`).
문장 대장: `docs/vat26/ledger/2008두11594.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Exempt.Cases.C2008Du11594

namespace I1

/-!
## 쟁점 2008두11594-1 — 보정용

법원의 결론: 면세 대상이 아니다
[s10] 원문: "위와 같은 원심의 판단은 정당하고"

**미증명** (no_facts): 법리는 치료·예방이 아니어도 의료인이 하지 않으면 위해 우려가 있는 행위를 의료행위에 넣는데, 이 사건 피부관리에 위해 우려가 없다는 구절이 없다(일반 피부관리실에서 행해진다는 구절은 필수 부수성 부정에 쓰였다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "이 사건 피부과의원을 공동 운영하는 원고들" -/
  f1 : w.medicalSupplier = some true
  /-- [s9] 원문: "담당 피부관리사를 통해 피부관리 등의 용역을 제공하여 왔는데" -/
  f2 : w.activity = .skinCare

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "그 주된 목적이 질병의 치료나 예방에 있다기보다" -/
  a1 : ¬ w.treatsOrPrevents
  /-- [s9] 원문: "의료보건용역에 반드시 부수되어야 하는 것은 아닌 점" -/
  a2 : ¬ w.necessarilyIncidental

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    medicalSupplier := some true
    activity := .skinCare }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Exempt.Cases.C2008Du11594
