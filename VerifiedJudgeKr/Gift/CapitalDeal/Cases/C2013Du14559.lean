import VerifiedJudgeKr.Gift.CapitalDeal.Rules

/-!
# 대법원 2015-10-29 선고 2013두14559 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2015-10-29_2013두14559.md` (sha256 `ea11927d3aa73a0e…`).
문장 대장: `docs/gift38/ledger/2013두14559.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.CapitalDeal.Cases.C2013Du14559

namespace I1

/-!
## 쟁점 2013두14559-1 — 검증용(사후 검증)

법원의 결론: 그 과세(또는 다툼 있는 요건)는 적법하다
[s13] 원문: "이 사건 유상신주에 관한 상장차익 역시 앞에서 본 구 상증세법 제41조의3 제1항 및 제6항의 문언내용과 그 입법 취지 등에 비추어 증여세 과세대상에 해당함은 분명"

이 판결이 스스로 세운 법리로 증명함: new_share_included
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "이 사건 유상신주의 상장에 따른 이익 105,000,000원에 대하여도 원고에게 증여세 29,647,800원(가산세 8,647,800원 포함)을 부과하는 이 사건 처분을 한 사실" -/
  f1 : w.basis = some .listing
  /-- [s13] 원문: "위 주식에 기초하여 취득한 이 사건 유상신주" -/
  f2 : w.shareOrigin = some .newOnAcquired
  /-- [s12] 원문: "원고가 2004. 12. 8. 최대주주 등에 해당하는 소외 1로부터" -/
  f3 : w.acquireDate = some 20041208
  /-- [s12] 원문: "2008. 1. 25. 코스닥시장에 상장" -/
  f4 : w.listDate = some 20080125

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "원고는 소외 2 회사의 직원으로서 소외 1과 특수관계에 있는 자에 해당" -/
  a1 : w.related

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ListingNewShare w := by
  exact ⟨hf.f1, Or.inl hf.f2, Or.inl ha.a1, _, _, hf.f3, hf.f4, by decide, by decide, by decide, Or.inl (by decide)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .listing
    shareOrigin := some .newOnAcquired
    acquireDate := some 20041208
    listDate := some 20080125
    related := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.CapitalDeal.Cases.C2013Du14559
