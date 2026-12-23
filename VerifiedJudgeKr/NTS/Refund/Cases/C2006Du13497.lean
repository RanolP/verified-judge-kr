import VerifiedJudgeKr.NTS.Refund.Rules

/-!
# 대법원 2008-12-24 선고 2006두13497 (부가가치세경정청구거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2008-12-24_2006두13497.md` (sha256 `9f300821edfb3e22…`).
문장 대장: `docs/nts45/ledger/2006두13497.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Refund.Cases.C2006Du13497

namespace I1

/-!
## 쟁점 2006두13497-1 — 보정용

법원의 결론: 경정청구의 적법 요건(쟁점이 된 요건)을 갖췄다
[s16] 원문: "정당한 본세액에 가산세액을 합산한 세액이 원고가 당초 신고ㆍ납부한 본세액을 초과한다는 사정만으로 원고의 이 사건 경정청구를 거부할 수 없다고 판단한 것은 위 법리에 따른 것으로 정당하고"

**미증명** (rule_gap): 쟁점은 정당한 본세액에 가산세액을 합산한 세액이 신고·납부한 본세액을 넘는다는 사유로 경정청구를 거부할 수 있는지(본세와 가산세의 관계, 세액의 당부)다. 규칙은 경정청구의 적법 요건(청구권자·대상·기간·후발적 사유)만 담고 있어 이 법리에 대응하는 명제가 없다. 판결문에는 법정신고기한, 청구일, 기한 내 신고 여부를 말하는 구절도 없다('신고ㆍ납부'만 있다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "원고가 당초 신고ㆍ납부한 본세액을 초과한다는 사정만으로 원고의 이 사건 경정청구를 거부할 수 없다" -/
  f1 : w.claimant = .taxpayer

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimant := .taxpayer }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Refund.Cases.C2006Du13497
