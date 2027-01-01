import VerifiedJudgeKr.NTS.Notice.Rules

/-!
# 대법원 2004-02-13 선고 2002두9971 (납세고지처분취소)

원문: precedent-kr `세무/대법원/대법원_2004-02-13_2002두9971.md` (sha256 `37b3b37837e35426…`).
문장 대장: `docs/ntc9/ledger/2002두9971.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Notice.Cases.C2002Du9971

namespace I1

/-!
## 쟁점 2002두9971-1 — 보정용

법원의 결론: 그 고지 하자를 이유로는 처분이 취소·무효가 되지 않는다
[s10] 원문: "원고들의 주장들은 더 나아가 살펴 볼 필요 없이 이유 없다고 배척한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: after_expiry
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "당초 처분인 1997. 5. 1.의 4차 처분" -/
  f1 : w.originalDate = some 19970501
  /-- [s13] 원문: "이 사건 상속세의 부과제척기간이 만료되는 1997. 6. 11." -/
  f2 : w.expiry = some 19970611
  /-- [s13] 원문: "6차 처분은 이 사건 상속세의 부과제척기간이 만료되는 1997. 6. 11.이 지난 후에 이루어진 것" -/
  f3 : ∃ d, w.increaseDate = some d ∧ 19970611 < d
  /-- [s10] 원문: "이미 확정된 당초 처분" -/
  f4 : w.originalSettled = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "당초 처분에 관한 하자가 처분의 당연무효 사유라고 할 수도 없으므로" -/
  a1 : ¬ w.originalVoid

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : NotDisputable w := by
  obtain ⟨d, hd, hlt⟩ := hf.f3
  exact ⟨ha.a1, hf.f4, _, _, d, hf.f1, hf.f2, hd, by decide, hlt⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    originalDate := some 19970501
    expiry := some 19970611
    increaseDate := some 19981207
    originalSettled := true
    originalVoid := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Notice.Cases.C2002Du9971
