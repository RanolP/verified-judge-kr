import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2020-04-29 선고 2018다286925 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2020-04-29_2018다286925.md` (sha256 `0b1704bdae09bda0…`).
문장 대장: `docs/tort766/ledger/2018다286925.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2018Da286925

namespace I1

/-!
## 쟁점 2018다286925-1 — 검증용(사후 검증)

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s20] 원문: "원고들의 손해배상청구권에 대해서는 민법 제166조 제1항, 제766조 제2항, 구 회계법 제32조에 따른 장기소멸시효가 적용되지 아니하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "피고 산하 내무부 치안국" -/
  f1 : w.debtor = .state
  /-- [s19] 원문: "원고들은 2017. 5. 15. 이 사건 소를 제기하였다" -/
  f2 : w.claimDate = some 20170515
  /-- [s17] 원문: "과거사정리위원회는 2009. 11. 17. 망인이 경산코발트광산사건에서 희생된 희생자임을 확인 또는 추정하는 내용의 진실규명결정을 하였다" -/
  f3 : w.truthFindingDate = some 20091117
  /-- [s11] 원문: "원고들의 피고에 대한 국가배상법 제2조에 따른 손해배상청구권을 인정한 다음" -/
  f4 : w.basis = .tort

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s20] 원문: "원고들의 손해배상청구는 과거사정리법 제2조 제1항 제3호에서 말하는 민간인 집단 희생사건에서 공무원의 위법한 직무집행으로 인하여 입은 손해에 대한 국가배상청구에 해당하고" -/
  a1 : w.pastHistory34
  /-- [s20] 원문: "이 사건 위헌결정의 효력에 따라 원고들의 손해배상청구권에 대해서는" -/
  a2 : w.pendingAtUnconst = true ∨ w.unconstApplies

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : LongExcluded w := by
  exact ⟨ha.a1, ha.a2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    debtor := .state
    claimDate := some 20170515
    truthFindingDate := some 20091117
    pastHistory34 := True
    unconstApplies := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.TortLimitation.Cases.C2018Da286925
