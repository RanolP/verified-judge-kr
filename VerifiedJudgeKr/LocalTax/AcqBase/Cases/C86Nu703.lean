import VerifiedJudgeKr.LocalTax.AcqBase.Rules

/-!
# 대법원 1988-10-11 선고 86누703 (취득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1988-10-11_86누703.md` (sha256 `854841ba6d4deec4…`).
문장 대장: `docs/acq10/ledger/86누703.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.AcqBase.Cases.C86Nu703

namespace I1

/-!
## 쟁점 86누703-1 — hold-out(사후 검증)

법원의 결론: 처분(신고)이 삼은 과세표준이 적법하다
[s13] 원문: "연부취득의 법리를 오해한 잘못이 있다 하겠으므로 논지는 이유있다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [s11] 원문: "연부 매매계약을 체결한 사실" -/
  f3 : w.installment = some true
  /-- [s7] 원문: "피고는 원고가 위 부동산을 계약보증금액 상당만큼 연부 취득한 것으로 보아 취득세를 부과한 점" -/
  f4 : w.basis = some .installment
  /-- [s11] 원문: "성업공사로부터 주식회사 신탁은행 소유의 이 사건 부동산을 매매대금은 금 1,603,000,000원에 매수함에 있어" -/
  f5 : w.cause = some .sale

theorem holding (w : World) (hf : Findings w) : InstallmentOk w := by
  exact ⟨hf.f3, hf.f4⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    installment := some true
    basis := some .installment
    cause := some .sale }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.AcqBase.Cases.C86Nu703
