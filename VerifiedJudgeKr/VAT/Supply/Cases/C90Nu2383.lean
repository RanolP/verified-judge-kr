import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 1990-10-12 선고 90누2383 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-10-12_90누2383.md` (sha256 `80a57016a73ffeea…`).
문장 대장: `docs/vat6/ledger/90누2383.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C90Nu2383

namespace I4

/-!
## 쟁점 90누2383-4 — hold-out(사후 검증)

법원의 결론: 재화의 공급이 아니다
[s20] 원문: "자기 사업을 위하여 직접 사용소비하는 경우에 해당한다고 할 수 없다"

이 판결이 스스로 세운 법리로 증명함: sale_kept_open_lease
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "분양목적으로 건축한 오륜빌라 4세대" -/
  f1 : w.object = some .building
  /-- [s20] 원문: "그 중 2세대를 임대기간 중 가옥을 매매하여도 이의가 없다는 조건을 붙여 분양될 때까지" -/
  f2 : w.use = some .exemptBusiness
  /-- [s20] 원문: "원고가 분양목적으로 건축한 오륜빌라 4세대" -/
  f3 : w.builtForSale = some true
  /-- [s20] 원문: "임대기간 중 가옥을 매매하여도 이의가 없다는 조건을 붙여" -/
  f4 : w.saleContinuedInLease = some true

theorem holding (w : World) (hf : Findings w) : ¬ SelfSupply w := by
  simp [SelfSupply, NoConversion, IsBuilding, hf.f1, hf.f2, hf.f3, hf.f4]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .building
    use := some .exemptBusiness
    builtForSale := some true
    saleContinuedInLease := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I4

end VJK.VAT.Supply.Cases.C90Nu2383
