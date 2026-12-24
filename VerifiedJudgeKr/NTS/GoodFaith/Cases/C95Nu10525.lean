import VerifiedJudgeKr.NTS.GoodFaith.Rules

/-!
# 대법원 1995-11-07 선고 95누10525 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1995-11-07_95누10525.md` (sha256 `d1b5daa984e74c29…`).
문장 대장: `docs/nts15/ledger/95누10525.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.GoodFaith.Cases.C95Nu10525

namespace I1

/-!
## 쟁점 95누10525-1 — hold-out(사후 검증)

법원의 결론: 원칙 위반이 아니다
[s11] 원문: "허용될 수 없는 것이라고 말할 수 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "원고가 그 판시와 같은 변칙적 회계처리와 세무신고를 하였다고" -/
  f1 : w.betrayalGrounds = [.laterContest]

theorem holding (w : World) (hf : Findings w) : ¬ TaxpayerBreach w := by
  exact no_taxpayer_of_laterContest w (by simp [hf.f1])

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    betrayalGrounds := [.laterContest] }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.GoodFaith.Cases.C95Nu10525
