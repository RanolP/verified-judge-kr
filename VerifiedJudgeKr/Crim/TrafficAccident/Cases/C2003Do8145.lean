import VerifiedJudgeKr.Crim.TrafficAccident.Rules

/-!
# 대법원 2004-03-26 선고 2003도8145 (교통사고처리특례법위반)

원문: precedent-kr `형사/대법원/대법원_2004-03-26_2003도8145.md` (sha256 `ad78893fab3abf73…`).
문장 대장: `docs/traffic3/ledger/2003도8145.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.TrafficAccident.Cases.C2003Do8145

namespace I1

/-!
## 쟁점 2003도8145-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s13] 원문: "교통사고처리특례법상의 '중앙선침범사고'에 해당하지 않는다고 판단한 것은 심리를 다하지 아니하였거나 채증법칙을 위반하여 사실을 오인한 위법이 있다 할 것이므로"

**미증명** (court_undetermined): 대법원은 사고지점이 진행차선 안인지 반대차선 안인지, 침범 정도가 어떤지를 심리하지 않았다는 이유(심리미진·채증법칙 위반)로 파기환송했을 뿐, 중앙선 침범 사고에 해당하는지 결론을 내지 않았다. 원심의 사실인정(왼쪽 일부만 침범, 진행차로 안에서 충격)은 대법원이 수긍하지 않았으므로 전제로 쓸 수 없고, 대법원이 말한 침범 정도는 '가능성을 배제할 수 없다'는 것이어서 인정사실이 아니다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "교통사고처리특례법상의 '중앙선침범사고'에 해당하지 않는다고 판단한 것은" -/
  f1 : w.raised = some [.clause .centerline]
  /-- [s11] 원문: "피고인이 운행하던 택시" -/
  f2 : w.accusedDrove = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    raised := some [.clause .centerline] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.TrafficAccident.Cases.C2003Do8145
