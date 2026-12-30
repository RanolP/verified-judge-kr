import VerifiedJudgeKr.Civil.CorpNullity.Rules

/-!
# 서울동부지방법원 2011-04-20 선고 2010나3904 (어음금)

원문: precedent-kr `민사/하급심/서울동부지방법원_2011-04-20_2010나3904.md` (sha256 `fece8f36536f5ca3…`).
문장 대장: `docs/corpnull429/ledger/2010나3904.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CorpNullity.Cases.C2010Na3904

namespace I1

/-!
## 쟁점 2010나3904-1 — hold-out(사후 검증)

법원의 결론: 분할 전 채무를 갚을 책임이 없다
[s52] 원문: "원고의 위 주장은 나머지 점에 관하여 더 나아가 살펴 볼 필요 없이 이유 없다"

**미증명** (no_facts): 순환: 책임 제한이 서려면 원고가 회사가 알고 있는 채권자가 아니어야 하는데(¬ Known), 그것이 다툰 점에 대한 이 법원의 결론(s51, s52)이다. 상고심이 바로 그 판단을 파기했으므로 더욱 전제로 받을 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s27] 원문: "이를 피고와 분할합병하고" -/
  f1 : w.respondent = some .recipient
  /-- [s27] 원문: "분할합병계약을 승인하는 내용의 결의를 하였으며" -/
  f2 : w.route = some .resolution
  /-- [s27] 원문: "전기공사업, 전문소방시설공사업과 관련된 권리의무 이외에는 소외 회사와 피고는" -/
  f3 : w.clause = some .contributed
  /-- [s31] 원문: "분할합병공고를 하였으나" -/
  f4 : w.publicNotice = some true
  /-- [s31] 원문: "원고에 대하여 별도로 위와 같은 내용의 최고를 하지는 아니하였다" -/
  f5 : w.individualNotice = some false
  /-- [s32] 원문: "피고는 2007. 7. 12.에 위와 같은 분할합병에 관한 등기를 각 마쳤다" -/
  f6 : w.splitOn = some 20070712

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.route = some .resolution ∧ ClauseValid w ∧ w.publicNotice = some true := by
  exact ⟨hf.f2, Or.inl hf.f3, hf.f4⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    respondent := some .recipient
    route := some .resolution
    clause := some .contributed
    publicNotice := some true
    individualNotice := some false
    splitOn := some 20070712 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.CorpNullity.Cases.C2010Na3904
