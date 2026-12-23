import VerifiedJudgeKr.PIT.Farm.Rules

/-!
# 대법원 2004-12-09 선고 2003두4034 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2004-12-09_2003두4034.md` (sha256 `2f338398aab778c7…`).
문장 대장: `docs/farm69/ledger/2003두4034.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Farm.Cases.C2003Du4034

namespace I2

/-!
## 쟁점 2003두4034-2 — 보정용

법원의 결론: 비과세·감면 요건을 갖추지 못했다(제외 사유 해당 포함)
[s14] 원문: "판단한 것은 정당하고"

**미증명** (no_facts): 판결문에 이 사건 토지의 양도일과 토지가 양도일 현재 시 지역에 있었다는 구절이 없다(피고가 안산세무서장이라는 것에서 미루어 짐작하지 않았다). ZoneExcluded w는 양도일이 편입일(1992. 3. 11.)부터 1년(또는 3년)이 지난 뒤라는 것과 locale = city를 요구하므로 끌어낼 수 없다. 조감령의 편입 제외에는 단서(Relieved)가 없어 ¬ Relieved w는 문제되지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 조세감면규제법(1998. 12. 28. 법률 제5584호 조세특례제한법으로 전문 개정되기 전의 것) 제55조 제1항 제1호" -/
  f1 : w.basis = .rsta55
  /-- [m1] 원문: "구 조세감면규제법시행령(1994. 12. 31. 대통령령 제14477호로 개정되기 전의 것) 제54조 제1항 제1호" -/
  f2 : w.decreeBefore = some 14477
  /-- [s14] 원문: "이 사건 토지가 도시계획법에 의한 주거지역에 편입된 날은 ○○신도시 2단계건설사업 실시계획이 건설부장관에 의하여 승인, 고시된 1992. 3. 11.이라고 판단한 것은 정당하고" -/
  f3 : w.zonedOn = some 19920311

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ∀ t, w.transferDate = some t → w.locale = some .city → 19920311 + 10000 < t → ZoneExcluded w := by
  intro t ht hl hlt
  refine ⟨19920311, t, hf.f3, ht, ?_⟩
  simp only [hf.f1]
  exact ⟨hl, Or.inr ⟨hlt, Or.inl ⟨14477, hf.f2, by decide⟩⟩⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .rsta55
    decreeBefore := some 14477
    zonedOn := some 19920311 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2003두4034-3 — 보정용

법원의 결론: 비과세·감면 요건을 갖추지 못했다(제외 사유 해당 포함)
[s20] 원문: "원심의 위와 같은 인정 및 판단은 정당하고"

**미증명** (no_facts): 판결문에 이 사건 토지의 양도일과 토지가 양도일 현재 시 지역에 있었다는 구절이 없다(피고가 안산세무서장이라는 것에서 미루어 짐작하지 않았다). ZoneExcluded w는 양도일이 편입일(1992. 3. 11.)부터 1년(또는 3년)이 지난 뒤라는 것과 locale = city를 요구하므로 끌어낼 수 없다. 조감령의 편입 제외에는 단서(Relieved)가 없어 ¬ Relieved w는 문제되지 않는다. 이 쟁점에서 법원이 판단한 것(최초 부과처분이 1996. 1. 1. 전이어서 3년으로 늘린 개정 시행령이 적용되지 않고 1년 기준이 적용된다)은 부분 증명으로 옮겼다. 재처분일(2000. 3. 15.)과 당초 처분에 대한 청구기각판결 확정은 World에 필드가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 조세감면규제법(1998. 12. 28. 법률 제5584호 조세특례제한법으로 전문 개정되기 전의 것) 제55조 제1항 제1호" -/
  f1 : w.basis = .rsta55
  /-- [m1] 원문: "구 조세감면규제법시행령(1994. 12. 31. 대통령령 제14477호로 개정되기 전의 것) 제54조 제1항 제1호" -/
  f2 : w.decreeBefore = some 14477
  /-- [s14] 원문: "이 사건 토지가 도시계획법에 의한 주거지역에 편입된 날은 ○○신도시 2단계건설사업 실시계획이 건설부장관에 의하여 승인, 고시된 1992. 3. 11.이라고 판단한 것은 정당하고" -/
  f3 : w.zonedOn = some 19920311
  /-- [s18] 원문: "이 사건 토지의 양도에 대한 최초의 양도소득세 부과처분이 위 개정 시행령이 시행되기 전에 행해진 이 사건" -/
  f4 : ∃ a, w.firstAssessed = some a ∧ a < 19960101

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ∀ t, w.transferDate = some t → w.locale = some .city → 19920311 + 10000 < t → ZoneExcluded w := by
  intro t ht hl hlt
  refine ⟨19920311, t, hf.f3, ht, ?_⟩
  simp only [hf.f1]
  exact ⟨hl, Or.inr ⟨hlt, Or.inr hf.f4⟩⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .rsta55
    decreeBefore := some 14477
    zonedOn := some 19920311
    firstAssessed := some 19951231 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ⟨19951231, ?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.PIT.Farm.Cases.C2003Du4034
