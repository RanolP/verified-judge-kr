import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 1989-06-27 선고 89누466 (등록세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1989-06-27_89누466.md` (sha256 `f34e59bfe4af4d13…`).
문장 대장: `docs/metro13/ledger/89누466.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C89Nu466

namespace I1

/-!
## 쟁점 89누466-1 — hold-out(사후 검증)

법원의 결론: 중과하지 않는다
[s10] 원문: "“대도시내에서의 지점설치 이후의 부동산등기”로서의 등록세중과세대상에는 해당하지 아니한다고 할 것이다"

이 판결이 스스로 세운 법리로 증명함: continued_office
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.decreeAsOf = none
  /-- [s10] 원문: "위 법 제1항 제3호가 정하는 “대도시내에서의 지점설치 이후의 부동산등기”로서의 등록세중과세대상" -/
  f4 : w.basis = .metroCorp
  /-- [s10] 원문: "등록세중과세대상" -/
  f5 : w.tax = .registration
  /-- [s8] 원문: "소외회사의 본점을 원고의 소공동지점으로 그대로 유지하기로 하여 지점설치등기를 한 후 그 부지 및 건물에 대하여 원고 앞으로 소유권이전등기를 마쳤다면" -/
  f6 : w.eventKind = .branch

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "종전부터 이미 존재하고 있던 소외회사의 본점사무실을 그 소속만 원고의 지점으로 바꾸어 그 대로 유지, 존속시킨 것에 불과하다 할 것이고" -/
  a1 : w.continuedExisting

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Excepted w := by
  exact Or.inr ⟨hf.f4, Or.inr (Or.inr (Or.inr ⟨hf.f6, ha.a1⟩))⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    eventKind := .branch
    continuedExisting := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Metro.Cases.C89Nu466
