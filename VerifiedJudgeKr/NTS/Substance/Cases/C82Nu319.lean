import VerifiedJudgeKr.NTS.Substance.Rules

/-!
# 대법원 1983-07-12 선고 82누319 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1983-07-12_82누319.md` (sha256 `77ce3f28ae7effdd…`).
문장 대장: `docs/nts14/ledger/82누319.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Substance.Cases.C82Nu319

namespace I1

/-!
## 쟁점 82누319-1 — hold-out(사후 검증)

법원의 결론: 과세처분이 위법하다
[s8] 원문: "원고에 대한 피고의 양도소득세 등 부과처분은 실질과세의 원칙에 위배된다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "원고 명의의 공유지분 4/11에 관하여" -/
  f1 : .holder ∈ w.titled
  /-- [s8] 원문: "위 교환계약에 따라 그들 앞으로 이전등기하기로 된 계쟁토지에 대한 원고 명의의 공유지분 4/11에 관하여 그들 앞으로의 이전등기를 거침이 없이 소외 1, 소외 6에게 각각 일부씩 양도한 후" -/
  f3 : .behind ∈ w.soldOwn
  /-- [s8] 원문: "1976.9월" -/
  f4 : w.date = some 19760901
  /-- [s8] 원문: "원고에 대한 피고의 양도소득세 등 부과처분" -/
  f5 : w.taxed = some .holder

theorem holding (w : World) (hf : Findings w) : TitledNonSellerNotTransferor w := by
  exact ⟨hf.f1, .ownSale hf.f3, hf.f5⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    titled := [.holder],
    date := some 19760901,
    taxed := some .holder,
    soldOwn := [.behind] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Substance.Cases.C82Nu319
