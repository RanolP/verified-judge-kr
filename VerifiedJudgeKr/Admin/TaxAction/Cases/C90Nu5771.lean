import VerifiedJudgeKr.Admin.TaxAction.Rules

/-!
# 대법원 1990-12-26 선고 90누5771 (상속세등부과처분변경각하처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-12-26_90누5771.md` (sha256 `9398a2c08e0b4297…`).
문장 대장: `docs/adm19/ledger/90누5771.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.TaxAction.Ledger.Cases.C90Nu5771

namespace I1

/-!
## 쟁점 90누5771-1 — hold-out(사후 검증)

법원의 결론: 대상이 될 수 없어 소가 부적법하다
[s9] 원문: "원고의 본소를 부적법하다 하여 각하하였는바 이는 앞에서 적시한 법리 및 당원의 견해"

이 판결이 스스로 세운 법리로 증명함: no_reason_claim
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "1989.9.27.자로 이를 거부하는 취지의 회신" -/
  f1 : w.act = some .refusalReply
  /-- [s9] 원문: "상속지분에 따라 판시와 같이 감액변경하여 달라는 신청" -/
  f2 : w.request = some .correctionClaim

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "상속세법에서 규정하고 있지 아니한" -/
  a1 : w.claimBasis = some .notProvided

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Barred w := by
  exact .noClaimRight .notProvided hf.f1 hf.f2 ha.a1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .refusalReply
    request := some .correctionClaim
    claimBasis := some .notProvided }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.TaxAction.Ledger.Cases.C90Nu5771
