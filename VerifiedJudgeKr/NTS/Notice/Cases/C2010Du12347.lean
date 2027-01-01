import VerifiedJudgeKr.NTS.Notice.Rules

/-!
# 대법원 2012-10-18 선고 2010두12347 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2012-10-18_2010두12347.md` (sha256 `97233c7fec7e6f63…`).
문장 대장: `docs/ntc9/ledger/2010두12347.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Notice.Cases.C2010Du12347

namespace I1

/-!
## 쟁점 2010두12347-1 — 보정용

법원의 결론: 그 고지 하자를 이유로는 처분이 취소·무효가 되지 않는다
[s61] 원문: "위 하자는 보완되거나 치유되었다고 봄이 타당하다"

**미증명** (rule_gap): 과세예고통지서 등에 적힌 것은 증여가액·과세표준·산출세액·예상고지세액과 가산 이유인데, 이것이 빠진 "산출근거"인지를 정하는 규칙이 없다. 판결은 "기재해야 할 사항을 미리 고지"했다고 판단했는데(s60) 이 판단을 전제로 받으면 곧 치유라는 결론이 된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s59] 원문: "이 사건 납세고지서에는 증여세 본세의 과세표준, 세율, 세액은 기재되어 있으나 과세표준과 세액의 산출근거는 기재되어 있지 않은 사실" -/
  f1 : .basis ∈ w.missing

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    missing := [.basis] }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2010두12347-2 — 보정용

법원의 결론: 고지의 하자 때문에 처분이 위법하다
[s65] 원문: "그 부과처분은 위법하다고 할 것이다"

이 판결이 스스로 세운 법리로 증명함: omission_unlawful, separate_penalties
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s64] 원문: "이 사건 신고불성실가산세와 납부불성실가산세를 부과한 이 사건 납세고지서" -/
  f1 : .underReport ∈ w.penalties ∧ .underPayment ∈ w.penalties
  /-- [s64] 원문: "위 각 가산세가 종류별로 구분되지 아니한 채 그 합계액이 본세액과 별도로 기재되어 있을 뿐이고" -/
  f2 : .separation ∈ w.missing

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s65] 원문: "달리 그 하자가 보완되거나 치유되었다고 볼 사정도 없으므로" -/
  a1 : ¬ Cured w .separation

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Unlawful w := by
  exact ⟨.separation, .separatePenalties .underReport .underPayment hf.f1.1 hf.f1.2 (by decide), Or.inl hf.f2, ha.a1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    penalties := [.underReport, .underPayment]
    missing := [.separation] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base, Cured]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.Notice.Cases.C2010Du12347
