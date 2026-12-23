import VerifiedJudgeKr.Gift.Presumption.Rules

/-!
# 대법원 1989-09-12 선고 89누3168 (증여세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1989-09-12_89누3168.md` (sha256 `2ba5e7bed605a76f…`).
문장 대장: `docs/gift44/ledger/89누3168.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Presumption.Cases.C89Nu3168

namespace I1

/-!
## 쟁점 89누3168-1 — hold-out(사후 검증)

법원의 결론: 증여로 추정할 수 없다(요건이 없거나 양도가 없거나 적용 제외에 해당한다)
[s11] 원문: "판시금원을 그의 아버지로부터 증여받은 것으로 추정할 수 없다고 판단한 것은 정당하여"

이 판결이 스스로 세운 법리로 증명함: own_means
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "상속세법 제29조의2" -/
  f1 : w.statute = .inheritanceTaxAct

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "원고가 제재소, 다방 등을 경영하고 건물을 임대하는 등 사업을 하면서 예금까지 하고 있는 사실" -/
  a1 : w.ownMeans
  /-- [s8] 원문: "그 건축자금을 스스로 마련하였다고 볼만한 증빙이 있다고 판단하여 있는 바, 기록에 비추어 원심의 사실인정은 옳게 수긍이 가고" -/
  a2 : w.sourceExplained

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ FundPresumed w := by
  exact not_fundPresumed_of_ownMeans w ha.a1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    statute := .inheritanceTaxAct
    ownMeans := True
    sourceExplained := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.Presumption.Cases.C89Nu3168
