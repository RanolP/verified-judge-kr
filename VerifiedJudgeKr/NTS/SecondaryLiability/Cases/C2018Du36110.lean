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

이 판결이 스스로 세운 법리로 증명함: second_tier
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

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [원심 서울고등법원 2018-01-24 선고 2017누64578 · a37] 원문: "과점주주가 조세를 회피하기 위하여 법인의 재산을 은닉·분산·이동하는 등에 해당한다거나 제2차 납세의무의 입법취지상 자력이 있는 과점주주가 체납법인의 인수에 대한 책임을 부담할 합리적 이유가 있는 경우에 해당한다고 보기도 어렵다"
  상급심이 수긍함: [s19] "원심의 이러한 판단에 상고이유 주장과 같이 과점주주의 제2차 납세의무 성립 범위에 관한 법리를 오해한 잘못이 없다" -/
  a1 : ¬ w.specialExtension

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Liable39 w := by
  exact not_liable39_of_second_tier w ⟨hf.f1, ha.a1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxIsSecondary := true
    role := .shareholder
    holders := [{ rel := .self, bp := 10000 }] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.SecondaryLiability.Cases.C2018Du36110
