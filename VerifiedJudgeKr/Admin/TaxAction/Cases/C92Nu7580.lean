import VerifiedJudgeKr.Admin.TaxAction.Rules

/-!
# 대법원 1992-12-22 선고 92누7580 (압류재산매각대금배분청구거부처분취소)

원문: precedent-kr `세무/대법원/대법원_1992-12-22_92누7580.md` (sha256 `4cf9ec6591415e1c…`).
문장 대장: `docs/adm19/ledger/92누7580.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.TaxAction.Ledger.Cases.C92Nu7580

namespace I1

/-!
## 쟁점 92누7580-1 — hold-out(사후 검증)

법원의 결론: 그 행위(부분)는 항고소송의 대상이 된다
[s10] 원문: "세무서장이 위 각 규정에 따른 담보권자의 매각대금배분신청을 거부한 행위는 행정쟁송의 대상인 거부처분에 해당하는 것이라고 보아야 할 것이다"

이 판결이 스스로 세운 법리로 증명함: distribution_duty
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "원고의 배분신청은 이를 거부" -/
  f1 : w.act = some .refusalReply
  /-- [s12] 원문: "위 공매대금배분신청" -/
  f2 : w.request = some .distribution
  /-- [s12] 원문: "후순위근저당권자인 원고" -/
  f3 : w.securedCreditor = some true
  /-- [s12] 원문: "원고의 배분신청은 이를 거부" -/
  f4 : w.refused = some true

theorem holding (w : World) (hf : Findings w) : Reviewable w := by
  exact .distribution hf.f1 hf.f2 hf.f3 hf.f4

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .refusalReply
    request := some .distribution
    securedCreditor := some true
    refused := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.TaxAction.Ledger.Cases.C92Nu7580
