import VerifiedJudgeKr.Design.Rules

/-!
# 대법원 1992-04-28 선고 91후1731 (의장등록무효)

원문: precedent-kr `특허/대법원/대법원_1992-04-28_91후1731.md` (sha256 `73b9631f5f5402f3…`).
문장 대장: `docs/design33/ledger/91후1731.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Design.Cases.C91Hu1731

namespace I1

/-!
## 쟁점 91후1731-1 — 보정용

법원의 결론: 일사부재리에 걸리지 않는다
[s12] 원문: "거절사정에 대한 불복항고심판청구사건에 대한 파기환송의 심결에는 일사부재리의 효력이 인정되지 아니한다"

이 판결이 스스로 세운 법리로 증명함: res_judicata_kind
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "거절사정에 대한 불복항고심판청구사건에 대한 파기환송의 심결" -/
  f1 : w.priorFinal = some .refusalAppeal

theorem holding (w : World) (hf : Findings w) : ¬ ResJudicata w := by
  rintro ⟨h, _⟩
  simp [hf.f1] at h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    priorFinal := some .refusalAppeal }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 91후1731-2 — 보정용

법원의 결론: 등록요건을 갖추지 못했다(거절·무효 사유가 있다)
[s17] 원문: "양 의장은 전체적으로 관찰하여 보면 심미감에 있어서 서로 유사한 것으로 인정된다는 취지로 판단하였는 바 기록에 비추어 원심의 판단은 수긍이되고"

**미증명** (vocab_gap): 순환: 다툰 유사 여부의 결론(w.similar, s17)을 받아야만 선다. 게다가 인용의장이 공지된 것인지 선출원인지, 출원일과 공지일이 언제인지도 판결문에 없다.
-/

end I2

end VJK.Design.Cases.C91Hu1731
