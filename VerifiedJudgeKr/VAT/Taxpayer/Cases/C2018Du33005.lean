import VerifiedJudgeKr.VAT.Taxpayer.Rules

/-!
# 대법원 2023-05-18 선고 2018두33005 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2023-05-18_2018두33005.md` (sha256 `606d76afc1f58080…`).
문장 대장: `docs/vat3/ledger/2018두33005.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Taxpayer.Cases.C2018Du33005

namespace I3

/-!
## 쟁점 2018두33005-3 — 검증용(사후 검증)

법원의 결론: 그 전제가 틀려 처분(의 그 부분)이 위법하다
[s46] 원문: "원고가 이 사건 상업시설을 공급하였음을 전제로 이 사건 금원에 대해 부가가치세를 부과한 부분은 위법하다"

이 판결이 스스로 세운 법리로 증명함: trust_supplier
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s43] 원문: "한국토지신탁은 민주산업개발 주식회사(이하 ‘민주산업개발’이라 한다)에 이 사건 상업시설을 일괄매각하였고" -/
  f1 : w.supplier = some .trustee
  /-- [s44] 원문: "원고에게 2009년 제1기 부가가치세를 경정·고지하였다" -/
  f2 : w.supplyYear = some 2009
  /-- [s41] 원문: "원고를 위탁자 겸 수익자, 한국토지신탁을 수탁자로 하여" -/
  f3 : w.xIsSettlor = true

theorem holding (w : World) (hf : Findings w) : ¬ Liable w := by
  refine not_liable_of_not_supplies (fun h => ?_) (by simp [hf.f1])
  cases h <;> simp_all [hf.f1, hf.f2] <;> omega

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    supplier := some .trustee
    supplyYear := some 2009
    xIsSettlor := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.VAT.Taxpayer.Cases.C2018Du33005
