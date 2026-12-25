import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2019-11-14 선고 2018다233686 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2019-11-14_2018다233686.md` (sha256 `dafe404eff7a53a6…`).
문장 대장: `docs/tort766/ledger/2018다233686.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2018Da233686

namespace I3

/-!
## 쟁점 2018다233686-3 — 검증용(사후 검증)

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s45] 원문: "이 사건 위헌결정에 따라 원고들의 손해배상청구권에 대해서는 장기소멸시효가 적용되지 않으므로, 피고의 소멸시효 항변을 배척한 원심은 결론에 있어서는 정당하다"

이 판결이 스스로 세운 법리로 증명함: unconst
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s39] 원문: "원고들은 2013. 5. 22. 피고를 상대로" -/
  f1 : w.claimDate = some 20130522
  /-- [s39] 원문: "피고가 한 일련의 불법행위로 인하여 원고들 관련 수분배자들이 분배농지에 관한 소유권을 취득할 수 없게 되었음을 이유로 손해배상을 구하는 이 사건 소를 제기하였다" -/
  f2 : w.basis = .tort
  /-- [s24] 원문: "피고 산하 영등포구청장" -/
  f3 : w.debtor = .state
  /-- [s35] 원문: "위 재심판결은 2011. 12. 7. 확정되었다" -/
  f4 : w.acquittalFinalDate = some 20111207

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s42] 원문: "원고들의 손해배상청구는 과거사정리법 제2조 제1항 제4호에서 말하는 중대한 인권침해·조작의혹사건에서 공무원의 위법한 직무집행으로 인하여 입은 재산상 손해에 대한 국가배상청구에 해당하고" -/
  a1 : w.pastHistory34
  /-- [s42] 원문: "이 사건 위헌결정의 효력에 따라 원고들의 손해배상청구권에 대해서는" -/
  a2 : w.unconstApplies

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : LongExcluded w := by
  exact ⟨ha.a1, Or.inr ha.a2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    debtor := .state
    claimDate := some 20130522
    acquittalFinalDate := some 20111207
    pastHistory34 := True
    unconstApplies := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Civil.TortLimitation.Cases.C2018Da233686
