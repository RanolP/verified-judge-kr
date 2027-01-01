import VerifiedJudgeKr.Copyright.Rules

/-!
# 대법원 2016-05-26 선고 2015도16701 (업무방해(변경된죄명:저작권법위반)[모바일 애플리케이션에 관한 저작권법 위반 사건])

원문: precedent-kr `형사/대법원/대법원_2016-05-26_2015도16701.md` (sha256 `53f16e93ba695857…`).
문장 대장: `docs/copyright/ledger/2015도16701.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Copyright.Ledger.Cases.C2015Do16701

namespace I1

/-!
## 쟁점 2015도16701-1 — 검증용(사후 검증)

법원의 결론: 침해 아님(무죄·책임 부정 방향)
[s10] 원문: "원심의 위와 같은 판단은 정당한 것으로 수긍할 수 있고"

이 판결이 스스로 세운 법리로 증명함: app_link, link_no_exhibition
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "아이콘을 클릭하면 인터넷 링크와 유사하게 원심 판시 피해자가 제작한 모바일 웹페이지로 연결되는 방식으로 구동되는 사실" -/
  f1 : w.appOpensOthersPage

theorem holding (w : World) (hf : Findings w) : NotInfringes w .link := by
  exact .noUse (.appLink hf.f1)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    appOpensOthersPage := True }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Copyright.Ledger.Cases.C2015Do16701
