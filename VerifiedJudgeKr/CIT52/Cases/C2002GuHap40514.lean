import VerifiedJudgeKr.CIT52.Rules

/-!
# 서울행정법원 2003-07-03 선고 2002구합40514 (법인세부과처분취소)

원문: precedent-kr `세무/하급심/서울행정법원_2003-07-03_2002구합40514.md` (sha256 `ab92a3de3a260fa0…`).
문장 대장: `docs/cit52/ledger/2002구합40514.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2002GuHap40514

namespace I1

/-!
## 쟁점 2002구합40514-1 — hold-out(사후 검증)

법원의 결론: 부당행위계산으로 부인한다
[s5] 원문: "원고의 청구를 기각한다"

**미증명** (no_facts): 대장에 실린 판결문에 법원의 판단 부분이 없다. 사채·어음 매입이 금전 대부(가지급금)에 해당한다는 판단, 시가 이자율, 경제적 합리성 결여를 말하는 구절이 없다(s10은 피고가 본 내용이다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 법인세법(1998. 12. 28. 법률 제5581호로 전문 개정되기 전의 것)" -/
  f1 : w.lawBefore = some 5581
  /-- [m9] 원문: "구 법인세법시행령(1998. 12. 31. 대통령령 제15970호로 전문 개정되기 전의 것)" -/
  f2 : w.decreeBefore = some 15970

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "특수관계자인 삼성증권 주식회사가 발행한 후순위사채" -/
  a1 : Related w

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 5581
    decreeBefore := some 15970
    tiesFromTaxpayer := [.officerOrEmployee] }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl⟩, ⟨Or.inl ⟨.officerOrEmployee, by simp [model, World.base], by simp [TieQualifies]⟩⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.CIT52.Cases.C2002GuHap40514
