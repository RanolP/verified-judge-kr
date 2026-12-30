import VerifiedJudgeKr.Civil.Brokerage.Rules

/-!
# 대법원 2021-07-29 선고 2017다243723 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2021-07-29_2017다243723.md` (sha256 `84feb41a09681dbc…`).
문장 대장: `docs/broker33/ledger/2017다243723.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Brokerage.Cases.C2017Da243723

namespace I1

/-!
## 쟁점 2017다243723-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s34] 원문: "중개보수 한도를 기준으로 원고가 지급한 중개보수가 이를 초과하였는지 여부를 심리ㆍ판단했어야 한다"

**미증명** (court_undetermined): 보수 한도가 공매 부동산 취득의 알선에도 적용된다고 했으나, 실제로 준 보수가 한도를 넘는지는 심리하라고 환송했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s31] 원문: "공매 대상 토지에 대해서 취득의 알선 등을 받고" -/
  f1 : w.object = some .land
  /-- [s31] 원문: "공인중개사인 피고로부터 공매 대상 토지에 대해서 취득의 알선 등을 받고" -/
  f2 : w.dealRole = some .intermediary
  /-- [s31] 원문: "공매 대상 토지에 대해서 취득의 알선 등을 받고" -/
  f3 : w.auctionAid = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ObjectOk w ∧ LiabilityAct w := by
  exact ⟨objectOk_of w hf.f1 (by simp [Obj.Covered]), Or.inr hf.f3⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .land
    dealRole := some .intermediary
    auctionAid := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Brokerage.Cases.C2017Da243723
