import VerifiedJudgeKr.Crim.TrafficAccident.Rules

/-!
# 대법원 2015-05-14 선고 2012도11431 (교통사고처리특례법위반)

원문: precedent-kr `형사/대법원/대법원_2015-05-14_2012도11431.md` (sha256 `268625b7fbf61185…`).
문장 대장: `docs/traffic3/ledger/2012도11431.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.TrafficAccident.Cases.C2012Do11431

namespace I1

/-!
## 쟁점 2012도11431-1 — 검증용(사후 검증)

법원의 결론: 공소를 제기할 수 없다(공소기각 사유)
[s9] 원문: "비록 피고인 차량이 공제조합에 가입하여 교통사고처리 특례법 제4조 제1항 본문의 사유가 있지만"

**미증명** (no_facts): Barred w에는 Covered(피고인이 사고 차를 운전했고 운전 중 사고였다)와 문제 된 신호위반 사유의 불해당이 필요하다. 피고인의 운전은 공소사실 요지에만 나오고 법원이 인정한 사실 문장이 없다. 신호위반에 관해서는 '신호를 위반한 과실로 이 사건 사고가 발생하였음을 인정하기에 부족하다'는 구절뿐이어서(증명 부족) 신호위반이 없었다는 인정이나 판단으로 옮기지 않았다(rules_notes 약속 1이 정하지 않은 경우).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "피해자로 하여금 2주간의 치료를 요하는 눈꺼풀 및 눈 주위의 열린 상처 등을 입게 하였다는 이 사건 교통사고처리특례법 위반의 공소사실" -/
  f1 : w.charge = .injury
  /-- [s9] 원문: "피고인이 교통신호를 위반하여 차량을 운행한 과실로" -/
  f2 : w.raised = some [.clause .signal]
  /-- [s9] 원문: "피고인 차량이 공제조합에 가입하여" -/
  f3 : ({ kind := .mutualAid } : Policy) ∈ w.policies

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "피고인 차량이 공제조합에 가입하여 교통사고처리 특례법 제4조 제1항 본문의 사유가 있지만" -/
  a1 : w.art4Policy ({ kind := .mutualAid } : Policy)

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : Insured w ∧ w.charge = .injury := by
  exact ⟨insured_intro w _ hf.f3 rfl ha.a1, hf.f1⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    raised := some [.clause .signal]
    policies := [{ kind := .mutualAid }]
    art4Policy := fun _ => True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.TrafficAccident.Cases.C2012Do11431
