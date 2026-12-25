import VerifiedJudgeKr.VAT.Exempt.Rules

/-!
# 대법원 1983-08-23 선고 82누310 (행정처분(부가가치세부과처분)취소)

원문: precedent-kr `세무/대법원/대법원_1983-08-23_82누310.md` (sha256 `bf5d2cec21c18cd3…`).
문장 대장: `docs/vat26/ledger/82누310.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Exempt.Cases.C82Nu310

namespace I1

/-!
## 쟁점 82누310-1 — hold-out(사후 검증)

법원의 결론: 면세 대상이 아니다
[s12] 원문: "원심의 위와 같은 조처를 기록과 대조하여 살펴보면 정당하고"

**미증명** (rule_gap): 삶고 거른 것이 '원생산물의 본래의 성질이 변하지 아니하는 정도의 1차 가공'이 아니라는 판단이 곧 다툼이자 결론이다. 시행령이 든 1차 가공에 없다는 것만으로는 '기타' 1차 가공에서 빠지지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "팥과 양대를 세척, 분쇄하여 삶은 후 여과기로 걸르고 다시 압력을 가하여만든" -/
  f1 : w.processing = some .other
  /-- [s12] 원문: "원고의 이 사건 앙금의 원료" -/
  f2 : w.activity = .goodsSale

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    processing := some .other
    activity := .goodsSale }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Exempt.Cases.C82Nu310
