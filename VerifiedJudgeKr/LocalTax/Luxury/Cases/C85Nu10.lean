import VerifiedJudgeKr.LocalTax.Luxury.Rules

/-!
# 대법원 1987-06-23 선고 85누10 (취득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1987-06-23_85누10.md` (sha256 `e4b85864a4b53070…`).
문장 대장: `docs/lux13/ledger/85누10.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Luxury.Cases.C85Nu10

namespace I2

/-!
## 쟁점 85누10-2 — hold-out(사후 검증)

법원의 결론: 중과한다(중과 처분이 적법하다)
[s16] 원문: "피고의 원고에 대한 이 사건 취득세의 중세율의 추징은 적법하다고 판단한 조처는 정당하고"

**미증명** (no_facts): 과세 물건이 토지라서 Heavy w(Entertainment)는 그 토지가 고급오락장용 건축물의 부속토지라는 판단(attachedLand)을 요구하는데, 판결문에는 그 판단을 말하는 구절이 없다. 판결문은 토지 위에 골프연습장을 설치·운영했다고만 적고 건축물을 말하지 않으며, '고급오락장이 되었다'는 것은 과세관청이 본 내용으로만 나온다. 나머지 요건(골프연습장의 호 해당, 사용, 취득세, 취득 후 2년 이내)은 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (10개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "(1984.12.24 법률 제3757호로 개정되기 전의 것) 제112조의2 제1항" -/
  f1 : w.lawBefore = some 3757
  /-- [m1] 원문: "구 지방세법시행령 (1984.12.31 대통령령 제11571호로 개정되기 전의 것) 제73조 제5항" -/
  f2 : w.decreeBefore = some 11571
  /-- [s11] 원문: "이 사건 취득세의 추징과세처분을 하였다는 것이니" -/
  f3 : w.tax = .acquisition
  /-- [s11] 원문: "원고는 1981.5.25. 이 사건 토지를 대금 286,125,000원에 경락취득하여" -/
  f4 : w.priorAcq = some 19810525
  /-- [s11] 원문: "1982.7.1. 골프연습장을 설치 운영함에 따라" -/
  f5 : w.date = some 19820701
  /-- [s11] 원문: "1982.7.1. 골프연습장을 설치 운영함에 따라" -/
  f6 : w.venue = .golfRange
  /-- [s11] 원문: "1982.7.1. 골프연습장을 설치 운영함에 따라" -/
  f7 : w.operating = true
  /-- [판결문 전체] 해당 표기가 없다. -/
  f8 : w.ruleBefore = none
  /-- [s11] 원문: "피고는 이 사건 토지가 그 취득 후 2년이내에 고급오락장이 되었다 하여" -/
  f9 : w.ground = .entertainment
  /-- [s11] 원문: "원고는 1981.5.25. 이 사건 토지를 대금 286,125,000원에 경락취득하여" -/
  f10 : w.object = .land

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : VenueListed w ∧ Used w ∧ w.tax = .acquisition ∧ ∃ a d, w.priorAcq = some a ∧ w.date = some d ∧ a ≤ d ∧ LawV w 0 3757 19750101 19850101 ∧ d ≤ a + 20000 := by
  refine ⟨Or.inr (Or.inr (.golfRange ⟨?_, ?_⟩ hf.f6)), Or.inl hf.f7, hf.f3, 19810525, 19820701, hf.f4, hf.f5, by decide, ?_, by decide⟩
  · simp [DecreeV, inForce, hf.f2]
  · simp [RuleV, inForce, hf.f8, hf.f5]
  · simp [LawV, inForce, hf.f1]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 3757
    decreeBefore := some 11571
    priorAcq := some 19810525
    date := some 19820701
    venue := .golfRange
    operating := true
    object := .land }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.LocalTax.Luxury.Cases.C85Nu10
