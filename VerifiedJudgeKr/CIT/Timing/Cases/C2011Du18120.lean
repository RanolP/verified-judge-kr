import VerifiedJudgeKr.CIT.Timing.Rules

/-!
# 대법원 2013-12-26 선고 2011두18120 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2013-12-26_2011두18120.md` (sha256 `470230d04733e665…`).
문장 대장: `docs/cit40/ledger/2011두18120.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Timing.Cases.C2011Du18120

namespace I2

/-!
## 쟁점 2011두18120-2 — 보정용

법원의 결론: 처분(귀속 판단)이 위법하다
[s24] 원문: "위법하다고 본 부분은 정당한 것으로 수긍할 수 있고"

이 판결이 스스로 세운 법리로 증명함: postEvent
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s22] 원문: "법인세를 부과하고 소득금액변동통지를 한 것" -/
  f1 : w.disp = true
  /-- [s22] 원문: "수수료의 감액이 용역이 제공된 당해 사업연도에 이루어졌을" -/
  f2 : ∃ d, w.cancelled = some d
  /-- [s22] 원문: "이 사건 각 용역수수료" -/
  f3 : w.item = .service

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s22] 원문: "수수료의 감액이 용역이 제공된 당해 사업연도에 이루어졌을 뿐만 아니라, 용역계약의 내용과 수수료 감액의 경위 등에 비추어 감액에 사업상 정당한 사유도 있다고 인정" -/
  a1 : w.unrealized

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Struck w := by
  obtain ⟨c, hc⟩ := hf.f2
  exact Or.inl ⟨hf.f1, Or.inr ⟨⟨c, hc, ha.a1⟩, Or.inl (by simp [hf.f3])⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    disp := true
    item := .service
    cancelled := some 20021231 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2011두18120-3 — 보정용

법원의 결론: 결론을 내지 않았다
[s25] 원문: "필요한 심리를 다하지 아니함으로써 판결 결과에 영향을 미친 위법이 있고"

**미증명** (court_undetermined): 감액의 정당한 사유를 심리하라며 파기환송했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s23] 원문: "용역이 제공된 당해 사업연도의 익금에 산입하여 원고에게 법인세를 부과한 것" -/
  f1 : w.disp = true
  /-- [s23] 원문: "수수료의 감액이 용역이 제공된 당해 사업연도 경과 후에 이루어졌으므로" -/
  f2 : ∃ d, w.cancelled = some d

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    disp := true
    cancelled := some 20030101 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.CIT.Timing.Cases.C2011Du18120
