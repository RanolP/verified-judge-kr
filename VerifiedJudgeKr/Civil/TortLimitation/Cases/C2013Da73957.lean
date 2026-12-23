import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2015-09-10 선고 2013다73957 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2015-09-10_2013다73957.md` (sha256 `d428ff1707242781…`).
문장 대장: `docs/tort766/ledger/2013다73957.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2013Da73957

namespace I3

/-!
## 쟁점 2013다73957-3 — 검증용(사후 검증)

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s85] 원문: "피고가 소멸시효의 완성을 주장하는 것은 신의성실의 원칙에 반하는 권리남용에 해당하여 허용될 수 없다고 할 것이다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s84] 원문: "2007. 4. 16. 피고를 상대로 이 사건 손해배상청구의 소를 제기한 사실" -/
  f1 : w.claimDate = some 20070416
  /-- [s84] 원문: "피고 산하 국방부" -/
  f2 : w.debtor = .state

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s85] 원문: "2004. 6. 28. 의문사위의 최종 조사결과가 발표될 때까지 위 원고들에게는 권리의 행사를 기대할 수 없는 객관적인 장애사유가 있었고" -/
  a1 : w.barLiftedOn 20040628
  /-- [s85] 원문: "위 원고들은 그러한 장애가 해소된 때부터 상당한 기간 내에 이 사건 손해배상청구의 소를 제기하였다고 할 것이므로" -/
  a2 : Timely w 20040628 20070416

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : DefenseBarred w := by
  exact Or.inr (Or.inr ⟨20040628, 20070416, Or.inl ha.a1, hf.f1, ha.a2⟩)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    debtor := .state
    claimDate := some 20070416
    barLiftedOn := fun d => d = 20040628
    specialDelay := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩⟩
  · simp [model, World.base]
  · simp [model, World.base]
  · simp [model, World.base]
  · exact .special (by simp [model, World.base]) (by decide)

#assert_no_extra_axioms consistent

end I3

end VJK.Civil.TortLimitation.Cases.C2013Da73957
