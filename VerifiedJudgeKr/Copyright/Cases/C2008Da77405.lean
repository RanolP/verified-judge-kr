import VerifiedJudgeKr.Copyright.Rules

/-!
# 대법원 2009-11-26 선고 2008다77405 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2009-11-26_2008다77405.md` (sha256 `41605b0f7cb4dda3…`).
문장 대장: `docs/copyright/ledger/2008다77405.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Copyright.Ledger.Cases.C2008Da77405

namespace I1

/-!
## 쟁점 2008다77405-1 — 보정용

법원의 결론: 침해 아님(무죄·책임 부정 방향)
[s14] 원문: "원심의 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: link_no_use
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "인터넷 주소(URL) 및 하이퍼텍스트 태그 등의 정보를 제공" -/
  f1 : w.providedLinkOnly

theorem holding (w : World) (hf : Findings w) : NotInfringes w .link := by
  exact .noUse (.link hf.f1)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    providedLinkOnly := True }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Copyright.Ledger.Cases.C2008Da77405
