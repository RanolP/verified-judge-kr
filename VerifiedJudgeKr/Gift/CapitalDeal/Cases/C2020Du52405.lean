import VerifiedJudgeKr.Gift.CapitalDeal.Rules

/-!
# 대법원 2023-07-13 선고 2020두52405 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2023-07-13_2020두52405.md` (sha256 `03c7505b1c50ff20…`).
문장 대장: `docs/gift38/ledger/2020두52405.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.CapitalDeal.Cases.C2020Du52405

namespace I1

/-!
## 쟁점 2020두52405-1 — 검증용(사후 검증)

법원의 결론: 그 과세(또는 다툼 있는 요건)는 적법하다
[s22] 원문: "원심의 이러한 판단은 정당하고, 거기에 상고이유 주장과 같이 합병상장이익 과세 요건 및 범위"

이 판결이 스스로 세운 법리로 증명함: new_share_included
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "구 상증세법 제41조의5 제1항 등에 따라 원고들에게 증여세" -/
  f1 : w.basis = some .listing
  /-- [s11] 원문: "소외인으로부터 증여받은 현금을 재원으로 배정받은 신주를 인수" -/
  f2 : w.shareOrigin = some .giftFunded
  /-- [s11] 원문: "2005. 11. 5. 주주배정 방식의 유상증자" -/
  f3 : w.acquireDate = some 20051105
  /-- [s13] 원문: "2009. 5. 13." -/
  f4 : w.listDate = some 20090513

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "원고들은 소외인의 자녀들로" -/
  a1 : w.related

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ListingNewShare w := by
  exact ⟨hf.f1, Or.inr hf.f2, ha.a1, _, _, hf.f3, hf.f4, by decide, by decide, by decide, Or.inl (by decide)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .listing
    shareOrigin := some .giftFunded
    acquireDate := some 20051105
    listDate := some 20090513
    related := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.CapitalDeal.Cases.C2020Du52405
