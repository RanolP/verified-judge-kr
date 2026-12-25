import VerifiedJudgeKr.NTS.Substance.Rules

/-!
# 대법원 1991-06-25 선고 90누7838 (상속세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1991-06-25_90누7838.md` (sha256 `9f65a9b86be947ae…`).
문장 대장: `docs/nts14/ledger/90누7838.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Substance.Cases.C90Nu7838

namespace I1

/-!
## 쟁점 90누7838-1 — hold-out(사후 검증)

법원의 결론: 과세처분이 위법하다
[s9] 원문: "이 사건 과세처분은 위법하다고 판단"

이 판결이 스스로 세운 법리로 증명함: paid_sale_estate
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "사망하기 3일 전에 그를 대리한 원고 4에게 지급" -/
  f1 : w.paidInFullBeforeDeath
  /-- [s9] 원문: "1983.3.5." -/
  f2 : w.date = some 19830305

theorem holding (w : World) (hf : Findings w) : PaidSaleNotInEstate w := by
  exact hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    paidInFullBeforeDeath := True,
    date := some 19830305 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Substance.Cases.C90Nu7838
