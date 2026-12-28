import VerifiedJudgeKr.Labor.EmploymentInsurance.Rules

/-!
# 서울행정법원 2011-09-22 선고 2011구합14289 (비용 지급 제한 처분등 취소)

원문: precedent-kr `일반행정/하급심/서울행정법원_2011-09-22_2011구합14289.md` (sha256 `bd146bd3a6ec8105…`).
문장 대장: `docs/empins70/ledger/2011구합14289.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.EmploymentInsurance.Cases.C2011GuHap14289

namespace I1

/-!
## 쟁점 2011구합14289-1 — 검증용(사후 검증)

법원의 결론: 처분이 위법하다(반환청구가 이유 없다)
[s113] 원문: "무효인 이 사건 시행령 조항에 근거한 이 사건 처분은 위법하다."

**미증명** (rule_gap): 법원은 처분의 근거인 구 고용보험법 시행령 제56조 제2항이 모법의 위임 취지와 과잉금지원칙에 어긋나 무효라고 보아 처분을 취소했다(s83, s101, s113). 규칙에는 근거 시행령의 무효를 이유로 처분사유를 없애는 법리가 없다. 규칙은 오히려 그 조항이 유효하다고 전제한다: BanRefundOk는 2008. 12. 31. 전에 부정하게 받았으면 부정과 무관한 지원금도 반환 대상으로 본다. 지급청구권이 지급제한기간에 생겼다는 사실(accruedInBan)과 원래 부정행위의 사실이 있으면 규칙은 법원과 반대인 Ground를 낸다. 판결문은 그 기간에 "지급된" 지원금이라고만 해 지금은 어느 결론도 나오지 않으므로 rule_conflict가 아니라 rule_gap으로 적었다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "직업능력개발 훈련비용(이하 ‘훈련비용’이라 한다)의 지원을 신청하여" -/
  f1 : w.program = .training
  /-- [s17] 원문: "위 지급제한기간에 지급된 지원금 280,553,210원의 반환명령" -/
  f2 : w.measure = .refundInBan
  /-- [s10] 원문: "2008. 2. 12. 피고에게 이 사건 훈련과정을 포함한 직업능력개발 훈련비용(이하 ‘훈련비용’이라 한다)의 지원을 신청하여 2008. 2. 22. 피고로부터" -/
  f3 : w.recipient = some .self
  /-- [s10] 원문: "2008. 2. 22. 피고로부터 이 사건 훈련과정에 대한 훈련비용 3,575,220원을 포함하여" -/
  f4 : w.receivedFrom = some 20080222
  /-- [s10] 원문: "2008. 2. 22. 피고로부터 이 사건 훈련과정에 대한 훈련비용 3,575,220원을 포함하여" -/
  f5 : w.receivedTo = some 20080222
  /-- [s17] 원문: "지원금 280,553,210원의 반환명령" -/
  f6 : w.ordered = some 280553210
  /-- [s17] 원문: "지급제한(2008. 2. 22.부터 2009. 2. 21.까지)" -/
  f7 : w.banMonths = some 12
  /-- [s15] 원문: "피고는 2011. 2. 21. 원고에 대하여" -/
  f8 : w.disposedOn = some 20110221

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    program := .training
    measure := .refundInBan
    recipient := some .self
    receivedFrom := some 20080222
    receivedTo := some 20080222
    ordered := some 280553210
    banMonths := some 12
    disposedOn := some 20110221 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.EmploymentInsurance.Cases.C2011GuHap14289
