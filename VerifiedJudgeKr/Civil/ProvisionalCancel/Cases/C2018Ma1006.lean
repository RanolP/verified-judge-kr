import VerifiedJudgeKr.Civil.ProvisionalCancel.Rules

/-!
# 대법원 2019-05-17 선고 2018마1006 (사정변경에의한가압류취소)

원문: precedent-kr `민사/대법원/대법원_2019-05-17_2018마1006.md` (sha256 `1ed5fbdeefe7e562…`).
문장 대장: `docs/prov288/ledger/2018마1006.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ProvisionalCancel.Cases.C2018Ma1006

namespace I1

/-!
## 쟁점 2018마1006-1 — 보정용

법원의 결론: 취소를 구할 이익이 있다
[s16] 원문: "이 사건 가압류결정의 취소를 구할 이익이 있다고 봄이 타당하다"

이 판결이 스스로 세운 법리로 증명함: erased_by_sale
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "담보권실행을 위한 경매절차(이하 ‘이 사건 경매절차’라 한다)가 진행되어 2017. 8. 7. 이 사건 부동산이 매각되었고, 이에 따라 같은 날 이 사건 가압류등기가 말소되었다" -/
  f1 : w.stage = some .erasedBySale

theorem holding (w : World) (hf : Findings w) : ¬ NoInterest w := by
  simp [NoInterest, hf.f1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    stage := some .erasedBySale }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ProvisionalCancel.Cases.C2018Ma1006
