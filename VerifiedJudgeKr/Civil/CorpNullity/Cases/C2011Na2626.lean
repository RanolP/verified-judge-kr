import VerifiedJudgeKr.Civil.CorpNullity.Rules

/-!
# 부산고등법원 2012-04-06 선고 2011나2626 (손해배상(기))

원문: precedent-kr `민사/하급심/부산고등법원_2012-04-06_2011나2626.md` (sha256 `eb60b98b7da18cb0…`).
문장 대장: `docs/corpnull429/ledger/2011나2626.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CorpNullity.Cases.C2011Na2626

namespace I1

/-!
## 쟁점 2011나2626-1 — hold-out(사후 검증)

법원의 결론: 주권발행 전 주식 양도가 회사에 효력이 있다
[s95] 원문: "이 사건 주식양도의무는 위와 같은 양도합의에 따라 모두 이행되었다고 보아야 한다"

**미증명** (no_facts): 회사 성립일이나 신주 납입기일, 양도 때 또는 그 뒤에 6월이 지났다는 인정 구절이 없다. 1999. 2. 25.경 대표이사가 취임했다는 구절(s25)로 그 전에 회사가 있었음을 짐작할 수 있으나, 성립일을 말하는 구절이 아니어서 6월 경과의 전제로 쓰지 않았다. 법원도 6월 요건을 따로 말하지 않고 의사표시만으로 효력이 생긴다고 했다(s92).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s21] 원문: "현재까지 그에 관한 주권은 발행되지 않았다" -/
  f1 : w.certIssued = some false
  /-- [s94] 원문: "2007. 6. 6.경 이 사건 주식에 관한 양도합의가 있었음은 앞서 본 바와 같으므로" -/
  f2 : w.transferMade = some true
  /-- [s94] 원문: "2007. 6. 6.경 이 사건 주식에 관한 양도합의" -/
  f3 : w.era = some .transferAfter

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    certIssued := some false
    transferMade := some true
    era := some .transferAfter }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.CorpNullity.Cases.C2011Na2626
