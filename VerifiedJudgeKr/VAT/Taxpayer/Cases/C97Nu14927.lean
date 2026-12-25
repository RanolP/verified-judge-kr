import VerifiedJudgeKr.VAT.Taxpayer.Rules

/-!
# 대법원 1999-07-09 선고 97누14927 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1999-07-09_97누14927.md` (sha256 `5c64345c10342294…`).
문장 대장: `docs/vat3/ledger/97누14927.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Taxpayer.Cases.C97Nu14927

namespace I1

/-!
## 쟁점 97누14927-1 — hold-out(사후 검증)

법원의 결론: 납세의무자(사업자) 해당 여부에 관한 처분의 전제가 맞다
[s11] 원문: "사업상 독립하여 용역을 공급하는 자에 해당한다 할 것이고"

**미증명** (rule_gap): 법원은 "자기계산 및 자기책임하에 공급"했으므로 사업상 독립이라고 했는데(s11), 자기 계산에서 사업성을 인정하는 일반 법리가 없고 사업형태·계속적 의사 구절도 없다. 식당·시설 운영(s9)을 "그 공급 자체를 업으로 함"으로 볼지는 비영리 회원제라는 다툼 자체여서 사실로 옮기지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "이를 회원 및 회원이 동반한 비회원들에게 사용하게 하는 용역을 공급한 것이고" -/
  f1 : w.supplier = some .subject

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    supplier := some .subject }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Taxpayer.Cases.C97Nu14927
