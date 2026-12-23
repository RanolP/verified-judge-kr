import VerifiedJudgeKr.Gift.NomineeTrust.Rules

/-!
# 대법원 2019-07-11 선고 2016두46380 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2019-07-11_2016두46380.md` (sha256 `839c00cb3353666a…`).
문장 대장: `docs/gift45/ledger/2016두46380.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.NomineeTrust.Cases.C2016Du46380

namespace I1

/-!
## 쟁점 2016두46380-1 — 검증용(사후 검증)

법원의 결론: 증여의제가 성립한다(과세 적법)
[s18] 원문: "원심의 위와 같은 판단에 구 상증세법 제45조의2의 적용요건과 해석에 관한 법리를 오해한 잘못이 없다"

**미증명** (rule_gap): 이 쟁점은 조세회피 목적(단서 제1호)이다. 법원은 목적이 없었다는 점의 증명이 부족하다는 원심을 수긍했을 뿐(s17, s18) 목적이 있었다고 적극적으로 판단한 구절이 없어 w.avoidance를 전제로 받을 수 없고, 추정·증명책임 규칙은 Rules.lean에 명제로 옮겨져 있지 않아 ¬ NoAvoidance w를 끌어낼 수 없다. 본문 요건(Deemed w)도 이 사건 주식이 원고 이름으로 주주명부에 명의개서되었다는 구절이 없어('자신의 명의로 배정받았다'뿐) Recorded w가 나오지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "구 상속세 및 증여세법(2007. 12. 31. 법률 제8828호로 개정되기 전의 것, 이하 ‘구 상증세법’이라 한다) 제45조의2를 적용하여" -/
  f1 : w.lawBefore = some 8828
  /-- [s10] 원문: "18,000주(이하 ‘이 사건 주식’이라 한다)" -/
  f2 : w.asset = .share
  /-- [s10] 원문: "주주배정 방식으로 유상증자(이하 ‘이 사건 유상증자’라 한다)를 할 때, 원고는 그 지분비율인 30%에 상당하는 18,000주(이하 ‘이 사건 주식’이라 한다)를 주당 24,940원에 자신의 명의로 배정받았다" -/
  f3 : w.origin = .paidInIncrease

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s17] 원문: "소외 1이 원고 명의로 신주인수대금을 납입함으로써 이 사건 주식을 원고에게 명의신탁하였음을 전제로" -/
  a1 : w.ownerDiffers

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : Has w 4283 19910101 ∧ Target w ∧ NewTrust w ∧ w.ownerDiffers := by
  refine ⟨?_, ?_, Or.inr (Or.inl hf.f3), ha.a1⟩
  · simp [Has, hf.f1]
  · simp [Target, hf.f2]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 8828
    asset := .share
    origin := .paidInIncrease
    ownerDiffers := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.NomineeTrust.Cases.C2016Du46380
