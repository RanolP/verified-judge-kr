import VerifiedJudgeKr.Civil.RentalConversion.Rules

/-!
# 대법원 2023-02-23 선고 2022다285127 (소유권이전등기)

원문: precedent-kr `민사/대법원/대법원_2023-02-23_2022다285127.md` (sha256 `767a8f690cf5198d…`).
문장 대장: `docs/rent21/ledger/2022다285127.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RentalConversion.Cases.C2022Da285127

namespace I1

/-!
## 쟁점 2022다285127-1 — 검증용(사후 검증)

법원의 결론: 그 법이 적용된다
[s25] 원문: "개정 공공주택특별법 부칙 제6조 제1항에 따라 구 임대주택법 제21조 제1항 제4호가 아닌 개정 공공주택특별법 제50조의3 제1항 제1호 (라)목이 적용된다"

**미증명** (no_facts): 대법원은 "우선 분양전환이 이루어지지 않은 채 피고의 소유로 있다면"이라는 조건을 달아 개정법이 적용된다고 했다. 2021. 3. 23. 뒤까지 분양전환이 완료되지 않았다고 인정한 구절이 없고(원고와 분양계약을 체결하지 않았다는 s14는 시점이 없다) 분양전환 날짜도 월까지만 있다. 적용 법이 다툰 점이므로 citedLaw로 받으면 순환이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "공공건설임대주택인 이 사건 아파트" -/
  f1 : w.publicBuilt = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    publicBuilt := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2022다285127-2 — 검증용(사후 검증)

법원의 결론: 우선 분양전환 대상자가 아니다
[s34] 원문: "개정 공공주택특별법 제50조의3 제1항 제1호 (라)목에 따른 우선 분양전환 대상자가 될 수 없다"

**미증명** (vocab_gap): 입주 전에 임대차계약이 해지된 주택에 새로 선정된 임차인이라는 사실을 Route의 어느 값으로도 그대로 옮길 수 없다. afterCancel은 당첨이 취소된 부적격자의 주택, vacated는 입주자가 퇴거해 명도된 주택이라 판결문의 사실(입주 전 해지)과 다르다. 선착순 입주자인지가 다툰 점이므로 선착순이 아니라는 대법원의 판단을 전제로 받으면 순환이다. 입주 당시 주택을 소유했다는 인정도 없어 다른 호의 자격도 부정할 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "공공건설임대주택인 이 사건 아파트" -/
  f1 : w.publicBuilt = some true
  /-- [s34] 원문: "개정 공공주택특별법 제50조의3 제1항 제1호 (라)목에 따른" -/
  f2 : w.citedLaw = some .pub2021

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    publicBuilt := some true,
    citedLaw := some .pub2021 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.RentalConversion.Cases.C2022Da285127
