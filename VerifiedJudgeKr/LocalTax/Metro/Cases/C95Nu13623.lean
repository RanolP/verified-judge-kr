import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 1996-10-15 선고 95누13623 (등록세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1996-10-15_95누13623.md` (sha256 `a2d32bc255f7d4af…`).
문장 대장: `docs/metro13/ledger/95누13623.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C95Nu13623

namespace I1

/-!
## 쟁점 95누13623-1 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s20] 원문: "원심으로서는 이 사건 토지의 취득 목적이 도시형업종인 여자용 기성외의 제조공장을 신설하기 위한 것인지를 심리하여 그 취득등기가 등록세 중과대상인지의 여부를 판단하였어야 함에도 불구하고"

**미증명** (court_undetermined): 대법원은 도시형업종 공장의 신·증설에 따른 부동산등기는 제3호 중과대상에서도 제외되고 그 판단은 취득 목적으로 한다는 법리만 밝히고, 이 사건 토지의 취득 목적을 심리하지 않았다는 이유로 파기환송했다. 중과 여부의 결론은 내지 않았다. 도시형업종 공장 신·증설 제외(구 법 제138조 제3항, 구 시행령 제102조 제5항)는 규칙에도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "지방세법(1993. 12. 27. 법률 제4611호로 개정되기 전의 것, 이하 같다) 제138조 제1항 제3호" -/
  f1 : w.lawBefore = some 4611
  /-- [m3] 원문: "구 지방세법시행령(1994. 12. 31. 대통령령 제14481호로 개정되기 전의 것) 제102조 제2항" -/
  f2 : w.decreeBefore = some 14481
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.decreeAsOf = none
  /-- [s9] 원문: "같은법시행령 제102조 제2항 소정의 대도시 내 법인이 설립 이후 5년 이내에 취득한 부동산등기라 하여 등록세를 중과한 사실" -/
  f4 : w.basis = .metroCorp
  /-- [s9] 원문: "같은법시행령 제102조 제2항 소정의 대도시 내 법인이 설립 이후 5년 이내에 취득한 부동산등기라 하여 등록세를 중과한 사실" -/
  f5 : w.tax = .registration
  /-- [s7] 원문: "원고 법인이 1987. 2. 3. 대도시인 인천시에서 설립되었는데" -/
  f6 : w.eventKind = .establishment
  /-- [s7] 원문: "원고 법인이 1987. 2. 3. 대도시인 인천시에서 설립되었는데" -/
  f7 : w.eventDate = some 19870203
  /-- [s7] 원문: "원고 법인이 1987. 2. 3. 대도시인 인천시에서 설립되었는데" -/
  f8 : w.eventPlace = some .capital
  /-- [s7] 원문: "같은 시에 있는 이 사건 토지를 취득하여 소유권이전등기를 경료한 사실" -/
  f9 : w.propPlace = some .capital

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4611
    decreeBefore := some 14481
    eventDate := some 19870203
    eventPlace := some .capital
    propPlace := some .capital }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Metro.Cases.C95Nu13623
