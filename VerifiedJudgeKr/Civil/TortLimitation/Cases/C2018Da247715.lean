import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2022-11-30 선고 2018다247715 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2022-11-30_2018다247715.md` (sha256 `ab6025fafc28e744…`).
문장 대장: `docs/tort766/ledger/2018다247715.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2018Da247715

namespace I2

/-!
## 쟁점 2018다247715-2 — 검증용(사후 검증)

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s46] 원문: "이 사건 위헌결정의 효력에 따라 원고 1 등의 위 손해배상청구권에 대해서는 민법 제166조 제1항, 제766조 제2항, 구 예산회계법 제96조 제2항에 따른 장기소멸시효가 적용되지 아니하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s44] 원문: "원고들은 2015. 11. 3. 이 사건 소를 제기하였다" -/
  f1 : w.claimDate = some 20151103
  /-- [s45] 원문: "피고 대한민국에 대한 이 부분 손해배상청구" -/
  f2 : w.debtor = .state
  /-- [s45] 원문: "국가배상청구에 해당한다" -/
  f3 : w.basis = .tort
  /-- [s43] 원문: "2015. 5. 14. 검사의 상고가 기각되어 위 재심판결이 그대로 확정되었다" -/
  f4 : w.acquittalFinalDate = some 20150514

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s45] 원문: "원고 1 등의 피고 대한민국에 대한 이 부분 손해배상청구는 과거사정리법 제2조 제1항 제4호에서 말하는 중대한 인권침해사건·조작의혹사건에서 공무원의 위법한 직무집행으로 입은 손해에 대한 국가배상청구에 해당한다" -/
  a1 : w.pastHistory34
  /-- [s46] 원문: "이 사건 위헌결정의 효력에 따라 원고 1 등의 위 손해배상청구권에 대해서는" -/
  a2 : w.unconstApplies

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : LongExcluded w := by
  exact ⟨ha.a1, Or.inr ha.a2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    debtor := .state
    claimDate := some 20151103
    acquittalFinalDate := some 20150514
    pastHistory34 := True
    unconstApplies := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2018다247715-3 — 검증용(사후 검증)

법원의 결론: 시효가 완성되어 청구권이 소멸했다
[s51] 원문: "원심의 위와 같은 판단에 상고이유 주장과 같이 필요한 심리를 다하지 않은 채 논리와 경험의 법칙을 위반하여 자유심증주의의 한계를 벗어나거나 소멸시효에 관한 법리를 오해하고 판단을 누락하는 등으로 판결에 영향을 미친 잘못이 없다"

**미증명** (no_facts): 대법원은 피고 2 등(검사 2인과 감정인)의 소멸시효 항변이 권리남용이 아니라고 본 원심을 수긍했을 뿐(s50, s51), 이들에 대한 청구권에 어느 시효기간이 적용되고 기산점(안 날, 불법행위를 한 날)이 언제인지를 말하는 구절이 없다. knewOn·tortOn 판단이 없어 Lapsed w를 끌어낼 수 없다. 권리남용 재항변을 배척한 이유(장애 해소일·신뢰 부여일과 그로부터의 기간)도 '판시와 같은 이유'로만 적혀 있어 LateAfterRelief w도 끌어낼 수 없다(재심 무죄 확정일 2015. 5. 14.부터 소 제기일 2015. 11. 3.까지는 3년 안이다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s44] 원문: "원고들은 2015. 11. 3. 이 사건 소를 제기하였다" -/
  f1 : w.claimDate = some 20151103
  /-- [s43] 원문: "2015. 5. 14. 검사의 상고가 기각되어 위 재심판결이 그대로 확정되었다" -/
  f2 : w.acquittalFinalDate = some 20150514

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimDate := some 20151103
    acquittalFinalDate := some 20150514 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Civil.TortLimitation.Cases.C2018Da247715
