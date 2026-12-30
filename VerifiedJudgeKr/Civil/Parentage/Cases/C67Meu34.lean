import VerifiedJudgeKr.Civil.Parentage.Rules

/-!
# 대법원 1968-02-27 선고 67므34 (인지)

원문: precedent-kr `가사/대법원/대법원_1968-02-27_67므34.md` (sha256 `9ca6f6e094a404e3…`).
문장 대장: `docs/parent847/ledger/67므34.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Parentage.Cases.C67Meu34

namespace I1

/-!
## 쟁점 67므34-1 — 보정용

법원의 결론: 그 소(청구)는 허용되지 않는다
[s17] 원문: "친생부인의 소에서의 판결이 확정되기 전에는 아무도 인지를 할수 없는 것이고"

**미증명** (rule_conflict): 법원은 부부가 사실상 이혼하여 여러 해 별거하던 중에 포태한 자에게도 친생추정이 미치고, 친생부인은 조정으로 할 수 없어 판결이 확정되기 전에는 인지할 수 없다고 했다. 규칙은 뒤의 전원합의체 판결(82므59)에 따라 사실상 이혼에 따른 별거면 추정이 미치지 않는다고 하므로 반대 결론이 된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "법정대리인이 인지의 소를 제기할수 있도록 되어 있으므로, 이 사건에 있어서 청구인 석상태가 의사무능력자로서 법정대리인 친권자 어머니 양연주가 제소한 이사건 청구" -/
  f1 : w.suit = some .recognition ∧ w.plaintiff = some .child
  /-- [s14] 원문: "법정대리인은 1944.3.31 청구외" -/
  f2 : w.marriedOn = some 19440331
  /-- [s15] 원문: "1963.10.22 청구인을 출생하였고" -/
  f3 : w.childBorn = some 19631022 ∧ w.bornByWife = true
  /-- [s15] 원문: "1963.10.22 청구인을 출생하였고, 1966.6.16 청구외" -/
  f4 : w.marriageEnded = some 19660616 ∧ w.marriedAtBirth = true
  /-- [s15] 원문: "1950년 사실상 이혼하여 별거중 1958.12.10 경부터 피청구인과 정교를 계속중" -/
  f5 : w.living = some .deFactoDivorced

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ConceivedInMarriage w ∧ OpenAction w := by
  refine ⟨Or.inr ⟨hf.f3.2, 19440331, 19631022, hf.f2, hf.f3.1, by decide, Or.inl hf.f4.2⟩, Or.inr hf.f1.1, Or.inr (Or.inr (Or.inl (Or.inr (Or.inl hf.f5))))⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    suit := some .recognition
    plaintiff := some .child
    marriedOn := some 19440331
    childBorn := some 19631022
    bornByWife := true
    marriageEnded := some 19660616
    marriedAtBirth := true
    living := some .deFactoDivorced }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Parentage.Cases.C67Meu34
