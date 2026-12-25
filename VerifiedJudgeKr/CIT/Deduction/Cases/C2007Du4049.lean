import VerifiedJudgeKr.CIT.Deduction.Rules

/-!
# 대법원 2009-07-09 선고 2007두4049 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2009-07-09_2007두4049.md` (sha256 `5db4bca8832cfe59…`).
문장 대장: `docs/cit19/ledger/2007두4049.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Deduction.Cases.C2007Du4049

namespace I1

/-!
## 쟁점 2007두4049-1 — 보정용

법원의 결론: 손금에 산입한다
[s14] 원문: "이 사건 리스물건이 원고의 감가상각대상 자산에 해당한다고 본 결론에 있어서는 정당하고"

이 판결이 스스로 세운 법리로 증명함: depreciable
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "현금을 지급하고 구입한 사실" -/
  f1 : w.boughtForPrice = true
  /-- [s11] 원문: "원고는 이 사건 리스물건을 인도받아 제품생산 등에 사용하던 중" -/
  f2 : w.usedInBusiness = true

theorem holding (w : World) (hf : Findings w) : Deductible w := by
  exact .depreciation hf.f1 hf.f2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    boughtForPrice := true
    usedInBusiness := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Deduction.Cases.C2007Du4049
