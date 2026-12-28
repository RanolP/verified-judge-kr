import VerifiedJudgeKr.Civil.Mortgage.Rules

/-!
# 대법원 1996-06-14 선고 95다53812 (근저당피담보채권부존재확인등)

원문: precedent-kr `민사/대법원/대법원_1996-06-14_95다53812.md` (sha256 `c7a76a2f7a32266c…`).
문장 대장: `docs/mort360/ledger/95다53812.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Mortgage.Cases.C95Da53812

namespace I1

/-!
## 쟁점 95다53812-1 — hold-out(사후 검증)

법원의 결론: 근저당권이 채권과 함께 이전되지 않는다
[s24] 원문: "원고가 채무를 대위변제할 당시에는 이 사건 근저당권의 피담보채권이 확정되기 전임이 명백하므로 원고는 피고에게 위 근저당권이전의 부기등기절차의 이행을 구할 수 없다"

**미증명** (rule_gap): 법원의 결론은 확정 전의 일부 대위변제로 근저당권이 이전되지 않는다는 것인데, 결론 목록에 "이전되지 않는다"가 없어 그 전제인 "확정 전"(not_fixed)으로 적었다. ¬ MortgageTransferred w를 쓰더라도 확정되지 않았다는 것(¬ Fixed w)은 어느 사건도 없었다는 부정이라 끌어낼 구절이 없고, "확정되기 전임이 명백"(s24)을 받으면 순환이다. 부기등기가 없다는 사실만으로 부정을 증명하는 것은 다툰 점과 무관하다. 채권 일부의 대위변제를 담을 필드도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "채권최고액을 금 90,000,000원으로 한 원심판결 첨부 별지 2 근저당목록 순번 1 기재 근저당권설정등기를 경료하였고" -/
  f1 : w.kind = some .keun

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .keun }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Mortgage.Cases.C95Da53812
