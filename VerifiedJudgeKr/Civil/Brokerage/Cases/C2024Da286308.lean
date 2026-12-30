import VerifiedJudgeKr.Civil.Brokerage.Rules

/-!
# 대법원 2024-12-12 선고 2024다286308 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2024-12-12_2024다286308.md` (sha256 `f247df379180d6f5…`).
문장 대장: `docs/broker33/ledger/2024다286308.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Brokerage.Cases.C2024Da286308

namespace I1

/-!
## 쟁점 2024다286308-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s23] 원문: "객관적으로 보아 사회통념상 중개행위에 해당한다고 볼 여지가 크다"

**미증명** (court_undetermined): 계약서 서명·날인과 확인·설명서 작성이 중개행위에 해당한다고 볼 여지가 크다고 하면서 심리미진으로 환송했다. 해당한다는 결론으로 읽더라도, 알선했다는 전제(dealRole)나 sociallyBrokerage는 다투어진 점 자체라 받으면 순환이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "이 사건 건물 중 이 사건 임대목적물에 관하여" -/
  f1 : w.object = some .building
  /-- [s24] 원문: "이 사건 임대차계약서에 자신을 공인중개사로 기재하여 서명·날인하였다" -/
  f2 : w.stage = some .forming

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.dealRole = some .intermediary → BrokerageAct w := by
  intro h
  exact brokerageAct_of_forming w (objectOk_of w hf.f1 (by simp [Obj.Covered])) h hf.f2

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .building
    stage := some .forming }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Brokerage.Cases.C2024Da286308
