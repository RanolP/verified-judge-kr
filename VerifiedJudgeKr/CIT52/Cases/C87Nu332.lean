import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 1990-02-27 선고 87누332 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-02-27_87누332.md` (sha256 `218514085b329121…`).
문장 대장: `docs/cit52/ledger/87누332.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C87Nu332

namespace I1

/-!
## 쟁점 87누332-1 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s18] 원문: "부당행위계산부인의 대상이 된다고 볼 여지도 있고"

**미증명** (court_undetermined): 대법원은 상환 약정의 유무, 파견 근로의 필요불가결성, 보수수준 비교 등을 원심이 심리하지 않았다고 하여 파기환송했고, 부당행위계산 부인 대상인지는 '볼 여지도 있다'고만 했다. 경제적 합리성에 관한 결론이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [s20] 원문: "원고가 한 출자자 등의 출연금의 부담행위" -/
  f3 : w.form = .contribution

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s20] 원문: "같은법시행령 제46조 소정의 출자자에 해당하고" -/
  a1 : Related w

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : Related w ∧ TypeMet w := by
  refine ⟨ha.a1, ?_⟩
  simp [TypeMet, hf.f3]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    tiesFromTaxpayer := [.officerOrEmployee]
    form := .contribution }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl⟩, ⟨Or.inl ⟨.officerOrEmployee, by simp [model, World.base], trivial⟩⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.CIT52.Cases.C87Nu332
