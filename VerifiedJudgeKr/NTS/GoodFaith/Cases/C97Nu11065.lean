import VerifiedJudgeKr.NTS.GoodFaith.Rules

/-!
# 대법원 2000-01-21 선고 97누11065 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2000-01-21_97누11065.md` (sha256 `b4d24ff54a5eaa14…`).
문장 대장: `docs/nts15/ledger/97누11065.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.GoodFaith.Cases.C97Nu11065

namespace I1

/-!
## 쟁점 97누11065-1 — 보정용

법원의 결론: 원칙 위반이 아니다
[s17] 원문: "비과세관행에 관한 법리오해 등의 위법은 없다"

이 판결이 스스로 세운 법리로 증명함: omission_not_intent
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "과세대상확인에 어려운 점이 있어 과세가 누락된 사례가 적지 않았던 것일 뿐" -/
  f1 : w.practiceGrounds = [.nonTaxation]

theorem holding (w : World) (hf : Findings w) : ¬ PracticeBreach w := by
  exact no_practice_of_omission w (by simp [hf.f1])

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    practiceGrounds := [.nonTaxation] }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.GoodFaith.Cases.C97Nu11065
