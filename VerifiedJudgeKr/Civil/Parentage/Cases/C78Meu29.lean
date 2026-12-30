import VerifiedJudgeKr.Civil.Parentage.Rules

/-!
# 대법원 1978-10-10 선고 78므29 (자의인지)

원문: precedent-kr `가사/대법원/대법원_1978-10-10_78므29.md` (sha256 `5de2d9f6b9bf950b…`).
문장 대장: `docs/parent847/ledger/78므29.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Parentage.Cases.C78Meu29

namespace I1

/-!
## 쟁점 78므29-1 — 보정용

법원의 결론: 그 소(청구)는 허용되지 않는다
[s7] 원문: "청구인은 여전히 위 청구외 2의 친생자로 추정되고 아무도 청구인을 인지할 수 없다"

**미증명** (rule_gap): 이 판결은 별거 중이라도 친생부인 판결이 확정되지 않는 한 추정된다고 보았다(82므59 전원합의체 전의 견해). 규칙은 외관설을 모든 시기에 쓰므로 동거의 결여가 없다는 사실(NotApart)이 있어야 추정이 서는데, 판결문은 1967년경부터 별거했다고만 적고 가끔 만났는지, 사실상 이혼인지, 왕래가 없었는지를 말하지 않는다. 그래서 규칙에서는 추정이 미친다는 결론도 미치지 않는다는 결론도 나오지 않는다. 별거만 적힌 사실을 담을 Living 값도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "1965.11.30. 그 혼인신고를 마친 법률상부부" -/
  f1 : w.marriedOn = some 19651130
  /-- [s7] 원문: "74.11.4. 청구인을 출산한 사실" -/
  f2 : w.childBorn = some 19741104
  /-- [s7] 원문: "청구외 1은 1961년경 청구외 2와 사실상 혼인을 하여 1965.11.30. 그 혼인신고를 마친 법률상부부로서 그 사이에 1남 1녀를 출산하였으나 1967년경부터 그의 남편인 위 청구외 2와 별거생활을 하게 된 사실, 그리고 1969.8.10.경부터 피청구인을 알게 되어 정교관계를 맺어 오다가 74.11.4. 청구인을 출산한 사실" -/
  f3 : w.bornByWife = true ∧ w.marriedAtBirth = true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ConceivedInMarriage w := by
  exact Or.inr ⟨hf.f3.1, 19651130, 19741104, hf.f1, hf.f2, by decide, Or.inl hf.f3.2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    marriedOn := some 19651130
    childBorn := some 19741104
    bornByWife := true
    marriedAtBirth := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Parentage.Cases.C78Meu29
