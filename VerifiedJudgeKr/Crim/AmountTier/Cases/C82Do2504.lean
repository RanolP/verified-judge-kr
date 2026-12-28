import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 대법원 1983-04-26 선고 82도2504 (특정범죄가중처벌등에관한법률위반)

원문: precedent-kr `형사/대법원/대법원_1983-04-26_82도2504.md` (sha256 `ee9bb9d930f264ce…`).
문장 대장: `docs/agg3/ledger/82도2504.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C82Do2504

namespace I1

/-!
## 쟁점 82도2504-1 — hold-out(사후 검증)

법원의 결론: 가중처벌 조항에 해당한다
[s34] 원문: "그 포탈행위는 동 법조 소정의 가중처벌대상이 된다"

**미증명** (no_facts): 특별소비세·방위세의 포탈세액, 포탈 연도, 기수일이 판결문에 하나도 없어(원심의 '판시'로만 가리킨다) 연간 포탈세액과 호를 정할 수 없다. 다툰 점인 '방위세 포탈도 조세범처벌법 제9조 제1항의 죄로서 그 세액이 포탈세액등에 든다'는 법리도 규칙에 따로 없다. 방위세 포탈을 .taxEvasion으로 적으면 그 다툰 점을 사실로 받는 순환이 되므로 본죄 항목도 옮기지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "특정범죄가중처벌법 제8조 제1항 위반죄로 공소제기된" -/
  f1 : w.law = .tax
  /-- [s5] 원문: "서울고등법원 1982.8.20 선고" -/
  f2 : w.lowerOn = some 19820820

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .tax
    lowerOn := some 19820820 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.AmountTier.Cases.C82Do2504
