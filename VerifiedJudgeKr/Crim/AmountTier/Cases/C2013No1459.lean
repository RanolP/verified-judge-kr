import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 서울고등법원 2013-08-22 선고 2013노1459 (특정경제범죄가중처벌등에관한법률위반(횡령)·특정경제범죄가중처벌등에관한법률위반(배임)·업무상횡령)

원문: precedent-kr `형사/하급심/서울고등법원_2013-08-22_2013노1459.md` (sha256 `eefcecf9ecca5a69…`).
문장 대장: `docs/agg3/ledger/2013노1459.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C2013No1459

namespace I1

/-!
## 쟁점 2013노1459-1 — 보정용

법원의 결론: 가중처벌 조항에 해당한다
[s67] 원문: "특정경제범죄 가중처벌 등에 관한 법률 제3조 제1항 제2호, 형법 제356조, 제355조 제2항(약속어음 발행 관련, 개인 대출금 보증 관련 및 소유권이전등기청구권 양도 관련 각 업무상배임의 점)"

**미증명** (no_facts): 약속어음 4장의 액면과 이 죄의 배임액을 이 판결문이 적지 않았다. 범죄사실 제1항은 제1심 판결의 기재를 인용할 뿐이고 그 판결문이 자료에 없다. s35는 어음으로 담보한 분할 지급액(2억 6,000만·6억·6억·9억 2,290만 원)만 말하고 어음의 액면이 그와 같다거나 그 합계가 이득액이라고 하지 않는다. 그 전부가 피고인의 개인채무인가가 다툰 점이기도 해서 합계를 이득액으로 적지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s67] 원문: "특정경제범죄 가중처벌 등에 관한 법률 제3조 제1항 제2호" -/
  f1 : w.law = .property
  /-- [s67] 원문: "각 업무상배임의 점" -/
  f2 : w.base = some .breach
  /-- [s5] 원문: "서울중앙지법 2013. 4. 12. 선고" -/
  f3 : w.lowerOn = some 20130412

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .property
    base := some .breach
    lowerOn := some 20130412 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2013노1459-2 — 보정용

법원의 결론: 가중처벌 조항에 해당한다
[s67] 원문: "특정경제범죄 가중처벌 등에 관한 법률 제3조 제1항 제2호, 형법 제356조, 제355조 제2항(약속어음 발행 관련, 개인 대출금 보증 관련 및 소유권이전등기청구권 양도 관련 각 업무상배임의 점)"

**미증명** (rule_gap): 다툰 점은 회사가 받은 19억 원을 배임액에서 빼는가이고, 법원은 그 돈이 소유권이전과 직접 결부된 것이라며 빼서 18억 8,980만 원으로 보았다. 규칙에는 처분과 직접 결부된 대가를 빼는 법리가 없고, 대가로 준 액수를 빼지 않으므로(no_deduction) 37억 8,980만 원이 되어 법원의 액수와 다르다. 어느 쪽이든 제2호여서 호만은 규칙으로도 나오지만, 법원이 정한 액수가 나오지 않으므로 증명으로 세지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s67] 원문: "특정경제범죄 가중처벌 등에 관한 법률 제3조 제1항 제2호" -/
  f1 : w.law = .property
  /-- [s67] 원문: "각 업무상배임의 점" -/
  f2 : w.base = some .breach
  /-- [s5] 원문: "서울중앙지법 2013. 4. 12. 선고" -/
  f3 : w.lowerOn = some 20130412
  /-- [s64] 원문: "분양가 37억 8,980만 원 상당의 도곡▽▽▽▽▽(동호수 생략)을 지급받기로 하였는데, 공소외 8이 30억 원의 상환을 요구하자 피고인은 공소외 1 회사의 이사이자 실질적으로 자금 및 경영을 총괄하는 업무에 종사하면서 법령과 정관에 따라 회사를 위하여 충실히 업무를 수행하고 회사의 재산을 보호할 임무가 있음에도 불구하고 공소외 2 주식회사에 대한 위 차용금 상환을 위해 2009. 12. 29.경 도곡▽▽▽▽▽(동호수 생략)을 공소외 2 주식회사에 넘겨주고 같은 달 31일경 공소외 2 주식회사 명의로 소유권이전등기를 마치도록 하고 차용금과의 차액인 19억 원을 공소외 1 회사가 지급받기로 하여" -/
  f4 : w.acts = [⟨.asset 3789800000, .self, none, some 1900000000, none⟩]
  /-- [s64] 원문: "2009. 12. 29.경 도곡▽▽▽▽▽(동호수 생략)을 공소외 2 주식회사에 넘겨주고 같은 달 31일경 공소외 2 주식회사 명의로 소유권이전등기를 마치도록" -/
  f5 : w.endedOn = some 20091231
  /-- [s81] 원문: "이와 단일죄의 관계에 있는" -/
  f6 : w.multi = some false
  /-- [s64] 원문: "피해자 공소외 1 회사에 같은 금액 상당의 재산상 손해를 가하였다" -/
  f7 : w.victimsDiffer = some false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Applies w 1889800000 (some ⟨2, 500000000, 1, 3⟩) ∧ Applies w 3789800000 (some ⟨2, 500000000, 1, 3⟩) := by
  simp only [Applies, hf.f1, hf.f3, hf.f5]
  exact ⟨⟨by decide, by decide⟩, ⟨by decide, by decide⟩⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .property
    base := some .breach
    lowerOn := some 20130412
    acts := [⟨.asset 3789800000, .self, none, some 1900000000, none⟩]
    endedOn := some 20091231
    multi := some false
    victimsDiffer := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2013노1459-3 — 보정용

법원의 결론: 가중처벌 조항에 해당한다
[s67] 원문: "특정경제범죄 가중처벌 등에 관한 법률 제3조 제1항 제2호, 형법 제356조, 제355조 제2항(약속어음 발행 관련, 개인 대출금 보증 관련 및 소유권이전등기청구권 양도 관련 각 업무상배임의 점)"

**미증명** (no_facts): 개인 대출금 보증 관련 배임은 범죄사실을 제1심 판결의 제4의 나.항 인용으로만 적어 보증액·일시가 판결문에 없다. 제2호를 적용했다는 법령 적용만 있다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s67] 원문: "특정경제범죄 가중처벌 등에 관한 법률 제3조 제1항 제2호" -/
  f1 : w.law = .property
  /-- [s67] 원문: "각 업무상배임의 점" -/
  f2 : w.base = some .breach
  /-- [s5] 원문: "서울중앙지법 2013. 4. 12. 선고" -/
  f3 : w.lowerOn = some 20130412

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .property
    base := some .breach
    lowerOn := some 20130412 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I3

end VJK.Crim.AmountTier.Cases.C2013No1459
