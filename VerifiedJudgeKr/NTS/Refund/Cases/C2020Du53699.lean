import VerifiedJudgeKr.NTS.Refund.Rules

/-!
# 대법원 2021-04-08 선고 2020두53699 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2021-04-08_2020두53699.md` (sha256 `606c0f1fe0293e07…`).
문장 대장: `docs/nts45/ledger/2020두53699.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Refund.Cases.C2020Du53699

namespace I1

/-!
## 쟁점 2020두53699-1 — 검증용(사후 검증)

법원의 결론: 경정청구가 적법하지 않다(쟁점이 된 요건을 갖추지 못했다)
[s22] 원문: "이는 국세기본법 제45조의2 제2항, 국세기본법 시행령 제25조의2에서 정한 후발적 경정청구사유에 해당한다고 볼 수 없다"

**미증명** (rule_gap): 법원의 이유는 '물상보증인의 구상권은 대위변제의 효과로 생기는 것이지 경매의 대가가 아니어서, 채무자의 파산으로 구상권을 행사할 수 없게 되어도 양도소득세 과세표준·세액의 산정 근거에 변동이 없다'는 법리(s11~s14)다. 규칙에는 이 법리가 없다. 사건(채무자 파산으로 물상보증인의 구상권 행사 불능)을 옮길 Event 생성자도 없다: .debtorInsolvent는 '소득의 원인이 된 채권'의 채무자 도산인데 법원은 구상권이 그런 채권이 아니라고 했고, .other로 옮기면 Ground w가 similar ∧ AfterDue w가 되어 ¬ w.similar를 판단 전제로 받아야 하는데 그 구절은 결론 문장(s22 '시행령 제25조의2에서 정한 … 사유에 해당한다고 볼 수 없다')뿐이라 결론을 되풀이하는 순환이 된다. 그래서 판단 전제로 받지 않았다. 판결문에 경정청구일은 없다(부과처분 취소소송에서 후발적 사유를 주장한 사건).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s21] 원문: "2020. 6. 30. 파산이 선고되었다" -/
  f1 : w.eventDate = some 20200630
  /-- [s20] 원문: "2017. 10. 31. 원고에 대하여 2016년 귀속 양도소득세 804,929,460원을 부과하는 이 사건 처분을 하였다" -/
  f2 : w.determined = true
  /-- [s20] 원문: "2016년 귀속 양도소득세" -/
  f3 : w.taxYear = some 2016

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    eventDate := some 20200630
    determined := true
    taxYear := some 2016 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Refund.Cases.C2020Du53699
