import VerifiedJudgeKr.PIT.Transfer.Rules

/-!
# 대법원 1985-12-24 선고 85누756 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1985-12-24_85누756.md` (sha256 `eb4ca51080356987…`).
문장 대장: `docs/pit88/ledger/85누756.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Transfer.Cases.C85Nu756

namespace I1

/-!
## 쟁점 85누756-1 — hold-out(사후 검증)

법원의 결론: 과세대상인 양도가 있다
[s9] 원문: "법리를 오해한 위법"

**미증명** (rule_gap): 다툼은 이 교환계약·지분이전등기가 실질적 교환인지, 합필을 위한 형식(명의신탁)인지였다(s7, s8). 대법원이 실질적 교환이라고 본 판단이 곧 결론이라 form = exchange를 사실로 받지 않는다. 형식상 교환과 실질 교환을 가르는 요건이 규칙에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "대 279.5평방미터" -/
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

end VJK.PIT.Transfer.Cases.C85Nu756
