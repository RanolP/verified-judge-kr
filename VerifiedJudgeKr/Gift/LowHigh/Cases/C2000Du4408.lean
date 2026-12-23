import VerifiedJudgeKr.Gift.LowHigh.Rules

/-!
# 대법원 2002-05-31 선고 2000두4408 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2002-05-31_2000두4408.md` (sha256 `40a56e89ab64ab3a…`).
문장 대장: `docs/gift35/ledger/2000두4408.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.LowHigh.Cases.C2000Du4408

namespace I2

/-!
## 쟁점 2000두4408-2 — 보정용

법원의 결론: 저가양수·고가양도에 따른 증여세 과세가 적법하다
[s14] 원문: "원심의 위와 같은 인정 및 판단은 정당하고"

**미증명** (no_facts): 판결문에 토지의 시가(매매사례·감정·보충적 평가액)와 양도일(1993. 9.경으로 일자가 없다)이 없어 OldGap을 끌어낼 수 없다. 구 상속세법에서 친족이 특수관계에 든다는 규칙이 없고(조문 원문 없음), 이 법원이 특수관계를 인정한 판단 구절도 없어 Related도 끌어낼 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세법(1994. 12. 22. 법률 제4805호로 개정되기 전의 것) 제29조의2 제1항 제1호(현행 상속세및증여세법 제2조 제1항 제1호 참조), 제34조의2 제1항" -/
  f1 : w.article = .ita34_2
  /-- [s13] 원문: "원고에게 이 사건 토지에 대한 소유권이전등기를 경료하여 줌으로써 대물변제한 사실" -/
  f2 : w.direction = .lowPurchase
  /-- [s13] 원문: "원고의 형들인 소외 1, 소외 2" -/
  f3 : Tie.relative ∈ w.ties
  /-- [s13] 원문: "원고에 대한 차용금 채무가 금 1억 2천만 원에 이르게 되었으나 이를 변제하지 못하자 1993. 9.경 위 차용금의 변제에 갈음하여" -/
  f4 : w.price = 120000000

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    article := .ita34_2
    ties := [.relative]
    price := 120000000 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.LowHigh.Cases.C2000Du4408
