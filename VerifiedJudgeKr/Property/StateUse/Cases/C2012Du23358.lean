import VerifiedJudgeKr.Property.StateUse.Rules

/-!
# 대법원 2014-07-10 선고 2012두23358 (변상금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2014-07-10_2012두23358.md` (sha256 `1055266d652eaa60…`).
문장 대장: `docs/stateprop72/ledger/2012두23358.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Property.StateUse.Cases.C2012Du23358

namespace I1

/-!
## 쟁점 2012두23358-1 — 검증용(사후 검증)

법원의 결론: 부과한 자에게 부과 권한이 있다
[s16] 원문: "피고의 이 사건 처분은 권한이 있는 자에 의한 처분으로서 적법하다"

이 판결이 스스로 세운 법리로 증명함: rail_trustee
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 국유재산법(2011. 3. 30. 법률 제10485호로 개정되기 전의 것) 제72조 제1항" -/
  f1 : w.regime = .state
  /-- [s15] 원문: "행정재산인 이 사건 토지들" -/
  f2 : w.levier = some .entrustedAdmin
  /-- [s14] 원문: "국토해양부장관과 피고는 구 철도기본법 제23조 제4항에 따라 철도자산의 효율적이고 체계적인 관리를 위하여 국토해양부장관이 피고에게 이 사건 토지들을 비롯한 철도자산의 관리를 위탁하는 내용의 이 사건 관리위탁 계약(을 제1호증)을 체결한 사실" -/
  f3 : w.railTrust = true
  /-- [s14] 원문: "위 관리위탁 계약 제3조 제1항 카호에서 관리위탁 업무로서 국유재산법 제72조에 따른 변상금 징수 업무를 규정하고 있는 사실" -/
  f4 : w.trustCoversSurcharge = true

theorem holding (w : World) (hf : Findings w) : RailTrusteeAuthorized w := by
  exact ⟨hf.f1, hf.f2, hf.f3, hf.f4⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    regime := .state
    levier := some .entrustedAdmin
    railTrust := true
    trustCoversSurcharge := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Property.StateUse.Cases.C2012Du23358
