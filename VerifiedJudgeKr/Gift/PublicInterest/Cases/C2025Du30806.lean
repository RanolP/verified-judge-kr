import VerifiedJudgeKr.Gift.PublicInterest.Rules

/-!
# 대법원 2025-05-15 선고 2025두30806 (증여세부과처분취소[구 「상속세 및 증여세법」(2017. 12. 19. 법률 제15224호로 개정되기 전의 것, 이하 ‘구 상증세법’) 제48조 제1항에서 정한 ‘공익법인 등’에 해당하는지 여부가 문제된 사건])

원문: precedent-kr `세무/대법원/대법원_2025-05-15_2025두30806.md` (sha256 `b7bdcfa216b271d1…`).
문장 대장: `docs/gift48/ledger/2025두30806.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.PublicInterest.Cases.C2025Du30806

namespace I1

/-!
## 쟁점 2025두30806-1 — 검증용(사후 검증)

법원의 결론: 그 과세(또는 다툼 있는 부분)는 위법하다
[s26] 원문: "이러한 원심의 판단에 상고이유 주장과 같이 구 상증세법 제48조 제1항 본문의 공익법인 등에 관한 법리를 오해하거나"

이 판결이 스스로 세운 법리로 증명함: foreign_entity
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s25] 원문: "예배 등 종교적 활동을 하고 있는 이 사건 교회들" -/
  f1 : w.recipient = some .religious
  /-- [s25] 원문: "외국에서 신도들을 모집하고" -/
  f2 : w.abroad = some true
  /-- [s25] 원문: "증여자인 원고가 해당 증여에 관하여 연대납부의무를 부담함을 전제로 한 이 사건 처분" -/
  f3 : w.charge = some .donorJoint

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s25] 원문: "‘종교의 보급 기타 교화에 현저히 기여하는 사업’을 영위하는" -/
  a1 : w.religionPromoted

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ ChargeStands w := by
  intro hc
  unfold ChargeStands at hc
  rw [hf.f3] at hc
  exact hc ⟨hf.f1, hf.f2, ha.a1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    recipient := some .religious
    abroad := some true
    religionPromoted := True
    charge := some .donorJoint }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.PublicInterest.Cases.C2025Du30806
