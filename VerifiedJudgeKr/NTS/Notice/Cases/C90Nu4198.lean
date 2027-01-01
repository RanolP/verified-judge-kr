import VerifiedJudgeKr.NTS.Notice.Rules

/-!
# 대법원 1990-10-30 선고 90누4198 (증여세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-10-30_90누4198.md` (sha256 `5cbe2272fe0a54a5…`).
문장 대장: `docs/ntc9/ledger/90누4198.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Notice.Cases.C90Nu4198

namespace I1

/-!
## 쟁점 90누4198-1 — hold-out(사후 검증)

법원의 결론: 고지의 하자 때문에 처분이 위법하다
[s8] 원문: "원고들에 대한 상속세 등의 부과처분은 위법한 것이라 할 것이다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "상속세 및 방위세 금 233,515,620원" -/
  f1 : w.tax = some .inheritance
  /-- [s8] 원문: "소외인과 원고들에 대하여 상속세 및 방위세" -/
  f2 : w.coHeirs = true
  /-- [s8] 원문: "원고들이 부담할 세액과 그 계산명세도 기재하지 아니하고" -/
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

end I1

end VJK.NTS.Notice.Cases.C90Nu4198
