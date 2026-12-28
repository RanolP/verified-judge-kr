import VerifiedJudgeKr.Civil.ProvisionalCancel.Rules

/-!
# 대법원 1967-05-02 선고 67다267 (채권가압류이의)

원문: precedent-kr `민사/대법원/대법원_1967-05-02_67다267.md` (sha256 `9a04eb9c400fd52f…`).
문장 대장: `docs/prov288/ledger/67다267.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ProvisionalCancel.Cases.C67Da267

namespace I1

/-!
## 쟁점 67다267-1 — 보정용

법원의 결론: 신청할 자격이 없다
[s10] 원문: "채권자의 대위에 의하여 행사될 수 없는 권리라 할 것이므로"

**미증명** (vocab_gap): applicant의 subrogee는 채무자나 양수인을 대위한 사람으로 정의되어 있다. 여기서는 피신청인(가압류 채무자)이 예금채권의 진짜 채권자라는 신청외 지원용을 대위한다고 했고, 지원용은 채무자도 양수인도 아니다(s10). 피신청인을 debtor로 적으면 규칙은 자격이 있다고 하므로 대위 자격만 따로 적을 어휘가 필요하다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "이의 신청을 한다는" -/
  f1 : w.remedy = some .objection
  /-- [s10] 원문: "채권가압류에 있어" -/
  f2 : w.measure = some .attachment

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.applicant = some .subrogee → ¬ Standing w := by
  intro h
  simp [Standing, h, hf.f1]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    remedy := some .objection
    measure := some .attachment }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ProvisionalCancel.Cases.C67Da267
