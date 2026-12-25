import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 서울고등법원 2007-12-04 선고 2007누12851 (양도소득세등부과처분취소)

원문: precedent-kr `세무/하급심/서울고등법원_2007-12-04_2007누12851.md` (sha256 `f17fd49df3bac671…`).
문장 대장: `docs/pit_onehouse/ledger/2007누12851.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C2007Nu12851

namespace I2

/-!
## 쟁점 2007누12851-2 — 두 번째 hold-out(사후 검증)

법원의 결론: 1세대1주택으로 비과세한다
[s73] 원문: "5항에 따라 1세대 1주택을 처분한 것으로 보아 양도소득세가 면제되어야 한다"

**미증명** (rule_conflict): 법원은 혼인 당시 원고와 배우자가 각자 일시적 2주택 보유자여서 혼인으로 1세대 4주택이 되었어도 시행령 제155조 제5항의 '1주택을 보유하는 자'에 해당한다고 보아 비과세로 판단했다. 규칙(Single, MarriageOk, TempOk)은 2007두26544(대법원 2010-01-14, 이 판결을 파기환송한 상고심)의 법리대로 특례를 1주택 세대가 2주택이 된 경우에만 문언대로 적용한다. 인정사실로는 양도일(2002. 11. 27.) 현재 세대의 다른 주택이 셋(2·3·4주택)이어서 not_single_of_two로 ¬ Single w가 나오고, 법원과 반대 결론(¬ OneHouse w)이 된다. 양도 자산과 보유기간 3년 요건만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (11개) -/
structure Findings (w : World) : Prop where
  /-- [s45] 원문: "구 소득세법(2002. 12. 18. 법률 제6781호로 개정되기 전의 것" -/
  f1 : w.lawBefore = some 6781
  /-- [s46] 원문: "법 시행령(2002. 10. 1. 대통령령 제17751호로 개정되기 전의 것" -/
  f2 : w.decreeBefore = some 17751
  /-- [s11] 원문: "주택 2채를 보유하다가 그 중 1채를 양도하였다" -/
  f3 : w.subject = .house
  /-- [s12] 원문: "1 1999. 9. 30. 서울 강동구 ○○동 (이하 지번 1 및 아파트 동호수 생략) 2002. 11. 27." -/
  f4 : w.acquired = some 19990930
  /-- [s12] 원문: "1 1999. 9. 30. 서울 강동구 ○○동 (이하 지번 1 및 아파트 동호수 생략) 2002. 11. 27." -/
  f5 : w.transfer = some 20021127
  /-- [s12] 원문: "서울 강동구 ○○동 (이하 지번 1 및 아파트 동호수 생략)" -/
  f6 : w.apartment = true
  /-- [s12] 원문: "서울 강동구" -/
  f7 : w.inResArea = true
  /-- [s13] 원문: "2002. 10. 19." -/
  f8 : w.marriage = some 20021019
  /-- [s12] 원문: "2 2002. 8. 22. 용인시 기흥구 ○○동 (이하 지번 2 및 아파트 호수 생략)" -/
  f9 : ({ acquired := some 20020822 } : Holding) ∈ w.others
  /-- [s16] 원문: "3 2000. 9. 15. 광주시 ○○동 (이하 지번 3 및 아파트 동호수 생략) 2003. 3. 6." -/
  f10 : ({ owner := .spouse, how := .atMarriage, acquired := some 20000915, disposed := some 20030306 } : Holding) ∈ w.others
  /-- [s16] 원문: "4 2001. 12. 27. 용인시 기흥구 ○○동 (이하 지번 4 및 아파트 호수 생략)" -/
  f11 : ({ owner := .spouse, how := .atMarriage, acquired := some 20011227 } : Holding) ∈ w.others

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : SubjectOk w ∧ PeriodOk w := by
  refine ⟨by simp [SubjectOk, hf.f3], 20021127, Or.inl ⟨hf.f5, Or.inl (by simp [hf.f3])⟩, ?_⟩
  refine Or.inr (Or.inr (Or.inr (Or.inl ⟨?_, ?_, ?_, Or.inl ⟨19990930, Or.inl hf.f4, by decide⟩⟩)))
  · simp [On, hf.f2, hf.f5]
  · simp [Off, hf.f2, hf.f5]
  · exact Or.inl (by simp [Off, hf.f2, hf.f5])

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 6781
    decreeBefore := some 17751
    acquired := some 19990930
    transfer := some 20021127
    apartment := true
    inResArea := true
    marriage := some 20021019
    others := [{ acquired := some 20020822 }, { owner := .spouse, how := .atMarriage, acquired := some 20000915, disposed := some 20030306 }, { owner := .spouse, how := .atMarriage, acquired := some 20011227 }] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.PIT.OneHouse.Cases.C2007Nu12851
