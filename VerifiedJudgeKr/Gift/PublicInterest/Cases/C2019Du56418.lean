import VerifiedJudgeKr.Gift.PublicInterest.Rules

/-!
# 대법원 2023-02-23 선고 2019두56418 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2023-02-23_2019두56418.md` (sha256 `d4e0c9c73925c3cb…`).
문장 대장: `docs/gift48/ledger/2019두56418.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.PublicInterest.Cases.C2019Du56418

namespace I1

/-!
## 쟁점 2019두56418-1 — 검증용(사후 검증)

법원의 결론: 그 과세(또는 다툼 있는 요건)는 적법하다
[s29] 원문: "법리를 오해하여 판결에 영향을 미친 잘못이 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "17,000주(지분율 0.49%)" -/
  f1 : w.receivedBp = some 49
  /-- [s12] 원문: "170,000주(지분율 4.94%)" -/
  f2 : w.donorOtherBp = some 494

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s25] 원문: "성실공익법인 등과 일반공익법인 등이 출연받은 각 주식을 단순 합산" -/
  a1 : w.higherLimitNotShown

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : OverFivePercent w := by
  exact ⟨49, 494, hf.f1, hf.f2, by decide, ha.a1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    receivedBp := some 49
    donorOtherBp := some 494
    higherLimitNotShown := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2019두56418-2 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등)
[s48] 원문: "심리한 다음 이 사건 처분 중 원고 미술관에 대한 부분의 적법 여부를 판단하였어야"

**미증명** (court_undetermined): 같은 날 출연도 시점별로 판단한다고 하면서 출연의 선후를 심리하라고 환송했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "3,000주(지분율 0.09%)" -/
  f1 : w.receivedBp = some 9

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    receivedBp := some 9 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.PublicInterest.Cases.C2019Du56418
