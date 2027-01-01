import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 대법원 1993-07-27 선고 93누10163 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1993-07-27_93누10163.md` (sha256 `3b4dec75736920f9…`).
문장 대장: `docs/pit_onehouse/ledger/93누10163.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C93Nu10163

namespace I1

/-!
## 쟁점 93누10163-1 — 두 번째 hold-out(사후 검증)

법원의 결론: 1세대1주택으로 비과세한다
[s11] 원문: "신주택의 거주기간만으로 1세대 1주택의 비과세요건을 갖추지 못하였다면서 원고에게 부과한 이 사건 부과처분을 위법하다고 한 원심판단은 정당하여 수긍이 되고"

이 판결이 스스로 세운 법리로 증명함: rebuild_aggregate
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법시행령(1990.12.31. 대통령령 제13194호로 개정되기 전의 것) 제15조 제1항" -/
  f1 : w.decreeBefore = some 13194
  /-- [s8] 원문: "1990.5.14. 이 사건 주택 및 그 대지를 타에 양도한 사실" -/
  f2 : w.transfer = some 19900514
  /-- [s8] 원문: "이 사건 주택 및 그 대지를 타에 양도한 사실" -/
  f3 : w.subject = .house
  /-- [s8] 원문: "1987.11. 그 주택이 노후하여 그대로 거주하기 어려운 상황이 되자 이를 헐고 그 지상에 이 사건 주택인 2층주택을 신축하여" -/
  f4 : w.rebuilt = true
  /-- [s8] 원문: "1978.2.22. 그 지상에 이 사건 종전주택인 2층주택을 신축하여 소유하여 오다가" -/
  f5 : w.priorAcquired = some 19780222
  /-- [s8] 원문: "같은 해 9.13.부터 1982.7.19.까지, 같은 해 10.7.부터 1987.8.27.까지, 그 다음날부터 위 양도일까지 이 사건 종전주택 및 이 사건 주택에서 가족과 함께 거주한 사실" -/
  f6 : ∃ p, 58 ≤ p ∧ w.priorResMonths = some p
  /-- [s8] 원문: "원고는 위 양도 당시 이 사건 주택만을 소유한 자로서" -/
  f7 : w.others = []

theorem holding (w : World) (hf : Findings w) : OneHouse w := by
  obtain ⟨p, hp, hpr⟩ := hf.f6
  refine ⟨by simp [SubjectOk, hf.f3], single_of_alone w (alone_of_nil w hf.f7), 19900514, ?_, ?_⟩
  · exact Or.inl ⟨hf.f2, Or.inl (by simp [hf.f3])⟩
  · simp only [PeriodBy]
    refine Or.inr (Or.inr (Or.inl ⟨by simp [On, hf.f1, hf.f2], by simp [Off, hf.f1, hf.f2], Or.inl ⟨?_, ?_⟩⟩))
    · exact Or.inr ⟨hf.f4, p, hpr, Or.inl (by omega)⟩
    · exact ⟨19780222, Or.inr ⟨hf.f4, hf.f5⟩, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeBefore := some 13194
    transfer := some 19900514
    rebuilt := true
    priorAcquired := some 19780222
    priorResMonths := some 58 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C93Nu10163
