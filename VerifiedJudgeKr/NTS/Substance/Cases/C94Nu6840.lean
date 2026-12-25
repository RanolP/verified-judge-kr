import VerifiedJudgeKr.NTS.Substance.Rules

/-!
# 대법원 1994-12-09 선고 94누6840 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1994-12-09_94누6840.md` (sha256 `10834c6452c58961…`).
문장 대장: `docs/nts14/ledger/94누6840.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Substance.Cases.C94Nu6840

namespace I1

/-!
## 쟁점 94누6840-1 — hold-out(사후 검증)

법원의 결론: 과세처분(또는 과세관청의 처리)이 적법하다
[s9] 원문: "원심의 사실 인정과 판단은 정당"

**미증명** (rule_gap): 교환이 양도라는 것은 조문에 있으나, 다툼은 사실상 소유관계에 등기를 맞춘 것이라 실질적 양도가 아니라는 예외다. 예외 주장은 증거가 없어 배척되었고, 예외를 뺀 규칙으로 증명하면 공허하다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "교환에 의하여 양도한 사실" -/
  f1 : w.exchanged

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    exchanged := True }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I3

/-!
## 쟁점 94누6840-3 — hold-out(사후 검증)

법원의 결론: 과세처분(또는 과세관청의 처리)이 적법하다
[s16] 원문: "법리를 오해한 위법이 있다고 할 수 없으므로"

**미증명** (rule_gap): "가치적 교환이 아닌 단순한 교환"이라는 판단 하나가 곧 상한을 적용하지 않는 결론이다. 다만 s15는 "시가감정·정산을 수반하지 않은 단순한 교환은 실지거래가액을 파악할 수 없다"는 일반 법리를 적고 있다. s16의 "단순한 교환임이 명백"을 구체 사실(감정·정산 없음)로 받아 이 법리로 증명할지는 사람이 정할 문제로 남긴다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "교환 양도한 것으로서" -/
  f1 : w.exchanged

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    exchanged := True }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.NTS.Substance.Cases.C94Nu6840
