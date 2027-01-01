import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 1996-04-26 선고 94누15752 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1996-04-26_94누15752.md` (sha256 `dd3732bed3f95884…`).
문장 대장: `docs/vat6/ledger/94누15752.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C94Nu15752

namespace I1

/-!
## 쟁점 94누15752-1 — hold-out(사후 검증)

법원의 결론: 과세되는 재화의 공급이다
[s12] 원문: "원심의 위와 같은 사실인정과 판단은 정당한 것으로 수긍이 가고"

이 판결이 스스로 세운 법리로 증명함: donor_owned_without_permit
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "양회저장시설을 지어" -/
  f1 : w.object = some .building
  /-- [s10] 원문: "1989. 8. 31. 시설물 일체를 국가에 기부한다는 의사를 표시" -/
  f2 : w.date = 19890831
  /-- [s10] 원문: "원고를 비롯한 각 시멘트회사들이 설치한 양회저장시설" -/
  f3 : w.business = some .manufacture
  /-- [s11] 원문: "기부당시까지 약 3년간에 걸쳐 사업용 고정자산으로 사용하여 왔을" -/
  f4 : w.usedInBusiness = some true
  /-- [s10] 원문: "1989. 8. 31. 시설물 일체를 국가에 기부한다는 의사를 표시하고 철도건설청장이 이를 채납한" -/
  f5 : w.cause = some .donation
  /-- [s10] 원문: "원고는 결국 1989. 8. 31. 시설물 일체를 국가에 기부한다는 의사를 표시하고" -/
  f6 : w.actor = some .supplier
  /-- [s11] 원문: "원고가 도시계획사업시행 등의 허가를 받음이 없이" -/
  f7 : w.publicProject = some .noPermit
  /-- [s11] 원문: "자기의 비용과 책임으로 위 시설물을 완공한" -/
  f8 : w.ownBuildCost = some true
  /-- [s11] 원문: "기부채납 전의 소유권 귀속에 관한 특별한 약정이 없는 상태에서" -/
  f9 : w.vestingClause = some false

theorem holding (w : World) (hf : Findings w) : Supplied w := by
  exact ⟨by simp [Goods, hf.f1], Or.inl ⟨⟨_, hf.f3⟩, hf.f4⟩, hf.f6, _, hf.f5, Or.inl ⟨⟨hf.f7, hf.f8, hf.f9⟩, by rw [hf.f2]; decide⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .building
    date := 19890831
    business := some .manufacture
    usedInBusiness := some true
    cause := some .donation
    actor := some .supplier
    publicProject := some .noPermit
    ownBuildCost := some true
    vestingClause := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Supply.Cases.C94Nu15752
