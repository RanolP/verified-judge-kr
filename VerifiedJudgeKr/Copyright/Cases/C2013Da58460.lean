import VerifiedJudgeKr.Copyright.Rules

/-!
# 대법원 2015-06-24 선고 2013다58460 (저작자확인·부당이득반환)

원문: precedent-kr `민사/대법원/대법원_2015-06-24_2013다58460_58477.md` (sha256 `331b9179fe97aff7…`).
문장 대장: `docs/copyright/ledger/2013다58460.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Copyright.Ledger.Cases.C2013Da58460

namespace I1

/-!
## 쟁점 2013다58460-1 — 검증용(사후 검증)

법원의 결론: 공동저작물이 아님(결합저작물)
[s12] 원문: "공동저작물이 아니라고 봄이 타당하다"

이 판결이 스스로 세운 법리로 증명함: lyrics_and_tune, separable_contributions
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "원고가 가사 부분을 새로이 창작하고, 소외 1과 소외 2(이하 ‘편곡자들’이라 한다)가 악곡 부분을 편곡함으로써 만들어진 것인 사실" -/
  f1 : w.lyricsAndTuneByDifferentPeople

theorem holding (w : World) (hf : Findings w) : NotJointWork w := by
  exact .lyricsAndTune hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lyricsAndTuneByDifferentPeople := True }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Copyright.Ledger.Cases.C2013Da58460
