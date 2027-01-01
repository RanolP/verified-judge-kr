import VerifiedJudgeKr.NTS.SecondaryLiability.Rules

/-!
# 대법원 1990-09-28 선고 90누4235 (제2차납세의무자지정처분등취소)

원문: precedent-kr `세무/대법원/대법원_1990-09-28_90누4235.md` (sha256 `79f36a4ab3892759…`).
문장 대장: `docs/nts39/ledger/90누4235.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.SecondaryLiability.Cases.C90Nu4235

namespace I1

/-!
## 쟁점 90누4235-1 — hold-out(사후 검증)

법원의 결론: 제2차 납세의무를 지지 않는다
[s9] 원문: "원고에게 제2차 납세의무를 부담시킨 피고의 이 사건 과세처분이 위법하다고 판단하였는 바, 기록에 비추어 살펴보면 원심의 위와 같은 사실인정과 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: formal_partner
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "각 납세의무 성립일은 물론 현재에 이르기까지도 원고가 위 소외회사의 무한책임사원으로 등기되어 있는 사실" -/
  f1 : w.role = .unlimitedPartner
  /-- [s9] 원문: "위 사원들은 1986.1.5. 임시총회를 열어 위 지분의 양도 양수에 동의하고 위 소외 2를 업무집행사원 겸 대표사원으로 선임하는 내용의 결의를 한 사실" -/
  f2 : w.partnerLeft = some 19860105
  /-- [s9] 원문: "그 이후에 성립한 위 소외회사의 위 부가가치세 등 납부의무" -/
  f3 : 19860105 < w.accrualDate

theorem holding (w : World) (hf : Findings w) : ¬ Liable39 w := by
  apply not_liable39_of_not_obligor
  exact not_obligor_of_partner_left w hf.f1 _ hf.f2 hf.f3

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    role := .unlimitedPartner
    partnerLeft := some 19860105
    accrualDate := 19861231 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.SecondaryLiability.Cases.C90Nu4235
