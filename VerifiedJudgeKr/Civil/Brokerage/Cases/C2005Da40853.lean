import VerifiedJudgeKr.Civil.Brokerage.Rules

/-!
# 대법원 2007-04-12 선고 2005다40853 (공제금)

원문: precedent-kr `민사/대법원/대법원_2007-04-12_2005다40853.md` (sha256 `cf6f64982d34a081…`).
문장 대장: `docs/broker33/ledger/2005다40853.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Brokerage.Cases.C2005Da40853

namespace I1

/-!
## 쟁점 2005다40853-1 — 보정용

법원의 결론: 중개행위에 해당한다(책임의 다른 요건은 따로 본다)
[s37] 원문: "중개업법 제19조 제1항의 중개행위로 보고 피고에게 공제책임을 인정한 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: auction_aid
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s36] 원문: "경매 대상 부동산에 대한 권리분석 및 취득의 알선을 한 행위" -/
  f1 : w.auctionAid = some true
  /-- [s36] 원문: "원고의 의뢰를 받아" -/
  f2 : w.requested = some true

theorem holding (w : World) (hf : Findings w) : LiabilityAct w := by
  exact Or.inr hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    auctionAid := some true
    requested := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Brokerage.Cases.C2005Da40853
