import VerifiedJudgeKr.NTS.GoodFaith.Rules

/-!
# 대법원 2004-02-13 선고 2002두12144 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2004-02-13_2002두12144.md` (sha256 `a053271474c408e1…`).
문장 대장: `docs/nts15/ledger/2002두12144.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.GoodFaith.Cases.C2002Du12144

namespace I1

/-!
## 쟁점 2002두12144-1 — 보정용

법원의 결론: 원칙 위반이 아니다
[s19] 원문: "원심의 위와 같은 판단은 정당하고"

**미증명** (other): [순환-B] 신뢰에 따른 행위인지가 다툼이고 그 판단이 곧 결론이다. 복권판매 대행 시작(1994. 6.)이 국세심판의 견해보다 앞선다는 선후는 심판 시점 구절이 없어 받지 않았다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s18] 원문: "원고가 위와 같은 공적 견해를 신뢰하여 이 사건 처분대상인 복권판매업을 영위하였다고 볼 수 없고" -/
  a1 : ¬ w.actMotive = some .reliance

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  World.base

theorem consistent : Assessments model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2002두12144-2 — 보정용

법원의 결론: 원칙 위반이 아니다
[s19] 원문: "원심의 위와 같은 판단은 정당하고"

**미증명** (other): [순환] 관행의 근거 사정 구절이 없고 "관행이 성립하였다고 볼 수도 없다"(s18)는 판단이 곧 결론이다.
-/

end I2

end VJK.NTS.GoodFaith.Cases.C2002Du12144
