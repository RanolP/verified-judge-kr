import VerifiedJudgeKr.CIT.Disposition.Rules

/-!
# 대법원 2012-07-26 선고 2010두382 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2012-07-26_2010두382.md` (sha256 `2275e3210fd614a8…`).
문장 대장: `docs/cit67/ledger/2010두382.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Disposition.Cases.C2010Du382

namespace I1

/-!
## 쟁점 2010두382-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s11] 원문: "사건을 다시 심리·판단하게 하기 위하여"

**미증명** (court_undetermined): 법리는 "사외유출을 인정할 만한 다른 사정이 없다면"이라는 조건부이고, 다른 사정의 유무는 환송심에 남았다. 이전 판단 전제는 원심 판단을 설명한 문장에 붙어 있었다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "테라닉스에 대한 같은 금액 상당의 미지급금 등 채무가 명목상으로만 계상되어 있는 사실" -/
  f1 : w.booking = some .fakeExpenseWithDebt

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    booking := some .fakeExpenseWithDebt }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Disposition.Cases.C2010Du382
