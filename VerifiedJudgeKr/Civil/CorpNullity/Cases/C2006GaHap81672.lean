import VerifiedJudgeKr.Civil.CorpNullity.Rules

/-!
# 서울중앙지방법원 2007-09-13 선고 2006가합81672 (대여금)

원문: precedent-kr `민사/하급심/서울중앙지방법원_2007-09-13_2006가합81672.md` (sha256 `49a11f2776d46be9…`).
문장 대장: `docs/corpnull429/ledger/2006가합81672.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CorpNullity.Cases.C2006GaHap81672

namespace I1

/-!
## 쟁점 2006가합81672-1 — hold-out(사후 검증)

법원의 결론: 분할 전 채무를 갚을 책임이 없다
[s83] 원문: "피고들은 위와 같은 이 사건 분할계획에 따라 원고에 대하여 이 사건 채무를 지급할 의무가 없다"

**미증명** (no_facts): 순환: 원고가 분할을 미리 알아 불측의 손해를 입을 우려가 없었는지(noSurprise)와 이 채무가 출자한 재산에 관한 채무가 아닌지(assignedTo)가 모두 다툰 점이고, 둘 다 법원의 평가로 정해졌다(s68, s72, s79). 불측의 손해를 입을 우려가 없다면 개별 최고가 없어도 책임 제한이 미친다는 조건부 명제만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s54] 원문: "신설법인인 피고들로 분할하는 내용의 분할등기가 경료되었다" -/
  f1 : w.respondent = some .recipient
  /-- [s15] 원문: "1998. 4. 28. 원고로부터 원고가 보유하고 있는 국공채 만기금액 5,000,000,000원 상당을, 대여기간은 1998. 4. 28.부터 1999. 4. 27.까지, 대여료는 한국수출입은행에서 정한 위 국공채에 대한 담보평가액을 대여가액으로 하여, 위 대여가액의 연 0.5%를 대여료로 하며, 매 3개월마다 선지급하기로 하는 내용으로 대여하였다" -/
  f2 : w.basisOn = some 19980428
  /-- [s54] 원문: "그 후 2000. 12. 27. 대우를 존속법인인 대우와" -/
  f3 : w.splitOn = some 20001227
  /-- [s36] 원문: "이 사건 분할계획’이라고 한다)을 승인하는 특별결의를 하였는데" -/
  f4 : w.route = some .resolution
  /-- [s42] 원문: "분할회사의 채무 중에서 출자한 재산에 관한 채무(책임을 포함한다)만을 부담하며, 신설회사로 이전되지 아니한 분할회사의 다른 채무에 대해 연대하여 변제할 책임을 지지 아니한다" -/
  f5 : w.clause = some .contributed
  /-- [s53] 원문: "분할공고를 하였으나" -/
  f6 : w.publicNotice = some true
  /-- [s53] 원문: "원고에게 개별적으로 이의제출을 최고하지는 않았다" -/
  f7 : w.individualNotice = some false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.noSurprise → Limited w := by
  exact fun h => Or.inr (Or.inl ⟨hf.f4, Or.inl hf.f5, h⟩)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    respondent := some .recipient
    basisOn := some 19980428
    splitOn := some 20001227
    route := some .resolution
    clause := some .contributed
    publicNotice := some true
    individualNotice := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.CorpNullity.Cases.C2006GaHap81672
