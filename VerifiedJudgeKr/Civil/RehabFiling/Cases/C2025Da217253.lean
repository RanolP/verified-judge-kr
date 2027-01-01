import VerifiedJudgeKr.Civil.RehabFiling.Rules

/-!
# 대법원 2026-02-12 선고 2025다217253 (약정금)

원문: precedent-kr `민사/대법원/대법원_2026-02-12_2025다217253.md` (sha256 `bb11c40ffda52438…`).
문장 대장: `docs/rehab152/ledger/2025다217253.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RehabFiling.Cases.C2025Da217253

namespace I1

/-!
## 쟁점 2025다217253-1 — 보정용

법원의 결론: 실권되지 않았다
[s19] 원문: "이 사건 채권이 회생계획인가결정에도 불구하고 실권되지 아니한다는 원심판단은 타당하다"

**미증명** (no_facts): 원고들이 절차를 알지 못해 신고하지 못했다(unaware)는 구절과 관리인이 채권을 알았거나 쉽게 알 수 있었다(trusteeKnew)는 구절이 없다. 판결은 "원심 판시와 같은 이유"로만 적고, 참가할 기회를 얻지 못했다(s21)고만 한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "채무자 회생 및 파산에 관한 법률(이하 ‘채무자회생법’이라 한다) 제251조의 규정에도 불구하고" -/
  f1 : w.act = .drba
  /-- [s9] 원문: "피고에 대하여 2021. 12. 31. 회생절차개시결정" -/
  f2 : w.commence = some 20211231
  /-- [s9] 원문: "2022. 11. 10. 회생계획인가결정" -/
  f3 : w.confirmed = some true
  /-- [s9] 원문: "2023. 5. 1. 회생절차종결결정이 있었다" -/
  f4 : w.terminatedOn = some 20230501
  /-- [s10] 원문: "원심 판시 주주협약 및 출자자약정에 따라 구하는 것으로" -/
  f5 : w.cause = some .contract
  /-- [s11] 원문: "원고들은 회생절차에서 정한 채권신고기간 내에 이 사건 채권을 회생채권으로 신고하지 못하였고" -/
  f6 : w.filedInPeriod = some false
  /-- [s11] 원문: "관리인도 채권자목록에 기재하지 않았지만" -/
  f7 : w.listed = some false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.unaware = some true → w.trusteeKnew → DueProcess w := by
  intro hu hk
  exact ⟨hf.f1, hu, Or.inl hk, hf.f7⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := .drba
    commence := some 20211231
    confirmed := some true
    terminatedOn := some 20230501
    cause := some .contract
    filedInPeriod := some false
    listed := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.RehabFiling.Cases.C2025Da217253
