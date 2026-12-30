import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 서울고등법원 2007-09-06 선고 2007노586 (특정경제범죄가중처벌등에관한법률위반(횡령)·특정경제범죄가중처벌등에관한법률위반(배임)·업무상배임·뇌물공여{인정된죄명:특정경제범죄가중처벌등에관한법률위반(증재)})

원문: precedent-kr `형사/하급심/서울고등법원_2007-09-06_2007노586.md` (sha256 `05b1aa9a07c4640b…`).
문장 대장: `docs/agg3/ledger/2007노586.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C2007No586

namespace I1

/-!
## 쟁점 2007노586-1 — 보정용

법원의 결론: 가중처벌 조항에 해당한다
[s181] 원문: "각 특정경제범죄 가중처벌 등에 관한 법률 제3조 제1항 제1호, 형법 제356조, 제355조 제2항, 제30조(원심 판시 제2의 가. 및 나., 원심 판시 제3의 가."

**미증명** (no_facts): 유상증자 참여액(손해액)이 전체로도 피해 회사별로도 이 판결문에 적혀 있지 않다. 어느 회사에 대한 죄가 제1호에 드는지 정할 금액이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s181] 원문: "각 특정경제범죄 가중처벌 등에 관한 법률 제3조 제1항 제1호, 형법 제356조, 제355조 제2항, 제30조(원심 판시 제2의 가. 및 나., 원심 판시 제3의 가." -/
  f1 : w.law = .property
  /-- [s181] 원문: "각 특정경제범죄 가중처벌 등에 관한 법률 제3조 제1항 제1호, 형법 제356조, 제355조 제2항, 제30조(원심 판시 제2의 가. 및 나., 원심 판시 제3의 가." -/
  f2 : w.base = some .breach
  /-- [s200] 원문: "현대그룹 계열사들에게 손실을 입히면서까지 현대우주항공 유상증자에 참여케 하였던" -/
  f3 : w.victimsDiffer = some true
  /-- [s5] 원문: "2007. 2. 5. 선고" -/
  f4 : w.lowerOn = some 20070205

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s90] 원문: "피고인들의 고의 및 공모관계는 충분히 인정될 수 있어" -/
  a1 : w.baseCrime

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .property
    base := some .breach
    lowerOn := some 20070205
    victimsDiffer := some true
    baseCrime := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2007노586-2 — 보정용

법원의 결론: 가중처벌 조항에 해당한다
[s181] 원문: "각 특정경제범죄 가중처벌 등에 관한 법률 제3조 제1항 제1호, 형법 제356조, 제355조 제2항, 제30조(원심 판시 제2의 가. 및 나., 원심 판시 제3의 가."

**미증명** (no_facts): 유상증자 참여액(손해액)과 피해 회사별 액수를 말한 구절이 없다. 본죄의 성립도 다툰 점이라 전제로 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s181] 원문: "각 특정경제범죄 가중처벌 등에 관한 법률 제3조 제1항 제1호, 형법 제356조, 제355조 제2항, 제30조(원심 판시 제2의 가. 및 나., 원심 판시 제3의 가." -/
  f1 : w.law = .property
  /-- [s181] 원문: "각 특정경제범죄 가중처벌 등에 관한 법률 제3조 제1항 제1호, 형법 제356조, 제355조 제2항, 제30조(원심 판시 제2의 가. 및 나., 원심 판시 제3의 가." -/
  f2 : w.base = some .breach
  /-- [s95] 원문: "유상증자실시 전일인 1999. 12. 28." -/
  f3 : w.endedOn = some 19991229
  /-- [s5] 원문: "2007. 2. 5. 선고" -/
  f4 : w.lowerOn = some 20070205

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .property
    base := some .breach
    lowerOn := some 20070205
    endedOn := some 19991229 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2007노586-3 — 보정용

법원의 결론: 가중처벌 조항에 해당한다
[s181] 원문: "특정경제범죄 가중처벌 등에 관한 법률 제3조 제1항 제2호, 형법 제356조, 제355조 제1항, 제30조(원심 판시 제1의 다. 및 원심 판시 제3의 나."

**미증명** (no_facts): 횡령한 자금은 696,387달러로만 적혀 있고(s107) 원화 환산액이나 환율, 횡령한 날을 말한 구절이 없다. 원화 액수를 짐작해 적지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s181] 원문: "특정경제범죄 가중처벌 등에 관한 법률 제3조 제1항 제2호, 형법 제356조, 제355조 제1항, 제30조(원심 판시 제1의 다. 및 원심 판시 제3의 나." -/
  f1 : w.law = .property
  /-- [s181] 원문: "특정경제범죄 가중처벌 등에 관한 법률 제3조 제1항 제2호, 형법 제356조, 제355조 제1항, 제30조(원심 판시 제1의 다. 및 원심 판시 제3의 나." -/
  f2 : w.base = some .embezzlement
  /-- [s5] 원문: "2007. 2. 5. 선고" -/
  f3 : w.lowerOn = some 20070205

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s113] 원문: "위 피고인의 관련 주장도 이유 없다" -/
  a1 : w.baseCrime

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .property
    base := some .embezzlement
    lowerOn := some 20070205
    baseCrime := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I3

namespace I4

/-!
## 쟁점 2007노586-4 — 보정용

법원의 결론: 가중처벌 조항에 해당한다
[s181] 원문: "각 특정경제범죄 가중처벌 등에 관한 법률 제3조 제1항 제1호, 형법 제356조, 제355조 제1항, 제30조(원심 판시 제1의 가. 및 나., 원심 판시 제3의 다."

**미증명** (no_facts): 송금한 이익금의 액수와 송금한 날을 말한 구절이 없다. 3,000만 달러(s120)는 펀드에 투자한 돈이지 횡령액이 아니다. 본죄의 성립도 다툰 점이라 전제로 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s181] 원문: "각 특정경제범죄 가중처벌 등에 관한 법률 제3조 제1항 제1호, 형법 제356조, 제355조 제1항, 제30조(원심 판시 제1의 가. 및 나., 원심 판시 제3의 다." -/
  f1 : w.law = .property
  /-- [s181] 원문: "각 특정경제범죄 가중처벌 등에 관한 법률 제3조 제1항 제1호, 형법 제356조, 제355조 제1항, 제30조(원심 판시 제1의 가. 및 나., 원심 판시 제3의 다." -/
  f2 : w.base = some .embezzlement
  /-- [s5] 원문: "2007. 2. 5. 선고" -/
  f3 : w.lowerOn = some 20070205

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .property
    base := some .embezzlement
    lowerOn := some 20070205 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I4

end VJK.Crim.AmountTier.Cases.C2007No586
