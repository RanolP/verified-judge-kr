import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 서울고등법원 1995-02-16 선고 94구20398 (양도소득세등부과처분취소)

원문: precedent-kr `세무/하급심/서울고등법원_1995-02-16_94구20398.md` (sha256 `77ac13f4d1c21a4f…`).
문장 대장: `docs/pit_onehouse/ledger/94구20398.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C94Gu20398

namespace I1

/-!
## 쟁점 94구20398-1 — 두 번째 hold-out(사후 검증)

법원의 결론: 1세대1주택으로 비과세한다
[s20] 원문: "이 사건 아파트의 양도는 소득세법 제5조 제6호 (자)목 소정의 1세대 1주택의 양도요건에 해당하여 원고의 이 사건 아파트의 양도로 인하여 발생한 소득에 대하여는 소득세를 부과할 수 없다 할 것이다"

**미증명** (rule_conflict): 법원은 1988. 8. 25. 개정 시행규칙(재무부령 제1760호) 부칙 제3항의 경과조치(종전 2년 허용기간이 끝나지 않은 경우, 종전 주택이 아파트이고 다른 주택 취득일부터 시행일까지 1년 6월을 넘지 않으면 시행일부터 6월 이내, 곧 1989. 2. 25.까지 양도)를 적용해 일시적 2주택으로 보았다. 규칙 TempWindow는 구 시행규칙 제6조 제1항의 기간을 양도일로만 가르고 이 부칙 경과조치를 담지 않았다(평가 술어 transitional도 그 구간에는 쓰이지 않는다). 1989. 2. 10. 양도에는 '아파트 6월'(신주택 취득 1987. 11. 29.부터 1988. 5. 29.까지)이 적용되어 기간을 넘긴 것이 되고, 인정사실·판단에 규칙을 적용하면 ¬ Single w, 곧 법원과 반대 결론이 나온다(부분 증명). 원인은 규칙의 공백(부칙 미반영)이다. 양도 자산과 기간 요건(개정 전 시행령: 1년 거주 또는 3년 보유)은 증명된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(1994. 12. 22. 법률 제4803호로 전문 개정되기 전의 것) 제5조 제6호 (자)목" -/
  f1 : w.lawBefore = some 4803
  /-- [m1] 원문: "구 소득세법시행령(1988. 8. 25. 대통령령 제12509호로 개정되기 전의 것) 제15조 제1항" -/
  f2 : w.decreeBefore = some 12509
  /-- [s8] 원문: "아파트 8동 1202호 104.01m2 (이하 이 사건 아파트라 한다)를 1985. 3. 8. 취득" -/
  f3 : w.subject = .house
  /-- [s8] 원문: "아파트 8동 1202호 104.01m2 (이하 이 사건 아파트라 한다)를 1985. 3. 8. 취득" -/
  f4 : w.apartment = true
  /-- [s8] 원문: "아파트 8동 1202호 104.01m2 (이하 이 사건 아파트라 한다)를 1985. 3. 8. 취득" -/
  f5 : w.acquired = some 19850308
  /-- [s8] 원문: "1989. 2. 10. 소외 1에게 양도한 사실" -/
  f6 : w.transfer = some 19890210
  /-- [s18] 원문: "1985. 3. 13.경부터 1986. 10. 30.경까지 1년 7개월여의 기간 동안 거주하다가" -/
  f7 : w.resMonths = some 19

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s18] 원문: "1987. 1. 20. 부의 사망으로 인하여 원고는 이 사건 상속주택을 상속하였는데 그 후 같은 해 10. 2.경 가족이 이사를 가기 위하여 소외 2에게 이 사건 상속주택을 대금 금 38, 000, 000원, 그 잔대금 지급약정일은 1987. 11. 29.로 정하여 매도(다만 그 등기는 1987. 12. 8.에 마쳐졌다)하고 그후 같은 해 10. 5. 이 사건 신주택을 금 51, 000, 000원 그 잔대금 지급약정일은 같은 해 11. 29.로 정하여 매수하고(신주택에의 주민등록상 전입신고는 같은 해 11. 27.에 미리 마쳤다) 각 잔대금 지급약정일에 잔금을 받아서 지급함으로써 이 사건 상속주택을 양도하고 이 사건 신주택을 취득한 사실" -/
  a1 : ∃ m, w.others = [{ how := .inherited, acquired := some 19870120, disposed := some 19871129 }, { how := .bought, acquired := some 19871129, contract := some 19871005, movedIn := m }]
  /-- [s13] 원문: "그 양도가 법 제5조 제6호 (자)목의 규정에 의한 양도인지의 여부는 위 경과규정에 의할 때 개정 전의 종전 법규에 따라 판단하여야 할 것이다" -/
  a2 : w.transitional

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : SubjectOk w ∧ PeriodOk w ∧ ¬ Single w := by
  obtain ⟨m, hm⟩ := ha.a1
  refine ⟨by simp [SubjectOk, hf.f3], ⟨19890210, Or.inl ⟨hf.f6, Or.inl (by simp [hf.f3])⟩, ?_⟩, ?_⟩
  · right; left
    refine ⟨by simp [On, hf.f2, hf.f6], by simp [Off, hf.f2, hf.f6], Or.inl ⟨Or.inl ⟨19, hf.f7, by decide⟩, 19850308, Or.inl hf.f5, by decide⟩⟩
  · apply not_single_of_only w { how := .bought, acquired := some 19871129, contract := some 19871005, movedIn := m }
    · refine ⟨by simp [hm], ?_, ?_⟩
      · simp [Counts, InHousehold, IsHouse, Holding.heldAt, hf.f6]
      · intro o' ho' hc
        simp [hm] at ho'
        rcases ho' with h | h
        · subst h
          simp [Counts, Holding.heldAt, hf.f6] at hc
        · exact h
    · simp [TempOk, TempWindow, SpecialOk, MarriageOk, MergeOk, On, Off, plusYears, plusMonths, hf.f2, hf.f4, hf.f6]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4803
    decreeBefore := some 12509
    subject := .house
    apartment := true
    acquired := some 19850308
    transfer := some 19890210
    resMonths := some 19
    others := [{ how := .inherited, acquired := some 19870120, disposed := some 19871129 }, { how := .bought, acquired := some 19871129, contract := some 19871005, movedIn := some 19871127 }]
    transitional := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨⟨some 19871127, ?_⟩, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C94Gu20398
