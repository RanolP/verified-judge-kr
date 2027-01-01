import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 2006-01-13 선고 2005두10453 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2006-01-13_2005두10453.md` (sha256 `74cafec273737f48…`).
문장 대장: `docs/vat6/ledger/2005두10453.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C2005Du10453

namespace I1

/-!
## 쟁점 2005두10453-1 — 보정용

법원의 결론: 과세되는 재화의 공급이다
[s10] 원문: "폐업시 잔존재화의 자기공급 의제에 따라 부가가치세 부과대상이 될 수 있을 뿐 재화의 양도로서 부가가치세 부과대상이 되지는 아니한다는 상고이유의 주장은 독자적 견해로서 받아들일 수 없다"

이 판결이 스스로 세운 법리로 증명함: cause_before_closure
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "이 사건 골프연습장시설을 이용하여 사업을 하다가" -/
  f1 : w.business = some .otherTaxable
  /-- [s8] 원문: "이 사건 골프연습장시설을 이용하여 사업" -/
  f2 : w.usedInBusiness = some true
  /-- [s8] 원문: "골프연습장시설" -/
  f3 : w.object = some .building
  /-- [s8] 원문: "위 시설을 이 사건 주택조합에 매매하는 계약을 체결" -/
  f4 : w.cause = some .sale
  /-- [s8] 원문: "위 시설을 넘겨준" -/
  f5 : w.actor = some .supplier
  /-- [s8] 원문: "2000. 2. 29. 위 시설을 이 사건 주택조합에 매매하는 계약을 체결" -/
  f6 : w.contractedOn = some 20000229
  /-- [s8] 원문: "2000. 3. 31. 폐업신고를 한" -/
  f7 : w.closedOn = some 20000331

theorem holding (w : World) (hf : Findings w) : Supplied w ∧ CausedBeforeClosure w := by
  refine ⟨⟨by simp [Goods, hf.f3], Or.inl ⟨⟨_, hf.f1⟩, hf.f2⟩, hf.f5, _, hf.f4, trivial⟩, ⟨_, _, hf.f6, hf.f7, by decide⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    business := some .otherTaxable
    usedInBusiness := some true
    object := some .building
    cause := some .sale
    actor := some .supplier
    contractedOn := some 20000229
    closedOn := some 20000331 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Supply.Cases.C2005Du10453
