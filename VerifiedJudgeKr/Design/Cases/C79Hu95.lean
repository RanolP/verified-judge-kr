import VerifiedJudgeKr.Design.Rules

/-!
# 대법원 1980-09-30 선고 79후95 (의장등록무효)

원문: precedent-kr `특허/대법원/대법원_1980-09-30_79후95.md` (sha256 `6ac24eb53f479da1…`).
문장 대장: `docs/design33/ledger/79후95.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Design.Cases.C79Hu95

namespace I1

/-!
## 쟁점 79후95-1 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s19] 원문: "위 특별사정의 유무를 가리지 아니한 심리 미진으로"

**미증명** (court_undetermined): 다투지 않기로 한 합의는 분명하다고 인정했으나, 합의의 효력이 소멸했다는 등의 특별한 사정이 있는지는 가리지 않았다며 파기환송했다. 특별한 사정이 있어야만 무효심판을 청구할 수 있다는 데까지만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "금후 다투지 아니하고 또한 위와 같은 심판청구를 다시 제기하지 아니한다고 합의하였음이 분명하고" -/
  f1 : w.noContestPact = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Standing w → w.pactException := by
  intro h
  rcases h.2.2 with h | h
  · exact absurd hf.f1 h
  · exact h

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    noContestPact := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Design.Cases.C79Hu95
