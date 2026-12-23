import VerifiedJudgeKr.NTS.Refund.Rules

/-!
# 대법원 2010-12-09 선고 2008두10133 (상속세경정청구)

원문: precedent-kr `세무/대법원/대법원_2010-12-09_2008두10133.md` (sha256 `5fa2c72cbcb35227…`).
문장 대장: `docs/nts45/ledger/2008두10133.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Refund.Cases.C2008Du10133

namespace I1

/-!
## 쟁점 2008두10133-1 — 보정용

법원의 결론: 경정청구의 적법 요건(쟁점이 된 요건)을 갖췄다
[s16] 원문: "이러한 망인의 연대보증채무의 확정은 구 국세기본법 제45조의2 제2항 제1호 소정의 후발적 경정청구사유에 해당한다고 봄이 상당하다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "판결(이하 ‘이 사건 민사판결’이라고 한다)을 선고받았고, 2004. 9. 13. 위 판결이 그대로 확정된 사실" -/
  f1 : w.event = .ruling .judgment
  /-- [s15] 원문: "2004. 9. 13. 위 판결이 그대로 확정된 사실" -/
  f2 : w.eventDate = some 20040913
  /-- [s15] 원문: "피고도 1999. 8. 5. 이를 토대로 원고들에게 당초 상속세 부과처분을 한 사실" -/
  f3 : w.determined = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s16] 원문: "이 사건 민사판결에 의하여 이 사건 제1, 2 대출금에 대한 망인의 연대보증채무의 원금 중 적어도 망인의 부담 부분은 당초 상속세 부과처분 당시와는 달리" -/
  a1 : w.aboutBasis
  /-- [s16] 원문: "당초 상속세 부과처분 당시와는 달리 망인이 종국적으로 부담하여 이행하여야 할 채무로 사실상 확정되었다고 볼 수 있고" -/
  a2 : w.fixedOtherwise

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Ground w := by
  simp only [Ground, hf.f1]
  exact Or.inl ⟨ha.a1, Or.inl ha.a2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    event := .ruling .judgment
    eventDate := some 20040913
    determined := true
    aboutBasis := True
    fixedOtherwise := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Refund.Cases.C2008Du10133
