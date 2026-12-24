import VerifiedJudgeKr.PIT.Dividend.Rules

/-!
# 대법원 2010-10-28 선고 2008두19628 (배당소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2010-10-28_2008두19628.md` (sha256 `fc14f30f54466bd5…`).
문장 대장: `docs/pit17/ledger/2008두19628.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Dividend.Cases.C2008Du19628

namespace I1

/-!
## 쟁점 2008두19628-1 — 보정용

법원의 결론: 과세(쟁점에 관한 처분·원심)를 지지한다
[s14] 원문: "이와 같은 원심의 판단은 정당한 것으로 수긍할 수 있고"

이 판결이 스스로 세운 법리로 증명함: recharacterize
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "원고 회사가 망인으로부터 이 사건 주식을 취득한 것" -/
  f1 : w.holder = true
  /-- [s13] 원문: "이 사건 주식에 대하여 원고 회사와 매매계약을 체결한 2002. 10. 8." -/
  f2 : w.soldToIssuer = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "원고 회사가 망인으로부터 이 사건 주식을 취득한 것은 자본감소절차의 일환으로서" -/
  a1 : w.partOfReduction
  /-- [s13] 원문: "이 사건 주식의 양도차익" -/
  a2 : w.gain

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : DeemedDividend w := by
  exact .reduction hf.f1 (Or.inr ⟨hf.f2, ha.a1⟩) (Or.inr ha.a2)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    holder := true
    soldToIssuer := true
    partOfReduction := True
    gain := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Dividend.Cases.C2008Du19628
