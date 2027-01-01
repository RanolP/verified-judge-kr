import VerifiedJudgeKr.CIT.Timing.Rules

/-!
# 대법원 2015-12-23 선고 2012두16299 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2015-12-23_2012두16299.md` (sha256 `b20d369738e82d95…`).
문장 대장: `docs/cit40/ledger/2012두16299.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Timing.Cases.C2012Du16299

namespace I1

/-!
## 쟁점 2012두16299-1 — 검증용(사후 검증)

법원의 결론: 처분(귀속 판단)이 적법하다
[s18] 원문: "법리를 오해하여 판결에 영향을 미친 위법이 있다"

이 판결이 스스로 세운 법리로 증명함: spcDividend
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "2001. 4. 1.부터 2002. 3. 31.까지인 원고의 2002 사업연도" -/
  f1 : w.yStart = some 20010401
  /-- [s8] 원문: "2001. 4. 1.부터 2002. 3. 31.까지인 원고의 2002 사업연도" -/
  f2 : w.yEnd = some 20020331
  /-- [s8] 원문: "원고의 2002 사업연도 중 한빛프라임유동화전문 유한회사가 원고에게 잉여금처분을 결의한 배당금" -/
  f3 : ∃ d, w.resolved = some d ∧ 20010401 ≤ d ∧ d ≤ 20020331
  /-- [s8] 원문: "잉여금처분을 결의한 배당금" -/
  f4 : w.item = Item.dividend
  /-- [s8] 원문: "원고의 2002 사업연도 익금에 산입되어야 한다고 보아" -/
  f5 : w.disp = true
  /-- [s8] 원문: "한빛프라임유동화전문 유한회사가" -/
  f6 : w.spcPayer = true
  /-- [s9] 원문: "자산유동화계획 및 정관상 선순위 및 후순위 유동화증권 원리금을 전부 상환한 이후에 비로소 구성원에 대한 배당금을 지급하도록 규정" -/
  f7 : w.payReserved = true
  /-- [s8] 원문: "원고에게 2002 사업연도 법인세를 부과" -/
  f8 : w.corpReceiver = true

theorem holding (w : World) (hf : Findings w) : ¬ w.specialReason → UpheldX w := by
  intro hx
  obtain ⟨d, hd, h1, h2⟩ := hf.f3
  exact Or.inl ⟨hf.f5, Or.inr (.spcDividend d hf.f4 hf.f6 hf.f7 hf.f8 hd ⟨_, _, hf.f1, hf.f2, h1, h2⟩ ⟨_, hf.f1, by decide⟩ ⟨_, hf.f1, by decide⟩ hx)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    yStart := some 20010401
    yEnd := some 20020331
    item := .dividend
    disp := true
    resolved := some 20010501
    spcPayer := true
    payReserved := true
    corpReceiver := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Timing.Cases.C2012Du16299
