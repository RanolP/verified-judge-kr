import VerifiedJudgeKr.NTS.Refund.Rules

/-!
# 대법원 2017-12-13 선고 2015두52296 (취득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2017-12-13_2015두52296.md` (sha256 `962380f1989be427…`).
문장 대장: `docs/nts45/ledger/2015두52296.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Refund.Cases.C2015Du52296

namespace I1

/-!
## 쟁점 2015두52296-1 — 검증용(사후 검증)

법원의 결론: 경정청구가 적법하지 않다(쟁점이 된 요건을 갖추지 못했다)
[s17] 원문: "이러한 원심의 판단은 앞에서 본 법리에 기초한 것으로서, 거기에 상고이유 주장과 같이 후발적 경정청구사유에 관한 법리를 오해한 잘못이 없다"

**미증명** (no_facts): 규칙의 Ground는 판결 등의 사유에 대해 제1호(Ground1) 말고 시행령 제4호의 준하는 사유(Decree4 = similar ∧ AfterDue)도 열어 둔다. 판결문에는 제1호의 '다른 것으로 확정' 요건을 부정하는 판단(a1)만 있고, 준하는 사유가 아니라는 판단 구절도, 법정신고기한·확정일의 날짜도 없어 Decree4를 부정할 수 없다. 남는 구절은 '화해권고결정은 후발적 경정청구사유에 해당하지 아니한다'(s16 (3))뿐인데 이것은 이 쟁점의 결론 자체라 전제로 받지 않았다. 제1호에 해당하지 않는다는 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "화해권고결정이 확정된 사실은 인정되나" -/
  f1 : w.event = .ruling .settlement
  /-- [s10] 원문: "이 사건 토지에 관한 취득세 등을 원고에게 부과한 것은 정당하고" -/
  f2 : w.levy = .other

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s16] 원문: "법률효과가 다른 것으로 확정되었다고 볼 수 없고" -/
  a1 : ¬ FixedOtherwise w

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Ground1 w .settlement := by
  have _ := hf.f1
  intro h
  simp only [Ground1] at h
  exact ha.a1 h.2

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    event := .ruling .settlement }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl⟩, ⟨?_⟩⟩
  simp [FixedOtherwise, SuretyFixed, model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Refund.Cases.C2015Du52296
