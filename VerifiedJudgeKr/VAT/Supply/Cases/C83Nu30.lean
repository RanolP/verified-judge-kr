import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 1984-01-24 선고 83누30 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1984-01-24_83누30.md` (sha256 `ff90c5c4e034ae97…`).
문장 대장: `docs/vat6/ledger/83누30.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C83Nu30

namespace I1

/-!
## 쟁점 83누30-1 — hold-out(사후 검증)

법원의 결론: 재화의 공급이 아니다
[s18] 원문: "자가 공급에 해당한다고는 볼 수 없다"

**미증명** (rule_gap): 다툼은 분양 때까지의 임대가 면세사업 전용(자가공급)인지다. 일시·잠정 임대를 빼는 규칙(NoConversion의 leasedPendingSale)은 2026-12-25에 넣었다. leasedPendingSale은 평가이고 그 판단이 곧 결론이라 전제로 옮기지 않았다. 옮길지는 사람이 정할 일이다. 2027-01 규칙 추가에서 증명했다가 검토에서 내렸다: 임대 중에도 분양을 계속하면 일시적·잠정적 임대라는 규칙은 이 판결(s18)과 90누2383(s20)의 사건 적용 문장에서 만든 것이고, 일반 법리로 말한 판결을 찾지 못했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "이 사건 아파트 60세대분을 건축하여" -/
  f1 : w.object = some .building
  /-- [s10] 원문: "주택건설 및 부동산매매를 업으로 하여 설립된 회사" -/
  f2 : w.business = some .realEstateDealing

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .building
    business := some .realEstateDealing }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Supply.Cases.C83Nu30
