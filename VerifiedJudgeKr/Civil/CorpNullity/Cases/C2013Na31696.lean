import VerifiedJudgeKr.Civil.CorpNullity.Rules

/-!
# 서울고등법원 2014-03-27 선고 2013나31696 (설계용역대금등)

원문: precedent-kr `민사/하급심/서울고등법원_2014-03-27_2013나31696.md` (sha256 `a74907b506b82c2f…`).
문장 대장: `docs/corpnull429/ledger/2013나31696.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CorpNullity.Cases.C2013Na31696

namespace I1

/-!
## 쟁점 2013나31696-1 — hold-out(사후 검증)

법원의 결론: 분할 전 채무를 갚을 책임이 있다
[s86] 원문: "피고들은 여전히 원고에게 이 사건 용역대금채무 중 공익채권에 해당하는 실시설계용역계약 부분을 연대하여 변제할 책임이 있다"

**미증명** (no_facts): 순환: 용역대금채권이 공익채권인지가 이 소송에서 다툰 점이다. 피고들은 회생채권이라고 다투었고(s46-s51) 법원은 쌍방 미이행 쌍무계약이라는 평가를 거쳐 실시설계 부분만 공익채권으로 보았다(s55-s59, s68). 공익채권이 되는 요건은 어휘에 없어 사실에서 끌어낼 수도 없다. 분할 전 계약에서 생긴 채무이고, 공익채권이라면 책임 제한이 원고에게 미치지 않는다는 조건부 명제만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s39] 원문: "분할신설회사 피고 2 회사" -/
  f1 : w.respondent = some .recipient
  /-- [s24] 원문: "2010. 4. 23. 전자제품 제조 판매업 등을 영위하던 법인인 구 □□□ 주식회사(이하 뒤에서 보는 바와 같이 회사분할이 이루어진 후 존속회사로서 △△△ 주식회사로 상호변경하였는데, 그 전후를 불문하고 ‘구 소외 4 회사’라 한다)를 비롯한 10개 사(이하 ‘구 소외 4 회사 등’이라 한다)와 사이에, 공동설계단이 구 소외 4 회사 등에게 인천광역시 경제자유구역청이 발주한 ◇◇◇ 건물 건립(이하 ‘이 사건 공사’라 한다)에 관한 기본설계 및 실시설계 도서 작성 및 설계 관련 업무, 설계심의 관련 자료 작성 및 추진 업무, 심의지적사항 보완, 준공도서 작성 등의 용역을 제공하고, 각 설계용역의 진행단계 및 각 분담비율에 따라 구 소외 4 회사 등으로부터 합계 7,865,200,000원(기본설계용역비 : 3,443,700,000원, 실시설계용역비 4,421,500,000원, 부가가치세 별도)을 지급받기로 하는 내용의 "◇◇◇ 건립공사 Turnkey Project" 설계용역 계약(이하 ‘이 사건 계약’이라 한다)을 체결하였다." -/
  f2 : w.basisOn = some 20100423
  /-- [s39] 원문: "인가된 회생계획에 따라 2011. 12. 19. 분할존속회사로서" -/
  f3 : w.splitOn = some 20111219
  /-- [s39] 원문: "구 소외 4 회사는 인가된 회생계획에 따라" -/
  f4 : w.route = some .rehabPlan
  /-- [s82] 원문: "위 각 분할회사들은 위 각 이전된 채무만을 부담하고 이전되지 않은 채무는 연대하여 변제할 책임을 지지 아니한다" -/
  f5 : w.clause = some .designated

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : PreSplit w ∧ (w.claimPublic = some true → w.publicConsent = some false → ¬ Limited w) := by
  exact ⟨Or.inr (Or.inr (Or.inr ⟨_, _, hf.f2, hf.f3, by decide⟩)), fun h h2 => not_limited_of_public w hf.f4 h h2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    respondent := some .recipient
    basisOn := some 20100423
    splitOn := some 20111219
    route := some .rehabPlan
    clause := some .designated }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.CorpNullity.Cases.C2013Na31696
