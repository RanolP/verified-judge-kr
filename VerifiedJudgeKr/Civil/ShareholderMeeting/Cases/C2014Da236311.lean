import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 2015-07-23 선고 2014다236311 (부당이득금[명목상 이사·감사 보수 사건])

원문: precedent-kr `민사/대법원/대법원_2015-07-23_2014다236311.md` (sha256 `0e94f13b647a406a…`).
문장 대장: `docs/shmeet376/ledger/2014다236311.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C2014Da236311

namespace I1

/-!
## 쟁점 2014다236311-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s9] 원문: "명목상 이사·감사도 상법 제388조, 제415조의 요건을 갖추었다면 다른 특별한 사정이 없는 한 회사에 대하여 보수청구권을 갖는다고 할 것인데"

**미증명** (court_undetermined): 직무를 수행하지 않았다는 이유만으로 보수청구권을 부정한 원심을 파기환송했다. 정관 규정이나 총회 결의로 보수가 정해졌는지(제388조의 요건)는 "갖추었다면"이라는 가정으로만 말했다. 명목상 이사·감사도 보수청구권을 가진다는 법리도 규칙에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "피고들은 대광의 이사 및 감사로 선임되어 그 등기를 마치고" -/
  f1 : w.office = some .director ∨ w.office = some .auditor

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    office := some .director }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ShareholderMeeting.Cases.C2014Da236311
