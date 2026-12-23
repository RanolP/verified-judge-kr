import VerifiedJudgeKr.NTS.SecondaryLiability.Rules

/-!
# 대법원 1989-07-25 선고 88누10961 (부가가치세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1989-07-25_88누10961.md` (sha256 `69741b6c53826fbd…`).
문장 대장: `docs/nts39/ledger/88누10961.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.SecondaryLiability.Cases.C88Nu10961

namespace I1

/-!
## 쟁점 88누10961-1 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s14] 원문: "원판결을 파기하여 다시 심리판단케 하기 위하여 원심법원에 환송하기로"

**미증명** (court_undetermined): 예전 추출(old_expect)은 notLiable이었으나, 대법원은 원고 법인에 정리절차개시결정이 있었다는 것을 '원고의 주장에 의하면'(s10), '원고의 주장처럼'(s11)이라고만 적고 스스로 인정하지 않은 채, 그 주장대로라면 과점주주 요건에 해당하지 않게 된다는 법리를 밝히고 원심이 정리절차 여부가 영향이 없다고 본 것이 위법하다며 다시 심리하도록 파기환송했다(s13, s14). 원고 법인이 제2차 납세의무를 지는지는 정하지 않았다. 덧붙여, 정리절차 개시로 주주권을 행사할 수 없게 된다는 사정과 '법인의 운영을 실질적으로 지배할 수 있는 위치'(s9) 요건은 1993년 개정 전 규칙(Obligor39.pre1993)에 없고, 납부고지일 구절도 없어 Pre1993 w도 증명되지 않는다. 주주 지위와 과점주주 기준(51% 이상) 적용만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [s10] 원문: "납세의무의 성립일인 1984.12.31. 현재" -/
  f2 : w.accrualDate = 19841231
  /-- [s10] 원문: "양자 모두 이 소외회사의 실질적인 주주이며" -/
  f3 : w.role = .shareholder
  /-- [s10] 원문: "납세의무의 성립일인 1984.12.31. 현재 소외 명성식품주식회사의 주식가운데 발행주식 총액의 50/100 상당을 실질적으로 소유하고 있고" -/
  f4 : ({ rel := .self, bp := 5000 } : Holder) ∈ w.holders
  /-- [s10] 원문: "소외 김철호 또한 위 소외 회사의 발행주식 총액의 21.25/100 상당을 실질적으로 소유하고 있어" -/
  f5 : ({ rel := .other, bp := 2125 } : Holder) ∈ w.holders

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : EligibleRole w ∧ Thr51 w := by
  exact ⟨Or.inl hf.f3, by simp [Thr51, hf.f1, hf.f2]⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    accrualDate := 19841231
    role := .shareholder
    holders := [{ rel := .self, bp := 5000 }, { rel := .other, bp := 2125 }] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.SecondaryLiability.Cases.C88Nu10961
