import VerifiedJudgeKr.Civil.RentalConversion.Rules

/-!
# 대법원 2023-02-23 선고 2020다239823 (수분양권자지위확인등)

원문: precedent-kr `민사/대법원/대법원_2023-02-23_2020다239823.md` (sha256 `eafe718169533a90…`).
원심: 서울고등법원 2020-05-21 선고 2019나2030431, precedent-kr `민사/하급심/서울고등법원_2020-05-21_2019나2030431.md` (sha256 `07ced0d5941e2d82…`).
제1심: 서울중앙지방법원 2019-06-13 선고 2018가합526024, precedent-kr `민사/하급심/서울중앙지방법원_2019-06-13_2018가합526024.md` (sha256 `91ce10896a0c48fd…`).
문장 대장: `docs/rent21/ledger/2020다239823.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RentalConversion.Cases.C2020Da239823

namespace I1

/-!
## 쟁점 2020다239823-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았거나 규칙이 다루지 않는 결론이다
[s29] 원문: "원고 3 등이 앞서 본 구 주택공급규칙 제10조 제6항이 정한 절차와 요건에 따라 입주자로 선정되었는지 여부를 가렸어야 했다"

**미증명** (court_undetermined): 대법원은 원고 3 등이 구 주택공급규칙 제10조 제6항에 따라 선정됐는지를 심리하지 않았다고 파기환송했을 뿐 자격이 있는지 결론을 내지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "공공건설임대주택인 이 사건 아파트" -/
  f1 : w.publicBuilt = some true
  /-- [s17] 원문: "피고는 2018. 3. 26. 광양시장으로부터 분양전환승인을 받았다" -/
  f2 : w.approvalDate = some 20180326
  /-- [s31] 원문: "구 임대주택법 제21조 제1항 제4호가 정한" -/
  f3 : w.basis = some (.cited .act2008)

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    publicBuilt := some true,
    approvalDate := some 20180326,
    basis := some (.cited .act2008) }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2020다239823-2 — 검증용(사후 검증)

법원의 결론: 우선 분양전환 대상자다
[s35] 원문: "위 원고들 등에 대한 우선 분양전환 자격을 인정한 결론은 정당한 것으로 수긍할 수 있고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "공공건설임대주택인 이 사건 아파트" -/
  f1 : w.publicBuilt = some true
  /-- [s17] 원문: "피고는 2018. 3. 26. 광양시장으로부터 분양전환승인을 받았다" -/
  f2 : w.approvalDate = some 20180326
  /-- [s34] 원문: "구 임대주택법 제21조 제1항 제1호에서 정한" -/
  f3 : w.basis = some (.cited .act2008)
  /-- [s14] 원문: "송보건설과 임대차계약을 체결하고 이 사건 아파트에 입주하였다" -/
  f4 : w.route ≠ some .assigned
  /-- [제1심 서울중앙지방법원 2019-06-13 선고 2018가합526024 · b83] 원문: "별지2 목록 ‘임대차개시일’란 기재 각 해당 일자 무렵부터 아래에서 인정하는 분양전환 당시인 2019. 2. 20.까지 같은 목록 ‘부동산의 표시(동-호수)’란 기재 각 세대에서 계속 거주한 사실"
  상급심이 수긍함: [s35] "위 원고들 등에 대한 우선 분양전환 자격을 인정한 결론은 정당한 것으로 수긍할 수 있고, 자유심증주의의 한계를 일탈하거나" -/
  f5 : w.resided = some true
  /-- [제1심 서울중앙지방법원 2019-06-13 선고 2018가합526024 · b83] 원문: "원고 1 등(선정자 9 제외) 및 이들의 전세대원들이 같은 목록 ‘임대차개시일’란 기재 각 해당 일자 무렵부터 분양전환 당시인 2019. 2. 20.까지 무주택자인 사실을 인정할 수 있다"
  상급심이 수긍함: [s35] "위 원고들 등에 대한 우선 분양전환 자격을 인정한 결론은 정당한 것으로 수긍할 수 있고, 자유심증주의의 한계를 일탈하거나" -/
  f6 : w.ownedAtStart = some false
  /-- [제1심 서울중앙지방법원 2019-06-13 선고 2018가합526024 · b83] 원문: "원고 1 등(선정자 9 제외) 및 이들의 전세대원들이 같은 목록 ‘임대차개시일’란 기재 각 해당 일자 무렵부터 분양전환 당시인 2019. 2. 20.까지 무주택자인 사실을 인정할 수 있다"
  상급심이 수긍함: [s35] "위 원고들 등에 대한 우선 분양전환 자격을 인정한 결론은 정당한 것으로 수긍할 수 있고, 자유심증주의의 한계를 일탈하거나" -/
  f7 : w.ownedBetween = some false
  /-- [제1심 서울중앙지방법원 2019-06-13 선고 2018가합526024 · b83] 원문: "원고 1 등(선정자 9 제외) 및 이들의 전세대원들이 같은 목록 ‘임대차개시일’란 기재 각 해당 일자 무렵부터 분양전환 당시인 2019. 2. 20.까지 무주택자인 사실을 인정할 수 있다"
  상급심이 수긍함: [s35] "위 원고들 등에 대한 우선 분양전환 자격을 인정한 결론은 정당한 것으로 수긍할 수 있고, 자유심증주의의 한계를 일탈하거나" -/
  f8 : w.ownedAtConv = some false

theorem holding (w : World) (hf : Findings w) : Governs w .act2008 ∧ Eligible w := by
  have hg : Governs w .act2008 := by simp [Governs, basisLaw, hf.f3]
  refine ⟨hg, hf.f1, Or.inr ⟨?_, Or.inl ⟨.act2008, hg, fun h => absurd h hf.f4, by simp [HouseholderReq], Or.inl ⟨hf.f5, Or.inl hf.f6, hf.f7, hf.f8⟩⟩⟩⟩
  rintro (h | h) <;> exact absurd (governs_unique w hg h) (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    publicBuilt := some true
    approvalDate := some 20180326
    basis := some (.cited .act2008)
    route := some .recruited
    resided := some true
    ownedAtStart := some false
    ownedBetween := some false
    ownedAtConv := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2020다239823-3 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았거나 규칙이 다루지 않는 결론이다
[s27] 원문: "공개모집절차 등을 거치지 않아도 된다는 예외를 인정할 수는 없다"

**미증명** (rule_gap): 대법원은 청약할 선순위자가 없을 것이 분명해도 공개모집절차를 생략한 선착순 선정은 인정되지 않는다고 결론을 냈다. 규칙은 선착순 경로인지를 사실(route)로만 받고 구 주택공급규칙이 정한 선정 절차와 그 예외를 담고 있지 않으며 이에 맞는 목표도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "공공건설임대주택인 이 사건 아파트" -/
  f1 : w.publicBuilt = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    publicBuilt := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Civil.RentalConversion.Cases.C2020Da239823
