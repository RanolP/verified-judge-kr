import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 부산고등법원 1993-11-10 선고 93노1044 (사문서위조)

원문: precedent-kr `형사/하급심/부산고등법원_1993-11-10_93노1044.md` (sha256 `fcd89509205d1a6d…`).
문장 대장: `docs/agg3/ledger/93노1044.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C93No1044

namespace I1

/-!
## 쟁점 93노1044-1 — hold-out(사후 검증)

법원의 결론: 액수나 죄수에 관한 그 밖의 판단만 했다
[s39] 원문: "위 각 공소사실에 관하여는 형사소송법 제327조 제5호에 의하여 공소를 기각하기로 한다"

**미증명** (court_undetermined): 고소취소로 공소를 기각하여 횡령죄의 성립과 이득액을 본안으로 판단하지 않았다. 원심의 유죄 인정은 파기되었고, 이 법원이 인정한 액수나 날짜가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "특경법 제3조 제1항 제2호에 각 해당하여" -/
  f1 : w.law = .property
  /-- [s18] 원문: "원심판시 제1.나. 사실(특경법위반(횡령)" -/
  f2 : w.base = some .embezzlement
  /-- [s3] 원문: "1993.7.9. 선고" -/
  f3 : w.lowerOn = some 19930709

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .property
    base := some .embezzlement
    lowerOn := some 19930709 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.AmountTier.Cases.C93No1044
