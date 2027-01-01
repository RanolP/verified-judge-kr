import VerifiedJudgeKr.CIT.Disposition.Rules

/-!
# 대법원 1997-12-26 선고 97누4456 (갑종근로소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1997-12-26_97누4456.md` (sha256 `fb15f37f1d392695…`).
문장 대장: `docs/cit67/ledger/97누4456.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Disposition.Cases.C97Nu4456

namespace I2

/-!
## 쟁점 97누4456-2 — hold-out(사후 검증)

법원의 결론: 처분(과세)을 적법하다고 보았다
[s16] 원문: "대표이사에 대한 상여 내지 이와 유사한 임시적 급여로서 근로소득에 해당하는 것으로 추인할 수 있을 것이다"

이 판결이 스스로 세운 법리로 증명함: actual_attribution
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "원고는 대표이사 소외인에 대한 가공가수금의 변제로서" -/
  f1 : w.position = some .registeredRep
  /-- [s16] 원문: "이를 소외인의 개인 예금계좌에 입금한 사실이 인정될 뿐 아니라" -/
  f2 : w.gain = some .personalUse
  /-- [s16] 원문: "이들 금원이 원고의 사업을 위하여 사용되었다는 점에 대한 아무런 주장ㆍ입증이 없으며" -/
  f3 : w.fundUse = some .unproven

theorem holding (w : World) (hf : Findings w) : w.specialShown ≠ some true → ActualChargeable w := by
  exact fun h => ⟨Or.inl hf.f1, Or.inl hf.f2, by simp [ActualExempt, CompanyUse, hf.f3, h]⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    position := some .registeredRep
    gain := some .personalUse
    fundUse := some .unproven }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT.Disposition.Cases.C97Nu4456
