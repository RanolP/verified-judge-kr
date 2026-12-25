import VerifiedJudgeKr.NTS.Substance.Rules

/-!
# 대법원 2019-07-25 선고 2018두33449 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2019-07-25_2018두33449.md` (sha256 `62b42dbfa1f27c64…`).
문장 대장: `docs/nts14/ledger/2018두33449.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Substance.Cases.C2018Du33449

namespace I2

/-!
## 쟁점 2018두33449-2 — 검증용(사후 검증)

법원의 결론: 과세처분이 위법하다
[s40] 원문: "과세할 수도 없다"

**미증명** (rule_gap): 구 상증세법 §2④(부당한 감소)와 §42(거래 관행상 정당한 사유)의 적용이 모두 다툼이고 목표는 여러 판단의 묶음이 된다. 사업 목적·가격 결정·위험 감수 사실에서 각 판단을 끌어내는 일반 법리가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "2010. 12. 7." -/
  f1 : w.date = some 20101207
  /-- [s16] 원문: "원고는 2012. 1. 11." -/
  f2 : .holder ∈ w.titled

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    titled := [.holder],
    date := some 20101207 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.Substance.Cases.C2018Du33449
