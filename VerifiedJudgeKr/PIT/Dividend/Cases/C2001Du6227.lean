import VerifiedJudgeKr.PIT.Dividend.Rules

/-!
# 대법원 2002-12-26 선고 2001두6227 (배당소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2002-12-26_2001두6227.md` (sha256 `d99ee4233e7d604a…`).
문장 대장: `docs/pit17/ledger/2001두6227.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Dividend.Cases.C2001Du6227

namespace I1

/-!
## 쟁점 2001두6227-1 — 보정용

법원의 결론: 과세(쟁점에 관한 처분·원심)를 지지한다
[s9] 원문: "위와 같은 원심의 인정과 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: recharacterize
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "주주인 소외인" -/
  f1 : w.holder = true
  /-- [s8] 원문: "원고가 주주인 소외인 소유의 이 사건 주식을 매수하기에 앞서" -/
  f2 : w.soldToIssuer = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "이 사건 주식거래는 주식소각방법에 의한 자본감소절차의 일환으로 이루어진 것" -/
  a1 : w.partOfReduction
  /-- [s8] 원문: "그로 인하여 소외인이 얻은 이득" -/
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

end VJK.PIT.Dividend.Cases.C2001Du6227
