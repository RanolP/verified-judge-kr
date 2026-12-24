import VerifiedJudgeKr.PIT.Transfer.Rules

/-!
# 대법원 1997-05-07 선고 96누16704 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1997-05-07_96누16704.md` (sha256 `beb7d6ff705f9687…`).
문장 대장: `docs/pit88/ledger/96누16704.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Transfer.Cases.C96Nu16704

namespace I1

/-!
## 쟁점 96누16704-1 — hold-out(사후 검증)

법원의 결론: 과세대상인 양도가 있다
[s9] 원문: "원심이 같은 취지에서"

**미증명** (rule_gap): 다툼은 토지 합필을 위한 교환이 실질적 교환인지였다(s8, s9, 85누756과 같은 쟁점). 규칙은 교환의 목적을 읽지 않아 form = exchange만으로는 그 판단 없이 성립한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "이 사건 토지 지분" -/
  f1 : w.asset = some .realEstate

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : InScope w := by
  simp [InScope, hf.f1]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asset := some .realEstate }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Transfer.Cases.C96Nu16704
