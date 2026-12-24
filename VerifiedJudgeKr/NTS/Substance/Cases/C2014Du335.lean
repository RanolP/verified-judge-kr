import VerifiedJudgeKr.NTS.Substance.Rules

/-!
# 대법원 2015-11-26 선고 2014두335 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2015-11-26_2014두335.md` (sha256 `240af3168e8f1c86…`).
문장 대장: `docs/nts14/ledger/2014두335.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Substance.Cases.C2014Du335

namespace I1

/-!
## 쟁점 2014두335-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s21] 원문: "심리·판단이 이루어져야 한다"

**미증명** (court_undetermined): 거주자 여부·거래의 국내/국제 구분을 심리하라며 파기환송했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "특별한 물적 시설이나 고용된 직원이 존재하지 않으며" -/
  f1 : w.holderNoStaff = true
  /-- [s14] 원문: "그 자산관리를 소외 1에게 의존하였음에도" -/
  f2 : .behind ∈ w.managed
  /-- [s11] 원문: "2000. 5. 2." -/
  f3 : w.date = some 20000502

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s20] 원문: "그 명의의 재산을 지배·관리할 능력이 없을 뿐만 아니라" -/
  a1 : w.holderIncapable
  /-- [s20] 원문: "소외 1과 소외 2가 그 지배권을 통하여 PGC의 의사결정과 자산관리를 하면서" -/
  a2 : w.behindControls
  /-- [s20] 원문: "조세회피의 목적에서 비롯되었다고 볼 수 있으므로" -/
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

end VJK.NTS.Substance.Cases.C2014Du335
