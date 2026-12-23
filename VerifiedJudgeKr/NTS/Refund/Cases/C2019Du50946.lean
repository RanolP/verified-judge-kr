import VerifiedJudgeKr.NTS.Refund.Rules

/-!
# 대법원 2022-02-10 선고 2019두50946 (경정거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2022-02-10_2019두50946.md` (sha256 `ecf6316c5e971979…`).
문장 대장: `docs/nts45/ledger/2019두50946.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Refund.Cases.C2019Du50946

namespace I1

/-!
## 쟁점 2019두50946-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s19] 원문: "원고 코포레이션이 이 사건 사용료소득의 실질귀속자인지 여부에 관하여 필요한 심리를 다하지 않아 판결에 영향을 미친 잘못이 있다"

**미증명** (court_undetermined): 법원은 '소득의 실질귀속자는 제45조의2 제1항, 제4항 제3호에 따라 경정을 청구할 수 있다'는 법리(s16)만 밝히고, 원고 코포레이션이 실질귀속자인지는 심리 미진으로 파기환송했다(s19). 그래서 원고 코포레이션이 청구권자(원천징수대상자)인지에 관한 결론이 없다. 옛 값(allowed)과 다르다: 판결문은 청구권이 있다고 확정하지 않았다. 규칙에도 '실질귀속자가 원천징수대상자다'라는 법리가 없고(claimant = .withholdee를 옮길 인정사실 구절이 없다), 지급명세서의 기한 내 제출, 사용료가 열거된 소득인지(whListed)에 관한 구절도 없다. 원천징수대상 소득의 지급일은 '2012 사업연도부터 2015 사업연도까지'로만 적혀 있어 whPayDate·taxYear를 옮기지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "피고에게 그에 따른 원천징수분 법인세를 납부하였다" -/
  f1 : w.whPaid = true
  /-- [s12] 원문: "2016. 6. 29. 피고에게 그에 관한 원천징수분 법인세의 환급을 구하는 경정청구를 하였다" -/
  f2 : w.claimDate = some 20160629
  /-- [s9] 원문: "미합중국(이하 ‘미국’이라 한다) 법률에 따라 설립된 미국법인" -/
  f3 : w.whForeign = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    whPaid := true
    claimDate := some 20160629
    whForeign := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Refund.Cases.C2019Du50946
