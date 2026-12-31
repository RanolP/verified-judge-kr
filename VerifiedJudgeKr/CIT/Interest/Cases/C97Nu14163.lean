import VerifiedJudgeKr.CIT.Interest.Rules

/-!
# 대법원 1999-04-09 선고 97누14163 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1999-04-09_97누14163.md` (sha256 `94856dc9c9c895da…`).
문장 대장: `docs/cit28/ledger/97누14163.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Interest.Cases.C97Nu14163

namespace I1

/-!
## 쟁점 97누14163-1 — hold-out(사후 검증)

법원의 결론: 손금불산입 대상 자산(차입금)에 해당한다
[s13] 원문: "이와 결론을 같이 한 원심 판단은 정당하고"

**미증명** (no_facts): 유예기간이 지났다는 사실이 없다. 구 규칙 제18조 제3항 제1호의 유예기간은 6월이 원칙이고 공장용 부지는 2년인데, 판결문은 이 부동산에 붙는 기간도 공장용 부지가 아니라는 것도 적지 않았다(건물이 있다는 것만으로 6월이라고 할 수 없다). 다툼인 저당권 실행 취득의 제외 기간(같은 조 제4항 제11호 (가)·(나)목)과 사업연도 중간의 판정은 규칙으로 쓸 수 있다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "1992. 12. 29." -/
  f1 : w.acquired = some 19921229
  /-- [s9] 원문: "이 사건 부동산(토지 및 그 지상 건물)" -/
  f2 : w.buildingOnLand = some true
  /-- [s9] 원문: "사업연도 종료일인 1994. 6. 30." -/
  f3 : w.fiscalYear = some 1994
  /-- [s9] 원문: "원고 법인의 업무에 직접 사용하지 아니하다가" -/
  f4 : w.ground = .unused

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "원고 법인의 업무에 직접 사용하지 아니하다가" -/
  a1 : ¬ w.directlyUsed

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    acquired := some 19921229
    buildingOnLand := some true
    fiscalYear := some 1994
    ground := .unused
    directlyUsed := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Interest.Cases.C97Nu14163
