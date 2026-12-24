import VerifiedJudgeKr.NTS.Audit.Rules

/-!
# 대법원 2025-09-26 선고 2025두32185 (제2차납세고지처분무효확인)

원문: precedent-kr `세무/대법원/대법원_2025-09-26_2025두32185.md` (sha256 `05b0148d2ca28a27…`).
문장 대장: `docs/nts81/ledger/2025두32185.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS81.Cases.C2025Du32185

namespace I1

/-!
## 쟁점 2025두32185-1 — 검증용(사후 검증)

법원의 결론: 주장된 사유로는 위법하지 않다
[s26] 원문: "원심의 이러한 판단은 정당하고"

**미증명** (other): 다툼은 제2차 납세의무자가 과세예고통지 대상인지라는 법 해석이다(s21~s24). 규칙 NoticeTarget은 disposition = assessment를 요구하므로 처분 형식만 넣으면 ¬NoticeDefect가 증명되지만, 그러면 다툼의 답이 규칙 정의에 숨어 증명으로 세지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s25] 원문: "제2차 납세의무자인 원고들에게" -/
  f1 : w.disposition = .secondaryCharge
  /-- [s25] 원문: "과세예고통지 없이 이 사건 처분을" -/
  f2 : w.noPreNotice = true
  /-- [s26] 원문: "과세예고통지의 대상" -/
  f3 : w.noticeRaised = some [.notTarget]

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    disposition := .secondaryCharge
    noPreNotice := true
    noticeRaised := some [.notTarget] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS81.Cases.C2025Du32185
