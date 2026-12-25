import VerifiedJudgeKr.NTS.GoodFaith.Rules

/-!
# 대법원 1996-01-26 선고 95누15575 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1996-01-26_95누15575.md` (sha256 `aec583e0e7d62df5…`).
문장 대장: `docs/nts15/ledger/95누15575.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.GoodFaith.Cases.C95Nu15575

namespace I1

/-!
## 쟁점 95누15575-1 — hold-out(사후 검증)

법원의 결론: 원칙 위반이 아니다
[s9] 원문: "비과세관행이 성립되었다고 볼 수 없다고 판단한 것은 옳고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "피고가 원고에게 면세사업자용 사업자등록증을 교부하고 원고의 사업개시 이래 부가가치세를 과세하지 아니하였다는" -/
  f1 : w.practiceGrounds = [.bizRegistration, .nonTaxation]

theorem holding (w : World) (hf : Findings w) : ¬ PracticeBreach w := by
  exact no_practice_of_omission w (by simp [hf.f1])

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    practiceGrounds := [.bizRegistration, .nonTaxation] }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.GoodFaith.Cases.C95Nu15575
