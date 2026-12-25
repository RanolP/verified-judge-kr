import VerifiedJudgeKr.NTS.PenaltyKind.Rules

/-!
# 대법원 2018-11-29 선고 2015두56120 (관세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2018-11-29_2015두56120.md` (sha256 `f313bac71face4ae…`).
문장 대장: `docs/nts47/ledger/2015두56120.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.PenaltyKind.Cases.C2015Du56120

namespace I1

/-!
## 쟁점 2015두56120-1 — 검증용(사후 검증)

법원의 결론: 위법
[s26] 원문: "위 가산세의 납세의무는 인정될 수 없다"

이 판결이 스스로 세운 법리로 증명함: noBaseNoPenalty
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s25] 원문: "국세기본법 제47조의3에 따른 과소신고 가산세" -/
  f1 : w.kind = some .underReport
  /-- [s13] 원문: "원고에게 그에 대한 관세와 부가가치세의 각 본세를 감면하여 환급하였으나" -/
  f2 : w.baseCancelled = some true

theorem holding (w : World) (hf : Findings w) : ¬ Lawful w := by
  intro h
  exact (h.2.1 (by rw [hf.f1]; decide)).1 hf.f2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .underReport
    baseCancelled := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2015두56120-2 — 검증용(사후 검증)

법원의 결론: 위법
[s33] 원문: "관세와 부가가치세의 납부세액이 존재하지 않게 된 이상 가산세도 존재하지 않는다고 판단한 것은 앞서 본 법리에 따른 것으로서"

이 판결이 스스로 세운 법리로 증명함: noBaseNoPenalty
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "관세 가산세 334,581,380원" -/
  f1 : w.kind = some .customsShortfall
  /-- [s13] 원문: "원고에게 그에 대한 관세와 부가가치세의 각 본세를 감면하여 환급하였으나" -/
  f2 : w.baseCancelled = some true

theorem holding (w : World) (hf : Findings w) : ¬ Lawful w := by
  intro h
  exact (h.2.1 (by rw [hf.f1]; decide)).1 hf.f2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .customsShortfall
    baseCancelled := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.PenaltyKind.Cases.C2015Du56120
