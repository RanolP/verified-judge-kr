import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 2015-08-27 선고 2015다214202 (부당이득금)

원문: precedent-kr `민사/대법원/대법원_2015-08-27_2015다214202.md` (sha256 `feb380391e54d765…`).
문장 대장: `docs/shmeet376/ledger/2015다214202.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C2015Da214202

namespace I1

/-!
## 쟁점 2015다214202-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s13] 원문: "소극적인 직무 수행만을 사유로 보수청구권이 부정된다거나 그 보수에 관한 약정이 선량한 풍속 기타 사회질서에 반하는 법률행위에 해당한다고 볼 수 없다"

**미증명** (court_undetermined): 법원은 정관·사원총회(주주총회)에서 정한 요건에 따라 보수를 지급받은 것이라면 소극적 직무수행만으로 보수청구권이 부정되지 않는다고 조건부로 판단하고 파기환송했다. 그 요건(정관·총회 결의의 정함)을 갖추었는지는 판단하지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "피고들은 주주총회에서 선임되고 등기된 이사·감사로서" -/
  f1 : w.office = some .director ∨ w.office = some .auditor

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    office := some .director }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ShareholderMeeting.Cases.C2015Da214202
