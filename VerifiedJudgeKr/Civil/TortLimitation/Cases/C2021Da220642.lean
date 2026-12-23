import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2021-11-11 선고 2021다220642 (구상금)

원문: precedent-kr `민사/대법원/대법원_2021-11-11_2021다220642.md` (sha256 `5cb2da47949f1b0b…`).
문장 대장: `docs/tort766/ledger/2021다220642.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2021Da220642

namespace I1

/-!
## 쟁점 2021다220642-1 — 검증용(사후 검증)

법원의 결론: 시효가 완성되어 청구권이 소멸했다
[s21] 원문: "별지 내역 기재 제1 내지 제6의 각 보험금 지급으로 인한 손해배상청구권은 불법행위를 한 날부터 10년이 도과하여 시효로 소멸하였다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s26] 원문: "원고의 선택적 청구 중 불법행위로 인한 손해배상청구" -/
  f1 : w.basis = .tort
  /-- [s15] 원문: "원고는 2018. 12. 3. 피고의 기망으로 인하여 피고에게 별지 내역 기재 보험금을 지급하는 손해를 입었다고 주장하면서 보험금 상당의 손해배상청구 또는 부당이득의 반환을 구하는 이 사건 소를 제기하였다" -/
  f2 : w.claimDate = some 20181203

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s21] 원문: "별지 내역 기재 제1 내지 제6의 각 보험금은 이 사건 소 제기일로부터 역산하였을 때 10년 이전에 지급된 것이어서" -/
  a1 : ∃ t, w.tortOn t ∧ ∀ c, w.claimDate = some c → addYears t 10 < c

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Lapsed w := by
  obtain ⟨t, ht, h⟩ := ha.a1
  exact lapsed_of_long w (long_lapsed_of_ten w t 20181203 hf.f1 ht hf.f2 (h _ hf.f2))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimDate := some 20181203
    tortOn := fun d => d = 20080201 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl⟩, ⟨⟨20080201, rfl, ?_⟩⟩⟩
  intro c hc
  simp [model, World.base] at hc
  subst hc
  decide

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2021다220642-2 — 검증용(사후 검증)

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s26] 원문: "불법행위로 인한 손해배상채권에 상법상 단기소멸시효를 적용할 것은 아니어서 이 부분 주장이 배척될 경우임이 분명하므로"

**미증명** (rule_gap): 대법원이 이 부분에서 직접 판단한 것은 상법 제64조의 5년 상사시효가 불법행위 손해배상채권에 적용되지 않는다는 점이다(s9, s26). 규칙은 상사시효를 담고 있지 않아 이를 목표로 옮길 수 없다. 민법 제766조 제1항의 단기시효는 제1심이 배척했다는 경과만 적혀 있고(s16, s23) 안 날에 관한 인정·판단 구절이 없으며, 나머지(제7 내지 제19) 보험금의 지급일과 장기시효에 관한 구절도 없어 ¬ ShortLapsed w, ¬ LongLapsed w도 증명할 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s26] 원문: "원고의 선택적 청구 중 불법행위로 인한 손해배상청구" -/
  f1 : w.basis = .tort
  /-- [s15] 원문: "원고는 2018. 12. 3. 피고의 기망으로 인하여 피고에게 별지 내역 기재 보험금을 지급하는 손해를 입었다고 주장하면서 보험금 상당의 손해배상청구 또는 부당이득의 반환을 구하는 이 사건 소를 제기하였다" -/
  f2 : w.claimDate = some 20181203

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimDate := some 20181203 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.TortLimitation.Cases.C2021Da220642
