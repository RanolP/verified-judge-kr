import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 1992-07-24 선고 92누4840 (상속세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1992-07-24_92누4840.md` (sha256 `9e65fd1077464662…`).
문장 대장: `docs/inh60/ledger/92누4840.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C92Nu4840

namespace I1

/-!
## 쟁점 92누4840-1 — hold-out(사후 검증)

법원의 결론: 과세관청의 평가방법이 위법하다
[s9] 원문: "위 주택과 토지에 대하여 보충적 평가벙법을 사용하여 가액을 평가한 피고의 조치는 적법하다 할 수 없다"

**미증명** (rule_gap): 법원은 '시가를 산정하기 어렵다'는 점의 증명책임이 과세관청에 있는데 그 증명이 없다는 이유로 보충적 평가를 위법하다고 했다. 규칙은 요건의 성립만 말하고 증명책임을 담고 있지 않다. ¬ Lawful w를 끌어내려면 ¬ HardToAssess w, 곧 시가인 가액 자료가 있어야 하는데, 판결문은 시가 자료가 있다고 하지 않았다(한국감정원 소급감정은 일부 재산에 대해 감정불능이었다). '증명이 없다'를 '시가 자료가 있다'로 옮기면 구절보다 더 말하게 되어 판단 전제로 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세법(1988.12.26. 법률 제4022호로 개정되기 전의 것) 제9조 제2항" -/
  f1 : w.act = some .old
  /-- [s8] 원문: "1986.2.16. 사망한 소외 1로부터 이 사건 부동산(주택 2동 및 토지 13필지)을 공동상속하고서" -/
  f2 : w.cause = .inheritance
  /-- [s8] 원문: "1986.2.16. 사망한 소외 1로부터 이 사건 부동산(주택 2동 및 토지 13필지)을 공동상속하고서" -/
  f3 : w.baseDate = 19860216
  /-- [s8] 원문: "상속세법 제20조 소정기간 내에 상속신고를 하지 아니한 원고들" -/
  f4 : w.filedOn = none
  /-- [s9] 원문: "위 주택과 토지에 대하여 보충적 평가벙법을 사용하여 가액을 평가한 피고의 조치" -/
  f5 : w.method = .supplementary

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .old
    cause := .inheritance
    baseDate := 19860216
    filedOn := none
    method := .supplementary }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I3

/-!
## 쟁점 92누4840-3 — hold-out(사후 검증)

법원의 결론: 과세관청의 평가방법이 위법하다
[s11] 원문: "피고가 1988.11.경을 기준으로 상속재산가액을 평가한 것은 잘못된 것으로서 이 사건 과세처분은 이 사유만으로도 위법하다 아니할 수 없다"

이 판결이 스스로 세운 법리로 증명함: imposable_time
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세법(1988.12.26. 법률 제4022호로 개정되기 전의 것) 제9조 제2항" -/
  f1 : w.act = some .old
  /-- [s8] 원문: "1986.2.16. 사망한 소외 1로부터 이 사건 부동산(주택 2동 및 토지 13필지)을 공동상속하고서" -/
  f2 : w.cause = .inheritance
  /-- [s8] 원문: "1986.2.16. 사망한 소외 1로부터 이 사건 부동산(주택 2동 및 토지 13필지)을 공동상속하고서" -/
  f3 : w.baseDate = 19860216
  /-- [s8] 원문: "상속세법 제20조 소정기간 내에 상속신고를 하지 아니한 원고들" -/
  f4 : w.filedOn = none
  /-- [s8] 원문: "같은법시행령 제5조 제1항, 제2항 제1호에 규정된 보충적 평가방법에 의하여 이 사건 부동산의 가액을 평가하여 상속세 및 방위세를 부과한" -/
  f5 : w.method = .supplementary
  /-- [s11] 원문: "피고는 1987.5.21. 원고들에게 이 사건 부동산이 상속재산으로 적시된 상속세사전안내서를 보낸 바 있어 피고는 그 이전에 이미 이 사건 상속재산이 있음을 알았다고 볼 수 있고" -/
  f6 : ∃ k, w.knownOn = some k ∧ k ≤ 19870521
  /-- [s11] 원문: "피고는 1988.11.경을 기준으로 이사 건 상속재산가액을 평가하였으나" -/
  f7 : ∃ u, w.valuedAsOf = some u ∧ 19881001 ≤ u

theorem holding (w : World) (hf : Findings w) : w.special ≠ some true → ValuedTooLate w := by
  intro hs
  obtain ⟨k, hk, hk1⟩ := hf.f6
  obtain ⟨u, hu, hu1⟩ := hf.f7
  refine ⟨⟨by simp [OldLaw, hf.f1], by rw [hf.f3]; decide, hf.f4⟩, hs, 19870521, u, ⟨⟨k, hk, hk1⟩, ?_⟩, hu, Nat.lt_of_lt_of_le (by decide) hu1⟩
  rw [hf.f3]
  decide

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .old
    cause := .inheritance
    baseDate := 19860216
    method := .supplementary
    filedOn := none
    knownOn := some 19870520
    valuedAsOf := some 19881115 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Gift.Valuation.Cases.C92Nu4840
