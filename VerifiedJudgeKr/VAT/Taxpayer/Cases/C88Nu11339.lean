import VerifiedJudgeKr.VAT.Taxpayer.Rules

/-!
# 대법원 1989-07-25 선고 88누11339 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1989-07-25_88누11339.md` (sha256 `256be93046eb7449…`).
문장 대장: `docs/vat3/ledger/88누11339.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Taxpayer.Cases.C88Nu11339

namespace I1

/-!
## 쟁점 88누11339-1 — hold-out(사후 검증)

법원의 결론: 납세의무자(사업자) 해당 여부에 관한 처분의 전제가 맞다
[s14] 원문: "위 기계장치의 매도는 원고가 영위하는 사업의 범위내에서 이와 관련 또는 부수하여 이루어진 재화의 공급에 해당한다"

**미증명** (other): 다툼(원심: 일회성·우연성)은 기계장치 매도가 사업에 관련·부수하는지이고 s14의 그 판단이 곧 결론이라 순환이다. 건축 목적으로 함께 산 것 중 불필요한 부분을 팔면 부수 공급이라는 일반 법리는 판결에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "택지조성을 위하여 불필요한 기계장치 부분을 분리하여 매도" -/
  f1 : w.supplier = some .subject
  /-- [s14] 원문: "부동산임대 및 주택건축판매를 사업목적으로 하는 원고" -/
  f2 : w.runsBusiness = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s14] 원문: "원고가 영위하는 사업의 범위내에서 이와 관련 또는 부수하여 이루어진 재화의 공급" -/
  a1 : w.incidental

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    supplier := some .subject
    runsBusiness := true
    incidental := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Taxpayer.Cases.C88Nu11339
