import VerifiedJudgeKr.Copyright.Rules

/-!
# 대법원 2013-08-23 선고 2011도1957 (저작권법 위반(인정된 죄명:저작권법 위반방조)·컴퓨터프로그램 보호법 위반(인정된 죄명:컴퓨터프로그램 보호법 위반방조))

원문: precedent-kr `형사/대법원/대법원_2013-08-23_2011도1957.md` (sha256 `c404ddb4d0b03da1…`).
문장 대장: `docs/copyright/ledger/2011도1957.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Copyright.Ledger.Cases.C2011Do1957

namespace I1

/-!
## 쟁점 2011도1957-1 — 보정용

법원의 결론: 공유 서비스 방조 유죄
[s10] 원문: "원심의 위와 같은 판단은 정당한 것으로 수긍할 수 있고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "사이트 이용자들에게 파일 업로드 및 다운로드, 컨텐츠 분류 및 검색 등의 서비스를 제공하고" -/
  f1 : w.providedSharingService
  /-- [s9] 원문: "위 사이트의 운영방식과 이용실태 등을 모두 인식하고 있었음에도" -/
  f2 : w.foresawInfringingUse
  /-- [s9] 원문: "저작재산권자의 동의를 얻지 않은 영화파일 및 복제된 컴퓨터프로그램들의 업로드 및 다운로드가 이루어진 사실" -/
  f3 : w.usersSharedWithoutLicense

theorem holding (w : World) (hf : Findings w) : AidingSharing w := by
  exact ⟨.sharingService hf.f1, hf.f2, hf.f3⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    providedSharingService := True
    foresawInfringingUse := True
    usersSharedWithoutLicense := True }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2011도1957-2 — 보정용

법원의 결론: 침해(유죄·책임 인정 방향)
[s21] 원문: "원심의 위와 같은 판단은 정당하고"

**미증명** (rule_gap): 제102조 책임 감면의 "필요한 노력"이 다툼이다. "기술적 보호조치 사실만으로는 … 다하였다고 보기 어렵"다는 것이 곧 결론이고 조치의 내용이 적혀 있지 않으며 감면 요건의 규칙이 없다.
-/

end I2

end VJK.Copyright.Ledger.Cases.C2011Do1957
