Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798564063;
	b=kcwxo/egK3K4W5ij/freeKo9yHsk4vK1DsDuQfgyzv50hc4Fo/VOO6JLAdsfb5Zl10jO
	 +KGtkd/L36lpCnq9xw9kVm+LmYMMj3D7nXeJuC5EYRS9vWLl+ewC+eZvykm54SaMigkDb
	 D2Ti83SOLU98r5Ox4Y93+Y4EsACJsTHYFM9h1Ql4+uUlmgjRihxb6/cYNajClLNOKWjvd
	 H0A8gT/s70q3cl17wr101e/RqkaNp/Pw4xvGl1LdUgJCXTR+KnFRILCwFwJjfYMynxBNn
	 mw5eihtGz68/AL2XIt/Tpaj5jOG9SowA7XHJK+nmi9kF2vh022fz1PFpzKqI6wUc+ew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798564063;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=NILiNinVEHAJOtlt06ht/SN4vsJVEk2FxJaigEcesv8=;
	b=VXp6uGf7sx8G1BuSoMUphF5V6MvyUE6+jiwm7/WwKTq7phGKIO7OBl939MbvJDNW9Bhg
	 IlLjRTYnBvaU7HIkRBI3LdQz/LBmHQq2FXNCvffbwudO1Bsmmk0nkxuolHQU1dAmlOAG2
	 rrDNrqBW1Kurq7fQPw3/hhvXMHcbpwCpmpYEQtIGDo3zG/1gqhsEWnWBjzPWqCYibR9nJ
	 xgYD+T7cPDfTA5Hqsc4wnRFtKrvgXPYwr0Ib3BxGcpwGnwv7LiolWhcbcPOm6IkGz9hO0
	 HiQHCqPdCqhMgVRcI7nilAJnComogJQfDLXQIWFuAyRM985tIMnVM7oSuoGyLqz4K0A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aZZkfW7O;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B848606A31F
	for <linux-kselftest@vger.kernel.org>; Tue, 29 Dec 2026 17:07:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aZZkfW7O
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798564062;
	b=f1vMGlSc9s9FggpxjWME92IWKmUttRiWJTqewBr/bnowDDZ+Pb3Z2Wq/YrXYHApWUQTJ
	 gGUpFpnKwcSjN5zAikaQG1xQ/pD+f9+93FmsmuO9O3unbV4XuZ8WMi1NeOlKNlhVCePU5
	 7rdpnHMBrBRL+zPyvDjWgo1t9qOREr8DSZqLjMHh1bFX9zjsmLorjvCWM4fwyDTptrXaK
	 cjxVnO+ZoCX4bD155d3kikm3tUfTkMLKbnYpUaF8JM1u3BM2iJVuaE6VHQk27n0SzMCJq
	 jwDqtFIgzOAmHPjfbEXrbk4o2k69Y+yA08htCT48Fwamx2ds2YxLAClWksn+RNIuuqA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798564062;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=NILiNinVEHAJOtlt06ht/SN4vsJVEk2FxJaigEcesv8=;
	b=ArPsNdW2ywtdxpYa5B8VVW4OoC+4CR4pHug1FS+PZVfPjguZoZBIjyLIC8y13Zmdy5wF
	 senCCB31F9LwTF/nhae5U6Yc95g5XoYP0fZf3YvkFMTXNYtpqFP0qM3U3G+OdOfO1Ipio
	 53BH1IZ952rwo2jZbfr8Iz+cFpjQvlUawT2RGXaom7uH/cuZ1yit+5/wy7s2vbf8/mwH8
	 Y0jlYLDVsBp7to8VQJ+oluSWjU43iqLaNIq5vcPs+SKsApVgRmgXP/ukiokINeGl0vAIy
	 VvjqUq2X7RY4bCBC7iEPZsblbynvj4S+P0d5RMNerMbZgQV5hynEqXnMRJld3zinUWA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C9B5A1F000D9;
	Tue, 29 Dec 2026 17:07:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798564062;
	bh=NILiNinVEHAJOtlt06ht/SN4vsJVEk2FxJaigEcesv8=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=aZZkfW7OiMsIq4A9danLYL9h8kxwCep4f6TxM8Uq+jsKah0Fvk3pySLrjpHKan4xv
	 Rp2HEIoOu4CtQip0W6gQ6jSKkuXFpYbmmq1yWshZYkr1fpU2iJPj3x76106jurPTtK
	 BNsgE1vchoNjnOIDnDXLQIyC1ZOnFDH/0cLkHtXRcicUUoJMSLpuBkyGjtfFd/X0NH
	 EZZitkASngt5CWnj9l2a0wxSSqWpO4VmTEYkhYXu40WcYdleprPhbLYHEUURXR3rej
	 2s/4P/n2Hi/Ep2vLISzW9c1Hb677gWFArGciAJp36lburr3E7qw5SGjFBCEwG/LAIK
	 kxzyesWb7prxw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 268A1587E3;
	Tue, 29 Dec 2026 17:07:41 +0000 (UTC)
From: kkosan via B4 Relay <devnull+kkosan.kkosan.com@kernel.org>
Date: Wed, 30 Dec 2026 01:07:39 +0800
Subject: [PATCH] kunit: tool: Escape invalid XML characters in JUnit
 reports
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261230-kunit-junit-xml-chars-v1-1-47d08469cb02@kkosan.com>
X-B4-Tracking: v=1; b=H4sIANroM2sC/yWMSwqDQBBEryK9ToNOMEiuErKYTxvbxEnoHkUQ7
 54Z3RS84lVtoCRMCvdqA6GFlb8xQ3OpwA82vgg5ZAZTm1tjrjW+58gJxyPX6YPZEkUbQtd570J
 LLeTtT6jn9fh9PE/W2Y3kUzkrhrNK6MRGP5RqsppIYN//LK/Y7JIAAAA=
X-Change-ID: 20261230-kunit-junit-xml-chars-add88ccbd5e5
To: David Gow <david@davidgow.net>, 
 Brendan Higgins <brendan.higgins@linux.dev>
Cc: Rae Moar <raemoar63@gmail.com>, Shuah Khan <skhan@linuxfoundation.org>, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>, 
 kunit-dev@googlegroups.com, linux-kselftest@vger.kernel.org, 
 kkosan <kkosan@kkosan.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798564060; l=4987;
 i=kkosan@kkosan.com; s=kunit20261230005401; h=from:subject:message-id;
 bh=gTqgdb9zjSHu3BFa1HP/smIN0+D1j8YXDJ/LtKva8UA=;
 b=NxbCwEZpTD3fm1k+KDcFLhDFd1g6sL0pljjXTMLpxmq/pXMtfvwawzBaQu/oDsKyH2CKdAYp4
 rfSqoK0tyAPDvJdRZ0HiL1vdMdje/s/ZtLx1wu3fcW0l2wQWItreYHC
X-Developer-Key: i=kkosan@kkosan.com; a=ed25519;
 pk=2R9NbdSxLWBEqO4UdiC3ZT7/NE8+esoS2nl4ra98Mhg=
X-Endpoint-Received: by B4 Relay for kkosan@kkosan.com/kunit20261230005401
 with auth_id=2046
X-Original-From: kkosan <kkosan@kkosan.com>
Reply-To: kkosan@kkosan.com
Content-Transfer-Encoding: 7bit

From: kkosan <kkosan@kkosan.com>

A passing test can produce an unreadable JUnit report. For example,
the khugepaged selftest prints "OK" in green. When kunit.py parses
TAP containing that output, ElementTree writes the ESC characters
verbatim into <system-out>. xmllint then rejects the entire report
with "PCDATA invalid Char value 27".

Render characters forbidden by XML 1.0 as literal \uXXXX sequences
when building the JUnit tree. This keeps the character values visible
in diagnostics and leaves the parsed test data unchanged. Apply the
same conversion to names and skip reasons, which also come from TAP.

Add a regression test that parses the generated XML and checks that
tabs and XML metacharacters survive the round trip.

OpenAI Codex identified the issue, wrote the fix, test and commit
message, and ran the KUnit tool tests and xmllint.

Fixes: e9e05c72752f ("kunit: tool: Add (primitive) support for outputting JUnit XML")
Signed-off-by: kkosan <kkosan@kkosan.com>
---
 tools/testing/kunit/kunit_junit.py     | 20 +++++++++++++++-----
 tools/testing/kunit/kunit_tool_test.py | 21 +++++++++++++++++++++
 2 files changed, 36 insertions(+), 5 deletions(-)

diff --git a/tools/testing/kunit/kunit_junit.py b/tools/testing/kunit/kunit_junit.py
index fac8da1e9..8ff1b16b0 100644
--- a/tools/testing/kunit/kunit_junit.py
+++ b/tools/testing/kunit/kunit_junit.py
@@ -4,15 +4,23 @@
 #
 # Copyright (C) 2026, Google LLC and David Gow.
 
+import re
 import xml.etree.ElementTree as ET
 from kunit_parser import Test, TestStatus
 from typing import Optional
 
+def _xml_text(text: str) -> str:
+	# ElementTree escapes markup but passes through characters forbidden
+	# by XML 1.0 (https://www.w3.org/TR/xml/#charsets).
+	return re.sub(r'[\x00-\x08\x0b\x0c\x0e-\x1f\ud800-\udfff\ufffe\uffff]',
+		      lambda m: f'\\u{ord(m[0]):04x}', text)
+
 # Get a string representing a tes suite (including subtests) in JUnit XML
 def get_test_suite(test: Test, parent: Optional[ET.Element], name_prefix: str = '') -> ET.Element:
-	classname = f'{name_prefix}.{test.name}' if name_prefix else test.name
+	name = _xml_text(test.name)
+	classname = f'{name_prefix}.{name}' if name_prefix else name
 	suite_attrs = {
-		'name': test.name,
+		'name': name,
 		'tests': str(test.counts.total()),
 		'failures': str(test.counts.failed),
 		'skipped': str(test.counts.skipped),
@@ -29,18 +37,20 @@ def get_test_suite(test: Test, parent: Optional[ET.Element], name_prefix: str =
 			get_test_suite(subtest, test_suite_element, classname)
 			continue
 		test_case_element = ET.SubElement(test_suite_element, 'testcase', {
-			'name': subtest.name,
+			'name': _xml_text(subtest.name),
 			'classname': classname,
 		})
 		if subtest.status == TestStatus.FAILURE:
 			ET.SubElement(test_case_element, 'failure', {}).text = 'Test Failed'
 		elif subtest.status == TestStatus.SKIPPED:
-			ET.SubElement(test_case_element, 'skipped', {}).text = subtest.skip_reason
+			reason = _xml_text(subtest.skip_reason)
+			ET.SubElement(test_case_element, 'skipped', {}).text = reason
 		elif subtest.status == TestStatus.TEST_CRASHED:
 			ET.SubElement(test_case_element, 'error', {}).text = 'Test Crashed'
 
 		if subtest.log:
-			ET.SubElement(test_case_element, 'system-out', {}).text = "\n".join(subtest.log)
+			log = _xml_text("\n".join(subtest.log))
+			ET.SubElement(test_case_element, 'system-out', {}).text = log
 
 	return test_suite_element
 
diff --git a/tools/testing/kunit/kunit_tool_test.py b/tools/testing/kunit/kunit_tool_test.py
index 11b8f6dc8..3d90bee82 100755
--- a/tools/testing/kunit/kunit_tool_test.py
+++ b/tools/testing/kunit/kunit_tool_test.py
@@ -721,6 +721,27 @@ class KUnitJUnitTest(unittest.TestCase):
 		result = self._junit_string('test_kernel_panic_interrupt.log')
 		self.assertTrue("<error>" in result);
 
+	def test_invalid_xml_chars_junit(self):
+		output = [
+			'KTAP version 1',
+			'1..1',
+			'    # Subtest: suite\x07',
+			'    1..1',
+			'    # \x1b[32mOK\x1b[0m\t<&>',
+			'    ok 1 - case\x01 # SKIP reason\x02',
+			'ok 1 - suite\x07 # SKIP',
+		]
+		test = kunit_parser.parse_run_tests(output, stdout)
+		root = ET.fromstring(kunit_junit.get_junit_result(test))
+		suite = root.find('testsuite')
+		self.assertEqual(suite.get('name'), r'suite\u0007')
+		case = suite.find('testcase')
+		self.assertEqual(case.get('classname'), r'main.suite\u0007')
+		self.assertEqual(case.get('name'), r'case\u0001')
+		self.assertEqual(case.findtext('skipped'), r'reason\u0002')
+		self.assertEqual(case.findtext('system-out'),
+				 '    # \\u001b[32mOK\\u001b[0m\t<&>')
+
 	def test_no_tests_junit(self):
 		result = self._junit_string('test_is_test_passed-no_tests_run_with_header.log')
 		self.assertTrue("tests=\"0\"" in result)

---
base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
change-id: 20261230-kunit-junit-xml-chars-add88ccbd5e5

Best regards,
--  
kkosan <kkosan@kkosan.com>


