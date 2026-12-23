import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2001-09-25 선고 2000다16893 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2001-09-25_2000다16893.md` (sha256 `c8b0b69a57fc9e69…`).
문장 대장: `docs/tort766/ledger/2000다16893.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2000Da16893

namespace I1

/-!
## 쟁점 2000다16893-1 — 보정용

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s31] 원문: "피고의 소멸시효항변을 배척하였는바, 기록과 위 법리에 비추어 살펴보면, 원심의 위와 같은 사실인정과 판단은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s31] 원문: "원고의 이 사건 소 제기일인 1993. 5. 6." -/
  f1 : w.claimDate = some 19930506
  /-- [s31] 원문: "피고의 이 사건 불법행위로 인한 손해" -/
  f2 : w.basis = .tort

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s31] 원문: "원고의 이 사건 소 제기일인 1993. 5. 6. 이전까지는 원고 등이 피고의 이 사건 불법행위로 인한 손해를 현실적이고도 구체적으로 인식하지 못하였다고 할 것이라고 하여" -/
  a1 : ∀ k, w.knewOn k → 19930506 ≤ k

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ ShortLapsed w := by
  exact not_short_of_knew w 19930506 hf.f1 (fun k hk => le_addYears_of_le (ha.a1 k hk) (by decide))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimDate := some 19930506
    knewOn := fun d => d = 19930506 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl⟩, ⟨?_⟩⟩
  intro k hk
  simp [model, World.base] at hk
  subst hk
  decide

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2000다16893-2 — 보정용

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s34] 원문: "위 기간이 제척기간으로서 시효중단에 관한 법리가 적용되지 않음을 내세우는 이 부분 상고이유의 주장은 독자적 견해에 의한 것에 불과하여 받아들일 수 없다"

**미증명** (no_facts): 법원은 민법 제766조 제2항의 10년이 소멸시효기간이어서 시효중단 법리가 적용된다는 법리만 말하고 상고이유를 배척했다(s34). 이 법리는 규칙에 들어 있으나(장기 기간에도 Interrupted가 적용됨), 판결문에는 어떤 중단사유(승인·최고)가 언제 있었는지, 장기 기간의 기산일('불법행위를 한 날')이 언제인지를 이 쟁점에 관해 인정·판단한 문장이 없다. s31의 '1987. 10. 12. 탄도방조제의 착공에 의하여 피해가 발생하기 시작하여 … 1994년 1월경 어장으로서의 기능을 완전히 상실'은 단기시효(제3점)에 관한 인정이고 법원이 장기 기간의 기산일로 판단한 것이 아니어서 tortOn으로 옮기지 않았다. 그래서 Interrupted w도 ¬ LongLapsed w도 끌어낼 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s31] 원문: "원고의 이 사건 소 제기일인 1993. 5. 6." -/
  f1 : w.claimDate = some 19930506
  /-- [s31] 원문: "피고의 이 사건 불법행위로 인한 손해" -/
  f2 : w.basis = .tort

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimDate := some 19930506 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.TortLimitation.Cases.C2000Da16893
