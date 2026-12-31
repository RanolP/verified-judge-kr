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

이 판결이 스스로 세운 법리로 증명함: partition_among_partners
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "대규모로 이 사건 상가건물을 신축" -/
  f1 : w.object = some .building
  /-- [s8] 원문: "부동산임대업을 종목으로 하는" -/
  f2 : w.business = some .rental
  /-- [s8] 원문: "조합의 사업용 자산인 이 사건 상가건물" -/
  f3 : w.usedInBusiness = some true
  /-- [s6] 원문: "조합원들의 각 해당 점포에 관하여 공유물 분할을 원인으로 한 소유권이전등기를 경료한" -/
  f4 : w.cause = some .partitionToPartners
  /-- [s8] 원문: "조합원들에게 공유물 분할의 형식을 빌어 각 점포를 분양하고" -/
  f5 : w.actor = some .supplier
  /-- [s8] 원문: "조합 자체의 독립한 계산하에 지하 2층 지상 5층 연면적 2,494.77㎡의 대규모로 이 사건 상가건물을 신축하는 한편" -/
  f6 : w.jointBusinessAsset = some true

theorem holding (w : World) (hf : Findings w) : Supplied w := by
  exact ⟨by simp [Goods, hf.f1], Or.inl ⟨⟨_, hf.f2⟩, hf.f3⟩, hf.f5, _, hf.f4, Or.inl hf.f6⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .building
    business := some .rental
    usedInBusiness := some true
    cause := some .partitionToPartners
    actor := some .supplier
    jointBusinessAsset := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Supply.Cases.C97Nu6100
