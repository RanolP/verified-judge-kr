import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 대법원 1993-09-10 선고 93누5772 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1993-09-10_93누5772.md` (sha256 `ebcf0bdbb998d488…`).
문장 대장: `docs/pit_onehouse/ledger/93누5772.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C93Nu5772

namespace I1

/-!
## 쟁점 93누5772-1 — 두 번째 hold-out(사후 검증)

법원의 결론: 1세대1주택으로 비과세한다
[s11] 원문: "위 시행규칙 제6조 제1항 소정의 기간안에 종전주택을 양도하였으므로 그 양도 당시 1세대 1주택의 양도로서 비과세 요건에 해당한다고 판단하였는바, 이는 위에서 본 법리에 따른 것으로서 정당하고"

**미증명** (no_facts): 규칙 TempWindow는 1988. 8. 25. 이후 양도분에서 양도하는 종전 주택이 아파트가 아닐 때(w.apartment = false)에만 1년의 기간을 주고 아파트면 6월로 본다. 다른 주택 취득(1989. 10. 1.)부터 양도(1990. 8. 10.)까지는 6월을 넘고 1년 안이어서 이 사실이 결론을 좌우하는데, 판결문은 '종전주택'이라고만 적었고 아파트가 아니라는 구절이 없다. 그래서 Single w(일시적 2주택)를 증명하지 못했다. 양도 자산, 5년 보유(PeriodOk w), 그리고 '종전 주택이 아파트가 아니면 Single w'까지는 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [s11] 원문: "소재 종전주택을 취득하여" -/
  f3 : w.subject = .house
  /-- [s11] 원문: "원고가 1985.4.17. 서울 성북구 (주소 1 생략) 소재 종전주택을 취득하여" -/
  f4 : w.acquired = some 19850417
  /-- [s11] 원문: "보유하면서 거주는 하지 아니하다가" -/
  f5 : w.resMonths = some 0
  /-- [s11] 원문: "1990.4.17. 그 곳으로 주거이전한 후 같은해 8.10. 종전주택을 양도한 사실" -/
  f6 : w.transfer = some 19900810
  /-- [s11] 원문: "1989.10.1. 주거이전의 목적으로 서울 성북구 (주소 2 생략) 소재 주택을 취득하여 1990.4.17. 그 곳으로 주거이전한" -/
  f7 : w.others = [{ acquired := some 19891001, movedIn := some 19900417 }]

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : SubjectOk w ∧ PeriodOk w ∧ (w.apartment = false → Single w) := by
  refine ⟨by simp [SubjectOk, hf.f3], ⟨19900810, Or.inl ⟨hf.f6, Or.inl (by simp [hf.f3])⟩, ?_⟩, ?_⟩
  · right; right; left
    refine ⟨by simp [On, hf.f2, hf.f6], by simp [Off, hf.f2, hf.f6], Or.inr (Or.inl ⟨19850417, Or.inl hf.f4, by decide⟩)⟩
  · intro hap
    refine Or.inr ⟨{ acquired := some 19891001, movedIn := some 19900417 }, ⟨by simp [hf.f7], ?_, ?_⟩, Or.inl ⟨by simp, 19891001, 19900810, rfl, hf.f6, ⟨19850417, Or.inl hf.f4, by decide⟩, ?_, ?_⟩⟩
    · simp [Counts, InHousehold, IsHouse, Holding.heldAt, hf.f6]
    · intro o' ho' _
      simpa [hf.f7] using ho'
    · intro o' ho'
      left
      simpa [hf.f7] using ho'
    · right; right; right; left
      refine ⟨by simp [Off, hf.f2, hf.f6], by decide, Or.inr (Or.inl ⟨hap, by decide, 19900417, rfl, by decide⟩)⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .house
    acquired := some 19850417
    resMonths := some 0
    transfer := some 19900810
    others := [{ acquired := some 19891001, movedIn := some 19900417 }] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C93Nu5772
