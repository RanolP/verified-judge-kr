import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 1997-02-11 선고 94다23692 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_1997-02-11_94다23692.md` (sha256 `6da05dddad61b221…`).
문장 대장: `docs/tort766/ledger/94다23692.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C94Da23692

namespace I1

/-!
## 쟁점 94다23692-1 — hold-out(사후 검증)

법원의 결론: 시효가 완성되어 청구권이 소멸했다
[s10] 원문: "원심의 이러한 판단은 정당한 것으로 수긍이 되고"

**미증명** (no_facts): 판결문에 소 제기일(권리를 행사한 날)을 말하는 구절이 없다. ShortLapsed·LongLapsed 모두 w.claimDate가 있어야 한다. 5년 기간의 기산일인 '불법행위의 종료일'의 날짜도 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "이 사건 손해배상청구권은 원고가 삼청교육을 받던 도중 병사들의 구타행위로 인하여 상해를 입은" -/
  f1 : w.basis = .tort
  /-- [s13] 원문: "피고가 1988. 12. 3. 국방부장관의 명의로" -/
  f2 : w.debtor = .state

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "상해를 입은 1980. 8. 20.경 그 손해 및 가해자를 알았다고 볼 것이어서" -/
  a1 : ∃ k, w.knewOn k ∧ 19800801 ≤ k ∧ k ≤ 19800831

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    debtor := .state
    knewOn := fun d => d = 19800820 }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl⟩, ⟨⟨19800820, rfl, by decide, by decide⟩⟩⟩

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 94다23692-2 — hold-out(사후 검증)

법원의 결론: 시효가 완성되어 청구권이 소멸했다
[s17] 원문: "피고의 소멸시효 주장이 금반언의 원칙에 위배된다거나 신의성실의 원칙에 반하여 권리남용에 해당된다고 할 수는 없으므로"

**미증명** (no_facts): 법원은 담화가 채무 승인·시효이익 포기가 아니고 시효 주장이 금반언·권리남용도 아니라고 했다(s15, s17). 그러나 판결문에 소 제기일을 말하는 구절이 없어 Lapsed w를 증명할 수 없고, 법원이 신뢰 부여나 장애 해소를 인정하지 않았으므로 LateAfterRelief w(ReliefOn이 있어야 한다)도 증명할 수 없다. 권리남용이 아니라는 판단은 이 쟁점의 결론 자체여서 전제로 받지 않았다. 시효이익 포기가 아니라는 판단은 ¬ w.waived 전제로 옮겼다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "피고가 1988. 12. 3. 국방부장관의 명의로" -/
  f1 : w.debtor = .state

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s15] 원문: "1988. 11. 26. 당시의 대통령이 이른바 삼청교육과 관련한 사상자에 대하여 신고를 받아 피해보상을 할 것임을 밝히는 내용의 특별담화를 발표하였고, 이어서 당시 국방부장관 오자복이 같은 해 12. 3. 대통령의 위와 같은 시정방침을 알리는 한편 그에 따른 보상대책을 수립하기 위한 기초자료를 수집할 목적으로 위 피해자 및 유족들에게 일정한 기간 내에 신고할 것을 공고한 사실은 인정되지만, 대통령의 위와 같은 담화는 사법상의 법률효과를 염두에 둔 것이 아니라, 단순히 정치적으로 대통령으로서의 시정방침을 밝히면서 일반 국민들의 이해와 협조를 구한 것에 불과하므로, 이로써 사법상으로 위 피해자들에 대한 국가배상채무를 승인하였다거나 또는 시효이익을 포기한 것으로 볼 수는 없다 할 것이고" -/
  a1 : ¬ w.acknowledged 19881126
  /-- [s15] 원문: "1988. 11. 26. 당시의 대통령이 이른바 삼청교육과 관련한 사상자에 대하여 신고를 받아 피해보상을 할 것임을 밝히는 내용의 특별담화를 발표하였고, 이어서 당시 국방부장관 오자복이 같은 해 12. 3. 대통령의 위와 같은 시정방침을 알리는 한편 그에 따른 보상대책을 수립하기 위한 기초자료를 수집할 목적으로 위 피해자 및 유족들에게 일정한 기간 내에 신고할 것을 공고한 사실은 인정되지만, 대통령의 위와 같은 담화는 사법상의 법률효과를 염두에 둔 것이 아니라, 단순히 정치적으로 대통령으로서의 시정방침을 밝히면서 일반 국민들의 이해와 협조를 구한 것에 불과하므로, 이로써 사법상으로 위 피해자들에 대한 국가배상채무를 승인하였다거나 또는 시효이익을 포기한 것으로 볼 수는 없다 할 것이고, 대통령에 이어 국방부장관이 위와 같은 담화를 발표하였다고 하여 그 결론이 달라지는 것은 아니라고 할 것이며" -/
  a2 : ¬ w.acknowledged 19881203
  /-- [s15] 원문: "이로써 사법상으로 위 피해자들에 대한 국가배상채무를 승인하였다거나 또는 시효이익을 포기한 것으로 볼 수는 없다 할 것이고" -/
  a3 : ¬ w.waived

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    debtor := .state }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_, ?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.TortLimitation.Cases.C94Da23692
