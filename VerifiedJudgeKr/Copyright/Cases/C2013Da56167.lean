import VerifiedJudgeKr.Copyright.Rules

/-!
# 대법원 2016-04-28 선고 2013다56167 (저작인접권등부존재확인)

원문: precedent-kr `민사/대법원/대법원_2016-04-28_2013다56167.md` (sha256 `2ebbc45f40ed55cf…`).
문장 대장: `docs/copyright/ledger/2013다56167.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Copyright.Ledger.Cases.C2013Da56167

namespace I1

/-!
## 쟁점 2013다56167-1 — 검증용(사후 검증)

법원의 결론: 저작권 침해 성립 여부가 아닌 쟁점(손해액·계약 해석·절차·다른 법령)
[s21] 원문: "3) 이와 같이 소외인이 이 사건 음반을 제작하는 데 있어서 담당한 역할과 관여의 정도 및 원고와의 관계, 특히 소외인이 이 사건 음반의 제작에 소요되는 비용을 전부 부담하였고 제작된 음반의 판매를 자신의 책임하에 수행한 사정 등을 종합하여 보면, 소외인은 이 사건 음반의 저작권을 자신에게 귀속시킬 의사를 가지고 음반의 제작 과정을 전체적으로 기획하고 책임을 진 법률상의 주체로 볼 수 있고, 반면에 원고는 비록 이 사건 음반에 수록된 음악을 대부분 작사·작곡·편곡하고, 그 음악의 연주나 가창 등으로 음반의 제작 과정에 기여를 한 것으로 볼 수 있지만, 이와 같은 행위는 소외인의 기획과 책임으로 제작된 이 사건 음반의 구체적인 녹음 과정에 있어서 사실적·기능적으로 기여를 한 것에 불과하므로 이를 이 사건 음반의 제작을 전체적으로 기획하고 책임을 지는 법률상의 주체로서의 행위라고 보기에는 부족하다."

**미증명** (rule_gap): 구 저작권법상 음반에 관한 저작자 결정 기준([s15])을 옮긴 규칙이 없다. 적용 판단([s21])은 '전체적으로 기획하고 책임을 진 법률상 주체'라는 기준 자체를 말해 전제로 받으면 결론이 된다.
-/

end I1

namespace I2

/-!
## 쟁점 2013다56167-2 — 검증용(사후 검증)

법원의 결론: 저작권 침해 성립 여부가 아닌 쟁점(손해액·계약 해석·절차·다른 법령)
[s36] 원문: "구 저작권법에는 저작권자의 권리로서 전송권이 규정되어 있지 아니하였으나 2000. 1. 12. 법률 제6134호로 개정된 저작권법은 제18조의2로 저작권자의 전송권을 신설하였는데 위 개정법률이 신설된 전송권에 관하여 소급효를 제한하는 규정을 두지 아니하였고, 이 사건 음반의 성격상 전송권이 인정될 여지가 없다는 등의 특별한 사정도 없는 이상 위 개정법률에 따라 이 사건 음반에 관하여도 전송권이 인정된다."

이 판결이 스스로 세운 법리로 증명함: old_work_transmission
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "1987년 저작권법 시행 전에 공표된 것임을 알 수 있으므로" -/
  f1 : w.recordReleasedBefore = some 19870701
  /-- [s20] 원문: "판매용 음반을 만들어 음반회사를 통해 판매하였는데" -/
  f2 : w.recordSoldCommercially
  /-- [s25] 원문: "소외인이 2008년 이후 사망한 이상" -/
  f3 : w.recordPlannerDiedInOrAfter = some 2008

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s21] 원문: "소외인은 이 사건 음반의 저작권을 자신에게 귀속시킬 의사를 가지고 음반의 제작 과정을 전체적으로 기획하고 책임을 진 법률상의 주체로 볼 수 있고" -/
  a1 : w.plannerIsRecordAuthor
  /-- [s36] 원문: "이 사건 음반의 성격상 전송권이 인정될 여지가 없다는 등의 특별한 사정도 없는 이상" -/
  a2 : ¬ w.transmissionUnsuitable

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : (∀ t, 20000701 ≤ t → t ≤ 20381231 → OldRecordTransmissionRight w t) ∧ NoRentalRight w := by
  refine ⟨fun t h1 h2 => .before1987 19870701 hf.f1 (by decide) (.lifePlus30 2008 ha.a1 hf.f3 ?_) h1 ha.a2,
    .releasedBefore1994 19870701 hf.f2 hf.f1 (by decide)⟩
  exact h2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    recordReleasedBefore := some 19870701
    recordSoldCommercially := True
    recordPlannerDiedInOrAfter := some 2008
    plannerIsRecordAuthor := True
    transmissionUnsuitable := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Copyright.Ledger.Cases.C2013Da56167
