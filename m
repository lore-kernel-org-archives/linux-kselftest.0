Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796535189;
	b=w9oha+89GMdLeTkFVnd8ZcJwze4Eb7mRRsFEtdTlI62Nl+/NI+7/pWLSVFeaypeu5DZk
	 gHydi96ukppzMJEQ8iPLuWNKhK5X1/GmRKDjBvalKzWkQAJVc7Qvd1KhG7v2k2fclGZ5C
	 JoVJFWSApjCjdMG8mKJvB3ewcwSNTvLtcwBJD+aHC+nqFH0gt0kK7Jjb5iVZUo1KH4+QS
	 gn9LKce1Re2ZA1qXq/OtAB7RnjVwJRBq0ojs7pBKxJgqaAynuWbR/+Oy8OeILH9g2HefF
	 nxC0QSU6X9/PZcHxCO1awGT55P3ttyFDS60CElQCQ0mIjKuZGjUGHPGD3TN4/qtHU7w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796535189;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:From:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=7v+3WPtzAB2L51uRIFnDFABMd+y4oOb6AgqIhRred9w=;
	b=Qb9HIyKw8qQpWPedOpRS1w/sDjRTESvzzHYE2uIXGnHGxXdiWFgbdKYa0Frpz7spK6Y6
	 y+z2AAwF+isWX/QOixcjqqor9yV/I0N6TCu+KcTB/LWShnD45WV89H1GslYcre5Rb5BpG
	 EAUZrIIuxKpFSb/GhFcHOCbJRWsWQD/MCb6kKca3WyWXzgg4BmxQ8s5JONCOI/e+niuED
	 rks7Jvdf8reMG1qWuOMpX1XcEcNU9amQaINGMx8LkDXD672JFLZDPdBAovrHXMDCZnUFY
	 6i2mGF2DMwnDFRXAU/GV+g96knn9qU+aCHeuNi5YCPueaKmxOsk2/whu3kvinyHZVZw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fIJoSwiH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.182
Received: from mail-vk1-f182.google.com (mail-vk1-f182.google.com [209.85.221.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C8BC606A31F
	for <linux-kselftest@vger.kernel.org>; Sun,  6 Dec 2026 05:33:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C8BC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fIJoSwiH
Received: by mail-vk1-f182.google.com with SMTP id 71dfb90a1353d-5f02c224215so488670e0c.0
        for <linux-kselftest@vger.kernel.org>; Sat, 05 Dec 2026 21:33:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796535188; cv=none;
        d=google.com; s=arc-20260327;
        b=JNTELwI9S9awCddGUSoRwrCuXIwTIPG51b/3CPnV490HJaeQLVPDNAbcoVuxUJAajS
         8jYyE3Tyo+XJKxR2zgF5yw5XQI2Xj5IMkuDC8O4GMu3vUjFqTsnsMnawB1iraKit1sVA
         mvM7HoxdWmmW7ATiGi5KpBC7/C4jlr4n7/einhaA0/tFtPD4dj46V+BwQdhqAVpdcFow
         Jx0rxahB03JOtNEglxjPrHUBHPy8Aelbk4F8HXq0VdE0e38XrS55E7QPMBvyCuVFTRF7
         eo4Zhio4chJpSGV7lsAESVPpwOxAiwjb8pWlO5A7BN43j+LcTbYYs45X+QkhG1UBz24z
         Sj1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=7v+3WPtzAB2L51uRIFnDFABMd+y4oOb6AgqIhRred9w=;
        fh=k1srSry3+o5MLGykFweCIYyGAyU5ycBtY0PS3J1+qs4=;
        b=gsdECAdT9Thluxddz5HXEkZMHb+QFymL6r0iB/pHxbwa1xIQ2zko5WT7D8vHa/XMYS
         u00/lnKBu2WtouTp+DfMljaRW05+CJE+RoeBInPvQgmQJgql93u/HxS4jeeZ5bt2MbTb
         7I8vG8V+5q+yLUVaFNQD6VyOxjgkuts2pOpcrOhxAq0lwTasT0LrLLbd8c2wDlTEkibE
         Ars0bfd+V6w+S0/WrX8NQ1pOMxOCevi+jn5ikvae7ioIX2X/VbJI3FJCl3G76Bb4W2oF
         5l5ZXtNPELNJtQqVoUPwGeR22Zn4c9VK8Of7l51kQ6NtDr2UnzRZBdIMmkYIRbmxaFlE
         Ospw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796535188; x=1797139988; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7v+3WPtzAB2L51uRIFnDFABMd+y4oOb6AgqIhRred9w=;
        b=fIJoSwiH12fF2f7yIOc+uwGu18vLUP1UiBGn8MVCFipZse/dNn7yTsYzSfblBTnUuE
         LblRNjGbxMss/L82yEN/Mxbh3iKskIgjBVypkJTylsDTnEmPxiWvcpnVgoQPsWOGQqeu
         XN0qTleZZVJ4UJikVMC3e7NHrt0+Kkmctv9erYDXz6ZfooIVk35Jtk4LolnZQK8ePQTp
         DGy7YtZ1mPy8BJppxoaxwwjmF/NjqmWYji2ZTzBG2TBGDscjKXqNUVzADPYaamEaWMnw
         UiNxFc+40ewS+oWQmnf6uKKnsaHTBtBPcZmV5UkjtCP5JXSE5R6E/CSogk/P+2Nw8JG+
         qMZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796535188; x=1797139988;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=7v+3WPtzAB2L51uRIFnDFABMd+y4oOb6AgqIhRred9w=;
        b=uL+pNLpzfZjDUO7diVr7OwBgj6VT6vVejP5sH2IdN511Rv/ZQX7dBWfXK8Efd2DDeu
         ZF2CuMh+09Ef9FijMwnovIC2gbXEKLSwoeT7hO9pMpVnZ2C/9/L3zWzG9HVV04gD+TFQ
         ezOU+fcSF++j4imGDjSpVM5YdxD7kAyZsYrWskkqJjxLp7oefzChyCmb+t1L+y5VJ3FQ
         4gzLyPQkUmc2uIrjo+tLMLhkVjjrV/m33i/WnRrN3tb7f/TGfeQzkKvawEeeTJqjLJXE
         JBV5an2x+JBMjUIqh1IVnr8JXFRydKlcJ2nGShXujmX/XYo2DcbwVG5b1WnQFJDm5j5q
         PKdA==
X-Forwarded-Encrypted: i=1; AL+hErFW/sUkH03zOWqxOnRLWvTT2W+TNDvUySe7OfIReVEx1QyF+rS8x+U5NI7bXUH3xl2XWE+r4FoI8+SgcVAPxzc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFWbqACgE66QNXVNKIDl5HbA5hX8RXA4lM3snzOkdcj/jGjcC8w
	sYhMnzvfxmny6+3E/WezuH4VtTYpYMw2wIg9OzJn/D8rmPQXDn+e2EPOBdqq/tEJAigxEGrsvXC
	IKePbCBBYpUcc81a9yQwzBolodsoivGk=
X-Gm-Gg: AZFdTZdnJw5HUw8FpTJ+CVFU3sNo6Fyrk6DeZqAbeIh3rveX3O5VFt3ZF9zsUpRnAve
	rM+gF9toN7QDpCIzcQEtuAmVyO2WPP+92EyK3exAnaVJOUx2gEk8OSYCTJnoTguEAJLqhqSg6dN
	rSywW9PSodk+qy0M+5jVBjqw2SjI240uxYYq0dG7SjkIOZ/fydr0L2ftr5hWT0Cbom67b3SCZjd
	OEiH5/lM41vRs4FzJfuZD9zi4NIDPwKchW9DiheZ58oqxnQ0JV4kMC/hOtU+Wxr21ZPFu1wp/gA
	kwqVld5K2Xo6OVvIqbR+IzhZBULtueq1jVbeTLMTvita33YF7de7tqJDFN2ctoSUsP5vBiDzliV
	VcXiDvA8T+icdzcknEUetuJk2l/MOWJHXiIs=
X-Received: by 2002:a05:6122:468f:b0:5ee:5a50:be0d with SMTP id
 71dfb90a1353d-5f01cdfe33emr4856729e0c.1.1796535187907; Sat, 05 Dec 2026
 21:33:07 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sun, 6 Dec 2026 00:33:07 -0500
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sat, 5 Dec 2026 21:32:54 -0800
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Sat, 5 Dec 2026 21:28:04 -0800
From: ashish65558@gmail.com
Date: Sun, 6 Dec 2026 00:33:07 -0500
X-Gm-Features: Aa3M54oiDHtJRuq2qst4bSXbJE0fUMiAA1PyEwhlNFx-wJlrun4rTmFkBMWl7HM
Message-ID: <CAEHpW8bc0p9SJdNFyrUohL4zLW7z+x3+R35E8GQcgmfC_RtaZA@mail.gmail.com>
Subject: [PATCH] kunit: tool: Stop matching SKIP inside diagnostic text
To: brendan.higgins@linux.dev, david@davidgow.net
Cc: raemoar63@gmail.com, linux-kselftest@vger.kernel.org, 
	kunit-dev@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

From: Ashish Mainali <ashish65558@gmail.com>

TEST_RESULT_SKIP allows '#' in the test description. Its greedy match
can therefore treat a later '# SKIP' in diagnostic text as the directive.
For example, 'not ok 1 test # ERROR saw # SKIP in output' is reported
as skipped instead of failed. A genuine skip reason containing '# SKIP'
also gets split at the last marker, corrupting the name and reason.

Exclude '#' from the description, as TEST_RESULT already does, so only
the first diagnostic delimiter can introduce the SKIP directive. Keep
the existing SKIP keyword and whitespace handling unchanged. Add tests
for both result values, aggregate counts, names, and complete reasons.

Found with OpenAI Codex while reviewing KTAP directive parsing.

Fixes: 5acaf6031f53 ("kunit: tool: Support skipped tests in kunit_tool")
Signed-off-by: Ashish Mainali <ashish65558@gmail.com>
---
Testing on macOS x86_64 with Python 3.9.0:
- python3 tools/testing/kunit/kunit_tool_test.py: all 93 tests pass.
- The two new tests fail in four subcases against the unmodified parser.
- A two-test KTAP log with a passing control and a failing result whose
  diagnostic contains "# SKIP" exits 0 before the fix and 1 after it.
No Linux kernel was built or booted; this change is in the Python tool.

AI assistance: OpenAI Codex identified the issue and prepared the fix,
regression tests and commit message, following a request to find and test
one small Linux contribution. The assistant executed the checks above.

 tools/testing/kunit/kunit_parser.py    |  2 +-
 tools/testing/kunit/kunit_tool_test.py | 26 ++++++++++++++++++++++++++
 2 files changed, 27 insertions(+), 1 deletion(-)

diff --git a/tools/testing/kunit/kunit_parser.py
b/tools/testing/kunit/kunit_parser.py
index d722874..130d609 100644
--- a/tools/testing/kunit/kunit_parser.py
+++ b/tools/testing/kunit/kunit_parser.py
@@ -355,7 +355,7 @@ def parse_test_plan(lines: LineStream, test: Test) -> bool:

 TEST_RESULT = re.compile(r'^\s*(ok|not ok) ([0-9]+) ?(:?- )?([^#]*)( # .*)?$')

-TEST_RESULT_SKIP = re.compile(r'^\s*(ok|not ok) ([0-9]+) ?(:?- )?(.*)
# SKIP ?(.*)$')
+TEST_RESULT_SKIP = re.compile(r'^\s*(ok|not ok) ([0-9]+) ?(:?-
)?([^#]*) # SKIP ?(.*)$')

 def peek_test_name_match(lines: LineStream, test: Test) -> bool:
 	"""
diff --git a/tools/testing/kunit/kunit_tool_test.py
b/tools/testing/kunit/kunit_tool_test.py
index 85ae217..6765799 100755
--- a/tools/testing/kunit/kunit_tool_test.py
+++ b/tools/testing/kunit/kunit_tool_test.py
@@ -257,6 +257,32 @@ class KUnitParserTest(unittest.TestCase):
 		self.assertEqual(kunit_parser.TestStatus.SKIPPED, result.subtests[0].status)
 		self.assertEqual("", result.subtests[0].skip_reason)

+	def test_skip_directive_in_diagnostic(self):
+		for result, status, counts in [
+			('ok', kunit_parser.TestStatus.SUCCESS, kunit_parser.TestCounts(passed=1)),
+			('not ok', kunit_parser.TestStatus.FAILURE,
kunit_parser.TestCounts(failed=1)),
+		]:
+			with self.subTest(result=result):
+				output = ['KTAP version 1', '1..1',
+					  f'{result} 1 test # ERROR saw # SKIP in output']
+				parsed = kunit_parser.parse_run_tests(output, stdout)
+				self.assertEqual(parsed.status, status)
+				self.assertEqual(parsed.counts, counts)
+				self.assertEqual(parsed.subtests[0].name, 'test')
+				self.assertEqual(parsed.subtests[0].skip_reason, '')
+
+	def test_skip_reason_with_directive_text(self):
+		for result in ['ok', 'not ok']:
+			for reason in ['', 'unavailable', 'dependency # SKIP marker']:
+				with self.subTest(result=result, reason=reason):
+					output = ['KTAP version 1', '1..1',
+						  f'{result} 1 test # SKIP {reason}']
+					parsed = kunit_parser.parse_run_tests(output, stdout)
+					self.assertEqual(parsed.status, kunit_parser.TestStatus.SKIPPED)
+					self.assertEqual(parsed.counts, kunit_parser.TestCounts(skipped=1))
+					self.assertEqual(parsed.subtests[0].name, 'test')
+					self.assertEqual(parsed.subtests[0].skip_reason, reason)
+
 	def test_skipped_all_tests(self):
 		skipped_log = _test_data_path('test_skip_all_tests.log')
 		with open(skipped_log) as file:

base-commit: d14d00a5fea1ee2540be6a2238314b7ba1e41f86
-- 
2.37.2
