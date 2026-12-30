import VerifiedJudgeKr.Civil.Parentage.Rules

/-!
# 서울고등법원 1987-03-23 선고 86르283 (친생자관계부존재확인청구사건)

원문: precedent-kr `가사/하급심/서울고등법원_1987-03-23_86르283.md` (sha256 `fa49482bcf143ed6…`).
문장 대장: `docs/parent847/ledger/86르283.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Parentage.Cases.C86Reu283

namespace I1

/-!
## 쟁점 86르283-1 — hold-out(사후 검증)

법원의 결론: 친생부인의 소를 거치지 않고 다툴 수 있다
[s10] 원문: "청구인의 친생자로서의 추정을 받을 수 없다고 할 것이다"

**미증명** (rule_conflict): 법원은 남편의 생식불능(무정자증)과 처의 불륜에 의한 출생만으로 친생추정이 미치지 않는다고 했다. 규칙은 뒤의 전원합의체 판결(2016므2510)에 따라 혈연이 없다는 것만으로는 추정이 깨지지 않는다고 하므로 법원의 이유와 반대다. 판결문에 별거 등 동거의 결여에 관한 인정이 없어 PresumptionOff를 끌어낼 다른 길이 없다. 동거했다는 인정도 없어 Presumed까지 증명되는 것은 아니다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "청구인과 피청구인 사이에는 친생자관계가 부존재함이 분명하므로 이의 확인을 구하는 청구인의 청구" -/
  f1 : w.suit = some .nonParentage
  /-- [s9] 원문: "청구외 1은 청구인과 혼인중이던 1982.9.14. 피청구인을 출산하여 청구인의 친생자로 호적에 등재되어 있는 사실" -/
  f2 : w.plaintiff = some .husband
  /-- [s10] 원문: "피청구인은 청구인과 청구외 1의 혼인 중 포태된 자" -/
  f3 : w.defendant = some .livingParty
  /-- [s9] 원문: "청구인과 청구외 1(1950.5.25.생)은 1974.12.13.에 혼인신고를 한 부부인 사실" -/
  f4 : w.marriedOn = some 19741213
  /-- [s9] 원문: "혼인중이던 1982.9.14. 피청구인을 출산하여" -/
  f5 : w.childBorn = some 19820914
  /-- [s9] 원문: "혼인중이던 1982.9.14. 피청구인을 출산하여" -/
  f6 : w.marriedAtBirth = true
  /-- [s9] 원문: "청구외 1은 청구인과 혼인중이던 1982.9.14. 피청구인을 출산하여" -/
  f7 : w.bornByWife = true
  /-- [s9] 원문: "청구인과 위 청구외 1은 1985.7.24. 협의이혼한 사실" -/
  f8 : w.marriageEnded = some 19850724
  /-- [s9] 원문: "위 청구외 1은 청구외 3과 불륜관계를 맺어 위 피청구인을 출생한 사실" -/
  f9 : w.geneticallyUnrelated = true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ConceivedInMarriage w := by
  exact Or.inr ⟨hf.f7, 19741213, 19820914, hf.f4, hf.f5, by decide, Or.inl hf.f6⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    suit := some .nonParentage,
    plaintiff := some .husband,
    defendant := some .livingParty,
    marriedOn := some 19741213,
    childBorn := some 19820914,
    marriedAtBirth := true,
    bornByWife := true,
    marriageEnded := some 19850724,
    geneticallyUnrelated := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Parentage.Cases.C86Reu283
