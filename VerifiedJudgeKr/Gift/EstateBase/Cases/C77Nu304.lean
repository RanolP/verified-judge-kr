import VerifiedJudgeKr.Gift.EstateBase.Rules

/-!
# 대법원 1979-06-12 선고 77누304 (상속세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1979-06-12_77누304.md` (sha256 `170cd9dc86b7eeb9…`).
문장 대장: `docs/inh13/ledger/77누304.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.EstateBase.Cases.C77Nu304

namespace I1

/-!
## 쟁점 77누304-1 — hold-out(사후 검증)

법원의 결론: 그 항목에 관한 과세가액 산정이 적법하다(가산·산입이 정당하거나 공제 부인이 정당하다)
[s27] 원문: "상속재산에 합산하여 소정의 공제액을 공제한 액을 과세가액으로 하여 상속세를 산출하였음은 정당하고"

**미증명** (no_facts): 판결문에 상속개시일이 없고 쟁점 조문 표기도 '법률 제2319호로써 개정된 것까지'여서(개정되기 전의 것 표기가 아님) 적용 판(GiftOld0)을 정할 수 없다. 수증자가 상속인인지 아닌지를 말하는 인정사실 구절도 없다(s14는 조문 내용).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s27] 원문: "피상속인이 증여한 재산" -/
  f1 : w.giftMade = true
  /-- [s27] 원문: "본건 상속개시전 1년 이내에 피상속인이 증여한 재산" -/
  f2 : w.giftTiming = .within 1

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s27] 원문: "본건 상속개시전 1년 이내에 피상속인이 증여한 재산" -/
  a1 : w.inStatutoryPeriod

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.giftMade = true ∧ w.inStatutoryPeriod := by
  exact ⟨hf.f1, ha.a1⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    giftMade := true
    giftTiming := .within 1
    inStatutoryPeriod := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.EstateBase.Cases.C77Nu304
