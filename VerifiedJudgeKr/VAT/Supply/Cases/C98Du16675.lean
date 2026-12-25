import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 1999-02-09 선고 98두16675 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1999-02-09_98두16675.md` (sha256 `f5d3ea04588f3617…`).
문장 대장: `docs/vat6/ledger/98두16675.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C98Du16675

namespace I1

/-!
## 쟁점 98두16675-1 — hold-out(사후 검증)

법원의 결론: 재화의 공급이 아니다
[s10] 원문: "원심의 위와 같은 조처는 앞서 본 법리에 비추어 정당하고"

**미증명** (rule_gap): 다툼은 공사비 청산 전 신축 중 건물의 지분 이전이 원고의 재화 공급인지다. 소유권이 수급인에게 있다는 법리(s9)를 지급 비율·특약 부재에서 끌어내는 규칙과 어휘가 없고, actor = other로 받으면 그 판단이 곧 결론이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "일반업무시설" -/
  f1 : w.object = some .building
  /-- [s10] 원문: "원고는 단기금융업 등을 영위하는 법인" -/
  f2 : w.business = some .otherTaxable

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .building
    business := some .otherTaxable }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Supply.Cases.C98Du16675
