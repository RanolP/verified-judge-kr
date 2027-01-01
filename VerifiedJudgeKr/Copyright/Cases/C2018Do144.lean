import VerifiedJudgeKr.Copyright.Rules

/-!
# 대법원 2021-07-15 선고 2018도144 (저작권법위반[표지갈이 저작권법위반 사건])

원문: precedent-kr `형사/대법원/대법원_2021-07-15_2018도144.md` (sha256 `e89b0e72f7ab6ea3…`).
원심: 의정부지방법원 2017-12-11 선고 2017노567, precedent-kr `형사/하급심/의정부지방법원_2017-12-11_2017노567.md` (sha256 `7b29cdc24c77ba44…`).
문장 대장: `docs/copyright/ledger/2018도144.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Copyright.Ledger.Cases.C2018Do144

namespace I1

/-!
## 쟁점 2018도144-1 — 검증용(사후 검증)

법원의 결론: 저작자 허위표시 공표죄 성립
[s17] 원문: "법리를 오해한 잘못이 없다"

이 판결이 스스로 세운 법리로 증명함: false_attribution
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [원심 의정부지방법원 2017-12-11 선고 2017노567 · a48] 원문: "이 사건의 경우처럼 실제로는 공저자가 아님에도 부정한 사익을 추구하고자 타인의 저서에 자신들의 이름을 공저자로 추가하는"
  상급심이 수긍함: [s17] "저작권법 위반죄의 성립 등에 관한 법리를 오해한 잘못이 없다" -/
  f1 : w.nonAuthorListedAsAuthor
  /-- [원심 의정부지방법원 2017-12-11 선고 2017노567 · a52] 원문: "여러 서적의 발행에 허위의 공저자를 등재하도록 허락해 줌으로써"
  상급심이 수긍함: [s17] "저작권법 위반죄의 성립 등에 관한 법리를 오해한 잘못이 없다" -/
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

end VJK.Copyright.Ledger.Cases.C2018Do144
