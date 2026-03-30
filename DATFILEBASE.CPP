#include "stdafx.h"
#include "datfilebase.h"

#if defined(_UNICODE) || defined(UNICODE)
#error UNICODE not supported
#endif

CString MakeLower(CString str)
{
	return str.MakeLower();
}

IMPLEMENT_DYNAMIC(CFileDescriptorBase, CObject)

CFileDescriptorBase::CFileDescriptorBase() :
	m_strFileName(""),
	m_nType(0),
	m_dwFileLength(0),
	m_dwPackedFileLength(0),
	m_dwOffset(0)
{
}

CFileDescriptorBase::CFileDescriptorBase(const CFileDescriptorBase& item) :
	m_strFileName(item.m_strFileName),
	m_nType(item.m_nType),
	m_dwFileLength(item.m_dwFileLength),
	m_dwPackedFileLength(item.m_dwPackedFileLength),
	m_dwOffset(item.m_dwOffset)
{
}

CFileDescriptorBase::~CFileDescriptorBase()
{
}

CFileDescriptorBase& CFileDescriptorBase::operator = (const CFileDescriptorBase& item)
{
	if (&item != this) {
		m_strFileName = item.m_strFileName;
		m_nType = item.m_nType;
		m_dwFileLength = item.m_dwFileLength;
		m_dwPackedFileLength = item.m_dwPackedFileLength;
		m_dwOffset = item.m_dwOffset;
	}

	return (*this);
}

void CFileDescriptorBase::Serialize(CArchive& ar)
{
	UNREFERENCED_PARAMETER(ar);
	ASSERT(FALSE);
}

IMPLEMENT_DYNAMIC(CDatFileBase, CObject)

CDatFileBase::CDatFileBase() :
	m_strPattern("*"),
	m_bNeedFlush(FALSE),
	m_nCurrent(-1)
{
}

CDatFileBase::~CDatFileBase()
{
}

DWORD CDatFileBase::GetLength(void)
{
	return DWORD(m_Dat.GetLength());
}

INT_PTR CDatFileBase::FindFirst(LPCTSTR lpszPattern)
{
	m_strPattern = lpszPattern;
	m_nCurrent = -1;
	return FindNext();
}

INT_PTR CDatFileBase::GetCurrentFileIndex()
{
	return m_nCurrent;
}

CString CDatFileBase::GetFindFilePattern()
{
	return m_strPattern;
}

BOOL CDatFileBase::MatchPattern(LPCTSTR lpszString, LPCTSTR lpszPattern, BOOL bCaseSensitive)
{
	char c, p;

	for(; ;) {
		switch(p = ConvertCase(*lpszPattern++, bCaseSensitive)) {
			case 0:
				return *lpszString ? FALSE : TRUE;

			case '*':
				while (*lpszString) {
					if (MatchPattern(lpszString++, lpszPattern, bCaseSensitive))
						return TRUE;
				}

				return MatchPattern (lpszString, lpszPattern, bCaseSensitive );

			case '?':
				if (*lpszString++ == 0)
					return FALSE;

				break;

			default:
				c = ConvertCase(*lpszString++, bCaseSensitive);

				if (c != p)
					return FALSE;

				break;
		}
	}
}

char CDatFileBase::ConvertCase(char c, BOOL bCaseSensetive)
{
	return  bCaseSensetive ? c : char(CharUpper(LPTSTR(c)));
}
