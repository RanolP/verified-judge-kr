import VerifiedJudgeKr.CIT.Deduction.Rules

/-!
# 대법원 2006-09-28 선고 2005두3851 (부가가치세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2006-09-28_2005두3851.md` (sha256 `92a136d9b2310107…`).
문장 대장: `docs/cit19/ledger/2005두3851.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Deduction.Cases.C2005Du3851

namespace I2

/-!
## 쟁점 2005두3851-2 — 보정용

법원의 결론: 손금에 산입한다
[s11] 원문: "원심의 이러한 판단 역시 옳고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "이 사건 판매확장수당은 실제 판매확장요원에게 지급되었다고 봄이 상당하다" -/
  f1 : w.paid = some true

theorem holding (w : World) (hf : Findings w) : Incurred w := by
  exact hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    paid := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT.Deduction.Cases.C2005Du3851
