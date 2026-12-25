import VerifiedJudgeKr.PIT.Unfair.Rules

/-!
# 대법원 2021-07-08 선고 2017두69977 (종합소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2021-07-08_2017두69977.md` (sha256 `b2b2ce62f944f273…`).
문장 대장: `docs/pit101/ledger/2017두69977.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Unfair.Cases.C2017Du69977

namespace I2

/-!
## 쟁점 2017두69977-2 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s26] 원문: "임대료 시가 등에 관한 법리를 오해함으로써 판결에 영향을 미친 잘못"

**미증명** (court_undetermined): 전대료를 곧바로 시가로 볼 수 없다며 파기환송했다. 시가가 정해지지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "소득세법 제41조 제1항" -/
  f1 : w.basis = .art41
  /-- [s9] 원문: "진미선개발에 이 사건 건물 전체를 보증금 59억 2,000만 원, 임대료 월 5,000만 원에 임대" -/
  f2 : w.deal = .provide
  /-- [s9] 원문: "임대료 월 5,000만 원" -/
  f3 : w.price = 50000000

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .art41
    deal := .provide
    price := 50000000 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.PIT.Unfair.Cases.C2017Du69977
