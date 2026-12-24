import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 2007-11-29 선고 2005두17294 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2007-11-29_2005두17294.md` (sha256 `98293132a8e46b1b…`).
문장 대장: `docs/vat6/ledger/2005두17294.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C2005Du17294

namespace I1

/-!
## 쟁점 2005두17294-1 — 보정용

법원의 결론: 과세되는 재화의 공급이다
[s26] 원문: "포괄적으로 양도받았다고 보기는 어렵다"

**미증명** (rule_gap): 다툼은 사업의 양도인지다. 건물이 면세 의료업에도 쓰였고 평가·종업원 등 사정을 들어 '포괄 양도로 보기 어렵다'고 했다. 승계하지 않은 권리·의무에서 NotBusinessTransfer를 끌어내는 규칙이 없다(겸용 사업장에 대한 일반 법리도 판결에 없다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "자신 소유의 이 사건 건물을 타에 임대하여 과세사업인 부동산 임대업을 영위" -/
  f1 : w.business = some .rental
  /-- [s15] 원문: "이 사건 건물을 타에 임대하여" -/
  f2 : w.usedInBusiness = some true
  /-- [s14] 원문: "이 사건 토지 및 건물" -/
  f3 : w.object = some .building
  /-- [s14] 원문: "매수하는 매매계약을 체결" -/
  f4 : w.cause = some .sale
  /-- [s20] 원문: "이 사건 토지 및 건물을 원고에게 양도" -/
  f5 : w.actor = some .supplier
  /-- [s23] 원문: "거래징수한 위 세액을 매출세액으로 신고한 후 납부하지 않았다" -/
  f6 : w.vatCollectedAndPaid = some false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Goods w ∧ Transferred w := by
  exact ⟨by simp [Goods, hf.f3], hf.f5, _, hf.f4, trivial⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    business := some .rental
    usedInBusiness := some true
    object := some .building
    cause := some .sale
    actor := some .supplier
    vatCollectedAndPaid := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Supply.Cases.C2005Du17294
