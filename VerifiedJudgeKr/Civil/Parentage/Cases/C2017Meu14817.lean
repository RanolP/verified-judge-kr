import VerifiedJudgeKr.Civil.Parentage.Rules

/-!
# 대법원 2021-12-30 선고 2017므14817 (친생자관계존재확인)

원문: precedent-kr `가사/대법원/대법원_2021-12-30_2017므14817.md` (sha256 `721a183b3a35b985…`).
문장 대장: `docs/parent847/ledger/2017므14817.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Parentage.Cases.C2017Meu14817

namespace I1

/-!
## 쟁점 2017므14817-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s14] 원문: "석명권을 행사하는 등의 조치를 취하지 아니한 채 이 사건 소를 각하하였다"

**미증명** (court_undetermined): 법원은 혼인외 출생자가 존재확인을 구하는 것은 그 자체로 부적법하다고 하면서도, 원고의 진정한 의사가 인지청구일 여지가 있어 석명하지 않고 각하한 것은 잘못이라며 파기환송했다. 소가 적법한지, 인지청구로 바꾸었을 때 기간을 지켰는지는 결론을 내지 않았다. 석명의무와 소 변경 때 처음 소를 낸 때를 기준으로 기간을 보는 법리는 규칙에도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "원고의 청구취지는 원고와 망인 사이에 친생자관계가 존재한다는 확인을 구한다는 것" -/
  f1 : w.suit = some .parentage
  /-- [s11] 원문: "원고가 망인의 혼인외 출생자로서 법률상 부자관계의 성립을 주장하면서 인지청구가 아니라 친생자관계존재확인을 구하는 것" -/
  f2 : w.outOfWedlockFather = true
  /-- [s11] 원문: "원고가 망인의 혼인외 출생자로서 법률상 부자관계의 성립을 주장하면서" -/
  f3 : w.plaintiff = some .child

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    suit := some .parentage
    outOfWedlockFather := true
    plaintiff := some .child }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Parentage.Cases.C2017Meu14817
