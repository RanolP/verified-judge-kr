import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 1999-04-13 선고 97누6100 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1999-04-13_97누6100.md` (sha256 `5fecfe81fea55100…`).
문장 대장: `docs/vat6/ledger/97누6100.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C97Nu6100

namespace I1

/-!
## 쟁점 97누6100-1 — hold-out(사후 검증)

법원의 결론: 과세되는 재화의 공급이다
[s8] 원문: "위 조합이 조합원 개개인에게 각 점포를 분양한 것은 부가가치세의 과세대상인 재화의 공급에 해당한다고 보아야"

**미증명** (rule_gap): 다툼은 조합원이 점포를 원시취득한 것인지 조합이 분양(인도)한 것인지다. 원인을 sale, 공급자를 조합으로 적으면 그 다툼의 판단이 전제가 되고, 공동신축 건물의 귀속을 사실에서 정하는 규칙이 없다. 2027-01 규칙 추가에서 증명했다가 검토에서 내렸다: 조합이 '자체의 독립한 계산하에' 지었다는 구절(s8)은 원심의 원시취득 판단을 뒤집은 대법원의 평가여서 전제로 받으면 순환이고, 공동사업 재화의 분할을 공급으로 보는 규칙의 근거도 이 사건 적용 문장뿐이다(2004두534는 예외를 인정했다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "대규모로 이 사건 상가건물을 신축" -/
  f1 : w.object = some .building
  /-- [s8] 원문: "부동산임대업을 종목으로 하는" -/
  f2 : w.business = some .rental
  /-- [s8] 원문: "조합의 사업용 자산인 이 사건 상가건물" -/
  f3 : w.usedInBusiness = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .building
    business := some .rental
    usedInBusiness := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Supply.Cases.C97Nu6100
