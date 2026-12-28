import VerifiedJudgeKr.Property.StateUse.Rules

/-!
# 대법원 2006-02-10 선고 2003두5686 (변상금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2006-02-10_2003두5686.md` (sha256 `12d259a6549af209…`).
문장 대장: `docs/stateprop72/ledger/2003두5686.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Property.StateUse.Cases.C2003Du5686

namespace I1

/-!
## 쟁점 2003두5686-1 — 보정용

법원의 결론: 시효가 완성되었다
[s9] 원문: "이 사건 재처분은 소멸시효기간 경과 후에 이루어진 것임이 역수상 명백하여"

**미증명** (vocab_gap): 순환: 다툰 점은 중단된 시효가 취소소송 계속 중에도 1997. 2. 13.부터 다시 진행하는지다. 규칙은 이것을 중단 사유의 restart 값과 interruptsComplete(다른 중단·정지 사유 없음)로만 받으므로, 이를 전제로 적으면 다툰 점의 답을 넣는 것이 된다. 취소소송이 계속 중이라는 사실에서 진행을 끌어내는 필드·규칙이 없다. 부분 증명은 처음 처분이 시효를 끊었고 그날부터 5년이 지난 뒤에 재처분이 있었다는 날짜 셈만 말한다. 다툰 점(취소소송이 계속되는 동안에도 시효가 진행하는지)과 시효 완성은 증명하지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "이 사건 변상금 부과권에 대한 소멸시효" -/
  f1 : w.claim = some .surcharge
  /-- [s9] 원문: "1997. 2. 13. 이 사건 처분으로 중단되었으나" -/
  f2 : ∃ i ∈ w.interrupts, i.kind = .paymentNotice ∧ i.right = .surcharge ∧ i.on = 19970213
  /-- [s9] 원문: "같은 해 3. 5.에 이루어진 이 사건 재처분" -/
  f3 : w.exercised = some 20020305

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ∃ i ∈ w.interrupts, Interrupts w i ∧ i.on = 19970213 ∧ ∃ e, w.exercised = some e ∧ fiveYearsAfter i.on < e := by
  obtain ⟨i, hi, hk, hr, ho⟩ := hf.f2
  refine ⟨i, hi, ⟨by rw [hf.f1, hr], by simp [KindWorks, hk, hr]⟩, ho, 20020305, hf.f3, ?_⟩
  rw [ho]; decide

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claim := some .surcharge
    exercised := some 20020305
    interrupts := [⟨.paymentNotice, .surcharge, 19970213, some 19970213⟩] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Property.StateUse.Cases.C2003Du5686
