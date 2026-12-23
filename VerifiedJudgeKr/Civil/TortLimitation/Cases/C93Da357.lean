import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 1993-07-27 선고 93다357 (손해배상(산))

원문: precedent-kr `민사/대법원/대법원_1993-07-27_93다357.md` (sha256 `4b279fe86582e959…`).
문장 대장: `docs/tort766/ledger/93다357.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C93Da357

namespace I1

/-!
## 쟁점 93다357-1 — hold-out(사후 검증)

법원의 결론: 시효가 완성되어 청구권이 소멸했다
[s8] 원문: "이 사건 손해배상청구권의 민법 제766조 제2항에 의한 소멸시효가 1981.5 29.부터 진행한다고 판단한 원심은 정당하다"

**미증명** (no_facts): Lapsed w에는 권리행사일(w.claimDate)이 필요한데 판결문에 소 제기일을 적은 문장이 없다. 법원은 장기시효의 기산점(1981. 5. 29.)만 판단했다. 이 사건 청구가 불법행위에 기한 것이라는 점(w.basis)도 법리를 말하는 구절 말고는 인정사실 구절이 없어 옮기지 않았고, 채권자(원고들)가 국가·지방자치단체가 아니라는 구절도 원고 1에 관한 것뿐이어서 옮기지 않았다. 불법행위를 한 날부터 10년의 말일이 1991. 5. 29.이라는 것만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "위 원고가 피고 회사의 콘크리트공으로 근무하던 중" -/
  f1 : w.debtor = .privateParty

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "판시 후유장해는 이 사건 사고일인 1981.5.29. 당시 현실적인 것으로 되었다고 봄이 상당하므로" -/
  a1 : w.tortOn 19810529

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ∃ t, w.tortOn t ∧ addYears t 10 = 19910529 := by
  exact ⟨19810529, ha.a1, by decide⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    tortOn := fun d => d = 19810529 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 93다357-2 — hold-out(사후 검증)

법원의 결론: 시효가 완성되어 청구권이 소멸했다
[s11] 원문: "피고회사가 원고들에 대하여 이 사건 사고로 인한 손해배상채무가 있음을 승인하였던 것이라고 볼 수는 없다고 판단하였는바, 원심의 위와 같은 판단은 정당하고"

**미증명** (no_facts): 법원의 결론은 승인에 따른 시효중단 재항변을 배척한 것이다. Lapsed w에는 권리행사일(w.claimDate)과 청구의 근거(w.basis)가 필요한데 판결문에 소 제기일을 적은 문장이 없고 청구 근거를 말하는 인정사실 구절도 없다. 또 중단 재항변이 성립하지 않는다는 것(¬ Interrupted w)은 허용 목표에 없다. 옮길 수 있는 판단(1990. 9. 14.의 증명은 승인이 아니다)만 전제로 적었고 부분 증명은 하지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "위 원고가 피고 회사의 콘크리트공으로 근무하던 중" -/
  f1 : w.debtor = .privateParty

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "판시 후유장해는 이 사건 사고일인 1981.5.29. 당시 현실적인 것으로 되었다고 봄이 상당하므로" -/
  a1 : w.tortOn 19810529
  /-- [s11] 원문: "같은 해 9.14.에는 위 시행령 제12조의 규정에 의한 위 원고 명의의 장해보상청구서에 위 원고가 피고 회사의 콘크리트공으로 근무하던 중 1981. 5. 29. 부상당하였다는 취지의 증명을 하여 주었던 사실을 인정할 수 있으나, 이는 위 원고가 산업재해 보험급여를 받는데 필요한 증명을 요구함에 따라 피고회사가 위 시행령 제34조 제2항의 규정에 따라 사업주로서 그 증명을 하여 준 것 또는 같은 조 제1항의 규정에 의하여 그 보험급여청구의 절차에 조력하여 준 것으로 보일 뿐, 위와 같은 사실만으로 피고회사가 원고들에 대하여 이 사건 사고로 인한 손해배상채무가 있음을 승인하였던 것이라고 볼 수는 없다" -/
  a2 : ¬ w.acknowledged 19900914

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    tortOn := fun d => d = 19810529 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.TortLimitation.Cases.C93Da357
