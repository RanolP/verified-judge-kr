import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 2013-10-24 선고 2011두3623 (부가가치세 부과처분 취소)

원문: precedent-kr `세무/대법원/대법원_2013-10-24_2011두3623.md` (sha256 `1be0527b2fd8012f…`).
문장 대장: `docs/vat6/ledger/2011두3623.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C2011Du3623

namespace I1

/-!
## 쟁점 2011두3623-1 — 보정용

법원의 결론: 재화의 공급이 아니다
[s13] 원문: "부가가치세법 제6조 제4항을 적용할 수 없다고 할 것이다"

**미증명** (rule_gap): 법원의 근거는 (가) 기부채납을 재화 공급으로 보더라도 폐업 전에 공급됐고 (나) 용역의 공급이라는 것이다. ¬ ClosureSupply는 (가)만으로, 기부채납 절차 완료일(2006. 3. 28.)을 계약 원인일(contractedOn)로 적으면 CausedBeforeClosure로 증명할 수 있고 양도 여부를 전제하지 않아도 된다. 그 날을 원인일로 볼지, 가정적 이유만 쓴 증명을 셀지는 사람이 정할 일이라 옮기지 않았다. (나)는 평가이고 규칙이 없다. 2027-01 규칙 추가에서 증명했다가 검토에서 내렸다: 건설교통부장관의 귀속 이행 요구를 채납의 의사표시로 본 것(s13)은 대법원의 평가이고, 새 규칙이 아니라 사람이 정하기로 남겨 둔 옮김이어서 되돌렸다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "이 사건 건물을 완공" -/
  f1 : w.object = some .building
  /-- [s11] 원문: "2006. 3. 31. 주주총회의 해산결의를 거쳐 위 결의일을 폐업일로 하는 폐업신고서를" -/
  f2 : w.closedOn = some 20060331

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .building
    closedOn := some 20060331 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2011두3623-2 — 보정용

법원의 결론: 재화의 공급이 아니다
[s21] 원문: "공급의제 대상이 될 수 없다는 원심의 판단이 정당한 이상"

**미증명** (rule_gap): 다툼은 건설 중인 자산·구축물에 재산적 가치가 있는지다. ClosureSupply는 재화 요건(Goods)을 보지만(2026-12-25), 그 판단(토지와 분리하면 가치 상실)을 propertyValue의 부정으로 받으면 곧 결론이고 object도 인정사실에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "원고가 대구서부화물역 건설사업을 중단하고 폐업하는 과정에서" -/
  f1 : w.business = some .otherTaxable

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    business := some .otherTaxable }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.VAT.Supply.Cases.C2011Du3623
