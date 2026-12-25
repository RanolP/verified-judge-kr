import VerifiedJudgeKr.NTS.Substance.Rules

/-!
# 대법원 2017-12-22 선고 2017두57516 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2017-12-22_2017두57516.md` (sha256 `0d0f272b4640318d…`).
문장 대장: `docs/nts14/ledger/2017두57516.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Substance.Cases.C2017Du57516

namespace I1

/-!
## 쟁점 2017두57516-1 — 검증용(사후 검증)

법원의 결론: 과세처분이 위법하다
[s20] 원문: "원심의 판단에 상고이유 주장과 같이"

**미증명** (rule_gap): 거래가 조세를 부당하게 감소시키는 것인지(국세기본법 §14③)가 다툼이다. 그 부당성 판단을 받으면 곧 결론이고, 법리는 목적·경위·합리적 이유·시간 간격을 "종합"하라고만 한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "그 유상증자 주식을 전부 인수하였다" -/
  f1 : .third ∈ w.funded
  /-- [s13] 원문: "금융기관 대출" -/
  f2 : .holder ∈ w.operated

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    funded := [.third],
    operated := [.holder] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Substance.Cases.C2017Du57516
