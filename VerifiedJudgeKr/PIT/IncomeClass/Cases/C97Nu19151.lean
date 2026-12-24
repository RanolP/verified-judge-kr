import VerifiedJudgeKr.PIT.IncomeClass.Rules

/-!
# 대법원 1999-05-25 선고 97누19151 (갑종근로소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1999-05-25_97누19151.md` (sha256 `0d7600bce6f08789…`).
문장 대장: `docs/pit20/ledger/97누19151.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.IncomeClass.Cases.C97Nu19151

namespace I1

/-!
## 쟁점 97누19151-1 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s9] 원문: "심리를 다하지 아니함으로써 판결에 영향을 미친 위법"

**미증명** (court_undetermined): 대법원은 특별한 사정이 없으면 전액이 대표이사에게 귀속된다고 하면서, 특별한 사정을 심리하지 않은 원심을 파기환송했다. 주된 요건만 partial로 증명한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "원고의 대표이사 소외 1" -/
  f1 : w.insider = some true
  /-- [s8] 원문: "원고의 대표이사 소외 1에게 지급되었으므로" -/
  f2 : w.divertedToSelf = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : DivertedByInsider w := by
  exact ⟨hf.f1, hf.f2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    insider := some true
    divertedToSelf := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.IncomeClass.Cases.C97Nu19151
