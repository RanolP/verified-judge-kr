import VerifiedJudgeKr.NTS.Notice.Rules

/-!
# 대법원 1993-05-27 선고 93누3387 (상속세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1993-05-27_93누3387.md` (sha256 `76fb09b90a064325…`).
문장 대장: `docs/ntc9/ledger/93누3387.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Notice.Cases.C93Nu3387

namespace I2

/-!
## 쟁점 93누3387-2 — hold-out(사후 검증)

법원의 결론: 고지의 하자 때문에 처분이 위법하다
[s12] 원문: "이 사건 과세처분은 위법하다고 판단하였는바"

이 판결이 스스로 세운 법리로 증명함: per_person_heirs
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "과세금액은 원고들에게 부과된 상속세 총액을 기재하여" -/
  f1 : w.tax = some .inheritance
  /-- [s12] 원문: "공동상속인들인 원고들" -/
  f2 : w.coHeirs = true
  /-- [s12] 원문: "원고들이 부담하여야 할 각 세액과 그 계산명세의 기재를 누락한 채" -/
  f3 : .perPerson ∈ w.missing

theorem holding (w : World) (hf : Findings w) : NoCure w → Unlawful w := by
  intro h
  exact ⟨.perPerson, .heirs hf.f1 hf.f2, Or.inl hf.f3, h .perPerson⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    tax := some .inheritance
    coHeirs := true
    missing := [.perPerson] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.Notice.Cases.C93Nu3387
