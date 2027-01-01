import VerifiedJudgeKr.NTS.Refund.Rules

/-!
# 대법원 2018-06-15 선고 2015두36003 (양도소득세및증권거래세경정거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2018-06-15_2015두36003.md` (sha256 `0be0c42478a2849d…`).
문장 대장: `docs/nts45/ledger/2015두36003.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Refund.Cases.C2015Du36003

namespace I1

/-!
## 쟁점 2015두36003-1 — 검증용(사후 검증)

법원의 결론: 경정청구의 적법 요건(쟁점이 된 요건)을 갖췄다
[s23] 원문: "원고는 이러한 사정을 들어 구 국세기본법 제45조의2 제1항 제1호에 따른 경정청구를 하여 당초의 신고를 바로잡을 수 있다"

이 판결이 스스로 세운 법리로 증명함: reduced_price
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "원고는 2009. 11. 30. 이 사건 주식양도계약에서 약정한 당초의 매매대금 12,892,860,750원을 기초로 양도소득세와 증권거래세를 신고·납부하였다" -/
  f1 : w.basisAmount = some 12892860750
  /-- [s21] 원문: "이 사건 주식의 매매대금은 당초의 12,892,860,750원에서 10,917,855,357원으로 감액되었다" -/
  f2 : w.reducedAmount = some 10917855357
  /-- [s22] 원문: "원고는 2011. 9. 23. 피고에게" -/
  f3 : w.claimDate = some 20110923
  /-- [s22] 원문: "이 사건 주식의 양도가액을 10,917,855,357원으로 감액하였다며 구 국세기본법 제45조의2 제1항에 따라 경정청구를 하였으나" -/
  f4 : w.subject = .tax
  /-- [s19] 원문: "양도소득세와 증권거래세를 신고·납부하였다" -/
  f5 : w.levy = .other

theorem holding (w : World) (hf : Findings w) : OverstatedPrice w := by
  exact ⟨hf.f4, hf.f5, _, _, hf.f1, hf.f2, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basisAmount := some 12892860750
    reducedAmount := some 10917855357
    claimDate := some 20110923 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Refund.Cases.C2015Du36003
