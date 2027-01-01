import VerifiedJudgeKr.CIT52.Rules

/-!
# 서울행정법원 2003-04-29 선고 2002구합28095 (법인세부과처분취소)

원문: precedent-kr `세무/하급심/서울행정법원_2003-04-29_2002구합28095.md` (sha256 `5bb604953dec7d29…`).
문장 대장: `docs/cit52/ledger/2002구합28095.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2002GuHap28095

namespace I1

/-!
## 쟁점 2002구합28095-1 — hold-out(사후 검증)

법원의 결론: 부인하지 않는다(또는 과세관청이 든 부인의 근거가 서지 않는다)
[s44] 원문: "원고의 이 사건 신주인수권의 포기를 구 법인세법 제20조 소정의 부당행위에 해당한다고 할 수 없다"

**미증명** (circular): 다툰 점은 신주인수권의 포기가 경제적 합리성을 결했는지 하나인데, 그 답을 법원의 판단 그대로 전제로 받고 있었다. 거기서 결론까지는 부인의 요건(¬ rational) 하나를 부정하는 것뿐이고 인정사실은 하나도 쓰지 않는다. 법원이 든 사정은 "제반 사정을 종합"한 것이어서 조문이나 다른 판결의 규칙으로 합리성을 끌어낼 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 법인세법(1998. 12. 28. 법률 제5581호로 전문 개정되기 전의 것) 제20조" -/
  f1 : w.lawBefore = some 5581
  /-- [m1] 원문: "구 법인세법시행령(1998. 12. 31. 대통령령 제15970호로 전문 개정되기 전의 것) 제46조" -/
  f2 : w.decreeBefore = some 15970
  /-- [s9] 원문: "그 신주 중 12,000주만을 원고의 증자회사에 대한 130,000,000원의 대여금채권 중 60,000,000원을 신주인수대금과 상계하는 방법, 즉, 출자전환의 방법에 의하여 인수하였고 나머지 신주는 인수를 포기하였고" -/
  f3 : w.form = .capital
  /-- [s9] 원문: "증자회사가 1996. 12. 18. 44,000주의 신주를 1주당 발행가액을 액면가액인 5,000원으로 정하여 유상증자(이하 '이 사건 증자'라고 한다)함에 있어" -/
  f4 : w.actDate = 19961218
  /-- [s31] 원문: "증자회사는 1987. 7. 15. 전자부품 제조판매업을 사업목적으로 설립된 주식회사로써 비상장법인인데" -/
  f5 : w.asset = .unlistedShare

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s44] 원문: "과중한 부채의 부담 및 법인세의 가중부담 등을 피하기 위하여 행한 경제적 합리성이 있는 행위" -/
  a1 : w.rational

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 5581
    decreeBefore := some 15970
    form := .capital
    actDate := 19961218
    asset := .unlistedShare
    rational := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl, rfl⟩, ⟨?_⟩⟩
  simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT52.Cases.C2002GuHap28095
