import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 2013-11-28 선고 2011두27551 (취득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2013-11-28_2011두27551.md` (sha256 `a7c586767725b248…`).
문장 대장: `docs/acq7/ledger/2011두27551.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C2011Du27551

namespace I1

/-!
## 쟁점 2011두27551-1 — 보정용

법원의 결론: 다툼이 된 행위로 취득세 납세의무가 성립한다
[s15] 원문: "이미 성립한 조세채권의 행사에 영향을 줄 수 없다고 판단한 것은 위 법리에 따른 것으로서 정당하고"

**미증명** (rule_gap): 1심 b10·b14에 2008. 9. 10. 대금 완납, 2009. 5. 27. 등기 없는 상태의 합의해제가 있다. 그러나 규칙은 해제 시점을 담지 않고 30일 기한을 timelyRescissionProven 안에 넣어 두어, ¬Undone의 전제를 세우려면 조문의 기한을 적용한 평가를 전제로 받아야 한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "이 사건 토지에 대한 매매대금의 지급을 완료하여" -/
  f1 : w.paidInFull

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    paidInFull := True }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Acquisition.Cases.C2011Du27551
