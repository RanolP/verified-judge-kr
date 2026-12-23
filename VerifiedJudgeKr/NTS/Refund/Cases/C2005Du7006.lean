import VerifiedJudgeKr.NTS.Refund.Rules

/-!
# 대법원 2006-01-26 선고 2005두7006 (경정청구거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2006-01-26_2005두7006.md` (sha256 `1cbf0334291e9238…`).
문장 대장: `docs/nts45/ledger/2005두7006.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Refund.Cases.C2005Du7006

namespace I1

/-!
## 쟁점 2005두7006-1 — 보정용

법원의 결론: 경정청구의 적법 요건(쟁점이 된 요건)을 갖췄다
[s8] 원문: "비록 원고의 이 사건 경정청구가 위 종합소득세에 대한 국세부과권의 제척기간이 경과한 후에 이루어졌다고 하더라도 적법하므로"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "그 후 판결에 의하여 위 저작권의 양도계약이 무효로 확정된 이상" -/
  f1 : w.event = .ruling .judgment

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "저작권을 양도한 것 등과 관련하여 종합소득세가 부과되었지만 그 후 원고와 위 회사 사이에 위 저작권의 양도와 관련하여 분쟁이 생겨 소송으로 다투어지던" -/
  a1 : w.aboutBasis
  /-- [s8] 원문: "판결에 의하여 위 저작권의 양도계약이 무효로 확정된 이상" -/
  a2 : w.fixedOtherwise

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Ground w := by
  simp only [Ground, hf.f1]
  exact Or.inl ⟨ha.a1, Or.inl ha.a2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    event := .ruling .judgment
    aboutBasis := True
    fixedOtherwise := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Refund.Cases.C2005Du7006
