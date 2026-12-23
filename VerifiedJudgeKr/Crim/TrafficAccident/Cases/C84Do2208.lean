import VerifiedJudgeKr.Crim.TrafficAccident.Rules

/-!
# 대법원 1985-03-12 선고 84도2208 (교통사고처리특례법위반)

원문: precedent-kr `형사/대법원/대법원_1985-03-12_84도2208.md` (sha256 `796213dd601a7314…`).
문장 대장: `docs/traffic3/ledger/84도2208.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.TrafficAccident.Cases.C84Do2208

namespace I1

/-!
## 쟁점 84도2208-1 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s10] 원문: "교통사고처리특례법이 정하는 안전표지에 관한 법리를 오해하고 심리를 다하지 아니하였거나 채증법칙에 위반한 잘못을 저질렀다고 할 것이므로"

**미증명** (court_undetermined): 대법원은 정지선 표지(706번)가 일시정지를 내용으로 하는 안전표지가 아니라는 원심 해석에 근거가 없다고 했을 뿐, '횡단보도상의 안전표지 및 일시정지의무의 유무 등에 관하여 수긍할 수 있는 심리판단을 다하여야' 한다며 파기환송했다. 단서 제1호에 해당한다는 결론(안전표지 지시 위반, 직접 원인)은 내지 않았다. 대상 범죄(Covered)만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "이 사건 피해자를 충격하여 요치 약 16주간의 중상을 입힌 사실" -/
  f1 : w.charge = .injury
  /-- [s8] 원문: "피고인은 사고지점에 이르러 일시정지하지 아니한 채 시속 약 40킬로미터의 속도로 그대로 진행하다가 택시 앞 밤바로" -/
  f2 : w.accusedDrove = true
  /-- [s8] 원문: "피고인은 사고지점에 이르러 일시정지하지 아니한 채 시속 약 40킬로미터의 속도로 그대로 진행하다가 택시 앞 밤바로" -/
  f3 : w.whileDriving = true
  /-- [s8] 원문: "자전거를 타고 횡단보도를 횡단하는 이 사건 피해자" -/
  f4 : w.pedOnCrosswalk = true
  /-- [s8] 원문: "자전거를 타고 횡단보도를 횡단하는 이 사건 피해자" -/
  f5 : w.pedMode = .riding
  /-- [s8] 원문: "시속 약 40킬로미터의 속도로" -/
  f6 : w.speed = some 40
  /-- [s8] 원문: "일시정지를 내용으로 하는 안전표지의 지시에 위반하여 운전하였다고 할 수 없고 또한 자전거를 타고 가는 사람은 제차량의 운전자에 해당할 뿐 보행자로 볼 수는 없으므로 피고인이 횡단보도상에서의 보행자 보호의무를 위반하였다고 할 수도 없으므로" -/
  f7 : w.raised = some [.clause .sign, .clause .crosswalk]

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Covered w := by
  exact ⟨hf.f2, Or.inl hf.f3, Or.inl hf.f1⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    pedOnCrosswalk := true
    pedMode := .riding
    speed := some 40
    raised := some [.clause .sign, .clause .crosswalk] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.TrafficAccident.Cases.C84Do2208
