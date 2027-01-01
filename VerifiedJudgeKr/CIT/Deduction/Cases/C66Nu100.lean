import VerifiedJudgeKr.CIT.Deduction.Rules

/-!
# 대법원 1966-11-29 선고 66누100 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1966-11-29_66누100.md` (sha256 `05520f9a1d138323…`).
문장 대장: `docs/cit19/ledger/66누100.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Deduction.Cases.C66Nu100

namespace I1

/-!
## 쟁점 66누100-1 — hold-out(사후 검증)

법원의 결론: 손금에 산입한다
[s16] 원문: "이를 1963년 사업년도의소득금액계산상 손금으로 산입하여야할 것임에도 불구하고"

이 판결이 스스로 세운 법리로 증명함: decree_conflict
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "1963.10.1 개시되어 1964.9.30 종료하는 원고회사의 1963년 사업년도" -/
  f1 : w.fyStart = some 19631001
  /-- [s10] 원문: "1961년 사업년도 (1961.10.1개시 1962.9.30종료)에서 발생한 결손금" -/
  f2 : w.lossFyStart = some 19611001
  /-- [s10] 원문: "1961년 사업년도 (1961.10.1개시 1962.9.30종료)에서 발생한 결손금" -/
  f3 : w.lossFyEnd = some 19620930
  /-- [s10] 원문: "손금에 산입하고 남은 결손금액" -/
  f4 : w.lossRemaining = true

theorem holding (w : World) (hf : Findings w) : Deductible w := by
  exact .carryover 19631001 19611001 19620930 hf.f1 hf.f2 hf.f3 hf.f4 (by decide) (by decide) (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    fyStart := some 19631001
    lossFyStart := some 19611001
    lossFyEnd := some 19620930
    lossRemaining := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Deduction.Cases.C66Nu100
