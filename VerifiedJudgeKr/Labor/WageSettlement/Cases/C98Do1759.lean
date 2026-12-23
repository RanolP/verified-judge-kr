import VerifiedJudgeKr.Labor.WageSettlement.Rules

/-!
# 대법원 1998-10-15 선고 98도1759 (근로기준법위반)

원문: precedent-kr `형사/대법원/대법원_1998-10-15_98도1759.md` (sha256 `04811b1c0997a066…`).
문장 대장: `docs/wage36/ledger/98도1759.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.WageSettlement.Cases.C98Do1759

namespace I2

/-!
## 쟁점 98도1759-2 — hold-out(사후 검증)

법원의 결론: 죄가 성립하지 않거나 처벌할 수 없다(무죄·공소기각)
[s14] 원문: "법 제30조 단서에 의하여 형사처벌의 대상에서 제외된다고 해석하여야 할 것이다"

**미증명** (no_facts): 단서 해당(Extended w)에는 합의가 지급사유 발생일부터 14일 이내에 있었다는 것(AgreedInTime w)이 필요한데, 판결문은 합의한 날(1995. 6. 13.경)만 적고 근로자들의 퇴직일(지급사유 발생일)을 적지 않았으며 14일 이내의 합의라고 직접 인정한 구절도 없다. ‘1995. 6. 1.부터 같은 달 13.까지의 임금’이라는 구절에서 퇴직일을 미루어 짐작하지 않았다. 합의일과 합의대로 청산된 사실만 옮겼다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 근로기준법(1997. 3. 13. 법률 제5309호로 제정되기 전의 것) 제30조" -/
  f1 : w.charge = .lsa
  /-- [s14] 원문: "피고인과 피해자인 근로자들은 1995. 6. 13.경 피해자들의 1995. 6. 1.부터 같은 달 13.까지의 임금과 퇴직금을 사업체 소유의 토지와 건물 및 기계 등의 경매절차에서 지급받기로 합의한 바 있고" -/
  f2 : w.extAgreedOn = some 19950613
  /-- [s14] 원문: "실제로 피해자들은 1997. 3.경 위 경매절차의 경락대금에서 미지급된 임금과 퇴직금을 전액 청산받은 사실" -/
  f3 : w.unpaidAtExtended = some false

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    extAgreedOn := some 19950613
    unpaidAtExtended := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Labor.WageSettlement.Cases.C98Do1759
