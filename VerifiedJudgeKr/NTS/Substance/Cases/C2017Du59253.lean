import VerifiedJudgeKr.NTS.Substance.Rules

/-!
# 대법원 2017-12-28 선고 2017두59253 (법인세원천징수처분등취소)

원문: precedent-kr `세무/대법원/대법원_2017-12-28_2017두59253.md` (sha256 `7c5e166260d85fa2…`).
문장 대장: `docs/nts14/ledger/2017두59253.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Substance.Cases.C2017Du59253

namespace I1

/-!
## 쟁점 2017두59253-1 — 검증용(사후 검증)

법원의 결론: 과세처분(또는 과세관청의 처리)이 적법하다
[s29] 원문: "원심의 위와 같은 판단"

**미증명** (rule_gap): 실질 귀속자 판단이 다툼이다. 2008두8499의 세 요건(지배·관리 능력 없음, 실질 지배, 회피 목적 괴리)은 판단의 묶음이고 인정사실에서 끌어내는 일반 법리가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "2003. 8. 21." -/
  f1 : w.date = some 20030821
  /-- [s27] 원문: "소속 직원이 없고" -/
  f2 : w.holderNoStaff
  /-- [s26] 원문: "이 사건 상위투자자들의 자금으로 조달되었고" -/
  f3 : .behind ∈ w.funded
  /-- [s26] 원문: "에스씨에이의 명의로 되어 있지만" -/
  f4 : .holder ∈ w.titled

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s25] 원문: "과세면제 혜택을 받을 목적으로" -/
  a1 : w.avoidanceGap

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    funded := [.behind],
    titled := [.holder],
    date := some 20030821,
    holderNoStaff := True,
    avoidanceGap := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2017두59253-2 — 검증용(사후 검증)

법원의 결론: 과세처분(또는 과세관청의 처리)이 적법하다
[s38] 원문: "원심의 위와 같은 판단"

**미증명** (rule_gap): 상위투자자가 법인세법상 외국법인인지(사법상 독립된 권리·의무 귀속주체)가 다툼이다. 해당 판단은 결론 자체고 단체의 법적 속성은 어휘에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s36] 원문: "그들 명의로 소송을 제기할 수도 있었다" -/
  f1 : .third ∈ w.titled

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    titled := [.third] }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I4

/-!
## 쟁점 2017두59253-4 — 검증용(사후 검증)

법원의 결론: 과세처분(또는 과세관청의 처리)이 적법하다
[s48] 원문: "가산세 부과처분 역시 정당하다"

**미증명** (rule_gap): 원천징수의무는 실질귀속자가 따로 있다는 판단(제1 쟁점)과 "성실히 조사해도 알 수 없었던 경우"가 아니라는 판단의 묶음이다. 둘 다 평가라 인정사실에서 환원되지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s21] 원문: "2008. 1." -/
  f1 : w.date = some 20080101
  /-- [s21] 원문: "원천징수하여 납부하고" -/
  f2 : .third ∈ w.operated

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    operated := [.third],
    date := some 20080101 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I4

end VJK.NTS.Substance.Cases.C2017Du59253
