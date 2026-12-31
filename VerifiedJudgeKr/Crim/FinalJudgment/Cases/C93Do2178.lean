import VerifiedJudgeKr.Crim.FinalJudgment.Rules

/-!
# 대법원 1993-10-22 선고 93도2178 (공중위생법위반,풍속영업의규제에관한법률위반(인정된죄명:공중위생법위반))

원문: precedent-kr `형사/대법원/대법원_1993-10-22_93도2178.md` (sha256 `60cfadff8f453a2d…`).
문장 대장: `docs/jeop326/ledger/93도2178.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.FinalJudgment.Cases.C93Do2178

namespace I1

/-!
## 쟁점 93도2178-1 — 검증용(사후 검증)

법원의 결론: 다툰 공소기각 사유가 없다
[s23] 원문: "거기에 소론이 지적하는 이중기소의 위법이 있다 할 수 없다."

이 판결이 스스로 세운 법리로 증명함: joint_parts
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "1991.6.9.부터 같은 해 11.27.까지" -/
  f1 : w.earlierActs = some (19910609, 19911127)
  /-- [s11] 원문: "1992.1.부터 같은 해 10.7.까지" -/
  f2 : w.laterActs = some (19920101, 19921007)
  /-- [s19] 원문: "위 93노49 사건으로 공소제기된 사실" -/
  f3 : w.sameIndictment = some false
  /-- [s15] 원문: "사건)을 병합, 심리하고" -/
  f4 : w.consolidated = some true
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.laterCoversAll = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s21] 원문: "포괄적 일죄의 하나인 영업범에 해당한다고 봄이 상당하다" -/
  a1 : w.relation = some .continuing

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : JointlyTriedParts w ∧ ¬ DoubleCharge w := by
  have h : JointlyTriedParts w := ⟨ha.a1, ⟨_, _, hf.f1, hf.f2, Or.inl (by decide)⟩, hf.f3, hf.f4, by simp [hf.f5]⟩
  exact ⟨h, not_double_of_joint w h⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    relation := some .continuing
    coherent := by simp
    earlierActs := some (19910609, 19911127)
    laterActs := some (19920101, 19921007)
    sameIndictment := some false
    consolidated := some true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.FinalJudgment.Cases.C93Do2178
