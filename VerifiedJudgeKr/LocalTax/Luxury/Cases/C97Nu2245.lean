import VerifiedJudgeKr.LocalTax.Luxury.Rules

/-!
# 대법원 1999-09-03 선고 97누2245 (취득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1999-09-03_97누2245.md` (sha256 `c47c5a64ec0d9d58…`).
문장 대장: `docs/lux13/ledger/97누2245.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Luxury.Cases.C97Nu2245

namespace I3

/-!
## 쟁점 97누2245-3 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s24] 원문: "면밀히 따져보지 아니한 채, 일반적인 경우만을 예상하여 입목의 구입 및 식재비용이 취득세 중과의 대상에서 제외되어야 한다는 원고의 주장을 배척한 것은 결국 심리를 다하지 아니하였거나"

**미증명** (court_undetermined): 법원은 미등기 수목·임목의 구입·식재비용은 지목변경 간주취득의 과세표준으로 중과되지만(s22), 입목에관한법률에 따라 등기된 입목이면 골프장용 토지의 취득으로 중과할 수 없다는 법리(s23)만 밝히고, 이 사건 '입목'이 어느 쪽인지 원심이 심리하지 않았다며 파기환송했다(s24). 물건이 등기된 입목인지(object)가 정해지지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "원고에게 취득세 추징액을 금 5,960,539,700원으로 결정하여 원고에게 납부고지한 사실" -/
  f1 : w.tax = .acquisition
  /-- [s8] 원문: "원고의 위 골프장조성과 관련한 취득세 추징세액을 정밀조사하게 되었는데" -/
  f2 : w.ground = .golf
  /-- [s8] 원문: "1993. 6. 1. 회원제 골프장으로 등록하고 개장한 사실" -/
  f3 : w.memberCourse = true
  /-- [s8] 원문: "1993. 6. 1. 회원제 골프장으로 등록하고 개장한 사실" -/
  f4 : w.golfRegistered = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := .golf
    memberCourse := true
    golfRegistered := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.LocalTax.Luxury.Cases.C97Nu2245
