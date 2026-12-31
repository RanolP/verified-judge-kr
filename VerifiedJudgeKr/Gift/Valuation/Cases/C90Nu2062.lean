import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 1990-06-26 선고 90누2062 (증여세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-06-26_90누2062.md` (sha256 `5ea271cac949ea70…`).
문장 대장: `docs/inh60/ledger/90누2062.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C90Nu2062

namespace I2

/-!
## 쟁점 90누2062-2 — hold-out(사후 검증)

법원의 결론: 과세관청의 평가방법이 적법하다
[s13] 원문: "옳다고 하지 않을 수 없고, 여기에 소론과 같은 위법이 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "상속세법 제9조 제4항" -/
  f1 : w.act = some .old
  /-- [s13] 원문: "근저당권의 피담보채권최고액 합계 630,000,000원을 증여가액으로 보면서" -/
  f2 : w.cause = .gift
  /-- [s13] 원문: "원고 명의의 소유권이전등기가 경료될 당시 이 사건 부동산에 관하여 설정된 근저당권" -/
  f3 : w.pledge = some .standing
  /-- [s13] 원문: "근저당권의 피담보채권최고액 합계 630,000,000원을 증여가액으로 보면서" -/
  f4 : w.claimMax = some 630000000

theorem holding (w : World) (hf : Findings w) : PledgedProperty w := by
  exact ⟨Or.inl (by simp [OldLaw, hf.f1]), _, hf.f3, trivial⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .old
    cause := .gift
    pledge := some .standing
    claimMax := some 630000000 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.Valuation.Cases.C90Nu2062
