import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 1995-03-10 선고 94누14896 (상속세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1995-03-10_94누14896.md` (sha256 `94e95d12fe9c5f10…`).
문장 대장: `docs/inh60/ledger/94누14896.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C94Nu14896

namespace I1

/-!
## 쟁점 94누14896-1 — hold-out(사후 검증)

법원의 결론: 과세관청의 평가방법이 적법하다
[s9] 원문: "위 시행령 부칙 제2항이 조세법률주의 등 상고이유에서 지적하고 있는 원칙에 위배되는 무효의 규정이라고 해석할 수 없다는 취지의 원심의 판단은 정당하고"

**미증명** (rule_gap): 쟁점은 구 상속세법시행령(1990. 5. 1. 대통령령 제12993호) 부칙 제2항(신고기간 내에 신고된 것에 대한 평가는 개정 전 시행령에 의한다는 경과규정)이 모법의 위임 없이 만들어졌거나 평등권에 어긋나 무효인지다. 규칙은 평가방법의 요건(시가, 보충적 평가)만 옮겼고 시행령 부칙의 효력(위임 필요 여부, 위헌 여부)은 담고 있지 않다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세법 (1993.12.31. 법률 제4662호로 개정되기 전의 것) 제9조" -/
  f1 : w.act = some .old
  /-- [s16] 원문: "상속세과세가액으로 삼은 이 사건 과세처분" -/
  f2 : w.cause = .inheritance

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .old
    cause := .inheritance }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl⟩

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 94누14896-2 — hold-out(사후 검증)

법원의 결론: 과세관청의 평가방법이 적법하다
[s12] 원문: "조세법률주의에 위배되는 무효의 규정이라고 볼 수 없고"

**미증명** (rule_gap): 쟁점은 토지의 시가를 산정하기 어려울 때 개별공시지가에 의하도록 한 시행령 제5조 제2항 제1호 가목이 조세법률주의에 어긋나 무효인지다. 규칙은 그 조항을 w.suppApplied(보충적 평가방법을 법령대로 적용했다)로만 받고, 조항 자체의 효력은 담고 있지 않다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세법 (1993.12.31. 법률 제4662호로 개정되기 전의 것) 제9조" -/
  f1 : w.act = some .old
  /-- [s16] 원문: "상속세과세가액으로 삼은 이 사건 과세처분" -/
  f2 : w.cause = .inheritance

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .old
    cause := .inheritance }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl⟩

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 94누14896-3 — hold-out(사후 검증)

법원의 결론: 과세관청의 평가방법이 적법하다
[s16] 원문: "위 보충적 평가방법에 따라 평가한 가액을 상속세과세가액으로 삼은 이 사건 과세처분을 적법하다고 판단한데 상속재산의 보충적 평가방법에 관한 법리오해나 판례에 위반한 잘못이 없다"

**미증명** (no_facts): 판결문은 원심의 인정('그 판시와 같이')을 수긍한다고만 하고, 시가 후보가 된 가액 자료나 시가 산정이 어려운 사정을 적지 않았다. 시가를 산정하기 어렵다는 것은 판단 구절(s15) 하나뿐이어서 그것만으로 요건 하나(HardToAssess w)를 증명하면 순환이다. 개별공시지가를 법령대로 적용했다는 것(w.suppApplied)을 따로 판단한 구절도 없다(s16은 결론 문장이다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세법 (1993.12.31. 법률 제4662호로 개정되기 전의 것) 제9조" -/
  f1 : w.act = some .old
  /-- [s16] 원문: "상속세과세가액으로 삼은 이 사건 과세처분" -/
  f2 : w.cause = .inheritance
  /-- [s15] 원문: "이 사건 토지의 시가" -/
  f3 : w.asset = .land
  /-- [s15] 원문: "그 가액을 보충적 평가방법인 개별공시지가에 의하여 평가" -/
  f4 : w.method = .supplementary

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s15] 원문: "피고가 이 사건 토지의 시가를 산정하기 어려워" -/
  a1 : HardToAssess w

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.suppApplied → Lawful w := by
  intro hs
  simp only [Lawful, hf.f4]
  exact ⟨Or.inl ha.a1, hs⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .old
    cause := .inheritance
    asset := .land
    method := .supplementary }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl⟩, ⟨?_⟩⟩
  intro e he
  cases he

#assert_no_extra_axioms consistent

end I3

end VJK.Gift.Valuation.Cases.C94Nu14896
