import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 1991-07-12 선고 90누6873 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1991-07-12_90누6873.md` (sha256 `e6e2ae8736b84eed…`).
문장 대장: `docs/vat6/ledger/90누6873.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C90Nu6873

namespace I1

/-!
## 쟁점 90누6873-1 — hold-out(사후 검증)

법원의 결론: 과세되는 재화의 공급이다
[s18] 원문: "부가가치세의 과세대상이 되는 재화의 공급에 해당하지 않는다고는 할 수 없음에도"

이 판결이 스스로 세운 법리로 증명함: collection_not_required
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "공장건물을 경매당하였으나" -/
  f1 : w.object = some .building
  /-- [s8] 원문: "자동차용 전자제품의 제조업체로서" -/
  f2 : w.business = some .manufacture
  /-- [s8] 원문: "그 판시의 공장건물" -/
  f3 : w.usedInBusiness = some true
  /-- [s8] 원문: "공장건물을 경매당하였으나" -/
  f4 : w.cause = some .auction
  /-- [s8] 원문: "경매부동산의 소유자인 원고 회사" -/
  f5 : w.actor = some .supplier
  /-- [s8] 원문: "공장건물을 경매당하였으나" -/
  f6 : w.date ≤ 19910712

theorem holding (w : World) (hf : Findings w) : Supplied w := by
  exact ⟨by simp [Goods, hf.f1], Or.inl ⟨⟨_, hf.f2⟩, hf.f3⟩, hf.f5, _, hf.f4, Or.inl (Nat.lt_of_le_of_lt hf.f6 (by decide))⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .building
    business := some .manufacture
    usedInBusiness := some true
    cause := some .auction
    actor := some .supplier
    date := 19890101 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Supply.Cases.C90Nu6873
