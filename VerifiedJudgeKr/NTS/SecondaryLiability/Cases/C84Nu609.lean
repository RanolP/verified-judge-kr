import VerifiedJudgeKr.NTS.SecondaryLiability.Rules

/-!
# 대법원 1985-07-23 선고 84누609 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1985-07-23_84누609.md` (sha256 `735a2ad1705eee08…`).
문장 대장: `docs/nts39/ledger/84누609.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.SecondaryLiability.Cases.C84Nu609

namespace I1

/-!
## 쟁점 84누609-1 — hold-out(사후 검증)

법원의 결론: 제2차 납세의무를 지지 않는다
[s16] 원문: "제2차 납세의무있는 사업양수에 관한 법리를 오해한 위법이 있다고도 할 수 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "원고 회사는 1982.3.27 전기공사 청부업, 전기기구 제조판매업 등을 영위하던 소외 신화전설주식회사로부터 위 소외 회사의 제1종 전기공사업면허(면허번호 제195호)와 그 회사소유의 법정공구 28종을 포함한 47종의 공구일체를 대금 27,000,000원에 양수하였고" -/
  f1 : w.transferDate = 19820327

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s15] 원문: "원고와 소외 회사의 양도양수계약과 같이 사업의 포괄적 승계가 아닌 경우" -/
  a1 : ¬ w.comprehensive

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Liable41 w := by
  exact not_liable41_of_not_comprehensive w ha.a1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transferDate := 19820327 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.SecondaryLiability.Cases.C84Nu609
