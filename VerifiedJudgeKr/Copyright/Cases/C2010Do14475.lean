import VerifiedJudgeKr.Copyright.Rules

/-!
# 대법원 2011-09-08 선고 2010도14475 (저작권법위반·저작권법위반방조)

원문: precedent-kr `형사/대법원/대법원_2011-09-08_2010도14475.md` (sha256 `a689834f89bd8bb9…`).
문장 대장: `docs/copyright/ledger/2010도14475.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Copyright.Ledger.Cases.C2010Do14475

namespace I1

/-!
## 쟁점 2010도14475-1 — 보정용

법원의 결론: 고소 있음(공소제기 유효)
[s11] 원문: "원심판단은 정당한 것으로 수긍이 되고"

**미증명** (rule_gap): 고소 없이 공소제기할 수 있는 "상습성"(제140조 단서)이 다툼이다. [s9]의 법리는 범행 횟수·수단·동기 등 제반 사정을 종합하는 것이어서 원자 사실에서 습벽을 끌어내는 규칙이 없고, "습벽이 있다"는 결론은 받지 않는다.
-/

end I1

namespace I2

/-!
## 쟁점 2010도14475-2 — 보정용

법원의 결론: 공유 서비스 방조 유죄
[s13] 원문: "저작권법위반방조의 점을 모두 유죄로 인정한 제1심판결을 그대로 유지한 것은 정당한 것으로 수긍할 수 있고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "위 웹사이트를 개설하여 약 11개월에 걸쳐 영업으로 이를 운영하고" -/
  f1 : w.providedSharingService
  /-- [s10] 원문: "피고인 1은 이러한 사정을 충분히 인식하고 있으면서" -/
  f2 : w.foresawInfringingUse
  /-- [s10] 원문: "회원들이 대부분 정당한 허락 없이 저작재산권의 대상인 디지털콘텐츠를 ‘○○○ 프로그램’을 통하여 공유" -/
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

end I2

end VJK.Copyright.Ledger.Cases.C2010Do14475
