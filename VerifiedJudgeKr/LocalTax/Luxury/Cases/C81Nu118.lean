import VerifiedJudgeKr.LocalTax.Luxury.Rules

/-!
# 대법원 1982-09-14 선고 81누118 (재산세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1982-09-14_81누118.md` (sha256 `59432596f9d2d84c…`).
문장 대장: `docs/lux13/ledger/81누118.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Luxury.Cases.C81Nu118

namespace I1

/-!
## 쟁점 81누118-1 — hold-out(사후 검증)

법원의 결론: 중과한다(중과 처분이 적법하다)
[s10] 원문: "결국 이 사건 건물은 지방세법 소정의 재산세 중과세의 대상인 별장용 건축물에 해당한다고 판시하고 있는바, 기록에 의하여 살펴보니 원심의 위와 같은 사실인정과 그에 따른 판단조처는 정당하여 수긍이 가고"

**미증명** (no_facts): (1) 조문 버전을 고를 수 없다. 판결문에 '개정되기 전의 것' 표기가 없고 재산세 과세기준일(납세의무 성립일)도 없다(선고일은 쓰지 않는다). 그래서 VillaInForce, PropLandOk의 시기, DecreeV를 보일 수 없다. (2) 1989년까지의 정의가 요구하는 w.resortArea(산간·해변·강변 그 밖의 휴양지에 따로 소유)를 말한 구절이 없다. 건축물, 상시 거주하지 않음, 휴양·위락 용도만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "재산세 중과세의 대상인 별장용 건축물에 해당한다고 판시하고 있는바" -/
  f1 : w.tax = .property
  /-- [s10] 원문: "재산세 중과세의 대상인 별장용 건축물에 해당한다고 판시하고 있는바" -/
  f2 : w.ground = .villa
  /-- [s9] 원문: "세멘부록조 스레트즙 주택 1동 건평 10.5평 (이하 이 사건 건물이라고 한다)을 건립한 이래" -/
  f3 : w.object = .building
  /-- [s9] 원문: "주택 1동 1층 건평 40.84평, 2층 건평 39.94평 및 세멘부록조 스레트즙 주택 1동 건평 10.5평" -/
  f4 : w.habitable = true
  /-- [s9] 원문: "원고와 그의 가족 중 어느 누구도 이 사건 건물에 상주한 일이 없고" -/
  f5 : w.residedIn = false
  /-- [판결문 전체] 해당 표기가 없다. -/
  f6 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f7 : w.decreeBefore = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "원고나 그 가족의 휴양 또는 위락의 용도로 사용되는 건축물이라 할 것이며" -/
  a1 : w.leisureUse

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : Attached w ∧ w.residedIn = false ∧ w.leisureUse := by
  exact ⟨Or.inl (by simp [hf.f3]), hf.f5, ha.a1⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    tax := .property
    ground := .villa
    habitable := true
    leisureUse := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Luxury.Cases.C81Nu118
