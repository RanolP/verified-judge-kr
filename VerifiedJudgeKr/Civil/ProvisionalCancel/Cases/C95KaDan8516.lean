import VerifiedJudgeKr.Civil.ProvisionalCancel.Rules

/-!
# 서울지법 북부지원 1995-10-16 선고 95카단8516 (가압류결정취소)

원문: precedent-kr `민사/하급심/서울지법 북부지원_1995-10-16_95카단8516.md` (sha256 `410e5a3da60d1a9f…`).
문장 대장: `docs/prov288/ledger/95카단8516.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ProvisionalCancel.Cases.C95KaDan8516

namespace I1

/-!
## 쟁점 95카단8516-1 — 검증용(사후 검증)

법원의 결론: 신청인이 든 취소사유가 없다
[s10] 원문: "위 부동산가압류결정의 취소를 구하는 이 사건 신청은 이유 없으므로"

이 판결이 스스로 세운 법리로 증명함: title_no_suit
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "제소기간 내에 그 본안의 소를 제기하지 않았다는 것을 원인으로 위 부동산가압류결정의 취소를 구하는 이 사건 신청" -/
  f1 : w.ground = some .order
  /-- [m1] 원문: "민사소송법 제705조" -/
  f2 : w.citedAct = some .procedure
  /-- [s9] 원문: "공정증서로 위 어음소지인에게 위 어음금의 지급을 지체할 때에는 즉시 강제집행을 받더라도 이의가 없음을 인낙하는 취지로 작성된 사실" -/
  f3 : w.suitState = some .titled

theorem holding (w : World) (hf : Findings w) : ¬ CancelGround w := by
  intro h
  simp only [CancelGround, hf.f1] at h
  rcases h with ⟨hn, _⟩ | ⟨_, _, h | h⟩
  · have := hn.1
    rw [hf.f2] at this
    cases this
  · simp [NoLiveSuit, hf.f3] at h
  · exact h.2 hf.f3

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := some .order
    citedAct := some .procedure
    suitState := some .titled }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ProvisionalCancel.Cases.C95KaDan8516
