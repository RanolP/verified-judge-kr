import VerifiedJudgeKr.Admin.DevCharge.Rules

/-!
# 대법원 2017-12-28 선고 2017두30122 (학교용지부담금부과처분무효확인)

원문: precedent-kr `일반행정/대법원/대법원_2017-12-28_2017두30122.md` (sha256 `8bc5a0e531827751…`).
문장 대장: `docs/devcharge5/ledger/2017두30122.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.DevCharge.Cases.C2017Du30122

namespace I1

/-!
## 쟁점 2017두30122-1 — 보정용

법원의 결론: 학교용지부담금을 부과할 수 없다(그 분양분을 빼야 하거나 면제해야 한다)
[s20] 원문: "현금청산분에 대하여 부담금을 부과하여서는 아니 됨이 명백하다"

이 판결이 스스로 세운 법리로 증명함: cash_out
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s24] 원문: "현금청산분까지 포함하여 부담금을 부과하는 이 사건 제4처분을 한 사실" -/
  f1 : w.unitKind = some .renewalCashOut
  /-- [s24] 원문: "2014. 9. 29. 원고에 대하여" -/
  f2 : w.schoolImposed = some 20140929

theorem holding (w : World) (hf : Findings w) : ¬ SchoolLevy w := by
  exact not_school_of_excluded w (Or.inr (Or.inr (Or.inr (Or.inl hf.f1))))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    unitKind := some .renewalCashOut
    schoolImposed := some 20140929 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.DevCharge.Cases.C2017Du30122
