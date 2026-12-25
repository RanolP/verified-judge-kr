import VerifiedJudgeKr.PIT.Dividend.Rules

/-!
# 대법원 1992-03-13 선고 91누9916 (배당소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1992-03-13_91누9916.md` (sha256 `07034a65dbafaee6…`).
문장 대장: `docs/pit17/ledger/91누9916.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Dividend.Cases.C91Nu9916

namespace I1

/-!
## 쟁점 91누9916-1 — hold-out(사후 검증)

법원의 결론: 과세(쟁점에 관한 처분·원심)를 지지한다
[s28] 원문: "법인 합병시의 의제배당에 관한 법리를 오해한 위법이 있다"

이 판결이 스스로 세운 법리로 증명함: actual_outlay
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "자산재평가법에 의한 자산재평가적립금 1,300,000,000원" -/
  f1 : w.bonusSource = some .revaluationUnspecified
  /-- [s7] 원문: "1988.9.30." -/
  f2 : w.date = some 19880930

theorem holding (w : World) (hf : Findings w) : BonusExcluded w := by
  exact Or.inr (Or.inl ⟨Or.inr ⟨hf.f1, Or.inl (Or.inl ⟨_, hf.f2, by decide⟩)⟩, Or.inl (Or.inl ⟨_, hf.f2, by decide⟩)⟩)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    bonusSource := some .revaluationUnspecified
    date := some 19880930 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Dividend.Cases.C91Nu9916
