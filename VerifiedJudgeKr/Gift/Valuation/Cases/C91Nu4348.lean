import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 1991-11-12 선고 91누4348 (증여세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1991-11-12_91누4348.md` (sha256 `85ed027f344b9dec…`).
문장 대장: `docs/inh60/ledger/91누4348.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C91Nu4348

namespace I1

/-!
## 쟁점 91누4348-1 — hold-out(사후 검증)

법원의 결론: 과세관청의 평가방법이 적법하다
[s9] 원문: "특정지역배율방법에 의하여 증여재산인 이 사건 토지의 가액을 평가하여 과세처분을 하였음은 적법하다고 판단한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: imposable_time
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세법(1988.12.26. 법률 제4022호로 개정되기 전의 것) 제34조의5,제9조 제2항" -/
  f1 : w.act = some .old
  /-- [s9] 원문: "원고들은 1988.4.8. 이 사건 토지를 증여받고도" -/
  f2 : w.cause = .gift
  /-- [s9] 원문: "증여재산인 이 사건 토지" -/
  f3 : w.asset = .land
  /-- [s9] 원문: "피고가 같은 법시행령 제5조 제2항 제1호 소정의 특정지역배율방법에 의하여 증여재산인 이 사건 토지의 가액을 평가하여 과세처분을 하였음" -/
  f4 : w.method = .supplementary
  /-- [s9] 원문: "원고들은 1988.4.8. 이 사건 토지를 증여받고도" -/
  f5 : w.baseDate = 19880408
  /-- [s9] 원문: "그 신고기간 내에 신고를 하지 아니한 사실" -/
  f6 : w.filedOn = none
  /-- [s9] 원문: "이 사건 토지의 소재지는 같은 해 9.21. 특정지역으로 고시된 사실" -/
  f7 : w.zoneNoticeOn = some 19880921
  /-- [s9] 원문: "피고가 같은 법시행령 제5조 제2항 제1호 소정의 특정지역배율방법에 의하여 증여재산인 이 사건 토지의 가액을 평가하여 과세처분" -/
  f8 : w.zoneRatioUsed = true

theorem holding (w : World) (hf : Findings w) : ZoneRatioTimely w := by
  refine ⟨⟨by simp [OldLaw, hf.f1], by rw [hf.f5]; decide, hf.f6⟩, hf.f8, _, hf.f7, fun d h _ => ?_⟩
  rw [hf.f5] at h
  exact Nat.le_of_lt (Nat.lt_trans (by decide) h)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .old
    cause := .gift
    baseDate := 19880408
    asset := .land
    method := .supplementary
    filedOn := none
    zoneNoticeOn := some 19880921
    zoneRatioUsed := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.Valuation.Cases.C91Nu4348
