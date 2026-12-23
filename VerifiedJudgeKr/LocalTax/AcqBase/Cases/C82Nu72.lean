import VerifiedJudgeKr.LocalTax.AcqBase.Rules

/-!
# 대법원 1983-02-08 선고 82누72 (취득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1983-02-08_82누72.md` (sha256 `561dd8a44e41f77d…`).
문장 대장: `docs/acq10/ledger/82누72.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.AcqBase.Cases.C82Nu72

namespace I2

/-!
## 쟁점 82누72-2 — hold-out(사후 검증)

법원의 결론: 처분(신고)이 삼은 과세표준이 위법하다
[s15] 원문: "원심의 그와 같은 조치는 정당하다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [s9] 원문: "1977.7.16 그 준공인가를 받은 사실" -/
  f2 : w.acqDate = 19770716
  /-- [s15] 원문: "지방세법 제111조 제5항 제3호에 의하여 이 사건 취득세의 과세표준을 결정하고 이에 기하여 원고에 대한 취득세를 부과한 것" -/
  f3 : w.basis = some .actual
  /-- [s9] 원문: "원고 회사는 위 석고처리장 162,656평을 취득한 후" -/
  f4 : w.acquirerCorp = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s14] 원문: "위 162,656평에 상응한 금액을 그 취득가액으로 볼 수는 없다 할 것이고 달리 위 162,656평의 사실상 취득가액을 인정할 수 있는 원고 법인의 장부 등도 발견할 수 없으므로" -/
  a1 : ¬ w.booksProve

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ActualBarredOn w .corpBooks := by
  refine ⟨?_, hf.f3, Or.inl ?_⟩
  · simp [OldRegime, lawOff, hf.f1, hf.f2]
  · intro h
    exact ha.a1 h.2.2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    acqDate := 19770716
    basis := some .actual
    acquirerCorp := some true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.LocalTax.AcqBase.Cases.C82Nu72
