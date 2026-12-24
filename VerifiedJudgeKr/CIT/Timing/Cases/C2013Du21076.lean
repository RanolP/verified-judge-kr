import VerifiedJudgeKr.CIT.Timing.Rules

/-!
# 대법원 2014-05-16 선고 2013두21076 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2014-05-16_2013두21076.md` (sha256 `fb1393e56ff36410…`).
문장 대장: `docs/cit40/ledger/2013두21076.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Timing.Cases.C2013Du21076

namespace I1

/-!
## 쟁점 2013두21076-1 — 보정용

법원의 결론: 처분(귀속 판단)이 적법하다
[s10] 원문: "원심의 위와 같은 판단은 정당한 것으로 수긍할 수 있고"

**미증명** (no_facts): 채권 매각대금을 받은(권리를 취득한) 날이 없다. 2001. 8. 31.에 일부를 보유했다는 사실만 있다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "2001. 6. 10.∼2001. 8. 31." -/
  f1 : w.yStart = some 20010610
  /-- [s9] 원문: "2001. 6. 10.∼2001. 8. 31." -/
  f2 : w.yEnd = some 20010831
  /-- [s9] 원문: "익금에 산입하여 법인세를 부과한 이 사건 제1부과처분" -/
  f3 : w.disp = true
  /-- [s9] 원문: "매각하여 받은 대금 41,000,000,000원" -/
  f4 : w.item = .claim

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    yStart := some 20010610
    yEnd := some 20010831
    disp := true
    item := .claim }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2013두21076-2 — 보정용

법원의 결론: 처분(귀속 판단)이 적법하다
[s13] 원문: "원심의 위와 같은 판단은 정당한 것으로 수긍할 수 있고"

**미증명** (no_facts): 채권을 취득한 날이 적혀 있지 않고(종료일 당시 보유), 법률상 제한이 없다는 판단도 따로 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "2001. 12. 1.∼2002. 11. 30." -/
  f1 : w.yStart = some 20011201
  /-- [s12] 원문: "2001. 12. 1.∼2002. 11. 30." -/
  f2 : w.yEnd = some 20021130
  /-- [s12] 원문: "익금에 산입하여 법인세를 부과한 이 사건 제2부과처분" -/
  f3 : w.disp = true
  /-- [s12] 원문: "손해배상채권 또는 부당이득반환채권을 취득하여" -/
  f4 : w.item = .claim

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    yStart := some 20011201
    yEnd := some 20021130
    disp := true
    item := .claim }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I4

/-!
## 쟁점 2013두21076-4 — 보정용

법원의 결론: 처분(귀속 판단)이 위법하다
[s21] 원문: "원심의 위와 같은 판단은 정당한 것으로 수긍할 수 있고"

이 판결이 스스로 세운 법리로 증명함: recovery
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "2002. 12. 1.∼2003. 2. 28." -/
  f1 : w.yStart = some 20021201
  /-- [s20] 원문: "2002. 12. 1.∼2003. 2. 28." -/
  f2 : w.yEnd = some 20030228
  /-- [s20] 원문: "귀속됨을 전제로 한 이 사건 제3부과처분" -/
  f3 : w.disp = true
  /-- [s20] 원문: "매매계약은 통모에 의한 가장행위로서 무효인데" -/
  f4 : w.item = .recovery
  /-- [s20] 원문: "소외 10이 소외 9 회사 채권을 회수한 2003. 5. 23." -/
  f5 : w.received = some 20030523

theorem holding (w : World) (hf : Findings w) : Struck w := by
  refine Or.inl ⟨hf.f3, Or.inl ⟨20030523, Ref.recovery _ hf.f4 hf.f5, Or.inr ⟨_, hf.f2, by decide⟩⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    yStart := some 20021201
    yEnd := some 20030228
    disp := true
    item := .recovery
    received := some 20030523 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I4

namespace I5

/-!
## 쟁점 2013두21076-5 — 보정용

법원의 결론: 처분(귀속 판단)이 위법하다
[s21] 원문: "원심의 위와 같은 판단은 정당한 것으로 수긍할 수 있고"

이 판결이 스스로 세운 법리로 증명함: recovery
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "2003. 6. 1.∼2003. 8. 31." -/
  f1 : w.yStart = some 20030601
  /-- [s17] 원문: "2003. 6. 1.∼2003. 8. 31." -/
  f2 : w.yEnd = some 20030831
  /-- [s20] 원문: "귀속됨을 전제로 한 이 사건 제6부과처분" -/
  f3 : w.disp = true
  /-- [s20] 원문: "가장행위이거나 반사회적인 법률행위로서 무효이므로 소외 7 회사 채권의 회수이익" -/
  f4 : w.item = .recovery
  /-- [s20] 원문: "소외 8 회사가 소외 7 회사 채권을 회수한 2003. 9. 8." -/
  f5 : w.received = some 20030908

theorem holding (w : World) (hf : Findings w) : Struck w := by
  refine Or.inl ⟨hf.f3, Or.inl ⟨20030908, Ref.recovery _ hf.f4 hf.f5, Or.inr ⟨_, hf.f2, by decide⟩⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    yStart := some 20030601
    yEnd := some 20030831
    disp := true
    item := .recovery
    received := some 20030908 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I5

end VJK.CIT.Timing.Cases.C2013Du21076
