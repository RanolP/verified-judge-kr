import VerifiedJudgeKr.Civil.RehabFiling.Rules

/-!
# 대법원 1998-08-21 선고 98다20202 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_1998-08-21_98다20202.md` (sha256 `1b98f0d6b1733808…`).
문장 대장: `docs/rehab152/ledger/98다20202.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RehabFiling.Cases.C98Da20202

namespace I1

/-!
## 쟁점 98다20202-1 — 보정용

법원의 결론: 실권되지 않았다
[s9] 원문: "원고가 확정을 구하는 이 사건 지연손해금 채권은 정리채권신고를 하지 아니한 것이라고 하더라도 위 정리절차 폐지결정이 확정된 때부터는 회사정리법상의 제한 없이 통상의 소로써 이를 청구할 수 있게 되었다고 할 것이고"

이 판결이 스스로 세운 법리로 증명함: unconfirmed_no_forfeit
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "피고에 대한 회사정리절차는 정리계획안이 관계인집회에서 부결되어 1998. 3. 17. 정리절차 폐지결정이 되고 1998. 4. 6. 위 결정이 확정된 사실을 인정할 수 있는바" -/
  f1 : w.confirmed = some false

theorem holding (w : World) (hf : Findings w) : ¬ Forfeited w := by
  exact not_forfeited_of_unconfirmed w hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    confirmed := some false }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.RehabFiling.Cases.C98Da20202
