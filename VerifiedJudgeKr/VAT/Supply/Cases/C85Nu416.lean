import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 1985-08-20 선고 85누416 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1985-08-20_85누416.md` (sha256 `411160aacfa88a80…`).
문장 대장: `docs/vat6/ledger/85누416.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C85Nu416

namespace I1

/-!
## 쟁점 85누416-1 — hold-out(사후 검증)

법원의 결론: 과세되는 재화의 공급이다
[s8] 원문: "원심의 위 인정과 판단은 정당하게 시인되고"

이 판결이 스스로 세운 법리로 증명함: loan_return
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "파이프 제조업자인 원고" -/
  f1 : w.business = some .manufacture
  /-- [s8] 원문: "위 파이프 제조에 필요한 원ㆍ부자재" -/
  f2 : w.usedInBusiness = some true
  /-- [s8] 원문: "원ㆍ부자재" -/
  f3 : w.object = some .movable
  /-- [s8] 원문: "우선 빌려서 그때마다 위 파이프제조에 사용 소비한 후 위 소외 업체에 동종ㆍ동량ㆍ동질의 원ㆍ부자재를 타로부터 구입하여 이를 갚은" -/
  f4 : w.cause = some .loanReturn
  /-- [s8] 원문: "원ㆍ부자재를 타로부터 구입하여 이를 갚은" -/
  f5 : w.actor = some .supplier

theorem holding (w : World) (hf : Findings w) : Supplied w := by
  exact ⟨by simp [Goods, hf.f3], Or.inl ⟨⟨_, hf.f1⟩, hf.f2⟩, hf.f5, _, hf.f4, trivial⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    business := some .manufacture
    usedInBusiness := some true
    object := some .movable
    cause := some .loanReturn
    actor := some .supplier }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Supply.Cases.C85Nu416
