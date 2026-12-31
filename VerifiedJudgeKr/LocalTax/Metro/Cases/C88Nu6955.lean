import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 1989-04-25 선고 88누6955 (등록세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1989-04-25_88누6955.md` (sha256 `40f816e7cecb08b4…`).
문장 대장: `docs/metro13/ledger/88누6955.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C88Nu6955

namespace I1

/-!
## 쟁점 88누6955-1 — hold-out(사후 검증)

법원의 결론: 중과하지 않는다
[s21] 원문: "등록세의 중과세율이 적용된다는 전제하에 이 사건 과세처분을 한 것이 위법하다고 본 원심의 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: foreign_invested
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 지방세법(1986.1.31. 법률 제3878호로 개정되기 전의 것)" -/
  f1 : w.lawBefore = some 3878
  /-- [m2] 원문: "같은법시행령(1986.12.31. 대통령령 제12028호로 개정되기 전의 것)" -/
  f2 : w.decreeBefore = some 12028
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.decreeAsOf = none
  /-- [s21] 원문: "등록세의 중과세율이 적용된다는 전제하에 이 사건 과세처분을 한 것" -/
  f4 : w.tax = .registration
  /-- [s20] 원문: "외자도입법 제7조에 따라 재부부장관의 투자인가를 받은 외국인투자기업인데도" -/
  f5 : w.foreignStatus = some .approvedOnly

theorem holding (w : World) (hf : Findings w) : ForeignInvested w := by
  exact ⟨hf.f4, Or.inl (by simp [decreeLacks, hf.f2]), Or.inr hf.f5⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 3878
    decreeBefore := some 12028
    foreignStatus := some .approvedOnly }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Metro.Cases.C88Nu6955
