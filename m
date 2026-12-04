Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796353020;
	b=PS5yyxmq9WgjpjAim7geO2Z6gAMZafLExnGju4WEie7IGbD6YQjD8YKwHAEPSsf/+0cY
	 3nOx84MybwJp1WlZ8LIz7/N2d9j49Gn1Au6Pal0ZKx29bk6CiBbeCmycPqv5tyeYCVBLL
	 RtZpiRDoY3uSyzj3nh2TLExDbmjg9OmaF0BixCZTjQRTkEpmWiMta2P/bej9sfgS9r+lT
	 DFCNbARkpBZP9GcLCZkreP3gx/NYplAbx8pT1XLq6JZI4yWmQvYgyXsYgtjXS53n0FQSC
	 XK2PUNhUcVMI6SEdVjuzPH0pxiCR2LQSG7OIMfS1kR7AMJY8wF/jtnaymP2q0aKzPrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796353020;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qIzVAEaPeyMAfb0mvfWL4RNtnL/oA6Mca7bHrxcFD3g=;
	b=34ZzUPPv4XPFc4xaHcrSxjhwbY7K6Ph6owchqcF+lICpJTPZn7QJqN3fn9LOKvups7XQ
	 I+lPWTnfawN+RSW/E3DM08Ds038sER3tgHhsGluCGEALYUhwNIiBAz9b1AIqtbzsy6Us/
	 R5BhaJ77tlIAgWLj5W38zFkygGuSBEB9mIW/cSZWdiBsWVN82GcnSyAnpGw1gZiU55HZy
	 QvGNwhs5UWLm5aEj5oQpVRe6RzfUCfA9zBqm09Sk7Wf1n3NP2IFjOYQYtu59rvfTzdbjk
	 kulkj3kj4kIcAwbMOCAGthGSHxfjQZrFk8SAX60SLMGmbdBYibD9A4GMZrcCeyof8lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=fIkC8mQs;
	arc=none smtp.remote-ip=162.62.57.49
Received: from out162-62-57-49.mail.qq.com (out162-62-57-49.mail.qq.com [162.62.57.49])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10BA1606A32F;
	Fri,  4 Dec 2026 02:56:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10BA1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=fIkC8mQs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796353008; bh=qIzVAEaPeyMAfb0mvfWL4RNtnL/oA6Mca7bHrxcFD3g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fIkC8mQss+2sMOxXCPTPmKboOJxMaigkQmPYgppca6E65YRhJddVB1m/l7Ljqq/1t
	 Nb4+TbfUh503Qx5kmbih7hZL5Y6T6Z6QKDgps8ngQv2UEkMhmJBKIXGUG/wcMGQoQl
	 rvW1HH0hP266UA9mDv4KFqS1SXngbDBVxGeEPT00=
Received: from archlinux.localdomain ([2409:892b:6702:9cef:e5db:2bdb:aa25:5a00])
	by newxmesmtplogicsvrszc56-0.qq.com (NewEsmtp) with SMTP
	id E2A1AAED; Fri, 04 Dec 2026 10:56:42 +0800
X-QQ-mid: xmsmtpt1796353006th1eu5784
Message-ID: <tencent_D9A4E7FB3D4158DF3F9D6426B095639EDA06@qq.com>
X-QQ-XMAILINFO: OOO9dHjlsLs7aursFDWWLIJHdX5pOKhzpsPdzNc5/OPPe1V2ABOlquEx/1P6Cr
	 12SVPRF1GzPxJjLBk5MbWPStSJh9gkYctoUSTLsyVdL4PTPu1nK5xXC/tbjinM1fxjwzNBYu5lRs
	 ED40U01QMftfdvKv2VHs7RLrV4nOw49gWqnUPWalYSBgzbDw7QeEbMw2GZ3fKde2P672eAI0UxAO
	 LbxRwYqsIaVc3O3viKgrou4XAYGJiCFEEESekmLvvC9R1FJA4C4hewUYYWiNflXxnvxg2FPPKdXb
	 uaa1X4y4RqS05NeCxq4k8bf+JpZHn9mfkCLJ8CeqVqneT+GSyF8SQf/ZpQOvMNeazSAHYUHk7d0O
	 XIRXIvJ7HhH/vSNGbT8w3UjNW2DRsRpwMbxutmvatkaPk2wUs6Po1L3B7cuI6zS1a+SFJISsHC2U
	 JCD+tAlPNtuQPNn3EjsZoIaYtsV8smOiJcs83nHUe+mPA3/oFBCDRlsSt2yYKF/nmWGXOIDWNpNW
	 nQK8PX9v83Bp4T6hmHY2Lcuuj4RMq1oK5A13+bR3deBWTtnDNafTT5cC33uzHG2whxURP+igbkkb
	 VukRih60QXEjxtoCFSoEncRln50BKqaXxbPKxStUbYyB0kZseZenXEf87FDmsy35UvBzXsW9Viqu
	 AorCS/Tpn+xVkWzpLQb0HORfl6C9lQGurSt2hmQ370eUplVFrq0RQQv2WRjmr13Kqd10Lmm3QhWX
	 f4p3wK4MgZqebAJNUopyJ2HVxBMj39k1t9mqP570jJPQXlDil+Rt0J0vZcjnTubQB8J+KTgfbYee
	 NcJDxrb61sHr2KdsUywYq8qaHG9rD+Ou5HVFZwHvOWHmAVmgWlifYgZxLhd876TlK2xbyaWj3gP7
	 yfDpX8+wSd9+BSP1Qrd7dVtjeHQnFSzmE/3IkCLR2e2qsrtk/I5/qdF9t8tao5tc81/xkTftVcg8
	 XzLfVfZTu66Q6iXgjOrI+rG1n7LZi3C4SHSdXTZx832Ret4/gsAJDJ5Dlga1IzJWF+DHwWvOFp9O
	 +xJeOrjON+LG0SawlE21G+ANrp9or8b7zS8bEkyrDpIYY937yXyKrgSYLZ/hkbqifsdEUKnw==
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
From: Miao Tianzhong <3514767322@qq.com>
To: brendan.higgins@linux.dev,
	david@davidgow.net
Cc: raemoar63@gmail.com,
	linux-kselftest@vger.kernel.org,
	kunit-dev@googlegroups.com,
	linux-kernel@vger.kernel.org,
	Miao Tianzhong <3514767322@qq.com>
Subject: [PATCH 3/3] kunit: add tests for the test attribute API
Date: Fri,  4 Dec 2026 10:57:22 +0800
X-OQ-MSGID: <4710983ae747c1c86035e9fcd6b60e70b91b3135.1796351229.git.3514767322@qq.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796351229.git.3514767322@qq.com>
References: <cover.1796351229.git.3514767322@qq.com>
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

Add parameterized unit tests for lib/kunit/attributes.c covering filter
parsing (including the error paths and the trailing comma case), the
filtering semantics of the speed, module and is_init attributes including
the test case -> suite -> default fallback, and the print path.

The tests also cover the two issues fixed by the preceding patches: a
trailing comma in the filter list, and filtering on the module attribute
when a test case has no module name.

The executor level tests in executor_test.c already cover the integration
path through kunit_filter_suites(); these tests add the unit level
coverage that was missing.

Signed-off-by: Miao Tianzhong <3514767322@qq.com>
---
 lib/kunit/Makefile          |   1 +
 lib/kunit/attributes_test.c | 492 ++++++++++++++++++++++++++++++++++++
 2 files changed, 493 insertions(+)
 create mode 100644 lib/kunit/attributes_test.c

diff --git a/lib/kunit/Makefile b/lib/kunit/Makefile
index 204e02b10eba..90fb2305772a 100644
--- a/lib/kunit/Makefile
+++ b/lib/kunit/Makefile
@@ -29,6 +29,7 @@ obj-$(CONFIG_KUNIT_TEST) +=		backtrace-suppression-test.o
 ifeq ($(CONFIG_KUNIT_TEST),y)
 obj-$(CONFIG_KUNIT_TEST) +=		string-stream-test.o
 obj-$(CONFIG_KUNIT_TEST) +=		assert_test.o
+obj-$(CONFIG_KUNIT_TEST) +=		attributes_test.o
 endif
 
 obj-$(CONFIG_KUNIT_EXAMPLE_TEST) +=	kunit-example-test.o
diff --git a/lib/kunit/attributes_test.c b/lib/kunit/attributes_test.c
new file mode 100644
index 000000000000..88866b1f9061
--- /dev/null
+++ b/lib/kunit/attributes_test.c
@@ -0,0 +1,492 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * KUnit tests for the test attribute API.
+ */
+
+#include <kunit/test.h>
+#include <kunit/attributes.h>
+#include <linux/string.h>
+
+#define ATTR_BUF_SIZE 64
+
+static void dummy_test(struct kunit *test)
+{
+}
+
+/* Attribute filtering never runs the test cases, only their attributes. */
+static struct kunit_case plain_cases[] = {
+	{ .name = "plain", .run_case = dummy_test },
+	{}
+};
+
+static int parse_filter(char *input, struct kunit_attr_filter *filter)
+{
+	char *cursor = input;
+	int err = 0;
+
+	*filter = kunit_next_attr_filter(&cursor, &err);
+	return err;
+}
+
+static void free_filtered_suite(struct kunit_suite *suite)
+{
+	if (!suite || IS_ERR(suite))
+		return;
+
+	kfree(suite->test_cases);
+	kfree(suite);
+}
+
+static int count_bits(int mask)
+{
+	int count = 0;
+
+	while (mask) {
+		count += mask & 1;
+		mask >>= 1;
+	}
+
+	return count;
+}
+
+struct count_case {
+	const char *input;
+	int expected;
+};
+
+static const struct count_case count_cases[] = {
+	{ "speed=slow", 1 },
+	{ "speed>slow,module=foo", 2 },
+	{ "speed>slow, module=foo,is_init=true", 3 },
+	{ "", 0 },
+	{ "speed=slow,", 1 },
+	{ "speed=slow,module=foo,", 2 },
+	{ ",", 0 },
+};
+
+static void count_desc(const struct count_case *param, char *desc)
+{
+	snprintf(desc, KUNIT_PARAM_DESC_SIZE, "%s -> %d", param->input, param->expected);
+}
+
+KUNIT_ARRAY_PARAM(count, count_cases, count_desc);
+
+static void filter_count_test(struct kunit *test)
+{
+	const struct count_case *param = test->param_value;
+	char buf[ATTR_BUF_SIZE];
+
+	KUNIT_ASSERT_NOT_NULL(test, param);
+	strscpy(buf, param->input, sizeof(buf));
+	KUNIT_EXPECT_EQ(test, kunit_get_filter_count(buf), param->expected);
+}
+
+struct parse_case {
+	const char *input;
+	const char *name;
+	const char *value;
+};
+
+static const struct parse_case parse_cases[] = {
+	{ "speed>slow", "speed", ">slow" },
+	{ "module!=dummy", "module", "!=dummy" },
+	{ "is_init=true", "is_init", "=true" },
+	{ "speed=slow, module=foo", "speed", "=slow" },
+};
+
+static void parse_desc(const struct parse_case *param, char *desc)
+{
+	snprintf(desc, KUNIT_PARAM_DESC_SIZE, "%s", param->input);
+}
+
+KUNIT_ARRAY_PARAM(parse, parse_cases, parse_desc);
+
+static void parse_filter_test(struct kunit *test)
+{
+	const struct parse_case *param = test->param_value;
+	struct kunit_attr_filter filter;
+	char buf[ATTR_BUF_SIZE];
+
+	KUNIT_ASSERT_NOT_NULL(test, param);
+	strscpy(buf, param->input, sizeof(buf));
+
+	KUNIT_ASSERT_EQ(test, parse_filter(buf, &filter), 0);
+	KUNIT_EXPECT_STREQ(test, kunit_attr_filter_name(filter), param->name);
+	KUNIT_EXPECT_STREQ(test, filter.input, param->value);
+}
+
+struct iterate_case {
+	const char *input;
+	int count;
+	const char *names[3];
+};
+
+static const struct iterate_case iterate_cases[] = {
+	{ "speed=slow,module=foo", 2, { "speed", "module" } },
+	{ "speed=slow,", 1, { "speed" } },
+	{ "speed=slow, module=foo,is_init=true", 3, { "speed", "module", "is_init" } },
+};
+
+static void iterate_desc(const struct iterate_case *param, char *desc)
+{
+	snprintf(desc, KUNIT_PARAM_DESC_SIZE, "%s", param->input);
+}
+
+KUNIT_ARRAY_PARAM(iterate, iterate_cases, iterate_desc);
+
+static void parse_multiple_test(struct kunit *test)
+{
+	const struct iterate_case *param = test->param_value;
+	struct kunit_attr_filter filter;
+	char buf[ATTR_BUF_SIZE];
+	char *cursor = buf;
+	int i;
+	int err = 0;
+
+	KUNIT_ASSERT_NOT_NULL(test, param);
+	strscpy(buf, param->input, sizeof(buf));
+
+	for (i = 0; i < param->count; i++) {
+		filter = kunit_next_attr_filter(&cursor, &err);
+		KUNIT_ASSERT_EQ_MSG(test, err, 0, "filter %d of %s", i, param->input);
+		KUNIT_ASSERT_NOT_NULL(test, filter.attr);
+		KUNIT_EXPECT_STREQ(test, kunit_attr_filter_name(filter), param->names[i]);
+	}
+
+	KUNIT_EXPECT_NULL(test, cursor);
+}
+
+struct error_case {
+	const char *input;
+};
+
+static const struct error_case parse_error_cases[] = {
+	{ "speed" },
+	{ "=slow" },
+	{ "foobar=1" },
+};
+
+static void error_desc(const struct error_case *param, char *desc)
+{
+	snprintf(desc, KUNIT_PARAM_DESC_SIZE, "%s", param->input);
+}
+
+KUNIT_ARRAY_PARAM(parse_error, parse_error_cases, error_desc);
+
+static void parse_error_test(struct kunit *test)
+{
+	const struct error_case *param = test->param_value;
+	struct kunit_attr_filter filter;
+	char buf[ATTR_BUF_SIZE];
+
+	KUNIT_ASSERT_NOT_NULL(test, param);
+	strscpy(buf, param->input, sizeof(buf));
+
+	KUNIT_EXPECT_EQ(test, parse_filter(buf, &filter), -EINVAL);
+	KUNIT_EXPECT_NULL(test, filter.attr);
+}
+
+struct speed_case {
+	const char *filter;
+	enum kunit_speed case_speed[2];
+	enum kunit_speed suite_speed;
+	int expected;
+};
+
+static const struct speed_case speed_cases[] = {
+	{ "speed=slow", { KUNIT_SPEED_SLOW, KUNIT_SPEED_NORMAL }, KUNIT_SPEED_UNSET, 0x1 },
+	{ "speed>slow", { KUNIT_SPEED_SLOW, KUNIT_SPEED_NORMAL }, KUNIT_SPEED_UNSET, 0x2 },
+	{ "speed<=slow", { KUNIT_SPEED_SLOW, KUNIT_SPEED_NORMAL }, KUNIT_SPEED_UNSET, 0x1 },
+	/* Fallback to the attribute default value. */
+	{ "speed=normal", { KUNIT_SPEED_UNSET, KUNIT_SPEED_UNSET }, KUNIT_SPEED_UNSET, 0x3 },
+	/* Fallback to the suite value. */
+	{ "speed=slow", { KUNIT_SPEED_UNSET, KUNIT_SPEED_UNSET }, KUNIT_SPEED_SLOW, 0x3 },
+	/* The test case value overrides the suite value. */
+	{ "speed=normal", { KUNIT_SPEED_SLOW, KUNIT_SPEED_NORMAL }, KUNIT_SPEED_SLOW, 0x2 },
+	{ "speed=very_slow", { KUNIT_SPEED_SLOW, KUNIT_SPEED_NORMAL }, KUNIT_SPEED_UNSET, 0x0 },
+};
+
+static void speed_desc(const struct speed_case *param, char *desc)
+{
+	snprintf(desc, KUNIT_PARAM_DESC_SIZE, "%s", param->filter);
+}
+
+KUNIT_ARRAY_PARAM(speed, speed_cases, speed_desc);
+
+static void filter_speed_test(struct kunit *test)
+{
+	const struct speed_case *param = test->param_value;
+	struct kunit_case cases[] = {
+		{ .name = "case0", .run_case = dummy_test, .attr.speed = param->case_speed[0] },
+		{ .name = "case1", .run_case = dummy_test, .attr.speed = param->case_speed[1] },
+		{}
+	};
+	struct kunit_suite suite = {
+		.name = "fake",
+		.test_cases = cases,
+		.attr.speed = param->suite_speed,
+	};
+	struct kunit_attr_filter filter;
+	struct kunit_suite *result;
+	char buf[ATTR_BUF_SIZE];
+	int i;
+	int kept = 0;
+	int err = 0;
+
+	KUNIT_ASSERT_NOT_NULL(test, param);
+	strscpy(buf, param->filter, sizeof(buf));
+	KUNIT_ASSERT_EQ(test, parse_filter(buf, &filter), 0);
+
+	result = kunit_filter_attr_tests(&suite, filter, NULL, &err);
+	KUNIT_ASSERT_EQ(test, err, 0);
+
+	if (!param->expected) {
+		KUNIT_EXPECT_NULL(test, result);
+		return;
+	}
+
+	KUNIT_ASSERT_NOT_NULL(test, result);
+	KUNIT_EXPECT_EQ(test, kunit_suite_num_test_cases(result),
+			(size_t)count_bits(param->expected));
+
+	for (i = 0; i < 2; i++) {
+		if (!(param->expected & (1 << i)))
+			continue;
+		KUNIT_EXPECT_STREQ(test, result->test_cases[kept++].name, cases[i].name);
+	}
+
+	free_filtered_suite(result);
+}
+
+struct module_case {
+	const char *filter;
+	const char *case_module[2];
+	int expected;
+};
+
+static const struct module_case module_cases[] = {
+	{ "module=foo", { "foo", "foo" }, 2 },
+	{ "module=bar", { "foo", "foo" }, 0 },
+	{ "module=foo", { "foo", "bar" }, 1 },
+	{ "module=foo", { "foo", NULL }, 2 },	/* suite value fallback */
+	{ "module=foo", { NULL, NULL }, 0 },	/* default value fallback */
+};
+
+static void module_desc(const struct module_case *param, char *desc)
+{
+	snprintf(desc, KUNIT_PARAM_DESC_SIZE, "%s", param->filter);
+}
+
+KUNIT_ARRAY_PARAM(module, module_cases, module_desc);
+
+static void filter_module_test(struct kunit *test)
+{
+	const struct module_case *param = test->param_value;
+	struct kunit_case cases[] = {
+		{ .name = "case0", .run_case = dummy_test,
+		  .module_name = (char *)param->case_module[0] },
+		{ .name = "case1", .run_case = dummy_test,
+		  .module_name = (char *)param->case_module[1] },
+		{}
+	};
+	struct kunit_suite suite = { .name = "fake", .test_cases = cases };
+	struct kunit_attr_filter filter;
+	struct kunit_suite *result;
+	char buf[ATTR_BUF_SIZE];
+	int err = 0;
+
+	KUNIT_ASSERT_NOT_NULL(test, param);
+	strscpy(buf, param->filter, sizeof(buf));
+	KUNIT_ASSERT_EQ(test, parse_filter(buf, &filter), 0);
+
+	result = kunit_filter_attr_tests(&suite, filter, NULL, &err);
+	KUNIT_ASSERT_EQ(test, err, 0);
+
+	if (!param->expected) {
+		KUNIT_EXPECT_NULL(test, result);
+		return;
+	}
+
+	KUNIT_ASSERT_NOT_NULL(test, result);
+	KUNIT_EXPECT_EQ(test, kunit_suite_num_test_cases(result),
+			(size_t)param->expected);
+
+	free_filtered_suite(result);
+}
+
+struct is_init_case {
+	const char *filter;
+	bool is_init;
+	int expected;
+};
+
+static const struct is_init_case is_init_cases[] = {
+	{ "is_init=true", true, 1 },
+	{ "is_init=true", false, 0 },
+	{ "is_init=false", false, 1 },
+};
+
+static void is_init_desc(const struct is_init_case *param, char *desc)
+{
+	snprintf(desc, KUNIT_PARAM_DESC_SIZE, "%s (is_init=%s)",
+		 param->filter, param->is_init ? "true" : "false");
+}
+
+KUNIT_ARRAY_PARAM(is_init, is_init_cases, is_init_desc);
+
+static void filter_is_init_test(struct kunit *test)
+{
+	const struct is_init_case *param = test->param_value;
+	struct kunit_suite suite = {
+		.name = "fake",
+		.test_cases = plain_cases,
+		.is_init = param->is_init,
+	};
+	struct kunit_attr_filter filter;
+	struct kunit_suite *result;
+	char buf[ATTR_BUF_SIZE];
+	int err = 0;
+
+	KUNIT_ASSERT_NOT_NULL(test, param);
+	strscpy(buf, param->filter, sizeof(buf));
+	KUNIT_ASSERT_EQ(test, parse_filter(buf, &filter), 0);
+
+	result = kunit_filter_attr_tests(&suite, filter, NULL, &err);
+	KUNIT_ASSERT_EQ(test, err, 0);
+
+	if (!param->expected) {
+		KUNIT_EXPECT_NULL(test, result);
+		return;
+	}
+
+	KUNIT_ASSERT_NOT_NULL(test, result);
+	KUNIT_EXPECT_EQ(test, kunit_suite_num_test_cases(result), (size_t)1);
+
+	free_filtered_suite(result);
+}
+
+struct invalid_case {
+	const char *filter;
+};
+
+static const struct invalid_case invalid_cases[] = {
+	{ "speed=foobar" },
+	{ "module<foo" },
+	{ "is_init!true" },
+};
+
+static void invalid_desc(const struct invalid_case *param, char *desc)
+{
+	snprintf(desc, KUNIT_PARAM_DESC_SIZE, "%s", param->filter);
+}
+
+KUNIT_ARRAY_PARAM(invalid, invalid_cases, invalid_desc);
+
+static void filter_invalid_test(struct kunit *test)
+{
+	const struct invalid_case *param = test->param_value;
+	struct kunit_suite suite = { .name = "fake", .test_cases = plain_cases };
+	struct kunit_attr_filter filter;
+	struct kunit_suite *result;
+	char buf[ATTR_BUF_SIZE];
+	int err = 0;
+
+	KUNIT_ASSERT_NOT_NULL(test, param);
+	strscpy(buf, param->filter, sizeof(buf));
+	KUNIT_ASSERT_EQ(test, parse_filter(buf, &filter), 0);
+
+	result = kunit_filter_attr_tests(&suite, filter, NULL, &err);
+	KUNIT_EXPECT_EQ(test, err, -EINVAL);
+	KUNIT_EXPECT_NULL(test, result);
+}
+
+static void filter_action_skip_test(struct kunit *test)
+{
+	struct kunit_case cases[] = {
+		{ .name = "slow", .run_case = dummy_test, .attr.speed = KUNIT_SPEED_SLOW },
+		{ .name = "normal", .run_case = dummy_test, .attr.speed = KUNIT_SPEED_NORMAL },
+		{}
+	};
+	struct kunit_suite suite = { .name = "fake", .test_cases = cases };
+	struct kunit_attr_filter filter;
+	struct kunit_suite *result;
+	char buf[ATTR_BUF_SIZE];
+	int err = 0;
+
+	strscpy(buf, "speed=slow", sizeof(buf));
+	KUNIT_ASSERT_EQ(test, parse_filter(buf, &filter), 0);
+
+	result = kunit_filter_attr_tests(&suite, filter, "skip", &err);
+	KUNIT_ASSERT_EQ(test, err, 0);
+	KUNIT_ASSERT_NOT_NULL(test, result);
+
+	KUNIT_EXPECT_EQ(test, kunit_suite_num_test_cases(result), (size_t)2);
+	KUNIT_EXPECT_STREQ(test, result->test_cases[0].name, "slow");
+	KUNIT_EXPECT_EQ(test, result->test_cases[0].status, KUNIT_SUCCESS);
+	KUNIT_EXPECT_STREQ(test, result->test_cases[1].name, "normal");
+	KUNIT_EXPECT_EQ(test, result->test_cases[1].status, KUNIT_SKIPPED);
+	KUNIT_EXPECT_EQ(test, cases[1].status, KUNIT_SKIPPED);
+
+	free_filtered_suite(result);
+}
+
+struct print_case {
+	bool is_test;
+};
+
+static const struct print_case print_cases[] = {
+	{ true },
+	{ false },
+};
+
+static void print_desc(const struct print_case *param, char *desc)
+{
+	snprintf(desc, KUNIT_PARAM_DESC_SIZE, "%s", param->is_test ? "test case" : "suite");
+}
+
+KUNIT_ARRAY_PARAM(print, print_cases, print_desc);
+
+static void print_attr_test(struct kunit *test)
+{
+	const struct print_case *param = test->param_value;
+
+	KUNIT_ASSERT_NOT_NULL(test, param);
+
+	if (param->is_test) {
+		struct kunit_case test_case = {
+			.name = "fake_case",
+			.run_case = dummy_test,
+			.attr.speed = KUNIT_SPEED_NORMAL,
+		};
+
+		kunit_print_attr(&test_case, true, 0);
+	} else {
+		struct kunit_suite suite = { .name = "fake", .test_cases = plain_cases };
+
+		kunit_print_attr(&suite, false, 0);
+	}
+}
+
+static struct kunit_case attr_test_cases[] = {
+	KUNIT_CASE_PARAM(filter_count_test, count_gen_params),
+	KUNIT_CASE_PARAM(parse_filter_test, parse_gen_params),
+	KUNIT_CASE_PARAM(parse_multiple_test, iterate_gen_params),
+	KUNIT_CASE_PARAM(parse_error_test, parse_error_gen_params),
+	KUNIT_CASE_PARAM(filter_speed_test, speed_gen_params),
+	KUNIT_CASE_PARAM(filter_module_test, module_gen_params),
+	KUNIT_CASE_PARAM(filter_is_init_test, is_init_gen_params),
+	KUNIT_CASE_PARAM(filter_invalid_test, invalid_gen_params),
+	KUNIT_CASE(filter_action_skip_test),
+	KUNIT_CASE_PARAM(print_attr_test, print_gen_params),
+	{}
+};
+
+static struct kunit_suite attr_test_suite = {
+	.name = "kunit-attributes",
+	.test_cases = attr_test_cases,
+};
+
+kunit_test_suite(attr_test_suite);
+
+MODULE_DESCRIPTION("KUnit tests for the test attribute API");
+MODULE_LICENSE("GPL");
-- 
2.56.1

