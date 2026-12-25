import VerifiedJudgeKr.NTS.Substance.Rules

/-!
# 대법원 2019-04-11 선고 2016두59546 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2019-04-11_2016두59546.md` (sha256 `1500deb1d130fc80…`).
문장 대장: `docs/nts14/ledger/2016두59546.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Substance.Cases.C2016Du59546

namespace I1

/-!
## 쟁점 2016두59546-1 — 검증용(사후 검증)

법원의 결론: 과세처분이 위법하다
[s55] 원문: "증여세를 과세할 수 없다"

**미증명** (rule_gap): §2④(부당한 감소), §40①3(방법·이익의 유사), §42③(거래 관행상 정당한 사유)가 모두 다툼이고 목표는 세 판단의 묶음이 된다. 사업 목적·가격 결정·위험 감수 사실에서 각 판단을 끌어내는 일반 법리가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "2012. 10. 9." -/
  f1 : w.date = some 20121009
  /-- [s13] 원문: "1억 6,000만 원에 매수하였다" -/
  f2 : .holder ∈ w.funded

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    funded := [.holder],
    date := some 20121009 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Substance.Cases.C2016Du59546
