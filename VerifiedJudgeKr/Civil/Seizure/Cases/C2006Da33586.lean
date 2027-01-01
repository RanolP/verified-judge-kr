import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 2008-04-24 선고 2006다33586 (보조금지급)

원문: precedent-kr `민사/대법원/대법원_2008-04-24_2006다33586.md` (sha256 `66e9a2c7394d7fa4…`).
문장 대장: `docs/seiz246/ledger/2006다33586.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C2006Da33586

namespace I1

/-!
## 쟁점 2006다33586-1 — 보정용

법원의 결론: 채권 전부가 압류금지채권이다
[s12] 원문: "이 사건 보조금채권은 그 금원의 목적과 성질상 양도가 금지된 것으로 보아야 하고, 따라서 강제집행의 대상이 될 수 없다고 한 원심의 판단은 정당하다"

이 판결이 스스로 세운 법리로 증명함: subsidy_nature
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "지방자치단체인 피고가 관내 여객자동차 운수사업자에게 지급하는 이 사건 보조금" -/
  f1 : w.kind = some .subsidy
  /-- [s10] 원문: "법 제52조의 용도외 사용금지" -/
  f2 : w.useRestricted = some true
  /-- [s10] 원문: "유류세액 인상액 보조 등의 명목으로 지방자치단체인 피고가 관내 여객자동차 운수사업자에게 지급하는 이 사건 보조금" -/
  f3 : w.publicAid = some true
  /-- [s10] 원문: "부정수급에 따르는 국세 또는 지방세 체납처분의 예에 의한 환수조치에 관한 규정" -/
  f4 : w.misuseSanction = some true

theorem holding (w : World) (hf : Findings w) : Exempt w := by
  exact ExemptScope.subsidy hf.f1 hf.f3 hf.f2 hf.f4

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .subsidy
    useRestricted := some true
    publicAid := some true
    misuseSanction := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Seizure.Cases.C2006Da33586
