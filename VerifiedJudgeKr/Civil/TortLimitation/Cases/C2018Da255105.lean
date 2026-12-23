import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2019-01-31 선고 2018다255105 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2019-01-31_2018다255105.md` (sha256 `02596b129d64e62c…`).
문장 대장: `docs/tort766/ledger/2018다255105.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2018Da255105

namespace I1

/-!
## 쟁점 2018다255105-1 — 검증용(사후 검증)

법원의 결론: 시효가 완성되어 청구권이 소멸했다
[s29] 원문: "늦어도 불법행위일로부터 10년이 경과한 1990. 1. 24.에는 시효가 완성되었다"

**미증명** (no_facts): Lapsed w에는 권리를 행사한 날(claimDate)이 필요한데, 판결문에 소외 1이나 원고가 이 손해배상청구권을 재판상 행사한 날(소 제기일 등)을 적은 문장이 없다. 법원은 행사일과 견주지 않고 '1990. 1. 24.에는 시효가 완성되었다'고만 했다. 원고의 매수일(1992. 8. 28.)과 등기일(1992. 10. 6.)은 권리행사일이 아니다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s29] 원문: "소외 1의 평택농지개량조합에 대한 손해배상청구권은 1980. 1. 24.부터 민법 제766조 제2항에 정한 소멸시효가 진행되어 늦어도 불법행위일로부터 10년이 경과한" -/
  f1 : w.basis = .tort

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s29] 원문: "소외 1의 평택농지개량조합에 대한 손해배상청구권은 1980. 1. 24.부터 민법 제766조 제2항에 정한 소멸시효가 진행되어" -/
  a1 : w.tortOn 19800124

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : LongRunOut w 19900125 := by
  refine ⟨hf.f1, 19800124, ha.a1, ?_⟩
  have h := longYears_le_ten w
  show 19800124 + longYears w * 10000 < 19900125
  omega

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    tortOn := fun d => d = 19800124 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.TortLimitation.Cases.C2018Da255105
