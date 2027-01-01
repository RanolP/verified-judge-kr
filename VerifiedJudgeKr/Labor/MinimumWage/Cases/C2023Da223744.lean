import VerifiedJudgeKr.Labor.MinimumWage.Rules

/-!
# 대법원 2024-07-25 선고 2023다223744 (임금·약정금[택시운전근로자들이 택시회사에 대하여 최저임금 미달액 지급을 청구한 사건])

원문: precedent-kr `민사/대법원/대법원_2024-07-25_2023다223744_223751.md` (sha256 `595cc9e4df15bc13…`).
문장 대장: `docs/minwage6/ledger/2023다223744.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.MinimumWage.Cases.C2023Da223744

namespace I1

/-!
## 쟁점 2023다223744-1 — 검증용(사후 검증)

법원의 결론: 소정근로시간 합의(조항)가 무효다
[s8] 원문: "이 사건 소정근로시간 단축합의가 강행법규인 최저임금법 제6조 제5항 등의 적용을 잠탈하기 위한 탈법행위로서 무효라고 판단하였다"

**미증명** (other): 순환: 소정근로시간 단축 합의가 최저임금법 특례조항의 적용을 잠탈·회피하기 위한 탈법행위인지가 바로 다툰 점이다. 규칙이 요구하는 회피 목적(evadePurpose)과 불일치(mismatch)는 그 쟁점의 평가이고, 판결문은 원심의 "판시와 같은 이유"를 옮기지 않아 정액사납금제·실제 근무형태의 변경 여부를 말하는 사실 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "피고와 근로계약을 체결하고 택시운전근로자로 근무하다가 퇴직한 사람들이다" -/
  f1 : w.taxi = some true
  /-- [s8] 원문: "이 사건 소정근로시간 단축합의" -/
  f2 : w.shortened = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxi := some true
    shortened := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2023다223744-2 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s24] 원문: "원고들의 인정일이 구체적으로 어떤 사유로 인해 인정된 것이며 성질상 휴일이나 휴가 또는 정당한 이유 있는 결근 중 어느 것에 해당하는지를 심리한 다음"

**미증명** (court_undetermined): 인정일이 약정 유급휴일·휴가·결근일(contractualPaid)인지 연차 유급휴가 등 법령상 유급인 날(statutoryPaid)인지에 따라 답이 갈린다. 법원은 그 성격을 정하지 않고 전부를 포함시킨 원심을 심리 부족으로 파기했다. 그래서 hourKind를 적을 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "피고와 근로계약을 체결하고 택시운전근로자로 근무하다가 퇴직한 사람들이다" -/
  f1 : w.taxi = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxi := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2023다223744-3 — 검증용(사후 검증)

법원의 결론: 그 시간은 최저임금액 이상을 지급해야 하는 시간이 아니다
[s34] 원문: "2002년 단체협약의 근로시간 전부가 아니라, 그중 1주 40시간만을 기준으로 최저임금 미달액을 계산하였어야 한다"

이 판결이 스스로 세운 법리로 증명함: beyond_not_payable
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s29] 원문: "2002년 단체협약이 정한 근로시간인 1주 44시간" -/
  f1 : w.hourKind = some .beyondStatutory

theorem holding (w : World) (hf : Findings w) : ¬ w.special → HourNotPayable w := by
  exact fun hs => Or.inl ⟨Or.inl hf.f1, hs⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    hourKind := some .beyondStatutory }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

namespace I4

/-!
## 쟁점 2023다223744-4 — 검증용(사후 검증)

법원의 결론: 차액 청구가 신의칙 위반·권리남용이 아니다
[s41] 원문: "원심의 판단에 상고이유 주장과 같이 신의칙이나 사납금 등에 관한 법리를 오해한 잘못이 없다"

**미증명** (other): 순환: 신의칙 항변의 당부가 바로 다툰 점이다. 판결문은 "그 판시와 같은 이유로" 배척한 원심을 수긍했을 뿐 근거 사실을 적지 않았고, 규칙에도 신의칙의 목표가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "피고와 근로계약을 체결하고 택시운전근로자로 근무하다가 퇴직한 사람들이다" -/
  f1 : w.taxi = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxi := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I4

end VJK.Labor.MinimumWage.Cases.C2023Da223744
