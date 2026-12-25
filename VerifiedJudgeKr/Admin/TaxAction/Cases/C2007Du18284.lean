import VerifiedJudgeKr.Admin.TaxAction.Rules

/-!
# 대법원 2010-02-25 선고 2007두18284 (경정거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2010-02-25_2007두18284.md` (sha256 `b30070fa8c6ed3b0…`).
원심: 서울고등법원 2007-08-10 선고 2006누31640, precedent-kr `세무/하급심/서울고등법원_2007-08-10_2006누31640.md` (sha256 `edcd593dcc4d2ca9…`).
제1심: 서울행정법원 2006-10-31 선고 2006구합12630, precedent-kr `세무/하급심/서울행정법원_2006-10-31_2006구합12630.md` (sha256 `e8f403fea4e56f1f…`).
문장 대장: `docs/adm19/ledger/2007두18284.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.TaxAction.Ledger.Cases.C2007Du18284

namespace I1

/-!
## 쟁점 2007두18284-1 — 보정용

법원의 결론: 대상이 될 수 없어 소가 부적법하다
[s9] 원문: "그것이 항고소송의 대상이 되는 거부처분에 해당하지 않는다고 본 원심의 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: no_reason_claim
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "받아들이지 아니하였다" -/
  f1 : w.act = some .refusalReply
  /-- [s9] 원문: "조리상의 경정청구권에 기초한 원고의 이 사건 경정청구" -/
  f2 : w.request = some .correctionClaim
  /-- [s9] 원문: "조리상의 경정청구권에 기초한 원고의 이 사건 경정청구" -/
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

end I1

namespace I2

/-!
## 쟁점 2007두18284-2 — 보정용

법원의 결론: 대상이 될 수 없어 소가 부적법하다
[s10] 원문: "환급거부결정 등은 납세의무자가 갖는 환급청구권의 존부나 범위에 구체적이고 직접적인 영향을 미치는 처분이 아니어서 항고소송의 대상이 되는 처분으로 볼 수 없는바"

이 판결이 스스로 세운 법리로 증명함: refund_internal
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [제1심 서울행정법원 2006-10-31 선고 2006구합12630 · b18] 원문: "원고의 감액경정 및 환급을 거부하였다"
  상급심이 수긍함: [s10] "같은 취지의 원심의 판단은 정당하고" -/
  f1 : w.act = some .refundDecision

theorem holding (w : World) (hf : Findings w) : Barred w := by
  exact .refundDecision hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .refundDecision }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Admin.TaxAction.Ledger.Cases.C2007Du18284
