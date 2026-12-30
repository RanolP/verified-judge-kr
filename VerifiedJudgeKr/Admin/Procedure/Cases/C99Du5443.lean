import VerifiedJudgeKr.Admin.Procedure.Rules

/-!
# 대법원 2000-11-28 선고 99두5443 (퇴직급여환수금반납고지처분등취소)

원문: precedent-kr `일반행정/대법원/대법원_2000-11-28_99두5443.md` (sha256 `cb2376908c255704…`).
문장 대장: `docs/admproc21/ledger/99두5443.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.Procedure.Cases.C99Du5443

namespace I1

/-!
## 쟁점 99두5443-1 — 보정용

법원의 결론: 의견청취 의무(제22조)를 어기지 않았다
[s11] 원문: "퇴직연금의 환수결정에 앞서 당사자에게 의견진술의 기회를 주지 아니하여도 행정절차법 제22조 제3항이나 신의칙에 어긋나지 아니한다"

**미증명** (no_facts): 처분일이 판결문에 없다. 시행령 제13조 제5호는 2014. 7. 29. 처분부터 금액이 법령으로 정해지는 것 말고도 요건에 해당함이 명백할 것을 요구하는데, 이 처분이 그 전의 것이라는 구절이 없고(선고일에서 미루어 알 뿐이다) 명백하다는 판단도 없다. 2014. 7. 29. 전의 처분이면 위법이 아니라는 데까지만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "퇴직연금의 반환을 명한 이 사건 처분" -/
  f1 : w.act = .moneyOrder
  /-- [s9] 원문: "피고가 원고에게 그 지급정지 사유가 발생한 날 이후 수령한 퇴직연금의 반환을 명한" -/
  f2 : w.person = .addressee
  /-- [s11] 원문: "관련 법령에 따라 당연히 환수금액이 정하여지는 것이므로" -/
  f4 : .amountFixed ∈ w.grounds

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "관련 법령에 따라 당연히 환수금액이 정하여지는 것이므로" -/
  a1 : w.amountByLaw

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.dispDate < 20140729 → ¬ OpinionUnlawful w := by
  intro hd
  exact not_opinion_of_excused w ⟨.amountFixed, hf.f4, hf.f1, ha.a1, fun h => absurd h (Nat.not_le.mpr hd)⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := .moneyOrder
    amountByLaw := True
    grounds := [.amountFixed] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.Procedure.Cases.C99Du5443
