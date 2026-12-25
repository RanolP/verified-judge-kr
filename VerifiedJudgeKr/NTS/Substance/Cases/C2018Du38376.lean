import VerifiedJudgeKr.NTS.Substance.Rules

/-!
# 대법원 2018-11-29 선고 2018두38376 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2018-11-29_2018두38376.md` (sha256 `d740641f9c82ba19…`).
문장 대장: `docs/nts14/ledger/2018두38376.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Substance.Cases.C2018Du38376

namespace I1

/-!
## 쟁점 2018두38376-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s37] 원문: "수익적 소유자에 해당한다고 볼 여지가 충분하다"

**미증명** (court_undetermined): 수익적 소유자로 "볼 여지가 충분"하다고만 하고 파기환송했다. §14① 괴리 부정(s41) 판단은 다툼 자체다. 옛 값(unlawful)과 다르게 결론 없음으로 적었다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "2006. 9. 20." -/
  f1 : w.date = some 20060920
  /-- [s27] 원문: "모두 실질적으로 수행하였다" -/
  f2 : .holder ∈ w.operated
  /-- [s30] 원문: "주주로서의 권한을 스스로 행사하였다" -/
  f3 : .holder ∈ w.managed

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    operated := [.holder],
    managed := [.holder],
    date := some 20060920 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Substance.Cases.C2018Du38376
