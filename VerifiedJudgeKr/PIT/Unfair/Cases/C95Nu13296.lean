import VerifiedJudgeKr.PIT.Unfair.Rules

/-!
# 대법원 1997-02-14 선고 95누13296 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1997-02-14_95누13296.md` (sha256 `09f6db20ca6c1b7a…`).
문장 대장: `docs/pit101/ledger/95누13296.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Unfair.Cases.C95Nu13296

namespace I1

/-!
## 쟁점 95누13296-1 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s12] 원문: "원심판결을 파기하고 사건을 원심법원에 환송"

**미증명** (court_undetermined): 저가양도라고 단정하기 어렵다며 파기환송했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(1994. 12. 22. 법률 제4803호로 전문 개정되기 전의 것) 제55조 제1항" -/
  f1 : w.basis = .art55
  /-- [s7] 원문: "사업 일체를 소외 회사에게 포괄적으로 양도한" -/
  f2 : w.deal = .sale
  /-- [s7] 원문: "합계 금 556,630,380원" -/
  f3 : w.price = 556630380

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .art55
    deal := .sale
    price := 556630380 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Unfair.Cases.C95Nu13296
