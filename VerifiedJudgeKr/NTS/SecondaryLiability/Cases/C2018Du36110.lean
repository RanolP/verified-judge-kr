import VerifiedJudgeKr.NTS.SecondaryLiability.Rules

/-!
# 대법원 2019-05-16 선고 2018두36110 (법인세등부과처분취소(과점주주의 제2차 납세의무 성립 범위가 문제 된 사건))

원문: precedent-kr `세무/대법원/대법원_2019-05-16_2018두36110.md` (sha256 `68f061bcde0a90ba…`).
원심: 서울고등법원 2018-01-24 선고 2017누64578, precedent-kr `세무/하급심/서울고등법원_2018-01-24_2017누64578.md` (sha256 `69d7063e6f31d747…`).
문장 대장: `docs/nts39/ledger/2018두36110.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.SecondaryLiability.Cases.C2018Du36110

namespace I1

/-!
## 쟁점 2018두36110-1 — 검증용(사후 검증)

법원의 결론: 제2차 납세의무를 지지 않는다
[s18] 원문: "피고가 원고를 유엔아이라이프의 제2차 납세의무자로 지정하고 법인세를 납부통지한 이 사건 처분이 위법하다고 판단하였다"

**미증명** (no_facts): 원고에게 2차 과점주주까지 확장할 특별한 사정이 없다(¬ w.specialExtension)고 말하는 구절이 없다. s18의 '단지 … 과점주주라는 사정만으로 원고에게까지 확대하여 적용될 수는 없다'는 원고가 책임지지 않는다는 결론을 적은 것이어서 전제로 받지 않는다. 원심 a37은 재산을 은닉·분산·이동하는 경우나 책임을 부담할 합리적 이유가 있는 경우라는 두 가지를 들어 해당한다고 보기 어렵다고 했을 뿐 특별한 사정이 없다고 하지 않았고, 제2차 납세의무를 원고에게까지 넓힐 수 있는가라는 상고심의 다툼에 대한 평가이기도 해서 전제로 받으면 순환이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "주된 납세의무자인 동안종합개발에 대한 과점주주인 유엔아이라이프" -/
  f1 : w.taxIsSecondary = true
  /-- [s18] 원문: "원고가 유엔아이라이프의 발행주식 전부를 취득한" -/
  f2 : w.role = .shareholder
  /-- [s18] 원문: "원고가 유엔아이라이프의 발행주식 전부를 취득한" -/
  f3 : ({ rel := .self, bp := 10000 } : Holder) ∈ w.holders
  /-- [판결문 전체] 해당 표기가 없다. -/
  f4 : w.lawBefore = none

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxIsSecondary := true
    role := .shareholder
    holders := [{ rel := .self, bp := 10000 }] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.SecondaryLiability.Cases.C2018Du36110
