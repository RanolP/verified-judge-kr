import VerifiedJudgeKr.PIT.Estimate.Rules

/-!
# 대법원 1982-09-28 선고 82누39 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1982-09-28_82누39.md` (sha256 `37338d5363c46cf4…`).
문장 대장: `docs/pit80/ledger/82누39.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Estimate.Cases.C82Nu39

namespace I1

/-!
## 쟁점 82누39-1 — hold-out(사후 검증)

법원의 결론: 과세(쟁점에 관한 처분·원심)를 지지하지 않는다
[s25] 원문: "높은 율에 의한 피고의 이건 부과처분은 합리성과 타당성을 결여한 추계과세처분으로서 위법하다고 할 것이다"

이 판결이 스스로 세운 법리로 증명함: punitive
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s25] 원문: "오로지 위장소득자를 응징한다는 정책적 고려에서 정해진 비율이라는 사실이 인정" -/
  f1 : w.rateOnlyToPunish = true

theorem holding (w : World) (hf : Findings w) : PunitiveRate w := by
  exact hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    rateOnlyToPunish := true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Estimate.Cases.C82Nu39
