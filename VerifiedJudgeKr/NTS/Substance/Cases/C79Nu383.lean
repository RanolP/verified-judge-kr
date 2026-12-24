import VerifiedJudgeKr.NTS.Substance.Rules

/-!
# 대법원 1980-03-11 선고 79누383 (행정처분(법인세등부과처분)취소)

원문: precedent-kr `세무/대법원/대법원_1980-03-11_79누383.md` (sha256 `7324701f07102be7…`).
문장 대장: `docs/nts14/ledger/79누383.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Substance.Cases.C79Nu383

namespace I1

/-!
## 쟁점 79누383-1 — hold-out(사후 검증)

법원의 결론: 과세처분이 위법하다
[s10] 원문: "위법하여 취소한다고 판단하였음은"

이 판결이 스스로 세운 법리로 증명함: forged_shareholder
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "소외인이 바라는 바가 있어 원설시 회사의 주주 아닌 원고를 임의로 주주로 꾸몄다" -/
  f1 : .holder ∈ w.listedWithoutConsent
  /-- [s10] 원문: "원고에게 한 피고의 본건 부과처분" -/
  f2 : w.taxed = some .holder

theorem holding (w : World) (hf : Findings w) : ForgedShareholderNotLiable w := by
  exact ⟨hf.f1, hf.f2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    listedWithoutConsent := [.holder],
    taxed := some .holder }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Substance.Cases.C79Nu383
