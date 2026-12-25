import VerifiedJudgeKr.CIT.Donation.Rules

/-!
# 대법원 1986-09-09 선고 85누379 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1986-09-09_85누379.md` (sha256 `729102dff69e23ca…`).
문장 대장: `docs/cit25/ledger/85누379.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Donation.Cases.C85Nu379

namespace I1

/-!
## 쟁점 85누379-1 — hold-out(사후 검증)

법원의 결론: 처분이 그르다(쟁점 부분)
[s16] 원문: "원심의 위 사실인정과 판단은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "경기도에 각 기증하였는데" -/
  f1 : w.recipientIsGov = some true
  /-- [s13] 원문: "무상으로 판시와 같은 금액의 체육진흥성금" -/
  f2 : w.gratuitous = true

theorem holding (w : World) (hf : Findings w) : IsStatutory w := by
  exact ⟨hf.f1, hf.f2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    recipientIsGov := some true
    gratuitous := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Donation.Cases.C85Nu379
