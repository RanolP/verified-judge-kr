import VerifiedJudgeKr.Labor.OvertimeLeave.Rules

/-!
# 대법원 2013-12-26 선고 2011다4629 (임금)

원문: precedent-kr `민사/대법원/대법원_2013-12-26_2011다4629.md` (sha256 `d911eed3d373b203…`).
원심: 서울고등법원 2010-12-10 선고 2010나70676, precedent-kr `민사/하급심/서울고등법원_2010-12-10_2010나70676.md` (sha256 `543e8ebe9ec637dc…`).
문장 대장: `docs/overt56/ledger/2011다4629.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.OvertimeLeave.Cases.C2011Da4629

namespace I1

/-!
## 쟁점 2011다4629-1 — 보정용

법원의 결론: 그 기간은 소정근로일수에서 뺀다
[s15] 원문: "원심의 위와 같은 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: strike
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [원심 서울고등법원 2010-12-10 선고 2010나70676 · a36] 원문: "2008. 1. 23.부터 2008. 9. 12.까지 정당한 파업(이하 ‘이 사건 파업’이라 한다)을 하였고, 이에 따라 원고들은 위 기간 중 일부 기간에 피고에 근로를 제공하지 않았다"
  상급심이 수긍함: [s15] "원심의 위와 같은 판단은 정당하고" -/
  f1 : w.absence = some .strike

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s14] 원문: "정당한 파업기간" -/
  a1 : w.strikeLawful

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Counted w .excluded := by
  exact .strikeLawful hf.f1 ha.a1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    absence := some .strike
    strikeLawful := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2011다4629-2 — 보정용

법원의 결론: 그 기간은 소정근로일수에서 뺀다
[s15] 원문: "원심의 위와 같은 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: childcare_old
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "남녀고용평등법에 의한 육아휴직기간" -/
  f1 : w.absence = some .childcareLeave
  /-- [원심 서울고등법원 2010-12-10 선고 2010나70676 · a37] 원문: "2008. 12. 1.부터 2009. 11. 30.까지(이하 ‘이 사건 산정기간’이라 한다) 근로한 것에 대한 연차유급휴가(이하 ‘연차휴가’라고만 한다)일수를 산정함에 있어, 일반적으로 근로의무가 있는 이른바 ‘정상 소정근로일수’에서 파업기간과 육아휴직기간을 제외한"
  상급심이 수긍함: [s15] "원심의 위와 같은 판단은 정당하고" -/
  f2 : ∃ d, w.childcareStart = some d ∧ d ≤ 20091130

theorem holding (w : World) (hf : Findings w) : Counted w .excluded := by
  obtain ⟨d, hd, hle⟩ := hf.f2
  exact .childcareOld hf.f1 ⟨d, Or.inr hd, Nat.lt_of_le_of_lt hle (by decide)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    absence := some .childcareLeave
    childcareStart := some 20081201 }

theorem consistent : Findings model := by
  exact ⟨rfl, 20081201, rfl, by decide⟩

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2011다4629-3 — 보정용

법원의 결론: 1년 근로에 따른 연차휴가권(또는 그 수당 청구권)이 생겼다
[s14] 원문: "그 연차유급휴가일수에 부여율을 곱하여 원고들에게 부여할 연차유급휴가일수를 정한 것은 적법하다고 판단하고"

**미증명** (rule_gap): 출근율을 채운 근로자의 휴가일수에 (연간 소정근로일수에서 쟁의행위 등 기간을 뺀 일수)/(연간 소정근로일수)를 곱해 줄이는 비례 산정의 법리(s13)가 규칙에 없다.
-/

end I3

end VJK.Labor.OvertimeLeave.Cases.C2011Da4629
