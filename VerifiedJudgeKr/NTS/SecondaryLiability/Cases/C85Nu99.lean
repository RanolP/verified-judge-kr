import VerifiedJudgeKr.NTS.SecondaryLiability.Rules

/-!
# 대법원 1985-07-09 선고 85누99 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1985-07-09_85누99.md` (sha256 `55182a277046852d…`).
문장 대장: `docs/nts39/ledger/85누99.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.SecondaryLiability.Cases.C85Nu99

namespace I1

/-!
## 쟁점 85누99-1 — hold-out(사후 검증)

법원의 결론: 제2차 납세의무를 지지 않는다
[s10] 원문: "국세기본법이 정하는 법인의 제2차 납세의무를 부담하는 과점주주에 해당한다고도 할 수 없으므로"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "원고는 위 소외 회사의 주주명부에 소유주식 200주의 주주로 등재되어 있고" -/
  f1 : w.role = .shareholder
  /-- [s9] 원문: "원고는 위 소외 회사의 주주명부에 소유주식 200주의 주주로 등재되어 있고" -/
  f2 : ∀ h, h ∈ w.holders → h.rel = .self → h.status = .registered
  /-- [s9] 원문: "이 사건 납세의무성립일 현재 그 발행주식 총 20,000주 중 원고가 200주" -/
  f3 : ∀ h, h ∈ w.holders → h.rel = .self → h.bp = 100

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "그 설립형식을 갖추기 위하여 주거지에서 농사를 짓고 있던 형인 원고를 그 설립발기인의 한 사람으로 하고 원고 이름으로 발행주식 중 200주를 인수하여 주주명부에 등재하고 소외 회사의 감사로 선임된 양 등기하였을 뿐 원고는 위 소외 회사의 주주나 감사로서의 권한을 행사하여 회사경영에 참여한 바가 없다" -/
  a1 : ∀ h, h ∈ w.holders → h.rel = .self → w.nominal h

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Liable39 w := by
  apply not_liable39_of_not_obligor
  exact not_obligor_of_not_majority w (by simp [hf.f1]) (not_majority_of_no_self w (fun x hx hs => ⟨hf.f2 x hx hs, ha.a1 x hx hs⟩))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    role := .shareholder
    holders := [{ rel := .self, bp := 100, status := .registered }]
    nominal := fun _ => True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.SecondaryLiability.Cases.C85Nu99
