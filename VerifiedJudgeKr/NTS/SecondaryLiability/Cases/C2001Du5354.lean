import VerifiedJudgeKr.NTS.SecondaryLiability.Rules

/-!
# 대법원 2003-07-08 선고 2001두5354 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2003-07-08_2001두5354.md` (sha256 `7d26187cc9ea65f2…`).
문장 대장: `docs/nts39/ledger/2001두5354.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.SecondaryLiability.Cases.C2001Du5354

namespace I1

/-!
## 쟁점 2001두5354-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s12] 원문: "원심이 그 판시와 같은 사정만으로 경남모직이 제2차 납세의무를 부담하지 않는다고 판단한 것은 잘못이고"

**미증명** (court_undetermined): 대법원은 원심이 든 사정만으로 권리의 실질적 행사를 부정한 것이 법리오해라고 하여 파기환송했을 뿐, 경남모직이 제2차 납세의무를 진다고 확정하지 않았다. s12는 '증여가 적법·유효하여 53%를 소유한 주주라면 특별한 사정이 없는 한 권리를 실질적으로 행사할 수 있는 지위에 있는 것으로 보아야 한다'는 조건부 판시여서 w.exercises를 판단 전제로 받을 수 없다. 가목의 형식적 기준(Largest)도 holders 전부를 적은 구절이 없어 증명되지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "구 국세기본법(1998. 12. 28. 법률 제5579호로 개정되기 전의 것, 이하 같다) 제39조 제1항 제2호 (가)목" -/
  f1 : w.lawBefore = some 5579
  /-- [s7] 원문: "한효개발의 주식 53%를 소유한 과점주주로 되었고" -/
  f2 : w.role = .shareholder
  /-- [s7] 원문: "이 사건 체납 법인세 납세의무 성립일로부터 불과 2일 전인 1997. 12. 29. 김중건으로부터 한효개발의 주식 50만주(발행주식총액의 25%에 해당)를 증여받아 그 때 비로소 한효개발의 주식 53%를 소유한 과점주주로 되었고" -/
  f3 : ({ rel := .self, bp := 5300 } : Holder) ∈ w.holders
  /-- [s10] 원문: "납세의무 성립일인 1997. 12. 31." -/
  f4 : w.accrualDate = 19971231

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Y1994 w ∧ Oligo w := by
  refine ⟨by simp [Y1994, hf.f1], Or.inl hf.f2, ?_⟩
  exact majority_of_self w _ hf.f3 rfl rfl (Or.inl ⟨by simp [Thr51, hf.f1], by simp⟩)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 5579
    role := .shareholder
    holders := [{ rel := .self, bp := 5300 }]
    accrualDate := 19971231 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.SecondaryLiability.Cases.C2001Du5354
