import VerifiedJudgeKr.LocalTax.AcqBase.Rules

/-!
# 대법원 2011-06-10 선고 2009두23570 (취득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2011-06-10_2009두23570.md` (sha256 `68fcc4180de15627…`).
문장 대장: `docs/acq10/ledger/2009두23570.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.AcqBase.Cases.C2009Du23570

namespace I1

/-!
## 쟁점 2009두23570-1 — 보정용

법원의 결론: 처분(신고)이 삼은 과세표준이 적법하다
[s12] 원문: "원심의 이와 같은 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: unverified_report
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 지방세법(2008. 12. 31. 법률 제9302호로 개정되기 전의 것) 제111조 제1항" -/
  f1 : w.lawBefore = some 9302
  /-- [s11] 원문: "대금 400,000,000원에 매수한 사실" -/
  f2 : w.cause = some .sale
  /-- [s11] 원문: "이 사건 상가의 시가표준액 2,318,177,720원을 과세표준으로 하여 취득세 및 등록세 등을 신고(이하 ‘이 사건 처분’이라 한다)한 사실" -/
  f3 : w.basis = some .standard ∧ w.basisAmount = some 2318177720 ∧ w.standardAmt = some 2318177720
  /-- [s11] 원문: "원고가 피고에게 이 사건 상가 매매에 관한 부동산거래신고를 하여 신고필증을 교부받았다는 등의 사정" -/
  f4 : w.reportFiled = some true
  /-- [s11] 원문: "그 신고내용의 적정성에 관한 검증이 이루어졌다고 볼 수 없고 달리 위와 같은 검증이 이루어졌다고 볼 자료도 없어" -/
  f5 : w.reportVerified = some false

theorem holding (w : World) (hf : Findings w) : DefaultKeptOn w .report := by
  refine ⟨?_, Or.inr hf.f3.1, report_unmet_of_unverified w hf.f5⟩
  simp [OldRegime, lawOff, hf.f1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 9302
    cause := some .sale
    basis := some .standard
    basisAmount := some 2318177720
    standardAmt := some 2318177720
    reportFiled := some true
    reportVerified := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.AcqBase.Cases.C2009Du23570
