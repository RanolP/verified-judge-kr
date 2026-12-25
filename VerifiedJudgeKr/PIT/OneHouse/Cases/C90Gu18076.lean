import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 서울고등법원 1991-05-30 선고 90구18076 (양도소득세등부과처분취소)

원문: precedent-kr `세무/하급심/서울고등법원_1991-05-30_90구18076.md` (sha256 `7606c9d14b9ff76f…`).
문장 대장: `docs/pit_onehouse/ledger/90구18076.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C90Gu18076

namespace I1

/-!
## 쟁점 90구18076-1 — 두 번째 hold-out(사후 검증)

법원의 결론: 1세대1주택으로 비과세한다
[s20] 원문: "위 양도로 인한 소득은 과세대상이 되지 아니한다 할 것이므로"

**미증명** (vocab_gap): 법원은 종전 주택의 잔대금 수령(양도)과 처 명의 아파트의 잔대금 지급(취득)이 같은 날(1989.4.30.)이지만 실제 선후에 따라 양도 당시에는 아파트를 아직 취득하지 않았다고 판단했다(s16). World의 날짜는 일 단위이고 heldAt은 "취득일 ≤ 양도일"로 보므로 같은 날 안의 선후를 옮길 수 없다(취득일을 1989.4.30.로 적으면 규칙은 양도일 현재 보유로 읽어 3주택이 된다). 또 규칙의 구 시행규칙 제6조 제1항 구간은 우성연립주택으로 1년 안에 실제 주거를 이전한 사실(movedIn)과 종전 주택이 아파트가 아니라는 사실을 요구하는데 이를 말하는 구절이 없다(법원은 "주거이전을 목적으로 … 취득하여 1년 안에 양도"만으로 판단). 양도 자산과 보유기간(1978.10.15.~1989.4.30., 5년 이상)은 사실에서 증명된다(부분 증명). 인정사실·판단에 규칙을 적용하면 반대 결론(¬ OneHouse w)이 증명된다. 원인은 1988. 6. 25. 취득한 우성연립주택의 movedIn이 none이라 TempOk(경과조치 TempTransitional1988 포함)가 거짓이 되고, 처 명의 아파트까지 있어 Single이 서지 않는 것이다. 판결문이 전입일을 말하지 않았을 뿐 전입하지 않았다고 한 것은 아니다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [s7] 원문: "1989.4.30. 위 종전의 주택을 양도한 사실" -/
  f3 : w.transfer = some 19890430
  /-- [s7] 원문: "원고가 서울 중랑구 중화동 315의 33 소재 주택을 1978.10.15. 취득하여 거주하다가" -/
  f4 : w.acquired = some 19781015
  /-- [s7] 원문: "원고가 서울 중랑구 중화동 315의 33 소재 주택을 1978.10.15. 취득하여 거주하다가" -/
  f5 : w.subject = .house
  /-- [s7] 원문: "주거이전을 목적으로 1988.6.25. 위 같은동 195의 2 우성연립 8동 102호 주택을 새로 취득한 후" -/
  f6 : { acquired := some 19880625 } ∈ w.others
  /-- [s13] 원문: "1989.4.1. 소외 채영동으로부터 처인 소외 최순자 명의로 위 신동아 아파트 25동 701호를 매매대금 28,000,000원에 매수하기로 하는 매매계약을 체결하게 되자 계약금 7,000,000원은 계약 당일에 지급하는 한편" -/
  f7 : ∃ o, o ∈ w.others ∧ o.owner = .spouse ∧ o.how = .bought ∧ o.contract = some 19890401

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : SubjectOk w ∧ PeriodOk w := by
  refine ⟨by simp [SubjectOk, hf.f5], 19890430, ?_, ?_⟩
  · exact Or.inl ⟨hf.f3, Or.inl (by simp [hf.f5])⟩
  · simp [PeriodBy, On, Off, HoldBy, plusYears, hf.f2, hf.f3, hf.f4]
    exact Or.inr ⟨19781015, Or.inl rfl, by decide⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transfer := some 19890430
    acquired := some 19781015
    others := [{ acquired := some 19880625 }, { owner := .spouse, how := .bought, contract := some 19890401 }] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ⟨{ owner := .spouse, how := .bought, contract := some 19890401 }, ?_, ?_, ?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C90Gu18076
