import VerifiedJudgeKr.Civil.Guarantee.Rules

/-!
# 대법원 2017-12-13 선고 2016다233576 (대여금)

원문: precedent-kr `민사/대법원/대법원_2017-12-13_2016다233576.md` (sha256 `79ceb742c7c2cbcd…`).
원심: 서울남부지방법원 2016-06-16 선고 2016나51939, precedent-kr `민사/하급심/서울남부지방법원_2016-06-16_2016나51939.md` (sha256 `17609835de8ab96a…`).
문장 대장: `docs/guar428/ledger/2016다233576.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Guarantee.Cases.C2016Da233576

namespace I1

/-!
## 쟁점 2016다233576-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s24] 원문: "피고가 이에 직접 서명하였는지에 대하여 제대로 심리하지 아니한 채"

**미증명** (court_undetermined): 법원이 피고가 직접 서명했는지 심리하지 않았다는 이유로 파기환송해 방식을 갖췄는지 정하지 않았다. 증명이 충분한지 '의문'이라고만 했으므로 signMark의 값을 전제로 두지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "소외인과 피고의 이름이 적힌 대부거래계약서 및 연대보증계약서" -/
  f1 : w.writing = true
  /-- [s17] 원문: "소외인에게 800만 원을 대출이율 연 34.9%, 계약만료일 2020. 4. 10.로 정하여 대출하였다" -/
  f2 : w.moneyDebt = true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.writing = true ∧ w.moneyDebt = true := by
  exact ⟨hf.f1, hf.f2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    writing := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Guarantee.Cases.C2016Da233576
