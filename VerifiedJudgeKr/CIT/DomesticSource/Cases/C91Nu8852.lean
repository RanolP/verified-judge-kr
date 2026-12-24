import VerifiedJudgeKr.CIT.DomesticSource.Rules

/-!
# 대법원 1992-06-23 선고 91누8852 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1992-06-23_91누8852.md` (sha256 `b0d42cb85a42cad3…`).
문장 대장: `docs/cit93/ledger/91누8852.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.DomesticSource.Cases.C91Nu8852

namespace I1

/-!
## 쟁점 91누8852-1 — hold-out(사후 검증)

법원의 결론: 과세(원천징수 포함)가 적법하다
[s33] 원문: "국내원천소득이라고 본 원심의 판단은 옳고"

**미증명** (rule_gap): 다툼은 해외기자재 FOB 공급과 국외 훈련까지 포함한 플랜트 단위 건설판매의 소득이 모두 국내원천인지다. 규칙에는 일체의 거래로 보는 술어가 없고, 국내 공사만으로 증명하면 국외 급부 부분의 다툼 없이 성립한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "위 계약상의 공급자인 컨소시움" -/
  f1 : w.asserted = .business
  /-- [s13] 원문: "설비합리화 공사에 착공하여" -/
  f2 : w.workDoneInKR = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asserted := .business
    workDoneInKR := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.DomesticSource.Cases.C91Nu8852
