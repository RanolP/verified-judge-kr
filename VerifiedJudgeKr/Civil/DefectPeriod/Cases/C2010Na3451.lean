import VerifiedJudgeKr.Civil.DefectPeriod.Rules

/-!
# 광주고등법원 2010-12-22 선고 2010나3451 (손해배상(기))

원문: precedent-kr `민사/하급심/광주고등법원_2010-12-22_2010나3451.md` (sha256 `615963710b941ece…`).
문장 대장: `docs/sale573/ledger/2010나3451.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.DefectPeriod.Cases.C2010Na3451

namespace I1

/-!
## 쟁점 2010나3451-1 — 보정용

법원의 결론: 기간의 도과나 검사·통지의 해태로 막히지 않는다(기간 안의 행사, 기간 규정의 부적용, 상계 허용 포함)
[s65] 원문: "권리를 행사하였다고 할 것이어서, 피고들의 본안전 항변은 이유 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s69] 원문: "목적물이 통상 갖출 것으로 기대되는 품질 내지 상태를 갖추지 못한 하자가 있는 경우에 해당한다고 할 것이고" -/
  f1 : w.basis = some .saleDefect
  /-- [s64] 원문: "위 내용증명우편에는 원고가 소외 회사 및 망인에게 이 사건 부동산에 매립되어 있는 폐기물을 제거해 줄 것을 요청하고, 소외 회사 및 망인이 적절한 조치를 취하지 않을 경우에는 손해배상을 청구하겠다는 취지의 내용이 기재되어 있는 사실은 앞서 본 바와 같고, 위 내용증명우편은 망인에게도 도달되었다고 추정되므로" -/
  f3 : w.demanded.by_ = some 20060831

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s34] 원문: "2006. 8. 초순경 이 사건 부동산 지하에 폐콘크리트 9.221t과 건설폐토석 1.680t(이하 ‘이 사건 폐기물’이라 한다)이 매립되어 있는 것을 발견하고, 2006. 8. 7.경 원고에게 그 사실을 통지하였다" -/
  a1 : w.knew.notBefore = some 20060801

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Timely w := by
  refine ⟨by simp [NoRuin, hf.f1], 20060801, 20060831, 6, ?_, by decide, Or.inl hf.f3, ?_, by decide⟩
  · simp [StartFrom, hf.f1, ha.a1]
  · simp [AtLeast, hf.f1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .saleDefect
    knew := ⟨some 20060801, none⟩
    demanded := ⟨none, some 20060831⟩ }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2010나3451-2 — 보정용

법원의 결론: 기간의 도과나 검사·통지의 해태로 막히지 않는다(기간 안의 행사, 기간 규정의 부적용, 상계 허용 포함)
[s84] 원문: "이 사건 매매에는 상인간의 매매에 관한"

**미증명** (vocab_gap): 다툼의 전부가 매수인(한국토지공사)이 상인인지다. 법원이 든 사실(설립 목적, 정부 전액 출자, 이익의 국고 귀속, 구조개혁 지원사업으로 한 매수)을 옮길 어휘가 없고, ¬ w.buyerMerchant를 전제로 받으면 순환이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s69] 원문: "목적물이 통상 갖출 것으로 기대되는 품질 내지 상태를 갖추지 못한 하자가 있는 경우에 해당한다고 할 것이고" -/
  f1 : w.basis = some .saleDefect

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .saleDefect }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2010나3451-3 — 보정용

법원의 결론: 담보책임을 물을 권리가 기간의 도과나 검사·통지의 해태로 막힌다
[s101] 원문: "원고의 하자담보책임에 기한 손해배상청구권은 이 사건 소 제기 이전에 이미 소멸시효 완성으로 소멸되었다"

**미증명** (no_facts): 인도받은 날의 인정이 없다. 이 판결은 매매계약 체결일부터 10년을 세었고, 규칙은 인도받은 때부터 센다(상고심 2011다10266도 원심의 기산점은 적절하지 않다고 했다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s69] 원문: "목적물이 통상 갖출 것으로 기대되는 품질 내지 상태를 갖추지 못한 하자가 있는 경우에 해당한다고 할 것이고" -/
  f1 : w.basis = some .saleDefect
  /-- [s101] 원문: "매매계약이 체결된 1998. 7. 21. 내지 8. 29.경" -/
  f2 : w.contracted = ⟨some 19980721, some 19980829⟩
  /-- [s64] 원문: "원고가 2006. 8. 17.과 2006. 8. 23. 및 2006. 8. 31. 총 3회에 걸쳐 소외 회사 및 망인에게 내용증명우편으로 이 사건 부동산의 하자와 관련한 통지를 한 사실, 위 내용증명우편에는 원고가 소외 회사 및 망인에게 이 사건 부동산에 매립되어 있는 폐기물을 제거해 줄 것을 요청하고" -/
  f3 : w.demanded.by_ = some 20060831
  /-- [s101] 원문: "2009. 8. 7.에서야 소외 회사 및 나머지 피고들에게 하자담보책임에 기한 손해배상으로서 원고가 이 사건 폐기물의 처리비용 상당액으로 삼성테스코에 지급한 금원을 지급하여 줄 것을 요구하며 이 사건 소를 제기하였음이 기록상 분명하므로" -/
  f4 : w.sued = onDay 20090807

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.contracted.by_ = some 19980829 ∧ w.sued.notBefore = some 20090807 ∧ Past 19980829 20090807 120 := by
  have _ := hf.f1
  have _ := hf.f3
  exact ⟨by simp [hf.f2], by simp [hf.f4, onDay], by decide⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .saleDefect
    contracted := ⟨some 19980721, some 19980829⟩
    demanded := ⟨none, some 20060831⟩
    sued := onDay 20090807 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Civil.DefectPeriod.Cases.C2010Na3451
