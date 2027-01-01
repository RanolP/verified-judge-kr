import VerifiedJudgeKr.PIT.Farm.Rules

/-!
# 대법원 1994-10-21 선고 94누996 (방위세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1994-10-21_94누996.md` (sha256 `7745ccdf62a8b0f1…`).
문장 대장: `docs/farm69/ledger/94누996.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Farm.Cases.C94Nu996

namespace I1

/-!
## 쟁점 94누996-1 — hold-out(사후 검증)

법원의 결론: 비과세·감면 요건을 갖추지 못했다(제외 사유 해당 포함)
[s11] 원문: "결국 이 사건 농지는 위 소득세법 규정 소정의 비과세대상이 아니라고 할 것이고"

이 판결이 스스로 세운 법리로 증명함: burden
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법 제5조 제6호 (라)목" -/
  f1 : w.basis = .pit5d
  /-- [s8] 원문: "같은법시행령 제14조 제3항(1990.12.31. 대통령령 제13194호로 개정되기 전의 것)" -/
  f2 : w.decreeBefore = some 13194
  /-- [s8] 원문: "1989.11.경 소외 한국토지개발공사에 수용된 사실" -/
  f3 : w.transferDate = some 19891100

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "원고가 위 소외 1을 고용하여 이 사건 농지를 경작하여 왔다고 볼 객관적인 증빙도 기록상 찾아 볼 수 없으므로, 원고가 내세운 자료들만으로 원고가 자경한 사실까지 입증되었다고 보기는 어렵다" -/
  a1 : ∀ s, s ∈ w.spells → s.tiller = .unknown ∨ s.tiller = .other

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Requisite w := by
  refine not_requisite_of_not_years w (by simp [hf.f1]) (not_years_of_none w ?_)
  intro s hs ⟨ht, _⟩
  rcases ha.a1 s hs with h | h <;> rw [h] at ht <;> exact ht

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .pit5d
    decreeBefore := some 13194
    transferDate := some 19891100 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Farm.Cases.C94Nu996
