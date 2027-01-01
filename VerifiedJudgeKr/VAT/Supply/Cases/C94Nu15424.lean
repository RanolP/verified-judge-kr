import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 1996-08-23 선고 94누15424 (부가가치세부과처분무효확인)

원문: precedent-kr `세무/대법원/대법원_1996-08-23_94누15424.md` (sha256 `0369f4357da10e82…`).
문장 대장: `docs/vat6/ledger/94누15424.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C94Nu15424

namespace I1

/-!
## 쟁점 94누15424-1 — hold-out(사후 검증)

법원의 결론: 과세되는 재화의 공급이다
[s9] 원문: "부가가치세법상의 과세대상이 된다 할 것이다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "부동산임대업의 사업자등록까지 마친 후 임대업을 영위하다가" -/
  f1 : w.business = some .rental
  /-- [s7] 원문: "임대업을 영위하다가" -/
  f2 : w.usedInBusiness = some true
  /-- [s7] 원문: "그 지상의 건물 1동" -/
  f3 : w.object = some .building
  /-- [s7] 원문: "이 사건 부동산이 소외 주식회사 신화에 경락되고" -/
  f4 : w.cause = some .auction
  /-- [s7] 원문: "원고들의 부채가 누적되어 채권자의 신청에 따라 이 사건 부동산에 대한 임의경매절차가 진행된 결과" -/
  f5 : w.actor = some .supplier
  /-- [s7] 원문: "1992. 12. 24. 이 사건 부동산이 소외 주식회사 신화에 경락되고" -/
  f6 : w.date = 19921224

theorem holding (w : World) (hf : Findings w) : Supplied w := by
  exact ⟨by simp [Goods, hf.f3], Or.inl ⟨⟨_, hf.f1⟩, hf.f2⟩, hf.f5, _, hf.f4, Or.inl (by rw [hf.f6]; decide)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    business := some .rental
    usedInBusiness := some true
    object := some .building
    cause := some .auction
    actor := some .supplier
    date := 19921224 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Supply.Cases.C94Nu15424
