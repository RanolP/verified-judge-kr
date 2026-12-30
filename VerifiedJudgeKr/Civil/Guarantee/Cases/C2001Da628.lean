import VerifiedJudgeKr.Civil.Guarantee.Rules

/-!
# 대법원 2001-03-23 선고 2001다628 (매매대금)

원문: precedent-kr `민사/대법원/대법원_2001-03-23_2001다628.md` (sha256 `cd7f10a6756310ac…`).
문장 대장: `docs/guar428/ledger/2001다628.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Guarantee.Cases.C2001Da628

namespace I1

/-!
## 쟁점 2001다628-1 — 검증용(사후 검증)

법원의 결론: 주채무의 변경이 있어도 보증채무가 소멸하지 않았다
[s10] 원문: "당초의 주채무나 이에 따른 보증채무가 소멸하였다고 볼 아무런 사유가 없음에도"

**미증명** (other): 순환. 다툰 점의 답이 "실질적 동일성이 상실된 것은 아니라고 봄이 상당하고"(s10)라는 평가 하나(¬ w.identityLost)이고, 그것을 받으면 결론이 바로 나온다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s6] 원문: "1989. 9. 4. 원고와 소외 주식회사 정양전기 사이에 계속적 물품공급계약이 체결되었고 피고는 소외 1, 소외 2와 함께 위 정양전기의 원고에 대한 물품공급계약상의 채무를 연대보증하였는데" -/
  f1 : w.madeOn = 19890904

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    madeOn := 19890904 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Guarantee.Cases.C2001Da628
