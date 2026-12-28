import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 대법원 2012-08-30 선고 2012도5220 (특정경제범죄가중처벌 등에 관한 법률 위반(횡령)(일부 인정된 죄명: 업무상 횡령)·특정경제범죄가중처벌 등에 관한 법률 위반(배임))

원문: precedent-kr `형사/대법원/대법원_2012-08-30_2012도5220.md` (sha256 `37fb00496652701a…`).
문장 대장: `docs/agg3/ledger/2012도5220.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C2012Do5220

namespace I1

/-!
## 쟁점 2012도5220-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s58] 원문: "더 심리하여 그 시가를 기준으로 업무상배임으로 인한 재산상 이익의 가액을 산정하였어야 하고"

**미증명** (court_undetermined): 표준감가상각잔존율로 낸 가액은 시가가 아니라고만 하고, 시가로 인정될 다른 가액이 있는지 더 심리하도록 환송했다. 산정할 수 없어 의율할 수 없다는 말(s58)은 검사의 증명이 부족할 때를 가정한 것이어서 not_aggravated로 읽지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s60] 원문: "특정경제범죄 가중처벌 등에 관한 법률 제3조 제1항 제2호를 적용한 제1심을 유지하였으니" -/
  f1 : w.law = .property
  /-- [s51] 원문: "그러한 행위가 업무상배임에 해당한다고 본 것은 수긍할 수 있으나" -/
  f2 : w.base = some .breach
  /-- [s4] 원문: "2012. 4. 19. 선고" -/
  f3 : w.lowerOn = some 20120419

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s51] 원문: "그러한 행위가 업무상배임에 해당한다고 본 것은 수긍할 수 있으나" -/
  a1 : w.baseCrime

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .property
    base := some .breach
    lowerOn := some 20120419
    baseCrime := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.AmountTier.Cases.C2012Do5220
