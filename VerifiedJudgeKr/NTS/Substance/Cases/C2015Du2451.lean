import VerifiedJudgeKr.NTS.Substance.Rules

/-!
# 대법원 2016-07-14 선고 2015두2451 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2016-07-14_2015두2451.md` (sha256 `32dc0dbd2506fc19…`).
문장 대장: `docs/nts14/ledger/2015두2451.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Substance.Cases.C2015Du2451

namespace I1

/-!
## 쟁점 2015두2451-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s22] 원문: "실질적인 귀속자 또는 그에 관한 한·영 조세조약 제10조 제2항의 수익적 소유자에 해당한다고 볼 여지가 충분하고"

**미증명** (court_undetermined): 수익적 소유자로 "볼 여지가 충분"하고 원심 이유만으로 단정할 수 없다며 파기환송했다. 옛 값(unlawful)과 다르게 결론 없음으로 적었다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "별도의 영업부서를 두지 아니한 채" -/
  f1 : .holder ∈ w.operated
  /-- [s17] 원문: "THUK의 자금이었다" -/
  f2 : .holder ∈ w.funded
  /-- [s16] 원문: "THUK의 이사회는 이 사건 합작계약의 체결 및 그에 따른 투자에 관하여 의사결정을 하였다" -/
  f3 : .holder ∈ w.managed
  /-- [s17] 원문: "2003. 8. 1." -/
  f4 : w.date = some 20030801

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    operated := [.holder],
    funded := [.holder],
    managed := [.holder],
    date := some 20030801 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Substance.Cases.C2015Du2451
