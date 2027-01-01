import VerifiedJudgeKr.Gift.LowHigh.Rules

/-!
# 대법원 1992-04-14 선고 91누7088 (증여세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1992-04-14_91누7088.md` (sha256 `99df7715dd7fb37b…`).
문장 대장: `docs/gift35/ledger/91누7088.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.LowHigh.Cases.C91Nu7088

namespace I2

/-!
## 쟁점 91누7088-2 — hold-out(사후 검증)

법원의 결론: 과세할 수 없다(처분이 위법하다)
[s13] 원문: "그와 같은 요건사실을 인정할 증거가 없다고 한 원심의 판단도 수긍할 수 있다"

이 판결이 스스로 세운 법리로 증명함: close_friend_burden
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "상속세법 제34조의2 제2항" -/
  f1 : w.article = .ita34_2
  /-- [s12] 원문: "원고가 소외 1에게 원심 판시와 같이 원고가 소유하던 소외 주식회사 경덕상사 발행주식 12,000주를 액면가액인 1주당 5,000원씩 양도한 사실" -/
  f2 : w.direction = .highSale ∧ w.price = 5000 ∧ w.qty = 12000
  /-- [s12] 원문: "위 각 법령에서 증여의제 대상으로 규율하고 있는 “양도자와 동향관계, 동창관계, 동일직장관계 등으로 인하여 친한 사실이 객관적으로 명백한 자”의 요건" -/
  f3 : w.grounds = [.direct .acquaintance]
  /-- [s12] 원문: "원고와 위 소외 1은 서로 동일직장관계에 있었음을 인정할 수 있을 뿐" -/
  f4 : Tie.acquaintance ∈ w.ties

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "원고와 위 소외 1은 서로 동일직장관계에 있었음을 인정할 수 있을 뿐" -/
  a1 : w.friendShown = some [.workplace]

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Unlawful w := by
  refine ⟨Or.inl hf.f1, by simp [hf.f3], ?_⟩
  intro g hg
  simp [hf.f3] at hg
  subst hg
  exact Or.inr ⟨hf.f1, _, ha.a1, by simp⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    article := .ita34_2
    direction := .highSale
    price := 5000
    qty := 12000
    grounds := [.direct .acquaintance]
    ties := [.acquaintance]
    friendShown := some [.workplace] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.LowHigh.Cases.C91Nu7088
