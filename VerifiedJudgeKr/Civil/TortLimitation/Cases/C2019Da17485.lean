import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2023-12-21 선고 2019다17485 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2023-12-21_2019다17485.md` (sha256 `98209381d9943935…`).
문장 대장: `docs/tort766/ledger/2019다17485.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2019Da17485

namespace I4

/-!
## 쟁점 2019다17485-4 — 검증용(사후 검증)

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s32] 원문: "같은 취지의 원심의 위와 같은 판단에 상고이유 주장과 같이 소멸시효에 관한 법리 등을 오해하여 판결 결과에 영향을 미친 잘못이 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "망인들이 이 사건 소를 제기한 2013. 3. 11." -/
  f1 : w.claimDate = some 20130311
  /-- [s15] 원문: "일본 기업의 반인도적인 불법행위를 전제로 하는 강제동원 피해자의 일본 기업에 대한 위자료청구권" -/
  f2 : w.basis = .tort
  /-- [s15] 원문: "강제동원 피해자의 일본 기업에 대한 위자료청구권" -/
  f3 : w.debtor = .privateParty

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s30] 원문: "망인들에게는 2018년 전원합의체 판결이 선고될 때까지는 객관적으로 권리를 사실상 행사할 수 없는 장애사유가 있었다고 봄이 상당하다" -/
  a1 : w.barLiftedOn 20181030

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : DefenseBarred w := by
  refine Or.inr (Or.inr ⟨20181030, 20130311, Or.inl ha.a1, hf.f1, ?_⟩)
  exact .within6 (by decide) (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimDate := some 20130311
    barLiftedOn := fun d => d = 20181030 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I4

end VJK.Civil.TortLimitation.Cases.C2019Da17485
