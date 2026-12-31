import VerifiedJudgeKr.NTS.GoodFaith.Rules

/-!
# 대법원 2001-06-15 선고 2000두2952 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2001-06-15_2000두2952.md` (sha256 `589de61f8cfb7f86…`).
문장 대장: `docs/nts15/ledger/2000두2952.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.GoodFaith.Cases.C2000Du2952

namespace I1

/-!
## 쟁점 2000두2952-1 — 보정용

법원의 결론: 원칙 위반이 아니다
[s21] 원문: "피고의 신의칙 위반에 관한 주장을 받아들이지 아니한 원심은 정당하여"

이 판결이 스스로 세운 법리로 증명함: retrial_suit
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "원고가 소외 2의 위증을 내세워 이 사건 재심의 소를 제기한 것은 신의칙에 위반되어 허용될 수 없다는 취지의 피고의 주장에 대하여는, 확정판결에 재심사유가 있는 경우 재심의 소를 제기하는 것은 헌법이 보장하는 재판청구권의 정당한 행사로서 그 자체만으로는 신의칙에 위반되거나 권리남용에 해당한다고 할 수 없으며, 또한 원고가 사기 기타 부정한 방법으로 조세포탈을 꾀하고 있음을 인정할 아무런 자료가 없는 이상 소송상의 주장을 변경하는 것" -/
  f1 : w.betrayalGrounds = [.retrialSuit, .laterContest]

theorem holding (w : World) (hf : Findings w) : ¬ TaxpayerBreachE w := by
  exact no_taxpayerE_of_harmless w (by simp [hf.f1, Conduct.harmless])

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    betrayalGrounds := [.retrialSuit, .laterContest] }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.GoodFaith.Cases.C2000Du2952
