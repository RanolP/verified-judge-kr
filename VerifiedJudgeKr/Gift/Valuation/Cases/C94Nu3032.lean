import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 1994-10-28 선고 94누3032 (상속세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1994-10-28_94누3032.md` (sha256 `778275624e148f00…`).
문장 대장: `docs/inh60/ledger/94누3032.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C94Nu3032

namespace I1

/-!
## 쟁점 94누3032-1 — hold-out(사후 검증)

법원의 결론: 과세관청의 평가방법이 적법하다
[s7] 원문: "위 기준시가액표(고시) 자체가 그 효력이 없다거나 실질과세의 원칙에 반하는 것으로 볼 수는 없다"

**미증명** (rule_gap): 쟁점은 국세청장이 시행령의 위임에 따라 작성·공고한 특정지역 기준시가액표(고시)가 효력이 없거나 실질과세의 원칙에 반하는지다. 규칙은 보충적 평가방법의 산식·기준을 w.suppApplied로만 받고, 고시 자체의 효력은 담고 있지 않다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세법(1990.12.31. 법률 제4283호로 개정되기 전의 것) 제9조" -/
  f1 : w.act = some .old
  /-- [s9] 원문: "상속재산평가를 한 피고의 이 사건 과세처분" -/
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
## 쟁점 94누3032-2 — hold-out(사후 검증)

법원의 결론: 과세관청의 평가방법이 위법하다
[s9] 원문: "원심이 위 상속재산에 관하여 그 시가산정이 어려움을 전제로 하여 특정지역 배율방식에 따라 상속재산평가를 한 피고의 이 사건 과세처분을 정당하다고 판단한 것은 ‘시가를 산정하기 어려운 사정’의 주장입증책임에 관한 법리를 오해하여 판결에 영향을 미친 위법을 저지른 것"

**미증명** (rule_gap): 법원의 판단은 증명책임에 관한 것이다: 시가를 산정하기 어려워 보충적 평가방법을 택할 수밖에 없었다는 점의 주장·입증책임이 과세관청에 있는데 피고가 아무런 주장·입증을 하지 않았고 달리 자료도 없다(s8). 규칙은 요건의 성립만 말하고 증명책임을 담고 있지 않다. 규칙의 ¬ HardToAssess w는 '시가인 가액 자료가 있다'는 뜻인데, 판결문은 시가로 볼 가액 자료를 하나도 들지 않았고 시가 산정이 어렵지 않았다고 판단한 구절도 없다. '어려운 사정의 입증이 없다'를 ¬ HardToAssess w로 받으면 구절보다 더 말하게 되어 판단 전제로 두지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세법(1990.12.31. 법률 제4283호로 개정되기 전의 것) 제9조" -/
  f1 : w.act = some .old
  /-- [s9] 원문: "상속재산평가를 한 피고의 이 사건 과세처분" -/
  f2 : w.cause = .inheritance
  /-- [s9] 원문: "특정지역 배율방식에 따라 상속재산평가를 한 피고의 이 사건 과세처분" -/
  f3 : w.method = .supplementary

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ HardToAssess w → ¬ Lawful w := by
  intro hh
  refine not_lawful_supp_of_market hf.f3 hh ?_
  intro hd
  have hn := hd.1
  simp [NewLaw, hf.f1] at hn

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .old
    cause := .inheritance
    method := .supplementary }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, rfl⟩

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.Valuation.Cases.C94Nu3032
