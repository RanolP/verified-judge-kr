import VerifiedJudgeKr.Civil.RehabFiling.Rules

/-!
# 대법원 2023-10-26 선고 2023다249685 (대여금)

원문: precedent-kr `민사/대법원/대법원_2023-10-26_2023다249685.md` (sha256 `1445d3a807cf4ca8…`).
문장 대장: `docs/rehab152/ledger/2023다249685.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RehabFiling.Cases.C2023Da249685

namespace I1

/-!
## 쟁점 2023다249685-1 — 보정용

법원의 결론: 이 쟁점의 결론을 내지 않았다
[s26] 원문: "원고가 이 사건 회생절차에 관하여 알지 못하였고 피고 관리인이 고의 또는 중과실로 회생채권자 목록에 기재하지 않은 것이라면 원고가 2020. 12. 18.부터 1개월 이내에 보완신고를 하지 않았다고 하더라도 이 사건 대여금채권이 실권되었다고 볼 수 없다"

**미증명** (court_undetermined): 법원은 원고가 절차를 알지 못했고 관리인이 고의 또는 중과실로 목록에서 빠뜨린 것이라면 실권되지 않는다고 조건을 달아 말하고, 원심 판시만으로 실권이라고 한 것이 잘못이라며 파기환송했다. 두 조건이 갖추어졌는지는 정하지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "피고는 2020. 3. 18. 서울회생법원 2020간회합100011호로 간이회생절차 개시결정을 받았고" -/
  f1 : w.act = .drba
  /-- [s9] 원문: "2020. 3. 18. 서울회생법원 2020간회합100011호로 간이회생절차 개시결정을 받았고" -/
  f2 : w.commence = some 20200318
  /-- [s8] 원문: "피고에게 250,000,000원을 대여하고(이하 ‘이 사건 대여금채권’이라고 한다)" -/
  f3 : w.cause = some .contract
  /-- [s8] 원문: "원고는 2019. 11. 18. 피고에게 250,000,000원을 대여하고" -/
  f4 : w.causeOn = some 20191118
  /-- [s10] 원문: "피고는 2020. 9. 1. 관계인집회 결의를 거쳐 회생계획 인가결정을 받았다" -/
  f5 : w.confirmed = some true
  /-- [s11] 원문: "피고의 관리인은 회생채권자 목록을 제출하면서 이 사건 대여금채권을 기재하지 않았고" -/
  f6 : w.listed = some false
  /-- [s11] 원문: "원고도 이 사건 대여금채권을 회생채권으로 신고하지 아니하여" -/
  f7 : w.filed = some false
  /-- [s24] 원문: "원고가 이 사건 회생절차에 관하여 알게 된 2020. 12. 18.부터" -/
  f8 : w.awareOn = some 20201218
  /-- [s14] 원문: "피고는 2021. 1. 14. 이 사건 회생절차 종결결정을 받았다" -/
  f9 : w.terminatedOn = some 20210114

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ Neglected w ∧ (w.unaware = some true → w.trusteeKnew → ¬ Forfeited w) := by
  refine ⟨?_, fun hu hk => not_forfeited_of_dueProcess w ⟨hf.f1, hu, Or.inl hk, hf.f6⟩⟩
  intro h
  have h2 := h.2
  simp only [hf.f8, hf.f9] at h2
  exact absurd h2 (by decide)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := .drba
    commence := some 20200318
    cause := some .contract
    causeOn := some 20191118
    confirmed := some true
    listed := some false
    filed := some false
    awareOn := some 20201218
    terminatedOn := some 20210114 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.RehabFiling.Cases.C2023Da249685
