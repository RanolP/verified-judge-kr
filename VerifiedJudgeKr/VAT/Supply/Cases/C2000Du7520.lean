import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 2001-10-26 선고 2000두7520 (환급거부처분등취소)

원문: precedent-kr `세무/대법원/대법원_2001-10-26_2000두7520.md` (sha256 `3dcc65f9d400d570…`).
문장 대장: `docs/vat6/ledger/2000두7520.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C2000Du7520

namespace I3

/-!
## 쟁점 2000두7520-3 — 보정용

법원의 결론: 과세되는 재화의 공급이다
[s77] 원문: "이 사건 자산매매는 사업의 양도에 해당하지 아니하므로"

**미증명** (rule_gap): 다툼은 사업의 양도인지다. 법원은 종업원 승계 방식, 조직 재구성, 채권·부채·거래선·상호 미인수, 생산전략 변경을 종합해 동일성을 유지한 포괄 승계가 아니라고 했다. 그 사정 가운데 어느 것이 결정적인지 정하는 조문·법리가 없어 NotBusinessTransfer를 사실에서 끌어낼 수 없고, 그 판단 자체를 전제로 받으면 순환이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "강판·봉강 및 강관을 생산·판매하는 특수강산업을 영위하여 왔다" -/
  f1 : w.business = some .manufacture
  /-- [s21] 원문: "봉강 및 강관 사업부문의 토지·건물·구축물·기계장치" -/
  f2 : w.object = some .building
  /-- [s21] 원문: "봉강 및 강관 사업부문의 토지·건물·구축물·기계장치" -/
  f3 : w.usedInBusiness = some true
  /-- [s19] 원문: "이 사건 공장을 대금 7,194억 원" -/
  f4 : w.cause = some .sale
  /-- [s38] 원문: "같은 달 7일까지 원고 앞으로 양도자산에 대한 등기·등록 등 이전절차를 마쳤으며" -/
  f5 : w.actor = some .supplier

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Goods w ∧ Transferred w := by
  exact ⟨Or.inl hf.f2, hf.f5, _, hf.f4, trivial⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    date := 19970307
    business := some .manufacture
    object := some .building
    usedInBusiness := some true
    cause := some .sale
    actor := some .supplier }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.VAT.Supply.Cases.C2000Du7520
