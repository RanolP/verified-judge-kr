import VerifiedJudgeKr.NTS.Substance.Rules

/-!
# 대법원 2015-11-26 선고 2013두25399 (종합소득세부과처분등취소)

원문: precedent-kr `세무/대법원/대법원_2015-11-26_2013두25399.md` (sha256 `dc78b7c0354c9e9f…`).
문장 대장: `docs/nts14/ledger/2013두25399.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Substance.Cases.C2013Du25399

namespace I1

/-!
## 쟁점 2013두25399-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s19] 원문: "추가로 심리하여 그에 따라 소득세법 또는 국제조세조정법에 따른 과세요건을 갖추었는지 등에 대한 심리·판단이 이루어져야 한다"

**미증명** (court_undetermined): 귀속은 판단했으나(세 요건 판단을 그대로 받으면 목표가 판단 묶음이 된다) 거주자 여부와 소득 존재를 심리하라며 처분의 당부는 정하지 않고 파기환송했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "특별한 물적 시설이나 고용된 직원이 존재하지 않으며" -/
  f1 : w.holderNoStaff = true
  /-- [s14] 원문: "그 자산관리를 원고 1에게 의존하였음에도" -/
  f2 : .behind ∈ w.managed
  /-- [s11] 원문: "2000. 5. 2." -/
  f3 : w.date = some 20000502

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s18] 원문: "그 명의의 재산을 지배·관리할 능력이 없을 뿐만 아니라" -/
  a1 : w.holderIncapable
  /-- [s18] 원문: "원고들이 그 지배권을 통하여 소외 3 회사의 의사결정과 자산관리를 하면서" -/
  a2 : w.behindControls
  /-- [s18] 원문: "조세회피의 목적에서 비롯된 것으로 볼 수 있으므로" -/
  a3 : w.avoidanceGap

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    managed := [.behind],
    holderNoStaff := true,
    date := some 20000502,
    holderIncapable := True,
    behindControls := True,
    avoidanceGap := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_, ?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Substance.Cases.C2013Du25399
