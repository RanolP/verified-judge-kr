import VerifiedJudgeKr.PIT.Dividend.Rules

/-!
# 대법원 2015-12-23 선고 2013두21038 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2015-12-23_2013두21038.md` (sha256 `e502b2835c9fb101…`).
문장 대장: `docs/pit17/ledger/2013두21038.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Dividend.Cases.C2013Du21038

namespace I2

/-!
## 쟁점 2013두21038-2 — 검증용(사후 검증)

법원의 결론: 과세(쟁점에 관한 처분·원심)를 지지하지 않는다
[s19] 원문: "이를 배당소득으로 볼 수는 없다"

이 판결이 스스로 세운 법리로 증명함: partnership
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "동업관계 탈퇴로 소외인이 2004. 4. 30. 원고에게 그 출자의 반환에 갈음하여" -/
  f1 : w.payer = some .partnershipShare
  /-- [s11] 원문: "원고의 동업관계 탈퇴로 소외인이 2004. 4. 30." -/
  f2 : w.date = some 20040430

theorem holding (w : World) (hf : Findings w) : PartnershipExitIncome w := by
  exact ⟨hf.f1, Or.inl ⟨_, hf.f2, by decide⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    payer := some .partnershipShare
    date := some 20040430 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.PIT.Dividend.Cases.C2013Du21038
