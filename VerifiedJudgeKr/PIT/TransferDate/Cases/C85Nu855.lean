import VerifiedJudgeKr.PIT.TransferDate.Rules

/-!
# 대법원 1986-02-11 선고 85누855 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1986-02-11_85누855.md` (sha256 `4edb23904d373bbc…`).
문장 대장: `docs/pit98/ledger/85누855.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.TransferDate.Cases.C85Nu855

namespace I1

/-!
## 쟁점 85누855-1 — hold-out(사후 검증)

법원의 결론: 처분이 전제한 양도·취득시기가 법령상 시기와 어긋난다(시기 판단에서 처분이 위법하다)
[s9] 원문: "위 중도금지급시기를 기준하여 이 사건 조세채권이 소멸시효완성으로 소멸하였다고 한 원심판단은 정당하여"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [s8] 원문: "원고가 1977.4.22 이 사건 토지를 한국도시개발주식회사에 금 201,316,000원에 매도하고" -/
  f3 : w.acquisition = false
  /-- [s8] 원문: "원고가 1977.4.22 이 사건 토지를 한국도시개발주식회사에 금 201,316,000원에 매도하고" -/
  f4 : w.contract = some 19770422
  /-- [s8] 원문: "그 중도금 1억원을 같은해 5.10에 잔금은 1978.12.30 각 수령하고" -/
  f5 : w.firstPart = some 19770510
  /-- [s8] 원문: "잔금은 1978.12.30 각 수령하고" -/
  f6 : w.paid = some 19781230
  /-- [s8] 원문: "같은해 12.15자 매매를 원인으로 하여 소유권이전등기된 사실" -/
  f7 : w.regCause = some 19781215
  /-- [s8] 원문: "이 사건 토지를 한국도시개발주식회사에 금 201,316,000원에 매도하고" -/
  f8 : w.kind = .sale

theorem holding (w : World) (hf : Findings w) : At w .firstPart := by
  exact (Timing.oldFirstPart 19770510 (by simp [OldAct, Lacks, keyBefore, hf.f3]) hf.f5).toAt

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    contract := some 19770422
    firstPart := some 19770510
    paid := some 19781230
    regCause := some 19781215 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.TransferDate.Cases.C85Nu855
