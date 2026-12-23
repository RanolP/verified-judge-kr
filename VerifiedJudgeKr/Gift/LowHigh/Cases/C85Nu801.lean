import VerifiedJudgeKr.Gift.LowHigh.Rules

/-!
# 대법원 1986-01-21 선고 85누801 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1986-01-21_85누801.md` (sha256 `b3dc926ae25c48a2…`).
문장 대장: `docs/gift35/ledger/85누801.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.LowHigh.Cases.C85Nu801

namespace I1

/-!
## 쟁점 85누801-1 — hold-out(사후 검증)

법원의 결론: 저가양수·고가양도에 따른 증여세 과세가 적법하다
[s9] 원문: "그 인정사실에 대한 판단 또한 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세법(1981.12.31. 법률 제3474호로 개정되기 전의 것) 제34조의2" -/
  f1 : w.article = .ita34_2
  /-- [s8] 원문: "1980.9.15 당시 업무담당이사로 있던 위 소외인이 위 회사의 주식 6,000주를 같은 회사의 대표이사인 원고에게 1주당 금 15,000원에 양도한 사실" -/
  f2 : w.dealDate = some 19800915
  /-- [s8] 원문: "위 소외인이 위 회사의 주식 6,000주를 같은 회사의 대표이사인 원고에게 1주당 금 15,000원에 양도한 사실" -/
  f3 : w.direction = .lowPurchase
  /-- [s8] 원문: "1주당 금 15,000원에 양도한 사실" -/
  f4 : w.price = 1500000
  /-- [s8] 원문: "그 방법에 의하여 이 사건 주식의 1주당 가액을 산정하면 금 22,045원 6전이 되는 바" -/
  f5 : w.supplementary = some 2204506
  /-- [s8] 원문: "원고와 소외인은 1976.6.1 이래로 소외 한국트럭터미날주식회사의 이사회 구성원으로서 동일직장에 근무하여 왔던 자" -/
  f6 : Tie.acquaintance ∈ w.ties

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "원고와 위 소외인은 동일 직장관계로 인하여 친한 관계에 있음이 객관적으로 명백하여" -/
  a1 : w.closeFriend
  /-- [s8] 원문: "달리 이 사건 주식의 양도당시의 시가를 산정할 아무런 자료가 없어 이를 산정하기 어려운 때에 해당한다고 보아" -/
  a2 : w.hardToValue

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Taxable w := by
  refine taxable_old w hf.f1 ⟨.acquaintance, hf.f6, ⟨hf.f1, ha.a1⟩⟩ ?_
  simp only [OldGap, hf.f3]
  refine Or.inr ⟨?_, 2204506, .supplementary 2204506 hf.f5 ha.a2, ?_⟩
  · simp [From1977, dateFrom, hf.f2]
  · simp [hf.f4]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    article := .ita34_2
    dealDate := some 19800915
    price := 1500000
    supplementary := some 2204506
    ties := [.acquaintance]
    closeFriend := True
    hardToValue := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.LowHigh.Cases.C85Nu801
