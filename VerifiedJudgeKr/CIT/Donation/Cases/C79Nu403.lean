import VerifiedJudgeKr.CIT.Donation.Rules

/-!
# 대법원 1981-02-10 선고 79누403 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1981-02-10_79누403.md` (sha256 `d2f1abafc59106eb…`).
문장 대장: `docs/cit25/ledger/79누403.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Donation.Cases.C79Nu403

namespace I2

/-!
## 쟁점 79누403-2 — hold-out(사후 검증)

법원의 결론: 처분이 그르다(쟁점 부분)
[s41] 원문: "원고의 청구를 인용한 조처도 정당하며"

이 판결이 스스로 세운 법리로 증명함: sublimit_void
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s38] 원문: "접대비 등의 용인 한도액은 금 277,051,718원" -/
  f1 : w.statutoryLimit = some 277051718
  /-- [s38] 원문: "실제로 지출한 접대비등 총액은 위 한도금액에 미달되는 금197,767,869원" -/
  f2 : w.entertainmentTotal = some 197767869
  /-- [s39] 원문: "위 시행령 제44조의 2 소정의 기밀비 한도액을 초과하는 금액이라 하여 이를 손금 부인" -/
  f3 : w.disallowedUnderDecreeSublimit = true

theorem holding (w : World) (hf : Findings w) : SublimitDisallowanceUnlawful w := by
  exact .withinStatutory 197767869 277051718 hf.f3 hf.f2 hf.f1 (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    statutoryLimit := some 277051718
    entertainmentTotal := some 197767869
    disallowedUnderDecreeSublimit := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT.Donation.Cases.C79Nu403
