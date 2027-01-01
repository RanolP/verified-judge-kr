import VerifiedJudgeKr.NTS.Substance.Rules

/-!
# 대법원 1988-12-13 선고 88누25 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1988-12-13_88누25.md` (sha256 `179f6c00d5a0e2a9…`).
문장 대장: `docs/nts14/ledger/88누25.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Substance.Cases.C88Nu25

namespace I1

/-!
## 쟁점 88누25-1 — hold-out(사후 검증)

법원의 결론: 과세처분(또는 과세관청의 처리)이 적법하다
[s11] 원문: "원심의 위와 같은 사실인정과 판단은"

이 판결이 스스로 세운 법리로 증명함: borrowed_name
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "처인 소외 이중춘의 명의로 사업자등록을 하여 놓고" -/
  f1 : w.nameAgreement
  /-- [s10] 원문: "이중춘의 명의로 사업자등록" -/
  f2 : .holder ∈ w.titled
  /-- [s10] 원문: "기계부속품의 제조업을 실질적으로 경영하는 사업자인데, 1984년 제2기분 부가가치세과세기간 중 소외 학교법인 백인학원에게 변압기 2대 등을 금 773,637원에, 1985년 제1기분 부가가치세과세기간 중 소외 덕우수산에게 소형 발전기 1대를 금 272,728원에 각 공급하고도" -/
  f3 : .behind ∈ w.operated
  /-- [s10] 원문: "원고에게 부과한 피고의 이사건 과세처분" -/
  f4 : w.taxed = some .behind

theorem holding (w : World) (hf : Findings w) : BorrowedNameOperatorTaxable w := by
  exact ⟨hf.f1, hf.f2, hf.f3, hf.f4⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    titled := [.holder],
    operated := [.behind],
    nameAgreement := True,
    taxed := some .behind }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Substance.Cases.C88Nu25
