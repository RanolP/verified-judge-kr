import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 대법원 1993-09-10 선고 93누12718 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1993-09-10_93누12718.md` (sha256 `6b1a35e716329fa2…`).
문장 대장: `docs/pit_onehouse/ledger/93누12718.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C93Nu12718

namespace I1

/-!
## 쟁점 93누12718-1 — 두 번째 hold-out(사후 검증)

법원의 결론: 1세대1주택으로 비과세한다
[s7] 원문: "원고의 위 주택양도소득에 대하여 비과세대상이라고 한 원심의 조치는 당원의 판례에 따른 것으로 정당하여 수긍이 가고"

이 판결이 스스로 세운 법리로 증명함: rebuild_aggregate
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.decreeBefore = none
  /-- [s7] 원문: "1990.2.26. 그 부분 대지와 위 (주소 9 생략) 대지상에 주택을 신축하여 같은 해 3.12. 이를 소외인에게 양도하고" -/
  f2 : w.transfer = some 19900312
  /-- [s7] 원문: "대지상에 주택을 신축하여 같은 해 3.12. 이를 소외인에게 양도하고" -/
  f3 : w.subject = .house
  /-- [s7] 원문: "대지상에 있던 목조건물이 낡아 이를 철거하고 1990.2.26. 그 부분 대지와 위 (주소 9 생략) 대지상에 주택을 신축하여" -/
  f4 : w.rebuilt = true
  /-- [s7] 원문: "1975.11.18. 그 지상에 목조주택을 건축하여 거주하여 오다가" -/
  f5 : w.priorAcquired = some 19751118
  /-- [s7] 원문: "원고가 주민등록상으로 15년 가량 거주하여 1세대가 1주택에 3년 이상 거주하여야 한다는 비과세요건을 구비하고 난 다음에 이를 철거하고 주택을 신축한 경우" -/
  f6 : ∃ p, 36 ≤ p ∧ w.priorResMonths = some p
  /-- [s7] 원문: "1990.2.26. 그 부분 대지와 위 (주소 9 생략) 대지상에 주택을 신축하여" -/
  f7 : w.acquired = some 19900226

theorem holding (w : World) (hf : Findings w) : Alone w → OneHouse w := by
  intro h1
  obtain ⟨p, hp, hpr⟩ := hf.f6
  refine ⟨by simp [SubjectOk, hf.f3], single_of_alone w h1, 19900312, Or.inl ⟨hf.f2, Or.inl (by simp [hf.f3])⟩, ?_⟩
  simp only [PeriodBy]
  refine Or.inr (Or.inr (Or.inl ⟨by simp [On, hf.f1, hf.f2], by simp [Off, hf.f1, hf.f2], Or.inl ⟨?_, ?_⟩⟩))
  · exact Or.inr ⟨hf.f4, p, hpr, Or.inl hp⟩
  · exact ⟨19751118, Or.inr ⟨hf.f4, hf.f5⟩, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transfer := some 19900312
    acquired := some 19900226
    rebuilt := true
    priorAcquired := some 19751118
    priorResMonths := some 36 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C93Nu12718
