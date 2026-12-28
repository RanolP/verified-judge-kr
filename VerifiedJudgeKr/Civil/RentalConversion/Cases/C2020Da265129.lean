import VerifiedJudgeKr.Civil.RentalConversion.Rules

/-!
# 대법원 2022-12-01 선고 2020다265129 (소유권이전등기)

원문: precedent-kr `민사/대법원/대법원_2022-12-01_2020다265129.md` (sha256 `264953a02995135b…`).
문장 대장: `docs/rent21/ledger/2020다265129.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RentalConversion.Cases.C2020Da265129

namespace I1

/-!
## 쟁점 2020다265129-1 — 보정용

법원의 결론: 우선 분양전환 대상자가 아니다
[s24] 원문: "따라서 원고는 이 사건 아파트의 우선 분양전환 대상자가 될 수 없다"

**미증명** (rule_gap): 판결문은 구 임대주택법 제21조를 적용한다고만 하고 그 임차인의 분양전환 시기(convDate)를 날짜로 적지 않았다. 규칙의 Governs는 convDate = none일 때만 citedLaw를 쓰는데, 모든 w에 대한 정리에서는 적지 않은 convDate가 2021. 3. 23. 뒤의 날일 수 있어 citedLaw만으로 적용 법이 정해지지 않는다(pending2021도 같다). 그 필드가 비었다는 것은 전제로 받을 수 없다. 그 법이 적용된다는 가정 아래에서 자격이 없음만 부분 증명했다. 이 판결도 분양전환이 완료되지 않았으면 개정 공공주택 특별법이 적용된다고 하여(s32) 구법에 따른 결론만 냈다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "원고는 선착순의 방법으로 입주자로 선정되어" -/
  f1 : w.route = some .firstCome
  /-- [s23] 원문: "분양전환 당시 원고의 배우자 소외인은 다른 아파트를 소유하고 있었으므로" -/
  f2 : w.ownedAtConv = some true
  /-- [s22] 원문: "구 임대주택법 제21조 제1항 제4호의 요건을 갖추면 이 사건 아파트를 우선 분양전환받을 수 있다" -/
  f3 : w.citedLaw = some .act2008
  /-- [s8] 원문: "공공건설임대주택인 이 사건 아파트" -/
  f4 : w.publicBuilt = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Governs w .act2008 → ¬ HomelessTrack w := by
  intro hg
  exact not_track_of_owned w hg (by decide) hf.f2

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    route := some .firstCome
    ownedAtConv := some true
    citedLaw := some .act2008
    publicBuilt := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2020다265129-2 — 보정용

법원의 결론: 결론을 내지 않았거나 규칙이 다루지 않는 결론이다
[s33] 원문: "환송 후 원심으로서는 이에 대하여 심리할 필요가 있다"

**미증명** (court_undetermined): 대법원은 '우선 분양전환이 이루어지지 않은 채 피고의 소유로 있다면'이라는 가정 아래 개정법 라목이 적용된다고 하고, 입주 시 주택소유기준을 충족하는지는 환송 뒤 심리하도록 했다. 임대차계약이 임차인 본인만 기준으로 했다는 것은 파기된 원심의 판단이어서 옮기지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "원고는 선착순의 방법으로 입주자로 선정되어" -/
  f1 : w.route = some .firstCome
  /-- [s8] 원문: "공공건설임대주택인 이 사건 아파트" -/
  f2 : w.publicBuilt = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    route := some .firstCome
    publicBuilt := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.RentalConversion.Cases.C2020Da265129
