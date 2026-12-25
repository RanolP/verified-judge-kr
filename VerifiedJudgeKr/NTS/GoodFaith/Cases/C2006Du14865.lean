import VerifiedJudgeKr.NTS.GoodFaith.Rules

/-!
# 대법원 2009-04-23 선고 2006두14865 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2009-04-23_2006두14865.md` (sha256 `8967eebf6d298c6d…`).
문장 대장: `docs/nts15/ledger/2006두14865.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.GoodFaith.Cases.C2006Du14865

namespace I1

/-!
## 쟁점 2006두14865-1 — 보정용

법원의 결론: 원칙 위반이다
[s8] 원문: "신의성실의 원칙에 위배된다고 봄이 상당하다"

**미증명** (other): [순환] 임대차를 가장한 등록·환급 사실은 인정되어 있으나, 모순 행태·심한 배신행위·신뢰의 보호가치를 한 문장의 결론(s8)으로 판단했고 요건별 판단 구절이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "원고는 2001. 10. 피고에게 사업장 소재지를" -/
  f1 : w.betrayalGrounds = [.other]

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    betrayalGrounds := [.other] }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.GoodFaith.Cases.C2006Du14865
