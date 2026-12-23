import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 1993-05-25 선고 92누12742 (등록세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1993-05-25_92누12742.md` (sha256 `533138efa0e055c6…`).
문장 대장: `docs/metro13/ledger/92누12742.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C92Nu12742

namespace I1

/-!
## 쟁점 92누12742-1 — hold-out(사후 검증)

법원의 결론: 중과하지 않는다
[s12] 원문: "위 법조 제1항 제3호가 정하는 ‘대도시내에서의 지점설치 이후의 부동산등기’로서 등록세 중과세대상에 해당하지 아니"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "위 법조 제1항 제3호가 정하는 ‘대도시내에서의 지점설치 이후의 부동산등기’로서 등록세 중과세대상에 해당하지 아니" -/
  f1 : w.basis = .metroCorp
  /-- [s12] 원문: "위 법조 제1항 제3호가 정하는 ‘대도시내에서의 지점설치 이후의 부동산등기’로서 등록세 중과세대상에 해당하지 아니" -/
  f2 : w.tax = .registration
  /-- [s12] 원문: "‘대도시내에서의 지점설치 이후의 부동산등기’" -/
  f3 : w.eventKind = .branch
  /-- [판결문 전체] 해당 표기가 없다. -/
  f4 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.decreeBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f6 : w.decreeAsOf = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "종전부터 존재하고 있던 소외 회사의 서울지점 사무실을 그 소속만 원고의 지점으로 바꾸어 유지 존속시킨 것에 불과하다" -/
  a1 : w.continuedExisting

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Excepted w := by
  exact Or.inr ⟨hf.f1, Or.inr (Or.inr (Or.inr ⟨hf.f3, ha.a1⟩))⟩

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

end VJK.LocalTax.Metro.Cases.C92Nu12742
