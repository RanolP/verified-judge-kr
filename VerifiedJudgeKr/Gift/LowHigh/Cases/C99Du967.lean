import VerifiedJudgeKr.Gift.LowHigh.Rules

/-!
# 대법원 2000-02-08 선고 99두967 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2000-02-08_99두967.md` (sha256 `062e795e9fa711cd…`).
문장 대장: `docs/gift35/ledger/99두967.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.LowHigh.Cases.C99Du967

namespace I2

/-!
## 쟁점 99두967-2 — 보정용

법원의 결론: 저가양수·고가양도에 따른 증여세 과세가 적법하다
[s13] 원문: "그와 같은 사정을 들어 위 증여간주 규정의 적용을 배제할 수는 없다"

**미증명** (no_facts): 판결문에 대가, 시가(평가액), 원고와 해성학원 사이의 특수관계를 인정한 구절이 없다. 양수일도 없다(1992. 2. 26.은 매매계약일로만 적혀 있다). 법원은 양도 경위를 참작할 수 없다는 것만 판단했고, 이는 규칙이 경위를 요건으로 두지 않는 것과 맞지만 Related·OldGap을 끌어낼 사실이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세법(1993. 12. 31. 법률 제4662호로 개정되기 전의 것) 제34조의2 제1항" -/
  f1 : w.article = .ita34_2
  /-- [s9] 원문: "원고가 이 사건 토지 및 건물을 취득한 것은" -/
  f2 : w.direction = .lowPurchase

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : OldAct w := by
  exact hf.f1

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    article := .ita34_2 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.LowHigh.Cases.C99Du967
