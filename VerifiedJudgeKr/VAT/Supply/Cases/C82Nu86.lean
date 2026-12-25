import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 1983-06-28 선고 82누86 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1983-06-28_82누86.md` (sha256 `b7c6818d88632fd9…`).
문장 대장: `docs/vat6/ledger/82누86.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C82Nu86

namespace I1

/-!
## 쟁점 82누86-1 — hold-out(사후 검증)

법원의 결론: 과세되는 재화의 공급이다
[s19] 원문: "사업의 포괄적 승계라 할 수 없고 특정재화의 개별적 승계에 지나지 않는다"

**미증명** (rule_gap): 다툼은 사업의 양도인지다. 법원은 기계설비·비품만 양도하고 건물은 임대했으며 양도시기가 다르다는 이유로 개별 승계라고 했다. '건물을 빼면 사업양도가 아니다'를 끌어내는 NotBusinessTransfer 규칙이 없다(BusinessTransfer는 충분조건이라 그 부정은 결론이 아니다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "천일사 새마을공장 이라는 상호아래 전축 및 라디오 제조업을 경영" -/
  f1 : w.business = some .manufacture
  /-- [s12] 원문: "이 사건 기계설비와 비품은 1978.1.20" -/
  f2 : w.object = some .movable
  /-- [s12] 원문: "이 사건 기계설비와 비품은 1978.1.20 위 김광수에게 매도" -/
  f3 : w.cause = some .sale
  /-- [s12] 원문: "이 사건 기계설비와 비품은 1978.1.20 위 김광수에게 매도" -/
  f4 : w.actor = some .supplier
  /-- [s8] 원문: "그 곳에 기계설비와 비품을 갖추어" -/
  f5 : w.usedInBusiness = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Goods w ∧ Transferred w := by
  exact ⟨by simp [Goods, hf.f2], hf.f4, _, hf.f3, trivial⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    business := some .manufacture
    object := some .movable
    cause := some .sale
    actor := some .supplier
    usedInBusiness := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 82누86-2 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다
[s22] 원문: "이 점에서도 원심은 사실을 그릇 인정하였다"

**미증명** (court_undetermined): 기계설비·비품의 취득 시점에 관한 원심 사실인정이 근거가 없다며 파기환송했다. 폐업 잔존재화 해당 여부의 결론을 내지 않았다.
-/

end I2

end VJK.VAT.Supply.Cases.C82Nu86
