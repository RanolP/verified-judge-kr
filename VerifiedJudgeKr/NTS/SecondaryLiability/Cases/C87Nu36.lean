import VerifiedJudgeKr.NTS.SecondaryLiability.Rules

/-!
# 대법원 1987-04-28 선고 87누36 (제2차납세의무자지정처분취소)

원문: precedent-kr `세무/대법원/대법원_1987-04-28_87누36.md` (sha256 `e8472757506bc4c4…`).
문장 대장: `docs/nts39/ledger/87누36.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.SecondaryLiability.Cases.C87Nu36

namespace I2

/-!
## 쟁점 87누36-2 — hold-out(사후 검증)

법원의 결론: 제2차 납세의무를 지지 않는다
[s21] 원문: "위 법조가 정하는 사업양수인으로 볼 수 없다고 판시한 조치에 주장하는 바와 같은 법리의 오해나 채증법칙을 어긴 위법이 있다 할 수 없다"

이 판결이 스스로 세운 법리로 증명함: comprehensive
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "1984.5.10 원고를 소외 문성종합건설주식회사의 제2차 납세의무자로 지정함과 아울러 적법하게 납부고지까지 한 사실" -/
  f1 : w.noticeDate = 19840510

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s21] 원문: "원고가 소외 문성종합건설회사로부터 건설업면허만을 양수한데 불과하므로 위 법조가 정하는 사업양수인으로 볼 수 없다고 판시한 조치" -/
  a1 : ¬ w.comprehensive

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Liable41 w := by
  exact not_liable41_of_not_comprehensive w ha.a1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    noticeDate := 19840510 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.SecondaryLiability.Cases.C87Nu36
