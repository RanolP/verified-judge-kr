import VerifiedJudgeKr.Crim.BadCheck.Rules

/-!
# 대법원 2014-11-13 선고 2011도17120 (부정수표단속법위반·사기)

원문: precedent-kr `형사/대법원/대법원_2014-11-13_2011도17120.md` (sha256 `bba3e332bc4bd095…`).
문장 대장: `docs/badcheck2/ledger/2011도17120.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.BadCheck.Cases.C2011Do17120

namespace I1

/-!
## 쟁점 2011도17120-1 — 검증용(사후 검증)

법원의 결론: 그 조항의 죄가 성립한다(제2조 제4항의 소추조건은 따로 본다)
[s15] 원문: "원심이 이 부분 공소사실을 유죄로 인정한 것은 정당한 것으로 수긍이 가고"

**미증명** (rule_gap): 순환: 제시기간을 정정된 발행일부터 셀 수 있는지가 다툰 점인데 날짜가 없어서, 제시기간 준수를 쓰려면 법원의 결론(withinPeriod)을 받아야 한다. 발행인이 소지인의 양해 아래 정정했으면 제시기간이 지난 뒤의 정정이라도 정정된 발행일부터 센다는 s12의 법리가 규칙에 없다. 예견을 말하는 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "부정수표 단속법 제2조 제2항" -/
  f1 : w.charge = .dishonor
  /-- [s13] 원문: "피고인은 당초 원심판시 이 사건 각 수표를 적법하게 발행한 사실" -/
  f2 : w.role = some .issuer
  /-- [s13] 원문: "이 사건 각 수표를 적법하게 발행한 사실" -/
  f3 : w.act = some .delivered
  /-- [s13] 원문: "무거래를 이유로 지급거절된 사실" -/
  f4 : w.refusal = some .suspended

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Drawer w ∧ Issued w ∧ RefusedForListedCause w := by
  exact ⟨Or.inl ⟨.issuer, hf.f2, by simp⟩, hf.f3, Or.inr (Or.inl hf.f4)⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    role := some .issuer
    act := some .delivered
    refusal := some .suspended }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.BadCheck.Cases.C2011Do17120
