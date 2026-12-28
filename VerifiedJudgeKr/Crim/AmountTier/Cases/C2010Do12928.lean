import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 대법원 2010-12-09 선고 2010도12928 (사기·특정경제범죄가중처벌등에관한법률위반(사기)(인정된죄명:사기)·부정수표단속법위반·사문서위조·위조사문서행사)

원문: precedent-kr `형사/대법원/대법원_2010-12-09_2010도12928.md` (sha256 `a8a42a43221994f5…`).
문장 대장: `docs/agg3/ledger/2010도12928.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C2010Do12928

namespace I1

/-!
## 쟁점 2010도12928-1 — 보정용

법원의 결론: 액수나 죄수에 관한 그 밖의 판단만 했다
[s29] 원문: "피고인이 위 근저당권을 설정하게 함으로 인하여 취득한 재산상 이익의 구체적인 가액은 양형에 관한 사항에 불과하여 위 범죄의 성립에 영향을 미치지 못한다 할 것이므로"

**미증명** (other): 대법원은 두 피해자에 대한 죄가 모두 특정경제범죄법 위반죄가 아닌 형법 제347조의 사기죄여서 구체적 이득액이 죄의 성립에 영향이 없다고 했을 뿐, 이득액을 정하거나 가중처벌 조항에 해당하는지를 판단하지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s30] 원문: "사기죄의 유죄를 인정한 결론은 정당하다" -/
  f1 : w.base = some .fraud
  /-- [s4] 원문: "서울고법 2010. 9. 16. 선고 2010노1255 판결" -/
  f2 : w.lowerOn = some 20100916

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    base := some .fraud
    lowerOn := some 20100916 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.AmountTier.Cases.C2010Do12928
