import VerifiedJudgeKr.Basic

/-!
# 조세소송의 대상 (행정소송법 제2조 제1항 제1호, 제19조)

조문 원문은 `data/statutes/행정소송법/법률/제2조/`, `제19조/`, `제1조/`, 버전표는 `docs/adm19/versions.md`(무시할 파일 목록 포함).

질문: 조세소송에서 원고가 다투는 그 행위가 항고소송의 대상이 되어 소가 적법한가.
`lawful`은 "그 행위(그 부분)는 항고소송의 대상이 된다", `unlawful`은 "대상이 될 수 없어 소가 부적법하다(각하 사유)".
제소기간·전심절차·원고적격 등 다른 소송요건은 보지 않는다.

조문(1985. 10. 1.~): 취소소송은 처분등을 대상으로 한다(제19조). "처분등"은 행정청이 행하는 구체적 사실에 관한 법집행으로서의
공권력의 행사 또는 그 거부와 그 밖에 이에 준하는 행정작용 및 행정심판에 대한 재결이다(제2조 제1항 제1호).
1985. 10. 1. 전의 행정소송법 제1조는 "행정청 또는 그 소속기관의 위법에 대한 그 처분의 취소 또는 변경에 관한 소송"이라고만 하고
처분의 정의도 '거부'도 적지 않았다.

판결이 적지 않은 사항(`none`)은 다툼이 없는 것으로 본다. 다만 `calibrated`는 거부의 신청권 근거, 기타 행위의 효과가
확정되지 않으면 판단을 유보한다.
-/

namespace VJK.Admin.TaxAction

/-- 원고가 소로 취소·무효확인을 구하는 행위의 종류. -/
inductive Act
  | assessment      -- 부과처분·징수처분·예정결정, 신고로 확정된 세액
  | increase        -- 증액경정처분·증액 재처분 자체
  | decrease        -- 감액경정결정 자체
  | refusal         -- 신청·청구에 대한 거부(경정청구 거부, 압류해제 거부 등)
  | refundDecision  -- 국세환급금 결정·환급거부결정
  | incomeNotice    -- 소득금액변동통지
  | auditDecision   -- 세무조사결정
  | writeoff        -- 결손처분
  | writeoffCancel  -- 결손처분의 취소
  | auctionNotice   -- 공매통지
  | other           -- 그 밖의 통지·결정·내부행위
  deriving Repr, DecidableEq

/-- 거부된 신청의 신청권 근거. -/
inductive Basis
  | statute     -- 법령이 신청·청구를 규정
  | recognized  -- 명문은 없으나 판결이 조리상·해석상 신청권을 인정
  | absent      -- 법령상 근거도 조리상 신청권도 없음
  deriving Repr, DecidableEq

/-- 소득금액변동통지를 받은 자. -/
inductive Recipient | withholder | earner
  deriving Repr, DecidableEq

structure Facts where
  /-- 다투는 행위가 있은 날(YYYYMMDD), 없으면 선고일. -/
  date : Nat
  act : Option Act := none
  /-- 다투는 행위(그 부분)가 실제로 있었는가. -/
  actExists : Option Bool := none
  /-- 행정청의 행위인가. -/
  byAuthority : Option Bool := none
  /-- (`assessment`) 그 뒤 세액을 늘려 다시 결정·고지한 처분이 있었는가. -/
  laterIncrease : Option Bool := none
  /-- 뒤의 처분이 납세의무의 단위를 달리하는 별개 처분인가. -/
  separateUnit : Option Bool := none
  /-- (`assessment`) 그 뒤 감액경정·직권취소가 있었는가. -/
  laterDecrease : Option Bool := none
  /-- 취소를 구하는 부분이 감액경정·직권취소로 이미 없어진 부분인가. -/
  partCancelled : Option Bool := none
  basis : Option Basis := none
  recipient : Option Recipient := none
  /-- (`writeoff`, `writeoffCancel`) 그 결손처분이 있은 날. -/
  writeoffDate : Option Nat := none
  /-- 그 행위로 납세의무가 성립·확정·부활하거나 새 의무가 생기는가. 판결의 판단을 입력으로 받는다. -/
  dutyArises : Option Bool := none
  /-- 내부 사무처리이거나 다른 처분을 위한 절차에 그치는가. 판결의 판단을 입력으로 받는다. -/
  internalStep : Option Bool := none
  deriving Repr

inductive Verdict | lawful | unlawful | undetermined
  deriving DecidableEq, Repr

/-- 현행 행정소송법(법률 제3754호) 시행일. -/
def actEffective : Nat := 19851001

/-- 결손처분의 취소사유를 넓힌 국세징수법(법률 제6053호) 시행일. -/
def collectionActEffective : Nat := 20000101

/-- `literal`: 제2조 제1항 제1호·제19조 문언. 행정청의 행위가 실제로 있으면 "공권력의 행사 또는 그 거부"로서 대상이 된다.
문언은 당초 처분과 경정처분의 관계, 신청권, 권리의무에 대한 직접 영향을 말하지 않는다.
1985. 10. 1. 전의 구법은 '거부'를 적지 않았으므로 거부는 판단 유보. -/
def literal (f : Facts) : Verdict :=
  if f.actExists == some false then .unlawful
  else if f.byAuthority == some false then .unlawful
  else if f.act == some .refusal && f.date < actEffective then .undetermined
  else .lawful

/-- 처분성의 일반 기준: 국민의 권리의무에 직접 영향을 미치는 행위인가
(2009두23617의 일반론, 2002두1878 전합, 2010두25527, 2007두18284).
의무를 발생시키면 대상, 내부 사무처리·다른 처분의 절차에 그치면 대상 아님, 판결이 어느 쪽도 인정하지 않았으면 유보. -/
def generic (f : Facts) : Verdict :=
  if f.dutyArises == some true then .lawful
  else if f.internalStep == some true then .unlawful
  else .undetermined

/-- 결손처분·그 취소: 1999. 12. 28. 법률 제6053호 국세징수법(2000. 1. 1. 시행) 아래에서 한 결손처분은 체납처분절차의 종료,
그 취소는 절차의 재개일 뿐이어서 처분이 아니다. 그 전의 결손처분에 대한 취소는 납세의무를 부활시키는 처분이다 (2010두25527).
결손처분일을 모르면 다투는 행위일이 2000. 1. 1. 전일 때만 확정된다(결손처분일 ≤ 취소일). -/
def writeoffVerdict (f : Facts) : Verdict :=
  match f.writeoffDate with
  | some d => if d < collectionActEffective then .lawful else .unlawful
  | none =>
    if f.date < collectionActEffective then .lawful
    else if f.act == some .writeoff then .unlawful
    else .undetermined

/-- `calibrated`: 보정용 판례가 선언한 법리. -/
def calibrated (f : Facts) : Verdict :=
  -- 다투는 처분이 존재하지 않으면 소송요건 흠결 (98두892, 2002두1878 주위적 청구)
  if f.actExists == some false then .unlawful
  else if f.byAuthority == some false then .unlawful
  else match f.act with
  | some .assessment =>
    -- 증액경정이 있으면 당초 처분은 흡수되어 소멸하고 증액경정처분만이 대상 (98두16149, 2000두10083;
    -- 국세기본법 제22조의2 시행 뒤에도 같다 2006두17390, 2008두17134).
    -- 납세의무의 단위를 달리하는 별개 처분에는 흡수 법리가 적용되지 않는다 (2011두7311).
    if f.laterIncrease == some true && f.separateUnit != some true then .unlawful
    -- 감액경정으로 없어진 부분은 소의 이익이 없고, 남은 부분이 대상 (2000두6657, 2005두3585)
    else if f.laterDecrease == some true && f.partCancelled == some true then .unlawful
    else .lawful
  -- 증액경정처분 자체가 대상이고 당초 신고·결정분의 위법도 함께 다툰다 (2003두12721, 2006두17390)
  | some .increase => .lawful
  -- 감액경정결정은 당초 처분의 일부 취소일 뿐 독립한 대상이 아니다 (2012두7370, 2005두3585)
  | some .decrease => .unlawful
  -- 거부가 처분이려면 신청권이 있어야 한다. 세법에 근거 없는(조리상) 경정청구의 거부 회신은 거부처분이 아니다
  -- (2004두7993, 2003두7651, 2007두18284). 신청권이 있으면 같은 내용의 새 신청에 대한 재거부도 새 거부처분 (2000두6084).
  | some .refusal =>
    match f.basis with
    | some .absent => .unlawful
    | some _ => .lawful
    | none => .undetermined
  -- 국세환급금 결정·환급거부결정은 확정된 환급청구권에 관한 내부 사무처리 (2007두18284)
  | some .refundDecision => .unlawful
  -- 원천징수의무자인 법인에 대한 소득금액변동통지는 원천징수 납세의무를 성립·확정시키는 처분 (2002두1878 전합, 2009두14439).
  -- 소득 귀속자에 대한 통지는 보정용 판례가 판단하지 않았으므로 일반 기준으로 본다.
  | some .incomeNotice => if f.recipient == some .earner then generic f else .lawful
  -- 세무조사결정은 수인의무를 지우는 공권력의 행사 (2009두23617)
  | some .auditDecision => .lawful
  | some .writeoff => writeoffVerdict f
  | some .writeoffCancel => writeoffVerdict f
  -- 공매통지는 공매의 절차적 요건일 뿐 그 자체는 처분이 아니다 (2010두25527)
  | some .auctionNotice => .unlawful
  | some .other => generic f
  | none => generic f

end VJK.Admin.TaxAction
