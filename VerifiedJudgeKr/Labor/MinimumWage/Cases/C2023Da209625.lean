import VerifiedJudgeKr.Labor.MinimumWage.Rules

/-!
# 대법원 2024-10-08 선고 2023다209625 (임금·운송수입금등)

원문: precedent-kr `민사/대법원/대법원_2024-10-08_2023다209625_209632.md` (sha256 `185bfc2a28630fb4…`).
문장 대장: `docs/minwage6/ledger/2023다209625.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.MinimumWage.Cases.C2023Da209625

namespace I1

/-!
## 쟁점 2023다209625-1 — 검증용(사후 검증)

법원의 결론: 소정근로시간 합의(조항)가 무효다
[s11] 원문: "이 사건 소정근로시간 단축 합의는 강행법규인 최저임금법 제6조 제5항 등의 적용을 잠탈하기 위한 탈법행위에 해당하여 무효이고"

**미증명** (other): 순환: 소정근로시간 단축 합의가 최저임금법 특례조항의 적용을 잠탈·회피하기 위한 탈법행위인지가 바로 다툰 점이다. 규칙이 요구하는 회피 목적(evadePurpose)과 불일치(mismatch)는 그 쟁점의 평가이고, 판결문은 원심의 이유를 옮기지 않아 다른 요건 사실의 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "이 사건 소정근로시간 단축 합의" -/
  f1 : w.shortened = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    shortened := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2023다209625-2 — 검증용(사후 검증)

법원의 결론: 합의가 무효일 때 적용할 소정근로시간을 정했다(원심의 시간을 받아들이거나 배척했다)
[s11] 원문: "종전 단체협약인 2010년 상반기 단체협약 및 임금협정에서 정한 소정근로시간을 기준으로 최저임금 미달액을 산정하여야 한다"

**미증명** (no_facts): 종전 단체협약이 정한 1일 근로시간의 수치가 판결문에 없어 priorDayMin과 assertedDayMin을 적을 수 없다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "탈법행위에 해당하여 무효이고" -/
  a1 : ClauseVoid w

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    sham := True }

theorem consistent : Assessments model := by
  refine ⟨?_⟩ <;> simp [model, World.base, ClauseVoid]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2023다209625-3 — 검증용(사후 검증)

법원의 결론: 그 시간은 최저임금액 이상을 지급해야 하는 시간이 아니다
[s21] 원문: "원고들의 월 근로일수 중 26일을 초과하는 부분에 대한 최저임금 미달액 청구를 받아들이지 않았다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s21] 원문: "원고들의 월 근로일수 중 26일을 초과하는 부분" -/
  f1 : w.hourKind = some .extraDay

theorem holding (w : World) (hf : Findings w) : HourNotPayable w := by
  exact Or.inr (Or.inr hf.f1)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    hourKind := some .extraDay }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

namespace I4

/-!
## 쟁점 2023다209625-4 — 검증용(사후 검증)

법원의 결론: 차액 청구가 신의칙 위반·권리남용이 아니다
[s12] 원문: "피고의 신의칙 항변과"

**미증명** (other): 순환: 신의칙 항변의 당부가 바로 다툰 점이다. 판결문은 "그 판시와 같은 이유로" 배척한 원심을 수긍했을 뿐 근거 사실을 적지 않았고, 규칙에도 신의칙의 목표가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "이 사건 소정근로시간 단축 합의" -/
  f1 : w.shortened = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    shortened := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I4

end VJK.Labor.MinimumWage.Cases.C2023Da209625
