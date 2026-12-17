import VerifiedJudgeKr.Basic

/-!
# 저작권 침해 (저작권법 제2조, 제16~22조, 제23~35조의5, 제136조, 제140조)

민사(침해 인정)와 형사(저작권법위반 유죄)를 함께 다룬다. 형사는 고의와 친고죄 고소 요건을 더 본다.
조문 원문은 `data/statutes/저작권법/` 아래 버전별 파일에 있다.

결론을 가르는 버전 차이:

1. 복제의 정의: 2000. 7. 1. 시행 법률 제6134호 전에는 "유형물로 다시 제작"만 복제라서, 파일을 디지털로 저장하는 것은
   복제가 아니었다(2005도872).
2. 공정이용 일반조항(구 제35조의3, 현 제35조의5): 2012. 3. 15. 시행 법률 제11110호로 신설. 그 전 행위에는 없다(2011도5835).

`literal`은 조문 문언만 읽은 규칙, `calibrated`는 보정용 판례(2000~2014년 선고 대법원)로 요건을 채운 규칙이다.
구성요건 요소는 법원이 부정하지 않았으면(다툼 없음) 기본값 `some true`, 사실심이 심리하지 않아 환송된 요소는 `none`(유보).
-/

namespace VJK.Copyright

/-- 문제된 이용행위. -/
inductive Act
  | reproduce | perform | transmit | display | distribute | derivative | moral | other
  deriving DecidableEq, Repr

structure Facts where
  criminal : Bool := false
  act : Act := .reproduce
  /-- 행위일. 버전 선택에 쓴다. -/
  actDate : Option Date := none
  /-- 저작물성(창작적 표현). -/
  original : Option Bool := some true
  /-- 권리자(원고·고소인)가 그 권리를 가짐. -/
  owner : Option Bool := some true
  /-- 의거관계. -/
  access : Option Bool := some true
  /-- 창작적 표현 부분의 실질적 유사성. -/
  similar : Option Bool := some true
  /-- 그 행위가 권리의 내용(복제·전송·전시 등)에 해당한다는 사실심 판단. -/
  useAct : Option Bool := some true
  /-- 인터넷 링크(위치 정보 제공)만 한 경우. -/
  link : Bool := false
  /-- 디지털 파일 저장만으로 복제했는지(유형물 제작이 아님). -/
  digitalOnly : Bool := false
  /-- 이용허락·공동저작자 지위 등 정당한 권한. -/
  licensed : Option Bool := some false
  /-- 개별 제한 조항(인용, 사적이용, 비영리 공연 등) 해당. -/
  exception : Option Bool := some false
  /-- 공정이용 일반조항 주장이 받아들여질 사정. `none`이면 주장 없음. -/
  fairUse : Option Bool := none
  /-- 방조(간접침해) 책임 요건: 침해 인식 또는 삭제·차단 의무. 방조가 아니면 `true`. -/
  accessoryDuty : Option Bool := some true
  /-- 형사: 고의. -/
  intent : Option Bool := some true
  /-- 형사: 친고죄 고소 요건(상습이면 불요). -/
  complaint : Option Bool := some true
  deriving Repr

inductive Verdict | infringe | noInfringe | undetermined
  deriving DecidableEq, Repr

def and2 : Option Bool → Option Bool → Option Bool
  | some false, _ => some false
  | _, some false => some false
  | some true, some true => some true
  | _, _ => none

def andAll : List (Option Bool) → Option Bool
  | [] => some true
  | x :: xs => and2 x (andAll xs)

def toVerdict : Option Bool → Verdict
  | some true => .infringe
  | some false => .noInfringe
  | none => .undetermined

def notB : Option Bool → Option Bool := Option.map (!·)

/-- 디지털 저장이 복제인가: 법률 제6134호(2000. 7. 1. 시행) 이후 행위만. 날짜를 모르면 유보. -/
def digitalCopyCounts (f : Facts) : Option Bool :=
  if f.act != .reproduce || !f.digitalOnly then some true
  else f.actDate.map (· ≥ 20000701)

/-- 공정이용 일반조항: 법률 제11110호(2012. 3. 15. 시행) 이후 행위에만 있다. -/
def fairUseApplies (f : Facts) : Option Bool :=
  match f.fairUse with
  | none | some false => some false
  | some true => f.actDate.map (· ≥ 20120315)

def elements (f : Facts) (useAct : Option Bool) : Option Bool :=
  andAll ([f.original, f.owner, f.access, f.similar, useAct, digitalCopyCounts f,
    notB f.licensed, notB f.exception, notB (fairUseApplies f), f.accessoryDuty] ++
    (if f.criminal then [f.intent, f.complaint] else []))

/-- 문언: 전송은 "공중이 개별적으로 선택한 시간과 장소에서 접근할 수 있도록 이용에 제공"하는 것이므로
링크로 접근하게 한 것도 이용 제공으로 읽는다. -/
def literal (f : Facts) : Verdict :=
  toVerdict (elements f (if f.link then some true else f.useAct))

/-- 판례: 인터넷 링크는 위치 정보나 경로를 나타낸 것에 불과해 복제·전송·전시가 아니다
(2009다4343, 2009다5643, 2009다80637, 2008다77405, 2010다57497). -/
def calibrated (f : Facts) : Verdict :=
  toVerdict (elements f (if f.link then some false else f.useAct))

end VJK.Copyright
