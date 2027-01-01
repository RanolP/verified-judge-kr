import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2010-01-14 선고 2009두12822 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2010-01-14_2009두12822.md` (sha256 `b1cc8e3ad07dacb0…`).
문장 대장: `docs/cit52/ledger/2009두12822.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2009Du12822

namespace I1

/-!
## 쟁점 2009두12822-1 — 보정용

법원의 결론: 부인하지 않는다(또는 과세관청이 든 부인의 근거가 서지 않는다)
[s15] 원문: "원심의 위와 같은 사실인정과 판단은 정당한 것으로 수긍할 수 있고"

**미증명** (circular): 다툰 점은 출자전환이 경제적 합리성을 결했는지 하나인데, 그 답을 법원의 판단 그대로 전제로 받고 있었다. 거기서 결론까지는 부인의 요건(¬ rational) 하나를 부정하는 것뿐이고 인정사실은 하나도 쓰지 않는다. 법원이 든 사정은 "제반 사정을 종합"한 것이어서 조문이나 다른 판결의 규칙으로 합리성을 끌어낼 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m2] 원문: "구 법인세법 (1998. 12. 28. 법률 제5581호로 전부 개정되기 전의 것) 제20조" -/
  f1 : w.lawBefore = some 5581
  /-- [m4] 원문: "구 법인세법 시행령(1998. 12. 31. 대통령령 제15970호로 전부 개정되기 전의 것) 제46조 제2항" -/
  f2 : w.decreeBefore = some 15970
  /-- [s14] 원문: "원고와 진로건설 주식회사는 모두 진로그룹의 계열사" -/
  f3 : Tie.groupAffiliate none ∈ w.tiesFromTaxpayer

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s18] 원문: "이 사건 출자전환이 경제적 합리성이 없는 거래에 해당하지 않는다는 원심의 판단이 정당" -/
  a1 : w.rational

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 5581
    decreeBefore := some 15970
    tiesFromTaxpayer := [.groupAffiliate none]
    rational := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, ?_⟩, ⟨trivial⟩⟩
  simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT52.Cases.C2009Du12822
