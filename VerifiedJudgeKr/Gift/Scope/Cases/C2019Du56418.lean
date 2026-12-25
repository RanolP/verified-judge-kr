import VerifiedJudgeKr.Gift.Scope.Rules

/-!
# 대법원 2023-02-23 선고 2019두56418 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2023-02-23_2019두56418.md` (sha256 `d4e0c9c73925c3cb…`).
문장 대장: `docs/gift2/ledger/2019두56418.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.ScopeLedger.Cases.C2019Du56418

namespace I1

/-!
## 쟁점 2019두56418-1 — 검증용(사후 검증)

법원의 결론: 과세할 수 있다(처분을 받아들인다)
[s26] 원문: "원심의 이러한 판단에 상고이유 주장과 같이"

**미증명** (other): [공허] 원고 교회는 다른 공익법인(오뚜기재단) 출연분만으로도 5%를 넘어, 성실·일반공익법인 주식을 어떻게 합산하든 규칙의 결론이 같다. 다툰 합산 방식(가중치·종류별)은 규칙의 단순 합산 정의에 들어 있어 증명하면 공허하다.
-/

end I1

namespace I2

/-!
## 쟁점 2019두56418-2 — 검증용(사후 검증)

법원의 결론: 과세할 수 있다(처분을 받아들인다)
[s29] 원문: "원심의 이러한 판단에 상고이유 주장과 같이"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "공익법인 등이 내국법인의 주식을 출연받은 경우로서" -/
  f1 : w.grounds = [.publicCharity]
  /-- [s12] 원문: "17,000주(지분율 0.49%)" -/
  f3 : w.contributedBp = 49
  /-- [s12] 원문: "오뚜기재단에 주식회사 오뚜기의 의결권 있는 발행주식(이하 ‘오뚜기 주식’이라 한다) 170,000주(지분율 4.94%)를 출연" -/
  f4 : w.otherCharityBp = 494

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s20] 원문: "100분의 5(성실공익법인 등에 해당하는 경우에는 100분의 10)를 초과하는 경우" -/
  a1 : w.charityLimitBp = 500

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Charged w := by
  refine ⟨.publicCharity, by simp [hf.f1], ?_⟩
  show w.charityLimitBp < w.contributedBp + w.heldBeforeBp + w.otherCharityBp
  rw [ha.a1, hf.f3, hf.f4]
  omega

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    grounds := [.publicCharity], contributedBp := 49, otherCharityBp := 494 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2019두56418-3 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s48] 원문: "심리한 다음"

**미증명** (court_undetermined): 같은 날 출연의 선후관계를 심리하라며 원고 미술관 부분을 파기환송했다.
-/

end I3

end VJK.Gift.ScopeLedger.Cases.C2019Du56418
