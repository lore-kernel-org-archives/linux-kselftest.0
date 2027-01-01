Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798810014;
	b=rtNS51Q6JHHAjP5c26P5dCwEaUbn0LWPUrnsXTxUT58wBwiwNRFSK8NObCHV6w9hKjzD
	 vmsZ5Ynn5mLtRAB3witOK8WajUKbpzafWhiRcS3SvDA0zt/M/THdjzImD/G048y9iZFKk
	 Astgv5yTSynC+zXLTErPd/3ZWtPhNSvSNbqjb0q20egWIQbtYktIRSr7Zf+w9tsTGoax1
	 Xt9k2ad4cPqwGdZhhLN/PID7o6Y3s1cIYa22ymzFuYKqfdYDWt42bspf+nBk14cKxWyOc
	 vpkwjxSgfywKq64tVhF4ChO6kXyqCrs4SF/KAEs4JZZtpd0pFBTvMwbLxJC7JO/kjPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798810014;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KOp8F2Bl3L67YkgU4iYJkbS7++a/m7RRMgJaMz38sWE=;
	b=l/f5hNrfoJITG2w/ON7ctWxIKrBd9DNkj77UYzmtuOz0tb69/ujNATLL0ubljPN3iSGb
	 2CoiEj2e9pMIScizfX8fdR8Ca2KbmtSVCsT8P7kOnASQb+PA1M35qRxlyyaiF3au/QLqp
	 GVgW9ZmjuJKjeFC6ojzp6UqHaHtszfvlu8LJ6nQEr57t/BKc2NsWpozUSiLnaTTkUDTUr
	 04RbYBw5YUUda3TXssn3LxL+giMWr0abhFNf00QmGU7yVy/wFpYl+pXws5Jc3+YRtnVOX
	 H3v+jhLbLZ0KrmwVC1GoLDIlQ4ej1m+/B7XgTkVgI3oTqDoUvpefu3A5RTq0echIHsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=offbydefault.org;
	spf=pass smtp.mailfrom=offbydefault.org;
	dkim=pass header.d=offbydefault.org header.i=@offbydefault.org header.a=rsa-sha256 header.s=fm3 header.b=EYrBwa22;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=0FWjwV4y;
	arc=none smtp.remote-ip=202.12.124.147
Received: from fout-b4-smtp.messagingengine.com (fout-b4-smtp.messagingengine.com [202.12.124.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9DB1606A31F
	for <linux-kselftest@vger.kernel.org>; Fri,  1 Jan 2027 13:26:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9DB1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=offbydefault.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=offbydefault.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=offbydefault.org header.i=@offbydefault.org header.a=rsa-sha256 header.s=fm3 header.b=EYrBwa22;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=0FWjwV4y
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfout.stl.internal (Postfix) with ESMTP id 10C811D00133
	for <linux-kselftest@vger.kernel.org>; Fri,  1 Jan 2027 08:26:53 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-02.internal (MEProxy); Fri, 01 Jan 2027 08:26:53 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	offbydefault.org; h=cc:cc:content-transfer-encoding:content-type
	:date:date:from:from:in-reply-to:message-id:mime-version
	:reply-to:subject:subject:to:to; s=fm3; t=1798810011; x=
	1798896411; bh=KOp8F2Bl3L67YkgU4iYJkbS7++a/m7RRMgJaMz38sWE=; b=E
	YrBwa22hfPU+YQajqEDdoBpuur8Uh+m0EmPJKpu/dDq3lFUPXFTkwKzmYzRKk5nQ
	7rsB1uCE4GL0bQpm66Sv/6kSp22JNffQhtbl1X0mm/F+7TwmHie3of+6Ti9Jz0j8
	dDaZow23xcB4PGK+xp2S+XCIT0Te2hIPfJeWyvz5yWzXMk76hrYFMUfAP6BOdEfU
	UFUSOkI11+JR0+YD53Aklvsgu+Mo3mRMwo/fSTmoLsQg1JtTJ0uadeYaw3ptg7dz
	Rhr7d5GZ+AR9h5/+mv8XR8UxzsMgrI5ociXBIjExpOGGwEGuLdFjQE1JYRdOvEri
	x+TyJ/7EhmNtXFqpGAK3Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1798810011; x=1798896411; bh=KOp8F2Bl3L67YkgU4iYJkbS7++a/m7RRMgJ
	aMz38sWE=; b=0FWjwV4yO9Jsy+98vVj6uTMUhLJw8y+GMCMrzt3cFvG5iXERXSe
	nel3U5igh1IwAiwcf6q1tH9dX0y5X0AYi7Al9AsgWJ2lelCR9C7qnZQRLa/4YOM8
	NKUelv+eAJPLdSU1kpHtqFueQwxW9UUlkhkG5dAP6RlDQDai60YF67PrYxjwDXhL
	Om1tItM2xmA8CAd+MJ4Nf++AaIXOvyVkdK4Q00mI3MCgOnUtIER2pYnCt6euxB4X
	IVfuVGyQHbvPDZitOtNHcnBi5/sB1jszqLkJWSSCNRLDF4ARFqxUizusamc8NOdB
	wVHmP/rqItrxXLpbbPhUiIq5gXJFHaIoOvg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=offbydefault.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798810011; d=offbydefault.org;
	mf=PHBhdWxAb2ZmYnlkZWZhdWx0Lm9yZz4=;
	rt=PGxpbnV4LWtzZWxmdGVzdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:VR8uxYaYlNUKte6H0NUZCJqsLdWLLPlTTFd1VB/XP7t4jjp
	asXuresGD/cfsJHLfgfMZSTMqwX9JnJbVwS5YcLz+MUMYEt9fPZ6dYif2wnGkc63
	StXQBLmk8fmdnBgRvI4t7b8TM0+vD1R8z+0BV3vaoVfTpLlZTbwYwTy9gNSj5vHN
	RJ6KbSC/47Chze8z/gij6+Tmmcyla/a9Q4NScVzHREwRTyI+P4XzaPt80aW13Tnb
	pUmMh3gIR9J/aqeSYXA5Of5OGz4+8gVHDKz8wj6nrKZXPy+Ubzzh28ng8lTWPsMP
	AOCrYSzTBmZGfb3tn7wfPAgiVuSlU0pk5N9cOyA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:rgJNEX9gujIT2QTlO79I7tvIsf/YlqAVIXccWPYFdxM=:byAPbUdT8Xb2w/qgcGVMkcxt0y0C6agvh59ztiSlHec=;
X-ME-Sender: <xms:m6k3a1MGr_C_AZC9YBgyxrHT3_bjbeT2LZjKob8HRnS-Sw42EaYAvgg>
    <xme:m6k3a3A-IRdLp_kO_9Es2DA-4AgY_iDx1QfKLXJT5kKGhaWh-YoEa0nl69XIkSGq-
    HoSCz2girVTfI-zVYYXXGaVW5b0RcRHEoyklw7Alor6P77QLZmf6o2Y>
X-ME-Received: <xmr:m6k3a6fzDPr4LwL7j3hy8yTjObE6lDP56G-m-55eNpuaylMnee2xyLegc6zqx0yNHBIx>
X-ME-Proxy-Cause: dmFkZTFiSGqErxvhk6KwGghgVqJGuHliAdKwwPYOwkrpk7bFGMVyZKZBaxOL8r6GgzstQs
    mMZoO21ZL+9vR3E3wB5UO/gdxXJGS9lvoFTOzc18LY+/0begiCryGJKAhXSuv5IvKQll2t
    CMJhn9CazLE7bMTwZYlA7udMUYoPntwfFs5OabGRqwB/ZAXgmBdewaaV2PqL5MTk7Qz7KX
    o7qKdC+4SpJAg2TRAgzhNEuKm1zeWctfOkpfzesw99W/2PmO+I5ivrR48DpQXarT7ZnTHn
    1bRV9fgK2eu6nYeBjHeZDhfAWNHIF3REzY/cd4UAMoGn/upPtAgIL6unK6A+p8Hxpo8+VG
    HoZlNP84vT2sAP0lAsWvpSQcrjl5ZvwZJCYvUGgBaMbXk0MI3fWFwW1iOL2ERxEEEKaPzv
    47/DuEK9bqGAcLiC+BU7/uTKxuiOQ3JUocRIXZTkwA2ZOT85oyRCEKRNSpUvywL709q6Yn
    iP7Py0TxbEaqmF9BpTpqmZI/eQxes1U3s9oo+q7PDMLgHochpU/UpZ8q6E1esIGcFHaxAx
    RFOe7ENkiGdhBe+keRr388g1FWFhSYKhTVuIxoE2B4NVekcY7NpUWZuFSRQrVIn9owWCFQ
    XF4l49xCUMMgKApsIL8msA1aGG6O6brV0rKQ6fMJeYDdjurPc12uknmuWDjA
X-ME-Proxy: <xmx:m6k3a-PlSP92tvTuiWrO5opBVyIACjjd-DSoRVY2GmcUmE7__2s6PA>
    <xmx:m6k3ayJiFiACOxhI3ihE2mMKv6uCywE6_lFa5FmGydfFfM5Ie7E0Dw>
    <xmx:m6k3a2JSwpkgSVtzoLJ2jVJkeldt9XJiC2h000kK-6-D2cAcw3PePg>
    <xmx:m6k3a05w3H50nwTutJwF1Uil7AjqwzunvF1-3DkqsUCjZBi4smwRcg>
    <xmx:m6k3axTAX_oBWx2kuaTDLr8ml5GNhqXwBGyBhG6jMnEsloQ1ac9zFxLK>
Feedback-ID: ibdbe4ae6:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 1 Jan 2027 08:26:50 -0500 (EST)
From: Paul Ammann <paul@offbydefault.org>
To: Brendan Higgins <brendan.higgins@linux.dev>,
	David Gow <david@davidgow.net>
Cc: Paul Ammann <paul@offbydefault.org>,
	Rae Moar <raemoar63@gmail.com>,
	Daniel Latypov <dlatypov@google.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	linux-kselftest@vger.kernel.org,
	kunit-dev@googlegroups.com
Subject: [PATCH] kunit: tool: Handle diagnostics between KTAP version and subtest name
Date: Fri,  1 Jan 2027 08:26:31 -0500
Message-ID: <20270101132642.55149-1-paul@offbydefault.org>
X-Mailer: git-send-email 2.50.1
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

A kernel message can split a nested KTAP header. For example, a
two-CPU QEMU boot produced the following sequence (abbreviated):

    KTAP version 1
clocksource: tsc: mask: 0xffffffffffffffff
    # Subtest: resource

parse_test() looks for the subtest name immediately after the version.
When it sees the clocksource message instead, it creates an unnamed
parent and nests the remaining suites under it. On replay, kunit.py
reported 43 spurious crashes even though all 47 suites completed.

Collect diagnostics after the nested version line before looking for
the subtest name. Keep them in the suite log. The diagnostic reader
stops at a plan, so suites without a name still work.

Add a two-suite regression test to check that the diagnostic stays
with the first suite and the next suite remains its sibling.

Fixes: 434498a6bee3 ("kunit: tool: parse KTAP compliant test output")
Signed-off-by: Paul Ammann <paul@offbydefault.org>
---
Tested with Python 3.12 and 3.14. The new test fails on unmodified
mainline at 4282ca8931bb and all 95 kunit_tool_test.py tests pass
with the fix. Replaying six Linux v6.12 serial logs gives the same
380 passes and 10 skips on each boot. An injected failure and a
truncated log were both detected.

 tools/testing/kunit/kunit_parser.py    |  2 ++
 tools/testing/kunit/kunit_tool_test.py | 22 ++++++++++++++++++++++
 2 files changed, 24 insertions(+)

diff --git a/tools/testing/kunit/kunit_parser.py b/tools/testing/kunit/kunit_parser.py
index d722874bc660..0e3175d9e792 100644
--- a/tools/testing/kunit/kunit_parser.py
+++ b/tools/testing/kunit/kunit_parser.py
@@ -777,6 +777,8 @@ def parse_test(lines: LineStream, expected_num: int, log: List[str], is_subtest:
 		# If not the main test, attempt to parse a test header containing
 		# the KTAP version line and/or subtest header line
 		ktap_line = parse_ktap_header(lines, test, printer)
+		if ktap_line:
+			test.log.extend(parse_diagnostic(lines))
 		subtest_line = parse_test_header(lines, test)
 		test.log.extend(parse_diagnostic(lines))
 		parse_test_plan(lines, test)
diff --git a/tools/testing/kunit/kunit_tool_test.py b/tools/testing/kunit/kunit_tool_test.py
index 11b8f6dc88ae..707cb0ac7b5f 100755
--- a/tools/testing/kunit/kunit_tool_test.py
+++ b/tools/testing/kunit/kunit_tool_test.py
@@ -364,6 +364,28 @@ class KUnitParserTest(unittest.TestCase):
 			kunit_parser.parse_run_tests(file.readlines(), stdout)
 		self.print_mock.assert_any_call(StrContains('suite (1 subtest)'))
 
+	def test_diagnostic_between_version_and_subtest_header(self):
+		output = [
+			'KTAP version 1',
+			'1..2',
+			'    KTAP version 1',
+			'clocksource: tsc: mask: 0xffffffffffffffff',
+			'    # Subtest: resource',
+			'    1..1',
+			'    ok 1 resource_test_union',
+			'ok 1 resource',
+			'    KTAP version 1',
+			'    # Subtest: sysctl_test',
+			'    1..1',
+			'    ok 1 sysctl_test_api_dointvec_null_tbl_data',
+			'ok 2 sysctl_test',
+		]
+		result = kunit_parser.parse_run_tests(output, stdout)
+		self.assertEqual(result.status, kunit_parser.TestStatus.SUCCESS)
+		self.assertEqual(result.counts, kunit_parser.TestCounts(passed=2))
+		self.assertEqual([t.name for t in result.subtests], ['resource', 'sysctl_test'])
+		self.assertContains('clocksource: tsc:', result.subtests[0].log)
+
 	def test_parse_attributes(self):
 		ktap_log = _test_data_path('test_parse_attributes.log')
 		with open(ktap_log) as file:
