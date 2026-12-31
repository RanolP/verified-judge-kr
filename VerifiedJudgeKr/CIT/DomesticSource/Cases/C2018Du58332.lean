import VerifiedJudgeKr.CIT.DomesticSource.Rules

/-!
# 대법원 2022-05-12 선고 2018두58332 (소득금액변동통지취소)

원문: precedent-kr `세무/대법원/대법원_2022-05-12_2018두58332.md` (sha256 `115df33ea34e385e…`).
문장 대장: `docs/cit93/ledger/2018두58332.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.DomesticSource.Cases.C2018Du58332

namespace I1

/-!
## 쟁점 2018두58332-1 — 검증용(사후 검증)

법원의 결론: 과세(원천징수 포함)가 적법하다
[s17] 원문: "법리 등을 오해하여 판결에 영향을 미친 잘못이 없다"

**미증명** (rule_gap): 다툼은 지점에 과소자본세제가 적용되는지와 한·호주 조약 제11조 제6항의 원천 판정이다. 규칙에 둘 다 없어, 배수 초과 이자의 배당 간주만으로 원천을 증명하면 다툼 없이 성립한다. 지점 적용은 구 국조법 제14조 제1항과 2015두2710으로 규칙을 쓸 수 있으나, "지점이 차입금 이자로 지급했으면 고정사업장이 부담한 것"이라는 단계는 s21의 이 사건 적용 문장에만 있고 상고이유 제2점의 다툼 자체다(2027-01 검토).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "원고 본점에 대한 배당으로 소득처분하고" -/
  f1 : w.asserted = .dividend
  /-- [s11] 원문: "원고 본점의 출자지분의 6배를 초과한 부분에 대한 각 지급이자" -/
  f2 : w.excessShareholderDebtInterest = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asserted := .dividend
    excessShareholderDebtInterest := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.DomesticSource.Cases.C2018Du58332
