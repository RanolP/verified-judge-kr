import VerifiedJudgeKr.Labor.CollectiveAgreement.Rules

/-!
# 대법원 2001-10-25 선고 99도4837 (업무방해)

원문: precedent-kr `형사/대법원/대법원_2001-10-25_99도4837.md` (sha256 `db017e839b341d8c…`).
문장 대장: `docs/cba32/ledger/99도4837.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.CollectiveAgreement.Cases.C99Do4837

namespace I1

/-!
## 쟁점 99도4837-1 — 보정용

법원의 결론: 쟁의행위가 찬반투표·조정 절차의 흠으로 정당성을 잃는다
[s16] 원문: "쟁의행위의 정당성과 노동조정법 제41조 제1항의 해석에 관한 위에서 본 법리와 대법원판례들의 취지를 오해한 나머지 판결의 결과에 영향을 끼친 위법이 있으므로"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "조합원의 직접·비밀·무기명 투표에 의한 조합원 과반수의 찬성결정 절차를 거치지 아니하고 파업에 나아간 사실" -/
  f1 : w.voteHeld = some false

theorem holding (w : World) (hf : Findings w) : VoteDefect w := by
  exact Or.inl hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    voteHeld := some false }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.CollectiveAgreement.Cases.C99Do4837
