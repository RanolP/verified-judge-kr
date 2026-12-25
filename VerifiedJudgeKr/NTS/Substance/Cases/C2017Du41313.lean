import VerifiedJudgeKr.NTS.Substance.Rules

/-!
# 대법원 2022-08-25 선고 2017두41313 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2022-08-25_2017두41313.md` (sha256 `d06d0c26af57cd77…`).
문장 대장: `docs/nts14/ledger/2017두41313.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Substance.Cases.C2017Du41313

namespace I1

/-!
## 쟁점 2017두41313-1 — 검증용(사후 검증)

법원의 결론: 과세처분(또는 과세관청의 처리)이 적법하다
[s27] 원문: "원심의 판단에 상고이유 주장과 같이"

**미증명** (rule_gap): 거래가 조세를 부당하게 감소시키는 것인지(국세기본법 §14③)가 다툼이다. 그 부당성 판단을 받으면 곧 결론이고, 법리는 목적·경위·합리적 이유·시간 간격을 "종합"하라고만 한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "2008. 10. 8. 합병등기" -/
  f1 : w.date = some 20081008

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    date := some 20081008 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2017두41313-2 — 검증용(사후 검증)

법원의 결론: 과세처분(또는 과세관청의 처리)이 적법하다
[s31] 원문: "납세의무자가 원고라는 원심의 판단"

**미증명** (rule_gap): 상고심의 새 주장이라 적법한 상고이유가 아니라고 했고, 덧붙인 판단은 이유를 밝히지 않아 옮길 법리가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "원고는 2008. 10. 28." -/
  f1 : w.date = some 20081028
  /-- [s17] 원문: "매매잔금 121억 원을 지급받았다" -/
  f2 : .holder ∈ w.received

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    received := [.holder],
    date := some 20081028 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.Substance.Cases.C2017Du41313
