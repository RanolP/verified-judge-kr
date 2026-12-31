import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2018-07-26 선고 2016두40375 (경정청구거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2018-07-26_2016두40375.md` (sha256 `393c7dc4e5198289…`).
원심: 부산고등법원(창원) 2016-05-04 선고 2014누11758, precedent-kr `세무/하급심/부산고등법원(창원)_2016-05-04_2014누11758.md` (sha256 `997cdcc01e86e976…`).
제1심: 창원지방법원 2014-10-17 선고 2013구합20606, precedent-kr `세무/하급심/창원지방법원_2014-10-17_2013구합20606.md` (sha256 `2d80fee0e4c71962…`).
문장 대장: `docs/cit52/ledger/2016두40375.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2016Du40375

namespace I1

/-!
## 쟁점 2016두40375-1 — 검증용(사후 검증)

법원의 결론: 부인하지 않는다(또는 과세관청이 든 부인의 근거가 서지 않는다)
[s21] 원문: "원심의 위와 같은 판단은 정당하다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "구 법인세법(2010. 12. 30. 법률 제10423호로 개정되기 전의 것, 이하 같다) 제52조" -/
  f1 : w.lawBefore = some 10423
  /-- [s15] 원문: "구 법인세법 시행령(2011. 6. 3. 대통령령 제22951호로 개정되기 전의 것, 이하 같다) 제88조 제1항 제7호" -/
  f2 : w.decreeBefore = some 22951
  /-- [s15] 원문: "원고가 주주들로부터 금전을 후순위로 차입하면서" -/
  f3 : w.form = .borrowing
  /-- [s15] 원문: "그 이자율을 연 20%로 정한 것" -/
  f4 : w.price = 2000
  /-- [s15] 원문: "원고가 주주들로부터 금전을 후순위로 차입하면서" -/
  f5 : ∃ h, Tie.shareholder h ∈ w.tiesFromTaxpayer
  /-- [s32] 원문: "원고는 2008. 11. 28. 국민연금공단, 발해인프라투융자회사와 후순위대출약정을 체결하였는데" -/
  f6 : w.actDate = 20081128
  /-- [제1심 창원지방법원 2014-10-17 선고 2013구합20606 · b91] 원문: "원고 지분을 국민연금공단이 59.1%, 소외 1 회사가 40.9% 보유하게 되었다"
  상급심에서 파기·배척되지 않음: 제1심 인정사실 5) 가)이고(b105 인정근거), 원심은 제5·6면 표만 고치고 제1심 이유를 그대로 인용했다(a16). 상고이유는 본안전항변과 경제적 합리성·시가만 다투었고, 대법원도 "원고가 주주들로부터 금전을 후순위로 차입"했다고 적고(s15) 상고를 기각했다. -/
  f7 : ∃ h, Tie.shareholder h ∈ w.tiesFromTaxpayer ∧ h.permille = some 591
  /-- [제1심 창원지방법원 2014-10-17 선고 2013구합20606 · b91] 원문: "원고 지분을 국민연금공단이 59.1%, 소외 1 회사가 40.9% 보유하게 되었다"
  상급심에서 파기·배척되지 않음: 제1심 인정사실 5) 가)이고(b105 인정근거), 원심은 제5·6면 표만 고치고 제1심 이유를 그대로 인용했다(a16). 상고이유는 본안전항변과 경제적 합리성·시가만 다투었고, 대법원도 "원고가 주주들로부터 금전을 후순위로 차입"했다고 적고(s15) 상고를 기각했다. -/
  f8 : ∃ h, Tie.shareholder h ∈ w.tiesFromTaxpayer ∧ h.permille = some 409

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s15] 원문: "건전한 사회통념이나 상관행에 비추어 경제적 합리성이 없는 비정상적인 것이라고 볼 수 없으므로" -/
  a1 : ¬ ¬ w.rational

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Denied w := by
  have hrel : Related w := by
    obtain ⟨h, hmem, hp⟩ := hf.f7
    refine Or.inl ⟨.shareholder h, hmem, ?_⟩
    simp only [TieQualifies, NotSmall, hp]
    exact Or.inr (Or.inr (by omega))
  intro d
  exact ha.a1 d.2.2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 10423
    decreeBefore := some 22951
    form := .borrowing
    price := 2000
    actDate := 20081128
    tiesFromTaxpayer := [.shareholder { permille := some 591 }, .shareholder { permille := some 409 }]
    rational := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl, ⟨{ permille := some 591 }, by simp [model, World.base]⟩, rfl, ⟨{ permille := some 591 }, by simp [model, World.base], rfl⟩, ⟨{ permille := some 409 }, by simp [model, World.base], rfl⟩⟩, ⟨?_⟩⟩
  simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT52.Cases.C2016Du40375
