import VerifiedJudgeKr.PIT.Dividend.Rules

/-!
# 대법원 2015-12-23 선고 2012두8977 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2015-12-23_2012두8977.md` (sha256 `9fbb0c807b22fa99…`).
문장 대장: `docs/pit17/ledger/2012두8977.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Dividend.Cases.C2012Du8977

namespace I1

/-!
## 쟁점 2012두8977-1 — 검증용(사후 검증)

법원의 결론: 과세(쟁점에 관한 처분·원심)를 지지하지 않는다
[s15] 원문: "이는 사업소득이 될 수 있을 뿐, 배당소득이 될 수 없다"

이 판결이 스스로 세운 법리로 증명함: partnership
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "원고는 동업관계에서 탈퇴하면서 그 지분의 계산으로 재고자산인 이 사건 부동산을 받았으므로" -/
  f1 : w.payer = some .partnershipShare
  /-- [s7] 원문: "원고는 2004. 2. 5. 위 동업관계에서 탈퇴하면서" -/
  f2 : w.date = some 20040205

theorem holding (w : World) (hf : Findings w) : PartnershipExitIncome w := by
  exact ⟨hf.f1, Or.inl ⟨_, hf.f2, by decide⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    payer := some .partnershipShare
    date := some 20040205 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Dividend.Cases.C2012Du8977
