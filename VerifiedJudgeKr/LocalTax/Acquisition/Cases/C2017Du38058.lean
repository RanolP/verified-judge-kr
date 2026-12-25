import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 2017-07-11 선고 2017두38058 (취득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2017-07-11_2017두38058.md` (sha256 `eb38dbac4d538542…`).
문장 대장: `docs/acq7/ledger/2017두38058.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C2017Du38058

namespace I1

/-!
## 쟁점 2017두38058-1 — 검증용(사후 검증)

법원의 결론: 다툼이 된 행위로 취득세 납세의무가 성립한다
[s25] 원문: "간주취득세의 납세의무자에 관한 법리를 오해하여 필요한 심리를 다하지 아니함으로써 판결에 영향을 미친 잘못이 있다"

**미증명** (other): 다툼은 명의신탁한 주식의 명의회복인지이다. ¬nameRecoveryOnly는 "실질주주였다고 보기 어렵다"는 판단 하나로 곧 결론이고, 이전 최고비율 사실도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "이 사건 주식을 추가로 취득하여" -/
  f1 : w.subject = .shares
  /-- [s13] 원문: "원고는 2012. 7. 23. 소외 2로부터 이 사건 주식을 이전받았다" -/
  f2 : w.sharesAcquired
  /-- [s11] 원문: "합계 78,000주를" -/
  f3 : w.ratioBefore = 7800

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .shares
    sharesAcquired := True
    ratioBefore := 7800 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Acquisition.Cases.C2017Du38058
