import VerifiedJudgeKr.CIT.Interest.Rules

/-!
# 대법원 2013-11-28 선고 2013두12645 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2013-11-28_2013두12645.md` (sha256 `e544d2191b5e7a8b…`).
문장 대장: `docs/cit28/ledger/2013두12645.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Interest.Cases.C2013Du12645

namespace I1

/-!
## 쟁점 2013두12645-1 — 보정용

법원의 결론: 손금불산입 대상에 해당하지 않는다
[s22] 원문: "업무무관 가지급금의 손금불산입 관련 규정을 적용할 수 없다"

이 판결이 스스로 세운 법리로 증명함: nonprofit
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "44개 조합에 365일 운영되는 현금자동인출기 코너 설치비 37억 원을 무이자로 대여" -/
  f1 : w.pay = .lending
  /-- [s20] 원문: "조합원이 출자하여 설립한 비영리내국법인" -/
  f2 : w.nonprofit = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s21] 원문: "이 사건 대여거래는 원고가 고유목적사업에 사용하기 위하여 수익사업에 속하는 차입금을 무상으로 대여한 경우에 해당한다" -/
  a1 : w.ownPurpose

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ LoanTarget w := by
  intro h
  exact h.2.1 ⟨hf.f2, ha.a1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    pay := .lending
    nonprofit := true
    ownPurpose := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Interest.Cases.C2013Du12645
