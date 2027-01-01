import VerifiedJudgeKr.NTS.PenaltyKind.Rules

/-!
# 대법원 2018-11-29 선고 2016두53180 (가산세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2018-11-29_2016두53180.md` (sha256 `0e9e7b04c5a005af…`).
문장 대장: `docs/nts47/ledger/2016두53180.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.PenaltyKind.Cases.C2016Du53180

namespace I1

/-!
## 쟁점 2016두53180-1 — 검증용(사후 검증)

법원의 결론: 위법
[s29] 원문: "그 기초를 상실하여 위법하다"

이 판결이 스스로 세운 법리로 증명함: noBaseNoPenalty
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s29] 원문: "관세법 제42조 제1항의 가산세를 산출하여 부과한 이 사건 처분" -/
  f1 : w.kind = some .customsShortfall
  /-- [s13] 원문: "원고에게 위 관세 본세를 전액 환급하였으나" -/
  f2 : w.baseRefunded = some true

theorem holding (w : World) (hf : Findings w) : ¬ Lawful w := by
  intro h
  have b := h.2.1
  simp only [BaseDue, hf.f1] at b
  exact b.2.1 hf.f2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .customsShortfall
    baseRefunded := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.PenaltyKind.Cases.C2016Du53180
