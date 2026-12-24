import VerifiedJudgeKr.Admin.TaxAction.Rules

/-!
# 대법원 2006-05-12 선고 2003두7651 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2006-05-12_2003두7651.md` (sha256 `dee6207743899572…`).
문장 대장: `docs/adm19/ledger/2003두7651.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.TaxAction.Ledger.Cases.C2003Du7651

namespace I2

/-!
## 쟁점 2003두7651-2 — 보정용

법원의 결론: 대상이 될 수 없어 소가 부적법하다
[s24] 원문: "위 회신이 거부처분에 해당함을 전제로 하는 원고의 이 사건 경정청구거부처분 취소청구는 부적법한 것"

이 판결이 스스로 세운 법리로 증명함: no_reason_claim
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s24] 원문: "위 회신이 거부처분에 해당함을 전제로 하는 원고의 이 사건 경정청구거부처분 취소청구" -/
  f1 : w.act = some .refusalReply
  /-- [s24] 원문: "조리상의 경정청구권에 기초한 원고의 이 사건 경정청구" -/
  f2 : w.request = some .correctionClaim
  /-- [s24] 원문: "조리상의 경정청구권에 기초한 원고의 이 사건 경정청구" -/
  f3 : w.claimBasis = some .reasonOnly

theorem holding (w : World) (hf : Findings w) : Barred w := by
  exact .noClaimRight .reasonOnly hf.f1 hf.f2 hf.f3

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .refusalReply
    request := some .correctionClaim
    claimBasis := some .reasonOnly }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Admin.TaxAction.Ledger.Cases.C2003Du7651
