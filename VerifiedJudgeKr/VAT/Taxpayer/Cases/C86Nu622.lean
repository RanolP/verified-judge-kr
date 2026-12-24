import VerifiedJudgeKr.VAT.Taxpayer.Rules

/-!
# 대법원 1987-01-20 선고 86누622 (부가가치세환급거부처분취소)

원문: precedent-kr `세무/대법원/대법원_1987-01-20_86누622.md` (sha256 `97fef60fb04b6d21…`).
문장 대장: `docs/vat3/ledger/86누622.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Taxpayer.Cases.C86Nu622

namespace I1

/-!
## 쟁점 86누622-1 — hold-out(사후 검증)

법원의 결론: 납세의무자(사업자) 해당 여부에 관한 처분의 전제가 맞다
[s9] 원문: "원고는 이에 따른 부가가치세의 납세의무가 있다는 취지로서 정당하다"

**미증명** (other): 점포 분양이 자기 사업에 관련·부수하는 공급인지가 다툼이고 s9의 그 판단이 곧 결론이라 순환이다. 원고의 목적사업(상설시장 운영·관리)에서 분양의 부수성을 끌어내는 규칙은 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "상인들에게 분양할 점포를 추첨에 의하여 배정함과 아울러 그 분양대금을 확정함으로써 도상분양계약을 체결하고" -/
  f1 : w.supplier = some .subject
  /-- [s9] 원문: "이 사건 시장건물의 분양" -/
  f2 : w.realEstate = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "원고가 영위하는 사업" -/
  a1 : w.runsBusiness = true
  /-- [s9] 원문: "사업의 범위내에서 이와 관련 또는 부수하여 이루어진 재화의 공급행위" -/
  a2 : w.incidental

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    supplier := some .subject
    realEstate := true
    runsBusiness := true
    incidental := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Taxpayer.Cases.C86Nu622
