import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 1993-06-29 선고 93다1770 (구상금)

원문: precedent-kr `민사/대법원/대법원_1993-06-29_93다1770.md` (sha256 `efc43ac901a3f730…`).
문장 대장: `docs/tort766/ledger/93다1770.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C93Da1770

namespace I2

/-!
## 쟁점 93다1770-2 — hold-out(사후 검증)

법원의 결론: 시효가 완성되어 청구권이 소멸했다
[s30] 원문: "위 손해배상청구권은 사고 다음날부터 3년이 경과한 1988. 3. 21.에 그 소멸시효가 완성되어 소멸하였다고 판단하였음은 정당하다"

**미증명** (no_facts): Lapsed w에는 권리행사일(w.claimDate)이 필요한데 판결문에 피보험자나 보험자(원고)가 이 청구권을 재판상 행사한 날(소 제기일)을 적은 문장이 없다. 법원이 말한 대로 1988. 3. 21. 현재 단기 시효기간이 지났다는 것만 부분 증명했다. 보험자대위로 취득한 권리의 시효는 원래 청구권을 기준으로 본다는 법리(s27)는 규칙에 없으나, 이 쟁점은 피보험자의 청구권 자체를 세계로 삼아 옮겼다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s30] 원문: "손해배상청구권은 불법행위로 인한 것임이 분명하므로" -/
  f1 : w.basis = .tort

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s30] 원문: "위 강진용달은 특별한 사정이 없는 한 위 사고 당시 그 손해 및 가해자를 알았다고 보아" -/
  a1 : w.knewOn 19850320

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ShortRunOut w 19880321 := by
  exact ⟨hf.f1, 19850320, ha.a1, by decide⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    knewOn := fun d => d = 19850320 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.TortLimitation.Cases.C93Da1770
