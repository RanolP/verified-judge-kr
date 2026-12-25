import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 2014-01-23 선고 2013두18018 (취득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2014-01-23_2013두18018.md` (sha256 `c8b6d6425db60bbc…`).
문장 대장: `docs/acq7/ledger/2013두18018.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C2013Du18018

namespace I1

/-!
## 쟁점 2013두18018-1 — 보정용

법원의 결론: 성립하지 않는다
[s11] 원문: "원심의 위와 같은 판단은 정당하고"

**미증명** (other): 다툼은 대금의 "거의 전부" 지급 여부이다. ¬almostAllPaid는 그 판단 하나가 곧 결론이라 전제로 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "37,023,030,236원을 지급한 사실" -/
  f1 : w.subject = .property
  /-- [s9] 원문: "378억 원 중 37,023,030,236원을 지급한" -/
  f2 : ¬ w.paidInFull

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .property }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Acquisition.Cases.C2013Du18018
