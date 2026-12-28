import VerifiedJudgeKr.Admin.PublicPension.Rules

/-!
# 대법원 2025-12-11 선고 2023두57807 (재직기간산입거부처분취소청구의소[사회복무요원 복무기간 중 구 병역법 제151조의 기간을 초과하는 부분에 대하여 공무원 재직기간 산입이 거부된 사건])

원문: precedent-kr `일반행정/대법원/대법원_2025-12-11_2023두57807.md` (sha256 `ce74514af7d649bf…`).
문장 대장: `docs/opens65/ledger/2023두57807.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.PublicPension.Cases.C2023Du57807

namespace I1

/-!
## 쟁점 2023두57807-1 — 보정용

법원의 결론: 문제된 기간 전부를 재직기간에 합산·산입할 수는 없다
[s41] 원문: "구 병역법 시행령 제151조의 기간을 상한으로 사회복무요원 복무기간을 공무원 재직기간에 산입하는 것에 합리적인 이유가 있다고 할 것이다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "사회복무요원으로 근무하였고" -/
  f1 : w.service = some .socialService
  /-- [s10] 원문: "2008. 8. 4.부터" -/
  f2 : w.periodFrom = some 20080804
  /-- [s10] 원문: "2010. 8. 28.까지" -/
  f3 : w.periodTo = some 20100828

theorem holding (w : World) (hf : Findings w) : ¬ Counted w := by
  simp [Counted, SocialServiceCounted, hf.f1, hf.f2, hf.f3]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    service := some .socialService
    periodFrom := some 20080804
    periodTo := some 20100828 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.PublicPension.Cases.C2023Du57807
