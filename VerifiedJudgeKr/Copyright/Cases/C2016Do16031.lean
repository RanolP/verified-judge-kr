import VerifiedJudgeKr.Copyright.Rules

/-!
# 대법원 2017-10-26 선고 2016도16031 (저작권법위반·업무방해·위계공무집행방해)

원문: precedent-kr `형사/대법원/대법원_2017-10-26_2016도16031.md` (sha256 `215795be8e0579b2…`).
문장 대장: `docs/copyright/ledger/2016도16031.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Copyright.Ledger.Cases.C2016Do16031

namespace I1

/-!
## 쟁점 2016도16031-1 — 검증용(사후 검증)

법원의 결론: 저작자 허위표시 공표죄 성립
[s13] 원문: "저작권법위반죄가 성립한다고 판단한 것은 위 법리에 따른 것으로서"

이 판결이 스스로 세운 법리로 증명함: false_attribution
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "자신이 저작자가 아님에도 공저자로 표시되어" -/
  f1 : w.nonAuthorListedAsAuthor
  /-- [s16] 원문: "공저자로 표시되어 발행된 서적" -/
  f2 : w.publishedAsBook

theorem holding (w : World) (hf : Findings w) : w.publicTrustUnharmed ≠ some true → FalseAttributionPublication w := by
  exact fun h => .listed hf.f1 hf.f2 h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    nonAuthorListedAsAuthor := True
    publishedAsBook := True }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Copyright.Ledger.Cases.C2016Do16031
