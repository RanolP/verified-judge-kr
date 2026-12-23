import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2008-04-17 선고 2006다35865 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2008-04-17_2006다35865.md` (sha256 `84d01d1b13df282e…`).
문장 대장: `docs/tort766/ledger/2006다35865.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2006Da35865

namespace I1

/-!
## 쟁점 2006다35865-1 — 보정용

법원의 결론: 시효가 완성되어 청구권이 소멸했다
[s10] 원문: "원심의 이러한 조치는 정당한 것으로 수긍이 가고"

**미증명** (no_facts): Lapsed w에는 권리행사일(w.claimDate)이 필요한데 판결문에 소 제기일 등 권리를 행사한 날을 적은 문장이 없다. 원심 판단을 소개한 s9도 '그로부터 3년이 경과함으로써'라고만 한다. 안 날(1995. 11. 20.경)부터 3년이 지난 시점에 단기 시효기간이 지났다는 것만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "이러한 피고의 불법행위로 인하여 재산상 손해 및 정신적 손해가 발생한다는 점" -/
  f1 : w.basis = .tort

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "원고들은 1995. 11. 20.경 피고가 부영아파트를 건축하였다는 점과 이러한 피고의 불법행위로 인하여 재산상 손해 및 정신적 손해가 발생한다는 점 등을 모두 알았다고 할 것이므로" -/
  a1 : ∃ k, w.knewOn k ∧ 19951101 ≤ k ∧ k ≤ 19951130

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ShortRunOut w 19981201 := by
  obtain ⟨k, hk, _, h2⟩ := ha.a1
  refine ⟨hf.f1, k, hk, ?_⟩
  exact Nat.lt_of_le_of_lt (Nat.add_le_add_right h2 _) (by decide)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    knewOn := fun d => d = 19951120 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩
  · simp [model, World.base]
  · exact ⟨19951120, by simp [model, World.base], by decide, by decide⟩

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.TortLimitation.Cases.C2006Da35865
