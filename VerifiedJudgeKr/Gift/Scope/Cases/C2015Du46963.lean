import VerifiedJudgeKr.Gift.Scope.Rules

/-!
# 대법원 2017-02-15 선고 2015두46963 (증여세부과처분취소(교차증여를 직접증여로 재구성하여 한 증여세부과처분의 취소를 구하는 사건))

원문: precedent-kr `세무/대법원/대법원_2017-02-15_2015두46963.md` (sha256 `ead78098206fce56…`).
문장 대장: `docs/gift2/ledger/2015두46963.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.ScopeLedger.Cases.C2015Du46963

namespace I1

/-!
## 쟁점 2015두46963-1 — 검증용(사후 검증)

법원의 결론: 과세할 수 있다(처분을 받아들인다)
[s31] 원문: "직접 증여로 보고 증여세를 과세한 이 사건 처분이 적법하다고 판단한 결론은 정당하다"

이 판결이 스스로 세운 법리로 증명함: recon_requirement
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s25] 원문: "구 상증세법 제2조 제4항을 적용하여" -/
  f1 : w.grounds = [.reconstructed]
  /-- [s20] 원문: "위 약정에 따라 소외 2와 소외 3, 소외 1은 각 16,000주의 단암산업 주식을 상호 교차증여하였다" -/
  f2 : w.multiStep

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s29] 원문: "증여세 부담을 줄이려는 목적 아래 그 자체로는 합당한 이유를 찾을 수 없는 이 사건 교차증여" -/
  a1 : w.onlyTaxPurpose
  /-- [s28] 원문: "직계후손에게 단암산업 주식을 직접 증여하는 것과 동일한 효과를 얻으면서도" -/
  a2 : w.sameAsDirectGift

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Charged w := by
  refine ⟨.reconstructed, by simp [hf.f1], ?_⟩
  exact ⟨hf.f2, ha.a1, ha.a2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    grounds := [.reconstructed], multiStep := True, onlyTaxPurpose := True, sameAsDirectGift := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.ScopeLedger.Cases.C2015Du46963
